-- AIUB Champions League Management System
-- 2. Sample data. People, emails and phone numbers are made up.

-- address
INSERT INTO address VALUES ('0001-R', 'Bangsali', 'Barishal', '1010');
INSERT INTO address VALUES ('0002-R', 'Bahalgachia', 'Patuakhali', '1212');
INSERT INTO address VALUES ('0003-R', 'Auliapur', 'Patuakhali', '2101');
INSERT INTO address VALUES ('0004-R', 'Rahmatpur', 'Munshiganj', '2012');
INSERT INTO address VALUES ('0005-R', 'Akiara', 'Chandpur', '3001');
INSERT INTO address VALUES ('0001-C', 'Atakati', 'Patuakhali', '3012');
INSERT INTO address VALUES ('0002-C', 'Bachia', 'Chandpur', '4212');
INSERT INTO address VALUES ('0003-C', 'Angaria', 'Jhalokati', '1101');
INSERT INTO address VALUES ('0004-C', 'Srimukh', 'Sylhet', '3312');
INSERT INTO address VALUES ('0005-C', 'Pantumai', 'Sylhet', '3701');

-- match_info
INSERT INTO match_info VALUES ('G-001', 'AIUB Field', DATE '2024-09-05', '9.00am', '7-1', 'Sevilla FC', 'Rahat');
INSERT INTO match_info VALUES ('G-002', 'AIUB Field', DATE '2024-09-06', '9.00am', '8-0', 'Crystal Palace', 'Tanvir');
INSERT INTO match_info VALUES ('G-003', 'AIUB Field', DATE '2024-09-07', '3.00pm', '5-1', 'FC Barcelona', 'Nabil');
INSERT INTO match_info VALUES ('G-004', 'AIUB Field', DATE '2024-09-08', '12.00pm', '3-2', 'Real Madrid', 'Imran');
INSERT INTO match_info VALUES ('G-005', 'AIUB Field', DATE '2024-09-09', '10.00am', '2-2', 'Drawn', 'Farhan');

-- team_info
INSERT INTO team_info VALUES (1, 'CS RANGERS', 'rangers@example.com', 'Sevilla FC');
INSERT INTO team_info VALUES (3, 'EEE TESLA', 'tesla@example.com', 'Bayern Munich');
INSERT INTO team_info VALUES (4, 'MBA MAJESTY', 'majesty@example.com', 'Crystal Palace');
INSERT INTO team_info VALUES (5, 'CS TIGERS', 'tigers@example.com', 'FC Barcelona');
INSERT INTO team_info VALUES (6, 'NO RESISTANCE', 'resistance@example.com', 'Real Madrid');

-- player_info
INSERT INTO player_info VALUES (101, 'Rahat Khan', 'Rahat', 'rahat@example.com', 1);
INSERT INTO player_info VALUES (102, 'Tanvir Ahmed', 'Tanvir', 'tanvir@example.com', 4);
INSERT INTO player_info VALUES (103, 'Farhan Chowdhury', 'Farhan', 'farhan@example.com', 3);
INSERT INTO player_info VALUES (104, 'Imran Kader', 'Imran', 'imran@example.com', 6);
INSERT INTO player_info VALUES (105, 'Sabbir Islam', 'Sabbir', 'sabbir@example.com', 1);
INSERT INTO player_info VALUES (106, 'Nabil Hasan', 'Nabil', 'nabil@example.com', 5);
INSERT INTO player_info VALUES (107, 'Mahin Mahmud', 'Mahin', 'mahin@example.com', 1);

-- commentator_info
INSERT INTO commentator_info VALUES (10001, 'Arif Hasan', '0001-C');
INSERT INTO commentator_info VALUES (10002, 'Faisal Rabbi', '0002-C');
INSERT INTO commentator_info VALUES (10003, 'Hasib Mahmud', '0003-C');
INSERT INTO commentator_info VALUES (10004, 'Jamil Bhuiyan', '0004-C');
INSERT INTO commentator_info VALUES (10005, 'Tareq Iqbal', '0005-C');

