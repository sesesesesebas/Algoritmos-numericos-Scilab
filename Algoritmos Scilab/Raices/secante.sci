function [p,ERR]=secante(p0,p1,N,TOL,f)
    i=2
    while i<=N
        p=p1-f(p1)*(p1-p0)/(f(p1)-f(p0))
        ERR=abs(p-p1)
        if ERR<TOL then
            disp("Algoritmo convergio luego de " + string(i) + string(" iteraciones"))
            return
        end
        p0=p1
        p1=p
        i=i+1
    end
endfunction
