/* Sample rows standing in for athlete_events.csv, so this bundle is self-contained.
   Same columns as the CSV; replaces the PROC IMPORT step below. */
libname mysaslib '.';
DATA MYSASLIB.ATHLETE_EVENTS;
	INFILE DATALINES DLM='|' DSD TRUNCOVER;
	INPUT ID :8. Name :$30. Sex :$1. Age :8. Height :8. Weight :8. Team :$20. NOC :$3.
	      Games :$15. Year :8. Season :$6. City :$15. Sport :$20. Event :$40. Medal :$6.;
DATALINES;
1|A Dijiang|M|24|180|80|China|CHN|1992 Summer|1992|Summer|Barcelona|Basketball|Basketball Men's Basketball|
2|A Lamusi|M|23|170|60|China|CHN|2012 Summer|2012|Summer|London|Judo|Judo Men's Extra-Lightweight|
3|Gunnar Aaby|M|24|.|.|Denmark|DEN|1920 Summer|1920|Summer|Antwerpen|Football|Football Men's Football|
4|Edgar Aabye|M|34|.|.|Denmark/Sweden|DEN|1900 Summer|1900|Summer|Paris|Tug-Of-War|Tug-Of-War Men's Tug-Of-War|Gold
5|Christine Jacoba Aaftink|F|21|185|82|Netherlands|NED|1988 Winter|1988|Winter|Calgary|Speed Skating|Speed Skating Women's 500 metres|
6|Christine Jacoba Aaftink|F|25|185|82|Netherlands|NED|1992 Winter|1992|Winter|Albertville|Speed Skating|Speed Skating Women's 1,000 metres|
7|Per Knut Aaland|M|31|188|75|United States|USA|1992 Winter|1992|Winter|Albertville|Cross Country Skiing|Cross Country Skiing Men's 10 kilometres|
8|John Aalberg|M|31|183|72|United States|USA|1992 Winter|1992|Winter|Albertville|Cross Country Skiing|Cross Country Skiing Men's 50 kilometres|
9|Cornelia "Cor" Aalten|F|18|168|.|Netherlands|NED|1932 Summer|1932|Summer|Los Angeles|Athletics|Athletics Women's 100 metres|
10|Antti Sami Aalto|M|26|186|96|Finland|FIN|2002 Winter|2002|Winter|Salt Lake City|Ice Hockey|Ice Hockey Men's Ice Hockey|
11|Einar Ferdinand Einari Aalto|M|26|.|.|Finland|FIN|1952 Summer|1952|Summer|Helsinki|Swimming|Swimming Men's 400 metres Freestyle|
12|Jorma Ilmari Aalto|M|22|182|76.5|Finland|FIN|1980 Winter|1980|Winter|Lake Placid|Cross Country Skiing|Cross Country Skiing Men's 30 kilometres|
13|Jyri Tapani Aalto|M|31|172|70|Finland|FIN|2000 Summer|2000|Summer|Sydney|Badminton|Badminton Men's Singles|
14|Minna Maarit Aalto|F|30|159|55.5|Finland|FIN|1996 Summer|1996|Summer|Atlanta|Sailing|Sailing Women's Windsurfer|
15|Pirjo Aalto|F|32|171|65|Finland|FIN|1994 Winter|1994|Winter|Lillehammer|Biathlon|Biathlon Women's 7.5 kilometres Sprint|
16|Arvo Ossian Aaltonen|M|22|.|.|Finland|FIN|1912 Summer|1912|Summer|Stockholm|Swimming|Swimming Men's 200 metres Breaststroke|Bronze
17|Arvo Ossian Aaltonen|M|30|.|.|Finland|FIN|1920 Summer|1920|Summer|Antwerpen|Swimming|Swimming Men's 400 metres Breaststroke|Bronze
18|Juhamatti Tapio Aaltonen|M|28|184|85|Finland|FIN|2014 Winter|2014|Winter|Sochi|Ice Hockey|Ice Hockey Men's Ice Hockey|Bronze
19|Paavo Johannes Aaltonen|M|28|175|64|Finland|FIN|1948 Summer|1948|Summer|London|Gymnastics|Gymnastics Men's Team All-Around|Bronze
20|Paavo Johannes Aaltonen|M|28|175|64|Finland|FIN|1948 Summer|1948|Summer|London|Gymnastics|Gymnastics Men's Floor Exercise|Gold
21|Kjetil Andr Aamodt|M|20|176|85|Norway|NOR|1992 Winter|1992|Winter|Albertville|Alpine Skiing|Alpine Skiing Men's Super G|Gold
22|Kjetil Andr Aamodt|M|22|176|85|Norway|NOR|1994 Winter|1994|Winter|Lillehammer|Alpine Skiing|Alpine Skiing Men's Downhill|
23|Ragnhild Margrethe Aamodt|F|27|163|.|Norway|NOR|2008 Summer|2008|Summer|Beijing|Handball|Handball Women's Handball|Gold
24|Ragnhild Margrethe Aamodt|F|23|163|.|Norway|NOR|2004 Summer|2004|Summer|Athina|Handball|Handball Women's Handball|
;
RUN;

/* CALCULATING THE MEANS USING THE PROC MEANS CODE 
*/
PROC MEANS DATA = MYSASLIB.ATHLETE_EVENTS;
	* SET TITLE FOR THE OUTPUT RESULTS;
	TITLE 'MEANS ON ALL THE VARIABLES';
RUN;

/* CALCULATING THE FREQUENCY ON VARIOUS VARIABLES
 USING THE FREQUENCY PROCEDURE
*/
PROC FREQ DATA = MYSASLIB.ATHLETE_EVENTS ORDER = FREQ;
	TABLES SEX YEAR SPORT MEDAL;
	TITLE "Frequency Procedure on Sex, Year, Sport and Medals won";
RUN;

PROC FREQ DATA = MYSASLIB.ATHLETE_EVENTS ORDER = FREQ;
	TABLES TEAM;
	TITLE "Frequency Procedure on Team from which the Athletes are participating";
RUN;
