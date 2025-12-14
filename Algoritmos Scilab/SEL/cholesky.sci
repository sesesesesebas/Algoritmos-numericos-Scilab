function [x]=cholesky(A,TI)
    [m,n]=size(A)
    L(1,1)=sqrt(A(1,1))
    for j=2:n
        L(j,1)=A(j,1)/L(1,1)
    end
    for i=2:n-1
        L(i,i)=sqrt(A(i,i)-sum(L(i,1:i-1).**2'))
        for j=i+1:n
            L(j,i)=(A(j,i)-sum(L(j,1:i-1).*L(i,1:i-1')))/L(i,i)
        end
    end
    L(n,n)=sqrt(A(n,n)-sum(L(n,1:n-1).**2'))
    disp(L)
    U=L'
    z(1)=TI(1)/L(1,1)
    for i=2:n
        z(i)=(TI(i)-sum(L(i,1:i-1).*z(1:i-1)'))/L(i,i)
    end
    x(n)=z(n)/U(n,n)
    for i=n-1:-1:1
        x(i)=(z(i)-sum(U(i,i+1:n).*x(i+1:n)'))/U(i,i)
    end
endfunction
