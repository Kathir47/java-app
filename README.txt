Java version:    21
Build tool:      Maven. Build command:  mvn -B package
                 Result: target/app.jar  (one file with the whole program)
How to run:      java -jar app.jar
Port:            reads PORT, default 8080
Settings:        APP_MESSAGE  (text on the home page)
Health check:    GET /health returns "ok"
Dependencies:    none (the program uses only what Java includes),
                 but Maven downloads its own build plugins on the first build
Run as:          a non-root user
Note:            building needs the JDK (the compiler). Running needs only the JRE.

