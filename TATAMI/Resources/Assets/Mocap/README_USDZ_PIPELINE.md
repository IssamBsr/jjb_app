# Pipeline Motion Capture 3D (.usdz / .reality) — TATAMI

Ce dossier accueille les animations Motion Capture haute fidélité destinées au moteur `RealityKit` (`MocapAssetLoader.swift`).

## Fonctionnement Hybride (Zéro friction)

Chaque `Technique` définit un `MocapAssetReference` (ex. `white_armbar_closed_guard.usdz`).
1. Au chargement dans `TatamiRealityView`, `MocapAssetLoader` vérifie si le fichier `.usdz` existe dans le bundle iOS.
2. **S'il est présent** : le modèle photoréaliste + animation squelettique 60 fps sont chargés nativement par RealityKit et pilotés directement par la timeline (`0.25x` → `1.5x`, scrubbing image par image).
3. **S'il est absent** : TATAMI bascule automatiquement et sans couture sur `AnatomicalFighterRig` (double personnage anatomique PBR articulé).

## Spécifications d'Export (Blender / Rokoko / OptiTrack / Cascadeur)

- **Format** : `.usdz` (USD Binary + textures PBR compressées ASTC/JPEG) ou `.reality` via **Reality Composer Pro**.
- **Échelle** : `1 unité = 1 mètre` (hauteur moyenne pratiquant : `1.78 m`), axe vertical `+Y`, sol tatami à `Y = 0.0`.
- **Origine** : Centre du duel Tori/Uke à `(0, 0, 0)` pour garantir l'alignement des 6 presets caméra (`CameraRigController`).
- **Fréquence** : `60 fps` (interpolation fluide sur écrans ProMotion 120 Hz).
- **Matériaux PBR recommandés** :
  - Peau : `Subsurface` subtil, `Roughness 0.48–0.56`, normal map haute définition.
  - Kimono (Gi) : normal map grain de riz (`Pearl Weave`), `Roughness 0.85`, tissu simulé (Marvelous Designer / Cloth Sim).
  - Rashguard (No-Gi) : `Roughness 0.38–0.44`, micro-spécularité élasthanne.
- **Convention de nommage des fichiers** :
  - `white_shrimp_hip_escape.usdz`
  - `white_upa_bridge_roll.usdz`
  - `white_rear_naked_choke.usdz`
  - `white_scissor_sweep.usdz`
  - `white_armbar_closed_guard.usdz`
  - `blue_triangle_choke.usdz`
  - `blue_knee_cut_pass.usdz`
  - `blue_kimura_side_control.usdz`
  - `blue_cross_collar_choke.usdz`
  - `purple_omoplata.usdz`
  - `purple_darce_choke.usdz`
  - `purple_dlr_back_take.usdz`
  - `brown_berimbolo.usdz`
  - `brown_inside_heel_hook.usdz`
  - `black_flying_armbar.usdz`
  - `black_matrix_back_take.usdz`
