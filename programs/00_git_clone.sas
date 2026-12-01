/*--------------------------------------------------------------
  Clone the va_clinical_reporting Git repository
  into the current user's HOME directory.

  If the repository directory already exists, it is left
  unchanged.
--------------------------------------------------------------*/

%let repoPath=%sysget(HOME)/va_clinical_reporting;

/* Check whether the repository directory already exists */
%if %sysfunc(fileexist(&repoPath)) %then %do;

    %put NOTE: Repository directory already exists:;
    %put NOTE- &repoPath;
    %put NOTE: Existing repository will not be overwritten.;

%end;
%else %do;

    /* Create an empty directory for the repository */
    options dlcreatedir;
    libname repo "&repoPath";
    libname repo clear;
    options nodlcreatedir;

    /* Clone the repository */
    data _null_;
        rc = git_clone(
            "https://github.com/paulvanmol/va_clinical_reporting/",
            "&repoPath"
        );

        if rc = 0 then
            put "NOTE: Repository successfully cloned.";
        else
            put "ERROR: Repository could not be cloned. Return code=" rc;
    run;

%end;
