
pipeline {
    agent any

    environment {
        JAVA_HOME = '/usr/lib/jvm/java-21-amazon-corretto.x86_64'
        PATH = "/usr/lib/jvm/java-21-amazon-corretto.x86_64/bin:/usr/local/bin:/usr/bin:/bin"
    }

    stages {

        stage('Checkout') {
            steps {
                echo 'Checking out Java Portfolio source code'
                checkout scm
            }
        }

        stage('Verify Environment') {
            steps {
                sh '''
                    java -version
                    mvn -version
                '''
            }
        }

        stage('Build') {
            steps {
                echo 'Building Java application'
                sh 'mvn -B clean compile'
            }
        }

        stage('Test') {
            steps {
                echo 'Running unit tests'
                sh 'mvn -B test'
            }
        }

        stage('Package') {
            steps {
                echo 'Packaging application into JAR'
                sh 'mvn -B package -DskipTests'
            }
        }
        stage('Archive Artifact') {
            steps {
                archiveArtifacts artifacts: 'target/*.jar',
                                 fingerprint: true
            }
        }
    }

    post {
        success {
            echo 'Portfolio CI pipeline completed successfully!'
        }

        failure {
            echo 'Portfolio CI pipeline failed. Check the console logs.'
        }

        always {
            echo 'Pipeline execution completed.'
        }
    }
}