-- referee_info
INSERT INTO referee_info VALUES (10001, 'Anik Hasan', 'anik@example.com', '0001-R');
INSERT INTO referee_info VALUES (10002, 'Anis Haque', 'anis@example.com', '0002-R');
INSERT INTO referee_info VALUES (10003, 'Sunny Das', 'sunny@example.com', '0003-R');
INSERT INTO referee_info VALUES (10004, 'Bashir Uddin', 'bashir@example.com', '0004-R');
INSERT INTO referee_info VALUES (10005, 'Rakib Patwary', 'rakib@example.com', '0005-R');

-- volunteer_info
INSERT INTO volunteer_info VALUES (1001, 'Rafiq Uddin', 'rafiq@example.com', 'Staff');
INSERT INTO volunteer_info VALUES (1002, 'Shafin Alam', 'shafin@example.com', 'Staff');
INSERT INTO volunteer_info VALUES (1003, 'Mustafa Kamal', 'mustafa@example.com', 'Faculty');
INSERT INTO volunteer_info VALUES (1004, 'Sayed Rahman', 'sayed@example.com', 'Staff');
INSERT INTO volunteer_info VALUES (1005, 'Adib Hasan', 'adib@example.com', 'Student');
INSERT INTO volunteer_info VALUES (1006, 'Samin Mahmud', 'samin@example.com', 'Student');

-- player_phone_number
INSERT INTO player_phone_number VALUES ('01700000001', 101);
INSERT INTO player_phone_number VALUES ('01700000002', 102);
INSERT INTO player_phone_number VALUES ('01700000003', 103);
INSERT INTO player_phone_number VALUES ('01700000004', 104);
INSERT INTO player_phone_number VALUES ('01700000005', 105);
INSERT INTO player_phone_number VALUES ('01700000006', 106);
INSERT INTO player_phone_number VALUES ('01700000007', 107);
INSERT INTO player_phone_number VALUES ('01700000008', 101);
INSERT INTO player_phone_number VALUES ('01700000009', 102);
INSERT INTO player_phone_number VALUES ('01700000010', 103);
INSERT INTO player_phone_number VALUES ('01700000011', 104);
INSERT INTO player_phone_number VALUES ('01700000012', 105);
INSERT INTO player_phone_number VALUES ('01700000013', 106);
INSERT INTO player_phone_number VALUES ('01700000014', 107);

-- team_phone_number
INSERT INTO team_phone_number VALUES ('01700000015', 1);
INSERT INTO team_phone_number VALUES ('01700000016', 3);
INSERT INTO team_phone_number VALUES ('01700000017', 4);
INSERT INTO team_phone_number VALUES ('01700000018', 5);
INSERT INTO team_phone_number VALUES ('01700000019', 6);
INSERT INTO team_phone_number VALUES ('01700000020', 1);
INSERT INTO team_phone_number VALUES ('01700000021', 3);
INSERT INTO team_phone_number VALUES ('01700000022', 4);
INSERT INTO team_phone_number VALUES ('01700000023', 5);
INSERT INTO team_phone_number VALUES ('01700000024', 6);

-- commentator_phone_number
INSERT INTO commentator_phone_number VALUES ('01700000025', 10001);
INSERT INTO commentator_phone_number VALUES ('01700000026', 10002);
INSERT INTO commentator_phone_number VALUES ('01700000027', 10003);
INSERT INTO commentator_phone_number VALUES ('01700000028', 10004);
INSERT INTO commentator_phone_number VALUES ('01700000029', 10005);
INSERT INTO commentator_phone_number VALUES ('01700000030', 10001);
INSERT INTO commentator_phone_number VALUES ('01700000031', 10002);
INSERT INTO commentator_phone_number VALUES ('01700000032', 10003);
INSERT INTO commentator_phone_number VALUES ('01700000033', 10004);
INSERT INTO commentator_phone_number VALUES ('01700000034', 10005);

