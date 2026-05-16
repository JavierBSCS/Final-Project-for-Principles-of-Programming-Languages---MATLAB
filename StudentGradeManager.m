%% FINAL PROJECT - STUDENT GRADE MANAGER
% Name: Jessie Jay Javier, Leenard Gallad
% Course: Principles of Programming Languages
% Section: IAC1
% Professor: Hydi Toyeng
% Date: May 10, 2026
%
% =========================================================================

%% MAIN PROGRAM

% [1]
clc;        
clear;      

% [2]
fprintf('========================================\n');
fprintf('    STUDENT GRADE MANAGEMENT SYSTEM     \n');
fprintf('========================================\n\n');

fprintf('=== MANUAL INPUT MODE ===\n\n');

% =========================================================================
% SECTION 1: DATA INPUT
% =========================================================================

% [3]
totalStudents = input('How many students do you want to enter? ');

% [4]
while totalStudents < 1 || floor(totalStudents) ~= totalStudents
    fprintf('Please enter a valid positive integer.\n');
    totalStudents = input('How many students do you want to enter? ');
end

% [5]
studentNames = strings(1, totalStudents);
studentIDs = zeros(1, totalStudents);
quizScores = zeros(1, totalStudents);
examScores = zeros(1, totalStudents);

% [6]
fprintf('\n--- Enter Student Information ---\n');
for i = 1:totalStudents
    fprintf('\nStudent #%d:\n', i);
    
    % [7]
    studentNames(i) = input('  Enter student name: ', 's');
    
    % [8]
    studentIDs(i) = input('  Enter student ID: ');
    
    % [9]
    quizScores(i) = input('  Enter quiz score (0-100): ');
    while quizScores(i) < 0 || quizScores(i) > 100
        fprintf('  Score must be between 0 and 100.\n');
        quizScores(i) = input('  Enter quiz score (0-100): ');
    end
    
    % [10]
    examScores(i) = input('  Enter exam score (0-100): ');
    while examScores(i) < 0 || examScores(i) > 100
        fprintf('  Score must be between 0 and 100.\n');
        examScores(i) = input('  Enter exam score (0-100): ');
    end
end

% =========================================================================
% SECTION 2: CALCULATIONS
% =========================================================================

% [11]
finalGrades = zeros(1, totalStudents);
for i = 1:totalStudents
    finalGrades(i) = (quizScores(i) * 0.4) + (examScores(i) * 0.6);
end

% [12]
classAverage = sum(finalGrades) / totalStudents;

% =========================================================================
% SECTION 3: FUNCTION CALLS
% =========================================================================

% [13]
[avgGrade, highest, lowest] = calculateStatistics(finalGrades);

% [14]
displayGradeReport(studentNames, finalGrades, classAverage);

% =========================================================================
% FUNCTION 1
% =========================================================================

% [15]
function [average, maxGrade, minGrade] = calculateStatistics(grades)
    total = 0;
    for i = 1:length(grades)
        total = total + grades(i);
    end
    average = total / length(grades);
    
    maxGrade = grades(1);
    minGrade = grades(1);
    
    for i = 2:length(grades)
        if grades(i) > maxGrade
            maxGrade = grades(i);
        end
        if grades(i) < minGrade
            minGrade = grades(i);
        end
    end
end

% =========================================================================
% FUNCTION 2
% =========================================================================

% [16]
function displayGradeReport(names, grades, average)
    fprintf('\n');
    fprintf('========================================\n');
    fprintf('              GRADE REPORT              \n');
    fprintf('========================================\n');
    fprintf('%-20s %-10s %-10s\n', 'Student Name', 'Grade', 'Status');
    fprintf('%-20s %-10s %-10s\n', '--------------------', '-----', '------');
    
    for i = 1:length(names)
        grade = grades(i);
        
        if grade >= 90
            letterGrade = 'A';
            status = 'PASS';
        elseif grade >= 80
            letterGrade = 'B';
            status = 'PASS';
        elseif grade >= 70
            letterGrade = 'C';
            status = 'PASS';
        elseif grade >= 60
            letterGrade = 'D';
            status = 'FAIL';
        else
            letterGrade = 'F';
            status = 'FAIL';
        end
        
        fprintf('%-20s %-10.1f %-10s\n', names(i), grade, status);
    end
    
    fprintf('========================================\n');
    fprintf('Class Average: %.2f%%\n', average);
    fprintf('========================================\n');
    fprintf('Program complete. Thank you!\n');
end