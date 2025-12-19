fnList = {"/Users/koshiba/Desktop/pivlab_tutorial/20241220_212526.avi"};
outDirList = {"/Users/koshiba/Desktop/pivlab_tutorial/frame"};

parfor i = 1:numel(fnList)
    fn     = fnList{i};
    outDir = outDirList{i};
    v   = VideoReader(fn);
    fmt = 'tif';        % 'png' 等に変えれば別形式も可
    if ~exist(outDir,'dir'), mkdir(outDir); end
    
    idx = 0;
    while hasFrame(v)
        idx = idx + 1;
        img = readFrame(v);          % RGB の場合は↓でグレースケール化
        % img = rgb2gray(img);       % カラーPIV用途で不要ならコメント
        fname = fullfile(outDir, sprintf('img_%05d.%s', idx, fmt));
        imwrite(img, fname, 'Compression', 'none');  % 'Compression','lzw' も可
    end
 
end