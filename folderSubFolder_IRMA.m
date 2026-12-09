function [Fv1 class2 testfile] = folderSubFolder_IRMA(imagesFolder,feature12)
% message = sprintf('Please browse to your image folder'); 
% button = questdlg(message, 'Specify Folder', 'OK', 'Cancel', 'OK'); 
% drawnow; % Refresh screen to get rid of dialog box remnants. 
% if strcmpi(button, 'Cancel') 
% %     return; 
% else 
%     
%     if imagesFolder == 0 
%         return; 
%     end 
% endf
% imagesFolder = 'D:\Palpmrint Database\New folder\CASIA\Right'; 
% 
 Files = dir(imagesFolder);

 numberOfFilesToProcess = length(Files); 
%              numberOfFilesToProcess = 18;
global Fv1;
global class2;
global T3;
global testfile;
global testvar;
global Entropy1;
Entropy1 = [];
testvar = [];
testfile = {};
Fv1=[];
class2 = [];
T3 = [];
% if numberOfFilesToProcess <= 0 
%     message = sprintf('I did not find any file in the folder\n%s\nClick OK to Exit.', imagesFolder); 
%     uiwait(msgbox(message));
%     return; 
% end
% roifolder= strcat('D:\Palpmrint Database\ROI_new\CASIA\Right');
% mkdir(roifolder)
% fprintf('\nCurrent Folder = %s',imagesFolder);
% generateroi(imagesFolder,roifolder)
% to find the sub folder
global k1;
k1 = 0;
for k =1:numberOfFilesToProcess;
    baseFileName = Files(k).name
    fullFileName = fullfile(imagesFolder, baseFileName);
    [p, class_breast, e] = fileparts(fullFileName);
    if(strcmp(e,'.jpeg') || strcmp(e,'.jpg') || strcmp(e,'.tif') || strcmp(e,'.png') || strcmp(e,'.bmp'));
    elseif(strcmp(e,''))
         
        chkDirectory(fullFileName,feature12,class_breast);
        
    end
end
end

function chkDirectory(FileName,feature12,class_breast);
[p, patchtype, e] = fileparts(FileName);
if(isdir(FileName)&& ~strcmp(patchtype,'mask'))
 
%     fprintf('\nCurrent Folder = %s',FileName);
    [pathstr, name, ext] = fileparts(FileName);
%     roifolder1= strcat(roifolder,'\',name);
%     mkdir(roifolder1);
    FeatureVectorGeneration(FileName,feature12,class_breast);
    subFolder = [FileName, '\*.*'];
    subFolderFiles = dir(subFolder);    
    for k = 1 : length(subFolderFiles) 
        baseFileName = subFolderFiles(k).name; 
        fullFileName = fullfile(FileName, baseFileName);
        [p, n, e] = fileparts(fullFileName);
        if(strcmp(e,'.jpeg') || strcmp(e,'.jpg') || strcmp(e,'.tif') || strcmp(e,'.png') || strcmp(e,'.bmp'));
        elseif(strcmp(e,''))
           chkDirectory(fullFileName,feature12,class_breast);
        end
    end
end
end

function  FeatureVectorGeneration(imagesFolder,feature12,class_breast);
global Fv1;
global class2;
% global T3;
global testfile
[p, n] = fileparts(imagesFolder);
% Read the directory to get a list of images. 
filePattern = [imagesFolder, '\*.jpg']; 
jpgFiles = dir(filePattern); 
filePattern = [imagesFolder, '\*.jpeg']; 
jpegFiles = dir(filePattern); 
filePattern = [imagesFolder, '\*.tif']; 
tifFiles = dir(filePattern); 
filePattern = [imagesFolder, '\*.png']; 
pngFiles = dir(filePattern); 
filePattern = [imagesFolder, '\*.pgm']; 
pgmFiles = dir(filePattern);
filePattern = [imagesFolder, '\*.bmp']; 
bmpFiles = dir(filePattern); 
imageFiles = [jpgFiles; jpegFiles; tifFiles; pngFiles;pgmFiles; bmpFiles]; 
numberOfImagesToProcess = length(imageFiles);
if numberOfImagesToProcess <= 0 
%     message = sprintf('I did not find any JPG, TIF, PNG, or BMP images in the folder\n%s\nClick OK to Exit.', imagesFolder); 
%     uiwait(msgbox(message)); 
    return; 
end

fprintf('\nInitializing...\n');
strArray = java_array('java.lang.String', numberOfImagesToProcess);

for k = 1 : numberOfImagesToProcess
    File1 = [imagesFolder '\'];
    File = [imageFiles(k).name];
    strArray(k) = java.lang.String(File);
end
[pathstr, foldername, ext] = fileparts(imagesFolder);

for k = 1:numberOfImagesToProcess
    baseFileName = imageFiles(k).name;
    [pathstr1, foldername1, ext] = fileparts(imagesFolder);
        [pathstr2, foldername2, ext] =fileparts(pathstr1);
         [pathstr3, foldername3, ext] =fileparts(pathstr2);
         maskFile = strcat(pathstr3,'\mask\',foldername3,'\',foldername2,'\',foldername1,'\',baseFileName);         
%         class(k,:) = nameseparete(baseFileName)
        fprintf('%s\n',baseFileName);
        fullFileName = fullfile(imagesFolder, baseFileName)
%       fullFileName2 = fullfile(maskFolder, baseFileName);
%       imread(fullFileName)
        I1 = imread(fullFileName);
%         I2 = imread(maskFile);
         I= im2double(I1);
%         Fv3 = featureblock('Zernike',I);
         Fv4 = featureblock(feature12,I);
         s = size(Fv1);
         size(Fv4)
        Fv1(s(1)+1,:) = [Fv4];
        class2{s(1)+1,1} =class_breast;
        testfile = [testfile;fullFileName];
        
%         numberOfImagesProcessed = numberOfImagesProcessed + 1;
         
end
size(Fv1)
%  fprintf('Number of Images Processed: %d\n',numberOfImagesProcessed);
end