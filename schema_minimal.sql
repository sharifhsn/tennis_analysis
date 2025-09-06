CREATE TABLE minimal_points (
    match_id INTEGER NOT NULL,
    point_id INTEGER NOT NULL,
    server_name TEXT NOT NULL,
    point_winner TEXT NOT NULL,
    serve_number INTEGER NOT NULL CHECK (serve_number IN (1, 2)),
    point_end_type TEXT NOT NULL,
    PRIMARY KEY (match_id, point_id)
);
