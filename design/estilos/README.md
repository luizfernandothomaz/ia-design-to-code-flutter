Exportações da página de estilos do Figma ficam em `car-rent-system-design/` (Color Style, Typography, Button, Cards, Content, Icon).
`tokens.json` é a transcrição delas. `lib/design_system/tokens/app_tokens.dart` espelha o `tokens.json`
e `test/design_system/tokens/app_tokens_test.dart` falha se os dois divergirem.

Atenção: os PNGs exportados renderizam as cores deslocadas (ex.: #3563E9 aparece como #437CEE).
Vale sempre o hex escrito no rótulo da amostra, nunca a cor amostrada do pixel.
