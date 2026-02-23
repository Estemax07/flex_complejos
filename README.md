# complejos-flex

## Descripción
Este proyecto implementa un analizador léxico utilizando Flex para identificar números complejos a partir de un archivo de texto.  
El programa lee el archivo de entrada línea por línea y muestra por pantalla el resultado **ACEPTA** o **NO ACEPTA** según si la expresión cumple las reglas establecidas.

Se reconocen números complejos de la forma `a + b i` o `a - b i`, así como números imaginarios puros `b i`, donde `a` y `b` son números reales.  
Los números reales pueden incluir decimales y notación científica.  
La unidad imaginaria puede expresarse como `i`, `I`, `j` o `J`.  
Se permiten espacios alrededor de los operadores `+` y `-`.

No se aceptan números reales puros ni expresiones escritas en lenguaje natural o funciones matemáticas.

---

## Archivos del proyecto
- `complejo.l`: Archivo Flex que contiene las reglas del analizador léxico.
- `entrada.txt`: Archivo de texto con ejemplos de entrada para probar el programa.
- `README.md`: Documento descriptivo del proyecto y guía de ejecución.

---

## Ejecutable
- `complejo`: Archivo ejecutable generado luego de la compilación.

---

## Cómo ejecutar

### Requisitos
- Flex
- Compilador C (Xcode Command Line Tools en macOS)

### Compilación
```bash
git clone https://github.com/Estemax07/flex_complejos.git
cd flex_complejos
flex complejo.l
gcc lex.yy.c -o complejo -lfl
./complejo entrada.txt
