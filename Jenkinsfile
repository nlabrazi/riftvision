@Library('nabster-ci') _

def builtDockerShaTag = ''

pipeline {
    agent any

    stages {
        stage('Notify start') {
            steps {
                notifyTelegram('started')
                sh 'rm -rf .security-reports'
            }
        }

        stage('CI & Tests') {
            agent {
                docker {
                    image 'mcr.microsoft.com/playwright:v1.65.2-noble'
                    args '--ipc=host'
                    reuseNode true
                }
            }

            stages {
                stage('Install') {
                    steps {
                        npmCi()
                    }
                }

                stage('Check') {
                    steps {
                        sh 'npm run check'
                    }
                }

                stage('Unit tests') {
                    steps {
                        sh 'npm test'
                    }
                }

                stage('Build') {
                    steps {
                        sh 'npm run build'
                    }
                }

                stage('End-to-end tests') {
                    steps {
                        sh 'npm run test:e2e'
                    }
                }
            }
        }

        stage('Docker build & push') {
            steps {
                script {
                    def dockerResult = dockerBuildAndPush(
                        imageName: 'riftvision',
                        target: 'prod',
                        cleanupLocalShaTag: false
                    )
                    if (dockerResult?.shaTag) {
                        builtDockerShaTag = dockerResult.shaTag.toString().trim()
                    }
                }
            }
        }

        stage('Security scan') {
            steps {
                script {
                    def scanOpts = [:]
                    if (builtDockerShaTag) {
                        scanOpts.trivyImage = builtDockerShaTag
                    }
                    securityScan(scanOpts)
                }
            }
        }
    }

    post {
        always {
            script {
                if (builtDockerShaTag) {
                    withEnv(["NABSTER_DOCKER_CLEANUP_TAG=${builtDockerShaTag}"]) {
                        sh 'docker rmi "${NABSTER_DOCKER_CLEANUP_TAG}" >/dev/null 2>&1 || true'
                    }
                }
            }
        }

        success {
            notifyTelegram('success')
        }

        failure {
            notifyTelegram('failed')
        }
    }
}
