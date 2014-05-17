OUT=/Users/vsiva/android/aosp/out/host/darwin-x86/framework
mvn org.apache.maven.plugins:maven-install-plugin:2.5.1:install-file \
        -Dfile=$OUT/ant-glob.jar \
        -DgroupId=com.android.tools.external \
        -DartifactId=ant-glob \
        -Dversion=1.0 \
        -Dpackaging=jar \
        -DgeneratePom=true \
        -DlocalRepositoryPath=repo \
        -DcreateChecksum=true
mvn org.apache.maven.plugins:maven-install-plugin:2.5.1:install-file \
        -Dfile=$OUT/propertysheet.jar \
        -DgroupId=com.android.tools.external \
        -DartifactId=propertysheet \
        -Dversion=1.0 \
        -Dpackaging=jar \
        -DgeneratePom=true \
        -DlocalRepositoryPath=repo \
        -DcreateChecksum=true
mvn org.apache.maven.plugins:maven-install-plugin:2.5.1:install-file \
        -Dfile=$OUT/liblzf.jar \
        -DgroupId=com.android.tools.external \
        -DartifactId=liblzf \
        -Dversion=1.0 \
        -Dpackaging=jar \
        -DgeneratePom=true \
        -DlocalRepositoryPath=repo \
        -DcreateChecksum=true
mvn org.apache.maven.plugins:maven-install-plugin:2.5.1:install-file \
        -Dfile=$OUT/host-libprotobuf-java-2.3.0-lite.jar \
        -DgroupId=com.android.tools.external \
        -DartifactId=libprotobuf-java-lite \
        -Dversion=2.3.0 \
        -Dpackaging=jar \
        -DgeneratePom=true \
        -DlocalRepositoryPath=repo \
        -DcreateChecksum=true
