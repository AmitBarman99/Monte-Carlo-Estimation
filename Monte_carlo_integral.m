clc
clear all
m =5;
n = input("trails : ");
x= 1.5 + 1.6*rand(n,m);
v = 4.*exp((-x)./2);
data = zeros(n,m);
data(1,:) = v(1,:);
for j = 2:n
    data(j,:) = sum(v(1:j,:))/j;
end
int = data(n,:);
int2 = sum(int)/m;
figure
plot(data,'k');
xlabel('trails');
ylabel('Estimation');