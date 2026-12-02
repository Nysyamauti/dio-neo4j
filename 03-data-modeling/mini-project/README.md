# 🚀 DIO Challenge - Creating a Social Network Analysis System with Graphs

## 🔎 Challenge Context
Your task is to simulate a social network analysis system that uses graphs to identify user behaviors, influential profiles, and central community hubs. This is a classic use case for practicing graph data modeling and pattern querying. Initially, the system must be able to:
* Represent **users**, **comments**, **groups**, and **posts** as graph nodes.
* Represent interactions (such as **liking**, **following**, and **posting**) as directed relationships.
* Use **Cypher queries** to uncover influential users, engagement patterns, and community connections.

## ❗ Graph Data Model & Setup

### Nodes & Relationships
* **Nodes:** `:User`, `:Group`, `:Comment`, `:Post`
* **Relationships:** `[:COMMENTED]`, `[:FOLLOWS {since}]`, `[:LIKED {date}]`, `[:MEMBER_OF {since}]`, `[:ON_POST]`, `[:POSTED]`

### How to Run
1. Open a free instance on **Neo4j AuraDB** (Query tab).
2. Run [`01-seed.cypher`](./queries/01-seed.cypher) to populate the database using `MERGE` statements.
3. Execute the analytical queries from [`02-analysis.cypher`](./queries/02-analysis.cypher).

## 🔨 Business Questions & Cypher Solutions

### 1. Influential Users (Degree Centrality)
**Question:** Which users are the most influential in the network based on their total number of followers (`FOLLOWS`)?
```cypher
MATCH (follower:User)-[:FOLLOWS]->(u:User)
RETURN u.name AS InfluentialUser, COUNT(follower) AS TotalFollowers
ORDER BY TotalFollowers DESC
```

### 2. Post Engagement Analysis
**Question:** Which post generates the highest engagement combining likes (`LIKED`) and comments (`ON_POST`)?
```cypher
MATCH (p:Post)
OPTIONAL MATCH (uLike:User)-[:LIKED]->(p)
OPTIONAL MATCH (c:Comment)-[:ON_POST]->(p)
RETURN p.title AS Post,
       COUNT(DISTINCT uLike) AS TotalLikes,
       COUNT(DISTINCT c) AS TotalComments,
       (COUNT(DISTINCT uLike) + COUNT(DISTINCT c)) AS TotalEngagement
ORDER BY TotalEngagement DESC
```

### 3. Central Community Hubs
**Question:** Which users act as "bridges" by participating in multiple groups simultaneously?
```cypher
MATCH (u:User)-[:MEMBER_OF]->(g:Group)
WITH u, COUNT(g) AS TotalGroups, COLLECT(g.name) AS Groups
WHERE TotalGroups > 1
RETURN u.name AS CommunityHub, TotalGroups, Groups
ORDER BY TotalGroups DESC
```

### 4. Friend-of-a-Friend / Triadic Closure
**Question:** Which users are followed by people that Bananilson already follows, whom he does not follow directly yet?
```cypher
MATCH (u:User {name: 'Bananilson'})-[:FOLLOWS]->(friend:User)-[:FOLLOWS]->(suggested:User)
WHERE NOT (u)-[:FOLLOWS]->(suggested) AND u <> suggested
RETURN DISTINCT suggested.name AS SuggestedUser, COLLECT(friend.name) AS MutualConnections
```

## 📷 Graph Visualization

### 1. Database Schema (`CALL db.schema.visualization()`)
![Database Schema](./assets/01-schema-visualization.png)

### 2. Populated Social Network Graph (`MATCH (n)-[r]->(m) RETURN n, r, m`)
![Full Populated Graph](./assets/02-full-graph.png)

### 3. Influential Users Path
![Influential Users Graph](./assets/03-influential.png)

### 4. Post Engagement Analysis Path
> *Using the `WITH` clause to rank posts by total engagement (`likes + comments`) and a variable-length path (`*1..2`) to render both direct likes and intermediate comment nodes connected to the top post.*

```cypher
MATCH (p:Post)
OPTIONAL MATCH (uLike:User)-[:LIKED]->(p)
OPTIONAL MATCH (c:Comment)-[:ON_POST]->(p)
WITH p, (COUNT(DISTINCT uLike) + COUNT(DISTINCT c)) AS TotalEngagement
ORDER BY TotalEngagement DESC
LIMIT 1

MATCH path = (:User)-[:LIKED|COMMENTED*1..2]->(p)
RETURN path
```

![Post Engagement Analysis Path](./assets/04-post-engagement.png)

### 5. Central Community Hubs Path
```cypher
MATCH (u:User)-[:MEMBER_OF]->(g:Group)
WITH u, COUNT(g) AS TotalGroups
WHERE TotalGroups > 1
ORDER BY TotalGroups DESC

MATCH path = (u)-[:MEMBER_OF]->(g:Group)
RETURN path
```

![Central Community Hubs Path](./assets/05-community-hub.png)

### 6. Friend-of-a-Friend / Triadic Closure Path
```cypher
MATCH path = (u:User {name: 'Bananilson'})-[:FOLLOWS]->(friend:User)-[:FOLLOWS]->(suggested:User)
WHERE NOT (u)-[:FOLLOWS]->(suggested) AND u <> suggested
RETURN path
```

![Friend-of-a-Friend Path](./assets/06-friend.png)

## 🔑 Key Learnings
* **Mastering Advanced Cypher Clauses:** Learned how to combine new clauses and functions—such as `OPTIONAL MATCH`, `WITH`, `COUNT(DISTINCT ...)`, and `COLLECT()`—to aggregate metrics and filter results without losing graph context.
* **Preventing Cartesian Products in Aggregations:** Understood why chaining multiple `OPTIONAL MATCH` clauses requires `COUNT(DISTINCT ...)` to avoid inflated counts when measuring post engagement (likes + comments).
* **Rendering Analytical Queries as Graphs:** Practiced piping aggregated results through the `WITH` clause and using variable-length paths (`*1..2`) to visualize rankings and multi-hop connections (`RETURN path`) in Neo4j AuraDB.
* **Modeling Intermediate Nodes:** Applied graph modeling best practices by extracting comments into an intermediate `:Comment` node (`(:User)-[:COMMENTED]->(:Comment)-[:ON_POST]->(:Post)`), keeping relationships clean and extensible.
