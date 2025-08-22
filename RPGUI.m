function varargout = RPGUI(varargin)
% RPGUI MATLAB code for RPGUI.fig
%      RPGUI, by itself, creates a new RPGUI or raises the existing
%      singleton*.
%
%      H = RPGUI returns the handle to a new RPGUI or the handle to
%      the existing singleton*.
%
%      RPGUI('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in RPGUI.M with the given input arguments.
%
%      RPGUI('Property','Value',...) creates a new RPGUI or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before RPGUI_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to RPGUI_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help RPGUI

% Last Modified by GUIDE v2.5 05-Jan-2024 16:42:16

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @RPGUI_OpeningFcn, ...
                   'gui_OutputFcn',  @RPGUI_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before RPGUI is made visible.
function RPGUI_OpeningFcn(hObject, eventdata, handles, varargin)
global t_array;
global m;
global X_array;
global column_means;
global ACF_values;
% Choose default command line output for RPGUI
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes RPGUI wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = RPGUI_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;

function pushbutton11_Callback(hObject, eventdata, handles)
global t_array;
global m;
global X_array;
t_array = str2num(get(handles.tsp, 'String'));
m = str2num(get(handles.xsp, 'String'));
% Create a cell array to store the entered arrays
    enteredArrays = cell(m, 1);
    
    % Create a GUI to enter m arrays
    for i = 1:m
        % Create a dialog to input an array
        prompt = sprintf('Enter array %d:', i);
        dlgtitle = 'Input';
        dims = [1 length(t_array)]; % Specify the size of the input field
        defaultInput = ''; % Default input field value
        userInput = inputdlg(prompt, dlgtitle, dims, {defaultInput});
        
        % Convert the input string to a numeric array
        if ~isempty(userInput) % Check if input is provided
            enteredArrays{i} = str2num(userInput{1});
        else
            enteredArrays{i} = []; % Empty array if no input is provided
        end
    end
    
    % Create a 2D array combining t_array and entered arrays
    X_array = [cell2mat(enteredArrays)];


% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)
 global t_array;
 global X_array;
 global column_means;
    % Sum the values in each column
column_sums = sum(X_array, 1); % Sum along the rows (dimension 1)

% Calculate the mean of each column
num_values_in_column = sum(~isnan(X_array), 1); % Count non-NaN values in each column
column_means = column_sums ./ num_values_in_column; % Calculate mean by dividing sum by count
axes(handles.figmean);
plot(t_array,column_means );
xlabel('Time values');
ylabel('mean');
title('mean values vs time values'); 


% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
global t_array;
global m;
global X_array;
[filename, pathname] = uigetfile('*.mat', 'Select MATLAB File');
    
    if isequal(filename, 0) || isequal(pathname, 0)
        return;
    end
    load(filename);
if strcmp(filename, 'Sample_Process_2023.mat' )
    X_array = X;
    t_array = t;
elseif strcmp(filename, 'uniform_RP.mat')
    X_array = Z;
    t_array = t;
elseif strcmp(filename, 'normal_RP.mat')
    X_array = W;
    t_array = t;
else
    disp('The entered file name does not match any specific names.');
end

num_Xrows = size(X_array, 1);
num_Xcolumns = size(X_array, 2);
num_trows = length(t_array);
ensemble_matrix = zeros(num_Xrows, num_trows);
for sample_index = 1:num_Xrows
    for time_index = 1:num_trows
        t_value = t_array(time_index);
        
        % x values for the each time
        x_values = X_array(sample_index, time_index);
        
        % Assign x values to the corresponding position in the ensemble matrix
        ensemble_matrix(sample_index, time_index) = x_values;
    end
end
    



function tsp_Callback(hObject, eventdata, handles)



% --- Executes during object creation, after setting all properties.
function tsp_CreateFcn(hObject, eventdata, handles)
% hObject    handle to tsp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton3.
function pushbutton3_Callback(hObject, eventdata, handles)
global t_array;
global X_array;
global ACF_values;
first_three_samples = X_array(1:3, :);
num_rows = size(first_three_samples, 1);
num_columns = size(first_three_samples, 2);
ACF_values = zeros(num_rows, num_columns);
% Nested loop to multiply each row with itself
for i = 1:num_columns
    for j = 1:num_columns
            % Perform element-wise multiplication of the row with itself
            row_multiplication = first_three_samples(:,i) .* first_three_samples(:,j);
            val_to_add_to_ACF = sum(row_multiplication) ./ length(row_multiplication);
            ACF_values(i, j) = val_to_add_to_ACF;
    end
end
axes(handles.axes2);
[i, j] = meshgrid(t_array, t_array);
surf(i,j,ACF_values);
title('Statisitcal (ACF)');
xlabel('i');
ylabel('j');
zlabel('ACF Values')


% --- Executes on button press in pushbutton4.
function pushbutton4_Callback(hObject, eventdata, handles)
global t_array;
global X_array;
max_value_t_array = max(t_array);
min_value_t_array = min(t_array);
prompt = 'Enter the variable name: ';
n = inputdlg(prompt, 'n', 1);
n = str2double(n{1});
if n >= 1 && n <= size(X_array, 1)
    row_n = X_array(n, :);
    disp(['Row ', num2str(n), ' from X_array:']);
    disp(row_n);
    row_n_sum = sum(X_array(n, :));
time_mean = (row_n_sum)/(max_value_t_array-min_value_t_array);
set(handles.tmean, 'String', num2str(time_mean));
else
        disp('n is outside the specified range.');
end
 

