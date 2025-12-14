function [x]=pivottotal(A,TI)
    M=[A,TI]
    [m,n]=size(M)
    k=2
    for i=1:m
        ord(i)=i // vector de ordenamiento de columnas
    end
    for i=1:n-2
        f=k-1; c=k-1; maxp=M(i,i)
        for ii=k-1:m
            for jj=k-1:m
                if abs(M(ii,jj))>maxp then
                    maxp=max(abs(M(ii,jj)))
                    f=ii
                    c=jj
                end
            end
        end
        if f<>k-1 | c<>k-1 then
            aux=M(k-1,:)
            M(k-1,:)=M(f,:)
            M(f,:)=aux
            aux=M(:,k-1); aux2=ord(i)
            M(:,k-1)=M(:,c); ord(i)=ord(c)
            M(:,c)=aux; ord(c)=aux2 // el vector describe el orden de las variables
        end
        for j=k:m
            M(j,:)=-(M(j,i)/M(k-1,i))*M(k-1,:) + M(j,:)
        end
        k=k+1
    end
    x(m)=M(m,n)/M(m,n-1)
    for i=m-1:-1:1
        S=0
        for j=i+1:m
            S=S+M(i,j)*x(j)
        end
        x(i)=(M(i,n)-S)/M(i,i)
    end
    ord_inv(ord)=1:length(ord)
    aux=x(ord_inv)
    x=aux
endfunction
