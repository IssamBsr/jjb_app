import Foundation
import Observation

/// ViewModel principal du catalogue progressif TATAMI.
/// Gère les filtres (ceinture, discipline Gi/No-Gi, catégorie, recherche) et la persistance
/// de la maîtrise des techniques dans UserDefaults.
@Observable
public final class CurriculumViewModel {
    public var searchQuery: String = ""
    public var selectedBelt: BeltRank? = nil
    public var selectedDiscipline: DisciplineFilter = .all
    public var selectedCategory: TechniqueCategory? = nil
    public var masteredTechniqueIDs: Set<String>

    private let storageKey = "com.tatami.masteredTechniques"

    public let allTechniques: [Technique] = CurriculumRepository.allTechniques

    public init() {
        let saved = UserDefaults.standard.stringArray(forKey: "com.tatami.masteredTechniques") ?? []
        self.masteredTechniqueIDs = Set(saved)
    }

    public var filteredTechniques: [Technique] {
        allTechniques
            .filter { tech in
                if let belt = selectedBelt, tech.belt != belt { return false }
                if !tech.discipline.matches(filter: selectedDiscipline) { return false }
                if let cat = selectedCategory, tech.category != cat { return false }
                if !searchQuery.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    let q = searchQuery.lowercased()
                    let matchName = tech.name.lowercased().contains(q)
                    let matchJP = tech.japaneseName?.lowercased().contains(q) ?? false
                    let matchPos = tech.startingPosition.lowercased().contains(q)
                    let matchSummary = tech.summary.lowercased().contains(q)
                    return matchName || matchJP || matchPos || matchSummary
                }
                return true
            }
            .sorted { lhs, rhs in
                if lhs.belt != rhs.belt { return lhs.belt < rhs.belt }
                return lhs.difficulty < rhs.difficulty
            }
    }

    public var overallMasteryProgress: Double {
        guard !allTechniques.isEmpty else { return 0 }
        return Double(masteredTechniqueIDs.count) / Double(allTechniques.count)
    }

    public func masteryProgress(for belt: BeltRank) -> Double {
        let beltTechs = allTechniques.filter { $0.belt == belt }
        guard !beltTechs.isEmpty else { return 0 }
        let mastered = beltTechs.filter { masteredTechniqueIDs.contains($0.id) }.count
        return Double(mastered) / Double(beltTechs.count)
    }

    public func isMastered(_ technique: Technique) -> Bool {
        masteredTechniqueIDs.contains(technique.id)
    }

    public func toggleMastered(_ technique: Technique) {
        if masteredTechniqueIDs.contains(technique.id) {
            masteredTechniqueIDs.remove(technique.id)
        } else {
            masteredTechniqueIDs.insert(technique.id)
        }
        UserDefaults.standard.set(Array(masteredTechniqueIDs), forKey: storageKey)
    }

    public var recommendedNextTechnique: Technique {
        allTechniques
            .sorted { ($0.belt.order, $0.difficulty) < ($1.belt.order, $1.difficulty) }
            .first { !masteredTechniqueIDs.contains($0.id) }
            ?? allTechniques[0]
    }
}
