pipeline {
  agent any

  tools {
    maven 'maven-3'
    jdk 'jdk-17'
  }

  environment {
    IMAGE_NAME = "sujitbarbole/demoapp"
    IMAGE_TAG  = "${BUILD_NUMBER}"
  }

  stages {

    stage('Checkout') {
      steps {
        checkout scm
      }
    }

    stage('Build & Test') {
      steps {
        sh 'mvn clean test'
      }
    }

    stage('Build Docker Image') {
      steps {
        sh """
          docker build -t $IMAGE_NAME:$IMAGE_TAG .
        """
      }
    }

    stage('Push Docker Image') {
      steps {
        withCredentials([usernamePassword(
          credentialsId: 'dockerhub-creds',
          usernameVariable: 'DOCKER_USER',
          passwordVariable: 'DOCKER_PASS'
        )]) {
          sh """
            echo $DOCKER_PASS | docker login -u $DOCKER_USER --password-stdin
            docker push $IMAGE_NAME:$IMAGE_TAG
          """
        }
      }
    }

    stage('Deploy to Kubernetes') {
      steps {
        sh """
          helm upgrade --install demoapp ./helm/demoapp \
          --namespace health \
          --create-namespace \
          --set image.repository=$IMAGE_NAME \
          --set image.tag=$IMAGE_TAG
        """
      }
    }
  }

  post {
    success {
      echo "Deployment successful 🚀"
    }
    failure {
      echo "Deployment failed ❌"
    }
  }
}
