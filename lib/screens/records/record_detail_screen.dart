import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../models/farm_record_models.dart';
import '../../providers/farm_records_provider.dart';

class RecordDetailScreen extends StatefulWidget {
  final RecordCategory category;

  const RecordDetailScreen({super.key, required this.category});

  @override
  State<RecordDetailScreen> createState() => _RecordDetailScreenState();
}

class _RecordDetailScreenState extends State<RecordDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final recordsProvider = Provider.of<FarmRecordsProvider>(context);
    final records = recordsProvider.getRecords(widget.category.id);
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.category.name,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black54),
            onPressed: () {},
          ),
        ],
      ),
      body: records.isEmpty ? _buildEmptyState() : _buildRecordsList(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddRecordDialog(),
        backgroundColor: Colors.white,
        foregroundColor: widget.category.color,
        elevation: 4,
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: widget.category.color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              widget.category.icon,
              size: 64,
              color: widget.category.color,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No ${widget.category.name} Yet',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              widget.category.description,
              style: const TextStyle(fontSize: 14, color: Colors.black54),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecordsList() {
    final recordsProvider = Provider.of<FarmRecordsProvider>(context);
    final records = recordsProvider.getRecords(widget.category.id);
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: records.length,
      itemBuilder: (context, index) {
        return _buildRecordCard(records[index], index);
      },
    );
  }

  Widget _buildRecordCard(Map<String, dynamic> record, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: widget.category.color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                widget.category.icon,
                color: widget.category.color,
                size: 24,
              ),
            ),
            title: Text(
              record['title'] ?? 'Record ${index + 1}',
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            subtitle: Text(
              _formatDate(record['date']),
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
            trailing: PopupMenuButton(
              icon: const Icon(Icons.more_vert),
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'view',
                  child: Row(
                    children: [
                      Icon(Icons.visibility, size: 20),
                      SizedBox(width: 8),
                      Text('View Details'),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: 'edit',
                  child: Row(
                    children: [
                      Icon(Icons.edit, size: 20),
                      SizedBox(width: 8),
                      Text('Edit'),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete, size: 20, color: Colors.red),
                      SizedBox(width: 8),
                      Text('Delete', style: TextStyle(color: Colors.red)),
                    ],
                  ),
                ),
              ],
              onSelected: (value) {
                if (value == 'view') {
                  _viewRecordDetails(record);
                } else if (value == 'edit') {
                  _showEditRecordDialog(record, index);
                } else if (value == 'delete') {
                  _deleteRecord(index);
                }
              },
            ),
          ),
          if (record['description'] != null && record['description'].isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Text(
                record['description'],
                style: const TextStyle(fontSize: 13, color: Colors.black87),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          if (record['attachments'] != null &&
              (record['attachments'] as List).isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Wrap(
                spacing: 8,
                children: [
                  for (var attachment in record['attachments'])
                    Chip(
                      avatar: Icon(_getFileIcon(attachment['type']), size: 16),
                      label: Text(
                        attachment['name'],
                        style: const TextStyle(fontSize: 11),
                      ),
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  void _showAddRecordDialog() {
    final recordsProvider = Provider.of<FarmRecordsProvider>(
      context,
      listen: false,
    );
    showDialog(
      context: context,
      builder: (context) => RecordFormDialog(
        category: widget.category,
        onSave: (recordData) {
          recordsProvider.addRecord(widget.category.id, recordData);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Record added successfully')),
          );
        },
      ),
    );
  }

  void _showEditRecordDialog(Map<String, dynamic> record, int index) {
    final recordsProvider = Provider.of<FarmRecordsProvider>(
      context,
      listen: false,
    );
    showDialog(
      context: context,
      builder: (context) => RecordFormDialog(
        category: widget.category,
        existingRecord: record,
        onSave: (recordData) {
          recordsProvider.updateRecord(widget.category.id, index, recordData);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Record updated successfully')),
          );
        },
      ),
    );
  }

  void _deleteRecord(int index) {
    final recordsProvider = Provider.of<FarmRecordsProvider>(
      context,
      listen: false,
    );
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Record'),
        content: const Text('Are you sure you want to delete this record?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              recordsProvider.deleteRecord(widget.category.id, index);
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Record deleted')));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _viewRecordDetails(Map<String, dynamic> record) {
    showDialog(
      context: context,
      builder: (context) =>
          RecordDetailsDialog(category: widget.category, record: record),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  IconData _getFileIcon(String type) {
    if (type == 'image') return Icons.image;
    if (type == 'pdf') return Icons.picture_as_pdf;
    return Icons.attach_file;
  }
}

// Record Form Dialog
class RecordFormDialog extends StatefulWidget {
  final RecordCategory category;
  final Map<String, dynamic>? existingRecord;
  final Function(Map<String, dynamic>) onSave;

  const RecordFormDialog({
    super.key,
    required this.category,
    this.existingRecord,
    required this.onSave,
  });

  @override
  State<RecordFormDialog> createState() => _RecordFormDialogState();
}

class _RecordFormDialogState extends State<RecordFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late DateTime _selectedDate;
  List<Map<String, dynamic>> _attachments = [];
  final ImagePicker _imagePicker = ImagePicker();

  // Category-specific fields
  final Map<String, TextEditingController> _fieldControllers = {};

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.existingRecord?['title'] ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.existingRecord?['description'] ?? '',
    );
    _selectedDate = widget.existingRecord?['date'] ?? DateTime.now();
    _attachments = List<Map<String, dynamic>>.from(
      widget.existingRecord?['attachments'] ?? [],
    );
    _initializeCategoryFields();
  }

  void _initializeCategoryFields() {
    final fields = _getCategoryFields();
    for (var field in fields) {
      _fieldControllers[field['key']] = TextEditingController(
        text: widget.existingRecord?[field['key']]?.toString() ?? '',
      );
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    for (var controller in _fieldControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 600, maxHeight: 700),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: widget.category.color,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  topRight: Radius.circular(4),
                ),
              ),
              child: Row(
                children: [
                  Icon(widget.category.icon, color: Colors.white, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.existingRecord == null
                          ? 'Add ${widget.category.name}'
                          : 'Edit ${widget.category.name}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            // Form
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      TextFormField(
                        controller: _titleController,
                        decoration: const InputDecoration(
                          labelText: 'Title *',
                          hintText: 'Enter record title',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.title),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a title';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      // Date
                      InkWell(
                        onTap: _selectDate,
                        child: InputDecorator(
                          decoration: const InputDecoration(
                            labelText: 'Date *',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.calendar_today),
                          ),
                          child: Text(
                            '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Category-specific fields
                      ..._buildCategoryFields(),
                      const SizedBox(height: 16),
                      // Description
                      TextFormField(
                        controller: _descriptionController,
                        decoration: const InputDecoration(
                          labelText: 'Description',
                          hintText: 'Enter detailed description',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.description),
                        ),
                        maxLines: 4,
                      ),
                      const SizedBox(height: 16),
                      // Attachments
                      _buildAttachmentsSection(),
                    ],
                  ),
                ),
              ),
            ),
            // Actions
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                border: Border(top: BorderSide(color: Colors.grey[300]!)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: _saveRecord,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: widget.category.color,
                    ),
                    child: const Text('Save Record'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildCategoryFields() {
    final fields = _getCategoryFields();
    return fields.map((field) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: TextFormField(
          controller: _fieldControllers[field['key']],
          decoration: InputDecoration(
            labelText: field['label'],
            hintText: field['hint'],
            border: const OutlineInputBorder(),
            prefixIcon: Icon(field['icon']),
          ),
          keyboardType: field['type'] == 'number'
              ? TextInputType.number
              : TextInputType.text,
        ),
      );
    }).toList();
  }

  List<Map<String, dynamic>> _getCategoryFields() {
    switch (widget.category.id) {
      case 'vaccination':
        return [
          {
            'key': 'animalId',
            'label': 'Animal ID',
            'hint': 'e.g., COW-001',
            'icon': Icons.pets,
            'type': 'text',
          },
          {
            'key': 'vaccineName',
            'label': 'Vaccine Name',
            'hint': 'e.g., FMD, Newcastle',
            'icon': Icons.vaccines,
            'type': 'text',
          },
          {
            'key': 'batchNumber',
            'label': 'Batch Number',
            'hint': 'Vaccine batch number',
            'icon': Icons.numbers,
            'type': 'text',
          },
          {
            'key': 'veterinarian',
            'label': 'Veterinarian',
            'hint': 'Vet name',
            'icon': Icons.person,
            'type': 'text',
          },
          {
            'key': 'cost',
            'label': 'Cost (KES)',
            'hint': '0.00',
            'icon': Icons.money,
            'type': 'number',
          },
        ];
      case 'breeding':
        return [
          {
            'key': 'animalId',
            'label': 'Animal ID',
            'hint': 'e.g., COW-001',
            'icon': Icons.pets,
            'type': 'text',
          },
          {
            'key': 'breedingMethod',
            'label': 'Method',
            'hint': 'Natural or AI',
            'icon': Icons.science,
            'type': 'text',
          },
          {
            'key': 'bullId',
            'label': 'Bull/Sire ID',
            'hint': 'Bull identification',
            'icon': Icons.pets,
            'type': 'text',
          },
          {
            'key': 'cost',
            'label': 'Cost (KES)',
            'hint': '0.00',
            'icon': Icons.money,
            'type': 'number',
          },
        ];
      case 'market':
        return [
          {
            'key': 'productName',
            'label': 'Product',
            'hint': 'e.g., Milk, Eggs',
            'icon': Icons.shopping_bag,
            'type': 'text',
          },
          {
            'key': 'quantity',
            'label': 'Quantity',
            'hint': 'Amount sold',
            'icon': Icons.numbers,
            'type': 'number',
          },
          {
            'key': 'pricePerUnit',
            'label': 'Price per Unit (KES)',
            'hint': '0.00',
            'icon': Icons.money,
            'type': 'number',
          },
          {
            'key': 'buyer',
            'label': 'Buyer',
            'hint': 'Customer name',
            'icon': Icons.person,
            'type': 'text',
          },
        ];
      case 'maintenance':
        return [
          {
            'key': 'equipmentName',
            'label': 'Equipment',
            'hint': 'e.g., Tractor, Pump',
            'icon': Icons.build,
            'type': 'text',
          },
          {
            'key': 'issue',
            'label': 'Issue/Service',
            'hint': 'What was done',
            'icon': Icons.report_problem,
            'type': 'text',
          },
          {
            'key': 'technician',
            'label': 'Technician',
            'hint': 'Who performed service',
            'icon': Icons.person,
            'type': 'text',
          },
          {
            'key': 'cost',
            'label': 'Cost (KES)',
            'hint': '0.00',
            'icon': Icons.money,
            'type': 'number',
          },
        ];
      default:
        return [
          {
            'key': 'amount',
            'label': 'Amount (KES)',
            'hint': '0.00',
            'icon': Icons.money,
            'type': 'number',
          },
        ];
    }
  }

  Widget _buildAttachmentsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Attachments',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.camera_alt),
              onPressed: _pickImage,
              tooltip: 'Add Photo',
            ),
            IconButton(
              icon: const Icon(Icons.attach_file),
              onPressed: _pickFile,
              tooltip: 'Add File',
            ),
          ],
        ),
        if (_attachments.isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _attachments.map((attachment) {
              return Chip(
                avatar: Icon(
                  attachment['type'] == 'image'
                      ? Icons.image
                      : Icons.picture_as_pdf,
                  size: 18,
                ),
                label: Text(
                  attachment['name'],
                  style: const TextStyle(fontSize: 12),
                ),
                deleteIcon: const Icon(Icons.close, size: 18),
                onDeleted: () {
                  setState(() {
                    _attachments.remove(attachment);
                  });
                },
              );
            }).toList(),
          ),
        ],
      ],
    );
  }

  Future<void> _pickImage() async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (image != null) {
      setState(() {
        _attachments.add({
          'name': image.name,
          'path': image.path,
          'type': 'image',
        });
      });
    }
  }

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );
    if (result != null) {
      setState(() {
        _attachments.add({
          'name': result.files.single.name,
          'path': result.files.single.path,
          'type': 'pdf',
        });
      });
    }
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _saveRecord() {
    if (_formKey.currentState!.validate()) {
      final recordData = {
        'id':
            widget.existingRecord?['id'] ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        'title': _titleController.text,
        'date': _selectedDate,
        'description': _descriptionController.text,
        'attachments': _attachments,
      };

      // Add category-specific fields
      _fieldControllers.forEach((key, controller) {
        recordData[key] = controller.text;
      });

      widget.onSave(recordData);
      Navigator.pop(context);
    }
  }
}

