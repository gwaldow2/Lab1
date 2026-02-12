%% Lab 1 BME 415 
% Grant Waldow

% Updated 1.28.25
% Using force plates to access movement mechanics
% Note, this code is NOT complete. It is meant to get you started. Please
% manipulate, modify, and expand as needed. 

% Close figures and clear out other variables that have been assigned 
close all;
clear all;

% Select the data file to load. Data is saved from the force plates in
% Newtons and meters. 

%[file, path] = uigetfile('*','Select the file to open');    % prompts user to select data file from computer
%data = importdata([path,filesep,file]);     % may want to change the 'data' variable to be more descriptive for your activity

% Pull desired force data from the data structure for each force plate so that it is easier to
% work with. Double check to ensure column numbers are correct with your imported data. 
% structure.field(:,2) This means you are pulling data from the data field of the data structure from all rows, second column.
[time, fx1, fy1, fz1, cop1_x, cop1_y, fx2, fy2, fz2, cop2_x, cop2_y, fx3, fy3, fz3, cop3_x, cop3_y] = deal(0);
function f = loadInfo(fileName)
    data = importdata(sprintf('data/%s',fileName));
    % Assigning  variable names for data from force plate 1
    f.time = (data.data(:,1)/1000) - 8600; % May have to recreate your time data using known sampling rate since the force plates do not record time
    f.fx1 = data.data(:,4); 
    f.fy1 = data.data(:,5);
    f.fz1 = data.data(:,6);
    f.cop1_x = data.data(:,10);
    f.cop1_y = data.data(:,11);
    
    % Assigning variable names for data from force plate 2
    f.fx2 = data.data(:,15);
    f.fy2 = data.data(:,16);
    f.fz2 = data.data(:,17);
    f.cop2_x = data.data(:,21);
    f.cop2_y = data.data(:,22);
    
    % Assigning variable names for data from force plate 3
    f.fx3 = data.data(:,26);
    f.fy3 = data.data(:,27);
    f.fz3 = data.data(:,28);
    f.cop3_x = data.data(:,32);
    f.cop3_y = data.data(:,33);
end

% 

%% Postural Balance Graphs
hold on;
twoopen = loadInfo('2legeyesopen.csv');
figure(1);
plot(twoopen.cop1_x, twoopen.cop1_y); %Does the data look as you would expect? 
twoclosed = loadInfo('2legeyesclosed.csv');
plot(twoclosed.cop1_x, twoclosed.cop1_y); %Does the data look as you would expect? 
oneopen = loadInfo('1legeyesopen.csv');
plot(oneopen.cop1_x, oneopen.cop1_y); %Does the data look as you would expect? 
oneclosed = loadInfo('1legeyesclosed.csv');
plot(oneclosed.cop1_x, oneclosed.cop1_y); %Does the data look as you would expect? 
legend('2 legs, eyes open', '2 legs, eyes closed', '1 leg, eyes open', '1 leg, eyes closed');
xlabel('cop1_x (m)');
ylabel('cop1_y (m)');
title('Balance Stabilogram (All Conditions)');
%

hold off;
% path length calculations:
% calculating sum of euclidean distances between CoP points along path
points = [twoopen.cop1_x(:) , twoopen.cop1_y(:)];
segments = diff(points);
path_len_cm = sum(vecnorm(segments, 2, 2)) * 100; % l2 norm squared for each segment
disp('two open path length: ' + string(path_len_cm));
points = [twoclosed.cop1_x(:) , twoclosed.cop1_y(:)];
segments = diff(points);
path_len_cm = sum(vecnorm(segments, 2, 2)) * 100; % l2 norm squared for each segment
disp('two closed path length: ' + string(path_len_cm));
points = [oneopen.cop1_x(:) , oneopen.cop1_y(:)];
segments = diff(points);
path_len_cm = sum(vecnorm(segments, 2, 2)) * 100; % l2 norm squared for each segment
disp('one open path length: ' + string(path_len_cm));
points = [oneclosed.cop1_x(:) , oneclosed.cop1_y(:)];
segments = diff(points);
path_len_cm = sum(vecnorm(segments, 2, 2)) * 100; % l2 norm squared for each segment
disp('one closed path length: ' + string(path_len_cm));

%% Walking
walking = loadInfo('walking.csv');

figure(2);
hold on;
p = plot(walking.time, [walking.fx1, walking.fy1, walking.fz1, walking.fx2, walking.fy2, walking.fz2, walking.fx3, walking.fy3, walking.fz3]);
set(p, {'Color'},{'r'; 'g'; 'b'; 'r'; 'g'; 'b'; 'r'; 'g'; 'b'});
legend('fx', 'fy', 'fz');
xlabel('time');
ylabel('F (n)');
title('Walking Ground Reaction Forces');
hold off;

% CoP over time
% data is noisy so I will filter it
threshold = 20;
walking.cop1_x(abs(walking.fz1) <threshold) = NaN;
walking.cop1_y(abs(walking.fz1) <threshold) = NaN;
walking.cop2_x(abs(walking.fz2) <threshold) = NaN;
walking.cop2_y(abs(walking.fz2) <threshold) = NaN;
walking.cop3_x(abs(walking.fz3) <threshold) = NaN;
walking.cop3_y(abs(walking.fz3) <threshold) = NaN;

figure(3);
hold on;
xcop=plot(walking.time, [walking.cop1_x,walking.cop2_x,walking.cop3_x], 'r');
ycop=plot(walking.time, [walking.cop1_y,walking.cop2_y,walking.cop3_y], 'b');
legend([xcop(1),ycop(1)],'CoP X Axis', 'CoP Y Axis');
xlabel('time');
ylabel('Position (m)');
title('Walking CoP Over Time');
hold off;

