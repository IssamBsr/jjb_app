import Foundation
import simd

/// Référentiel complet et progressif des techniques de Jiu-Jitsu Brésilien,
/// de la Ceinture Blanche (niveau 1/10) jusqu'à la Ceinture Noire (niveau 10/10), en Gi et No-Gi.
public enum CurriculumRepository {

    public static let allTechniques: [Technique] = [
        // =========================================================================
        // MARK: - CEINTURE BLANCHE (Fondamentaux — Difficulté 1 à 3)
        // =========================================================================
        Technique(
            id: "shrimp-hip-escape",
            name: "Fuite de Hanches (Langouste)",
            japaneseName: "Ebi",
            belt: .white,
            difficulty: 1,
            discipline: .both,
            category: .fundamentals,
            startingPosition: "Dos au sol sous contrôle latéral",
            endingPosition: "Récupération de garde fermée ou ouverte",
            summary: "Le mouvement biomécanique fondamental de tout le JJB : créer de l'espace en pivotant sur l'épaule et en reculant les hanches loin de la pression adverse.",
            keyDetails: [
                "Gardez les cadres (frames) avant-bras sur la gorge et la hanche d'Uke sans tendre les bras.",
                "Poussez sur le pied extérieur pour basculer sur le flanc, jamais dos à plat.",
                "Reculez le bassin en arc de cercle pour libérer l'espace nécessaire au genou inférieur."
            ],
            commonMistakes: [
                "Pousser avec les bras tendus au lieu de déplacer son propre bassin.",
                "Rester avec les deux omoplates collées au tatami.",
                "Oublier d'insérer immédiatement le genou bouclier dans l'espace créé."
            ],
            counters: ["Pression épaule (Crossface) bloquant la rotation cervicale", "Transition Nord-Sud"],
            followUps: ["Récupération Garde Fermée", "Half Guard avec Knee Shield", "Renversement Ciseau"],
            targetAnatomy: "Bassin, chaîne latérale & cadres d'avant-bras",
            recommendedCamera: .freeOrbit,
            mocapAsset: MocapAssetReference(usdzFileName: "white_shrimp_hip_escape.usdz", durationSeconds: 3.6),
            phases: [
                TechniquePhase(
                    id: "shrimp-1", index: 0, title: "Cadres & Posture",
                    instruction: "Positionnez l'avant-bras supérieur en cadre devant le cou d'Uke et l'autre main sur sa hanche.",
                    biomechanicalCue: "Alignez les os de l'avant-bras en structure rigide plutôt que de forcer musculairement.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [-0.12, 0.14, 0.00], rootRotation: [-90, 0, 0],
                            spine: [6, 0, 0], chest: [8, 0, 0], head: [16, -14, 0],
                            leftShoulder: [-64, 14, -22], leftElbow: 86,
                            rightShoulder: [-78, -22, 34], rightElbow: 88,
                            leftHip: [-56, 0, -14], leftKnee: 104, rightHip: [-56, 0, 14], rightKnee: 104
                        ),
                        uke: FighterPose(
                            rootPosition: [0.46, 0.44, -0.18], rootRotation: [38, -90, 0],
                            spine: [14, 0, 0], chest: [16, 0, 0], head: [-12, 0, 0],
                            leftShoulder: [-56, 16, -24], leftElbow: 72,
                            rightShoulder: [-56, -16, 24], rightElbow: 72,
                            leftHip: [-26, 0, -20], leftKnee: 114, rightHip: [-26, 0, 20], rightKnee: 114
                        )
                    ),
                    grips: [
                        GripMarker(id: "g1", label: "Cadre cou / clavicule", worldPosition: [0.15, 0.36, -0.18]),
                        GripMarker(id: "g2", label: "Cadre hanche", worldPosition: [0.22, 0.28, 0.12])
                    ],
                    forceVectors: [
                        ForceVector(id: "f1", label: "Stabilisation cadres", origin: [0.08, 0.30, -0.10], direction: [0.35, 0.15, 0])
                    ]
                ),
                TechniquePhase(
                    id: "shrimp-2", index: 1, title: "Pont & Pivot Latéral",
                    instruction: "Effectuez un micro-pont sur les pieds pour alléger le poids d'Uke et pivotez sur votre flanc.",
                    biomechanicalCue: "L'extension de hanche crée un vide d'une fraction de seconde sous le centre de gravité d'Uke.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [-0.22, 0.22, 0.04], rootRotation: [-84, 0, -48],
                            spine: [10, 0, 8], chest: [12, 0, 8], head: [18, -18, 0],
                            leftShoulder: [-76, 18, -16], leftElbow: 78,
                            rightShoulder: [-82, -18, 30], rightElbow: 84,
                            leftHip: [-42, 0, -10], leftKnee: 90, rightHip: [-48, 0, 14], rightKnee: 96
                        ),
                        uke: FighterPose(
                            rootPosition: [0.48, 0.46, -0.18], rootRotation: [32, -90, 0],
                            spine: [12, 0, 0], chest: [14, 0, 0], head: [-10, 0, 0],
                            leftShoulder: [-54, 14, -24], leftElbow: 70,
                            rightShoulder: [-54, -14, 24], rightElbow: 70,
                            leftHip: [-26, 0, -20], leftKnee: 114, rightHip: [-26, 0, 20], rightKnee: 114
                        )
                    ),
                    grips: [GripMarker(id: "g3", label: "Appui pied moteur", worldPosition: [-0.28, 0.06, 0.48])],
                    forceVectors: [
                        ForceVector(id: "f2", label: "Impulsion bassin", origin: [-0.05, 0.22, 0.02], direction: [-0.45, 0.22, 0.10])
                    ]
                ),
                TechniquePhase(
                    id: "shrimp-3", index: 2, title: "Recul du Bassin",
                    instruction: "Tendez la jambe d'appui pour projeter vos hanches en arrière en formant un C avec le buste.",
                    biomechanicalCue: "Les épaules restent ancrées pendant que le bassin recule de 35 à 50 cm.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [-0.54, 0.16, 0.16], rootRotation: [-88, -16, -72],
                            spine: [22, 0, 12], chest: [20, 0, 12], head: [18, -20, 0],
                            leftShoulder: [-84, 14, -14], leftElbow: 48,
                            rightShoulder: [-78, -14, 22], rightElbow: 52,
                            leftHip: [-86, 0, -16], leftKnee: 104, rightHip: [-26, 0, 12], rightKnee: 38
                        ),
                        uke: FighterPose(
                            rootPosition: [0.42, 0.46, -0.18], rootRotation: [24, -90, 0],
                            spine: [16, 0, 0], chest: [16, 0, 0], head: [-8, 0, 0],
                            leftShoulder: [-58, 14, -22], leftElbow: 68,
                            rightShoulder: [-58, -14, 22], rightElbow: 68,
                            leftHip: [-26, 0, -20], leftKnee: 114, rightHip: [-26, 0, 20], rightKnee: 114
                        )
                    ),
                    grips: [GripMarker(id: "g4", label: "Espace libéré", worldPosition: [-0.04, 0.22, 0.12])],
                    forceVectors: [
                        ForceVector(id: "f3", label: "Recul latéral des hanches", origin: [-0.15, 0.18, 0.06], direction: [-0.55, 0, 0.18])
                    ]
                ),
                TechniquePhase(
                    id: "shrimp-4", index: 3, title: "Insertion du Genou & Garde",
                    instruction: "Glissez le genou inférieur entre vous et Uke, puis refermez la garde autour de sa taille.",
                    biomechanicalCue: "Le tibia agit comme un coin mécanique qui empêche le retour de la pression.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [-0.48, 0.14, 0.14], rootRotation: [-90, -52, -18],
                            spine: [14, 0, 0], chest: [14, 0, 0], head: [18, 0, 0],
                            leftShoulder: [-64, 16, -24], leftElbow: 66,
                            rightShoulder: [-64, -16, 24], rightElbow: 66,
                            leftHip: [-74, 0, -24], leftKnee: 96, rightHip: [-62, 0, 28], rightKnee: 90
                        ),
                        uke: FighterPose(
                            rootPosition: [0.36, 0.46, -0.14], rootRotation: [10, -120, 0],
                            spine: [14, 0, 0], chest: [12, 0, 0], head: [6, 0, 0],
                            leftShoulder: [-46, 12, -24], leftElbow: 60,
                            rightShoulder: [-46, -12, 24], rightElbow: 60,
                            leftHip: [-26, 0, -18], leftKnee: 114, rightHip: [-26, 0, 18], rightKnee: 114
                        )
                    ),
                    grips: [GripMarker(id: "g5", label: "Genou bouclier", worldPosition: [-0.10, 0.30, 0.04])],
                    forceVectors: [
                        ForceVector(id: "f4", label: "Insertion du genou", origin: [-0.28, 0.20, 0.14], direction: [0.42, 0.18, -0.15])
                    ]
                )
            ]
        ),

        Technique(
            id: "upa-bridge-roll",
            name: "Pont et Roule (Upa)",
            japaneseName: "Upa",
            belt: .white,
            difficulty: 1,
            discipline: .both,
            category: .escape,
            startingPosition: "Sous la position Montée (Full Mount)",
            endingPosition: "Dans la garde fermée d'Uke (au-dessus)",
            summary: "L'échappement classique de la montée : éliminer simultanément un bras et un pied du même côté avant de projeter son partenaire par-dessus l'épaule.",
            keyDetails: [
                "Bloquez impérativement un bras (coude ou poignet) ET la cheville du même côté pour supprimer les bases d'Uke.",
                "Pontez verticalement vers le plafond avant de tourner sur l'épaule.",
                "Maintenez les coudes près du corps dès le départ pour éviter la clé de bras."
            ],
            commonMistakes: [
                "Rouler sur le côté sans avoir d'abord ponté verticalement.",
                "Oublier de bloquer le pied d'Uke, lui permettant de poster sa jambe.",
                "Tendre les bras vers le haut pour pousser le torse."
            ],
            counters: ["Montée haute (High Mount)", "S-Mount → Armbar"],
            followUps: ["Posture en Garde Fermée", "Passage Genou sur le Ventre"],
            targetAnatomy: "Chaîne postérieure (fessiers/hanches) & base latérale d'Uke",
            recommendedCamera: .leftProfile,
            mocapAsset: MocapAssetReference(usdzFileName: "white_upa_bridge_roll.usdz", durationSeconds: 3.8),
            phases: [
                TechniquePhase(
                    id: "upa-1", index: 0, title: "Piégeage du Bras & du Pied",
                    instruction: "Saisissez le bras droit d'Uke contre votre poitrine et bloquez sa cheville droite avec votre pied gauche.",
                    biomechanicalCue: "Supprimer les deux appuis d'un même côté annule toute résistance latérale.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.14, 0], rootRotation: [-90, 0, 0],
                            spine: [4, 0, 0], chest: [6, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-76, 22, -22], leftElbow: 94,
                            rightShoulder: [-68, -20, 24], rightElbow: 92,
                            leftHip: [-64, 0, -12], leftKnee: 114, rightHip: [-64, 0, 12], rightKnee: 114
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.50, -0.02], rootRotation: [8, 180, 0],
                            spine: [16, 0, 0], chest: [14, 0, 0], head: [10, 0, 0],
                            leftShoulder: [-46, 14, -28], leftElbow: 68,
                            rightShoulder: [-56, -16, 24], rightElbow: 76,
                            leftHip: [-24, 0, -36], leftKnee: 116, rightHip: [-24, 0, 36], rightKnee: 116
                        )
                    ),
                    grips: [
                        GripMarker(id: "upa-g1", label: "Contrôle poignet/coude", worldPosition: [-0.16, 0.34, -0.14]),
                        GripMarker(id: "upa-g2", label: "Blocage cheville", worldPosition: [-0.24, 0.10, 0.32])
                    ],
                    forceVectors: [
                        ForceVector(id: "upa-f1", label: "Compression du bras", origin: [-0.16, 0.36, -0.14], direction: [0.22, -0.18, 0.05])
                    ]
                ),
                TechniquePhase(
                    id: "upa-2", index: 1, title: "Pont Explosif (Bridge)",
                    instruction: "Poussez violemment dans vos talons pour projeter les hanches vers le plafond et charger le poids d'Uke sur vos épaules.",
                    biomechanicalCue: "Direction du pont : 80% vertical, 20% diagonal par-dessus votre épaule gauche.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.36, 0.00], rootRotation: [-76, 0, -16],
                            spine: [-14, 0, 0], chest: [-10, 0, 0], head: [16, -14, 0],
                            leftShoulder: [-78, 24, -18], leftElbow: 96,
                            rightShoulder: [-72, -22, 20], rightElbow: 94,
                            leftHip: [-26, 0, -12], leftKnee: 86, rightHip: [-26, 0, 12], rightKnee: 86
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.10, 0.72, -0.10], rootRotation: [18, 180, 26],
                            spine: [14, 0, 0], chest: [12, 0, 0], head: [8, 0, 0],
                            leftShoulder: [-44, 10, -28], leftElbow: 66,
                            rightShoulder: [-62, -10, 22], rightElbow: 78,
                            leftHip: [-24, 0, -36], leftKnee: 112, rightHip: [-24, 0, 36], rightKnee: 112
                        )
                    ),
                    grips: [GripMarker(id: "upa-g3", label: "Poussée talons", worldPosition: [0.05, 0.05, 0.44])],
                    forceVectors: [
                        ForceVector(id: "upa-f2", label: "Extension hanches", origin: [0, 0.38, 0.02], direction: [-0.20, 0.58, -0.12])
                    ]
                ),
                TechniquePhase(
                    id: "upa-3", index: 2, title: "Bascule par-dessus l'Épaule",
                    instruction: "Tournez le regard au-dessus de votre épaule gauche et suivez l'élan pour renverser Uke sur le dos.",
                    biomechanicalCue: "La tête guide la rotation de toute la colonne vertébrale.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.18, 0.48, -0.06], rootRotation: [24, 140, -24],
                            spine: [14, 0, 0], chest: [14, 0, 0], head: [8, -16, 0],
                            leftShoulder: [-54, 18, -26], leftElbow: 74,
                            rightShoulder: [-54, -18, 26], rightElbow: 74,
                            leftHip: [-34, 0, -24], leftKnee: 104, rightHip: [-30, 0, 26], rightKnee: 102
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.38, 0.22, -0.04], rootRotation: [-72, 180, 52],
                            spine: [10, 0, 0], chest: [10, 0, 0], head: [12, 0, 0],
                            leftShoulder: [-48, 14, -28], leftElbow: 68,
                            rightShoulder: [-54, -14, 24], rightElbow: 74,
                            leftHip: [-44, 0, -22], leftKnee: 88, rightHip: [-44, 0, 22], rightKnee: 88
                        )
                    ),
                    grips: [],
                    forceVectors: [
                        ForceVector(id: "upa-f3", label: "Couple de rotation", origin: [-0.22, 0.42, 0], direction: [-0.48, -0.25, 0])
                    ]
                ),
                TechniquePhase(
                    id: "upa-4", index: 3, title: "Stabilisation au-dessus",
                    instruction: "Terminez redressé entre les jambes d'Uke avec une posture solide, mains sur ses hanches.",
                    biomechanicalCue: "Dos droit, centre de gravité bas sur les talons pour prévenir immédiatement un triangle.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [-0.34, 0.46, -0.46], rootRotation: [6, 0, 0],
                            spine: [10, 0, 0], chest: [8, 0, 0], head: [8, 0, 0],
                            leftShoulder: [-44, 12, -24], leftElbow: 54,
                            rightShoulder: [-44, -12, 24], rightElbow: 54,
                            leftHip: [-24, 0, -18], leftKnee: 114, rightHip: [-24, 0, 18], rightKnee: 114
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.34, 0.14, 0.16], rootRotation: [-90, 180, 0],
                            spine: [10, 0, 0], chest: [10, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-54, 16, -24], leftElbow: 74,
                            rightShoulder: [-54, -16, 24], rightElbow: 74,
                            leftHip: [-46, 0, -32], leftKnee: 78, rightHip: [-46, 0, 32], rightKnee: 78
                        )
                    ),
                    grips: [GripMarker(id: "upa-g4", label: "Mains sur les hanches", worldPosition: [-0.32, 0.24, -0.05])],
                    forceVectors: []
                )
            ]
        ),

        Technique(
            id: "rear-naked-choke",
            name: "Étranglement Arrière (Mata Leão)",
            japaneseName: "Hadaka-Jime",
            belt: .white,
            difficulty: 2,
            discipline: .both,
            category: .submission,
            startingPosition: "Prise de dos (Back Control) avec ceinture de sécurité",
            endingPosition: "Soumission par étranglement sanguin bilatéral",
            summary: "La soumission au taux de finition le plus élevé en compétition Gi, No-Gi et MMA : compression symétrique des deux artères carotides depuis le dos.",
            keyDetails: [
                "Alignez le pli du coude exactement sous le menton d'Uke pour comprimer les carotides et non la trachée.",
                "Cachez la main libre derrière la tête d'Uke (sans lever le coude) pour empêcher la défense à deux mains.",
                "Terminez en gonflant la poitrine et en rapprochant vos deux coudes l'un vers l'autre."
            ],
            commonMistakes: [
                "Tirer vers l'arrière au lieu de comprimer latéralement les coudes.",
                "Laisser la main arrière exposée devant le front d'Uke.",
                "Croiser les chevilles devant les hanches d'Uke (risque de clé de cheville)."
            ],
            counters: ["Combat de mains 2-contre-1 sur le bras étrangleur", "Glisser les épaules au sol côté sous-aisselle"],
            followUps: ["Armbar depuis le dos", "Body Triangle", "Bow and Arrow Choke (Gi)"],
            targetAnatomy: "Artères carotides bilatérales (étranglement sanguin)",
            recommendedCamera: .gripsCloseUp,
            mocapAsset: MocapAssetReference(usdzFileName: "white_rear_naked_choke.usdz", durationSeconds: 4.0),
            phases: [
                TechniquePhase(
                    id: "rnc-1", index: 0, title: "Contrôle Ceinture de Sécurité",
                    instruction: "Placez vos deux crochets à l'intérieur des cuisses d'Uke et verrouillez le Seatbelt (un bras par-dessus l'épaule, un sous l'aisselle).",
                    biomechanicalCue: "Collez votre poitrine aux omoplates d'Uke : zéro espace dorsal.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.15, -0.08], rootRotation: [-8, 0, 0],
                            spine: [8, 0, 0], chest: [10, 0, 0], head: [8, 14, -10],
                            leftShoulder: [-64, 28, -28], leftElbow: 86,
                            rightShoulder: [-84, -24, 32], rightElbow: 92,
                            leftHip: [-86, 0, -38], leftKnee: 56, rightHip: [-86, 0, 38], rightKnee: 56
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.14, 0.28], rootRotation: [-4, 0, 0],
                            spine: [12, 0, 0], chest: [12, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-44, 24, -22], leftElbow: 104,
                            rightShoulder: [-44, -24, 22], rightElbow: 104,
                            leftHip: [-84, 0, -16], leftKnee: 54, rightHip: [-84, 0, 16], rightKnee: 54
                        )
                    ),
                    grips: [GripMarker(id: "rnc-g1", label: "Verrouillage Seatbelt", worldPosition: [0.02, 0.56, 0.18])],
                    forceVectors: [ForceVector(id: "rnc-f1", label: "Connexion poitrine-dos", origin: [0, 0.55, -0.18], direction: [0, 0, 0.35])]
                ),
                TechniquePhase(
                    id: "rnc-2", index: 1, title: "Passage du Bras sous le Menton",
                    instruction: "Neutralisez le bras défensif d'Uke et glissez votre avant-bras droit en lame sous son menton jusqu'à l'épaule opposée.",
                    biomechanicalCue: "Le pli du coude doit être parfaitement centré sur l'axe du menton.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.15, -0.06], rootRotation: [-10, 4, 0],
                            spine: [8, 4, 0], chest: [10, 6, 0], head: [8, 16, -12],
                            leftShoulder: [-58, 24, -30], leftElbow: 82,
                            rightShoulder: [-116, -36, 30], rightElbow: 112,
                            leftHip: [-86, 0, -38], leftKnee: 58, rightHip: [-86, 0, 38], rightKnee: 58
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.14, 0.28], rootRotation: [-4, 0, 0],
                            spine: [10, 0, 0], chest: [10, 0, 0], head: [8, -6, 0],
                            leftShoulder: [-60, 22, -20], leftElbow: 110,
                            rightShoulder: [-58, -22, 20], rightElbow: 108,
                            leftHip: [-84, 0, -16], leftKnee: 54, rightHip: [-84, 0, 16], rightKnee: 54
                        )
                    ),
                    grips: [GripMarker(id: "rnc-g2", label: "Pli du coude sous menton", worldPosition: [0.0, 0.68, 0.12])],
                    forceVectors: [ForceVector(id: "rnc-f2", label: "Glissement profond", origin: [0.22, 0.68, 0.06], direction: [-0.42, 0, 0.08])]
                ),
                TechniquePhase(
                    id: "rnc-3", index: 2, title: "Verrouillage Biceps & Nuque",
                    instruction: "Attrapez votre propre biceps gauche avec la main droite, puis glissez la main gauche derrière la nuque d'Uke.",
                    biomechanicalCue: "Gardez votre tête collée contre la tempe d'Uke pour empêcher toute rotation.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.15, -0.06], rootRotation: [-12, 2, 0],
                            spine: [6, 2, 0], chest: [8, 4, 0], head: [10, 18, -14],
                            leftShoulder: [-122, 34, -28], leftElbow: 118,
                            rightShoulder: [-118, -42, 26], rightElbow: 120,
                            leftHip: [-86, 0, -36], leftKnee: 60, rightHip: [-86, 0, 36], rightKnee: 60
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.14, 0.28], rootRotation: [-6, 0, 0],
                            spine: [8, 0, 0], chest: [8, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-72, 24, -18], leftElbow: 114,
                            rightShoulder: [-70, -24, 18], rightElbow: 112,
                            leftHip: [-84, 0, -16], leftKnee: 54, rightHip: [-84, 0, 16], rightKnee: 54
                        )
                    ),
                    grips: [
                        GripMarker(id: "rnc-g3", label: "Main sur biceps", worldPosition: [-0.14, 0.68, 0.06]),
                        GripMarker(id: "rnc-g4", label: "Paume derrière la nuque", worldPosition: [0.02, 0.76, -0.04])
                    ],
                    forceVectors: []
                ),
                TechniquePhase(
                    id: "rnc-4", index: 3, title: "Expansion & Finition",
                    instruction: "Poussez la poitrine vers l'avant, tirez les épaules en arrière et resserrez les coudes jusqu'au tap.",
                    biomechanicalCue: "Compression circonférentielle à 360° autour du cou — effort minimal, efficacité maximale.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.15, -0.10], rootRotation: [-20, 0, 0],
                            spine: [-6, 0, 0], chest: [-4, 0, 0], head: [12, 18, -16],
                            leftShoulder: [-124, 38, -24], leftElbow: 124,
                            rightShoulder: [-122, -46, 22], rightElbow: 126,
                            leftHip: [-82, 0, -36], leftKnee: 58, rightHip: [-82, 0, 36], rightKnee: 58
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.14, 0.26], rootRotation: [-12, 0, 0],
                            spine: [-4, 0, 0], chest: [-2, 0, 0], head: [18, 0, 0],
                            leftShoulder: [-78, 22, -18], leftElbow: 114,
                            rightShoulder: [-78, -22, 18], rightElbow: 114,
                            leftHip: [-82, 0, -16], leftKnee: 54, rightHip: [-82, 0, 16], rightKnee: 54
                        )
                    ),
                    grips: [GripMarker(id: "rnc-g5", label: "Compression carotides", worldPosition: [0, 0.68, 0.08])],
                    forceVectors: [
                        ForceVector(id: "rnc-f3", label: "Poussée sternum", origin: [0, 0.56, -0.18], direction: [0, 0.06, 0.36]),
                        ForceVector(id: "rnc-f4", label: "Serrage des coudes", origin: [0.18, 0.64, 0.12], direction: [-0.28, 0, -0.18])
                    ]
                )
            ]
        ),

        Technique(
            id: "scissor-sweep",
            name: "Renversement Ciseau (Scissor Sweep)",
            japaneseName: "Kani-Basami Gaeshi",
            belt: .white,
            difficulty: 2,
            discipline: .both,
            category: .sweep,
            startingPosition: "Garde Fermée (Closed Guard)",
            endingPosition: "Position Montée (Full Mount)",
            summary: "Le premier renversement fondamental depuis la garde : déséquilibre vers l'avant combiné à une action en ciseau des deux jambes pour basculer Uke directement en montée.",
            keyDetails: [
                "Sortez toujours la hanche (langouste) avant de placer votre tibia en diagonale sur le buste d'Uke.",
                "Tirez Uke vers vous pour décoller son poids de ses talons (Kuzushi) avant d'actionner le ciseau.",
                "La jambe inférieure balaye au ras du sol au niveau du genou d'Uke."
            ],
            commonMistakes: [
                "Essayer de faire le ciseau sans avoir cassé la posture d'Uke.",
                "Rester plat sur le dos au lieu de se mettre sur la hanche.",
                "Lâcher les grips pendant la montée finale."
            ],
            counters: ["Reculer le genou balayé et passer en Knee Cut", "Posture haute et ouverture de garde debout"],
            followUps: ["Montée haute", "Armbar depuis la montée", "Triangle si Uke résiste avec le bras"],
            targetAnatomy: "Ligne d'équilibre genou-épaule opposée",
            recommendedCamera: .freeOrbit,
            mocapAsset: MocapAssetReference(usdzFileName: "white_scissor_sweep.usdz", durationSeconds: 4.2),
            phases: [
                TechniquePhase(
                    id: "scis-1", index: 0, title: "Saisies & Sortie de Hanche",
                    instruction: "Contrôlez le col (ou nuque en No-Gi) et la manche opposée, ouvrez la garde et sortez vos hanches sur le côté.",
                    biomechanicalCue: "Angle de 45° sur la hanche gauche pour armer la jambe supérieure.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [-0.06, 0.15, -0.24], rootRotation: [-88, -12, -38],
                            spine: [14, 0, 6], chest: [12, 0, 8], head: [18, 0, 0],
                            leftShoulder: [-72, 16, -20], leftElbow: 72,
                            rightShoulder: [-68, -20, 22], rightElbow: 76,
                            leftHip: [-58, 0, -26], leftKnee: 88, rightHip: [-74, 0, 26], rightKnee: 96
                        ),
                        uke: FighterPose(
                            rootPosition: [0.04, 0.46, 0.46], rootRotation: [8, 180, 0],
                            spine: [14, 0, 0], chest: [12, 0, 0], head: [8, 0, 0],
                            leftShoulder: [-46, 12, -22], leftElbow: 60,
                            rightShoulder: [-46, -12, 22], rightElbow: 60,
                            leftHip: [-24, 0, -18], leftKnee: 114, rightHip: [-24, 0, 18], rightKnee: 114
                        )
                    ),
                    grips: [
                        GripMarker(id: "sc-g1", label: "Saisie col / nuque", worldPosition: [0.06, 0.66, -0.20]),
                        GripMarker(id: "sc-g2", label: "Contrôle manche / poignet", worldPosition: [-0.22, 0.44, -0.05])
                    ],
                    forceVectors: [ForceVector(id: "sc-f1", label: "Traction Kuzushi", origin: [0, 0.62, -0.18], direction: [0, -0.15, 0.42])]
                ),
                TechniquePhase(
                    id: "scis-2", index: 1, title: "Placement du Bouclier & Kuzushi",
                    instruction: "Placez le tibia droit en diagonale sur la poitrine d'Uke et tirez son poids au-dessus de vos hanches.",
                    biomechanicalCue: "Ses fesses doivent quitter ses talons : son poids est maintenant suspendu sur votre tibia.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [-0.12, 0.16, -0.24], rootRotation: [-86, -18, -54],
                            spine: [16, 0, 8], chest: [14, 0, 10], head: [18, 0, 0],
                            leftShoulder: [-78, 20, -16], leftElbow: 78,
                            rightShoulder: [-74, -22, 18], rightElbow: 82,
                            leftHip: [-36, 0, -26], leftKnee: 74, rightHip: [-88, 0, 30], rightKnee: 86
                        ),
                        uke: FighterPose(
                            rootPosition: [0.04, 0.48, 0.34], rootRotation: [18, 180, 0],
                            spine: [20, 0, 0], chest: [18, 0, 0], head: [8, 0, 0],
                            leftShoulder: [-56, 14, -22], leftElbow: 68,
                            rightShoulder: [-54, -14, 22], rightElbow: 68,
                            leftHip: [-24, 0, -20], leftKnee: 112, rightHip: [-24, 0, 20], rightKnee: 112
                        )
                    ),
                    grips: [GripMarker(id: "sc-g3", label: "Tibia diagonal sur buste", worldPosition: [0.02, 0.48, -0.02])],
                    forceVectors: [
                        ForceVector(id: "sc-f2", label: "Ciseau supérieur", origin: [0.05, 0.48, 0], direction: [-0.45, 0.12, 0]),
                        ForceVector(id: "sc-f3", label: "Fauchage genou", origin: [-0.15, 0.12, -0.08], direction: [0.45, 0, 0])
                    ]
                ),
                TechniquePhase(
                    id: "scis-3", index: 2, title: "Action Ciseau & Bascule",
                    instruction: "Fauchez le genou d'Uke avec la jambe au sol tout en poussant son torse dans le sens opposé avec la jambe haute.",
                    biomechanicalCue: "Deux forces parallèles et opposées créent un couple de rotation pur sans effort.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.14, 0.32, -0.16], rootRotation: [-42, -36, -48],
                            spine: [12, 0, 0], chest: [12, 0, 0], head: [12, 0, 0],
                            leftShoulder: [-64, 18, -22], leftElbow: 72,
                            rightShoulder: [-64, -18, 22], rightElbow: 72,
                            leftHip: [-32, 0, -28], leftKnee: 64, rightHip: [-66, 0, 30], rightKnee: 74
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.36, 0.26, 0.26], rootRotation: [-68, 165, -42],
                            spine: [12, 0, 0], chest: [12, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-46, 12, -28], leftElbow: 64,
                            rightShoulder: [-58, -12, 24], rightElbow: 74,
                            leftHip: [-44, 0, -20], leftKnee: 84, rightHip: [-44, 0, 20], rightKnee: 84
                        )
                    ),
                    grips: [],
                    forceVectors: [ForceVector(id: "sc-f4", label: "Rotation vers le dos", origin: [-0.18, 0.44, -0.06], direction: [-0.52, -0.22, 0])]
                ),
                TechniquePhase(
                    id: "scis-4", index: 3, title: "Montée Finale (Full Mount)",
                    instruction: "Suivez immédiatement l'élan du renversement en gardant le contrôle du col pour atterrir directement en position Montée.",
                    biomechanicalCue: "Genoux serrés contre les côtes d'Uke, poids transféré sur le bassin.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [-0.34, 0.50, 0.18], rootRotation: [8, 0, 0],
                            spine: [12, 0, 0], chest: [10, 0, 0], head: [10, 0, 0],
                            leftShoulder: [-44, 12, -24], leftElbow: 60,
                            rightShoulder: [-44, -12, 24], rightElbow: 60,
                            leftHip: [-24, 0, -36], leftKnee: 116, rightHip: [-24, 0, 36], rightKnee: 116
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.34, 0.14, 0.18], rootRotation: [-90, 180, 0],
                            spine: [6, 0, 0], chest: [8, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-46, 20, -24], leftElbow: 92,
                            rightShoulder: [-46, -20, 24], rightElbow: 92,
                            leftHip: [-36, 0, -12], leftKnee: 64, rightHip: [-36, 0, 12], rightKnee: 64
                        )
                    ),
                    grips: [GripMarker(id: "sc-g4", label: "Contrôle Montée", worldPosition: [-0.30, 0.42, 0.02])],
                    forceVectors: []
                )
            ]
        ),

        Technique(
            id: "armbar-closed-guard",
            name: "Clé de Bras (Armbar / Juji-Gatame)",
            japaneseName: "Ude-Hishigi-Juji-Gatame",
            belt: .white,
            difficulty: 3,
            discipline: .both,
            category: .submission,
            startingPosition: "Garde Fermée (Closed Guard)",
            endingPosition: "Hyperextension contrôlée du coude",
            summary: "L'arme emblématique de la garde fermée : isoler un bras, pivoter à 90° perpendiculairement à Uke et utiliser la puissance des hanches comme point d'appui.",
            keyDetails: [
                "Pivotez vos hanches à 90° pour voir dans l'oreille d'Uke avant de passer la jambe sur son visage.",
                "Serrez les genoux l'un contre l'autre (ne croisez pas les pieds) et pointez le pouce d'Uke vers le plafond.",
                "Levez doucement les hanches avec les talons lourds vers le sol."
            ],
            commonMistakes: [
                "Tirer le bras avec les biceps au lieu de soulever les hanches.",
                "Écarter les genoux, laissant le coude d'Uke glisser.",
                "Oublier de contrôler la posture avant d'ouvrir la garde."
            ],
            counters: ["Hitchhiker Escape (rotation du pouce)", "Stack Pass (écrasement sur les épaules)"],
            followUps: ["Triangle Choke si Uke retire le bras", "Omoplata", "Flower Sweep"],
            targetAnatomy: "Articulation du coude (hyperextension sur point d'appui pelvien)",
            recommendedCamera: .overhead,
            mocapAsset: MocapAssetReference(usdzFileName: "white_armbar_closed_guard.usdz", durationSeconds: 4.5),
            phases: [
                TechniquePhase(
                    id: "arm-1", index: 0, title: "Isolation du Bras en Diagonale",
                    instruction: "Tirez le bras droit d'Uke en travers de votre ligne médiane tout en contrôlant son épaule ou son col opposé.",
                    biomechanicalCue: "Traverser la ligne centrale empêche Uke de récupérer sa posture.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.14, -0.22], rootRotation: [-90, 0, 0],
                            spine: [10, 0, 0], chest: [12, 0, 0], head: [18, 0, 0],
                            leftShoulder: [-74, 20, -20], leftElbow: 82,
                            rightShoulder: [-72, -22, 20], rightElbow: 84,
                            leftHip: [-50, 0, -32], leftKnee: 82, rightHip: [-50, 0, 32], rightKnee: 82
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.46, 0.44], rootRotation: [10, 180, 0],
                            spine: [16, 0, 0], chest: [14, 0, 0], head: [10, 0, 0],
                            leftShoulder: [-74, 22, -16], leftElbow: 44,
                            rightShoulder: [-48, -12, 24], rightElbow: 64,
                            leftHip: [-24, 0, -18], leftKnee: 114, rightHip: [-24, 0, 18], rightKnee: 114
                        )
                    ),
                    grips: [GripMarker(id: "ab-g1", label: "Contrôle poignet & triceps", worldPosition: [-0.08, 0.36, 0.02])],
                    forceVectors: [ForceVector(id: "ab-f1", label: "Traction ligne centrale", origin: [0.10, 0.38, -0.04], direction: [-0.36, -0.05, 0.24])]
                ),
                TechniquePhase(
                    id: "arm-2", index: 1, title: "Pied sur Hanche & Pivot 90°",
                    instruction: "Posez le pied gauche sur la hanche d'Uke, montez la jambe droite haut sur son dos et pivotez perpendiculairement.",
                    biomechanicalCue: "La jambe haute sur l'omoplate coupe toute possibilité de redressement.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.24, 0.15, -0.16], rootRotation: [-88, -52, 0],
                            spine: [14, 0, 0], chest: [14, 0, 0], head: [18, 0, 0],
                            leftShoulder: [-78, 18, -18], leftElbow: 86,
                            rightShoulder: [-74, -20, 18], rightElbow: 84,
                            leftHip: [-64, 0, -26], leftKnee: 88, rightHip: [-92, 0, 26], rightKnee: 80
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.08, 0.46, 0.38], rootRotation: [14, 180, 0],
                            spine: [20, 0, 0], chest: [18, 0, 0], head: [12, 0, 0],
                            leftShoulder: [-84, 18, -14], leftElbow: 26,
                            rightShoulder: [-46, -10, 24], rightElbow: 64,
                            leftHip: [-24, 0, -18], leftKnee: 114, rightHip: [-24, 0, 18], rightKnee: 114
                        )
                    ),
                    grips: [GripMarker(id: "ab-g2", label: "Pied moteur sur hanche", worldPosition: [-0.14, 0.34, -0.18])],
                    forceVectors: [ForceVector(id: "ab-f2", label: "Rotation perpendiculaire", origin: [0.08, 0.18, 0.16], direction: [0.42, 0, -0.26])]
                ),
                TechniquePhase(
                    id: "arm-3", index: 2, title: "Passage de Jambe sur le Visage",
                    instruction: "Basculez la jambe gauche par-dessus la tête d'Uke pour plaquer son buste vers le tatami.",
                    biomechanicalCue: "Poids des ischio-jambiers vers le sol : les talons descendent vers les fesses.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.34, 0.16, 0.12], rootRotation: [-88, -88, 0],
                            spine: [12, 0, 0], chest: [12, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-76, 16, -14], leftElbow: 92,
                            rightShoulder: [-76, -16, 14], rightElbow: 92,
                            leftHip: [-86, 0, -12], leftKnee: 74, rightHip: [-92, 0, 14], rightKnee: 72
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.24, 0.46, 0.26], rootRotation: [22, 180, 0],
                            spine: [24, 0, 0], chest: [22, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-92, 8, -8], leftElbow: 10,
                            rightShoulder: [-44, -12, 26], rightElbow: 66,
                            leftHip: [-24, 0, -18], leftKnee: 114, rightHip: [-24, 0, 18], rightKnee: 114
                        )
                    ),
                    grips: [GripMarker(id: "ab-g3", label: "Pincement des genoux", worldPosition: [0.02, 0.36, -0.06])],
                    forceVectors: [ForceVector(id: "ab-f3", label: "Pression talons au sol", origin: [-0.18, 0.44, -0.06], direction: [0, -0.40, 0])]
                ),
                TechniquePhase(
                    id: "arm-4", index: 3, title: "Extension Pelvienne & Finition",
                    instruction: "Serrez les genoux, pouce d'Uke vers le haut, et élevez lentement les hanches jusqu'au tap.",
                    biomechanicalCue: "Le coude d'Uke repose juste au-dessus du pubis : 2 cm de levée suffisent.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.38, 0.26, 0.12], rootRotation: [-78, -90, 0],
                            spine: [-10, 0, 0], chest: [-8, 0, 0], head: [10, 0, 0],
                            leftShoulder: [-68, 14, -12], leftElbow: 98,
                            rightShoulder: [-68, -14, 12], rightElbow: 98,
                            leftHip: [-74, 0, -10], leftKnee: 70, rightHip: [-82, 0, 12], rightKnee: 68
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.28, 0.46, 0.26], rootRotation: [26, 180, 0],
                            spine: [26, 0, 0], chest: [24, 0, 0], head: [18, 0, 0],
                            leftShoulder: [-96, 6, -6], leftElbow: 4,
                            rightShoulder: [-42, -12, 26], rightElbow: 68,
                            leftHip: [-24, 0, -18], leftKnee: 114, rightHip: [-24, 0, 18], rightKnee: 114
                        )
                    ),
                    grips: [GripMarker(id: "ab-g4", label: "Pouce vers le ciel", worldPosition: [0.22, 0.46, -0.02])],
                    forceVectors: [
                        ForceVector(id: "ab-f4", label: "Élévation des hanches", origin: [0.16, 0.24, -0.02], direction: [0, 0.42, 0]),
                        ForceVector(id: "ab-f5", label: "Traction poignet", origin: [0.24, 0.46, -0.02], direction: [0.16, -0.30, 0])
                    ]
                )
            ]
        ),

        // =========================================================================
        // MARK: - CEINTURE BLEUE (Intermédiaire — Difficulté 4 à 5)
        // =========================================================================
        Technique(
            id: "triangle-choke",
            name: "Étranglement Triangle (Sankaku-Jime)",
            japaneseName: "Sankaku-Jime",
            belt: .blue,
            difficulty: 4,
            discipline: .both,
            category: .submission,
            startingPosition: "Garde Fermée ou Garde Ouverte",
            endingPosition: "Soumission par étranglement sanguin avec les jambes",
            summary: "L'un des étranglements les plus redoutables du JJB : piéger un bras et la tête d'Uke dans un triangle formé par vos jambes, puis couper l'angle pour fermer les carotides.",
            keyDetails: [
                "Un bras dedans, un bras dehors : poussez le bras libre vers la hanche tout en projetant vos hanches vers le ciel.",
                "Attrapez votre propre tibia (jamais le pied) pour verrouiller l'angle à 90° avant de fermer le triangle.",
                "Tirez la tête d'Uke vers le bas et serrez les genoux ensemble en pointant les orteils vers le haut."
            ],
            commonMistakes: [
                "Rester face à Uke au lieu de couper l'angle perpendiculairement.",
                "Laisser l'épaule d'Uke à l'intérieur du triangle au lieu de plaquer son cou contre sa propre épaule.",
                "Tirer son pied (risque de blessure au genou)."
            ],
            counters: ["Posture verticale rapide + pression sur les hanches", "Over-Under Stack Defense"],
            followUps: ["Armbar sur le bras piégé", "Kimura", "Omoplata"],
            targetAnatomy: "Carotide gauche (cuisse) + carotide droite (épaule d'Uke)",
            recommendedCamera: .overhead,
            mocapAsset: MocapAssetReference(usdzFileName: "blue_triangle_choke.usdz", durationSeconds: 4.6),
            phases: [
                TechniquePhase(
                    id: "tri-1", index: 0, title: "Un Bras Dedans, Un Bras Dehors",
                    instruction: "Contrôlez les deux poignets, poussez le bras gauche d'Uke vers son bassin et tirez son bras droit vers vous.",
                    biomechanicalCue: "Créez une asymétrie immédiate dans la ligne des épaules d'Uke.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.14, -0.24], rootRotation: [-90, 0, 0],
                            spine: [10, 0, 0], chest: [12, 0, 0], head: [18, 0, 0],
                            leftShoulder: [-70, 18, -20], leftElbow: 72,
                            rightShoulder: [-64, -18, 20], rightElbow: 64,
                            leftHip: [-52, 0, -30], leftKnee: 84, rightHip: [-52, 0, 30], rightKnee: 84
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.46, 0.44], rootRotation: [8, 180, 0],
                            spine: [16, 0, 0], chest: [14, 0, 0], head: [10, 0, 0],
                            leftShoulder: [-36, 8, -26], leftElbow: 48,
                            rightShoulder: [-72, -16, 18], rightElbow: 60,
                            leftHip: [-24, 0, -18], leftKnee: 114, rightHip: [-24, 0, 18], rightKnee: 114
                        )
                    ),
                    grips: [GripMarker(id: "tr-g1", label: "Contrôle poignets asymétrique", worldPosition: [0.12, 0.34, 0.0])],
                    forceVectors: [ForceVector(id: "tr-f1", label: "Ouverture de l'espace", origin: [-0.14, 0.34, 0], direction: [0, -0.10, -0.38])]
                ),
                TechniquePhase(
                    id: "tri-2", index: 1, title: "Projection des Hanches",
                    instruction: "Élevez les hanches vers le haut pour jeter votre jambe droite par-dessus la nuque d'Uke.",
                    biomechanicalCue: "Plus vos hanches montent haut, plus le triangle se ferme profondément sur la nuque.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.26, -0.16], rootRotation: [-76, 0, 0],
                            spine: [14, 0, 0], chest: [14, 0, 0], head: [20, 0, 0],
                            leftShoulder: [-74, 18, -18], leftElbow: 80,
                            rightShoulder: [-76, -20, 18], rightElbow: 84,
                            leftHip: [-74, 0, -30], leftKnee: 82, rightHip: [-104, 0, 22], rightKnee: 58
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.46, 0.38], rootRotation: [18, 180, 0],
                            spine: [22, 0, 0], chest: [20, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-30, 8, -28], leftElbow: 52,
                            rightShoulder: [-80, -20, 16], rightElbow: 70,
                            leftHip: [-24, 0, -18], leftKnee: 114, rightHip: [-24, 0, 18], rightKnee: 114
                        )
                    ),
                    grips: [GripMarker(id: "tr-g2", label: "Ischio-jambier sur nuque", worldPosition: [0.02, 0.56, -0.10])],
                    forceVectors: [ForceVector(id: "tr-f2", label: "Montée pelvienne", origin: [0, 0.24, 0.12], direction: [0, 0.44, -0.18])]
                ),
                TechniquePhase(
                    id: "tri-3", index: 2, title: "Coupe d'Angle à 90°",
                    instruction: "Posez le pied gauche sur la hanche d'Uke, tenez votre tibia droit et pivotez pour regarder dans son oreille.",
                    biomechanicalCue: "Couper l'angle élimine tout espace au niveau de l'épaule d'Uke.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [-0.22, 0.16, -0.08], rootRotation: [-86, 46, 0],
                            spine: [16, 0, 0], chest: [16, 0, 0], head: [20, 0, 0],
                            leftShoulder: [-80, 22, -16], leftElbow: 88,
                            rightShoulder: [-72, -20, 18], rightElbow: 84,
                            leftHip: [-74, 0, -24], leftKnee: 90, rightHip: [-104, 0, 12], rightKnee: 86
                        ),
                        uke: FighterPose(
                            rootPosition: [0.12, 0.46, 0.36], rootRotation: [24, 180, 0],
                            spine: [26, 0, 0], chest: [24, 0, 0], head: [20, 0, 0],
                            leftShoulder: [-28, 8, -28], leftElbow: 54,
                            rightShoulder: [-84, -26, 12], rightElbow: 78,
                            leftHip: [-24, 0, -18], leftKnee: 114, rightHip: [-24, 0, 18], rightKnee: 114
                        )
                    ),
                    grips: [GripMarker(id: "tr-g3", label: "Prise du tibia (Lock)", worldPosition: [-0.04, 0.46, -0.04])],
                    forceVectors: [ForceVector(id: "tr-f3", label: "Pivot latéral 90°", origin: [-0.10, 0.20, 0.10], direction: [-0.38, 0, -0.22])]
                ),
                TechniquePhase(
                    id: "tri-4", index: 3, title: "Verrouillage Figure-Four & Finition",
                    instruction: "Glissez le creux du genou gauche sur votre cheville droite, serrez les cuisses et abaissez la nuque d'Uke.",
                    biomechanicalCue: "Flexion dorsale des pieds (orteils vers le haut) + pincement interne des genoux.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [-0.26, 0.18, -0.04], rootRotation: [-84, 56, 0],
                            spine: [14, 0, 0], chest: [14, 0, 0], head: [20, 0, 0],
                            leftShoulder: [-84, 18, -16], leftElbow: 92,
                            rightShoulder: [-84, -18, 16], rightElbow: 92,
                            leftHip: [-86, 0, -14], leftKnee: 96, rightHip: [-100, 0, 8], rightKnee: 94
                        ),
                        uke: FighterPose(
                            rootPosition: [0.14, 0.46, 0.34], rootRotation: [28, 180, 0],
                            spine: [28, 0, 0], chest: [26, 0, 0], head: [24, 0, 0],
                            leftShoulder: [-26, 8, -28], leftElbow: 54,
                            rightShoulder: [-86, -30, 10], rightElbow: 82,
                            leftHip: [-24, 0, -18], leftKnee: 114, rightHip: [-24, 0, 18], rightKnee: 114
                        )
                    ),
                    grips: [GripMarker(id: "tr-g4", label: "Verrouillage Figure-Four", worldPosition: [-0.02, 0.48, -0.08])],
                    forceVectors: [
                        ForceVector(id: "tr-f4", label: "Compression cuisses", origin: [0.06, 0.48, -0.06], direction: [-0.26, -0.14, 0.12])
                    ]
                )
            ]
        ),

        Technique(
            id: "knee-cut-pass",
            name: "Passage Genou Glissé (Knee Cut Pass)",
            japaneseName: "Hiza-Kiri Pass",
            belt: .blue,
            difficulty: 4,
            discipline: .both,
            category: .guardPass,
            startingPosition: "Garde Ouverte / Quartier Général (Headquarters)",
            endingPosition: "Contrôle Latéral (Side Control)",
            summary: "Le passage de garde le plus polyvalent du JJB moderne : trancher la cuisse d'Uke en diagonale avec votre tibia tout en gagnant le contrôle sous-aisselle (Underhook).",
            keyDetails: [
                "Gagnez l'underhook du côté opposé AVANT de glisser le genou jusqu'au tatami.",
                "Contrôlez le coude ou le revers loin pour empêcher Uke de se tourner vers vous.",
                "Laissez glisser votre tibia en pression constante jusqu'au sol, jamais en sautant par-dessus."
            ],
            commonMistakes: [
                "Oublier l'underhook et offrir son dos à Uke.",
                "Avoir la tête trop haute, permettant à Uke d'insérer son genou bouclier.",
                "Laisser le pied arrière coincé en demi-garde."
            ],
            counters: ["Underhook + Dog Fight Sweep", "Reverse De La Riva"],
            followUps: ["Contrôle Latéral", "Montée", "D'Arce Choke", "Prise de dos"],
            targetAnatomy: "Ligne de hanche & espace sous-aisselle (Underhook)",
            recommendedCamera: .freeOrbit,
            mocapAsset: MocapAssetReference(usdzFileName: "blue_knee_cut_pass.usdz", durationSeconds: 4.0),
            phases: [
                TechniquePhase(
                    id: "kc-1", index: 0, title: "Position Headquarters",
                    instruction: "Immobilisez une jambe d'Uke entre vos cuisses, poids bas et mains sur le genou et le col/épaule.",
                    biomechanicalCue: "Centre de gravité directement au-dessus de la hanche d'Uke pour neutraliser ses crochets.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.14, 0.74, -0.58], rootRotation: [14, 0, 0],
                            spine: [18, 0, 0], chest: [16, 0, 0], head: [-8, 0, 0],
                            leftShoulder: [-58, 12, -20], leftElbow: 50,
                            rightShoulder: [-62, -12, 20], rightElbow: 54,
                            leftHip: [-36, 0, -16], leftKnee: 64, rightHip: [-42, 0, 16], rightKnee: 74
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.14, 0.22], rootRotation: [-88, 180, 0],
                            spine: [14, 0, 0], chest: [14, 0, 0], head: [20, 0, 0],
                            leftShoulder: [-54, 16, -24], leftElbow: 78,
                            rightShoulder: [-54, -16, 24], rightElbow: 78,
                            leftHip: [-56, 0, -26], leftKnee: 92, rightHip: [-44, 0, 26], rightKnee: 82
                        )
                    ),
                    grips: [GripMarker(id: "kc-g1", label: "Contrôle pantalon / genou", worldPosition: [-0.14, 0.34, 0.02])],
                    forceVectors: [ForceVector(id: "kc-f1", label: "Pression descendante", origin: [0.08, 0.64, -0.26], direction: [0, -0.36, 0.24])]
                ),
                TechniquePhase(
                    id: "kc-2", index: 1, title: "Ouverture & Underhook",
                    instruction: "Écrasez la cuisse droite d'Uke vers le sol et plongez votre bras gauche profondément sous son aisselle.",
                    biomechanicalCue: "La tête de Tori passe sous le menton d'Uke pour bloquer sa rotation.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.24, 0.56, -0.32], rootRotation: [24, -14, 0],
                            spine: [20, -8, 0], chest: [18, -10, 0], head: [-10, 0, 0],
                            leftShoulder: [-82, 18, -18], leftElbow: 60,
                            rightShoulder: [-68, -16, 20], rightElbow: 68,
                            leftHip: [-44, 0, -16], leftKnee: 88, rightHip: [-52, 0, 22], rightKnee: 98
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.04, 0.14, 0.22], rootRotation: [-88, 180, -14],
                            spine: [14, 0, 0], chest: [14, 0, 0], head: [18, 0, 0],
                            leftShoulder: [-58, 18, -22], leftElbow: 82,
                            rightShoulder: [-54, -16, 24], rightElbow: 80,
                            leftHip: [-54, 0, -28], leftKnee: 92, rightHip: [-32, 0, 34], rightKnee: 76
                        )
                    ),
                    grips: [GripMarker(id: "kc-g2", label: "Underhook profond", worldPosition: [-0.12, 0.30, 0.28])],
                    forceVectors: [ForceVector(id: "kc-f2", label: "Pénétration diagonale", origin: [0.12, 0.42, -0.10], direction: [-0.28, -0.18, 0.42])]
                ),
                TechniquePhase(
                    id: "kc-3", index: 2, title: "Glissement du Genou au Sol",
                    instruction: "Faites glisser votre genou droit en diagonale par-dessus la cuisse d'Uke jusqu'à toucher le tatami près de ses côtes.",
                    biomechanicalCue: "Tirez simultanément son bras opposé vers le haut (effet volant de voiture).",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.36, 0.46, -0.02], rootRotation: [32, -52, 0],
                            spine: [18, -10, 0], chest: [16, -10, 0], head: [-10, 0, 0],
                            leftShoulder: [-76, 20, -18], leftElbow: 70,
                            rightShoulder: [-68, -18, 22], rightElbow: 74,
                            leftHip: [-26, 0, -20], leftKnee: 104, rightHip: [-42, 0, 26], rightKnee: 112
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.10, 0.14, 0.24], rootRotation: [-90, 180, 0],
                            spine: [10, 0, 0], chest: [10, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-50, 18, -26], leftElbow: 80,
                            rightShoulder: [-54, -20, 24], rightElbow: 84,
                            leftHip: [-44, 0, -28], leftKnee: 82, rightHip: [-26, 0, 34], rightKnee: 64
                        )
                    ),
                    grips: [GripMarker(id: "kc-g3", label: "Genou ancré au tatami", worldPosition: [-0.18, 0.10, 0.18])],
                    forceVectors: [ForceVector(id: "kc-f3", label: "Coupe du genou", origin: [0.02, 0.32, 0.02], direction: [-0.36, -0.22, 0.30])]
                ),
                TechniquePhase(
                    id: "kc-4", index: 3, title: "Stabilisation Contrôle Latéral",
                    instruction: "Extrayez la jambe arrière et plaquez poitrine contre poitrine en contrôle latéral lourd (Crossface + Underhook).",
                    biomechanicalCue: "Hanches basses, orteils actifs sur le tatami, poids concentré sur le sternum d'Uke.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.44, 0.44, 0.34], rootRotation: [38, -90, 0],
                            spine: [14, 0, 0], chest: [16, 0, 0], head: [-10, 0, 0],
                            leftShoulder: [-64, 16, -24], leftElbow: 78,
                            rightShoulder: [-64, -16, 24], rightElbow: 78,
                            leftHip: [-26, 0, -20], leftKnee: 114, rightHip: [-26, 0, 20], rightKnee: 114
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.12, 0.14, 0.22], rootRotation: [-90, 180, 0],
                            spine: [6, 0, 0], chest: [8, 0, 0], head: [14, -18, 0],
                            leftShoulder: [-44, 18, -28], leftElbow: 88,
                            rightShoulder: [-44, -18, 28], rightElbow: 88,
                            leftHip: [-38, 0, -14], leftKnee: 74, rightHip: [-38, 0, 14], rightKnee: 74
                        )
                    ),
                    grips: [GripMarker(id: "kc-g4", label: "Crossface + Underhook", worldPosition: [-0.04, 0.30, 0.34])],
                    forceVectors: []
                )
            ]
        ),

        Technique(
            id: "kimura-side-control",
            name: "Kimura depuis le Contrôle Latéral",
            japaneseName: "Ude-Garami",
            belt: .blue,
            difficulty: 4,
            discipline: .both,
            category: .submission,
            startingPosition: "Contrôle Latéral (Side Control)",
            endingPosition: "Clé d'épaule en rotation interne (Figure-Four)",
            summary: "Clé d'épaule universelle et système de contrôle complet : isolez le bras proche en figure-quatre, passez en Nord-Sud et effectuez une rotation précise vers la nuque.",
            keyDetails: [
                "Saisies sans pouces (Monkey Grip) sur le poignet d'Uke et sur votre propre poignet.",
                "Maintenez le coude d'Uke plié à exactement 90° durant toute la rotation.",
                "Glissez le dos de la main d'Uke le long du tatami vers sa tête avant de soulever légèrement le coude."
            ],
            commonMistakes: [
                "Laisser le bras d'Uke s'allonger au-delà de 90°.",
                "Tirer vers le ciel au lieu de peindre un arc vers l'arrière de la tête.",
                "Ne pas contrôler les hanches d'Uke avec votre poitrine/genoux."
            ],
            counters: ["Attraper sa propre ceinture/cuisse", "Armbar de contre sur le bras supérieur"],
            followUps: ["Armbar Nord-Sud", "Prise de dos (Kimura Trap)", "Tarikoplata"],
            targetAnatomy: "Coiffe des rotateurs & capsule articulaire de l'épaule",
            recommendedCamera: .gripsCloseUp,
            mocapAsset: MocapAssetReference(usdzFileName: "blue_kimura_side_control.usdz", durationSeconds: 4.2),
            phases: [
                TechniquePhase(
                    id: "kim-1", index: 0, title: "Fixation du Poignet au Tatami",
                    instruction: "Depuis le contrôle latéral, plaquez le poignet gauche d'Uke au sol avec un grip sans pouce.",
                    biomechanicalCue: "Coude d'Uke maintenu fléchi à angle droit dès le premier contact.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.48, 0.44, -0.16], rootRotation: [34, -90, 0],
                            spine: [14, 0, 0], chest: [16, 0, 0], head: [-10, 0, 0],
                            leftShoulder: [-68, 18, -20], leftElbow: 80,
                            rightShoulder: [-64, -18, 20], rightElbow: 78,
                            leftHip: [-26, 0, -20], leftKnee: 114, rightHip: [-26, 0, 20], rightKnee: 114
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.10, 0.14, 0.04], rootRotation: [-90, 0, 0],
                            spine: [6, 0, 0], chest: [8, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-44, 18, -24], leftElbow: 86,
                            rightShoulder: [-48, -18, 54], rightElbow: 90,
                            leftHip: [-44, 0, -14], leftKnee: 80, rightHip: [-44, 0, 14], rightKnee: 80
                        )
                    ),
                    grips: [GripMarker(id: "km-g1", label: "Monkey Grip poignet", worldPosition: [0.24, 0.14, -0.18])],
                    forceVectors: [ForceVector(id: "km-f1", label: "Ancrage au sol", origin: [0.24, 0.28, -0.18], direction: [0, -0.24, 0])]
                ),
                TechniquePhase(
                    id: "kim-2", index: 1, title: "Verrouillage Figure-Four",
                    instruction: "Passez votre bras libre sous le triceps d'Uke pour saisir votre propre poignet et fermer la figure-quatre.",
                    biomechanicalCue: "Collez vos coudes à vos côtes pour fusionner votre buste au bras d'Uke.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.44, 0.44, -0.32], rootRotation: [32, -112, 0],
                            spine: [16, 0, 0], chest: [18, 0, 0], head: [-8, 0, 0],
                            leftShoulder: [-74, 26, -16], leftElbow: 90,
                            rightShoulder: [-74, -26, 16], rightElbow: 90,
                            leftHip: [-26, 0, -22], leftKnee: 114, rightHip: [-26, 0, 22], rightKnee: 114
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.10, 0.14, 0.04], rootRotation: [-90, 0, 0],
                            spine: [6, 0, 0], chest: [8, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-44, 18, -24], leftElbow: 86,
                            rightShoulder: [-38, -14, 68], rightElbow: 90,
                            leftHip: [-44, 0, -14], leftKnee: 80, rightHip: [-44, 0, 14], rightKnee: 80
                        )
                    ),
                    grips: [GripMarker(id: "km-g2", label: "Verrouillage Figure-Four", worldPosition: [0.20, 0.24, -0.20])],
                    forceVectors: []
                ),
                TechniquePhase(
                    id: "kim-3", index: 2, title: "Pas Nord-Sud par-dessus la Tête",
                    instruction: "Enjambez la tête d'Uke pour vous placer perpendiculairement en Nord-Sud et couper sa fuite de hanches.",
                    biomechanicalCue: "Votre tibia contrôle sa tête, son épaule ne peut plus pivoter pour soulager la tension.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.28, 0.46, -0.68], rootRotation: [28, -154, 0],
                            spine: [18, 0, 0], chest: [18, 0, 0], head: [-10, 0, 0],
                            leftShoulder: [-78, 28, -14], leftElbow: 94,
                            rightShoulder: [-78, -28, 14], rightElbow: 94,
                            leftHip: [-26, 0, -22], leftKnee: 114, rightHip: [-26, 0, 22], rightKnee: 114
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.10, 0.14, 0.06], rootRotation: [-90, 0, 10],
                            spine: [6, 0, 0], chest: [8, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-44, 18, -24], leftElbow: 86,
                            rightShoulder: [-28, -12, 78], rightElbow: 90,
                            leftHip: [-44, 0, -14], leftKnee: 80, rightHip: [-44, 0, 14], rightKnee: 80
                        )
                    ),
                    grips: [GripMarker(id: "km-g3", label: "Blocage épaule / tête", worldPosition: [0.02, 0.24, -0.26])],
                    forceVectors: [ForceVector(id: "km-f2", label: "Rotation vers la nuque", origin: [0.20, 0.22, -0.18], direction: [-0.14, 0.18, -0.34])]
                ),
                TechniquePhase(
                    id: "kim-4", index: 3, title: "Rotation Contrôlée & Finition",
                    instruction: "Décollez le coude d'Uke de 3 cm et faites pivoter votre buste pour amener sa main derrière son omoplate.",
                    biomechanicalCue: "Utilisez la rotation de tout votre tronc, jamais uniquement la force des bras.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.24, 0.46, -0.72], rootRotation: [26, -164, 0],
                            spine: [14, -16, 0], chest: [16, -20, 0], head: [-10, 0, 0],
                            leftShoulder: [-82, 30, -12], leftElbow: 96,
                            rightShoulder: [-82, -30, 12], rightElbow: 96,
                            leftHip: [-26, 0, -22], leftKnee: 114, rightHip: [-26, 0, 22], rightKnee: 114
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.10, 0.15, 0.06], rootRotation: [-88, 0, 18],
                            spine: [6, 0, 0], chest: [8, 0, 0], head: [16, -12, 0],
                            leftShoulder: [-44, 18, -24], leftElbow: 86,
                            rightShoulder: [-16, -10, 88], rightElbow: 90,
                            leftHip: [-44, 0, -14], leftKnee: 80, rightHip: [-44, 0, 14], rightKnee: 80
                        )
                    ),
                    grips: [GripMarker(id: "km-g4", label: "Point de rupture épaule", worldPosition: [0.12, 0.24, -0.14])],
                    forceVectors: [ForceVector(id: "km-f3", label: "Couple de torsion", origin: [0.18, 0.26, -0.22], direction: [-0.22, 0.28, -0.22])]
                )
            ]
        ),

        Technique(
            id: "cross-collar-choke",
            name: "Étranglement Croisé (Cross Collar Choke)",
            japaneseName: "Juji-Jime",
            belt: .blue,
            difficulty: 5,
            discipline: .gi,
            category: .submission,
            startingPosition: "Position Montée ou Garde Fermée (Gi)",
            endingPosition: "Soumission par étranglement croisé au kimono",
            summary: "L'étranglement roi du JJB en kimono : deux mains profondes croisées dans le col d'Uke, suivies d'une rotation des poignets et d'un abaissement des coudes vers les côtes.",
            keyDetails: [
                "Première main paume vers le ciel, pouce glissé profondément derrière la nuque dans le col.",
                "Seconde main passe par-dessous ou par-dessus avec les quatre doigts profonds derrière l'oreille opposée.",
                "Tournez les petits doigts vers vous comme une moto et collez les coudes au sternum."
            ],
            commonMistakes: [
                "Saisies trop superficielles devant la clavicule.",
                "Tirer les coudes vers l'extérieur (poulet) au lieu de les ramener vers vos côtes.",
                "Oublier de baisser la tête au sol pour empêcher le renversement Upa."
            ],
            counters: ["Défense téléphone / blocage du deuxième bras", "Pont et Roule (Upa) immédiat"],
            followUps: ["Armbar depuis la montée si Uke tend les bras", "Ezekiel Choke"],
            targetAnatomy: "Compression des carotides par les revers du kimono",
            recommendedCamera: .gripsCloseUp,
            mocapAsset: MocapAssetReference(usdzFileName: "blue_cross_collar_choke.usdz", durationSeconds: 4.0),
            phases: [
                TechniquePhase(
                    id: "cc-1", index: 0, title: "Première Main Profonde",
                    instruction: "Ouvrez le revers avec une main pour glisser l'autre main (paume vers le ciel) jusqu'à l'étiquette du kimono.",
                    biomechanicalCue: "Le bord osseux du radius se cale exactement contre la carotide.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.50, 0.02], rootRotation: [10, 180, 0],
                            spine: [18, 0, 0], chest: [16, 0, 0], head: [12, 0, 0],
                            leftShoulder: [-60, 20, -18], leftElbow: 72,
                            rightShoulder: [-68, -14, 18], rightElbow: 66,
                            leftHip: [-24, 0, -36], leftKnee: 116, rightHip: [-24, 0, 36], rightKnee: 116
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.14, 0.02], rootRotation: [-90, 0, 0],
                            spine: [6, 0, 0], chest: [8, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-50, 20, -20], leftElbow: 98,
                            rightShoulder: [-50, -20, 20], rightElbow: 98,
                            leftHip: [-46, 0, -14], leftKnee: 82, rightHip: [-46, 0, 14], rightKnee: 82
                        )
                    ),
                    grips: [GripMarker(id: "cc-g1", label: "1er Grip col profond", worldPosition: [0.06, 0.22, -0.22])],
                    forceVectors: [ForceVector(id: "cc-f1", label: "Ouverture du revers", origin: [-0.10, 0.24, -0.16], direction: [-0.26, 0, 0.12])]
                ),
                TechniquePhase(
                    id: "cc-2", index: 1, title: "Ancrage de la Tête & Deuxième Main",
                    instruction: "Posez votre front au sol à côté de la tête d'Uke pour sécuriser votre base et insérez la seconde main dans l'autre revers.",
                    biomechanicalCue: "Base tripodale avec la tête pour rendre l'Upa impossible.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.48, -0.02], rootRotation: [24, 180, 0],
                            spine: [22, 0, 0], chest: [20, 0, 0], head: [8, 0, 0],
                            leftShoulder: [-78, 24, -14], leftElbow: 84,
                            rightShoulder: [-80, -24, 14], rightElbow: 86,
                            leftHip: [-24, 0, -36], leftKnee: 116, rightHip: [-24, 0, 36], rightKnee: 116
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.14, 0.02], rootRotation: [-90, 0, 0],
                            spine: [6, 0, 0], chest: [8, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-60, 20, -18], leftElbow: 104,
                            rightShoulder: [-60, -20, 18], rightElbow: 104,
                            leftHip: [-46, 0, -14], leftKnee: 82, rightHip: [-46, 0, 14], rightKnee: 82
                        )
                    ),
                    grips: [GripMarker(id: "cc-g2", label: "2e Grip col croisé", worldPosition: [-0.06, 0.22, -0.22])],
                    forceVectors: []
                ),
                TechniquePhase(
                    id: "cc-3", index: 2, title: "Rotation des Poignets",
                    instruction: "Faites pivoter vos poignets vers l'intérieur afin que les tranches des avant-bras écrasent le cou.",
                    biomechanicalCue: "Aucun jeu dans le tissu du kimono : tension tendue comme une corde.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.46, -0.04], rootRotation: [30, 180, 0],
                            spine: [22, 0, 0], chest: [20, 0, 0], head: [10, 0, 0],
                            leftShoulder: [-84, 30, -12], leftElbow: 96,
                            rightShoulder: [-84, -30, 12], rightElbow: 96,
                            leftHip: [-24, 0, -36], leftKnee: 116, rightHip: [-24, 0, 36], rightKnee: 116
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.14, 0.02], rootRotation: [-90, 0, 0],
                            spine: [6, 0, 0], chest: [8, 0, 0], head: [18, 0, 0],
                            leftShoulder: [-66, 22, -16], leftElbow: 108,
                            rightShoulder: [-66, -22, 16], rightElbow: 108,
                            leftHip: [-46, 0, -14], leftKnee: 82, rightHip: [-46, 0, 14], rightKnee: 82
                        )
                    ),
                    grips: [GripMarker(id: "cc-g3", label: "Croisement poignets", worldPosition: [0, 0.24, -0.20])],
                    forceVectors: [ForceVector(id: "cc-f2", label: "Torsion radiale", origin: [0.12, 0.26, -0.18], direction: [-0.24, -0.12, 0.12])]
                ),
                TechniquePhase(
                    id: "cc-4", index: 3, title: "Compression Basse & Finition",
                    instruction: "Descendez votre poitrine vers le sol en ramenant vos coudes serrés vers vos côtes.",
                    biomechanicalCue: "Le poids du buste s'ajoute à la fermeture en ciseau des avant-bras.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.44, -0.06], rootRotation: [34, 180, 0],
                            spine: [20, 0, 0], chest: [20, 0, 0], head: [12, 0, 0],
                            leftShoulder: [-88, 34, -10], leftElbow: 104,
                            rightShoulder: [-88, -34, 10], rightElbow: 104,
                            leftHip: [-24, 0, -36], leftKnee: 116, rightHip: [-24, 0, 36], rightKnee: 116
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.14, 0.02], rootRotation: [-90, 0, 0],
                            spine: [6, 0, 0], chest: [8, 0, 0], head: [20, 0, 0],
                            leftShoulder: [-70, 24, -16], leftElbow: 112,
                            rightShoulder: [-70, -24, 16], rightElbow: 112,
                            leftHip: [-46, 0, -14], leftKnee: 82, rightHip: [-46, 0, 14], rightKnee: 82
                        )
                    ),
                    grips: [GripMarker(id: "cc-g4", label: "Étranglement fermé", worldPosition: [0, 0.22, -0.22])],
                    forceVectors: [ForceVector(id: "cc-f3", label: "Pression vers le sol", origin: [0, 0.42, -0.12], direction: [0, -0.34, 0])]
                )
            ]
        ),

        // =========================================================================
        // MARK: - CEINTURE VIOLETTE (Avancé — Difficulté 6 à 7)
        // =========================================================================
        Technique(
            id: "omoplata",
            name: "Omoplata (Clé d'Épaule par les Jambes)",
            japaneseName: "Ashi-Sankaku-Garami",
            belt: .purple,
            difficulty: 6,
            discipline: .both,
            category: .submission,
            startingPosition: "Garde Ouverte / Fermée",
            endingPosition: "Soumission d'épaule assise ou Renversement",
            summary: "Clé d'épaule réalisée avec la force des jambes et des hanches : isolez un bras, pivotez parallèlement à Uke, bloquez ses hanches et redressez-vous vers l'avant.",
            keyDetails: [
                "L'angle parallèle (tête contre tête) est vital pour casser la posture d'Uke au sol.",
                "Contrôlez immédiatement la hanche ou la ceinture d'Uke avec le bras opposé pour bloquer sa roulade avant.",
                "Ne tirez pas vers le haut : avancez le buste en diagonale vers l'oreille opposée d'Uke."
            ],
            commonMistakes: [
                "Oublier de contrôler les hanches d'Uke, lui permettant de faire une roulade avant.",
                "Laisser les jambes croisées (facilite le redressement d'Uke).",
                "S'asseoir vers l'arrière au lieu de se projeter en avant."
            ],
            counters: ["Roulade avant (Forward Roll)", "Posture + saut par-dessus les jambes"],
            followUps: ["Omoplata Sweep → Contrôle Latéral", "Triangle Choke", "Monoplata"],
            targetAnatomy: "Articulation gléno-humérale (rotation interne forcée)",
            recommendedCamera: .overhead,
            mocapAsset: MocapAssetReference(usdzFileName: "purple_omoplata.usdz", durationSeconds: 4.5),
            phases: [
                TechniquePhase(
                    id: "omo-1", index: 0, title: "Isolation & Pivot Extérieur",
                    instruction: "Contrôlez le poignet gauche d'Uke contre votre hanche et pivotez pour passer votre jambe droite par-dessus son épaule.",
                    biomechanicalCue: "Pression immédiate du mollet sur la nuque/épaule pour aplatir Uke.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.20, 0.15, -0.20], rootRotation: [-88, -38, 0],
                            spine: [14, 0, 0], chest: [14, 0, 0], head: [18, 0, 0],
                            leftShoulder: [-68, 16, -20], leftElbow: 76,
                            rightShoulder: [-72, -20, 20], rightElbow: 80,
                            leftHip: [-58, 0, -28], leftKnee: 88, rightHip: [-92, 0, 26], rightKnee: 78
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.10, 0.46, 0.42], rootRotation: [16, 180, 0],
                            spine: [20, 0, 0], chest: [18, 0, 0], head: [12, 0, 0],
                            leftShoulder: [-76, 18, -20], leftElbow: 68,
                            rightShoulder: [-46, -14, 24], rightElbow: 62,
                            leftHip: [-24, 0, -18], leftKnee: 114, rightHip: [-24, 0, 18], rightKnee: 114
                        )
                    ),
                    grips: [GripMarker(id: "om-g1", label: "Contrôle poignet & épaule", worldPosition: [0.02, 0.34, -0.02])],
                    forceVectors: [ForceVector(id: "om-f1", label: "Poids de jambe sur épaule", origin: [0.04, 0.48, -0.06], direction: [0, -0.38, 0])]
                ),
                TechniquePhase(
                    id: "omo-2", index: 1, title: "Aplatissement d'Uke & Sortie de Hanches",
                    instruction: "Basculez les deux jambes en sirène (mermaid) sur le côté pour forcer l'épaule d'Uke au tatami.",
                    biomechanicalCue: "Allongez vos hanches loin de son épaule pour briser définitivement sa posture.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.46, 0.18, -0.02], rootRotation: [-76, -110, -24],
                            spine: [18, 0, 0], chest: [16, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-62, 14, -24], leftElbow: 60,
                            rightShoulder: [-74, -22, 20], rightElbow: 70,
                            leftHip: [-64, 0, -28], leftKnee: 88, rightHip: [-78, 0, 22], rightKnee: 84
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.22, 0.26, 0.30], rootRotation: [62, 170, 0],
                            spine: [14, 0, 0], chest: [14, 0, 0], head: [12, 0, 0],
                            leftShoulder: [-84, 20, -34], leftElbow: 84,
                            rightShoulder: [-48, -16, 26], rightElbow: 74,
                            leftHip: [-34, 0, -20], leftKnee: 96, rightHip: [-34, 0, 20], rightKnee: 96
                        )
                    ),
                    grips: [GripMarker(id: "om-g2", label: "Contrôle ceinture/hanche", worldPosition: [-0.12, 0.28, -0.16])],
                    forceVectors: [ForceVector(id: "om-f2", label: "Éloignement des hanches", origin: [0.22, 0.22, 0.06], direction: [0.38, 0, 0.14])]
                ),
                TechniquePhase(
                    id: "omo-3", index: 2, title: "Redressement Assis & Blocage Roulade",
                    instruction: "Asseyez-vous en position S-base et passez votre bras droit par-dessus le dos d'Uke pour ceinturer sa hanche opposée.",
                    biomechanicalCue: "Le buste d'Uke est collé au sol, sa roulade défensive est verrouillée.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.50, 0.18, 0.12], rootRotation: [-6, -168, 0],
                            spine: [18, -10, 0], chest: [16, -12, 0], head: [8, 0, 0],
                            leftShoulder: [-50, 16, -22], leftElbow: 50,
                            rightShoulder: [-78, -26, 20], rightElbow: 72,
                            leftHip: [-82, 0, -30], leftKnee: 74, rightHip: [-86, 0, 24], rightKnee: 68
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.24, 0.16, 0.26], rootRotation: [84, 174, 0],
                            spine: [10, 0, 0], chest: [8, 0, 0], head: [10, 0, 0],
                            leftShoulder: [-88, 18, -48], leftElbow: 88,
                            rightShoulder: [-44, -18, 28], rightElbow: 78,
                            leftHip: [-18, 0, -16], leftKnee: 46, rightHip: [-18, 0, 16], rightKnee: 46
                        )
                    ),
                    grips: [GripMarker(id: "om-g3", label: "Verrouillage hanches d'Uke", worldPosition: [-0.10, 0.24, -0.24])],
                    forceVectors: []
                ),
                TechniquePhase(
                    id: "omo-4", index: 3, title: "Inclinaison Diagonale & Finition",
                    instruction: "Élevez légèrement votre bassin et penchez le buste vers l'oreille opposée d'Uke pour finaliser la clé d'épaule.",
                    biomechanicalCue: "Poussée douce des hanches vers l'avant : contrôle millimétré de la tension.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.46, 0.24, 0.02], rootRotation: [14, -162, 0],
                            spine: [24, -14, 0], chest: [22, -16, 0], head: [6, 0, 0],
                            leftShoulder: [-54, 18, -20], leftElbow: 52,
                            rightShoulder: [-82, -30, 18], rightElbow: 76,
                            leftHip: [-74, 0, -28], leftKnee: 74, rightHip: [-80, 0, 24], rightKnee: 68
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.24, 0.15, 0.26], rootRotation: [88, 174, 0],
                            spine: [8, 0, 0], chest: [8, 0, 0], head: [12, -14, 0],
                            leftShoulder: [-96, 16, -64], leftElbow: 88,
                            rightShoulder: [-42, -18, 28], rightElbow: 82,
                            leftHip: [-14, 0, -16], leftKnee: 36, rightHip: [-14, 0, 16], rightKnee: 36
                        )
                    ),
                    grips: [GripMarker(id: "om-g4", label: "Tension épaule", worldPosition: [0.06, 0.26, -0.08])],
                    forceVectors: [ForceVector(id: "om-f3", label: "Avancée diagonale", origin: [0.28, 0.42, -0.14], direction: [-0.36, 0.12, -0.26])]
                )
            ]
        ),

        Technique(
            id: "darce-choke",
            name: "Étranglement D'Arce (Brabo Choke)",
            japaneseName: "Brabo-Jime",
            belt: .purple,
            difficulty: 6,
            discipline: .noGi,
            category: .submission,
            startingPosition: "Contrôle Demi-Garde supérieure ou Tortue",
            endingPosition: "Soumission par étranglement bras-tête au sol",
            summary: "L'un des étranglements bras-tête les plus redoutables en No-Gi : enfiler le bras sous l'aisselle puis la nuque d'Uke, verrouiller sur le biceps et fermer l'angle sur la hanche.",
            keyDetails: [
                "Plongez votre bras étrangleur très profondément jusqu'à ce que votre poignet dépasse complètement derrière la nuque.",
                "Tournez sur votre hanche côté étrangleur pour aligner votre poitrine contre l'épaule d'Uke.",
                "Marchez vos hanches vers Uke (ou piégez une de ses jambes) et comprimez en gonflant les dorsaux."
            ],
            commonMistakes: [
                "Verrouiller trop tôt sur l'avant-bras au lieu du biceps.",
                "Tirer vers l'arrière au lieu de fermer l'angle en comprimant l'épaule dans le cou.",
                "Laisser Uke s'aplatir sur le dos sans contrôler ses jambes."
            ],
            counters: ["Dégager le coude hors de la ligne centrale", "Roulade défensive avant la fermeture du grip"],
            followUps: ["Anaconda Choke", "Japanese Necktie", "Montée"],
            targetAnatomy: "Compression carotide + épaule opposée (étranglement bras-tête)",
            recommendedCamera: .matLevel,
            mocapAsset: MocapAssetReference(usdzFileName: "purple_darce_choke.usdz", durationSeconds: 4.4),
            phases: [
                TechniquePhase(
                    id: "da-1", index: 0, title: "Entrée sous l'Aisselle & la Nuque",
                    instruction: "Profitez de l'underhook bas d'Uke pour glisser votre bras droit sous son aisselle puis profondément sous son cou.",
                    biomechanicalCue: "Poids de poitrine sur son épaule pour l'empêcher de se redresser.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.44, 0.44, -0.24], rootRotation: [36, -110, 0],
                            spine: [18, 0, 0], chest: [20, 0, 0], head: [-10, 0, 0],
                            leftShoulder: [-72, 20, -20], leftElbow: 72,
                            rightShoulder: [-90, -30, 18], rightElbow: 84,
                            leftHip: [-26, 0, -22], leftKnee: 114, rightHip: [-26, 0, 22], rightKnee: 114
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.16, 0.22, 0.16], rootRotation: [-76, 18, -48],
                            spine: [18, 0, 0], chest: [18, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-72, 18, -24], leftElbow: 84,
                            rightShoulder: [-52, -18, 24], rightElbow: 88,
                            leftHip: [-64, 0, -18], leftKnee: 96, rightHip: [-52, 0, 18], rightKnee: 88
                        )
                    ),
                    grips: [GripMarker(id: "da-g1", label: "Bras profond sous aisselle/cou", worldPosition: [0.02, 0.34, -0.02])],
                    forceVectors: [ForceVector(id: "da-f1", label: "Enfilage profond", origin: [0.20, 0.36, -0.12], direction: [-0.42, -0.08, 0.16])]
                ),
                TechniquePhase(
                    id: "da-2", index: 1, title: "Verrouillage sur le Biceps",
                    instruction: "Saisissez votre biceps gauche avec la main droite et plaquez votre paume gauche sur le haut du dos d'Uke.",
                    biomechanicalCue: "Fermez le triangle de bras avant de basculer au sol.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.40, 0.42, -0.18], rootRotation: [40, -104, 0],
                            spine: [18, 0, 0], chest: [20, 0, 0], head: [-8, 0, 0],
                            leftShoulder: [-86, 30, -16], leftElbow: 102,
                            rightShoulder: [-96, -36, 16], rightElbow: 108,
                            leftHip: [-26, 0, -22], leftKnee: 114, rightHip: [-26, 0, 22], rightKnee: 114
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.16, 0.20, 0.16], rootRotation: [-78, 16, -58],
                            spine: [22, 0, 0], chest: [22, 0, 0], head: [22, 0, 0],
                            leftShoulder: [-82, 22, -20], leftElbow: 90,
                            rightShoulder: [-48, -18, 24], rightElbow: 88,
                            leftHip: [-64, 0, -18], leftKnee: 96, rightHip: [-52, 0, 18], rightKnee: 88
                        )
                    ),
                    grips: [GripMarker(id: "da-g2", label: "Verrouillage biceps", worldPosition: [-0.04, 0.34, 0.0])],
                    forceVectors: []
                ),
                TechniquePhase(
                    id: "da-3", index: 2, title: "Bascule sur la Hanche & Piège de Jambe",
                    instruction: "Glissez sur votre hanche droite en plaquant la tête d'Uke vers sa poitrine et accrochez sa jambe supérieure.",
                    biomechanicalCue: "Le piège de jambe empêche Uke de marcher en arrière pour soulager la pression.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.38, 0.18, 0.06], rootRotation: [-84, -86, -62],
                            spine: [16, 0, 0], chest: [18, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-92, 32, -16], leftElbow: 112,
                            rightShoulder: [-98, -40, 14], rightElbow: 116,
                            leftHip: [-68, 0, -22], leftKnee: 88, rightHip: [-52, 0, 18], rightKnee: 76
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.18, 0.18, 0.14], rootRotation: [-82, 14, -72],
                            spine: [24, 0, 0], chest: [24, 0, 0], head: [26, 0, 0],
                            leftShoulder: [-88, 26, -16], leftElbow: 96,
                            rightShoulder: [-46, -18, 24], rightElbow: 90,
                            leftHip: [-64, 0, -18], leftKnee: 96, rightHip: [-52, 0, 18], rightKnee: 88
                        )
                    ),
                    grips: [GripMarker(id: "da-g3", label: "Contrôle jambe / hanches", worldPosition: [0.02, 0.16, 0.36])],
                    forceVectors: [ForceVector(id: "da-f2", label: "Enroulement poitrine", origin: [0.16, 0.24, -0.04], direction: [-0.30, -0.04, 0.18])]
                ),
                TechniquePhase(
                    id: "da-4", index: 3, title: "Compression Dorso-Thoracique",
                    instruction: "Gonflez la poitrine, rentrez les coudes vers vos côtes et poussez l'épaule d'Uke dans son propre cou.",
                    biomechanicalCue: "Fermeture de l'étau par l'extension thoracique, sans gaspiller la force des avant-bras.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.36, 0.18, 0.08], rootRotation: [-84, -80, -66],
                            spine: [-4, 0, 0], chest: [-4, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-96, 38, -14], leftElbow: 118,
                            rightShoulder: [-102, -44, 12], rightElbow: 120,
                            leftHip: [-64, 0, -20], leftKnee: 86, rightHip: [-48, 0, 18], rightKnee: 74
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.18, 0.16, 0.14], rootRotation: [-84, 12, -76],
                            spine: [28, 0, 0], chest: [28, 0, 0], head: [30, 0, 0],
                            leftShoulder: [-92, 28, -14], leftElbow: 100,
                            rightShoulder: [-46, -18, 24], rightElbow: 90,
                            leftHip: [-64, 0, -18], leftKnee: 96, rightHip: [-52, 0, 18], rightKnee: 88
                        )
                    ),
                    grips: [GripMarker(id: "da-g4", label: "Compression carotide", worldPosition: [-0.04, 0.28, 0.0])],
                    forceVectors: [ForceVector(id: "da-f3", label: "Compression épaule-cou", origin: [0.12, 0.28, -0.02], direction: [-0.28, 0, 0.12])]
                )
            ]
        ),

        Technique(
            id: "de-la-riva-back-take",
            name: "Garde De La Riva → Prise de Dos",
            japaneseName: "De La Riva Ushiro",
            belt: .purple,
            difficulty: 7,
            discipline: .both,
            category: .guardPosition,
            startingPosition: "Garde De La Riva face à adversaire debout",
            endingPosition: "Prise de dos complète avec crochets",
            summary: "Séquence moderne phare : utilisez le crochet De La Riva et le déséquilibre arrière pour forcer Uke à s'asseoir, puis grimpez directement dans son dos.",
            keyDetails: [
                "Maintenez un contrôle ferme de la cheville d'Uke pour empêcher le dégagement de son genou.",
                "Déséquilibrez Uke sur ses talons avec votre pied libre sur la hanche ou le biceps.",
                "Dès que ses fesses touchent le sol, pivotez vers sa ceinture et insérez le crochet inférieur."
            ],
            commonMistakes: [
                "Laisser Uke tourner son genou vers l'extérieur (annule le crochet DLR).",
                "Rester passif sur le dos sans créer de déséquilibre (Kuzushi).",
                "Perdre la connexion hanche-à-hanche lors de la montée."
            ],
            counters: ["Passer en Headquarters / Knee Cut", "Leg Drag sur la jambe non-crochée"],
            followUps: ["Berimbolo", "Crab Ride", "Rear Naked Choke"],
            targetAnatomy: "Ligne de gravité postérieure & contrôle de hanche",
            recommendedCamera: .freeOrbit,
            mocapAsset: MocapAssetReference(usdzFileName: "purple_dlr_back_take.usdz", durationSeconds: 4.8),
            phases: [
                TechniquePhase(
                    id: "dlr-1", index: 0, title: "Crochet De La Riva Actif",
                    instruction: "Enroulez la jambe gauche à l'extérieur de la jambe avant d'Uke, main gauche à la cheville, pied droit sur la hanche.",
                    biomechanicalCue: "Rotation interne du genou d'Uke pour verrouiller sa base.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.04, 0.15, -0.34], rootRotation: [-84, -14, -22],
                            spine: [16, 0, 0], chest: [16, 0, 0], head: [20, 0, 0],
                            leftShoulder: [-68, 14, -18], leftElbow: 52,
                            rightShoulder: [-76, -16, 18], rightElbow: 58,
                            leftHip: [-74, 0, -26], leftKnee: 84, rightHip: [-62, 0, 22], rightKnee: 64
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.86, 0.52], rootRotation: [6, 180, 0],
                            spine: [14, 0, 0], chest: [12, 0, 0], head: [10, 0, 0],
                            leftShoulder: [-42, 12, -20], leftElbow: 56,
                            rightShoulder: [-42, -12, 20], rightElbow: 56,
                            leftHip: [-20, 0, -14], leftKnee: 26, rightHip: [-16, 0, 14], rightKnee: 22
                        )
                    ),
                    grips: [
                        GripMarker(id: "dl-g1", label: "Saisie cheville", worldPosition: [0.14, 0.14, -0.18]),
                        GripMarker(id: "dl-g2", label: "Crochet DLR profond", worldPosition: [0.16, 0.42, -0.22])
                    ],
                    forceVectors: [ForceVector(id: "dl-f1", label: "Poussée hanche arrière", origin: [-0.10, 0.68, -0.16], direction: [0, 0.08, -0.44])]
                ),
                TechniquePhase(
                    id: "dlr-2", index: 1, title: "Déséquilibre Arrière (Off-Balance)",
                    instruction: "Poussez vigoureusement avec le pied sur la hanche tout en tirant la cheville pour faire tomber Uke sur ses fesses.",
                    biomechanicalCue: "Couple de renversement : poussée haute + traction basse.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.12, 0.18, -0.24], rootRotation: [-78, -22, -30],
                            spine: [18, 0, 0], chest: [16, 0, 0], head: [18, 0, 0],
                            leftShoulder: [-72, 16, -16], leftElbow: 60,
                            rightShoulder: [-80, -20, 16], rightElbow: 64,
                            leftHip: [-78, 0, -26], leftKnee: 84, rightHip: [-46, 0, 18], rightKnee: 32
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.38, 0.62], rootRotation: [-26, 180, 0],
                            spine: [16, 0, 0], chest: [14, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-38, 10, -28], leftElbow: 50,
                            rightShoulder: [-38, -10, 28], rightElbow: 50,
                            leftHip: [-64, 0, -18], leftKnee: 64, rightHip: [-56, 0, 20], rightKnee: 58
                        )
                    ),
                    grips: [GripMarker(id: "dl-g3", label: "Contrôle ceinture/hanches", worldPosition: [0, 0.50, -0.32])],
                    forceVectors: [ForceVector(id: "dl-f2", label: "Chute arrière d'Uke", origin: [0, 0.56, -0.30], direction: [0, -0.34, -0.32])]
                ),
                TechniquePhase(
                    id: "dlr-3", index: 2, title: "Pivot & Contrôle des Hanches",
                    instruction: "Dès qu'Uke touche le sol, pivotez autour de sa hanche externe en gardant vos tibias collés à l'arrière de ses genoux.",
                    biomechanicalCue: "Collez votre poitrine à sa hanche pour neutraliser sa récupération de garde.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.42, 0.32, 0.42], rootRotation: [-18, -132, 0],
                            spine: [18, 0, 0], chest: [16, 0, 0], head: [12, 0, 0],
                            leftShoulder: [-70, 20, -20], leftElbow: 74,
                            rightShoulder: [-76, -22, 20], rightElbow: 78,
                            leftHip: [-62, 0, -22], leftKnee: 90, rightHip: [-64, 0, 22], rightKnee: 92
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.08, 0.16, 0.36], rootRotation: [-14, 160, 0],
                            spine: [16, 0, 0], chest: [16, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-46, 16, -24], leftElbow: 72,
                            rightShoulder: [-46, -16, 24], rightElbow: 72,
                            leftHip: [-78, 0, -20], leftKnee: 64, rightHip: [-74, 0, 20], rightKnee: 62
                        )
                    ),
                    grips: [GripMarker(id: "dl-g4", label: "Saisie ceinture / dos", worldPosition: [-0.02, 0.36, -0.32])],
                    forceVectors: [ForceVector(id: "dl-f3", label: "Rotation dans le dos", origin: [0.22, 0.32, -0.14], direction: [-0.26, 0.08, -0.38])]
                ),
                TechniquePhase(
                    id: "dlr-4", index: 3, title: "Prise de Dos & Crochets",
                    instruction: "Montez sur le dos d'Uke, sécurisez le Seatbelt et insérez vos deux crochets à l'intérieur des cuisses.",
                    biomechanicalCue: "4 points garantis en compétition + attaque directe vers le Mata Leão.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.15, 0.56], rootRotation: [-8, 180, 0],
                            spine: [8, 0, 0], chest: [10, 0, 0], head: [8, 12, -8],
                            leftShoulder: [-64, 28, -28], leftElbow: 86,
                            rightShoulder: [-82, -24, 30], rightElbow: 92,
                            leftHip: [-86, 0, -38], leftKnee: 56, rightHip: [-86, 0, 38], rightKnee: 56
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.14, 0.20], rootRotation: [-4, 180, 0],
                            spine: [12, 0, 0], chest: [12, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-48, 22, -20], leftElbow: 104,
                            rightShoulder: [-48, -22, 20], rightElbow: 104,
                            leftHip: [-84, 0, -16], leftKnee: 54, rightHip: [-84, 0, 16], rightKnee: 54
                        )
                    ),
                    grips: [GripMarker(id: "dl-g5", label: "Seatbelt + 2 Crochets", worldPosition: [0, 0.56, 0.02])],
                    forceVectors: []
                )
            ]
        ),

        // =========================================================================
        // MARK: - CEINTURE MARRON (Expert — Difficulté 8 à 9)
        // =========================================================================
        Technique(
            id: "berimbolo",
            name: "Berimbolo (Inversion DLR → Dos)",
            japaneseName: "Berimbolo",
            belt: .brown,
            difficulty: 8,
            discipline: .both,
            category: .backControl,
            startingPosition: "Garde De La Riva",
            endingPosition: "Prise de dos par inversion complète",
            summary: "L'inversion signature du JJB moderne : basculez sur le haut des épaules sous les hanches d'Uke pour tourner à 180° et émerger directement dans son dos.",
            keyDetails: [
                "Ne roulez jamais sur la nuque : tout le poids repose sur le haut des omoplates et la ligne d'épaules.",
                "Tenez fermement la ceinture/hanche d'Uke pour coller votre bassin au sien pendant l'inversion.",
                "Utilisez le pied libre en crochet derrière le genou d'Uke (Crab Ride) pour élever ses hanches."
            ],
            commonMistakes: [
                "S'inverser avant d'avoir fait tomber les fesses d'Uke au sol.",
                "Écarter ses hanches trop loin de celles d'Uke (perte de levier).",
                "Laisser Uke contrer en Leg Drag ou Toe Hold."
            ],
            counters: ["Counter-Berimbolo", "Leg Drag", "Estima Lock / Toe Hold"],
            followUps: ["Crab Ride", "Twister Hook Back Take", "Leg Drag Pass"],
            targetAnatomy: "Mobilité thoracique & contrôle pelvien par inversion",
            recommendedCamera: .leftProfile,
            mocapAsset: MocapAssetReference(usdzFileName: "brown_berimbolo.usdz", durationSeconds: 5.0),
            phases: [
                TechniquePhase(
                    id: "ber-1", index: 0, title: "Chute d'Uke & Prise de Ceinture",
                    instruction: "Faites chuter Uke sur les fesses depuis la De La Riva et saisissez fermement sa ceinture (ou sa hanche en No-Gi).",
                    biomechanicalCue: "Connexion rigide entre votre main et le bassin d'Uke.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.08, 0.16, -0.32], rootRotation: [-84, -16, -28],
                            spine: [18, 0, 0], chest: [16, 0, 0], head: [20, 0, 0],
                            leftShoulder: [-74, 18, -18], leftElbow: 62,
                            rightShoulder: [-82, -20, 18], rightElbow: 66,
                            leftHip: [-78, 0, -26], leftKnee: 88, rightHip: [-62, 0, 22], rightKnee: 70
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.18, 0.48], rootRotation: [-18, 180, 0],
                            spine: [16, 0, 0], chest: [16, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-44, 14, -26], leftElbow: 64,
                            rightShoulder: [-44, -14, 26], rightElbow: 64,
                            leftHip: [-74, 0, -20], leftKnee: 66, rightHip: [-74, 0, 20], rightKnee: 66
                        )
                    ),
                    grips: [GripMarker(id: "br-g1", label: "Saisie ceinture / bassin", worldPosition: [0.04, 0.34, -0.18])],
                    forceVectors: [ForceVector(id: "br-f1", label: "Traction vers le bas", origin: [0.04, 0.34, -0.16], direction: [0, -0.14, 0.36])]
                ),
                TechniquePhase(
                    id: "ber-2", index: 1, title: "Inversion sur les Épaules (Granby)",
                    instruction: "Enroulez vos épaules sous vos hanches en levant le bassin à la verticale pour passer tête en bas.",
                    biomechanicalCue: "Menton rentré vers la poitrine, poids uniquement sur les trapèzes.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.44, 0.58, -0.02], rootRotation: [-156, -46, 18],
                            spine: [26, 0, 0], chest: [24, 0, 0], head: [22, 0, 0],
                            leftShoulder: [-74, 18, -22], leftElbow: 72,
                            rightShoulder: [-78, -20, 22], rightElbow: 76,
                            leftHip: [-96, 0, -24], leftKnee: 86, rightHip: [-88, 0, 26], rightKnee: 80
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.16, 0.18, 0.40], rootRotation: [-32, 160, 16],
                            spine: [14, 0, 0], chest: [14, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-46, 16, -24], leftElbow: 72,
                            rightShoulder: [-46, -16, 24], rightElbow: 72,
                            leftHip: [-76, 0, -22], leftKnee: 72, rightHip: [-68, 0, 22], rightKnee: 66
                        )
                    ),
                    grips: [GripMarker(id: "br-g2", label: "Pivot sur omoplates", worldPosition: [0.18, 0.14, 0.14])],
                    forceVectors: [ForceVector(id: "br-f2", label: "Rotation inversée 180°", origin: [0.14, 0.56, 0.04], direction: [-0.26, 0.14, -0.42])]
                ),
                TechniquePhase(
                    id: "ber-3", index: 2, title: "Élévation des Hanches (Crab Ride)",
                    instruction: "Terminez l'inversion derrière les genoux d'Uke et soulevez ses hanches à l'aide de vos tibias.",
                    biomechanicalCue: "Tant que ses hanches sont surélevées, Uke ne peut ni fuir ni tourner.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.14, 0.20, 0.62], rootRotation: [-42, 166, -14],
                            spine: [18, 0, 0], chest: [16, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-72, 20, -20], leftElbow: 78,
                            rightShoulder: [-72, -20, 20], rightElbow: 78,
                            leftHip: [-92, 0, -28], leftKnee: 84, rightHip: [-88, 0, 28], rightKnee: 82
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.04, 0.28, 0.22], rootRotation: [-24, 172, 10],
                            spine: [16, 0, 0], chest: [14, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-46, 18, -22], leftElbow: 82,
                            rightShoulder: [-46, -18, 22], rightElbow: 82,
                            leftHip: [-76, 0, -18], leftKnee: 74, rightHip: [-76, 0, 18], rightKnee: 74
                        )
                    ),
                    grips: [GripMarker(id: "br-g3", label: "Crochets Crab Ride", worldPosition: [0, 0.34, -0.10])],
                    forceVectors: [ForceVector(id: "br-f3", label: "Élévation du bassin d'Uke", origin: [0, 0.30, -0.10], direction: [0, 0.34, 0.14])]
                ),
                TechniquePhase(
                    id: "ber-4", index: 3, title: "Émergence dans le Dos",
                    instruction: "Remontez le long de la colonne d'Uke, fermez la ceinture de sécurité et verrouillez vos deux crochets.",
                    biomechanicalCue: "Transition fluide vers le Rear Naked Choke ou Bow and Arrow.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.15, 0.56], rootRotation: [-8, 180, 0],
                            spine: [8, 0, 0], chest: [10, 0, 0], head: [8, 12, -8],
                            leftShoulder: [-64, 28, -28], leftElbow: 86,
                            rightShoulder: [-82, -24, 30], rightElbow: 92,
                            leftHip: [-86, 0, -38], leftKnee: 56, rightHip: [-86, 0, 38], rightKnee: 56
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.14, 0.20], rootRotation: [-4, 180, 0],
                            spine: [12, 0, 0], chest: [12, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-48, 22, -20], leftElbow: 104,
                            rightShoulder: [-48, -22, 20], rightElbow: 104,
                            leftHip: [-84, 0, -16], leftKnee: 54, rightHip: [-84, 0, 16], rightKnee: 54
                        )
                    ),
                    grips: [GripMarker(id: "br-g4", label: "Prise de dos verrouillée", worldPosition: [0, 0.56, 0.04])],
                    forceVectors: []
                )
            ]
        ),

        Technique(
            id: "inside-heel-hook",
            name: "Inside Heel Hook (Saddle / 411)",
            japaneseName: "Uchi-Ashi-Garami",
            belt: .brown,
            difficulty: 9,
            discipline: .noGi,
            category: .legLock,
            startingPosition: "Saddle / Inside Sankaku (Honey Hole)",
            endingPosition: "Clé de talon interne (contrôle de rotation du genou)",
            summary: "Le système de clé de jambe le plus contrôlé du No-Gi moderne : immobiliser la ligne de genou dans l'Inside Sankaku, exposer le talon et appliquer un pontage doux et contrôlé.",
            keyDetails: [
                "Immobilisez la hanche ET le genou d'Uke en pinçant vos genoux avant même de toucher au talon.",
                "Calez les orteils d'Uke dans votre aisselle, avant-bras lame sous le talon.",
                "Appliquez la pression par une légère extension de hanches (jamais par un à-coup brutal : sécurité partenaire prioritaire)."
            ],
            commonMistakes: [
                "Laisser le genou d'Uke glisser hors de la ligne de hanche (slipping the knee line).",
                "Utiliser uniquement la force des bras au lieu du levier du bassin.",
                "Serrer trop vite à l'entraînement (risque ligamentaire élevé)."
            ],
            counters: ["Cacher le talon (Heel Slip)", "Extraire la ligne de genou + Backstep"],
            followUps: ["Outside Heel Hook", "Toe Hold", "Leg Drag Pass"],
            targetAnatomy: "Ligaments croisés & collatéraux du genou (rotation tibiale)",
            recommendedCamera: .gripsCloseUp,
            mocapAsset: MocapAssetReference(usdzFileName: "brown_inside_heel_hook.usdz", durationSeconds: 4.5),
            phases: [
                TechniquePhase(
                    id: "hh-1", index: 0, title: "Verrouillage Inside Sankaku (411)",
                    instruction: "Croisez vos jambes en triangle autour de la cuisse droite d'Uke afin d'immobiliser totalement sa hanche et son genou.",
                    biomechanicalCue: "La ligne du genou d'Uke est bloquée au-dessus de votre bassin.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.34, 0.16, 0.26], rootRotation: [-80, -52, -34],
                            spine: [16, 0, 0], chest: [14, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-60, 22, -18], leftElbow: 84,
                            rightShoulder: [-64, -20, 20], rightElbow: 80,
                            leftHip: [-74, 0, -22], leftKnee: 96, rightHip: [-66, 0, 24], rightKnee: 90
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.44, 0.18, -0.18], rootRotation: [-46, 48, 18],
                            spine: [18, 0, 0], chest: [16, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-42, 16, -24], leftElbow: 68,
                            rightShoulder: [-42, -16, 24], rightElbow: 68,
                            leftHip: [-66, 0, -28], leftKnee: 74, rightHip: [-52, 0, 12], rightKnee: 18
                        )
                    ),
                    grips: [GripMarker(id: "hh-g1", label: "Triangle 411 sur cuisse", worldPosition: [-0.04, 0.24, 0.02])],
                    forceVectors: [ForceVector(id: "hh-f1", label: "Pincement genoux", origin: [0.06, 0.28, 0.08], direction: [-0.22, -0.06, -0.18])]
                ),
                TechniquePhase(
                    id: "hh-2", index: 1, title: "Exposition du Talon",
                    instruction: "Tournez votre buste pour piéger les orteils d'Uke dans votre aisselle et exposer son talon dans le creux de votre poignet.",
                    biomechanicalCue: "Rotation de la cheville en flexion plantaire contrôlée.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.36, 0.16, 0.26], rootRotation: [-82, -60, -46],
                            spine: [14, 8, 0], chest: [14, 10, 0], head: [14, 0, 0],
                            leftShoulder: [-72, 28, -16], leftElbow: 96,
                            rightShoulder: [-72, -28, 16], rightElbow: 96,
                            leftHip: [-76, 0, -20], leftKnee: 98, rightHip: [-68, 0, 22], rightKnee: 92
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.46, 0.16, -0.18], rootRotation: [-50, 46, 24],
                            spine: [18, 0, 0], chest: [16, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-42, 16, -24], leftElbow: 68,
                            rightShoulder: [-42, -16, 24], rightElbow: 68,
                            leftHip: [-68, 0, -28], leftKnee: 76, rightHip: [-54, 0, 10], rightKnee: 16
                        )
                    ),
                    grips: [GripMarker(id: "hh-g2", label: "Coupe du talon", worldPosition: [0.20, 0.26, 0.08])],
                    forceVectors: [ForceVector(id: "hh-f2", label: "Exposition talon", origin: [0.18, 0.24, 0.06], direction: [0.16, 0.22, 0.16])]
                ),
                TechniquePhase(
                    id: "hh-3", index: 2, title: "Connexion Main-à-Main & Coudes Serrés",
                    instruction: "Fermez un grip Gable (paume contre paume) devant votre poitrine et resserrez vos coudes pour éliminer tout jeu.",
                    biomechanicalCue: "Votre buste et le pied d'Uke ne forment plus qu'un seul bloc mécanique.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.38, 0.16, 0.26], rootRotation: [-84, -66, -54],
                            spine: [10, 12, 0], chest: [10, 14, 0], head: [12, 0, 0],
                            leftShoulder: [-76, 32, -14], leftElbow: 102,
                            rightShoulder: [-76, -32, 14], rightElbow: 102,
                            leftHip: [-78, 0, -18], leftKnee: 100, rightHip: [-70, 0, 20], rightKnee: 94
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.46, 0.16, -0.18], rootRotation: [-54, 44, 28],
                            spine: [18, 0, 0], chest: [16, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-42, 16, -24], leftElbow: 68,
                            rightShoulder: [-42, -16, 24], rightElbow: 68,
                            leftHip: [-68, 0, -28], leftKnee: 76, rightHip: [-56, 0, 8], rightKnee: 20
                        )
                    ),
                    grips: [GripMarker(id: "hh-g3", label: "Grip Gable verrouillé", worldPosition: [0.22, 0.28, 0.10])],
                    forceVectors: []
                ),
                TechniquePhase(
                    id: "hh-4", index: 3, title: "Pontage Contrôlé (Finition)",
                    instruction: "Poussez doucement vos hanches vers le genou d'Uke tout en tournant vos épaules d'un quart de tour.",
                    biomechanicalCue: "Point d'appui = genou bloqué ; levier = rotation du talon. Arrêt immédiat au tap.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.40, 0.24, 0.28], rootRotation: [-76, -72, -60],
                            spine: [-8, 16, 0], chest: [-8, 18, 0], head: [10, 0, 0],
                            leftShoulder: [-78, 34, -12], leftElbow: 106,
                            rightShoulder: [-78, -34, 12], rightElbow: 106,
                            leftHip: [-68, 0, -16], leftKnee: 94, rightHip: [-64, 0, 18], rightKnee: 90
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.46, 0.16, -0.18], rootRotation: [-56, 42, 32],
                            spine: [20, 0, 0], chest: [18, 0, 0], head: [18, 0, 0],
                            leftShoulder: [-42, 16, -24], leftElbow: 68,
                            rightShoulder: [-42, -16, 24], rightElbow: 68,
                            leftHip: [-68, 0, -28], leftKnee: 76, rightHip: [-58, 0, 6], rightKnee: 24
                        )
                    ),
                    grips: [GripMarker(id: "hh-g4", label: "Tension ligamentaire contrôlée", worldPosition: [0.02, 0.24, 0.02])],
                    forceVectors: [
                        ForceVector(id: "hh-f3", label: "Extension hanches", origin: [0.18, 0.20, 0.12], direction: [-0.28, 0.22, -0.14]),
                        ForceVector(id: "hh-f4", label: "Couple talon", origin: [0.24, 0.28, 0.10], direction: [0.20, 0.22, 0.14])
                    ]
                )
            ]
        ),

        // =========================================================================
        // MARK: - CEINTURE NOIRE (Maîtrise Élite — Difficulté 9 à 10)
        // =========================================================================
        Technique(
            id: "flying-armbar",
            name: "Flying Armbar (Clé de Bras Sautée)",
            japaneseName: "Tobi-Juji-Gatame",
            belt: .black,
            difficulty: 10,
            discipline: .both,
            category: .submission,
            startingPosition: "Debout avec contrôle col/nuque & manche/triceps",
            endingPosition: "Clé de bras complète au sol après projection aérienne",
            summary: "Le summum de la précision dynamique en JJB : isoler le bras d'un adversaire debout, sauter en ciseau horizontal haut sur sa poitrine et verrouiller l'Armbar avant même de toucher le sol.",
            keyDetails: [
                "Cassez impérativement la posture d'Uke vers le bas avant de décoller (saisie haute nuque/col).",
                "Le pied moteur vient se coller haut sur la hanche opposée, la jambe supérieure fouette par-dessus la nuque.",
                "Serrez les genoux en plein vol pour accompagner la chute sans écraser votre dos."
            ],
            commonMistakes: [
                "Sauter alors qu'Uke a la posture droite (risque de chute lourde / slam).",
                "Ne pas tenir fermement le triceps du bras ciblé pendant la phase aérienne.",
                "Ouvrir les jambes à l'atterrissage."
            ],
            counters: ["Posture verticale explosive + retrait du coude", "Passer directement en Stack Pass au sol"],
            followUps: ["Armbar final au sol", "Triangle Choke à l'atterrissage", "Omoplata"],
            targetAnatomy: "Coude + inertie du centre de gravité aérien",
            recommendedCamera: .leftProfile,
            mocapAsset: MocapAssetReference(usdzFileName: "black_flying_armbar.usdz", durationSeconds: 4.2),
            phases: [
                TechniquePhase(
                    id: "fa-1", index: 0, title: "Saisies Debout & Casse de Posture",
                    instruction: "Établissez un contrôle profond nuque/col et triceps droit, puis tirez Uke vers le bas pour charger ses orteils.",
                    biomechanicalCue: "Son poids sur l'avant-pied l'empêche de reculer au moment du saut.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.86, -0.40], rootRotation: [10, 0, 0],
                            spine: [14, 0, 0], chest: [14, 0, 0], head: [-6, 0, 0],
                            leftShoulder: [-68, 14, -18], leftElbow: 60,
                            rightShoulder: [-74, -16, 18], rightElbow: 64,
                            leftHip: [-20, 0, -10], leftKnee: 26, rightHip: [-16, 0, 12], rightKnee: 22
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.86, 0.38], rootRotation: [14, 180, 0],
                            spine: [18, 0, 0], chest: [16, 0, 0], head: [10, 0, 0],
                            leftShoulder: [-70, 18, -16], leftElbow: 48,
                            rightShoulder: [-52, -12, 18], rightElbow: 58,
                            leftHip: [-22, 0, -12], leftKnee: 28, rightHip: [-22, 0, 12], rightKnee: 28
                        )
                    ),
                    grips: [
                        GripMarker(id: "fa-g1", label: "Contrôle col / nuque", worldPosition: [0.04, 1.30, -0.14]),
                        GripMarker(id: "fa-g2", label: "Contrôle triceps", worldPosition: [-0.14, 1.12, 0.02])
                    ],
                    forceVectors: [ForceVector(id: "fa-f1", label: "Traction vers le bas", origin: [0, 1.28, -0.12], direction: [0, -0.34, 0.24])]
                ),
                TechniquePhase(
                    id: "fa-2", index: 1, title: "Décollage & Pivot Horizontal Aérien",
                    instruction: "Propulsez-vous vers le haut, plantez votre tibia droit en diagonale sur sa poitrine et fouettez la jambe gauche vers sa tête.",
                    biomechanicalCue: "Hanches au niveau des épaules d'Uke : gravité maximale.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.42, 0.96, -0.02], rootRotation: [-70, -78, 12],
                            spine: [16, 0, 0], chest: [16, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-78, 18, -16], leftElbow: 84,
                            rightShoulder: [-78, -18, 16], rightElbow: 84,
                            leftHip: [-94, 0, -16], leftKnee: 64, rightHip: [-86, 0, 18], rightKnee: 76
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.16, 0.82, 0.30], rootRotation: [22, 180, 0],
                            spine: [24, 0, 0], chest: [22, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-86, 12, -10], leftElbow: 20,
                            rightShoulder: [-48, -12, 22], rightElbow: 64,
                            leftHip: [-30, 0, -14], leftKnee: 40, rightHip: [-30, 0, 14], rightKnee: 40
                        )
                    ),
                    grips: [GripMarker(id: "fa-g3", label: "Jambe haute sur nuque", worldPosition: [-0.06, 1.24, -0.12])],
                    forceVectors: [ForceVector(id: "fa-f2", label: "Impulsion aérienne", origin: [0.16, 0.72, 0.22], direction: [0.18, 0.44, -0.26])]
                ),
                TechniquePhase(
                    id: "fa-3", index: 2, title: "Chute Contrôlée en Ciseau",
                    instruction: "Serrez les genoux autour du bras tendu : le poids combiné de vos jambes entraîne Uke directement au tatami.",
                    biomechanicalCue: "Arrondissez légèrement le dos pour absorber l'atterrissage en douceur.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.42, 0.38, 0.08], rootRotation: [-84, -86, 0],
                            spine: [12, 0, 0], chest: [12, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-74, 16, -14], leftElbow: 92,
                            rightShoulder: [-74, -16, 14], rightElbow: 92,
                            leftHip: [-88, 0, -12], leftKnee: 74, rightHip: [-92, 0, 14], rightKnee: 72
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.24, 0.48, 0.26], rootRotation: [32, 180, 0],
                            spine: [24, 0, 0], chest: [22, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-92, 8, -8], leftElbow: 10,
                            rightShoulder: [-42, -12, 26], rightElbow: 64,
                            leftHip: [-36, 0, -18], leftKnee: 84, rightHip: [-36, 0, 18], rightKnee: 84
                        )
                    ),
                    grips: [],
                    forceVectors: [ForceVector(id: "fa-f3", label: "Entraînement au sol", origin: [-0.08, 0.68, -0.12], direction: [0, -0.46, 0])]
                ),
                TechniquePhase(
                    id: "fa-4", index: 3, title: "Verrouillage & Hyperextension Finale",
                    instruction: "Atterrissez genoux pincés, pouce d'Uke vers le plafond, et élevez les hanches pour finaliser la soumission.",
                    biomechanicalCue: "Transitions instantanée de 0 à 100% de contrôle au contact du tatami.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.40, 0.26, 0.10], rootRotation: [-78, -90, 0],
                            spine: [-10, 0, 0], chest: [-8, 0, 0], head: [12, 0, 0],
                            leftShoulder: [-68, 14, -12], leftElbow: 98,
                            rightShoulder: [-68, -14, 12], rightElbow: 98,
                            leftHip: [-74, 0, -10], leftKnee: 70, rightHip: [-82, 0, 12], rightKnee: 68
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.26, 0.18, 0.24], rootRotation: [-78, 166, 22],
                            spine: [18, 0, 0], chest: [18, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-98, 6, -6], leftElbow: 4,
                            rightShoulder: [-42, -14, 26], rightElbow: 66,
                            leftHip: [-56, 0, -20], leftKnee: 88, rightHip: [-56, 0, 20], rightKnee: 88
                        )
                    ),
                    grips: [GripMarker(id: "fa-g4", label: "Finition Juji-Gatame", worldPosition: [0.22, 0.44, -0.02])],
                    forceVectors: [ForceVector(id: "fa-f4", label: "Extension pelvienne", origin: [0.18, 0.24, -0.02], direction: [0, 0.42, 0])]
                )
            ]
        ),

        Technique(
            id: "matrix-back-take",
            name: "Matrix Back Take (K-Guard → Dos)",
            japaneseName: "Matrix Ushiro",
            belt: .black,
            difficulty: 10,
            discipline: .both,
            category: .backControl,
            startingPosition: "Garde Ouverte / K-Guard",
            endingPosition: "Prise de dos avec contrôle de hanches",
            summary: "L'une des prises de dos les plus innovantes du JJB contemporain : passez sous la jambe en K-Guard, glissez le pied en crochet derrière le genou et pivotez autour du dos comme dans Matrix.",
            keyDetails: [
                "Coupez l'angle en K-Guard pour passer la tête sous la cuisse d'Uke et contrôler sa jambe lointaine.",
                "Insérez le crochet Matrix derrière le genou avant d'Uke pour l'empêcher de reculer.",
                "Tendez la jambe de levier tout en tirant la hanche vers vous pour exposer intégralement son dos."
            ],
            commonMistakes: [
                "Laisser Uke écraser votre genou supérieur au sol.",
                "Oublier le contrôle de la cheville lointaine lors de la rotation.",
                "Relâcher la tension du crochet derrière le genou."
            ],
            counters: ["Backstep vers Saddle", "Dégagement du pied avant la rotation"],
            followUps: ["Backside 50/50 Heel Hook", "Rear Naked Choke", "Bow and Arrow Choke"],
            targetAnatomy: "Rotation pelvienne par levier poplité (creux du genou)",
            recommendedCamera: .overhead,
            mocapAsset: MocapAssetReference(usdzFileName: "black_matrix_back_take.usdz", durationSeconds: 4.8),
            phases: [
                TechniquePhase(
                    id: "mat-1", index: 0, title: "Entrée en K-Guard",
                    instruction: "Enroulez votre bras droit sous la jambe avant d'Uke tout en verrouillant votre genou droit devant sa poitrine.",
                    biomechanicalCue: "Angle de 90° sous le centre de gravité d'Uke.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.26, 0.16, -0.24], rootRotation: [-86, -46, -28],
                            spine: [16, 0, 0], chest: [16, 0, 0], head: [18, 0, 0],
                            leftShoulder: [-70, 18, -18], leftElbow: 72,
                            rightShoulder: [-86, -22, 16], rightElbow: 82,
                            leftHip: [-76, 0, -26], leftKnee: 86, rightHip: [-96, 0, 20], rightKnee: 96
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.10, 0.84, 0.44], rootRotation: [10, 180, 0],
                            spine: [16, 0, 0], chest: [14, 0, 0], head: [10, 0, 0],
                            leftShoulder: [-44, 12, -20], leftElbow: 58,
                            rightShoulder: [-44, -12, 20], rightElbow: 58,
                            leftHip: [-26, 0, -14], leftKnee: 34, rightHip: [-20, 0, 14], rightKnee: 26
                        )
                    ),
                    grips: [GripMarker(id: "mx-g1", label: "Underhook cuisse (K-Guard)", worldPosition: [0.02, 0.44, -0.14])],
                    forceVectors: [ForceVector(id: "mx-f1", label: "Rotation sous Uke", origin: [0.12, 0.22, 0.12], direction: [0.28, 0, -0.36])]
                ),
                TechniquePhase(
                    id: "mat-2", index: 1, title: "Crochet Matrix derrière le Genou",
                    instruction: "Insérez votre pied gauche en crochet actif dans le creux poplité d'Uke et saisissez sa hanche lointaine.",
                    biomechanicalCue: "Extension progressive du crochet Matrix pour faire basculer son bassin vers le sol.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.46, 0.20, 0.16], rootRotation: [-84, -108, -42],
                            spine: [18, 0, 0], chest: [16, 0, 0], head: [16, 0, 0],
                            leftShoulder: [-78, 22, -16], leftElbow: 76,
                            rightShoulder: [-82, -24, 16], rightElbow: 80,
                            leftHip: [-92, 0, -20], leftKnee: 78, rightHip: [-72, 0, 22], rightKnee: 84
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.16, 0.56, 0.36], rootRotation: [-14, 158, 14],
                            spine: [18, 0, 0], chest: [16, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-46, 14, -24], leftElbow: 64,
                            rightShoulder: [-46, -14, 24], rightElbow: 64,
                            leftHip: [-52, 0, -18], leftKnee: 68, rightHip: [-44, 0, 18], rightKnee: 60
                        )
                    ),
                    grips: [GripMarker(id: "mx-g2", label: "Crochet Matrix (creux genou)", worldPosition: [-0.02, 0.34, -0.12])],
                    forceVectors: [ForceVector(id: "mx-f2", label: "Poussée levier Matrix", origin: [0.10, 0.32, -0.08], direction: [-0.42, 0.08, -0.14])]
                ),
                TechniquePhase(
                    id: "mat-3", index: 2, title: "Exposition du Dos & Contrôle Pelvien",
                    instruction: "Tirez les hanches d'Uke dans votre giron pendant que votre pied Matrix effondre sa base.",
                    biomechanicalCue: "Ses hanches tombent directement entre vos deux genoux.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0.20, 0.24, 0.56], rootRotation: [-48, -168, -14],
                            spine: [18, 0, 0], chest: [16, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-72, 20, -18], leftElbow: 78,
                            rightShoulder: [-74, -22, 18], rightElbow: 80,
                            leftHip: [-84, 0, -26], leftKnee: 82, rightHip: [-82, 0, 26], rightKnee: 84
                        ),
                        uke: FighterPose(
                            rootPosition: [-0.08, 0.22, 0.20], rootRotation: [-18, 170, 0],
                            spine: [18, 0, 0], chest: [16, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-46, 18, -22], leftElbow: 84,
                            rightShoulder: [-46, -18, 22], rightElbow: 84,
                            leftHip: [-76, 0, -20], leftKnee: 70, rightHip: [-76, 0, 20], rightKnee: 70
                        )
                    ),
                    grips: [GripMarker(id: "mx-g3", label: "Contrôle des hanches", worldPosition: [-0.02, 0.34, -0.12])],
                    forceVectors: [ForceVector(id: "mx-f3", label: "Traction vers le dos", origin: [0.02, 0.36, -0.12], direction: [0, 0.06, -0.34])]
                ),
                TechniquePhase(
                    id: "mat-4", index: 3, title: "Prise de Dos Complète",
                    instruction: "Verrouillez la ceinture de sécurité et fermez vos deux crochets pour contrôler le dos et attaquer le cou.",
                    biomechanicalCue: "Transition sans friction de la garde défensive au contrôle absolu du dos.",
                    keyframe: GrapplingKeyframe(
                        tori: FighterPose(
                            rootPosition: [0, 0.15, 0.56], rootRotation: [-8, 180, 0],
                            spine: [8, 0, 0], chest: [10, 0, 0], head: [8, 12, -8],
                            leftShoulder: [-64, 28, -28], leftElbow: 86,
                            rightShoulder: [-82, -24, 30], rightElbow: 92,
                            leftHip: [-86, 0, -38], leftKnee: 56, rightHip: [-86, 0, 38], rightKnee: 56
                        ),
                        uke: FighterPose(
                            rootPosition: [0, 0.14, 0.20], rootRotation: [-4, 180, 0],
                            spine: [12, 0, 0], chest: [12, 0, 0], head: [14, 0, 0],
                            leftShoulder: [-48, 22, -20], leftElbow: 104,
                            rightShoulder: [-48, -22, 20], rightElbow: 104,
                            leftHip: [-84, 0, -16], leftKnee: 54, rightHip: [-84, 0, 16], rightKnee: 54
                        )
                    ),
                    grips: [GripMarker(id: "mx-g4", label: "Back Control verrouillé", worldPosition: [0, 0.56, 0.04])],
                    forceVectors: []
                )
            ]
        )
    ]

    public static func techniques(for belt: BeltRank) -> [Technique] {
        allTechniques
            .filter { $0.belt == belt }
            .sorted { $0.difficulty < $1.difficulty }
    }

    public static func technique(id: String) -> Technique? {
        allTechniques.first { $0.id == id }
    }
}
