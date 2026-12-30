# App of App Pattern

- Instead of manually creating and managing 10 Argo CD applications, you create one parent `Application` that automatically manages those 10 child `Application`
  -> `Usefull when managing multiple microservices`

- For example

  ```shell
  argocd-app-config/
  ├── root-app.yaml
  └── apps/
      ├── backend.yaml // listen to the changes in corresponding folder in webapp-infra
      ├── frontend.yaml
      └── monitoring.yaml
  
  webapp-infra
  ├── backend/
  │   └── deployment.yaml
  ├── frontend/
  │   └── deployment.yaml
  └── monitoring/
      └── values.yaml
  ```

  - Argo CD reads the `root-app` manifests and creates the child Applications.

![alt text](image.png)

![alt text](image-1.png)