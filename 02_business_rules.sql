USE HackathonDB;
GO

ALTER TABLE TEAM_MEMBER DROP CONSTRAINT FK_TEAM_MEMBER_TEAM;
ALTER TABLE TEAM_MEMBER ADD CONSTRAINT FK_TEAM_MEMBER_TEAM
    FOREIGN KEY (TeamID) REFERENCES TEAM (TeamID) ON DELETE CASCADE;
GO

CREATE TRIGGER TR_TEAM_MEMBER_Rules
ON TEAM_MEMBER
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM TEAM_MEMBER TM
        JOIN TEAM T ON T.TeamID = TM.TeamID
        WHERE TM.ParticipantID IN (SELECT ParticipantID FROM inserted)
        GROUP BY TM.ParticipantID, T.HackathonID
        HAVING COUNT(*) > 1
    )
        THROW 50001, 'A participant can join only one team per hackathon.', 1;

    IF EXISTS (
        SELECT 1
        FROM TEAM T
        JOIN HACKATHON H ON H.HackathonID = T.HackathonID
        WHERE T.TeamID IN (SELECT TeamID FROM inserted)
          AND (SELECT COUNT(*) FROM TEAM_MEMBER TM WHERE TM.TeamID = T.TeamID) > H.MaxTeamSize
    )
        THROW 50002, 'The team cannot exceed the hackathon''s maximum team size.', 1;
END;
GO

CREATE TRIGGER TR_TEAM_AddLeader
ON TEAM
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO TEAM_MEMBER (TeamID, ParticipantID, Role)
    SELECT TeamID, LeaderID, 'Team Leader'
    FROM inserted;
END;
GO

CREATE TRIGGER TR_TEAM_LeaderIsMember
ON TEAM
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted I
        WHERE NOT EXISTS (
            SELECT 1 FROM TEAM_MEMBER TM
            WHERE TM.TeamID = I.TeamID AND TM.ParticipantID = I.LeaderID
        )
    )
        THROW 50003, 'The new leader must already be a member of the team.', 1;
END;
GO

CREATE TRIGGER TR_TEAM_MEMBER_KeepLeader
ON TEAM_MEMBER
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM deleted D
        JOIN TEAM T ON T.TeamID = D.TeamID AND T.LeaderID = D.ParticipantID
    )
        THROW 50004, 'The team leader cannot be removed. Change the leader first.', 1;
END;
GO

CREATE TRIGGER TR_EVALUATION_AssignedJudge
ON EVALUATION
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted I
        JOIN PROJECT P ON P.ProjectID = I.ProjectID
        JOIN TEAM T    ON T.TeamID = P.TeamID
        WHERE NOT EXISTS (
            SELECT 1 FROM HACKATHON_JUDGE HJ
            WHERE HJ.HackathonID = T.HackathonID AND HJ.JudgeID = I.JudgeID
        )
    )
        THROW 50005, 'Only a judge assigned to the project''s hackathon can evaluate it.', 1;
END;
GO

CREATE TRIGGER TR_HACKATHON_JUDGE_BeforeJudging
ON HACKATHON_JUDGE
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM deleted D
        JOIN TEAM T       ON T.HackathonID = D.HackathonID
        JOIN PROJECT P    ON P.TeamID = T.TeamID
        JOIN EVALUATION E ON E.ProjectID = P.ProjectID AND E.JudgeID = D.JudgeID
    )
        THROW 50006, 'This judge has already evaluated projects in this hackathon.', 1;
END;
GO

CREATE TRIGGER TR_HACKATHON_MaxTeamSize
ON HACKATHON
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted I
        JOIN TEAM T ON T.HackathonID = I.HackathonID
        WHERE (SELECT COUNT(*) FROM TEAM_MEMBER TM WHERE TM.TeamID = T.TeamID) > I.MaxTeamSize
    )
        THROW 50007, 'Some teams already have more members than the new maximum team size.', 1;
END;
GO

SELECT name AS TriggerName, OBJECT_NAME(parent_id) AS TableName
FROM sys.triggers
ORDER BY TableName;
GO
