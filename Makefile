CC ?= gcc
CFLAGS ?= -Wall
FONTES = src/analise_sintatica.tab.c src/lex.yy.c estruturas/hash_table.c estruturas/arvore.c

compiler: src/analise_sintatica.y src/analise_lexica.l $(wildcard estruturas/*)
	bison -d src/analise_sintatica.y -o src/analise_sintatica.tab.c
	flex -o src/lex.yy.c src/analise_lexica.l
	$(CC) $(CFLAGS) $(FONTES) -o $@
	mkdir -p arvores_geradas

clean:
	rm -rf arvores_geradas compiler src/lex.yy.c src/analise_sintatica.tab.*

.PHONY: clean
