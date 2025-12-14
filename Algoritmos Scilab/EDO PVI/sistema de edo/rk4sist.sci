function [dy]=f(x,y)
    dy(1)=-6*y(3)^4
    dy(2)=y(1)
    dy(3)=y(2)
endfunction

function [t,w]=rk4sist(a,b,N,y0,m)
    h=(b-a)/N
    t(1)=a
    w=y0
    for i=1:N
        k1=h*f(t(i),w(:,i))
        k2=h*f(t(i)+h/2,w(:,i)+k1/2)
        k3=h*f(t(i)+h/2,w(:,i)+k2/2)
        k4=h*f(t(i)+h,w(:,i)+k3)
        w(:,i+1)=w(:,i)+(k1+2*k2+2*k3+k4)/6
        t(i+1)=a+i*h
    end
    plot(t,w(m,:)) // Orden mayor: ultima ED es aprox de Y
endfunction
