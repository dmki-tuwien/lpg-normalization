LOAD CSV WITH HEADERS FROM 'https://zenodo.org/records/18479732/files/London_stations.csv?download=1' AS row
MERGE (s:Station {name: row.Station})
SET s.latitude = ToFloat(row.Latitude),
    s.longitude = ToFloat(row.Longitude),
    s.zone = row.Zone,
    s.zoneOriginal = row.Zone_original;

LOAD CSV WITH HEADERS FROM 'https://zenodo.org/records/18479732/files/London_tube_lines.csv?download=1' as row
MATCH (a:Station {name: row.From_Station})
MATCH (b:Station {name: row.To_Station})
CREATE (a)-[:CONNECTED_THROUGH {line: row.Tube_Line, color: row.Color, type: row.Type}]->(b)
CREATE (b)-[:CONNECTED_THROUGH {line: row.Tube_Line, color: row.Color, type: row.Type}]->(a);

