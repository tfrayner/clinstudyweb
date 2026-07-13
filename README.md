ClinStudyWeb
============

Installation
------------

The ClinStudyWeb software has many prerequisite Perl modules, which
should be installed (ideally using CPAN, CPANPLUS or a similar
dependencies management system) before doing anything else. To get a
list of required packages, run

    perl Makefile.PL

which will also set up a makefile for you to use during the build phase.

Copy the "clinstudy_web.yml-example" file to "clinstudy_web.yml" and
edit it to point to your newly installed database, giving a username
and password if necessary (this is recommended!).

Once you have edited the config file, install the server scripts:

    make
    make test
    make install

The next step is to install the database schema. Instructions given
here are for MySQL; it should however be relatively simple to switch
between database backends if desired; the only changes that are needed
are to the SQL syntax in the initial database table creation
statements. First, deploy the core tables and triggers. If your target
database is named "clinstudy":

    mysql clinstudy < schema/clindb_mysql.sql

Since we are using triggers, note that you will most likely need the
SUPER privilege on the target database.

Next, deploy the audit history tables:

    perl -Ilib -MClinStudy::ORM -e '$s=ClinStudy::ORM->connect("dbi:MariaDB:clinstudy"); $s->journal_schema_deploy()'

Finally, you will want to load in some initial database users and a
semantic framework:

    clinstudy_import.pl -d schema/clindb_admin.xsd -c clinstudy_web.yml -x schema/default_user_accounts.xml
    clinstudy_import.pl -d schema/clindb_admin.xsd -c clinstudy_web.yml -x schema/default_semantic_framework.xml

Note that the semantic framework document will almost certainly need
tailoring to your own particular circumstances. It defines the
controlled vocabularies and clinical test behaviours used in the
database. The example distributed with this package is from the
original installation which handled data from a series of studies on
autoimmune diseases.

You should now be ready to start up a test server (running by default
at http://localhost:3000):

  clinstudy_web_server.pl

Check the web page is up and running; you should be able to log in to
the default admin account (username: admin, password: admin). Don't
forget to change the default user accounts!

Docker Compose
--------------

Quick-start alternative: you can run the default docker image to test 
out the application by installing docker compose and running the following
command:

    docker compose up

At the moment the docker image does not include the audit log schema or any user
accounts or semantic framework, so you will need to `docker exec` into the running
container to load that information separately.
