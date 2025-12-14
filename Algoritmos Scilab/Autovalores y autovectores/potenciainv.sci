function [u,x]=potenciainv(A,x,TOL,N,q)
    xp=x(1)
    p=1
    n=length(x)
    [m,n]=size(A)
    for i=2:n
        if abs(xp)<abs(x(i))
            xp=x(i)
            p=i
        end
    end
    x=x/xp
    k=1
    B=inv(A-q*eye(m,n))
    while k<=1
        y=B*x
        disp(y)
        u=y(p)
        p=1
        yp=y(1)
        for i=2:length(y)
            if abs(yp)<abs(y(i))
                p=i
                yp=y(i)
            end
        end
        x1=y/yp
        ERRV=x1-x
        ERR=abs(ERRV(1))
        for i=2:length(ERRV)
            if ERR<abs(ERRV(i)) then
                ERR=abs(ERRV(i))
            end
        end
        u=1/u + q
        x=x1
        if ERR<TOL then 
            disp("El metodo convergio luego de " + string(k) + string(" iteraciones"))
            return
        end
        k=k+1
    end
    disp("Fracaso del algoritmo luego de " + string(N) + string(" iteraciones"))
endfunction
