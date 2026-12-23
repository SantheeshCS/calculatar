# Flutter Calculator

A calculator for whole-number inputs. It supports addition, subtraction, multiplication, division, remainder, squares and cubes.

## Try it

Enter `7` and tap **x²** to get `49`. Clear the display and try `10 % 3 =` to get `1`. The `%` key calculates the remainder. Start a new calculation after a decimal result because the input parser expects integers.

## Run locally

Install Flutter and start an emulator or connect a device. Check the setup with `flutter doctor`, then run the following commands.

```sh
git clone https://github.com/SantheeshCS/calculatar.git
cd calculatar
flutter pub get
flutter run
```

The interface and state logic are in [lib/main.dart](lib/main.dart). See [pubspec.yaml](pubspec.yaml) for dependencies and SDK requirements.
