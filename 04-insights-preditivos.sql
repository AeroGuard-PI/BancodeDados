USE AeroGuard;

CREATE INDEX idx_captura_maquina_comp_data
    ON captura (maquina_id, componentes_id, data_hora);

CREATE TABLE IF NOT EXISTS previsao_recurso (
    id INT PRIMARY KEY AUTO_INCREMENT,
    maquina_id INT NOT NULL,
    componentes_id INT NOT NULL,
    uso_atual DOUBLE NULL,
    taxa_hora DOUBLE NULL,
    limite_alerta INT NOT NULL DEFAULT 80,
    minutos_restantes INT NULL,
    estado VARCHAR(20) NOT NULL,
    diagnostico VARCHAR(140) NOT NULL,
    atualizado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT uq_previsao_maquina_comp UNIQUE (maquina_id, componentes_id),
    CONSTRAINT fk_previsao_maquina FOREIGN KEY (maquina_id) REFERENCES maquina(id),
    CONSTRAINT fk_previsao_componente FOREIGN KEY (componentes_id) REFERENCES componentes(id)
);
