import 'package:flutter/material.dart';
import 'package:nexus_ai_pro/src/common/widgets/custom_app_bar.dart';

class AppBuilderScreen extends StatefulWidget {
  const AppBuilderScreen({super.key});

  @override
  State<AppBuilderScreen> createState() => _AppBuilderScreenState();
}

class _AppBuilderScreenState extends State<AppBuilderScreen> {
  final TextEditingController _appNameController = TextEditingController();
  final TextEditingController _featuresController = TextEditingController();
  String _mockupUrl = ''; // Placeholder for generated mockup image URL
  bool _isLoading = false;

  void _generateMockupAndProject() async {
    if (_appNameController.text.isEmpty || _featuresController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter app name and desired features.')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _mockupUrl = ''; // Clear previous mockup
    });

    // Simulate API call for mockup and project generation
    await Future.delayed(const Duration(seconds: 4));

    setState(() {
      _mockupUrl = 'https://via.placeholder.com/300x500/A051D9/FFFFFF?text=Mockup+for+${_appNameController.text.replaceAll(' ', '+')}';
      _isLoading = false;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Mockup generated! Project files ready for download.')),
      );
    });
  }

  void _downloadProject() {
    if (_mockupUrl.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No project generated. Build an app first!')), 
      );
      return;
    }
    // TODO: Implement actual file download logic for APK/IPA and source code
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Downloading full app project (APK/IPA & Source)... (Not implemented)')),
    );
    print('Simulating download of app project for: ${_appNameController.text}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'App Builder'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Build your next mobile app with AI assistance.',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _appNameController,
              decoration: InputDecoration(
                labelText: 'App Name',
                hintText: 'e.g., "My Awesome Todo App"',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _featuresController,
              decoration: InputDecoration(
                labelText: 'Desired Features',
                hintText: 'e.g., "User authentication, task list, reminders, dark mode"',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _isLoading ? null : _generateMockupAndProject,
              icon: _isLoading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : const Icon(Icons.auto_awesome),
              label: Text(_isLoading ? 'Generating App & Mockup...' : 'Generate App & Mockup'),
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
            ),
            const SizedBox(height: 24),
            if (_isLoading) 
              Center(
                child: Column(
                  children: [
                    Text('Generating mockup and project files...', style: Theme.of(context).textTheme.bodyMedium),
                    const SizedBox(height: 16),
                    const CircularProgressIndicator(),
                  ],
                ),
              )
            else if (_mockupUrl.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Generated Mockup:', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  Center(
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          _mockupUrl,
                          height: 500,
                          fit: BoxFit.contain,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return SizedBox(
                              height: 500,
                              child: Center(
                                child: CircularProgressIndicator(
                                  value: loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                      : null,
                                ),
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) => Container(
                            height: 500,
                            color: Colors.grey[200],
                            child: const Center(child: Text('Failed to load mockup image')),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  OutlinedButton.icon(
                    onPressed: _downloadProject,
                    icon: const Icon(Icons.download),
                    label: const Text('Download Full App Project (APK/IPA)'),
                    style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}