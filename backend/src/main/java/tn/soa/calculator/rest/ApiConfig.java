package tn.soa.calculator.rest;
import org.springframework.context.annotation.Bean;import org.springframework.context.annotation.Configuration;import io.swagger.v3.oas.models.OpenAPI;import io.swagger.v3.oas.models.info.Info;
@Configuration public class ApiConfig { @Bean OpenAPI api(){return new OpenAPI().info(new Info().title("Calculatrice SOA API").version("1.0").description("API REST de gestion de l'historique des calculs"));} }
