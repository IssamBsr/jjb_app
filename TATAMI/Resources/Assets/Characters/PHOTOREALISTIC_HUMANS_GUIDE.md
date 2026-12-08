# Guide Personnages Humains Photoréalistes (« Doubles Numériques ») — TATAMI iOS

L'architecture 3D de **TATAMI** fonctionne sur deux niveaux de réalisme complémentaires :

1. **Rendu Humain Skinned Intégré (Zéro asset externe)** : personnages anatomiques continus (peau à diffusion sous-cutanée SSS, visage sculpté avec yeux brillants, mains à 5 doigts, kimono tissé *Pearl-Weave* / rashguard No-Gi) animés avec notre solveur anti-collision temps réel.
2. **Doubles Numériques Photoréalistes (`.usdz` / `.reality` dans Xcode)** : pour un rendu littéralement indiscernable d'un vrai humain filmé (pores micro-peau 4K, vrais cheveux/barbe, plis de kimono simulés, anatomie scannée).

## Comment intégrer vos athlètes photoréalistes en 3 étapes (Sans modifier le code)

[`PhotorealisticHumanLoader`](../../Engine3D/PhotorealisticHumanLoader.swift) détecte automatiquement les fichiers suivants dès qu'ils sont placés dans ce dossier et ajoutés au bundle Xcode :

- `tori_gi_human.usdz` / `uke_gi_human.usdz` (athlètes en kimono JJB)
- `tori_nogi_human.usdz` / `uke_nogi_human.usdz` (athlètes en rashguard & fight shorts)

### Sources recommandées pour créer vos 2 athlètes photoréalistes

| Outil | Niveau de réalisme | Export vers TATAMI |
|---|---|---|
| **Unreal MetaHuman** + Blender / Reality Composer Pro | Cinéma / Indiscernable d'un vrai humain | Export FBX/GLB → conversion `.usdz` (textures 2K/4K, SSS activé dans MaterialX) |
| **Reallusion Character Creator 4 (CC4)** | Photoréaliste AAA + kimono Marvelous Designer | Export direct USD/USDZ avec squelette humanoïde standard |
| **Blender + Human Generator / MakeHuman** | Très réaliste, open-source / rapide | Rig Mixamo ou ARKit (`hips_joint`, `spine_3_joint`, `head_joint`...) → Export `.usdz` |

### Compatibilité Squelette Automatique

[`PhotorealisticHumanLoader`](../../Engine3D/PhotorealisticHumanLoader.swift) mappe automatiquement :
- Les squelettes **Apple ARKit / RealityKit** (`hips_joint`, `left_shoulder_1_joint`, `left_forearm_joint`, etc.)
- Les squelettes **Mixamo / Blender** (`mixamorig:Hips`, `mixamorig:LeftArm`, `mixamorig:LeftUpLeg`, etc.)
- Les squelettes **MetaHuman / UE5** (`pelvis`, `spine_01`, `upperarm_l`, `thigh_l`, etc.)

Toutes les **16+ techniques**, les **6 angles de caméra 360°**, le **ralenti 0.25x**, le **mode Miroir** et le **solveur anti-collision 3D** pilotent instantanément vos modèles photoréalistes.
