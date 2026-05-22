import '../model/livro_model.dart';
import '../repositories/livro_repository.dart';

class LivroViewmodel {
  //Instância privada do repositório
  final LivroRepository _repository = LivroRepository(); // o underline esconde o repository da main
  //Acima foi criado uma instância privada do repository. Assim, a main não consegue ver o repository, apenas a ViewModel consegue.

  List<LivroModel> listarLivros() {
    //Acima é a função que pede os dados para o repository e os repassa para a tela de forma direta.
    return _repository.buscarLivros();
  }
}
