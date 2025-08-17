function [names] = read_roster_file(filename)
%READ_ROSTER_FILE Read the roster file for processing
%   Read data from a csv file, excel, html, xml, or word doc
%   Inputs: 
%       filename - (string) full formed path and file names
%   Outputs: 
%       names - (vector of string) concatenated set of student names
%   Examples:
%       names = read_roster_file(fullFileName);
arguments (Input)
    filename
end

arguments (Output)
    names
end

%process csv file

full_table = readtable(filename);
%alternatively full_table{:,2}
firstNames = full_table.firstName;
%alternatively full_table{:,3}
lastNames = full_table.lastName;

% Combine first and last names into a single cell array
names = strcat(firstNames, {' '}, lastNames);

end