# WSB_ZBD_2026L

```
docker run -d --name oracle23ai -p 1521:1521 -e ORACLE_PWD=TwojeHaslo123 container-registry.oracle.com/database/free:latest
```

```
docker cp hello.sql oracle23ai:/tmp/
docker cp rok_przestepny.sql oracle23ai:/tmp/
```

```
docker exec -it oracle23ai sqlplus "sys/TwojeHaslo123@FREEPDB1 as sysdba"
```

SQL> @/tmp/hello.sql

SQL> @/tmp/rok_przestepny.sql