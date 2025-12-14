function [an]=regresion(x,y,n)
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
endfunction
