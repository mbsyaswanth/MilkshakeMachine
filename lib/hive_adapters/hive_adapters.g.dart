// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class BlendProfileAdapter extends TypeAdapter<BlendProfile> {
  @override
  final typeId = 0;

  @override
  BlendProfile read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BlendProfile(
      id: fields[0] as String,
      name: fields[1] as String,
      qrCodeIdentifier: fields[2] as String?,
      description: fields[3] as String?,
      imageUrl: fields[4] as String?,
      isActive: fields[5] == null ? true : fields[5] as bool,
      version: fields[6] == null ? 1 : (fields[6] as num).toInt(),
      profileType: fields[7] as ProfileType,
      heaterTime: fields[8] == null ? 3000 : (fields[8] as num).toInt(),
      washingTime: fields[9] == null ? 5000 : (fields[9] as num).toInt(),
      fillingTime: fields[10] == null ? 500 : (fields[10] as num).toInt(),
      steps: (fields[11] as List).cast<BlendStep>(),
    );
  }

  @override
  void write(BinaryWriter writer, BlendProfile obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.qrCodeIdentifier)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.imageUrl)
      ..writeByte(5)
      ..write(obj.isActive)
      ..writeByte(6)
      ..write(obj.version)
      ..writeByte(7)
      ..write(obj.profileType)
      ..writeByte(8)
      ..write(obj.heaterTime)
      ..writeByte(9)
      ..write(obj.washingTime)
      ..writeByte(10)
      ..write(obj.fillingTime)
      ..writeByte(11)
      ..write(obj.steps);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BlendProfileAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class BlendStepAdapter extends TypeAdapter<BlendStep> {
  @override
  final typeId = 1;

  @override
  BlendStep read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BlendStep(
      stepNumber: (fields[0] as num).toInt(),
      blendingMotorSpeed: fields[1] == null ? 0 : (fields[1] as num).toInt(),
      setPosition: fields[2] == null ? 0 : (fields[2] as num).toInt(),
      linearMotorVelocity: fields[3] == null ? 0 : (fields[3] as num).toInt(),
      dwellTime: fields[4] == null ? 0 : (fields[4] as num).toInt(),
      heaterControlCmd: fields[5] == null ? false : fields[5] as bool,
      blendingMotorCmd: fields[6] == null ? false : fields[6] as bool,
      waterFillingCmd: fields[7] == null ? false : fields[7] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, BlendStep obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.stepNumber)
      ..writeByte(1)
      ..write(obj.blendingMotorSpeed)
      ..writeByte(2)
      ..write(obj.setPosition)
      ..writeByte(3)
      ..write(obj.linearMotorVelocity)
      ..writeByte(4)
      ..write(obj.dwellTime)
      ..writeByte(5)
      ..write(obj.heaterControlCmd)
      ..writeByte(6)
      ..write(obj.blendingMotorCmd)
      ..writeByte(7)
      ..write(obj.waterFillingCmd);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BlendStepAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ProfileTypeAdapter extends TypeAdapter<ProfileType> {
  @override
  final typeId = 2;

  @override
  ProfileType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return ProfileType.thickshake;
      case 1:
        return ProfileType.milkshake;
      case 2:
        return ProfileType.blend;
      default:
        return ProfileType.thickshake;
    }
  }

  @override
  void write(BinaryWriter writer, ProfileType obj) {
    switch (obj) {
      case ProfileType.thickshake:
        writer.writeByte(0);
      case ProfileType.milkshake:
        writer.writeByte(1);
      case ProfileType.blend:
        writer.writeByte(2);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProfileTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
