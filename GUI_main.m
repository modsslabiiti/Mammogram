function varargout = GUI_main(varargin)
% GUI_MAIN M-file for GUI_main.fig
%      GUI_MAIN, by itself, creates a new GUI_MAIN or raises the existing
%      singleton*.
%
%      H = GUI_MAIN returns the handle to a new GUI_MAIN or the handle to
%      the existing singleton*.
%
%      GUI_MAIN('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in GUI_MAIN.M with the given input arguments.
%
%      GUI_MAIN('Property','Value',...) creates a new GUI_MAIN or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before GUI_main_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to GUI_main_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help GUI_main

% Last Modified by GUIDE v2.5 04-Nov-2017 17:29:33

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @GUI_main_OpeningFcn, ...
                   'gui_OutputFcn',  @GUI_main_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
%  global Leg;
%  Leg=[];
% End initialization code - DO NOT EDIT


% --- Executes just before GUI_main is made visible.
function GUI_main_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to GUI_main (see VARARGIN)

% Choose default command line output for GUI_main
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes GUI_main wait for user response (see UIRESUME)
% uiwait(handles.figure1);
addpath('Feature');
addpath('featureSelection-master');
addpath('IRMA_PATCH_database')

% --- Outputs from this function are returned to the command line.
function varargout = GUI_main_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on selection change in pop_Classification_type.
function pop_Classification_type_Callback(hObject, eventdata, handles)
% hObject    handle to pop_Classification_type (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = get(hObject,'String') returns pop_Classification_type contents as cell array
%        contents{get(hObject,'Value')} returns selected item from pop_Classification_type


% --- Executes during object creation, after setting all properties.
function pop_Classification_type_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pop_Classification_type (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
 set(hObject,'String',[{'Normal-Abnormal'},{'Benign-Malignant'},{'Density'}]);



% --- Executes on selection change in pop_Fold.
function pop_Fold_Callback(hObject, eventdata, handles)
% hObject    handle to pop_Fold (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = get(hObject,'String') returns pop_Fold contents as cell array
%        contents{get(hObject,'Value')} returns selected item from pop_Fold


% --- Executes during object creation, after setting all properties.
function pop_Fold_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pop_Fold (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
 set(hObject,'String',[{'2'},{'3'},{'4'},{'5'},{'6'}]);

% --- Executes on selection change in pop_classifier.
function pop_classifier_Callback(hObject, eventdata, handles)
% hObject    handle to pop_classifier (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = get(hObject,'String') returns pop_classifier contents as cell array
%        contents{get(hObject,'Value')} returns selected item from pop_classifier


% --- Executes during object creation, after setting all properties.
function pop_classifier_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pop_classifier (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
set(hObject,'String',[{'Linear_SVM'},{'RBF_SVM'},{'MLP_SVM'},{'Poly_SVM'},{'KNN'},{'Naive'}]);


% --- Executes on button press in push_classify.
function push_classify_Callback(hObject, eventdata, handles)
% hObject    handle to push_classify (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
  
global Leg;
addpath(cd,'\featureSelection-master')
dv = get(handles.pop_database,'Value');
ds = get(handles.pop_database,'String');
fv = get(handles.pop_Features,'Value');
fs = get(handles.pop_Features,'String');
database = ds{dv};
feature12 = fs{fv}
foldertrain = strcat(cd,'\database\',database,'\',feature12);
load(strcat(foldertrain,'\','train'))

ctv = get(handles.pop_Classification_type,'Value');
cts = get(handles.pop_Classification_type,'String');
classification_type = cts{ctv};
fov = get(handles.pop_Fold,'Value');
fos = get(handles.pop_Fold,'String');
fold = fos{fov};

bv = get(handles.pop_BIRAIDS,'Value');
bs = get(handles.pop_BIRAIDS,'String');
class_irma1 = [{'d1'},{'e1'},{'f1'},{'g1'}];
class_irma2 = [{'d2'},{'e2'},{'f2'},{'g2'}];
class_irma5 = [{'d5'},{'e5'},{'f5'},{'g5'}];

class_ira_string = bs{bv};
class_ira=bv;
lin = [{'-b'},{':g'},{'--r'},{'-.k'},{':<c'},{'-m'},{'-k'}];

switch classification_type
   case 'Benign-Malignant'  
       if ~strcmp(class_ira_string,'com')
  Feature_two1 = [               
                 Feature(find(strncmp(Patch_class,class_irma2{1,class_ira},2)),:);...
                 Feature(find(strncmp(Patch_class,class_irma5{1,class_ira},2)),:);
                 ];
 Class_two1 = [         
                 Patch_class(find(strncmp(Patch_class,class_irma2{1,class_ira},2)),:);...
                 Patch_class(find(strncmp(Patch_class,class_irma5{1,class_ira},2)),:);...
                 ];
 Class_two = [2*(double(strncmp(Class_two1,class_irma2{1,class_ira},2))+.5)];
foldertrain = strcat(foldertrain,'\',classification_type,'\',class_ira_string,'\',fold);
       else
           Feature_two1 =[];
           Class_two = [];
    
           for class_ira = [1 2 3 length(class_irma1)] 
             Feature_two1 = [     Feature_two1;           
                 Feature(find(strncmp(Patch_class,class_irma2{1,class_ira},2)),:);...
                 Feature(find(strncmp(Patch_class,class_irma5{1,class_ira},2)),:);
                 ];
 Class_two1 = [         
                 Patch_class(find(strncmp(Patch_class,class_irma2{1,class_ira},2)),:);...
                 Patch_class(find(strncmp(Patch_class,class_irma5{1,class_ira},2)),:);...
                 ];
 Class_two = [Class_two;2*(double(strncmp(Class_two1,class_irma2{1,class_ira},2))+.5)];
           end
foldertrain = strcat(foldertrain,'\',classification_type,'\',class_ira_string,'\',fold);
           end
         
    
    case 'Normal-Abnormal'
           if ~strcmp(class_ira_string,'com')
           Feature_two1 = [ Feature(find(strncmp(Patch_class,class_irma1{1,class_ira},2)),:);...
                 Feature(find(strncmp(Patch_class,class_irma2{1,class_ira},2)),:);...
                 Feature(find(strncmp(Patch_class,class_irma5{1,class_ira},2)),:);
                 ];
            Class_two1 = [Patch_class(find(strncmp(Patch_class,class_irma1{1,class_ira},2)),:);...
                 Patch_class(find(strncmp(Patch_class,class_irma2{1,class_ira},2)),:);...
                 Patch_class(find(strncmp(Patch_class,class_irma5{1,class_ira},2)),:);...
                 ];
          Class_two = [2*(double(strncmp(Class_two1,class_irma1{1,class_ira},2)))-1]     
         foldertrain = strcat(foldertrain,'\',classification_type,'\',class_ira_string,'\',fold);
         else
          Feature_two1 =[];
           Class_two = [];
           
           for class_ira = [1 2 3 length(class_irma1)] 
             Feature_two1 = [     Feature_two1;    
                 Feature(find(strncmp(Patch_class,class_irma1{1,class_ira},2)),:);...
                 Feature(find(strncmp(Patch_class,class_irma2{1,class_ira},2)),:);...
                 Feature(find(strncmp(Patch_class,class_irma5{1,class_ira},2)),:);
                 ];
             Class_two1 = [  
                 Patch_class(find(strncmp(Patch_class,class_irma1{1,class_ira},2)),:);...
                 Patch_class(find(strncmp(Patch_class,class_irma2{1,class_ira},2)),:);...
                 Patch_class(find(strncmp(Patch_class,class_irma5{1,class_ira},2)),:);...
                 ];
            Class_two = [Class_two; (double(strncmp(Class_two1,class_irma1{1,class_ira},2))*2)-1];
           end
            foldertrain = strcat(foldertrain,'\',classification_type,'\',class_ira_string,'\',fold);
           end
    
    case 'Density' 
        class_irma1 = [{'d'},{'e'},{'g'},{'f'}];
         
  Feature_two1 = [
                 Feature(find(strncmp(Patch_class,class_irma1{1,1},1)),:);...
                  Feature(find(strncmp(Patch_class,class_irma1{1,2},1)),:);...
                  Feature(find(strncmp(Patch_class,class_irma1{1,3},1)),:);...
                 Feature(find(strncmp(Patch_class,class_irma1{1,4},1)),:);...

                 ];
 Class_two = [
                 Patch_class(find(strncmp(Patch_class,class_irma1{1,1},1)),:);...
                  Patch_class(find(strncmp(Patch_class,class_irma1{1,2},1)),:);...
                  Patch_class(find(strncmp(Patch_class,class_irma1{1,3},1)),:);...
                 Patch_class(find(strncmp(Patch_class,class_irma1{1,4},1)),:);...
                ];
         Class_two = cell2mat(Class_two);
         Class_two=int8(Class_two(:,1));
          foldertrain = strcat(foldertrain,'\',classification_type,'\',fold);
end


rangs = get(handles.pop_range,'String')
rangv = get(handles.pop_range,'Value')
ranget = rangs{rangv}
size(Feature_two1,2)
if strcmp(ranget,'all')
   lt= size(Feature_two1,2); 
else
    if size(Feature_two1,2)>str2num(ranget)
     lt= str2num(ranget);
        else
     lt= size(Feature_two1,2);
    end
end

% [Training, Group,Sample,TestClass] =
% kfold_part(Class_two,Feature_two1,str2num(fold));

fsv = get(handles.pop_Featureselection,'Value');
fss = get(handles.pop_Featureselection,'String');
Feature_selc = fss{fsv};
dim = 'No';
clas = get(handles.pop_classifier,'String');
clav = get(handles.pop_classifier,'Value');
cla1 = clas{clav}; 
foldertrain = strcat(foldertrain,'\',Feature_selc,'\',cla1,'\',dim,'\',num2str(ranget))
T12=[];
 
  [train12,test] = kfold_part_classes(Class_two,str2num(fold));
    output =classification_kfold_sigma(Feature_selc,test,train12,Class_two,Feature_two1,lt,dim,cla1);
   T1 = output{1}.totalperfromance;
    set(handles.axes_Graph,'HandleVisibility','on')
    set(handles.axes_ROC,'HandleVisibility','off')
    cla(handles.axes_Graph,'reset')
   hold on
   featurdim = 1:5:lt;
   plot(featurdim,T1(:,3),lin{1,class_ira},'LineWidth',3)
   box on
%    set(handles.axes_Graph,'XLabel','Selected number of feature');
%    set(handles.axes_Graph,'YLabel','Accuracy');

   title(strcat(database))
   Leg = [class_ira_string]
   legend(Leg)
   set(handles.axes_Graph,'HandleVisibility','off')
   mkdir(foldertrain)
   save(strcat(foldertrain,'\perfomance'),'T1','output');   
   cnames = {'Feature Dimension','Sensitivity','Specificity','Accuracy'}; 
   columneditable =  [false false true true]; 
   set(handles.uitable_result,'ColumnName',cnames,'RowName',class_ira_string,'Data',[output{1}.ind output{1}.Finalperf(1:3),],'ColumnEditable', columneditable)

% --- Executes on button press in Push_Result.
function Push_Result_Callback(hObject, eventdata, handles)
clc
s1 =[];
FAR =[];
GAR =[];

% hObject    handle to Push_Result (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
dv = get(handles.pop_database,'Value');
ds = get(handles.pop_database,'String');
fv = get(handles.pop_Features,'Value');
fs = get(handles.pop_Features,'String');
database = ds{dv};
feature12 = fs{fv}
foldertrain = strcat(cd,'\database\',database,'\',feature12);
load(strcat(foldertrain,'\','train'))

ctv = get(handles.pop_Classification_type,'Value');
cts = get(handles.pop_Classification_type,'String');
classification_type = cts{ctv};
fov = get(handles.pop_Fold,'Value');
fos = get(handles.pop_Fold,'String');
fold = fos{fov};

bv = get(handles.pop_BIRAIDS,'Value');
bs = get(handles.pop_BIRAIDS,'String');

class_irma = [{'d'},{'e'},{'f'},{'g'},{'com'}];
class_irma1 = [{'d1'},{'e1'},{'f1'},{'g1'}];
class_irma2 = [{'d2'},{'e2'},{'f2'},{'g2'}];
class_irma5 = [{'d5'},{'e5'},{'f5'},{'g5'}];
S = [];
class_irma12 =[];
l=0;
Leg={};
lin = [{'-b'},{':g'},{'--r'},{'-.k'},{':<c'},{'-m'},{'-k'}];
for class_ira=1:5
    foldertrain1 ='';
switch classification_type
      case 'Benign-Malignant'  
 foldertrain1 = strcat(foldertrain,'\',classification_type,'\',class_irma{1,class_ira},'\',fold);
    if (database == 'MIAS')
 lin = [{'-b'},{'--r'},{'-.k'},{':<c'},{'-m'},{'-k'}];
    end
    case 'Normal-Abnormal'
     foldertrain1 = strcat(foldertrain,'\',classification_type,'\',class_irma{1,class_ira},'\',fold);
      
    case 'Density' 
      foldertrain1 = strcat(foldertrain,'\',classification_type,'\',fold);
end
fsv = get(handles.pop_Featureselection,'Value');
fss = get(handles.pop_Featureselection,'String');
Feature_selc = fss{fsv};
foldertrain1 = strcat(foldertrain1,'\',Feature_selc);
rangs = get(handles.pop_range,'String')
rangv = get(handles.pop_range,'Value')
ranget = rangs{rangv}
size(Feature,2)
      if size(Feature,2)>str2num(ranget)
      lt= str2num(ranget)
         else
      lt= size(Feature,2)
      end
      dim = 'No';
clas = get(handles.pop_classifier,'String');
clav = get(handles.pop_classifier,'Value');
cla2 = clas{clav}; 

foldertrain12=strcat(foldertrain1,'\',cla2,'\',dim,'\',num2str(ranget))
cnames = {'Feature Dimension','Sensitivity','Specificity','Accuracy','Sensitivity','Specificity','AUC','EER','Threshold'};
columneditable =  [true true true true]; 
if exist(foldertrain12,'dir')==7 
    l=l+1;
 
    strcat(foldertrain1,'\',cla2,'\',dim,'\',num2str(ranget),'\perfomance')
    load(strcat(foldertrain1,'\',cla2,'\',dim,'\',num2str(ranget),'\perfomance'));  
    filename=strcat(foldertrain1,'\',cla2,'\',dim,'\',num2str(ranget),'\ROC');
  
    load(filename);
ROC
    output{1}.totalperfromance;
    perf_class{l,1}= output;
    S = [S; output{1}.ind, output{1}.Finalperf(1:3),ROC.Specificity, ROC.Senstivity,ROC.AUC,ROC.EER,ROC.Threshold]
    s1 = [s1; output{1}.totalperfromance(:,3)'];
    FAR = [FAR;ROC.FAR];
    GAR = [GAR;ROC.GAR];

    class_irma12{l} =  class_irma{1,class_ira};
    set(handles.uitable_result,'ColumnName',cnames,'RowName',class_irma12,'Data',S,'ColumnEditable', columneditable)

    set(handles.axes_Graph,'HandleVisibility','on') 
    set(handles.axes_ROC,'HandleVisibility','off')
    cla(handles.axes_Graph,'reset')
    cla(handles.axes_ROC,'reset')
    hold on
    featurdim = 1:5:lt;
    plot(featurdim,output{1}.totalperfromance(:,3),lin{1,class_ira},'LineWidth',3)
    box on 
    Leg = [Leg;class_irma{1,class_ira}]
end

end
    title(strcat(database))
    legend(Leg)
    xlabel(handles.axes_Graph,'Selected number of feature');
    ylabel(handles.axes_Graph,'Accuracy');
S
% L={cnames;S(:,1:4)};

    if strcmp(database,'MIAS')
         xlswrite(strcat('temp.xls'),{database},strcat(feature12),'A1')
         switch classification_type
    case 'Normal-Abnormal'
        xlswrite(strcat('temp.xls'),{classification_type},strcat(feature12),'A2')
       xlswrite(strcat('temp.xls'),cnames,strcat(feature12),'A3')
      xlswrite(strcat('temp.xls'),S,strcat(feature12),'A4')
      case 'Benign-Malignant' 
        
          xlswrite(strcat('temp.xls'),{classification_type},strcat(feature12),'J2')
          xlswrite(strcat('temp.xls'),cnames,strcat(feature12),'J3')
       xlswrite(strcat('temp.xls'),S,strcat(feature12),'J4')
      case 'Density' 
           xlswrite(strcat('temp.xls'),{classification_type},strcat(feature12),'S2')
      xlswrite(strcat('temp.xls'),cname,strcat(feature12),'S3')
      xlswrite(strcat('temp.xls'),S(:,:),strcat(feature12),'S4')
         end
    elseif strcmp(database,'DDSM')
         xlswrite(strcat('temp.xls'),{database},strcat(feature12),'A16')
         switch classification_type
       case 'Normal-Abnormal'
        xlswrite(strcat('temp.xls'),{classification_type},strcat(feature12),'A17')
       xlswrite(strcat('temp.xls'),cnames,strcat(feature12),'A18')
      xlswrite(strcat('temp.xls'),S,strcat(feature12),'A19')
      case 'Benign-Malignant' 
        
          xlswrite(strcat('temp.xls'),{classification_type},strcat(feature12),'J17')
          xlswrite(strcat('temp.xls'),cnames,strcat(feature12),'J18')
       xlswrite(strcat('temp.xls'),S,strcat(feature12),'J19')
      case 'Density' 
           xlswrite(strcat('temp.xls'),{classification_type},strcat(feature12),'S17')
      xlswrite(strcat('temp.xls'),cname,strcat(feature12),'S18')
      xlswrite(strcat('temp.xls'),S(:,:),strcat(feature12),'S19')
         end      
  end


size(s1)
foldertrain12=strcat(foldertrain,'\',classification_type,'\',fold,'\',Feature_selc,'\',cla2,'\',dim,'\',num2str(ranget))
 set(handles.axes_Graph,'HandleVisibility','off') 
set(handles.axes_ROC,'HandleVisibility','off')


h=figure
set(gca,'fontsize',18)
hold on
for i= 1:size(s1,1)
  featurdim = 1:5:lt;
  hold on
   plot(featurdim,s1(i,:),lin{1,i},'LineWidth',3)
   box on 
   grid on
title(strcat(database, classification_type, feature12))
 
xlabel(gca,'Selected number of feature');
ylabel(gca,'Accuracy');

end
legend(Leg)
strcat(foldertrain12,'\plot','.jpg')
mkdir(foldertrain12)
saveas(h,strcat(foldertrain12,'\plot','.jpg'))
saveas(h,strcat(foldertrain12,'\plot''.fig'))
saveas(h,strcat(foldertrain12,'\plot','.eps'),'psc2')
close(h)

set(handles.axes_Graph,'HandleVisibility','off') 
set(handles.axes_ROC,'HandleVisibility','on')
set(gca,'FontName','Times New Roman' ,'fontsize',18)
title(strcat(database,' ', classification_type,' ',feature12))
hold on
for i= 1:size(FAR,1)
% T1=perf_class{i,1}{1,1}.totalperfromance;
% [Sc,ind]=max(T1(5:end,3)')
% maxScores = (perf_class{i,1}{1,ind}.Score)
% testcalss_max = (perf_class{i,1}{1,ind}.testclass);
% [FAR,FRR,GAR1,TRR]=perfcurve(maxScores',testcalss_max);
hold on
plot(FAR(i,:),GAR(i,:),lin{1,i},'LineWidth',3)
end
  ylabel('Sensitivity')
  xlabel('1-Specificity')
 title(strcat(database,' ', classification_type,' ',feature12));
 box on 
   grid on
legend(Leg)
set(handles.axes_ROC,'HandleVisibility','off')


h = figure();
set(gca,'FontName','Times New Roman' ,'fontsize',18)
title(strcat(database,' ', classification_type,' ',feature12))
hold on
for i= 1:size(FAR,1)
% T1=perf_class{i,1}{1,1}.totalperfromance;
% [Sc,ind]=max(T1(5:end,3)')
% maxScores = (perf_class{i,1}{1,ind}.Score)
% testcalss_max = (perf_class{i,1}{1,ind}.testclass);
% [FAR,FRR,GAR1,TRR]=perfcurve(maxScores',testcalss_max);
hold on
plot(FAR(i,:),GAR(i,:),lin{1,i},'LineWidth',3)
end
  ylabel('Sensitivity')
  xlabel('1-Specificity')
 title(strcat(database,{' '}, classification_type,{' '},feature12));
 box on 
   grid on
legend(Leg)
strcat(foldertrain12,'\Roc','.jpg')
mkdir(foldertrain12)
saveas(h,strcat(foldertrain12,'\Roc','.jpg'))
saveas(h,strcat(foldertrain12,'\Roc','.fig'))
saveas(h,strcat(foldertrain12,'\Roc','.eps'),'psc2')
close(h)


% --- Executes on selection change in pop_Featureselection.
function pop_Featureselection_Callback(hObject, eventdata, handles)
% hObject    handle to pop_Featureselection (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = get(hObject,'String') returns pop_Featureselection contents as cell array
%        contents{get(hObject,'Value')} returns selected item from pop_Featureselection


% --- Executes during object creation, after setting all properties.
function pop_Featureselection_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pop_Featureselection (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
set(hObject,'String',[{'DP'},{'entropy'}]);



function edit_featurerange_Callback(hObject, eventdata, handles)
% hObject    handle to edit_featurerange (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_featurerange as text
%        str2double(get(hObject,'String')) returns contents of edit_featurerange as a double


% --- Executes during object creation, after setting all properties.
function edit_featurerange_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_featurerange (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in pop_BIRAIDS.
function pop_BIRAIDS_Callback(hObject, eventdata, handles)
% hObject    handle to pop_BIRAIDS (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = get(hObject,'String') returns pop_BIRAIDS contents as cell array
%        contents{get(hObject,'Value')} returns selected item from pop_BIRAIDS


% --- Executes during object creation, after setting all properties.
function pop_BIRAIDS_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pop_BIRAIDS (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
set(hObject,'String',[{'d'},{'e'},{'f'},{'g'},{'com'}]);



% --- Executes on selection change in pop_database.
function pop_database_Callback(hObject, eventdata, handles)
% hObject    handle to pop_database (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = get(hObject,'String') returns pop_database contents as cell array
%        contents{get(hObject,'Value')} returns selected item from pop_database


% --- Executes during object creation, after setting all properties.
function pop_database_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pop_database (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
set(hObject,'String',[{'DDSM'},{'MIAS'}]);



% --- Executes on selection change in pop_Features.
function pop_Features_Callback(hObject, eventdata, handles)
% hObject    handle to pop_Features (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = get(hObject,'String') returns pop_Features contents as cell array
%        contents{get(hObject,'Value')} returns selected item from pop_Features


% --- Executes during object creation, after setting all properties.
function pop_Features_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pop_Features (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
set(hObject,'String',[{'DCT_feature'},{'HOT'},{'HOG'},{'wavelet_GLCM'},{'Zernike'},{'LBP'},{'LCP'},{'LTP'},{'LDP'},{'LPQ'},{'MLPQ'},{'Multiple_LPQ'},]);


% --- Executes on button press in push_feature.
function push_feature_Callback(hObject, eventdata, handles)
addpath(strcat(cd,'\Feature'))
% hObject    handle to push_feature (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
dv = get(handles.pop_database,'Value');
ds = get(handles.pop_database,'String');
fv = get(handles.pop_Features,'Value');
fs = get(handles.pop_Features,'String');
database = ds{dv};
feature12 = fs{fv};
imagesFolder = selectimagefolder(database);
[Feature Patch_class file_name] = folderSubFolder_IRMA(imagesFolder,feature12);
foldertrain = strcat(cd,'\database\',database,'\',feature12)
mkdir(foldertrain)
save(strcat(foldertrain,'\','train'),'Feature', 'Patch_class','file_name');

% --- Executes on button press in push_selectimage.
function push_selectimage_Callback(hObject, eventdata, handles)
% hObject    handle to push_selectimage (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)



function edit2_Callback(hObject, eventdata, handles)
% hObject    handle to edit2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit2 as text
%        str2double(get(hObject,'String')) returns contents of edit2 as a double


% --- Executes during object creation, after setting all properties.
function edit2_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in push_Output.
function push_Output_Callback(hObject, eventdata, handles)
% hObject    handle to push_Output (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)



function edit3_Callback(hObject, eventdata, handles)
% hObject    handle to edit3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit3 as text
%        str2double(get(hObject,'String')) returns contents of edit3 as a double


% --- Executes during object creation, after setting all properties.
function edit3_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in push_benign.
function push_benign_Callback(hObject, eventdata, handles)
% hObject    handle to push_benign (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)



function edit4_Callback(hObject, eventdata, handles)
% hObject    handle to edit4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit4 as text
%        str2double(get(hObject,'String')) returns contents of edit4 as a double


% --- Executes during object creation, after setting all properties.
function edit4_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in push_density.
function push_density_Callback(hObject, eventdata, handles)
% hObject    handle to push_density (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)



function edit5_Callback(hObject, eventdata, handles)
% hObject    handle to edit5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit5 as text
%        str2double(get(hObject,'String')) returns contents of edit5 as a double


% --- Executes during object creation, after setting all properties.
function edit5_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in pop_range.
function pop_range_Callback(hObject, eventdata, handles)
% hObject    handle to pop_range (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = get(hObject,'String') returns pop_range contents as cell array
%        contents{get(hObject,'Value')} returns selected item from pop_range


% --- Executes during object creation, after setting all properties.
function pop_range_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pop_range (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
set(hObject,'String',[{'100'},{'500'},{'1000'},{'1500'},{'2000'},{'4000'},{'all'}]);


% --- Executes on button press in push_SavePlot.
function push_SavePlot_Callback(hObject, eventdata, handles)
% hObject    handle to push_SavePlot (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
[filename, pathname] = uiputfile({'*.fig','Figures (*.fig)';...
 '*.eps','MAT-files (*.eps)';...
 '*.jpg','JPEG (*.jpg)';...
  },'Save Image','Graph');
set(handles.axes_Graph,'HandleVisibility','on')
newfig1 = figure; 
copyobj(handles.axes_Graph, newfig1);
new = print('-djpeg',newfig1);
saveas(new,strcat(pathname,'\',filename))   
set(handles.axes_Graph,'HandleVisibility','off')


% --------------------------------------------------------------------
function menu_featurefusion_Callback(hObject, eventdata, handles)
% hObject    handle to menu_featurefusion (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on button press in push_ROC.
function push_ROC_Callback(hObject, eventdata, handles)

Leg={};
dv = get(handles.pop_database,'Value');
ds = get(handles.pop_database,'String');
fv = get(handles.pop_Features,'Value');
fs = get(handles.pop_Features,'String');
database = ds{dv};
feature12 = fs{fv}
foldertrain = strcat(cd,'\database\',database,'\',feature12);
load(strcat(foldertrain,'\','train'))

ctv = get(handles.pop_Classification_type,'Value');
cts = get(handles.pop_Classification_type,'String');
classification_type = cts{ctv};
fov = get(handles.pop_Fold,'Value');
fos = get(handles.pop_Fold,'String');
fold = fos{fov};

bv = get(handles.pop_BIRAIDS,'Value');
bs = get(handles.pop_BIRAIDS,'String');
class_irma = [{'d'},{'e'},{'f'},{'g'},{'com'}];
class_ira_string = bs{bv};
class_ira=bv;
Leg = [Leg;class_irma{1,class_ira}]
set(handles.axes_Graph,'HandleVisibility','off')
set(handles.axes_ROC,'HandleVisibility','on')
 
 
switch classification_type
      case 'Benign-Malignant'  
 foldertrain1 = strcat(foldertrain,'\',classification_type,'\',class_irma{1,class_ira},'\',fold);
    
    case 'Normal-Abnormal'
     foldertrain1 = strcat(foldertrain,'\',classification_type,'\',class_irma{1,class_ira},'\',fold);
    case 'Density' 
      foldertrain1 = strcat(foldertrain,'\',classification_type,'\',fold);
end
fsv = get(handles.pop_Featureselection,'Value');
fss = get(handles.pop_Featureselection,'String');
Feature_selc = fss{fsv};
foldertrain1 = strcat(foldertrain1,'\',Feature_selc);
rangs = get(handles.pop_range,'String')
rangv = get(handles.pop_range,'Value')
ranget = rangs{rangv}
size(Feature,2)
      if size(Feature,2)>str2num(ranget)
      lt= str2num(ranget)
         else
      lt= size(Feature,2)
      end
      dim = 'No';
clas = get(handles.pop_classifier,'String');
clav = get(handles.pop_classifier,'Value');
cla2 = clas{clav}; 

foldertrain12=strcat(foldertrain1,'\',cla2,'\',dim,'\',num2str(ranget))
if exist(foldertrain12,'dir')==7 
 strcat(foldertrain1,'\',cla2,'\',dim,'\',num2str(ranget),'\perfomance')
load(strcat(foldertrain1,'\',cla2,'\',dim,'\',num2str(ranget),'\perfomance'));  

ROC=perfcurve(output{1}.maxScores',output{1}.testcalss_max);

filename=strcat(foldertrain1,'\',cla2,'\',dim,'\',num2str(ranget),'\ROC');
save(filename,'ROC');
 
cla(handles.axes_ROC,'reset')
h = handles.axes_ROC;
hold on
plot(ROC.FAR,ROC.GAR)
 box on 
 ylabel('Sensitivity')
  xlabel('1-Specificity')
 title(strcat(database,' ', classification_type,' ',feature12));
 box on 
   grid on
legend(Leg)
set(handles.axes_ROC,'HandleVisibility','off')
 
h=figure
hold on
plot(ROC.FAR,ROC.GAR)
 box on 
  ylabel('Sensitivity')
  xlabel('1-Specificity')
 title(strcat(database,' ', classification_type,' ',feature12));
 box on 
   grid on
legend(Leg)
foldertrain12=strcat(foldertrain1,'\',cla2,'\',dim,'\',num2str(ranget))
saveas(h,strcat(foldertrain12,'\Roc','.jpg'))
saveas(h,strcat(foldertrain12,'\Roc','.fig'))
saveas(h,strcat(foldertrain12,'\Roc','.eps'),'psc2')

close(h)

end

   %    set(handles.axes_Graph,'XLabel','Selected number of feature');
%    set(handles.axes_Graph,'YLabel','Accuracy');
 
 

% hObject    handle to push_ROC (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


