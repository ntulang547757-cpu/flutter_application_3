import 'package:flutter/material.dart';

class LayoutActivity extends StatefulWidget {
  const LayoutActivity({super.key});

  @override
  State<LayoutActivity> createState() => _LayoutActivityState();
}

class _LayoutActivityState extends State<LayoutActivity> {
  bool _isRow = true;
  MainAxisAlignment _mainAxisAlignment = MainAxisAlignment.center;
  CrossAxisAlignment _crossAxisAlignment = CrossAxisAlignment.center;
  bool _hideControls = false;

  final List<MainAxisAlignment> _mainAlignments = [
    MainAxisAlignment.start,
    MainAxisAlignment.center,
    MainAxisAlignment.end,
    MainAxisAlignment.spaceBetween,
    MainAxisAlignment.spaceAround,
    MainAxisAlignment.spaceEvenly,
  ];

  final List<CrossAxisAlignment> _crossAlignments = [
    CrossAxisAlignment.start,
    CrossAxisAlignment.center,
    CrossAxisAlignment.end,
    CrossAxisAlignment.stretch,
    CrossAxisAlignment.baseline,
  ];

  final Color _redColor = const Color(0xFFEF5350);
  final Color _yellowColor = const Color(0xFFFFEE58);
  final Color _blueColor = const Color(0xFF2196F3);

  Widget _buildBox(Color color, String label, double fontSize) {
    return Container(
      width: 60,
      height: 60,
      color: color,
      alignment: Alignment.center,
      child: Text(
        label,
        style: TextStyle(
          color: color == _yellowColor ? Colors.black87 : Colors.white,
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool useBaseline = _crossAxisAlignment == CrossAxisAlignment.baseline;

    final List<Widget> children = [
      _buildBox(_redColor, '1', useBaseline ? 16 : 20),
      _buildBox(_yellowColor, '2', useBaseline ? 28 : 20),
      _buildBox(_blueColor, '3', useBaseline ? 20 : 20),
    ];

    Widget layoutWidget;
    if (_isRow) {
      layoutWidget = Container(
        height: 150,
        width: double.infinity,
        color: Colors.transparent,
        child: Row(
          mainAxisAlignment: _mainAxisAlignment,
          crossAxisAlignment: _crossAxisAlignment,
          textBaseline: useBaseline ? TextBaseline.alphabetic : null,
          children: children,
        ),
      );
    } else {
      final CrossAxisAlignment effectiveCross = useBaseline
          ? CrossAxisAlignment.center
          : _crossAxisAlignment;

      layoutWidget = Container(
        height: 350,
        width: double.infinity,
        color: Colors.transparent,
        child: Column(
          mainAxisAlignment: _mainAxisAlignment,
          crossAxisAlignment: effectiveCross,
          children: children,
        ),
      );
    }

    String alignmentLabel = '';
    if (_isRow) {
      if (_crossAxisAlignment == CrossAxisAlignment.center) {
        alignmentLabel = 'MainAxisAlignment.${_mainAxisAlignment.name}';
      } else {
        alignmentLabel =
            'Row: MainAxis.${_mainAxisAlignment.name}\nCrossAxis.${_crossAxisAlignment.name}';
      }
    } else {
      if (_mainAxisAlignment == MainAxisAlignment.start) {
        alignmentLabel = 'CrossAxisAlignment.${_crossAxisAlignment.name}';
      } else {
        alignmentLabel =
            'Column: MainAxis.${_mainAxisAlignment.name}\nCrossAxis.${_crossAxisAlignment.name}';
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TASK 3 - Tulang',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF009688),
        elevation: 0,
      ),
      body: GestureDetector(
        onTap: () {
          setState(() {
            _hideControls = !_hideControls;
          });
        },
        child: Container(
          color: const Color(0xFFFFF5FD),
          width: double.infinity,
          height: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      alignmentLabel,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 20),
                    layoutWidget,

                    if (!_isRow && useBaseline)
                      const Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: Text(
                          'Note: CrossAxisAlignment.baseline not supported in Column (fell back to center)',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                    const SizedBox(height: 100),
                  ],
                ),
              ),

              if (!_hideControls)
                Positioned(
                  bottom: 20,
                  left: 0,
                  right: 0,
                  child: Card(
                    elevation: 4,
                    color: Colors.white.withOpacity(0.95),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Widget Type:',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Row(
                                children: [
                                  ChoiceChip(
                                    label: const Text('Row'),
                                    selected: _isRow,
                                    onSelected: (selected) {
                                      if (selected) {
                                        setState(() {
                                          _isRow = true;
                                        });
                                      }
                                    },
                                  ),
                                  const SizedBox(width: 8),
                                  ChoiceChip(
                                    label: const Text('Column'),
                                    selected: !_isRow,
                                    onSelected: (selected) {
                                      if (selected) {
                                        setState(() {
                                          _isRow = false;
                                        });
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'MainAxisAlignment:',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              DropdownButton<MainAxisAlignment>(
                                value: _mainAxisAlignment,
                                underline: const SizedBox(),
                                items: _mainAlignments.map((alignment) {
                                  return DropdownMenuItem(
                                    value: alignment,
                                    child: Text(alignment.name),
                                  );
                                }).toList(),
                                onChanged: (val) {
                                  if (val != null) {
                                    setState(() {
                                      _mainAxisAlignment = val;
                                    });
                                  }
                                },
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'CrossAxisAlignment:',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              DropdownButton<CrossAxisAlignment>(
                                value: _crossAxisAlignment,
                                underline: const SizedBox(),
                                items: _crossAlignments.map((alignment) {
                                  return DropdownMenuItem(
                                    value: alignment,
                                    child: Text(alignment.name),
                                  );
                                }).toList(),
                                onChanged: (val) {
                                  if (val != null) {
                                    setState(() {
                                      _crossAxisAlignment = val;
                                    });
                                  }
                                },
                              ),
                            ],
                          ),
                          const Divider(),
                          const Text(
                            '💡 Tap anywhere on background to hide controls for screenshot',
                            style: TextStyle(fontSize: 11, color: Colors.teal),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
