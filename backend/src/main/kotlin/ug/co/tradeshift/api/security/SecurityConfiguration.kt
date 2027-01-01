package ug.co.tradeshift.api.security

import org.springframework.context.annotation.Bean
import org.springframework.context.annotation.Configuration
import org.springframework.http.HttpMethod
import org.springframework.security.config.Customizer
import org.springframework.security.config.http.SessionCreationPolicy
import org.springframework.security.config.annotation.web.builders.HttpSecurity
import org.springframework.security.web.SecurityFilterChain

@Configuration
class SecurityConfiguration {
    @Bean
    fun securityFilterChain(http: HttpSecurity): SecurityFilterChain =
        http
            .csrf { it.disable() }
            .sessionManagement { it.sessionCreationPolicy(SessionCreationPolicy.STATELESS) }
            .authorizeHttpRequests { auth ->
                auth.requestMatchers("/actuator/health").permitAll()
                auth.requestMatchers(HttpMethod.GET, "/api/v1/public/**").permitAll()
                auth.requestMatchers(HttpMethod.GET, "/api/v1/**").authenticated()
                // Narrow synthetic-proof write routes; membership, flag and version are enforced in the service.
                auth.requestMatchers(HttpMethod.PUT, "/api/v1/organizations/*/supplier-application/draft").authenticated()
                auth.requestMatchers(HttpMethod.POST, "/api/v1/organizations/*/supplier-application/submit").authenticated()
                auth.requestMatchers(HttpMethod.PUT, "/api/v1/organizations/*/product-drafts/*").authenticated()
                auth.requestMatchers(HttpMethod.POST, "/api/v1/organizations/*/product-drafts/*/archive").authenticated()
                auth.requestMatchers(HttpMethod.PUT, "/api/v1/organizations/*/rfq-rehearsals/*").authenticated()
                auth.requestMatchers(HttpMethod.POST, "/api/v1/organizations/*/rfq-rehearsals/*/issue").authenticated()
                auth.requestMatchers(HttpMethod.POST, "/api/v1/organizations/*/rfq-rehearsals/*/quote").authenticated()
                auth.requestMatchers(HttpMethod.POST, "/api/v1/organizations/*/rfq-rehearsals/*/messages").authenticated()
                auth.anyRequest().denyAll()
            }
            .oauth2ResourceServer { oauth2 -> oauth2.jwt(Customizer.withDefaults()) }
            .build()
}