// Record Details Dialog
class RecordDetailsDialog extends StatelessWidget {
  final RecordCategory category;
  final Map<String, dynamic> record;

  const RecordDetailsDialog({
    super.key,
    required this.category,
    required this.record,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 500, maxHeight: 600),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: category.color,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  topRight: Radius.circular(4),
                ),
              ),
              child: Row(
                children: [
                  Icon(category.icon, color: Colors.white, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      record['title'] ?? 'Record Details',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow('Date', _formatDate(record['date'])),
                    const Divider(height: 24),
                    // Category-specific fields
                    ...record.entries
                        .where(
                          (e) =>
                              e.key != 'id' &&
                              e.key != 'title' &&
                              e.key != 'date' &&
                              e.key != 'description' &&
                              e.key != 'attachments',
                        )
                        .map(
                          (e) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _buildDetailRow(
                              _formatFieldName(e.key),
                              e.value?.toString() ?? 'N/A',
                            ),
                          ),
                        ),
                    if (record['description'] != null &&
                        record['description'].isNotEmpty) ...[
                      const Divider(height: 24),
                      const Text(
                        'Description',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        record['description'],
                        style: const TextStyle(fontSize: 14),
                      ),
                    ],
                    if (record['attachments'] != null &&
                        (record['attachments'] as List).isNotEmpty) ...[
                      const Divider(height: 24),
                      const Text(
                        'Attachments',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: (record['attachments'] as List).map((att) {
                          return Chip(
                            avatar: Icon(
                              att['type'] == 'image'
                                  ? Icons.image
                                  : Icons.picture_as_pdf,
                              size: 18,
                            ),
                            label: Text(
                              att['name'],
                              style: const TextStyle(fontSize: 12),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            // Footer
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                border: Border(top: BorderSide(color: Colors.grey[300]!)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Close'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black54,
            ),
          ),
        ),
        Expanded(child: Text(value, style: const TextStyle(fontSize: 14))),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _formatFieldName(String key) {
    return key
        .replaceAllMapped(RegExp(r'([A-Z])'), (match) => ' ${match.group(0)}')
        .trim()
        .split(' ')
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }
}
