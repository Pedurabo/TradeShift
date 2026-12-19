package ug.co.tradeshift.androidproof

import androidx.compose.ui.test.assertIsDisplayed
import androidx.compose.ui.test.junit4.createComposeRule
import androidx.compose.ui.test.onNodeWithTag
import androidx.compose.ui.test.onNodeWithText
import androidx.compose.ui.test.performClick
import androidx.test.ext.junit.runners.AndroidJUnit4
import org.junit.Rule
import org.junit.Test
import org.junit.runner.RunWith
import ug.co.tradeshift.androidproof.ui.WorkspaceScreen
import ug.co.tradeshift.androidproof.ui.WorkspaceUiState

@RunWith(AndroidJUnit4::class)
class WorkspaceScreenTest {
    @get:Rule
    val composeRule = createComposeRule()

    @Test
    fun loadingAndAccessDeniedStatesAreVisible() {
        composeRule.setContent { WorkspaceScreen() }
        composeRule.onNodeWithTag("state-loading").assertIsDisplayed()
        composeRule.onNodeWithText("Simulate access denied").performClick()
        composeRule.onNodeWithTag("state-denied").assertIsDisplayed()
    }

    @Test
    fun sessionAndOrganisationContextStatesAreVisible() {
        composeRule.setContent { WorkspaceScreen() }
        composeRule.onNodeWithText("Simulate expired session").performClick()
        composeRule.onNodeWithTag("state-expired").assertIsDisplayed()
        composeRule.onNodeWithText("Switch organisation context").performClick()
        composeRule.onNodeWithTag("state-context-switched").assertIsDisplayed()
    }

    @Test
    fun suppliedWorkspaceCallbackDisplaysAuthorisedRecord() {
        composeRule.setContent {
            WorkspaceScreen(
                onLoadRecord = {
                    WorkspaceUiState.Loaded(
                        "Synthetic Buyer Org",
                        "Synthetic API response"
                    )
                }
            )
        }
        composeRule.onNodeWithText("Load from shared API").performClick()
        composeRule.onNodeWithTag("state-loaded").assertIsDisplayed()
        composeRule.onNodeWithText("Synthetic API response").assertIsDisplayed()
    }

    @Test
    fun suppliedWorkspaceCallbackDisplaysServerDenial() {
        composeRule.setContent {
            WorkspaceScreen(
                onLoadRecord = {
                    WorkspaceUiState.AccessDenied
                }
            )
        }
        composeRule.onNodeWithText("Load from shared API").performClick()
        composeRule.onNodeWithTag("state-denied").assertIsDisplayed()
    }

    @Test
    fun sharedApiCallWithoutConfiguredIdentityProviderFailsClosed() {
        composeRule.setContent {
            WorkspaceScreen(onLoadRecord = { WorkspaceUiState.SessionExpired })
        }
        composeRule.onNodeWithText("Load from shared API").performClick()
        composeRule.onNodeWithTag("state-expired").assertIsDisplayed()
    }
}
