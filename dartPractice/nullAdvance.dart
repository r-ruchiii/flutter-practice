// Task 1: ?.
// String? city = 'Panipat';
// String? state;
// - Print city?.length and state?.length. What prints for each?
// - Print city?.toUpperCase() and state?.toUpperCase().

// Task 2: ?. + ??
// Print the length of state, but show 0 instead of null. Use one line with ?. and ??.

// Task 3: ??=
// String? theme;
// String? language = 'Hindi';
// - Use ??= to give theme the default 'Light'.
// - Use ??= to give language the default 'English'.
// - Print both. Which one changed, and why?

// Task 4: late 💥
// Outside main (at the top of the file), write:
// late String userName;
// - In main, first try print(userName); before filling it. Run it and read the error.
// - Then fix it: fill userName = 'Ruchi'; before the print.

// Task 5: Real-app style ⭐
// Write a function:
// String formatName(String? name) => ...
// It should return the name in UPPERCASE, or 'GUEST' if the name is null. Make it one line using ?. and ??.
// print(formatName('ruchi'));   // RUCHI
// print(formatName(null));      // GUEST

late String userName;

String formatName(String? name) => name?.toUpperCase() ?? 'GUEST';

void main(){
  String? city = 'Panipat';
  String? state;
  String? theme;
  String? language = 'Hindi';

  print(city?.length);
  print(state?.length);
  print(city?.toUpperCase());
  print(state?.toUpperCase());

  print(state?.length ?? 0);

  print(theme);
  theme ??= 'Light';
  print(theme);
  print(language);
  language ??= 'English';
  print(language);

  userName = 'Ruchi';
  print(userName);

  print(formatName('ruchi'));
  print(formatName(null));

}