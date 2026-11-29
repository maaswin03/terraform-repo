pipeline {
    agent any

    environment {
        ARM_USE_MSI = 'true'
        ARM_SUBSCRIPTION_ID = 'b555fccb-2f58-452f-9d78-8a75dff76199'
    }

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
                sh 'terraform plan -input=false -out=tfplan'
            }
        }

        stage('Approval') {
            steps {
                input message: 'Review the plan output above. Proceed with apply?', ok: 'Apply'
            }
        }

        stage('terraform apply') {
            steps {
                sh 'terraform apply -input=false -auto-approve tfplan'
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
