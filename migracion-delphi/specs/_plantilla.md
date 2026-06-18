# [NOMBRE DEL MÓDULO] — Spec de Migración

<!--
  INSTRUCCIONES (borrar antes de hacer merge):
    - Reemplazá [NOMBRE DEL MÓDULO] en el título
      - Completá todas las secciones marcadas con TODO
        - Las secciones opcionales se pueden omitir si no aplican
          - Esta spec debe ser aprobada via PR antes de iniciar el desarrollo
          -->

          ## Metadata

          | Campo | Valor |
          |-------|-------|
          | Módulo Delphi | TODO: ruta en N: (ej: `N:\Fuente\Ventas\UFactura.pas`) |
          | SP resultante | TODO: nombre del SP (ej: `SP_RUN_PROCESAR_FACTURA`) |
          | Autor spec | TODO: nombre del asesor técnico |
          | Fecha | TODO: YYYY-MM-DD |
          | Estado | `borrador` / `en review` / `aprobada` |

          ---

          ## 1. Contexto

          <!--
            ¿Por qué se está migrando este código?
              ¿Qué problema resuelve o qué mejora aporta?
                2-4 oraciones es suficiente.
                -->

                TODO: describir el contexto y motivación de la migración.

                ---

                ## 2. Comportamiento actual (Delphi)

                <!--
                  Describir QUÉ hace el código Delphi hoy, no CÓMO lo hace.
                    Incluir:
                      - Qué datos recibe
                        - Qué lógica aplica
                          - Qué devuelve o qué efecto produce
                            - Casos especiales conocidos
                            -->

                            TODO: describir el comportamiento actual.

                            ### Ubicación en N:

                            ```
                            N:\TODO\ruta\exacta\al\archivo.pas
                            Unidad/clase: TODO
                            Método(s): TODO
                            ```

                            ---

                            ## 3. SP resultante

                            ### Nombre

                            ```
                            TODO: SP_XXX_NOMBRE  (seguir convenciones: ../firebird/convenciones.md)
                            ```

                            ### Parámetros de entrada

                            | Parámetro | Tipo Firebird | Descripción |
                            |-----------|--------------|-------------|
                            | TODO | TODO | TODO |

                            ### Parámetros de salida

                            | Parámetro | Tipo Firebird | Descripción |
                            |-----------|--------------|-------------|
                            | TODO | TODO | TODO |

                            ### Tablas afectadas

                            | Tabla | Operación (SELECT/INSERT/UPDATE/DELETE) |
                            |-------|----------------------------------------|
                            | TODO | TODO |

                            ### Módulos del ERP que invocan este SP

                            - TODO: módulo 1
                            - TODO: módulo 2

                            ---

                            ## 4. Criterios de aceptación

                            <!--
                              Condiciones verificables que confirman que la migración es correcta.
                                Formato: DADO... CUANDO... ENTONCES...
                                -->

                                ### Escenario 1: caso normal
                                - **DADO** TODO
                                - **CUANDO** TODO
                                - **ENTONCES** TODO

                                ### Escenario 2: caso de borde
                                - **DADO** TODO
                                - **CUANDO** TODO
                                - **ENTONCES** TODO

                                ### Escenario 3: error esperado
                                - **DADO** TODO
                                - **CUANDO** TODO
                                - **ENTONCES** el SP debe retornar TODO / lanzar excepción con mensaje TODO

                                ---

                                ## 5. Equivalencia con Delphi

                                <!--
                                  Para cada criterio de aceptación, ¿cómo se verifica
                                    que el SP produce el mismo resultado que el código Delphi?
                                    -->

                                    TODO: describir cómo se va a verificar la equivalencia funcional.

                                    ---

                                    ## 6. Impacto y riesgos

                                    <!--
                                      ¿Qué puede salir mal? ¿Hay dependencias con otros módulos?
                                        ¿Existe código Delphi que llama a este método y que debe actualizarse?
                                        -->

                                        - TODO: riesgo o dependencia 1
                                        - TODO: riesgo o dependencia 2

                                        ---

                                        ## 7. Notas adicionales _(opcional)_

                                        TODO: cualquier contexto extra relevante para el dev que va a implementar.

                                        ---

                                        ## Historial de cambios

                                        | Fecha | Autor | Cambio |
                                        |-------|-------|--------|
                                        | TODO | TODO | Versión inicial |
                                        
