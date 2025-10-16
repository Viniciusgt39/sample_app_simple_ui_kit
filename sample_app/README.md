# Simple UI Kit - Showcase App

Aplicação Flutter (Sample app) que demonstra a implementação do **Simple UI Kit (Free Design System)** de Julieta Valle.

## 📱 Sobre o Projeto

Este é um sample app desenvolvido para demonstrar os componentes de um design system aplicado de forma prática e reutilizável em Flutter.

## 🎨 Design System

Baseado no [Simple UI Kit](https://www.figma.com/community/file/1130923011302574573) de Julieta Valle, implementando:

- **Tokens:** Cores, Tipografia (Poppins), Espaçamentos (Grid 8pt)
- **Componentes:** Botões, Inputs, Banners, Cards, Seletores
- **Theme:** Configuração global usando ThemeData

## 📁 Estrutura do Projeto
```
lib/
├── core/
│   └── theme/
│       └── app_theme.dart          # Tema global do app
├── design_system/
│   ├── tokens/                     # Design tokens
│   │   ├── app_colors.dart         # Paleta de cores
│   │   ├── app_typography.dart     # Estilos de texto
│   │   └── app_spacing.dart        # Espaçamentos
│   └── components/                 # Componentes reutilizáveis
│       ├── app_button.dart         # Botões (Primary/Secondary)
│       ├── app_input.dart          # Input fields
│       ├── app_password_input.dart # Input de senha
│       ├── app_banner.dart         # Banners/Notificações
│       ├── app_card.dart           # Cards
│       ├── app_checkbox.dart       # Checkbox
│       ├── app_radio.dart          # Radio button
│       └── app_switch.dart         # Toggle switch
└── features/
    └── showcase/
        └── view/
            └── showcase_page.dart  # Página de demonstração
```

## 🚀 Conceitos Aplicados

### Design Tokens
Variáveis de design centralizadas que garantem consistência visual:
- **Cores:** Paleta definida com propósito semântico (primary, success, error, etc)
- **Tipografia:** Escalas e pesos definidos
- **Espaçamento:** Sistema baseado em múltiplos de 8px

### Arquitetura Limpa
- Separação de responsabilidades (tokens → componentes → features)
- Componentes reutilizáveis e parametrizáveis
- Código DRY (Don't Repeat Yourself)

### Theme Configuration
Uso de `ThemeData` para aplicar estilos globalmente, permitindo:
- Acesso via `Theme.of(context)`
- Consistência automática em todo o app
- Fácil manutenção e modificação

## 🛠️ Como Rodar
```bash
# Clone o repositório
git clone https://github.com/Viniciusgt39/sample_app_simple_ui_kit.git

# Entre na pasta
cd sample_app

# Instale as dependências
flutter pub get

# Execute o app
flutter run
```

## 📚 O que aprendi:

- Estruturação de Design System em Flutter
- Criação de componentes reutilizáveis
- Uso de ThemeData e ThemeExtension
- Gerenciamento de estado com StatefulWidget
- Boas práticas de organização de código
- Git flow com branches e commits semânticos

## 👨‍💻 Desenvolvido por

Vinicius Rodrigues Araújo - Estudante de Engenharia de Software - UBEC

---

**Nota:** Este é um projeto acadêmico desenvolvido para demonstrar conhecimentos em Flutter e Design Systems.