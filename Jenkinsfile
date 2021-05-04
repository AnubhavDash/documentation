#!groovy

pipeline {
    agent {
        label 'apps-slaves'
    }

    options {
        disableConcurrentBuilds()
        ansiColor('xterm')
        timestamps()
    }
    stages {
        stage('release master') {
            when {
                branch 'master'
            }
            steps {
                build job: 'evoting/evotingtools anonymization',
                        parameters: [
                                [$class: 'StringParameterValue',
                                 name  : 'credential_id',
                                 value : 's-cicd-evoting'],
                                [$class: 'StringParameterValue',
                                 name  : 'url',
                                 value : 'https://gitit.post.ch/scm/evotingtools/documentation.git'],
                                [$class: 'StringParameterValue',
                                 name  : 'source_branch',
                                 value : 'master'],
                                [$class: 'StringParameterValue',
                                 name  : 'target_branch',
                                 value : 'pre-publication'],
                                [$class: 'StringParameterValue',
                                 name  : 'git_anonymous_user_name',
                                 value : 'SwissPost-Bot'],
                                [$class: 'StringParameterValue',
                                 name  : 'git_anonymous_user_email',
                                 value : 'evotingspoc@poste.ch'],
                                [$class: 'StringParameterValue',
                                 name  : 'file_to_remove',
                                 value : 'Jenkinsfile'],
                        ]
            }
        }
    }
}
