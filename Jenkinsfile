pipeline {
    agent any

    environment {
        AWS_REGION = 'us-east-1'
        PIPELINE_NAME = 'DevBank-Backend-Pipeline'
    }

    stages {
        stage('Install & Unit Test') {
            steps {
                sh 'npm install'
                sh 'npm test -- --watchAll=false'
            }
        }
    }

    post {
        success {
            echo 'All unit tests passed! Triggering AWS CodePipeline...'
            sh 'aws codepipeline start-pipeline-execution --name ${PIPELINE_NAME} --region ${AWS_REGION}'
        }
        failure {
            echo 'Unit tests failed. Blocking AWS CodePipeline deployment.'
        }
    }
}

