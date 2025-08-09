import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:easy_manage/utils/utils.dart';
import 'package:flutter/cupertino.dart';

import '../providers/user_data_proider.dart';
import '../utils/constants.dart';
import '../models/user_model.dart';

class SupabaseService {


  static Future<Object> registerUser(String email,String password,String first_name,String last_name, String gender,String country,String city) async{
    // Email and password sign up
    try {
      final response = await Constants.supabase.auth.signUp(
        email: email,
        password: password,
      );

      final userId = response.user?.id;
      final userEmail = response.user?.email;

      await Constants.supabase.from('users').insert([
        {
          'user_id': userId,
          'first_name': first_name,
          'last_name': last_name,
          'gender': gender,
          'country': country,
          'city': city,
          'email': userEmail,
          'extra_data': null, // JSON veri
        }
      ]);

      return true;
    }catch(e){
      return e;
    }
  }

  static Future<bool> loginUser(String email,String password) async{
    // Email and password login
    try {
      await Constants.supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      return true;
    }catch(e){
      print("Hata : "+e.toString());
      return false;
    }
  }

  static Future<dynamic> fetchUserData() async {

    // Kullanıcı kimliğini almak (current session'dan)
    final user = Constants.supabase.auth.currentUser;
    if (user == null) {
      print('User is not logged in');
      return null;
    }

    final userId = user.id;

    // Kullanıcı verilerini çekmek
    try {
      final data = await Constants.supabase
          .from('users')
          .select()
          .eq('user_id', userId) // Sadece kendi user_id'ye ait veriyi çek
          .single();

      if (data != null) {
        print(data);
        return data;
      }else{
        return [];
      }

    } catch (e) {
      print("giriş yapılamadı! " + e.toString());
      return null;
    }
  }

  static Future<bool> sendData(Map<String,dynamic> extra_data,BuildContext context) async{
    try {
      await Constants.supabase.from('users').update({'extra_data': extra_data})
          .eq('user_id', Constants.supabase.auth.currentUser!.id);
      Utils.showPopUp(context, "Verileriniz Kaydedildi!", 'Başarılı!', ContentType.success);
      return true;
    }catch(e){
      Utils.showPopUp(context, "Kaydedilemedi!", 'Başarısız!', ContentType.failure);
      return false;
    }
  }

}