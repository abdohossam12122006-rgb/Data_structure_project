CXX      ?= g++
CXXFLAGS ?= -std=c++17 -Wall -Wextra -Wpedantic -g
SANFLAGS ?= -fsanitize=address,undefined -fno-omit-frame-pointer

BUILD := build

.PHONY: all test demo san clean

all: test

# Plain build of the unit tests - must show zero warnings.
$(BUILD)/test_member1: member1/tests/test_member1.cpp member1/member1_snippet.cpp
	@mkdir -p $(BUILD)
	$(CXX) $(CXXFLAGS) $< -o $@

$(BUILD)/test_member1_san: member1/tests/test_member1.cpp member1/member1_snippet.cpp
	@mkdir -p $(BUILD)
	$(CXX) $(CXXFLAGS) $(SANFLAGS) $< -o $@

$(BUILD)/member1_demo: member1/member1_demo.cpp member1/member1_snippet.cpp
	@mkdir -p $(BUILD)
	$(CXX) $(CXXFLAGS) $< -o $@

$(BUILD)/member1_demo_san: member1/member1_demo.cpp member1/member1_snippet.cpp
	@mkdir -p $(BUILD)
	$(CXX) $(CXXFLAGS) $(SANFLAGS) $< -o $@

# Unit tests, normal build.
test: $(BUILD)/test_member1
	./$(BUILD)/test_member1

# Unit tests + demo under AddressSanitizer / UndefinedBehaviorSanitizer.
# LeakSanitizer runs at exit: any leaked Contact_GX or history node fails here.
san: $(BUILD)/test_member1_san $(BUILD)/member1_demo_san
	./$(BUILD)/test_member1_san
	./$(BUILD)/member1_demo_san > /dev/null

demo: $(BUILD)/member1_demo
	./$(BUILD)/member1_demo

clean:
	rm -rf $(BUILD)
