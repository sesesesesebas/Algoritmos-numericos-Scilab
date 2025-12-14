function [x]=gsimple(A,TI)
    M=[A,TI]
    [m,n]=size(M)
    for i=1:n-2
        p=i
        while M(p,i)==0
            p=i+1
        end
        if p<>i then
            aux=M(p,:)
            M(p,:)=M(i,:)
            M(i,:)=aux
        end // Evita dividir por cero en la diagonal
        
        for j=i+1:m
            M(j,:)=-(M(j,i)/M(i,i))*M(i,:) + M(j,:)
        end
    end
    if A(m,:)==0 then
        error("Sistema compatible indeterminado")
    end
    x(m)=M(m,n)/M(m,n-1) // SI LA OPERACIÓN FALLA EL SISTEMA ES INCOMPATIBLE
    for i=m-1:-1:1
        x(i)=(M(i,n)-sum(M(i,i+1:m).*x(i+1:m)'))/M(i,i)
    end
endfunction
