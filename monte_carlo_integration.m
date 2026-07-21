clc
clear all
m = input("exp nos : ");
n = input("trails : ");
u= rand(n,m);
uu = 1./(1+u.*u);
data = zeros(n,m);
data(1,:) = 4*uu(1,:);
for j=2:n
    data(j,:) = 4*sum(uu(1:j,:))/j;
end
int = data(n,:);
int1 = sum(int)/m;
figure
plot(data,'k');
xlabel('trails');
ylabel('Estimation');