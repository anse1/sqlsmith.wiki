

monetdb.org: monetdb.csv
	perl bugzilla2org.pl < $< |sort -n > $@
	wc -l $@

monetdb.csv:
	wget -qO $@ 'https://www.monetdb.org/bugzilla/buglist.cgi?bug_status=UNCONFIRMED&bug_status=NEW&bug_status=ASSIGNED&bug_status=REOPENED&bug_status=RESOLVED&bug_status=VERIFIED&bug_status=CLOSED&f0=OP&f1=OP&f2=product&f3=component&f4=alias&f5=short_desc&f7=content&f8=CP&f9=CP&j1=OR&o2=substring&o3=substring&o4=substring&o5=substring&o6=substring&o7=matches&query_format=advanced&v2=sqlsmith&v3=sqlsmith&v4=sqlsmith&v5=sqlsmith&v6=sqlsmith&v7=%22sqlsmith%22&ctype=csv&human=1'

clean:
	rm -f monetdb.org monetdb.csv
