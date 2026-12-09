/*
 * MATLAB Compiler: 4.8 (R2008a)
 * Date: Tue Nov 07 19:21:42 2017
 * Arguments: "-B" "macro_default" "-o" "test" "-W" "WinMain:test" "-d"
 * "D:\RA_DOCUMENT\MATLAB_Code\test\src" "-T" "link:exe" "-v" "-N" "-p" "nnet"
 * "-p" "optim" "-p" "stats" "-p" "images"
 * "D:\RA_DOCUMENT\MATLAB_Code\GUI_main.m" "-a"
 * "D:\RA_DOCUMENT\MATLAB_Code\classification_kfold_sigma.asv" "-a"
 * "D:\RA_DOCUMENT\MATLAB_Code\classification_kfold_sigma.m" "-a"
 * "D:\RA_DOCUMENT\MATLAB_Code\distri.m" "-a"
 * "D:\RA_DOCUMENT\MATLAB_Code\EERtest.m" "-a"
 * "D:\RA_DOCUMENT\MATLAB_Code\featureblock.m" "-a"
 * "D:\RA_DOCUMENT\MATLAB_Code\featureselection.m" "-a"
 * "D:\RA_DOCUMENT\MATLAB_Code\folderSubFolder_IRMA.m" "-a"
 * "D:\RA_DOCUMENT\MATLAB_Code\GUI_main.fig" "-a"
 * "D:\RA_DOCUMENT\MATLAB_Code\GUI_main.m" "-a"
 * "D:\RA_DOCUMENT\MATLAB_Code\kfold_part.m" "-a"
 * "D:\RA_DOCUMENT\MATLAB_Code\kfold_part_classes.m" "-a"
 * "D:\RA_DOCUMENT\MATLAB_Code\perf_class.mat" "-a"
 * "D:\RA_DOCUMENT\MATLAB_Code\perfcurve.m" "-a"
 * "D:\RA_DOCUMENT\MATLAB_Code\selectimagefolder.m" 
 */

#include <stdio.h>
#include "mclmcrrt.h"
#ifdef __cplusplus
extern "C" {
#endif

extern mclComponentData __MCC_test_component_data;

#ifdef __cplusplus
}
#endif

static HMCRINSTANCE _mcr_inst = NULL;


#ifdef __cplusplus
extern "C" {
#endif

static int mclDefaultPrintHandler(const char *s)
{
  return mclWrite(1 /* stdout */, s, sizeof(char)*strlen(s));
}

#ifdef __cplusplus
} /* End extern "C" block */
#endif

#ifdef __cplusplus
extern "C" {
#endif

static int mclDefaultErrorHandler(const char *s)
{
  int written = 0;
  size_t len = 0;
  len = strlen(s);
  written = mclWrite(2 /* stderr */, s, sizeof(char)*len);
  if (len > 0 && s[ len-1 ] != '\n')
    written += mclWrite(2 /* stderr */, "\n", sizeof(char));
  return written;
}

#ifdef __cplusplus
} /* End extern "C" block */
#endif

/* This symbol is defined in shared libraries. Define it here
 * (to nothing) in case this isn't a shared library. 
 */
#ifndef LIB_test_C_API 
#define LIB_test_C_API /* No special import/export declaration */
#endif

LIB_test_C_API 
bool MW_CALL_CONV testInitializeWithHandlers(
    mclOutputHandlerFcn error_handler,
    mclOutputHandlerFcn print_handler
)
{
  if (_mcr_inst != NULL)
    return true;
  if (!mclmcrInitialize())
    return false;
  if (!mclInitializeComponentInstanceWithEmbeddedCTF(&_mcr_inst,
                                                     &__MCC_test_component_data,
                                                     true, NoObjectType,
                                                     ExeTarget, error_handler,
                                                     print_handler, 3903792, NULL))
    return false;
  return true;
}

LIB_test_C_API 
bool MW_CALL_CONV testInitialize(void)
{
  return testInitializeWithHandlers(mclDefaultErrorHandler,
                                    mclDefaultPrintHandler);
}

LIB_test_C_API 
void MW_CALL_CONV testTerminate(void)
{
  if (_mcr_inst != NULL)
    mclTerminateInstance(&_mcr_inst);
}

int run_main(int argc, const char **argv)
{
  int _retval;
  /* Generate and populate the path_to_component. */
  char path_to_component[(PATH_MAX*2)+1];
  separatePathName(argv[0], path_to_component, (PATH_MAX*2)+1);
  __MCC_test_component_data.path_to_component = path_to_component; 
  if (!testInitialize()) {
    return -1;
  }
  _retval = mclMain(_mcr_inst, argc, argv, "GUI_main", 1);
  if (_retval == 0 /* no error */) mclWaitForFiguresToDie(NULL);
  testTerminate();
#if defined( _MSC_VER)
  PostQuitMessage(0);
#endif
  mclTerminateApplication();
  return _retval;
}

#if defined( _MSC_VER)

#define argc __argc
#define argv __argv

int WINAPI WinMain(HINSTANCE hInstance, HINSTANCE hPrevInstance, LPTSTR lpCmdLine, int nCmdShow)
#else
int main(int argc, const char **argv)

#endif
{
  if (!mclInitializeApplication(
    __MCC_test_component_data.runtime_options,
    __MCC_test_component_data.runtime_option_count))
    return 0;
  
  return mclRunMain(run_main, argc, argv);
}
