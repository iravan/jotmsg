// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'JotMsg';

  @override
  String welcomeToApp(String appName) {
    return 'Bem-vindo ao $appName!';
  }

  @override
  String get createMessages => 'Criar Mensagens';

  @override
  String get createMessagesDescription =>
      'Digite sua mensagem na caixa de entrada na parte inferior e toque no botão de enviar para salvá-la.';

  @override
  String get tagMessages => 'Marcar Mensagens';

  @override
  String get tagMessagesDescription =>
      'Toque em \"Marcar mensagem\" acima da caixa de entrada para atribuir tags às suas mensagens. Você pode selecionar várias tags por mensagem.';

  @override
  String get filterByTags => 'Filtrar por Tags';

  @override
  String get filterByTagsDescription =>
      'Toque em qualquer tag no topo para filtrar mensagens. Toque em \"Todas\" para ver todas as mensagens.';

  @override
  String get searchMessages => 'Pesquisar Mensagens';

  @override
  String get searchMessagesDescription =>
      'Toque no ícone de pesquisa no canto superior direito para pesquisar em suas mensagens. A pesquisa também funciona com filtros de tags.';

  @override
  String get createNewTags => 'Criar Novas Tags';

  @override
  String get createNewTagsDescription =>
      'Na área de seleção de tags, toque em \"Nova Tag\" para criar tags personalizadas (máximo de 15 caracteres, até 10 tags).';

  @override
  String get editTags => 'Editar Tags';

  @override
  String get editTagsDescription =>
      'Mantenha pressionada qualquer tag na linha de filtros ou na área de seleção de tags para editá-la ou excluí-la.';

  @override
  String get deleteMessages => 'Excluir Mensagens';

  @override
  String get deleteMessagesDescription =>
      'Deslize para a esquerda em uma mensagem para excluí-la. Toque em Desfazer na barra para restaurá-la.';

  @override
  String get copyMessages => 'Copiar Mensagens';

  @override
  String get copyMessagesDescription =>
      'Toque no ícone de copiar em qualquer mensagem para copiar seu texto para a área de transferência.';

  @override
  String get openLinks => 'Abrir Links';

  @override
  String get openLinksDescription =>
      'Mantenha pressionada qualquer mensagem contendo um link (https:// ou http://) para abri-lo no seu navegador.';

  @override
  String get exportImport => 'Exportar e Importar';

  @override
  String get exportImportDescription =>
      'Use o menu (⋮) no canto superior direito para exportar seus dados como CSV ou importar de um arquivo CSV.';

  @override
  String get manageMessageTags => 'Gerenciar Tags de Mensagens';

  @override
  String get manageMessageTagsDescription =>
      'Toque no ícone \"mais opções\" (⋮) em qualquer mensagem para adicionar ou remover tags.';

  @override
  String get gotIt => 'Entendi!';

  @override
  String get searchMessagesHint => 'Pesquisar mensagens...';

  @override
  String get helpTutorial => 'Ajuda e Tutorial';

  @override
  String get exportData => 'Exportar Dados';

  @override
  String get importData => 'Importar Dados';

  @override
  String get noMessagesYet => 'Ainda não há mensagens. Comece a digitar!';

  @override
  String get noMatchingMessages => 'Nenhuma mensagem correspondente';

  @override
  String get messageDeleted => 'Mensagem excluída';

  @override
  String get undo => 'Desfazer';

  @override
  String get selectTags => 'Selecionar tags:';

  @override
  String get newTag => 'Nova Tag';

  @override
  String get tagMessage => 'Marcar mensagem';

  @override
  String get hideTags => 'Ocultar tags';

  @override
  String get typeYourMessage => 'Digite sua mensagem...';

  @override
  String get manageTags => 'Gerenciar Tags';

  @override
  String get edit => 'Editar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Salvar';

  @override
  String get delete => 'Excluir';

  @override
  String get editMessage => 'Editar Mensagem';

  @override
  String get editYourMessage => 'Edite sua mensagem...';

  @override
  String get messageUpdated => 'Mensagem atualizada';

  @override
  String get messageCannotBeEmpty => 'A mensagem não pode estar vazia';

  @override
  String get createNewTag => 'Criar Nova Tag';

  @override
  String get enterTagName => 'Digite o nome da tag (máximo de 15 caracteres)';

  @override
  String get maximumTagsAllowed => 'Máximo de 10 tags permitidas';

  @override
  String get create => 'Criar';

  @override
  String get editTag => 'Editar Tag';

  @override
  String get deleteTag => 'Excluir Tag';

  @override
  String deleteTagConfirmation(String tag) {
    return 'Tem certeza de que deseja excluir \"$tag\"? Isso removerá a tag de todas as mensagens.';
  }

  @override
  String tagDeleted(String tag) {
    return 'Tag \"$tag\" excluída';
  }

  @override
  String get messageCopiedToClipboard =>
      'Mensagem copiada para a área de transferência';

  @override
  String couldNotOpenUrl(String url) {
    return 'Não foi possível abrir $url';
  }

  @override
  String errorOpeningLink(String error) {
    return 'Erro ao abrir link: $error';
  }

  @override
  String get today => 'Hoje';

  @override
  String get yesterday => 'Ontem';

  @override
  String get exportSuccess => 'Dados exportados com sucesso!';

  @override
  String exportFailed(String error) {
    return 'Falha na exportação: $error';
  }

  @override
  String saveAppExport(String appName) {
    return 'Salvar Exportação de $appName';
  }

  @override
  String get csvFileEmpty => 'O arquivo CSV está vazio';

  @override
  String get importDataTitle => 'Importar Dados';

  @override
  String get importDataConfirmation =>
      'Isso substituirá todas as mensagens e tags atuais. Tem certeza de que deseja continuar?';

  @override
  String get import => 'Importar';

  @override
  String get onlyFirstTagsImported =>
      'Apenas as primeiras 10 tags importadas (limite máximo)';

  @override
  String dataImportedSuccessfully(int count) {
    return 'Dados importados com sucesso! ($count mensagens)';
  }

  @override
  String importFailed(String error) {
    return 'Falha na importação: $error';
  }

  @override
  String get all => 'Todas';

  @override
  String get work => 'Trabalho';

  @override
  String get personal => 'Pessoal';

  @override
  String get ideas => 'Ideias';

  @override
  String get health => 'Saúde';

  @override
  String get finance => 'Finanças';

  @override
  String get other => 'Outro';

  @override
  String get shareViaQrCode => 'Compartilhar via QR Code';

  @override
  String get scanQrCode => 'Escanear QR Code';

  @override
  String get close => 'Fechar';

  @override
  String get chooseThemeColor => 'Escolher Cor do Tema';

  @override
  String get customColor => 'Cor Personalizada';

  @override
  String get apply => 'Aplicar';

  @override
  String get brightness => 'Brilho:';

  @override
  String get noDataToShare => 'Nenhum dado para compartilhar';

  @override
  String failedToGenerateQrCode(String error) {
    return 'Falha ao gerar QR Code: $error';
  }

  @override
  String failedToImportQrCodeData(String error) {
    return 'Falha ao importar dados do QR Code: $error';
  }

  @override
  String ipfsHashDisplay(String hash) {
    return 'Hash IPFS: $hash\n\nEscanear QR Code para importar dados';
  }

  @override
  String get scanQrCodeToImport => 'Escanear QR Code para importar dados';

  @override
  String get dataTooLargeForQrCode =>
      'Dados muito grandes para QR Code. Por favor, use exportar/importar em vez disso.';

  @override
  String get shareViaQrCodeDescription =>
      'Compartilhe seus dados via link IPFS codificado no QR Code. Outros podem escanear o QR Code para importar seus dados da rede IPFS.';

  @override
  String get scanQrCodeDescription =>
      'Escaneie um QR Code contendo um link IPFS para importar dados da rede IPFS.';

  @override
  String get changeThemeColor => 'Alterar cor do tema';

  @override
  String get changeTagColor => 'Alterar cor da etiqueta';

  @override
  String get copyMessage => 'Copiar mensagem';

  @override
  String get cameraError => 'Erro da câmera';

  @override
  String get pleaseGrantCameraPermission =>
      'Por favor, conceda permissão da câmera nas Configurações';

  @override
  String get drawing => 'Desenho';

  @override
  String get drawingEmpty => 'O desenho está vazio';

  @override
  String get drawingNotFound => 'Desenho não encontrado';

  @override
  String get clear => 'Limpar';

  @override
  String get formatBold => 'Negrito';

  @override
  String get formatItalic => 'Itálico';

  @override
  String get photos => 'Fotos';

  @override
  String get photoAccessDenied =>
      'Acesso às fotos negado. Permita nas Configurações.';

  @override
  String get photoPickerFailed => 'Não foi possível abrir o seletor de fotos';

  @override
  String get changeAppIcon => 'Alterar ícone do app';

  @override
  String get chooseAppIcon => 'Escolher ícone do app';

  @override
  String get chooseAppIconHint => 'Selecione qual ícone usar na tela inicial.';

  @override
  String get appIconDefaultDesc => 'Ícone original do JotMsg';

  @override
  String get appIconAlternateDesc => 'Ícone de estilo alternativo';

  @override
  String get appIconAlternate2 => 'Alternativo 2';

  @override
  String get appIconAlternate2Desc => 'Segundo ícone alternativo';

  @override
  String get appIconChangeNotSupported =>
      'A alteração do ícone não é suportada neste dispositivo.';

  @override
  String get appIconDefault => 'Padrão';

  @override
  String get appIconAlternate => 'Alternativo';

  @override
  String get appIconChanged => 'Ícone do app alterado.';
}
