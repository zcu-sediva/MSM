close all
clear all
clc

Data=cat(3,[120,20;30,30],[50,20;10,20]);
% Data=cat(3,[5,6;3,4],[6,3;9,5])*10;

M1=nan(size(Data));
% M2_12=nan(size(Data));
% M2_13=nan(size(Data));
% M2_23=nan(size(Data));
% M3_12_13=nan(size(Data));
% M3_12_23=nan(size(Data));
% M3_13_23=nan(size(Data));

n=sum(sum(sum(Data,3),2),1);
for i=1:size(Data,1)
   for j=1:size(Data,2)
    for k=1:size(Data,3)
      M1(i,j,k)=sum(sum(Data(i,:,:),3),2)*...
          sum(sum(Data(:,j,:),3),1)*...
          sum(sum(Data(:,:,k),2),1)/n^2;
      M2_12(i,j,k)=sum(Data(i,j,:),3)*sum(sum(Data(:,:,k),2),1)/n;
      M2_13(i,j,k)=sum(Data(i,:,k),2)*sum(sum(Data(:,j,:),3),1)/n;
      M2_23(i,j,k)=sum(Data(:,j,k),1)*sum(sum(Data(i,:,:),3),2)/n;
      M3_13_23(i,j,k)=sum(Data(i,:,k),2)*sum(Data(:,j,k),1)/sum(sum(Data(:,:,k),2),1);
      M3_12_23(i,j,k)=sum(Data(i,j,:),3)*sum(Data(:,j,k),1)/sum(sum(Data(:,j,:),3),1);
      M3_12_13(i,j,k)=sum(Data(i,j,:),3)*sum(Data(i,:,k),2)/sum(sum(Data(i,:,:),3),2);
     end
   end 
end


M4=ones(size(Data));
M4_old=Data;
r=0;
while sum(sum(sum((M4-M4_old).^2,3),2),1)>.001
          r=r+1;
          M4_old=M4;
          % 3r
          for k=1:1:size(Data,3)
              for j=1:1:size(Data,2)
                  for i=1:1:size(Data,1)
          M4(i,j,k)=M4_old(i,j,k)*sum(Data(i,j,:),3)/sum(M4_old(i,j,:),3);
                  end
              end
          end
          % 3r+1
          M4_old=M4;
          for k=1:1:size(Data,3)
              for j=1:1:size(Data,2)
                  for i=1:1:size(Data,1)
          M4(i,j,k)=M4_old(i,j,k)*sum(Data(i,:,k),2)/sum(M4_old(i,:,k),2);
                  end
              end
          end
          %3r+2
          M4_old=M4;
          for k=1:1:size(Data,3)
              for j=1:1:size(Data,2)
                  for i=1:1:size(Data,1)
          M4(i,j,k)=M4_old(i,j,k)*sum(Data(:,j,k),1)/sum(M4_old(:,j,k),1);
                  end
              end
          end
end

clear i j k pp n
disp(['Pocet iteraci ' num2str(r)]);
%model M1
Kriterium(1,1)=sum(sum(sum((Data-M1).^2./M1)));
Kriterium(1,2)=2*sum(sum(sum(Data.*log(Data./M1))));
StupenVolnosti(1)=size(Data,1)*size(Data,2)*size(Data,3)-...
    size(Data,1)-size(Data,2)-size(Data,3)+2;
%model M2
Kriterium(2,1)=sum(sum(sum((Data-M2_12).^2./M2_12,3)));
Kriterium(2,2)=2*sum(sum(sum(Data.*log(Data./M2_12),3)));
StupenVolnosti(2)=(size(Data,1)*size(Data,2)-1)*(size(Data,3)-1);

Kriterium(3,1)=sum(sum(sum((Data-M2_13).^2./M2_13,3)));
Kriterium(3,2)=2*sum(sum(sum(Data.*log(Data./M2_13),3)));
StupenVolnosti(3)=(size(Data,1)*size(Data,3)-1)*(size(Data,2)-1);

Kriterium(4,1)=sum(sum(sum((Data-M2_23).^2./M2_23,3)));
Kriterium(4,2)=2*sum(sum(sum(Data.*log(Data./M2_23),3)));
StupenVolnosti(4)=(size(Data,2)*size(Data,3)-1)*(size(Data,1)-1);

%model M3
Kriterium(5,1)=sum(sum(sum((Data-M3_12_13).^2./M3_12_13,3)));
Kriterium(5,2)=2*sum(sum(sum(Data.*log(Data./M3_12_13),3)));
StupenVolnosti(5)=(size(Data,2)-1)*(size(Data,3)-1)*size(Data,1);

Kriterium(6,1)=sum(sum(sum((Data-M3_12_23).^2./M3_12_23,3)));
Kriterium(6,2)=2*sum(sum(sum(Data.*log(Data./M3_12_23),3)));
StupenVolnosti(6)=(size(Data,1)-1)*(size(Data,3)-1)*size(Data,2);

Kriterium(7,1)=sum(sum(sum((Data-M3_13_23).^2./M3_13_23,3)));
Kriterium(7,2)=2*sum(sum(sum(Data.*log(Data./M3_13_23),3)));
StupenVolnosti(7)=(size(Data,1)-1)*(size(Data,2)-1)*size(Data,3);

% %model M4
Kriterium(8,1)=sum(sum(sum((Data-M4).^2./M4,3)));
Kriterium(8,2)=2*sum(sum(sum(Data.*log(Data./M4),3)));
StupenVolnosti(8)=(size(Data,1)-1)*(size(Data,2)-1)*(size(Data,3)-1);

P(:,1)=1-chi2cdf(Kriterium(:,1),StupenVolnosti');
P(:,2)=1-chi2cdf(Kriterium(:,2),StupenVolnosti');