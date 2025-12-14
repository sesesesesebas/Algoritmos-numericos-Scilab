function [p,ERR]=pf(p0,N,TOL,f,g)
    i=1
    while i<=N
        p=g(p0)
        ERR=abs(p-p0)
        if ERR<TOL then
            disp("El algoritmo convergio luego de " + string(i) + string(" iteraciones"))
            return
        end
        p0=p
        i=i+1
    end
    disp("El algoritmo realizo " + string(N) + string(" iteraciones"))
endfunction
