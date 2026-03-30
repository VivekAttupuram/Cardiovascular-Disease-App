%% Engineering Computing Project
% Authors: Vivek Attupura, Brendan Stein
% Engineering Computing Section 11
% Group: 21
% Due: April 5, 2023
function plotBoxF (app)

%Load data
%test=readtable('HeartDiseaseData.xlsx','Sheet','Kaggle_heartDiseaseData');
HeartDiseaseData=load("HeartDiseaseData.txt");
factor=app.FactorsDropDown.Value;
count_male=0;
count_female=0;
num_patients=303;
%% Make list of males and females
%for loop to divide data list into male and females arrays
for(i=1:num_patients)
    %if statement to check if data in row is for male
    if(HeartDiseaseData(i,2)==1)
        count_male=count_male+1;
        male_list(count_male,1)=HeartDiseaseData(i,1);
        male_list(count_male,2)=HeartDiseaseData(i,2);
        male_list(count_male,3)=HeartDiseaseData(i,3);
        male_list(count_male,4)=HeartDiseaseData(i,4);
        male_list(count_male,5)=HeartDiseaseData(i,5);
        male_list(count_male,6)=HeartDiseaseData(i,6);
        male_list(count_male,7)=HeartDiseaseData(i,7);
        male_list(count_male,8)=HeartDiseaseData(i,8);
        male_list(count_male,9)=HeartDiseaseData(i,9);
        male_list(count_male,10)=HeartDiseaseData(i,10);
        male_list(count_male,11)=HeartDiseaseData(i,11);
        male_list(count_male,12)=HeartDiseaseData(i,12);
        male_list(count_male,13)=HeartDiseaseData(i,13);
        male_list(count_male,14)=HeartDiseaseData(i,14);
    %adding female data to a list
    else
        count_female=count_female+1;
        female_list(count_female,1)=HeartDiseaseData(i,1);
        female_list(count_female,2)=HeartDiseaseData(i,2);
        female_list(count_female,3)=HeartDiseaseData(i,3);
        female_list(count_female,4)=HeartDiseaseData(i,4);
        female_list(count_female,5)=HeartDiseaseData(i,5);
        female_list(count_female,6)=HeartDiseaseData(i,6);
        female_list(count_female,7)=HeartDiseaseData(i,7);
        female_list(count_female,8)=HeartDiseaseData(i,8);
        female_list(count_female,9)=HeartDiseaseData(i,9);
        female_list(count_female,10)=HeartDiseaseData(i,10);
        female_list(count_female,11)=HeartDiseaseData(i,11);
        female_list(count_female,12)=HeartDiseaseData(i,12);
        female_list(count_female,13)=HeartDiseaseData(i,13);
        female_list(count_female,14)=HeartDiseaseData(i,14);
    end
end
% switch to determine column data is located in based on value selected in
% app
switch factor
    case 'Age'
        factor=1;
    case 'Resting_BP'
        factor=4;
    case 'Cholesterol'
        factor=5;
    case 'Max_Hr'
        factor=8;
    case 'Old_Peak'
        factor=10;

end

%% Plotting multiple box and whisker diagrams in one figure
group_vals=[HeartDiseaseData(:,factor);male_list(:,factor);female_list(:,factor)];
group_one = repmat({'Total'},num_patients,1);
group_two = repmat({'Male'},count_male,1);
group_three = repmat({'Female'},count_female,1);
group_names = [group_one; group_two; group_three];

% plot box and whisker diagram
boxplot(app.BoxAxes,group_vals,group_names,PlotStyle="traditional",whisker=1000)

%% Determine specific statistics
minimum=min(HeartDiseaseData(:,factor));
maximum=max(HeartDiseaseData(:,factor));
median_val=median(HeartDiseaseData(:,factor));
lower_quartile=quantile(HeartDiseaseData(:,factor),0.25);
upper_quartile=quantile(HeartDiseaseData(:,factor),0.75);
interquartile_range=iqr(HeartDiseaseData(:,factor));
avg=mean(HeartDiseaseData(:,factor));
modal_val=mode(HeartDiseaseData(:,factor));

%% Assign values to numeric fields in app
app.MinEditField.Value=minimum;
app.MeanEditField.Value=avg;
app.ModeEditField.Value=modal_val;
app.MaxEditField.Value=maximum;
app.Quartile1EditField.Value=lower_quartile;
app.Quartile3EditField.Value=upper_quartile;
app.IQREditField.Value=interquartile_range;
app.MedianEditField.Value=median_val;

%% Add y axis and title fofr box and whisker diagram based on factor chosen
switch factor
    case 1
        ylabel(app.BoxAxes,'Age')
        title(app.BoxAxes,'Box Plot of Age Distribution')
    case 4
        ylabel(app.BoxAxes,'Resting BP')
        title(app.BoxAxes,'Box Plot of Resting Blood Pressure')
    case 5
        ylabel(app.BoxAxes,'Cholesterol')
        title(app.BoxAxes,'Box Plot of cholesterol levels')
    case 8
        ylabel(app.BoxAxes,'Max HR')
        title(app.BoxAxes,'Box Plot of Max Heart Rate')
    case 10
        ylabel(app.BoxAxes,'Old Peak')
        title(app.BoxAxes,'Box Plot of Old Peak')

end
end
