sample-method:  addi    x5,x0,25    #x5=25
                addi    x6,x0,27    #x6=27
                # Load address to store in the fp
                addi    x8,x0,0x100 #fp=0x100
                addi    x28,x0,0    #i=0
                addi    x29,x0,5    #n=5
loop1:          slli    x8,x8,4 #shift 1 hex digit left the fp (fp<<=4    
                addi    x28,x28,1   #t3++
                blt x28,x29,loop1   #i<n goto loop1
                addi    x28,x0,0x100    #i=0x100
                slli    x28,x28,4   #i<<=4 
                or x8,x8,x28    #fp|=i (load lower bits of fp)
                #end of fp
                add x7,x5,x6    #X7=25+27=52
                sw  x7,0(x8)    #store x7 into 0x10001000
                sub x7,x5,x6    #x7=25-27=-2
                sw  x7,4(x8)   #Store x7 (-2) into 0x10001000-4
                and x7,x5,x6    #x7=25&27=25
                sb  x7,8(x8)   #Store x7 (25) into 0x10001000-8
                xor x7,x5,x6    #x7=25^27=2
                sh  x7,9(x8)   #Store x7 (25) into 0x10001000-9
                xori    x7,x5,-1    #Invert bits of 25 (x7=-26)
                addi    x7,x7,1 #x7=-25
                sw  x7,12(x8)  #Store -25 into 0x10001000-12
                lw  x28,12(x8) #Load -25 into x28
                addi    x7,x0,2
                sll x7,x28,x7
                ori x7,x7,-2
                ret