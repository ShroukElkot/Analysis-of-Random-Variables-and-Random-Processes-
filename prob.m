function varargout = prob(varargin)
% PROB MATLAB code for prob.fig
%      PROB, by itself, creates a new PROB or raises the existing
%      singleton*.
%
%      H = PROB returns the handle to a new PROB or the handle to
%      the existing singleton*.
%
%      PROB('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in PROB.M with the given input arguments.
%
%      PROB('Property','Value',...) creates a new PROB or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before prob_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to prob_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help prob

% Last Modified by GUIDE v2.5 27-Dec-2023 20:40:28

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @prob_OpeningFcn, ...
                   'gui_OutputFcn',  @prob_OutputFcn, ...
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


% --- Executes just before prob is made visible.
function prob_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to prob (see VARARGIN)

% Choose default command line output for prob
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes prob wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = prob_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)
    sampleSpace = str2num(get(handles.ss, 'String'));
    totalValues = length(sampleSpace);
    sumValues = sum(sampleSpace);
    if totalValues > 0
        meanValue = sumValues / totalValues;
        squaredDifferences = (sampleSpace - meanValue).^2;
        varianceValue = sum(squaredDifferences) / totalValues;
        thirdMomentValue= sum(((sampleSpace - meanValue)/(sqrt(varianceValue))).^3)/totalValues;
        set(handles.mean, 'String', num2str(meanValue));
        set(handles.v, 'String', num2str(varianceValue));
        set(handles.thirdmoment, 'String', num2str(thirdMomentValue));
    else
        set(handles.mean, 'String', 'Sample space is empty');
        set(handles.v, 'String', 'Sample space is empty');
        set(handles.thirdmoment, 'String', 'Sample space is empty');
    end

t_values = 0:0.02:2; % Time values from 0 to 2 with step size of 0.02
mgf_values = zeros(1, length(t_values));
first_derivative = zeros(1, length(t_values));
second_derivative = zeros(1, length(t_values));

% Calculate MGF values for each time t
for i = 1:length(t_values)
    t = t_values(i);
    mgf_values(i) = sum(exp(t * sampleSpace)) / length(sampleSpace);
    first_derivative(i) = sum(exp(t * sampleSpace) .* sampleSpace) / length(sampleSpace);
    second_derivative(i) = sum((sampleSpace.^2) .* (exp(t * sampleSpace)))/length(sampleSpace);
