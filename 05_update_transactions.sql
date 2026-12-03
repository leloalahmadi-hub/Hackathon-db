USE HackathonDB;
GO

SELECT * FROM PERSON WHERE PersonID = 1001;

UPDATE PERSON
SET Email = 'sara.ahmed.new@example.com',
    Phone = '0509998877'
WHERE PersonID = 1001;

SELECT * FROM PERSON WHERE PersonID = 1001;
GO

SELECT * FROM HACKATHON WHERE HackathonID = 2002;

UPDATE HACKATHON
SET StartDate   = '20270111',
    EndDate     = '20270113',
    Location    = 'Jeddah Convention Hall',
    MaxTeamSize = 5
WHERE HackathonID = 2002;

SELECT * FROM HACKATHON WHERE HackathonID = 2002;
GO

SELECT * FROM TEAM WHERE TeamID = 3003;

UPDATE TEAM
SET TeamName = 'Smart Minds Pro'
WHERE TeamID = 3003;

SELECT * FROM TEAM WHERE TeamID = 3003;
GO

SELECT * FROM PROJECT WHERE ProjectID = 4001;

UPDATE PROJECT
SET Title         = 'AI Study Assistant Plus',
    Description   = 'An AI tool that builds personalised study plans for students.',
    SubmissionURL = 'https://example.com/ai-study-assistant-v2'
WHERE ProjectID = 4001;

SELECT * FROM PROJECT WHERE ProjectID = 4001;
GO

SELECT * FROM EVALUATION WHERE ProjectID = 4001 AND JudgeID = 1002;

UPDATE EVALUATION
SET Score    = 93.00,
    Feedback = 'Clear idea, very useful implementation.'
WHERE ProjectID = 4001 AND JudgeID = 1002;

SELECT * FROM EVALUATION WHERE ProjectID = 4001 AND JudgeID = 1002;
GO

SELECT * FROM TEAM_MEMBER WHERE TeamID = 3001;

UPDATE TEAM_MEMBER
SET Role = 'Designer'
WHERE TeamID = 3001 AND ParticipantID = 1005;

SELECT * FROM TEAM_MEMBER WHERE TeamID = 3001;
GO
