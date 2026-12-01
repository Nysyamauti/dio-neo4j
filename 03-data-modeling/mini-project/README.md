# 🚀 DIO challenge - Creating a Social Network Analysis System with Graphs

## 🔎 Challenge Context
Your task is to simulate a social network analysis system that uses graphs to identify user behaviors, influential profiles, and central community hubs. This is a classic use case for practicing graph data modeling and pattern querying. At first, the system must be able to:
* Represent **users**, **comments**, **groups** and **posts** as graph nodes.
* Represent interactions (like **liking**, **following** and **posting**) as directed relationships.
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

### 1. Influential Users (Degree Centrality):
**Question:** Which users are more influents in the network considering the followers total numbers `FOLLOWS`?
```cypher
MATCH (follower:User)-[:FOLLOWS]->(u:User)
RETURN u.name AS InfluentialUser, COUNT(follower) AS TotalFollowers
ORDER BY TotalFollowers DESC
```

### 2. Post Engagement Analysis:
**Question:** Which post make more engajment plus likes (LIKED) and comments (ON_POST)?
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

### 3. Central Community Hubs:
Pergunta: Quais usuários atuam como "pontes" (bridges) participando de múltiplos grupos simultaneamente? (Vai identificar Rogerlandia conectando Neo4j Lovers e Dev Brasil).
**Question:** Which post make more engajment plus likes (LIKED) and comments (ON_POST)?
```cypher
MATCH (u:User)-[:MEMBER_OF]->(g:Group)
WITH u, COUNT(g) AS TotalGroups, COLLECT(g.name) AS Groups
WHERE TotalGroups > 1
RETURN u.name AS CommunityHub, TotalGroups, Groups
ORDER BY TotalGroups DESC
```

### 4. Friend-of-a-Friend / Triadic Closure:
Pergunta: Quais usuários são seguidos por pessoas que Bananilson já segue, mas que ele ainda não segue diretamente? (Clássico problema de recomendação de amizades em redes sociais).
**Question:** Which post make more engajment plus likes (LIKED) and comments (ON_POST)?
```cypher
MATCH (u:User {name: 'Bananilson'})-[:FOLLOWS]->(friend:User)-[:FOLLOWS]->(suggested:User)
WHERE NOT (u)-[:FOLLOWS]->(suggested) AND u <> suggested
RETURN DISTINCT suggested.name AS SuggestedUser, COLLECT(friend.name) AS MutualConnections
```

## 📷 Graph Visualization

## 🔑 Key Learnings