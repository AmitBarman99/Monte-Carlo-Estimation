clc
clear all
% Gaussian RV , mean=5, variance=3.
l=input('Enter lower limit of the Q function: ');

n=input('Trails: ');
m=input('Experiments: ');
x=zeros(1,n);
y=zeros(1,n);
for j=1:n
 x(1,j)=j;
 y(1,j)=Q(l,j,m);
end
plot(x,y);
xlabel('Trials');
ylabel('Value of Q');
range=[1-(2*Q(1,n,m)),1-(2*Q(2,n,m)),1-(2*Q(3,n,m))];
disp('Prob(|x-mean|) < sigma= ');
disp(range(1,1));
disp('Prob(|x-mean|) < 2 * sigma= ');
disp(range(1,2));
disp('Prob(|x-mean|) < 3 * sigma= ');
disp(range(1,3));

function Q = Q(l,n,m)
if l<=4 % because Q(4) almost equal to 0 
u=l+((4-l)*rand(n,m));
u_fn=(1/sqrt(2*pi))*(exp(-(u.*u)/2));
data=zeros(n,m);
data(1,:)=u_fn(1,:);
for i=2:n
 data(i,:)=(sum(u_fn(1:i,:))/i);
end
int_exp=data(n,:);
Q=(sum(int_exp)/m);
else
Q=0;
end
end