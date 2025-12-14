function y=f(t)
    y=exp(t)
endfunction
    
function [dx]=richardson(f,x,h,n)
    M=zeros(n+1,n+1)
    k=h
    r=2
    for i=1:n+1
        M(i,1)=(f(x+h)-f(x-h))/(2*h)
        h=h/2
    end
    for j=2:n+1
        for i=r:n+1
            M(i,j)=M(i,j-1)+(M(i,j-1)-M(i-1,j-1))/(4^(j-1)-1)
        end
        r=r+1
    end
    dx=M(n+1,n+1)
    disp(M)
endfunction
