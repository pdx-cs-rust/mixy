# Copyright © 2016 Bart Massey
# 
# [This program is licensed under the "MIT License"]
# Please see the file COPYING in the source distribution of
# this software for license terms.
# 
# Makefile for mixy: demonstration of calling
# statically-linked rust from C.


RUSTFLAGS = --crate-type=staticlib --emit=obj \
  -C overflow-checks=true -C panic=abort --edition=2024

# Optimized
#RUSTC = rustc -C opt-level=3
#CC = gcc -O3

# Debug
RUSTC = rustc -g
CC = gcc -g

OBJS = cy.o rusty.o

mixy: $(OBJS)
	$(CC) $(CFLAGS) -o mixy $(OBJS) $(LIBS)

rusty.o: Makefile rusty.rs
	$(RUSTC) $(RUSTFLAGS) rusty.rs

cy.o: Makefile

clean:
	-rm -f mixy $(OBJS)
