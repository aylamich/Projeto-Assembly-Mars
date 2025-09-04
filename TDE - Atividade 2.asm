.data
    ano1: .word 2006       
    ano2: .word 2006        
    ano3: .word 2004      
    mensagem: .asciiz "A soma dos anos eh: "  
    espaco: .asciiz "\n"    

.text
main:
    lw $t0, ano1         
    lw $t1, ano2            
    lw $t2, ano3          
    add $t3, $t0, $t1    
    add $t3, $t3, $t2    

    la $a0, mensagem       
    li $v0, 4               
    syscall

    move $a0, $t3         
    li $v0, 1              
    syscall

    la $a0, espaco          
    li $v0, 4              
    syscall

    li $v0, 10            
    syscall
