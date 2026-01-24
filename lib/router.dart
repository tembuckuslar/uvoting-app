import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// SCREEN IMPORTS
import 'package:uvoting_app/screens/dashboard_screen.dart';
import 'package:uvoting_app/screens/sign_up_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/election_screen.dart';
import 'screens/election_detailed_screen.dart';
import 'screens/candidate_screen.dart';
import 'screens/verify_identity_screen.dart';
import 'screens/face_scan_screen.dart';
import 'screens/vote_confirmation_screen.dart';
import 'screens/already_vote_screen.dart';
import 'screens/result_screen.dart';

// ADMIN SCREEN IMPORTS
import 'admin_screens/admin_login.dart';
import 'admin_screens/admin_dashboard.dart';
import 'admin_screens/manage_position_screen.dart';
import 'admin_screens/add_candidate_screen.dart';
import 'admin_screens/election_control_screen.dart';
import 'admin_screens/results _screen.dart'; // Note: Ensure this filename doesn't actually have a space in your folder
import 'admin_screens/final_results_screen.dart';

final router = GoRouter(
  initialLocation: '/election',
  routes: [
    // --- USER / VOTER ROUTES ---
    GoRoute(path: '/welcome', builder: (ctx, st) => const WelcomeScreen()),
    GoRoute(path: '/login', builder: (ctx, st) => const LoginScreen()),
    GoRoute(path: '/voter/signup', builder: (ctx, st) => const SignUpScreen()),
    GoRoute(path: '/dashboard', builder: (ctx, st) => const UserDashboardScreen()),
    GoRoute(path: '/elections', builder: (ctx, st) => const ElectionsScreen()),

    GoRoute(
      path: '/election/:id',
      builder: (ctx, st) {
        final id = st.pathParameters['id']!;
        // You would typically fetch the election details here or pass the ID
        final election = {"id": id, "title": "Election $id", "status": "ACTIVE"};
        return ElectionDetailScreen(election: Map<String, String>.from(election));
      },
    ),

    GoRoute(
      path: '/candidate/:name',
      builder: (ctx, st) => CandidateScreen(candidate: st.pathParameters['name']!),
    ),

    GoRoute(
      path: '/verify/:name',
      builder: (ctx, st) => VerifyIdentityScreen(candidate: st.pathParameters['name']!),
    ),

    GoRoute(
      path: '/face/:name',
      builder: (ctx, st) => FaceScanScreen(candidate: st.pathParameters['name']!),
    ),

    GoRoute(path: '/confirm', builder: (ctx, st) => const VoteConfirmationScreen()),
    GoRoute(path: '/already-voted', builder: (ctx, st) => const AlreadyVoteScreen()),

    GoRoute(
      path: '/results/:id',
      builder: (ctx, st) => ResultsScreen(electionId: st.pathParameters['id']!),
    ),

    // --- ADMIN ROUTES ---
    GoRoute(path: '/admin/login', builder: (ctx, st) => const AdminLoginScreen()),
    GoRoute(path: '/admin/dashboard', builder: (ctx, st) => const AdminDashboardScreen()),

    GoRoute(
      path: '/admin/position',
      builder: (context, state) => const ManagePositionsScreen(),
    ),

    // FIXED: Path now correctly points to AddCandidateScreen
    GoRoute(
      path: '/admin/add-candidate',
      builder: (context, state) => const AddCandidateScreen(),
    ),

    GoRoute(
      path: '/admin/control/:id',
      builder: (context, state) {
        final electionId = state.pathParameters['id']!;
        return ElectionControlScreen(electionId: electionId);
      },
    ),

    // Result view for Admins
    GoRoute(
      path: '/admin/result/:id',
      builder: (context, state) {
        final electionId = state.pathParameters['id']!;
        return ResultScreen(electionId: electionId);
      },
    ),

    // Final official tally for Admins
    GoRoute(
      path: '/admin/final-results/:id',
      builder: (ctx, st) => FinalResultsScreen(electionId: st.pathParameters['id']!),
    ),
  ],
);



