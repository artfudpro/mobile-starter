class SkillCategory {
  const SkillCategory(this.name, this.skills);
  final String name;
  final List<String> skills;
}

const List<SkillCategory> categories = [
  SkillCategory('Frontend', ['Frontend', 'Svelte', 'Vue', 'Redux', 'Javascript', 'Elm', 'SolidJS', 'React', 'Typescript', 'Angular']),
  SkillCategory('Backend', ['Node.js', 'PHP', 'Laravel', 'Python', 'Django', 'Ruby', 'Ruby on Rails', 'Java', 'C++', 'Scala', 'Haskell', 'Erlang', 'Elixir', 'Go', 'C', 'Deno', 'ASP.NET', 'Rust', 'Perl']),
  SkillCategory('Mobile', ['Kotlin', 'Swift', 'Dart', 'Android', 'Flutter', 'iOS', 'React Native']),
  SkillCategory('Database', ['MySQL', 'MongoDB', 'Postgres']),
  SkillCategory('Blockchain', ['Solidity', 'Move']),
  SkillCategory('Design & Creative', ['UI/UX Design', 'Graphic Design', 'Illustration', 'Game Design', 'Presentation Design', 'Photography', 'Video', 'Video Editing']),
  SkillCategory('Content & Business', ['Research', 'Social Media', 'Writing', 'Community Manager', 'Business Development']),
];

final List<String> allSkills =
    categories.expand((c) => c.skills).toList(growable: false);