% --- Executes on button press in pushbutton5.
function pushbutton5_Callback(hObject, eventdata, handles)
global t_array;
global X_array;
prompt = 'Enter the variable name: ';
n = inputdlg(prompt, 'n', 1);
n = str2double(n{1});
num_Xrows = size(X_array, 1);
num_Xcolumns = size(X_array, 2);
num_trows = length(t_array);
max_value_t_array = max(t_array);
min_value_t_array = min(t_array);
time_ACF_values = zeros(1, num_trows);
tau_values = 1:num_trows;
if n >= 1 && n <= size(X_array, 1)
    row_n = X_array(n, :);
    disp(['Row ', num2str(n), ' from X_array:']);
    disp(row_n);
    
    % Calculate time-domain ACF values for the specific row
    time_ACF_values = zeros(1, num_trows);
    tau_values = 1:num_trows;
    
    for tau = tau_values
        shifted_values_array = 1:(num_trows - tau);
        row_multiplication = row_n(shifted_values_array) .* row_n(shifted_values_array + tau);
        time_ACF_value = sum(row_multiplication) / (max_value_t_array-min_value_t_array);
        time_ACF_values(tau) = time_ACF_value;
    end
    Time_ACF = sum(time_ACF_values);
    set(handles.tacf, 'String', num2str(Time_ACF));
else
    disp('n is outside the specified range.');
end

% --- Executes on button press in pushbutton6.
function pushbutton6_Callback(hObject, eventdata, handles)
global t_array;
global X_array;
 global column_means;
 global ACF_values;
 % Calculate the Power Spectral Density (PSD) by taking the Fourier transform of the ACF
psd = abs(fft(ACF_values));

% Plot the PSD
sampling_freq = 1; % Define your sampling frequency if known
freq_axis = linspace(0, sampling_freq, length(psd));
axes(handles.axes4);
plot(freq_axis, psd);
xlabel('Frequency');
ylabel('Power/Frequency');
title('Power Spectral Density (PSD) from Auto-Correlation Function');
grid on;
  
    

% --- Executes on button press in pushbutton7.
function pushbutton7_Callback(hObject, eventdata, handles)
global t_array;
global X_array;
average_powers = zeros(1, size(X_array, 2));

for col = 1:size(X_array, 2)
    % Calculate the squared values for the current column
    squared_values = X_array(:, col) .^ 2;
    
    % Calculate the average power for the current column
    average_power_col = mean(squared_values);
    
    % Store the average power for the current column
    average_powers(col) = average_power_col;
end
axes(handles.axes3);
plot(t_array,average_powers);
title('total average power');
xlabel('average_powers');
ylabel('t_values');



function mean_Callback(hObject, eventdata, handles)
% hObject    handle to mean (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of mean as text
%        str2double(get(hObject,'String')) returns contents of mean as a double


% --- Executes during object creation, after setting all properties.
function mean_CreateFcn(hObject, eventdata, handles)
% hObject    handle to mean (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function acf_Callback(hObject, eventdata, handles)
% hObject    handle to acf (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of acf as text
%        str2double(get(hObject,'String')) returns contents of acf as a double


% --- Executes during object creation, after setting all properties.
function acf_CreateFcn(hObject, eventdata, handles)
% hObject    handle to acf (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function tmean_Callback(hObject, eventdata, handles)
% hObject    handle to tmean (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of tmean as text
%        str2double(get(hObject,'String')) returns contents of tmean as a double


% --- Executes during object creation, after setting all properties.
function tmean_CreateFcn(hObject, eventdata, handles)
% hObject    handle to tmean (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function tacf_Callback(hObject, eventdata, handles)
% hObject    handle to tacf (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of tacf as text
%        str2double(get(hObject,'String')) returns contents of tacf as a double


% --- Executes during object creation, after setting all properties.
function tacf_CreateFcn(hObject, eventdata, handles)
% hObject    handle to tacf (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function psd_Callback(hObject, eventdata, handles)
% hObject    handle to psd (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of psd as text
%        str2double(get(hObject,'String')) returns contents of psd as a double


% --- Executes during object creation, after setting all properties.
function psd_CreateFcn(hObject, eventdata, handles)
% hObject    handle to psd (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function power_Callback(hObject, eventdata, handles)
% hObject    handle to power (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of power as text
%        str2double(get(hObject,'String')) returns contents of power as a double


% --- Executes during object creation, after setting all properties.
function power_CreateFcn(hObject, eventdata, handles)
% hObject    handle to power (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function xsp_Callback(hObject, eventdata, handles)
% hObject    handle to xsp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of xsp as text
%        str2double(get(hObject,'String')) returns contents of xsp as a double


% --- Executes during object creation, after setting all properties.
function xsp_CreateFcn(hObject, eventdata, handles)
% hObject    handle to xsp (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton8.
function pushbutton8_Callback(hObject, eventdata, handles)
global t_array;
global m;
global X_array;
if m <= size(X_array, 1) && m > 0
    % Generate random indices to select M sample functions
    indices = randperm(size(X_array, 1), m);

    % Plot each selected sample function
    axes(handles.axes5);
    for i = 1:m
        plot(t_array, X_array(indices(i), :));
        hold on;
    end
    
    % Set plot labels and title
    xlabel('Time');
    ylabel('Value');
    title(['Plot of ', num2str(m), ' Sample Functions']);
    legendCell = cellstr(num2str((1:m)', 'Sample Function %d'));
    legend(legendCell, 'Location', 'best');
    hold off;
else
    disp('Invalid number of sample functions.');
end


% --- Executes on button press in pushbutton11.


% --- If Enable == 'on', executes on mouse press in 5 pixel border.
% --- Otherwise, executes on mouse press in 5 pixel border or over text2.
function text2_ButtonDownFcn(hObject, eventdata, handles)
% hObject    handle to text2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes when user attempts to close figure1.
function figure1_CloseRequestFcn(hObject, eventdata, handles)
% hObject    handle to figure1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: delete(hObject) closes the figure
delete(hObject);
