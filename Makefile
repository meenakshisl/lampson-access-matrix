# Makefile for Lampson's Access Matrix Implementation

CC = gcc
CFLAGS = -Wall -Wextra -std=c99 -g
TARGET = access_matrix
SOURCE = access_matrix.c

all: $(TARGET)

$(TARGET): $(SOURCE)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCE)

clean:
	rm -f $(TARGET) access_matrix.dat access_log.txt

run: $(TARGET)
	./$(TARGET)

test: $(TARGET)
	@echo "Running with test cases..."
	./$(TARGET)

.PHONY: all clean run test
