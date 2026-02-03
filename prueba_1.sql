WITH base_contratistas AS (
    SELECT 
        t1.id_contratista,
        t1.nom_contratista,
        COUNT(t1.id_contrato) AS cantidad_contratos
    FROM Fuente_SECOP_A AS t1
    WHERE 
        UPPER(TRIM(t1.departamento_entidad)) = 'ANTIOQUIA'
        AND UPPER(TRIM(t1.municipio_entidad)) = 'MEDELLIN'
        AND UPPER(TRIM(t1.estado_proceso)) = 'CELEBRADO'
        AND t1.anio_firma_contrato BETWEEN 2022 AND 2024 # Esta es otra forma de escribir el filtro de años
    GROUP BY 
        t1.id_contratis
)
SELECT
    bc.id_contratista,
    bc.cantidad_contratos,
    t2.estado,
    t2.genero,
    CASE 
        WHEN t2.edad IS NULL OR TRIM(CAST(t2.edad AS VARCHAR)) = '' THEN 'NO REGISTRA'
        ELSE CAST(t2.edad AS VARCHAR)
    END AS edad,
    CASE 
        WHEN t2.ocupacion IS NULL OR TRIM(t2.ocupacion) = '' THEN 'NO REGISTRA'
        ELSE t2.ocupacion
    END AS ocupacion,
    t2.segmento,
    CASE 
        WHEN UPPER(TRIM(t2.segmento)) = 'PREFERENCIAL' THEN 'SI'
        ELSE 'NO'
    END AS segmento_preferencia
FROM base_contratistas AS bc
INNER JOIN Demografica_contratistas_B AS t2
    ON bc.id_contratista = t2.numero_id
WHERE 
    UPPER(TRIM(t2.estado)) = 'ACTIVO';