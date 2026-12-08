# Pipeline Unreal Engine 5 (MetaHuman) → TATAMI iOS (`.usdz`)

Ce dossier contient le **kit complet d'automatisation Unreal Engine 5** prêt à exécuter sur votre Mac ou PC équipé d'UE 5.4+.

## Contenu

- [`data/tatami_bjj_keyframes.json`](data/tatami_bjj_keyframes.json) : les **16 techniques progressives** (Blanche → Noire, **400 keyframes pré-résolues** à 60 fps, zéro traversée inter-combattants, contact tatami exact, coordonnées converties en **centimètres Z-up UE5**).
- [`scripts/tatami_ue5_generate_sequences.py`](scripts/tatami_ue5_generate_sequences.py) : script Python exécutable en 1 clic dans l'éditeur UE5 qui crée automatiquement les 16 *Level Sequences* et les 6 *CineCameraActors* tactiques.

## Workflow complet en 4 étapes

### 1. Préparer vos 2 athlètes photoréalistes (MetaHuman)
1. Ouvrez **Unreal Engine 5.4+** (projet vierge *Film / Architecture* ou *Games*).
2. Activez dans *Edit → Plugins* :
   - `Python Editor Script Plugin`
   - `Sequencer Scripting`
   - `Control Rig`
   - `USD Importer`
3. Importez 2 athlètes via **Quixel Bridge → MetaHumans** (gratuit), habillez-les en Gi / No-Gi (Marvelous Designer / Chaos Cloth) et placez-les sur un tatami centré à `(0, 0, 0)`.
4. Dans l'Outliner, renommez les deux acteurs :
   - `TATAMI_Tori` (attaquant)
   - `TATAMI_Uke` (partenaire)

### 2. Générer automatiquement les 16 séquences JJB
Dans Unreal Engine 5 :
- Menu **Tools → Execute Python Script…**
- Sélectionnez `unreal-pipeline/scripts/tatami_ue5_generate_sequences.py`.
- Les 16 séquences (`LS_shrimp_hip_escape` → `LS_matrix_back_take`) et les 6 caméras tactiques sont créées dans `/Game/TATAMI/Sequences/`.

### 3. Finition photoréaliste (Control Rig / Motion Capture + Chaos Cloth)
- **Option Rapide** : peaufinez les saisies de mains/doigts dans **MetaHuman Control Rig** directement sur nos séquences générées.
- **Option Studio Réel** : appliquez vos captures **Rokoko Smartsuit / Move.ai** sur `TATAMI_Tori` et `TATAMI_Uke` grâce au retargeter IK UE5, puis lancez la simulation de plis **Chaos Cloth** sur le kimono.

### 4. Exporter vers votre app iOS TATAMI (`.usdz`)
1. Dans UE5 Sequencer : **File → Export to USD** (`60 fps`, squelette + géométrie + matériaux PBR).
2. Sur Mac, ouvrez le fichier `.usd` dans **Reality Composer Pro** (inclus avec Xcode 16) et exportez en **`.usdz`** en utilisant les noms exacts de `usdz_filename` (ex. `white_armbar_closed_guard.usdz`, `white_rear_naked_choke.usdz`…).
3. Glissez les fichiers `.usdz` dans `TATAMI/Resources/Assets/Mocap/` dans Xcode : [`MocapAssetLoader`](../TATAMI/Engine3D/MocapAssetLoader.swift) les charge automatiquement en haute fidélité sur iPhone / iPad !
