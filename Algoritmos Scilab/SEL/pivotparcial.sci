function [x]=pivotparcial(A,TI)
    M=[A,TI]
    [m,n]=size(M)
    for i=1:n-2
        [vmax,pos]=max(abs(M(i:m,i)))
        if (pos+i-1)<>i then
            aux=M(i,:)
            M(i,:)=M(pos+i-1,:)
            M(pos+i-1,:)=aux
        end
        for j=i+1:m
            M(j,:)=-(M(j,i)/M(i,i))*M(i,:) + M(j,:)
        end
    end
    x(m)=M(m,n)/M(m,n-1)
    for i=m-1:-1:1
        x(i)=(M(i,n)-sum(M(i,i+1:m).*x(i+1:m)'))/M(i,i)
    end
endfunction
