import '../design.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'fishing_tool_art.dart';
import 'paw_loader.dart';

export 'fishing_tool_art.dart' show FishingTool;

class FishingActionButton extends StatefulWidget {
  const FishingActionButton(
      {super.key,
      required this.tool,
      required this.tooltip,
      this.onPressed,
      this.onHoldChanged,
      this.active = false,
      this.alert = false,
      this.busy = false,
      this.primary = false,
      this.rotation = 0});
  final FishingTool tool;
  final String tooltip;
  final VoidCallback? onPressed;
  final ValueChanged<bool>? onHoldChanged;
  final bool active, alert, busy, primary;
  final double rotation;

  @override
  State<FishingActionButton> createState() => _FishingActionButtonState();
}

class _FishingActionButtonState extends State<FishingActionButton> {
  int? _heldPointer;
  bool _pressed = false;

  void _activate() {
    if (widget.onHoldChanged != null) {
      widget.onHoldChanged!(!widget.active);
    } else {
      widget.onPressed?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null || widget.onHoldChanged != null;
    final size = widget.primary ? 80.0 : 50.0;
    final artSize = widget.primary ? 44.0 : 50.0;
    final pressed = _pressed || widget.active;
    return Tooltip(
      message: widget.tooltip,
      // Holding the reel must not trigger a long-press tooltip or enter a tap arena.
      triggerMode: widget.onHoldChanged == null
          ? TooltipTriggerMode.longPress
          : TooltipTriggerMode.manual,
      child: Semantics(
        button: true,
        enabled: enabled,
        label: widget.tooltip,
        onTap: enabled ? _activate : null,
        child: FocusableActionDetector(
          enabled: enabled,
          mouseCursor:
              enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
          shortcuts: const {
            SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
            SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
          },
          actions: {
            ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (_) {
              _activate();
              return null;
            })
          },
          child: Listener(
            behavior: HitTestBehavior.opaque,
            onPointerDown: (event) {
              if (!enabled || _heldPointer != null) return;
              _heldPointer = event.pointer;
              setState(() => _pressed = true);
              widget.onHoldChanged?.call(true);
            },
            onPointerUp: (event) => _release(event.pointer),
            onPointerCancel: (event) => _release(event.pointer),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              excludeFromSemantics: true,
              onTap: enabled && widget.onHoldChanged == null
                  ? widget.onPressed
                  : null,
              child: SizedBox.square(
                  dimension: size,
                  child: Stack(alignment: Alignment.center, children: [
                    if (widget.primary)
                      AnimatedContainer(
                        duration: DS.fastDuration,
                        width: 58,
                        height: 58,
                        transform:
                            Matrix4.translationValues(0, pressed ? 3 : 0, 0),
                        padding: const EdgeInsets.all(DS.spaceXs),
                        decoration: BoxDecoration(
                          color: DS.selectionSurface,
                          borderRadius: BorderRadius.circular(DS.radiusSm),
                          boxShadow: [
                            BoxShadow(
                                color: DS.selectionSurface,
                                offset: Offset(0, pressed ? 1 : 5)),
                            BoxShadow(
                                color: DS.shadowWarm,
                                offset: const Offset(0, 7),
                                blurRadius: pressed ? 3 : 9),
                          ],
                        ),
                        child: DecoratedBox(
                            decoration: BoxDecoration(
                          color: !enabled && !widget.busy
                              ? DS.mutedFill
                              : widget.alert
                                  ? DS.brandLight
                                  : pressed
                                      ? DS.successSoft
                                      : DS.selectedFill,
                          border: Border.all(
                              color: DS.cream, width: DS.borderStrong),
                          borderRadius: BorderRadius.circular(DS.radiusSm),
                        )),
                      ),
                    SizedBox.square(
                        dimension: artSize,
                        child: AnimatedScale(
                            scale: pressed ? .94 : 1,
                            duration: DS.fastDuration,
                            child: Opacity(
                                opacity: enabled || widget.busy ? 1 : .45,
                                child: CustomPaint(
                                    painter: FishingToolArt(
                                        tool: widget.tool,
                                        rotation: widget.rotation,
                                        active: widget.active,
                                        alert: widget.alert))))),
                    if (widget.busy)
                      const Positioned(
                          right: 10,
                          bottom: 8,
                          child:
                              PawLoader(size: 20, color: DS.selectionSurface)),
                  ])),
            ),
          ),
        ),
      ),
    );
  }

  void _release(int pointer) {
    if (_heldPointer != pointer) return;
    _heldPointer = null;
    setState(() => _pressed = false);
    widget.onHoldChanged?.call(false);
  }
}
