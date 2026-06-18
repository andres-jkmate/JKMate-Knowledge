# Flujo de especificaciones JKMate

## Regla fundamental

> **Ninguna tarea de desarrollo comienza sin una spec aprobada.**

La spec es la fuente de verdad. Si no está escrita, no existe.

## ¿Quién escribe las specs?

Los **asesores técnicos** son responsables de crear las specs.
Los **devs senior** las revisan y aprueban via PR.

## El flujo paso a paso

```
1. NECESIDAD
   Asesor técnico o atención al cliente detecta una necesidad
      ↓
      2. SPEC
         Asesor crea un archivo .md en la carpeta correspondiente
            usando la plantilla disponible en migracion-delphi/specs/_plantilla.md
               ↓
               3. PR DE SPEC
                  Se abre un Pull Request con la spec
                     Título: "spec: [descripción breve]"
                        ↓
                        4. REVIEW
                           Al menos 1 dev senior del área revisa y aprueba
                              El debate técnico ocurre en los comentarios del PR
                                 ↓
                                 5. MERGE
                                    La spec queda en main = está aprobada para desarrollar
                                       ↓
                                       6. DESARROLLO
                                          El dev referencia la spec en su PR de código:
                                             "Spec: [ruta/al/archivo.md]"
                                                ↓
                                                7. DONE
                                                   PR de código mergeado. La spec se actualiza si el resultado difirió.
                                                   ```

                                                   ## Estructura de carpetas por tipo de spec

                                                   | Tipo de cambio | Dónde crear la spec |
                                                   |----------------|---------------------|
                                                   | Migración Delphi → SP | `migracion-delphi/specs/` |
                                                   | Nuevo SP o modificación de BD | `firebird/` |
                                                   | Convenciones de lenguaje | `lenguajes/` |
                                                   | Proceso de trabajo | `procesos/` |

                                                   ## Plantilla de commit para PRs de código

                                                   Todo PR de código debe incluir en su descripción:

                                                   ```
                                                   Spec: <ruta relativa en JKMate-Knowledge>
                                                   Ejemplo: Spec: migracion-delphi/specs/modulo-ventas.md
                                                   ```

                                                   ## Lo que NO es una spec

                                                   - Un mensaje de WhatsApp o email describiendo qué hay que hacer
                                                   - Un comentario verbal en una reunión
                                                   - Un Issue de GitHub sin archivo .md en este repo

                                                   Si no está en este repositorio, no es una spec.
                                                   
