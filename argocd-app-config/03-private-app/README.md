# GitOps for private repo and private docker registry

- Need to set up access token for Docker and ssh key for GitHub

```shell
kubectl create secret docker-registry dockerconfigjson -n dev \
  --docker-server="https://index.docker.io/v1/" \
  --docker-username=haevnen \
  --docker-password=docker-token\
  --docker-email=user-email
```

  - [ssh key setup to access GitHub private repo](https://argo-cd.readthedocs.io/en/latest/operator-manual/declarative-setup/)


![alt text](image.png)

![alt text](image-1.png)