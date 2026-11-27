TARGET = rapid_fire.prx

SOURCES = main.cpp
OBJS = $(SOURCES:.cpp=.o)

CXX = clang++
LD = ld.lld
CREATE_FSELF = $(OO_PS4_TOOLCHAIN)/bin/linux/create-fself

CXXFLAGS = -target x86_64-pc-freebsd12-elf -fPIC -funwind-tables \
           -I$(OO_PS4_TOOLCHAIN)/include \
           -I$(GOLDHEN_SDK)/include \
           -O2 -std=c++17

LDFLAGS = -m elf_x86_64 -pie --script $(OO_PS4_TOOLCHAIN)/link.x \
          --eh-frame-hdr -L$(OO_PS4_TOOLCHAIN)/lib \
          -L$(GOLDHEN_SDK)/lib \
          -lGoldHEN_Hook -lSceLibcInternal -lkernel -lScePad

all: $(TARGET)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(TARGET): $(OBJS)
	$(LD) $(LDFLAGS) $(OBJS) -o temp.elf
	$(CREATE_FSELF) -in=temp.elf --out=$(TARGET) --lib=$(TARGET)
	rm -f temp.elf $(OBJS)

clean:
	rm -f $(TARGET) $(OBJS) temp.elf
