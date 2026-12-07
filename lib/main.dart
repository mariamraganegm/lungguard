import 'package:flutter/material.dart';
import 'package:lungGuard/screens/login_screen.dart';
import 'package:lungGuard/screens/on_boarding.dart';
import 'package:lungGuard/screens/signup_screen.dart';
import 'package:lungGuard/screens/splash_screen.dart';
import 'package:provider/provider.dart';
import 'core/provider/app_config_provider.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'l10n/app_localizations.dart';

void main(){
runApp(ChangeNotifierProvider
(create: (context) => AppConfigProvider() ,
child: MyApp()));
}
class MyApp extends StatelessWidget{
@override
Widget build(BuildContext context) {
var provider = Provider.of<AppConfigProvider>(context);
return MaterialApp(
debugShowCheckedModeBanner: false,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  locale: Locale(provider.appLanguage),
  supportedLocales: AppLocalizations.supportedLocales,
themeMode: provider.themeMode,
theme: AppTheme(LightAppColors()).theme,
darkTheme: AppTheme(DarkAppColors()).theme,
routes: {
SplashScreen.routName: (_) => SplashScreen(
appColors: provider.themeMode == ThemeMode.dark
? const DarkAppColors()
    : const LightAppColors(),
),
OnboardingScreen.routName:(_)=>OnboardingScreen(
appColors: provider.themeMode == ThemeMode.dark
? const DarkAppColors()
    : const LightAppColors(),),
  LoginScreen.routName: (_) => LoginScreen(
    appColors: provider.themeMode == ThemeMode.dark
        ? const DarkAppColors()
        : const LightAppColors(),
  ),
  SignupScreen.routName: (_) => SignupScreen(
    appColors: provider.themeMode == ThemeMode.dark
        ? const DarkAppColors()
        : const LightAppColors(),
  ),
},
initialRoute: SplashScreen.routName,
);

}
}

