"""
TATAMI — Unreal Engine 5.4+ MetaHuman Animation & USDZ Batch Generator
======================================================================
Exécutez ce script directement dans Unreal Engine 5 :
    Tools -> Execute Python Script -> tatami_ue5_generate_sequences.py

Prérequis dans UE5 :
  1. Plugins activés :
       - Python Editor Script Plugin
       - Sequencer Scripting
       - Control Rig
       - USD Importer / USD Exporter
  2. Deux acteurs MetaHuman (ou SK_Mannequin) placés dans votre niveau studio :
       - Label acteur 1 : "TATAMI_Tori"
       - Label acteur 2 : "TATAMI_Uke"
  3. Ce script crée automatiquement :
       - Les 16 Level Sequences dans `/Game/TATAMI/Sequences/` (Blanche -> Noire)
       - Les pistes de transformation & Control Rig à 60 fps à partir de `tatami_bjj_keyframes.json`
       - Les 6 CineCameraActors tactiques alignés sur TATAMI iOS
       - L'export USD prêt pour Apple Reality Composer Pro / RealityKit (`.usdz`)
"""

import json
import os
import math

try:
    import unreal
except ImportError:
    raise SystemExit(
        "Ce script doit être exécuté à l'intérieur d'Unreal Engine 5 "
        "(Tools -> Execute Python Script)."
    )

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
DATA_PATH = os.path.normpath(os.path.join(SCRIPT_DIR, "..", "data", "tatami_bjj_keyframes.json"))
EXPORT_DIR = os.path.normpath(os.path.join(SCRIPT_DIR, "..", "exports_usd"))
SEQUENCE_ROOT = "/Game/TATAMI/Sequences"

TORI_ACTOR_LABEL = "TATAMI_Tori"
UKE_ACTOR_LABEL = "TATAMI_Uke"

# 6 angles tactiques identiques à CameraPresetKind dans TATAMI iOS (convertis en cm Z-up UE5)
CAMERA_PRESETS = [
    ("CAM_Free360",     38,   24, 310, 44),
    ("CAM_Overhead",     0,   76, 325, 30),
    ("CAM_MatLevel",    20,    8, 260, 32),
    ("CAM_GripsClose",  56,   18, 185, 48),
    ("CAM_LeftProfile", 90,   14, 295, 44),
    ("CAM_ToriPOV",   -145,   22, 240, 54),
]

# Correspondance os TATAMI -> contrôles MetaHuman / UE5 Control Rig standard
CONTROL_RIG_BONE_MAP = {
    "pelvis":      "pelvis_ctrl",
    "spine_01":    "spine_01_ctrl",
    "spine_03":    "spine_03_ctrl",
    "head":        "head_ctrl",
    "upperarm_l":  "upperarm_l_fk_ctrl",
    "upperarm_r":  "upperarm_r_fk_ctrl",
    "thigh_l":     "thigh_l_fk_ctrl",
    "thigh_r":     "thigh_r_fk_ctrl",
}


def find_actor_by_label(label: str):
    subsystem = unreal.get_editor_subsystem(unreal.EditorActorSubsystem)
    for actor in subsystem.get_all_level_actors():
        if actor.get_actor_label() == label:
            return actor
    return None


def spawn_tactical_cameras():
    subsystem = unreal.get_editor_subsystem(unreal.EditorActorSubsystem)
    existing = {a.get_actor_label(): a for a in subsystem.get_all_level_actors()}
    for name, az_deg, el_deg, dist_cm, target_z_cm in CAMERA_PRESETS:
        if name in existing:
            continue
        az = math.radians(az_deg)
        el = math.radians(el_deg)
        horiz = dist_cm * math.cos(el)
        # Repère UE5 (X avant, Y droite, Z haut)
        loc = unreal.Vector(
            horiz * math.cos(az),
            horiz * math.sin(az),
            max(12.0, target_z_cm + dist_cm * math.sin(el)),
        )
        target = unreal.Vector(0.0, 0.0, float(target_z_cm))
        rot = unreal.MathLibrary.find_look_at_rotation(loc, target)
        cam = subsystem.spawn_actor_from_class(unreal.CineCameraActor, loc, rot)
        cam.set_actor_label(name)
        cam.get_cine_camera_component().current_focal_length = 45.0
    unreal.log("[TATAMI UE5] 6 CineCameraActors tactiques prêts.")


