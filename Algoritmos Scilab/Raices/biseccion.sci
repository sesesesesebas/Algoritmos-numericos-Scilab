function [p,ERR] = biseccion(a,b,TOL,n,f)
    FA=f(a)
    FB=f(b)
    i=1
    while i<=n
        p=(b+a)/2
        FP=f(p)
        ERR=abs((b-a)/2)
        if FP==0 | ERR<TOL then 
            disp("El algoritmo convergio hacia la raiz aproximada en " + string(i) + string(" iteraciones"))
            return
        end
        if FP*FA<0 then
            b=p
            FB=FP
        elseif FP*FB<0 then
            a=p
            FA=FP
        end
        i=i+1
    end
    disp("El algoritmo realizo " + string(n) + string(" iteraciones"))
endfunction
