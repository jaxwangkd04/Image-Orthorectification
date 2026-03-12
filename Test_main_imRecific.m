clc
clear all
close all

flytemp   = importdata("1.txt");
sourceImg = imread('1.bmp');
camparam  = [640,512,25,20];

flyPos(1) = flytemp(1);  
flyPos(2) = flytemp(2);  
flyPos(3) = flytemp(3);  
flyPos(4) = flytemp(6);  
flyPos(5) = flytemp(4);  
flyPos(6) = flytemp(5); 

ExpReso =  flyPos(2) *  tand( camparam(3)/2 ) / ( camparam(1)/2 );
extramode  = 1;
%% 1
[RectifiedImg] = jx_0_perspIm2Down_sparse(sourceImg, camparam, flyPos, ExpReso );
figtitles = sprintf("Sparse image rectification %.2f(m/pixel)",ExpReso);
figure(1001),imshow(RectifiedImg),title(figtitles);
figwrites = sprintf("./Sparse image rectification %.2f.bmp",ExpReso);
imwrite(RectifiedImg,figwrites);
