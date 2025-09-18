pipeline {
    agent any
    stages {
        stage('Build') {
            steps {
                sh './project/backend/mvnw clean package -DskipTests'
            }
        }
        stage('Docker Build') {
            steps {
                sh 'docker build -t springboot-app .'
            }
        }
        stage('Deploy with Docker Compose') {
            steps {
                sh 'docker compose up -d --build'
            }
        }
    }
}

