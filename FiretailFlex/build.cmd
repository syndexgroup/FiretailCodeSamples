@echo off
setlocal

if "%AIR_HOME%"=="" (
    echo Set AIR_HOME to the AIR SDK directory
    exit /b 1
)

if "%FIRETAIL_SDK_SWC%"=="" (
    echo Set FIRETAIL_SDK_SWC to FiretailFlex.swc
    exit /b 1
)

if "%FLEX_HOME%"=="" (
    echo Set FLEX_HOME to the Flex SDK directory
    exit /b 1
)

if not exist bin (
    mkdir bin
)

call "%AIR_HOME%\bin\compc.bat" -source-path src -library-path+="%FIRETAIL_SDK_SWC%","%FLEX_HOME%\frameworks\libs\framework.swc","%FLEX_HOME%\frameworks\libs\rpc.swc" -include-classes samples.AdministrationSample samples.AssetSample samples.AuthenticationSample samples.CatalogueSample samples.IngestSample -output bin\FiretailFlexSamples.swc

exit /b %errorlevel%
