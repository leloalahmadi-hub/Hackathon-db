USE HackathonDB;
GO

SELECT TM.ParticipantID, T.HackathonID, COUNT(*) AS TeamsInHackathon
FROM TEAM_MEMBER TM
JOIN TEAM T ON T.TeamID = TM.TeamID
GROUP BY TM.ParticipantID, T.HackathonID
HAVING COUNT(*) > 1;

SELECT T.TeamID, T.TeamName, COUNT(TM.ParticipantID) AS Members, H.MaxTeamSize
FROM TEAM T
JOIN HACKATHON H        ON H.HackathonID = T.HackathonID
LEFT JOIN TEAM_MEMBER TM ON TM.TeamID = T.TeamID
GROUP BY T.TeamID, T.TeamName, H.MaxTeamSize
HAVING COUNT(TM.ParticipantID) > H.MaxTeamSize;

SELECT T.TeamID, T.TeamName, T.LeaderID
FROM TEAM T
WHERE NOT EXISTS (
    SELECT 1 FROM TEAM_MEMBER TM
    WHERE TM.TeamID = T.TeamID AND TM.ParticipantID = T.LeaderID
);

SELECT E.ProjectID, E.JudgeID, T.HackathonID
FROM EVALUATION E
JOIN PROJECT P ON P.ProjectID = E.ProjectID
JOIN TEAM T    ON T.TeamID = P.TeamID
WHERE NOT EXISTS (
    SELECT 1 FROM HACKATHON_JUDGE HJ
    WHERE HJ.HackathonID = T.HackathonID AND HJ.JudgeID = E.JudgeID
);

SELECT P.PersonID, P.FullName
FROM PERSON P
WHERE P.PersonID NOT IN (SELECT PersonID FROM PARTICIPANT)
  AND P.PersonID NOT IN (SELECT PersonID FROM JUDGE);
GO
