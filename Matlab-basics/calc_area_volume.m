function [A,	V]=calc_area_volume(length ,width,high)
    A=2*(length * width +length *high +width *high );
    V=length*width*high ;
end