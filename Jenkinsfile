pipeline {
    agent any

    environment {
        IMAGE     = "hello-devsecops:${BUILD_NUMBER}"
        CONTAINER = "hello-devsecops-test"
    }

    stages {
        stage('Build') {
            steps {
                sh 'docker build -t $IMAGE .'
            }
        }

        stage('Test') {
            steps {
                // -B evita que Python intente escribir archivos .pyc
                sh 'docker run --rm $IMAGE python -B -m unittest -v test_app'
            }
        }

        stage('Deploy') {
            steps {
                sh 'docker rm -f $CONTAINER || true'
                sh 'docker run -d --name $CONTAINER -p 8081:5000 $IMAGE'
                // Verifica que la aplicación desplegada responda
                sh '''
                    sleep 5
                    docker exec $CONTAINER python -c "import urllib.request; print(urllib.request.urlopen('http://localhost:5000').read().decode())"
                '''
            }
        }
    }

    post {
        success { echo 'Pipeline OK: aplicacion disponible en http://localhost:8081' }
        failure { echo 'El pipeline fallo: revisar Console Output' }
    }
}
