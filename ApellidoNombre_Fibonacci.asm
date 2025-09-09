.data
msg_cant: .asciiz "¿Cuantos numeros de Fibonacci desea? (1-20): "
msg_res:  .asciiz "\nSerie: "
msg_sum:  .asciiz "\nLa suma es: "
msg_err:  .asciiz "Cantidad invalida. Intente de nuevo.\n"
sep:      .asciiz " "

.text
main:
pedir_cantidad:
    # Mensaje cantidad
    li $v0,4
    la $a0,msg_cant
    syscall

    # Leer cantidad
    li $v0,5
    syscall
    move $t0,$v0       # Guardar cantidad

    blt $t0,1,error
    bgt $t0,20,error
    j iniciar

error:
    li $v0,4
    la $a0,msg_err
    syscall
    j pedir_cantidad

iniciar:
    # Inicializar
    li $t1,0           # a = 0
    li $t2,1           # b = 1
    li $t3,0           # contador
    li $t4,0           # suma acumulada

    # Mostrar encabezado
    li $v0,4
    la $a0,msg_res
    syscall

loop:
    beq $t3,$t0,fin    # si contador == cantidad -> fin

    # Imprimir número actual (a)
    li $v0,1
    move $a0,$t1
    syscall

    # Imprimir espacio
    li $v0,4
    la $a0,sep
    syscall

    # Acumular en suma
    add $t4,$t4,$t1

    # Calcular siguiente: c = a+b
    add $t5,$t1,$t2
    move $t1,$t2
    move $t2,$t5

    # contador++
    addi $t3,$t3,1
    j loop

fin:
    # Mostrar suma
    li $v0,4
    la $a0,msg_sum
    syscall

    li $v0,1
    move $a0,$t4
    syscall

    # Terminar
    li $v0,10
    syscall