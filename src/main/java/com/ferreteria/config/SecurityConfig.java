package com.ferreteria.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.oauth2.client.registration.ClientRegistrationRepository;
import org.springframework.security.oauth2.client.web.DefaultOAuth2AuthorizationRequestResolver;
import org.springframework.security.oauth2.client.web.OAuth2AuthorizationRequestResolver;
import org.springframework.security.oauth2.core.endpoint.OAuth2AuthorizationRequest;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
public class SecurityConfig {

	@Bean
	public SecurityFilterChain securityFilterChain(HttpSecurity http,
			ClientRegistrationRepository clientRegistrationRepository) throws Exception {
		http
				.csrf(csrf -> csrf.disable())
				.authorizeHttpRequests(auth -> auth.anyRequest().permitAll())
				.oauth2Login(oauth -> oauth
						.authorizationEndpoint(endpoint -> endpoint
								.authorizationRequestResolver(authorizationRequestResolver(clientRegistrationRepository)))
						.loginPage("/login")
						.defaultSuccessUrl("/oauth2/google/success", true));
		return http.build();
	}

	private OAuth2AuthorizationRequestResolver authorizationRequestResolver(
			ClientRegistrationRepository clientRegistrationRepository) {
		DefaultOAuth2AuthorizationRequestResolver resolver =
				new DefaultOAuth2AuthorizationRequestResolver(clientRegistrationRepository, "/oauth2/authorization");
		return new OAuth2AuthorizationRequestResolver() {
			@Override
			public OAuth2AuthorizationRequest resolve(jakarta.servlet.http.HttpServletRequest request) {
				return personalizar(resolver.resolve(request), request);
			}

			@Override
			public OAuth2AuthorizationRequest resolve(jakarta.servlet.http.HttpServletRequest request,
					String clientRegistrationId) {
				return personalizar(resolver.resolve(request, clientRegistrationId), request);
			}
		};
	}

	private OAuth2AuthorizationRequest personalizar(OAuth2AuthorizationRequest authorizationRequest,
			jakarta.servlet.http.HttpServletRequest request) {
		if (authorizationRequest == null || !"select_account".equals(request.getParameter("prompt"))) {
			return authorizationRequest;
		}
		return OAuth2AuthorizationRequest.from(authorizationRequest)
				.additionalParameters(parameters -> parameters.put("prompt", "select_account"))
				.build();
	}
}
