function [ERRC,SCx,SCy,VR,r2]=regrlineal(x,y)
    an=regresion(x,y,1)
    n=length(x)
    ERRC=0
    SCx=0
    SCy=0
    MeX=sum(x)/n
    MeY=sum(y)/n
    for i=1:n
        ERRC=(y(i)-an(1)-an(2)*x(i))**2 + ERRC
        SCx=(x(i)-MeX)**2 + SCx
        SCy=(y(i)-MeY)**2 + SCy
    end
    VR=ERRC/(n-2)
    r2=1-ERRC/SCy
endfunction
