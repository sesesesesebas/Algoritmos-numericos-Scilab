function [fx]=f(t,y)
    fx=1+t*sin(t*y)
endfunction

function [t,w]=rk4(a,b,N,y0)
    h=(b-a)/N
    t(1)=a
    w(1)=y0
    for i=1:N
        k1=h*f(t(i),w(i))
        k2=h*f(t(i)+h/2,w(i)+k1/2)
        k3=h*f(t(i)+h/2,w(i)+k2/2)
        k4=h*f(t(i)+h,w(i)+k3)
        w(i+1)=w(i)+(k1+2*k2+2*k3+k4)/6
        t(i+1)=a+i*h
    end
endfunction
