import 'package:go_router/go_router.dart';


import '../../features/chat/chat_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/pdf/pdf_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/memory/memory_screen.dart';



final GoRouter appRouter = GoRouter(


  initialLocation: '/splash',



  routes: [




    GoRoute(

      path: '/splash',

      builder: (context, state) =>
          const SplashScreen(),

    ),





    GoRoute(

      path: '/',

      builder: (context, state) =>
          const HomeScreen(),

    ),





    GoRoute(

      path: '/chat',

      builder: (context, state) =>
          const ChatScreen(),

    ),





    GoRoute(

      path: '/pdf',

      builder: (context, state) =>
          const PdfScreen(),

    ),





    // AI MEMORY SCREEN

    GoRoute(

      path: '/memory',

      builder: (context, state) =>
          const MemoryScreen(),

    ),





  ],


);