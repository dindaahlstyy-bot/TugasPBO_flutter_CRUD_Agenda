import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/agenda.dart';

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  // GET ALL
  Future<List<Agenda>> getAgendas() async {
    final response = await http.get(Uri.parse('$baseUrl/agenda'));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Agenda.fromJson(json)).toList();
    } else {
      print(response.body);
      throw Exception('Failed to load agendas');
    }
  }

  // CREATE
  Future<Agenda> createAgenda(Agenda agenda) async {
    final response = await http.post(
      Uri.parse('$baseUrl/agenda'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(agenda.toJson()),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      return Agenda.fromJson(json.decode(response.body));
    } else {
      print(response.body);
      throw Exception('Failed to create agenda');
    }
  }

  // UPDATE
  Future<Agenda> updateAgenda(String id, Agenda agenda) async {
    final response = await http.put(
      Uri.parse('$baseUrl/agenda/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(agenda.toJson()),
    );

    if (response.statusCode == 200) {
      return Agenda.fromJson(json.decode(response.body));
    } else {
      print(response.body);
      throw Exception('Failed to update agenda');
    }
  }

  // DELETE
  Future<void> deleteAgenda(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/agenda/$id'));

    // Laravel biasanya return 200
    // Beberapa standar REST return 204
    if (response.statusCode == 200 || response.statusCode == 204) {
      print("Delete berhasil");
      return;
    } else {
      print("Delete gagal: ${response.statusCode}");
      print(response.body);
      throw Exception('Failed to delete agenda');
    }
  }
}
