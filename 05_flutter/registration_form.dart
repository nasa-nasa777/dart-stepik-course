// Форма регистрации на мероприятие (8 разных виджетов + кнопка «Отправить»)
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: RegistrationPage()));

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final nameCtrl = TextEditingController(); // 1. TextField
  final emailCtrl = TextEditingController(); // 2. TextField (email)
  String? city; // 3. DropdownButton
  String gender = 'Мужской'; // 4. Radio
  bool needHotel = false; // 5. Switch
  bool agree = false; // 6. Checkbox
  double age = 20; // 7. Slider
  DateTime? date; // 8. DatePicker

  String _fmt(DateTime d) => '${d.day}.${d.month}.${d.year}';

  void _submit() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Ваши данные'),
        content: Text(
          'ФИО: ${nameCtrl.text}\n'
          'Email: ${emailCtrl.text}\n'
          'Город: ${city ?? '-'}\n'
          'Пол: $gender\n'
          'Гостиница: ${needHotel ? 'да' : 'нет'}\n'
          'Возраст: ${age.round()}\n'
          'Дата: ${date == null ? '-' : _fmt(date!)}\n'
          'Согласие: ${agree ? 'да' : 'нет'}',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Регистрация на мероприятие')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'ФИО')),
          TextField(
            controller: emailCtrl,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
          const SizedBox(height: 12),
          DropdownButton<String>(
            value: city,
            hint: const Text('Город'),
            isExpanded: true,
            items: ['Алматы', 'Астана', 'Шымкент']
                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                .toList(),
            onChanged: (v) => setState(() => city = v),
          ),
          const Text('Пол'),
          for (final g in ['Мужской', 'Женский'])
            RadioListTile<String>(
              title: Text(g),
              value: g,
              groupValue: gender,
              onChanged: (v) => setState(() => gender = v!),
            ),
          SwitchListTile(
            title: const Text('Нужна гостиница'),
            value: needHotel,
            onChanged: (v) => setState(() => needHotel = v),
          ),
          Text('Возраст: ${age.round()}'),
          Slider(
            value: age,
            min: 14,
            max: 80,
            divisions: 66,
            onChanged: (v) => setState(() => age = v),
          ),
          ListTile(
            title: Text(date == null ? 'Дата посещения' : 'Дата: ${_fmt(date!)}'),
            trailing: const Icon(Icons.calendar_today),
            onTap: () async {
              final d = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime.now(),
                lastDate: DateTime(2030),
              );
              if (d != null) setState(() => date = d);
            },
          ),
          CheckboxListTile(
            title: const Text('Согласен на обработку данных'),
            value: agree,
            onChanged: (v) => setState(() => agree = v!),
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _submit, child: const Text('Отправить')),
        ],
      ),
    );
  }
}
