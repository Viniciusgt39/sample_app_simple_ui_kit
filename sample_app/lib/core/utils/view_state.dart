/// Estados possíveis de uma View
enum ViewState {
  initial,   // Estado inicial
  loading,   // Carregando dados
  success,   // Dados carregados com sucesso
  error,     // Erro ao carregar
}