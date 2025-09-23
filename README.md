# Estructura-de-Computadores

# 🧮 Proyecto de Arquitectura de Computadores – Práctica 1
---

## 📂 Contenido del repositorio

- **`ejercicio1.s`**  
  Primer programa en ensamblador.  
  - Introducción al uso de registros en MIPS.  
  - Implementa operaciones aritméticas básicas (suma, resta, multiplicación, división).  
  - Incluye el uso de **syscalls** para interacción con el usuario (entrada/salida por consola).  
  - Sirve como práctica inicial para comprender el flujo secuencial de instrucciones y el ciclo de lectura–ejecución–escritura en un programa sencillo.

- **`ejercicio2.s`**  
  Segundo programa en ensamblador, de mayor complejidad.  
  - Extiende lo visto en el Ejercicio 1 añadiendo **estructuras de control** (condicionales y bucles).  
  - Manipula memoria para almacenar y recuperar resultados.  
  - Se trabajan saltos y comparaciones, aplicando instrucciones de rama (`beq`, `bne`, `slt`, etc.).  
  - Representa un acercamiento a cómo se implementan algoritmos de más alto nivel directamente en ensamblador.

- **`memoria.pdf`**  
  Documento en PDF que acompaña la práctica.  
  - Explica el **planteamiento teórico** de cada ejercicio.  
  - Incluye diagramas, explicación paso a paso del código y justificación de las decisiones de implementación.  
  - Contiene capturas de ejecución en el simulador (MARS/SPIM) que verifican el correcto funcionamiento.  
  - Resume el aprendizaje obtenido y los problemas encontrados.

- **`autores.txt`**  
  Lista de integrantes del proyecto con su identificación.

---

## ▶️ Ejecución

Los programas están pensados para ser ejecutados en un **simulador MIPS** (MARS o SPIM).  

Ejemplo de ejecución en SPIM:

```bash
spim -file ejercicio1.s
spim -file ejercicio2.s
