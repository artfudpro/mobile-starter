import React from 'react';
import { Pressable, StyleSheet, Text } from 'react-native';
import type { Theme } from '../theme';

interface Props {
  skill: string;
  favourite: boolean;
  theme: Theme;
  onToggle: (skill: string) => void;
}

export function SkillChip({ skill, favourite, theme, onToggle }: Props) {
  return (
    <Pressable
      onPress={() => onToggle(skill)}
      accessibilityRole="button"
      accessibilityState={{ selected: favourite }}
      style={[
        styles.chip,
        { backgroundColor: theme.surface, borderColor: theme.border },
        favourite && { backgroundColor: theme.accent, borderColor: theme.accent },
      ]}>
      <Text style={[styles.label, { color: favourite ? '#ffffff' : theme.text }]}>
        {favourite ? '★ ' : '☆ '}
        {skill}
      </Text>
    </Pressable>
  );
}

const styles = StyleSheet.create({
  chip: {
    borderRadius: 999,
    borderWidth: 1,
    margin: 4,
    paddingHorizontal: 12,
    paddingVertical: 7,
  },
  label: { fontSize: 14 },
});
