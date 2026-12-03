export 'fishing_chat_button.dart';
import 'dart:math' as math;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../../online/fishing_chat.dart';
import '../../online/fishing_sticker.dart';
import 'fishing_sticker_art.dart';
import 'game_surfaces.dart';
import '../design.dart';
import '../../l10n/app_language.dart';

/// Block/report menu in the chat panel's dark teal style.
Future<String?> showChatModerationMenu(
    BuildContext context, String name, Offset at) {
  final overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
  PopupMenuItem<String> item(
          String value, IconData icon, String label, Color color) =>
      PopupMenuItem(
          value: value,
          height: 38,
          padding: const EdgeInsets.symmetric(horizontal: DS.spaceMd),
          child: Row(children: [
            Icon(icon, size: 17, color: color),
            const SizedBox(width: DS.spaceSm),
            Flexible(
                child: Text(label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: color,
                        fontSize: DS.fontBody,
                        fontWeight: FontWeight.w700))),
          ]));
  return showMenu<String>(
      context: context,
      position: RelativeRect.fromRect(
          at & const Size(1, 1), Offset.zero & overlay.size),
      color: DS.chatGlass,
      elevation: 3,
      constraints: const BoxConstraints(minWidth: 150, maxWidth: 210),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DS.radiusMd),
          side: const BorderSide(color: DS.chatLine)),
      items: [
        item('block', Icons.block_rounded, l10n.fishBlock(name), DS.chatText),
        item('report', Icons.flag_rounded, l10n.fishReport, DS.chatError),
      ]);
}

class FishingChatPanel extends StatefulWidget {
  const FishingChatPanel(
      {super.key,
      required this.chat,
      required this.name,
      required this.cat,
      required this.partner,
      required this.onReconnect});
  final FishingChat chat;
  final String Function() name;

  /// Breed id of the local cat, for its own stickers.
  final String cat;

  /// Uid of a friend close enough for a two-cat sticker, or null.
  final String? Function() partner;
  final Future<void> Function() onReconnect;
  @override
  State<FishingChatPanel> createState() => _FishingChatPanelState();
}

class _FishingChatPanelState extends State<FishingChatPanel> {
  final _text = TextEditingController();
  bool _reconnecting = false, _boundToRoom = false, _closing = false;
  int _tab = 0;
  static List<String> get _titles =>
      [l10n.fishQuickPhrases, l10n.fishEmotes, l10n.fishHistory];
  static const _icons = [
    Icons.chat_bubble_outline_rounded,
    Icons.emoji_emotions_outlined,
    Icons.history_rounded
  ];

  @override
  void initState() {
    super.initState();
    _boundToRoom = widget.chat.uid != null;
    widget.chat.addListener(_roomChanged);
    widget.chat.setReading(true);
  }

  @override
  void dispose() {
    widget.chat.removeListener(_roomChanged);
    widget.chat.setReading(false);
    _text.dispose();
    super.dispose();
  }

  void _close() {
    if (_closing || !mounted) return;
    _closing = true;
    Navigator.of(context).pop();
  }

