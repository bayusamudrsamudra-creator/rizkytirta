import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final SupabaseClient supabase = Supabase.instance.client;

  // LOGIN
  Future<Map<String, dynamic>?> login(String email, String password) async {
    final user = await supabase
        .from('users')
        .select()
        .eq('email', email)
        .eq('password', password)
        .single();
    return user;
  }

  // GET ALAT
  Future<List<Map<String, dynamic>>> getAlat() async {
    final data = await supabase.from('alat').select();
    return List<Map<String, dynamic>>.from(data);
  }

  // TAMBAH PEMINJAMAN
  Future<void> addPeminjaman(int userId, int alatId) async {
    await supabase.from('peminjaman').insert({
      'user_id': userId,
      'alat_id': alatId,
      'status': 'pinjam',
    });
  }
}
