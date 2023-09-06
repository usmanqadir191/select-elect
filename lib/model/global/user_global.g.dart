// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_global.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserGlobalAdapter extends TypeAdapter<UserGlobal> {
  @override
  final int typeId = 1;

  @override
  UserGlobal read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserGlobal(
      id: fields[1] as int?,
      firstName: fields[2] as String?,
      lastName: fields[3] as String?,
      email: fields[4] as String?,
      phoneNumber: fields[5] as String?,
      profileImage: fields[6] as String?,
      coverImage: fields[7] as String?,
      createdAt: fields[8] as String?,
      updatedAt: fields[9] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, UserGlobal obj) {
    writer
      ..writeByte(9)
      ..writeByte(1)
      ..write(obj.id)
      ..writeByte(2)
      ..write(obj.firstName)
      ..writeByte(3)
      ..write(obj.lastName)
      ..writeByte(4)
      ..write(obj.email)
      ..writeByte(5)
      ..write(obj.phoneNumber)
      ..writeByte(6)
      ..write(obj.profileImage)
      ..writeByte(7)
      ..write(obj.coverImage)
      ..writeByte(8)
      ..write(obj.createdAt)
      ..writeByte(9)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserGlobalAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