  void _roomChanged() {
    if (widget.chat.uid != null) {
      _boundToRoom = true;
    } else if (_boundToRoom && !_closing) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && ModalRoute.of(context)?.isCurrent == true) _close();
      });
    }
  }

  Future<void> _send([String? quick]) async {
    if (_closing) return;
    FocusScope.of(context).unfocus();
    if (await widget.chat.send(quick ?? _text.text, name: widget.name()) &&
        mounted) {
      _close();
    }
  }

  String? _note;

  /// Tap on someone else's message: block them or report the message.
  Future<void> _moderate(FishingChatMessage m, Offset at) async {
    final choice = await showChatModerationMenu(context, m.name, at);
    if (!mounted || choice == null) return;
    if (choice == 'block') {
      widget.chat.block(m.uid);
      setState(() => _note = l10n.fishBlocked(m.name));
      return;
    }
    final ok = await widget.chat.report(m);
    if (mounted) {
      setState(() => _note = ok
          ? l10n.fishReportedAndBlocked(m.name)
          : l10n.fishBlockedCouldNotSendReport(m.name));
    }
  }

  Future<void> _reconnect() async {
    setState(() => _reconnecting = true);
    try {
      await widget.onReconnect();
    } finally {
      if (mounted) setState(() => _reconnecting = false);
    }
  }

  Widget _content(FishingChat chat) {
    final enabled = chat.ready && !chat.sending;
    if (_tab == 0) {
      return ListView(padding: const EdgeInsets.all(DS.spaceSm), children: [
        for (final text in FishingChat.quickMessages)
          Padding(
              padding: const EdgeInsets.only(bottom: DS.spaceXs),
              child: Material(
                  color: DS.chatHighlightSoft,
                  borderRadius: BorderRadius.circular(DS.radiusSm),
                  child: InkWell(
                      borderRadius: BorderRadius.circular(DS.radiusSm),
                      onTap: enabled ? () => _send(text) : null,
                      child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: DS.spaceSm, vertical: DS.spaceSm),
                          child: Text(text,
                              style: TextStyle(
                                  color: enabled ? DS.white : DS.whiteFaint,
                                  fontSize: DS.fontSmall))))))
      ]);
    }
    if (_tab == 1) {
      final cat = widget.cat, partner = widget.partner();
      Widget cell(Widget child, String tip, VoidCallback? onTap) => Tooltip(
          message: tip,
          child: Material(
              color: DS.chatHighlightSoft,
              borderRadius: BorderRadius.circular(DS.radiusMd),
              child: InkWell(
                  borderRadius: BorderRadius.circular(DS.radiusMd),
                  onTap: onTap,
                  child: Opacity(
                      opacity: onTap == null ? .4 : 1,
                      child: Center(child: child)))));
      Widget header(String text) => Padding(
          padding: const EdgeInsets.fromLTRB(
              DS.space2, DS.space6, DS.space2, DS.spaceXs),
          child: Text(text,
              style: const TextStyle(
                  color: DS.chatAccent,
                  fontSize: DS.fontCaption,
                  fontWeight: FontWeight.w700)));
      Widget grid(int columns, double aspect, List<Widget> children) =>
          GridView.count(
              crossAxisCount: columns,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
              childAspectRatio: aspect,
              children: children);
      final emotes = FishingSticker.emotes[cat] ?? const <String>[];
      return ListView(
          padding:
              const EdgeInsets.fromLTRB(DS.spaceSm, 0, DS.spaceSm, DS.spaceSm),
          children: [
            header(l10n.fishYourCatStickers),
            grid(4, 1, [
              for (var i = 0; i < emotes.length; i++)
                cell(
                    FishingStickerArt(FishingSticker.emoteSheet(cat), i,
                        FishingSticker.emoteCount,
                        size: 44),
                    emotes[i],
                    enabled ? () => _send(FishingSticker.emote(cat, i)) : null)
            ]),
            header(partner == null
                ? l10n.fishInteractionsGetCloseToFriend
                : l10n.fishInteractWithNearestFriend),
            grid(3, 1.3, [
              for (var i = 0; i < FishingSticker.interactions.length; i++)
                cell(
                    FishingInteractionArt(
                        index: i,
                        left: FishingSticker.interactSheet(cat),
                        right: FishingSticker.interactSheet(cat),
                        size: 30),
                    FishingSticker.interactions[i],
                    enabled && partner != null
                        ? () => _send(FishingSticker.interact(i, cat, partner))
                        : null)
            ]),
          ]);
    }
    final messages = chat.messages;
    final footer = Padding(
        padding:
            const EdgeInsets.fromLTRB(DS.spaceSm, 0, DS.spaceSm, DS.spaceXs),
        child: Row(children: [
          Expanded(
              child: Text(_note ?? l10n.fishTapMessageToModerate,
                  maxLines: 2,
                  style: const TextStyle(
                      color: DS.whiteSoft, fontSize: DS.fontMicro))),
          if (chat.blockedCount > 0)
            TextButton(
                style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: DS.space6),
                    minimumSize: const Size(0, 28),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                onPressed: () {
                  chat.unblockAll();
                  setState(() => _note = l10n.fishUnblockedEveryone);
                },
                child: Text(l10n.fishUnblock(chat.blockedCount),
                    style: const TextStyle(
                        color: DS.chatAccent, fontSize: DS.fontCaption))),
        ]));
    if (messages.isEmpty) {
      return Column(children: [
        Expanded(
            child: Center(
                child: Text(l10n.fishNoMessagesYet,
                    style: const TextStyle(
                        color: DS.whiteSoft, fontSize: DS.fontSmall)))),
        footer,
      ]);
    }
    return Column(children: [
      Expanded(
          child: ListView.builder(
        reverse: true,
        padding: const EdgeInsets.all(DS.spaceSm),
        itemCount: messages.length,
        itemBuilder: (context, index) {
          final m = messages[messages.length - 1 - index];
          final mine = m.uid == chat.uid;
          Offset? tapAt;
          return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapDown: mine ? null : (d) => tapAt = d.globalPosition,
              onTap: mine ? null : () => _moderate(m, tapAt ?? Offset.zero),
              child: Padding(
                  padding: const EdgeInsets.only(bottom: DS.space6),
                  child: Text.rich(
                      TextSpan(children: [
                        TextSpan(
                            text: '${mine ? l10n.fishYou : m.name}: ',
                            style: TextStyle(
                                color: m.uid == chat.uid
                                    ? DS.goldLight
                                    : DS.chatAccentDim,
                                fontWeight: FontWeight.w700)),
                        TextSpan(text: FishingSticker.describe(m.text)),
                      ]),
                      style: const TextStyle(
                          color: DS.white,
                          fontSize: DS.fontSmall,
                          height: 1.35))));
        },
      )),
      footer,
    ]);
  }

  @override
  Widget build(BuildContext context) => GameDialog(
      maxWidth: 260,
      alignment: Alignment.centerRight,
      backgroundColor: DS.chatGlass,
      shape: const RoundedRectangleBorder(),
      padding: EdgeInsets.zero,
      insetPadding: const EdgeInsets.fromLTRB(
          DS.spaceMd, DS.spaceMd, DS.spaceXl, DS.spaceMd),
      child: LayoutBuilder(
        builder: (context, box) => SizedBox(
            width: 260,
            height: math.min(240, box.maxHeight),
            child: AnimatedBuilder(
                animation: widget.chat,
                builder: (context, _) {
                  final chat = widget.chat;
                  final compact = box.maxHeight < 200;
                  return Column(children: [
                    Expanded(
                        child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                          SizedBox(
                              width: 40,
                              child: SingleChildScrollView(
                                  child: Column(children: [
                                for (var i = 0; i < _icons.length; i++)
                                  Tooltip(
                                      message: _titles[i],
                                      child: Material(
                                          color: _tab == i
                                              ? DS.chatHighlight
                                              : Colors.transparent,
                                          child: InkWell(
                                              onTap: () =>
                                                  setState(() => _tab = i),
                                              child: SizedBox(
                                                  width: 40,
                                                  height: 44,
                                                  child: Icon(_icons[i],
                                                      size: 20,
                                                      color: _tab == i
                                                          ? const Color(
                                                              0xFF8DE8EF)
                                                          : DS.whiteSoft)))))
                              ]))),
                          const VerticalDivider(
                              width: 1, color: DS.chatLineSoft),
                          Expanded(
                              child: Column(children: [
                            if (!compact)
                              Padding(
                                  padding: const EdgeInsets.fromLTRB(DS.spaceSm,
                                      DS.spaceSm, DS.spaceSm, DS.spaceXs),
                                  child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(_titles[_tab],
                                          style: const TextStyle(
                                              color: DS.white,
                                              fontSize: DS.fontSmall,
                                              fontWeight: FontWeight.w800)))),
                            Expanded(child: _content(chat)),
                          ])),
                        ])),
                    if (chat.error != null && box.maxHeight >= 140)
                      Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: DS.spaceSm),
                          child: Text(chat.error!,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  color: DS.chatError,
                                  fontSize: DS.fontSmall))),
                    if (!chat.ready && !compact)
                      TextButton(
                          onPressed: _reconnecting || chat.connecting
                              ? null
                              : _reconnect,
                          child: Text(
                              _reconnecting || chat.connecting
                                  ? l10n.fishConnectingChat
                                  : l10n.fishTryReconnecting,
                              style: const TextStyle(color: DS.chatAccent))),
                    Padding(
                        padding: const EdgeInsets.all(DS.space6),
                        child: Row(
                            key: const ValueKey('chat-composer'),
                            children: [
                              Expanded(
                                  child: TextField(
                                      key: const ValueKey('fishing-chat-input'),
                                      controller: _text,
                                      enabled: chat.ready,
                                      cursorColor: DS.chatAccent,
                                      textInputAction: TextInputAction.send,
                                      inputFormatters: [
                                        TextInputFormatter.withFunction(
                                            (old, next) =>
                                                next.text.runes.length <= 120
                                                    ? next
                                                    : old)
                                      ],
                                      onSubmitted: (_) => _send(),
                                      style: const TextStyle(
                                          color: DS.chatText,
                                          fontSize: DS.fontSmall),
                                      decoration: InputDecoration(
                                          hintText: chat.ready
                                              ? l10n.fishTypeMessage
                                              : l10n.fishChatNotReady,
                                          hintStyle: const TextStyle(
                                              color: DS.chatMuted,
                                              fontSize: DS.fontCaption),
                                          isDense: true,
                                          filled: true,
                                          fillColor: DS.chatInput,
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  horizontal: DS.spaceSm,
                                                  vertical: DS.spaceSm),
                                          border: InputBorder.none,
                                          enabledBorder: InputBorder.none,
                                          focusedBorder: InputBorder.none,
                                          disabledBorder: InputBorder.none))),
                              const SizedBox(width: DS.spaceXs),
                              SizedBox.square(
                                  dimension: 36,
                                  child: IconButton(
                                      tooltip: l10n.fishSendMessage,
                                      padding: EdgeInsets.zero,
                                      style: IconButton.styleFrom(
                                          backgroundColor: DS.chatHighlight,
                                          foregroundColor: DS.chatText,
                                          disabledForegroundColor:
                                              DS.chatMutedSoft,
                                          shape:
                                              const RoundedRectangleBorder()),
                                      onPressed: chat.ready && !chat.sending
                                          ? () => _send()
                                          : null,
                                      icon: Icon(
                                          chat.sending
                                              ? Icons.more_horiz_rounded
                                              : Icons.send_rounded,
                                          size: 19))),
                            ])),
                  ]);
                })),
      ));
}
