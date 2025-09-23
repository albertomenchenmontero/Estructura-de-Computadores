
SinMatrix: #en el data se crea la matriz A y la cargo en a0  y la matriz B en a1, el numero de filas N se carga en a2 y el numero de columnas M se carga en a3
        la a0 A
        la a1 B
        la a2 N
        lw a2 0(a2)
        la a3 M
        lw a3 0(a3)
        mv t2 a2 #muevo el a2 a t2 para operar
        mv t3 a3 #muevo el a3 a t3 para operar
        ble a2 x0 error #si N<=0 da error y sale del codigo
        ble a1 x0 error #si M<=0 da error y sale del codigo
        add  t4, zero, zero #contador de filas
        add  t5, zero, zero #contador de columnas
        
loop1:  beq  t2, t4, end1 # si el contador de filas es igual al numero de filas termina la funcion
loop2:  beq  t3, t5, end2 # si el contador de columnas es igual al numero de columnas saltamos de fila
        flw  ft11, 0(a0) # cargo en ft11 el  valor[t4,t5] de la matriz A
        fmv.s fa0 ft11 #lo muevo a fa0 para calcular sin(ft11)

        addi sp sp -28 #cargo en pila todos los valores t0...5, ra y ft11
        sw a0 24(sp)
        sw a1 20(sp)
        sw t2 16(sp)
        sw t3 12(sp)
        sw t4 8(sp)
        sw t5 4(sp)
        sw ra 0(sp)
        
        jal ra sin #llamo a la funcion seno
        
        lw ra 0(sp)
        lw t5 4(sp)
        lw t4 8(sp)
        lw t3 12(sp)
        lw t2 16(sp)
        lw a1 20(sp)
        lw a0 24(sp)
        addi sp sp 28#recupero la pila
        
        fmv.s ft10 ft1 # como el sen(ft11) me lo guarda en ft1 muevo el resultado a ft11
        fsw ft10 0(a1)# cargo el reultado en la matriz B
        
        addi a0, a0, 4 #sumo 4 para avanzar de posicion
        addi a1, a1, 4 #sumo 4 para avanzar de posicion
        addi t5, t5, 1 #pasamos a la siguiente columna
        beq  x0, x0, loop2#vuelvo al loop2
end2:   addi t4, t4, 1 #saltamos de fila
        add  t5, zero, zero #volvemos a la primera columna
        beq  x0, x0, loop1 #volvemos al loop1
end1:   
        li a7 10
        ecall

sin: 

    # a0 es la n 
    li a0, 0

    # ft1 es el resultado final
    li t2, 0
    fcvt.s.w ft1, t2

    # ft2 es un 1 fijo
    li t2, 1
    fcvt.s.w ft2, t2

    # ft3 es un -1 fijo
    li t2, -1
    fcvt.s.w ft3, t2

    # Fijo 2
    li t2, 2
    
    #n max
    li t5 15

buc1_sin:     
    beq a0 t5 fin_sin

    #Calculamos el factorial: (2n+1)!, resultado en ft4 y guardamos en pila ra y a0
	addi sp sp -8
    sw ra 4(sp)
    sw a0 0(sp)
    mul a0 a0, t2 
    addi a0 a0 1
    fcvt.s.w ft8 a0 #ft8 es el valor de 2n+1

    jal ra, factorial_sin
    
    fmv.s ft4 fa1 #guardo el valor  de (2n+1)! que he obtenido en fa1 en ft4 y recupero la pila
    lw a0 0(sp)
    lw ra 4(sp)
    addi sp sp 8
    
    #Calculamos la fórmula: x^2n+1, fa0 = x = ft6; resultado en ft5 y guardamos en pila ra, fa0 y a0
    
    addi sp sp -12
    sw ra 8(sp)
    sw a0 4(sp)
    fsw fa0 0(sp)
    mul a0 a0, t2
    addi a0 a0 1
    fmv.s ft6 fa0 #paso el valor de x a ft6
    
    jal ra, potencia_sin
    
    fmv.s ft5 fa1 #guardo el valor  de x^2n+1 que he obtenido en fa1 en ft4 y recupero la pila
    flw fa0 0(sp)
    lw a0 4(sp)
    lw ra 8(sp)
    addi sp sp 12
  

    #Calculamos (-1)^n, -1 = ft3 ; n = a0 ; resultado en ft7 y guardamos en pila ra, fa0 y a0

    addi sp sp -12
    sw ra 8(sp)
    sw a0 4(sp)
    fsw fa0 0(sp)
    fmv.s ft6 ft3
    
    jal ra, potencia_sin
    
    fmv.s ft7 fa1 #guardo el valor  de (-1)^n que he obtenido en fa1 en ft7 y recupero la pila
    flw fa0 0(sp)
    lw a0 4(sp)
    lw ra 8(sp)
    addi sp sp 12

    #Calculamos numerador, en ft7
    fmul.s ft7, ft7, ft5

    #Calculamos el fracción
    fdiv.s ft7, ft7, ft4

    #Hacemos sumatorio
    fadd.s ft1, ft7, ft1

    #sumamos 1 a la n 
    addi a0, a0, 1
    
    #Volvemos al inicio con n+1
    j buc1_sin

fin_sin:
    fmv.s fa0, ft1 #paso el resultado del seno (n=15) a fa0
    jr ra 

factorial_sin: 
    li t1, 1
    fcvt.s.w fa1 t1 #fa1 va a ser mi resultado, declarado como un 1 ya que es el valor minimo de la función factorial (0!=1)
    

buc_fac_sin:        
    beq x0, a0, fin_fac_sin #hay bucle hasta que la n sea 0
    fmul.s fa1 ft8 fa1 # multiplico ft8(2n+1) por fa1 
    addi a0 a0 -1 #resto 1 a la n
    fsub.s ft8 ft8 ft2 #resto 1 a ft8
    j buc_fac_sin

fin_fac_sin:    
    jr ra

potencia_sin: 
    li t4, 1
    fcvt.s.w fa1, t4 #fa1 va a ser mi resultado, declarado como un 1 ya que es el valor minimo de la función exponencial (1^0=1)

buc2_pot_sin:       
    beq x0, a0, fin_exp1_sin #hay bucle hasta que la n sea 0
    fmul.s fa1, ft6, fa1 # multiplico ft6=x por fa1 
    addi a0, a0, -1 #resto la n en 1
    j buc2_pot_sin

fin_exp1_sin:   
    jr ra
    
error:#fin del programa
    li a7 10
    ecall