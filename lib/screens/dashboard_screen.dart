import 'package:flutter/material.dart';

import '../services/blockchain_service.dart';
import '../services/storage_service.dart';

import 'home_screen.dart';
import 'vote_screen.dart';

class DashboardScreen extends StatefulWidget {

  final String voterId;

  const DashboardScreen({

    super.key,

    required this.voterId,
  });

  @override
  State<DashboardScreen> createState() =>
      _DashboardScreenState();
}

class _DashboardScreenState
    extends State<DashboardScreen>

    with SingleTickerProviderStateMixin {

  bool isSessionValid = false;

  bool blockchainSecure = true;

  bool alreadyVoted = false;

  late AnimationController
      animationController;

  late Animation<double>
      fadeAnimation;

  @override
  void initState() {

    super.initState();

    animationController =
        AnimationController(

      vsync: this,

      duration:
          const Duration(
        milliseconds: 1200,
      ),
    );

    fadeAnimation =
        CurvedAnimation(

      parent: animationController,

      curve: Curves.easeInOut,
    );

    animationController.forward();

    validateSession();

    loadSecurityData();
  }

  void loadSecurityData() {

    blockchainSecure =
        BlockchainService
            .validateBlockchain();

    alreadyVoted =
        StorageService
            .hasAlreadyVoted(
      widget.voterId,
    );

    setState(() {});
  }

  void validateSession() {

    String loggedInUser =
        StorageService
            .getLoggedInUser();

    if (loggedInUser.isEmpty) {

      WidgetsBinding.instance
          .addPostFrameCallback((_) {

        if (!mounted) return;

        Navigator.pushAndRemoveUntil(

          context,

          MaterialPageRoute(

            builder: (context) =>
                const HomeScreen(),
          ),

          (route) => false,
        );
      });

      return;
    }

    setState(() {

      isSessionValid = true;
    });
  }

  Future<void> logout() async {

    await StorageService.logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(

      context,

      MaterialPageRoute(

        builder: (context) =>
            const HomeScreen(),
      ),

      (route) => false,
    );
  }

  Widget buildCard({

    required String title,

    required IconData icon,

    required Color color,

  }) {

    return FadeTransition(

      opacity: fadeAnimation,

      child: Container(

        margin:
            const EdgeInsets.only(
          bottom: 20,
        ),

        padding:
            const EdgeInsets.all(20),

        decoration: BoxDecoration(

          color: Colors.white10,

          borderRadius:
              BorderRadius.circular(
            20,
          ),

          boxShadow: [

            BoxShadow(

              color: color.withValues(
                alpha: 0.3,
              ),

              blurRadius: 10,

              spreadRadius: 1,
            ),
          ],
        ),

        child: Row(

          children: [

            CircleAvatar(

              radius: 30,

              backgroundColor: color,

              child: Icon(

                icon,

                color: Colors.white,

                size: 30,
              ),
            ),

            const SizedBox(width: 20),

            Expanded(

              child: Text(

                title,

                style: const TextStyle(

                  color: Colors.white,

                  fontSize: 22,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {

    animationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    if (!isSessionValid) {

      return const Scaffold(

        backgroundColor:
            Color(0xFF081428),

        body: Center(

          child:
              CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(

      backgroundColor:
          const Color(0xFF081428),

      appBar: AppBar(

        backgroundColor:
            Colors.deepPurple,

        title: const Text(
          "Dashboard",
        ),

        automaticallyImplyLeading:
            false,

        actions: [

          IconButton(

            onPressed: logout,

            icon: const Icon(
              Icons.logout,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(20),

        child: FadeTransition(

          opacity: fadeAnimation,

          child: Column(

            children: [

              const SizedBox(height: 20),

              buildCard(

                title:
                    "Logged In Successfully",

                icon:
                    Icons.verified_user,

                color: Colors.green,
              ),

              buildCard(

                title: blockchainSecure

                    ? "Blockchain Secure"

                    : "Blockchain Tampered",

                icon: blockchainSecure

                    ? Icons.security

                    : Icons.warning,

                color: blockchainSecure

                    ? Colors.green

                    : Colors.red,
              ),

              buildCard(

                title:
                    "Face Verification Passed",

                icon: Icons.face,

                color: Colors.blue,
              ),

              buildCard(

                title: alreadyVoted

                    ? "Vote Already Cast"

                    : "Eligible To Vote",

                icon: alreadyVoted

                    ? Icons.lock

                    : Icons.how_to_vote,

                color: alreadyVoted

                    ? Colors.orange

                    : Colors.green,
              ),

              Container(

                width: double.infinity,

                padding:
                    const EdgeInsets.all(
                  20,
                ),

                decoration: BoxDecoration(

                  color:
                      Colors.deepPurple,

                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                ),

                child: Column(

                  children: [

                    const Text(

                      "Logged In Voter ID",

                      style: TextStyle(

                        color:
                            Colors.white70,

                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(

                      widget.voterId,

                      textAlign:
                          TextAlign.center,

                      style:
                          const TextStyle(

                        color: Colors.white,

                        fontSize: 24,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(

                width: double.infinity,
                height: 60,

                child: ElevatedButton(

                  style:
                      ElevatedButton.styleFrom(

                    backgroundColor:
                        alreadyVoted

                            ? Colors.grey

                            : Colors.deepPurple,
                  ),

                  onPressed:
                      alreadyVoted

                          ? null

                          : () {

                              Navigator.push(

                                context,

                                MaterialPageRoute(

                                  builder:
                                      (context) =>
                                          VoteScreen(

                                    voterId:
                                        widget.voterId,
                                  ),
                                ),
                              );
                            },

                  child: Text(

                    alreadyVoted

                        ? "VOTE ALREADY CAST"

                        : "CAST SECURE VOTE",

                    style:
                        const TextStyle(

                      fontSize: 20,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}