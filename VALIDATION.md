# Validation against official INEI figures

faperu 0.4.6 reproduces **221 of 221** figures that INEI and MINEDU published, at the published decimal; census counts exactly.
Generated on 2026-12-10 with `data-raw/validation.R`; the table is also in `validation/validation.csv`.

Each figure is computed from the microdata with its sampling design (`fa_indicator()`) and compared
with the number in the INEI publication named in the last column. Percentages are compared at one
decimal, money in whole soles. The same comparison runs in the package tests (`tests/testthat/test-indicator.R`).

| Indicator | Survey | Years | Figures | Match | Largest gap |
|---|---|---|---:|---:|---:|
| `pobreza_monetaria` | ENAHO | 2014-2025 | 16 | 16 | 0.05 points |
| `pobreza_extrema` | ENAHO | 2014-2025 | 13 | 13 | 0.05 points |
| `brecha_pobreza` | ENAHO | 2016-2025 | 30 | 30 | 0.05 points |
| `severidad_pobreza` | ENAHO | 2016-2025 | 30 | 30 | 0.05 points |
| `gasto_real` | ENAHO | 2025 | 3 | 3 | 0.4 soles |
| `ingreso_real` | ENAHO | 2025 | 3 | 3 | 0.3 soles |
| `desempleo` | EPEN | 2024-2025 | 2 | 2 | 0.03 points |
| `informalidad` | EPEN | 2024-2025 | 4 | 4 | 0.05 points |
| `anemia_6_35` | ENDES | 2024-2025 | 6 | 6 | 0.05 points |
| `anemia_6_35_rm363` | ENDES | 2014-2025 | 14 | 14 | 0.05 points |
| `mujeres_productoras` | ENA | 2018-2025 | 6 | 6 | 0.05 points |
| `dependencia_economica` | ENARES | 2024 | 27 | 27 | 0.05 points |
| `poblacion_censada` | CPV | 2017 | 28 | 28 | 0 people |
| `matricula_publica` | CE | 2025 | 39 | 39 | 0 people |

## Every figure

### `pobreza_monetaria`

