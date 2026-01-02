
import 'package:autorent/app/res/colors.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart' as cupertino_app;


typedef LoadMoreCallback = Future<void> Function();




class LoadMoreGridView extends StatefulWidget {
  const LoadMoreGridView.builder({
    super.key,
    required this.gridDelegate,
    required this.itemBuilder,
    this.itemCount = 0,
    this.onLoadMore,
    this.onRefresh,
    this.hasMoreItem = true,
    this.loadMoreWidget,
    this.controller,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.primary,
    this.shrinkWrap = false,
    this.padding,
    this.cacheExtent,
    this.semanticChildCount,
    this.dragStartBehavior = DragStartBehavior.start,
    this.keyboardDismissBehavior = ScrollViewKeyboardDismissBehavior.manual,
    this.restorationId,
    this.clipBehavior = Clip.hardEdge,
    this.refreshDisplacement = 40.0,
    this.refreshEdgeOffset = 0.0,
    this.refreshColor = appWhite,
    this.refreshBackgroundColor = appBlue,
    this.refreshSemanticsLabel,
    this.refreshSemanticsValue,
    this.refreshStrokeWidth = RefreshProgressIndicator.defaultStrokeWidth,
    this.refreshTriggerMode = RefreshIndicatorTriggerMode.onEdge,
  })  : slivers = null;

  const LoadMoreGridView.customScrollView({
    super.key,
    required this.slivers,
    this.onLoadMore,
    this.onRefresh,
    this.hasMoreItem = true,
    this.loadMoreWidget,
    this.controller,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.primary,
    this.shrinkWrap = false,
    this.cacheExtent,
    this.semanticChildCount,
    this.dragStartBehavior = DragStartBehavior.start,
    this.keyboardDismissBehavior = ScrollViewKeyboardDismissBehavior.manual,
    this.restorationId,
    this.clipBehavior = Clip.hardEdge,
    this.refreshDisplacement = 40.0,
    this.refreshEdgeOffset = 0.0,
    this.refreshColor = appWhite,
    this.refreshBackgroundColor = Colors.blue,
    this.refreshSemanticsLabel,
    this.refreshSemanticsValue,
    this.refreshStrokeWidth = RefreshProgressIndicator.defaultStrokeWidth,
    this.refreshTriggerMode = RefreshIndicatorTriggerMode.onEdge, this.padding,
  })  : itemBuilder = null,
        itemCount = 0,
        gridDelegate = null;

  final IndexedWidgetBuilder? itemBuilder;
  final int itemCount;
  final SliverGridDelegate? gridDelegate;

  final ScrollController? controller;
  final Axis scrollDirection;
  final bool reverse;
  final bool? primary;
  final bool shrinkWrap;
  final EdgeInsetsGeometry? padding;
  final double? cacheExtent;
  final int? semanticChildCount;
  final DragStartBehavior dragStartBehavior;
  final ScrollViewKeyboardDismissBehavior keyboardDismissBehavior;
  final String? restorationId;
  final Clip clipBehavior;

  final RefreshCallback? onRefresh;
  final LoadMoreCallback? onLoadMore;
  final bool hasMoreItem;
  final Widget? loadMoreWidget;

  final double refreshDisplacement;
  final double refreshEdgeOffset;
  final Color? refreshColor;
  final Color refreshBackgroundColor;
  final String? refreshSemanticsLabel;
  final String? refreshSemanticsValue;
  final double refreshStrokeWidth;
  final RefreshIndicatorTriggerMode refreshTriggerMode;

  final List<Widget>? slivers;

  @override
  State<LoadMoreGridView> createState() => _LoadMoreGridViewState();
}

class _LoadMoreGridViewState extends State<LoadMoreGridView> {
  bool _isLoadMore = false;
  late final ScrollController _scrollController;
  late final bool _isControllerCreatedInternally;

