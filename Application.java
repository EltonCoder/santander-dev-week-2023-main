package br.com.elton.app;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

import io.swagger.v3.oas.annotations.OpenAPIDefinition;
import io.swagger.v3.oas.annotations.enums.SecuritySchemeType;
import io.swagger.v3.oas.annotations.info.Contact;
import io.swagger.v3.oas.annotations.info.Info;
import io.swagger.v3.oas.annotations.servers.Server;

/**
 * Initializes our RESTful API.
 */

@OpenAPIDefinition(
        info = @Info(
                title = "Santander-api-de-Elton",
                version = "0.0.1",
                description = "API de simulação bancária para gerenciamento de usuários, contas, cartões, recursos e notícias.",
                contact = @Contact(name = "Elton Tavares de Souza", email = "elton.develop@hotmail.com")
        ),
        servers = {@Server(url = "/", description = "Default Server URL")}
)
@SpringBootApplication
public class Application {
	public static void main(String[] args) {
		SpringApplication.run(Application.class, args);
	}
}
