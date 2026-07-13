## Production deployment should use a random password for the MySQL root user
##MYSQL_RANDOM_ROOT_PASSWORD=1

## Alternatively, uncomment this line and set a specific password for
## the MySQL root user.  This is not recommended for production
## environments, but will be useful for testing or development
## purposes. This password is used in the clinstudy_web.yml-example
## file FOR TESTING PURPOSES ONLY.
MYSQL_ROOT_PASSWORD=secret

## The following lines support a development deployment mounting the
## project directory at /usr/src/ClinStudyWeb. They should be commented out for
## production docker deployments:
#PERL5LIB=/usr/src/ClinStudyWeb/lib
#CLINSTUDY_WEB_CONFIG=/usr/src/ClinStudyWeb/clinstudy_web.yml
#CLINSTUDY_WEB_ROOT=/usr/src/ClinStudyWeb/root

## Do not change this
MYSQL_DATABASE=clindb
