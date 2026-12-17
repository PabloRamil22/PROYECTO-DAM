package com.dam.analizador;

import java.math.BigDecimal;
import java.util.List;
import java.util.Locale;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/companies")
public class CompanyController {

    /** GET /api/companies/NVDA  -> datos de prueba (aún sin APIs ni base de datos). */
    @GetMapping("/{ticker}")
    public CompanyDto getCompany(@PathVariable String ticker) {
        String t = ticker.trim().toUpperCase(Locale.ROOT);
        return new CompanyDto(
                t,
                "Empresa de prueba (" + t + ")",
                "Technology",
                new BigDecimal("123.45"),
                "USD",
                72,
                "Datos de ejemplo. Aquí irá el resumen generado automáticamente.",
                List.of("Ingresos crecientes", "Márgenes altos"),
                List.of("Valoración elevada", "Dependencia de pocos clientes")
        );
    }
}
