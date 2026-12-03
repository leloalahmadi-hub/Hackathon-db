USE HackathonDB;
GO

SELECT HackathonID, Name, Location, StartDate, EndDate
FROM HACKATHON
WHERE StartDate > '2026-12-21';

SELECT t.TeamID, t.TeamName, p.FullName AS LeaderName
FROM TEAM t
INNER JOIN PERSON p
  ON t.LeaderID = p.PersonID
WHERE t.HackathonID = 2001;

SELECT p.FullName, tm.Role
FROM TEAM_MEMBER tm
INNER JOIN PERSON p
  ON tm.ParticipantID = p.PersonID
WHERE tm.TeamID = 3001;

SELECT TeamID, TeamName
FROM TEAM
WHERE TeamID NOT IN (
  SELECT TeamID
  FROM PROJECT);

SELECT p.FullName AS JudgeName, j.Organization, j.Expertise
FROM HACKATHON_JUDGE hj
INNER JOIN JUDGE j
  ON hj.JudgeID = j.PersonID
INNER JOIN PERSON p
  ON j.PersonID = p.PersonID
WHERE hj.HackathonID = 2001;

SELECT t.TeamName, COUNT(tm.ParticipantID) AS NumberOfMembers
FROM TEAM t
LEFT JOIN TEAM_MEMBER tm
  ON t.TeamID = tm.TeamID
WHERE t.HackathonID = 2001
GROUP BY t.TeamName;

SELECT pr.Title, AVG(e.Score) AS AverageScore
FROM PROJECT pr
INNER JOIN TEAM t
  ON pr.TeamID = t.TeamID
LEFT JOIN EVALUATION e
  ON pr.ProjectID = e.ProjectID
WHERE t.HackathonID = 2001
GROUP BY pr.Title;

SELECT t.TeamName, pr.Title, AVG(e.Score) AS AverageScore
FROM TEAM t
INNER JOIN PROJECT pr
  ON t.TeamID = pr.TeamID
INNER JOIN EVALUATION e
  ON pr.ProjectID = e.ProjectID
WHERE t.HackathonID = 2001
GROUP BY t.TeamName, pr.Title
ORDER BY AverageScore DESC;

SELECT pr.Title, p.FullName AS JudgeNotEvaluated
FROM PROJECT pr
INNER JOIN TEAM t
  ON pr.TeamID = t.TeamID
INNER JOIN HACKATHON_JUDGE hj
  ON t.HackathonID = hj.HackathonID
INNER JOIN PERSON p
  ON hj.JudgeID = p.PersonID
LEFT JOIN EVALUATION e
  ON pr.ProjectID = e.ProjectID AND hj.JudgeID = e.JudgeID
WHERE e.ProjectID IS NULL;

SELECT PersonID, FullName
FROM PERSON
WHERE PersonID IN (SELECT ParticipantID FROM TEAM_MEMBER)
  AND PersonID IN (SELECT JudgeID FROM HACKATHON_JUDGE);

SELECT TOP 1 WITH TIES p.FullName, COUNT(DISTINCT t.HackathonID) AS HackathonsJoined
FROM TEAM_MEMBER tm
INNER JOIN TEAM t
  ON tm.TeamID = t.TeamID
INNER JOIN PERSON p
  ON tm.ParticipantID = p.PersonID
GROUP BY p.PersonID, p.FullName
ORDER BY HackathonsJoined DESC;

SELECT TeamID, TeamName
FROM TEAM
WHERE HackathonID = 2002
  AND TeamID NOT IN (
    SELECT TeamID
    FROM TEAM_MEMBER
    WHERE Role = 'Designer');
GO
