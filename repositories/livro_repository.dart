import '../model/livro_model.dart';
import '../service/db.dart';

class LivroRepository {
  // Instância privada do banco de dados
  final DB _db = DB(); // O underline torna a variável privada (_db) significa que nenhuma outra aba além do repository...
  //... pode mexer no banco de dados.

  List<LivroModel> buscarLivros() { // O retorno é a lista da classe LivroModel, não de mapas
    final dadosBrutos = _db.getData(); //Chama a função do banco de dados e guarda a lista original de mapas na variável(dadosBrutos)

    //Converter cada Map da lista em um objeto LivroModel
    return dadosBrutos.map((map) => LivroModel.fromMap(map)).toList();
    //.map(...): passa por cada item da lista do banco de dados
    //LivroModel.fromMap(map): transforma aquele item de mapa em um objeto da classe
    // .toList(): Junta tudo de volta em uma lista limpa de livros.
  }
}
