# About GASR

GASR ( *General-purpose Aspectual Source code Reasoner* ) is a tool for answering user-specified questions about the structure as well as the behavior of an aspect-oriented program. Examples range from " _which pointcut definitions are overridden in a subtype?_ " over " _which pointcuts have a join point shadow in an advice?_ " to " _can these advices be executed consecutively?_ ". Such questions have to be specified as a logic query of which the conditions quantify over the program’s source code. 

GASR owes its query language to the [core.logic](https://github.com/clojure/core.logic) port to [Clojure](http://clojure.org/) of [Kanren](http://kanren.sourceforge.net/), and its IDE integration to the [Ekeko](https://github.com/cderoove/damp.ekeko/tree/master/EkekoPlugin) Eclipse plugin. The latter enables launching and scheduling program queries, as well as inspecting the solutions to a query. 

## Documentation

Our [SCAM13](http://www.ieee-scam.org/2013/) paper titled [Aspectual Source Code Analysis with GASR](http://soft.vub.ac.be/Publications/2013/vub-soft-tr-13-06.pdf) introduces GASR. The paper's experimental data  can be found in a [markdown-formatted file](https://github.com/cderoove/damp.ekeko.aspectj/blob/master/experimental-results.md).

See the GASR [wiki](https://github.com/cderoove/damp.ekeko.aspectj/wiki) for some [example program queries](https://github.com/cderoove/damp.ekeko.aspectj/wiki/Example-Queries). 

See the [API documentation](http://cderoove.github.com/damp.ekeko.aspectj/) for an overview of the predicates than can be used within a program query.

Slideshare hosts an [earlier presentation on GASR](http://www.slideshare.net/oniroi/detecting-aspectspecific-code-smells-using-ekeko-for-aspectj). 


## Installation

GASR runs in [Eclipse](http://www.eclipse.org) 2026-12 on Java 25. Older versions of Eclipse are no longer supported.

Install it from a build of the update site (see below): choose `Help > Install New Software... > Add... > Archive...`, select the zip file of the update site, and install "GASR". The update site includes [Ekeko](https://github.com/cderoove/damp.ekeko). Eclipse retrieves the [AspectJ Development Tools](https://github.com/eclipse-aspectj/ajdt) (AJDT) from their own [update site](https://download.eclipse.org/tools/ajdt/439/dev/update/), to which that of GASR refers. The most recent build of AJDT was made for Eclipse 2026-03, but works in Eclipse 2026-12.

The projects to query should have a Java compliance level of 1.8 or higher (`Properties > Java Compiler`).

## Usage

1. Include the AspectJ project in the queries through its context menu, or select `Ekeko > Include all Projects in Queries`.
2. Select `Ekeko > Start nREPL`, which opens the Ekeko REPL.
3. Evaluate `(use 'damp.ekeko.aspectj)` and `(in-ns 'damp.ekeko.aspectj.weaverworld)`, followed by a query such as `(damp.ekeko/ekeko* [?advice ?shadow] (advice-shadow ?advice ?shadow))`.

> **Note:** for annotations to be visible to GASR, their type definitions need to be on the AspectJ inpath (Project context menu item "AspectJ Tools" -> "Configure AspectJ Build path ..." )

## Building from source

Building requires [Maven](https://maven.apache.org) and JDK 25, with `JAVA_HOME` pointing to the latter. Build Ekeko first, as GASR retrieves it from the local Maven repository:

    cd damp.ekeko
    mvn install -DskipTests
    cd ../damp.ekeko.aspectj
    mvn package -DskipTests

This creates the update site in `damp.ekeko.aspectj.repository/target/`, as a directory and as a zip file.

Use `mvn verify` to run the tests as well. They start an Eclipse workbench, and hence require a display.

The refactoring prototype in `EkekoAspectRefactoring` is not part of this build.

## License  

Copyright © 2012-2014 GASR contributors: [Coen De Roover](http://soft.vub.ac.be/~cderoove/), [Johan Fabry](http://www.dcc.uchile.cl/~jfabry), [Carlos Noguera](https://soft.vub.ac.be/soft/members/cnoguera)

Distributed under the Eclipse Public License (EPL version 1.0). See ``LICENSE.html``.
