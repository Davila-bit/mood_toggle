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
  
  // Challenge 2: Mood Counter
  final Map<String, int> _moodCounts = {
    'happy': 0,
    'sad': 0,
    'excited': 0,
  };
  Map<String, int> get moodCounts => Map.from(_moodCounts);
  
  // Challenge 3: Mood History
  final List<String> _moodHistory = [];
  List<String> get moodHistory => List.from(_moodHistory);
  
  // Bonus: Theme management
  bool _isDarkTheme = false;
  bool get isDarkTheme => _isDarkTheme;
  
  // Get the emoji for the current mood
  String get moodEmoji {
    switch (_currentMood) {
      case 'happy':
        return '😊';
      case 'sad':
        return '😢';
      case 'excited':
        return '🎉';
      case 'random':
        return '🤪';
      default:
        return '😊';
    }
  }
  
  // Challenge 1: Updated background colors
  Color get moodColor {
    switch (_currentMood) {
      case 'happy':
        return Colors.yellow.shade300;
      case 'sad':
        return Colors.blue.shade300;
      case 'excited':
        return Colors.orange.shade300;
      case 'random':
        return Colors.purple.shade300;
      default:
        return Colors.yellow.shade300;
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
      case 'random':
        return '⚡';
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
      case 'random':
        return 'Surprise & Chaos!';
      default:
        return 'Sunny & Bright!';
    }
  }
  
  // Get theme-aware text color
  Color get textColor {
    return _isDarkTheme ? Colors.white : Colors.black87;
  }
  
  // Get theme-aware card color
  Color get cardColor {
    return _isDarkTheme ? Colors.grey.shade800 : Colors.white;
  }

  void _updateMood(String mood) {
    _currentMood = mood;
    
    // Update counter
    _moodCounts[mood] = (_moodCounts[mood] ?? 0) + 1;
    
    // Update history (keep only last 3)
    _moodHistory.insert(0, mood);
    if (_moodHistory.length > 3) {
      _moodHistory.removeLast();
    }
    
    notifyListeners();
  }

  void setHappy() {
    _updateMood('happy');
  }

  void setSad() {
    _updateMood('sad');
  }

  void setExcited() {
    _updateMood('excited');
  }
  
  // Challenge 4: Random Mood Generator
  void setRandom() {
    final random = DateTime.now().millisecondsSinceEpoch % 3;
    switch (random) {
      case 0:
        _updateMood('happy');
        break;
      case 1:
        _updateMood('sad');
        break;
      case 2:
        _updateMood('excited');
        break;
    }
  }
  
  // Bonus: Theme toggle
  void toggleTheme() {
    _isDarkTheme = !_isDarkTheme;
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
          appBar: AppBar(
            title: Text(
              'Mood Weather',
              style: TextStyle(
                color: moodModel.textColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
            actions: [
              IconButton(
                onPressed: moodModel.toggleTheme,
                icon: Icon(
                  moodModel.isDarkTheme ? Icons.light_mode : Icons.dark_mode,
                  color: moodModel.textColor,
                ),
              ),
            ],
          ),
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
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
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
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: moodModel.textColor,
                        shadows: [
                          Shadow(
                            offset: const Offset(1, 1),
                            blurRadius: 2,
                            color: Colors.black.withValues(alpha: 0.3),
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
                        color: moodModel.cardColor.withValues(alpha: 0.9),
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
                          Colors.orange,
                          () => moodModel.setExcited(),
                          moodModel.currentMood == 'excited',
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    
                    // Random mood button
                    _buildRandomButton(context, moodModel),
                    const SizedBox(height: 30),
                    
                    // Challenge 2: Mood Counter
                    _buildMoodCounter(moodModel),
                    const SizedBox(height: 20),
                    
                    // Challenge 3: Mood History
                    _buildMoodHistory(moodModel),
                    const SizedBox(height: 20),
                    
                    // Fun fact
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: moodModel.cardColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: moodModel.cardColor.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        _getMoodFact(moodModel.currentMood),
                        style: TextStyle(
                          color: moodModel.textColor,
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

  // Challenge 4: Random Mood Button
  Widget _buildRandomButton(BuildContext context, MoodModel moodModel) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.purple.shade400, Colors.pink.shade400],
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: moodModel.setRandom,
          child: const Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '🤪',
                  style: TextStyle(fontSize: 24),
                ),
                SizedBox(width: 10),
                Text(
                  'Random Mood Surprise!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Challenge 2: Mood Counter Widget
  Widget _buildMoodCounter(MoodModel moodModel) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: moodModel.cardColor.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: moodModel.cardColor.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
        child: Column(
        children: [
            Text(
            'Mood Statistics',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: moodModel.textColor,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildCounterItem('😊', 'Happy', moodModel.moodCounts['happy'] ?? 0, moodModel.textColor),
              _buildCounterItem('😢', 'Sad', moodModel.moodCounts['sad'] ?? 0, moodModel.textColor),
              _buildCounterItem('🎉', 'Excited', moodModel.moodCounts['excited'] ?? 0, moodModel.textColor),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCounterItem(String emoji, String label, int count, Color textColor) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 24)),
        const SizedBox(height: 5),
        Text(
          count.toString(),
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: textColor.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }

  // Challenge 3: Mood History Widget
  Widget _buildMoodHistory(MoodModel moodModel) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: moodModel.cardColor.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: moodModel.cardColor.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            'Recent Moods',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: moodModel.textColor,
            ),
          ),
          const SizedBox(height: 15),
          if (moodModel.moodHistory.isEmpty)
            Text(
              'No history yet',
              style: TextStyle(
                color: moodModel.textColor.withValues(alpha: 0.6),
                fontStyle: FontStyle.italic,
              ),
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: moodModel.moodHistory.map((mood) {
                String emoji = '';
                String label = '';
                switch (mood) {
                  case 'happy':
                    emoji = '😊';
                    label = 'Happy';
                    break;
                  case 'sad':
                    emoji = '😢';
                    label = 'Sad';
                    break;
                  case 'excited':
                    emoji = '🎉';
                    label = 'Excited';
                    break;
                }
                return Column(
                  children: [
                    Text(emoji, style: const TextStyle(fontSize: 24)),
                    const SizedBox(height: 5),
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 12,
                        color: moodModel.textColor.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
        ],
      ),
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
      case 'random':
        return 'Surprise! Random moods keep life interesting and help us discover new feelings! 🎲';
      default:
        return 'Your mood affects everything around you - even the weather! ⛅';
    }
  }
}