end
%Plotting the MGF values against time
axes(handles.mg);
plot(t_values, mgf_values);
xlabel('Time');
ylabel('MGF Value');
title('Moment Generating Function over Time');
% Plotting the first_derivative values
axes(handles.fdmgf);
plot(t_values, first_derivative);
xlabel('Time');
ylabel('First Derivative MGF');
title('First Derivative of MGF over Time');
% Plotting the second_derivative values
axes(handles.sdmgf);
plot(t_values, second_derivative);
xlabel('Time');
ylabel('second Derivative MGF');
title('second Derivative of MGF over Time');
%calc at t=0
t=0;
mgf_values_at0 = sum(exp(t * sampleSpace)) / length(sampleSpace);
first_derivative_at0 = sum(exp(t * sampleSpace) .* sampleSpace) / length(sampleSpace);
second_derivative_at0 = sum((sampleSpace.^2) .* (exp(t * sampleSpace)))/length(sampleSpace);
set(handles.mgf_attzero, 'String', num2str(mgf_values_at0));
set(handles.fdmgfattzero, 'String', num2str(first_derivative_at0));
set(handles.sdmgfattzero, 'String', num2str(second_derivative_at0));
%----------------------------------------------------------------
function ss_Callback(hObject, eventdata, handles)
% hObject    handle to ss (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of ss as text
%        str2double(get(hObject,'String')) returns contents of ss as a double


% --- Executes during object creation, after setting all properties.
function ss_CreateFcn(hObject, eventdata, handles)
% hObject    handle to ss (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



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



function v_Callback(hObject, eventdata, handles)
% hObject    handle to v (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of v as text
%        str2double(get(hObject,'String')) returns contents of v as a double


% --- Executes during object creation, after setting all properties.
function v_CreateFcn(hObject, eventdata, handles)
% hObject    handle to v (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function thirdmoment_Callback(hObject, eventdata, handles)
% hObject    handle to thirdmoment (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of thirdmoment as text
%        str2double(get(hObject,'String')) returns contents of thirdmoment as a double


% --- Executes during object creation, after setting all properties.
function thirdmoment_CreateFcn(hObject, eventdata, handles)
% hObject    handle to thirdmoment (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on key press with focus on figure1 and none of its controls.
function figure1_KeyPressFcn(hObject, eventdata, handles)
% hObject    handle to figure1 (see GCBO)
% eventdata  structure with the following fields (see MATLAB.UI.FIGURE)
%	Key: name of the key that was pressed, in lower case
%	Character: character interpretation of the key(s) that was pressed
%	Modifier: name(s) of the modifier key(s) (i.e., control, shift) pressed
% handles    structure with handles and user data (see GUIDATA)


% clear function..........
function pushbutton2_Callback(hObject, eventdata, handles)
cla(handles.mg); 
cla(handles.fdmgf); 
cla(handles.sdmgf);
set(handles.ss, 'String', " ");
set(handles.mean, 'String', " ");
set(handles.v, 'String', " ");
set(handles.thirdmoment, 'String', " ");
set(handles.mgf_attzero, 'String', " ");
set(handles.fdmgfattzero, 'String', " ");
set(handles.sdmgfattzero, 'String', " ");

% upload a file.......
function pushbutton3_Callback(hObject, eventdata, handles)
    [filename, pathname] = uigetfile('*.mat', 'Select MATLAB File');
    
    if isequal(filename, 0) || isequal(pathname, 0)
        return;
    end
    fullFilePath = fullfile(pathname, filename);
    loadedData = load(fullFilePath);
    
    % Prompt the user to enter the variable name
    prompt = 'Enter the variable name: ';
    variableName = inputdlg(prompt, 'Variable Name', 1);
    
    if isfield(loadedData, variableName)
        sampleSpace = loadedData.(variableName{1}); % Extract the variable using the entered name
        totalValues = length(sampleSpace);
        sumValues = sum(sampleSpace);
     if totalValues > 0
            meanValue = sumValues / totalValues;
            squaredDifferences = (sampleSpace - meanValue).^2;
            varianceValue = sum(squaredDifferences) / totalValues;
             thirdMomentValue= sum(((sampleSpace - meanValue)/(sqrt(varianceValue))).^3)/totalValues;
            set(handles.mean, 'String', num2str(meanValue));
            set(handles.v, 'String', num2str(varianceValue));
             set(handles.thirdmoment, 'String', num2str(thirdMomentValue));
        else
           
            set(handles.mean, 'String', 'Sample space is empty');
            set(handles.v, 'String', 'Sample space is empty');
            set(handles.thirdmoment, 'String', 'Sample space is empty');
        end
    else
       
        set(handles.mean, 'String', 'Variable not found in file');
        set(handles.v, 'String', 'Variable not found in file');
        set(handles.thirdmoment, 'String', 'Variable not found in file');
    end

t_values = 0:0.02:2; % Time values from 0 to 2 with step size of 0.02
mgf_values = zeros(1, length(t_values));
first_derivative = zeros(1, length(t_values));
second_derivative = zeros(1, length(t_values));

% Calculate MGF values for each time t
for i = 1:length(t_values)
    t = t_values(i);
    mgf_values(i) = sum(exp(t * sampleSpace)) / length(sampleSpace);
    first_derivative(i) = sum(exp(t * sampleSpace) .* sampleSpace) / length(sampleSpace);
    second_derivative(i) = sum((sampleSpace.^2) .* (exp(t * sampleSpace)))/length(sampleSpace);
end
%Plotting the MGF values against time
axes(handles.mg);
plot(t_values, mgf_values);
xlabel('Time');
ylabel('MGF Value');
title('Moment Generating Function over Time');
% Plotting the first_derivative values
axes(handles.fdmgf);
plot(t_values, first_derivative);
xlabel('Time');
ylabel('First Derivative MGF');
title('First Derivative of MGF over Time');
% Plotting the second_derivative values
axes(handles.sdmgf);
plot(t_values, second_derivative);
xlabel('Time');
ylabel('second Derivative MGF');
title('second Derivative of MGF over Time');
%calc at t=0
t=0;
mgf_values_at0 = sum(exp(t * sampleSpace)) / length(sampleSpace);
first_derivative_at0 = sum(exp(t * sampleSpace) .* sampleSpace) / length(sampleSpace);
second_derivative_at0 = sum((sampleSpace.^2) .* (exp(t * sampleSpace)))/length(sampleSpace);
set(handles.mgf_attzero, 'String', num2str(mgf_values_at0));
set(handles.fdmgfattzero, 'String', num2str(first_derivative_at0));
set(handles.sdmgfattzero, 'String', num2str(second_derivative_at0));

% --- Executes during object creation, after setting all properties.
function mg_CreateFcn(hObject, eventdata, handles)
% hObject    handle to mg (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: place code in OpeningFcn to populate mg


% --- Executes during object creation, after setting all properties.
function secondmoment_CreateFcn(hObject, eventdata, handles)
% hObject    handle to secondmoment (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: place code in OpeningFcn to populate secondmoment


% --- Executes during object creation, after setting all properties.
function firstmgf_CreateFcn(hObject, eventdata, handles)
% hObject    handle to firstmgf (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: place code in OpeningFcn to populate firstmgf



function array_Callback(hObject, eventdata, handles)
% hObject    handle to array (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of array as text
%        str2double(get(hObject,'String')) returns contents of array as a double


% --- Executes during object creation, after setting all properties.
function array_CreateFcn(hObject, eventdata, handles)
% hObject    handle to array (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes during object creation, after setting all properties.
function fdmgf_CreateFcn(hObject, eventdata, handles)
% hObject    handle to fdmgf (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: place code in OpeningFcn to populate fdmgf



function mgf_attzero_Callback(hObject, eventdata, handles)
% hObject    handle to mgf_attzero (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of mgf_attzero as text
%        str2double(get(hObject,'String')) returns contents of mgf_attzero as a double


% --- Executes during object creation, after setting all properties.
function mgf_attzero_CreateFcn(hObject, eventdata, handles)
% hObject    handle to mgf_attzero (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function fdmgfattzero_Callback(hObject, eventdata, handles)
% hObject    handle to fdmgfattzero (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of fdmgfattzero as text
%        str2double(get(hObject,'String')) returns contents of fdmgfattzero as a double


% --- Executes during object creation, after setting all properties.
function fdmgfattzero_CreateFcn(hObject, eventdata, handles)
% hObject    handle to fdmgfattzero (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function sdmgfattzero_Callback(hObject, eventdata, handles)
% hObject    handle to sdmgfattzero (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of sdmgfattzero as text
%        str2double(get(hObject,'String')) returns contents of sdmgfattzero as a double


% --- Executes during object creation, after setting all properties.
function sdmgfattzero_CreateFcn(hObject, eventdata, handles)
% hObject    handle to sdmgfattzero (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
