package ug.co.tradeshift.androidproof.data

import java.net.HttpURLConnection
import java.net.URL
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.json.JSONObject
import ug.co.tradeshift.androidproof.ui.WorkspaceUiState

interface AccessTokenProvider {
    suspend fun accessToken(): String?
}

class WorkspaceRepository(
    private val apiBaseUrl: String,
    private val tokenProvider: AccessTokenProvider
) {
    suspend fun loadRecord(organizationId: String, recordId: String): WorkspaceUiState {
        if (!SAFE_ID.matches(organizationId) || !SAFE_ID.matches(recordId)) {
            return WorkspaceUiState.AccessDenied
        }
        val token = tokenProvider.accessToken()
            ?: return WorkspaceUiState.SessionExpired
        if (!apiBaseUrl.startsWith("https://")) {
            return WorkspaceUiState.Unavailable
        }

        return withContext(Dispatchers.IO) {
            var connection: HttpURLConnection? = null
            try {
                val endpoint = apiBaseUrl.trimEnd('/') +
                    "/api/v1/organizations/" + organizationId + "/records/" + recordId
                connection = URL(endpoint).openConnection() as HttpURLConnection
                connection.requestMethod = "GET"
                connection.connectTimeout = 5000
                connection.readTimeout = 5000
                connection.setRequestProperty("Accept", "application/json")
                connection.setRequestProperty("Authorization", "Bearer " + token)

                when (val status = connection.responseCode) {
                    in 200..299 -> {
                        val payload = connection.inputStream.bufferedReader().use { it.readText() }
                        val json = JSONObject(payload)
                        WorkspaceUiState.Loaded(
                            organisationName = json.getString("organizationId"),
                            recordTitle = json.getString("title")
                        )
                    }
                    HttpURLConnection.HTTP_UNAUTHORIZED -> WorkspaceUiState.SessionExpired
                    HttpURLConnection.HTTP_FORBIDDEN,
                    HttpURLConnection.HTTP_NOT_FOUND -> WorkspaceUiState.AccessDenied
                    else -> WorkspaceUiState.Unavailable
                }
            } catch (_: Exception) {
                WorkspaceUiState.Unavailable
            } finally {
                connection?.disconnect()
            }
        }
    }

    private companion object {
        val SAFE_ID = Regex("^[A-Za-z0-9_-]{1,120}$")
    }
}
