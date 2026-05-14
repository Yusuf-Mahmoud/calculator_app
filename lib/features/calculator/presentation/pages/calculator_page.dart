import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:calculator_app/core/theme/app_colors.dart';
import '../controllers/calculator_controller.dart';
import '../widgets/calc_button.dart';
import '../widgets/history_card.dart';

class CalculatorPage extends StatefulWidget {
  final CalculatorController controller;

  const CalculatorPage({required this.controller, super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (_tabController.index == 1) {
        widget.controller.loadHistory();
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.bg,
          body: SafeArea(
            child: Column(
              children: [
                _buildTabBar(),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _buildCalculatorTab(),
                      _buildHistoryTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.gold.withOpacity(.15)),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.goldDark, AppColors.gold],
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelStyle: const TextStyle(
          fontFamily: 'serif',
          fontWeight: FontWeight.w600,
          fontSize: 14,
          letterSpacing: .5,
        ),
        unselectedLabelColor: AppColors.muted,
        labelColor: AppColors.bg,
        tabs: const [
          Tab(text: 'Calculator'),
          Tab(text: 'History'),
        ],
      ),
    );
  }

  Widget _buildCalculatorTab() {
    final keys = [
      ['AC', '+/-', '%', '÷'],
      ['7', '8', '9', '×'],
      ['4', '5', '6', '-'],
      ['1', '2', '3', '+'],
      ['⌫', '0', '.', '='],
    ];

    return Column(
      children: [
        _buildDisplay(),
        const SizedBox(height: 8),
        Container(
          height: 1,
          margin: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.transparent,
                AppColors.gold.withOpacity(.4),
                Colors.transparent,
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              children: keys
                  .map(
                    (row) => Expanded(
                      child: Row(
                        children: row
                            .map(
                              (label) => Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(5),
                                  child: CalcButton(
                                    label: label,
                                    onTap: () =>
                                        widget.controller.onKeyPressed(label),
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDisplay() {
    final state = widget.controller.state;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.gold.withOpacity(.12)),
        boxShadow: [
          BoxShadow(
            color: AppColors.gold.withOpacity(.06),
            blurRadius: 40,
            spreadRadius: -4,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Text(
              state.expression.isEmpty ? ' ' : state.expression,
              key: ValueKey(state.expression),
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 16,
                letterSpacing: .5,
              ),
              textAlign: TextAlign.end,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 6),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 150),
            transitionBuilder: (child, animation) => SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, .2),
                end: Offset.zero,
              ).animate(animation),
              child: FadeTransition(opacity: animation, child: child),
            ),
            child: Text(
              state.display,
              key: ValueKey(state.display),
              style: TextStyle(
                color: state.display == 'Error'
                    ? Colors.redAccent
                    : AppColors.white,
                fontSize: state.display.length > 10 ? 36 : 52,
                fontWeight: FontWeight.w200,
                letterSpacing: -1,
                height: 1,
              ),
              textAlign: TextAlign.end,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryTab() {
    final controller = widget.controller;
    if (controller.isHistoryLoading) {
      return const Center(
          child: CircularProgressIndicator(color: AppColors.gold));
    }

    if (controller.history.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.history_rounded, size: 64, color: AppColors.muted),
            SizedBox(height: 16),
            Text('No calculations yet',
                style: TextStyle(color: AppColors.muted, fontSize: 16)),
            SizedBox(height: 6),
            Text('Results will appear here',
                style: TextStyle(color: AppColors.muted, fontSize: 13)),
          ],
        ),
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
          child: Row(
            children: [
              Text(
                '${controller.history.length} calculation${controller.history.length != 1 ? 's' : ''}',
                style: const TextStyle(color: AppColors.muted, fontSize: 13),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: _clearHistory,
                icon: const Icon(Icons.delete_sweep_rounded, size: 16),
                label: const Text('Clear All'),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.goldLight,
                  textStyle: const TextStyle(fontSize: 13),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            itemCount: controller.history.length,
            itemBuilder: (context, index) {
              final item = controller.history[index];
              return HistoryCard(
                item: item,
                onDelete: () => widget.controller.deleteHistoryItem(item.id!),
                onTap: () {
                  widget.controller.pasteHistoryResult(item.result);
                  _tabController.animateTo(0);
                },
              );
            },
          ),
        ),
      ],
    );
  }

  void _clearHistory() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Clear History',
            style: TextStyle(color: AppColors.white)),
        content: const Text('Delete all calculation history?',
            style: TextStyle(color: AppColors.muted)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child:
                const Text('Cancel', style: TextStyle(color: AppColors.muted)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child:
                const Text('Clear', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await widget.controller.clearHistory();
    }
  }
}
