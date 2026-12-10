function Analysis=AB_DataCore_Prime(Analysis)

%% Test PRIME version
if ~isempty(ls('Trial*'))
    verPRIME=1;
    Analysis.Parameters.Wheel.Wheel=1;
    Analysis.Parameters.Prime.Wheel=1;
elseif ~isempty(ls('Data_PRIME'))
    verPRIME=2;
    Analysis.Parameters.Prime.raw=1;
    Analysis.Parameters.Wheel.Wheel=0;
    Analysis.Parameters.Prime.Wheel=0;
else
    disp('PRIME : cannot find the PRIME DATA')
end


%% Folder directory
switch verPRIME
    case 1
        folderTrialList=string(ls('Trial*'));
    case 2
        cd Data_PRIME
        folderTrialList=string(ls('Rec*'));
end

nTL=size(folderTrialList,1);
nTrials=Analysis.Parameters.Behavior.nTrials;
% if nTL~=nTrials
%     disp('PRIME : Trial nb does not match nfTL-nTrials:');
%     disp([nTL nTrials])
%     return
% end

%% Load stuff
switch verPRIME
    case 1
for t=1:nTL
    thisTrialName=sprintf('Trial%.0d_',t)
    thisTrialFolder=folderTrialList(contains(folderTrialList,thisTrialName));
    cd(thisTrialFolder)
    load("raw_data.mat");

    tFluo{t}=timestamps_frame;
    if Analysis.Parameters.Prime.raw
        dataDepth{t}=Sig_depth_nor';
        dataAngle{t}=Sig_angle_nor';
    else
        dataDepth{t}=dF_to_F_depth_nor';
        dataAngle{t}=dF_to_F_angle_nor';  
    end
    tWheel{t}=timestamps_wheel;
    dataWheel{t}=positionDataDist;
    cd ..
end

    case 2
for t=1:nTL
    thisTrialName=sprintf('Rec_Trial%03d_raw_data.mat',t);
    try
        load(thisTrialName);
        dataDepth{t}=squeeze(mean(F_green_map,2,'omitnan'));
        dataAngle{t}=squeeze(mean(F_green_map,1,'omitnan'));
    catch
        Analysis.Filters.ignoredTrials(t)=0;
    end
end
Analysis.Filters.ignoredTrials(nTL+1:nTrials)=0;
cd ..
end
%% Save in Analysis structure
% Prime data
Analysis.Parameters.Prime.nDepth=length(Depth);
Analysis.Parameters.Prime.Depth=Depth;
Analysis.Parameters.Prime.Angle=Angle;
Analysis.Parameters.Prime.SamplingRate=1/mean(diff(timestamps_frame));

Analysis.Core.Prime_Depth=dataDepth;
Analysis.Core.Prime_Angle=dataAngle;


% Wheel data
if Analysis.Parameters.Prime.Wheel
    Analysis.Core.Wheel=dataWheel;
end
Analysis.Parameters.Prime.recRaw=Analysis.Parameters.Prime.raw;
Analysis.Parameters.Wheel.SamplingRate=1/mean(diff(timestamps_wheel));
Analysis.Parameters.Wheel.SamplingRateDecimated=Analysis.Parameters.Wheel.SamplingRate;


end