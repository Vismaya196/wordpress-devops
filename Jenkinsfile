
pipeline {
    agent any

    stages {

        stage('Build Stage') {
            steps {
                echo 'Code successfully checked out by Jenkins!'
            }
        }

        stage('SSH into Server') {
            steps {
                echo 'Deploy logic goes here'
            }
        }

        stage('Post-Build Success Message') {
            steps {
                echo 'Deployment completed successfully!'
            }
        }
    }
}
