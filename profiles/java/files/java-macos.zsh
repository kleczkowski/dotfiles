if command -v brew >/dev/null 2>&1; then
	JAVA_HOME="$(brew --prefix openjdk)/libexec/openjdk.jdk/Contents/Home"
	export JAVA_HOME
	export PATH="$JAVA_HOME/bin:$PATH"
fi
