import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/card.dart';

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const HeaderSection(),
            const HeroSection(),
            const ServicesSection(),
          ],
        ),
      ),
    );
  }
}

class HeaderSection extends StatelessWidget {
  const HeaderSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.secondary2,
      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset('assets/images/LOGO.png', height: 40), 
              const SizedBox(width: 10),
              const Text("Arame Dieng.", style: TextStyle(color: AppColors.primary, fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
          Row(
            children: [
              navLink("Home", isSelected: true),
              navLink("Services"),
              navLink("Projects"),
              navLink("Contact"),
            ],
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white, 
              foregroundColor: const Color.fromRGBO(110, 78, 57, 1), 
            ),
            child: const Text("Contact Me"),
          ),
        ],
      ),
    );
  }

  Widget navLink(String text, {bool isSelected = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? AppColors.secondary1 : Colors.white,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          fontSize: 16,
        ),
      ),
    );
  }
}

class HeroSection extends StatelessWidget {
  const HeroSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(60),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color.fromRGBO(217, 165, 96, 1)),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text("Welcome to my portfolio!", style: TextStyle(color: AppColors.secondary1, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 20),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(fontSize: 54, fontWeight: FontWeight.bold, color: AppColors.textMain, fontFamily: 'Lato'),
                    children: [
                      const TextSpan(text: "I'm "),
                      TextSpan(text: "Arame Dieng,", style: TextStyle(color: AppColors.secondary1)), 
                      const TextSpan(text: "\nWeb & Mobile Developer\nbased in Senegal."),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  "As a recent Software Engineering graduate, I build efficient, user-friendly, and scalable web and mobile applications tailored to your digital needs.",
                  style: TextStyle(fontSize: 18, color: Colors.grey[700]),
                ),
                const SizedBox(height: 40),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      child: Row(
                        children: const [
                          Text("Download CV"), 
                          SizedBox(width: 10),
                          Icon(Icons.download, size: 20),
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        side: const BorderSide(color: AppColors.secondary2, width: 1), 
                      ),
                      child: const Text("Let's Talk"),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Expanded(
            flex: 1,
            child: Padding(
              padding: EdgeInsets.only(left: 60),
              child: AspectRatio(
                aspectRatio: 1,
                child: Placeholder(color: AppColors.secondary1), 
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ServicesSection extends StatelessWidget {
  const ServicesSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white, 
      padding: const EdgeInsets.all(60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("— Services", style: TextStyle(color: AppColors.secondary1, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: AppColors.textMain, fontFamily: 'Lato'),
                      children: [
                        const TextSpan(text: "Services "),
                        TextSpan(text: "I Provide", style: TextStyle(color: AppColors.secondary1)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Expanded(
                child: PortfolioCard(
                  icon: Icon(Icons.devices, size: 40, color: AppColors.secondary2),
                  title: "Mobile Development",
                  description: "Building smooth cross-platform applications for Android and iOS, focused on high performance and clean UI design.",
                ),
              ),
              SizedBox(width: 30),
              Expanded(
                child: PortfolioCard(
                  icon: Icon(Icons.web, size: 40, color: AppColors.secondary2),
                  title: "Web Development",
                  description: "Creating modern, fast, and fully responsive websites that provide seamless user experiences across all screen sizes.",
                ),
              ),
              SizedBox(width: 30),
              Expanded(
                child: PortfolioCard(
                  icon: Icon(Icons.dashboard_customize, size: 40, color: AppColors.secondary2),
                  title: "API Integration",
                  description: "Connecting frontend interfaces securely with database solutions and third-party web services to deliver dynamic functionalities.",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}