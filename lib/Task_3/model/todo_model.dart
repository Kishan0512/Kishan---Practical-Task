import 'dart:ui';

class TodoModel {
  final int? id;
  final String title;
  final String description;
  final int min;
  final int sec;
  final String status;
  final int remainMin;
  final int remainSec;

  const TodoModel({
    this.id,
    required this.title,
    required this.description,
    required this.min,
    required this.sec,
    required this.status,
    required this.remainMin,
    required this.remainSec,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'min': min,
      'sec': sec,
      'status': status,
      'remainMin': remainMin,
      'remainSec': remainSec,
    };
  }

  factory TodoModel.fromMap(Map<String, dynamic> map) {
    return TodoModel(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      min: map['min'],
      sec: map['sec'],
      status: map['status'],
      remainMin: map['remainMin'],
      remainSec: map['remainSec'],
    );
  }

  TodoModel copyWith({
    int? id,
    String? title,
    String? description,
    int? min,
    int? sec,
    String? status,
    int? remainMin,
    int? remainSec,
  }) {
    return TodoModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      min: min ?? this.min,
      sec: sec ?? this.sec,
      status: status ?? this.status,
      remainMin: remainMin ?? this.remainMin,
      remainSec: remainSec ?? this.remainSec,
    );
  }
}
