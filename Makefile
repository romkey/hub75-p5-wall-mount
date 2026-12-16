# Regenerate the prebuilt STLs:  make
# Override the binary if it isn't on your PATH, e.g. on macOS:
#   make OPENSCAD=/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD
OPENSCAD ?= openscad
SRC   := hub75_wall_mount.scad
PARTS := hanger hanger_mirrored cleat cleat_mirrored foot plate portal_hanger portal_mount plate_portal
STLS  := $(PARTS:%=stl/%.stl) stl/portal_hanger_left.stl stl/portal_mount_left.stl

all: $(STLS)

stl/%.stl: $(SRC)
	@mkdir -p stl
	$(OPENSCAD) --hardwarnings -D 'part="$*"' -o $@ $<

# the MatrixPortal parts for the panel's left-hand end
stl/portal_hanger_left.stl: $(SRC)
	@mkdir -p stl
	$(OPENSCAD) --hardwarnings -D 'part="portal_hanger"' -D 'portal_end="left"' -o $@ $<

stl/portal_mount_left.stl: $(SRC)
	@mkdir -p stl
	$(OPENSCAD) --hardwarnings -D 'part="portal_mount"' -D 'portal_end="left"' -o $@ $<

clean:
	rm -f $(STLS)

.PHONY: all clean