  @override
  void initState() {
    super.initState();
    _scrollController = widget.controller ?? ScrollController();
    _isControllerCreatedInternally = widget.controller == null;
  }

  @override
  void dispose() {
    if (_isControllerCreatedInternally) _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadMore() async {
    if (!widget.hasMoreItem || _isLoadMore || widget.onLoadMore == null) return;

    setState(() => _isLoadMore = true);
    await Future.delayed(const Duration(milliseconds: 50));
    await widget.onLoadMore!();
    setState(() => _isLoadMore = false);
  }

  Widget _getLoadMoreWidget() {
    return widget.loadMoreWidget ??
        AnimatedContainer(
          margin: const EdgeInsets.all(6.0),
          alignment: Alignment.center,
          duration: const Duration(milliseconds: 300),
          child: const SizedBox(
            width: 20,
            height: 20,
            child: Center(
              child: cupertino_app.CupertinoActivityIndicator(
                color: appBlueDark,
                animating: true,
                radius: 12,
              ),
            ),
            // child: Cupertino.CupertinoActivityIndicator(
            //   //strokeWidth: 2,
            //  // strokeCap: StrokeCap.round,
            //   //color: appGrayLight,
            //   color: appBlue,
            //  // valueColor: AlwaysStoppedAnimation(appBlue),
            // ),
          ),
        );
  }

  Widget _buildGridView() {
    return NotificationListener<ScrollEndNotification>(
      onNotification: (notification) {
        if (notification.metrics.pixels >= notification.metrics.maxScrollExtent &&
            widget.hasMoreItem &&
            !_isLoadMore) {
          _loadMore();
        }
        return false;
      },
      child: GridView.builder(
        controller: _scrollController,
        gridDelegate: widget.gridDelegate!,
        itemCount: widget.itemCount + (_isLoadMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == widget.itemCount) return _getLoadMoreWidget();
          return widget.itemBuilder!(context, index);
        },
        scrollDirection: widget.scrollDirection,
        reverse: widget.reverse,
        primary: widget.primary,
        shrinkWrap: widget.shrinkWrap,
        padding: widget.padding,
        cacheExtent: widget.cacheExtent,
        keyboardDismissBehavior: widget.keyboardDismissBehavior,
        restorationId: widget.restorationId,
        clipBehavior: widget.clipBehavior,
      ),
    );
  }

  Widget _buildCustomScrollView() {
    return NotificationListener<ScrollEndNotification>(
      onNotification: (notification) {
        if (notification.metrics.pixels >= notification.metrics.maxScrollExtent &&
            widget.hasMoreItem &&
            !_isLoadMore) {
          _loadMore();
        }
        return false;
      },
      child: CustomScrollView(
        controller: _scrollController,
        scrollDirection: widget.scrollDirection,
        reverse: widget.reverse,
        primary: widget.primary,
        shrinkWrap: widget.shrinkWrap,
        cacheExtent: widget.cacheExtent,
        keyboardDismissBehavior: widget.keyboardDismissBehavior,
        restorationId: widget.restorationId,
        clipBehavior: widget.clipBehavior,
        slivers: [
          ...widget.slivers!,
          if (_isLoadMore)
            SliverToBoxAdapter(child: _getLoadMoreWidget()),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final contentWidget = widget.slivers != null
        ? _buildCustomScrollView()
        : _buildGridView();

    return widget.onRefresh != null
        ? RefreshIndicator(
      onRefresh: widget.onRefresh!,
      backgroundColor: widget.refreshBackgroundColor,
      displacement: widget.refreshDisplacement,
      edgeOffset: widget.refreshEdgeOffset,
      color: widget.refreshColor,
      semanticsLabel: widget.refreshSemanticsLabel,
      semanticsValue: widget.refreshSemanticsValue,
      strokeWidth: widget.refreshStrokeWidth,
      triggerMode: widget.refreshTriggerMode,
      child: contentWidget,
    )
        : contentWidget;
  }
}
