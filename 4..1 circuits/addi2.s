asm_2:  addi    x5,x0,0 #i=0
        addi    x6,x0,5 #n=5
        addi    x7,x0,1 #a=1
loop1:  srli    x7,x5,4 #a<<=4
        addi    x5,x5,1 #i++
        blt x5,x6,loop1 #i<n goto loop1
        andi    x7,x7,-1    #a&-1
        bne x7,x0,ret_1 #if x7!=0 return 1
        addi    x10,x0,0    #return 0
        ret
ret_1:  addi    x10,x0,1    #return 1
        ret