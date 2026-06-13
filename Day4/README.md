
# 🚀 Azure DevOps Build Pipeline - Build and Deploy a YouTube Clone 

## Check out the video below for Day4 👇

[![Day4/16 - Azure DevOps Build Pipeline](https://img.youtube.com/vi/3Nv-FzzrqYU/sddefault.jpg)](https://youtu.be/3Nv-FzzrqYU)

## Steps to set the infrastructure
- Login to VSCode or any other IDE of your choice
- Run the below commands to download the application code
  ```
  mkdir day4_youtube_clone; cd day4_youtube_clone
  git init
  git clone https://github.com/piyushsachdeva/Youtube_Clone
  ```
- Create a project in Azure DevOps for Day4 and push the code by running the below commands on VSCode:
  ```
  git remote add origin $YOURAZUREREPO
  git push -u origin all
  ```
  Note: Make sure to update your Azure repo in the above command

- Go to the Azure Portal and Create the Azure App Service by following the instructions in the video

- Implement the build pipeline using the classic editor

- Understand the use of service connection and service principal

![image](https://github.com/piyushsachdeva/AzureDevOps-Zero-to-Hero/assets/40286378/9c20aa32-3932-4d1c-b3a9-0abdcd93f5c7)


**Note:** You must configure Azure App Service settings to disable file caching. See [App Service Settings](../shared/azure-app-service-settings.md) for details.


## Structure of Azure DevOps build Pipeline

> **See the full pipeline structure reference here:** [Pipeline Structure](../shared/pipeline-structure.md)

![image](https://github.com/piyushsachdeva/AzureDevOps-Zero-to-Hero/assets/40286378/9930aa48-91e9-4370-8f85-406ad0e8df9c)


## Pipeline code used in the demo

``` YAML
trigger: 
- main

stages:
- stage: Build
  jobs:
  - job: Build
    pool:
      vmImage: 'ubuntu-latest'
    steps:
    - task: Npm@1
      inputs:
        command: 'install'
    - task: Npm@1
      inputs:
        command: 'custom'
        customCommand: 'run build'

    
    - task: PublishBuildArtifacts@1
      inputs:
        PathtoPublish: 'build'
        ArtifactName: 'drop'
        publishLocation: 'Container'

- stage: Deploy 
  jobs:
  - job: Deploy
    pool:
      vmImage: 'ubuntu-latest'
    steps:
    - task: DownloadBuildArtifacts@1
      inputs:
        buildType: 'current'
        downloadType: 'single'
        artifactName: 'drop'
        downloadPath: '$(System.ArtifactsDirectory)'
    - task: AzureRmWebAppDeployment@4
      inputs:
        ConnectionType: 'AzureRM'
        azureSubscription: 'Tech Tutorials With Piyush (9e9c27ce-e0c8-4171-a368-ad16977ec849)'
        appType: 'webAppLinux'
        WebAppName: 'TechTutorialsWithPiyush'
        packageForLinux: '$(System.ArtifactsDirectory)/drop'
        RuntimeStack: 'STATICSITE|1.0'
```


