pipeline {
    agent any

    stages {
        stage('terraform format check') {
            steps {
                sh 'terraform fmt'
            }
        }

        stage('terraform init') {
            steps {
                sh 'terraform init'
            }
        }

        stage('terraform validate') {
            steps {
                sh 'terraform validate'
            }
        }

        stage('terraform plan') {
            steps {
                sh 'terraform plan'
            }
        }
    }

    post {
        always {
            cleanWs()
        }
        success {
            echo 'Terraform workflow completed successfully.'
        }
        failure {
            echo 'Pipeline failed. Check the console output above for details.'
        }
    }
}
