import XCTest
#if canImport(TATAMI)
@testable import TATAMI
#else
@testable import TATAMICore
#endif

final class CurriculumAndPoseTests: XCTestCase {
    func testAllFiveBeltsHaveTechniques() {
        for belt in BeltRank.allCases {
            let techs = CurriculumRepository.techniques(for: belt)
            XCTAssertFalse(techs.isEmpty, "Chaque ceinture doit contenir au moins une technique (\(belt.displayName))")
        }
    }

    func testEveryTechniqueHasFourPhasesAndValidDifficulty() {
        for tech in CurriculumRepository.allTechniques {
            XCTAssertTrue((1...10).contains(tech.difficulty), "Difficulté hors bornes pour \(tech.id)")
            XCTAssertEqual(tech.phases.count, 4, "4 phases attendues pour \(tech.id)")
            XCTAssertFalse(tech.keyDetails.isEmpty, "Détails clés manquants pour \(tech.id)")
            XCTAssertFalse(tech.mocapAsset.usdzFileName.isEmpty, "Référence USDZ manquante pour \(tech.id)")
        }
    }

    func testPoseInterpolationBoundariesAndMidpoint() {
        let tech = CurriculumRepository.allTechniques[0]
        let start = tech.pose(at: 0.0, resolveCollisions: false)
        let end = tech.pose(at: 1.0, resolveCollisions: false)
        let mid = tech.pose(at: 0.5, resolveCollisions: false)

        XCTAssertEqual(start, tech.phases.first?.keyframe)
        XCTAssertEqual(end, tech.phases.last?.keyframe)
        XCTAssertNotEqual(mid, start)
    }

    func testPhysicsAntiCollisionSolverPreventsClippingAndGroundSinking() {
        for tech in CurriculumRepository.allTechniques {
            for step in 0...10 {
                let t = Float(step) / 10.0
                let resolved = tech.pose(at: t, mirrored: false, resolveCollisions: true)
                let report = PhysicsCollisionSolver.audit(resolved)
                XCTAssertLessThanOrEqual(
                    report.maxInterFighterPenetration, 0.015,
                    "Collision inter-combattants détectée sur \(tech.id) à t=\(t) (\(report.maxInterFighterPenetration)m)"
                )
                XCTAssertLessThanOrEqual(
                    report.maxGroundPenetration, 0.005,
                    "Pénétration du tatami détectée sur \(tech.id) à t=\(t) (\(report.maxGroundPenetration)m)"
                )
            }
        }
    }

    func testPoseMirroringIsInvolution() {
        let original = CurriculumRepository.allTechniques[0].phases[1].keyframe
        let doubleMirrored = original.mirrored().mirrored()

        XCTAssertEqual(original.tori.rootPosition.x, doubleMirrored.tori.rootPosition.x, accuracy: 0.0001)
        XCTAssertEqual(original.tori.leftElbow, doubleMirrored.tori.leftElbow, accuracy: 0.0001)
        XCTAssertEqual(original.uke.rightKnee, doubleMirrored.uke.rightKnee, accuracy: 0.0001)
    }

    func testDisciplineFilterMatching() {
        XCTAssertTrue(Discipline.both.matches(filter: .gi))
        XCTAssertTrue(Discipline.both.matches(filter: .noGi))
        XCTAssertTrue(Discipline.gi.matches(filter: .gi))
        XCTAssertFalse(Discipline.gi.matches(filter: .noGi))
        XCTAssertTrue(Discipline.noGi.matches(filter: .noGi))
        XCTAssertFalse(Discipline.noGi.matches(filter: .gi))
    }
}
