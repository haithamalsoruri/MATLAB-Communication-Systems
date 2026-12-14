function y = periodic(signalFunc,t,T,varargin)
% PERIODIC
% Generate periodic version of any signal.
%
% Syntax:
%   y = periodic(signalFunc,t,T,varargin)
%
% Inputs:
%   signalFunc : Handle to signal function (e.g. @rect, @tri)
%   t          : Time vector
%   T          : Period
%   varargin   : Additional parameters of signal function
%
% Output:
%   y          : Periodic signal

% Fold time into one period centered at zero
tp = mod(t + T/2, T) - T/2;

% Evaluate the original signal on folded time
y = signalFunc(tp, varargin{:});

end