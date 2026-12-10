package com.artfudpro.mobilestarter.data

data class SkillCategory(val name: String, val skills: List<String>)

val CATEGORIES: List<SkillCategory> = listOf(
    SkillCategory("Frontend", listOf("Frontend", "Svelte", "Vue", "Redux", "Javascript", "Elm", "SolidJS", "React", "Typescript", "Angular")),
    SkillCategory("Backend", listOf("Node.js", "PHP", "Laravel", "Python", "Django", "Ruby", "Ruby on Rails", "Java", "C++", "Scala", "Haskell", "Erlang", "Elixir", "Go", "C", "Deno", "ASP.NET", "Rust", "Perl")),
    SkillCategory("Mobile", listOf("Kotlin", "Swift", "Dart", "Android", "Flutter", "iOS", "React Native")),
    SkillCategory("Database", listOf("MySQL", "MongoDB", "Postgres")),
    SkillCategory("Blockchain", listOf("Solidity", "Move")),
    SkillCategory("Design & Creative", listOf("UI/UX Design", "Graphic Design", "Illustration", "Game Design", "Presentation Design", "Photography", "Video", "Video Editing")),
    SkillCategory("Content & Business", listOf("Research", "Social Media", "Writing", "Community Manager", "Business Development")),
)

val ALL_SKILLS: List<String> = CATEGORIES.flatMap { it.skills }
