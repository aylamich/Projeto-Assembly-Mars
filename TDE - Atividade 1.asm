.data
vetor:  .word 4, 3, 9, 5, 2, 1
tamanho: .word 6
espaco: .asciiz " "

.text
main:
    la $t0, vetor
    li $t1, 0
    li $t2, 5

loop_selecao:
    bge $t1, $t2, imprimir_resultado
    sll $t3, $t1, 2
    add $t4, $t0, $t3
    lw $t5, 0($t4)
    move $t6, $t1
    addi $t7, $t1, 1

loop_busca:
    bge $t7, 6, troca
    sll $t8, $t7, 2
    add $t9, $t0, $t8
    lw $s0, 0($t9)
    bgt $t5, $s0, novo_menor
    j continua

novo_menor:
    move $t5, $s0
    move $t6, $t7
continua:
    addi $t7, $t7, 1
    j loop_busca

troca:
    sll $t3, $t1, 2
    add $t4, $t0, $t3
    lw $s1, 0($t4)

    sll $t8, $t6, 2
    add $t9, $t0, $t8
    lw $s0, 0($t9)

    sw $s0, 0($t4)
    sw $s1, 0($t9)

    addi $t1, $t1, 1
    j loop_selecao

imprimir_resultado:
    li $t1, 0
    lw $s0, tamanho
    la $t0, vetor

loop_impressao:
    bge $t1, $s0, sair

    sll $t3, $t1, 2
    add $t4, $t0, $t3
    lw $a0, 0($t4)
    li $v0, 1
    syscall

    la $a0, espaco
    li $v0, 4
    syscall

    addi $t1, $t1, 1
    j loop_impressao

sair:
    li $v0, 10
    syscall