srcDir  = "/Users/koshiba/Dropbox/git_ignored/pivlab_tools/data_shared/251219_piv_bad_data/BR08FR20IN/frame";
dstDir  = "/Users/koshiba/Dropbox/git_ignored/pivlab_tools/data_shared/251219_piv_bad_data/BR08FR20IN/proc_frame";
YL1 = 50; YL2 = 521; XL1 = 560; XL2 = 1451;
if ~exist(dstDir,'dir'), mkdir(dstDir); end

files = dir(fullfile(srcDir,'img_*.tif'));
N = numel(files);
k = 1;
parfor k = 1:N
    im  = im2double(imread(fullfile(srcDir,files(k).name)));
    im = fliplr(im); % can be removed
    im = im(YL1:YL2, XL1:XL2);

    sigma = 30;                 % px
    pLow  = 0.01; pHigh = 0.99;
    
    im  = im2double(im);
    bg   = imgaussfilt(im,sigma);
    ratio= im./(bg+eps);
    
    th   = prctile(ratio(:), [100*pLow 100*pHigh]);
    ratio= min(max(ratio,th(1)),th(2));
    im = (ratio - th(1)) / diff(th);  % 0–1
    
    % % ④ CLAHE
    % im_clahe = adapthisteq(im, ...
    %      'ClipLimit',0.01, ...
    %      'NumTiles',[8 8]);   % or [16 16] for high-res frames
    % 
    % % ⑤ 軽いノイズ抑制（任意）
    % im_final = medfilt2(im_clahe,[3 3]);
    % -----------------------------------------
    imwrite(im, fullfile(dstDir,files(k).name), 'Compression','none');
end
clear; 