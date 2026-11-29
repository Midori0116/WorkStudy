/* mock input tables a and b for the LEFT JOIN comparison */
data a;
  input id sex $ age;
  datalines;
1 M 20
2 F 31
3 F 45
4 M 52
;
run;
data b;
  input id key sex $ age;
  datalines;
1 10 M 20
2 20 F 31
3 10 F 45
;
run;

/*　LEFT JOINと条件指定の場合  */
/* https://www.youtube.com/watch?v=6_XTzoSUazo */
/*　and */
proc sql;
select * from a
left join b 
on a.id=b.id
and b.key =10; /*  本物のleftjoin */
quit;

/* where */
proc sql;
select * from a
left join b 
on a.id=b.id
/* ↑が先に実行された　↓上の結果をもっとにWHERE */
WHERE b.key =10;
quit;
