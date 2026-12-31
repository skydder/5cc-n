CC        := gcc
CFLAGS    := -std=c17 -Wall -Wextra -O2 -Iinclude
TARGET    := 5cc
BUILD_DIR := build
SRCS      := $(wildcard src/*.c)
OBJS      := $(SRCS:src/%.c=$(BUILD_DIR)/%.o)

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(OBJS) -o $@

$(BUILD_DIR)/%.o: src/%.c
	mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -rf $(BUILD_DIR) $(TARGET)
