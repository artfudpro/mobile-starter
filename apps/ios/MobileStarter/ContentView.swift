import SwiftUI

struct ContentView: View {
    @State private var query = ""
    @State private var favourites: Set<String> = []
    @State private var counter = 0
    @State private var isDark = false

    private var filtered: [SkillCategory] {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !q.isEmpty else { return categories }
        return categories.compactMap { category in
            let skills = category.skills.filter { $0.lowercased().contains(q) }
            return skills.isEmpty ? nil : SkillCategory(name: category.name, skills: skills)
        }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                TextField("Search skills", text: $query)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
                    .padding(.top, 8)

                HStack {
                    Text("Counter: \(counter)")
                        .font(.headline)
                    Spacer()
                    Button("−") { counter -= 1 }.font(.title2)
                    Button("+") { counter += 1 }.font(.title2)
                    Button("Reset") { counter = 0 }
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .padding(.horizontal)
                .padding(.top, 8)

                List {
                    ForEach(filtered) { category in
                        Section(category.name) {
                            FlexibleChips(
                                skills: category.skills,
                                favourites: favourites,
                                onToggle: { skill in
                                    if favourites.contains(skill) {
                                        favourites.remove(skill)
                                    } else {
                                        favourites.insert(skill)
                                    }
                                }
                            )
                        }
                    }
                    if filtered.isEmpty {
                        Text("No skills match your search.")
                            .foregroundStyle(.secondary)
                    }
                }
                .listStyle(.insetGrouped)
            }
            .navigationTitle("Skill Showcase")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack {
                        Text("★ \(favourites.count)")
                        Button(isDark ? "☀️" : "🌙") { isDark.toggle() }
                    }
                }
            }
            .preferredColorScheme(isDark ? .dark : .light)
        }
    }
}

/// A wrapping row of tappable skill chips, built with a flow layout.
struct FlexibleChips: View {
    let skills: [String]
    let favourites: Set<String>
    let onToggle: (String) -> Void

    var body: some View {
        FlowLayout(spacing: 8) {
            ForEach(skills, id: \.self) { skill in
                Button {
                    onToggle(skill)
                } label: {
                    Text("\(favourites.contains(skill) ? "★ " : "☆ ")\(skill)")
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .background(
                            favourites.contains(skill)
                                ? Color.accentColor
                                : Color(.secondarySystemBackground)
                        )
                        .foregroundStyle(
                            favourites.contains(skill) ? .white : .primary
                        )
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }
        }
    }
}

/// Simple flow layout: lays children out left-to-right, wrapping to new rows.
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = layout(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let positions = layout(proposal: ProposedViewSize(width: bounds.width, height: nil), subviews: subviews).positions
        for (index, subview) in subviews.enumerated() {
            subview.place(at: CGPoint(x: bounds.minX + positions[index].x, y: bounds.minY + positions[index].y), proposal: .unspecified)
        }
    }

    private func layout(proposal: ProposedViewSize, subviews: Subviews) -> (size: CGSize, positions: [CGPoint]) {
        let maxWidth = proposal.width ?? .infinity
        var positions: [CGPoint] = []
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0
        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x > 0 && x + size.width > maxWidth {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            positions.append(CGPoint(x: x, y: y))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
        return (CGSize(width: maxWidth, height: y + rowHeight), positions)
    }
}

#Preview {
    ContentView()
}
