import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';

/// A customizable scrollable text view widget with mint green styling
/// and a custom scrollbar with colored track that extends from top to bottom
/// Optimized for RTL languages using start/end positioning with DYNAMIC text direction
class ScrollableTextViewDynamic extends StatefulWidget {
  const ScrollableTextViewDynamic({
    required this.text,
    super.key,
    this.height = 200.0,
    this.width,
    this.backgroundColor,
    this.textStyle,
    this.borderColor,
    this.borderRadius = 12.0,
    this.borderRadiusScrollbar,
    this.padding = const EdgeInsetsDirectional.all(20),
    this.lineHeight = 1.6,
    this.textDirection = TextDirection.ltr,
    this.textAlign = TextAlign.start,
    this.scrollbarThickness = 8.0,
    this.scrollbarTrackColor,
    this.scrollbarThumbColor,
    this.showScrollbar = true,
    this.scrollbarPosition = ScrollbarPosition.end,
    this.paddingTrackEnd = const EdgeInsetsDirectional.all(4),
  });

  /// Text content to display
  final String text;

  /// Container height
  final double height;

  /// Container width (defaults to full width)
  final double? width;
  final TextStyle? textStyle;

  /// Background color (defaults to light mint green #C8E6C9)
  final Color? backgroundColor;

  /// Border color (defaults to medium green #A5D6A7)
  final Color? borderColor;

  /// Border radius (defaults to 12.0)
  final double borderRadius;
  final BorderRadiusGeometry? borderRadiusScrollbar;

  /// Internal padding using EdgeInsetsDirectional for RTL support
  final EdgeInsetsDirectional padding;

  /// Font size

  /// Line height multiplier
  final double lineHeight;

  /// Text direction (fixed to RTL)
  final TextDirection textDirection;

  /// Text alignment (fixed to start)
  final TextAlign textAlign;

  /// Scrollbar thickness
  final double scrollbarThickness;

  /// Scrollbar track color
  final Color? scrollbarTrackColor;

  /// Scrollbar thumb color
  final Color? scrollbarThumbColor;

  /// Whether to show scrollbar
  final bool showScrollbar;

  /// Scrollbar position (start or end)
  final ScrollbarPosition scrollbarPosition;

  final EdgeInsetsDirectional paddingTrackEnd;

  @override
  State<ScrollableTextViewDynamic> createState() =>
      _ScrollableTextViewDynamicState();
}

/// Enum for scrollbar position using directional terms
enum ScrollbarPosition { start, end }

class _ScrollableTextViewDynamicState extends State<ScrollableTextViewDynamic> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height,
      decoration: BoxDecoration(
        color:
            widget.backgroundColor ??
            const Color(0xFFC8E6C9), // Light mint green
        borderRadius: BorderRadius.circular(AppDimens.x5s),

        border: Border.all(
          color:
              widget.borderColor ??
              const Color(0xFFA5D6A7), // Medium green border
          width: 1,
        ),
      ),
      child: widget.showScrollbar
          ? _buildWithCustomScrollbar()
          : _buildWithoutScrollbar(),
    );
  }

  Widget _buildWithCustomScrollbar() {
    return Stack(
      children: [
        // Main scrollable content with directional padding
        Container(
          margin: EdgeInsetsDirectional.only(
            start: widget.padding.start,
            top: widget.padding.top,
            bottom: widget.padding.bottom,
            end: widget.scrollbarPosition == ScrollbarPosition.end
                ? widget.padding.end + widget.scrollbarThickness + 8
                : widget.padding.end,
          ),
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Directionality(
              textDirection: widget.textDirection,
              child: Text(
                widget.text,
                textAlign: widget.textAlign,
                style: widget.textStyle,
              ),
            ),
          ),
        ),

        // Custom scrollbar positioned directionally with paddingTrackHorizontal
        PositionedDirectional(
          start: widget.scrollbarPosition == ScrollbarPosition.start
              ? widget.paddingTrackEnd.start
              : null,
          end: widget.scrollbarPosition == ScrollbarPosition.end
              ? widget.paddingTrackEnd.end
              : null,
          top: widget.paddingTrackEnd.top,
          bottom: widget.paddingTrackEnd.bottom,
          child: _CustomScrollbarDynamic(
            paddingTrackEnd: widget.paddingTrackEnd,
            controller: _scrollController,
            borderRadiusScrollbar: widget.borderRadiusScrollbar,
            thickness: widget.scrollbarThickness,
            trackColor:
                widget.scrollbarTrackColor ??
                const Color(0xFFB8D4B9), // Light green track
            thumbColor:
                widget.scrollbarThumbColor ??
                const Color(0xFF81C784), // Medium green thumb
            containerHeight: widget.height,
          ),
        ),
      ],
    );
  }

  Widget _buildWithoutScrollbar() {
    return SingleChildScrollView(
      controller: _scrollController,
      padding: widget.padding,
      child: Directionality(
        textDirection: widget.textDirection,
        child: Text(
          widget.text,
          textAlign: widget.textAlign,
          style: widget.textStyle,
        ),
      ),
    );
  }
}

