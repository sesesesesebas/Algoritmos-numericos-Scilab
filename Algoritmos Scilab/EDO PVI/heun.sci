function [fx]=f(t,y)
    fx=-y+t
endfunction

function [t,w]=heun(a,b,N,y0)
    h=(b-a)/N
    t(1)=a
    w(1)=y0
    for i=1:N
        w(i+1)=w(i)+h*(f(t(i),w(i))+f(t(i)+h,w(i)+h*f(t(i),w(i))))/2
        t(i+1)=a+i*h
    end
endfunction
