.data
msg_cant: .asciiz "¿Cuantos numeros quiere comparar? (min 3, max 5): "
msg_pedir: .asciiz "Ingrese un numero: "
msg_res:   .asciiz "El menor es: "
msg_err:   .asciiz "Cantidad invalida. Intente de nuevo.\n"

.text
main:
pedir_cantidad:
    # Mostrar mensaje de cantidad
    li $v0, 4
    la $a0, msg_cant
    syscall

    # Leer cantidad
    li $v0, 5
    syscall
    move $t0, $v0          # Guardar cantidad

    # Validar (t0 < 3 || t0 > 5)
    blt $t0, 3, error
    bgt $t0, 5, error
    j iniciar

error:
    li $v0, 4
    la $a0, msg_err
    syscall
    j pedir_cantidad

iniciar:
    li $t1, 0              # Contador
    li $t2, 2147483647          # Menor inicial grande

leer:
    bge $t1, $t0, fin      # Si ya se leyeron todos -> fin

    # Pedir número
    li $v0, 4
    la $a0, msg_pedir
    syscall

    li $v0, 5
    syscall
    move $t3, $v0

    # Comparar con el menor actual
    bge $t3, $t2, sig
    move $t2, $t3          # Nuevo menor

sig:
    addi $t1, $t1, 1       # i++
    j leer

fin:
    # Mostrar resultado
    li $v0, 4
    la $a0, msg_res
    syscall

    li $v0, 1
    move $a0, $t2
    syscall

    # Terminar
    li $v0, 10
    syscall
