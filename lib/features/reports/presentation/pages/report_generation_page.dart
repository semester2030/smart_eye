import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../injection_container.dart' as di;
import '../../domain/entities/report_entity.dart';
import '../bloc/report_bloc.dart';
import 'report_view_page.dart';

class ReportGenerationPage extends StatefulWidget {
  final String initialType;

  const ReportGenerationPage({
    Key? key,
    required this.initialType,
  }) : super(key: key);

  @override
  State<ReportGenerationPage> createState() => _ReportGenerationPageState();
}

class _ReportGenerationPageState extends State<ReportGenerationPage> {
  final _formKey = GlobalKey<FormState>();
  late String _selectedType;
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _selectedType = widget.initialType;
  }

  String _getReportTypeName(String type) {
    switch (type) {
      case 'monitoring':
        return 'تقرير المراقبة';
      case 'performance':
        return 'تقرير الأداء';
      case 'violation':
        return 'تقرير المخالفات';
      case 'hygiene':
        return 'تقرير النظافة';
      default:
        return 'تقرير';
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<ReportBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text('إنشاء ${_getReportTypeName(_selectedType)}'),
        ),
        body: BlocConsumer<ReportBloc, ReportState>(
          listener: (context, state) {
            if (state is ReportError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            } else if (state is ReportGenerated) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ReportViewPage(report: state.report),
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is ReportLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            return Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownButtonFormField<String>(
                      value: _selectedType,
                      decoration: const InputDecoration(
                        labelText: 'نوع التقرير',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        DropdownMenuItem(
                          value: 'monitoring',
                          child: Text('تقرير المراقبة'),
                        ),
                        DropdownMenuItem(
                          value: 'performance',
                          child: Text('تقرير الأداء'),
                        ),
                        DropdownMenuItem(
                          value: 'violation',
                          child: Text('تقرير المخالفات'),
                        ),
                        DropdownMenuItem(
                          value: 'hygiene',
                          child: Text('تقرير النظافة'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            _selectedType = value;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    ListTile(
                      title: const Text('تاريخ البداية'),
                      subtitle: Text(
                        '${_startDate.year}/${_startDate.month}/${_startDate.day}',
                      ),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: _startDate,
                          firstDate: DateTime(2000),
                          lastDate: DateTime.now(),
                        );
                        if (date != null) {
                          setState(() {
                            _startDate = date;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    ListTile(
                      title: const Text('تاريخ النهاية'),
                      subtitle: Text(
                        '${_endDate.year}/${_endDate.month}/${_endDate.day}',
                      ),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: _endDate,
                          firstDate: DateTime(2000),
                          lastDate: DateTime.now(),
                        );
                        if (date != null) {
                          setState(() {
                            _endDate = date;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<ReportBloc>().add(
                                GenerateReport(
                                  type: _selectedType,
                                  startDate: _startDate,
                                  endDate: _endDate,
                                ),
                              );
                        }
                      },
                      child: const Text('إنشاء التقرير'),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
} 
