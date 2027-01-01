package ug.co.tradeshift.androidproof.ui

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Button
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.launch

sealed interface WorkspaceUiState {
    data object Loading : WorkspaceUiState
    data class Loaded(val organisationName: String, val recordTitle: String) : WorkspaceUiState
    data object AccessDenied : WorkspaceUiState
    data object SessionExpired : WorkspaceUiState
    data object ContextSwitched : WorkspaceUiState
    data object Unavailable : WorkspaceUiState
}

@Composable
fun WorkspaceScreen(
    initialState: WorkspaceUiState = WorkspaceUiState.Loading,
    onLoadRecord: suspend () -> WorkspaceUiState = { WorkspaceUiState.SessionExpired }
) {
    var state by remember { mutableStateOf(initialState) }
    val scope = rememberCoroutineScope()

    Column(
        modifier = Modifier.fillMaxSize().padding(24.dp).testTag("workspace-screen"),
        verticalArrangement = Arrangement.spacedBy(12.dp)
    ) {
        Text("Tradeshift Uganda", style = MaterialTheme.typography.headlineMedium)
        Text("Protected workspace — synthetic proof")

        when (val current = state) {
            WorkspaceUiState.Loading -> Text("Loading organisation workspace", Modifier.testTag("state-loading"))
            is WorkspaceUiState.Loaded -> {
                Text("Organisation: " + current.organisationName, Modifier.testTag("state-loaded"))
                Text(current.recordTitle)
            }
            WorkspaceUiState.AccessDenied -> Text("Access denied for this organisation.", Modifier.testTag("state-denied"))
            WorkspaceUiState.SessionExpired -> Text("Session expired. Sign in again.", Modifier.testTag("state-expired"))
            WorkspaceUiState.ContextSwitched -> Text("Organisation context changed. Access is being revalidated.", Modifier.testTag("state-context-switched"))
            WorkspaceUiState.Unavailable -> Text("The protected service is temporarily unavailable.", Modifier.testTag("state-unavailable"))
        }

        Spacer(Modifier.height(8.dp))
        Button(onClick = {
            scope.launch {
                state = WorkspaceUiState.Loading
                state = onLoadRecord()
            }
        }) { Text("Load from shared API") }
        Button(onClick = {
            state = WorkspaceUiState.Loaded("Synthetic Buyer Org", "Synthetic sourcing request")
        }) { Text("Show authorised state") }
        Button(onClick = { state = WorkspaceUiState.AccessDenied }) { Text("Simulate access denied") }
        Button(onClick = { state = WorkspaceUiState.SessionExpired }) { Text("Simulate expired session") }
        Button(onClick = { state = WorkspaceUiState.ContextSwitched }) { Text("Switch organisation context") }
    }
}
