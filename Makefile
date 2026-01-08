#C compiler and flags
CC = gcc
CFLAGS = -Wall -Wextra -g

#Default target
all: calc

#Link object files
main.o: main.c
	$(CC) -c $(CFLAGS) -o main.o main.c

math.o: math.c
	$(CC) -c $(CFLAGS) -o math.o math.c

calc: main.o math.o
	$(CC) $(CFLAGS) -o calc main.o math.o 

#Clean target
clean:
	rm -f calc *.o

#Run
run: calc
	./calc