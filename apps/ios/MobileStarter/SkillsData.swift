import Foundation

struct SkillCategory: Identifiable {
    let id = UUID()
    let name: String
    let skills: [String]
}

let categories: [SkillCategory] = [
    SkillCategory(name: "Frontend", skills: ["Frontend", "Svelte", "Vue", "Redux", "Javascript", "Elm", "SolidJS", "React", "Typescript", "Angular"]),
    SkillCategory(name: "Backend", skills: ["Node.js", "PHP", "Laravel", "Python", "Django", "Ruby", "Ruby on Rails", "Java", "C++", "Scala", "Haskell", "Erlang", "Elixir", "Go", "C", "Deno", "ASP.NET", "Rust", "Perl"]),
    SkillCategory(name: "Mobile", skills: ["Kotlin", "Swift", "Dart", "Android", "Flutter", "iOS", "React Native"]),
    SkillCategory(name: "Database", skills: ["MySQL", "MongoDB", "Postgres"]),
    SkillCategory(name: "Blockchain", skills: ["Solidity", "Move"]),
    SkillCategory(name: "Design & Creative", skills: ["UI/UX Design", "Graphic Design", "Illustration", "Game Design", "Presentation Design", "Photography", "Video", "Video Editing"]),
    SkillCategory(name: "Content & Business", skills: ["Research", "Social Media", "Writing", "Community Manager", "Business Development"]),
]

let allSkills: [String] = categories.flatMap { $0.skills }
