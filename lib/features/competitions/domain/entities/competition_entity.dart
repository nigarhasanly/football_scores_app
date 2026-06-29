import 'package:equatable/equatable.dart';

class CompetitionEntity extends Equatable {
  final int id;
  final String name;
  final String code;
  final String type;
  final String emblem;

  const CompetitionEntity({
    required this.id,
    required this.name,
    required this.code,
    required this.type,
    required this.emblem,
  });

  @override
  List<Object?> get props => [id, name, code, type, emblem];
}
