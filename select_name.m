function [name, chosen_values] = select_name(names, excluded_range)
%SELECT_NAME Select a name at random from the list
%   Pick one of the names from the set of names. Keep track of values used
%   so far.
%   Inputs: 
%       names - (vector of string) concatencated set of names
%       excluded_range - (vector of integer) names picked so far by index
%   Outputs: 
%       name - (vector of string) chosen name
%       chosen_values - (vector of integer) updated list of chosen names by
%       index
%   Examples:
%       [name, chosen_values] = select_name(names,chosen_values); 
    arguments (Input)
        names
        excluded_range = []
    end
    
    arguments (Output)
        name
        chosen_values
    end

    % reset excluded range and start over
    if length(names) == length(excluded_range)
       excluded_range = []; 
    end
    
    chosen_value = randi([1,length(names)]);
    
    % if index has been chosen keep trying until you get one that hasn't
    % been chosen
    while ismember(chosen_value,excluded_range)
        chosen_value = randi([1,length(names)]);
    end
    
    %return chosen name and indices used so far  
    chosen_values = [excluded_range, chosen_value];
    name = names{chosen_value};
end