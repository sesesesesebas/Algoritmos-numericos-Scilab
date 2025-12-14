function [fX]=pdivididas(x,y)
    n=length(x)
    fX=y
    k=0
    for i=2:n
        for j=1:n-1
            fX(i,j)=(fX(i-1,j+1)-fX(i-1,j))/(x(j+1+k)-x(j))
        end
        k=k+1
        n=n-1
    end
endfunction
