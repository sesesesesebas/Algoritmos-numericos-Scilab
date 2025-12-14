function [dy]=f(x,y)
    dy(1)=2*y(1)-y(2)+x*exp(x)
    dy(2)=y(1)
endfunction

function [t,w]=eulersist(a,b,N,y0,m)
    h=(b-a)/N
    t(1)=a
    w=y0
    for i=1:N
        w(:,i+1)=w(:,i)+h*f(t(i),w(:,i))
        t(i+1)=a+i*h
    end
    plot(t,w(m,:))
endfunction
