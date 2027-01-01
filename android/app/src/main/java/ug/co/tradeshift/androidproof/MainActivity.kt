package ug.co.tradeshift.androidproof

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.material3.MaterialTheme
import ug.co.tradeshift.androidproof.data.AccessTokenProvider
import ug.co.tradeshift.androidproof.data.WorkspaceRepository
import ug.co.tradeshift.androidproof.ui.WorkspaceScreen

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val tokenProvider = object : AccessTokenProvider {
            override suspend fun accessToken(): String? = null
        }
        val repository = WorkspaceRepository(BuildConfig.API_BASE_URL, tokenProvider)

        setContent {
            MaterialTheme {
                WorkspaceScreen(
                    onLoadRecord = { repository.loadRecord("org-a", "record-a") }
                )
            }
        }
    }
}
