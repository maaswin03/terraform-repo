pipeline {
    agent any

    stages {
        stage('terraform format check') {
            steps {
                terraform fmt
            }
        }

        stage('terraform init') {
            steps {
                terraform init
            }
        }

        stage('terraform validate') {
            steps {
                terraform validate
            }
        }

        stage('terraform plan') {
            steps {
                terraform plan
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
