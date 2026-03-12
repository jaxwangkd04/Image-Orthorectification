%% %%%%%%%%%%%%%%%%%%%%%%
%% Created by Jax @ 20250708
%% 
%% %%%%%%%%%%%%%%%%%%%%%%
function [RectifiedImSparse] = jx_0_perspIm2Down_sparse(sourceImg, camparam, flyPos, realImExpReso )

ptCornerArr = zeros(4,2);
ptCornerArr(1,:) = [1,1];
ptCornerArr(2,:) = [camparam(1),1];
ptCornerArr(3,:) = [1,camparam(2)];
ptCornerArr(4,:) = [camparam(1),camparam(2)];

coordCornerGrnd = jx_perspImPt2Down(camparam, flyPos, ptCornerArr );

CornerGrnd_ResoX = coordCornerGrnd(1,:) ./ realImExpReso;
CornerGrnd_ResoZ = coordCornerGrnd(3,:) ./ realImExpReso;

minCol = min(CornerGrnd_ResoZ); 
minRow = min(CornerGrnd_ResoX); 
maxCol = max(CornerGrnd_ResoZ);
maxRow = max(CornerGrnd_ResoX); 
TransWid = int32(maxCol-minCol+1);
TransHei = int32(maxRow-minRow+1);


imgptsArr = zeros(camparam(1)*camparam(2),2);
imgptsArrNum = int32(1);
for ihei =1:1:camparam(2)
    for iwid =1:1:camparam(1)
        imgptsArr(imgptsArrNum,1) = iwid;
        imgptsArr(imgptsArrNum,2) = ihei;
        imgptsArrNum = imgptsArrNum + 1;
    end
end

coordImgsGrnd = jx_perspImPt2Down(camparam, flyPos, imgptsArr );
coordIm_ResoX = coordImgsGrnd(1,:) ./ realImExpReso;
coordIm_ResoZ = coordImgsGrnd(3,:) ./ realImExpReso;
coordIm_ResoX = int32( coordIm_ResoX - minRow + 1);
coordIm_ResoX = TransHei - coordIm_ResoX + 1;
coordIm_ResoZ = int32( coordIm_ResoZ - minCol + 1) ;
transedImSparse = zeros(TransHei,TransWid);
imgptsArrNum = int32(1);
for ihei =1:1:camparam(2)
    for iwid =1:1:camparam(1)
        transedImSparse( coordIm_ResoX(imgptsArrNum), coordIm_ResoZ(imgptsArrNum)) = sourceImg(ihei,iwid);
        imgptsArrNum = imgptsArrNum + 1;
    end
end
RectifiedImSparse = uint8(transedImSparse);