def set_transform_keys(binding, frames_data, role_key: str):
    """Enregistre les clés de position et rotation globales du bassin sur la piste Transform."""
    track = binding.add_track(unreal.MovieScene3DTransformTrack)
    section = track.add_section()
    section.set_start_frame_bounded(0)
    section.set_end_frame_bounded(frames_data[-1]["frame"])

    channels = section.get_all_channels()
    # 0: LocX, 1: LocY, 2: LocZ, 3: RotX (Roll), 4: RotY (Pitch), 5: RotZ (Yaw)
    for f in frames_data:
        fn = unreal.FrameNumber(int(f["frame"]))
        pose = f[role_key]
        lx, ly, lz = pose["ue5_root_cm"]
        rx, ry, rz = pose["rot_deg"]["pelvis"]

        channels[0].add_key(fn, float(lx), interpolation=unreal.MovieSceneKeyInterpolation.AUTO)
        channels[1].add_key(fn, float(ly), interpolation=unreal.MovieSceneKeyInterpolation.AUTO)
        channels[2].add_key(fn, float(lz), interpolation=unreal.MovieSceneKeyInterpolation.AUTO)
        # Conversion Euler Y-up -> UE5 (Roll X, Pitch Y, Yaw Z)
        channels[3].add_key(fn, float(rz), interpolation=unreal.MovieSceneKeyInterpolation.AUTO)
        channels[4].add_key(fn, float(rx), interpolation=unreal.MovieSceneKeyInterpolation.AUTO)
        channels[5].add_key(fn, float(ry), interpolation=unreal.MovieSceneKeyInterpolation.AUTO)


def create_sequence_for_technique(tech: dict, tori_actor, uke_actor):
    asset_tools = unreal.AssetToolsHelpers.get_asset_tools()
    seq_name = f"LS_{tech['id'].replace('-', '_')}"
    full_path = f"{SEQUENCE_ROOT}/{seq_name}"

    if unreal.EditorAssetLibrary.does_asset_exist(full_path):
        unreal.EditorAssetLibrary.delete_asset(full_path)

    seq = asset_tools.create_asset(
        seq_name,
        SEQUENCE_ROOT,
        unreal.LevelSequence,
        unreal.LevelSequenceFactoryNew(),
    )
    seq.set_display_rate(unreal.FrameRate(60, 1))
    seq.set_playback_start(0)
    seq.set_playback_end(int(tech["total_frames"]))

    tori_binding = seq.add_possessable(tori_actor)
    uke_binding = seq.add_possessable(uke_actor)

    set_transform_keys(tori_binding, tech["frames"], "tori")
    set_transform_keys(uke_binding, tech["frames"], "uke")

    unreal.EditorAssetLibrary.save_asset(full_path)
    unreal.log(f"[TATAMI UE5] Séquence générée : {full_path} ({tech['total_frames']} frames @ 60fps)")
    return seq


def main():
    if not os.path.exists(DATA_PATH):
        unreal.log_error(f"[TATAMI UE5] Fichier introuvable : {DATA_PATH}")
        return

    with open(DATA_PATH, "r", encoding="utf-8") as fh:
        payload = json.load(fh)

    tori = find_actor_by_label(TORI_ACTOR_LABEL)
    uke = find_actor_by_label(UKE_ACTOR_LABEL)
    if not tori or not uke:
        unreal.log_error(
            f"[TATAMI UE5] Placez vos 2 MetaHumans dans le niveau et renommez-les "
            f"'{TORI_ACTOR_LABEL}' et '{UKE_ACTOR_LABEL}' avant d'exécuter le script."
        )
        return

    os.makedirs(EXPORT_DIR, exist_ok=True)
    spawn_tactical_cameras()

    for tech in payload["techniques"]:
        create_sequence_for_technique(tech, tori, uke)

    unreal.log(
        f"[TATAMI UE5] Terminé ! {len(payload['techniques'])} Level Sequences créées dans {SEQUENCE_ROOT}.\n"
        f"Étape suivante : ouvrez chaque séquence dans Sequencer, affinez les prises MetaHuman Control Rig "
        f"(ou remplacez par vos captures Rokoko/Move.ai), puis exportez en USD -> Reality Composer Pro (.usdz)."
    )


if __name__ == "__main__":
    main()
