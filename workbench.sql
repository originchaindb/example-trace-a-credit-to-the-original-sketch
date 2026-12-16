-- Trace a credit to the original sketch
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.frames (id TEXT PRIMARY KEY, based_on TEXT, artist TEXT);

INSERT INTO unishop.frames VALUES ('Sketch', NULL, 'Isha'), ('Colour', 'Sketch', 'Teo'), ('Final', 'Colour', 'Bo');

SELECT id, based_on
FROM unishop.frames
WHERE id = 'Final';

SELECT a.artist, b.artist
FROM unishop.frames a
JOIN unishop.frames b ON a.based_on = b.id
WHERE a.id = 'Colour';
