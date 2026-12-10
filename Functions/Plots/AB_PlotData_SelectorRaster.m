function [x,y,data,labelY,cmap]=AB_PlotData_SelectorRaster(Analysis,thistype,thiscell)

x=[];
y=[];
data=[];
labelY=[];
cmap=parula;

if nargin<3
    thiscell=[];
end

if Analysis.Parameters.Photometry.Photometry
    nCells=size(Analysis.Parameters.Photometry.CellID,2);
    for thisCh=1:nCells
        thisID=Analysis.Parameters.Photometry.CellID{thisCh};
        x{thisCh}=Analysis.(thistype).(thisID).Time(1,:);
        y{thisCh}=1:Analysis.(thistype).nTrials;
        data{thisCh}=Analysis.(thistype).(thisID).Data;
        labelY{thisCh}=['Trials ' Analysis.Parameters.Data.Label{thisCh}];
    end
end

if Analysis.Parameters.Data.nCells
    if isempty(thiscell)
    nCells=size(Analysis.(thistype).AllCells.CellName,2);
    x{1}=Analysis.(thistype).AllCells.Time(1,:);
    y{1}=1:Analysis.(thistype).nTrials;
    data{1}=Analysis.(thistype).AllCells.Data;
    labelY{1}='Trials';
    x{2}=x{1};
    y{2}=1:nCells;
    data{2}=Analysis.(thistype).AllCells.Data_Cell;
    labelY{2}='Cells';
    else
    x{1}=Analysis.(thistype).(thiscell).Time(1,:);
    y{1}=1:Analysis.(thistype).nTrials;
    data{1}=Analysis.(thistype).(thiscell).Data;
    labelY{1}='Trials';    
    end
    if Analysis.Parameters.AOD.AOD
        cmap=[summer ; flip(autumn)];
    end
    if Analysis.Parameters.Prime.Prime
        labelY{2}=Analysis.Parameters.Prime.DataType;
    end
end
end