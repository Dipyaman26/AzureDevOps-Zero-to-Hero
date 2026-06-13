# Bonus Video for Azure DevOps Zero to Hero Series - Scenario-based Interview Questions and Solutions

## Check out the video below for Day17 👇

[![Bonus Video for Azure DevOps Zero to Hero Series - Scenario-based Interview Questions and Solutions](https://img.youtube.com/vi/u5uSDMM9ydc/sddefault.jpg)](https://youtu.be/u5uSDMM9ydc)


## Explain a typical structure of an Azure DevOps Pipeline

> **See the full pipeline structure reference here:** [Pipeline Structure](../shared/pipeline-structure.md)

## Which Deployment Strategy are you using in your organization? Explain the CICD flow:


![image](https://github.com/piyushsachdeva/AzureDevOps-Zero-to-Hero/assets/40286378/5892b678-3cee-45a9-89ed-a3ff6e468e8d)


### End-to-End CICD Pipeline using Azure DevOps Build and Release Pipeline

![image](https://github.com/piyushsachdeva/AzureDevOps-Zero-to-Hero/assets/40286378/17a5a6dc-5707-4239-9ba8-b914fd11b137)

## What are some other deployment strategies?
- Recreate, Canary, Ring based, Rolling Update, A/B Deloyment, Feature Flag etc

## Which Build repository have you used with Azure DevOps? Explain the CICD flow:


![image](https://github.com/piyushsachdeva/AzureDevOps-Zero-to-Hero/assets/40286378/d9340a48-8c68-4b69-856a-2be1fb34c766)

## What are views in an Artifacts feed?
Isolated placeholder in a repository can be categorized into Local, pre-release, Release, etc. Once your Artifacts are deployed to one environment, you promote them to another view so that they can be deployed in another environment, with that view being the trigger.
Could you explain with the help of an example?

## How would you use IaaC tools such as ARM Template or Terraform to automate Infra provisioning?

![image](https://github.com/piyushsachdeva/AzureDevOps-Zero-to-Hero/assets/40286378/d8d9b95b-6b6f-4eb3-a0fc-aa01ac6a6d85)

## What is the difference between Microsoft-hosted agents and self-hosted agents?

![image](https://github.com/piyushsachdeva/AzureDevOps-Zero-to-Hero/assets/40286378/ed27ff4a-4786-48c9-a4df-f70bff2f7c7a)

## If Microsoft has already provided you with hosted agents, why would you set up self-hosted agents?
Any other limitations of Microsoft-hosted agents?

![image](https://github.com/piyushsachdeva/AzureDevOps-Zero-to-Hero/assets/40286378/9c9b4780-5750-46a2-986e-e705bcee6ef6)

## I am building a Docker image that is taking a long time and is huge. How can I reduce the image size and speed up the process?

Multistage Docker Build

> **See the full Dockerfile and explanation here:** [Multi-stage Dockerfile](../shared/multistage-dockerfile.md)
## Explain some of the Azure DevOps Best Practices:

Check out this [repo](https://github.com/piyushsachdeva/AzureDevOps-Zero-to-Hero/blob/main/Day15/README.md) and Day15 Video

## How can you ensure the security and privacy of secrets used in your pipeline to prevent them from being exposed?
- Azure Key Vault and access via a variable group
- Runtime variable, tokenize your files and replace token step inside the pipeline
- Third-party secret management service such as Hashicorp Vault

## What is the most difficult issue you have faced while working with Azure DevOps?
Pick up the issue you have faced while doing hands-on on Azure DevOps if you have followed this series or any other resource.

**Structure your answer in STAR format**

S: Situation

T: Task

A: Action

R: Result

## How would you implement CICD for a dockerized or microservice-based application with multiple services?
- Check out Video 10 for ACI and Video 11 for Kubernetes

