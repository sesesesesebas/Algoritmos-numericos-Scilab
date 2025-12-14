function [x]=doolittle(A,TI)
    [n,m]=size(A)
    L=eye(A)
    U=zeros(n,m)
    U(1,1)=A(1,1)
    for j=2:n
        U(1,j)=A(1,j) // primer fila
        L(j,1)=A(j,1)/U(1,1) // primer columna
    end
    for i=2:n-1
        U(i,i)=A(i,i)-sum(L(i,1:i-1).*U(1:i-1,i)')
        for j=i+1:n
            U(i,j)=(A(i,j)-sum(L(i,1:i-1).*U(1:i-1,j)'))/L(i,i)
            L(j,i)=(A(j,i)-sum(L(j,1:i-1).*U(1:i-1,i)'))/U(i,i)
            end
    end
    U(n,n)=A(n,n)-sum(L(n,1:n-1).*U(1:n-1,n)')
    z(1)=TI(1)/L(1,1)
    for i=2:n
        z(i)=(TI(i)-sum(L(i,1:i-1).*z(1:i-1)'))/L(i,i)
    end
    x(n)=z(n)/U(n,n)
    for i=n-1:-1:1
        x(i)=(z(i)-sum(U(i,i+1:n).*x(i+1:n)'))/U(i,i)
    end
endfunction
