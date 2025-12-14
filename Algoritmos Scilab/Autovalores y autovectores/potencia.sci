function [u,x]=potencia(A,x,TOL,N)
    xp=x(1)
    p=1
    n=length(x)
    for i=2:n
        if abs(xp)<abs(x(i))
            xp=x(i)
            p=i
        end
    end
    x=x/xp
    k=1
    while k<=N
        y=A*x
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
            x=x1
        end
        if ERR<TOL then 
            disp("El metodo convergio luego de " + string(k) + string(" iteraciones"))
            return
        end
        k=k+1
        
    end 
endfunction
