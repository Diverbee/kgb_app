import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import 'package:kgb/constant/config.dart';
import 'package:kgb/constant/generate_route.dart';
import 'package:kgb/localization/localizations.dart';
import 'package:kgb/provider/auth_provider.dart';
import 'package:kgb/provider/language_provider.dart';
import 'package:kgb/provider/theme_provider.dart';
import 'package:kgb/theme/theme.dart';
import 'package:provider/provider.dart';

void main() async {
  await initHiveForFlutter();
  WidgetsFlutterBinding.ensureInitialized();
  await initialize();
  AppLanguageProvider appLanguage = AppLanguageProvider();
  await appLanguage.fetchLocale();
  final HttpLink httpLink = HttpLink(ConnectionConfig.api, defaultHeaders: {
    "Accept-Language": getStringAsync("language_code", defaultValue: "mn"),
  });

  final AuthLink authLink = AuthLink(
    getToken: () async {
      final token = getStringAsync("token");
      return 'JWT $token';
    },
  );

  final Link link = authLink.concat(httpLink);

  ValueNotifier<GraphQLClient> client = ValueNotifier(
    GraphQLClient(
      link: link,
      cache: GraphQLCache(store: HiveStore()),
    ),
  );

  // TODO add aditional header that contains laungage it is in
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then(
    (value) => runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => appLanguage),
          // TODO need more debug on theme provider and language provider
          //! in theory there might be intresting interaction / after setting page completed /
          ChangeNotifierProvider(create: (_) => ThemeProvider())
        ],
        child: GraphQLProvider(
          client: client,
          child: const MyApp(),
        ),
      ),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    context.read<ThemeProvider>().fetchTheme(context);
    return Consumer<AppLanguageProvider>(
      builder: (languageContext, languageValue, languageChild) {
        return Consumer<ThemeProvider>(
          builder: (themeContext, themeValue, themeChild) {
            return MaterialApp(
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: const [
                Locale('mn'),
                Locale('ko'),
                Locale('en'),
              ],
              locale: languageValue.appLocal,
              // initialRoute: AppRoutes.signIn,
              debugShowCheckedModeBanner: false,
              onGenerateRoute: RouteGenerator.generateRoute,
              title: (''),
              themeMode: themeValue.currentTheme,
              theme: SKThemes.light,
              darkTheme: SKThemes.dark,
            );
          },
        );
      },
    );
  }
}

//TODO use different type of font on languages

TextTheme getTextThemeForLocale(Locale locale) {
  switch (locale.languageCode) {
    case 'mn':
      return ThemeData.light().textTheme.apply(
            fontFamily: 'MongolianFont',
          );
    case 'ko':
      return ThemeData.light().textTheme.apply(
            fontFamily: 'KoreanFont',
          );
    case 'en':
    default:
      return ThemeData.light().textTheme.apply(
            fontFamily: 'EnglishFont',
          );
  }
}
