function [ps]=lagrangemodif(x,y,p)
    n=length(x)-1
    s=0
    l=1
    for k=1:length(p)
    for i=0:n
        for j=0:n
            if i<>j then
                l=l*(p(k)-x(j+1))/(x(i+1)-x(j+1))
                end
        end
        s=y(i+1)*l+s
        l=1
    end
    ps(k)=s
    s=0
    end
endfunction
