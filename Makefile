CXX := g++
CC := gcc

INCLUDES := -Ilibs/include -Iinclude
CXXFLAGS := -std=c++17 -Wall -Wextra $(INCLUDES) -MMD -MP
CFLAGS := $(INCLUDES) -MMD -MP

BUILD := build
TARGET := $(BUILD)/app

SRCS_CXX := $(shell find src -name '*.cpp')
SRCS_C := libs/lib/glad/glad.c \
		  libs/lib/stb/std_image.c

OBJS := $(SRCS_CXX:%.cpp=$(BUILD)/%.o) $(SRCS_C:%.c=$(BUILD)/%.o)
DEPS := $(OBJS:.o=.d)

ifeq ($(OS),Windows_NT)
    LDFLAGS := -Llibs/lib/glfw -lglfw3 -lopengl32 -lgdi32
    TARGET := $(TARGET).exe
else
    LDFLAGS := -lglfw -lGL -ldl -lpthread
endif

-include $(DEPS)



.PHONY: clean build run

build: $(TARGET)

$(TARGET): $(OBJS)
	@$(CXX) $(OBJS) -o $@ $(LDFLAGS)

$(BUILD)/%.o: %.cpp
	@mkdir -p $(dir $@)
	@$(CXX) $(CXXFLAGS) -c $< -o $@

$(BUILD)/%.o: %.c
	@mkdir -p $(dir $@)
	@$(CC) $(CFLAGS) -c $< -o $@

run: build
	@./$(TARGET)

clean:
	@rm -rf $(BUILD) $(TARGET)
