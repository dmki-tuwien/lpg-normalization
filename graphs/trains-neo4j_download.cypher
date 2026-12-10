CREATE CONSTRAINT FOR (s:Station) REQUIRE s.name IS UNIQUE;
CREATE CONSTRAINT FOR (ts:TrainService) REQUIRE ts.serviceid IS UNIQUE;
CREATE CONSTRAINT FOR ()-[st:STOPS_AT]-() REQUIRE st.stopid IS UNIQUE;

LOAD CSV WITH HEADERS FROM 'https://opendata.rijdendetreinen.nl/public/services/services-2025-11.csv.gz' AS row
CALL {
    WITH row
    MERGE (s:Station {name: row.`Stop:Station name`})
    MERGE (ts:TrainService {serviceid: row.`Service:RDT-ID`})
    CREATE (ts)-[st:STOPS_AT {stopid: row.`Stop:RDT-ID`}]->(s)
    SET ts.date = row.`Service:Date`,
        ts.type = row.`Service:Type`,
        ts.operator = row.`Service:Company`,
        ts.number = row.`Service:Train number`,
        ts.completely_cancelled = row.`Service:Completely cancelled`,
        ts.partly_cancelled = row.`Service:Partly cancelled`,
        st.code = row.`Stop:Station code`,
        st.arrival = row.`Stop:Arrival time`,
        st.departure = row.`Stop:Departure time`
} IN TRANSACTIONS OF 10000 ROWS;