class _CustomScrollbarDynamic extends StatefulWidget {
  const _CustomScrollbarDynamic({
    required this.controller,
    required this.thickness,
    required this.trackColor,
    required this.thumbColor,
    required this.containerHeight,
    required this.paddingTrackEnd,
    this.borderRadiusScrollbar,
  });
  final ScrollController controller;
  final double thickness;
  final Color trackColor;
  final Color thumbColor;
  final double containerHeight;
  final BorderRadiusGeometry? borderRadiusScrollbar;
  final EdgeInsetsDirectional paddingTrackEnd;
  @override
  State<_CustomScrollbarDynamic> createState() =>
      _CustomScrollbarDynamicState();
}

class _CustomScrollbarDynamicState extends State<_CustomScrollbarDynamic> {
  bool _isDragging = false;
  double _thumbPosition = 0;
  double _thumbHeight = 0;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_updateScrollbar);
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateScrollbar());
  }

  @override
  void dispose() {
    widget.controller.removeListener(_updateScrollbar);
    super.dispose();
  }

  void _updateScrollbar() {
    if (!widget.controller.hasClients) return;

    final scrollExtent = widget.controller.position.maxScrollExtent;
    final scrollOffset = widget.controller.position.pixels;
    final viewportHeight = widget.controller.position.viewportDimension;

    if (scrollExtent <= 0) {
      setState(() {
        _thumbHeight = widget.containerHeight;
        _thumbPosition = 0;
      });
      return;
    }

    final trackHeight = widget.containerHeight;
    final thumbHeight =
        (viewportHeight / (viewportHeight + scrollExtent)) * trackHeight;
    final thumbPosition =
        (scrollOffset / scrollExtent) * (trackHeight - thumbHeight);

    setState(() {
      _thumbHeight = thumbHeight.clamp(20.0, trackHeight);
      _thumbPosition = thumbPosition.clamp(0.0, trackHeight - _thumbHeight);
    });
  }

  void _onPanStart(DragStartDetails details) {
    setState(() {
      _isDragging = true;
    });
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (!widget.controller.hasClients) return;

    final trackHeight = widget.containerHeight;
    final maxThumbPosition = trackHeight - _thumbHeight;
    final newThumbPosition = (_thumbPosition + details.delta.dy).clamp(
      0.0,
      maxThumbPosition,
    );

    final scrollRatio = newThumbPosition / maxThumbPosition;
    final newScrollOffset =
        scrollRatio * widget.controller.position.maxScrollExtent;

    widget.controller.jumpTo(newScrollOffset);
  }

  void _onPanEnd(DragEndDetails details) {
    setState(() {
      _isDragging = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.thickness,
      height: widget.containerHeight,

      decoration: BoxDecoration(
        color: widget.trackColor,
        borderRadius:
            widget.borderRadiusScrollbar ??
            BorderRadius.circular(widget.thickness / 2),
      ),
      child: Stack(
        children: [
          Positioned(
            top: _thumbPosition,
            bottom: widget.paddingTrackEnd.bottom,
            child: GestureDetector(
              onPanStart: _onPanStart,
              onPanUpdate: _onPanUpdate,
              onPanEnd: _onPanEnd,
              child: Container(
                width: widget.thickness,
                height: _thumbHeight,
                decoration: BoxDecoration(
                  color: _isDragging
                      ? widget.thumbColor.withOpacity(0.8)
                      : widget.thumbColor,
                  borderRadius: BorderRadius.circular(widget.thickness / 2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
