
CREATE TABLE points (
match_id INTEGER NOT NULL,
point_id INTEGER NOT NULL,
server_name TEXT NOT NULL,
point_winner TEXT NOT NULL,
server_score TEXT NOT NULL,
returner_score TEXT NOT NULL,
game_score TEXT NOT NULL,
rally_length INTEGER NOT NULL,
PRIMARY KEY (match_id, point_id)
);


CREATE TABLE shots (
point_id INTEGER NOT NULL,
shot_number INTEGER NOT NULL,
player_name TEXT NOT NULL,
shot_type TEXT NOT NULL,
is_error BOOLEAN NOT NULL,
is_winner BOOLEAN NOT NULL,
ball_speed_mph FLOAT,
player_x_coord FLOAT,
player_y_coord FLOAT,
PRIMARY KEY (point_id, shot_number),
FOREIGN KEY (point_id) REFERENCES points(point_id)
);
