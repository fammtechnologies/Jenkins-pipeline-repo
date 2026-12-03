pipeline { 
    agent any 
    options { 
        skipDefaultCheckout(true) 
        disableConcurrentBuilds() 
    } 
    environment { 
        APP_NAME = 'famm-site' 
    } 
    stages { 
        stage('Checkout') { 
            steps { 
                deleteDir() 
                checkout scm 
            } 
        } 
        stage('Test') { 
            steps { 
                sh 'sh test.sh' 
            } 
        } 
        stage('Package') { 
            steps { 
                sh ''' 
                    mkdir -p dist 
                    tar -czf dist/$APP_NAME.tar.gz index.html 
                ''' 
            } 
        } 
    } 
    post { 
        success { 
            archiveArtifacts artifacts: 'dist/*.tar.gz', 
                             fingerprint: true 
        } 
        failure { echo 'Build failed: inspect Console Output' } 
        always { echo "Build number: ${env.BUILD_NUMBER}" } 
    } 
} 
