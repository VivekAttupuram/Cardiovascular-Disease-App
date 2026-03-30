%% Engineering Computing Project
% Authors: Vivek Attupura, Brendan Stein
% Engineering Computing Section 11
% Group: 21
% Due: April 5, 2023

function DiametreNarrowingF(app)
%Load data
test=readtable('HeartDiseaseData.xlsx');
% find size of table
[nRows, nCols] = size(test);

SexChoice = app.SexDropDown.Value; % Determines what is shown in the figure and
switch SexChoice
    case 'Male' % Plot the average blood pressure
                sex = 1;
                sex_ = 1;
        
    case 'Female' % Plot the average heart rate
                sex = 0;
                sex_ = 0;
         
        
    case 'Both'
                sex = 0;
                sex_ = 1;
end
ChestPainChoice = app.ChestPainDropDown.Value; % Determines what is shown in the figure and
switch ChestPainChoice
    case 'Typical Angina' % Plot the average blood pressure
                chest = 0;
                chest_ = 0;
                chest__ = 0;
                chest___ =0;
    case 'Atypical Angina' % Plot the average heart rate
                   chest = 1;
                chest_ = 1;
                chest__ = 1;
                chest___ =1;
    case 'Non-anginal Pain'
                  chest = 2;
                chest_ = 2;
                chest__ = 2;
                chest___ =2;
    case 'Asymptomatic'
                  chest = 3;
                chest_ = 3;
                chest__ = 3;
                chest___ =3;
    case 'Any'
                   chest = 0;
                chest_ = 1;
                chest__ = 2;
                chest___ =3;
end
InducedChoice = app.InducedDropDown.Value; % Determines what is shown in the figure and
switch InducedChoice
    case 'Yes' % Plot the average blood pressure
              induced = 1;
              induced_= 1;
        
    case 'No' % Plot the average heart rate
              induced = 0;
              induced_= 0;
         
        
    case 'All'
              induced = 1;
              induced_= 0;
end
SugarChoice = app.SugarDropDown.Value; % Determines what is shown in the figure and
switch SugarChoice
    case '>120 mg/dl' % Plot the average blood pressure
               sugar = 1;
               sugar_ = 1;
        
    case '<120 mg/dl' % Plot the average heart rate
               sugar = 0;
               sugar_ = 0;
         
        
    case 'Any'
                sugar = 1;
               sugar_ = 0;
end
a = 0;
b = 0;
c=0;
d=0;
e=0;
acount =0;
bcount=0;
ccount=0;
dcount=0;
ecount=0;
%% Determine counts for bar chart plotting for each age group
for i = 1:nRows
if test.age(i) < 40
     if (test.sex(i) == sex || test.sex(i) == sex_) && ((test.chest_pain_type(i) == chest) || (test.chest_pain_type(i) == chest_) || (test.chest_pain_type(i) == chest__) || (test.chest_pain_type(i) == chest___)) && ((test.exang(i) == induced) ||(test.exang(i) == induced_)) && ((test.fasting_blood_sugar(i) == sugar) || (test.fasting_blood_sugar(i) == sugar_))
        a = a + test.target(i);
    acount = acount + 1;
    end    
elseif test.age(i) < 50 && test.age(i) >= 40
    if (test.sex(i) == sex || test.sex(i) == sex_) && ((test.chest_pain_type(i) == chest) || (test.chest_pain_type(i) == chest_) || (test.chest_pain_type(i) == chest__) || (test.chest_pain_type(i) == chest___)) && ((test.exang(i) == induced) ||(test.exang(i) == induced_)) && ((test.fasting_blood_sugar(i) == sugar) || (test.fasting_blood_sugar(i) == sugar_))
        b = b + test.target(i);
    bcount = bcount + 1;
    end   
elseif test.age(i) < 60 && test.age(i) >= 50
      if (test.sex(i) == sex || test.sex(i) == sex_) && ((test.chest_pain_type(i) == chest) || (test.chest_pain_type(i) == chest_) || (test.chest_pain_type(i) == chest__) || (test.chest_pain_type(i) == chest___)) && ((test.exang(i) == induced) ||(test.exang(i) == induced_)) && ((test.fasting_blood_sugar(i) == sugar) || (test.fasting_blood_sugar(i) == sugar_))
        c = c + test.target(i);
    ccount = ccount + 1;
      end  
elseif test.age(i) < 70 && test.age(i) >= 60
   if (test.sex(i) == sex || test.sex(i) == sex_) && ((test.chest_pain_type(i) == chest) || (test.chest_pain_type(i) == chest_) || (test.chest_pain_type(i) == chest__) || (test.chest_pain_type(i) == chest___)) && ((test.exang(i) == induced) ||(test.exang(i) == induced_)) && ((test.fasting_blood_sugar(i) == sugar) || (test.fasting_blood_sugar(i) == sugar_))
        d = d + test.target(i);
    dcount = dcount + 1;
    end   
elseif test.age(i) < 80 && test.age(i) >= 70
   if (test.sex(i) == sex || test.sex(i) == sex_) && ((test.chest_pain_type(i) == chest) || (test.chest_pain_type(i) == chest_) || (test.chest_pain_type(i) == chest__) || (test.chest_pain_type(i) == chest___)) && ((test.exang(i) == induced) ||(test.exang(i) == induced_)) && ((test.fasting_blood_sugar(i) == sugar) || (test.fasting_blood_sugar(i) == sugar_))
        e = e + test.target(i);
    ecount = ecount + 1;
    end   
end
end

% Set x-axis labels
range = categorical({'Thirtes', 'Fourties', 'Fifties', 'Sixties', 'Seventies'});
range = reordercats(range,{'Thirtes', 'Fourties', 'Fifties', 'Sixties', 'Seventies'});

% Determine chance of certain groups of factors ocurring
arate = a / acount;
brate = b / bcount;
crate = c/ ccount;
drate = d / dcount;
erate = e/ ecount;
rate = [arate, brate,crate, drate, erate];
total = [a,b,c,d,e];




YaxisChoice = app.YaxisDropDown.Value; % Determines what is shown in the figure and
switch YaxisChoice
    case 'Frequency of >50% diameter narrowing' % Plot the average blood pressure
        bar(app.UIAxes,range, total);
ylabel(app.UIAxes, 'Frequency of >50% diameter narrowing')      
        
    case 'Chance of >50% diameter narrowing' % Plot the average heart rate
        bar(app.UIAxes,range, rate);
ylabel(app.UIAxes, 'Chance of >50% diameter narrowing')    
end



% Same x label for all 3 plots
xlabel(app.UIAxes,'Age Ranges')
% Only adds a grid to the plot if doGrid = true