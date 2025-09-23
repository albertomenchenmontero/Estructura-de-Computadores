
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
    fcvt.s.w fa1, t4 #fa1 va aser mi resultado, declarado como un 1 ya que es el valor minimo de la función exponencial (1^0=1)

buc2_pot_sin:       
    beq x0, a0, fin_exp1_sin #hay bucle hasta que la n sea 0
    fmul.s fa1, ft6, fa1 # multiplico ft6=x por fa1 
    addi a0, a0, -1
    j buc2_pot_sin

fin_exp1_sin:   
    jr ra
    
cos: 
    # a0 es la n 
    li a0, 0

    # ft11 es el resultado final
    li t2, 0
    fcvt.s.w ft11, t2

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

buc1_cos:     
    beq a0 t5 fin_cos

    #Calculamos el factorial: (2n)!, resultado en ft4 y guardamos en pila ra y a0
	addi sp sp -8
    sw ra 4(sp)
    sw a0 0(sp)
    mul a0 a0, t2
    fcvt.s.w ft8 a0 #ft8 es el valor de 2n

    jal ra, factorial_cos
    
    fmv.s ft4 fa1 #guardo el valor  de (2n)! que he obtenido en fa1 en ft4 y recupero la pila
    lw a0 0(sp)
    lw ra 4(sp)
    addi sp sp 8
    
   #Calculamos la fórmula: x^2n, fa0 = x = ft6; resultado en ft5 y guardamos en pila ra, fa0 y a0
    
    addi sp sp -16
    sw ra 8(sp)
    sw a0 4(sp)
    fsw fa0 0(sp)
    mul a0 a0, t2
    fmv.s ft6 fa0 #paso el valor de x a ft6
    
    jal ra, potencia_cos
    
    fmv.s ft5 fa1 #guardo el valor  de x^2n que he obtenido en fa1 en ft4 y recupero la pila
    flw fa0 0(sp)
    lw a0 4(sp)
    lw ra 8(sp)
    addi sp sp 16
  

   #Calculamos (-1)^n, -1 = ft3 ; n = a0 ; resultado en ft7 y guardamos en pila ra, fa0 y a0
   
    addi sp sp -16
    sw ra 8(sp)
    sw a0 4(sp)
    fsw fa0 0(sp)
    fmv.s ft6 ft3
    
    jal ra, potencia_cos
    
    fmv.s ft7 fa1 #guardo el valor  de (-1)^n que he obtenido en fa1 en ft7 y recupero la pila
    flw fa0 0(sp)
    lw a0 4(sp)
    lw ra 8(sp)
    addi sp sp 16

    #Calculamos numerador, en ft7
    fmul.s ft7, ft7, ft5

    #Calculamos el fracción
    fdiv.s ft7, ft7, ft4

    #Hacemos sumatorio
    fadd.s ft11, ft7, ft11

    #sumamos 1 a la n 
    addi a0, a0, 1

    #Volvemos al inicio con n+1
    j buc1_cos

fin_cos:
    fmv.s fa0, ft11 #paso el resultado del seno (n=15) a fa0
    jr ra

factorial_cos: 
    li t1, 1
    fcvt.s.w fa1 t1 #fa1 va aser mi resultado, declarado como un 1 ya que es el valor minimo de la función factorial (0!=1)
    

buc_fac_cos:        
    beq x0, a0, fin_fac_cos #hay bucle hasta que la n sea 0
    fmul.s fa1 ft8 fa1 # multiplico ft8(2n+1) por fa1 
    addi a0 a0 -1 #resto 1 a la n
    fsub.s ft8 ft8 ft2 #resto 1 a ft8
    j buc_fac_cos

fin_fac_cos:    
    jr ra

potencia_cos: 
    li t4, 1
    fcvt.s.w fa1, t4 #fa1 va aser mi resultado, declarado como un 1 ya que es el valor minimo de la función exponencial (1^0=1)

buc2_pot_cos:       
    beq x0, a0, fin_exp1_cos #hay bucle hasta que la n sea 0
    fmul.s fa1, ft6, fa1 #multiplico ft6=x por fa1 
    addi a0, a0, -1
    j buc2_pot_cos

fin_exp1_cos:   
    jr ra
    
tg: 
    # a0 es la n 
    li a0, 0

    # ft1 es el resultado final del seno
    li t2, 0
    fcvt.s.w ft1, t2
    
    # ft11 es el resultado final del coseno
    li t2, 0
    fcvt.s.w ft11,t2

    # ft2 es un 1 fijo
    li t2, 1
    fcvt.s.w ft2, t2

    # ft3 es un -1 fijo
    li t2, -1
    fcvt.s.w ft3, t2
    

    #ft8 es un 0 fijo
    li t2 0
    fcvt.s.w ft8 t2
    
    #ft10 es 1000
    li t2, 1000
    fcvt.s.w ft10, t2
    
    #ft9 es el error=0.001
    fdiv.s ft9 ft2 ft10
    
    # Fijo 2
    li t2, 2
    
    #n max
    li t5 15
    
    addi sp sp -12 #guardo en pila el ra y el a0
    sw ra 8(sp)
    fsw fa0 4(sp)
    sw a0 0(sp)
    
    jal ra buc1_sin #llamo al bucle para calcular el seno
    
    lw a0 0(sp)
    flw fa0 4(sp)
    lw ra 8(sp)
    addi sp sp 12 #recupero la pila
    
    addi sp sp -4 #guardo en pila el ra 
    sw ra 0(sp)
    
    jal ra buc1_cos #llamo al bucle para calcular el coseno
    
    lw ra 0(sp)
    addi sp sp 4 #recupero la pila
    
    #vamos a ver si y el resultado del coseno se puede considerar como 0, para ello tomamos los valores mas pequeños que 0.001 ≈ 0
    fabs.s ft4 ft11 #valor absoluto de cos(x)
    fsub.s ft5 ft4 ft9 #ft5= |cos(x)|-0.001
    fle.s t1 ft5 ft8 #si ft5<0 t1=1, si ft5>0 t1=0
    bne t1 x0 infinito #si t1≠0 la tg(x)=∞
    fdiv.s ft3 ft1 ft11# en caso contrario ft3= sin(x)/cos(x)
    fmv.s fa0 ft3#movemos fa0=ft3
    
    beq zero zero fin_tangente 
fin_tangente:

    jr ra
    
infinito:
    li t6 0x7F800000
    fmv.w.x fa0 t6
   
    j fin_tangente

E:
    #resultado sumatorio
    li t0 0
    fcvt.s.w ft0 t0

    #1 fijo
    li t2 1
    fcvt.s.w ft2 t2

    #resultado de n!
    li t3 1
    fcvt.s.w ft3 t3

    #numero n
    li t4 0
    fcvt.s.w ft4 t4

    #n maxima
    li t5 20
    fcvt.s.w ft5 t5
    
    #utilizamos este 1 para hacer comperaciones
    li t6 1

bucle_e:
    feq.s t5 ft4 ft5 #si n=nmax me carga un 1 en t5
    beq t5 t6 fin #si t5=t6 me voy al fin
    fdiv.s ft6 ft2 ft3 #ft6=sumatorio= 1 fijo/resultado n!
    fadd.s ft0 ft0 ft6 #suma total
    fadd.s ft4 ft4 ft2 #n+=1
    fmul.s ft3 ft3 ft4 #n*n+1
    j bucle_e
fin:
    fmv.s fa0 ft0 #muevo e a fa0
    jr ra



