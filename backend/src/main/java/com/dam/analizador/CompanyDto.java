package com.dam.analizador;

import java.math.BigDecimal;
import java.util.List;

/** Respuesta de la API. De momento son datos fijos de prueba. */
public record CompanyDto(
        String ticker,
        String name,
        String sector,
        BigDecimal price,
        String currency,
        int score,
        String summary,
        List<String> strengths,
        List<String> watchPoints
) {}
