function [y1]=a1(x)
    y1=1
endfunction

function [y2]=a2(x)
    y2=4/x
endfunction

function [y3]=a3(x)
    y3=-2/(x^2)
endfunction

function [y4]=f(x)
    y4=(2/x^2)*log(x)
endfunction

function [A,TI]=dfin(a,b,ua,ub,h)
    x=[a;a+h]; N=(b-a)/h
    A(1,1)=-2*a1(x(2))+a3(x(2))*h^2
    A(1,2)=a2(x(2))*(h/2)+a1(x(2))
    TI(1)=f(x(2))*h^2-(a1(x(2))-a2(x(2))*(h/2))*ua
    for i=2:N-2
        x(i+1)=a+i*h
        A(i,i-1)=a1(x(i+1))-a2(x(i+1))*(h/2)
        A(i,i)=-2*a1(x(i+1))+a3(x(i+1))*(h^2)
        A(i,i+1)=a1(x(i+1))+a2(x(i+1))*(h/2)
        TI(i)=f(x(i+1))*h^2
    end
    x(N)=a+(i+1)*h
    A(N-1,N-2)=a1(x(N))-a2(x(N))*(h/2)
    A(N-1,N-1)=-2*a1(x(N))+a3(x(N))*(h^2)
    TI(N-1)=f(x(N))*h^2-(a1(x(N))+a2(x(N))*(h/2))*ub
endfunction
