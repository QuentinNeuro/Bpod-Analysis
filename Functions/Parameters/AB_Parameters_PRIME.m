function Par=AB_Parameters_PRIME(Par,action)

switch action
    case 'Behavior'
        Par.Rig='PRIME';
        Par.Behavior.Phase='RewardA';
        Par.Behavior.CueType='Visual';
        Par.Behavior.TrialNames={'CueA Reward','NC','NC','NC','Uncued Reward'};
        Par.Timing.EpochNames={'Cue' 'Outcome' 'Delay'};
        Par.Timing.EpochStates={'CS' 'Reward' 'Delay'};
        Par.Timing.EpochZeroPSTH='Outcome';
        Par.Timing.EpochTimeReset_auto=[0 0; 0 1; 0 0];
        Par.Timing.PSTH=[-5 10]; 

end
end