clc
clear all
m =input("No of exp : ");
n =input("no of trails : ");
z=zeros(1,m);
data = zeros(n,m);
for j=1:m
    x = rand(1,n);
    y = rand(1,n);
    k=0;
    for i=1:n
        if x(i)^2+y(i)^2<=0.25
            k=k+1;
        end
        data(i,j)=16*(k/i);
    end
    z(j) = data(n,j);
end
figure
plot(data,'k');
xlabel('trails');