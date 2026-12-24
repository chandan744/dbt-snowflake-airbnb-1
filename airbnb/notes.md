# Set Env Variables
- Call file which store credentials : ". ..\set-env.ps1".
    - "set-env.ps1" is file name.
    - ". .." which go one folder up
- To set run $env:DBT_ENV_NAME="CSINGH" in terminal
- To call profiles.yml from env folder run : dbt debug --profiles-dir _prod_profiles
    - _prod_profiles is a folder in dbt project where env profiles.yml stored.