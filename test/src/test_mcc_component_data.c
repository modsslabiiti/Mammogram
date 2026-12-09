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

#include "mclmcrrt.h"

#ifdef __cplusplus
extern "C" {
#endif
const unsigned char __MCC_test_session_key[] = {
    '5', 'D', '6', '1', 'F', '2', '8', 'C', '0', '7', '9', 'E', '9', '3', '3',
    'E', '5', '5', '0', '9', '9', 'D', 'B', 'E', 'A', '2', 'B', 'E', '8', 'C',
    '7', '8', 'F', '1', 'D', 'F', '5', '3', '3', '0', '5', '1', '0', '9', '6',
    '7', 'F', 'F', 'C', 'F', '7', 'A', '7', 'E', '0', '8', '8', 'F', 'C', '3',
    '2', '5', '2', '2', '8', '8', '5', 'E', 'B', '0', '6', '2', '9', '2', 'C',
    'D', '0', 'C', 'E', '9', '5', 'D', 'C', '9', '9', '7', '5', '6', '2', 'D',
    'F', 'B', 'F', '5', '2', '0', '1', 'F', '1', '0', '8', '6', 'A', 'E', '3',
    '0', '2', '1', 'B', '1', '0', 'A', '0', '1', 'D', '2', 'F', 'E', '2', '9',
    '3', '9', 'D', 'E', 'D', '7', 'F', '7', '9', '6', '1', 'C', '4', '9', 'A',
    '7', '1', 'E', '6', 'E', '3', '5', '9', 'C', '4', 'F', '5', '0', '8', '8',
    '3', 'E', '0', 'D', 'C', '3', '9', '6', 'D', '9', '1', '9', '3', 'D', '8',
    '3', '9', 'D', '8', 'A', '2', '4', 'E', '2', 'C', 'E', 'E', '4', 'C', 'F',
    'B', '5', 'C', 'A', '7', 'E', '3', '3', 'D', 'F', '6', '8', 'F', '4', '9',
    '8', '1', '1', '2', '8', '6', '1', '5', 'D', 'F', '2', '8', '6', '6', '3',
    '7', 'A', '6', '4', 'F', 'B', 'E', 'F', '2', '7', '7', '5', 'D', '5', 'C',
    '0', 'D', 'D', '4', 'B', 'F', '5', '5', '6', '7', '2', 'D', 'E', '7', '5',
    '0', 'F', 'A', '0', 'A', '0', 'D', '6', '5', '5', 'E', '1', '0', '6', '0',
    'A', '\0'};

const unsigned char __MCC_test_public_key[] = {
    '3', '0', '8', '1', '9', 'D', '3', '0', '0', 'D', '0', '6', '0', '9', '2',
    'A', '8', '6', '4', '8', '8', '6', 'F', '7', '0', 'D', '0', '1', '0', '1',
    '0', '1', '0', '5', '0', '0', '0', '3', '8', '1', '8', 'B', '0', '0', '3',
    '0', '8', '1', '8', '7', '0', '2', '8', '1', '8', '1', '0', '0', 'C', '4',
    '9', 'C', 'A', 'C', '3', '4', 'E', 'D', '1', '3', 'A', '5', '2', '0', '6',
    '5', '8', 'F', '6', 'F', '8', 'E', '0', '1', '3', '8', 'C', '4', '3', '1',
    '5', 'B', '4', '3', '1', '5', '2', '7', '7', 'E', 'D', '3', 'F', '7', 'D',
    'A', 'E', '5', '3', '0', '9', '9', 'D', 'B', '0', '8', 'E', 'E', '5', '8',
    '9', 'F', '8', '0', '4', 'D', '4', 'B', '9', '8', '1', '3', '2', '6', 'A',
    '5', '2', 'C', 'C', 'E', '4', '3', '8', '2', 'E', '9', 'F', '2', 'B', '4',
    'D', '0', '8', '5', 'E', 'B', '9', '5', '0', 'C', '7', 'A', 'B', '1', '2',
    'E', 'D', 'E', '2', 'D', '4', '1', '2', '9', '7', '8', '2', '0', 'E', '6',
    '3', '7', '7', 'A', '5', 'F', 'E', 'B', '5', '6', '8', '9', 'D', '4', 'E',
    '6', '0', '3', '2', 'F', '6', '0', 'C', '4', '3', '0', '7', '4', 'A', '0',
    '4', 'C', '2', '6', 'A', 'B', '7', '2', 'F', '5', '4', 'B', '5', '1', 'B',
    'B', '4', '6', '0', '5', '7', '8', '7', '8', '5', 'B', '1', '9', '9', '0',
    '1', '4', '3', '1', '4', 'A', '6', '5', 'F', '0', '9', '0', 'B', '6', '1',
    'F', 'C', '2', '0', '1', '6', '9', '4', '5', '3', 'B', '5', '8', 'F', 'C',
    '8', 'B', 'A', '4', '3', 'E', '6', '7', '7', '6', 'E', 'B', '7', 'E', 'C',
    'D', '3', '1', '7', '8', 'B', '5', '6', 'A', 'B', '0', 'F', 'A', '0', '6',
    'D', 'D', '6', '4', '9', '6', '7', 'C', 'B', '1', '4', '9', 'E', '5', '0',
    '2', '0', '1', '1', '1', '\0'};

static const char * MCC_test_matlabpath_data[] = 
  { "test/", "toolbox/compiler/deploy/", "Feature/",
    "$TOOLBOXMATLABDIR/general/", "$TOOLBOXMATLABDIR/ops/",
    "$TOOLBOXMATLABDIR/lang/", "$TOOLBOXMATLABDIR/elmat/",
    "$TOOLBOXMATLABDIR/elfun/", "$TOOLBOXMATLABDIR/specfun/",
    "$TOOLBOXMATLABDIR/matfun/", "$TOOLBOXMATLABDIR/datafun/",
    "$TOOLBOXMATLABDIR/polyfun/", "$TOOLBOXMATLABDIR/funfun/",
    "$TOOLBOXMATLABDIR/sparfun/", "$TOOLBOXMATLABDIR/scribe/",
    "$TOOLBOXMATLABDIR/graph2d/", "$TOOLBOXMATLABDIR/graph3d/",
    "$TOOLBOXMATLABDIR/specgraph/", "$TOOLBOXMATLABDIR/graphics/",
    "$TOOLBOXMATLABDIR/uitools/", "$TOOLBOXMATLABDIR/strfun/",
    "$TOOLBOXMATLABDIR/imagesci/", "$TOOLBOXMATLABDIR/iofun/",
    "$TOOLBOXMATLABDIR/audiovideo/", "$TOOLBOXMATLABDIR/timefun/",
    "$TOOLBOXMATLABDIR/datatypes/", "$TOOLBOXMATLABDIR/verctrl/",
    "$TOOLBOXMATLABDIR/codetools/", "$TOOLBOXMATLABDIR/helptools/",
    "$TOOLBOXMATLABDIR/winfun/", "$TOOLBOXMATLABDIR/demos/",
    "$TOOLBOXMATLABDIR/timeseries/", "$TOOLBOXMATLABDIR/hds/",
    "$TOOLBOXMATLABDIR/guide/", "$TOOLBOXMATLABDIR/plottools/",
    "toolbox/local/", "$TOOLBOXMATLABDIR/datamanager/", "toolbox/compiler/",
    "toolbox/images/images/", "toolbox/images/imuitools/",
    "toolbox/images/iptutils/", "toolbox/shared/imageslib/",
    "toolbox/images/medformats/", "toolbox/nnet/nnet/nnanalyze/",
    "toolbox/nnet/nnet/nndistance/", "toolbox/nnet/nnet/nnnetinput/",
    "toolbox/nnet/nnet/nnprocess/", "toolbox/nnet/nnet/nntopology/",
    "toolbox/nnet/nnet/nntransfer/", "toolbox/nnet/nnet/nnweight/",
    "toolbox/nnet/nnutils/", "toolbox/stats/" };

static const char * MCC_test_classpath_data[] = 
  { "java/jar/toolbox/images.jar" };

static const char * MCC_test_libpath_data[] = 
  { "" };

static const char * MCC_test_app_opts_data[] = 
  { "" };

static const char * MCC_test_run_opts_data[] = 
  { "" };

static const char * MCC_test_warning_state_data[] = 
  { "off:MATLAB:dispatcher:nameConflict" };


mclComponentData __MCC_test_component_data = { 

  /* Public key data */
  __MCC_test_public_key,

  /* Component name */
  "test",

  /* Component Root */
  "",

  /* Application key data */
  __MCC_test_session_key,

  /* Component's MATLAB Path */
  MCC_test_matlabpath_data,

  /* Number of directories in the MATLAB Path */
  52,

  /* Component's Java class path */
  MCC_test_classpath_data,
  /* Number of directories in the Java class path */
  1,

  /* Component's load library path (for extra shared libraries) */
  MCC_test_libpath_data,
  /* Number of directories in the load library path */
  0,

  /* MCR instance-specific runtime options */
  MCC_test_app_opts_data,
  /* Number of MCR instance-specific runtime options */
  0,

  /* MCR global runtime options */
  MCC_test_run_opts_data,
  /* Number of MCR global runtime options */
  0,
  
  /* Component preferences directory */
  "test_BFCAB05EC0EC6D907ED6ADF07FFBE2A8",

  /* MCR warning status data */
  MCC_test_warning_state_data,
  /* Number of MCR warning status modifiers */
  1,

  /* Path to component - evaluated at runtime */
  NULL

};

#ifdef __cplusplus
}
#endif


