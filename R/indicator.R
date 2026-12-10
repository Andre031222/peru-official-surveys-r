# Ready indicators. Official values are the ones INEI published, kept here
# so fa_indicator() can show them next to the estimate.
.indicators <- list(
  pobreza_monetaria = list(
    survey = "enaho", label = "Monetary poverty (share of people)",
    recipe = function(year, cache) .recipe_enaho_poverty(year, cache),
    official = list(`2014` = c(national = 0.227),
                    `2015` = c(national = 0.218),
                    `2016` = c(national = 0.207),
                    `2017` = c(national = 0.217),
                    `2018` = c(national = 0.205),
                    `2019` = c(national = 0.202),
                    `2020` = c(national = 0.301),
                    `2021` = c(national = 0.259),
                    `2022` = c(national = 0.275),
                    `2023` = c(national = 0.29),
                    `2024` = c(national = 0.276, urban = 0.248, rural = 0.393),
                    `2025` = c(national = 0.257, urban = 0.234, rural = 0.355)),
    source = c(`2014` = "INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf",
               `2015` = "INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf",
               `2016` = "INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf",
               `2017` = "INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf",
               `2018` = "INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf",
               `2019` = "INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf",
               `2020` = "INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf",
               `2021` = "INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf",
               `2022` = "INEI, press release of 9 May 2024 (poverty 2023), https://www.gob.pe/institucion/inei/noticias/951234",
               `2023` = "INEI, press release of 9 May 2024 (poverty 2023), https://www.gob.pe/institucion/inei/noticias/951234",
               `2024` = "INEI, press release of 8 May 2025, https://www.gob.pe/institucion/inei/noticias/1164173",
               `2025` = "INEI, press release of 5 May 2026 (poverty 2025), https://www.gob.pe/institucion/inei/noticias/1387366")
  ),
  pobreza_extrema = list(
    survey = "enaho", label = "Extreme monetary poverty (share of people)",
    recipe = function(year, cache) .recipe_enaho_poverty(year, cache, extreme = TRUE),
    official = list(`2014` = c(national = 0.043),
                    `2015` = c(national = 0.041),
                    `2016` = c(national = 0.038),
                    `2017` = c(national = 0.038),
                    `2018` = c(national = 0.028),
                    `2019` = c(national = 0.029),
                    `2020` = c(national = 0.051),
                    `2021` = c(national = 0.041),
                    `2022` = c(national = 0.05),
                    `2023` = c(national = 0.057),
                    `2024` = c(national = 0.055),
                    `2025` = c(national = 0.047, rural = 0.114)),
    source = c(`2014` = "INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf",
               `2015` = "INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf",
               `2016` = "INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf",
               `2017` = "INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf",
               `2018` = "INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf",
               `2019` = "INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf",
               `2020` = "INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf",
               `2021` = "INEI, Evolucion de la pobreza monetaria 2014-2021, presentation of results, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/pobreza2021/Presentacion_resultados_pobreza2021.pdf",
               `2022` = "INEI, press release of 9 May 2024 (poverty 2023), https://www.gob.pe/institucion/inei/noticias/951234",
               `2023` = "INEI, press release of 9 May 2024 (poverty 2023), https://www.gob.pe/institucion/inei/noticias/951234",
               `2024` = "INEI, press release of 8 May 2025, https://www.gob.pe/institucion/inei/noticias/1164173",
               `2025` = "INEI, press release of 5 May 2026 (poverty 2025), https://www.gob.pe/institucion/inei/noticias/1387366")
  ),
  brecha_pobreza = list(
    survey = "enaho", label = "Poverty gap, FGT1 (share of the poverty line)", type = "mean",
    recipe = function(year, cache) .recipe_enaho_fgt(year, cache, alpha = 1),
    official = list(
                    `2016` = c(national = 0.05, urban = 0.028, rural = 0.123),
                    `2017` = c(national = 0.052, urban = 0.031, rural = 0.125),
                    `2018` = c(national = 0.046, urban = 0.028, rural = 0.108),
                    `2019` = c(national = 0.045, urban = 0.029, rural = 0.104),
                    `2020` = c(national = 0.078, urban = 0.064, rural = 0.133),
                    `2021` = c(national = 0.064, urban = 0.052, rural = 0.114),
                    `2022` = c(national = 0.071, urban = 0.058, rural = 0.125),
                    `2023` = c(national = 0.075, urban = 0.063, rural = 0.126),
                    `2024` = c(national = 0.072, urban = 0.06, rural = 0.123),
                    `2025` = c(national = 0.063, urban = 0.054, rural = 0.099)),
    source = c(
               `2016` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2017` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2018` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2019` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2020` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2021` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2022` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2023` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2024` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2025` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf")
  ),
  severidad_pobreza = list(
    survey = "enaho", label = "Poverty severity, FGT2", type = "mean",
    recipe = function(year, cache) .recipe_enaho_fgt(year, cache, alpha = 2),
    official = list(
                    `2016` = c(national = 0.018, urban = 0.009, rural = 0.048),
                    `2017` = c(national = 0.019, urban = 0.01, rural = 0.049),
                    `2018` = c(national = 0.015, urban = 0.009, rural = 0.04),
                    `2019` = c(national = 0.015, urban = 0.009, rural = 0.038),
                    `2020` = c(national = 0.03, urban = 0.023, rural = 0.054),
                    `2021` = c(national = 0.023, urban = 0.018, rural = 0.045),
                    `2022` = c(national = 0.027, urban = 0.02, rural = 0.051),
                    `2023` = c(national = 0.028, urban = 0.022, rural = 0.053),
                    `2024` = c(national = 0.027, urban = 0.021, rural = 0.051),
                    `2025` = c(national = 0.023, urban = 0.019, rural = 0.04)),
    source = c(
               `2016` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2017` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2018` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2019` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2020` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2021` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2022` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2023` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2024` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf",
               `2025` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), annex tables, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf")
  ),
  gasto_real = list(
    survey = "enaho", label = "Real spending per person per month (soles at Lima prices)", type = "mean",
    recipe = function(year, cache) .recipe_enaho_real(year, cache, "gashog2d"),
    official = list(`2025` = c(national = 920, urban = 991, rural = 615)),
    source = c(`2025` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), charts 2.1, 2.17 and by area, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf")
  ),
  ingreso_real = list(
    survey = "enaho", label = "Real gross income per person per month (soles at Lima prices)", type = "mean",
    recipe = function(year, cache) .recipe_enaho_real(year, cache, "inghog1d"),
    official = list(`2025` = c(national = 1252, urban = 1362, rural = 776)),
    source = c(`2025` = "INEI, Peru: Evolucion de la pobreza monetaria 2016-2025, informe tecnico (May 2026), charts 2.1, 2.17 and by area, https://cdn.www.gob.pe/uploads/document/file/9911234/8087825-informe-tecnico-de-pobreza-monetaria-2016-2025.pdf")
  ),
  desempleo = list(
    survey = "epen", label = "Open unemployment rate (labour force, 14 years and over)",
    recipe = function(year, cache) .recipe_epen(year, cache, "unemployment"),
    official = list(`2024` = c(national = 0.056),
                    `2025` = c(national = 0.049)),
    source = c(`2024` = "INEI, Informe tecnico Empleo Nacional (EPEN), annual 2024, https://www.inei.gob.pe/media/MenuRecursivo/boletines/informe-tecnico_empleonacional.pdf",
               `2025` = "INEI, EPEN 2025, as reported by El Peruano, https://elperuano.pe/noticia/289261-inei-poblacion-ocupada-aumento-15-en-el-ano-2025-a-nivel-nacional")
  ),
  informalidad = list(
    survey = "epen", label = "Informal employment rate (employed, 14 years and over)",
    recipe = function(year, cache) .recipe_epen(year, cache, "informality"),
    official = list(`2024` = c(national = 0.709),
                    `2025` = c(national = 0.702, urban = 0.645, rural = 0.948)),
    source = c(`2024` = "INEI, Informe tecnico Empleo Nacional (EPEN), annual 2024, https://www.inei.gob.pe/media/MenuRecursivo/boletines/informe-tecnico_empleonacional.pdf",
               `2025` = "INEI, EPEN January-December 2025, as reported by Infobae on 1 April 2026, https://www.infobae.com/peru/2026/04/01/inei-confirma-que-7-de-cada-10-trabajadores-en-peru-son-informales-pierden-acceso-a-cts-seguro-y-pension/")
  ),
  anemia_6_35 = list(
    survey = "endes", label = "Anaemia in children 6-35 months (WHO 2024, RM 251-2024-MINSA)",
    recipe = function(year, cache) .recipe_endes_anaemia(year, cache, "who2024"),
    official = list(`2024` = c(national = 0.353, urban = 0.312, rural = 0.447),
                    `2025` = c(national = 0.349, urban = 0.315, rural = 0.432)),
    source = c(`2024` = "INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2024, https://proyectos.inei.gob.pe/endes/2024/ppr2/Indicadores_de_Resultados_de_los_Programas_Presupuestales_ENDES_2024.pdf",
               `2025` = "INEI, press release on ENDES 2025 (Programas Presupuestales), https://www.gob.pe/institucion/inei/noticias/1392685")
  ),
  anemia_6_35_rm363 = list(
    survey = "endes", label = "Anaemia in children 6-35 months (RM 363-2022-MINSA)",
    recipe = function(year, cache) .recipe_endes_anaemia(year, cache, "rm363"),
    official = list(`2014` = c(national = 0.468),
                    `2015` = c(national = 0.435),
                    `2016` = c(national = 0.436),
                    `2017` = c(national = 0.436),
                    `2018` = c(national = 0.435),
                    `2019` = c(national = 0.401),
                    `2020` = c(national = 0.4),
                    `2021` = c(national = 0.388),
                    `2022` = c(national = 0.424),
                    `2023` = c(national = 0.431),
                    `2024` = c(national = 0.437, urban = 0.402, rural = 0.519),
                    `2025` = c(national = 0.434)),
    source = c(`2014` = "INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2014-2019, https://proyectos.inei.gob.pe/endes/2019/ppr/Indicadores%20de%20Resultados%20de%20los%20Programas%20Presupuestales_ENDES_2014_2019.pdf",
               `2015` = "INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2014-2019, https://proyectos.inei.gob.pe/endes/2019/ppr/Indicadores%20de%20Resultados%20de%20los%20Programas%20Presupuestales_ENDES_2014_2019.pdf",
               `2016` = "INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2014-2019, https://proyectos.inei.gob.pe/endes/2019/ppr/Indicadores%20de%20Resultados%20de%20los%20Programas%20Presupuestales_ENDES_2014_2019.pdf",
               `2017` = "INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2014-2019, https://proyectos.inei.gob.pe/endes/2019/ppr/Indicadores%20de%20Resultados%20de%20los%20Programas%20Presupuestales_ENDES_2014_2019.pdf",
               `2018` = "INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2014-2019, https://proyectos.inei.gob.pe/endes/2019/ppr/Indicadores%20de%20Resultados%20de%20los%20Programas%20Presupuestales_ENDES_2014_2019.pdf",
               `2019` = "INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2014-2019, https://proyectos.inei.gob.pe/endes/2019/ppr/Indicadores%20de%20Resultados%20de%20los%20Programas%20Presupuestales_ENDES_2014_2019.pdf",
               `2020` = "INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2024, https://proyectos.inei.gob.pe/endes/2024/ppr2/Indicadores_de_Resultados_de_los_Programas_Presupuestales_ENDES_2024.pdf",
               `2021` = "INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2024, https://proyectos.inei.gob.pe/endes/2024/ppr2/Indicadores_de_Resultados_de_los_Programas_Presupuestales_ENDES_2024.pdf",
               `2022` = "INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2024, https://proyectos.inei.gob.pe/endes/2024/ppr2/Indicadores_de_Resultados_de_los_Programas_Presupuestales_ENDES_2024.pdf",
               `2023` = "INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2024, https://proyectos.inei.gob.pe/endes/2024/ppr2/Indicadores_de_Resultados_de_los_Programas_Presupuestales_ENDES_2024.pdf",
               `2024` = "INEI, Indicadores de Resultados de los Programas Presupuestales ENDES 2024, https://proyectos.inei.gob.pe/endes/2024/ppr2/Indicadores_de_Resultados_de_los_Programas_Presupuestales_ENDES_2024.pdf",
               `2025` = "INEI, ENDES 2025, as reported by Infobae on 18 May 2026, https://www.infobae.com/peru/2026/05/18/desnutricion-cronica-y-anemia-infantil-en-peru-cifras-estancadas-y-avances-minimos-segun-la-endes-2025/")
  ),
  mujeres_productoras = list(
    survey = "ena", label = "Women among agricultural producers",
    recipe = function(year, cache) .recipe_ena_women(year, cache),
    official = list(`2018` = c(national = 0.3),
                    `2019` = c(national = 0.308),
                    `2022` = c(national = 0.334),
                    `2023` = c(national = 0.32),
                    `2024` = c(national = 0.315),
                    `2025` = c(national = 0.312)),
    source = c(`2018` = "INEI, Productores agropecuarios: principales resultados de la ENA 2018-2019 y 2022-2024, https://www.gob.pe/institucion/inei/informes-publicaciones/6879473",
               `2019` = "INEI, Productores agropecuarios: principales resultados de la ENA 2018-2019 y 2022-2024, https://www.gob.pe/institucion/inei/informes-publicaciones/6879473",
               `2022` = "INEI, Productores agropecuarios: principales resultados de la ENA 2018-2019 y 2022-2024, https://www.gob.pe/institucion/inei/informes-publicaciones/6879473",
               `2023` = "INEI, Productores agropecuarios: principales resultados de la ENA 2018-2019 y 2022-2024, https://www.gob.pe/institucion/inei/informes-publicaciones/6879473",
               `2024` = "INEI, Productores agropecuarios: principales resultados de la ENA 2018-2019 y 2022-2024, https://www.gob.pe/institucion/inei/informes-publicaciones/6879473",
               `2025` = "INEI, ENA 2025 results, as reported by Infobae on 19 June 2026, https://www.infobae.com/peru/2026/06/19/participacion-femenina-en-el-agro-peruano-baja-a-312-segun-el-inei/")
  )
)

#' List the ready indicators
#'
#' @return A data frame with the indicator `id`, the `survey`, a `label`,
#'   the years with an official figure to compare (`checked_years`) and the
#'   `source` of that figure.
#' @details Milk yield per cow from ENA is not included: INEI publishes no
#'   ENA figure to check it against (MIDAGRI's monthly figures come from
#'   administrative records).
#' @export
#' @examples
#' fa_indicators()
fa_indicators <- function() {
  data.frame(
    id = names(.indicators),
    survey = vapply(.indicators, `[[`, "", "survey"),
    label = vapply(.indicators, `[[`, "", "label"),
    checked_years = vapply(.indicators, function(x) paste(names(x$official), collapse = ", "), ""),
    # The source of the latest official figure.
    source = vapply(.indicators, function(x) unname(x$source[length(x$source)]), ""),
    row.names = NULL, stringsAsFactors = FALSE
  )
}

#' Compute a ready indicator
#'
#' Reads the INEI files with `faperu`, builds the design, restricts it to
#' the indicator's population and calls [fa_estimate()]. Where INEI
#' published the figure, it is returned next to the estimate.
#'
#' @param id Indicator id, see [fa_indicators()].
#' @param year Survey year.
#' @param by Domain passed to [fa_estimate()]: `"national"`, `"area"`,
#'   `"department"`, ... ENA has no urban/rural split.
#' @param cache Folder with the microdata, as in [fa_cache()].
#'   Missing files are downloaded there.
#' @param level Confidence level.
#' @return The [fa_estimate()] table with the columns `indicator`,
#'   `survey`, `year`, `official` (the published value, `NA` if none) and
#'   `source`.
#' @export
#' @examples
#' \dontrun{
#' fa_indicator("pobreza_monetaria", 2024, by = "department")
#' }
fa_indicator <- function(id, year, by = "national", cache = fa_cache(), level = 0.95) {
  if (!is.character(id) || length(id) != 1L || !id %in% names(.indicators)) {
    .abort("unknown_indicator", "Unknown indicator '%s'. See fa_indicators().",
           paste(id, collapse = ", "))
  }
  if (!is.numeric(year) || length(year) != 1L) .abort("bad_input", "`year` must be one year.")
  ind <- .indicators[[id]]
  design <- ind$recipe(as.integer(year), cache)
  out <- fa_estimate(design, "fa_y", type = if (is.null(ind$type)) "prop" else ind$type, by = by, level = level)
  out$var <- id
  off <- ind$official[[as.character(year)]]
  key <- if (by == "national") "national" else out$domain
  out$official <- if (is.null(off)) NA_real_ else unname(off[key])
  out$indicator <- id
  out$survey <- ind$survey
  out$year <- as.integer(year)
  out$source <- if (is.na(ind$source[as.character(year)])) NA_character_ else unname(ind$source[as.character(year)])
  first <- c("indicator", "survey", "year")
  out[, c(first, setdiff(names(out), first))]
}
