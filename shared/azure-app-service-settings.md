# Azure App Service - Required App Settings

When deploying to Azure App Service, you must set the following app settings to disable all file caching:

*  `WEBSITE_DYNAMIC_CACHE=0`
*  `WEBSITE_LOCAL_CACHE_OPTION=Never`

These settings ensure that your deployed files are served correctly without stale cache issues.
