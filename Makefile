CC = cc
CFLAGS = -std=c11 -Wall -Wextra -O2
TARGET = cshortener
SRCS = $(wildcard src/*.c)
OBJS = $(SRCS:.c=.o)

.PHONY: all test clean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $(OBJS)

src/%.o: src/%.c
	$(CC) $(CFLAGS) -c -o $@ $<

test:
	@echo "no tests yet"

clean:
	rm -f $(TARGET) $(OBJS)
