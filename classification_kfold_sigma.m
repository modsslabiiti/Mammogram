function output =classification_kfold_sigma(Feature_selc,test,train12,class,Feature,lt,dim,cla)
s = size(train12)

size(Feature);
size(class);
x=[];
l=0;
T1=[];
for i = 1:s(2)
 Group = class(train12{1,i}); 
Training=Feature(train12{1,i},:); 
[ind{i},W{i}] = featureselection(Feature_selc,Feature,class);%Training,Group);%
end
for featurdim = 1:5:lt
l=l+1;
for i = 1:s(2) 
Sample=Feature(test{1,i},ind{i}(1:featurdim));
Training=Feature(train12{1,i},ind{i}(1:featurdim));          

  TestClass = class(test{1,i});
 Group = class(train12{1,i});  
 
switch dim
    
    case 'No'
         newtrainingset =  Training;
         newsample = Sample;
    
    case 'PCA'
         [eigvector, eigvalue] = princomp(Training);
         newtrainingset =  Training*eigvector;
         newsample = Sample*eigvector;
    
    case 'LDA'
        [eigvector, eigvalue]= LDA(Training',Group);
         newtrainingset =  Training*eigvector(1:500,:);
         newsample = Sample*eigvector(1:500,:);
    
    case 'KDA'
        options.Kernel = 0;
        options.Regu = 0; 
        options.KernelType ='Chi';
        options.t = 1;
        options.d = 1; 
        options.ReducedDim =100;
        [eigvector, eigvalue] = KDA(options,Group,Training);
        Ktrain = constructKernel(Training,Training,options);
        Ktest = constructKernel(Training,Sample,options);
        newtrainingset =  Ktrain'*eigvector;
        newsample = Ktest'*eigvector;
    
    case 'KPCA'
        options.Kernel = 0;
        options.Regu = 0; 
        options.KernelType ='Polynomial';
        options.t = 1;
        options.d = 3; 
        options.ReducedDim =20;
        [eigvector, eigvalue] = KPCA(Training,options);
        Ktrain = constructKernel(Training,Training,options);
        Ktest = constructKernel(Training,Sample,options);
        newtrainingset =  Ktrain'*eigvector;
        newsample = Ktest'*eigvector;
end

switch cla
    case 'Linear_SVM'
        SVMStruct = svmtrain(newtrainingset ,Group,'Kernel_Function','linear','Method','LS');
        c=svmclassify(SVMStruct,newsample);
        case 'Poly_SVM'
        SVMStruct = svmtrain(newtrainingset ,Group,'Kernel_Function','Polynomial','Polyorder',1,'Method','LS');
        c=svmclassify(SVMStruct,newsample);
    case 'RBF_SVM'
        SVMStruct = svmtrain(newtrainingset ,Group,'Kernel_Function','rbf', 'RBF_Sigma',5,'Method','LS');
        c=svmclassify(SVMStruct,newsample);
    case 'MLP_SVM'
        SVMStruct = svmtrain(newtrainingset ,Group,'Kernel_Function','mlp', 'Mlp_Params',[.1 -.1],'Method','LS');
        c=svmclassify(SVMStruct,newsample);
    case 'KNN'
        c = knnclassify(newsample,newtrainingset, Group,1);
end
   SampleScaleShift = bsxfun(@plus,Sample,SVMStruct.ScaleData.shift);
    Sample = bsxfun(@times,SampleScaleShift,SVMStruct.ScaleData.scaleFactor);
    sv = SVMStruct.SupportVectors;
    alphaHat = SVMStruct.Alpha;
    bias = SVMStruct.Bias;
    kfun = SVMStruct.KernelFunction;
    kfunargs = SVMStruct.KernelFunctionArgs;
    Scores = kfun(sv,Sample,kfunargs{:})'*alphaHat(:) + bias;


% Alpha = abs(SVMStruct.Alpha);
% K = SVMStruct.KernelFunction(SVMStruct.SupportVectors,newsample);
% Scores = sum(repmat(Alpha,1,size(K,2)).*K,1)+SVMStruct.Bias;
testcalss1 = (TestClass==1);

cp = classperf(int8(TestClass==1),int8(c==1));
 
per= sum(c==TestClass)/length(c);
 x = [x;cp.Sensitivity,cp.Specificity,cp.CorrectRate];

end
%  [con_value,cm,ind,per] = confusion(TestClass,c);
Perfromance = [mean(x) var(x)];
T1 = [T1; Perfromance];
output{l}.perfomance = Perfromance;
output{l}.Score = Scores;
output{l}.testclass = testcalss1;
output{l}.resultclass = .5*(c+1);
% output.con_value = con_value;
% output.cm = cm;
% output.ind=ind;
% out.per = per; 
output{l}.cp = cp;
end
output{1}.totalperfromance=T1;
[Sc,ind]= max(T1(:,3)')
maxScores = (output{ind}.Score);
testcalss_max = (output{ind}.testclass);
output{1}.ind = 5*ind;
output{1}.maxScores = maxScores;
output{1}.testcalss_max = testcalss_max;
output{1}.Finalperf = output{ind}.perfomance;



% [FAR,FRR,GAR1,TRR,EER]=perfcurve(maxScores',testcalss_max);
% output{1}.EER = EER;
% output{1}.FAR = FAR;
% output{1}.FRR = FRR;
% output{1}.GAR = GAR1;
% output{1}.TRR = TRR;

