.PHONY: clean init init-global build install uninstall run

clean:
	rm -rf build

init: clean
	mkdir -p build
	{ cd build && cmake .. -DCMAKE_INSTALL_PREFIX=$$HOME/.local; }

init-global: clean
	mkdir -p build
	{ cd build && cmake .. -DCMAKE_INSTALL_PREFIX=/usr; }

build:
	{ cd build && make && cp compile_commands.json ..; }

install:
	{ cd build && make install; }

uninstall:
	{ cd build && make uninstall; }

run:
	QML_IMPORT_PATH="$$HOME/.local/lib/qml:$$HOME/.local/lib64/qml:$$QML_IMPORT_PATH" plasmoidviewer -a site.someones.qml_cpp_boilerplate_counter

