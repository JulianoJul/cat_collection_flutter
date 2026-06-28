.PHONY: build run clean analyze test get doctor apkg combine commit push github

build:
	flutter build apk --release

run:
	flutter run

clean:
	flutter clean
	rm -rf build/
	rm -f combined.txt

analyze:
	flutter analyze

test:
	flutter test

get:
	flutter pub get

doctor:
	flutter doctor

apkg:
	flutter build apk --release

combine:
	{ \
	  echo "=== pubspec.yaml ===" && cat pubspec.yaml && \
	  echo "=== analysis_options.yaml ===" && cat analysis_options.yaml && \
	  for f in lib/**/*.dart lib/*.dart; do [ -f "$$f" ] && echo "=== $$f ===" && cat "$$f"; done && \
	  echo "=== test/widget_test.dart ===" && cat test/widget_test.dart; \
	} > combined.txt
	@echo "combined.txt generado"

commit:
	git add -A
	git commit -m "$(msg)"

push:
	git push

github: commit push
