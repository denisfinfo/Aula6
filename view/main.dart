import '../view_model/livro_viewmodel.dart';
void main() {
  //Instância apenas a ViewModel
  final viewModel = LivroViewmodel(); //A ViewModel é visível.

  //Busca a Lista de Livros tratada pela ViewModel
  final livros = viewModel.listarLivros(); //Pede a lista de livros já convertidos.

  print('===============================');
  print('    CATÁLOGO DA LIVRARIA       ');
  print('===============================\n');

  for (var livro in livros) { //Repetição que roda o código de dentro para cada livro encontrado na lista
    print('📖 Título: ${livro.titulo}');//${livro.titulo} interpolação de String, pega a propriedade do objeto e coloca no meio do texto para exibição.
    print('✍ Autor: ${livro.autor}');
    print('📅 Ano ${livro.anoPublicacao}');
    print('🎭 Gênero: ${livro.genero}');
    print('📑 Páginas: ${livro.paginas} págs.');
    print('--------------------------------------');
  }//Os icones ou emojis win+.
}
