t=0:1:100;                    %time in seconds
V=230+10*randn(1,length(t));  %simulated voltage
I=5+rand(1,length(t));        %Simulated current
P=V.*I;                       %Power in watts
E=cumtrapz(t,P)/3600000;      %Energy in kWh
T=table(t',V',I',P',E','VariableNames',{'Time','Voltage','Current','Power','Energy'});
writetable(T,'C:\Users\Telan\OneDrive\Documents\Adobe\energy_data.csv');