function [x]=gs(A,TI,x0,N,TOL)
    k=1
    n=length(x0)
    x=x0
    while k<=N
        for i=1:n
            x(i)=(-sum(A(i,1:i-1).*x(1:i-1)')-sum(A(i,i+1:n).*x0(i+1:n)')+TI(i))/A(i,i)
            
            k=k+1
            for i=1:n
                x0(i)=x(i)
            end
        end
    end
    disp("Algoritmo excedio el numero de iteraciones")
endfunction
