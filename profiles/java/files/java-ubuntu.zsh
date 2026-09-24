if command -v java >/dev/null 2>&1; then
	JAVA_HOME="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"
	export JAVA_HOME
	export PATH="$JAVA_HOME/bin:$PATH"
fi
