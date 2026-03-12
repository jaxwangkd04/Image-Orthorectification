%% %%%%%%%%%%%%%%%%%%%%%%
%% Created by Jax @ 20250708
%%
%% %%%%%%%%%%%%%%%%%%%%%%
function RectifiedImShow = jx_rectedImlinSampling(camparam,flyAtt,extramode,sourceImg,ptTransedGrnd_Reso,coord_reso,TransWid,TransHei, rotOrder )

[PerspImHei,PerspImWid,byte] = size(sourceImg);
RectifiedIm = zeros(TransHei,TransWid,byte);
Ground2PerpImPts = jx_ground2perspIm( camparam, flyAtt, ptTransedGrnd_Reso, coord_reso, rotOrder );
Ground2PerpImPts = Ground2PerpImPts';
coordNum= length(Ground2PerpImPts);
%% 第一步先得到采样图像，后面再转成图像坐标系
if extramode == 1
    for kk=1:1:coordNum
        iCol  = int32(Ground2PerpImPts(kk,1));
        iRow  = int32(Ground2PerpImPts(kk,2));
        if (iRow>0) && (iRow<=PerspImHei) && (iCol>0) && (iCol<=PerspImWid)
            [extrPixel] = sourceImg(iRow,iCol,:);
            %             ii=        idivide( kk-1, int32(TransWid),'floor' )   + 1;    % row
            %             jj= int32(     mod( kk-1, int32(TransWid)         ) ) + 1;    % col
            %注意细节，kk是从地面的北-东坐标系按照列(东)方向进行累加的，因此是从左下角往上往右累加的。
            ii=   fix( kk/double(TransWid)) + 1;
            jj= int32( mod(kk,TransWid) )  + 1;
            RectifiedIm(ii,jj,:) = extrPixel;
        end
    end
end

if extramode == 2
    for kk=1:1:coordNum
        fCol  = (Ground2PerpImPts(kk,1));
        fRow  = (Ground2PerpImPts(kk,2));
        if  (fRow>=0) && (fRow<PerspImHei) && (fCol>=0) && (fCol<PerspImWid)
            srcX = fRow;
            srcY = fCol;
            if(srcX < 1)
                srcX = 1;
            end
            if(srcX >= PerspImWid)
                srcX = PerspImWid - 1;
            end
            if(srcY < 1)
                srcY = 1;
            end
            if(srcY >= PerspImHei)
                srcY = PerspImHei - 1;
            end

            srcX_i = fix(srcX);
            srcX_f = srcX - srcX_i;
            srcY_i = fix(srcY);
            srcY_f = srcY - srcY_i;
            extrPixel = (1 - srcX_f) * (1 - srcY_f) * sourceImg((srcX_i),(srcY_i),:) + ...
                (1 - srcX_f) * srcY_f * sourceImg((srcX_i),(srcY_i + 1),:) + ...
                srcX_f * (1 - srcY_f) * sourceImg((srcX_i + 1),(srcY_i),:) + ...
                srcX_f * srcY_f * sourceImg((srcX_i + 1),(srcY_i + 1),:);
            ii= int32(kk/TransWid) + 1;
            jj= mod(kk,TransWid);
            RectifiedIm(ii,jj,:) = extrPixel;
        end
    end
end

if(extramode == 3) % 9-point interpolation mode 1
    for kk=1:1:coordNum
        fCol  = (Ground2PerpImPts(kk,1));
        fRow  = (Ground2PerpImPts(kk,2));
        if  (fRow>=0) && (fRow<PerspImHei) && (fCol>=0) && (fCol<PerspImWid)
            srcX = fRow;
            srcY = fCol;
            if(srcX < 1)
                srcX = 1;
            end
            if(srcX >= PerspImWid)
                srcX = PerspImWid - 1;
            end
            if(srcY < 1)
                srcY = 1;
            end
            if(srcY >= PerspImHei)
                srcY = PerspImHei - 1;
            end
            srcX_i = fix(srcX);
            srcX_f = srcX - srcX_i;
            srcY_i = fix(srcY);
            srcY_f = srcY - srcY_i;
            if(srcX_f <= 0.5)
                if(srcY_f <= 0.5) %Area 1
                    extrPixel = 0.5625 * sourceImg((srcX_i),(srcY_i),:) + ...
                        0.1875 * sourceImg((srcX_i + 1),(srcY_i),:) + ...
                        0.1875 * sourceImg((srcX_i),(srcY_i + 1),:) + ...
                        0.0625 * sourceImg((srcX_i),(srcY_i),:);
                else %Area 3
                    extrPixel = 0.1875 * sourceImg((srcX_i),(srcY_i),:) + ...
                        0.0625 * sourceImg((srcX_i + 1),(srcY_i),:) + ...
                        0.5625 * sourceImg((srcX_i),(srcY_i + 1),:) + ...
                        0.1875 * sourceImg((srcX_i),(srcY_i),:);
                end
            else
                if(srcY_f <= 0.5) %Area 2
                    extrPixel = 0.1875 * sourceImg((srcX_i),(srcY_i),:) + ...
                        0.5625 * sourceImg((srcX_i + 1),(srcY_i),:) + ...
                        0.0625 * sourceImg((srcX_i),(srcY_i + 1),:) + ...
                        0.1875 * sourceImg((srcX_i),(srcY_i),:);
                else %Area 4
                    extrPixel = 0.0625 * sourceImg((srcX_i),(srcY_i),:) + ...
                        0.1875 * sourceImg((srcX_i + 1),(srcY_i),:) + ...
                        0.1875 * sourceImg((srcX_i),(srcY_i + 1),:) + ...
                        0.5625 * sourceImg((srcX_i),(srcY_i),:);
                end
            end
            ii= int32(kk/TransWid) + 1;
            jj= mod(kk,TransWid);
            RectifiedIm(ii,jj,:) = extrPixel;
        end
    end
end
%% 第二部，关键的一步，要把大地坐标系视角转成图像视角。
RectifiedImShow = zeros(TransHei,TransWid,byte);
for it =1:1:TransHei
    for jt =1:1:TransWid
        RectifiedImShow(it,jt) =  RectifiedIm(TransHei-it+1,jt);
    end
end

RectifiedImShow = uint8( RectifiedImShow);