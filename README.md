# TATAMI — Application iOS d'Apprentissage du JJB en 3D

**TATAMI** est une application iOS native (SwiftUI + RealityKit) au design futuriste **Apple Spatial / Liquid Glass**, conçue pour enseigner le Jiu-Jitsu Brésilien **de la Ceinture Blanche à la Ceinture Noire** (Gi & No-Gi) grâce à une visualisation 3D réaliste consultable sous tous les angles.

## Points Forts

- **Programme Progressif Complet (Ceinture Blanche → Ceinture Noire)** : techniques structurées de la difficulté `1/10` (Langouste, Upa, Mata Leão) jusqu'à `10/10` (Berimbolo, Inside Heel Hook, Flying Armbar, Matrix Back Take), en **Gi** et **No-Gi**.
- **Studio 3D Multi-Angles à 360° (`RealityKit`)** :
  - Orbite libre 360° fluide à 120 Hz, zoom sur les grips, recentrage double-tap et **6 angles tactiques instantanés** (*360° Libre*, *Aérien*, *Ras du Sol*, *Focus Grips*, *Profil*, *Vue Tori*).
  - Double rig anatomique PBR articulé (`AnatomicalFighterRig`) avec bascule **Gi (kimono + ceinture dynamique) / No-Gi (rashguard)** en temps réel.
  - **Mode Transparence / Anatomie (X-Ray)** pour lire clairement les saisies cachées derrière le partenaire.
  - **Surcouches Biomécaniques 3D** : anneaux spatiaux de grips et vecteurs de force / leviers.
  - **Contrôle Cinématique** : lecture/pause, ralenti `0.25x → 1.5x`, scrubbing continu image par image, boucle sur une étape et mode **Miroir Gauche/Droite**.
- **Physique Anti-Collision 3D & Mouvement Humain Biomécanique** :
  - `PhysicsCollisionSolver` : solveur temps réel capsule-vs-capsule + Cinématique Inverse amortie (DLS-IK) garantissant 0 pénétration dans le tatami et zéro traversée inter-combattants.
  - `HumanMotionEngine` : splines C1 Catmull-Rom continues, chaîne cinétique organique (tête → hanches → membres), latence réactive d'Uke, Grip IK analytique 2-os et respiration vitale.
- **Pipeline Humains Photoréalistes & Unreal Engine 5 (`MetaHuman` → `.usdz`)** :
  - `PhotorealisticHumanLoader` + `MocapAssetLoader` pour charger directement vos athlètes photoréalistes et captures *Rokoko / Move.ai / UE5* en `.usdz`.
  - Kit d'automatisation clé en main dans [`unreal-pipeline/`](unreal-pipeline/README_UE5_METAHUMAN.md) (400 frames pré-calculées + script Python UE 5.4+ générant les 16 Level Sequences & 6 caméras).
- **Prototype 3D WebGL2 Interactif Inclus** : ouvrez [`web-prototype/index.html`](web-prototype/index.html) dans n'importe quel navigateur moderne pour tester le moteur 3D GPU-skinned, le solveur anti-collision et l'interface Apple Liquid Glass immédiatement sans Mac.

## Architecture du Projet

```
jjb_app/
├── project.yml                      # Configuration XcodeGen (génère TATAMI.xcodeproj)
├── Package.swift                    # SwiftPM pour TATAMICore & tests unitaires
├── TATAMI/
│   ├── App/                         # Point d'entrée SwiftUI & coque de navigation
│   ├── DesignSystem/                # Tokens Apple Liquid Glass, badges ceintures, composants
│   ├── Models/                      # BeltRank, Technique, SkeletonPose, PhysicsCollisionSolver, HumanMotionEngine, CurriculumRepository
│   ├── Engine3D/                    # RealityKit Viewport, AnatomicalFighterRig, PhotorealisticHumanLoader, MocapAssetLoader, CameraRig, Biomechanics
│   ├── ViewModels/                  # CurriculumViewModel, TechniqueStudioViewModel (@Observable)
│   ├── Views/                       # Explore, Studio 3D, CoachingSheet, Progression
│   └── Resources/Assets/            # Guides pipeline USDZ Motion Capture & doubles numériques MetaHuman
├── Tests/TATAMITests/               # Tests unitaires (curriculum, interpolation, miroir, anti-collision 3D)
├── unreal-pipeline/                 # Script Python UE 5.4+ MetaHuman + 400 keyframes JSON + guide USDZ
└── web-prototype/index.html         # Prototype interactif WebGL2 autonome (GPU-skinned, zéro dépendance 3D)
```

## Ouvrir et Compiler sur Mac (Xcode 16+ / iOS 17+)

1. Installez [XcodeGen](https://github.com/yonaskolb/XcodeGen) si nécessaire :
   ```bash
   brew install xcodegen
   ```
2. Générez le projet Xcode depuis la racine du dépôt :
   ```bash
   xcodegen generate
   open TATAMI.xcodeproj
   ```
3. Sélectionnez un simulateur iPhone 16 Pro / iPad Pro ou un appareil physique iOS 17+ et lancez avec `⌘R`.
4. Pour exécuter les tests unitaires SwiftPM :
   ```bash
   swift test
   ```
