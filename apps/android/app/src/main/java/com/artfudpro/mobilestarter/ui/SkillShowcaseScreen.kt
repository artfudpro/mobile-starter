package com.artfudpro.mobilestarter.ui

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Add
import androidx.compose.material.icons.filled.DarkMode
import androidx.compose.material.icons.filled.LightMode
import androidx.compose.material.icons.filled.Remove
import androidx.compose.material.icons.filled.Star
import androidx.compose.material.icons.filled.StarBorder
import androidx.compose.material3.Card
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.FilterChip
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import com.artfudpro.mobilestarter.data.CATEGORIES

@OptIn(ExperimentalMaterial3Api::class, ExperimentalLayoutApi::class)
@Composable
fun SkillShowcaseScreen(isDark: Boolean, onToggleTheme: () -> Unit) {
    var query by remember { mutableStateOf("") }
    var favourites by remember { mutableStateOf(setOf<String>()) }
    var counter by remember { mutableIntStateOf(0) }

    val filtered = remember(query) {
        val q = query.trim().lowercase()
        if (q.isEmpty()) CATEGORIES
        else CATEGORIES.map { c ->
            c.copy(skills = c.skills.filter { it.lowercase().contains(q) })
        }.filter { it.skills.isNotEmpty() }
    }

    Scaffold(
        topBar = {
            TopAppBar(
                title = { Text("Skill Showcase") },
                actions = {
                    Text("★ ${favourites.size}")
                    IconButton(onClick = onToggleTheme) {
                        Icon(
                            imageVector = if (isDark) Icons.Filled.LightMode else Icons.Filled.DarkMode,
                            contentDescription = "Toggle theme"
                        )
                    }
                }
            )
        }
    ) { padding ->
        Column(
            modifier = Modifier.fillMaxSize().padding(padding).padding(horizontal = 16.dp)
        ) {
            OutlinedTextField(
                value = query,
                onValueChange = { query = it },
                label = { Text("Search skills") },
                modifier = Modifier.fillMaxWidth().padding(vertical = 8.dp),
                singleLine = true
            )
            Card(modifier = Modifier.fillMaxWidth()) {
                Row(
                    modifier = Modifier.fillMaxWidth().padding(12.dp),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text("Counter: $counter", style = MaterialTheme.typography.titleMedium)
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        IconButton(onClick = { counter-- }) {
                            Icon(Icons.Filled.Remove, contentDescription = "Decrease")
                        }
                        IconButton(onClick = { counter++ }) {
                            Icon(Icons.Filled.Add, contentDescription = "Increase")
                        }
                        TextButton(onClick = { counter = 0 }) { Text("Reset") }
                    }
                }
            }
            LazyColumn(modifier = Modifier.fillMaxSize()) {
                items(filtered) { category ->
                    Text(
                        category.name,
                        style = MaterialTheme.typography.titleMedium,
                        modifier = Modifier.padding(top = 16.dp, bottom = 4.dp)
                    )
                    FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        category.skills.forEach { skill ->
                            val selected = favourites.contains(skill)
                            FilterChip(
                                selected = selected,
                                onClick = {
                                    favourites = if (selected) favourites - skill else favourites + skill
                                },
                                label = { Text(skill) },
                                leadingIcon = {
                                    Icon(
                                        imageVector = if (selected) Icons.Filled.Star else Icons.Filled.StarBorder,
                                        contentDescription = null
                                    )
                                }
                            )
                        }
                    }
                }
                if (filtered.isEmpty()) {
                    item { Text("No skills match your search.", modifier = Modifier.padding(24.dp)) }
                }
            }
        }
    }
}
