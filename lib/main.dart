import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => MoodModel(),
      child: const MyApp(),
    ),
  );
}

// Mood Model - The "Brain" of our app
class MoodModel with ChangeNotifier {
  String _currentMood = 'happy';
  String get currentMood => _currentMood;
  
  // Get the emoji for the current mood
  String get moodEmoji {
    switch (_currentMood) {
      case 'happy':
        return '😊';
      case 'sad':
        return '😢';
      case 'excited':
        return '🎉';
      default:
        return '😊';
    }
  }
  
  // Get the background color for the current mood
  Color get moodColor {
    switch (_currentMood) {
      case 'happy':
        return Colors.yellow.shade200;
      case 'sad':
        return Colors.blue.shade200;
      case 'excited':
        return Colors.pink.shade200;
      default:
        return Colors.yellow.shade200;
    }
  }
  
  // Get the weather pattern for the current mood
  String get weatherPattern {
    switch (_currentMood) {
      case 'happy':
        return '☀️';
      case 'sad':
        return '🌧️';
      case 'excited':
        return '🌈';
      default:
        return '☀️';
    }
  }
  
  // Get the mood description
  String get moodDescription {
    switch (_currentMood) {
      case 'happy':
        return 'Sunny & Bright!';
      case 'sad':
        return 'Rainy & Cloudy';
      case 'excited':
        return 'Rainbow & Sparkles!';
      default:
        return 'Sunny & Bright!';
    }
  }

  void setHappy() {
    _currentMood = 'happy';
    notifyListeners();
  }

  void setSad() {
    _currentMood = 'sad';
    notifyListeners();
  }

  void setExcited() {
    _currentMood = 'excited';
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood Weather Toggle',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const MoodTogglePage(),
    );
  }
}

class MoodTogglePage extends StatelessWidget {
  const MoodTogglePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MoodModel>(
      builder: (context, moodModel, child) {
        return Scaffold(
          body: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  moodModel.moodColor,
                  moodModel.moodColor.withValues(alpha: 0.7),
                ],
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Title
                    const Text(
                      'Mood Weather',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            offset: Offset(2, 2),
                            blurRadius: 4,
                            color: Colors.black26,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Weather pattern
                    Text(
                      moodModel.weatherPattern,
                      style: const TextStyle(fontSize: 60),
                    ),
                    const SizedBox(height: 10),
                    
                    // Mood description
                    Text(
                      moodModel.moodDescription,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            offset: Offset(1, 1),
                            blurRadius: 2,
                            color: Colors.black26,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    
                    // Animated mood emoji
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.9),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Text(
                        moodModel.moodEmoji,
                        style: const TextStyle(fontSize: 80),
                      ),
                    ),
                    const SizedBox(height: 50),
                    
                    // Mood buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildMoodButton(
                          context,
                          'Happy',
                          '😊',
                          Colors.yellow,
                          () => moodModel.setHappy(),
                          moodModel.currentMood == 'happy',
                        ),
                        _buildMoodButton(
                          context,
                          'Sad',
                          '😢',
                          Colors.blue,
                          () => moodModel.setSad(),
                          moodModel.currentMood == 'sad',
                        ),
                        _buildMoodButton(
                          context,
                          'Excited',
                          '🎉',
                          Colors.pink,
                          () => moodModel.setExcited(),
                          moodModel.currentMood == 'excited',
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    
                    // Fun fact
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        _getMoodFact(moodModel.currentMood),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMoodButton(
    BuildContext context,
    String label,
    String emoji,
    Color color,
    VoidCallback onPressed,
    bool isSelected,
  ) {
    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: isSelected ? color : Colors.white.withValues(alpha: 0.8),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: isSelected ? color.withValues(alpha: 0.5) : Colors.black.withValues(alpha: 0.1),
                blurRadius: isSelected ? 15 : 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(35),
              onTap: onPressed,
              child: Center(
                child: Text(
                  emoji,
                  style: const TextStyle(fontSize: 30),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 12,
            shadows: const [
              Shadow(
                offset: Offset(1, 1),
                blurRadius: 2,
                color: Colors.black26,
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _getMoodFact(String mood) {
    switch (mood) {
      case 'happy':
        return 'Did you know? Happy people tend to live longer and have stronger immune systems! 🌟';
      case 'sad':
        return 'It\'s okay to feel sad sometimes. Remember, even rainbows need rain! 🌈';
      case 'excited':
        return 'Excitement releases dopamine - the same chemical that makes chocolate taste amazing! 🍫';
      default:
        return 'Your mood affects everything around you - even the weather! ⛅';
    }
  }
}