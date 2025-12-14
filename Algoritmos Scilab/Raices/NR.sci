function [p,ERR]=NR(p0,N,TOL,f,df)
    i=1
    while i<=N
        p=p0-f(p0)/df(p0)
        ERR=abs(p-p0)
        if ERR<TOL then
            disp("Algoritmo convergio luego de " + string(i) + string(" iteraciones"))
            return
        end
        p0=p
        i=i+1
    end
    disp("Algoritmo finalizo luego de " + string(N) + string(" iteraciones"))
endfunction
