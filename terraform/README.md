# CI/CD pipeline
- The build agent builds the app, releases a new docker image, and modifies the GitOps repo by setting the image to the one it just created.
- The changes can also comes from the change of k8s resources (add/modify/remove manifest files) inside the GitOps repo

# App of App pattern
- Instead of manually creating and managing 10 Argo CD applications, you create one parent `Application` that automatically manages those 10 child `Application`

- For example

  ```shell
  # config repo
  ```