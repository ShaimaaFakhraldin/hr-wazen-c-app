class ProfileModel {
  const ProfileModel({
    this.id,
    this.name,
    this.jobTitle,
    this.image,
    this.email,
    this.phone,
    this.nationality,
    this.nationalId,
  });

  final String? id;
  final String? name;
  final String? jobTitle;
  final String? image;
  final String? email;
  final String? phone;
  final String? nationality;
  final String? nationalId;

  /// Create a copy of this model with updated fields
  ProfileModel copyWith({
    String? id,
    String? name,
    String? jobTitle,
    String? image,
    String? email,
    String? phone,
    String? nationality,
    String? nationalId,
  }) {
    return ProfileModel(
      id: id ?? this.id,
      name: name ?? this.name,
      jobTitle: jobTitle ?? this.jobTitle,
      image: image ?? this.image,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      nationality: nationality ?? this.nationality,
      nationalId: nationalId ?? this.nationalId,
    );
  }

  @override
  String toString() {
    return 'ProfileModel(id: $id, name: $name, jobTitle: $jobTitle, image: $image, email: $email, phone: $phone, nationality: $nationality, nationalId: $nationalId)';
  }
}
