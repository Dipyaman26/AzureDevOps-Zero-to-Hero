# Day 10/16 - Azure DevOps CICD Pipeline on Azure Container Instances 🐳

## Check out the video below for Day10 👇

[![Day10/16 - Azure DevOps CICD Pipeline on Azure Container Instances](https://img.youtube.com/vi/6DJfhwG3DGQ/sddefault.jpg)](https://youtu.be/6DJfhwG3DGQ)


## Understanding Virtual machine V/s Containers.

<img width="813" alt="image" src="https://github.com/piyushsachdeva/AzureDevOps-Zero-to-Hero/assets/40286378/221d3819-5d02-48ef-986a-10d2d0127ff6">

## Challenges with the non-containerized applications

<img width="726" alt="image" src="https://github.com/piyushsachdeva/AzureDevOps-Zero-to-Hero/assets/40286378/35c32f78-71de-413b-ad95-94473d600558">

## Docker Architecture

<img width="676" alt="image" src="https://github.com/piyushsachdeva/AzureDevOps-Zero-to-Hero/assets/40286378/57a7e5d1-d66f-4b80-9075-b7d0efa6cedc">

## Containerize a sample To-Do list web app written in React JS.

**GitHub repo for the App:**
https://github.com/piyushsachdeva/todoapp-docker

**DockerFile**

> **See the full Dockerfile and explanation of multi-stage builds here:** [Multi-stage Dockerfile](../shared/multistage-dockerfile.md)

## What are Azure container instances(ACI)

<img width="904" alt="image" src="https://github.com/piyushsachdeva/AzureDevOps-Zero-to-Hero/assets/40286378/697a2fd2-552b-459c-b861-e97cd3d6812f">


## Azure DevOps CICD Pipeline to deploy to ACI

**Pipeline Code**:

``` YAML
# Docker
# Build and push an image to Azure Container Registry
# https://docs.microsoft.com/azure/devops/pipelines/languages/docker

trigger:
- main

resources:
- repo: self

variables:
  # Container registry service connection established during pipeline creation
  dockerRegistryServiceConnection: 'XXXX'
  imageRepository: 'todoapp'
  containerRegistry: 'NAME.azurecr.io'
  dockerfilePath: '$(Build.SourcesDirectory)/Dockerfile'
  tag: '$(Build.BuildId)'

  # Agent VM image name
  vmImageName: 'ubuntu-latest'

stages:
- stage: Build
  displayName: Build and push stage
  jobs:
  - job: Build
    displayName: Build
    pool:
      vmImage: $(vmImageName)
    steps:
    - task: AzureCLI@2
      inputs:
        azureSubscription: 'XXXX'
        scriptType: 'bash'
        scriptLocation: 'inlineScript'
        inlineScript: 'az acr login --name=$(containerRegistry)'
    - task: Docker@2
      displayName: Build and push an image to container registry
      inputs:
        command: buildAndPush
        repository: $(imageRepository)
        dockerfile: $(dockerfilePath)
        containerRegistry: $(dockerRegistryServiceConnection)
        tags: |
          $(tag)
    - task: AzureCLI@2
      inputs:
        azureSubscription: 'XXXX'
        scriptType: 'bash'
        scriptLocation: 'inlineScript'
        inlineScript: |
          az container create \
          --name day10app \
          --resource-group day10-demo \
          --image $(containerRegistry)/$(imageRepository):$(tag) \
          --registry-login-server $(containerRegistry) \
          --registry-username day10demo  \
          --registry-password XXXX \
          --dns-name-label aci-demo-piyush101
```