%% Running
running = loadInfo('running.csv');

figure(4);
hold on;
p = plot(running.time, [running.fx1, running.fy1, running.fz1, running.fx2, running.fy2, running.fz2, running.fx3, running.fy3, running.fz3]);
set(p, {'Color'},{'r'; 'g'; 'b'; 'r'; 'g'; 'b'; 'r'; 'g'; 'b'});
legend('fx', 'fy', 'fz');
xlabel('time');
ylabel('F (n)');
title('Running Ground Reaction Forces');
hold off;

% CoP over time
% data is noisy so I will filter it
threshold = 20;
running.cop1_x(abs(running.fz1) <threshold) = NaN;
running.cop1_y(abs(running.fz1) <threshold) = NaN;
running.cop2_x(abs(running.fz2) <threshold) = NaN;
running.cop2_y(abs(running.fz2) <threshold) = NaN;
running.cop3_x(abs(running.fz3) <threshold) = NaN;
running.cop3_y(abs(running.fz3) <threshold) = NaN;

figure(5);
hold on;
xcop=plot(running.time, [running.cop1_x,running.cop2_x,running.cop3_x], 'r');
ycop=plot(running.time, [running.cop1_y,running.cop2_y,running.cop3_y], 'b');
legend([xcop(1),ycop(1)],'CoP X Axis', 'CoP Y Axis');
xlabel('time');
ylabel('Position (m)');
title('Running CoP Over Time');
hold off;



%% Tips for processing your jump data
% Use the ground reaction force data to determine center of mass motion. 
% SigmaF = m*a, with the only forces in the Z-direction being the ground reaction force Fz and the force
% due to the mass of the body, mg. Thus v(t) = g * integral(fz/mg-1); See
% equations 2-4 in the lab instructions document for further explanation. 
function j = jumpStuff(filename);
    jump = loadInfo(filename);
    m = 77.5643; % Update with the respective mass of the subject
    g = 9.81; %m/s^2
    % one limb on force plates 1 and 2
    fz_total = jump.fz1 + jump.fz2;
    vel_temp = g*(fz_total/(m*g)-1); % I think this needs to be multiplied by g
    vel_z = cumtrapz(jump.time, vel_temp); %Integrate acceleration to get velocity.
    
    %Filter the data. Note you MUST have the signal processing tool box
    %installed to be able to use the two lines of code below. If you have
    %already installed MATLAB and just want to add a toolbox, use the Add-On
    %Explorer. https://www.mathworks.com/videos/add-on-explorer-106745.html 
    d=designfilt('lowpassfir','filterorder',10,'CutOffFrequency',10,'SampleRate',100);  %Design lowpass filter
    vel_z_filt=filtfilt(d,vel_z);  %Apply filter to data
    
    %Preform a visual inspection of your velocity data
    
    % If the data does not look as expected and instead you see a significant upward drift in the data. This is due to noise in the aquired data. 
    % Integrating a signal with noise/error will excentuate the noise in the original signal. In this case it results in a drift. 
    % The 'detrend' function can be used as a means to adjust for this. This function subtracts the mean or a best-fit line ...
    % (in the least-squares sense) from your data. 
    vel_d = detrend(vel_z_filt); %This line can be commented out.
    figure(6);
    plot(vel_d); %Does the data look as you would expect? 
    xlabel('Index')
    ylabel('Velocity (m/s)')
    
    % ENERGY METHOD
    takeoff_time = find(fz_total < 30, 1, 'first');
    
    takeoff_velocity = vel_d(takeoff_time);
    pe = (takeoff_velocity^2) / (2*g);
    disp(['Jump Height (energy)', string(pe)]);
    
    % TIME OF FLIGHT METHOD
    landing_time = find(fz_total(takeoff_time : end)>50, 1, 'first') + takeoff_time - 1;
    
    airtime = jump.time(landing_time) - jump.time(takeoff_time);
    max_height = ((airtime^2)*g)/8;
    disp(['Jump Height (tof)', string(max_height)]);
    
    % Plots
    figure;
    plot(jump.time, fz_total, 'k');
    ylabel('Force (n)');
    xlabel('Time (s)');
    title(filename + " Force");
    grid on;
    
    figure;
    plot(jump.time, vel_d, 'k');
    ylabel('Velocity (m/s)');
    xlabel('Time (s)');
    title(filename + " Velocity");
    grid on;
    
    % Calculations
    max_left = max(jump.fz1(1:takeoff_time));
    max_right = max(jump.fz2(1:takeoff_time));
    
    % from instructions ((R - L) / ((R + L) / 2)) * 100
    asymmetry = ((max_right - max_left) / ((max_right + max_left)/2))*100;
    ffs = ("--- CALCS: " + filename + " ---");
    disp(ffs);
    fprintf('Max left: %.1f N\n', max_left);
    fprintf('Max right: %.1f N\n', max_right);
    fprintf('Time of Flight: %.3f s\n',airtime);
    fprintf('Take Off Velocity: %.3f m/s\n', takeoff_velocity);
    fprintf('Jump Height TOF: %.3f m\n', max_height);
    fprintf('Jump Height Energy: %.3f m \n', pe);
    fprintf('Limb Asymmetry: %.2f %%\n', asymmetry);
end

jumpStuff('Countermovement.csv');
jumpStuff('NoCountermovement.csv');
jumpStuff('LeftOnly.csv');
jumpStuff('RightOnly.csv');
