function [fp]=lagrange(x,y,p)
    n=length(x)-1
    s=0
    l=1
    for i=0:n
        for j=0:n
            if i<>j then
                l=l*(p-x(j+1))/(x(i+1)-x(j+1))
                end
        end
        s=y(i+1)*l+s
        l=1
    end
    fp=s
endfunction
