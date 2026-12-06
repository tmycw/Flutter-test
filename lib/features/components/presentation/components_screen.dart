import 'package:flutter/material.dart';

import '../../../core/ui/snackbar_ext.dart';

/// 组件展示页
///
/// 说明：本页的开关/滑块等属于「局部瞬时状态」，按官方最佳实践保留
/// StatefulWidget + setState 即可，无需上升到全局状态管理（避免过度设计）。
class ComponentsScreen extends StatefulWidget {
  const ComponentsScreen({super.key});

  @override
  State<ComponentsScreen> createState() => _ComponentsScreenState();
}

class _ComponentsScreenState extends State<ComponentsScreen> {
  bool _switchValue = true;
  bool _checkValue = false;
  double _sliderValue = 40;
  int _segmentedValue = 0;
  String? _dropdownValue = '选项一';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('组件库')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          _ComponentGroup(
            title: '按钮 Buttons',
            children: [
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  ElevatedButton(
                    onPressed: () => context.showMessage('ElevatedButton 点击'),
                    child: const Text('主要按钮'),
                  ),
                  OutlinedButton(
                    onPressed: () => context.showMessage('OutlinedButton 点击'),
                    child: const Text('次要按钮'),
                  ),
                  TextButton(
                    onPressed: () => context.showMessage('TextButton 点击'),
                    child: const Text('文字按钮'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => context.showMessage('图标按钮点击'),
                    icon: const Icon(Icons.favorite_border, size: 18),
                    label: const Text('图标按钮'),
                  ),
                ],
              ),
            ],
          ),
          _ComponentGroup(
            title: '选择控件 Selection',
            children: [
              SwitchListTile(
                title: const Text('开关 Switch'),
                subtitle: const Text('用于切换布尔状态'),
                value: _switchValue,
                onChanged: (v) => setState(() => _switchValue = v),
              ),
              CheckboxListTile(
                title: const Text('复选框 Checkbox'),
                subtitle: const Text('用于多选场景'),
                value: _checkValue,
                onChanged: (v) => setState(() => _checkValue = v ?? false),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('滑块 Slider'),
                      Text(
                        '${_sliderValue.round()}%',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Slider(
                    value: _sliderValue,
                    min: 0,
                    max: 100,
                    onChanged: (v) => setState(() => _sliderValue = v),
                  ),
                ],
              ),
            ],
          ),
          _ComponentGroup(
            title: '分段与下拉',
            children: [
              _SegmentedControl(
                value: _segmentedValue,
                onChanged: (i) => setState(() => _segmentedValue = i),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _dropdownValue,
                decoration: const InputDecoration(
                  labelText: '下拉选择',
                  prefixIcon: Icon(Icons.list_alt_outlined),
                ),
                items: const ['选项一', '选项二', '选项三']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => _dropdownValue = v),
              ),
            ],
          ),
          _ComponentGroup(
            title: '反馈 Feedback',
            children: [
              Wrap(
                spacing: 12,
                children: [
                  ActionChip(
                    label: const Text('提示 chip'),
                    avatar: const Icon(Icons.info_outline, size: 16),
                    onPressed: () => context.showMessage('你点击了 Chip'),
                  ),
                  FilterChip(
                    label: const Text('筛选 chip'),
                    selected: _checkValue,
                    onSelected: (v) => setState(() => _checkValue = v),
                  ),
                  ElevatedButton(
                    onPressed: () => _showDialog(context),
                    child: const Text('对话框'),
                  ),
                ],
              ),
            ],
          ),
          _ComponentGroup(
            title: '进度指示 Progress',
            children: [
              LinearProgressIndicator(value: _sliderValue / 100),
              const SizedBox(height: 12),
              const Center(child: CircularProgressIndicator()),
            ],
          ),
          const SizedBox(height: 12),
          ListTile(
            leading: const CircleAvatar(
              child: Icon(Icons.bug_report_outlined, size: 18),
            ),
            title: const Text('调试信息'),
            subtitle: Text(
              'Switch: $_switchValue · Slider: ${_sliderValue.round()} · Segment: $_segmentedValue',
            ),
          ),
        ],
      ),
    );
  }

  void _showDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('提示'),
        content: const Text('这是一个 Material 3 风格的对话框。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('取消'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }
}

class _SegmentedControl extends StatelessWidget {
  const _SegmentedControl({required this.value, required this.onChanged});

  final int value;
  final ValueChanged<int> onChanged;

  static const _labels = ['日', '周', '月'];

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: color.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          for (var i = 0; i < _labels.length; i++) ...[
            Expanded(
              child: GestureDetector(
                onTap: () => onChanged(i),
                child: Container(
                  margin: const EdgeInsets.all(4),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: value == i
                        ? color.primary.withValues(alpha: 0.18)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text(
                    _labels[i],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: value == i ? FontWeight.bold : FontWeight.normal,
                      color: value == i ? color.primary : color.onSurface,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ComponentGroup extends StatelessWidget {
  const _ComponentGroup({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              const SizedBox(height: 16),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}
