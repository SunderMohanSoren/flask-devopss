pipeline {
    agent any

    environment {
        DOCKER_USER = "<your-dockerhub-username>"
        IMAGE_NAME = "flask-devops"
    }

    stages {

        stage('Checkout Code') {
            steps {
                checkout scm
            }
        }

        stage('Install Dependencies') {
            steps {
                sh 'pip install -r requirements.txt'
            }
        }

        stage('Run Tests') {
            steps {
                sh 'echo "No tests yet - skipping"'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t $DOCKER_USER/$IMAGE_NAME:latest .'
            }
        }

        stage('Push to Docker Hub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'USER',
                    passwordVariable: 'PASS'
                )]) {
                    sh '''
                    echo $PASS | docker login -u $USER --password-stdin
                    docker push $DOCKER_USER/$IMAGE_NAME:latest
                    '''
                }
            }
        }

        stage('Deploy to EC2') {
            steps {
                withCredentials([sshUserPrivateKey(
                    credentialsId: 'ec2-ssh',
                    keyFileVariable: 'SSH_KEY'
                )]) {
                    sh '''
                    chmod 600 $SSH_KEY
                    scp -o StrictHostKeyChecking=no -i $SSH_KEY deploy.sh ubuntu@<EC2-PUBLIC-IP>:/home/ubuntu/
                    ssh -o StrictHostKeyChecking=no -i $SSH_KEY ubuntu@<EC2-PUBLIC-IP> "chmod +x deploy.sh && ./deploy.sh"
                    '''
                }
            }
        }
    }
}
