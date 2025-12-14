function [ints]=circulos(A)
    [m,n]=size(A)
    ints=[]
    for i=1:m
        c=A(i,i)
        r=0
        for j=1:n
            if i<>j then
                r=r+abs(A(i,j))
            end
        end
        menor=c-r
        mayor=c+r
        ints=[ints;menor,mayor]
    end
endfunction
