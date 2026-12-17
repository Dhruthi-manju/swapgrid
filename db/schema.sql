CREATE TABLE stations (
    id           BIGSERIAL PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    city         VARCHAR(50)  NOT NULL,
    latitude     DOUBLE PRECISION NOT NULL,
    longitude    DOUBLE PRECISION NOT NULL,
    total_slots  INT NOT NULL CHECK (total_slots > 0),
    created_at   TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE battery_packs (
    id             BIGSERIAL PRIMARY KEY,
    serial_number  VARCHAR(50) NOT NULL UNIQUE,
    station_id     BIGINT REFERENCES stations(id),
    charge_pct     INT NOT NULL CHECK (charge_pct BETWEEN 0 AND 100),
    health_pct     INT NOT NULL CHECK (health_pct BETWEEN 0 AND 100),
    cycle_count    INT NOT NULL DEFAULT 0,
    status         VARCHAR(20) NOT NULL
                   CHECK (status IN ('CHARGING','FULL','IN_VEHICLE','RETIRED')),
    created_at     TIMESTAMP NOT NULL DEFAULT NOW()
);
