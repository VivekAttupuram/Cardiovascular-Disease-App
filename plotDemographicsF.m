function plotDemographicsF (app)

%% load data
HeartDiseaseData=load("HeartDiseaseData.txt");

%% Initialize variables
Age=["<35", "35-39","40-44","45-49","50-54","55-59","60-64","65-69","70-74","75-79"];
Gender=["Male","Female"];
gender_count=zeros(size(Gender));
age_count=zeros(size(Age));
length_vals=303;

%% Count gender
for i=1:length_vals
    if(HeartDiseaseData(i,2)==0)
        gender_count(2)=gender_count(2)+1;
    else
        gender_count(1)=gender_count(1)+1;
    end
end 

%% Count age 
% for loop to go through heartdiseasedata array and count the number of
% people in each age group, then assign it to an array
for(i=1:length_vals)
    if(HeartDiseaseData(i)<35)
        age_count(1)=age_count(1)+1;
    elseif(HeartDiseaseData(i)>=35&&HeartDiseaseData(i)<40)
        age_count(2)=age_count(2)+1;
    elseif(HeartDiseaseData(i)>=40&&HeartDiseaseData(i)<45)
        age_count(3)=age_count(3)+1;
    elseif(HeartDiseaseData(i)>=45&&HeartDiseaseData(i)<50)
        age_count(4)=age_count(4)+1;
    elseif(HeartDiseaseData(i)>=50&&HeartDiseaseData(i)<55)
        age_count(5)=age_count(5)+1;
    elseif(HeartDiseaseData(i)>=55&&HeartDiseaseData(i)<60)
        age_count(6)=age_count(6)+1;
    elseif(HeartDiseaseData(i)>=60&&HeartDiseaseData(i)<65)
        age_count(7)=age_count(7)+1;
    elseif(HeartDiseaseData(i)>=65&&HeartDiseaseData(i)<70)
        age_count(8)=age_count(8)+1;
    elseif(HeartDiseaseData(i)>=70&&HeartDiseaseData(i)<75)
        age_count(9)=age_count(9)+1;        
    elseif(HeartDiseaseData(i)>=75&&HeartDiseaseData(i)<80)
        age_count(10)=age_count(10)+1;           
    end
end

%% Plot data in app
%plot pie chart for gender
if app.GenderButton.Value==1
        pie(app.pieAxes,gender_count)
        legend(app.pieAxes,Gender,'Location','eastoutside')    
        title(app.pieAxes,"Pie Chart showing Gender Division of 303 Patients")
end

%plot pie chart for age groups
if app.AgeButton.Value==1
        pie(app.pieAxes,age_count)
        legend(app.pieAxes,Age,'Location','eastoutside')   
        title(app.pieAxes,"Pie Chart Showing Age Divisions of 303 Patients")
end
end
