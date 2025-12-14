function [px]=regresion(x,y,n,p)
    n=n+1
    M=zeros(n,n)
    k=0
    m=0
    for i=1:n
        for j=1:n
            M(i,j)=sum(x.**k)
            k=k+1
        end
        m=m+1
        k=m
    end
    N=zeros(n)
    N=N'
    r=0
    for i=1:n
        s=0
        for j=1:length(x)
            s=s+(x(j)**r)*y(j)
        end
        r=r+1
        N(i)=s
        s=0
    end
    an=inv(M)*N
    for i=1:length(p)
        s=an(1)
        for j=2:length(an)
            s=s+an(j)*p(i)**(j-1)
        end
        px(i)=s
    end
endfunction
