function [dy]=f(x,y)
    dy(1)=2*y(1)+5*exp(-x)
    dy(2)=-y(1)*(y(2)**2)/2
endfunction

function [t,w]=heunsist(a,b,N,y0,m)
    h=(b-a)/N
    t(1)=a
    w=y0
    for i=1:N
        w(:,i+1)=w(:,i)+(h/2)*(f(t(i),w(:,i))+f(t(i)+h,w(:,i)+h*f(t(i),w(:,i))))
        t(i+1)=a+i*h
    end
    plot(t,w(m,:))
endfunction
