import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nexus_ai_pro/src/common/utils/constants.dart';
import 'package:nexus_ai_pro/src/common/widgets/custom_app_bar.dart';
import 'package:nexus_ai_pro/src/features/stem_learning/models/stem_topic.dart';

class StemLearningScreen extends StatefulWidget {
  const StemLearningScreen({super.key});

  @override
  State<StemLearningScreen> createState() => _StemLearningScreenState();
}

class _StemLearningScreenState extends State<StemLearningScreen> {
  String? _selectedDifficulty;
  bool _researchMode = false;

  List<StemTopic> get _filteredTopics {
    List<StemTopic> topics = AppConstants.dummyStemTopics.map((data) => StemTopic.fromMap(data)).toList();

    if (_selectedDifficulty != null && _selectedDifficulty != 'All') {
      topics = topics.where((topic) => topic.difficulty == _selectedDifficulty).toList();
    }
    // Research mode logic would involve more complex filtering/searching in a real app
    return topics;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'STEM Learning'),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Filter by Difficulty:', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8.0,
                  children: [
                    FilterChip(
                      label: const Text('All'),
                      selected: _selectedDifficulty == null || _selectedDifficulty == 'All',
                      onSelected: (selected) {
                        setState(() {
                          _selectedDifficulty = selected ? 'All' : null;
                        });
                      },
                    ),
                    ...AppConstants.difficultyLevels.map((level) => FilterChip(
                          label: Text(level),
                          selected: _selectedDifficulty == level,
                          onSelected: (selected) {
                            setState(() {
                              _selectedDifficulty = selected ? level : null;
                            });
                          },
                        )),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Text('Research Mode', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(width: 8),
                    Switch(
                      value: _researchMode,
                      onChanged: (value) {
                        setState(() {
                          _researchMode = value;
                        });
                      },
                    ),
                    Tooltip(
                      message: 'Enables advanced search and deeper content exploration.',
                      child: Icon(Icons.info_outline, color: Theme.of(context).colorScheme.primary.withOpacity(0.7)),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text('Available Topics:', style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
          ),
          Expanded(
            child: _filteredTopics.isEmpty
                ? Center(
                    child: Text(
                      'No topics found for the selected criteria.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  )
                : ListView.builder(
                    itemCount: _filteredTopics.length,
                    itemBuilder: (context, index) {
                      final topic = _filteredTopics[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                        child: ListTile(
                          leading: const Icon(Icons.book, color: Colors.deepPurple),
                          title: Text(topic.title, style: Theme.of(context).textTheme.titleMedium),
                          subtitle: Text('${topic.difficulty} - ${topic.description}', maxLines: 2, overflow: TextOverflow.ellipsis),
                          trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                          onTap: () => context.go('/stem-learning/topic/${topic.id}'),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}