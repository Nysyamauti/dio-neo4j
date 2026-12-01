// 1. Create Users
MERGE (u1:User {name: 'Nicholas', age: 23, city: 'São Paulo'})
MERGE (u2:User {name: 'Rogerlandia', age: 20, city: 'Rio de Janeiro'})
MERGE (u3:User {name: 'Bananilson', age: 30, city: 'Xique-Xique'})
MERGE (u4:User {name: 'Carla', age: 27, city: 'Belo Horizonte'})

// 2. Create Groups
MERGE (g1:Group {name: 'Neo4j Lovers', description: 'Group for graph fans'})
MERGE (g2:Group {name: 'Dev Brasil', description: 'Developers community'})

// 3. Create Posts
MERGE (p1:Post {id: 1, title: 'How to model graphs', date: date('2026-09-25')})
MERGE (p2:Post {id: 2, title: 'Cypher tips', date: date('2026-11-01')})

// 4. Create Comments (Intermediate Nodes)
MERGE (c1:Comment {id: 101, text: 'Good one!', date: date('2026-09-28')})
MERGE (c2:Comment {id: 102, text: 'Liked the tips!', date: date('2026-11-30')})

// 5. Create Relationships
// Social Connections (FOLLOWS)
MERGE (u2)-[:FOLLOWS {since: date('2026-01-10')}]->(u1)
MERGE (u3)-[:FOLLOWS {since: date('2026-02-15')}]->(u1)
MERGE (u3)-[:FOLLOWS {since: date('2026-03-01')}]->(u2)
MERGE (u1)-[:FOLLOWS {since: date('2026-04-01')}]->(u4)

// Group Memberships (MEMBER_OF)
MERGE (u1)-[:MEMBER_OF {since: date('2025-12-13')}]->(g1)
MERGE (u2)-[:MEMBER_OF {since: date('2026-01-05')}]->(g1)
MERGE (u4)-[:MEMBER_OF {since: date('2026-03-15')}]->(g1)
MERGE (u2)-[:MEMBER_OF {since: date('2025-11-10')}]->(g2)
MERGE (u3)-[:MEMBER_OF {since: date('2026-02-21')}]->(g2)

// Content Creation & Engagement (POSTED, LIKED, COMMENTED, ON_POST)
MERGE (u1)-[:POSTED]->(p1)
MERGE (u2)-[:POSTED]->(p2)

MERGE (u2)-[:LIKED {date: date('2026-09-26')}]->(p1)
MERGE (u3)-[:LIKED {date: date('2026-09-27')}]->(p1)
MERGE (u1)-[:LIKED {date: date('2026-11-02')}]->(p2)
MERGE (u4)-[:LIKED {date: date('2026-11-05')}]->(p2)

MERGE (u2)-[:COMMENTED]->(c1)
MERGE (c1)-[:ON_POST]->(p1)

MERGE (u3)-[:COMMENTED]->(c2)
MERGE (c2)-[:ON_POST]->(p2);
