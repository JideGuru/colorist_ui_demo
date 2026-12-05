import 'package:material_ui/material_ui.dart';

import '../../models/models.dart';
import '../utils/device.dart';
import '../widgets/chat_input.dart';
import '../widgets/color_display.dart';
import '../widgets/color_history.dart';
import '../widgets/color_info.dart';
import '../widgets/log_view.dart';
import '../widgets/messages_list.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({
    super.key,
    this.conversationState = ConversationState.idle,
    this.onColorSelected,
    required this.onSend,
  });

  final ConversationState conversationState;
  final ColorSelectionCallback? onColorSelected;
  final SendMessageCallback onSend;

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return SelectableRegion(
      selectionControls: materialTextSelectionControls,
      child: context.isPhone ? _phoneLayout() : _desktopLayout(),
    );
  }

  Widget _desktopLayout() => Scaffold(
    body: Row(
      children: [
        Expanded(child: _interactionPanel()),
        const VerticalDivider(width: 1, thickness: 1),
        Expanded(child: _logPanel()),
      ],
    ),
  );

  Widget _phoneLayout() => Scaffold(
    body: SafeArea(
      child: IndexedStack(
        index: _selectedTab,
        children: [_interactionPanel(), _logPanel()],
      ),
    ),
    bottomNavigationBar: NavigationBar(
      selectedIndex: _selectedTab,
      onDestinationSelected: (index) => setState(() => _selectedTab = index),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.chat_bubble_outline),
          label: 'Chat',
        ),
        NavigationDestination(icon: Icon(Icons.info_outline), label: 'Log'),
      ],
    ),
  );

  Widget _interactionPanel() => _panel(
    spacing: context.responsive(phone: 12, desktop: 16),
    children: [
      const ColorDisplay(),
      const ColorInfo(),
      ColorHistory(onColorSelected: widget.onColorSelected),
      const Expanded(child: MessagesList()),
    ],
    footer: ChatInput(
      conversationState: widget.conversationState,
      onSend: widget.onSend,
    ),
  );

  Widget _logPanel() => _panel(
    spacing: 8,
    children: [
      Text(
        'Interaction log',
        style: TextTheme.of(context).titleLarge,
        textAlign: context.isPhone ? TextAlign.center : TextAlign.start,
      ),
      const Expanded(child: LogView()),
    ],
  );

  Widget _panel({
    required double spacing,
    required List<Widget> children,
    Widget? footer,
  }) => Padding(
    padding: EdgeInsets.all(context.responsive(phone: 12, desktop: 16)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: spacing,
            children: children,
          ),
        ),
        ?footer,
      ],
    ),
  );
}
