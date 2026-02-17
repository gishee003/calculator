pipeline {
    agent any

    environment {
        // Defines variables used throughout the pipeline
        DOCKER_IMAGE_NAME = 'calculator'
        GITHUB_REPO_URL = 'https://github.com/gishee003/calculator.git'
    }

    stages {
        // Stage 1: Clone the code from GitHub
        stage('Checkout') {
            steps {
                script {
                    git branch: 'main', url: "${GITHUB_REPO_URL}"
                }
            }
        }

        // Stage 2: Build the Docker image locally
        stage('Build Docker Image') {
            steps {
                script {
                    docker.build("${DOCKER_IMAGE_NAME}", '.')
                }
            }
        }

        // Stage 3: Tag and push the image to Docker Hub
        stage('Push Docker Images') {
            steps {
                script {
                    // Uses the 'DockerHubCred' created in Jenkins credentials
                    docker.withRegistry('', 'DockerHubCred') {
                        sh "docker tag ${DOCKER_IMAGE_NAME} kirtinigam003/calculator:latest"
                        sh 'docker push kirtinigam003/calculator'
                    }
                }
            }
        }

        // Stage 4: Deploy using Ansible
        stage('Run Ansible Playbook') {
            steps {
                script {
                    // Executes deploy.yml using your inventory file
                    ansiblePlaybook(
                        playbook: 'deploy.yml',
                        inventory: 'inventory'
                    )
                }
            }
        }
    }
}
