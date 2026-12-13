# Change: tela-payment

## Por quê
Implementar a Payment web (`design/telas/car-rent-web/HF - Payment  Car Rent.png`, 1440 × 2844): formulário em 4
etapas (Billing, Rental, Payment Method, Confirmation) e o resumo do aluguel ao lado.

## O que muda
- `AppTopBar`: `search` opcional. Sem busca, as ações ficam à direita (a Payment não tem busca).
- Componentes novos (teste + golden):
  - `FormSection` (`form_section/`): card com `SectionHeader` e conteúdo; `FormFieldRow` (colunas iguais a 32, vaga
    vazia mantida) e `FormFieldColumn` (linhas a 24).
  - `RentalSummaryCard` (`rental_summary_card/`): cabeçalho, foto + nome + avaliação, divisória, linhas de preço,
    cupom e total.
  - `AppNote` (`app_note/`): ícone, título e texto (bloco "All your data are safe").
- Tokens: `componentes.secaoFormulario`, `resumoAluguel`, `nota`, `paginaPagamento`, com paridade em
  `app_tokens_test.dart`.
- Tela `lib/features/payment/payment/` com mock, widget test, golden (1440 × 2844), rota `/payment` e manifesto.

## Medições (PNG 2x, em pt)
| Item | Imagem | Token |
|---|---|---|
| Margem da página, gap entre colunas e entre seções | 32 | `xxl` |
| Colunas | 852 e 492 | flex 7:4 |
| Cabeçalho → campos | ~31 | `xxl` |
| Linhas de campos | ~23 | `xl` |
| Pick-Up → Drop-Off | ~38 | `xxxl` |
| Métodos de pagamento entre si | ~23 | `xl` |
| Botão e nota da confirmação | 32 | `xxl` |
| Resumo: foto → nome | ~40 | `xxxl` |
| Resumo: linhas de preço | ~20 | `lg` |
| Foto do resumo | 132 × 108 | `galeria.alturaMiniatura` (124) |
| Escudo | ~32 | `icone.tamanhoLg` (24) |

## Decisões (2026-12-13)
1. Foto do resumo: reaproveitar a altura da miniatura da Detail (124), sem token novo de tamanho.
2. Escudo: `iconLg` 24, sem tamanho novo de ícone.

## Divergências
Ver `design/manifestos/payment.yaml` (`divergencias_conhecidas`).
