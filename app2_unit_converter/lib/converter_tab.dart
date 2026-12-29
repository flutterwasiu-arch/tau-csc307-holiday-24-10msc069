import 'package:flutter/material.dart';
import 'logic.dart';

class ConverterTab extends StatefulWidget {
  const ConverterTab({super.key});

  @override
  State<ConverterTab> createState() => _ConverterTabState();
}

class _ConverterTabState extends State<ConverterTab> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();
  UnitCategory _category = categories.first;
  late String _from = _category.units[0];
  late String _to = _category.units[1];
  String _result = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onCategoryChanged(UnitCategory? value) {
    if (value == null) return;
    setState(() {
      _category = value;
      _from = value.units[0];
      _to = value.units[1];
      _result = '';
    });
  }

  String? _validate(String? text) {
    if (text == null || text.trim().isEmpty) return 'Enter a value';
    final number = double.tryParse(text.trim());
    if (number == null) return 'Enter a valid number';
    if (number < 0 && _category.name != 'Temperature') {
      return 'Value cannot be negative';
    }
    return null;
  }

  void _convert() {
    if (!_formKey.currentState!.validate()) return;
    final value = double.parse(_controller.text.trim());
    final result = convert(_category.name, _from, _to, value);
    setState(() {
      _result = '$value $_from = ${result.toStringAsFixed(4)} $_to';
    });
  }

  Widget _unitDropdown(String value, ValueChanged<String?> onChanged) {
    return DropdownButton<String>(
      value: value,
      isExpanded: true,
      items: _category.units
          .map((u) => DropdownMenuItem(value: u, child: Text(u)))
          .toList(),
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            DropdownButton<UnitCategory>(
              value: _category,
              isExpanded: true,
              items: categories
                  .map((c) => DropdownMenuItem(value: c, child: Text(c.name)))
                  .toList(),
              onChanged: _onCategoryChanged,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _controller,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Value',
                border: OutlineInputBorder(),
              ),
              validator: _validate,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _unitDropdown(_from, (v) => setState(() => _from = v!)),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Icon(Icons.arrow_forward),
                ),
                Expanded(
                  child: _unitDropdown(_to, (v) => setState(() => _to = v!)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: _convert, child: const Text('Convert')),
            const SizedBox(height: 24),
            Text(
              _result,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
      ),
    );
  }
}