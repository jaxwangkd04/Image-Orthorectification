%% %%%%%%%%%%%%%%%%%%%%%%
%% Created by Jax @ 20250708
%% 
%% %%%%%%%%%%%%%%%%%%%%%%
function Ground2PerpImPts = jx_ground2perspIm( camparam, flyAtt, coord, coord_reso, rotOrder )

[ rotMatrix, invrotMatrix ] = jx_rotMatrix(flyAtt, rotOrder);

coord_timsReso = coord.*coord_reso;%% 真是的大地坐标系下1m为单位
widHalf = camparam(1) / 2;
heiHalf = camparam(2) / 2;
focuelength = widHalf / tand( camparam(3)/2 );

[coordNum,~] = size(coord_timsReso(:,1));
Ground2PerpImPts = zeros(coordNum,2);

if strcmp(rotOrder,'YZXYZ') == 1
    groundX = coord_timsReso(:,2); %% row ~ x axis
    groundY = zeros(size(coord_timsReso(:,1)));
    groundZ = coord_timsReso(:,1); %% col ~ z axis
else
    groundZ = 0;
    groundY = 0;
    groundX = 0;
end

if strcmp(rotOrder,'YZXYZ') == 1
    groundVector    = [groundX , groundY, groundZ ];
    groundVector_T   = groundVector';
    cameraPos =  flyAtt(1:3)';
    skyVector = groundVector_T - repmat( cameraPos, [1,size(groundVector_T,2)] ) ;
    impixCamCentCoord    = rotMatrix * skyVector;
    %% x is viewsight axis , y~z axes == (-row) and (+col)
    %% 直接利用小孔成像原理得到像素坐标，已经自带了分辨率信息了
    imgcol = impixCamCentCoord(3,:) ./ impixCamCentCoord(1,:);
    imgrow = impixCamCentCoord(2,:) ./ impixCamCentCoord(1,:);
    imgcolpix = imgcol .* focuelength ;%%./ coord_reso; %这里不需要除以分辨率信息
    imgrowpix = imgrow .* focuelength ;%%./ coord_reso; %这里不需要除以分辨率信息

    imgcolpix2 = imgcolpix + widHalf; %% 重大的BUG啊 不是减去啊
    imgrowpix2 = -imgrowpix + heiHalf;
elseif strcmp(rotOrder,'YZX') == 1
    imgcolpix2 = 0 ;
    imgrowpix2 = 0 ;
    disp('undefined!!!')
end
Ground2PerpImPts = int32([imgcolpix2; imgrowpix2]); 
end