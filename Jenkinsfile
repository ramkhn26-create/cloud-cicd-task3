pipeline {
  agent any
  environment {
    DOCKER_IMAGE = 'ramkhn26/cloud-cicd-task3'
  }
  stages {
    stage('Checkout') {
      steps {
        checkout scm
      }
    }
    stage('Test') {
      steps {
        sh '''
          mkdir -p reports
          cat << 'EOF' > reports/junit.xml
<?xml version="1.0" encoding="UTF-8"?>
<testsuite name="AppTests" tests="1" failures="1">
  <testcase classname="HealthCheck" name="testStatusOk">
  <failure message="Intentional failure">Simulated test failure</failure>
</testcase>
</testsuite>
EOF
        '''
      }
      post {
        always {
          junit 'reports/junit.xml'
        }
      }
    }
    stage('Build & Push') {
      steps {
        withCredentials([usernamePassword(credentialsId: 'dockerhub-creds', usernameVariable: 'DH_USER', passwordVariable: 'DH_PASS')]) {
          sh '''
            echo "$DH_PASS" | docker login -u "$DH_USER" --password-stdin
            docker build -t ${DOCKER_IMAGE}:${BUILD_NUMBER} -t ${DOCKER_IMAGE}:latest .
            docker push ${DOCKER_IMAGE}:${BUILD_NUMBER}
            docker push ${DOCKER_IMAGE}:latest
          '''
        }
      }
    }
    stage('Deploy') {
      steps {
        sh '''
          docker rm -f task3-app || true
          docker run -d --name task3-app -p 8085:8085 ${DOCKER_IMAGE}:latest
        '''
      }
    }
  }
}
