%% Engineering Computing Project
% Authors: Vivek Attupura, Brendan Stein
% Engineering Computing Section 11
% Group: 21
% Due: April 5, 2023

function barChartFirstF(app)
%Load data
test=readtable('HeartDiseaseData.xlsx');
% find size of table
[nRows, nCols] = size(test);
% initialize variables
thirties = 0;
fourties = 0;
fifties = 0;
sixties = 0;
seventies = 0;
fourties_bp = 0;
thirties_bp = 0;
fifties_bp = 0;
sixties_bp = 0;
seventies_bp = 0;
fourties_hr = 0;
thirties_hr = 0;
fifties_hr = 0;
sixties_hr = 0;
seventies_hr = 0;
fourties_c = 0;
thirties_c = 0;
fifties_c = 0;
sixties_c = 0;
seventies_c = 0;
% for loop make 5 different lists for the age of people in the data and
% counts how many are in each list
for i = 1:nRows
if test.age(i) < 40
    thirties = thirties + 1;
    thirties_bp = thirties_bp + test.resting_bp(i);
    thirties_hr = thirties_hr + test.max_hr(i);
    thirties_c = thirties_c + test.cholestoral(i);
elseif test.age(i) < 50 && test.age(i) >= 40
    fourties_bp = fourties_bp + test.resting_bp(i);
    fourties_hr = fourties_hr + test.max_hr(i);
    fourties_c = fourties_c + test.cholestoral(i);
    fourties = fourties + 1;
elseif test.age(i) < 60 && test.age(i) >= 50
    fifties = fifties + 1;
    fifties_bp = fifties_bp + test.resting_bp(i);
    fifties_hr = fifties_hr + test.max_hr(i);
    fifties_c = fifties_c + test.cholestoral(i);
elseif test.age(i) < 70 && test.age(i) >= 60
    sixties = sixties + 1;
    sixties_bp = sixties_bp + test.resting_bp(i);
    sixties_hr = sixties_hr + test.max_hr(i);
    sixties_c = sixties_c + test.cholestoral(i);
elseif test.age(i) < 80 && test.age(i) >= 70
    seventies = seventies + 1;   
    seventies_bp = seventies_bp + test.resting_bp(i);
    seventies_hr = seventies_hr + test.max_hr(i);
    seventies_c = seventies_c + test.cholestoral(i);
end
% calculate averages
thirties_averagebp = thirties_bp/thirties;
fourties_averagebp = fourties_bp/fourties;
fifties_averagebp = fifties_bp/fifties;
sixties_averagebp = sixties_bp/sixties;
seventies_averagebp = seventies_bp/seventies; 
thirties_averagehr = thirties_hr/thirties;
fourties_averagehr = fourties_hr/fourties;
fifties_averagehr = fifties_hr/fifties;
sixties_averagehr = sixties_hr/sixties;
seventies_averagehr = seventies_hr/seventies;
thirties_averagec = thirties_c/thirties;
fourties_averagec = fourties_c/fourties;
fifties_averagec = fifties_c/fifties;
sixties_averagec = sixties_c/sixties;
seventies_averagec = seventies_c/seventies;
end
avg_bp = [thirties_averagebp,fourties_averagebp, fifties_averagebp, sixties_averagebp, seventies_averagebp];
avg_hr = [thirties_averagehr,fourties_averagehr, fifties_averagehr, sixties_averagehr, seventies_averagehr];
avg_c = [thirties_averagec,fourties_averagec, fifties_averagec, sixties_averagec, seventies_averagec];
range = categorical({'Thirites', 'Fourties', 'Fifties', 'Sixties', 'Seventies'});
range = reordercats(range,{'Thirites', 'Fourties', 'Fifties', 'Sixties', 'Seventies'});



doGrid = app.barFactorsGridCheckBox.Value; % True = Grid on for plot or False = Grid off
plotChoice = app.barFactorsDropDown.Value; % Determines what is shown in the figure and
% plots: 1-average blood pressure, 2-max heart rate, or 3-cholesterol



% Use a switch statement with the previously defined plotChoice to
% plot either average blood pressure, heart rate, or cholesterol in the figure window.
switch plotChoice

    case 'Blood Pressure' % Plot the average blood pressure
        bar(app.barChartFactorsAxes,range, avg_bp)
        ylabel(app.barChartFactorsAxes,'Blood Pressure (mm Hg)')
        title(app.barChartFactorsAxes,"Bar Chart of Blood Pressure (mmHg) for patients ");

    case 'Maximum Heart Rate' % Plot the average heart rate
        bar(app.barChartFactorsAxes,range,avg_hr)
        ylabel(app.barChartFactorsAxes,'Maximum Heart Rate (bpm)')
        title(app.barChartFactorsAxes,"Bar Chart of Maximum Heart Rates (bpm) for patients ");

    case 'Cholesterol' % Plot the average cholesterol
        bar(app.barChartFactorsAxes,range, avg_c);
        ylabel(app.barChartFactorsAxes,'Cholesterol (mg/dL)')
        title(app.barChartFactorsAxes,"Bar Chart of  Cholesterol(mg/dL) for patients")
end
% Same x label for all 3 plots
xlabel(app.barChartFactorsAxes,'Age Ranges')
% Only adds a grid to the plot if doGrid = true
if doGrid
    grid(app.barChartFactorsAxes,"on");
else
    grid(app.barChartFactorsAxes,"off");
end

end
