class LivroModel {
  final String titulo; //Definindo variável imutável (final)
  final String autor;
  final int anoPublicacao;
  final String genero;
  final int paginas;

  LivroModel({
    required this.titulo, // A required obriga criar o objeto. O this joga o valor direto para a variável da classe
    required this.autor,
    required this.anoPublicacao,
    required this.genero,
    required this.paginas,
  });

  //Construtor de fábrica para converter o Map do DB em Objeto
  factory LivroModel.fromMap(Map<String, dynamic> map) {
    return LivroModel(
      titulo: map['titulo'] ?? '',
      autor: map['autor'] ?? '',
      anoPublicacao: map['anoPublicacao'] ?? 0,
      genero: map['genero'] ?? '',
      paginas: map['paginas'] ?? 0,
      );
  }
}
