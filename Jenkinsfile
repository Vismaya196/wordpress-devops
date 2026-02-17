pipeline {
    agent any

    environment {
        SSH_KEY = '/home/ubuntu/.ssh/my-aws-key'
        SERVER_IP = '35.154.85.172' // Your EC2 IP
    }

    stages {
        stage('Pull from GitHub') {
            steps {
                git branch: 'main', url: 'git@github.com:Vismaya196/wordpress-devops.git'
            }
        }

        stage('SSH into Server') {
            steps {
                sshagent(['my-aws-key-id']) {
                    sh "ssh -o StrictHostKeyChecking=no ubuntu@${SERVER_IP} 'cd ~/wordpress && docker-compose pull'"
                }
            }
        }

        stage('Deploy Docker Compose') {
            steps {
                sshagent(['my-aws-key-id']) {
                    sh "ssh ubuntu@${SERVER_IP} 'cd ~/wordpress && docker-compose up -d'"
                }
            }
        }

        stage('Post-Build Success Message') {
            steps {
                echo 'Deployment completed successfully!'
            }
        }
    }
}
