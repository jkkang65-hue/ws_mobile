※ MSSQL JDBC 드라이버는 바로 maven을 통해 다운 받을수 없다 하여 etc.ext.library에 해당 sqljdbc4.jar 파일을 저장해두고 아래의 명령을 실행해주어야 정상동작 가능하다.

1. jdbc 다운
	- 사이트에서 다운 및 실행 :
	- (참고로 나는 프로젝트의  etc.ext.library 아래의 sqljdbc4.jar 가 있으니 그걸 사용하라 언제 다운받고 압축풀고  경로 지정하고 하냐....)  
	
2. maven 설치
	- 사이트에서 다운 및 실행 : http://maven.apache.org/download.html -> apache-maven-3.1.1-bin.zip 다운받으면 되겠다. (자세한 참고는 http://bigmark.tistory.com/30 )
	- local repository 셋팅 : D:\egov\apache-maven-3.1.1\conf\settings.xml 열고 아래의  '수정후' 처럼 설정하라!
	
	- 수정전
	  <!-- localRepository
	   | The path to the local repository maven will use to store artifacts.
	   |
	   | Default: ${user.home}/.m2/repository
	  <localRepository>/path/to/local/repo</localRepository>
	  -->
	  
	- 수정후
	  <!-- localRepository
	   | The path to the local repository maven will use to store artifacts.
	   |
	   | Default: ${user.home}/.m2/repository
	  -->
	  <localRepository>D:/egov/mavenrepository_2.0</localRepository>
	  
	- 원래는 따로 메이븐을 설치해야하는데 이클립스가 내장버전을 가지고 있어서 이클리습에서 동작이 가능한거임. 하지만 수동으로 명령을 해야하는 경우 아래 처럼 명령어를 날려야하므로...위처럼 셋팅함.
	 	
3. 아래의 명령 실행
	- 실행방법		:	mvn install:install-file -Dfile={sqljdbc4 다운받은경로}\sqljdbc4.jar -Dpackaging=jar -DgroupId=com.microsoft.sqlserver -DartifactId=sqljdbc4 -Dversion=4.0
	- 예시		:	mvn install:install-file -Dfile=D:\egov\workspace\UNC_mIDoc_Spring\src\main\java\etc.ext.library\sqljdbc4.jar -Dpackaging=jar -DgroupId=com.microsoft.sqlserver -DartifactId=sqljdbc4 -Dversion=4.0

4. pom.xml 수정
 		<dependency>
		    <groupId>com.microsoft.sqlserver</groupId>
		    <artifactId>sqljdbc4</artifactId>
		    <version>4.0</version>
		</dependency>
		
--------------------------------------------------------------------------
- slf4j 사용법 : http://en.wikipedia.org/wiki/SLF4J
별로인 예)	log.debug("There are now " + count + " user accounts: " + userAccountList); // slow
좋은 예)	log.debug("There are now {} user accounts: {}", count, userAccountList);    // faster


- 집에서 iris 접속후, idoc 접근가능하고 싶으면, --> http://172.31.1.22:8888
- 집에서 iris 접속후, idoc ws 호출하고 싶으면, --> http://172.31.1.22:8888/ws
