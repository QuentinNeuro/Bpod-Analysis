function [x,y,sem,labelY]=AB_PlotData_SelectorAVG(Analysis,thistype,thiscell)

x=[];
y=[];
sem=[];
labelY=[];

if nargin<3
    thiscell=[];
end

if any(Analysis.Parameters.Photometry.Photometry)
    nCells=size(Analysis.Parameters.Photometry.CellID,2);
    for c=1:nCells
        thisID=Analysis.Parameters.Photometry.CellID{c};
        x{c}=Analysis.(thistype).(thisID).Time(1,:);
        y{c}=Analysis.(thistype).(thisID).DataAVG;
        sem{c}=Analysis.(thistype).(thisID).DataSEM;
        labelY{c}=[Analysis.Parameters.Data.Label{c} Analysis.Parameters.Data.Normalize];
    end
end

if Analysis.Parameters.Data.nCells
    if isempty(thiscell)
    x{1}=Analysis.(thistype).AllCells.Time(1,:);
    y{1}=Analysis.(thistype).AllCells.DataAVG;
    sem{1}=Analysis.(thistype).AllCells.DataSEM;
    labelY{1}=[Analysis.Parameters.Data.Label Analysis.Parameters.Data.Normalize];
    x{2}=Analysis.(thistype).AllCells.Time(1,:);
    y{2}=Analysis.(thistype).AllCells.DataAVG;
    sem{2}=Analysis.(thistype).AllCells.DataSEM;
    labelY{2}=[Analysis.Parameters.Data.Label Analysis.Parameters.Data.Normalize];
    else
    x{1}=Analysis.(thistype).(thiscell).Time(1,:);
    y{1}=Analysis.(thistype).(thiscell).DataAVG;
    sem{1}=Analysis.(thistype).(thiscell).DataSEM;
    labelY{1}=[Analysis.Parameters.Data.Label Analysis.Parameters.Data.Normalize];
    end
end

end