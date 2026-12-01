import 'package:material_ui/material_ui.dart';
import '../../online/fishing_chat.dart';
import '../design.dart';

/// Short-lived text feed, independent of the map's frame ticker.
class FishingChatNotice extends StatelessWidget {
  const FishingChatNotice({super.key, required this.chat});
  final FishingChat chat;

  @override
  Widget build(BuildContext context) => IgnorePointer(
      child: AnimatedBuilder(
          animation: chat,
          builder: (context, _) => Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final message in chat.notices)
                      Padding(
                          key: ValueKey(message.id),
                          padding: const EdgeInsets.only(bottom: DS.space6),
                          child: Text.rich(
                              TextSpan(children: [
                                TextSpan(
                                    text: '${message.name}: ',
                                    style: const TextStyle(
                                        color: DS.chatAccent,
                                        fontWeight: FontWeight.w700)),
                                TextSpan(text: message.text),
                              ]),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  color: DS.white,
                                  fontSize: DS.fontBody,
                                  height: 1.3,
                                  shadows: [
                                    Shadow(
                                        color: DS.chatChip,
                                        blurRadius: 3,
                                        offset: Offset(0, 1))
                                  ]))),
                  ])));
}
