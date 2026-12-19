# Aris — adaptação a partir do Kateki

Base real: [antomanc/kateki](https://github.com/antomanc/kateki), commit
`fea8c45f81bde1c9a37d38f1055b6b307e48b749` ("Prepare stable Kateki 2.3.0 (35)").
Licença: GPL-3.0 — o arquivo `LICENSE` é mantido idêntico ao upstream e esta
atribuição é preservada. SHA-256 do `LICENSE` do upstream:
`3972dc9744f6499f0f9b2dbf76696f2ae7ad8af9b23dde66d6af86c9dfb36986`.

## O que mudou nesta adaptação (branch `aris`)

- `minSdk` 34 → 33 (`gradle/libs.versions.toml`), para o Android 13 do Galaxy A32.
  Os usos de API 35/36 já existentes no código continuam guardados por
  `Build.VERSION.SDK_INT` (widgets e AppFunctions); o recurso AppFunctions é
  opt-in e só existe no Android 16+, portanto fica inativo no A32.
- Nome visível do app `Kateki` → `Aris` (`app_name`).
- Versão `2.3.0-aris1`, versionCode 36.
- Uma regra `-dontwarn com.google.j2objc.annotations.ReflectionSupport` em
  `app/proguard-rules.pro`: classe opcional do Guava ausente no Android que o
  R8 apontou como faltante ao minificar o release braço `aris`.
- Build somente `arm64-v8a` (splits ABI), para o APK do A32 ser menor.
- Workflow próprio `.github/workflows/aris-build.yml` que compila o APK release
  arm64 minificado no GitHub Actions e o publica como artefato, assinado com uma
  chave temporária gerada só nesse CI e descartada ao fim da corrida (por isso a
  assinatura muda a cada build: instalar um build novo por cima de um anterior
  exige desinstalar o anterior). Nenhum segredo do upstream (chave de assinatura
  de release) é usado nem copiado. Antes desse release houve um build debug
  arm64 de conferência (67 MB, sem minificação), substituído por este release
  bem menor para caber com folga no A32.

## O que foi mantido como está (honestidade)

- A interface continua a do Kateki: diário de refeições, tendência/TDEE, plano e
  configurações, com os textos em pt-BR e nos demais idiomas do upstream.
- O provedor/modelo/chave de IA continuam **globais do app** (um provedor por
  vez: Anthropic, Gemini, OpenAI, OpenRouter ou servidor compatível com OpenAI,
  com campo de modelo e de chave só no aparelho). Não existe cadastro de
  agentes com provedor/modelo/chave separados por agente nesta base.
- Nenhuma chave, conta ou crédito vem embutido no APK. Sem chave configurada
  pelo aparelho, as estimativas locais funcionam e as chamadas de IA mostram
  erro claro — sem respostas simuladas.
- O ícone do lançador continua o do upstream.
- Instalação e abertura no Galaxy A32 com Android 13 ainda precisam ser
  testadas no aparelho, com um adulto.
