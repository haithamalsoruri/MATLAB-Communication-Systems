function y = myFunction(x)

    %%y=5x² +3x -2
    %%check length of input ;
    if(length(x)==1)
      fprintf('Length is: %d\n', length(x));
    A=5*x^2;
    B=A+3*x;
    y=B-2;

else
    fprintf('Length is: %d\n', length(x));
  A=5.*x.^2;
    B=A+3.*x;
    y=B-2;
    end
end