-- referee_phone_number
INSERT INTO referee_phone_number VALUES ('01700000035', 10001);
INSERT INTO referee_phone_number VALUES ('01700000036', 10002);
INSERT INTO referee_phone_number VALUES ('01700000037', 10003);
INSERT INTO referee_phone_number VALUES ('01700000038', 10004);
INSERT INTO referee_phone_number VALUES ('01700000039', 10005);
INSERT INTO referee_phone_number VALUES ('01700000040', 10001);
INSERT INTO referee_phone_number VALUES ('01700000041', 10002);
INSERT INTO referee_phone_number VALUES ('01700000042', 10003);
INSERT INTO referee_phone_number VALUES ('01700000043', 10004);
INSERT INTO referee_phone_number VALUES ('01700000044', 10005);

-- volunteer_phone_number
INSERT INTO volunteer_phone_number VALUES ('01700000045', 1001);
INSERT INTO volunteer_phone_number VALUES ('01700000046', 1002);
INSERT INTO volunteer_phone_number VALUES ('01700000047', 1003);
INSERT INTO volunteer_phone_number VALUES ('01700000048', 1004);
INSERT INTO volunteer_phone_number VALUES ('01700000049', 1005);
INSERT INTO volunteer_phone_number VALUES ('01700000050', 1006);
INSERT INTO volunteer_phone_number VALUES ('01700000051', 1001);
INSERT INTO volunteer_phone_number VALUES ('01700000052', 1002);
INSERT INTO volunteer_phone_number VALUES ('01700000053', 1003);
INSERT INTO volunteer_phone_number VALUES ('01700000054', 1004);
INSERT INTO volunteer_phone_number VALUES ('01700000055', 1005);
INSERT INTO volunteer_phone_number VALUES ('01700000056', 1006);

-- player_position
INSERT INTO player_position VALUES ('AMF', 101);
INSERT INTO player_position VALUES ('LWF', 101);
INSERT INTO player_position VALUES ('AMF', 102);
INSERT INTO player_position VALUES ('CF', 102);
INSERT INTO player_position VALUES ('AMF', 103);
INSERT INTO player_position VALUES ('DMF', 103);
INSERT INTO player_position VALUES ('LMF', 104);
INSERT INTO player_position VALUES ('AMF', 104);
INSERT INTO player_position VALUES ('RB', 105);
INSERT INTO player_position VALUES ('CMF', 105);
INSERT INTO player_position VALUES ('CB', 106);
INSERT INTO player_position VALUES ('LB', 106);

-- commentary_language
INSERT INTO commentary_language VALUES (10001, 'Bangla');
INSERT INTO commentary_language VALUES (10002, 'Bangla');
INSERT INTO commentary_language VALUES (10003, 'Bangla');
INSERT INTO commentary_language VALUES (10004, 'Bangla');
INSERT INTO commentary_language VALUES (10005, 'Bangla');
INSERT INTO commentary_language VALUES (10001, 'English');
INSERT INTO commentary_language VALUES (10002, 'English');
INSERT INTO commentary_language VALUES (10003, 'English');
INSERT INTO commentary_language VALUES (10004, 'English');
INSERT INTO commentary_language VALUES (10005, 'English');

-- player_match_info
INSERT INTO player_match_info VALUES (101, 'G-001', 3);
INSERT INTO player_match_info VALUES (105, 'G-001', 1);
INSERT INTO player_match_info VALUES (102, 'G-002', 4);
INSERT INTO player_match_info VALUES (106, 'G-003', 3);
INSERT INTO player_match_info VALUES (104, 'G-004', 2);
INSERT INTO player_match_info VALUES (103, 'G-005', 1);

