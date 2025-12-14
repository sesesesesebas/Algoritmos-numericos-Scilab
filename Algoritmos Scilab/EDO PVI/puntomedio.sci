function [fx]=f(t,y)
    fx=y*t^2-1.2*y
endfunction

function [t,w]=puntomedio(a,b,N,y0)
    h=(b-a)/N
    t(1)=a
    w(1)=y0
    for i=1:N
        w(i+1)=w(i)+h*f(t(i)+h/2,w(i)+h*f(t(i),w(i))/2)
        t(i+1)=a+i*h
    end
endfunction