| Year | Domain | faperu | INEI | Match | Source |
|---:|---|---:|---:|:---:|---|
| 2025 | national | 25.67 | 25.7 | yes | [INEI, press release of 5 May 2026 (poverty 2025)](https://www.gob.pe/institucion/inei/noticias/1387366) |
| 2025 | urban | 23.41 | 23.4 | yes | [INEI, press release of 5 May 2026 (poverty 2025)](https://www.gob.pe/institucion/inei/noticias/1387366) |
| 2025 | rural | 35.45 | 35.5 | yes | [INEI, press release of 5 May 2026 (poverty 2025)](https://www.gob.pe/institucion/inei/noticias/1387366) |
| 2024 | national | 27.58 | 27.6 | yes | [INEI, press release of 8 May 2025](https://www.gob.pe/institucion/inei/noticias/1164173) |
| 2024 | urban | 24.81 | 24.8 | yes | [INEI, press release of 8 May 2025](https://www.gob.pe/institucion/inei/noticias/1164173) |
| 2024 | rural | 39.30 | 39.3 | yes | [INEI, press release of 8 May 2025](https://www.gob.pe/institucion/inei/noticias/1164173) |
| 2023 | national | 29.05 | 29.0 | yes | [INEI, press release of 9 May 2024 (poverty 2023)](https://www.gob.pe/institucion/inei/noticias/951234) |
| 2022 | national | 27.52 | 27.5 | yes | [INEI, press release of 9 May 2024 (poverty 2023)](https://www.gob.pe/institucion/inei/noticias/951234) |
| 2021 | national | 25.87 | 25.9 | yes | [INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf) |
| 2020 | national | 30.13 | 30.1 | yes | [INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf) |
| 2019 | national | 20.19 | 20.2 | yes | [INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf) |
| 2018 | national | 20.49 | 20.5 | yes | [INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf) |
| 2017 | national | 21.70 | 21.7 | yes | [INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf) |
| 2016 | national | 20.74 | 20.7 | yes | [INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf) |
| 2015 | national | 21.77 | 21.8 | yes | [INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf) |
| 2014 | national | 22.73 | 22.7 | yes | [INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf) |

### `pobreza_extrema`

| Year | Domain | faperu | INEI | Match | Source |
|---:|---|---:|---:|:---:|---|
| 2025 | national | 4.65 | 4.7 | yes | [INEI, press release of 5 May 2026 (poverty 2025)](https://www.gob.pe/institucion/inei/noticias/1387366) |
| 2025 | rural | 11.41 | 11.4 | yes | [INEI, press release of 5 May 2026 (poverty 2025)](https://www.gob.pe/institucion/inei/noticias/1387366) |
| 2024 | national | 5.50 | 5.5 | yes | [INEI, press release of 8 May 2025](https://www.gob.pe/institucion/inei/noticias/1164173) |
| 2023 | national | 5.75 | 5.7 | yes | [INEI, press release of 9 May 2024 (poverty 2023)](https://www.gob.pe/institucion/inei/noticias/951234) |
| 2022 | national | 5.01 | 5.0 | yes | [INEI, press release of 9 May 2024 (poverty 2023)](https://www.gob.pe/institucion/inei/noticias/951234) |
| 2021 | national | 4.12 | 4.1 | yes | [INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf) |
| 2020 | national | 5.15 | 5.1 | yes | [INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf) |
| 2019 | national | 2.85 | 2.9 | yes | [INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf) |
| 2018 | national | 2.81 | 2.8 | yes | [INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf) |
| 2017 | national | 3.79 | 3.8 | yes | [INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf) |
| 2016 | national | 3.77 | 3.8 | yes | [INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf) |
| 2015 | national | 4.07 | 4.1 | yes | [INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf) |
| 2014 | national | 4.28 | 4.3 | yes | [INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf) |

### `brecha_pobreza`

| Year | Domain | faperu | INEI | Match | Source |
|---:|---|---:|---:|:---:|---|
| 2025 | national | 6.28 | 6.3 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2025 | urban | 5.44 | 5.4 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2025 | rural | 9.90 | 9.9 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2024 | national | 7.21 | 7.2 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2024 | urban | 6.01 | 6.0 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2024 | rural | 12.27 | 12.3 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2023 | national | 7.54 | 7.5 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2023 | urban | 6.32 | 6.3 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2023 | rural | 12.56 | 12.6 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2022 | national | 7.12 | 7.1 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2022 | urban | 5.79 | 5.8 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2022 | rural | 12.46 | 12.5 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2021 | national | 6.44 | 6.4 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2021 | urban | 5.18 | 5.2 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2021 | rural | 11.36 | 11.4 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2020 | national | 7.83 | 7.8 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2020 | urban | 6.38 | 6.4 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2020 | rural | 13.31 | 13.3 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2019 | national | 4.48 | 4.5 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2019 | urban | 2.85 | 2.9 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2019 | rural | 10.43 | 10.4 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2018 | national | 4.59 | 4.6 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2018 | urban | 2.85 | 2.8 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2018 | rural | 10.80 | 10.8 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2017 | national | 5.21 | 5.2 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2017 | urban | 3.10 | 3.1 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2017 | rural | 12.50 | 12.5 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2016 | national | 4.98 | 5.0 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2016 | urban | 2.78 | 2.8 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2016 | rural | 12.33 | 12.3 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |

### `severidad_pobreza`

| Year | Domain | faperu | INEI | Match | Source |
|---:|---|---:|---:|:---:|---|
| 2025 | national | 2.32 | 2.3 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2025 | urban | 1.94 | 1.9 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2025 | rural | 4.00 | 4.0 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2024 | national | 2.70 | 2.7 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2024 | urban | 2.12 | 2.1 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2024 | rural | 5.12 | 5.1 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2023 | national | 2.82 | 2.8 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2023 | urban | 2.21 | 2.2 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2023 | rural | 5.31 | 5.3 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2022 | national | 2.65 | 2.7 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2022 | urban | 2.03 | 2.0 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2022 | rural | 5.15 | 5.1 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2021 | national | 2.34 | 2.3 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2021 | urban | 1.78 | 1.8 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2021 | rural | 4.55 | 4.5 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2020 | national | 2.95 | 3.0 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2020 | urban | 2.30 | 2.3 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2020 | rural | 5.44 | 5.4 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2019 | national | 1.52 | 1.5 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2019 | urban | 0.88 | 0.9 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2019 | rural | 3.85 | 3.8 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2018 | national | 1.54 | 1.5 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2018 | urban | 0.85 | 0.9 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2018 | rural | 3.97 | 4.0 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2017 | national | 1.86 | 1.9 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2017 | urban | 0.98 | 1.0 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2017 | rural | 4.91 | 4.9 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2016 | national | 1.78 | 1.8 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2016 | urban | 0.87 | 0.9 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2016 | rural | 4.83 | 4.8 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |

### `gasto_real`

| Year | Domain | faperu | INEI | Match | Source |
|---:|---|---:|---:|:---:|---|
| 2025 | national | 920.4 | 920 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), charts 2.1, 2.17 and by area](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2025 | urban | 990.7 | 991 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), charts 2.1, 2.17 and by area](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2025 | rural | 615.2 | 615 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), charts 2.1, 2.17 and by area](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |

### `ingreso_real`

| Year | Domain | faperu | INEI | Match | Source |
|---:|---|---:|---:|:---:|---|
| 2025 | national | 1252.3 | 1252 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), charts 2.1, 2.17 and by area](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2025 | urban | 1362.0 | 1362 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), charts 2.1, 2.17 and by area](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |
| 2025 | rural | 776.2 | 776 | yes | [INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), charts 2.1, 2.17 and by area](https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf) |

### `desempleo`

| Year | Domain | faperu | INEI | Match | Source |
|---:|---|---:|---:|:---:|---|
| 2025 | national | 4.88 | 4.9 | yes | [INEI, EPEN 2025, as reported by El Peruano](https://elperuano.pe/noticia/289261-inei-poblacion-ocupada-aumento-15-en-el-ano-2025-a-nivel-nacional) |
| 2024 | national | 5.57 | 5.6 | yes | [INEI, Informe tecnico Empleo Nacional (EPEN), annual 2024](https://www.inei.gob.pe/media/MenuRecursivo/boletines/informe-tecnico_empleonacional.pdf) |

### `informalidad`

| Year | Domain | faperu | INEI | Match | Source |
|---:|---|---:|---:|:---:|---|
| 2025 | national | 70.16 | 70.2 | yes | [INEI, EPEN January-December 2025, as reported by Infobae on 1 April 2026](https://www.infobae.com/peru/2026/04/01/inei-confirma-que-7-de-cada-10-trabajadores-en-peru-son-informales-pierden-acceso-a-cts-seguro-y-pension/) |
| 2025 | urban | 64.50 | 64.5 | yes | [INEI, EPEN January-December 2025, as reported by Infobae on 1 April 2026](https://www.infobae.com/peru/2026/04/01/inei-confirma-que-7-de-cada-10-trabajadores-en-peru-son-informales-pierden-acceso-a-cts-seguro-y-pension/) |
| 2025 | rural | 94.76 | 94.8 | yes | [INEI, EPEN January-December 2025, as reported by Infobae on 1 April 2026](https://www.infobae.com/peru/2026/04/01/inei-confirma-que-7-de-cada-10-trabajadores-en-peru-son-informales-pierden-acceso-a-cts-seguro-y-pension/) |
| 2024 | national | 70.95 | 70.9 | yes | [INEI, Informe tecnico Empleo Nacional (EPEN), annual 2024](https://www.inei.gob.pe/media/MenuRecursivo/boletines/informe-tecnico_empleonacional.pdf) |

### `anemia_6_35`

| Year | Domain | faperu | INEI | Match | Source |
|---:|---|---:|---:|:---:|---|
| 2025 | national | 34.90 | 34.9 | yes | [INEI, press release on ENDES 2025 (Programas Presupuestales)](https://www.gob.pe/institucion/inei/noticias/1392685) |
| 2025 | urban | 31.47 | 31.5 | yes | [INEI, press release on ENDES 2025 (Programas Presupuestales)](https://www.gob.pe/institucion/inei/noticias/1392685) |
| 2025 | rural | 43.18 | 43.2 | yes | [INEI, press release on ENDES 2025 (Programas Presupuestales)](https://www.gob.pe/institucion/inei/noticias/1392685) |
| 2024 | national | 35.33 | 35.3 | yes | [INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2024](https://proyectos.inei.gob.pe/endes/2024/ppr2/Indicadores_de_Resultados_de_los_Programas_Presupuestales_ENDES_2024.pdf) |
| 2024 | urban | 31.23 | 31.2 | yes | [INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2024](https://proyectos.inei.gob.pe/endes/2024/ppr2/Indicadores_de_Resultados_de_los_Programas_Presupuestales_ENDES_2024.pdf) |
| 2024 | rural | 44.65 | 44.7 | yes | [INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2024](https://proyectos.inei.gob.pe/endes/2024/ppr2/Indicadores_de_Resultados_de_los_Programas_Presupuestales_ENDES_2024.pdf) |

### `anemia_6_35_rm363`

| Year | Domain | faperu | INEI | Match | Source |
|---:|---|---:|---:|:---:|---|
| 2025 | national | 43.39 | 43.4 | yes | [INEI, ENDES 2025, as reported by Infobae on 18 May 2026](https://www.infobae.com/peru/2026/05/18/desnutricion-cronica-y-anemia-infantil-en-peru-cifras-estancadas-y-avances-minimos-segun-la-endes-2025/) |
| 2024 | national | 43.74 | 43.7 | yes | [INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2024](https://proyectos.inei.gob.pe/endes/2024/ppr2/Indicadores_de_Resultados_de_los_Programas_Presupuestales_ENDES_2024.pdf) |
| 2024 | urban | 40.17 | 40.2 | yes | [INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2024](https://proyectos.inei.gob.pe/endes/2024/ppr2/Indicadores_de_Resultados_de_los_Programas_Presupuestales_ENDES_2024.pdf) |
| 2024 | rural | 51.85 | 51.9 | yes | [INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2024](https://proyectos.inei.gob.pe/endes/2024/ppr2/Indicadores_de_Resultados_de_los_Programas_Presupuestales_ENDES_2024.pdf) |
| 2023 | national | 43.10 | 43.1 | yes | [INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2024](https://proyectos.inei.gob.pe/endes/2024/ppr2/Indicadores_de_Resultados_de_los_Programas_Presupuestales_ENDES_2024.pdf) |
| 2022 | national | 42.42 | 42.4 | yes | [INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2024](https://proyectos.inei.gob.pe/endes/2024/ppr2/Indicadores_de_Resultados_de_los_Programas_Presupuestales_ENDES_2024.pdf) |
| 2021 | national | 38.81 | 38.8 | yes | [INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2024](https://proyectos.inei.gob.pe/endes/2024/ppr2/Indicadores_de_Resultados_de_los_Programas_Presupuestales_ENDES_2024.pdf) |
| 2020 | national | 39.97 | 40.0 | yes | [INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2024](https://proyectos.inei.gob.pe/endes/2024/ppr2/Indicadores_de_Resultados_de_los_Programas_Presupuestales_ENDES_2024.pdf) |
| 2019 | national | 40.06 | 40.1 | yes | [INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2014-2019](https://proyectos.inei.gob.pe/endes/2019/ppr/Indicadores%20de%20Resultados%20de%20los%20Programas%20Presupuestales_ENDES_2014_2019.pdf) |
| 2018 | national | 43.55 | 43.5 | yes | [INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2014-2019](https://proyectos.inei.gob.pe/endes/2019/ppr/Indicadores%20de%20Resultados%20de%20los%20Programas%20Presupuestales_ENDES_2014_2019.pdf) |
| 2017 | national | 43.61 | 43.6 | yes | [INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2014-2019](https://proyectos.inei.gob.pe/endes/2019/ppr/Indicadores%20de%20Resultados%20de%20los%20Programas%20Presupuestales_ENDES_2014_2019.pdf) |
| 2016 | national | 43.59 | 43.6 | yes | [INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2014-2019](https://proyectos.inei.gob.pe/endes/2019/ppr/Indicadores%20de%20Resultados%20de%20los%20Programas%20Presupuestales_ENDES_2014_2019.pdf) |
| 2015 | national | 43.51 | 43.5 | yes | [INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2014-2019](https://proyectos.inei.gob.pe/endes/2019/ppr/Indicadores%20de%20Resultados%20de%20los%20Programas%20Presupuestales_ENDES_2014_2019.pdf) |
| 2014 | national | 46.85 | 46.8 | yes | [INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2014-2019](https://proyectos.inei.gob.pe/endes/2019/ppr/Indicadores%20de%20Resultados%20de%20los%20Programas%20Presupuestales_ENDES_2014_2019.pdf) |

### `mujeres_productoras`

| Year | Domain | faperu | INEI | Match | Source |
|---:|---|---:|---:|:---:|---|
| 2025 | national | 31.18 | 31.2 | yes | [INEI, ENA 2025 results, as reported by Infobae on 19 June 2026](https://www.infobae.com/peru/2026/06/19/participacion-femenina-en-el-agro-peruano-baja-a-312-segun-el-inei/) |
| 2024 | national | 31.46 | 31.5 | yes | [INEI, Productores agropecuarios: principales resultados de la ENA 2018-2019 y 2022-2024](https://www.gob.pe/institucion/inei/informes-publicaciones/6879473) |
| 2023 | national | 31.97 | 32.0 | yes | [INEI, Productores agropecuarios: principales resultados de la ENA 2018-2019 y 2022-2024](https://www.gob.pe/institucion/inei/informes-publicaciones/6879473) |
| 2022 | national | 33.35 | 33.4 | yes | [INEI, Productores agropecuarios: principales resultados de la ENA 2018-2019 y 2022-2024](https://www.gob.pe/institucion/inei/informes-publicaciones/6879473) |
| 2019 | national | 30.78 | 30.8 | yes | [INEI, Productores agropecuarios: principales resultados de la ENA 2018-2019 y 2022-2024](https://www.gob.pe/institucion/inei/informes-publicaciones/6879473) |
| 2018 | national | 30.03 | 30.0 | yes | [INEI, Productores agropecuarios: principales resultados de la ENA 2018-2019 y 2022-2024](https://www.gob.pe/institucion/inei/informes-publicaciones/6879473) |

### `dependencia_economica`

| Year | Domain | faperu | INEI | Match | Source |
|---:|---|---:|---:|:---:|---|
| 2024 | national | 28.61 | 28.6 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 01 | 30.14 | 30.1 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 02 | 37.46 | 37.5 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 03 | 17.80 | 17.8 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 04 | 22.45 | 22.5 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 05 | 24.09 | 24.1 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 06 | 29.99 | 30.0 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 07 | 30.07 | 30.1 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 08 | 22.47 | 22.5 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 09 | 27.08 | 27.1 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 10 | 25.87 | 25.9 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 11 | 28.33 | 28.3 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 12 | 22.51 | 22.5 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 13 | 40.69 | 40.7 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 14 | 45.10 | 45.1 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 15LM | 29.38 | 29.4 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 15RL | 28.59 | 28.6 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 16 | 20.56 | 20.6 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 17 | 12.10 | 12.1 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 18 | 19.63 | 19.6 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 19 | 25.47 | 25.5 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 20 | 32.42 | 32.4 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 21 | 16.72 | 16.7 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 22 | 23.38 | 23.4 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 23 | 17.26 | 17.3 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 24 | 24.83 | 24.8 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |
| 2024 | 25 | 21.03 | 21.0 | yes | [INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf) |

### `poblacion_censada`

| Year | Domain | faperu | INEI | Match | Source |
|---:|---|---:|---:|:---:|---|
| 2017 | national | 29381884 | 29381884 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | men | 14450757 | 14450757 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.17](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | women | 14931127 | 14931127 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.17](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 01 | 379384 | 379384 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 02 | 1083519 | 1083519 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 03 | 405759 | 405759 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 04 | 1382730 | 1382730 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 05 | 616176 | 616176 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 06 | 1341012 | 1341012 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 07 | 994494 | 994494 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 08 | 1205527 | 1205527 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 09 | 347639 | 347639 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 10 | 721047 | 721047 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 11 | 850765 | 850765 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 12 | 1246038 | 1246038 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 13 | 1778080 | 1778080 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 14 | 1197260 | 1197260 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 15 | 9485405 | 9485405 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 16 | 883510 | 883510 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 17 | 141070 | 141070 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 18 | 174863 | 174863 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 19 | 254065 | 254065 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 20 | 1856809 | 1856809 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 21 | 1172697 | 1172697 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 22 | 813381 | 813381 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 23 | 329332 | 329332 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 24 | 224863 | 224863 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |
| 2017 | 25 | 496459 | 496459 | yes | [INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf) |

### `matricula_publica`

| Year | Domain | faperu | INEI | Match | Source |
|---:|---|---:|---:|:---:|---|
| 2025 | artistica:rural | 466 | 466 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | artistica:total | 7586 | 7586 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | artistica:urban | 7120 | 7120 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | basica_alternativa:rural | 7516 | 7516 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | basica_alternativa:total | 151356 | 151356 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | basica_alternativa:urban | 143840 | 143840 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | basica_especial:rural | 950 | 950 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | basica_especial:total | 28059 | 28059 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | basica_especial:urban | 27109 | 27109 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | basica_regular:rural | 1899756 | 1899756 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | basica_regular:total | 6225274 | 6225274 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | basica_regular:urban | 4325518 | 4325518 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | inicial_escolarizada:rural | 343356 | 343356 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | inicial_escolarizada:total | 1121038 | 1121038 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | inicial_escolarizada:urban | 777682 | 777682 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | inicial_no_escolarizada:rural | 81223 | 81223 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | inicial_no_escolarizada:total | 149760 | 149760 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | inicial_no_escolarizada:urban | 68537 | 68537 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | pedagogica:rural | 1959 | 1959 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | pedagogica:total | 42149 | 42149 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | pedagogica:urban | 40190 | 40190 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | primaria:rural | 842602 | 842602 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | primaria:total | 2712124 | 2712124 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | primaria:urban | 1869522 | 1869522 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | secundaria:rural | 632575 | 632575 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | secundaria:total | 2242352 | 2242352 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | secundaria:urban | 1609777 | 1609777 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | superior_no_universitaria:rural | 17650 | 17650 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | superior_no_universitaria:total | 187946 | 187946 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | superior_no_universitaria:urban | 170296 | 170296 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | tecnico_productiva:rural | 15087 | 15087 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | tecnico_productiva:total | 138767 | 138767 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | tecnico_productiva:urban | 123680 | 123680 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | tecnologica:rural | 15225 | 15225 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | tecnologica:total | 138211 | 138211 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | tecnologica:urban | 122986 | 122986 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | total:rural | 1940959 | 1940959 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | total:total | 6731402 | 6731402 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |
| 2025 | total:urban | 4790443 | 4790443 | yes | [MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025](https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf) |

## Not reproduced yet

These sources have no figure in the table above. The reason for each:

| Source | Published figure tried | Status |
|---|---|---|
| ENUT 2024 | Daily time in unpaid work by sex (INEI, ENUT 2024 main results, chart III.1.1) | The public microdata have no time-use diary: chapter 600 holds only an observations field. Not reproducible with the files INEI publishes. |
| ENAPRES 2024 | Urban population aged 15 and over victim of a crime in the last 12 months, 27.1% (INEI, Victimizacion en el Peru 2025) | Closest so far 26.5% (P615 items without vandalism, weight FACTOR_CAP600B, 15 and over); 29.6% with vandalism. INEI's exact list of crimes is not given in the report. |
| ENARES 2024 | Standard errors and confidence intervals of `dependencia_economica` | Estimates and sample sizes are equal; standard errors and 95% intervals (logit) differ by 0.1 to 0.2 points, most likely because INEI publishes no strata variable for ENARES, so the design has none. |
| EEA 2024 | Figures by economic sector | No published table of results was found; the EEA 2024 also measures the economic year 2023. |

