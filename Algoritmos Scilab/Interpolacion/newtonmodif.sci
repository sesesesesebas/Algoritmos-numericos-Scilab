function [Ps]=newtonmodif(x,y,p)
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
    P=fX(1,1)
    k=1
    n=length(x)-1
    for i=1:length(p)
        for r=1:n
        k=(p(i)-x(r))*k
        P=P+fX(r+1,1)*k
    end
    Ps(i)=P
    P=fX(1,1)
    k=1
    end
endfunction
