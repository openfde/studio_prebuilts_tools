This folder contains 2 repositories which are both needed
to:
    - compile tools/base, tools/swt and tools/build with Gradle,
    - convert artifacts from a maven repository to a p2 repository
      using the p2-maven plugin.

without accessing an external repository.

repository/ is the main repository containing dependencies that
are needed at runtime. A NOTICE file should be put next to each
artifact for the build to succeed.

internal/ is a secondary repository for dependencies necessary
for building and testing but not for running. The content of this
repository is not published.

There are a few different ways to add artifacts to these repositories:

1. Add a dependency to an existing project in tools/base, say ddmlib,
   and then run the cloneArtifacts task from the tools folder. 

2. Invoke the maven-install-plugin from the command line. For example,
   the following command was used to install the protobuf jar into
   the repository:
    $ mvn org.apache.maven.plugins:maven-install-plugin:2.5.1:install-file \
        -Dfile=$OUT/host-libprotobuf-java-2.3.0-lite.jar \
        -DgroupId=com.android.tools.external \
        -DartifactId=libprotobuf-java-lite \
        -Dversion=2.3.0 \
        -Dpackaging=jar \
        -DgeneratePom=true \
        -DlocalRepositoryPath=repo \
        -DcreateChecksum=true
