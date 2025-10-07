import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nexus_ai_pro/src/common/utils/constants.dart';
import 'package:nexus_ai_pro/src/common/widgets/custom_app_bar.dart';
import 'package:nexus_ai_pro/src/features/stem_learning/models/stem_topic.dart';

class StemDetailScreen extends StatelessWidget {
  final String topicId;

  const StemDetailScreen({super.key, required this.topicId});

  @override
  Widget build(BuildContext context) {
    final StemTopic? topic = AppConstants.dummyStemTopics
        .map((data) => StemTopic.fromMap(data))
        .firstWhere((t) => t.id == topicId, orElse: () => StemTopic(id: '', title: 'Unknown Topic', description: 'N/A', difficulty: 'N/A'));

    if (topic?.id == '') {
      return Scaffold(
        appBar: const CustomAppBar(title: 'Topic Not Found'),
        body: Center(
          child: Text(
            'The requested STEM topic could not be found.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      );
    }

    return Scaffold(
      appBar: CustomAppBar(
        title: topic!.title,
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () {
              // TODO: Implement PDF download logic
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Downloading PDF for this topic... (Not implemented)')),
              );
            },
            tooltip: 'Download PDF',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(topic.title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Chip(
              label: Text(topic.difficulty),
              backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              labelStyle: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              topic.description,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            Text('Illustrations:', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            // Placeholder for picture illustration
            Center(
              child: Container(
                height: 200,
                width: double.infinity,
                color: Colors.grey[300],
                alignment: Alignment.center,
                child: Icon(Icons.image, size: 80, color: Colors.grey[600]),
              ),
            ),
            const SizedBox(height: 16),
            Text('More detailed content and interactive elements would go here.', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                // Simulate navigation back or to another related topic
                context.pop();
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('Back to STEM Topics'),
            ),
          ],
        ),
      ),
    );
  }
}