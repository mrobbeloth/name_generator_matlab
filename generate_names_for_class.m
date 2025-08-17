%% SCRIPT_NAME: generate_names_file_class.m
% DESCRIPTION: Generate a list of students to call upon during lecture.
% Name generation is random. Uses classic IPO pattern.
%
% AUTHOR: Michael Robbeloth
% DATE: 2025-08-17
% VERSION: 1.0

%% 1. INPUT
% Let user specify file to use
[filename, pathname] = uigetfile( ...
    {'*.xlsx','Excel Spreadsheets'},"Select Roster");

% Make sure user selected a file
if isequal(filename, 0) || isequal(pathname, 0)
    error('File selection was canceled.');
    
end

% Build path to roster file
fullFileName = strcat(pathname,filename);

%% 2. PROCESSING
% List random order of names for questions for that lecture
names = read_roster_file(fullFileName);
chosen_values = [];
for index = 1:length(names)
    [name, chosen_values] = select_name(names,chosen_values);
    %% 3. OUTPUT
    % Display each name
    fprintf("%d %s\n", index, name);
end