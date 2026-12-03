USE HackathonDB
GO

INSERT INTO PERSON (PersonID, FullName, Email, Phone)
VALUES (1001, 'Sara Ahmed', 'sara.ahmed@example.com', '0501112233')

INSERT INTO PERSON (PersonID, FullName, Email, Phone)
VALUES (1002, 'Omar Khalid', 'omar.khalid@example.com', '0502223344')

INSERT INTO PERSON (PersonID, FullName, Email, Phone)
VALUES (1003, 'Lina Faisal', 'lina.faisal@example.com', '0503334455')

INSERT INTO PERSON (PersonID, FullName, Email, Phone)
VALUES (1004, 'Maha Saleh', 'maha.saleh@example.com', '0504445566')

INSERT INTO PERSON (PersonID, FullName, Email, Phone)
VALUES (1005, 'Yousef Nasser', 'yousef.nasser@example.com', '0505556677')

INSERT INTO PERSON (PersonID, FullName, Email, Phone)
VALUES (1006, 'Noura Hassan', 'noura.hassan@example.com', '0506667788')

INSERT INTO PERSON (PersonID, FullName, Email, Phone)
VALUES (1007, 'Fahad Ali', 'fahad.ali@example.com', '0507778899')
GO

INSERT INTO PARTICIPANT (PersonID , University, Major)
VALUES (1001, 'Taibah University', 'Artificial Intelligence')

INSERT INTO PARTICIPANT (PersonID , University , Major)
VALUES (1002, 'Taibah University', 'Computer Science')

INSERT INTO PARTICIPANT (PersonID , University , Major)
VALUES (1003, 'Taibah University', 'Information Systems')

INSERT INTO PARTICIPANT (PersonID , University , Major)
VALUES (1004, 'Taibah University', 'Cybersecurity')

INSERT INTO PARTICIPANT (PersonID , University, Major)
VALUES (1005, 'University of Jeddah', 'Software Engineering')
GO

INSERT INTO JUDGE (PersonID , Organization, Expertise)
VALUES (1002, 'Tech Solutions' , 'Artificial Intelligence')

INSERT INTO JUDGE (PersonID, Organization , Expertise)
VALUES (1006, 'Digital Innovation Center' , 'Cybersecurity')

INSERT INTO JUDGE (PersonID, Organization , Expertise)
VALUES (1007 , 'Future Labs', 'Software Engineering')
GO

INSERT INTO HACKATHON
(HackathonID, Name, Theme , Location, StartDate , EndDate, MaxTeamSize)
VALUES (2001 , 'AI Innovation Hackathon', 'Artificial Intelligence',
'Madinah', '20261201' , '20261203', 4)

INSERT INTO HACKATHON
(HackathonID, Name, Theme, Location , StartDate, EndDate, MaxTeamSize)
VALUES (2002 , 'Smart Cities Challenge', 'Smart Cities',
'Jeddah', '20270110' , '20270112', 4)
GO

INSERT INTO TEAM (TeamID, TeamName, HackathonID, LeaderID)
VALUES (3001, 'Innovators', 2001, 1001)

INSERT INTO TEAM (TeamID, TeamName, HackathonID, LeaderID)
VALUES (3002, 'Code Masters', 2001, 1003)

INSERT INTO TEAM (TeamID, TeamName, HackathonID, LeaderID)
VALUES (3003, 'Smart Minds', 2002, 1001)

INSERT INTO TEAM (TeamID, TeamName, HackathonID, LeaderID)
VALUES (3004, 'Future Builders', 2002, 1002)
GO

INSERT INTO TEAM_MEMBER (TeamID, ParticipantID, Role)
VALUES (3001, 1005, 'Developer')

INSERT INTO TEAM_MEMBER (TeamID, ParticipantID, Role)
VALUES (3002, 1004, 'Designer')

INSERT INTO TEAM_MEMBER (TeamID, ParticipantID, Role)
VALUES (3003, 1005, 'Developer')

INSERT INTO TEAM_MEMBER (TeamID, ParticipantID, Role)
VALUES (3003, 1004, 'Presenter')

INSERT INTO TEAM_MEMBER (TeamID, ParticipantID, Role)
VALUES (3004, 1003, 'Designer')
GO

INSERT INTO PROJECT
(ProjectID, Title, Description, SubmissionURL, SubmittedAt, TeamID)
VALUES (4001, 'AI Study Assistant', ' an AI tool that helps students organize their study plans .',
'https://example.com/ai-study-assistant',
'20261203 14:30:00', 3001)

INSERT INTO PROJECT
(ProjectID, Title, Description, SubmissionURL, SubmittedAt, TeamID)
VALUES (4002, 'Secure Campus', 'A smart security solution for university campuses.',
'https://example.com/secure-campus',
'20261203 15:00:00', 3002)

INSERT INTO PROJECT
(ProjectID, Title, Description, SubmissionURL, SubmittedAt, TeamID)
VALUES (4003, 'Smart Traffic System','A system for improving traffic flow in smart cities .',
'https://example.com/smart-traffic',
'20270112 13:00:00', 3003)
GO

INSERT INTO HACKATHON_JUDGE (HackathonID, JudgeID)
VALUES (2001, 1002)

INSERT INTO HACKATHON_JUDGE (HackathonID, JudgeID)
VALUES (2001, 1006)

INSERT INTO HACKATHON_JUDGE (HackathonID, JudgeID)
VALUES (2002, 1006)

INSERT INTO HACKATHON_JUDGE (HackathonID, JudgeID)
VALUES (2002, 1007)

INSERT INTO HACKATHON_JUDGE (HackathonID, JudgeID)
VALUES (2001, 1007)
GO

INSERT INTO EVALUATION (ProjectID, JudgeID, Score, Feedback)
VALUES (4001, 1002, 92.50, 'Clear idea and useful implementation .')

INSERT INTO EVALUATION (ProjectID, JudgeID, Score, Feedback)
VALUES (4001, 1006, 88.00, 'Good design with room for improvement.')

INSERT INTO EVALUATION (ProjectID, JudgeID, Score, Feedback)
VALUES (4002, 1002, 85.00, 'Good security concept')

INSERT INTO EVALUATION (ProjectID, JudgeID, Score, Feedback)
VALUES (4002, 1006, 90.00, 'Strong technical approach .')

INSERT INTO EVALUATION (ProjectID, JudgeID, Score, Feedback)
VALUES (4003, 1006, 94.00, 'Excellent solution for traffic management.')

INSERT INTO EVALUATION (ProjectID, JudgeID, Score, Feedback)
VALUES (4003, 1007, 91.50, 'Practical idea with good potential .')
GO

SELECT * FROM PERSON
SELECT * FROM PARTICIPANT
SELECT * FROM JUDGE
SELECT * FROM HACKATHON
SELECT * FROM TEAM
SELECT * FROM TEAM_MEMBER
SELECT * FROM PROJECT
SELECT * FROM HACKATHON_JUDGE
SELECT * FROM EVALUATION
GO
