import React, { useMemo, useState } from 'react';
import {
  Pressable,
  SafeAreaView,
  ScrollView,
  StyleSheet,
  Text,
  TextInput,
  View,
} from 'react-native';
import { CATEGORIES } from './src/data';
import { darkTheme, lightTheme } from './src/theme';
import { SkillChip } from './src/components/SkillChip';

export default function App() {
  const [dark, setDark] = useState(false);
  const [query, setQuery] = useState('');
  const [favourites, setFavourites] = useState<Set<string>>(new Set());
  const [counter, setCounter] = useState(0);
  const theme = dark ? darkTheme : lightTheme;

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    if (!q) return CATEGORIES;
    return CATEGORIES.map((c) => ({
      ...c,
      skills: c.skills.filter((s) => s.toLowerCase().includes(q)),
    })).filter((c) => c.skills.length > 0);
  }, [query]);

  const toggleFavourite = (skill: string) =>
    setFavourites((prev) => {
      const next = new Set(prev);
      if (next.has(skill)) next.delete(skill);
      else next.add(skill);
      return next;
    });

  return (
    <SafeAreaView style={[styles.root, { backgroundColor: theme.background }]}>
      <View style={styles.header}>
        <Text style={[styles.title, { color: theme.text }]}>Skill Showcase</Text>
        <View style={styles.headerActions}>
          <Text style={[styles.favCount, { color: theme.text }]}>
            {'★'} {favourites.size}
          </Text>
          <Pressable
            onPress={() => setDark(!dark)}
            style={[styles.themeButton, { borderColor: theme.border }]}>
            <Text style={{ color: theme.text }}>{dark ? '☀️' : '🌙'}</Text>
          </Pressable>
        </View>
      </View>

      <TextInput
        value={query}
        onChangeText={setQuery}
        placeholder="Search skills"
        placeholderTextColor={theme.muted}
        style={[
          styles.search,
          { color: theme.text, borderColor: theme.border, backgroundColor: theme.surface },
        ]}
      />

      <View style={[styles.counterCard, { backgroundColor: theme.surface }]}>
        <Text style={[styles.counterText, { color: theme.text }]}>Counter: {counter}</Text>
        <View style={styles.counterButtons}>
          <Pressable onPress={() => setCounter(counter - 1)}><Text style={[styles.counterButton, { color: theme.accent }]}>−</Text></Pressable>
          <Pressable onPress={() => setCounter(counter + 1)}><Text style={[styles.counterButton, { color: theme.accent }]}>+</Text></Pressable>
          <Pressable onPress={() => setCounter(0)}><Text style={[styles.reset, { color: theme.accent }]}>Reset</Text></Pressable>
        </View>
      </View>

      <ScrollView>
        {filtered.map((category) => (
          <View key={category.name} style={styles.section}>
            <Text style={[styles.sectionTitle, { color: theme.text }]}>{category.name}</Text>
            <View style={styles.chips}>
              {category.skills.map((skill) => (
                <SkillChip
                  key={skill}
                  skill={skill}
                  favourite={favourites.has(skill)}
                  theme={theme}
                  onToggle={toggleFavourite}
                />
              ))}
            </View>
          </View>
        ))}
        {filtered.length === 0 && (
          <Text style={[styles.empty, { color: theme.muted }]}>No skills match your search.</Text>
        )}
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  root: { flex: 1, paddingHorizontal: 16 },
  header: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', paddingVertical: 12 },
  title: { fontSize: 24, fontWeight: '700' },
  headerActions: { flexDirection: 'row', alignItems: 'center', gap: 12 },
  favCount: { fontSize: 16 },
  themeButton: { borderWidth: 1, borderRadius: 999, paddingHorizontal: 10, paddingVertical: 6 },
  search: { borderWidth: 1, borderRadius: 8, paddingHorizontal: 12, paddingVertical: 10, marginBottom: 12 },
  counterCard: { borderRadius: 12, flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', padding: 12, marginBottom: 8 },
  counterText: { fontSize: 18, fontWeight: '600' },
  counterButtons: { flexDirection: 'row', alignItems: 'center', gap: 16 },
  counterButton: { fontSize: 24, fontWeight: '700' },
  reset: { fontSize: 16, fontWeight: '600' },
  section: { marginTop: 12 },
  sectionTitle: { fontSize: 17, fontWeight: '600', marginBottom: 4 },
  chips: { flexDirection: 'row', flexWrap: 'wrap' },
  empty: { padding: 24, textAlign: 'center' },
});
