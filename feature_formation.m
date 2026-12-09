function [Feature_two1 Class_two foldertrain] = feature_formation(classification_type,Feature,Patch_class,class_ira_string,...
                                                                  class_ira,foldertrain)

class_irma1 = [{'d1'},{'e1'},{'f1'},{'g1'}];
class_irma2 = [{'d2'},{'e2'},{'f2'},{'g2'}];
class_irma5 = [{'d5'},{'e5'},{'f5'},{'g5'}];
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
foldertrain = strcat(foldertrain,'\',classification_type,'\',class_ira_string);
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
foldertrain = strcat(foldertrain,'\',classification_type,'\',class_ira_string);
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
         foldertrain = strcat(foldertrain,'\',classification_type,'\',class_ira_string);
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
            foldertrain = strcat(foldertrain,'\',classification_type,'\',class_ira_string);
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
          foldertrain = strcat(foldertrain,'\',classification_type);
end