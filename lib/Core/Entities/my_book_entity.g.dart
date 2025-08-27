// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_book_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MyBookEntityAdapter extends TypeAdapter<MyBookEntity> {
  @override
  final int typeId = 0;

  @override
  MyBookEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MyBookEntity(
      bookID: fields[0] as String?,
      bookImage: fields[1] as String?,
      bookUrL: fields[2] as String?,
      bookTitLe: fields[3] as String?,
      bookAuthor: fields[4] as String?,
      averageRating: fields[5] as num?,
      ratingsCount: fields[6] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, MyBookEntity obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.bookID)
      ..writeByte(1)
      ..write(obj.bookImage)
      ..writeByte(2)
      ..write(obj.bookUrL)
      ..writeByte(3)
      ..write(obj.bookTitLe)
      ..writeByte(4)
      ..write(obj.bookAuthor)
      ..writeByte(5)
      ..write(obj.averageRating)
      ..writeByte(6)
      ..write(obj.ratingsCount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MyBookEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