-- team_match_info
INSERT INTO team_match_info VALUES (1, 'G-001', 7, 1);
INSERT INTO team_match_info VALUES (3, 'G-001', 1, 7);
INSERT INTO team_match_info VALUES (4, 'G-002', 8, 0);
INSERT INTO team_match_info VALUES (3, 'G-002', 0, 8);
INSERT INTO team_match_info VALUES (5, 'G-003', 5, 1);
INSERT INTO team_match_info VALUES (6, 'G-003', 1, 5);
INSERT INTO team_match_info VALUES (6, 'G-004', 3, 2);
INSERT INTO team_match_info VALUES (3, 'G-004', 2, 3);
INSERT INTO team_match_info VALUES (3, 'G-005', 2, 2);
INSERT INTO team_match_info VALUES (1, 'G-005', 2, 2);

-- commentator_match_info
INSERT INTO commentator_match_info VALUES (10001, 'G-001');
INSERT INTO commentator_match_info VALUES (10002, 'G-001');
INSERT INTO commentator_match_info VALUES (10003, 'G-002');
INSERT INTO commentator_match_info VALUES (10004, 'G-002');
INSERT INTO commentator_match_info VALUES (10002, 'G-003');
INSERT INTO commentator_match_info VALUES (10003, 'G-003');
INSERT INTO commentator_match_info VALUES (10004, 'G-004');
INSERT INTO commentator_match_info VALUES (10005, 'G-004');
INSERT INTO commentator_match_info VALUES (10001, 'G-005');
INSERT INTO commentator_match_info VALUES (10002, 'G-005');

-- referee_match_info
INSERT INTO referee_match_info VALUES (10001, 'G-001');
INSERT INTO referee_match_info VALUES (10002, 'G-001');
INSERT INTO referee_match_info VALUES (10003, 'G-001');
INSERT INTO referee_match_info VALUES (10004, 'G-002');
INSERT INTO referee_match_info VALUES (10005, 'G-002');
INSERT INTO referee_match_info VALUES (10001, 'G-002');
INSERT INTO referee_match_info VALUES (10002, 'G-003');
INSERT INTO referee_match_info VALUES (10003, 'G-003');
INSERT INTO referee_match_info VALUES (10004, 'G-003');
INSERT INTO referee_match_info VALUES (10005, 'G-004');
INSERT INTO referee_match_info VALUES (10001, 'G-004');
INSERT INTO referee_match_info VALUES (10002, 'G-004');
INSERT INTO referee_match_info VALUES (10003, 'G-005');
INSERT INTO referee_match_info VALUES (10004, 'G-005');
INSERT INTO referee_match_info VALUES (10005, 'G-005');

-- volunteer_match_info
INSERT INTO volunteer_match_info VALUES (1001, 'G-001');
INSERT INTO volunteer_match_info VALUES (1001, 'G-002');
INSERT INTO volunteer_match_info VALUES (1001, 'G-003');
INSERT INTO volunteer_match_info VALUES (1001, 'G-005');
INSERT INTO volunteer_match_info VALUES (1002, 'G-001');
INSERT INTO volunteer_match_info VALUES (1002, 'G-002');
INSERT INTO volunteer_match_info VALUES (1002, 'G-003');
INSERT INTO volunteer_match_info VALUES (1002, 'G-004');
INSERT INTO volunteer_match_info VALUES (1003, 'G-001');
INSERT INTO volunteer_match_info VALUES (1003, 'G-003');
INSERT INTO volunteer_match_info VALUES (1004, 'G-001');
INSERT INTO volunteer_match_info VALUES (1004, 'G-005');
INSERT INTO volunteer_match_info VALUES (1005, 'G-002');
INSERT INTO volunteer_match_info VALUES (1006, 'G-003');
INSERT INTO volunteer_match_info VALUES (1006, 'G-004');
INSERT INTO volunteer_match_info VALUES (1006, 'G-005');

COMMIT;
