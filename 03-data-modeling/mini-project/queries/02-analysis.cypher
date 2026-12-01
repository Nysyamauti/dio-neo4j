// SOCIAL NETWORK ANALYSIS - BUSINESS QUESTIONS & CYPHER QUERIES

// 1. Influential Users (Degree Centrality)
// Rank users based on their total number of followers.
MATCH (follower:User)-[:FOLLOWS]->(u:User)
RETURN u.name AS InfluentialUser, COUNT(follower) AS TotalFollowers
ORDER BY TotalFollowers DESC;

// 2. Post Engagement Analysis
// Measure total engagement per post by combining distinct likes and comments.
MATCH (p:Post)
OPTIONAL MATCH (uLike:User)-[:LIKED]->(p)
OPTIONAL MATCH (c:Comment)-[:ON_POST]->(p)
RETURN p.title AS Post,
       COUNT(DISTINCT uLike) AS TotalLikes,
       COUNT(DISTINCT c) AS TotalComments,
       (COUNT(DISTINCT uLike) + COUNT(DISTINCT c)) AS TotalEngagement
ORDER BY TotalEngagement DESC;

// 3. Central Community Hubs (Bridge Users)
// Identify users who participate in multiple groups, acting as bridges between communities.
MATCH (u:User)-[:MEMBER_OF]->(g:Group)
WITH u, COUNT(g) AS TotalGroups, COLLECT(g.name) AS Groups
WHERE TotalGroups > 1
RETURN u.name AS CommunityHub, TotalGroups, Groups
ORDER BY TotalGroups DESC;

// 4. Friend-of-a-Friend Recommendation (Triadic Closure)
// Suggest users followed by Bananilson's connections whom he does not follow yet.
MATCH (u:User {name: 'Bananilson'})-[:FOLLOWS]->(friend:User)-[:FOLLOWS]->(suggested:User)
WHERE NOT (u)-[:FOLLOWS]->(suggested) AND u <> suggested
RETURN DISTINCT suggested.name AS SuggestedUser, COLLECT(friend.name) AS MutualConnections;