db 055h 0AAh 040h 
jmp 0234Dh

dw 0000, 0000, 0000, 0000, 0000, 0000, 0000, 0000, 0000
db 05Chm 000h, 000h, 0E9h, 0E2h, 026h

db "IBM VGA Compatible"
db 0F7h, 0C8h, 030h, 0DFh, 001h, 027h, 020h, 000h
db "SpeedStar 64"
db 0, 0, 0, 0, 0
db "Version 2.00"

db 020h, 00Dh, 00Ah, 000h, 001h, 000h, 000h

db "PCIR"

1310 A800 0000 1800 0000 0003 4000 0000 0080 0000 0000 0000 0000 0000 0000 0000


0x0000000000000080:  B0 01             mov       al, 1
0x0000000000000082:  E8 81 0A          call      0xb06
0x0000000000000085:  C3                ret       
0x0000000000000086:  9C                pushf     
0x0000000000000087:  FA                cli       
0x0000000000000088:  BA E8 46          mov       dx, 0x46e8
0x000000000000008b:  B8 16 00          mov       ax, 0x16
0x000000000000008e:  EF                out       dx, ax
0x000000000000008f:  BA 02 01          mov       dx, 0x102
0x0000000000000092:  B0 01             mov       al, 1
0x0000000000000094:  EF                out       dx, ax
0x0000000000000095:  B0 0E             mov       al, 0xe
0x0000000000000097:  BA E8 46          mov       dx, 0x46e8
0x000000000000009a:  EF                out       dx, ax
0x000000000000009b:  32 C0             xor       al, al
0x000000000000009d:  BA E8 4A          mov       dx, 0x4ae8
0x00000000000000a0:  EF                out       dx, ax
0x00000000000000a1:  9D                popf      
0x00000000000000a2:  C3                ret       
0x00000000000000a3:  32 DB             xor       bl, bl
0x00000000000000a5:  C3                ret       
0x00000000000000a6:  06                push      es
0x00000000000000a7:  8B 3E 4E 04       mov       di, word ptr [0x44e]
0x00000000000000ab:  8B 36 4A 04       mov       si, word ptr [0x44a]
0x00000000000000af:  8B D6             mov       dx, si
0x00000000000000b1:  D1 E6             shl       si, 1
0x00000000000000b3:  03 F7             add       si, di
0x00000000000000b5:  A0 84 04          mov       al, byte ptr [0x484]
0x00000000000000b8:  8A 26 4A 04       mov       ah, byte ptr [0x44a]
0x00000000000000bc:  F6 E4             mul       ah
0x00000000000000be:  8B C8             mov       cx, ax
0x00000000000000c0:  B8 00 B8          mov       ax, 0xb800
0x00000000000000c3:  80 3E 49 04 07    cmp       byte ptr [0x449], 7
0x00000000000000c8:  75 02             jne       0xcc
0x00000000000000ca:  B4 B0             mov       ah, 0xb0
0x00000000000000cc:  8E C0             mov       es, ax
0x00000000000000ce:  8E D8             mov       ds, ax
0x00000000000000d0:  F3 A5             rep movsw word ptr es:[di], word ptr [si]
0x00000000000000d2:  8B CA             mov       cx, dx
0x00000000000000d4:  B0 20             mov       al, 0x20
0x00000000000000d6:  8A E7             mov       ah, bh
0x00000000000000d8:  F3 AB             rep stosw word ptr es:[di], ax
0x00000000000000da:  07                pop       es
0x00000000000000db:  C3                ret       
0x00000000000000dc:  E8 C4 0A          call      0xba3
0x00000000000000df:  74 C5             je        0xa6
0x00000000000000e1:  BA C4 03          mov       dx, 0x3c4
0x00000000000000e4:  B0 04             mov       al, 4
0x00000000000000e6:  E8 68 0A          call      0xb51
0x00000000000000e9:  50                push      ax
0x00000000000000ea:  8B 36 4A 04       mov       si, word ptr [0x44a]
0x00000000000000ee:  F6 C4 08          test      ah, 8
0x00000000000000f1:  74 0C             je        0xff
0x00000000000000f3:  80 3E 49 04 13    cmp       byte ptr [0x449], 0x13
0x00000000000000f8:  75 05             jne       0xff
0x00000000000000fa:  C1 E6 03          shl       si, 3
0x00000000000000fd:  EB 35             jmp       0x134
0x00000000000000ff:  80 E4 F7          and       ah, 0xf7
0x0000000000000102:  EF                out       dx, ax
0x0000000000000103:  B2 CE             mov       dl, 0xce
0x0000000000000105:  B0 05             mov       al, 5
0x0000000000000107:  E8 47 0A          call      0xb51
0x000000000000010a:  50                push      ax
0x000000000000010b:  80 E4 FC          and       ah, 0xfc
0x000000000000010e:  80 CC 01          or        ah, 1
0x0000000000000111:  EF                out       dx, ax
0x0000000000000112:  8A EC             mov       ch, ah
0x0000000000000114:  BA CE 03          mov       dx, 0x3ce
0x0000000000000117:  B0 09             mov       al, 9
0x0000000000000119:  E8 35 0A          call      0xb51
0x000000000000011c:  50                push      ax
0x000000000000011d:  32 E4             xor       ah, ah
0x000000000000011f:  EF                out       dx, ax
0x0000000000000120:  B0 0B             mov       al, 0xb
0x0000000000000122:  E8 2C 0A                call       0xb51
0x0000000000000125:  50                      push       ax
0x0000000000000126:  F6 C5 40                test       ch, 0x40
0x0000000000000129:  74 03                   je         0x12e
0x000000000000012b:  B4 0E                   mov        ah, 0xe
0x000000000000012d:  EF                      out        dx, ax
0x000000000000012e:  B2 C4                   mov        dl, 0xc4
0x0000000000000130:  B8 02 FF                mov        ax, 0xff02
0x0000000000000133:  EF                      out        dx, ax
0x0000000000000134:  8B 3E 4E 04             mov        di, word ptr [0x44e]
0x0000000000000138:  8B C6                   mov        ax, si
0x000000000000013a:  F7 26 85 04             mul        word ptr [0x485]
0x000000000000013e:  8B F0                   mov        si, ax
0x0000000000000140:  56                      push       si
0x0000000000000141:  03 F7                   add        si, di
0x0000000000000143:  8A 0E 84 04             mov        cl, byte ptr [0x484]
0x0000000000000147:  32 ED                   xor        ch, ch
0x0000000000000149:  F7 E1                   mul        cx
0x000000000000014b:  8B E8                   mov        bp, ax
0x000000000000014d:  8A DA                   mov        bl, dl
0x000000000000014f:  32 E4                   xor        ah, ah
0x0000000000000151:  BA CE 03                mov        dx, 0x3ce
0x0000000000000154:  B9 00 A0                mov        cx, 0xa000
0x0000000000000157:  8E C1                   mov        es, cx
0x0000000000000159:  8E D9                   mov        ds, cx
0x000000000000015b:  8B CE                   mov        cx, si
0x000000000000015d:  F7 D9                   neg        cx
0x000000000000015f:  0A DB                   or         bl, bl
0x0000000000000161:  75 06                   jne        0x169
0x0000000000000163:  3B CD                   cmp        cx, bp
0x0000000000000165:  76 02                   jbe        0x169
0x0000000000000167:  8B CD                   mov        cx, bp
0x0000000000000169:  2B E9                   sub        bp, cx
0x000000000000016b:  80 DB 00                sbb        bl, 0
0x000000000000016e:  F3 A4                   rep movsb  byte ptr es:[di], byte ptr [si]
0x0000000000000170:  0A DB                   or         bl, bl
0x0000000000000172:  75 04                   jne        0x178
0x0000000000000174:  0B ED                   or         bp, bp
0x0000000000000176:  74 17                   je         0x18f
0x0000000000000178:  80 C4 0F                add        ah, 0xf
0x000000000000017b:  E8 4A 03                call       0x4c8
0x000000000000017e:  74 03                   je         0x183
0x0000000000000180:  80 EC 0C                sub        ah, 0xc
0x0000000000000183:  B0 09                   mov        al, 9
0x0000000000000185:  EF                      out        dx, ax
0x0000000000000186:  BE 00 10                mov        si, 0x1000
0x0000000000000189:  81 E7 FF 0F             and        di, 0xfff
0x000000000000018d:  EB CC                   jmp        0x15b
0x000000000000018f:  59                      pop        cx
0x0000000000000190:  8B DF                   mov        bx, di
0x0000000000000192:  03 D9                   add        bx, cx
0x0000000000000194:  73 09                   jae        0x19f
0x0000000000000196:  FE C4                   inc        ah
0x0000000000000198:  B0 09                   mov        al, 9
0x000000000000019a:  EF                      out        dx, ax
0x000000000000019b:  81 EF 00 10             sub        di, 0x1000
0x000000000000019f:  33 C0                   xor        ax, ax
0x00000000000001a1:  8E D8                   mov        ds, ax
0x00000000000001a3:  F3 AA                   rep stosb  byte ptr es:[di], al
0x00000000000001a5:  80 3E 49 04 13          cmp        byte ptr [0x449], 0x13
0x00000000000001aa:  74 0A                   je         0x1b6
0x00000000000001ac:  B2 CE                   mov        dl, 0xce
0x00000000000001ae:  58                      pop        ax
0x00000000000001af:  EF                      out        dx, ax
0x00000000000001b0:  58                      pop        ax
0x00000000000001b1:  EF                      out        dx, ax
0x00000000000001b2:  B2 CE                   mov        dl, 0xce
0x00000000000001b4:  58                      pop        ax
0x00000000000001b5:  EF                      out        dx, ax
0x00000000000001b6:  B2 C4                   mov        dl, 0xc4
0x00000000000001b8:  58                      pop        ax
0x00000000000001b9:  EF                      out        dx, ax
0x00000000000001ba:  C3                      ret        
0x00000000000001bb:  F6 C3 04                test       bl, 4
0x00000000000001be:  75 03                   jne        0x1c3
0x00000000000001c0:  E9 5A 30                jmp        0x321d
0x00000000000001c3:  E9 5A 30                jmp        0x3220
0x00000000000001c6:  F6 C3 04                test       bl, 4
0x00000000000001c9:  75 03                   jne        0x1ce
0x00000000000001cb:  E9 9C 30                jmp        0x326a
0x00000000000001ce:  E9 FA 32                jmp        0x34cb
0x00000000000001d1:  B4 0D                   mov        ah, 0xd
0x00000000000001d3:  1F                      pop        ds
0x00000000000001d4:  CF                      iret       
0x00000000000001d5:  86 C4                   xchg       ah, al
0x00000000000001d7:  E8 E0 0C                call       0xeba
0x00000000000001da:  86 C4                   xchg       ah, al
0x00000000000001dc:  F6 C4 01                test       ah, 1
0x00000000000001df:  75 F0                   jne        0x1d1
0x00000000000001e1:  F6 C4 04                test       ah, 4
0x00000000000001e4:  75 4F                   jne        0x235
0x00000000000001e6:  56                      push       si
0x00000000000001e7:  53                      push       bx
0x00000000000001e8:  51                      push       cx
0x00000000000001e9:  52                      push       dx
0x00000000000001ea:  8B F1                   mov        si, cx
0x00000000000001ec:  C1 EE 03                shr        si, 3
0x00000000000001ef:  0A FF                   or         bh, bh
0x00000000000001f1:  75 38                   jne        0x22b
0x00000000000001f3:  A1 4A 04                mov        ax, word ptr [0x44a]
0x00000000000001f6:  F7 E2                   mul        dx
0x00000000000001f8:  03 F0                   add        si, ax
0x00000000000001fa:  80 D2 00                adc        dl, 0
0x00000000000001fd:  E8 70 09                call       0xb70
0x0000000000000200:  80 E1 07                and        cl, 7
0x0000000000000203:  B3 80                   mov        bl, 0x80
0x0000000000000205:  D2 EB                   shr        bl, cl
0x0000000000000207:  2E 8E 1E 4B 23          mov        ds, word ptr cs:[0x234b]
0x000000000000020c:  BA CE 03                mov        dx, 0x3ce
0x000000000000020f:  32 C9                   xor        cl, cl
0x0000000000000211:  B8 04 03                mov        ax, 0x304
0x0000000000000214:  EF                      out        dx, ax
0x0000000000000215:  8A 2C                   mov        ch, byte ptr [si]
0x0000000000000217:  22 EB                   and        ch, bl
0x0000000000000219:  F6 DD                   neg        ch
0x000000000000021b:  D1 C1                   rol        cx, 1
0x000000000000021d:  FE CC                   dec        ah
0x000000000000021f:  79 F3                   jns        0x214
0x0000000000000221:  8A C1                   mov        al, cl
0x0000000000000223:  B4 0D                   mov        ah, 0xd
0x0000000000000225:  5A                      pop        dx
0x0000000000000226:  59                      pop        cx
0x0000000000000227:  5B                      pop        bx
0x0000000000000228:  5E                      pop        si
0x0000000000000229:  1F                      pop        ds
0x000000000000022a:  CF                      iret       
0x000000000000022b:  03 36 4C 04             add        si, word ptr [0x44c]
0x000000000000022f:  FE CF                   dec        bh
0x0000000000000231:  75 F8                   jne        0x22b
0x0000000000000233:  EB BE                   jmp        0x1f3
0x0000000000000235:  06                      push       es
0x0000000000000236:  57                      push       di
0x0000000000000237:  52                      push       dx
0x0000000000000238:  B8 00 A0                mov        ax, 0xa000
0x000000000000023b:  8E C0                   mov        es, ax
0x000000000000023d:  A1 4A 04                mov        ax, word ptr [0x44a]
0x0000000000000240:  C1 E0 03                shl        ax, 3
0x0000000000000243:  F7 E2                   mul        dx
0x0000000000000245:  03 C1                   add        ax, cx
0x0000000000000247:  80 D2 00                adc        dl, 0
0x000000000000024a:  E8 23 09                call       0xb70
0x000000000000024d:  8B F8                   mov        di, ax
0x000000000000024f:  26 8A 05                mov        al, byte ptr es:[di]
0x0000000000000252:  B4 0D                   mov        ah, 0xd
0x0000000000000254:  5A                      pop        dx
0x0000000000000255:  5F                      pop        di
0x0000000000000256:  07                      pop        es
0x0000000000000257:  1F                      pop        ds
0x0000000000000258:  CF                      iret       
0x0000000000000259:  B4 0C                   mov        ah, 0xc
0x000000000000025b:  1F                      pop        ds
0x000000000000025c:  CF                      iret       
0x000000000000025d:  86 C4                   xchg       ah, al
0x000000000000025f:  E8 58 0C                call       0xeba
0x0000000000000262:  86 C4                   xchg       ah, al
0x0000000000000264:  F6 C4 01                test       ah, 1
0x0000000000000267:  75 F0                   jne        0x259
0x0000000000000269:  F6 C4 04                test       ah, 4
0x000000000000026c:  75 7A                   jne        0x2e8
0x000000000000026e:  53                      push       bx
0x000000000000026f:  51                      push       cx
0x0000000000000270:  52                      push       dx
0x0000000000000271:  87 D9                   xchg       cx, bx
0x0000000000000273:  8A CB                   mov        cl, bl
0x0000000000000275:  C1 EB 03                shr        bx, 3
0x0000000000000278:  0A ED                   or         ch, ch
0x000000000000027a:  75 51                   jne        0x2cd
0x000000000000027c:  8A E8                   mov        ch, al
0x000000000000027e:  A1 4A 04                mov        ax, word ptr [0x44a]
0x0000000000000281:  F7 E2                   mul        dx
0x0000000000000283:  03 D8                   add        bx, ax
0x0000000000000285:  80 D2 00                adc        dl, 0
0x0000000000000288:  E8 E5 08                call       0xb70
0x000000000000028b:  BA C4 03                mov        dx, 0x3c4
0x000000000000028e:  B0 02                   mov        al, 2
0x0000000000000290:  E8 BE 08                call       0xb51
0x0000000000000293:  80 CC 0F                or         ah, 0xf
0x0000000000000296:  EF                      out        dx, ax
0x0000000000000297:  BA CE 03                mov        dx, 0x3ce
0x000000000000029a:  33 C0                   xor        ax, ax
0x000000000000029c:  EF                      out        dx, ax
0x000000000000029d:  B8 01 0F                mov        ax, 0xf01
0x00000000000002a0:  EF                      out        dx, ax
0x00000000000002a1:  80 E1 07                and        cl, 7
0x00000000000002a4:  B8 08 80                mov        ax, 0x8008
0x00000000000002a7:  D2 EC                   shr        ah, cl
0x00000000000002a9:  EF                      out        dx, ax
0x00000000000002aa:  B8 00 A0                mov        ax, 0xa000
0x00000000000002ad:  8E D8                   mov        ds, ax
0x00000000000002af:  0A ED                   or         ch, ch
0x00000000000002b1:  78 24                   js         0x2d7
0x00000000000002b3:  08 07                   or         byte ptr [bx], al
0x00000000000002b5:  8A E5                   mov        ah, ch
0x00000000000002b7:  EF                      out        dx, ax
0x00000000000002b8:  08 07                   or         byte ptr [bx], al
0x00000000000002ba:  B8 08 FF                mov        ax, 0xff08
0x00000000000002bd:  EF                      out        dx, ax
0x00000000000002be:  33 C0                   xor        ax, ax
0x00000000000002c0:  EF                      out        dx, ax
0x00000000000002c1:  FE C0                   inc        al
0x00000000000002c3:  EF                      out        dx, ax
0x00000000000002c4:  8A C5                   mov        al, ch
0x00000000000002c6:  B4 0C                   mov        ah, 0xc
0x00000000000002c8:  5A                      pop        dx
0x00000000000002c9:  59                      pop        cx
0x00000000000002ca:  5B                      pop        bx
0x00000000000002cb:  1F                      pop        ds
0x00000000000002cc:  CF                      iret       
0x00000000000002cd:  03 1E 4C 04             add        bx, word ptr [0x44c]
0x00000000000002d1:  FE CD                   dec        ch
0x00000000000002d3:  75 F8                   jne        0x2cd
0x00000000000002d5:  EB A5                   jmp        0x27c
0x00000000000002d7:  B8 03 18                mov        ax, 0x1803
0x00000000000002da:  EF                      out        dx, ax
0x00000000000002db:  8A E5                   mov        ah, ch
0x00000000000002dd:  32 C0                   xor        al, al
0x00000000000002df:  EF                      out        dx, ax
0x00000000000002e0:  08 07                   or         byte ptr [bx], al
0x00000000000002e2:  B8 03 00                mov        ax, 3
0x00000000000002e5:  EF                      out        dx, ax
0x00000000000002e6:  EB D2                   jmp        0x2ba
0x00000000000002e8:  06                      push       es
0x00000000000002e9:  57                      push       di
0x00000000000002ea:  50                      push       ax
0x00000000000002eb:  52                      push       dx
0x00000000000002ec:  8B F8                   mov        di, ax
0x00000000000002ee:  B8 00 A0                mov        ax, 0xa000
0x00000000000002f1:  8E C0                   mov        es, ax
0x00000000000002f3:  A1 4A 04                mov        ax, word ptr [0x44a]
0x00000000000002f6:  C1 E0 03                shl        ax, 3
0x00000000000002f9:  F7 E2                   mul        dx
0x00000000000002fb:  03 C1                   add        ax, cx
0x00000000000002fd:  80 D2 00                adc        dl, 0
0x0000000000000300:  E8 6D 08                call       0xb70
0x0000000000000303:  97                      xchg       ax, di
0x0000000000000304:  26 88 05                mov        byte ptr es:[di], al
0x0000000000000307:  5A                      pop        dx
0x0000000000000308:  58                      pop        ax
0x0000000000000309:  5F                      pop        di
0x000000000000030a:  07                      pop        es
0x000000000000030b:  1F                      pop        ds
0x000000000000030c:  CF                      iret       
0x000000000000030d:  86 C4                   xchg       ah, al
0x000000000000030f:  E8 A8 0B                call       0xeba
0x0000000000000312:  86 C4                   xchg       ah, al
0x0000000000000314:  F6 C4 01                test       ah, 1
0x0000000000000317:  74 08                   je         0x321
0x0000000000000319:  B4 03                   mov        ah, 3
0x000000000000031b:  E9 E5 36                jmp        0x3a03
0x000000000000031e:  E9 DC 36                jmp        0x39fd
0x0000000000000321:  F6 C4 04                test       ah, 4
0x0000000000000324:  74 03                   je         0x329
0x0000000000000326:  E9 8E 00                jmp        0x3b7
0x0000000000000329:  8B F0                   mov        si, ax
0x000000000000032b:  8B E9                   mov        bp, cx
0x000000000000032d:  B8 00 A0                mov        ax, 0xa000
0x0000000000000330:  2E 8E 06 4B 23          mov        es, word ptr cs:[0x234b]
0x0000000000000335:  8A C7                   mov        al, bh
0x0000000000000337:  32 E4                   xor        ah, ah
0x0000000000000339:  D1 E0                   shl        ax, 1
0x000000000000033b:  8B F8                   mov        di, ax
0x000000000000033d:  8B 85 50 04             mov        ax, word ptr [di + 0x450]
0x0000000000000341:  8B F8                   mov        di, ax
0x0000000000000343:  81 E7 FF 00             and        di, 0xff
0x0000000000000347:  A0 4A 04                mov        al, byte ptr [0x44a]
0x000000000000034a:  F6 E4                   mul        ah
0x000000000000034c:  F7 26 85 04             mul        word ptr [0x485]
0x0000000000000350:  03 F8                   add        di, ax
0x0000000000000352:  80 D2 00                adc        dl, 0
0x0000000000000355:  52                      push       dx
0x0000000000000356:  8A D3                   mov        dl, bl
0x0000000000000358:  8B 0E 85 04             mov        cx, word ptr [0x485]
0x000000000000035c:  8B 1E 4A 04             mov        bx, word ptr [0x44a]
0x0000000000000360:  4B                      dec        bx
0x0000000000000361:  8B C6                   mov        ax, si
0x0000000000000363:  F6 26 85 04             mul        byte ptr [0x485]
0x0000000000000367:  C5 36 0C 01             lds        si, ptr [0x10c]
0x000000000000036b:  03 F0                   add        si, ax
0x000000000000036d:  8A E2                   mov        ah, dl
0x000000000000036f:  32 C0                   xor        al, al
0x0000000000000371:  BA CE 03                mov        dx, 0x3ce
0x0000000000000374:  EF                      out        dx, ax
0x0000000000000375:  FE C0                   inc        al
0x0000000000000377:  F6 D4                   not        ah
0x0000000000000379:  EF                      out        dx, ax
0x000000000000037a:  BA C4 03                mov        dx, 0x3c4
0x000000000000037d:  B8 02 0F                mov        ax, 0xf02
0x0000000000000380:  EF                      out        dx, ax
0x0000000000000381:  5A                      pop        dx
0x0000000000000382:  E8 EB 07                call       0xb70
0x0000000000000385:  56                      push       si
0x0000000000000386:  57                      push       di
0x0000000000000387:  8B C1                   mov        ax, cx
0x0000000000000389:  A4                      movsb      byte ptr es:[di], byte ptr [si]
0x000000000000038a:  49                      dec        cx
0x000000000000038b:  83 FF 00                cmp        di, 0
0x000000000000038e:  75 03                   jne        0x393
0x0000000000000390:  E8 F7 07                call       0xb8a
0x0000000000000393:  03 FB                   add        di, bx
0x0000000000000395:  73 03                   jae        0x39a
0x0000000000000397:  E8 F0 07                call       0xb8a
0x000000000000039a:  A4                      movsb      byte ptr es:[di], byte ptr [si]
0x000000000000039b:  E2 EE                   loop       0x38b
0x000000000000039d:  8B C8                   mov        cx, ax
0x000000000000039f:  5F                      pop        di
0x00000000000003a0:  5E                      pop        si
0x00000000000003a1:  47                      inc        di
0x00000000000003a2:  4D                      dec        bp
0x00000000000003a3:  75 DD                   jne        0x382
0x00000000000003a5:  B8 03 00                mov        ax, 3
0x00000000000003a8:  BA CE 03                mov        dx, 0x3ce
0x00000000000003ab:  EF                      out        dx, ax
0x00000000000003ac:  33 C0                   xor        ax, ax
0x00000000000003ae:  EF                      out        dx, ax
0x00000000000003af:  40                      inc        ax
0x00000000000003b0:  EF                      out        dx, ax
0x00000000000003b1:  2E 8E 1E 49 23          mov        ds, word ptr cs:[0x2349]
0x00000000000003b6:  C3                      ret        
0x00000000000003b7:  53                      push       bx
0x00000000000003b8:  32 FF                   xor        bh, bh
0x00000000000003ba:  8B E9                   mov        bp, cx
0x00000000000003bc:  8B C8                   mov        cx, ax
0x00000000000003be:  B8 00 A0                mov        ax, 0xa000
0x00000000000003c1:  8E C0                   mov        es, ax
0x00000000000003c3:  A1 50 04                mov        ax, word ptr [0x450]
0x00000000000003c6:  8B F8                   mov        di, ax
0x00000000000003c8:  81 E7 FF 00             and        di, 0xff
0x00000000000003cc:  A0 4A 04                mov        al, byte ptr [0x44a]
0x00000000000003cf:  F6 E4                   mul        ah
0x00000000000003d1:  F7 26 85 04             mul        word ptr [0x485]
0x00000000000003d5:  73 05                   jae        0x3dc
0x00000000000003d7:  8A FA                   mov        bh, dl
0x00000000000003d9:  C0 E7 03                shl        bh, 3
0x00000000000003dc:  03 F8                   add        di, ax
0x00000000000003de:  B8 08 00                mov        ax, 8
0x00000000000003e1:  8B D7                   mov        dx, di
0x00000000000003e3:  F7 E2                   mul        dx
0x00000000000003e5:  02 D7                   add        dl, bh
0x00000000000003e7:  8B F8                   mov        di, ax
0x00000000000003e9:  5B                      pop        bx
0x00000000000003ea:  52                      push       dx
0x00000000000003eb:  A1 85 04                mov        ax, word ptr [0x485]
0x00000000000003ee:  8B D0                   mov        dx, ax
0x00000000000003f0:  F6 E1                   mul        cl
0x00000000000003f2:  2E 8E 1E 49 23          mov        ds, word ptr cs:[0x2349]
0x00000000000003f7:  C5 36 0C 01             lds        si, ptr [0x10c]
0x00000000000003fb:  03 F0                   add        si, ax
0x00000000000003fd:  58                      pop        ax
0x00000000000003fe:  57                      push       di
0x00000000000003ff:  52                      push       dx
0x0000000000000400:  52                      push       dx
0x0000000000000401:  8B D0                   mov        dx, ax
0x0000000000000403:  E8 6A 07                call       0xb70
0x0000000000000406:  5A                      pop        dx
0x0000000000000407:  50                      push       ax
0x0000000000000408:  B9 08 00                mov        cx, 8
0x000000000000040b:  8A 24                   mov        ah, byte ptr [si]
0x000000000000040d:  46                      inc        si
0x000000000000040e:  D0 D4                   rcl        ah, 1
0x0000000000000410:  8A C3                   mov        al, bl
0x0000000000000412:  72 02                   jb         0x416
0x0000000000000414:  8A C7                   mov        al, bh
0x0000000000000416:  AA                      stosb      byte ptr es:[di], al
0x0000000000000417:  E2 F5                   loop       0x40e
0x0000000000000419:  0B FF                   or         di, di
0x000000000000041b:  75 03                   jne        0x420
0x000000000000041d:  E8 6A 07                call       0xb8a
0x0000000000000420:  1E                      push       ds
0x0000000000000421:  50                      push       ax
0x0000000000000422:  33 C0                   xor        ax, ax
0x0000000000000424:  8E D8                   mov        ds, ax
0x0000000000000426:  A1 4A 04                mov        ax, word ptr [0x44a]
0x0000000000000429:  48                      dec        ax
0x000000000000042a:  C1 E0 03                shl        ax, 3
0x000000000000042d:  03 F8                   add        di, ax
0x000000000000042f:  58                      pop        ax
0x0000000000000430:  1F                      pop        ds
0x0000000000000431:  73 08                   jae        0x43b
0x0000000000000433:  83 FA 01                cmp        dx, 1
0x0000000000000436:  74 03                   je         0x43b
0x0000000000000438:  E8 4F 07                call       0xb8a
0x000000000000043b:  4A                      dec        dx
0x000000000000043c:  75 CA                   jne        0x408
0x000000000000043e:  58                      pop        ax
0x000000000000043f:  5A                      pop        dx
0x0000000000000440:  5F                      pop        di
0x0000000000000441:  2B F2                   sub        si, dx
0x0000000000000443:  83 C7 08                add        di, 8
0x0000000000000446:  4D                      dec        bp
0x0000000000000447:  75 B5                   jne        0x3fe
0x0000000000000449:  2E 8E 1E 49 23          mov        ds, word ptr cs:[0x2349]
0x000000000000044e:  C3                      ret        
0x000000000000044f:  86 C4                   xchg       ah, al
0x0000000000000451:  E8 66 0A                call       0xeba
0x0000000000000454:  86 C4                   xchg       ah, al
0x0000000000000456:  F6 C4 01                test       ah, 1
0x0000000000000459:  74 08                   je         0x463
0x000000000000045b:  B4 03                   mov        ah, 3
0x000000000000045d:  E9 29 35                jmp        0x3989
0x0000000000000460:  E9 12 35                jmp        0x3975
0x0000000000000463:  F6 C4 04                test       ah, 4
0x0000000000000466:  74 02                   je         0x46a
0x0000000000000468:  EB 03                   jmp        0x46d
0x000000000000046a:  E9 BC FE                jmp        0x329
0x000000000000046d:  E9 47 FF                jmp        0x3b7
0x0000000000000470:  86 C4                   xchg       ah, al
0x0000000000000472:  E8 45 0A                call       0xeba
0x0000000000000475:  86 C4                   xchg       ah, al
0x0000000000000477:  F6 C4 01                test       ah, 1
0x000000000000047a:  74 08                   je         0x484
0x000000000000047c:  B4 03                   mov        ah, 3
0x000000000000047e:  E9 61 32                jmp        0x36e2
0x0000000000000481:  E9 58 32                jmp        0x36dc
0x0000000000000484:  C3                      ret        
0x0000000000000485:  E8 AF 0D                call       0x1237
0x0000000000000488:  F6 C3 04                test       bl, 4
0x000000000000048b:  75 03                   jne        0x490
0x000000000000048d:  C0 E8 02                shr        al, 2
0x0000000000000490:  BB 00 A0                mov        bx, 0xa000
0x0000000000000493:  8E C3                   mov        es, bx
0x0000000000000495:  33 FF                   xor        di, di
0x0000000000000497:  8A D8                   mov        bl, al
0x0000000000000499:  32 FF                   xor        bh, bh
0x000000000000049b:  B1 10                   mov        cl, 0x10
0x000000000000049d:  E8 28 00                call       0x4c8
0x00000000000004a0:  74 02                   je         0x4a4
0x00000000000004a2:  B1 04                   mov        cl, 4
0x00000000000004a4:  BA CE 03                mov        dx, 0x3ce
0x00000000000004a7:  B0 09                   mov        al, 9
0x00000000000004a9:  E8 A5 06                call       0xb51
0x00000000000004ac:  50                      push       ax
0x00000000000004ad:  B0 09                   mov        al, 9
0x00000000000004af:  8A E7                   mov        ah, bh
0x00000000000004b1:  EF                      out        dx, ax
0x00000000000004b2:  51                      push       cx
0x00000000000004b3:  33 C0                   xor        ax, ax
0x00000000000004b5:  B9 00 80                mov        cx, 0x8000
0x00000000000004b8:  F3 AB                   rep stosw  word ptr es:[di], ax
0x00000000000004ba:  59                      pop        cx
0x00000000000004bb:  02 F9                   add        bh, cl
0x00000000000004bd:  80 EB 01                sub        bl, 1
0x00000000000004c0:  73 EB                   jae        0x4ad
0x00000000000004c2:  58                      pop        ax
0x00000000000004c3:  EF                      out        dx, ax
0x00000000000004c4:  E9 2A 2B                jmp        0x2ff1
0x00000000000004c7:  C3                      ret        
0x00000000000004c8:  50                      push       ax
0x00000000000004c9:  52                      push       dx
0x00000000000004ca:  BA CE 03                mov        dx, 0x3ce
0x00000000000004cd:  B0 0B                   mov        al, 0xb
0x00000000000004cf:  E8 7F 06                call       0xb51
0x00000000000004d2:  F6 C4 20                test       ah, 0x20
0x00000000000004d5:  5A                      pop        dx
0x00000000000004d6:  58                      pop        ax
0x00000000000004d7:  C3                      ret        
0x00000000000004d8:  B2 C4                   mov        dl, 0xc4
0x00000000000004da:  B0 07                   mov        al, 7
0x00000000000004dc:  E8 72 06                call       0xb51
0x00000000000004df:  80 CC 01                or         ah, 1
0x00000000000004e2:  EF                      out        dx, ax
0x00000000000004e3:  B5 98                   mov        ch, 0x98
0x00000000000004e5:  E8 E1 00                call       0x5c9
0x00000000000004e8:  B8 55 AA                mov        ax, 0xaa55
0x00000000000004eb:  26 A3 04 00             mov        word ptr es:[4], ax
0x00000000000004ef:  26 C7 06 00 00 00 00    mov        word ptr es:[0], 0
0x00000000000004f6:  26 A1 04 00             mov        ax, word ptr es:[4]
0x00000000000004fa:  3D 55 AA                cmp        ax, 0xaa55
0x00000000000004fd:  74 22                   je         0x521
0x00000000000004ff:  B5 02                   mov        ch, 2
0x0000000000000501:  E8 E1 00                call       0x5e5
0x0000000000000504:  E8 B4 00                call       0x5bb
0x0000000000000507:  B5 10                   mov        ch, 0x10
0x0000000000000509:  E8 D9 00                call       0x5e5
0x000000000000050c:  E8 BA 00                call       0x5c9
0x000000000000050f:  B2 C4                   mov        dl, 0xc4
0x0000000000000511:  B0 07                   mov        al, 7
0x0000000000000513:  E8 3B 06                call       0xb51
0x0000000000000516:  80 E4 FE                and        ah, 0xfe
0x0000000000000519:  EF                      out        dx, ax
0x000000000000051a:  BE 00 80                mov        si, 0x8000
0x000000000000051d:  E8 CD 00                call       0x5ed
0x0000000000000520:  C3                      ret        
0x0000000000000521:  B5 04                   mov        ch, 4
0x0000000000000523:  E8 E0 00                call       0x606
0x0000000000000526:  75 02                   jne        0x52a
0x0000000000000528:  B5 03                   mov        ch, 3
0x000000000000052a:  E8 8E 00                call       0x5bb
0x000000000000052d:  B0 60                   mov        al, 0x60
0x000000000000052f:  E8 E7 00                call       0x619
0x0000000000000532:  B5 98                   mov        ch, 0x98
0x0000000000000534:  E8 92 00                call       0x5c9
0x0000000000000537:  B2 C4                   mov        dl, 0xc4
0x0000000000000539:  B8 02 0F                mov        ax, 0xf02
0x000000000000053c:  EF                      out        dx, ax
0x000000000000053d:  B2 CE                   mov        dl, 0xce
0x000000000000053f:  B0 0B                   mov        al, 0xb
0x0000000000000541:  E8 0D 06                call       0xb51
0x0000000000000544:  50                      push       ax
0x0000000000000545:  80 E4 FC                and        ah, 0xfc
0x0000000000000548:  80 CC 20                or         ah, 0x20
0x000000000000054b:  EF                      out        dx, ax
0x000000000000054c:  B8 09 80                mov        ax, 0x8009
0x000000000000054f:  E8 B4 00                call       0x606
0x0000000000000552:  75 03                   jne        0x557
0x0000000000000554:  B8 09 40                mov        ax, 0x4009
0x0000000000000557:  EF                      out        dx, ax
0x0000000000000558:  B8 01 00                mov        ax, 1
0x000000000000055b:  EF                      out        dx, ax
0x000000000000055c:  B8 03 00                mov        ax, 3
0x000000000000055f:  EF                      out        dx, ax
0x0000000000000560:  BE 08 00                mov        si, 8
0x0000000000000563:  E8 87 00                call       0x5ed
0x0000000000000566:  75 2F                   jne        0x597
0x0000000000000568:  B8 09 00                mov        ax, 9
0x000000000000056b:  EF                      out        dx, ax
0x000000000000056c:  BE 08 00                mov        si, 8
0x000000000000056f:  66 B8 77 CC 66 BB       mov        eax, 0xbb66cc77
0x0000000000000575:  E8 7B 00                call       0x5f3
0x0000000000000578:  75 1D                   jne        0x597
0x000000000000057a:  90                      nop        
0x000000000000057b:  90                      nop        
0x000000000000057c:  B8 09 80                mov        ax, 0x8009
0x000000000000057f:  E8 84 00                call       0x606
0x0000000000000582:  75 05                   jne        0x589
0x0000000000000584:  90                      nop        
0x0000000000000585:  90                      nop        
0x0000000000000586:  B8 09 40                mov        ax, 0x4009
0x0000000000000589:  EF                      out        dx, ax
0x000000000000058a:  66 26 A1 00 00          mov        eax, dword ptr es:[0]
0x000000000000058f:  66 3D 66 BB 55 AA       cmp        eax, 0xaa55bb66
0x0000000000000595:  74 18                   je         0x5af
0x0000000000000597:  B5 03                   mov        ch, 3
0x0000000000000599:  E8 6A 00                call       0x606
0x000000000000059c:  75 02                   jne        0x5a0
0x000000000000059e:  B5 02                   mov        ch, 2
0x00000000000005a0:  E8 18 00                call       0x5bb
0x00000000000005a3:  B5 18                   mov        ch, 0x18
0x00000000000005a5:  E8 5E 00                call       0x606
0x00000000000005a8:  75 02                   jne        0x5ac
0x00000000000005aa:  B5 10                   mov        ch, 0x10
0x00000000000005ac:  E8 1A 00                call       0x5c9
0x00000000000005af:  58                      pop        ax
0x00000000000005b0:  B2 CE                   mov        dl, 0xce
0x00000000000005b2:  EF                      out        dx, ax
0x00000000000005b3:  B0 09                   mov        al, 9
0x00000000000005b5:  B4 00                   mov        ah, 0
0x00000000000005b7:  EF                      out        dx, ax
0x00000000000005b8:  32 C0                   xor        al, al
0x00000000000005ba:  C3                      ret        
0x00000000000005bb:  B0 15                   mov        al, 0x15
0x00000000000005bd:  E8 9A 05                call       0xb5a
0x00000000000005c0:  80 E4 F0                and        ah, 0xf0
0x00000000000005c3:  0A E5                   or         ah, ch
0x00000000000005c5:  E8 9E 05                call       0xb66
0x00000000000005c8:  C3                      ret        
0x00000000000005c9:  BA C4 03                mov        dx, 0x3c4
0x00000000000005cc:  B0 1F                   mov        al, 0x1f
0x00000000000005ce:  E8 80 05                call       0xb51
0x00000000000005d1:  50                      push       ax
0x00000000000005d2:  B0 0F                   mov        al, 0xf
0x00000000000005d4:  E8 7A 05                call       0xb51
0x00000000000005d7:  80 E4 67                and        ah, 0x67
0x00000000000005da:  0A E5                   or         ah, ch
0x00000000000005dc:  EF                      out        dx, ax
0x00000000000005dd:  58                      pop        ax
0x00000000000005de:  EF                      out        dx, ax
0x00000000000005df:  B9 00 08                mov        cx, 0x800
0x00000000000005e2:  E2 FE                   loop       0x5e2
0x00000000000005e4:  C3                      ret        
0x00000000000005e5:  E8 1E 00                call       0x606
0x00000000000005e8:  75 02                   jne        0x5ec
0x00000000000005ea:  D0 ED                   shr        ch, 1
0x00000000000005ec:  C3                      ret        
0x00000000000005ed:  66 B8 66 BB 55 AA       mov        eax, 0xaa55bb66
0x00000000000005f3:  33 FF                   xor        di, di
0x00000000000005f5:  8B CE                   mov        cx, si
0x00000000000005f7:  D1 E9                   shr        cx, 1
0x00000000000005f9:  F3 66 AB                rep stosd  dword ptr es:[di], eax
0x00000000000005fc:  33 FF                   xor        di, di
0x00000000000005fe:  8B CE                   mov        cx, si
0x0000000000000600:  D1 E9                   shr        cx, 1
0x0000000000000602:  F3 66 AF                repe scasd eax, dword ptr es:[di]
0x0000000000000605:  C3                      ret        
0x0000000000000606:  52                      push       dx
0x0000000000000607:  50                      push       ax
0x0000000000000608:  BA D4 03                mov        dx, 0x3d4
0x000000000000060b:  B0 27                   mov        al, 0x27
0x000000000000060d:  E8 41 05                call       0xb51
0x0000000000000610:  80 E4 FC                and        ah, 0xfc
0x0000000000000613:  80 FC A0                cmp        ah, 0xa0
0x0000000000000616:  58                      pop        ax
0x0000000000000617:  5A                      pop        dx
0x0000000000000618:  C3                      ret        
0x0000000000000619:  06                      push       es
0x000000000000061a:  1E                      push       ds
0x000000000000061b:  57                      push       di
0x000000000000061c:  56                      push       si
0x000000000000061d:  50                      push       ax
0x000000000000061e:  E8 82 07                call       0xda3
0x0000000000000621:  F8                      clc        
0x0000000000000622:  E8 AC 47                call       0x4dd1
0x0000000000000625:  58                      pop        ax
0x0000000000000626:  E8 B6 0A                call       0x10df
0x0000000000000629:  8B FE                   mov        di, si
0x000000000000062b:  83 C7 04                add        di, 4
0x000000000000062e:  BE F2 06                mov        si, 0x6f2
0x0000000000000631:  8C D9                   mov        cx, ds
0x0000000000000633:  8E C1                   mov        es, cx
0x0000000000000635:  B9 00 00                mov        cx, 0
0x0000000000000638:  AD                      lodsw      ax, word ptr [si]
0x0000000000000639:  3C C6                   cmp        al, 0xc6
0x000000000000063b:  74 29                   je         0x666
0x000000000000063d:  8B D0                   mov        dx, ax
0x000000000000063f:  AD                      lodsw      ax, word ptr [si]
0x0000000000000640:  8A FC                   mov        bh, ah
0x0000000000000642:  E8 0C 05                call       0xb51
0x0000000000000645:  22 E7                   and        ah, bh
0x0000000000000647:  83 F9 02                cmp        cx, 2
0x000000000000064a:  75 12                   jne        0x65e
0x000000000000064c:  8B D9                   mov        bx, cx
0x000000000000064e:  26 8A 05                mov        al, byte ptr es:[di]
0x0000000000000651:  32 E4                   xor        ah, ah
0x0000000000000653:  BF 34 15                mov        di, 0x1534
0x0000000000000656:  B1 09                   mov        cl, 9
0x0000000000000658:  F6 E1                   mul        cl
0x000000000000065a:  8B CB                   mov        cx, bx
0x000000000000065c:  03 F8                   add        di, ax
0x000000000000065e:  26 0A 25                or         ah, byte ptr es:[di]
0x0000000000000661:  47                      inc        di
0x0000000000000662:  41                      inc        cx
0x0000000000000663:  EF                      out        dx, ax
0x0000000000000664:  EB D2                   jmp        0x638
0x0000000000000666:  5E                      pop        si
0x0000000000000667:  5F                      pop        di
0x0000000000000668:  1F                      pop        ds
0x0000000000000669:  07                      pop        es
0x000000000000066a:  C3                      ret        
0x000000000000066b:  06                      push       es
0x000000000000066c:  B8 00 A0                mov        ax, 0xa000
0x000000000000066f:  8E C0                   mov        es, ax
0x0000000000000671:  B0 5A                   mov        al, 0x5a
0x0000000000000673:  26 A3 00 00             mov        word ptr es:[0], ax
0x0000000000000677:  BA CE 03                mov        dx, 0x3ce
0x000000000000067a:  B8 09 80                mov        ax, 0x8009
0x000000000000067d:  EF                      out        dx, ax
0x000000000000067e:  26 A3 00 00             mov        word ptr es:[0], ax
0x0000000000000682:  26 A1 00 00             mov        ax, word ptr es:[0]
0x0000000000000686:  3D 09 80                cmp        ax, 0x8009
0x0000000000000689:  75 0A                   jne        0x695
0x000000000000068b:  32 E4                   xor        ah, ah
0x000000000000068d:  EF                      out        dx, ax
0x000000000000068e:  26 A1 00 00             mov        ax, word ptr es:[0]
0x0000000000000692:  3D 5A A0                cmp        ax, 0xa05a
0x0000000000000695:  07                      pop        es
0x0000000000000696:  C3                      ret        
0x0000000000000697:  52                      push       dx
0x0000000000000698:  BA C4 03                mov        dx, 0x3c4
0x000000000000069b:  22 DF                   and        bl, bh
0x000000000000069d:  E8 BA 04                call       0xb5a
0x00000000000006a0:  F6 D7                   not        bh
0x00000000000006a2:  22 E7                   and        ah, bh
0x00000000000006a4:  0A E3                   or         ah, bl
0x00000000000006a6:  E8 BD 04                call       0xb66
0x00000000000006a9:  5A                      pop        dx
0x00000000000006aa:  C3                      ret        

0x00000000000006ab:  50                      push       ax
0x00000000000006ac:  53                      push       bx
0x00000000000006ad:  51                      push       cx
0x00000000000006ae:  8A D8                   mov        bl, al
0x00000000000006b0:  8A C4                   mov        al, ah
0x00000000000006b2:  E8 E2 FF                call       0x697
0x00000000000006b5:  59                      pop        cx
0x00000000000006b6:  5B                      pop        bx
0x00000000000006b7:  58                      pop        ax
0x00000000000006b8:  C3                      ret        
0x00000000000006b9:  C4 03                   les        ax, ptr [bp + di]
0x00000000000006bb:  08 BF C4 03             or         byte ptr [bx + 0x3c4], bh
0x00000000000006bf:  0B 00                   or         ax, word ptr [bx + si]
0x00000000000006c1:  C4 03                   les        ax, ptr [bp + di]
0x00000000000006c3:  1B 00                   sbb        ax, word ptr [bx + si]
0x00000000000006c5:  C4 03                   les        ax, ptr [bp + di]
0x00000000000006c7:  0C 00                   or         al, 0
0x00000000000006c9:  C4 03                   les        ax, ptr [bp + di]
0x00000000000006cb:  1C 00                   sbb        al, 0
0x00000000000006cd:  C4 03                   les        ax, ptr [bp + di]
0x00000000000006cf:  0D 00 C4                or         ax, 0xc400
0x00000000000006d2:  03 1D                   add        bx, word ptr [di]
0x00000000000006d4:  00 C4                   add        ah, al
0x00000000000006d6:  03 0F                   add        cx, word ptr [bx]
0x00000000000006d8:  00 C4                   add        ah, al
0x00000000000006da:  03 16 00 C4             add        dx, word ptr [0xc400]
0x00000000000006de:  03 1F                   add        bx, word ptr [bx]
0x00000000000006e0:  40                      inc        ax
0x00000000000006e1:  C4 03                   les        ax, ptr [bp + di]
0x00000000000006e3:  17                      pop        ss
0x00000000000006e4:  FE 00                   inc        byte ptr [bx + si]
0x00000000000006e6:  00 00                   add        byte ptr [bx + si], al
0x00000000000006e8:  4A                      dec        dx
0x00000000000006e9:  2B 5B 2F                sub        bx, word ptr [bp + di + 0x2f]
0x00000000000006ec:  42                      inc        dx
0x00000000000006ed:  1F                      pop        ds
0x00000000000006ee:  00 71 1C                add        byte ptr [bx + di + 0x1c], dh
0x00000000000006f1:  01 C4                   add        sp, ax
0x00000000000006f3:  03 0E 00 C4             add        cx, word ptr [0xc400]
0x00000000000006f7:  03 1E 00 C4             add        bx, word ptr [0xc400]
0x00000000000006fb:  03 07                   add        ax, word ptr [bx]
0x00000000000006fd:  00 C4                   add        ah, al
0x00000000000006ff:  03 0F                   add        cx, word ptr [bx]
0x0000000000000701:  9F                      lahf       
0x0000000000000702:  CE                      into       
0x0000000000000703:  03 0B                   add        cx, word ptr [bp + di]
0x0000000000000705:  C0 D4 03                rcl        ah, 3
0x0000000000000708:  19 00                   sbb        word ptr [bx + si], ax
0x000000000000070a:  D4 03                   aam        3
0x000000000000070c:  1A 00                   sbb        al, byte ptr [bx + si]
0x000000000000070e:  D4 03                   aam        3
0x0000000000000710:  1B 00                   sbb        ax, word ptr [bx + si]
0x0000000000000712:  C6 03 FF                mov        byte ptr [bp + di], 0xff
0x0000000000000715:  00 C4                   add        ah, al
0x0000000000000717:  03 16 F0 C4             add        dx, word ptr [0xc4f0]
0x000000000000071b:  03 16 F0 00             add        dx, word ptr [0xf0]
0x000000000000071f:  00 E8                   add        al, ch
0x0000000000000721:  AA                      stosb      byte ptr es:[di], al
0x0000000000000722:  08 B0 16 E8             or         byte ptr [bx + si - 0x17ea], dh
0x0000000000000726:  3E 04 81                add        al, 0x81
0x0000000000000729:  3E 72 04                jb         0x730
0x000000000000072c:  34 12                   xor        al, 0x12
0x000000000000072e:  74 36                   je         0x766
0x0000000000000730:  0E                      push       cs
0x0000000000000731:  07                      pop        es
0x0000000000000732:  BE B9 06                mov        si, 0x6b9
0x0000000000000735:  BF E7 06                mov        di, 0x6e7
0x0000000000000738:  F8                      clc        
0x0000000000000739:  E8 3E 00                call       0x77a
0x000000000000073c:  E8 C7 FE                call       0x606
0x000000000000073f:  75 0E                   jne        0x74f
0x0000000000000741:  B0 1F                   mov        al, 0x1f
0x0000000000000743:  E8 14 04                call       0xb5a
0x0000000000000746:  80 E4 C0                and        ah, 0xc0
0x0000000000000749:  2E 0A 26 3E 0E          or         ah, byte ptr cs:[0xe3e]
0x000000000000074e:  EF                      out        dx, ax
0x000000000000074f:  1E                      push       ds
0x0000000000000750:  0E                      push       cs
0x0000000000000751:  1F                      pop        ds
0x0000000000000752:  B8 09 00                mov        ax, 9
0x0000000000000755:  B9 02 00                mov        cx, 2
0x0000000000000758:  BE 3F 0E                mov        si, 0xe3f
0x000000000000075b:  8A 24                   mov        ah, byte ptr [si]
0x000000000000075d:  E8 06 04                call       0xb66
0x0000000000000760:  40                      inc        ax
0x0000000000000761:  46                      inc        si
0x0000000000000762:  E2 F7                   loop       0x75b
0x0000000000000764:  EB 01                   jmp        0x767
0x0000000000000766:  1E                      push       ds
0x0000000000000767:  1F                      pop        ds
0x0000000000000768:  81 3E 72 04 34 12       cmp        word ptr [0x472], 0x1234
0x000000000000076e:  74 09                   je         0x779
0x0000000000000770:  33 FF                   xor        di, di
0x0000000000000772:  BE F2 06                mov        si, 0x6f2
0x0000000000000775:  F8                      clc        
0x0000000000000776:  E8 01 00                call       0x77a
0x0000000000000779:  C3                      ret        
0x000000000000077a:  50                      push       ax
0x000000000000077b:  53                      push       bx
0x000000000000077c:  57                      push       di
0x000000000000077d:  1E                      push       ds
0x000000000000077e:  06                      push       es
0x000000000000077f:  B9 00 00                mov        cx, 0
0x0000000000000782:  9C                      pushf      
0x0000000000000783:  73 03                   jae        0x788
0x0000000000000785:  83 C7 04                add        di, 4
0x0000000000000788:  9D                      popf       
0x0000000000000789:  9C                      pushf      
0x000000000000078a:  73 15                   jae        0x7a1
0x000000000000078c:  83 F9 02                cmp        cx, 2
0x000000000000078f:  75 10                   jne        0x7a1
0x0000000000000791:  26 8A 05                mov        al, byte ptr es:[di]
0x0000000000000794:  32 E4                   xor        ah, ah
0x0000000000000796:  BF 34 15                mov        di, 0x1534
0x0000000000000799:  51                      push       cx
0x000000000000079a:  B1 09                   mov        cl, 9
0x000000000000079c:  F6 E1                   mul        cl
0x000000000000079e:  59                      pop        cx
0x000000000000079f:  03 F8                   add        di, ax
0x00000000000007a1:  41                      inc        cx
0x00000000000007a2:  AD                      lodsw      ax, word ptr [si]
0x00000000000007a3:  0B C0                   or         ax, ax
0x00000000000007a5:  74 0D                   je         0x7b4
0x00000000000007a7:  8B D0                   mov        dx, ax
0x00000000000007a9:  AD                      lodsw      ax, word ptr [si]
0x00000000000007aa:  80 FA D4                cmp        dl, 0xd4
0x00000000000007ad:  75 0C                   jne        0x7bb
0x00000000000007af:  E8 1C 04                call       0xbce
0x00000000000007b2:  EB 22                   jmp        0x7d6
0x00000000000007b4:  9D                      popf       
0x00000000000007b5:  1F                      pop        ds
0x00000000000007b6:  07                      pop        es
0x00000000000007b7:  5F                      pop        di
0x00000000000007b8:  5B                      pop        bx
0x00000000000007b9:  58                      pop        ax
0x00000000000007ba:  C3                      ret        
0x00000000000007bb:  80 FA C6                cmp        dl, 0xc6
0x00000000000007be:  75 16                   jne        0x7d6
0x00000000000007c0:  32 C0                   xor        al, al
0x00000000000007c2:  EE                      out        dx, al
0x00000000000007c3:  E8 DC 00                call       0x8a2
0x00000000000007c6:  32 C0                   xor        al, al
0x00000000000007c8:  0B FF                   or         di, di
0x00000000000007ca:  74 04                   je         0x7d0
0x00000000000007cc:  26 8A 05                mov        al, byte ptr es:[di]
0x00000000000007cf:  47                      inc        di
0x00000000000007d0:  EE                      out        dx, al
0x00000000000007d1:  B0 FF                   mov        al, 0xff
0x00000000000007d3:  EE                      out        dx, al
0x00000000000007d4:  EB B2                   jmp        0x788
0x00000000000007d6:  8A FC                   mov        bh, ah
0x00000000000007d8:  E8 76 03                call       0xb51
0x00000000000007db:  22 E7                   and        ah, bh
0x00000000000007dd:  81 FA D4 03             cmp        dx, 0x3d4
0x00000000000007e1:  75 0C                   jne        0x7ef
0x00000000000007e3:  E8 B1 00                call       0x897
0x00000000000007e6:  75 07                   jne        0x7ef
0x00000000000007e8:  3C 1B                   cmp        al, 0x1b
0x00000000000007ea:  75 03                   jne        0x7ef
0x00000000000007ec:  80 CC 02                or         ah, 2
0x00000000000007ef:  0B FF                   or         di, di
0x00000000000007f1:  74 48                   je         0x83b
0x00000000000007f3:  26 0A 25                or         ah, byte ptr es:[di]
0x00000000000007f6:  47                      inc        di
0x00000000000007f7:  81 FA C4 03             cmp        dx, 0x3c4
0x00000000000007fb:  74 03                   je         0x800
0x00000000000007fd:  E9 88 00                jmp        0x888
0x0000000000000800:  3C 07                   cmp        al, 7
0x0000000000000802:  75 0A                   jne        0x80e
0x0000000000000804:  E8 90 00                call       0x897
0x0000000000000807:  75 05                   jne        0x80e
0x0000000000000809:  B4 00                   mov        ah, 0
0x000000000000080b:  EB 7B                   jmp        0x888
0x000000000000080d:  90                      nop        
0x000000000000080e:  3C 16                   cmp        al, 0x16
0x0000000000000810:  75 5C                   jne        0x86e
0x0000000000000812:  E8 77 00                call       0x88c
0x0000000000000815:  76 71                   jbe        0x888
0x0000000000000817:  50                      push       ax
0x0000000000000818:  B0 0F                   mov        al, 0xf
0x000000000000081a:  E8 3D 03                call       0xb5a
0x000000000000081d:  F6 C4 04                test       ah, 4
0x0000000000000820:  58                      pop        ax
0x0000000000000821:  74 03                   je         0x826
0x0000000000000823:  26 8A 25                mov        ah, byte ptr es:[di]
0x0000000000000826:  8A FC                   mov        bh, ah
0x0000000000000828:  80 E7 0F                and        bh, 0xf
0x000000000000082b:  E8 2C 03                call       0xb5a
0x000000000000082e:  80 E4 F0                and        ah, 0xf0
0x0000000000000831:  0A E7                   or         ah, bh
0x0000000000000833:  EF                      out        dx, ax
0x0000000000000834:  83 C6 04                add        si, 4
0x0000000000000837:  47                      inc        di
0x0000000000000838:  E9 4D FF                jmp        0x788
0x000000000000083b:  81 FA C4 03             cmp        dx, 0x3c4
0x000000000000083f:  75 47                   jne        0x888
0x0000000000000841:  3C 0E                   cmp        al, 0xe
0x0000000000000843:  74 04                   je         0x849
0x0000000000000845:  3C 1E                   cmp        al, 0x1e
0x0000000000000847:  75 07                   jne        0x850
0x0000000000000849:  E8 40 00                call       0x88c
0x000000000000084c:  76 3B                   jbe        0x889
0x000000000000084e:  EB 38                   jmp        0x888
0x0000000000000850:  3C 16                   cmp        al, 0x16
0x0000000000000852:  75 1A                   jne        0x86e
0x0000000000000854:  E8 35 00                call       0x88c
0x0000000000000857:  77 2F                   ja         0x888
0x0000000000000859:  BB EF 06                mov        bx, 0x6ef
0x000000000000085c:  2E 8A 27                mov        ah, byte ptr cs:[bx]
0x000000000000085f:  8A FC                   mov        bh, ah
0x0000000000000861:  80 E7 0F                and        bh, 0xf
0x0000000000000864:  E8 F3 02                call       0xb5a
0x0000000000000867:  80 E4 F0                and        ah, 0xf0
0x000000000000086a:  0A E7             or    ah, bh
0x000000000000086c:  EB 1A             jmp   0x888
0x000000000000086e:  3C 1F             cmp   al, 0x1f
0x0000000000000870:  75 16             jne   0x888
0x0000000000000872:  B0 1F             mov   al, 0x1f
0x0000000000000874:  E8 E3 02          call  0xb5a
0x0000000000000877:  80 E4 C0          and   ah, 0xc0
0x000000000000087a:  E8 89 FD          call  0x606
0x000000000000087d:  75 06             jne   0x885
0x000000000000087f:  80 CC 1C          or    ah, 0x1c
0x0000000000000882:  EB 04             jmp   0x888
0x0000000000000884:  90                nop   
0x0000000000000885:  80 CC 1C          or    ah, 0x1c
0x0000000000000888:  EF                out   dx, ax
0x0000000000000889:  E9 FC FE          jmp   0x788
0x000000000000088c:  1E                push  ds
0x000000000000088d:  6A 00             push  0
0x000000000000088f:  1F                pop   ds
0x0000000000000890:  80 3E 49 04 13    cmp   byte ptr [0x449], 0x13
0x0000000000000895:  1F                pop   ds
0x0000000000000896:  C3                ret   
0x0000000000000897:  1E                push  ds
0x0000000000000898:  6A 00             push  0
0x000000000000089a:  1F                pop   ds
0x000000000000089b:  80 3E 49 04 12    cmp   byte ptr [0x449], 0x12
0x00000000000008a0:  1F                pop   ds
0x00000000000008a1:  C3                ret   
0x00000000000008a2:  EC                in    al, dx
0x00000000000008a3:  EB 00             jmp   0x8a5
0x00000000000008a5:  EB 00             jmp   0x8a7
0x00000000000008a7:  EC                in    al, dx
0x00000000000008a8:  EB 00             jmp   0x8aa
0x00000000000008aa:  EB 00             jmp   0x8ac
0x00000000000008ac:  EC                in    al, dx
0x00000000000008ad:  EB 00             jmp   0x8af
0x00000000000008af:  EB 00             jmp   0x8b1
0x00000000000008b1:  EC                in    al, dx
0x00000000000008b2:  C3                ret   

db 800E 0A81 2E0A 8234 0A85 010B 9A54 0AA0 F608 A146 09A2 7909 A304 0AA4 BB09 AEC6 0AAF D20A E8F1 0374 03E9 4D02 BEB3 08B9 9200 2E38 1C74 0883 C603 E2F6 E93A 0246 2EFF 24BE FFFF 8976 0089 7608 8976 0289 7606 B101 1E50 3C08 7204 3C0C 7620 E88F 0483 FEFF 7418 8C5E 0089 7608 8BFE 83FF FF74 0B8C 4602 897E 06C7 460E DF10 581F 83FE FF74 063C 1376 05EB 0380 E1FE 8AE1 E9E4 0132 DBB0 09E8 0D02 8AC4 C0E8 02B7 0F80 FB02 740A B70A A802 7502 B70E 2AFB 895E 0EE9 C101 0000 0207 0100 0200 0201 0312 0322 1332 508A C8B0 15E8 D901 80E4 8FC0 E104 80E1 700A E1E8 D701 58BE 6909 D0E0 32E4 03F0 2EAC 8AE8 80E5 F024 0F50 B00A E8B2 01C0 E404 8ACC 80E1 1058 0AC1


0x0000000000000908:  50          push  ax
0x0000000000000909:  8A C8       mov   cl, al
0x000000000000090b:  B0 15       mov   al, 0x15
0x000000000000090d:  E8 D9 01    call  0xae9
0x0000000000000910:  80 E4 8F    and   ah, 0x8f
0x0000000000000913:  C0 E1 04    shl   cl, 4
0x0000000000000916:  80 E1 70    and   cl, 0x70
0x0000000000000919:  0A E1       or    ah, cl
0x000000000000091b:  E8 D7 01    call  0xaf5
0x000000000000091e:  58          pop   ax
0x000000000000091f:  BE 69 09    mov   si, 0x969
0x0000000000000922:  D0 E0       shl   al, 1
0x0000000000000924:  32 E4       xor   ah, ah
0x0000000000000926:  03 F0       add   si, ax
0x0000000000000928:  2E AC       lodsb al, byte ptr cs:[si]
0x000000000000092a:  8A E8       mov   ch, al
0x000000000000092c:  80 E5 F0    and   ch, 0xf0
0x000000000000092f:  24 0F       and   al, 0xf
0x0000000000000931:  50          push  ax
0x0000000000000932:  B0 0A       mov   al, 0xa
0x0000000000000934:  E8 B2 01    call  0xae9
0x0000000000000937:  C0 E4 04    shl   ah, 4
0x000000000000093a:  8A CC       mov   cl, ah
0x000000000000093c:  80 E1 10    and   cl, 0x10
0x000000000000093f:  58          pop   ax
0x0000000000000940:  0A C1       or    al, cl
0x0000000000000942:  2E 8A 3C    mov   bh, byte ptr cs:[si]
0x0000000000000945:  EB 12       jmp   0x959
0x0000000000000947:  E9 6F 01    jmp   0xab9
0x000000000000094a:  E8 0C 00    call  0x959
0x000000000000094d:  B0 15       mov   al, 0x15
0x000000000000094f:  E8 97 01    call  0xae9
0x0000000000000952:  80 E4 8F    and   ah, 0x8f
0x0000000000000955:  EF          out   dx, ax
0x0000000000000956:  E9 60 01    jmp   0xab9
0x0000000000000959:  8A D8       mov   bl, al
0x000000000000095b:  B4 0A       mov   ah, 0xa
0x000000000000095d:  A8 20       test  al, 0x20
0x000000000000095f:  F8          clc   
0x0000000000000960:  74 01       je    0x963
0x0000000000000962:  F9          stc   
0x0000000000000963:  9C          pushf 
0x0000000000000964:  24 1F       and   al, 0x1f
0x0000000000000966:  C0 C0 04    rol   al, 4
0x0000000000000969:  C0 ED 03    shr   ch, 3
0x000000000000096c:  80 E5 0E    and   ch, 0xe
0x000000000000096f:  0A C5       or    al, ch
0x0000000000000971:  53          push  bx
0x0000000000000972:  B7 FF       mov   bh, 0xff


0x0000000000000979:  50          push  ax
0x000000000000097a:  8A C8       mov   cl, al
0x000000000000097c:  B0 15       mov   al, 0x15
0x000000000000097e:  E8 D9 01    call  0xb5a
0x0000000000000981:  80 E4 8F    and   ah, 0x8f
0x0000000000000984:  C0 E1 04    shl   cl, 4
0x0000000000000987:  80 E1 70    and   cl, 0x70
0x000000000000098a:  0A E1       or    ah, cl
0x000000000000098c:  E8 D7 01    call  0xb66
0x000000000000098f:  58          pop   ax
0x0000000000000990:  BE 69 09    mov   si, 0x969
0x0000000000000993:  D0 E0       shl   al, 1
0x0000000000000995:  32 E4       xor   ah, ah
0x0000000000000997:  03 F0       add   si, ax
0x0000000000000999:  2E AC       lodsb al, byte ptr cs:[si]
0x000000000000099b:  8A E8       mov   ch, al
0x000000000000099d:  80 E5 F0    and   ch, 0xf0
0x00000000000009a0:  24 0F       and   al, 0xf
0x00000000000009a2:  50          push  ax
0x00000000000009a3:  B0 0A       mov   al, 0xa
0x00000000000009a5:  E8 B2 01    call  0xb5a
0x00000000000009a8:  C0 E4 04    shl   ah, 4
0x00000000000009ab:  8A CC       mov   cl, ah
0x00000000000009ad:  80 E1 10    and   cl, 0x10
0x00000000000009b0:  58          pop   ax
0x00000000000009b1:  0A C1       or    al, cl
0x00000000000009b3:  2E 8A 3C    mov   bh, byte ptr cs:[si]
0x00000000000009b6:  EB 12       jmp   0x9ca
0x00000000000009b8:  E9 6F 01    jmp   0xb2a
0x00000000000009bb:  E8 0C 00    call  0x9ca
0x00000000000009be:  B0 15       mov   al, 0x15
0x00000000000009c0:  E8 97 01    call  0xb5a
0x00000000000009c3:  80 E4 8F    and   ah, 0x8f
0x00000000000009c6:  EF          out   dx, ax
0x00000000000009c7:  E9 60 01    jmp   0xb2a
0x00000000000009ca:  8A D8       mov   bl, al
0x00000000000009cc:  B4 0A       mov   ah, 0xa
0x00000000000009ce:  A8 20       test  al, 0x20
0x00000000000009d0:  F8          clc   
0x00000000000009d1:  74 01       je    0x9d4
0x00000000000009d3:  F9          stc   
0x00000000000009d4:  9C          pushf 
0x00000000000009d5:  24 1F       and   al, 0x1f
0x00000000000009d7:  C0 C0 04    rol   al, 4
0x00000000000009da:  C0 ED 03    shr   ch, 3
0x00000000000009dd:  80 E5 0E    and   ch, 0xe
0x00000000000009e0:  0A C5       or    al, ch
0x00000000000009e2:  53          push  bx
0x00000000000009e3:  B7 FF       mov   bh, 0xff
0x00000000000009e5:  E8 C3 FC    call  0x6ab


0x00000000000009e8:  5B                   pop    bx
0x00000000000009e9:  B4 09                mov    ah, 9
0x00000000000009eb:  8A C7                mov    al, bh
0x00000000000009ed:  24 F0                and    al, 0xf0
0x00000000000009ef:  D0 E0                shl    al, 1
0x00000000000009f1:  80 E7 0F             and    bh, 0xf
0x00000000000009f4:  C0 E7 02             shl    bh, 2
0x00000000000009f7:  0A C7                or     al, bh
0x00000000000009f9:  9D                   popf   
0x00000000000009fa:  73 02                jae    0x9fe
0x00000000000009fc:  0C 01                or     al, 1
0x00000000000009fe:  B7 FF                mov    bh, 0xff
0x0000000000000a00:  E8 A8 FC             call   0x6ab
0x0000000000000a03:  C3                   ret    
0x0000000000000a04:  B7 01                mov    bh, 1
0x0000000000000a06:  B4 0A                mov    ah, 0xa
0x0000000000000a08:  E8 A0 FC             call   0x6ab
0x0000000000000a0b:  E9 1C 01             jmp    0xb2a
0x0000000000000a0e:  E8 BD 01             call   0xbce
0x0000000000000a11:  B0 27                mov    al, 0x27
0x0000000000000a13:  E8 3B 01             call   0xb51
0x0000000000000a16:  80 E4 FC             and    ah, 0xfc
0x0000000000000a19:  B0 32                mov    al, 0x32
0x0000000000000a1b:  80 FC A8             cmp    ah, 0xa8
0x0000000000000a1e:  75 02                jne    0xa22
0x0000000000000a20:  B0 31                mov    al, 0x31
0x0000000000000a22:  32 E4                xor    ah, ah
0x0000000000000a24:  32 FF                xor    bh, bh
0x0000000000000a26:  B3 00                mov    bl, 0
0x0000000000000a28:  89 5E 0E             mov    word ptr [bp + 0xe], bx
0x0000000000000a2b:  E9 FC 00             jmp    0xb2a
0x0000000000000a2e:  B8 00 02             mov    ax, 0x200
0x0000000000000a31:  E9 F6 00             jmp    0xb2a
0x0000000000000a34:  E8 97 01             call   0xbce
0x0000000000000a37:  B0 27                mov    al, 0x27
0x0000000000000a39:  E8 15 01             call   0xb51
0x0000000000000a3c:  80 E4 03             and    ah, 3
0x0000000000000a3f:  8A C4                mov    al, ah
0x0000000000000a41:  E9 E6 00             jmp    0xb2a
0x0000000000000a44:  32 68 30             xor    ch, byte ptr [bx + si + 0x30]
0x0000000000000a47:  48                   dec    ax
0x0000000000000a48:  30 28                xor    byte ptr [bx + si], ch
0x0000000000000a4a:  20 04                and    byte ptr [si], al
0x0000000000000a4c:  20 00                and    byte ptr [bx + si], al
0x0000000000000a4e:  10 00                adc    byte ptr [bx + si], al
0x0000000000000a50:  20 1C                and    byte ptr [si], bl
0x0000000000000a52:  00 00                add    byte ptr [bx + si], al
0x0000000000000a54:  B0 09                mov    al, 9
0x0000000000000a56:  E8 01 01             call   0xb5a
0x0000000000000a59:  F6 C4 01             test   ah, 1
0x0000000000000a5c:  F8                   clc    
0x0000000000000a5d:  74 01                je     0xa60
0x0000000000000a5f:  F9                   stc    
0x0000000000000a60:  9C                   pushf  
0x0000000000000a61:  8A EC                mov    ch, ah
0x0000000000000a63:  C0 ED 02             shr    ch, 2
0x0000000000000a66:  80 E5 07             and    ch, 7
0x0000000000000a69:  D0 EC                shr    ah, 1
0x0000000000000a6b:  80 E4 70             and    ah, 0x70
0x0000000000000a6e:  0A EC                or     ch, ah
0x0000000000000a70:  B0 0A                mov    al, 0xa
0x0000000000000a72:  E8 DC 00             call   0xb51
0x0000000000000a75:  8A CC                mov    cl, ah
0x0000000000000a77:  83 E1 FE             and    cx, 0xfffe
0x0000000000000a7a:  89 4E 0C             mov    word ptr [bp + 0xc], cx
0x0000000000000a7d:  8A EC                mov    ch, ah
0x0000000000000a7f:  C0 CD 02             ror    ch, 2
0x0000000000000a82:  80 E5 40             and    ch, 0x40
0x0000000000000a85:  51                   push   cx
0x0000000000000a86:  E8 64 00             call   0xaed
0x0000000000000a89:  B9 08 00             mov    cx, 8
0x0000000000000a8c:  BE 44 0A             mov    si, 0xa44
0x0000000000000a8f:  2E 3A 24             cmp    ah, byte ptr cs:[si]
0x0000000000000a92:  75 06                jne    0xa9a
0x0000000000000a94:  2E 3A 44 01          cmp    al, byte ptr cs:[si + 1]
0x0000000000000a98:  74 09                je     0xaa3
0x0000000000000a9a:  83 C6 02             add    si, 2
0x0000000000000a9d:  E2 F0                loop   0xa8f
0x0000000000000a9f:  32 E4                xor    ah, ah
0x0000000000000aa1:  EB 03                jmp    0xaa6
0x0000000000000aa3:  49                   dec    cx
0x0000000000000aa4:  8A E1                mov    ah, cl
0x0000000000000aa6:  59                   pop    cx
0x0000000000000aa7:  9D                   popf   
0x0000000000000aa8:  73 03                jae    0xaad
0x0000000000000aaa:  80 CD 80             or     ch, 0x80
0x0000000000000aad:  C0 E4 02             shl    ah, 2
0x0000000000000ab0:  8A CC                mov    cl, ah
0x0000000000000ab2:  8B C1                mov    ax, cx
0x0000000000000ab4:  EB 74                jmp    0xb2a
0x0000000000000ab6:  52                   push   dx
0x0000000000000ab7:  50                   push   ax
0x0000000000000ab8:  B0 14                mov    al, 0x14
0x0000000000000aba:  BA C4 03             mov    dx, 0x3c4
0x0000000000000abd:  E8 91 00             call   0xb51
0x0000000000000ac0:  80 E4 18             and    ah, 0x18
0x0000000000000ac3:  58                   pop    ax
0x0000000000000ac4:  5A                   pop    dx
0x0000000000000ac5:  C3                   ret    
0x0000000000000ac6:  24 FE                and    al, 0xfe
0x0000000000000ac8:  E8 EB FF             call   0xab6
0x0000000000000acb:  74 02                je     0xacf
0x0000000000000acd:  0C 01                or     al, 1
0x0000000000000acf:  EB 59                jmp    0xb2a
0x0000000000000ad1:  90                   nop    
0x0000000000000ad2:  50                   push   ax
0x0000000000000ad3:  8A D8                mov    bl, al
0x0000000000000ad5:  B0 14                mov    al, 0x14
0x0000000000000ad7:  BA C4 03             mov    dx, 0x3c4
0x0000000000000ada:  E8 74 00             call   0xb51
0x0000000000000add:  80 E4 07             and    ah, 7
0x0000000000000ae0:  F6 C3 01             test   bl, 1
0x0000000000000ae3:  74 03                je     0xae8
0x0000000000000ae5:  80 CC 08             or     ah, 8
0x0000000000000ae8:  EF                   out    dx, ax
0x0000000000000ae9:  58                   pop    ax
0x0000000000000aea:  EB 3E                jmp    0xb2a
0x0000000000000aec:  90                   nop    
0x0000000000000aed:  B0 09                mov    al, 9
0x0000000000000aef:  E8 68 00             call   0xb5a
0x0000000000000af2:  8A CC                mov    cl, ah
0x0000000000000af4:  B0 0A                mov    al, 0xa
0x0000000000000af6:  E8 61 00             call   0xb5a
0x0000000000000af9:  8A EC                mov    ch, ah
0x0000000000000afb:  8B C1                mov    ax, cx
0x0000000000000afd:  25 FC FE             and    ax, 0xfefc
0x0000000000000b00:  C3                   ret    
0x0000000000000b01:  E8 33 07             call   0x1237
0x0000000000000b04:  EB 24                jmp    0xb2a
0x0000000000000b06:  34 01                xor    al, 1
0x0000000000000b08:  2E F6 06 3A 0E 08    test   byte ptr cs:[0xe3a], 8
0x0000000000000b0e:  74 02                je     0xb12
0x0000000000000b10:  B0 01                mov    al, 1
0x0000000000000b12:  8A D8                mov    bl, al
0x0000000000000b14:  B7 01                mov    bh, 1
0x0000000000000b16:  53                   push   bx
0x0000000000000b17:  B0 0A                mov    al, 0xa
0x0000000000000b19:  E8 7B FB             call   0x697
0x0000000000000b1c:  5B                   pop    bx
0x0000000000000b1d:  80 F3 01             xor    bl, 1
0x0000000000000b20:  C0 CB 02             ror    bl, 2
0x0000000000000b23:  B7 40                mov    bh, 0x40
0x0000000000000b25:  B0 08                mov    al, 8
0x0000000000000b27:  E8 6D FB             call   0x697
0x0000000000000b2a:  F8                   clc    
0x0000000000000b2b:  C3                   ret    
0x0000000000000b2c:  F9                   stc    
0x0000000000000b2d:  C3                   ret    
0x0000000000000b2e:  50                   push   ax
0x0000000000000b2f:  51                   push   cx
0x0000000000000b30:  52                   push   dx
0x0000000000000b31:  E8 9A 00             call   0xbce
0x0000000000000b34:  80 C2 06             add    dl, 6
0x0000000000000b37:  32 FF                xor    bh, bh
0x0000000000000b39:  33 C9                xor    cx, cx
0x0000000000000b3b:  EC                   in     al, dx
0x0000000000000b3c:  A8 08                test   al, 8
0x0000000000000b3e:  E0 FB                loopne 0xb3b
0x0000000000000b40:  33 C9                xor    cx, cx
0x0000000000000b42:  EC                   in     al, dx
0x0000000000000b43:  A8 08                test   al, 8
0x0000000000000b45:  E1 FB                loope  0xb42
0x0000000000000b47:  FE C7                inc    bh
0x0000000000000b49:  3A FB                cmp    bh, bl
0x0000000000000b4b:  75 EC                jne    0xb39
0x0000000000000b4d:  5A                   pop    dx
0x0000000000000b4e:  59                   pop    cx
0x0000000000000b4f:  58                   pop    ax
0x0000000000000b50:  C3                   ret    
0x0000000000000b51:  EE                   out    dx, al
0x0000000000000b52:  42                   inc    dx
0x0000000000000b53:  8A E0                mov    ah, al
0x0000000000000b55:  EC                   in     al, dx
0x0000000000000b56:  4A                   dec    dx
0x0000000000000b57:  86 C4                xchg   ah, al
0x0000000000000b59:  C3                   ret    
0x0000000000000b5a:  BA C4 03             mov    dx, 0x3c4
0x0000000000000b5d:  E8 6B 01             call   0xccb
0x0000000000000b60:  75 03                jne    0xb65
0x0000000000000b62:  E8 EC FF             call   0xb51
0x0000000000000b65:  C3                   ret    
0x0000000000000b66:  E8 62 01             call   0xccb
0x0000000000000b69:  75 04                jne    0xb6f
0x0000000000000b6b:  BA C4 03             mov    dx, 0x3c4
0x0000000000000b6e:  EF                   out    dx, ax
0x0000000000000b6f:  C3                   ret    
0x0000000000000b70:  50                   push   ax
0x0000000000000b71:  52                   push   dx
0x0000000000000b72:  8A E2                mov    ah, dl
0x0000000000000b74:  D0 E4                shl    ah, 1
0x0000000000000b76:  D0 E4                shl    ah, 1
0x0000000000000b78:  E8 4D F9             call   0x4c8
0x0000000000000b7b:  75 04                jne    0xb81
0x0000000000000b7d:  D0 E4                shl    ah, 1
0x0000000000000b7f:  D0 E4                shl    ah, 1
0x0000000000000b81:  B0 09                mov    al, 9
0x0000000000000b83:  BA CE 03             mov    dx, 0x3ce
0x0000000000000b86:  EF                   out    dx, ax
0x0000000000000b87:  5A                   pop    dx
0x0000000000000b88:  58                   pop    ax
0x0000000000000b89:  C3                   ret    
0x0000000000000b8a:  50                   push   ax
0x0000000000000b8b:  52                   push   dx
0x0000000000000b8c:  B0 09                mov    al, 9
0x0000000000000b8e:  BA CE 03             mov    dx, 0x3ce
0x0000000000000b91:  E8 BD FF             call   0xb51
0x0000000000000b94:  80 C4 10             add    ah, 0x10
0x0000000000000b97:  E8 2E F9             call   0x4c8
0x0000000000000b9a:  74 03                je     0xb9f
0x0000000000000b9c:  80 EC 0C             sub    ah, 0xc
0x0000000000000b9f:  EF                   out    dx, ax
0x0000000000000ba0:  5A                   pop    dx
0x0000000000000ba1:  58                   pop    ax
0x0000000000000ba2:  C3                   ret    
0x0000000000000ba3:  1E                   push   ds
0x0000000000000ba4:  33 C0                xor    ax, ax
0x0000000000000ba6:  8E D8                mov    ds, ax
0x0000000000000ba8:  80 3E 49 04 04       cmp    byte ptr [0x449], 4
0x0000000000000bad:  72 15                jb     0xbc4
0x0000000000000baf:  80 3E 49 04 07       cmp    byte ptr [0x449], 7
0x0000000000000bb4:  74 0E                je     0xbc4
0x0000000000000bb6:  80 3E 49 04 14       cmp    byte ptr [0x449], 0x14
0x0000000000000bbb:  72 0D                jb     0xbca
0x0000000000000bbd:  80 3E 49 04 55       cmp    byte ptr [0x449], 0x55
0x0000000000000bc2:  77 06                ja     0xbca
0x0000000000000bc4:  32 C0                xor    al, al
0x0000000000000bc6:  0A C0                or     al, al
0x0000000000000bc8:  1F                   pop    ds
0x0000000000000bc9:  C3                   ret    
0x0000000000000bca:  0C 01                or     al, 1
0x0000000000000bcc:  1F                   pop    ds
0x0000000000000bcd:  C3                   ret    
0x0000000000000bce:  50                   push   ax
0x0000000000000bcf:  BA CC 03             mov    dx, 0x3cc
0x0000000000000bd2:  EC                   in     al, dx
0x0000000000000bd3:  B2 D4                mov    dl, 0xd4
0x0000000000000bd5:  A8 01                test   al, 1
0x0000000000000bd7:  75 02                jne    0xbdb
0x0000000000000bd9:  B2 B4                mov    dl, 0xb4
0x0000000000000bdb:  58                   pop    ax
0x0000000000000bdc:  C3                   ret    
0x0000000000000bdd:  BA E8 46             mov    dx, 0x46e8
0x0000000000000be0:  32 C0                xor    al, al
0x0000000000000be2:  EE                   out    dx, al
0x0000000000000be3:  B4 04                mov    ah, 4
0x0000000000000be5:  C3                   ret    
0x0000000000000be6:  BA E8 46             mov    dx, 0x46e8
0x0000000000000be9:  B0 0E                mov    al, 0xe
0x0000000000000beb:  EE                   out    dx, al
0x0000000000000bec:  C3                   ret    
0x0000000000000bed:  53                   push   bx
0x0000000000000bee:  32 E4                xor    ah, ah
0x0000000000000bf0:  32 FF                xor    bh, bh
0x0000000000000bf2:  8A D8                mov    bl, al
0x0000000000000bf4:  80 FB 13             cmp    bl, 0x13
0x0000000000000bf7:  77 2C                ja     0xc25
0x0000000000000bf9:  D1 E3                shl    bx, 1
0x0000000000000bfb:  2E 8B 9F A3 0C       mov    bx, word ptr cs:[bx + 0xca3]
0x0000000000000c00:  8A E7                mov    ah, bh
0x0000000000000c02:  80 FC FF             cmp    ah, 0xff
0x0000000000000c05:  75 1E                jne    0xc25
0x0000000000000c07:  B4 02                mov    ah, 2
0x0000000000000c09:  F6 06 89 04 10       test   byte ptr [0x489], 0x10
0x0000000000000c0e:  75 15                jne    0xc25
0x0000000000000c10:  FE CC                dec    ah
0x0000000000000c12:  8A 1E 88 04          mov    bl, byte ptr [0x488]
0x0000000000000c16:  80 E3 0F             and    bl, 0xf
0x0000000000000c19:  80 FB 0E             cmp    bl, 0xe
0x0000000000000c1c:  74 05                je     0xc23
0x0000000000000c1e:  80 FB 08             cmp    bl, 8
0x0000000000000c21:  75 02                jne    0xc25
0x0000000000000c23:  FE CC                dec    ah
0x0000000000000c25:  5B                   pop    bx
0x0000000000000c26:  C3                   ret    
0x0000000000000c27:  52                   push   dx
0x0000000000000c28:  B0 0A                mov    al, 0xa
0x0000000000000c2a:  E8 2D FF             call   0xb5a
0x0000000000000c2d:  50                   push   ax
0x0000000000000c2e:  B0 09                mov    al, 9
0x0000000000000c30:  E8 27 FF             call   0xb5a
0x0000000000000c33:  5A                   pop    dx
0x0000000000000c34:  8A D4                mov    dl, ah
0x0000000000000c36:  92                   xchg   ax, dx
0x0000000000000c37:  5A                   pop    dx
0x0000000000000c38:  C3                   ret    
0x0000000000000c39:  50                   push   ax
0x0000000000000c3a:  8A FB                mov    bh, bl
0x0000000000000c3c:  80 E7 0F             and    bh, 0xf
0x0000000000000c3f:  C0 EC 04             shr    ah, 4
0x0000000000000c42:  3A FC                cmp    bh, ah
0x0000000000000c44:  58                   pop    ax
0x0000000000000c45:  77 02                ja     0xc49
0x0000000000000c47:  F8                   clc    
0x0000000000000c48:  C3                   ret    
0x0000000000000c49:  F9                   stc    
0x0000000000000c4a:  C3                   ret    
0x0000000000000c4b:  80 E3 70             and    bl, 0x70
0x0000000000000c4e:  81 FA 80 02          cmp    dx, 0x280
0x0000000000000c52:  75 0E                jne    0xc62
0x0000000000000c54:  24 01                and    al, 1
0x0000000000000c56:  D0 E0                shl    al, 1
0x0000000000000c58:  80 E4 01             and    ah, 1
0x0000000000000c5b:  0A E0                or     ah, al
0x0000000000000c5d:  C0 E4 04             shl    ah, 4
0x0000000000000c60:  EB 2E                jmp    0xc90
0x0000000000000c62:  81 FA 20 03          cmp    dx, 0x320
0x0000000000000c66:  75 0B                jne    0xc73
0x0000000000000c68:  8A E0                mov    ah, al
0x0000000000000c6a:  80 E4 1C             and    ah, 0x1c
0x0000000000000c6d:  C0 E4 02             shl    ah, 2
0x0000000000000c70:  EB 1E                jmp    0xc90
0x0000000000000c72:  90                   nop    
0x0000000000000c73:  81 FA 00 04          cmp    dx, 0x400
0x0000000000000c77:  75 09                jne    0xc82
0x0000000000000c79:  8A E0                mov    ah, al
0x0000000000000c7b:  80 E4 E0             and    ah, 0xe0
0x0000000000000c7e:  D0 EC                shr    ah, 1
0x0000000000000c80:  EB 0E                jmp    0xc90
0x0000000000000c82:  81 FA 00 05          cmp    dx, 0x500
0x0000000000000c86:  75 17                jne    0xc9f
0x0000000000000c88:  80 E4 0E             and    ah, 0xe
0x0000000000000c8b:  C0 E4 03             shl    ah, 3
0x0000000000000c8e:  EB 00                jmp    0xc90
0x0000000000000c90:  80 FC 70             cmp    ah, 0x70
0x0000000000000c93:  74 0B                je     0xca0
0x0000000000000c95:  3A E3                cmp    ah, bl
0x0000000000000c97:  72 07                jb     0xca0
0x0000000000000c99:  B0 00                mov    al, 0
0x0000000000000c9b:  74 02                je     0xc9f
0x0000000000000c9d:  B0 01                mov    al, 1
0x0000000000000c9f:  C3                   ret    
0x0000000000000ca0:  B0 FF                mov    al, 0xff
0x0000000000000ca2:  C3                   ret    


db 00 FF01 FF02 FF03 FF04 0005 0006 0007 FF00 0000 0000 0000 0000 0008 0009 000C 010D 0115 0316 0317 00



0x0000000000000ccb:  50                push ax
0x0000000000000ccc:  52                push dx
0x0000000000000ccd:  E8 FE FE          call 0xbce
0x0000000000000cd0:  B0 27             mov  al, 0x27
0x0000000000000cd2:  E8 7C FE          call 0xb51
0x0000000000000cd5:  80 E4 FC          and  ah, 0xfc
0x0000000000000cd8:  80 FC A0          cmp  ah, 0xa0
0x0000000000000cdb:  74 0B             je   0xce8
0x0000000000000cdd:  BA C4 03          mov  dx, 0x3c4
0x0000000000000ce0:  B0 06             mov  al, 6
0x0000000000000ce2:  E8 6C FE          call 0xb51
0x0000000000000ce5:  80 FC 12          cmp  ah, 0x12
0x0000000000000ce8:  5A                pop  dx
0x0000000000000ce9:  58                pop  ax
0x0000000000000cea:  C3                ret  
0x0000000000000ceb:  52                push dx
0x0000000000000cec:  50                push ax
0x0000000000000ced:  B1 00             mov  cl, 0
0x0000000000000cef:  E8 D9 FF          call 0xccb
0x0000000000000cf2:  75 20             jne  0xd14
0x0000000000000cf4:  32 C9             xor  cl, cl
0x0000000000000cf6:  E8 D5 FE          call 0xbce
0x0000000000000cf9:  B0 27             mov  al, 0x27
0x0000000000000cfb:  E8 53 FE          call 0xb51
0x0000000000000cfe:  80 E4 FC          and  ah, 0xfc
0x0000000000000d01:  80 FC A0          cmp  ah, 0xa0
0x0000000000000d04:  74 0E             je   0xd14
0x0000000000000d06:  B1 01             mov  cl, 1
0x0000000000000d08:  B0 25             mov  al, 0x25
0x0000000000000d0a:  E8 44 FE          call 0xb51
0x0000000000000d0d:  80 FC 6B          cmp  ah, 0x6b
0x0000000000000d10:  75 02             jne  0xd14
0x0000000000000d12:  B1 02             mov  cl, 2
0x0000000000000d14:  58                pop  ax
0x0000000000000d15:  5A                pop  dx
0x0000000000000d16:  C3                ret  
0x0000000000000d17:  50                push ax
0x0000000000000d18:  BE 4E 12          mov  si, 0x124e
0x0000000000000d1b:  8C C8             mov  ax, cs
0x0000000000000d1d:  8E D8             mov  ds, ax
0x0000000000000d1f:  81 FB 00 01       cmp  bx, 0x100
0x0000000000000d23:  73 10             jae  0xd35
0x0000000000000d25:  80 FB 58          cmp  bl, 0x58
0x0000000000000d28:  75 06             jne  0xd30
0x0000000000000d2a:  80 3C 6A          cmp  byte ptr [si], 0x6a
0x0000000000000d2d:  EB 09             jmp  0xd38
0x0000000000000d2f:  90                nop  
0x0000000000000d30:  3A 1C             cmp  bl, byte ptr [si]
0x0000000000000d32:  EB 04             jmp  0xd38
0x0000000000000d34:  90                nop  
0x0000000000000d35:  3B 5C 01          cmp  bx, word ptr [si + 1]
0x0000000000000d38:  74 0C             je   0xd46
0x0000000000000d3a:  81 C6 0F 00       add  si, 0xf
0x0000000000000d3e:  83 3C FF          cmp  word ptr [si], -1
0x0000000000000d41:  75 DC             jne  0xd1f
0x0000000000000d43:  BE FF FF          mov  si, 0xffff
0x0000000000000d46:  58                pop  ax
0x0000000000000d47:  C3                ret  
0x0000000000000d48:  50                push ax
0x0000000000000d49:  53                push bx
0x0000000000000d4a:  57                push di
0x0000000000000d4b:  8B FE             mov  di, si
0x0000000000000d4d:  8B 75 0D          mov  si, word ptr [di + 0xd]
0x0000000000000d50:  E8 E4 04          call 0x1237
0x0000000000000d53:  8A 64 02          mov  ah, byte ptr [si + 2]
0x0000000000000d56:  80 E4 70          and  ah, 0x70
0x0000000000000d59:  C0 EC 02          shr  ah, 2
0x0000000000000d5c:  3A C4             cmp  al, ah
0x0000000000000d5e:  72 30             jb   0xd90
0x0000000000000d60:  E8 88 FF          call 0xceb
0x0000000000000d63:  B0 01             mov  al, 1
0x0000000000000d65:  D2 E0             shl  al, cl
0x0000000000000d67:  8A 64 02          mov  ah, byte ptr [si + 2]
0x0000000000000d6a:  80 E4 03          and  ah, 3
0x0000000000000d6d:  22 E0             and  ah, al
0x0000000000000d6f:  80 FC 00          cmp  ah, 0
0x0000000000000d72:  74 1C             je   0xd90
0x0000000000000d74:  E8 B0 FE          call 0xc27
0x0000000000000d77:  8A 5C 03          mov  bl, byte ptr [si + 3]
0x0000000000000d7a:  E8 BC FE          call 0xc39
0x0000000000000d7d:  72 11             jb   0xd90
0x0000000000000d7f:  8A 5C 03          mov  bl, byte ptr [si + 3]
0x0000000000000d82:  8B 55 03          mov  dx, word ptr [di + 3]
0x0000000000000d85:  E8 C3 FE          call 0xc4b
0x0000000000000d88:  3C FF             cmp  al, 0xff
0x0000000000000d8a:  74 04             je   0xd90
0x0000000000000d8c:  5F                pop  di
0x0000000000000d8d:  5B                pop  bx
0x0000000000000d8e:  58                pop  ax
0x0000000000000d8f:  C3                ret  
0x0000000000000d90:  81 C6 07 00       add  si, 7
0x0000000000000d94:  80 3C AA          cmp  byte ptr [si], 0xaa
0x0000000000000d97:  75 B7             jne  0xd50
0x0000000000000d99:  5F                pop  di
0x0000000000000d9a:  5B                pop  bx
0x0000000000000d9b:  58                pop  ax
0x0000000000000d9c:  BE FF FF          mov  si, 0xffff
0x0000000000000d9f:  C3                ret  
0x0000000000000da0:  A0 49 04          mov  al, byte ptr [0x449]
0x0000000000000da3:  52                push dx
0x0000000000000da4:  51                push cx
0x0000000000000da5:  53                push bx
0x0000000000000da6:  50                push ax
0x0000000000000da7:  0E                push cs
0x0000000000000da8:  1F                pop  ds
0x0000000000000da9:  BE 1E 53          mov  si, 0x531e
0x0000000000000dac:  3C 13             cmp  al, 0x13
0x0000000000000dae:  77 46             ja   0xdf6
0x0000000000000db0:  1E                push ds
0x0000000000000db1:  33 DB             xor  bx, bx
0x0000000000000db3:  8E DB             mov  ds, bx
0x0000000000000db5:  E8 35 FE          call 0xbed
0x0000000000000db8:  1F                pop  ds
0x0000000000000db9:  8A D8             mov  bl, al
0x0000000000000dbb:  D1 E3             shl  bx, 1
0x0000000000000dbd:  2E 8B 9F A3 0C    mov  bx, word ptr cs:[bx + 0xca3]
0x0000000000000dc2:  80 FF FF          cmp  bh, 0xff
0x0000000000000dc5:  72 26             jb   0xded
0x0000000000000dc7:  3C 07             cmp  al, 7
0x0000000000000dc9:  74 1A             je   0xde5
0x0000000000000dcb:  80 FC 01          cmp  ah, 1
0x0000000000000dce:  72 1D             jb   0xded
0x0000000000000dd0:  80 C3 0E          add  bl, 0xe
0x0000000000000dd3:  80 FC 01          cmp  ah, 1
0x0000000000000dd6:  74 15             je   0xded
0x0000000000000dd8:  8A F8             mov  bh, al
0x0000000000000dda:  2A DF             sub  bl, bh
0x0000000000000ddc:  D0 EF             shr  bh, 1
0x0000000000000dde:  80 C3 04          add  bl, 4
0x0000000000000de1:  02 DF             add  bl, bh
0x0000000000000de3:  EB 08             jmp  0xded
0x0000000000000de5:  80 FC 01          cmp  ah, 1
0x0000000000000de8:  76 03             jbe  0xded
0x0000000000000dea:  80 C3 0D          add  bl, 0xd
0x0000000000000ded:  B0 26             mov  al, 0x26
0x0000000000000def:  F6 E3             mul  bl
0x0000000000000df1:  03 F0             add  si, ax
0x0000000000000df3:  EB 1B             jmp  0xe10
0x0000000000000df5:  90                nop  
0x0000000000000df6:  32 E4             xor  ah, ah
0x0000000000000df8:  8B D8             mov  bx, ax
0x0000000000000dfa:  E8 1A FF          call 0xd17
0x0000000000000dfd:  83 FE FF          cmp  si, -1
0x0000000000000e00:  74 0E             je   0xe10
0x0000000000000e02:  8A 44 0C          mov  al, byte ptr [si + 0xc]
0x0000000000000e05:  32 E4             xor  ah, ah
0x0000000000000e07:  BE 62 56          mov  si, 0x5662
0x0000000000000e0a:  B1 26             mov  cl, 0x26
0x0000000000000e0c:  F6 E1             mul  cl
0x0000000000000e0e:  03 F0             add  si, ax
0x0000000000000e10:  58                pop  ax
0x0000000000000e11:  5B                pop  bx
0x0000000000000e12:  59                pop  cx
0x0000000000000e13:  5A                pop  dx
0x0000000000000e14:  C3                ret  

db 8760 00C0 8758 00C0 875C 00C0 876E 00C0 876E 00C0 877E 00C0 FFFF FFFF FFFF FFFF FFFF FFFF A080 1010 101C 2030 0001 0000


0x0000000000000e45:  BA C4 03       mov  dx, 0x3c4
0x0000000000000e48:  B8 06 12       mov  ax, 0x1206
0x0000000000000e4b:  EF             out  dx, ax
0x0000000000000e4c:  EF             out  dx, ax
0x0000000000000e4d:  E8 D0 F8       call 0x720
0x0000000000000e50:  C3             ret  
0x0000000000000e51:  1E             push ds
0x0000000000000e52:  50             push ax
0x0000000000000e53:  B4 00          mov  ah, 0
0x0000000000000e55:  8C D8          mov  ax, ds
0x0000000000000e57:  8E C0          mov  es, ax
0x0000000000000e59:  87 F7          xchg di, si
0x0000000000000e5b:  B0 01          mov  al, 1
0x0000000000000e5d:  83 FF FF       cmp  di, -1
0x0000000000000e60:  74 02          je   0xe64
0x0000000000000e62:  B0 00          mov  al, 0
0x0000000000000e64:  3C 00          cmp  al, 0
0x0000000000000e66:  58             pop  ax
0x0000000000000e67:  1F             pop  ds
0x0000000000000e68:  C3             ret  
0x0000000000000e69:  57             push di
0x0000000000000e6a:  56             push si
0x0000000000000e6b:  51             push cx
0x0000000000000e6c:  53             push bx
0x0000000000000e6d:  8B FE          mov  di, si
0x0000000000000e6f:  8A 44 25       mov  al, byte ptr [si + 0x25]
0x0000000000000e72:  32 E4          xor  ah, ah
0x0000000000000e74:  B1 03          mov  cl, 3
0x0000000000000e76:  F6 E1          mul  cl
0x0000000000000e78:  BE 6C 58       mov  si, 0x586c
0x0000000000000e7b:  03 F0          add  si, ax
0x0000000000000e7d:  32 C0          xor  al, al
0x0000000000000e7f:  F6 44 01 01    test byte ptr [si + 1], 1
0x0000000000000e83:  75 02          jne  0xe87
0x0000000000000e85:  0C 01          or   al, 1
0x0000000000000e87:  8B F7          mov  si, di
0x0000000000000e89:  F6 44 09 01    test byte ptr [si + 9], 1
0x0000000000000e8d:  74 02          je   0xe91
0x0000000000000e8f:  0C 02          or   al, 2
0x0000000000000e91:  50             push ax
0x0000000000000e92:  BA C4 03       mov  dx, 0x3c4
0x0000000000000e95:  B0 04          mov  al, 4
0x0000000000000e97:  E8 B7 FC       call 0xb51


0x0000000000000e9a:  F6 C4 08          test   ah, 8
0x0000000000000e9d:  58                pop    ax
0x0000000000000e9e:  74 02             je     0xea2
0x0000000000000ea0:  0C 04             or     al, 4
0x0000000000000ea2:  80 7C 02 08       cmp    byte ptr [si + 2], 8
0x0000000000000ea6:  74 0D             je     0xeb5
0x0000000000000ea8:  26 80 7C 02 0E    cmp    byte ptr es:[si + 2], 0xe
0x0000000000000ead:  75 04             jne    0xeb3
0x0000000000000eaf:  0C 10             or     al, 0x10
0x0000000000000eb1:  EB 02             jmp    0xeb5
0x0000000000000eb3:  0C 30             or     al, 0x30
0x0000000000000eb5:  5B                pop    bx
0x0000000000000eb6:  59                pop    cx
0x0000000000000eb7:  5E                pop    si
0x0000000000000eb8:  5F                pop    di
0x0000000000000eb9:  C3                ret    
0x0000000000000eba:  52                push   dx
0x0000000000000ebb:  51                push   cx
0x0000000000000ebc:  53                push   bx
0x0000000000000ebd:  8A FC             mov    bh, ah
0x0000000000000ebf:  32 DB             xor    bl, bl
0x0000000000000ec1:  BA CE 03          mov    dx, 0x3ce
0x0000000000000ec4:  EC                in     al, dx
0x0000000000000ec5:  8A E8             mov    ch, al
0x0000000000000ec7:  B0 06             mov    al, 6
0x0000000000000ec9:  E8 85 FC          call   0xb51
0x0000000000000ecc:  8A C5             mov    al, ch
0x0000000000000ece:  EE                out    dx, al
0x0000000000000ecf:  F6 C4 01          test   ah, 1
0x0000000000000ed2:  75 03             jne    0xed7
0x0000000000000ed4:  80 CB 01          or     bl, 1
0x0000000000000ed7:  B2 CC             mov    dl, 0xcc
0x0000000000000ed9:  EC                in     al, dx
0x0000000000000eda:  A8 01             test   al, 1
0x0000000000000edc:  74 03             je     0xee1
0x0000000000000ede:  80 CB 02          or     bl, 2
0x0000000000000ee1:  B2 C4             mov    dl, 0xc4
0x0000000000000ee3:  EC                in     al, dx
0x0000000000000ee4:  8A E8             mov    ch, al
0x0000000000000ee6:  B0 04             mov    al, 4
0x0000000000000ee8:  E8 66 FC          call   0xb51
0x0000000000000eeb:  8A C5             mov    al, ch
0x0000000000000eed:  EE                out    dx, al
0x0000000000000eee:  F6 C4 08          test   ah, 8
0x0000000000000ef1:  74 03             je     0xef6
0x0000000000000ef3:  80 CB 04          or     bl, 4
0x0000000000000ef6:  8B C3             mov    ax, bx
0x0000000000000ef8:  5B                pop    bx
0x0000000000000ef9:  59                pop    cx
0x0000000000000efa:  5A                pop    dx
0x0000000000000efb:  C3                ret    
0x0000000000000efc:  E8 CC FD          call   0xccb
0x0000000000000eff:  74 03             je     0xf04
0x0000000000000f01:  E9 C8 00          jmp    0xfcc
0x0000000000000f04:  8B F0             mov    si, ax
0x0000000000000f06:  E8 C4 00          call   0xfcd
0x0000000000000f09:  8A D8             mov    bl, al
0x0000000000000f0b:  B0 17             mov    al, 0x17
0x0000000000000f0d:  E8 4A FC          call   0xb5a
0x0000000000000f10:  80 E4 FE          and    ah, 0xfe
0x0000000000000f13:  80 E3 01          and    bl, 1
0x0000000000000f16:  0A E3             or     ah, bl
0x0000000000000f18:  E8 4B FC          call   0xb66
0x0000000000000f1b:  8B C6             mov    ax, si
0x0000000000000f1d:  3C 12             cmp    al, 0x12
0x0000000000000f1f:  75 08             jne    0xf29
0x0000000000000f21:  E8 4E 1B          call   0x2a72
0x0000000000000f24:  74 03             je     0xf29
0x0000000000000f26:  EB 0E             jmp    0xf36
0x0000000000000f28:  90                nop    
0x0000000000000f29:  3C 13             cmp    al, 0x13
0x0000000000000f2b:  77 09             ja     0xf36
0x0000000000000f2d:  E8 AB 00          call   0xfdb
0x0000000000000f30:  57                push   di
0x0000000000000f31:  56                push   si
0x0000000000000f32:  F8                clc    
0x0000000000000f33:  EB 1E             jmp    0xf53
0x0000000000000f35:  90                nop    
0x0000000000000f36:  E8 A6 01          call   0x10df
0x0000000000000f39:  3C 12             cmp    al, 0x12
0x0000000000000f3b:  75 11             jne    0xf4e
0x0000000000000f3d:  E8 32 1B          call   0x2a72
0x0000000000000f40:  74 0C             je     0xf4e
0x0000000000000f42:  B3 5F             mov    bl, 0x5f
0x0000000000000f44:  32 FF             xor    bh, bh
0x0000000000000f46:  E8 CE FD          call   0xd17
0x0000000000000f49:  8B FE             mov    di, si
0x0000000000000f4b:  E8 FA FD          call   0xd48
0x0000000000000f4e:  57                push   di
0x0000000000000f4f:  56                push   si
0x0000000000000f50:  8B FE             mov    di, si
0x0000000000000f52:  F9                stc    
0x0000000000000f53:  BE F2 06          mov    si, 0x6f2
0x0000000000000f56:  E8 21 F8          call   0x77a
0x0000000000000f59:  5E                pop    si
0x0000000000000f5a:  5F                pop    di
0x0000000000000f5b:  8B D8             mov    bx, ax
0x0000000000000f5d:  B0 17             mov    al, 0x17
0x0000000000000f5f:  E8 F8 FB          call   0xb5a
0x0000000000000f62:  80 E4 FB          and    ah, 0xfb
0x0000000000000f65:  50                push   ax
0x0000000000000f66:  80 FB 13          cmp    bl, 0x13
0x0000000000000f69:  76 0C             jbe    0xf77
0x0000000000000f6b:  80 7D 07 08       cmp    byte ptr [di + 7], 8
0x0000000000000f6f:  76 06             jbe    0xf77
0x0000000000000f71:  58                pop    ax
0x0000000000000f72:  80 E4 FD          and    ah, 0xfd
0x0000000000000f75:  EB 01             jmp    0xf78
0x0000000000000f77:  58                pop    ax
0x0000000000000f78:  E8 EB FB          call   0xb66
0x0000000000000f7b:  B8 0F 00          mov    ax, 0xf
0x0000000000000f7e:  B2 CE             mov    dl, 0xce
0x0000000000000f80:  EF                out    dx, ax
0x0000000000000f81:  E8 4A FC          call   0xbce
0x0000000000000f84:  B8 1D 00          mov    ax, 0x1d
0x0000000000000f87:  EF                out    dx, ax
0x0000000000000f88:  B8 31 00          mov    ax, 0x31
0x0000000000000f8b:  B2 CE             mov    dl, 0xce
0x0000000000000f8d:  EF                out    dx, ax
0x0000000000000f8e:  B9 FF FF          mov    cx, 0xffff
0x0000000000000f91:  49                dec    cx
0x0000000000000f92:  83 F9 00          cmp    cx, 0
0x0000000000000f95:  74 08             je     0xf9f
0x0000000000000f97:  E8 B7 FB          call   0xb51
0x0000000000000f9a:  F6 C4 01          test   ah, 1
0x0000000000000f9d:  75 F2             jne    0xf91
0x0000000000000f9f:  E8 44 02          call   0x11e6
0x0000000000000fa2:  80 FB 6D          cmp    bl, 0x6d
0x0000000000000fa5:  74 03             je     0xfaa
0x0000000000000fa7:  EB 23             jmp    0xfcc
0x0000000000000fa9:  90                nop    
0x0000000000000faa:  B2 D4             mov    dl, 0xd4
0x0000000000000fac:  8A 44 03          mov    al, byte ptr [si + 3]
0x0000000000000faf:  A8 30             test   al, 0x30
0x0000000000000fb1:  74 19             je     0xfcc
0x0000000000000fb3:  B8 13 A0          mov    ax, 0xa013
0x0000000000000fb6:  EF                out    dx, ax
0x0000000000000fb7:  B8 01 4F          mov    ax, 0x4f01
0x0000000000000fba:  EF                out    dx, ax
0x0000000000000fbb:  B8 02 50          mov    ax, 0x5002
0x0000000000000fbe:  EF                out    dx, ax
0x0000000000000fbf:  B8 17 E7          mov    ax, 0xe717
0x0000000000000fc2:  EF                out    dx, ax
0x0000000000000fc3:  B0 11             mov    al, 0x11
0x0000000000000fc5:  E8 89 FB          call   0xb51
0x0000000000000fc8:  80 CC 80          or     ah, 0x80
0x0000000000000fcb:  EF                out    dx, ax
0x0000000000000fcc:  C3                ret    
0x0000000000000fcd:  57                push   di
0x0000000000000fce:  BF E7 06          mov    di, 0x6e7
0x0000000000000fd1:  2E 8A 65 08       mov    ah, byte ptr cs:[di + 8]
0x0000000000000fd5:  2E 8A 45 0A       mov    al, byte ptr cs:[di + 0xa]
0x0000000000000fd9:  5F                pop    di
0x0000000000000fda:  C3                ret    
0x0000000000000fdb:  57                push   di
0x0000000000000fdc:  50                push   ax
0x0000000000000fdd:  BF E7 06          mov    di, 0x6e7
0x0000000000000fe0:  2E 8A 65 09       mov    ah, byte ptr cs:[di + 9]
0x0000000000000fe4:  BA C4 03          mov    dx, 0x3c4
0x0000000000000fe7:  B0 1F             mov    al, 0x1f
0x0000000000000fe9:  EF                out    dx, ax
0x0000000000000fea:  58                pop    ax
0x0000000000000feb:  5F                pop    di
0x0000000000000fec:  C3                ret    

db 0003 0405 0607 0910 1215 1611 1C64 8855 9DF2 1F40 E0DF DFF3 8300 6386 569B 063E 40E8 DFE7 FF8B 0063 875A 8214 3E40 F7DF DF15 8100 5F82 549F 0B3E 40EA DFE7 048C 0064 8855 9DF2 1F40 E0DF DFF3 8300 7F92 6B1B 71F0 6058 5758 728C 007D 806D 1C98 F060 7C57 5F91 8200 8182 6A12 6DF0 6058 5757 6F8B 0083 876E 1681 F060 6757 5782 8200 0000 0000 0000 0000 0000 0000 00A3 8685 9624 FD60 02FF 0024 8800 A184 8596 24FD 6002 FF00 2488 009F 8284 901F F560 00FF FF1E 8F00 999C 841A 961F 4080 7F80 9684 0000 0000 0000 0000 0000 0000 0000 639A 531E 15B2 6004 FF00 1208 00C4 04CE 05CE 06D4 1300 0E40 0501 0E40 0502 0E00 0508


0x00000000000010df:  53                push  bx
0x00000000000010e0:  51                push  cx
0x00000000000010e1:  52                push  dx
0x00000000000010e2:  50                push  ax
0x00000000000010e3:  3C 12             cmp   al, 0x12
0x00000000000010e5:  75 02             jne   0x10e9
0x00000000000010e7:  B0 5F             mov   al, 0x5f
0x00000000000010e9:  8A D8             mov   bl, al
0x00000000000010eb:  32 FF             xor   bh, bh
0x00000000000010ed:  E8 27 FC          call  0xd17
0x00000000000010f0:  8B FE             mov   di, si
0x00000000000010f2:  E8 53 FC          call  0xd48
0x00000000000010f5:  58                pop   ax
0x00000000000010f6:  50                push  ax
0x00000000000010f7:  56                push  si
0x00000000000010f8:  57                push  di
0x00000000000010f9:  06                push  es
0x00000000000010fa:  8A 5D 07          mov   bl, byte ptr [di + 7]
0x00000000000010fd:  50                push  ax
0x00000000000010fe:  B6 03             mov   dh, 3
0x0000000000001100:  8A E8             mov   ch, al
0x0000000000001102:  3C 12             cmp   al, 0x12
0x0000000000001104:  74 57             je    0x115d
0x0000000000001106:  80 FB 04          cmp   bl, 4
0x0000000000001109:  76 52             jbe   0x115d
0x000000000000110b:  57                push  di
0x000000000000110c:  56                push  si
0x000000000000110d:  BE CA 10          mov   si, 0x10ca
0x0000000000001110:  BF D3 10          mov   di, 0x10d3
0x0000000000001113:  B9 02 00          mov   cx, 2
0x0000000000001116:  80 FB 18          cmp   bl, 0x18
0x0000000000001119:  74 07             je    0x1122
0x000000000000111b:  49                dec   cx
0x000000000000111c:  80 FB 08          cmp   bl, 8
0x000000000000111f:  77 01             ja    0x1122
0x0000000000001121:  49                dec   cx
0x0000000000001122:  B0 04             mov   al, 4
0x0000000000001124:  F6 E1             mul   cl
0x0000000000001126:  03 F8             add   di, ax
0x0000000000001128:  B9 03 00          mov   cx, 3
0x000000000000112b:  2E AC             lodsb al, byte ptr cs:[si]
0x000000000000112d:  8A D0             mov   dl, al
0x000000000000112f:  2E 8A 25          mov   ah, byte ptr cs:[di]
0x0000000000001132:  47                inc   di
0x0000000000001133:  2E AC             lodsb al, byte ptr cs:[si]
0x0000000000001135:  EF                out   dx, ax
0x0000000000001136:  E2 F3             loop  0x112b
0x0000000000001138:  B2 D4             mov   dl, 0xd4
0x000000000000113a:  B0 13             mov   al, 0x13
0x000000000000113c:  6A 00             push  0
0x000000000000113e:  07                pop   es
0x000000000000113f:  26 8A 2E 49 04    mov   ch, byte ptr es:[0x449]
0x0000000000001144:  B4 A0             mov   ah, 0xa0
0x0000000000001146:  80 FD 76          cmp   ch, 0x76
0x0000000000001149:  74 0F             je    0x115a
0x000000000000114b:  B4 C8             mov   ah, 0xc8
0x000000000000114d:  80 FD 72          cmp   ch, 0x72
0x0000000000001150:  74 08             je    0x115a
0x0000000000001152:  2E 8A 0D          mov   cl, byte ptr cs:[di]
0x0000000000001155:  E8 F9 F9          call  0xb51
0x0000000000001158:  D2 E4             shl   ah, cl
0x000000000000115a:  EF                out   dx, ax
0x000000000000115b:  5E                pop   si
0x000000000000115c:  5F                pop   di
0x000000000000115d:  80 3C FF          cmp   byte ptr [si], 0xff
0x0000000000001160:  74 03             je    0x1165
0x0000000000001162:  E8 47 00          call  0x11ac
0x0000000000001165:  B2 C2             mov   dl, 0xc2
0x0000000000001167:  8A 44 01          mov   al, byte ptr [si + 1]
0x000000000000116a:  EE                out   dx, al
0x000000000000116b:  58                pop   ax
0x000000000000116c:  E8 28 F7          call  0x897
0x000000000000116f:  74 1A             je    0x118b
0x0000000000001171:  80 FB 04          cmp   bl, 4
0x0000000000001174:  76 15             jbe   0x118b
0x0000000000001176:  B2 DA             mov   dl, 0xda
0x0000000000001178:  EC                in    al, dx
0x0000000000001179:  B9 0A 00          mov   cx, 0xa
0x000000000000117c:  B0 06             mov   al, 6
0x000000000000117e:  B2 C0             mov   dl, 0xc0
0x0000000000001180:  EE                out   dx, al
0x0000000000001181:  EE                out   dx, al
0x0000000000001182:  40                inc   ax
0x0000000000001183:  E2 FB             loop  0x1180
0x0000000000001185:  B0 10             mov   al, 0x10
0x0000000000001187:  EE                out   dx, al
0x0000000000001188:  B0 41             mov   al, 0x41
0x000000000000118a:  EE                out   dx, al
0x000000000000118b:  BA C4 03          mov   dx, 0x3c4
0x000000000000118e:  B0 1F             mov   al, 0x1f
0x0000000000001190:  EE                out   dx, al
0x0000000000001191:  42                inc   dx
0x0000000000001192:  EC                in    al, dx
0x0000000000001193:  24 BF             and   al, 0xbf
0x0000000000001195:  3C 1C             cmp   al, 0x1c
0x0000000000001197:  75 0A             jne   0x11a3
0x0000000000001199:  8A 64 02          mov   ah, byte ptr [si + 2]
0x000000000000119c:  80 E4 80          and   ah, 0x80
0x000000000000119f:  74 02             je    0x11a3
0x00000000000011a1:  0C 40             or    al, 0x40
0x00000000000011a3:  EE                out   dx, al
0x00000000000011a4:  07                pop   es
0x00000000000011a5:  5F                pop   di
0x00000000000011a6:  5E                pop   si
0x00000000000011a7:  58                pop   ax
0x00000000000011a8:  5A                pop   dx
0x00000000000011a9:  59                pop   cx
0x00000000000011aa:  5B                pop   bx
0x00000000000011ab:  C3                ret   
0x00000000000011ac:  51                push  cx
0x00000000000011ad:  57                push  di
0x00000000000011ae:  56                push  si
0x00000000000011af:  B2 D4             mov   dl, 0xd4
0x00000000000011b1:  8A 04             mov   al, byte ptr [si]
0x00000000000011b3:  32 E4             xor   ah, ah
0x00000000000011b5:  BE ED 0F          mov   si, 0xfed
0x00000000000011b8:  BF FA 0F          mov   di, 0xffa
0x00000000000011bb:  B9 0D 00          mov   cx, 0xd
0x00000000000011be:  F6 E1             mul   cl
0x00000000000011c0:  03 F8             add   di, ax
0x00000000000011c2:  B0 11             mov   al, 0x11
0x00000000000011c4:  E8 8A F9          call  0xb51
0x00000000000011c7:  80 E4 7F          and   ah, 0x7f
0x00000000000011ca:  EF                out   dx, ax
0x00000000000011cb:  2E 8A 25          mov   ah, byte ptr cs:[di]
0x00000000000011ce:  47                inc   di
0x00000000000011cf:  2E AC             lodsb al, byte ptr cs:[si]
0x00000000000011d1:  EF                out   dx, ax
0x00000000000011d2:  E2 F7             loop  0x11cb
0x00000000000011d4:  5E                pop   si
0x00000000000011d5:  5F                pop   di
0x00000000000011d6:  59                pop   cx
0x00000000000011d7:  C3                ret   
0x00000000000011d8:  BA C4 03          mov   dx, 0x3c4
0x00000000000011db:  B0 14             mov   al, 0x14
0x00000000000011dd:  EE                out   dx, al
0x00000000000011de:  42                inc   dx
0x00000000000011df:  EC                in    al, dx
0x00000000000011e0:  24 F8             and   al, 0xf8
0x00000000000011e2:  C0 E8 03          shr   al, 3
0x00000000000011e5:  C3                ret   
0x00000000000011e6:  50                push  ax
0x00000000000011e7:  51                push  cx
0x00000000000011e8:  52                push  dx
0x00000000000011e9:  BA C4 03          mov   dx, 0x3c4
0x00000000000011ec:  B8 10 00          mov   ax, 0x10
0x00000000000011ef:  B9 04 00          mov   cx, 4
0x00000000000011f2:  EF                out   dx, ax
0x00000000000011f3:  40                inc   ax
0x00000000000011f4:  E2 FC             loop  0x11f2
0x00000000000011f6:  B1 02             mov   cl, 2
0x00000000000011f8:  B2 CE             mov   dl, 0xce
0x00000000000011fa:  B0 09             mov   al, 9
0x00000000000011fc:  EF                out   dx, ax
0x00000000000011fd:  40                inc   ax
0x00000000000011fe:  E2 FC             loop  0x11fc
0x0000000000001200:  5A                pop   dx
0x0000000000001201:  59                pop   cx
0x0000000000001202:  58                pop   ax
0x0000000000001203:  C3                ret   
0x0000000000001204:  C3                ret   
0x0000000000001205:  53                push  bx
0x0000000000001206:  51                push  cx
0x0000000000001207:  52                push  dx
0x0000000000001208:  8A C8             mov   cl, al
0x000000000000120a:  80 E1 7F          and   cl, 0x7f
0x000000000000120d:  80 F9 13          cmp   cl, 0x13
0x0000000000001210:  76 14             jbe   0x1226
0x0000000000001212:  B4 12             mov   ah, 0x12
0x0000000000001214:  8A C1             mov   al, cl
0x0000000000001216:  53                push  bx
0x0000000000001217:  B3 A0             mov   bl, 0xa0
0x0000000000001219:  1E                push  ds
0x000000000000121a:  9C                pushf 
0x000000000000121b:  0E                push  cs
0x000000000000121c:  E8 E2 14          call  0x2701
0x000000000000121f:  1F                pop   ds
0x0000000000001220:  5B                pop   bx
0x0000000000001221:  F6 C4 01          test  ah, 1
0x0000000000001224:  74 07             je    0x122d
0x0000000000001226:  B0 00             mov   al, 0
0x0000000000001228:  83 FF FF          cmp   di, -1
0x000000000000122b:  75 02             jne   0x122f
0x000000000000122d:  0C FF             or    al, 0xff
0x000000000000122f:  B4 00             mov   ah, 0
0x0000000000001231:  0A C0             or    al, al
0x0000000000001233:  5A                pop   dx
0x0000000000001234:  59                pop   cx
0x0000000000001235:  5B                pop   bx
0x0000000000001236:  C3                ret   
0x0000000000001237:  52                push  dx
0x0000000000001238:  51                push  cx
0x0000000000001239:  8A EC             mov   ch, ah
0x000000000000123b:  B0 15             mov   al, 0x15
0x000000000000123d:  E8 1A F9          call  0xb5a
0x0000000000001240:  80 E4 0F          and   ah, 0xf
0x0000000000001243:  8A CC             mov   cl, ah
0x0000000000001245:  B0 04             mov   al, 4
0x0000000000001247:  D2 E0             shl   al, cl
0x0000000000001249:  8A E5             mov   ah, ch
0x000000000000124b:  59                pop   cx
0x000000000000124c:  5A                pop   dx
0x000000000000124d:  C3                ret   



db  5F01 0180 02E0 0108 0810 041E 007C 1366 1001 8002 E001 0F08 1006 1A00 9913 6411 0180 02E0 0110 0810 061A 00B6 1371 1201 8002 E001 1808 1006 1A00 D313 7600 0080 02E0 0118 0810 061A 00DB 136A 0201 2003 5802 0408 1003 1E05 F813 5C03 0120 0358 0208 0810 041E 051C 1467 1301 2003 5802 0F08 1006 1A05 4014 6514 0120 0358 0210 0810 061A 055D 1472 1501 2003 5802 1808 1006 1A05 7A14 5D04 0100 0400 0304 0810 031E 0689 1460 0501 0004 0003 0808 1004 1E06 A614 6816 0100 0400 030F 0810 061A 06C3 1474 1701 0004 0003 1008 1006 1A06 E014 6C06 0100 0500 0404 0810 031E 07FD 146D 0701 0005 0004 0808 1004 1E07 0515 5E00 0180 0290 0108 0810 041E 0814 1514 0000 2004 9001 0408 1000 0E02 1C15 540A 0120 045E 0104 0808 000E 0324 1555 0901 2004 5E01 0408 0E00 0E04 2C15 FFFF 02EF 1330 513A 0001 EB13 207E 3300 00EB 1310 7E33 00FF E393 007E 3300 AA02 EF23 3054 1E11 01EF 2320 652E 1100 EF23 1065 2E11 FFEF A300 5832 11AA 02EF 2330 541E 0101 EF23 2065 2E01 00EF 2310 652E 01FF EFA3 0058 3201 AAFF EF23 003A 1602 AA02 EF42 3051 3A03 01EB 4220 7E32 0304 EB42 107E 3203 03EF 4200 5833 03AA 08AF 1341 421E 0407 2F93 3153 3004 062F 9321 653A 0405 2F13 1151 3A04 FFEF 1301 7E33 04AA 08AF 1341 421E 0507 2F93 3153 3005 062F 9321 653A 0505 2F13 115F 2305 FFEF 1301 7E33 05AA 072F 2231 2A0C 1206 2F22 212A 0C12 052F 2311 5F22 12FF EF23 017E 3212 AA07 2F22 312A 0C06 062F 2221 2A0C 0605 2F23 115F 2206 FFEF 2301 7E32 06AA 052F 4211 5F23 07FF EF42 017E 3307 AA0C 2F13 322C 1008 0BEF 1322 6E2A 080A EF13 123B 1A08 FF2F 1302 5536 15AA 0C2F 2332 2C10 090B EF23 226E 2A09 0AEF 2312 3B1A 09FF 2F23 0255 3616 AA0C 2F42 322C 1013 0BEF 4222 6E2A 130A EF42 123B 1A13 FF2F 4302 5536 17AA 0C2F 4232 2C10 0A0B EF42 226E 2A0A 0AEF 4212 3B1A 0AFF 2F43 0252 1B18 AAFF 2F23 036E 2A0B AA0F 2F42 1353 160C FF2F 4303 6E2A 14AA FFE3 1300 7E33 0DAA FF6F 1300 5A3E 0EAA FFAF 1300 5A3E 0FAA FFAF 1300 5A3E 10AA 0120 2000 0022 0001 0103 2000 0000 22E1 0101 0520 0000 0032 E501 0109 2020 0000 22E5 0101 0000 0000 0022 0001 0101 2020 0000 2200 0101 0320 0000 0022 E101 0109 2020 0000 22E5 0101 0000 004A 0022 0001 0101 2020 4A00 2200 0101 0720 2000 0032 E10A 0A00 0000 6001 2200 0101 0720 2000 0022 4A08 0801 2020 0000 2200 0101 0000 0000 0000 0001 0100 0000 0000 0000 0101 0000 0000 0000 0001 0103 2000 0000 22F0 0101 0320 0000 0022 F001 0107 2020 0000 32F0 0A0A 0120 2060 0122 0008 0800 0000 4A01 2200 0101 0120 204A 0122 0001 0107 2020 4A01 32F0 0A0A 0720 204A 0132 E10A 0A00 BAC4 03EC 8AE8 8A46 10F6 0687 0408 7403 E9CF 030A C075 2FC6 4610 1C33 DBD0 E973 0383 C365 D0E9 7303 83C3 3AD0 E973 0481 C30D 030B DB74 0683 C320 83C3 3FC1 EB06 895E 0EE9 9C03 8B7E 0EFE 4E10 7403 E996 0183 C720


0x000000000000166a:  50                   push      ax
0x000000000000166b:  51                   push      cx
0x000000000000166c:  57                   push      di
0x000000000000166d:  8B 7E 0E             mov       di, word ptr [bp + 0xe]
0x0000000000001670:  B9 10 00             mov       cx, 0x10
0x0000000000001673:  33 C0                xor       ax, ax
0x0000000000001675:  F3 AB                rep stosw word ptr es:[di], ax
0x0000000000001677:  5F                   pop       di
0x0000000000001678:  59                   pop       cx
0x0000000000001679:  58                   pop       ax
0x000000000000167a:  F6 46 0C 01          test      byte ptr [bp + 0xc], 1
0x000000000000167e:  75 03                jne       0x1683
0x0000000000001680:  E9 C0 00             jmp       0x1743
0x0000000000001683:  8B F7                mov       si, di
0x0000000000001685:  26 89 3F             mov       word ptr es:[bx], di
0x0000000000001688:  26 C7 47 10 20 00    mov       word ptr es:[bx + 0x10], 0x20
0x000000000000168e:  B2 CA                mov       dl, 0xca
0x0000000000001690:  EC                   in        al, dx
0x0000000000001691:  AA                   stosb     byte ptr es:[di], al
0x0000000000001692:  8A C5                mov       al, ch
0x0000000000001694:  AA                   stosb     byte ptr es:[di], al
0x0000000000001695:  E8 36 F5             call      0xbce
0x0000000000001698:  52                   push      dx
0x0000000000001699:  EC                   in        al, dx
0x000000000000169a:  AA                   stosb     byte ptr es:[di], al
0x000000000000169b:  B2 CE                mov       dl, 0xce
0x000000000000169d:  EC                   in        al, dx
0x000000000000169e:  AA                   stosb     byte ptr es:[di], al
0x000000000000169f:  B2 C4                mov       dl, 0xc4
0x00000000000016a1:  B3 01                mov       bl, 1
0x00000000000016a3:  B9 04 00             mov       cx, 4
0x00000000000016a6:  E8 9C 03             call      0x1a45
0x00000000000016a9:  B0 02                mov       al, 2
0x00000000000016ab:  EE                   out       dx, al
0x00000000000016ac:  B2 CC                mov       dl, 0xcc
0x00000000000016ae:  EC                   in        al, dx
0x00000000000016af:  AA                   stosb     byte ptr es:[di], al
0x00000000000016b0:  5A                   pop       dx
0x00000000000016b1:  32 DB                xor       bl, bl
0x00000000000016b3:  B9 19 00             mov       cx, 0x19
0x00000000000016b6:  E8 8C 03             call      0x1a45
0x00000000000016b9:  B9 14 00             mov       cx, 0x14
0x00000000000016bc:  32 E4                xor       ah, ah
0x00000000000016be:  E8 91 03             call      0x1a52
0x00000000000016c1:  AA                   stosb     byte ptr es:[di], al
0x00000000000016c2:  E2 FA                loop      0x16be
0x00000000000016c4:  B2 CE                mov       dl, 0xce
0x00000000000016c6:  32 DB                xor       bl, bl
0x00000000000016c8:  B9 09 00             mov       cx, 9
0x00000000000016cb:  E8 77 03             call      0x1a45
0x00000000000016ce:  B4 14                mov       ah, 0x14
0x00000000000016d0:  E8 7F 03             call      0x1a52
0x00000000000016d3:  AA                   stosb     byte ptr es:[di], al
0x00000000000016d4:  E8 5C 36             call      0x4d33
0x00000000000016d7:  E8 F1 F5             call      0xccb
0x00000000000016da:  75 3A                jne       0x1716
0x00000000000016dc:  BA C4 03             mov       dx, 0x3c4
0x00000000000016df:  B3 06                mov       bl, 6
0x00000000000016e1:  B9 0E 00             mov       cx, 0xe
0x00000000000016e4:  E8 5E 03             call      0x1a45
0x00000000000016e7:  B3 16                mov       bl, 0x16
0x00000000000016e9:  B1 01                mov       cl, 1
0x00000000000016eb:  E8 57 03             call      0x1a45
0x00000000000016ee:  B3 17                mov       bl, 0x17
0x00000000000016f0:  B1 09                mov       cl, 9
0x00000000000016f2:  E8 50 03             call      0x1a45
0x00000000000016f5:  B2 CE                mov       dl, 0xce
0x00000000000016f7:  B3 09                mov       bl, 9
0x00000000000016f9:  B1 03                mov       cl, 3
0x00000000000016fb:  E8 47 03             call      0x1a45
0x00000000000016fe:  B3 10                mov       bl, 0x10
0x0000000000001700:  B1 02                mov       cl, 2
0x0000000000001702:  E8 40 03             call      0x1a45
0x0000000000001705:  E8 C6 F4             call      0xbce
0x0000000000001708:  B3 19                mov       bl, 0x19
0x000000000000170a:  B1 03                mov       cl, 3
0x000000000000170c:  E8 36 03             call      0x1a45
0x000000000000170f:  B2 C6                mov       dl, 0xc6
0x0000000000001711:  E8 8E F1             call      0x8a2
0x0000000000001714:  EC                   in        al, dx
0x0000000000001715:  AA                   stosb     byte ptr es:[di], al
0x0000000000001716:  BA CE 03             mov       dx, 0x3ce
0x0000000000001719:  B0 04                mov       al, 4
0x000000000000171b:  E8 33 F4             call      0xb51
0x000000000000171e:  50                   push      ax
0x000000000000171f:  52                   push      dx
0x0000000000001720:  80 E4 FC             and       ah, 0xfc
0x0000000000001723:  EF                   out       dx, ax
0x0000000000001724:  8B DA                mov       bx, dx
0x0000000000001726:  43                   inc       bx
0x0000000000001727:  E8 A4 F4             call      0xbce
0x000000000000172a:  B0 22                mov       al, 0x22
0x000000000000172c:  EE                   out       dx, al
0x000000000000172d:  42                   inc       dx
0x000000000000172e:  B9 04 00             mov       cx, 4
0x0000000000001731:  32 C0                xor       al, al
0x0000000000001733:  52                   push      dx
0x0000000000001734:  8B D3                mov       dx, bx
0x0000000000001736:  EE                   out       dx, al
0x0000000000001737:  5A                   pop       dx
0x0000000000001738:  50                   push      ax
0x0000000000001739:  EC                   in        al, dx
0x000000000000173a:  AA                   stosb     byte ptr es:[di], al
0x000000000000173b:  58                   pop       ax
0x000000000000173c:  FE C0                inc       al
0x000000000000173e:  E2 F3                loop      0x1733
0x0000000000001740:  5A                   pop       dx
0x0000000000001741:  58                   pop       ax
0x0000000000001742:  EF                   out       dx, ax
0x0000000000001743:  F6 46 0C 02          test      byte ptr [bp + 0xc], 2
0x0000000000001747:  74 14                je        0x175d
0x0000000000001749:  53                   push      bx
0x000000000000174a:  8B 5E 0E             mov       bx, word ptr [bp + 0xe]
0x000000000000174d:  57                   push      di
0x000000000000174e:  2B FB                sub       di, bx
0x0000000000001750:  26 89 7F 12          mov       word ptr es:[bx + 0x12], di
0x0000000000001754:  5F                   pop       di
0x0000000000001755:  26 89 7F 02          mov       word ptr es:[bx + 2], di
0x0000000000001759:  5B                   pop       bx
0x000000000000175a:  E8 A5 33             call      0x4b02
0x000000000000175d:  F6 46 0C 04          test      byte ptr [bp + 0xc], 4
0x0000000000001761:  74 67                je        0x17ca
0x0000000000001763:  53                   push      bx
0x0000000000001764:  8B 5E 0E             mov       bx, word ptr [bp + 0xe]
0x0000000000001767:  57                   push      di
0x0000000000001768:  2B FB                sub       di, bx
0x000000000000176a:  26 89 7F 14          mov       word ptr es:[bx + 0x14], di
0x000000000000176e:  5F                   pop       di
0x000000000000176f:  26 89 7F 04          mov       word ptr es:[bx + 4], di
0x0000000000001773:  5B                   pop       bx
0x0000000000001774:  B2 C6                mov       dl, 0xc6
0x0000000000001776:  EC                   in        al, dx
0x0000000000001777:  AA                   stosb     byte ptr es:[di], al
0x0000000000001778:  42                   inc       dx
0x0000000000001779:  EC                   in        al, dx
0x000000000000177a:  AA                   stosb     byte ptr es:[di], al
0x000000000000177b:  8A E8                mov       ch, al
0x000000000000177d:  42                   inc       dx
0x000000000000177e:  EC                   in        al, dx
0x000000000000177f:  8A C8                mov       cl, al
0x0000000000001781:  0A ED                or        ch, ch
0x0000000000001783:  74 01                je        0x1786
0x0000000000001785:  48                   dec       ax
0x0000000000001786:  AA                   stosb     byte ptr es:[di], al
0x0000000000001787:  26 C6 05 03          mov       byte ptr es:[di], 3
0x000000000000178b:  26 FE 0D             dec       byte ptr es:[di]
0x000000000000178e:  74 11                je        0x17a1
0x0000000000001790:  42                   inc       dx
0x0000000000001791:  0A ED                or        ch, ch
0x0000000000001793:  74 03                je        0x1798
0x0000000000001795:  EC                   in        al, dx
0x0000000000001796:  EB 01                jmp       0x1799
0x0000000000001798:  EE                   out       dx, al
0x0000000000001799:  4A                   dec       dx
0x000000000000179a:  EC                   in        al, dx
0x000000000000179b:  3A C1                cmp       al, cl
0x000000000000179d:  75 02                jne       0x17a1
0x000000000000179f:  EB EA                jmp       0x178b
0x00000000000017a1:  47                   inc       di
0x00000000000017a2:  32 C0                xor       al, al
0x00000000000017a4:  B9 00 03             mov       cx, 0x300
0x00000000000017a7:  E8 27 00             call      0x17d1
0x00000000000017aa:  E8 30 00             call      0x17dd
0x00000000000017ad:  32 C0                xor       al, al
0x00000000000017af:  B9 03 00             mov       cx, 3
0x00000000000017b2:  E8 1C 00             call      0x17d1
0x00000000000017b5:  B8 0F 00             mov       ax, 0xf
0x00000000000017b8:  B9 03 00             mov       cx, 3
0x00000000000017bb:  E8 13 00             call      0x17d1
0x00000000000017be:  B8 02 00             mov       ax, 2
0x00000000000017c1:  B9 03 00             mov       cx, 3
0x00000000000017c4:  E8 0A 00             call      0x17d1
0x00000000000017c7:  E8 25 00             call      0x17ef
0x00000000000017ca:  C6 46 10 1C          mov       byte ptr [bp + 0x10], 0x1c
0x00000000000017ce:  E9 27 02             jmp       0x19f8
0x00000000000017d1:  B2 C7                mov       dl, 0xc7
0x00000000000017d3:  EE                   out       dx, al
0x00000000000017d4:  EB 00                jmp       0x17d6
0x00000000000017d6:  B2 C9                mov       dl, 0xc9
0x00000000000017d8:  EC                   in        al, dx
0x00000000000017d9:  AA                   stosb     byte ptr es:[di], al
0x00000000000017da:  E2 FC                loop      0x17d8
0x00000000000017dc:  C3                   ret       
0x00000000000017dd:  B2 C4                mov       dl, 0xc4
0x00000000000017df:  EC                   in        al, dx
0x00000000000017e0:  8A D8                mov       bl, al
0x00000000000017e2:  B0 12                mov       al, 0x12
0x00000000000017e4:  EE                   out       dx, al
0x00000000000017e5:  42                   inc       dx
0x00000000000017e6:  EC                   in        al, dx
0x00000000000017e7:  8A E0                mov       ah, al
0x00000000000017e9:  0C 02                or        al, 2
0x00000000000017eb:  50                   push      ax
0x00000000000017ec:  58                   pop       ax
0x00000000000017ed:  EE                   out       dx, al
0x00000000000017ee:  C3                   ret       
0x00000000000017ef:  B2 C4                mov       dl, 0xc4
0x00000000000017f1:  B0 12                mov       al, 0x12
0x00000000000017f3:  EE                   out       dx, al
0x00000000000017f4:  42                   inc       dx
0x00000000000017f5:  8A C4                mov       al, ah
0x00000000000017f7:  EE                   out       dx, al
0x00000000000017f8:  8A C3                mov       al, bl
0x00000000000017fa:  4A                   dec       dx
0x00000000000017fb:  EE                   out       dx, al
0x00000000000017fc:  C3                   ret       
0x00000000000017fd:  FE 4E 10             dec       byte ptr [bp + 0x10]
0x0000000000001800:  75 CC                jne       0x17ce
0x0000000000001802:  8B F7                mov       si, di
0x0000000000001804:  06                   push      es
0x0000000000001805:  1F                   pop       ds
0x0000000000001806:  F6 46 0C 01          test      byte ptr [bp + 0xc], 1
0x000000000000180a:  75 03                jne       0x180f
0x000000000000180c:  E9 5A 01             jmp       0x1969
0x000000000000180f:  8B 7E 0E             mov       di, word ptr [bp + 0xe]
0x0000000000001812:  8B 75 10             mov       si, word ptr [di + 0x10]
0x0000000000001815:  03 F7                add       si, di
0x0000000000001817:  53                   push      bx
0x0000000000001818:  56                   push      si
0x0000000000001819:  83 C6 04             add       si, 4
0x000000000000181c:  06                   push      es
0x000000000000181d:  1E                   push      ds
0x000000000000181e:  8C D8                mov       ax, ds
0x0000000000001820:  8E C0                mov       es, ax
0x0000000000001822:  33 C0                xor       ax, ax
0x0000000000001824:  8E D8                mov       ds, ax
0x0000000000001826:  A0 89 04             mov       al, byte ptr [0x489]
0x0000000000001829:  80 26 89 04 F7       and       byte ptr [0x489], 0xf7
0x000000000000182e:  24 08                and       al, 8
0x0000000000001830:  50                   push      ax
0x0000000000001831:  83 EE 05             sub       si, 5
0x0000000000001834:  1E                   push      ds
0x0000000000001835:  06                   push      es
0x0000000000001836:  8C C0                mov       ax, es
0x0000000000001838:  8E D8                mov       ds, ax
0x000000000000183a:  F9                   stc       
0x000000000000183b:  E8 93 35             call      0x4dd1
0x000000000000183e:  83 C6 40             add       si, 0x40
0x0000000000001841:  07                   pop       es
0x0000000000001842:  1F                   pop       ds
0x0000000000001843:  26 8A 3C             mov       bh, byte ptr es:[si]
0x0000000000001846:  46                   inc       si
0x0000000000001847:  B3 14                mov       bl, 0x14
0x0000000000001849:  E8 DD 24             call      0x3d29
0x000000000000184c:  58                   pop       ax
0x000000000000184d:  08 06 89 04          or        byte ptr [0x489], al
0x0000000000001851:  1F                   pop       ds
0x0000000000001852:  07                   pop       es
0x0000000000001853:  E8 78 F3             call      0xbce
0x0000000000001856:  80 C2 06             add       dl, 6
0x0000000000001859:  52                   push      dx
0x000000000000185a:  E8 6E F4             call      0xccb
0x000000000000185d:  74 02                je        0x1861
0x000000000000185f:  EB 3D                jmp       0x189e
0x0000000000001861:  BA C4 03             mov       dx, 0x3c4
0x0000000000001864:  B3 06                mov       bl, 6
0x0000000000001866:  B9 0E 00             mov       cx, 0xe
0x0000000000001869:  E8 CE 01             call      0x1a3a
0x000000000000186c:  B3 16                mov       bl, 0x16
0x000000000000186e:  B1 01                mov       cl, 1
0x0000000000001870:  E8 C7 01             call      0x1a3a
0x0000000000001873:  B3 17                mov       bl, 0x17
0x0000000000001875:  B1 09                mov       cl, 9
0x0000000000001877:  E8 C0 01             call      0x1a3a
0x000000000000187a:  B2 CE                mov       dl, 0xce
0x000000000000187c:  B3 09                mov       bl, 9
0x000000000000187e:  B1 03                mov       cl, 3
0x0000000000001880:  E8 B7 01             call      0x1a3a
0x0000000000001883:  B3 10                mov       bl, 0x10
0x0000000000001885:  B1 02                mov       cl, 2
0x0000000000001887:  E8 B0 01             call      0x1a3a
0x000000000000188a:  E8 41 F3             call      0xbce
0x000000000000188d:  B3 19                mov       bl, 0x19
0x000000000000188f:  B1 03                mov       cl, 3
0x0000000000001891:  E8 A6 01             call      0x1a3a
0x0000000000001894:  B2 C6                mov       dl, 0xc6
0x0000000000001896:  E8 09 F0             call      0x8a2
0x0000000000001899:  AC                   lodsb     al, byte ptr [si]
0x000000000000189a:  EE                   out       dx, al
0x000000000000189b:  B0 FF                mov       al, 0xff
0x000000000000189d:  EE                   out       dx, al
0x000000000000189e:  B2 C4                mov       dl, 0xc4
0x00000000000018a0:  B0 02                mov       al, 2
0x00000000000018a2:  E8 AC F2             call      0xb51
0x00000000000018a5:  50                   push      ax
0x00000000000018a6:  B4 0F                mov       ah, 0xf
0x00000000000018a8:  EF                   out       dx, ax
0x00000000000018a9:  B0 04                mov       al, 4
0x00000000000018ab:  E8 A3 F2             call      0xb51
0x00000000000018ae:  50                   push      ax
0x00000000000018af:  B4 07                mov       ah, 7
0x00000000000018b1:  EF                   out       dx, ax
0x00000000000018b2:  B2 CE                mov       dl, 0xce
0x00000000000018b4:  B0 04                mov       al, 4
0x00000000000018b6:  E8 98 F2             call      0xb51
0x00000000000018b9:  50                   push      ax
0x00000000000018ba:  B0 05                mov       al, 5
0x00000000000018bc:  E8 92 F2             call      0xb51
0x00000000000018bf:  50                   push      ax
0x00000000000018c0:  32 E4                xor       ah, ah
0x00000000000018c2:  EF                   out       dx, ax
0x00000000000018c3:  B0 06                mov       al, 6
0x00000000000018c5:  E8 89 F2             call      0xb51
0x00000000000018c8:  50                   push      ax
0x00000000000018c9:  B4 04                mov       ah, 4
0x00000000000018cb:  EF                   out       dx, ax
0x00000000000018cc:  B0 02                mov       al, 2
0x00000000000018ce:  E8 80 F2             call      0xb51
0x00000000000018d1:  50                   push      ax
0x00000000000018d2:  B8 00 A0             mov       ax, 0xa000
0x00000000000018d5:  8E C0                mov       es, ax
0x00000000000018d7:  BF FF FF             mov       di, 0xffff
0x00000000000018da:  B9 03 00             mov       cx, 3
0x00000000000018dd:  B0 04                mov       al, 4
0x00000000000018df:  8A E1                mov       ah, cl
0x00000000000018e1:  EF                   out       dx, ax
0x00000000000018e2:  26 8A 05             mov       al, byte ptr es:[di]
0x00000000000018e5:  50                   push      ax
0x00000000000018e6:  49                   dec       cx
0x00000000000018e7:  83 F9 FF             cmp       cx, -1
0x00000000000018ea:  75 F1                jne       0x18dd
0x00000000000018ec:  B5 04                mov       ch, 4
0x00000000000018ee:  B1 01                mov       cl, 1
0x00000000000018f0:  B2 C4                mov       dl, 0xc4
0x00000000000018f2:  B0 02                mov       al, 2
0x00000000000018f4:  8A E1                mov       ah, cl
0x00000000000018f6:  EF                   out       dx, ax
0x00000000000018f7:  AC                   lodsb     al, byte ptr [si]
0x00000000000018f8:  26 88 05             mov       byte ptr es:[di], al
0x00000000000018fb:  D0 E1                shl       cl, 1
0x00000000000018fd:  FE CD                dec       ch
0x00000000000018ff:  75 F1                jne       0x18f2
0x0000000000001901:  B9 03 00             mov       cx, 3
0x0000000000001904:  B2 CE                mov       dl, 0xce
0x0000000000001906:  B0 04                mov       al, 4
0x0000000000001908:  8A E1                mov       ah, cl
0x000000000000190a:  EF                   out       dx, ax
0x000000000000190b:  26 8A 05             mov       al, byte ptr es:[di]
0x000000000000190e:  49                   dec       cx
0x000000000000190f:  83 F9 FF             cmp       cx, -1
0x0000000000001912:  75 F2                jne       0x1906
0x0000000000001914:  B2 C4                mov       dl, 0xc4
0x0000000000001916:  B5 04                mov       ch, 4
0x0000000000001918:  B1 01                mov       cl, 1
0x000000000000191a:  5B                   pop       bx
0x000000000000191b:  B0 02                mov       al, 2
0x000000000000191d:  8A E1                mov       ah, cl
0x000000000000191f:  EF                   out       dx, ax
0x0000000000001920:  26 88 1D             mov       byte ptr es:[di], bl
0x0000000000001923:  D0 E1                shl       cl, 1
0x0000000000001925:  FE CD                dec       ch
0x0000000000001927:  75 F1                jne       0x191a
0x0000000000001929:  B2 CE                mov       dl, 0xce
0x000000000000192b:  58                   pop       ax
0x000000000000192c:  EF                   out       dx, ax
0x000000000000192d:  58                   pop       ax
0x000000000000192e:  EF                   out       dx, ax
0x000000000000192f:  58                   pop       ax
0x0000000000001930:  EF                   out       dx, ax
0x0000000000001931:  58                   pop       ax
0x0000000000001932:  EF                   out       dx, ax
0x0000000000001933:  B2 C4                mov       dl, 0xc4
0x0000000000001935:  58                   pop       ax
0x0000000000001936:  EF                   out       dx, ax
0x0000000000001937:  58                   pop       ax
0x0000000000001938:  EF                   out       dx, ax
0x0000000000001939:  5A                   pop       dx
0x000000000000193a:  8B FE                mov       di, si
0x000000000000193c:  5E                   pop       si
0x000000000000193d:  8A 04                mov       al, byte ptr [si]
0x000000000000193f:  EE                   out       dx, al
0x0000000000001940:  80 EA 06             sub       dl, 6
0x0000000000001943:  8A 44 02             mov       al, byte ptr [si + 2]
0x0000000000001946:  EE                   out       dx, al
0x0000000000001947:  80 FA D4             cmp       dl, 0xd4
0x000000000000194a:  74 05                je        0x1951
0x000000000000194c:  88 46 FF             mov       byte ptr [bp - 1], al
0x000000000000194f:  EB 03                jmp       0x1954
0x0000000000001951:  88 46 FC             mov       byte ptr [bp - 4], al
0x0000000000001954:  B2 CE                mov       dl, 0xce
0x0000000000001956:  8A 44 03             mov       al, byte ptr [si + 3]
0x0000000000001959:  EE                   out       dx, al
0x000000000000195a:  88 46 FE             mov       byte ptr [bp - 2], al
0x000000000000195d:  B2 C4                mov       dl, 0xc4
0x000000000000195f:  8A 44 01             mov       al, byte ptr [si + 1]
0x0000000000001962:  EE                   out       dx, al
0x0000000000001963:  88 46 FD             mov       byte ptr [bp - 3], al
0x0000000000001966:  8B F7                mov       si, di
0x0000000000001968:  5B                   pop       bx
0x0000000000001969:  F6 46 0C 02          test      byte ptr [bp + 0xc], 2
0x000000000000196d:  74 0B                je        0x197a
0x000000000000196f:  8B 7E 0E             mov       di, word ptr [bp + 0xe]
0x0000000000001972:  8B 75 12             mov       si, word ptr [di + 0x12]
0x0000000000001975:  03 F7                add       si, di
0x0000000000001977:  E8 87 00             call      0x1a01
0x000000000000197a:  F6 46 0C 04          test      byte ptr [bp + 0xc], 4
0x000000000000197e:  74 74                je        0x19f4
0x0000000000001980:  8B 7E 0E             mov       di, word ptr [bp + 0xe]
0x0000000000001983:  8B 75 14             mov       si, word ptr [di + 0x14]
0x0000000000001986:  03 F7                add       si, di
0x0000000000001988:  BA C6 03             mov       dx, 0x3c6
0x000000000000198b:  8A 04                mov       al, byte ptr [si]
0x000000000000198d:  EE                   out       dx, al
0x000000000000198e:  56                   push      si
0x000000000000198f:  83 C6 04             add       si, 4
0x0000000000001992:  BA C8 03             mov       dx, 0x3c8
0x0000000000001995:  32 C0                xor       al, al
0x0000000000001997:  B9 00 03             mov       cx, 0x300
0x000000000000199a:  9C                   pushf     
0x000000000000199b:  FA                   cli       
0x000000000000199c:  E8 5A 00             call      0x19f9
0x000000000000199f:  E8 3B FE             call      0x17dd
0x00000000000019a2:  B2 C8                mov       dl, 0xc8
0x00000000000019a4:  B9 03 00             mov       cx, 3
0x00000000000019a7:  B0 00                mov       al, 0
0x00000000000019a9:  E8 4D 00             call      0x19f9
0x00000000000019ac:  B9 03 00             mov       cx, 3
0x00000000000019af:  B0 0F                mov       al, 0xf
0x00000000000019b1:  E8 45 00             call      0x19f9
0x00000000000019b4:  B9 03 00             mov       cx, 3
0x00000000000019b7:  B0 02                mov       al, 2
0x00000000000019b9:  E8 3D 00             call      0x19f9
0x00000000000019bc:  E8 30 FE             call      0x17ef
0x00000000000019bf:  9D                   popf      
0x00000000000019c0:  5E                   pop       si
0x00000000000019c1:  FE 44 03             inc       byte ptr [si + 3]
0x00000000000019c4:  33 C0                xor       ax, ax
0x00000000000019c6:  8A 44 02             mov       al, byte ptr [si + 2]
0x00000000000019c9:  B2 C7                mov       dl, 0xc7
0x00000000000019cb:  8A 6C 01             mov       ch, byte ptr [si + 1]
0x00000000000019ce:  0A ED                or        ch, ch
0x00000000000019d0:  75 0C                jne       0x19de
0x00000000000019d2:  42                   inc       dx
0x00000000000019d3:  50                   push      ax
0x00000000000019d4:  B0 03                mov       al, 3
0x00000000000019d6:  F6 64 02             mul       byte ptr [si + 2]
0x00000000000019d9:  93                   xchg      ax, bx
0x00000000000019da:  8B 58 04             mov       bx, word ptr [bx + si + 4]
0x00000000000019dd:  58                   pop       ax
0x00000000000019de:  EE                   out       dx, al
0x00000000000019df:  B2 C9                mov       dl, 0xc9
0x00000000000019e1:  FE 4C 03             dec       byte ptr [si + 3]
0x00000000000019e4:  74 0E                je        0x19f4
0x00000000000019e6:  0A ED                or        ch, ch
0x00000000000019e8:  74 03                je        0x19ed
0x00000000000019ea:  EC                   in        al, dx
0x00000000000019eb:  EB F4                jmp       0x19e1
0x00000000000019ed:  86 C3                xchg      bl, al
0x00000000000019ef:  EE                   out       dx, al
0x00000000000019f0:  86 FB                xchg      bl, bh
0x00000000000019f2:  EB ED                jmp       0x19e1
0x00000000000019f4:  C6 46 10 1C          mov       byte ptr [bp + 0x10], 0x1c
0x00000000000019f8:  C3                   ret       
0x00000000000019f9:  EE                   out       dx, al
0x00000000000019fa:  FE C2                inc       dl
0x00000000000019fc:  F3 6E                rep outsb dx, byte ptr [si]
0x00000000000019fe:  FE CA                dec       dl
0x0000000000001a00:  C3                   ret       
0x0000000000001a01:  33 C0                xor       ax, ax
0x0000000000001a03:  8E C0                mov       es, ax
0x0000000000001a05:  26 80 26 10 04 CF    and       byte ptr es:[0x410], 0xcf
0x0000000000001a0b:  AC                   lodsb     al, byte ptr [si]
0x0000000000001a0c:  26 08 06 10 04       or        byte ptr es:[0x410], al
0x0000000000001a11:  BF 49 04             mov       di, 0x449
0x0000000000001a14:  B9 1E 00             mov       cx, 0x1e
0x0000000000001a17:  F3 A4                rep movsb byte ptr es:[di], byte ptr [si]
0x0000000000001a19:  BF 84 04             mov       di, 0x484
0x0000000000001a1c:  B1 07                mov       cl, 7
0x0000000000001a1e:  F3 A4                rep movsb byte ptr es:[di], byte ptr [si]
0x0000000000001a20:  BF A8 04             mov       di, 0x4a8
0x0000000000001a23:  A5                   movsw     word ptr es:[di], word ptr [si]
0x0000000000001a24:  A5                   movsw     word ptr es:[di], word ptr [si]
0x0000000000001a25:  BF 14 00             mov       di, 0x14
0x0000000000001a28:  A5                   movsw     word ptr es:[di], word ptr [si]
0x0000000000001a29:  A5                   movsw     word ptr es:[di], word ptr [si]
0x0000000000001a2a:  BF 74 00             mov       di, 0x74
0x0000000000001a2d:  A5                   movsw     word ptr es:[di], word ptr [si]
0x0000000000001a2e:  A5                   movsw     word ptr es:[di], word ptr [si]
0x0000000000001a2f:  BF 7C 00             mov       di, 0x7c
0x0000000000001a32:  A5                   movsw     word ptr es:[di], word ptr [si]
0x0000000000001a33:  A5                   movsw     word ptr es:[di], word ptr [si]
0x0000000000001a34:  BF 0C 01             mov       di, 0x10c
0x0000000000001a37:  A5                   movsw     word ptr es:[di], word ptr [si]
0x0000000000001a38:  A5                   movsw     word ptr es:[di], word ptr [si]
0x0000000000001a39:  C3                   ret       
0x0000000000001a3a:  AC                   lodsb     al, byte ptr [si]
0x0000000000001a3b:  8A E0                mov       ah, al
0x0000000000001a3d:  8A C3                mov       al, bl
0x0000000000001a3f:  EF                   out       dx, ax
0x0000000000001a40:  FE C3                inc       bl
0x0000000000001a42:  E2 F6                loop      0x1a3a
0x0000000000001a44:  C3                   ret       
0x0000000000001a45:  8A C3                mov       al, bl
0x0000000000001a47:  E8 07 F1             call      0xb51
0x0000000000001a4a:  8A C4                mov       al, ah
0x0000000000001a4c:  AA                   stosb     byte ptr es:[di], al
0x0000000000001a4d:  FE C3                inc       bl
0x0000000000001a4f:  E2 F4                loop      0x1a45
0x0000000000001a51:  C3                   ret       
0x0000000000001a52:  E8 79 F1             call      0xbce
0x0000000000001a55:  80 C2 06             add       dl, 6
0x0000000000001a58:  EC                   in        al, dx
0x0000000000001a59:  8A C4                mov       al, ah
0x0000000000001a5b:  B2 C0                mov       dl, 0xc0
0x0000000000001a5d:  EE                   out       dx, al
0x0000000000001a5e:  42                   inc       dx
0x0000000000001a5f:  EC                   in        al, dx
0x0000000000001a60:  FE C4                inc       ah
0x0000000000001a62:  C3                   ret   

db "DIAMOND SpeedStar Alpine Series "

db   2000 F41A 2D1B 511D B91D D21D F91D 3C1E D41E 4E20 0221 1521 EC22 1400 0901 0A01 0001 0101 0201 0301 0401 0501 0601 0701 1001 1101 1201 1301 1401 1501 1601 1701 7600 FFFF 

0x0000000000001ac6:  80 FC 4F          cmp  ah, 0x4f
0x0000000000001ac9:  74 03             je   0x1ace
0x0000000000001acb:  0C FF             or   al, 0xff
0x0000000000001acd:  C3                ret  
0x0000000000001ace:  E8 FA F1          call 0xccb
0x0000000000001ad1:  75 17             jne  0x1aea
0x0000000000001ad3:  3C 10             cmp  al, 0x10
0x0000000000001ad5:  75 03             jne  0x1ada
0x0000000000001ad7:  E9 0F 06          jmp  0x20e9
0x0000000000001ada:  3C 08             cmp  al, 8
0x0000000000001adc:  77 0C             ja   0x1aea
0x0000000000001ade:  98                cwde 
0x0000000000001adf:  8B F0             mov  si, ax
0x0000000000001ae1:  D1 E6             shl  si, 1
0x0000000000001ae3:  2E FF 94 84 1A    call word ptr cs:[si + 0x1a84]
0x0000000000001ae8:  EB 02             jmp  0x1aec
0x0000000000001aea:  32 C0             xor  al, al
0x0000000000001aec:  3C 4F             cmp  al, 0x4f
0x0000000000001aee:  75 03             jne  0x1af3
0x0000000000001af0:  89 46 10          mov  word ptr [bp + 0x10], ax
0x0000000000001af3:  C3                ret  

0x0000000000001af4:  1E                   push ds
0x0000000000001af5:  57                   push di
0x0000000000001af6:  51                   push cx
0x0000000000001af7:  B9 0A 00             mov  cx, 0xa
0x0000000000001afa:  E8 E1 05             call 0x20de
0x0000000000001afd:  8C C1                mov  cx, es
0x0000000000001aff:  8E D9                mov  ds, cx
0x0000000000001b01:  C7 05 56 45          mov  word ptr [di], 0x4556
0x0000000000001b05:  C7 45 02 53 41       mov  word ptr [di + 2], 0x4153
0x0000000000001b0a:  C7 45 04 02 01       mov  word ptr [di + 4], 0x102
0x0000000000001b0f:  C7 45 06 63 1A       mov  word ptr [di + 6], 0x1a63
0x0000000000001b14:  8C 4D 08             mov  word ptr [di + 8], cs
0x0000000000001b17:  E8 1D F7             call 0x1237
0x0000000000001b1a:  89 45 12             mov  word ptr [di + 0x12], ax
0x0000000000001b1d:  B8 9C 1A             mov  ax, 0x1a9c
0x0000000000001b20:  89 45 0E             mov  word ptr [di + 0xe], ax
0x0000000000001b23:  8C 4D 10             mov  word ptr [di + 0x10], cs
0x0000000000001b26:  59                   pop  cx
0x0000000000001b27:  5F                   pop  di
0x0000000000001b28:  1F                   pop  ds
0x0000000000001b29:  B8 4F 00             mov  ax, 0x4f
0x0000000000001b2c:  C3                   ret  
0x0000000000001b2d:  1E                   push ds
0x0000000000001b2e:  57                   push di
0x0000000000001b2f:  51                   push cx
0x0000000000001b30:  53                   push bx
0x0000000000001b31:  80 E5 7F             and  ch, 0x7f
0x0000000000001b34:  8B D9                mov  bx, cx
0x0000000000001b36:  B9 80 00             mov  cx, 0x80
0x0000000000001b39:  E8 A2 05             call 0x20de
0x0000000000001b3c:  8A C3                mov  al, bl
0x0000000000001b3e:  F7 C3 80 7F          test bx, 0x7f80
0x0000000000001b42:  75 05                jne  0x1b49
0x0000000000001b44:  B4 FF                mov  ah, 0xff
0x0000000000001b46:  EB 04                jmp  0x1b4c
0x0000000000001b48:  90                   nop  
0x0000000000001b49:  B8 FF 00             mov  ax, 0xff
0x0000000000001b4c:  E8 C8 F1             call 0xd17
0x0000000000001b4f:  83 FE FF             cmp  si, -1
0x0000000000001b52:  75 03                jne  0x1b57
0x0000000000001b54:  E9 D6 01             jmp  0x1d2d
0x0000000000001b57:  8B 44 03             mov  ax, word ptr [si + 3]
0x0000000000001b5a:  26 89 45 12          mov  word ptr es:[di + 0x12], ax
0x0000000000001b5e:  8B 44 05             mov  ax, word ptr [si + 5]
0x0000000000001b61:  26 89 45 14          mov  word ptr es:[di + 0x14], ax
0x0000000000001b65:  8A 44 07             mov  al, byte ptr [si + 7]
0x0000000000001b68:  26 88 45 19          mov  byte ptr es:[di + 0x19], al
0x0000000000001b6c:  8A 44 08             mov  al, byte ptr [si + 8]
0x0000000000001b6f:  26 88 45 16          mov  byte ptr es:[di + 0x16], al
0x0000000000001b73:  8A 44 09             mov  al, byte ptr [si + 9]
0x0000000000001b76:  26 88 45 17          mov  byte ptr es:[di + 0x17], al
0x0000000000001b7a:  8A 44 0A             mov  al, byte ptr [si + 0xa]
0x0000000000001b7d:  26 88 45 1B          mov  byte ptr es:[di + 0x1b], al
0x0000000000001b81:  26 C6 45 18 01       mov  byte ptr es:[di + 0x18], 1
0x0000000000001b86:  8A 44 0B             mov  al, byte ptr [si + 0xb]
0x0000000000001b89:  32 E4                xor  ah, ah
0x0000000000001b8b:  0C 01                or   al, 1
0x0000000000001b8d:  56                   push si
0x0000000000001b8e:  50                   push ax
0x0000000000001b8f:  E8 B6 F1             call 0xd48
0x0000000000001b92:  58                   pop  ax
0x0000000000001b93:  83 FE FF             cmp  si, -1
0x0000000000001b96:  75 02                jne  0x1b9a
0x0000000000001b98:  24 FE                and  al, 0xfe
0x0000000000001b9a:  26 89 05             mov  word ptr es:[di], ax
0x0000000000001b9d:  26 C6 45 02 07       mov  byte ptr es:[di + 2], 7
0x0000000000001ba2:  26 C7 45 08 00 A0    mov  word ptr es:[di + 8], 0xa000
0x0000000000001ba8:  26 C7 45 04 04 00    mov  word ptr es:[di + 4], 4
0x0000000000001bae:  83 FE FF             cmp  si, -1
0x0000000000001bb1:  74 1A                je   0x1bcd
0x0000000000001bb3:  8A 44 06             mov  al, byte ptr [si + 6]
0x0000000000001bb6:  BE 34 15             mov  si, 0x1534
0x0000000000001bb9:  B1 09                mov  cl, 9
0x0000000000001bbb:  F6 E1                mul  cl
0x0000000000001bbd:  03 F0                add  si, ax
0x0000000000001bbf:  8A 4C 02             mov  cl, byte ptr [si + 2]
0x0000000000001bc2:  F6 C1 20             test cl, 0x20
0x0000000000001bc5:  74 06                je   0x1bcd
0x0000000000001bc7:  26 C7 45 04 10 00    mov  word ptr es:[di + 4], 0x10
0x0000000000001bcd:  5E                   pop  si
0x0000000000001bce:  8A 44 0A             mov  al, byte ptr [si + 0xa]
0x0000000000001bd1:  26 C7 45 06 40 00    mov  word ptr es:[di + 6], 0x40
0x0000000000001bd7:  26 C7 45 0C 38 1E    mov  word ptr es:[di + 0xc], 0x1e38
0x0000000000001bdd:  26 8C 4D 0E          mov  word ptr es:[di + 0xe], cs
0x0000000000001be1:  26 C6 45 1A 01       mov  byte ptr es:[di + 0x1a], 1
0x0000000000001be6:  26 C6 45 1E 01       mov  byte ptr es:[di + 0x1e], 1
0x0000000000001beb:  98                   cwde 
0x0000000000001bec:  8B D8                mov  bx, ax
0x0000000000001bee:  D1 E3                shl  bx, 1
0x0000000000001bf0:  2E FF A7 F5 1B       jmp  word ptr cs:[bx + 0x1bf5]
0x0000000000001bf5:  03 1C                add  bx, word ptr [si]
0x0000000000001bf7:  2D 1D 2D             sub  ax, 0x2d1d
0x0000000000001bfa:  1D 73 1C             sbb  ax, 0x1c73
0x0000000000001bfd:  96                   xchg ax, si
0x0000000000001bfe:  1C 2D                sbb  al, 0x2d
0x0000000000001c00:  1D A7 1C             sbb  ax, 0x1ca7
0x0000000000001c03:  26 C6 45 03 00       mov  byte ptr es:[di + 3], 0
0x0000000000001c08:  26 C7 45 04 20 00    mov  word ptr es:[di + 4], 0x20
0x0000000000001c0e:  26 C7 45 06 20 00    mov  word ptr es:[di + 6], 0x20
0x0000000000001c14:  26 C7 45 08 00 B8    mov  word ptr es:[di + 8], 0xb800
0x0000000000001c1a:  26 C7 45 0A 00 00    mov  word ptr es:[di + 0xa], 0
0x0000000000001c20:  26 F7 05 08 00       test word ptr es:[di], 8
0x0000000000001c25:  75 06                jne  0x1c2d
0x0000000000001c27:  26 C7 45 08 00 B0    mov  word ptr es:[di + 8], 0xb000
0x0000000000001c2d:  26 C7 45 0C 00 00    mov  word ptr es:[di + 0xc], 0
0x0000000000001c33:  26 C7 45 0E 00 00    mov  word ptr es:[di + 0xe], 0
0x0000000000001c39:  26 8B 45 12          mov  ax, word ptr es:[di + 0x12]
0x0000000000001c3d:  26 F6 75 16          div  byte ptr es:[di + 0x16]
0x0000000000001c41:  32 E4                xor  ah, ah
0x0000000000001c43:  26 89 45 12          mov  word ptr es:[di + 0x12], ax
0x0000000000001c47:  26 8B 45 14          mov  ax, word ptr es:[di + 0x14]
0x0000000000001c4b:  26 F6 75 17          div  byte ptr es:[di + 0x17]
0x0000000000001c4f:  32 E4                xor  ah, ah
0x0000000000001c51:  26 89 45 14          mov  word ptr es:[di + 0x14], ax
0x0000000000001c55:  26 8B 45 12          mov  ax, word ptr es:[di + 0x12]
0x0000000000001c59:  D1 E0                shl  ax, 1
0x0000000000001c5b:  26 89 45 10          mov  word ptr es:[di + 0x10], ax
0x0000000000001c5f:  8B D8                mov  bx, ax
0x0000000000001c61:  B8 00 80             mov  ax, 0x8000
0x0000000000001c64:  33 D2                xor  dx, dx
0x0000000000001c66:  F7 F3                div  bx
0x0000000000001c68:  26 F6 75 14          div  byte ptr es:[di + 0x14]
0x0000000000001c6c:  26 88 45 1D          mov  byte ptr es:[di + 0x1d], al
0x0000000000001c70:  E9 B1 00             jmp  0x1d24
0x0000000000001c73:  B8 00 01             mov  ax, 0x100
0x0000000000001c76:  81 7C 01 06 01       cmp  word ptr [si + 1], 0x106
0x0000000000001c7b:  74 07                je   0x1c84
0x0000000000001c7d:  26 8B 45 12          mov  ax, word ptr es:[di + 0x12]
0x0000000000001c81:  C1 E8 03             shr  ax, 3
0x0000000000001c84:  26 89 45 10          mov  word ptr es:[di + 0x10], ax
0x0000000000001c88:  E8 AA 00             call 0x1d35
0x0000000000001c8b:  E8 B3 00             call 0x1d41
0x0000000000001c8e:  26 C6 45 18 04       mov  byte ptr es:[di + 0x18], 4
0x0000000000001c93:  E9 8E 00             jmp  0x1d24
0x0000000000001c96:  26 8B 45 12          mov  ax, word ptr es:[di + 0x12]
0x0000000000001c9a:  26 89 45 10          mov  word ptr es:[di + 0x10], ax
0x0000000000001c9e:  E8 94 00             call 0x1d35
0x0000000000001ca1:  E8 A0 00             call 0x1d44
0x0000000000001ca4:  EB 7E                jmp  0x1d24
0x0000000000001ca6:  90                   nop  
0x0000000000001ca7:  26 8B 45 12          mov  ax, word ptr es:[di + 0x12]
0x0000000000001cab:  D1 E0                shl  ax, 1
0x0000000000001cad:  26 80 7D 19 18       cmp  byte ptr es:[di + 0x19], 0x18
0x0000000000001cb2:  75 10                jne  0x1cc4
0x0000000000001cb4:  F6 C1 20             test cl, 0x20
0x0000000000001cb7:  74 04                je   0x1cbd
0x0000000000001cb9:  D1 E0                shl  ax, 1
0x0000000000001cbb:  EB 07                jmp  0x1cc4
0x0000000000001cbd:  B8 00 08             mov  ax, 0x800
0x0000000000001cc0:  26 89 45 10          mov  word ptr es:[di + 0x10], ax
0x0000000000001cc4:  26 89 45 10          mov  word ptr es:[di + 0x10], ax
0x0000000000001cc8:  E8 6A 00             call 0x1d35
0x0000000000001ccb:  E8 76 00             call 0x1d44
0x0000000000001cce:  26 C6 45 1F 05       mov  byte ptr es:[di + 0x1f], 5
0x0000000000001cd3:  26 C6 45 20 0B       mov  byte ptr es:[di + 0x20], 0xb
0x0000000000001cd8:  26 C6 45 21 06       mov  byte ptr es:[di + 0x21], 6
0x0000000000001cdd:  26 C6 45 22 05       mov  byte ptr es:[di + 0x22], 5
0x0000000000001ce2:  26 C6 45 23 05       mov  byte ptr es:[di + 0x23], 5
0x0000000000001ce7:  26 80 7D 19 0F       cmp  byte ptr es:[di + 0x19], 0xf
0x0000000000001cec:  75 0A                jne  0x1cf8
0x0000000000001cee:  26 C6 45 20 0A       mov  byte ptr es:[di + 0x20], 0xa
0x0000000000001cf3:  26 C6 45 21 05       mov  byte ptr es:[di + 0x21], 5
0x0000000000001cf8:  26 80 7D 19 18       cmp  byte ptr es:[di + 0x19], 0x18
0x0000000000001cfd:  75 23                jne  0x1d22
0x0000000000001cff:  F6 C1 20             test cl, 0x20
0x0000000000001d02:  74 05                je   0x1d09
0x0000000000001d04:  26 C6 45 19 20       mov  byte ptr es:[di + 0x19], 0x20
0x0000000000001d09:  26 C6 45 1F 08       mov  byte ptr es:[di + 0x1f], 8
0x0000000000001d0e:  26 C6 45 20 10       mov  byte ptr es:[di + 0x20], 0x10
0x0000000000001d13:  26 C6 45 21 08       mov  byte ptr es:[di + 0x21], 8
0x0000000000001d18:  26 C6 45 22 08       mov  byte ptr es:[di + 0x22], 8
0x0000000000001d1d:  26 C6 45 23 08       mov  byte ptr es:[di + 0x23], 8
0x0000000000001d22:  EB 00                jmp  0x1d24
0x0000000000001d24:  26 FE 4D 1D          dec  byte ptr es:[di + 0x1d]
0x0000000000001d28:  B8 4F 00             mov  ax, 0x4f
0x0000000000001d2b:  EB 03                jmp  0x1d30
0x0000000000001d2d:  B8 4F 01             mov  ax, 0x14f
0x0000000000001d30:  5B                   pop  bx
0x0000000000001d31:  59                   pop  cx
0x0000000000001d32:  5F                   pop  di
0x0000000000001d33:  1F                   pop  ds
0x0000000000001d34:  C3                   ret  
0x0000000000001d35:  8B D8                mov  bx, ax
0x0000000000001d37:  E8 FD F4             call 0x1237
0x0000000000001d3a:  32 F6                xor  dh, dh
0x0000000000001d3c:  8A D0                mov  dl, al
0x0000000000001d3e:  33 C0                xor  ax, ax
0x0000000000001d40:  C3                   ret  
0x0000000000001d41:  C1 E3 02             shl  bx, 2
0x0000000000001d44:  F7 F3                div  bx
0x0000000000001d46:  33 D2                xor  dx, dx
0x0000000000001d48:  26 F7 75 14          div  word ptr es:[di + 0x14]
0x0000000000001d4c:  26 88 45 1D          mov  byte ptr es:[di + 0x1d], al
0x0000000000001d50:  C3                   ret  
0x0000000000001d51:  53                   push bx
0x0000000000001d52:  8B C3                mov  ax, bx
0x0000000000001d54:  80 E4 80             and       ah, 0x80
0x0000000000001d57:  F7 C3 80 7F          test      bx, 0x7f80
0x0000000000001d5b:  74 12                je        0x1d6f
0x0000000000001d5d:  E8 B7 EF             call      0xd17
0x0000000000001d60:  83 FE FF             cmp       si, -1
0x0000000000001d63:  74 35                je        0x1d9a
0x0000000000001d65:  8A 04                mov       al, byte ptr [si]
0x0000000000001d67:  E8 39 F0             call      0xda3
0x0000000000001d6a:  83 FE FF             cmp       si, -1
0x0000000000001d6d:  74 2B                je        0x1d9a
0x0000000000001d6f:  50                   push      ax
0x0000000000001d70:  0A C4                or        al, ah
0x0000000000001d72:  32 E4                xor       ah, ah
0x0000000000001d74:  E8 28 00             call      0x1d9f
0x0000000000001d77:  E8 C7 05             call      0x2341
0x0000000000001d7a:  E8 28 00             call      0x1da5
0x0000000000001d7d:  1E                   push      ds
0x0000000000001d7e:  6A 00                push      0
0x0000000000001d80:  1F                   pop       ds
0x0000000000001d81:  A0 49 04             mov       al, byte ptr [0x449]
0x0000000000001d84:  1F                   pop       ds
0x0000000000001d85:  5B                   pop       bx
0x0000000000001d86:  3A C3                cmp       al, bl
0x0000000000001d88:  75 10                jne       0x1d9a
0x0000000000001d8a:  3C 6C                cmp       al, 0x6c
0x0000000000001d8c:  75 07                jne       0x1d95
0x0000000000001d8e:  B8 13 80             mov       ax, 0x8013
0x0000000000001d91:  BA D4 03             mov       dx, 0x3d4
0x0000000000001d94:  EF                   out       dx, ax
0x0000000000001d95:  B8 4F 00             mov       ax, 0x4f
0x0000000000001d98:  5B                   pop       bx
0x0000000000001d99:  C3                   ret       
0x0000000000001d9a:  B8 4F 01             mov       ax, 0x14f
0x0000000000001d9d:  EB F9                jmp       0x1d98
0x0000000000001d9f:  50                   push      ax
0x0000000000001da0:  B4 02                mov       ah, 2
0x0000000000001da2:  EB 04                jmp       0x1da8
0x0000000000001da4:  90                   nop       
0x0000000000001da5:  50                   push      ax
0x0000000000001da6:  B4 00                mov       ah, 0
0x0000000000001da8:  52                   push      dx
0x0000000000001da9:  BA C4 03             mov       dx, 0x3c4
0x0000000000001dac:  B0 09                mov       al, 9
0x0000000000001dae:  EE                   out       dx, al
0x0000000000001daf:  42                   inc       dx
0x0000000000001db0:  EC                   in        al, dx
0x0000000000001db1:  24 FD                and       al, 0xfd
0x0000000000001db3:  0A C4                or        al, ah
0x0000000000001db5:  EE                   out       dx, al
0x0000000000001db6:  5A                   pop       dx
0x0000000000001db7:  58                   pop       ax
0x0000000000001db8:  C3                   ret       
0x0000000000001db9:  33 DB                xor       bx, bx
0x0000000000001dbb:  8E DB                mov       ds, bx
0x0000000000001dbd:  8A 1E 49 04          mov       bl, byte ptr [0x449]
0x0000000000001dc1:  80 FB 13             cmp       bl, 0x13
0x0000000000001dc4:  76 05                jbe       0x1dcb
0x0000000000001dc6:  8A C3                mov       al, bl
0x0000000000001dc8:  E8 9D 02             call      0x2068
0x0000000000001dcb:  89 5E 0E             mov       word ptr [bp + 0xe], bx
0x0000000000001dce:  B8 4F 00             mov       ax, 0x4f
0x0000000000001dd1:  C3                   ret       
0x0000000000001dd2:  51                   push      cx
0x0000000000001dd3:  8A C1                mov       al, cl
0x0000000000001dd5:  24 08                and       al, 8
0x0000000000001dd7:  C0 E8 03             shr       al, 3
0x0000000000001dda:  0A C8                or        cl, al
0x0000000000001ddc:  06                   push      es
0x0000000000001ddd:  83 E1 F7             and       cx, 0xfff7
0x0000000000001de0:  B4 1C                mov       ah, 0x1c
0x0000000000001de2:  8A C2                mov       al, dl
0x0000000000001de4:  E8 5A 05             call      0x2341
0x0000000000001de7:  07                   pop       es
0x0000000000001de8:  3C 1C                cmp       al, 0x1c
0x0000000000001dea:  75 08                jne       0x1df4
0x0000000000001dec:  89 5E 0E             mov       word ptr [bp + 0xe], bx
0x0000000000001def:  B8 4F 00             mov       ax, 0x4f
0x0000000000001df2:  59                   pop       cx
0x0000000000001df3:  C3                   ret       
0x0000000000001df4:  B8 4F 01             mov       ax, 0x14f
0x0000000000001df7:  EB F9                jmp       0x1df2
0x0000000000001df9:  E8 08 00             call      0x1e04
0x0000000000001dfc:  0A FF                or        bh, bh
0x0000000000001dfe:  74 03                je        0x1e03
0x0000000000001e00:  89 56 0A             mov       word ptr [bp + 0xa], dx
0x0000000000001e03:  C3                   ret       
0x0000000000001e04:  53                   push      bx
0x0000000000001e05:  80 FB 01             cmp       bl, 1
0x0000000000001e08:  77 29                ja        0x1e33
0x0000000000001e0a:  80 FF 01             cmp       bh, 1
0x0000000000001e0d:  77 24                ja        0x1e33
0x0000000000001e0f:  8A E2                mov       ah, dl
0x0000000000001e11:  BA CE 03             mov       dx, 0x3ce
0x0000000000001e14:  EC                   in        al, dx
0x0000000000001e15:  50                   push      ax
0x0000000000001e16:  74 07                je        0x1e1f
0x0000000000001e18:  B0 09                mov       al, 9
0x0000000000001e1a:  02 C3                add       al, bl
0x0000000000001e1c:  EF                   out       dx, ax
0x0000000000001e1d:  EB 0B                jmp       0x1e2a
0x0000000000001e1f:  B0 09                mov       al, 9
0x0000000000001e21:  02 C3                add       al, bl
0x0000000000001e23:  E8 2B ED             call      0xb51
0x0000000000001e26:  8A DC                mov       bl, ah
0x0000000000001e28:  32 FF                xor       bh, bh
0x0000000000001e2a:  58                   pop       ax
0x0000000000001e2b:  EE                   out       dx, al
0x0000000000001e2c:  8B D3                mov       dx, bx
0x0000000000001e2e:  B8 4F 00             mov       ax, 0x4f
0x0000000000001e31:  5B                   pop       bx
0x0000000000001e32:  C3                   ret       
0x0000000000001e33:  B8 4F 01             mov       ax, 0x14f
0x0000000000001e36:  EB F9                jmp       0x1e31
0x0000000000001e38:  E8 C9 FF             call      0x1e04
0x0000000000001e3b:  CB                   retf      
0x0000000000001e3c:  E8 8F ED             call      0xbce
0x0000000000001e3f:  B0 13                mov       al, 0x13
0x0000000000001e41:  E8 0D ED             call      0xb51
0x0000000000001e44:  8A FC                mov       bh, ah
0x0000000000001e46:  E8 41 02             call      0x208a
0x0000000000001e49:  80 FB 01             cmp       bl, 1
0x0000000000001e4c:  72 07                jb        0x1e55
0x0000000000001e4e:  74 17                je        0x1e67
0x0000000000001e50:  B8 4F 01             mov       ax, 0x14f
0x0000000000001e53:  EB 65                jmp       0x1eba
0x0000000000001e55:  3C 01                cmp       al, 1
0x0000000000001e57:  72 F7                jb        0x1e50
0x0000000000001e59:  74 1C                je        0x1e77
0x0000000000001e5b:  3C 03                cmp       al, 3
0x0000000000001e5d:  72 F1                jb        0x1e50
0x0000000000001e5f:  74 18                je        0x1e79
0x0000000000001e61:  3C 04                cmp       al, 4
0x0000000000001e63:  74 35                je        0x1e9a
0x0000000000001e65:  EB E9                jmp       0x1e50
0x0000000000001e67:  3C 01                cmp       al, 1
0x0000000000001e69:  72 E5                jb        0x1e50
0x0000000000001e6b:  74 0A                je        0x1e77
0x0000000000001e6d:  3C 03                cmp       al, 3
0x0000000000001e6f:  72 DF                jb        0x1e50
0x0000000000001e71:  74 10                je        0x1e83
0x0000000000001e73:  3C 04                cmp       al, 4
0x0000000000001e75:  74 2B                je        0x1ea2
0x0000000000001e77:  EB D7                jmp       0x1e50
0x0000000000001e79:  8B C1                mov       ax, cx
0x0000000000001e7b:  05 0F 00             add       ax, 0xf
0x0000000000001e7e:  D1 E8                shr       ax, 1
0x0000000000001e80:  E8 38 00             call      0x1ebb
0x0000000000001e83:  8A DF                mov       bl, bh
0x0000000000001e85:  32 FF                xor       bh, bh
0x0000000000001e87:  D1 E3                shl       bx, 1
0x0000000000001e89:  53                   push      bx
0x0000000000001e8a:  53                   push      bx
0x0000000000001e8b:  C1 E3 03             shl       bx, 3
0x0000000000001e8e:  8B CB                mov       cx, bx
0x0000000000001e90:  5B                   pop       bx
0x0000000000001e91:  E8 32 00             call      0x1ec6
0x0000000000001e94:  C1 EA 02             shr       dx, 2
0x0000000000001e97:  5B                   pop       bx
0x0000000000001e98:  EB 14                jmp       0x1eae
0x0000000000001e9a:  8B C1                mov       ax, cx
0x0000000000001e9c:  05 07 00             add       ax, 7
0x0000000000001e9f:  E8 19 00             call      0x1ebb
0x0000000000001ea2:  8A DF                mov       bl, bh
0x0000000000001ea4:  32 FF                xor       bh, bh
0x0000000000001ea6:  C1 E3 03             shl       bx, 3
0x0000000000001ea9:  8B CB                mov       cx, bx
0x0000000000001eab:  E8 18 00             call      0x1ec6
0x0000000000001eae:  89 5E 0E             mov       word ptr [bp + 0xe], bx
0x0000000000001eb1:  89 4E 0C             mov       word ptr [bp + 0xc], cx
0x0000000000001eb4:  89 56 0A             mov       word ptr [bp + 0xa], dx
0x0000000000001eb7:  B8 4F 00             mov       ax, 0x4f
0x0000000000001eba:  C3                   ret       
0x0000000000001ebb:  C1 E8 03             shr       ax, 3
0x0000000000001ebe:  8A E0                mov       ah, al
0x0000000000001ec0:  8A FC                mov       bh, ah
0x0000000000001ec2:  B0 13                mov       al, 0x13
0x0000000000001ec4:  EF                   out       dx, ax
0x0000000000001ec5:  C3                   ret       
0x0000000000001ec6:  E8 6E F3             call      0x1237
0x0000000000001ec9:  32 F6                xor       dh, dh
0x0000000000001ecb:  8A D0                mov       dl, al
0x0000000000001ecd:  33 C0                xor       ax, ax
0x0000000000001ecf:  F7 F3                div       bx
0x0000000000001ed1:  8B D0                mov       dx, ax
0x0000000000001ed3:  C3                   ret       
0x0000000000001ed4:  53                   push      bx
0x0000000000001ed5:  E8 B2 01             call      0x208a
0x0000000000001ed8:  80 FB 01             cmp       bl, 1
0x0000000000001edb:  72 0E                jb        0x1eeb
0x0000000000001edd:  74 09                je        0x1ee8
0x0000000000001edf:  B8 4F 01             mov       ax, 0x14f
0x0000000000001ee2:  89 46 10             mov       word ptr [bp + 0x10], ax
0x0000000000001ee5:  E9 2B 01             jmp       0x2013
0x0000000000001ee8:  E9 C4 00             jmp       0x1faf
0x0000000000001eeb:  3C 01                cmp       al, 1
0x0000000000001eed:  72 F0                jb        0x1edf
0x0000000000001eef:  74 0D                je        0x1efe
0x0000000000001ef1:  3C 03                cmp       al, 3
0x0000000000001ef3:  72 EA                jb        0x1edf
0x0000000000001ef5:  74 09                je        0x1f00
0x0000000000001ef7:  3C 04                cmp       al, 4
0x0000000000001ef9:  75 03                jne       0x1efe
0x0000000000001efb:  E9 9F 00             jmp       0x1f9d
0x0000000000001efe:  EB DF                jmp       0x1edf
0x0000000000001f00:  52                   push      dx
0x0000000000001f01:  51                   push      cx
0x0000000000001f02:  55                   push      bp
0x0000000000001f03:  BD 01 00             mov       bp, 1
0x0000000000001f06:  E8 10 00             call      0x1f19
0x0000000000001f09:  5D                   pop       bp
0x0000000000001f0a:  80 E1 07             and       cl, 7
0x0000000000001f0d:  8A F9                mov       bh, cl
0x0000000000001f0f:  B3 13                mov       bl, 0x13
0x0000000000001f11:  E8 15 1E             call      0x3d29
0x0000000000001f14:  59                   pop       cx
0x0000000000001f15:  5A                   pop       dx
0x0000000000001f16:  E9 F1 00             jmp       0x200a
0x0000000000001f19:  8B DA                mov       bx, dx
0x0000000000001f1b:  E8 B0 EC             call      0xbce
0x0000000000001f1e:  B0 13                mov       al, 0x13
0x0000000000001f20:  E8 2E EC             call      0xb51
0x0000000000001f23:  8A C4                mov       al, ah
0x0000000000001f25:  32 E4                xor       ah, ah
0x0000000000001f27:  50                   push      ax
0x0000000000001f28:  B0 1B                mov       al, 0x1b
0x0000000000001f2a:  E8 24 EC             call      0xb51
0x0000000000001f2d:  F6 C4 10             test      ah, 0x10
0x0000000000001f30:  58                   pop       ax
0x0000000000001f31:  74 03                je        0x1f36
0x0000000000001f33:  80 CC 01             or        ah, 1
0x0000000000001f36:  52                   push      dx
0x0000000000001f37:  51                   push      cx
0x0000000000001f38:  D1 E0                shl       ax, 1
0x0000000000001f3a:  C1 E9 02             shr       cx, 2
0x0000000000001f3d:  83 FD 01             cmp       bp, 1
0x0000000000001f40:  75 02                jne       0x1f44
0x0000000000001f42:  D1 E9                shr       cx, 1
0x0000000000001f44:  F7 E3                mul       bx
0x0000000000001f46:  8B F0                mov       si, ax
0x0000000000001f48:  8B C2                mov       ax, dx
0x0000000000001f4a:  66 C1 E0 10          shl       eax, 0x10
0x0000000000001f4e:  8B C6                mov       ax, si
0x0000000000001f50:  66 BA 00 00 00 00    mov       edx, 0
0x0000000000001f56:  8B D1                mov       dx, cx
0x0000000000001f58:  66 03 C2             add       eax, edx
0x0000000000001f5b:  66 8B D0             mov       edx, eax
0x0000000000001f5e:  66 C1 EA 10          shr       edx, 0x10
0x0000000000001f62:  59                   pop       cx
0x0000000000001f63:  8B F2                mov       si, dx
0x0000000000001f65:  8A D8                mov       bl, al
0x0000000000001f67:  B0 0C                mov       al, 0xc
0x0000000000001f69:  5A                   pop       dx
0x0000000000001f6a:  EF                   out       dx, ax
0x0000000000001f6b:  EB 00                jmp       0x1f6d
0x0000000000001f6d:  40                   inc       ax
0x0000000000001f6e:  8A E3                mov       ah, bl
0x0000000000001f70:  EF                   out       dx, ax
0x0000000000001f71:  8B C6                mov       ax, si
0x0000000000001f73:  8A F8                mov       bh, al
0x0000000000001f75:  53                   push      bx
0x0000000000001f76:  80 E7 06             and       bh, 6
0x0000000000001f79:  D0 E7                shl       bh, 1
0x0000000000001f7b:  24 01                and       al, 1
0x0000000000001f7d:  0A F8                or        bh, al
0x0000000000001f7f:  B0 1B                mov       al, 0x1b
0x0000000000001f81:  E8 CD EB             call      0xb51
0x0000000000001f84:  80 E4 F2             and       ah, 0xf2
0x0000000000001f87:  0A E7                or        ah, bh
0x0000000000001f89:  EF                   out       dx, ax
0x0000000000001f8a:  5B                   pop       bx
0x0000000000001f8b:  80 E7 08             and       bh, 8
0x0000000000001f8e:  C0 E7 04             shl       bh, 4
0x0000000000001f91:  B0 1D                mov       al, 0x1d
0x0000000000001f93:  E8 BB EB             call      0xb51
0x0000000000001f96:  80 E4 7F             and       ah, 0x7f
0x0000000000001f99:  0A E7                or        ah, bh
0x0000000000001f9b:  EF                   out       dx, ax
0x0000000000001f9c:  C3                   ret       
0x0000000000001f9d:  52                   push      dx
0x0000000000001f9e:  51                   push      cx
0x0000000000001f9f:  55                   push      bp
0x0000000000001fa0:  BD 00 00             mov       bp, 0
0x0000000000001fa3:  E8 73 FF             call      0x1f19
0x0000000000001fa6:  5D                   pop       bp
0x0000000000001fa7:  80 E1 03             and       cl, 3
0x0000000000001faa:  D0 E1                shl       cl, 1
0x0000000000001fac:  E9 5E FF             jmp       0x1f0d
0x0000000000001faf:  E8 1C EC             call      0xbce
0x0000000000001fb2:  50                   push      ax
0x0000000000001fb3:  B0 13                mov       al, 0x13
0x0000000000001fb5:  E8 99 EB             call      0xb51
0x0000000000001fb8:  8A C4                mov       al, ah
0x0000000000001fba:  32 E4                xor       ah, ah
0x0000000000001fbc:  50                   push      ax
0x0000000000001fbd:  B0 1B                mov       al, 0x1b
0x0000000000001fbf:  E8 8F EB             call      0xb51
0x0000000000001fc2:  F6 C4 10             test      ah, 0x10
0x0000000000001fc5:  58                   pop       ax
0x0000000000001fc6:  74 03                je        0x1fcb
0x0000000000001fc8:  80 CC 01             or        ah, 1
0x0000000000001fcb:  D1 E0                shl       ax, 1
0x0000000000001fcd:  8B C8                mov       cx, ax
0x0000000000001fcf:  B0 0C                mov       al, 0xc
0x0000000000001fd1:  E8 7D EB             call      0xb51
0x0000000000001fd4:  8A FC                mov       bh, ah
0x0000000000001fd6:  40                   inc       ax
0x0000000000001fd7:  E8 77 EB             call      0xb51
0x0000000000001fda:  8A DC                mov       bl, ah
0x0000000000001fdc:  58                   pop       ax
0x0000000000001fdd:  3C 01                cmp       al, 1
0x0000000000001fdf:  72 0C                jb        0x1fed
0x0000000000001fe1:  74 0A                je        0x1fed
0x0000000000001fe3:  3C 03                cmp       al, 3
0x0000000000001fe5:  72 06                jb        0x1fed
0x0000000000001fe7:  74 07                je        0x1ff0
0x0000000000001fe9:  3C 04                cmp       al, 4
0x0000000000001feb:  74 0E                je        0x1ffb
0x0000000000001fed:  E9 EF FE             jmp       0x1edf
0x0000000000001ff0:  E8 26 00             call      0x2019
0x0000000000001ff3:  50                   push      ax
0x0000000000001ff4:  D1 E1                shl       cx, 1
0x0000000000001ff6:  E8 3B 00             call      0x2034
0x0000000000001ff9:  EB 09                jmp       0x2004
0x0000000000001ffb:  E8 1B 00             call      0x2019
0x0000000000001ffe:  50                   push      ax
0x0000000000001fff:  E8 32 00             call      0x2034
0x0000000000002002:  D0 EC                shr       ah, 1
0x0000000000002004:  02 CC                add       cl, ah
0x0000000000002006:  80 D5 00             adc       ch, 0
0x0000000000002009:  5A                   pop       dx
0x000000000000200a:  89 4E 0C             mov       word ptr [bp + 0xc], cx
0x000000000000200d:  89 56 0A             mov       word ptr [bp + 0xa], dx
0x0000000000002010:  B8 4F 00             mov       ax, 0x4f
0x0000000000002013:  5B                   pop       bx
0x0000000000002014:  C6 46 0F 00          mov       byte ptr [bp + 0xf], 0
0x0000000000002018:  C3                   ret       
0x0000000000002019:  52                   push      dx
0x000000000000201a:  B0 1B                mov       al, 0x1b
0x000000000000201c:  E8 32 EB             call      0xb51
0x000000000000201f:  8A C4                mov       al, ah
0x0000000000002021:  25 01 04             and       ax, 0x401
0x0000000000002024:  D0 EC                shr       ah, 1
0x0000000000002026:  0A C4                or        al, ah
0x0000000000002028:  32 E4                xor       ah, ah
0x000000000000202a:  8B D0                mov       dx, ax
0x000000000000202c:  8B C3                mov       ax, bx
0x000000000000202e:  F7 F1                div       cx
0x0000000000002030:  8B CA                mov       cx, dx
0x0000000000002032:  5A                   pop       dx
0x0000000000002033:  C3                   ret       
0x0000000000002034:  D1 E1                shl       cx, 1
0x0000000000002036:  D1 E1                shl       cx, 1
0x0000000000002038:  80 C2 06             add       dl, 6
0x000000000000203b:  EC                   in        al, dx
0x000000000000203c:  8A DA                mov       bl, dl
0x000000000000203e:  B2 C0                mov       dl, 0xc0
0x0000000000002040:  B0 13                mov       al, 0x13
0x0000000000002042:  E8 0C EB             call      0xb51
0x0000000000002045:  86 DA                xchg      dl, bl
0x0000000000002047:  EC                   in        al, dx
0x0000000000002048:  8A D3                mov       dl, bl
0x000000000000204a:  B0 20                mov       al, 0x20
0x000000000000204c:  EE                   out       dx, al
0x000000000000204d:  C3                   ret       
0x000000000000204e:  B8 4F 01             mov       ax, 0x14f
0x0000000000002051:  80 FB 01             cmp       bl, 1
0x0000000000002054:  77 11                ja        0x2067
0x0000000000002056:  74 07                je        0x205f
0x0000000000002058:  80 FF 06             cmp       bh, 6
0x000000000000205b:  B7 06                mov       bh, 6
0x000000000000205d:  75 08                jne       0x2067
0x000000000000205f:  B7 06                mov       bh, 6
0x0000000000002061:  89 5E 0E             mov       word ptr [bp + 0xe], bx
0x0000000000002064:  B8 4F 00             mov       ax, 0x4f
0x0000000000002067:  C3                   ret       
0x0000000000002068:  06                   push      es
0x0000000000002069:  1E                   push      ds
0x000000000000206a:  57                   push      di
0x000000000000206b:  56                   push      si
0x000000000000206c:  50                   push      ax
0x000000000000206d:  32 E4                xor       ah, ah
0x000000000000206f:  8B D8                mov       bx, ax
0x0000000000002071:  50                   push      ax
0x0000000000002072:  E8 A2 EC             call      0xd17
0x0000000000002075:  58                   pop       ax
0x0000000000002076:  83 FE FF             cmp       si, -1
0x0000000000002079:  74 09                je        0x2084
0x000000000000207b:  8B 5C 01             mov       bx, word ptr [si + 1]
0x000000000000207e:  0B DB                or        bx, bx
0x0000000000002080:  75 02                jne       0x2084
0x0000000000002082:  8B D8                mov       bx, ax
0x0000000000002084:  58                   pop       ax
0x0000000000002085:  5E                   pop       si
0x0000000000002086:  5F                   pop       di
0x0000000000002087:  1F                   pop       ds
0x0000000000002088:  07                   pop       es
0x0000000000002089:  C3                   ret       
0x000000000000208a:  52                   push      dx
0x000000000000208b:  53                   push      bx
0x000000000000208c:  8A FC                mov       bh, ah
0x000000000000208e:  B3 05                mov       bl, 5
0x0000000000002090:  BA C4 03             mov       dx, 0x3c4
0x0000000000002093:  B0 07                mov       al, 7
0x0000000000002095:  E8 B9 EA             call      0xb51
0x0000000000002098:  F6 C4 06             test      ah, 6
0x000000000000209b:  75 24                jne       0x20c1
0x000000000000209d:  B3 01                mov       bl, 1
0x000000000000209f:  BA CE 03             mov       dx, 0x3ce
0x00000000000020a2:  B0 06                mov       al, 6
0x00000000000020a4:  E8 AA EA             call      0xb51
0x00000000000020a7:  F6 C4 01             test      ah, 1
0x00000000000020aa:  74 15                je        0x20c1
0x00000000000020ac:  B3 02                mov       bl, 2
0x00000000000020ae:  B0 05                mov       al, 5
0x00000000000020b0:  E8 9E EA             call      0xb51
0x00000000000020b3:  F6 C4 20             test      ah, 0x20
0x00000000000020b6:  75 09                jne       0x20c1
0x00000000000020b8:  B3 03                mov       bl, 3
0x00000000000020ba:  F6 C4 40             test      ah, 0x40
0x00000000000020bd:  74 02                je        0x20c1
0x00000000000020bf:  B3 04                mov       bl, 4
0x00000000000020c1:  8B C3                mov       ax, bx
0x00000000000020c3:  5B                   pop       bx
0x00000000000020c4:  5A                   pop       dx
0x00000000000020c5:  C3                   ret       
0x00000000000020c6:  52                   push      dx
0x00000000000020c7:  53                   push      bx
0x00000000000020c8:  8A FC                mov       bh, ah
0x00000000000020ca:  BA C4 03             mov       dx, 0x3c4
0x00000000000020cd:  B0 01                mov       al, 1
0x00000000000020cf:  E8 7F EA             call      0xb51
0x00000000000020d2:  80 E4 01             and       ah, 1
0x00000000000020d5:  B0 09                mov       al, 9
0x00000000000020d7:  2A C4                sub       al, ah
0x00000000000020d9:  8A E7                mov       ah, bh
0x00000000000020db:  5B                   pop       bx
0x00000000000020dc:  5A                   pop       dx
0x00000000000020dd:  C3                   ret       
0x00000000000020de:  57                   push      di
0x00000000000020df:  33 C0                xor       ax, ax
0x00000000000020e1:  F3 AB                rep stosw word ptr es:[di], ax
0x00000000000020e3:  5F                   pop       di
0x00000000000020e4:  C3                   ret       
0x00000000000020e5:  C4 0B                les       cx, ptr [bp + di]
0x00000000000020e7:  FF 00                inc       word ptr [bx + si]
0x00000000000020e9:  80 FB 02             cmp       bl, 2
0x00000000000020ec:  76 03                jbe       0x20f1
0x00000000000020ee:  E9 F9 F9             jmp       0x1aea
0x00000000000020f1:  8A C3                mov       al, bl
0x00000000000020f3:  98                   cwde      
0x00000000000020f4:  8B F0                mov       si, ax
0x00000000000020f6:  D1 E6                shl       si, 1
0x00000000000020f8:  81 C6 96 1A          add       si, 0x1a96
0x00000000000020fc:  2E FF 14             call      word ptr cs:[si]
0x00000000000020ff:  E9 EA F9             jmp       0x1aec
0x0000000000002102:  B8 4F 00             mov       ax, 0x4f
0x0000000000002105:  C7 46 0E 10 07       mov       word ptr [bp + 0xe], 0x710
0x000000000000210a:  C7 46 02 00 00       mov       word ptr [bp + 2], 0
0x000000000000210f:  C7 46 06 00 00       mov       word ptr [bp + 6], 0
0x0000000000002114:  C3                   ret       
0x0000000000002115:  F6 C7 F8             test      bh, 0xf8
0x0000000000002118:  75 0A                jne       0x2124
0x000000000000211a:  80 FF 05             cmp       bh, 5
0x000000000000211d:  73 05                jae       0x2124
0x000000000000211f:  80 FF 03             cmp       bh, 3
0x0000000000002122:  75 05                jne       0x2129
0x0000000000002124:  B8 4F 01             mov       ax, 0x14f
0x0000000000002127:  EB 4C                jmp       0x2175
0x0000000000002129:  BA C4 03             mov       dx, 0x3c4
0x000000000000212c:  EC                   in        al, dx
0x000000000000212d:  50                   push      ax
0x000000000000212e:  B2 D4                mov       dl, 0xd4
0x0000000000002130:  EC                   in        al, dx
0x0000000000002131:  50                   push      ax
0x0000000000002132:  E8 C3 01             call      0x22f8
0x0000000000002135:  50                   push      ax
0x0000000000002136:  0C 02                or        al, 2
0x0000000000002138:  EE                   out       dx, al
0x0000000000002139:  8C D0                mov       ax, ss
0x000000000000213b:  8E C0                mov       es, ax
0x000000000000213d:  83 EC 20             sub       sp, 0x20
0x0000000000002140:  8B FC                mov       di, sp
0x0000000000002142:  47                   inc       di
0x0000000000002143:  0A FF                or        bh, bh
0x0000000000002145:  74 0F                je        0x2156
0x0000000000002147:  80 FF 01             cmp       bh, 1
0x000000000000214a:  74 0F                je        0x215b
0x000000000000214c:  80 FF 02             cmp       bh, 2
0x000000000000214f:  74 0F                je        0x2160
0x0000000000002151:  E8 F6 00             call      0x224a
0x0000000000002154:  EB 0D                jmp       0x2163
0x0000000000002156:  E8 79 00             call      0x21d2
0x0000000000002159:  EB 08                jmp       0x2163
0x000000000000215b:  E8 93 00             call      0x21f1
0x000000000000215e:  EB 03                jmp       0x2163
0x0000000000002160:  E8 AD 00             call      0x2210
0x0000000000002163:  83 C4 20             add       sp, 0x20
0x0000000000002166:  E8 8F 01             call      0x22f8
0x0000000000002169:  58                   pop       ax
0x000000000000216a:  EE                   out       dx, al
0x000000000000216b:  58                   pop       ax
0x000000000000216c:  B2 D4                mov       dl, 0xd4
0x000000000000216e:  EE                   out       dx, al
0x000000000000216f:  58                   pop       ax
0x0000000000002170:  B2 C4                mov       dl, 0xc4
0x0000000000002172:  EE                   out       dx, al
0x0000000000002173:  8B C3                mov       ax, bx
0x0000000000002175:  C3                   ret       
0x0000000000002176:  BA C4 03             mov       dx, 0x3c4
0x0000000000002179:  B0 14                mov       al, 0x14
0x000000000000217b:  EE                   out       dx, al
0x000000000000217c:  42                   inc       dx
0x000000000000217d:  EC                   in        al, dx
0x000000000000217e:  24 07                and       al, 7
0x0000000000002180:  C3                   ret       
0x0000000000002181:  E8 89 01             call      0x230d
0x0000000000002184:  E8 AF 01             call      0x2336
0x0000000000002187:  EE                   out       dx, al
0x0000000000002188:  C3                   ret       
0x0000000000002189:  9C                   pushf     
0x000000000000218a:  FA                   cli       
0x000000000000218b:  33 DB                xor       bx, bx
0x000000000000218d:  B0 03                mov       al, 3
0x000000000000218f:  B2 C7                mov       dl, 0xc7
0x0000000000002191:  EE                   out       dx, al
0x0000000000002192:  EC                   in        al, dx
0x0000000000002193:  B2 C9                mov       dl, 0xc9
0x0000000000002195:  EC                   in        al, dx
0x0000000000002196:  3C 3F                cmp       al, 0x3f
0x0000000000002198:  74 0E                je        0x21a8
0x000000000000219a:  86 E0                xchg      al, ah
0x000000000000219c:  EC                   in        al, dx
0x000000000000219d:  86 E0                xchg      al, ah
0x000000000000219f:  E8 D7 00             call      0x2279
0x00000000000021a2:  26 88 01             mov       byte ptr es:[bx + di], al
0x00000000000021a5:  43                   inc       bx
0x00000000000021a6:  EB ED                jmp       0x2195
0x00000000000021a8:  9D                   popf      
0x00000000000021a9:  33 DB                xor       bx, bx
0x00000000000021ab:  B9 01 00             mov       cx, 1
0x00000000000021ae:  BE E5 20             mov       si, 0x20e5
0x00000000000021b1:  03 D9                add       bx, cx
0x00000000000021b3:  2E 8A 14             mov       dl, byte ptr cs:[si]
0x00000000000021b6:  2E 8A 44 01          mov       al, byte ptr cs:[si + 1]
0x00000000000021ba:  26 8A 21             mov       ah, byte ptr es:[bx + di]
0x00000000000021bd:  EF                   out       dx, ax
0x00000000000021be:  4B                   dec       bx
0x00000000000021bf:  83 EE 04             sub       si, 4
0x00000000000021c2:  E2 EF                loop      0x21b3
0x00000000000021c4:  E8 3A 01             call      0x2301
0x00000000000021c7:  EF                   out       dx, ax
0x00000000000021c8:  B2 C2                mov       dl, 0xc2
0x00000000000021ca:  26 8A 05             mov       al, byte ptr es:[di]
0x00000000000021cd:  EE                   out       dx, al
0x00000000000021ce:  BB 4F 00             mov       bx, 0x4f
0x00000000000021d1:  C3                   ret       
0x00000000000021d2:  E8 A1 FF             call      0x2176
0x00000000000021d5:  0A C0                or        al, al
0x00000000000021d7:  74 14                je        0x21ed
0x00000000000021d9:  A8 01                test      al, 1
0x00000000000021db:  75 08                jne       0x21e5
0x00000000000021dd:  E8 A1 FF             call      0x2181
0x00000000000021e0:  E8 A6 FF             call      0x2189
0x00000000000021e3:  EB 04                jmp       0x21e9
0x00000000000021e5:  E8 19 01             call      0x2301
0x00000000000021e8:  EF                   out       dx, ax
0x00000000000021e9:  E8 4A 01             call      0x2336
0x00000000000021ec:  EE                   out       dx, al
0x00000000000021ed:  BB 4F 00             mov       bx, 0x4f
0x00000000000021f0:  C3                   ret       
0x00000000000021f1:  E8 82 FF             call      0x2176
0x00000000000021f4:  0A C0                or        al, al
0x00000000000021f6:  74 07                je        0x21ff
0x00000000000021f8:  A8 01                test      al, 1
0x00000000000021fa:  75 10                jne       0x220c
0x00000000000021fc:  E8 D3 FF             call      0x21d2
0x00000000000021ff:  E8 34 01             call      0x2336
0x0000000000002202:  0C 02                or        al, 2
0x0000000000002204:  EE                   out       dx, al
0x0000000000002205:  E8 F9 00             call      0x2301
0x0000000000002208:  80 CC 01             or        ah, 1
0x000000000000220b:  EF                   out       dx, ax
0x000000000000220c:  BB 4F 00             mov       bx, 0x4f
0x000000000000220f:  C3                   ret       
0x0000000000002210:  E8 63 FF             call      0x2176
0x0000000000002213:  0A C0                or        al, al
0x0000000000002215:  74 0B                je        0x2222
0x0000000000002217:  A8 04                test      al, 4
0x0000000000002219:  75 13                jne       0x222e
0x000000000000221b:  A8 02                test      al, 2
0x000000000000221d:  75 1C                jne       0x223b
0x000000000000221f:  E8 B0 FF             call      0x21d2
0x0000000000002222:  E8 1A 00             call      0x223f
0x0000000000002225:  B9 01 00             mov       cx, 1
0x0000000000002228:  BE E5 20             mov       si, 0x20e5
0x000000000000222b:  E8 5A 00             call      0x2288
0x000000000000222e:  E8 D0 00             call      0x2301
0x0000000000002231:  80 CC 02             or        ah, 2
0x0000000000002234:  EF                   out       dx, ax
0x0000000000002235:  E8 FE 00             call      0x2336
0x0000000000002238:  0C 04                or        al, 4
0x000000000000223a:  EE                   out       dx, al
0x000000000000223b:  BB 4F 00             mov       bx, 0x4f
0x000000000000223e:  C3                   ret       
0x000000000000223f:  BA CC 03             mov       dx, 0x3cc
0x0000000000002242:  EC                   in        al, dx
0x0000000000002243:  E8 39 00             call      0x227f
0x0000000000002246:  26 89 05             mov       word ptr es:[di], ax
0x0000000000002249:  C3                   ret       
0x000000000000224a:  E8 29 FF             call      0x2176
0x000000000000224d:  A8 04                test      al, 4
0x000000000000224f:  75 24                jne       0x2275
0x0000000000002251:  0A C0                or        al, al
0x0000000000002253:  74 07                je        0x225c
0x0000000000002255:  A8 02                test      al, 2
0x0000000000002257:  75 0F                jne       0x2268
0x0000000000002259:  E8 76 FF             call      0x21d2
0x000000000000225c:  E8 E0 FF             call      0x223f
0x000000000000225f:  B9 01 00             mov       cx, 1
0x0000000000002262:  BE E5 20             mov       si, 0x20e5
0x0000000000002265:  E8 20 00             call      0x2288
0x0000000000002268:  E8 96 00             call      0x2301
0x000000000000226b:  80 CC 04             or        ah, 4
0x000000000000226e:  EF                   out       dx, ax
0x000000000000226f:  E8 C4 00             call      0x2336
0x0000000000002272:  0C 06                or        al, 6
0x0000000000002274:  EE                   out       dx, al
0x0000000000002275:  BB 4F 00             mov       bx, 0x4f
0x0000000000002278:  C3                   ret       
0x0000000000002279:  C0 E4 04             shl       ah, 4
0x000000000000227c:  0A C4                or        al, ah
0x000000000000227e:  C3                   ret       
0x000000000000227f:  8A E0                mov       ah, al
0x0000000000002281:  25 0F F0             and       ax, 0xf00f
0x0000000000002284:  C0 EC 04             shr       ah, 4
0x0000000000002287:  C3                   ret       
0x0000000000002288:  BB 02 00             mov       bx, 2
0x000000000000228b:  2E 8A 14             mov       dl, byte ptr cs:[si]
0x000000000000228e:  2E 8A 44 01          mov       al, byte ptr cs:[si + 1]
0x0000000000002292:  EE                   out       dx, al
0x0000000000002293:  42                   inc       dx
0x0000000000002294:  EC                   in        al, dx
0x0000000000002295:  E8 E7 FF             call      0x227f
0x0000000000002298:  26 89 01             mov       word ptr es:[bx + di], ax
0x000000000000229b:  EC                   in        al, dx
0x000000000000229c:  8A E0                mov       ah, al
0x000000000000229e:  2E 8A 44 02          mov       al, byte ptr cs:[si + 2]
0x00000000000022a2:  22 E0                and       ah, al
0x00000000000022a4:  2E 8A 44 03          mov       al, byte ptr cs:[si + 3]
0x00000000000022a8:  0A C4                or        al, ah
0x00000000000022aa:  EE                   out       dx, al
0x00000000000022ab:  83 C6 04             add       si, 4
0x00000000000022ae:  83 C3 02             add       bx, 2
0x00000000000022b1:  E2 D8                loop      0x228b
0x00000000000022b3:  B0 FF                mov       al, 0xff
0x00000000000022b5:  26 88 01             mov       byte ptr es:[bx + di], al
0x00000000000022b8:  9C                   pushf     
0x00000000000022b9:  FA                   cli       
0x00000000000022ba:  E8 50 00             call      0x230d
0x00000000000022bd:  B0 0E                mov       al, 0xe
0x00000000000022bf:  B2 CE                mov       dl, 0xce
0x00000000000022c1:  EE                   out       dx, al
0x00000000000022c2:  42                   inc       dx
0x00000000000022c3:  EC                   in        al, dx
0x00000000000022c4:  50                   push      ax
0x00000000000022c5:  24 F9                and       al, 0xf9
0x00000000000022c7:  EE                   out       dx, al
0x00000000000022c8:  B0 03                mov       al, 3
0x00000000000022ca:  B2 C8                mov       dl, 0xc8
0x00000000000022cc:  EE                   out       dx, al
0x00000000000022cd:  B2 C9                mov       dl, 0xc9
0x00000000000022cf:  33 DB                xor       bx, bx
0x00000000000022d1:  26 8A 01             mov       al, byte ptr es:[bx + di]
0x00000000000022d4:  3C FF                cmp       al, 0xff
0x00000000000022d6:  74 04                je        0x22dc
0x00000000000022d8:  EE                   out       dx, al
0x00000000000022d9:  43                   inc       bx
0x00000000000022da:  EB F5                jmp       0x22d1
0x00000000000022dc:  EE                   out       dx, al
0x00000000000022dd:  EE                   out       dx, al
0x00000000000022de:  EE                   out       dx, al
0x00000000000022df:  58                   pop       ax
0x00000000000022e0:  B4 0E                mov       ah, 0xe
0x00000000000022e2:  86 E0                xchg      al, ah
0x00000000000022e4:  B2 CE                mov       dl, 0xce
0x00000000000022e6:  EF                   out       dx, ax
0x00000000000022e7:  E8 3F 00             call      0x2329
0x00000000000022ea:  9D                   popf      
0x00000000000022eb:  C3                   ret       
0x00000000000022ec:  E8 87 FE             call      0x2176
0x00000000000022ef:  8A F8                mov       bh, al
0x00000000000022f1:  B8 4F 00             mov       ax, 0x4f
0x00000000000022f4:  89 5E 0E             mov       word ptr [bp + 0xe], bx
0x00000000000022f7:  C3                   ret       
0x00000000000022f8:  BA C4 03             mov       dx, 0x3c4
0x00000000000022fb:  B0 12                mov       al, 0x12
0x00000000000022fd:  EE                   out       dx, al
0x00000000000022fe:  42                   inc       dx
0x00000000000022ff:  EC                   in        al, dx
0x0000000000002300:  C3                   ret       
0x0000000000002301:  BA C4 03             mov       dx, 0x3c4
0x0000000000002304:  B0 14                mov       al, 0x14
0x0000000000002306:  E8 48 E8             call      0xb51
0x0000000000002309:  80 E4 F8             and       ah, 0xf8
0x000000000000230c:  C3                   ret       
0x000000000000230d:  B2 C4                mov       dl, 0xc4
0x000000000000230f:  B0 0B                mov       al, 0xb
0x0000000000002311:  E8 3D E8             call      0xb51
0x0000000000002314:  8A EC                mov       ch, ah
0x0000000000002316:  B4 4A                mov       ah, 0x4a
0x0000000000002318:  EF                   out       dx, ax
0x0000000000002319:  B0 1B                mov       al, 0x1b
0x000000000000231b:  E8 33 E8             call      0xb51
0x000000000000231e:  8A CC                mov       cl, ah
0x0000000000002320:  B4 2B                mov       ah, 0x2b
0x0000000000002322:  EF                   out       dx, ax
0x0000000000002323:  B3 01                mov       bl, 1
0x0000000000002325:  E8 06 E8             call      0xb2e
0x0000000000002328:  C3                   ret       
0x0000000000002329:  B2 C4                mov       dl, 0xc4
0x000000000000232b:  B0 0B                mov       al, 0xb
0x000000000000232d:  8A E5                mov       ah, ch
0x000000000000232f:  EF                   out       dx, ax
0x0000000000002330:  B0 1B                mov       al, 0x1b
0x0000000000002332:  8A E1                mov       ah, cl
0x0000000000002334:  EF                   out       dx, ax
0x0000000000002335:  C3                   ret       
0x0000000000002336:  B0 0E                mov       al, 0xe
0x0000000000002338:  BA CE 03             mov       dx, 0x3ce
0x000000000000233b:  EE                   out       dx, al
0x000000000000233c:  42                   inc       dx
0x000000000000233d:  EC                   in        al, dx
0x000000000000233e:  24 F9                and       al, 0xf9
0x0000000000002340:  C3                   ret       
0x0000000000002341:  9C                   pushf     
0x0000000000002342:  0E                   push      cs
0x0000000000002343:  E8 BB 03             call      0x2701
0x0000000000002346:  C3                   ret       

db  0000 0000 00  A0 FA


0x000000000000234e:  50                   push       ax
0x000000000000234f:  53                   push       bx
0x0000000000002350:  51                   push       cx
0x0000000000002351:  52                   push       dx
0x0000000000002352:  56                   push       si
0x0000000000002353:  57                   push       di
0x0000000000002354:  55                   push       bp
0x0000000000002355:  06                   push       es
0x0000000000002356:  1E                   push       ds
0x0000000000002357:  FC                   cld        
0x0000000000002358:  8B EC                mov        bp, sp
0x000000000000235a:  C7 46 04 00 00       mov        word ptr [bp + 4], 0
0x000000000000235f:  2E 8E 1E 47 23       mov        ds, word ptr cs:[0x2347]
0x0000000000002364:  E8 0D 03             call       0x2674
0x0000000000002367:  B8 01 12             mov        ax, 0x1201
0x000000000000236a:  B3 32                mov        bl, 0x32
0x000000000000236c:  CD 10                int        0x10
0x000000000000236e:  E8 15 DD             call       0x86
0x0000000000002371:  BA C4 03             mov        dx, 0x3c4
0x0000000000002374:  B8 16 58             mov        ax, 0x5816
0x0000000000002377:  EF                   out        dx, ax
0x0000000000002378:  E8 CA EA             call       0xe45
0x000000000000237b:  BA C2 03             mov        dx, 0x3c2
0x000000000000237e:  B0 23                mov        al, 0x23
0x0000000000002380:  EE                   out        dx, al
0x0000000000002381:  BE 15 0E             mov        si, 0xe15
0x0000000000002384:  83 C6 02             add        si, 2
0x0000000000002387:  B9 06 00             mov        cx, 6
0x000000000000238a:  8C C8                mov        ax, cs
0x000000000000238c:  2E 89 04             mov        word ptr cs:[si], ax
0x000000000000238f:  83 C6 04             add        si, 4
0x0000000000002392:  E2 F8                loop       0x238c
0x0000000000002394:  32 C0                xor        al, al
0x0000000000002396:  A2 49 04             mov        byte ptr [0x449], al
0x0000000000002399:  C6 06 87 04 60       mov        byte ptr [0x487], 0x60
0x000000000000239e:  C6 06 89 04 00       mov        byte ptr [0x489], 0
0x00000000000023a3:  E8 28 02             call       0x25ce
0x00000000000023a6:  E8 E8 01             call       0x2591
0x00000000000023a9:  B8 03 09             mov        ax, 0x903
0x00000000000023ac:  88 26 88 04          mov        byte ptr [0x488], ah
0x00000000000023b0:  32 E4                xor        ah, ah
0x00000000000023b2:  CD 10                int        0x10
0x00000000000023b4:  E8 85 02             call       0x263c
0x00000000000023b7:  80 0E 89 04 10       or         byte ptr [0x489], 0x10
0x00000000000023bc:  F6 06 89 04 01       test       byte ptr [0x489], 1
0x00000000000023c1:  75 2F                jne        0x23f2
0x00000000000023c3:  A1 10 04             mov        ax, word ptr [0x410]
0x00000000000023c6:  50                   push       ax
0x00000000000023c7:  B3 03                mov        bl, 3
0x00000000000023c9:  B8 07 30             mov        ax, 0x3007
0x00000000000023cc:  F6 06 87 04 02       test       byte ptr [0x487], 2
0x00000000000023d1:  74 05                je         0x23d8
0x00000000000023d3:  B8 03 20             mov        ax, 0x2003
0x00000000000023d6:  B3 07                mov        bl, 7
0x00000000000023d8:  80 26 10 04 CF       and        byte ptr [0x410], 0xcf
0x00000000000023dd:  08 26 10 04          or         byte ptr [0x410], ah
0x00000000000023e1:  32 E4                xor        ah, ah
0x00000000000023e3:  CD 42                int        0x42
0x00000000000023e5:  58                   pop        ax
0x00000000000023e6:  A3 10 04             mov        word ptr [0x410], ax
0x00000000000023e9:  8A C3                mov        al, bl
0x00000000000023eb:  32 E4                xor        ah, ah
0x00000000000023ed:  CD 10                int        0x10
0x00000000000023ef:  E8 4A 02             call       0x263c
0x00000000000023f2:  B0 F0                mov        al, 0xf0
0x00000000000023f4:  08 06 88 04          or         byte ptr [0x488], al
0x00000000000023f8:  B0 0E                mov        al, 0xe
0x00000000000023fa:  1E                   push       ds
0x00000000000023fb:  E8 A5 E9             call       0xda3
0x00000000000023fe:  F8                   clc        
0x00000000000023ff:  E8 CF 29             call       0x4dd1
0x0000000000002402:  1F                   pop        ds
0x0000000000002403:  E8 8C 29             call       0x4d92
0x0000000000002406:  B8 00 A0             mov        ax, 0xa000
0x0000000000002409:  8E C0                mov        es, ax
0x000000000000240b:  E8 CA E0             call       0x4d8
0x000000000000240e:  75 04                jne        0x2414
0x0000000000002410:  32 D2                xor        dl, dl
0x0000000000002412:  EB 02                jmp        0x2416
0x0000000000002414:  B2 03                mov        dl, 3
0x0000000000002416:  52                   push       dx
0x0000000000002417:  B0 03                mov        al, 3
0x0000000000002419:  1E                   push       ds
0x000000000000241a:  E8 86 E9             call       0xda3
0x000000000000241d:  F8                   clc        
0x000000000000241e:  E8 B0 29             call       0x4dd1
0x0000000000002421:  1F                   pop        ds
0x0000000000002422:  5A                   pop        dx
0x0000000000002423:  0A D2                or         dl, dl
0x0000000000002425:  75 02                jne        0x2429
0x0000000000002427:  EB 0A                jmp        0x2433
0x0000000000002429:  B0 03                mov        al, 3
0x000000000000242b:  E8 B9 27             call       0x4be7
0x000000000000242e:  C7 46 04 01 00       mov        word ptr [bp + 4], 1
0x0000000000002433:  32 C0                xor        al, al
0x0000000000002435:  A2 8A 04             mov        byte ptr [0x48a], al
0x0000000000002438:  E8 68 DC             call       0xa3
0x000000000000243b:  F6 06 89 04 01       test       byte ptr [0x489], 1
0x0000000000002440:  75 62                jne        0x24a4
0x0000000000002442:  B8 00 B8             mov        ax, 0xb800
0x0000000000002445:  BE 00 20             mov        si, 0x2000
0x0000000000002448:  BA DA 03             mov        dx, 0x3da
0x000000000000244b:  F6 06 87 04 02       test       byte ptr [0x487], 2
0x0000000000002450:  74 07                je         0x2459
0x0000000000002452:  B4 B0                mov        ah, 0xb0
0x0000000000002454:  BE 00 08             mov        si, 0x800
0x0000000000002457:  B2 BA                mov        dl, 0xba
0x0000000000002459:  8E C0                mov        es, ax
0x000000000000245b:  8B CE                mov        cx, si
0x000000000000245d:  33 FF                xor        di, di
0x000000000000245f:  B8 AB 54             mov        ax, 0x54ab
0x0000000000002462:  AB                   stosw      word ptr es:[di], ax
0x0000000000002463:  49                   dec        cx
0x0000000000002464:  8B F9                mov        di, cx
0x0000000000002466:  03 F9                add        di, cx
0x0000000000002468:  86 C4                xchg       ah, al
0x000000000000246a:  AB                   stosw      word ptr es:[di], ax
0x000000000000246b:  33 FF                xor        di, di
0x000000000000246d:  26 8B 05             mov        ax, word ptr es:[di]
0x0000000000002470:  8B F9                mov        di, cx
0x0000000000002472:  03 F9                add        di, cx
0x0000000000002474:  26 03 05             add        ax, word ptr es:[di]
0x0000000000002477:  40                   inc        ax
0x0000000000002478:  75 2A                jne        0x24a4
0x000000000000247a:  33 DB                xor        bx, bx
0x000000000000247c:  81 3E 72 04 34 12    cmp        word ptr [0x472], 0x1234
0x0000000000002482:  74 01                je         0x2485
0x0000000000002484:  4B                   dec        bx
0x0000000000002485:  33 FF                xor        di, di
0x0000000000002487:  8B C3                mov        ax, bx
0x0000000000002489:  8B CE                mov        cx, si
0x000000000000248b:  F3 AB                rep stosw  word ptr es:[di], ax
0x000000000000248d:  33 FF                xor        di, di
0x000000000000248f:  8B CE                mov        cx, si
0x0000000000002491:  F3 AF                repe scasw ax, word ptr es:[di]
0x0000000000002493:  75 05                jne        0x249a
0x0000000000002495:  43                   inc        bx
0x0000000000002496:  74 ED                je         0x2485
0x0000000000002498:  EB 0A                jmp        0x24a4
0x000000000000249a:  B0 02                mov        al, 2
0x000000000000249c:  E8 48 27             call       0x4be7
0x000000000000249f:  C7 46 04 01 00       mov        word ptr [bp + 4], 1
0x00000000000024a4:  E8 19 00             call       0x24c0
0x00000000000024a7:  80 3E 8A 04 00       cmp        byte ptr [0x48a], 0
0x00000000000024ac:  75 03                jne        0x24b1
0x00000000000024ae:  E8 98 00             call       0x2549
0x00000000000024b1:  E8 24 2D             call       0x51d8
0x00000000000024b4:  8B E5                mov        sp, bp
0x00000000000024b6:  1F                   pop        ds
0x00000000000024b7:  07                   pop        es
0x00000000000024b8:  5D                   pop        bp
0x00000000000024b9:  5F                   pop        di
0x00000000000024ba:  5E                   pop        si
0x00000000000024bb:  5A                   pop        dx
0x00000000000024bc:  59                   pop        cx
0x00000000000024bd:  5B                   pop        bx
0x00000000000024be:  58                   pop        ax
0x00000000000024bf:  CB                   retf       
0x00000000000024c0:  F6 06 89 04 01       test       byte ptr [0x489], 1
0x00000000000024c5:  75 28                jne        0x24ef
0x00000000000024c7:  A1 10 04             mov        ax, word ptr [0x410]
0x00000000000024ca:  50                   push       ax
0x00000000000024cb:  B3 03                mov        bl, 3
0x00000000000024cd:  B8 07 30             mov        ax, 0x3007
0x00000000000024d0:  F6 06 87 04 02       test       byte ptr [0x487], 2
0x00000000000024d5:  74 05                je         0x24dc
0x00000000000024d7:  B8 03 20             mov        ax, 0x2003
0x00000000000024da:  B3 07                mov        bl, 7
0x00000000000024dc:  80 26 10 04 CF       and        byte ptr [0x410], 0xcf
0x00000000000024e1:  08 26 10 04          or         byte ptr [0x410], ah
0x00000000000024e5:  32 E4                xor        ah, ah
0x00000000000024e7:  CD 42                int        0x42
0x00000000000024e9:  58                   pop        ax
0x00000000000024ea:  A3 10 04             mov        word ptr [0x410], ax
0x00000000000024ed:  EB 1A                jmp        0x2509
0x00000000000024ef:  F6 06 89 04 04       test       byte ptr [0x489], 4
0x00000000000024f4:  75 0E                jne        0x2504
0x00000000000024f6:  F6 06 87 04 08       test       byte ptr [0x487], 8
0x00000000000024fb:  75 07                jne        0x2504
0x00000000000024fd:  80 26 87 04 FD       and        byte ptr [0x487], 0xfd
0x0000000000002502:  EB 05                jmp        0x2509
0x0000000000002504:  80 0E 87 04 02       or         byte ptr [0x487], 2
0x0000000000002509:  B8 09 20             mov        ax, 0x2009
0x000000000000250c:  B3 03                mov        bl, 3
0x000000000000250e:  F6 06 87 04 02       test       byte ptr [0x487], 2
0x0000000000002513:  74 05                je         0x251a
0x0000000000002515:  B8 0B 30             mov        ax, 0x300b
0x0000000000002518:  B3 07                mov        bl, 7
0x000000000000251a:  80 26 88 04 F0       and        byte ptr [0x488], 0xf0
0x000000000000251f:  08 06 88 04          or         byte ptr [0x488], al
0x0000000000002523:  80 26 10 04 CF       and        byte ptr [0x410], 0xcf
0x0000000000002528:  08 26 10 04          or         byte ptr [0x410], ah
0x000000000000252c:  8A 26 89 04          mov        ah, byte ptr [0x489]
0x0000000000002530:  80 E4 01             and        ah, 1
0x0000000000002533:  80 26 89 04 FE       and        byte ptr [0x489], 0xfe
0x0000000000002538:  50                   push       ax
0x0000000000002539:  32 E4                xor        ah, ah
0x000000000000253b:  8A C3                mov        al, bl
0x000000000000253d:  CD 10                int        0x10
0x000000000000253f:  58                   pop        ax
0x0000000000002540:  08 26 89 04          or         byte ptr [0x489], ah
0x0000000000002544:  C3                   ret        
0x0000000000002545:  0C 0B                or         al, 0xb
0x0000000000002547:  0E                   push       cs
0x0000000000002548:  0D A0 87             or         ax, 0x87a0
0x000000000000254b:  04 24                add        al, 0x24
0x000000000000254d:  02 8A 26 89          add        cl, byte ptr [bp + si - 0x76da]
0x0000000000002551:  04 80                add        al, 0x80
0x0000000000002553:  E4 01                in         al, 1
0x0000000000002555:  0A C4                or         al, ah
0x0000000000002557:  32 E4                xor        ah, ah
0x0000000000002559:  8B D8                mov        bx, ax
0x000000000000255b:  2E 8A 87 45 25       mov        al, byte ptr cs:[bx + 0x2545]
0x0000000000002560:  A2 8A 04             mov        byte ptr [0x48a], al
0x0000000000002563:  C3                   ret        
0x0000000000002564:  B3 AA                mov        bl, 0xaa
0x0000000000002566:  8A FB                mov        bh, bl
0x0000000000002568:  80 E7 0F             and        bh, 0xf
0x000000000000256b:  B0 0E                mov        al, 0xe
0x000000000000256d:  8A E3                mov        ah, bl
0x000000000000256f:  EF                   out        dx, ax
0x0000000000002570:  FE C0                inc        al
0x0000000000002572:  EF                   out        dx, ax
0x0000000000002573:  B0 0E                mov        al, 0xe
0x0000000000002575:  E8 1E 26             call       0x4b96
0x0000000000002578:  80 E4 0F             and        ah, 0xf
0x000000000000257b:  3A E7                cmp        ah, bh
0x000000000000257d:  75 11                jne        0x2590
0x000000000000257f:  E8 14 26             call       0x4b96
0x0000000000002582:  80 E4 0F             and        ah, 0xf
0x0000000000002585:  3A E7                cmp        ah, bh
0x0000000000002587:  75 07                jne        0x2590
0x0000000000002589:  80 EB 55             sub        bl, 0x55
0x000000000000258c:  73 D8                jae        0x2566
0x000000000000258e:  32 DB                xor        bl, bl
0x0000000000002590:  C3                   ret        
0x0000000000002591:  50                   push       ax
0x0000000000002592:  BA B4 03             mov        dx, 0x3b4
0x0000000000002595:  E8 CC FF             call       0x2564
0x0000000000002598:  74 1E                je         0x25b8
0x000000000000259a:  BA C2 03             mov        dx, 0x3c2
0x000000000000259d:  B0 23                mov        al, 0x23
0x000000000000259f:  EE                   out        dx, al
0x00000000000025a0:  BA D4 03             mov        dx, 0x3d4
0x00000000000025a3:  89 16 63 04          mov        word ptr [0x463], dx
0x00000000000025a7:  80 26 10 04 CF       and        byte ptr [0x410], 0xcf
0x00000000000025ac:  80 0E 10 04 20       or         byte ptr [0x410], 0x20
0x00000000000025b1:  80 0E 89 04 01       or         byte ptr [0x489], 1
0x00000000000025b6:  58                   pop        ax
0x00000000000025b7:  C3                   ret        
0x00000000000025b8:  80 26 10 04 CF       and        byte ptr [0x410], 0xcf
0x00000000000025bd:  80 0E 10 04 20       or         byte ptr [0x410], 0x20
0x00000000000025c2:  BA D4 03             mov        dx, 0x3d4
0x00000000000025c5:  89 16 63 04          mov        word ptr [0x463], dx
0x00000000000025c9:  E8 B4 DA             call       0x80
0x00000000000025cc:  58                   pop        ax
0x00000000000025cd:  C3                   ret        
0x00000000000025ce:  FA                   cli        
0x00000000000025cf:  2E 8E 06 49 23       mov        es, word ptr cs:[0x2349]
0x00000000000025d4:  BB 00 F0             mov        bx, 0xf000
0x00000000000025d7:  BF 08 01             mov        di, 0x108
0x00000000000025da:  B8 65 F0             mov        ax, 0xf065
0x00000000000025dd:  E8 57 00             call       0x2637
0x00000000000025e0:  8C CB                mov        bx, cs
0x00000000000025e2:  BF B4 01             mov        di, 0x1b4
0x00000000000025e5:  B8 00 27             mov        ax, 0x2700
0x00000000000025e8:  E8 4C 00             call       0x2637
0x00000000000025eb:  BF 40 00             mov        di, 0x40
0x00000000000025ee:  B8 00 27             mov        ax, 0x2700
0x00000000000025f1:  E8 43 00             call       0x2637
0x00000000000025f4:  B8 80 12             mov        ax, 0x1280
0x00000000000025f7:  B3 35                mov        bl, 0x35
0x00000000000025f9:  CD 42                int        0x42
0x00000000000025fb:  8C CB                mov        bx, cs
0x00000000000025fd:  F6 06 89 04 40       test       byte ptr [0x489], 0x40
0x0000000000002602:  74 0E                je         0x2612
0x0000000000002604:  BF 40 00             mov        di, 0x40
0x0000000000002607:  B8 FC 26             mov        ax, 0x26fc
0x000000000000260a:  80 26 89 04 BF       and        byte ptr [0x489], 0xbf
0x000000000000260f:  E8 25 00             call       0x2637
0x0000000000002612:  FA                   cli        
0x0000000000002613:  2E 8E 06 47 23       mov        es, word ptr cs:[0x2347]
0x0000000000002618:  E8 73 2C             call       0x528e
0x000000000000261b:  89 3E A8 04          mov        word ptr [0x4a8], di
0x000000000000261f:  8C 0E AA 04          mov        word ptr [0x4aa], cs
0x0000000000002623:  2E 8E 06 49 23       mov        es, word ptr cs:[0x2349]
0x0000000000002628:  BF 7C 00             mov        di, 0x7c
0x000000000000262b:  B8 87 5C             mov        ax, 0x5c87
0x000000000000262e:  E8 06 00             call       0x2637
0x0000000000002631:  BF 0C 01             mov        di, 0x10c
0x0000000000002634:  B8 87 58             mov        ax, 0x5887
0x0000000000002637:  AB                   stosw      word ptr es:[di], ax
0x0000000000002638:  8B C3                mov        ax, bx
0x000000000000263a:  AB                   stosw      word ptr es:[di], ax
0x000000000000263b:  C3                   ret        
0x000000000000263c:  E8 07 27             call       0x4d46
0x000000000000263f:  52                   push       dx
0x0000000000002640:  BA D8 03             mov        dx, 0x3d8
0x0000000000002643:  32 C0                xor        al, al
0x0000000000002645:  EE                   out        dx, al
0x0000000000002646:  5A                   pop        dx
0x0000000000002647:  C3                   ret        
0x0000000000002648:  B8 02 00             mov        ax, 2
0x000000000000264b:  BA CE 03             mov        dx, 0x3ce
0x000000000000264e:  EF                   out        dx, ax
0x000000000000264f:  B8 55 AA             mov        ax, 0xaa55
0x0000000000002652:  EB 02                jmp        0x2656
0x0000000000002654:  33 C0                xor        ax, ax
0x0000000000002656:  33 FF                xor        di, di
0x0000000000002658:  8B CE                mov        cx, si
0x000000000000265a:  F3 AB                rep stosw  word ptr es:[di], ax
0x000000000000265c:  0B C0                or         ax, ax
0x000000000000265e:  74 0F                je         0x266f
0x0000000000002660:  86 E0                xchg       al, ah
0x0000000000002662:  8B CE                mov        cx, si
0x0000000000002664:  F3 AF                repe scasw ax, word ptr es:[di]
0x0000000000002666:  75 07                jne        0x266f
0x0000000000002668:  3D 55 AA             cmp        ax, 0xaa55
0x000000000000266b:  74 E7                je         0x2654
0x000000000000266d:  EB E7                jmp        0x2656
0x000000000000266f:  B8 02 FF             mov        ax, 0xff02
0x0000000000002672:  EF                   out        dx, ax
0x0000000000002673:  C3                   ret        
0x0000000000002674:  E8 11 0A             call       0x3088
0x0000000000002677:  74 01                je         0x267a
0x0000000000002679:  C3                   ret        
0x000000000000267a:  E8 97 01             call       0x2814
0x000000000000267d:  72 24                jb         0x26a3
0x000000000000267f:  90                   nop        
0x0000000000002680:  90                   nop        
0x0000000000002681:  83 C3 30             add        bx, 0x30
0x0000000000002684:  BA F8 0C             mov        dx, 0xcf8
0x0000000000002687:  66 8B C3             mov        eax, ebx
0x000000000000268a:  66 EF                out        dx, eax
0x000000000000268c:  B2 FC                mov        dl, 0xfc
0x000000000000268e:  66 ED                in         eax, dx
0x0000000000002690:  66 83 E0 FE          and        eax, 0xfffffffe
0x0000000000002694:  EB 00                jmp        0x2696
0x0000000000002696:  66 EF                out        dx, eax
0x0000000000002698:  B2 F8                mov        dl, 0xf8
0x000000000000269a:  66 B8 00 00 00 00    mov        eax, 0
0x00000000000026a0:  66 EF                out        dx, eax
0x00000000000026a2:  F8                   clc        
0x00000000000026a3:  73 14                jae        0x26b9
0x00000000000026a5:  E8 AE 01             call       0x2856
0x00000000000026a8:  72 0F                jb         0x26b9
0x00000000000026aa:  83 C2 30             add        dx, 0x30
0x00000000000026ad:  EC                   in         al, dx
0x00000000000026ae:  24 FE                and        al, 0xfe
0x00000000000026b0:  EB 00                jmp        0x26b2
0x00000000000026b2:  EE                   out        dx, al
0x00000000000026b3:  BA F8 0C             mov        dx, 0xcf8
0x00000000000026b6:  B0 00                mov        al, 0
0x00000000000026b8:  EE                   out        dx, al
0x00000000000026b9:  C3                   ret 


db C300 0000 0000 0097 28B6 305F 3192 31A7 31C3 3100 324D 32C0 3660 39E8 395E 3CA8 3D77 3E46 3F0C 405E 40A6 4232 45DF 47AB 27AB 27AB 27AB 27AB 27AB 27A2 4885 4916 1687 87CD 6DCF 90FB FC80 FC0E 747D 80FC 0C74 7C80 FC0D 747B 80FC 1D74 79


0x0000000000002716:  50                push ax
0x0000000000002717:  53                push bx
0x0000000000002718:  51                push cx
0x0000000000002719:  52                push dx
0x000000000000271a:  56                push si
0x000000000000271b:  57                push di
0x000000000000271c:  55                push bp
0x000000000000271d:  06                push es
0x000000000000271e:  1E                push ds
0x000000000000271f:  8B EC             mov  bp, sp
0x0000000000002721:  83 EC 04          sub  sp, 4
0x0000000000002724:  50                push ax
0x0000000000002725:  52                push dx
0x0000000000002726:  BA C4 03          mov  dx, 0x3c4
0x0000000000002729:  EC                in   al, dx
0x000000000000272a:  86 E0             xchg al, ah
0x000000000000272c:  80 C2 10          add  dl, 0x10
0x000000000000272f:  EC                in   al, dx
0x0000000000002730:  89 46 FC          mov  word ptr [bp - 4], ax
0x0000000000002733:  80 EA 20          sub  dl, 0x20
0x0000000000002736:  EC                in   al, dx
0x0000000000002737:  86 E0             xchg al, ah
0x0000000000002739:  80 C2 1A          add  dl, 0x1a
0x000000000000273c:  EC                in   al, dx
0x000000000000273d:  89 46 FE          mov  word ptr [bp - 2], ax
0x0000000000002740:  5A                pop  dx
0x0000000000002741:  58                pop  ax
0x0000000000002742:  2E 8E 1E 49 23    mov  ds, word ptr cs:[0x2349]
0x0000000000002747:  8B F0             mov  si, ax
0x0000000000002749:  8A C4             mov  al, ah
0x000000000000274b:  32 E4             xor  ah, ah
0x000000000000274d:  3C 1D             cmp  al, 0x1d
0x000000000000274f:  73 41             jae  0x2792
0x0000000000002751:  D1 E0             shl  ax, 1
0x0000000000002753:  96                xchg ax, si
0x0000000000002754:  2E FF 94 C0 26    call word ptr cs:[si + 0x26c0]
0x0000000000002759:  50                push ax
0x000000000000275a:  52                push dx
0x000000000000275b:  BA CE 03          mov  dx, 0x3ce
0x000000000000275e:  8B 46 FE          mov  ax, word ptr [bp - 2]
0x0000000000002761:  EE                out  dx, al
0x0000000000002762:  80 EA 1A          sub  dl, 0x1a
0x0000000000002765:  86 E0             xchg al, ah
0x0000000000002767:  EE                out  dx, al
0x0000000000002768:  80 C2 20          add  dl, 0x20
0x000000000000276b:  8B 46 FC          mov  ax, word ptr [bp - 4]
0x000000000000276e:  EE                out  dx, al
0x000000000000276f:  80 EA 10          sub  dl, 0x10
0x0000000000002772:  86 E0             xchg al, ah
0x0000000000002774:  EE                out  dx, al
0x0000000000002775:  5A                pop  dx
0x0000000000002776:  58                pop  ax
0x0000000000002777:  83 C4 04          add  sp, 4
0x000000000000277a:  1F                pop  ds
0x000000000000277b:  07                pop  es
0x000000000000277c:  5D                pop  bp
0x000000000000277d:  5F                pop  di
0x000000000000277e:  5E                pop  si
0x000000000000277f:  5A                pop  dx
0x0000000000002780:  59                pop  cx
0x0000000000002781:  5B                pop  bx
0x0000000000002782:  58                pop  ax
0x0000000000002783:  CF                iret 
0x0000000000002784:  E9 BF 17          jmp  0x3f46
0x0000000000002787:  90                nop  
0x0000000000002788:  E9 1D 16          jmp  0x3da8
0x000000000000278b:  90                nop  
0x000000000000278c:  E9 E8 16          jmp  0x3e77
0x000000000000278f:  EB 1B             jmp  0x27ac
0x0000000000002791:  90                nop  
0x0000000000002792:  8B C6             mov  ax, si
0x0000000000002794:  E8 2F F3          call 0x1ac6
0x0000000000002797:  74 C0             je   0x2759
0x0000000000002799:  8B 46 10          mov  ax, word ptr [bp + 0x10]
0x000000000000279c:  8E 5E 00          mov  ds, word ptr [bp]
0x000000000000279f:  55                push bp
0x00000000000027a0:  8B 6E 04          mov  bp, word ptr [bp + 4]
0x00000000000027a3:  CD 42             int  0x42
0x00000000000027a5:  5D                pop  bp
0x00000000000027a6:  89 46 10          mov  word ptr [bp + 0x10], ax
0x00000000000027a9:  EB AE             jmp  0x2759
0x00000000000027ab:  C3                ret  
0x00000000000027ac:  3C AA             cmp  al, 0xaa
0x00000000000027ae:  75 19             jne  0x27c9
0x00000000000027b0:  81 FB EC FD       cmp  bx, 0xfdec
0x00000000000027b4:  75 13             jne  0x27c9
0x00000000000027b6:  B4 08             mov  ah, 8
0x00000000000027b8:  E8 0F 00          call 0x27ca
0x00000000000027bb:  8C CE             mov  si, cs
0x00000000000027bd:  BF 38 00          mov  di, 0x38
0x00000000000027c0:  E8 74 EA          call 0x1237
0x00000000000027c3:  C0 E8 04          shr  al, 4
0x00000000000027c6:  BB DF CE          mov  bx, 0xcedf
0x00000000000027c9:  CF                iret 
0x00000000000027ca:  50                push ax
0x00000000000027cb:  52                push dx
0x00000000000027cc:  BA C4 03          mov  dx, 0x3c4
0x00000000000027cf:  B0 17             mov  al, 0x17
0x00000000000027d1:  EE                out  dx, al
0x00000000000027d2:  42                inc  dx
0x00000000000027d3:  EC                in   al, dx
0x00000000000027d4:  5A                pop  dx
0x00000000000027d5:  24 38             and  al, 0x38
0x00000000000027d7:  3C 38             cmp  al, 0x38
0x00000000000027d9:  74 0A             je   0x27e5
0x00000000000027db:  3C 10             cmp  al, 0x10
0x00000000000027dd:  74 04             je   0x27e3
0x00000000000027df:  3C 30             cmp  al, 0x30
0x00000000000027e1:  75 06             jne  0x27e9
0x00000000000027e3:  58                pop  ax
0x00000000000027e4:  C3                ret  
0x00000000000027e5:  58                pop  ax
0x00000000000027e6:  EB 24             jmp  0x280c
0x00000000000027e8:  90                nop  
0x00000000000027e9:  58                pop  ax
0x00000000000027ea:  66 50             push eax
0x00000000000027ec:  66 53             push ebx
0x00000000000027ee:  66 52             push edx
0x00000000000027f0:  E8 21 00          call 0x2814
0x00000000000027f3:  66 5A             pop  edx
0x00000000000027f5:  66 5B             pop  ebx
0x00000000000027f7:  66 58             pop  eax
0x00000000000027f9:  73 15             jae  0x2810

0x00000000000027fb:  50                      push ax
0x00000000000027fc:  53                      push bx
0x00000000000027fd:  52                      push dx
0x00000000000027fe:  E8 55 00                call 0x2856
0x0000000000002801:  BA F8 0C                mov  dx, 0xcf8
0x0000000000002804:  B0 00                   mov  al, 0
0x0000000000002806:  EE                      out  dx, al
0x0000000000002807:  5A                      pop  dx
0x0000000000002808:  5B                      pop  bx
0x0000000000002809:  58                      pop  ax
0x000000000000280a:  73 04                   jae  0x2810
0x000000000000280c:  80 CC 20                or   ah, 0x20
0x000000000000280f:  C3                      ret  
0x0000000000002810:  80 CC 10                or   ah, 0x10
0x0000000000002813:  C3                      ret  
0x0000000000002814:  66 BB 00 00 00 80       mov  ebx, 0x80000000
0x000000000000281a:  BA F8 0C                mov  dx, 0xcf8
0x000000000000281d:  66 8B C3                mov  eax, ebx
0x0000000000002820:  66 EF                   out  dx, eax
0x0000000000002822:  66 ED                   in   eax, dx
0x0000000000002824:  66 3B C3                cmp  eax, ebx
0x0000000000002827:  75 29                   jne  0x2852
0x0000000000002829:  BA FC 0C                mov  dx, 0xcfc
0x000000000000282c:  66 ED                   in   eax, dx
0x000000000000282e:  66 3D 13 10 A8 00       cmp  eax, 0xa81013
0x0000000000002834:  74 1E                   je   0x2854
0x0000000000002836:  81 C3 00 08             add  bx, 0x800
0x000000000000283a:  81 FB 00 B0             cmp  bx, 0xb000
0x000000000000283e:  75 DA                   jne  0x281a
0x0000000000002840:  2B DB                   sub  bx, bx
0x0000000000002842:  66 81 C3 00 00 01 00    add  ebx, 0x10000
0x0000000000002849:  66 81 FB 00 00 00 81    cmp  ebx, 0x81000000
0x0000000000002850:  75 C8                   jne  0x281a
0x0000000000002852:  F9                      stc  
0x0000000000002853:  C3                      ret  
0x0000000000002854:  F8                      clc  
0x0000000000002855:  C3                      ret  
0x0000000000002856:  BB 00 00                mov  bx, 0
0x0000000000002859:  BA F8 0C                mov  dx, 0xcf8
0x000000000000285c:  B0 F0                   mov  al, 0xf0
0x000000000000285e:  EE                      out  dx, al
0x000000000000285f:  BA FA 0C                mov  dx, 0xcfa
0x0000000000002862:  8B C3                   mov  ax, bx
0x0000000000002864:  C1 E8 04                shr  ax, 4
0x0000000000002867:  EE                      out  dx, al
0x0000000000002868:  2A D2                   sub  dl, dl
0x000000000000286a:  8A F3                   mov  dh, bl
0x000000000000286c:  80 E6 0F                and  dh, 0xf
0x000000000000286f:  80 CE C0                or   dh, 0xc0
0x0000000000002872:  ED                      in   ax, dx
0x0000000000002873:  3D 13 10                cmp  ax, 0x1013
0x0000000000002876:  75 0C                   jne  0x2884
0x0000000000002878:  83 C2 02                add  dx, 2
0x000000000000287b:  ED                      in   ax, dx
0x000000000000287c:  83 EA 02                sub  dx, 2
0x000000000000287f:  3D A8 00                cmp  ax, 0xa8
0x0000000000002882:  74 09                   je   0x288d
0x0000000000002884:  43                      inc  bx
0x0000000000002885:  81 FB 00 10             cmp  bx, 0x1000
0x0000000000002889:  75 D4                   jne  0x285f
0x000000000000288b:  F9                      stc  
0x000000000000288c:  C3                      ret  
0x000000000000288d:  F8                      clc  
0x000000000000288e:  C3                      ret  


2C28 2D29 2A2E 1E29 8AF8 247F E805 E583 FEFF 7501 C390 E8C1 E58C D98E C1B9 0000 8ED9 8BFE 8AE7 8026 8704 7F80 E480 0826 8704 80E7 7F86 F8

0x00000000000028c6:  50                   push ax
0x00000000000028c7:  E8 65 02             call 0x2b2f
0x00000000000028ca:  E8 A8 03             call 0x2c75
0x00000000000028cd:  A2 49 04             mov  byte ptr [0x449], al
0x00000000000028d0:  59                   pop  cx
0x00000000000028d1:  74 09                je   0x28dc
0x00000000000028d3:  24 DF                and  al, 0xdf
0x00000000000028d5:  A2 49 04             mov  byte ptr [0x449], al
0x00000000000028d8:  E8 08 04             call 0x2ce3
0x00000000000028db:  C3                   ret  
0x00000000000028dc:  3A C1                cmp  al, cl
0x00000000000028de:  74 0E                je   0x28ee
0x00000000000028e0:  E8 C0 E4             call 0xda3
0x00000000000028e3:  8C D9                mov  cx, ds
0x00000000000028e5:  8E C1                mov  es, cx
0x00000000000028e7:  B9 00 00             mov  cx, 0
0x00000000000028ea:  8E D9                mov  ds, cx
0x00000000000028ec:  8B FE                mov  di, si
0x00000000000028ee:  80 26 87 04 F3       and  byte ptr [0x487], 0xf3
0x00000000000028f3:  B0 15                mov  al, 0x15
0x00000000000028f5:  E8 62 E2             call 0xb5a
0x00000000000028f8:  50                   push ax
0x00000000000028f9:  A0 49 04             mov  al, byte ptr [0x449]
0x00000000000028fc:  E8 1E 04             call 0x2d1d
0x00000000000028ff:  E8 FD 04             call 0x2dff
0x0000000000002902:  1E                   push ds
0x0000000000002903:  06                   push es
0x0000000000002904:  06                   push es
0x0000000000002905:  1F                   pop  ds
0x0000000000002906:  F8                   clc  
0x0000000000002907:  E8 C7 24             call 0x4dd1
0x000000000000290a:  07                   pop  es
0x000000000000290b:  1F                   pop  ds
0x000000000000290c:  A0 49 04             mov  al, byte ptr [0x449]
0x000000000000290f:  50                   push ax
0x0000000000002910:  3C 13                cmp  al, 0x13
0x0000000000002912:  77 1C                ja   0x2930
0x0000000000002914:  BF E8 06             mov  di, 0x6e8
0x0000000000002917:  B9 03 00             mov  cx, 3
0x000000000000291a:  B0 0B                mov  al, 0xb
0x000000000000291c:  2E 8A 25             mov  ah, byte ptr cs:[di]
0x000000000000291f:  E8 44 E2             call 0xb66
0x0000000000002922:  47                   inc  di
0x0000000000002923:  04 10                add  al, 0x10
0x0000000000002925:  2E 8A 25             mov  ah, byte ptr cs:[di]
0x0000000000002928:  E8 3B E2             call 0xb66
0x000000000000292b:  2C 0F                sub  al, 0xf
0x000000000000292d:  47                   inc  di
0x000000000000292e:  E2 EC                loop 0x291c
0x0000000000002930:  58                   pop  ax
0x0000000000002931:  8B FE                mov  di, si
0x0000000000002933:  3C 12                cmp  al, 0x12
0x0000000000002935:  75 08                jne  0x293f
0x0000000000002937:  E8 38 01             call 0x2a72
0x000000000000293a:  74 03                je   0x293f
0x000000000000293c:  EB 08                jmp  0x2946
0x000000000000293e:  90                   nop  
0x000000000000293f:  3C 13                cmp  al, 0x13
0x0000000000002941:  77 03                ja   0x2946
0x0000000000002943:  BF 00 00             mov  di, 0
0x0000000000002946:  53                   push bx
0x0000000000002947:  1E                   push ds
0x0000000000002948:  06                   push es
0x0000000000002949:  06                   push es
0x000000000000294a:  1F                   pop  ds
0x000000000000294b:  E8 AE E5             call 0xefc
0x000000000000294e:  07                   pop  es
0x000000000000294f:  1F                   pop  ds
0x0000000000002950:  5B                   pop  bx
0x0000000000002951:  50                   push ax
0x0000000000002952:  BA C4 03             mov  dx, 0x3c4
0x0000000000002955:  B0 04                mov  al, 4
0x0000000000002957:  E8 F7 E1             call 0xb51
0x000000000000295a:  F6 C4 08             test ah, 8
0x000000000000295d:  58                   pop  ax
0x000000000000295e:  74 03                je   0x2963
0x0000000000002960:  80 CF 04             or   bh, 4
0x0000000000002963:  8A E7                mov  ah, bh
0x0000000000002965:  53                   push bx
0x0000000000002966:  50                   push ax
0x0000000000002967:  E8 76 25             call 0x4ee0
0x000000000000296a:  58                   pop  ax
0x000000000000296b:  8B 16 63 04          mov  dx, word ptr [0x463]
0x000000000000296f:  A0 49 04             mov  al, byte ptr [0x449]
0x0000000000002972:  3C 04                cmp  al, 4
0x0000000000002974:  72 0D                jb   0x2983
0x0000000000002976:  3C 07                cmp  al, 7
0x0000000000002978:  74 09                je   0x2983
0x000000000000297a:  3C 13                cmp  al, 0x13
0x000000000000297c:  76 35                jbe  0x29b3
0x000000000000297e:  F6 C4 01             test ah, 1
0x0000000000002981:  74 30                je   0x29b3
0x0000000000002983:  E8 34 05             call 0x2eba
0x0000000000002986:  B8 0B 00             mov  ax, 0xb
0x0000000000002989:  BB 08 00             mov  bx, 8
0x000000000000298c:  E8 8F 04             call 0x2e1e
0x000000000000298f:  75 03                jne  0x2994
0x0000000000002991:  E8 AB 04             call 0x2e3f
0x0000000000002994:  BB 10 00             mov  bx, 0x10
0x0000000000002997:  E8 5B 06             call 0x2ff5
0x000000000000299a:  74 2B                je   0x29c7
0x000000000000299c:  26 C4 5F 06          les  bx, ptr es:[bx + 6]
0x00000000000029a0:  8C C0                mov  ax, es
0x00000000000029a2:  0B C3                or   ax, bx
0x00000000000029a4:  74 21                je   0x29c7
0x00000000000029a6:  B8 07 00             mov  ax, 7
0x00000000000029a9:  E8 7A 04             call 0x2e26
0x00000000000029ac:  75 19                jne  0x29c7
0x00000000000029ae:  E8 BD 04             call 0x2e6e
0x00000000000029b1:  EB 14                jmp  0x29c7
0x00000000000029b3:  C7 06 60 04 00 00    mov  word ptr [0x460], 0
0x00000000000029b9:  B8 07 00             mov  ax, 7
0x00000000000029bc:  BB 0C 00             mov  bx, 0xc
0x00000000000029bf:  E8 5C 04             call 0x2e1e
0x00000000000029c2:  75 03                jne  0x29c7
0x00000000000029c4:  E8 23 05             call 0x2eea
0x00000000000029c7:  E8 73 00             call 0x2a3d
0x00000000000029ca:  5B                   pop  bx
0x00000000000029cb:  F6 06 87 04 80       test byte ptr [0x487], 0x80
0x00000000000029d0:  75 0A                jne  0x29dc
0x00000000000029d2:  A1 4C 04             mov  ax, word ptr [0x44c]
0x00000000000029d5:  0B C0                or   ax, ax
0x00000000000029d7:  74 03                je   0x29dc
0x00000000000029d9:  E8 CC 05             call 0x2fa8
0x00000000000029dc:  E8 32 05             call 0x2f11
0x00000000000029df:  E8 51 23             call 0x4d33
0x00000000000029e2:  E8 C0 23             call 0x4da5
0x00000000000029e5:  58                   pop  ax
0x00000000000029e6:  E8 7D E1             call 0xb66
0x00000000000029e9:  E8 9F 00             call 0x2a8b
0x00000000000029ec:  1E                   push ds
0x00000000000029ed:  B8 00 00             mov  ax, 0
0x00000000000029f0:  8E D8                mov  ds, ax
0x00000000000029f2:  8A 3E 49 04          mov  bh, byte ptr [0x449]
0x00000000000029f6:  1F                   pop  ds
0x00000000000029f7:  E8 0C DC             call 0x606
0x00000000000029fa:  75 40                jne  0x2a3c
0x00000000000029fc:  BA C4 03             mov  dx, 0x3c4
0x00000000000029ff:  B0 17                mov  al, 0x17
0x0000000000002a01:  E8 4D E1             call 0xb51
0x0000000000002a04:  80 E4 FB             and  ah, 0xfb
0x0000000000002a07:  EF                   out  dx, ax
0x0000000000002a08:  B0 1F                mov  al, 0x1f
0x0000000000002a0a:  E8 44 E1             call 0xb51
0x0000000000002a0d:  80 E4 3F             and  ah, 0x3f
0x0000000000002a10:  B3 08                mov  bl, 8
0x0000000000002a12:  80 FF 13             cmp  bh, 0x13
0x0000000000002a15:  76 1A                jbe  0x2a31
0x0000000000002a17:  B3 0F                mov  bl, 0xf
0x0000000000002a19:  80 FF 74             cmp  bh, 0x74
0x0000000000002a1c:  74 13                je   0x2a31
0x0000000000002a1e:  80 FF 65             cmp  bh, 0x65
0x0000000000002a21:  74 0E                je   0x2a31
0x0000000000002a23:  80 FF 67             cmp  bh, 0x67
0x0000000000002a26:  74 09                je   0x2a31
0x0000000000002a28:  B3 08                mov  bl, 8
0x0000000000002a2a:  80 FC 20             cmp  ah, 0x20
0x0000000000002a2d:  72 02                jb   0x2a31
0x0000000000002a2f:  B3 06                mov  bl, 6
0x0000000000002a31:  B0 16                mov  al, 0x16
0x0000000000002a33:  E8 1B E1             call 0xb51
0x0000000000002a36:  80 E4 F0             and  ah, 0xf0
0x0000000000002a39:  0A E3                or   ah, bl
0x0000000000002a3b:  EF                   out  dx, ax
0x0000000000002a3c:  C3                   ret  
0x0000000000002a3d:  52                   push dx
0x0000000000002a3e:  50                   push ax
0x0000000000002a3f:  BA C4 03             mov  dx, 0x3c4
0x0000000000002a42:  B0 09                mov  al, 9
0x0000000000002a44:  EE                   out  dx, al
0x0000000000002a45:  42                   inc  dx
0x0000000000002a46:  EC                   in   al, dx
0x0000000000002a47:  A8 02                test al, 2
0x0000000000002a49:  75 24                jne  0x2a6f
0x0000000000002a4b:  1E                   push ds
0x0000000000002a4c:  6A 00                push 0
0x0000000000002a4e:  1F                   pop  ds
0x0000000000002a4f:  A0 49 04             mov  al, byte ptr [0x449]
0x0000000000002a52:  1F                   pop  ds
0x0000000000002a53:  3C 5F                cmp  al, 0x5f
0x0000000000002a55:  74 0B                je   0x2a62
0x0000000000002a57:  3C 5C                cmp  al, 0x5c
0x0000000000002a59:  74 07                je   0x2a62
0x0000000000002a5b:  3C 60                cmp  al, 0x60
0x0000000000002a5d:  74 03                je   0x2a62
0x0000000000002a5f:  EB 0E                jmp  0x2a6f
0x0000000000002a61:  90                   nop  
0x0000000000002a62:  BA CE 03             mov  dx, 0x3ce
0x0000000000002a65:  B0 0B                mov  al, 0xb
0x0000000000002a67:  EE                   out  dx, al
0x0000000000002a68:  42                   inc  dx
0x0000000000002a69:  EC                   in   al, dx
0x0000000000002a6a:  24 DF                and  al, 0xdf
0x0000000000002a6c:  EE                   out  dx, al
0x0000000000002a6d:  EB 00                jmp  0x2a6f
0x0000000000002a6f:  58                   pop  ax
0x0000000000002a70:  5A                   pop  dx
0x0000000000002a71:  C3                   ret  
0x0000000000002a72:  52                   push dx
0x0000000000002a73:  50                   push ax
0x0000000000002a74:  BA C4 03             mov  dx, 0x3c4
0x0000000000002a77:  B0 09                mov  al, 9
0x0000000000002a79:  EE                   out  dx, al
0x0000000000002a7a:  42                   inc  dx
0x0000000000002a7b:  EC                   in   al, dx
0x0000000000002a7c:  A8 01                test al, 1
0x0000000000002a7e:  75 08                jne  0x2a88
0x0000000000002a80:  B0 0A                mov  al, 0xa
0x0000000000002a82:  4A                   dec  dx
0x0000000000002a83:  EE                   out  dx, al
0x0000000000002a84:  42                   inc  dx
0x0000000000002a85:  EC                   in   al, dx
0x0000000000002a86:  A8 01                test al, 1
0x0000000000002a88:  58                   pop  ax
0x0000000000002a89:  5A                   pop  dx
0x0000000000002a8a:  C3                   ret  
0x0000000000002a8b:  E8 FA 05             call 0x3088
0x0000000000002a8e:  74 01                je   0x2a91
0x0000000000002a90:  C3                   ret  
0x0000000000002a91:  E8 3A E1             call 0xbce
0x0000000000002a94:  B0 27                mov  al, 0x27
0x0000000000002a96:  E8 B8 E0             call 0xb51
0x0000000000002a99:  80 E4 FC             and  ah, 0xfc
0x0000000000002a9c:  80 FC A8             cmp  ah, 0xa8
0x0000000000002a9f:  75 EF                jne  0x2a90
0x0000000000002aa1:  B0 25                mov  al, 0x25
0x0000000000002aa3:  E8 AB E0             call 0xb51
0x0000000000002aa6:  80 FC 26             cmp  ah, 0x26
0x0000000000002aa9:  74 0A                je   0x2ab5
0x0000000000002aab:  80 FC 2A             cmp  ah, 0x2a
0x0000000000002aae:  74 05                je   0x2ab5
0x0000000000002ab0:  80 FC 88             cmp  ah, 0x88
0x0000000000002ab3:  75 DB                jne  0x2a90
0x0000000000002ab5:  66 50                push eax
0x0000000000002ab7:  66 53                push ebx
0x0000000000002ab9:  66 52                push edx
0x0000000000002abb:  E8 56 FD             call 0x2814
0x0000000000002abe:  72 41                jb   0x2b01
0x0000000000002ac0:  90                   nop  
0x0000000000002ac1:  90                   nop  
0x0000000000002ac2:  66 53                push ebx
0x0000000000002ac4:  66 83 C3 7D          add  ebx, 0x7d
0x0000000000002ac8:  BA F8 0C             mov  dx, 0xcf8
0x0000000000002acb:  66 8B C3             mov  eax, ebx
0x0000000000002ace:  66 EF                out  dx, eax
0x0000000000002ad0:  B2 FC                mov  dl, 0xfc
0x0000000000002ad2:  66 ED                in   eax, dx
0x0000000000002ad4:  66 83 E0 DF          and  eax, 0xffffffdf
0x0000000000002ad8:  EB 00                jmp  0x2ada
0x0000000000002ada:  66 EF                out  dx, eax
0x0000000000002adc:  66 5B                pop  ebx
0x0000000000002ade:  66 83 C3 40          add  ebx, 0x40
0x0000000000002ae2:  BA F8 0C             mov  dx, 0xcf8
0x0000000000002ae5:  66 8B C3             mov  eax, ebx
0x0000000000002ae8:  66 EF                out  dx, eax
0x0000000000002aea:  B2 FC                mov  dl, 0xfc
0x0000000000002aec:  66 ED                in   eax, dx
0x0000000000002aee:  66 83 E0 FE          and  eax, 0xfffffffe
0x0000000000002af2:  EB 00                jmp  0x2af4
0x0000000000002af4:  66 EF                out  dx, eax
0x0000000000002af6:  B2 F8                mov  dl, 0xf8
0x0000000000002af8:  66 B8 00 00 00 00    mov  eax, 0
0x0000000000002afe:  66 EF                out  dx, eax
0x0000000000002b00:  F8                   clc  
0x0000000000002b01:  66 5A                pop  edx
0x0000000000002b03:  66 5B                pop  ebx
0x0000000000002b05:  66 58                pop  eax
0x0000000000002b07:  73 25                jae  0x2b2e

0x0000000000002b09:  50                   push      ax
0x0000000000002b0a:  53                   push      bx
0x0000000000002b0b:  52                   push      dx
0x0000000000002b0c:  E8 47 FD             call      0x2856
0x0000000000002b0f:  72 1A                jb        0x2b2b
0x0000000000002b11:  52                   push      dx
0x0000000000002b12:  83 C2 7D             add       dx, 0x7d
0x0000000000002b15:  EC                   in        al, dx
0x0000000000002b16:  24 DF                and       al, 0xdf
0x0000000000002b18:  EB 00                jmp       0x2b1a
0x0000000000002b1a:  EE                   out       dx, al
0x0000000000002b1b:  5A                   pop       dx
0x0000000000002b1c:  83 C2 40             add       dx, 0x40
0x0000000000002b1f:  EC                   in        al, dx
0x0000000000002b20:  24 FE                and       al, 0xfe
0x0000000000002b22:  EB 00                jmp       0x2b24
0x0000000000002b24:  EE                   out       dx, al
0x0000000000002b25:  BA F8 0C             mov       dx, 0xcf8
0x0000000000002b28:  B0 00                mov       al, 0
0x0000000000002b2a:  EE                   out       dx, al
0x0000000000002b2b:  5A                   pop       dx
0x0000000000002b2c:  5B                   pop       bx
0x0000000000002b2d:  58                   pop       ax
0x0000000000002b2e:  C3                   ret       
0x0000000000002b2f:  8A 1E 10 04          mov       bl, byte ptr [0x410]
0x0000000000002b33:  80 E3 30             and       bl, 0x30
0x0000000000002b36:  F6 06 89 04 01       test      byte ptr [0x489], 1
0x0000000000002b3b:  74 46                je        0x2b83
0x0000000000002b3d:  38 06 49 04          cmp       byte ptr [0x449], al
0x0000000000002b41:  74 40                je        0x2b83
0x0000000000002b43:  8A 26 88 04          mov       ah, byte ptr [0x488]
0x0000000000002b47:  80 E4 0F             and       ah, 0xf
0x0000000000002b4a:  3C 07                cmp       al, 7
0x0000000000002b4c:  74 73                je        0x2bc1
0x0000000000002b4e:  3C 0F                cmp       al, 0xf
0x0000000000002b50:  74 6F                je        0x2bc1
0x0000000000002b52:  F6 C7 02             test      bh, 2
0x0000000000002b55:  74 6A                je        0x2bc1
0x0000000000002b57:  2E F6 06 59 00 01    test      byte ptr cs:[0x59], 1
0x0000000000002b5d:  74 03                je        0x2b62
0x0000000000002b5f:  E9 92 00             jmp       0x2bf4
0x0000000000002b62:  81 3E 63 04 D4 03    cmp       word ptr [0x463], 0x3d4
0x0000000000002b68:  74 19                je        0x2b83
0x0000000000002b6a:  80 FB 30             cmp       bl, 0x30
0x0000000000002b6d:  74 5C                je        0x2bcb
0x0000000000002b6f:  80 FC 05             cmp       ah, 5
0x0000000000002b72:  76 0F                jbe       0x2b83
0x0000000000002b74:  80 FC 08             cmp       ah, 8
0x0000000000002b77:  76 0F                jbe       0x2b88
0x0000000000002b79:  80 FC 09             cmp       ah, 9
0x0000000000002b7c:  74 0E                je        0x2b8c
0x0000000000002b7e:  80 FC 0B             cmp       ah, 0xb
0x0000000000002b81:  76 01                jbe       0x2b84
0x0000000000002b83:  C3                   ret       
0x0000000000002b84:  B3 48                mov       bl, 0x48
0x0000000000002b86:  EB 06                jmp       0x2b8e
0x0000000000002b88:  B3 8B                mov       bl, 0x8b
0x0000000000002b8a:  EB 02                jmp       0x2b8e
0x0000000000002b8c:  B3 0B                mov       bl, 0xb
0x0000000000002b8e:  80 26 87 04 FD       and       byte ptr [0x487], 0xfd
0x0000000000002b93:  80 26 88 04 F0       and       byte ptr [0x488], 0xf0
0x0000000000002b98:  8A 26 89 04          mov       ah, byte ptr [0x489]
0x0000000000002b9c:  F6 D4                not       ah
0x0000000000002b9e:  80 E4 80             and       ah, 0x80
0x0000000000002ba1:  D0 C4                rol       ah, 1
0x0000000000002ba3:  0A E3                or        ah, bl
0x0000000000002ba5:  08 26 88 04          or        byte ptr [0x488], ah
0x0000000000002ba9:  80 26 89 04 7F       and       byte ptr [0x489], 0x7f
0x0000000000002bae:  2E F6 06 59 00 01    test      byte ptr cs:[0x59], 1
0x0000000000002bb4:  74 CD                je        0x2b83
0x0000000000002bb6:  80 26 10 04 CF       and       byte ptr [0x410], 0xcf
0x0000000000002bbb:  83 0E 10 04 20       or        word ptr [0x410], 0x20
0x0000000000002bc0:  C3                   ret       
0x0000000000002bc1:  2E F6 06 59 00 01    test      byte ptr cs:[0x59], 1
0x0000000000002bc7:  74 06                je        0x2bcf
0x0000000000002bc9:  EB 7E                jmp       0x2c49
0x0000000000002bcb:  B0 07                mov       al, 7
0x0000000000002bcd:  EB B4                jmp       0x2b83
0x0000000000002bcf:  81 3E 63 04 B4 03    cmp       word ptr [0x463], 0x3b4
0x0000000000002bd5:  74 71                je        0x2c48
0x0000000000002bd7:  80 FB 30             cmp       bl, 0x30
0x0000000000002bda:  75 2E                jne       0x2c0a
0x0000000000002bdc:  80 FC 05             cmp       ah, 5
0x0000000000002bdf:  76 2D                jbe       0x2c0e
0x0000000000002be1:  80 FC 08             cmp       ah, 8
0x0000000000002be4:  76 2F                jbe       0x2c15
0x0000000000002be6:  80 FC 09             cmp       ah, 9
0x0000000000002be9:  74 48                je        0x2c33
0x0000000000002beb:  80 FC 0B             cmp       ah, 0xb
0x0000000000002bee:  77 58                ja        0x2c48
0x0000000000002bf0:  B3 08                mov       bl, 8
0x0000000000002bf2:  EB 41                jmp       0x2c35
0x0000000000002bf4:  81 3E 63 04 D4 03    cmp       word ptr [0x463], 0x3d4
0x0000000000002bfa:  74 BA                je        0x2bb6
0x0000000000002bfc:  80 FC 05             cmp       ah, 5
0x0000000000002bff:  76 05                jbe       0x2c06
0x0000000000002c01:  80 FC 08             cmp       ah, 8
0x0000000000002c04:  76 0F                jbe       0x2c15
0x0000000000002c06:  B3 08                mov       bl, 8
0x0000000000002c08:  EB 84                jmp       0x2b8e
0x0000000000002c0a:  B0 00                mov       al, 0
0x0000000000002c0c:  EB 3A                jmp       0x2c48
0x0000000000002c0e:  80 0E 87 04 02       or        byte ptr [0x487], 2
0x0000000000002c13:  EB 33                jmp       0x2c48
0x0000000000002c15:  80 0E 87 04 02       or        byte ptr [0x487], 2
0x0000000000002c1a:  80 0E 89 04 80       or        byte ptr [0x489], 0x80
0x0000000000002c1f:  80 26 88 04 F0       and       byte ptr [0x488], 0xf0
0x0000000000002c24:  80 0E 88 04 0B       or        byte ptr [0x488], 0xb
0x0000000000002c29:  2E F6 06 59 00 01    test      byte ptr cs:[0x59], 1
0x0000000000002c2f:  74 17                je        0x2c48
0x0000000000002c31:  EB 3C                jmp       0x2c6f
0x0000000000002c33:  B3 0B                mov       bl, 0xb
0x0000000000002c35:  80 0E 87 04 02       or        byte ptr [0x487], 2
0x0000000000002c3a:  80 26 89 04 7F       and       byte ptr [0x489], 0x7f
0x0000000000002c3f:  80 26 88 04 F0       and       byte ptr [0x488], 0xf0
0x0000000000002c44:  08 1E 88 04          or        byte ptr [0x488], bl
0x0000000000002c48:  C3                   ret       
0x0000000000002c49:  81 3E 63 04 B4 03    cmp       word ptr [0x463], 0x3b4
0x0000000000002c4f:  74 1E                je        0x2c6f
0x0000000000002c51:  80 FC 05             cmp       ah, 5
0x0000000000002c54:  76 05                jbe       0x2c5b
0x0000000000002c56:  80 FC 08             cmp       ah, 8
0x0000000000002c59:  76 BA                jbe       0x2c15
0x0000000000002c5b:  80 0E 87 04 02       or        byte ptr [0x487], 2
0x0000000000002c60:  80 26 89 04 7F       and       byte ptr [0x489], 0x7f
0x0000000000002c65:  80 26 88 04 F0       and       byte ptr [0x488], 0xf0
0x0000000000002c6a:  80 0E 88 04 0B       or        byte ptr [0x488], 0xb
0x0000000000002c6f:  83 0E 10 04 30       or        word ptr [0x410], 0x30
0x0000000000002c74:  C3                   ret       
0x0000000000002c75:  8A 26 10 04          mov       ah, byte ptr [0x410]
0x0000000000002c79:  80 E4 30             and       ah, 0x30
0x0000000000002c7c:  80 FC 30             cmp       ah, 0x30
0x0000000000002c7f:  75 10                jne       0x2c91
0x0000000000002c81:  F6 06 87 04 02       test      byte ptr [0x487], 2
0x0000000000002c86:  75 44                jne       0x2ccc
0x0000000000002c88:  80 0E 87 04 08       or        byte ptr [0x487], 8
0x0000000000002c8d:  B0 0E                mov       al, 0xe
0x0000000000002c8f:  EB 1A                jmp       0x2cab
0x0000000000002c91:  F6 06 87 04 02       test      byte ptr [0x487], 2
0x0000000000002c96:  74 1E                je        0x2cb6
0x0000000000002c98:  B4 08                mov       ah, 8
0x0000000000002c9a:  3C 02                cmp       al, 2
0x0000000000002c9c:  76 07                jbe       0x2ca5
0x0000000000002c9e:  3C 04                cmp       al, 4
0x0000000000002ca0:  73 03                jae       0x2ca5
0x0000000000002ca2:  80 CC 04             or        ah, 4
0x0000000000002ca5:  08 26 87 04          or        byte ptr [0x487], ah
0x0000000000002ca9:  B0 08                mov       al, 8
0x0000000000002cab:  C6 06 84 04 18       mov       byte ptr [0x484], 0x18
0x0000000000002cb0:  B4 00                mov       ah, 0
0x0000000000002cb2:  A3 85 04             mov       word ptr [0x485], ax
0x0000000000002cb5:  C3                   ret       
0x0000000000002cb6:  3C 0F                cmp       al, 0xf
0x0000000000002cb8:  74 09                je        0x2cc3
0x0000000000002cba:  3C 07                cmp       al, 7
0x0000000000002cbc:  74 05                je        0x2cc3
0x0000000000002cbe:  F6 C7 02             test      bh, 2
0x0000000000002cc1:  75 1D                jne       0x2ce0
0x0000000000002cc3:  B0 00                mov       al, 0
0x0000000000002cc5:  80 26 87 04 7F       and       byte ptr [0x487], 0x7f
0x0000000000002cca:  EB 14                jmp       0x2ce0
0x0000000000002ccc:  3C 0F                cmp       al, 0xf
0x0000000000002cce:  74 10                je        0x2ce0
0x0000000000002cd0:  3C 07                cmp       al, 7
0x0000000000002cd2:  74 0C                je        0x2ce0
0x0000000000002cd4:  F6 C7 02             test      bh, 2
0x0000000000002cd7:  74 07                je        0x2ce0
0x0000000000002cd9:  B0 07                mov       al, 7
0x0000000000002cdb:  80 26 87 04 7F       and       byte ptr [0x487], 0x7f
0x0000000000002ce0:  3A C0                cmp       al, al
0x0000000000002ce2:  C3                   ret       
0x0000000000002ce3:  1E                   push      ds
0x0000000000002ce4:  55                   push      bp
0x0000000000002ce5:  2E 8E 1E 49 23       mov       ds, word ptr cs:[0x2349]
0x0000000000002cea:  9C                   pushf     
0x0000000000002ceb:  FA                   cli       
0x0000000000002cec:  C7 06 0C 01 87 58    mov       word ptr [0x10c], 0x5887
0x0000000000002cf2:  8C 0E 0E 01          mov       word ptr [0x10e], cs
0x0000000000002cf6:  9D                   popf      
0x0000000000002cf7:  8E 5E 00             mov       ds, word ptr [bp]
0x0000000000002cfa:  8B 46 10             mov       ax, word ptr [bp + 0x10]
0x0000000000002cfd:  8B 56 0A             mov       dx, word ptr [bp + 0xa]
0x0000000000002d00:  8B 76 08             mov       si, word ptr [bp + 8]
0x0000000000002d03:  8B 6E 04             mov       bp, word ptr [bp + 4]
0x0000000000002d06:  CD 42                int       0x42
0x0000000000002d08:  5D                   pop       bp
0x0000000000002d09:  1F                   pop       ds
0x0000000000002d0a:  89 46 10             mov       word ptr [bp + 0x10], ax
0x0000000000002d0d:  A0 10 04             mov       al, byte ptr [0x410]
0x0000000000002d10:  24 30                and       al, 0x30
0x0000000000002d12:  3C 30                cmp       al, 0x30
0x0000000000002d14:  75 06                jne       0x2d1c
0x0000000000002d16:  C7 06 60 04 0C 0B    mov       word ptr [0x460], 0xb0c
0x0000000000002d1c:  C3                   ret       
0x0000000000002d1d:  53                   push      bx
0x0000000000002d1e:  50                   push      ax
0x0000000000002d1f:  56                   push      si
0x0000000000002d20:  57                   push      di
0x0000000000002d21:  1E                   push      ds
0x0000000000002d22:  06                   push      es
0x0000000000002d23:  57                   push      di
0x0000000000002d24:  5E                   pop       si
0x0000000000002d25:  55                   push      bp
0x0000000000002d26:  8C CD                mov       bp, cs
0x0000000000002d28:  3C 13                cmp       al, 0x13
0x0000000000002d2a:  76 24                jbe       0x2d50
0x0000000000002d2c:  8A C7                mov       al, bh
0x0000000000002d2e:  BB 87 58             mov       bx, 0x5887
0x0000000000002d31:  A8 01                test      al, 1
0x0000000000002d33:  75 44                jne       0x2d79
0x0000000000002d35:  24 70                and       al, 0x70
0x0000000000002d37:  74 40                je        0x2d79
0x0000000000002d39:  E8 C7 02             call      0x3003
0x0000000000002d3c:  74 04                je        0x2d42
0x0000000000002d3e:  8C C5                mov       bp, es
0x0000000000002d40:  EB 03                jmp       0x2d45
0x0000000000002d42:  BB 87 60             mov       bx, 0x6087
0x0000000000002d45:  3C 20                cmp       al, 0x20
0x0000000000002d47:  76 30                jbe       0x2d79
0x0000000000002d49:  8C CD                mov       bp, cs
0x0000000000002d4b:  BB 87 6E             mov       bx, 0x6e87
0x0000000000002d4e:  EB 29                jmp       0x2d79
0x0000000000002d50:  BB 87 58             mov       bx, 0x5887
0x0000000000002d53:  3C 13                cmp       al, 0x13
0x0000000000002d55:  74 22                je        0x2d79
0x0000000000002d57:  3C 08                cmp       al, 8
0x0000000000002d59:  72 1E                jb        0x2d79
0x0000000000002d5b:  BB 87 6E             mov       bx, 0x6e87
0x0000000000002d5e:  74 19                je        0x2d79
0x0000000000002d60:  3C 11                cmp       al, 0x11
0x0000000000002d62:  73 15                jae       0x2d79
0x0000000000002d64:  E8 9C 02             call      0x3003
0x0000000000002d67:  74 04                je        0x2d6d
0x0000000000002d69:  8C C5                mov       bp, es
0x0000000000002d6b:  EB 03                jmp       0x2d70
0x0000000000002d6d:  BB 87 60             mov       bx, 0x6087
0x0000000000002d70:  3C 0F                cmp       al, 0xf
0x0000000000002d72:  73 05                jae       0x2d79
0x0000000000002d74:  8C CD                mov       bp, cs
0x0000000000002d76:  BB 87 58             mov       bx, 0x5887
0x0000000000002d79:  2E 8E 06 49 23       mov       es, word ptr cs:[0x2349]
0x0000000000002d7e:  BF 0C 01             mov       di, 0x10c
0x0000000000002d81:  8B C3                mov       ax, bx
0x0000000000002d83:  9C                   pushf     
0x0000000000002d84:  FA                   cli       
0x0000000000002d85:  AB                   stosw     word ptr es:[di], ax
0x0000000000002d86:  8B C5                mov       ax, bp
0x0000000000002d88:  AB                   stosw     word ptr es:[di], ax
0x0000000000002d89:  9D                   popf      
0x0000000000002d8a:  5D                   pop       bp
0x0000000000002d8b:  8C D8                mov       ax, ds
0x0000000000002d8d:  8E C0                mov       es, ax
0x0000000000002d8f:  BF 50 04             mov       di, 0x450
0x0000000000002d92:  B9 08 00             mov       cx, 8
0x0000000000002d95:  33 C0                xor       ax, ax
0x0000000000002d97:  F3 AB                rep stosw word ptr es:[di], ax
0x0000000000002d99:  A2 62 04             mov       byte ptr [0x462], al
0x0000000000002d9c:  A3 4E 04             mov       word ptr [0x44e], ax
0x0000000000002d9f:  A0 49 04             mov       al, byte ptr [0x449]
0x0000000000002da2:  3C 07                cmp       al, 7
0x0000000000002da4:  77 18                ja        0x2dbe
0x0000000000002da6:  32 E4                xor       ah, ah
0x0000000000002da8:  8B F8                mov       di, ax
0x0000000000002daa:  B0 3F                mov       al, 0x3f
0x0000000000002dac:  83 FF 06             cmp       di, 6
0x0000000000002daf:  74 02                je        0x2db3
0x0000000000002db1:  B0 30                mov       al, 0x30
0x0000000000002db3:  A2 66 04             mov       byte ptr [0x466], al
0x0000000000002db6:  2E 8A 85 8F 28       mov       al, byte ptr cs:[di + 0x288f]
0x0000000000002dbb:  A2 65 04             mov       byte ptr [0x465], al
0x0000000000002dbe:  8C C8                mov       ax, cs
0x0000000000002dc0:  8E C0                mov       es, ax
0x0000000000002dc2:  26 AC                lodsb     al, byte ptr es:[si]
0x0000000000002dc4:  32 E4                xor       ah, ah
0x0000000000002dc6:  A3 4A 04             mov       word ptr [0x44a], ax
0x0000000000002dc9:  26 AC                lodsb     al, byte ptr es:[si]
0x0000000000002dcb:  A2 84 04             mov       byte ptr [0x484], al
0x0000000000002dce:  A0 49 04             mov       al, byte ptr [0x449]
0x0000000000002dd1:  3C 6D                cmp       al, 0x6d
0x0000000000002dd3:  74 04                je        0x2dd9
0x0000000000002dd5:  3C 6C                cmp       al, 0x6c
0x0000000000002dd7:  75 0B                jne       0x2de4
0x0000000000002dd9:  B8 A0 00             mov       ax, 0xa0
0x0000000000002ddc:  A3 4A 04             mov       word ptr [0x44a], ax
0x0000000000002ddf:  B0 3F                mov       al, 0x3f
0x0000000000002de1:  A2 84 04             mov       byte ptr [0x484], al
0x0000000000002de4:  26 AC                lodsb     al, byte ptr es:[si]
0x0000000000002de6:  A3 85 04             mov       word ptr [0x485], ax
0x0000000000002de9:  26 AD                lodsw     ax, word ptr es:[si]
0x0000000000002deb:  A3 4C 04             mov       word ptr [0x44c], ax
0x0000000000002dee:  83 C6 0F             add       si, 0xf
0x0000000000002df1:  26 AD                lodsw     ax, word ptr es:[si]
0x0000000000002df3:  86 C4                xchg      ah, al
0x0000000000002df5:  A3 60 04             mov       word ptr [0x460], ax
0x0000000000002df8:  07                   pop       es
0x0000000000002df9:  1F                   pop       ds
0x0000000000002dfa:  5F                   pop       di
0x0000000000002dfb:  5E                   pop       si
0x0000000000002dfc:  58                   pop       ax
0x0000000000002dfd:  5B                   pop       bx
0x0000000000002dfe:  C3                   ret       
0x0000000000002dff:  53                   push      bx
0x0000000000002e00:  1E                   push      ds
0x0000000000002e01:  06                   push      es
0x0000000000002e02:  56                   push      si
0x0000000000002e03:  06                   push      es
0x0000000000002e04:  BB 04 00             mov       bx, 4
0x0000000000002e07:  E8 EB 01             call      0x2ff5
0x0000000000002e0a:  1F                   pop       ds
0x0000000000002e0b:  74 0C                je        0x2e19
0x0000000000002e0d:  83 C6 23             add       si, 0x23
0x0000000000002e10:  8B FB                mov       di, bx
0x0000000000002e12:  B9 08 00             mov       cx, 8
0x0000000000002e15:  F3 A5                rep movsw word ptr es:[di], word ptr [si]
0x0000000000002e17:  46                   inc       si
0x0000000000002e18:  A4                   movsb     byte ptr es:[di], byte ptr [si]
0x0000000000002e19:  5E                   pop       si
0x0000000000002e1a:  07                   pop       es
0x0000000000002e1b:  1F                   pop       ds
0x0000000000002e1c:  5B                   pop       bx
0x0000000000002e1d:  C3                   ret       
0x0000000000002e1e:  E8 D4 01             call      0x2ff5
0x0000000000002e21:  75 03                jne       0x2e26
0x0000000000002e23:  0C FF                or        al, 0xff
0x0000000000002e25:  C3                   ret       
0x0000000000002e26:  53                   push      bx
0x0000000000002e27:  03 D8                add       bx, ax
0x0000000000002e29:  A0 49 04             mov       al, byte ptr [0x449]
0x0000000000002e2c:  26 8A 27             mov       ah, byte ptr es:[bx]
0x0000000000002e2f:  43                   inc       bx
0x0000000000002e30:  80 FC FF             cmp       ah, 0xff
0x0000000000002e33:  74 06                je        0x2e3b
0x0000000000002e35:  3A C4                cmp       al, ah
0x0000000000002e37:  75 F3                jne       0x2e2c
0x0000000000002e39:  5B                   pop       bx
0x0000000000002e3a:  C3                   ret       
0x0000000000002e3b:  0C FF                or        al, 0xff
0x0000000000002e3d:  5B                   pop       bx
0x0000000000002e3e:  C3                   ret       
0x0000000000002e3f:  26 8A 47 0A          mov       al, byte ptr es:[bx + 0xa]
0x0000000000002e43:  50                   push      ax
0x0000000000002e44:  26 8B 4F 02          mov       cx, word ptr es:[bx + 2]
0x0000000000002e48:  26 8B 57 04          mov       dx, word ptr es:[bx + 4]
0x0000000000002e4c:  26 8B 77 06          mov       si, word ptr es:[bx + 6]
0x0000000000002e50:  26 8B 47 08          mov       ax, word ptr es:[bx + 8]
0x0000000000002e54:  26 8B 1F             mov       bx, word ptr es:[bx]
0x0000000000002e57:  86 DF                xchg      bh, bl
0x0000000000002e59:  80 E3 3F             and       bl, 0x3f
0x0000000000002e5c:  8E C0                mov       es, ax
0x0000000000002e5e:  B0 10                mov       al, 0x10
0x0000000000002e60:  E8 49 14             call      0x42ac
0x0000000000002e63:  58                   pop       ax
0x0000000000002e64:  04 01                add       al, 1
0x0000000000002e66:  74 05                je        0x2e6d
0x0000000000002e68:  2C 01                sub       al, 1
0x0000000000002e6a:  A2 84 04             mov       byte ptr [0x484], al
0x0000000000002e6d:  C3                   ret       
0x0000000000002e6e:  26 8A 07             mov       al, byte ptr es:[bx]
0x0000000000002e72:  E4 3B                in        al, 0x3b
0x0000000000002e74:  06                   push      es
0x0000000000002e75:  85 04                test      word ptr [si], ax
0x0000000000002e77:  75 40                jne       0x2eb9
0x0000000000002e79:  B9 00 01             mov       cx, 0x100
0x0000000000002e7c:  33 D2                xor       dx, dx
0x0000000000002e7e:  26 8B 77 03          mov       si, word ptr es:[bx + 3]
0x0000000000002e82:  26 8B 47 05          mov       ax, word ptr es:[bx + 5]
0x0000000000002e86:  26 8B 1F             mov       bx, word ptr es:[bx]
0x0000000000002e89:  86 DF                xchg      bh, bl
0x0000000000002e8b:  80 E3 3F             and       bl, 0x3f
0x0000000000002e8e:  8E C0                mov       es, ax
0x0000000000002e90:  B0 00                mov       al, 0
0x0000000000002e92:  53                   push      bx
0x0000000000002e93:  E8 16 14             call      0x42ac
0x0000000000002e96:  BA C4 03             mov       dx, 0x3c4
0x0000000000002e99:  B0 03                mov       al, 3
0x0000000000002e9b:  E8 F8 1C             call      0x4b96
0x0000000000002e9e:  80 E4 13             and       ah, 0x13
0x0000000000002ea1:  5B                   pop       bx
0x0000000000002ea2:  8A FB                mov       bh, bl
0x0000000000002ea4:  80 E3 03             and       bl, 3
0x0000000000002ea7:  B1 02                mov       cl, 2
0x0000000000002ea9:  D2 E3                shl       bl, cl
0x0000000000002eab:  80 E7 04             and       bh, 4
0x0000000000002eae:  FE C1                inc       cl
0x0000000000002eb0:  D2 E7                shl       bh, cl
0x0000000000002eb2:  0A E3                or        ah, bl
0x0000000000002eb4:  0A E7                or        ah, bh
0x0000000000002eb6:  B0 03                mov       al, 3
0x0000000000002eb8:  EF                   out       dx, ax
0x0000000000002eb9:  C3                   ret       
0x0000000000002eba:  32 DB                xor       bl, bl
0x0000000000002ebc:  B0 01                mov       al, 1
0x0000000000002ebe:  83 3E 85 04 0E       cmp       word ptr [0x485], 0xe
0x0000000000002ec3:  74 17                je        0x2edc
0x0000000000002ec5:  B0 02                mov       al, 2
0x0000000000002ec7:  83 3E 85 04 08       cmp       word ptr [0x485], 8
0x0000000000002ecc:  74 18                je        0x2ee6
0x0000000000002ece:  B0 04                mov       al, 4
0x0000000000002ed0:  80 3E 49 04 13       cmp       byte ptr [0x449], 0x13
0x0000000000002ed5:  77 0F                ja        0x2ee6
0x0000000000002ed7:  80 CB 40             or        bl, 0x40
0x0000000000002eda:  EB 0A                jmp       0x2ee6
0x0000000000002edc:  80 3E 49 04 07       cmp       byte ptr [0x449], 7
0x0000000000002ee1:  75 03                jne       0x2ee6
0x0000000000002ee3:  80 CB 80             or        bl, 0x80
0x0000000000002ee6:  E8 C3 13             call      0x42ac
0x0000000000002ee9:  C3                   ret       
0x0000000000002eea:  26 8A 07             mov       al, byte ptr es:[bx]
0x0000000000002eed:  FE C8                dec       al
0x0000000000002eef:  A2 84 04             mov       byte ptr [0x484], al
0x0000000000002ef2:  26 8B 47 01          mov       ax, word ptr es:[bx + 1]
0x0000000000002ef6:  A3 85 04             mov       word ptr [0x485], ax
0x0000000000002ef9:  26 8B 47 03          mov       ax, word ptr es:[bx + 3]
0x0000000000002efd:  26 8B 5F 05          mov       bx, word ptr es:[bx + 5]
0x0000000000002f01:  2E 8E 06 49 23       mov       es, word ptr cs:[0x2349]
0x0000000000002f06:  BF 0C 01             mov       di, 0x10c
0x0000000000002f09:  9C                   pushf     
0x0000000000002f0a:  FA                   cli       
0x0000000000002f0b:  AB                   stosw     word ptr es:[di], ax
0x0000000000002f0c:  8B C3                mov       ax, bx
0x0000000000002f0e:  AB                   stosw     word ptr es:[di], ax
0x0000000000002f0f:  9D                   popf      
0x0000000000002f10:  C3                   ret       
0x0000000000002f11:  BB 10 00             mov       bx, 0x10
0x0000000000002f14:  E8 DE 00             call      0x2ff5
0x0000000000002f17:  74 12                je        0x2f2b
0x0000000000002f19:  26 C4 5F 0A          les       bx, ptr es:[bx + 0xa]
0x0000000000002f1d:  8C C0                mov       ax, es
0x0000000000002f1f:  0B C3                or        ax, bx
0x0000000000002f21:  74 08                je        0x2f2b
0x0000000000002f23:  B8 14 00             mov       ax, 0x14
0x0000000000002f26:  E8 FD FE             call      0x2e26
0x0000000000002f29:  74 01                je        0x2f2c
0x0000000000002f2b:  C3                   ret       
0x0000000000002f2c:  F6 06 89 04 08       test      byte ptr [0x489], 8
0x0000000000002f31:  75 59                jne       0x2f8c
0x0000000000002f33:  8B 16 63 04          mov       dx, word ptr [0x463]
0x0000000000002f37:  83 C2 06             add       dx, 6
0x0000000000002f3a:  EC                   in        al, dx
0x0000000000002f3b:  1E                   push      ds
0x0000000000002f3c:  53                   push      bx
0x0000000000002f3d:  26 8B 47 0E          mov       ax, word ptr es:[bx + 0xe]
0x0000000000002f41:  8A E0                mov       ah, al
0x0000000000002f43:  26 C5 77 10          lds       si, ptr es:[bx + 0x10]
0x0000000000002f47:  26 8B 5F 0C          mov       bx, word ptr es:[bx + 0xc]
0x0000000000002f4b:  0B DB                or        bx, bx
0x0000000000002f4d:  74 14                je        0x2f63
0x0000000000002f4f:  BA C8 03             mov       dx, 0x3c8
0x0000000000002f52:  8A C4                mov       al, ah
0x0000000000002f54:  EE                   out       dx, al
0x0000000000002f55:  42                   inc       dx
0x0000000000002f56:  B9 03 00             mov       cx, 3
0x0000000000002f59:  AC                   lodsb     al, byte ptr [si]
0x0000000000002f5a:  EE                   out       dx, al
0x0000000000002f5b:  E2 FC                loop      0x2f59
0x0000000000002f5d:  FE C4                inc       ah
0x0000000000002f5f:  4A                   dec       dx
0x0000000000002f60:  4B                   dec       bx
0x0000000000002f61:  75 EF                jne       0x2f52
0x0000000000002f63:  5B                   pop       bx
0x0000000000002f64:  26 8B 47 06          mov       ax, word ptr es:[bx + 6]
0x0000000000002f68:  8A E0                mov       ah, al
0x0000000000002f6a:  26 C5 77 08          lds       si, ptr es:[bx + 8]
0x0000000000002f6e:  26 8B 4F 04          mov       cx, word ptr es:[bx + 4]
0x0000000000002f72:  E3 17                jcxz      0x2f8b
0x0000000000002f74:  BA C0 03             mov       dx, 0x3c0
0x0000000000002f77:  8A C4                mov       al, ah
0x0000000000002f79:  EE                   out       dx, al
0x0000000000002f7a:  EB 00                jmp       0x2f7c
0x0000000000002f7c:  AC                   lodsb     al, byte ptr [si]
0x0000000000002f7d:  EE                   out       dx, al
0x0000000000002f7e:  FE C4                inc       ah
0x0000000000002f80:  E2 F5                loop      0x2f77
0x0000000000002f82:  FE C4                inc       ah
0x0000000000002f84:  8A C4                mov       al, ah
0x0000000000002f86:  EE                   out       dx, al
0x0000000000002f87:  EB 00                jmp       0x2f89
0x0000000000002f89:  AC                   lodsb     al, byte ptr [si]
0x0000000000002f8a:  EE                   out       dx, al
0x0000000000002f8b:  1F                   pop       ds
0x0000000000002f8c:  26 8A 07             mov       al, byte ptr es:[bx]
0x0000000000002f8f:  0A C0                or        al, al
0x0000000000002f91:  74 14                je        0x2fa7
0x0000000000002f93:  A8 80                test      al, 0x80
0x0000000000002f95:  B0 1F                mov       al, 0x1f
0x0000000000002f97:  75 05                jne       0x2f9e
0x0000000000002f99:  A1 85 04             mov       ax, word ptr [0x485]
0x0000000000002f9c:  FE C8                dec       al
0x0000000000002f9e:  8B 16 63 04          mov       dx, word ptr [0x463]
0x0000000000002fa2:  8A E0                mov       ah, al
0x0000000000002fa4:  B0 14                mov       al, 0x14
0x0000000000002fa6:  EF                   out       dx, ax
0x0000000000002fa7:  C3                   ret       
0x0000000000002fa8:  E8 E7 1D             call      0x4d92
0x0000000000002fab:  B9 00 40             mov       cx, 0x4000
0x0000000000002fae:  8A 16 49 04          mov       dl, byte ptr [0x449]
0x0000000000002fb2:  80 FA 13             cmp       dl, 0x13
0x0000000000002fb5:  76 16                jbe       0x2fcd
0x0000000000002fb7:  8A DF                mov       bl, bh
0x0000000000002fb9:  B7 B8                mov       bh, 0xb8
0x0000000000002fbb:  B8 20 07             mov       ax, 0x720
0x0000000000002fbe:  F6 C3 02             test      bl, 2
0x0000000000002fc1:  75 02                jne       0x2fc5
0x0000000000002fc3:  B7 B0                mov       bh, 0xb0
0x0000000000002fc5:  F6 C3 01             test      bl, 1
0x0000000000002fc8:  75 1F                jne       0x2fe9
0x0000000000002fca:  E9 B8 D4             jmp       0x485
0x0000000000002fcd:  B7 B0                mov       bh, 0xb0
0x0000000000002fcf:  B8 20 07             mov       ax, 0x720
0x0000000000002fd2:  80 FA 07             cmp       dl, 7
0x0000000000002fd5:  74 12                je        0x2fe9
0x0000000000002fd7:  B7 B8                mov       bh, 0xb8
0x0000000000002fd9:  80 FA 03             cmp       dl, 3
0x0000000000002fdc:  76 0B                jbe       0x2fe9
0x0000000000002fde:  33 C0                xor       ax, ax
0x0000000000002fe0:  80 FA 06             cmp       dl, 6
0x0000000000002fe3:  76 04                jbe       0x2fe9
0x0000000000002fe5:  B7 A0                mov       bh, 0xa0
0x0000000000002fe7:  B5 80                mov       ch, 0x80
0x0000000000002fe9:  32 DB                xor       bl, bl
0x0000000000002feb:  8E C3                mov       es, bx
0x0000000000002fed:  33 FF                xor       di, di
0x0000000000002fef:  F3 AB                rep stosw word ptr es:[di], ax
0x0000000000002ff1:  E8 B1 1D             call      0x4da5
0x0000000000002ff4:  C3                   ret       
0x0000000000002ff5:  57                   push      di
0x0000000000002ff6:  C4 3E A8 04          les       di, ptr [0x4a8]
0x0000000000002ffa:  26 C4 19             les       bx, ptr es:[bx + di]
0x0000000000002ffd:  8C C7                mov       di, es
0x0000000000002fff:  0B FB                or        di, bx
0x0000000000003001:  5F                   pop       di
0x0000000000003002:  C3                   ret       
0x0000000000003003:  57                   push      di
0x0000000000003004:  1E                   push      ds
0x0000000000003005:  33 FF                xor       di, di
0x0000000000003007:  8E DF                mov       ds, di
0x0000000000003009:  C4 1E A8 04          les       bx, ptr [0x4a8]
0x000000000000300d:  26 C4 5F 18          les       bx, ptr es:[bx + 0x18]
0x0000000000003011:  8C C7                mov       di, es
0x0000000000003013:  0B FB                or        di, bx
0x0000000000003015:  74 03                je        0x301a
0x0000000000003017:  83 C3 06             add       bx, 6
0x000000000000301a:  1F                   pop       ds
0x000000000000301b:  5F                   pop       di
0x000000000000301c:  C3                   ret       
0x000000000000301d:  57                   push      di
0x000000000000301e:  06                   push      es
0x000000000000301f:  53                   push      bx
0x0000000000003020:  1E                   push      ds
0x0000000000003021:  33 DB                xor       bx, bx
0x0000000000003023:  8E DB                mov       ds, bx
0x0000000000003025:  C4 1E A8 04          les       bx, ptr [0x4a8]
0x0000000000003029:  26 C4 5F 18          les       bx, ptr es:[bx + 0x18]
0x000000000000302d:  8C C7                mov       di, es
0x000000000000302f:  0B FB                or        di, bx
0x0000000000003031:  1F                   pop       ds
0x0000000000003032:  5B                   pop       bx
0x0000000000003033:  07                   pop       es
0x0000000000003034:  5F                   pop       di
0x0000000000003035:  C3                   ret       
0x0000000000003036:  66 50                push      eax
0x0000000000003038:  66 53                push      ebx
0x000000000000303a:  66 52                push      edx
0x000000000000303c:  E8 D5 F7             call      0x2814
0x000000000000303f:  72 24                jb        0x3065
0x0000000000003041:  90                   nop       
0x0000000000003042:  90                   nop       
0x0000000000003043:  83 C3 04             add       bx, 4
0x0000000000003046:  BA F8 0C             mov       dx, 0xcf8
0x0000000000003049:  66 8B C3             mov       eax, ebx
0x000000000000304c:  66 EF                out       dx, eax
0x000000000000304e:  B2 FC                mov       dl, 0xfc
0x0000000000003050:  66 ED                in        eax, dx
0x0000000000003052:  66 83 E0 DF          and       eax, 0xffffffdf
0x0000000000003056:  0A C1                or        al, cl
0x0000000000003058:  66 EF                out       dx, eax
0x000000000000305a:  B2 F8                mov       dl, 0xf8
0x000000000000305c:  66 B8 00 00 00 00    mov       eax, 0
0x0000000000003062:  66 EF                out       dx, eax
0x0000000000003064:  F8                   clc       
0x0000000000003065:  66 5A                pop       edx
0x0000000000003067:  66 5B                pop       ebx
0x0000000000003069:  66 58                pop       eax
0x000000000000306b:  73 1A                jae       0x3087
0x000000000000306d:  50                   push      ax
0x000000000000306e:  53                   push      bx
0x000000000000306f:  52                   push      dx
0x0000000000003070:  E8 E3 F7             call      0x2856
0x0000000000003073:  72 0F                jb        0x3084
0x0000000000003075:  83 C2 04             add       dx, 4
0x0000000000003078:  EC                   in        al, dx
0x0000000000003079:  24 DF                and       al, 0xdf
0x000000000000307b:  0A C1                or        al, cl
0x000000000000307d:  EE                   out       dx, al
0x000000000000307e:  BA F8 0C             mov       dx, 0xcf8
0x0000000000003081:  B0 00                mov       al, 0
0x0000000000003083:  EE                   out       dx, al
0x0000000000003084:  5A                   pop       dx
0x0000000000003085:  5B                   pop       bx
0x0000000000003086:  58                   pop       ax
0x0000000000003087:  C3                   ret       
0x0000000000003088:  52                   push      dx
0x0000000000003089:  50                   push      ax
0x000000000000308a:  BA C4 03             mov       dx, 0x3c4
0x000000000000308d:  B0 17                mov       al, 0x17
0x000000000000308f:  EE                   out       dx, al
0x0000000000003090:  42                   inc       dx
0x0000000000003091:  EC                   in        al, dx
0x0000000000003092:  24 38                and       al, 0x38
0x0000000000003094:  3C 20                cmp       al, 0x20
0x0000000000003096:  58                   pop       ax
0x0000000000003097:  5A                   pop       dx
0x0000000000003098:  C3                   ret       
0x0000000000003099:  E8 EC FF             call      0x3088
0x000000000000309c:  75 15                jne       0x30b3
0x000000000000309e:  51                   push      cx
0x000000000000309f:  B1 01                mov       cl, 1
0x00000000000030a1:  E8 92 FF             call      0x3036
0x00000000000030a4:  59                   pop       cx
0x00000000000030a5:  60                   pushaw    
0x00000000000030a6:  FF D5                call      bp
0x00000000000030a8:  61                   popaw     
0x00000000000030a9:  51                   push      cx
0x00000000000030aa:  B1 00                mov       cl, 0
0x00000000000030ac:  E8 87 FF             call      0x3036
0x00000000000030af:  59                   pop       cx
0x00000000000030b0:  FF D5                call      bp
0x00000000000030b2:  C3                   ret       
0x00000000000030b3:  FF D5                call      bp
0x00000000000030b5:  C3                   ret       
0x00000000000030b6:  89 0E 60 04          mov       word ptr [0x460], cx
0x00000000000030ba:  8B 16 63 04          mov       dx, word ptr [0x463]
0x00000000000030be:  E8 04 00             call      0x30c5
0x00000000000030c1:  89 46 10             mov       word ptr [bp + 0x10], ax
0x00000000000030c4:  C3                   ret       
0x00000000000030c5:  F6 06 87 04 08       test      byte ptr [0x487], 8
0x00000000000030ca:  75 71                jne       0x313d
0x00000000000030cc:  8B C1                mov       ax, cx
0x00000000000030ce:  80 E4 60             and       ah, 0x60
0x00000000000030d1:  80 FC 20             cmp       ah, 0x20
0x00000000000030d4:  75 05                jne       0x30db
0x00000000000030d6:  B9 00 1E             mov       cx, 0x1e00
0x00000000000030d9:  EB 62                jmp       0x313d
0x00000000000030db:  F6 06 87 04 01       test      byte ptr [0x487], 1
0x00000000000030e0:  75 5B                jne       0x313d
0x00000000000030e2:  8B C1                mov       ax, cx
0x00000000000030e4:  25 E0 E0             and       ax, 0xe0e0
0x00000000000030e7:  75 54                jne       0x313d
0x00000000000030e9:  A0 49 04             mov       al, byte ptr [0x449]
0x00000000000030ec:  3C 04                cmp       al, 4
0x00000000000030ee:  72 0B                jb        0x30fb
0x00000000000030f0:  3C 07                cmp       al, 7
0x00000000000030f2:  74 07                je        0x30fb
0x00000000000030f4:  E8 C3 DD             call      0xeba

0x00000000000030f7:  A8 01             test      al, 1
0x00000000000030f9:  74 42             je        0x313d
0x00000000000030fb:  3A CD             cmp       cl, ch
0x00000000000030fd:  73 0E             jae       0x310d
0x00000000000030ff:  0A C9             or        cl, cl
0x0000000000003101:  74 3A             je        0x313d
0x0000000000003103:  8A E9             mov       ch, cl
0x0000000000003105:  8A 0E 85 04       mov       cl, byte ptr [0x485]
0x0000000000003109:  FE C9             dec       cl
0x000000000000310b:  EB 30             jmp       0x313d
0x000000000000310d:  8A 1E 85 04       mov       bl, byte ptr [0x485]
0x0000000000003111:  8A FB             mov       bh, bl
0x0000000000003113:  FE CB             dec       bl
0x0000000000003115:  8A C1             mov       al, cl
0x0000000000003117:  0A C5             or        al, ch
0x0000000000003119:  3A C7             cmp       al, bh
0x000000000000311b:  73 0C             jae       0x3129
0x000000000000311d:  3A CB             cmp       cl, bl
0x000000000000311f:  74 1C             je        0x313d
0x0000000000003121:  FE CB             dec       bl
0x0000000000003123:  3A EB             cmp       ch, bl
0x0000000000003125:  74 16             je        0x313d
0x0000000000003127:  FE C3             inc       bl
0x0000000000003129:  80 F9 03          cmp       cl, 3
0x000000000000312c:  76 0F             jbe       0x313d
0x000000000000312e:  8A C5             mov       al, ch
0x0000000000003130:  04 02             add       al, 2
0x0000000000003132:  3A C1             cmp       al, cl
0x0000000000003134:  73 1A             jae       0x3150
0x0000000000003136:  80 FD 02          cmp       ch, 2
0x0000000000003139:  77 0D             ja        0x3148
0x000000000000313b:  8A CB             mov       cl, bl
0x000000000000313d:  8A E5             mov       ah, ch
0x000000000000313f:  B0 0A             mov       al, 0xa
0x0000000000003141:  EF                out       dx, ax
0x0000000000003142:  8A E1             mov       ah, cl
0x0000000000003144:  B0 0B             mov       al, 0xb
0x0000000000003146:  EF                out       dx, ax
0x0000000000003147:  C3                ret       
0x0000000000003148:  8A CB             mov       cl, bl
0x000000000000314a:  8A EF             mov       ch, bh
0x000000000000314c:  D0 ED             shr       ch, 1
0x000000000000314e:  EB ED             jmp       0x313d
0x0000000000003150:  80 FF 0E          cmp       bh, 0xe
0x0000000000003153:  72 02             jb        0x3157
0x0000000000003155:  FE CB             dec       bl
0x0000000000003157:  2A E9             sub       ch, cl
0x0000000000003159:  02 EB             add       ch, bl
0x000000000000315b:  8A CB             mov       cl, bl
0x000000000000315d:  EB DE             jmp       0x313d
0x000000000000315f:  8A C7             mov       al, bh
0x0000000000003161:  86 DF             xchg      bh, bl
0x0000000000003163:  32 FF             xor       bh, bh
0x0000000000003165:  D1 E3             shl       bx, 1
0x0000000000003167:  89 97 50 04       mov       word ptr [bx + 0x450], dx
0x000000000000316b:  38 06 62 04       cmp       byte ptr [0x462], al
0x000000000000316f:  75 20             jne       0x3191
0x0000000000003171:  A0 4A 04          mov       al, byte ptr [0x44a]
0x0000000000003174:  F6 E6             mul       dh
0x0000000000003176:  02 C2             add       al, dl
0x0000000000003178:  80 D4 00          adc       ah, 0
0x000000000000317b:  8B 1E 4E 04       mov       bx, word ptr [0x44e]
0x000000000000317f:  D1 EB             shr       bx, 1
0x0000000000003181:  03 D8             add       bx, ax
0x0000000000003183:  B0 0E             mov       al, 0xe
0x0000000000003185:  8B 16 63 04       mov       dx, word ptr [0x463]
0x0000000000003189:  8A E7             mov       ah, bh
0x000000000000318b:  EF                out       dx, ax
0x000000000000318c:  8A E3             mov       ah, bl
0x000000000000318e:  FE C0             inc       al
0x0000000000003190:  EF                out       dx, ax
0x0000000000003191:  C3                ret       
0x0000000000003192:  86 DF             xchg      bh, bl
0x0000000000003194:  32 FF             xor       bh, bh
0x0000000000003196:  03 DB             add       bx, bx
0x0000000000003198:  8B 97 50 04       mov       dx, word ptr [bx + 0x450]
0x000000000000319c:  8B 0E 60 04       mov       cx, word ptr [0x460]
0x00000000000031a0:  89 4E 0C          mov       word ptr [bp + 0xc], cx
0x00000000000031a3:  89 56 0A          mov       word ptr [bp + 0xa], dx
0x00000000000031a6:  C3                ret       
0x00000000000031a7:  F6 06 87 04 08    test      byte ptr [0x487], 8
0x00000000000031ac:  74 0F             je        0x31bd
0x00000000000031ae:  CD 42             int       0x42
0x00000000000031b0:  89 56 0A          mov       word ptr [bp + 0xa], dx
0x00000000000031b3:  89 4E 0C          mov       word ptr [bp + 0xc], cx
0x00000000000031b6:  89 5E 0E          mov       word ptr [bp + 0xe], bx
0x00000000000031b9:  89 46 10          mov       word ptr [bp + 0x10], ax
0x00000000000031bc:  C3                ret       
0x00000000000031bd:  33 C0             xor       ax, ax
0x00000000000031bf:  89 46 10          mov       word ptr [bp + 0x10], ax
0x00000000000031c2:  C3                ret       
0x00000000000031c3:  32 E4             xor       ah, ah
0x00000000000031c5:  24 07             and       al, 7
0x00000000000031c7:  8B F8             mov       di, ax
0x00000000000031c9:  A2 62 04          mov       byte ptr [0x462], al
0x00000000000031cc:  F7 26 4C 04       mul       word ptr [0x44c]
0x00000000000031d0:  A3 4E 04          mov       word ptr [0x44e], ax
0x00000000000031d3:  8B D8             mov       bx, ax
0x00000000000031d5:  A0 49 04          mov       al, byte ptr [0x449]
0x00000000000031d8:  3C 07             cmp       al, 7
0x00000000000031da:  76 0B             jbe       0x31e7
0x00000000000031dc:  3C 13             cmp       al, 0x13
0x00000000000031de:  76 09             jbe       0x31e9
0x00000000000031e0:  E8 D7 DC          call      0xeba
0x00000000000031e3:  A8 01             test      al, 1
0x00000000000031e5:  74 02             je        0x31e9
0x00000000000031e7:  D1 EB             shr       bx, 1
0x00000000000031e9:  8B 16 63 04       mov       dx, word ptr [0x463]
0x00000000000031ed:  B0 0C             mov       al, 0xc
0x00000000000031ef:  8A E7             mov       ah, bh
0x00000000000031f1:  EF                out       dx, ax
0x00000000000031f2:  8A E3             mov       ah, bl
0x00000000000031f4:  FE C0             inc       al
0x00000000000031f6:  EF                out       dx, ax
0x00000000000031f7:  D1 E7             shl       di, 1
0x00000000000031f9:  8B 95 50 04       mov       dx, word ptr [di + 0x450]
0x00000000000031fd:  E9 71 FF          jmp       0x3171
0x0000000000003200:  83 EC 04          sub       sp, 4
0x0000000000003203:  8B EC             mov       bp, sp
0x0000000000003205:  89 46 00          mov       word ptr [bp], ax
0x0000000000003208:  89 5E 02          mov       word ptr [bp + 2], bx
0x000000000000320b:  8B C1             mov       ax, cx
0x000000000000320d:  80 3E 49 04 07    cmp       byte ptr [0x449], 7
0x0000000000003212:  76 6D             jbe       0x3281
0x0000000000003214:  80 3E 49 04 13    cmp       byte ptr [0x449], 0x13
0x0000000000003219:  74 05             je        0x3220
0x000000000000321b:  77 22             ja        0x323f
0x000000000000321d:  E9 DD 02          jmp       0x34fd
0x0000000000003220:  52                push      dx
0x0000000000003221:  8B F8             mov       di, ax
0x0000000000003223:  81 E7 FF 00       and       di, 0xff
0x0000000000003227:  8A C4             mov       al, ah
0x0000000000003229:  F6 26 4A 04       mul       byte ptr [0x44a]
0x000000000000322d:  F7 26 85 04       mul       word ptr [0x485]
0x0000000000003231:  03 F8             add       di, ax
0x0000000000003233:  D1 E7             shl       di, 1
0x0000000000003235:  D1 E7             shl       di, 1
0x0000000000003237:  D1 E7             shl       di, 1
0x0000000000003239:  5A                pop       dx
0x000000000000323a:  8B C1             mov       ax, cx
0x000000000000323c:  E9 EF 03          jmp       0x362e
0x000000000000323f:  E8 78 DC          call      0xeba
0x0000000000003242:  A8 01             test      al, 1
0x0000000000003244:  8A D8             mov       bl, al
0x0000000000003246:  8B C1             mov       ax, cx
0x0000000000003248:  75 37             jne       0x3281
0x000000000000324a:  E9 6E CF          jmp       0x1bb
0x000000000000324d:  83 EC 04          sub       sp, 4
0x0000000000003250:  8B EC             mov       bp, sp
0x0000000000003252:  89 46 00          mov       word ptr [bp], ax
0x0000000000003255:  89 5E 02          mov       word ptr [bp + 2], bx
0x0000000000003258:  8B C1             mov       ax, cx
0x000000000000325a:  80 3E 49 04 07    cmp       byte ptr [0x449], 7
0x000000000000325f:  76 1D             jbe       0x327e
0x0000000000003261:  80 3E 49 04 13    cmp       byte ptr [0x449], 0x13
0x0000000000003266:  74 05             je        0x326d
0x0000000000003268:  77 06             ja        0x3270
0x000000000000326a:  E9 5E 02          jmp       0x34cb
0x000000000000326d:  E9 92 03          jmp       0x3602
0x0000000000003270:  E8 47 DC          call      0xeba
0x0000000000003273:  A8 01             test      al, 1
0x0000000000003275:  8A D8             mov       bl, al
0x0000000000003277:  8B C1             mov       ax, cx
0x0000000000003279:  75 03             jne       0x327e
0x000000000000327b:  E9 48 CF          jmp       0x1c6
0x000000000000327e:  8B CA             mov       cx, dx
0x0000000000003280:  FD                std       
0x0000000000003281:  8B F0             mov       si, ax
0x0000000000003283:  A0 10 04          mov       al, byte ptr [0x410]
0x0000000000003286:  24 30             and       al, 0x30
0x0000000000003288:  3C 30             cmp       al, 0x30
0x000000000000328a:  B8 00 B0          mov       ax, 0xb000
0x000000000000328d:  74 02             je        0x3291
0x000000000000328f:  B4 B8             mov       ah, 0xb8
0x0000000000003291:  8E C0             mov       es, ax
0x0000000000003293:  8B C6             mov       ax, si
0x0000000000003295:  2A D0             sub       dl, al
0x0000000000003297:  2A F4             sub       dh, ah
0x0000000000003299:  8A 46 00          mov       al, byte ptr [bp]
0x000000000000329c:  FE C2             inc       dl
0x000000000000329e:  FE C6             inc       dh
0x00000000000032a0:  8A E6             mov       ah, dh
0x00000000000032a2:  0A C0             or        al, al
0x00000000000032a4:  74 04             je        0x32aa
0x00000000000032a6:  2A E0             sub       ah, al
0x00000000000032a8:  77 04             ja        0x32ae
0x00000000000032aa:  8A C6             mov       al, dh
0x00000000000032ac:  32 E4             xor       ah, ah
0x00000000000032ae:  50                push      ax
0x00000000000032af:  8A 26 49 04       mov       ah, byte ptr [0x449]
0x00000000000032b3:  80 FC 03          cmp       ah, 3
0x00000000000032b6:  76 0D             jbe       0x32c5
0x00000000000032b8:  80 FC 07          cmp       ah, 7
0x00000000000032bb:  74 08             je        0x32c5
0x00000000000032bd:  80 FC 13          cmp       ah, 0x13
0x00000000000032c0:  77 03             ja        0x32c5
0x00000000000032c2:  E9 C3 00          jmp       0x3388
0x00000000000032c5:  8A D8             mov       bl, al
0x00000000000032c7:  8A C5             mov       al, ch
0x00000000000032c9:  F6 26 4A 04       mul       byte ptr [0x44a]
0x00000000000032cd:  02 C1             add       al, cl
0x00000000000032cf:  80 D4 00          adc       ah, 0
0x00000000000032d2:  8B 3E 4E 04       mov       di, word ptr [0x44e]
0x00000000000032d6:  D1 EF             shr       di, 1
0x00000000000032d8:  03 F8             add       di, ax
0x00000000000032da:  8A C3             mov       al, bl
0x00000000000032dc:  D1 E7             shl       di, 1
0x00000000000032de:  8B F7             mov       si, di
0x00000000000032e0:  8B 1E 4A 04       mov       bx, word ptr [0x44a]
0x00000000000032e4:  F6 E3             mul       bl
0x00000000000032e6:  50                push      ax
0x00000000000032e7:  D1 E0             shl       ax, 1
0x00000000000032e9:  D1 E3             shl       bx, 1
0x00000000000032eb:  80 7E 01 06       cmp       byte ptr [bp + 1], 6
0x00000000000032ef:  74 04             je        0x32f5
0x00000000000032f1:  F7 D8             neg       ax
0x00000000000032f3:  F7 DB             neg       bx
0x00000000000032f5:  8A CA             mov       cl, dl
0x00000000000032f7:  32 ED             xor       ch, ch
0x00000000000032f9:  03 F0             add       si, ax
0x00000000000032fb:  A0 49 04          mov       al, byte ptr [0x449]
0x00000000000032fe:  3C 02             cmp       al, 2
0x0000000000003300:  72 1C             jb        0x331e
0x0000000000003302:  3C 03             cmp       al, 3
0x0000000000003304:  77 18             ja        0x331e
0x0000000000003306:  F6 06 87 04 04    test      byte ptr [0x487], 4
0x000000000000330b:  74 11             je        0x331e
0x000000000000330d:  BA DA 03          mov       dx, 0x3da
0x0000000000003310:  EC                in        al, dx
0x0000000000003311:  A8 08             test      al, 8
0x0000000000003313:  74 FB             je        0x3310
0x0000000000003315:  83 EA 02          sub       dx, 2
0x0000000000003318:  A0 65 04          mov       al, byte ptr [0x465]
0x000000000000331b:  24 F7             and       al, 0xf7
0x000000000000331d:  EE                out       dx, al
0x000000000000331e:  8C C0             mov       ax, es
0x0000000000003320:  8E D8             mov       ds, ax
0x0000000000003322:  58                pop       ax
0x0000000000003323:  5A                pop       dx
0x0000000000003324:  3B 0E 4A 04       cmp       cx, word ptr [0x44a]
0x0000000000003328:  75 15             jne       0x333f
0x000000000000332a:  8B D8             mov       bx, ax
0x000000000000332c:  8A C1             mov       al, cl
0x000000000000332e:  F6 E6             mul       dh
0x0000000000003330:  8B C8             mov       cx, ax
0x0000000000003332:  F3 A5             rep movsw word ptr es:[di], word ptr [si]
0x0000000000003334:  8B CB             mov       cx, bx
0x0000000000003336:  B0 20             mov       al, 0x20
0x0000000000003338:  8A 66 03          mov       ah, byte ptr [bp + 3]
0x000000000000333b:  F3 AB             rep stosw word ptr es:[di], ax
0x000000000000333d:  EB 27             jmp       0x3366
0x000000000000333f:  0A F6             or        dh, dh
0x0000000000003341:  74 12             je        0x3355
0x0000000000003343:  51                push      cx
0x0000000000003344:  56                push      si
0x0000000000003345:  8B C7             mov       ax, di
0x0000000000003347:  F3 A5             rep movsw word ptr es:[di], word ptr [si]
0x0000000000003349:  8B F8             mov       di, ax
0x000000000000334b:  5E                pop       si
0x000000000000334c:  59                pop       cx
0x000000000000334d:  03 F3             add       si, bx
0x000000000000334f:  03 FB             add       di, bx
0x0000000000003351:  FE CE             dec       dh
0x0000000000003353:  75 EE             jne       0x3343
0x0000000000003355:  B0 20             mov       al, 0x20
0x0000000000003357:  8A 66 03          mov       ah, byte ptr [bp + 3]
0x000000000000335a:  51                push      cx
0x000000000000335b:  57                push      di
0x000000000000335c:  F3 AB             rep stosw word ptr es:[di], ax
0x000000000000335e:  5F                pop       di
0x000000000000335f:  59                pop       cx
0x0000000000003360:  03 FB             add       di, bx
0x0000000000003362:  FE CA             dec       dl
0x0000000000003364:  75 F4             jne       0x335a
0x0000000000003366:  2E 8E 1E 47 23    mov       ds, word ptr cs:[0x2347]
0x000000000000336b:  A0 49 04          mov       al, byte ptr [0x449]
0x000000000000336e:  3C 02             cmp       al, 2
0x0000000000003370:  72 12             jb        0x3384
0x0000000000003372:  3C 03             cmp       al, 3
0x0000000000003374:  77 0E             ja        0x3384
0x0000000000003376:  F6 06 87 04 04    test      byte ptr [0x487], 4
0x000000000000337b:  74 07             je        0x3384
0x000000000000337d:  BA D8 03          mov       dx, 0x3d8
0x0000000000003380:  A0 65 04          mov       al, byte ptr [0x465]
0x0000000000003383:  EE                out       dx, al
0x0000000000003384:  83 C4 04          add       sp, 4
0x0000000000003387:  C3                ret       
0x0000000000003388:  80 FC 06          cmp       ah, 6
0x000000000000338b:  74 04             je        0x3391
0x000000000000338d:  D0 E1             shl       cl, 1
0x000000000000338f:  D0 E2             shl       dl, 1
0x0000000000003391:  8B F2             mov       si, dx
0x0000000000003393:  8A D8             mov       bl, al
0x0000000000003395:  8A C5             mov       al, ch
0x0000000000003397:  32 E4             xor       ah, ah
0x0000000000003399:  BF 40 01          mov       di, 0x140
0x000000000000339c:  F7 E7             mul       di
0x000000000000339e:  02 C1             add       al, cl
0x00000000000033a0:  80 D4 00          adc       ah, 0
0x00000000000033a3:  8B 3E 4E 04       mov       di, word ptr [0x44e]
0x00000000000033a7:  03 F8             add       di, ax
0x00000000000033a9:  8A C3             mov       al, bl
0x00000000000033ab:  32 E4             xor       ah, ah
0x00000000000033ad:  BA 40 01          mov       dx, 0x140
0x00000000000033b0:  F7 E2             mul       dx
0x00000000000033b2:  8B D6             mov       dx, si
0x00000000000033b4:  50                push      ax
0x00000000000033b5:  BB 50 00          mov       bx, 0x50
0x00000000000033b8:  2A DA             sub       bl, dl
0x00000000000033ba:  80 DF 00          sbb       bh, 0
0x00000000000033bd:  8A 6E 03          mov       ch, byte ptr [bp + 3]
0x00000000000033c0:  80 7E 01 07       cmp       byte ptr [bp + 1], 7
0x00000000000033c4:  BD 00 20          mov       bp, 0x2000
0x00000000000033c7:  74 70             je        0x3439
0x00000000000033c9:  8A CA             mov       cl, dl
0x00000000000033cb:  8B F7             mov       si, di
0x00000000000033cd:  03 F0             add       si, ax
0x00000000000033cf:  58                pop       ax
0x00000000000033d0:  5A                pop       dx
0x00000000000033d1:  51                push      cx
0x00000000000033d2:  32 ED             xor       ch, ch
0x00000000000033d4:  8C C0             mov       ax, es
0x00000000000033d6:  8E D8             mov       ds, ax
0x00000000000033d8:  0A F6             or        dh, dh
0x00000000000033da:  74 30             je        0x340c
0x00000000000033dc:  D0 E6             shl       dh, 1
0x00000000000033de:  D0 E6             shl       dh, 1
0x00000000000033e0:  8B C1             mov       ax, cx
0x00000000000033e2:  8B C8             mov       cx, ax
0x00000000000033e4:  D1 E9             shr       cx, 1
0x00000000000033e6:  F3 A5             rep movsw word ptr es:[di], word ptr [si]
0x00000000000033e8:  D1 D1             rcl       cx, 1
0x00000000000033ea:  F3 A4             rep movsb byte ptr es:[di], byte ptr [si]
0x00000000000033ec:  2B F8             sub       di, ax
0x00000000000033ee:  2B F0             sub       si, ax
0x00000000000033f0:  03 F5             add       si, bp
0x00000000000033f2:  03 FD             add       di, bp
0x00000000000033f4:  8B C8             mov       cx, ax
0x00000000000033f6:  D1 E9             shr       cx, 1
0x00000000000033f8:  F3 A5             rep movsw word ptr es:[di], word ptr [si]
0x00000000000033fa:  D1 D1             rcl       cx, 1
0x00000000000033fc:  F3 A4             rep movsb byte ptr es:[di], byte ptr [si]
0x00000000000033fe:  2B F5             sub       si, bp
0x0000000000003400:  2B FD             sub       di, bp
0x0000000000003402:  03 F3             add       si, bx
0x0000000000003404:  03 FB             add       di, bx
0x0000000000003406:  FE CE             dec       dh
0x0000000000003408:  75 D8             jne       0x33e2
0x000000000000340a:  8B C8             mov       cx, ax
0x000000000000340c:  58                pop       ax
0x000000000000340d:  8A C4             mov       al, ah
0x000000000000340f:  D0 E2             shl       dl, 1
0x0000000000003411:  D0 E2             shl       dl, 1
0x0000000000003413:  8B F1             mov       si, cx
0x0000000000003415:  8B CE             mov       cx, si
0x0000000000003417:  D1 E9             shr       cx, 1
0x0000000000003419:  F3 AB             rep stosw word ptr es:[di], ax
0x000000000000341b:  D1 D1             rcl       cx, 1
0x000000000000341d:  F3 AA             rep stosb byte ptr es:[di], al
0x000000000000341f:  2B FE             sub       di, si
0x0000000000003421:  03 FD             add       di, bp
0x0000000000003423:  8B CE             mov       cx, si
0x0000000000003425:  D1 E9             shr       cx, 1
0x0000000000003427:  F3 AB             rep stosw word ptr es:[di], ax
0x0000000000003429:  D1 D1             rcl       cx, 1
0x000000000000342b:  F3 AA             rep stosb byte ptr es:[di], al
0x000000000000342d:  2B FD             sub       di, bp
0x000000000000342f:  03 FB             add       di, bx
0x0000000000003431:  FE CA             dec       dl
0x0000000000003433:  75 E0             jne       0x3415
0x0000000000003435:  83 C4 04          add       sp, 4
0x0000000000003438:  C3                ret       
0x0000000000003439:  F7 D8             neg       ax
0x000000000000343b:  F7 DB             neg       bx
0x000000000000343d:  F7 DD             neg       bp
0x000000000000343f:  81 C7 F0 20       add       di, 0x20f0
0x0000000000003443:  80 3E 49 04 06    cmp       byte ptr [0x449], 6
0x0000000000003448:  74 01             je        0x344b
0x000000000000344a:  47                inc       di
0x000000000000344b:  8A CA             mov       cl, dl
0x000000000000344d:  8B F7             mov       si, di
0x000000000000344f:  03 F0             add       si, ax
0x0000000000003451:  58                pop       ax
0x0000000000003452:  5A                pop       dx
0x0000000000003453:  51                push      cx
0x0000000000003454:  32 ED             xor       ch, ch
0x0000000000003456:  8C C0             mov       ax, es
0x0000000000003458:  8E D8             mov       ds, ax
0x000000000000345a:  0A F6             or        dh, dh
0x000000000000345c:  74 3A             je        0x3498
0x000000000000345e:  D0 E6             shl       dh, 1
0x0000000000003460:  D0 E6             shl       dh, 1
0x0000000000003462:  8B C1             mov       ax, cx
0x0000000000003464:  8B C8             mov       cx, ax
0x0000000000003466:  D1 E9             shr       cx, 1
0x0000000000003468:  73 01             jae       0x346b
0x000000000000346a:  A4                movsb     byte ptr es:[di], byte ptr [si]
0x000000000000346b:  E3 06             jcxz      0x3473
0x000000000000346d:  4E                dec       si
0x000000000000346e:  4F                dec       di
0x000000000000346f:  F3 A5             rep movsw word ptr es:[di], word ptr [si]
0x0000000000003471:  46                inc       si
0x0000000000003472:  47                inc       di
0x0000000000003473:  03 F0             add       si, ax
0x0000000000003475:  03 F8             add       di, ax
0x0000000000003477:  03 F5             add       si, bp
0x0000000000003479:  03 FD             add       di, bp
0x000000000000347b:  8B C8             mov       cx, ax
0x000000000000347d:  D1 E9             shr       cx, 1
0x000000000000347f:  73 01             jae       0x3482
0x0000000000003481:  A4                movsb     byte ptr es:[di], byte ptr [si]
0x0000000000003482:  E3 06             jcxz      0x348a
0x0000000000003484:  4E                dec       si
0x0000000000003485:  4F                dec       di
0x0000000000003486:  F3 A5             rep movsw word ptr es:[di], word ptr [si]
0x0000000000003488:  46                inc       si
0x0000000000003489:  47                inc       di
0x000000000000348a:  2B F5             sub       si, bp
0x000000000000348c:  2B FD             sub       di, bp
0x000000000000348e:  03 F3             add       si, bx
0x0000000000003490:  03 FB             add       di, bx
0x0000000000003492:  FE CE             dec       dh
0x0000000000003494:  75 CE             jne       0x3464
0x0000000000003496:  8B C8             mov       cx, ax
0x0000000000003498:  58                pop       ax
0x0000000000003499:  8A C4             mov       al, ah
0x000000000000349b:  D0 E2             shl       dl, 1
0x000000000000349d:  D0 E2             shl       dl, 1
0x000000000000349f:  8B F1             mov       si, cx
0x00000000000034a1:  8B CE             mov       cx, si
0x00000000000034a3:  D1 E9             shr       cx, 1
0x00000000000034a5:  73 01             jae       0x34a8
0x00000000000034a7:  AA                stosb     byte ptr es:[di], al
0x00000000000034a8:  E3 04             jcxz      0x34ae
0x00000000000034aa:  4F                dec       di
0x00000000000034ab:  F3 AB             rep stosw word ptr es:[di], ax
0x00000000000034ad:  47                inc       di
0x00000000000034ae:  03 FE             add       di, si
0x00000000000034b0:  03 FD             add       di, bp
0x00000000000034b2:  8B CE             mov       cx, si
0x00000000000034b4:  D1 E9             shr       cx, 1
0x00000000000034b6:  73 01             jae       0x34b9
0x00000000000034b8:  AA                stosb     byte ptr es:[di], al
0x00000000000034b9:  E3 04             jcxz      0x34bf
0x00000000000034bb:  4F                dec       di
0x00000000000034bc:  F3 AB             rep stosw word ptr es:[di], ax
0x00000000000034be:  47                inc       di
0x00000000000034bf:  2B FD             sub       di, bp
0x00000000000034c1:  03 FB             add       di, bx
0x00000000000034c3:  FE CA             dec       dl
0x00000000000034c5:  75 DA             jne       0x34a1
0x00000000000034c7:  83 C4 04          add       sp, 4
0x00000000000034ca:  C3                ret       
0x00000000000034cb:  FD                std       
0x00000000000034cc:  8B C2             mov       ax, dx
0x00000000000034ce:  8B F2             mov       si, dx
0x00000000000034d0:  8B F8             mov       di, ax
0x00000000000034d2:  81 E7 FF 00       and       di, 0xff
0x00000000000034d6:  8A C4             mov       al, ah
0x00000000000034d8:  F6 26 4A 04       mul       byte ptr [0x44a]
0x00000000000034dc:  F7 26 85 04       mul       word ptr [0x485]
0x00000000000034e0:  03 F8             add       di, ax
0x00000000000034e2:  32 E4             xor       ah, ah
0x00000000000034e4:  A0 62 04          mov       al, byte ptr [0x462]
0x00000000000034e7:  F7 26 4C 04       mul       word ptr [0x44c]
0x00000000000034eb:  03 F8             add       di, ax
0x00000000000034ed:  8B 1E 85 04       mov       bx, word ptr [0x485]
0x00000000000034f1:  4B                dec       bx
0x00000000000034f2:  A1 4A 04          mov       ax, word ptr [0x44a]
0x00000000000034f5:  F7 E3             mul       bx
0x00000000000034f7:  03 F8             add       di, ax
0x00000000000034f9:  8B D6             mov       dx, si
0x00000000000034fb:  EB 21             jmp       0x351e
0x00000000000034fd:  8B F2             mov       si, dx
0x00000000000034ff:  8B F8             mov       di, ax
0x0000000000003501:  81 E7 FF 00       and       di, 0xff
0x0000000000003505:  8A C4             mov       al, ah
0x0000000000003507:  F6 26 4A 04       mul       byte ptr [0x44a]
0x000000000000350b:  F7 26 85 04       mul       word ptr [0x485]
0x000000000000350f:  03 F8             add       di, ax
0x0000000000003511:  32 E4             xor       ah, ah
0x0000000000003513:  A0 62 04          mov       al, byte ptr [0x462]
0x0000000000003516:  F7 26 4C 04       mul       word ptr [0x44c]
0x000000000000351a:  03 F8             add       di, ax
0x000000000000351c:  8B D6             mov       dx, si
0x000000000000351e:  2B D1             sub       dx, cx
0x0000000000003520:  FE C6             inc       dh
0x0000000000003522:  FE C2             inc       dl
0x0000000000003524:  8A 46 00          mov       al, byte ptr [bp]
0x0000000000003527:  8A E6             mov       ah, dh
0x0000000000003529:  0A C0             or        al, al
0x000000000000352b:  74 04             je        0x3531
0x000000000000352d:  2A E0             sub       ah, al
0x000000000000352f:  77 04             ja        0x3535
0x0000000000003531:  8A C6             mov       al, dh
0x0000000000003533:  32 E4             xor       ah, ah
0x0000000000003535:  8B C8             mov       cx, ax
0x0000000000003537:  8B F2             mov       si, dx
0x0000000000003539:  B8 05 01          mov       ax, 0x105
0x000000000000353c:  BA CE 03          mov       dx, 0x3ce
0x000000000000353f:  EF                out       dx, ax
0x0000000000003540:  B8 02 0F          mov       ax, 0xf02
0x0000000000003543:  BA C4 03          mov       dx, 0x3c4
0x0000000000003546:  EF                out       dx, ax
0x0000000000003547:  8B C1             mov       ax, cx
0x0000000000003549:  50                push      ax
0x000000000000354a:  8B 1E 4A 04       mov       bx, word ptr [0x44a]
0x000000000000354e:  F6 E3             mul       bl
0x0000000000003550:  F7 26 85 04       mul       word ptr [0x485]
0x0000000000003554:  8B C8             mov       cx, ax
0x0000000000003556:  8B D6             mov       dx, si
0x0000000000003558:  2A DA             sub       bl, dl
0x000000000000355a:  80 DF 00          sbb       bh, 0
0x000000000000355d:  80 7E 01 07       cmp       byte ptr [bp + 1], 7
0x0000000000003561:  75 04             jne       0x3567
0x0000000000003563:  F7 D8             neg       ax
0x0000000000003565:  F7 DB             neg       bx
0x0000000000003567:  8B F7             mov       si, di
0x0000000000003569:  03 F0             add       si, ax
0x000000000000356b:  8B C1             mov       ax, cx
0x000000000000356d:  8A CA             mov       cl, dl
0x000000000000356f:  32 ED             xor       ch, ch
0x0000000000003571:  5A                pop       dx
0x0000000000003572:  3B 0E 4A 04       cmp       cx, word ptr [0x44a]
0x0000000000003576:  75 33             jne       0x35ab
0x0000000000003578:  8B D8             mov       bx, ax
0x000000000000357a:  8A C1             mov       al, cl
0x000000000000357c:  F6 E6             mul       dh
0x000000000000357e:  F7 26 85 04       mul       word ptr [0x485]
0x0000000000003582:  8B C8             mov       cx, ax
0x0000000000003584:  B8 00 A0          mov       ax, 0xa000
0x0000000000003587:  8E C0             mov       es, ax
0x0000000000003589:  8E D8             mov       ds, ax
0x000000000000358b:  F3 A4             rep movsb byte ptr es:[di], byte ptr [si]
0x000000000000358d:  8B CB             mov       cx, bx
0x000000000000358f:  BA CE 03          mov       dx, 0x3ce
0x0000000000003592:  B8 05 00          mov       ax, 5
0x0000000000003595:  EF                out       dx, ax
0x0000000000003596:  8A 66 03          mov       ah, byte ptr [bp + 3]
0x0000000000003599:  32 C0             xor       al, al
0x000000000000359b:  EF                out       dx, ax
0x000000000000359c:  FE C0             inc       al
0x000000000000359e:  EF                out       dx, ax
0x000000000000359f:  33 C0             xor       ax, ax
0x00000000000035a1:  F3 AA             rep stosb byte ptr es:[di], al
0x00000000000035a3:  EF                out       dx, ax
0x00000000000035a4:  FE C0             inc       al
0x00000000000035a6:  EF                out       dx, ax
0x00000000000035a7:  83 C4 04          add       sp, 4
0x00000000000035aa:  C3                ret       
0x00000000000035ab:  A0 85 04          mov       al, byte ptr [0x485]
0x00000000000035ae:  F6 E6             mul       dh
0x00000000000035b0:  52                push      dx
0x00000000000035b1:  8B D0             mov       dx, ax
0x00000000000035b3:  B8 00 A0          mov       ax, 0xa000
0x00000000000035b6:  8E D8             mov       ds, ax
0x00000000000035b8:  8E C0             mov       es, ax
0x00000000000035ba:  0B D2             or        dx, dx
0x00000000000035bc:  74 0D             je        0x35cb
0x00000000000035be:  8B C1             mov       ax, cx
0x00000000000035c0:  F3 A4             rep movsb byte ptr es:[di], byte ptr [si]
0x00000000000035c2:  8B C8             mov       cx, ax
0x00000000000035c4:  03 F3             add       si, bx
0x00000000000035c6:  03 FB             add       di, bx
0x00000000000035c8:  4A                dec       dx
0x00000000000035c9:  75 F3             jne       0x35be
0x00000000000035cb:  2E 8E 1E 47 23    mov       ds, word ptr cs:[0x2347]
0x00000000000035d0:  5E                pop       si
0x00000000000035d1:  BA CE 03          mov       dx, 0x3ce
0x00000000000035d4:  B8 05 00          mov       ax, 5
0x00000000000035d7:  EF                out       dx, ax
0x00000000000035d8:  8A 66 03          mov       ah, byte ptr [bp + 3]
0x00000000000035db:  32 C0             xor       al, al
0x00000000000035dd:  EF                out       dx, ax
0x00000000000035de:  FE C0             inc       al
0x00000000000035e0:  EF                out       dx, ax
0x00000000000035e1:  8B D6             mov       dx, si
0x00000000000035e3:  A0 85 04          mov       al, byte ptr [0x485]
0x00000000000035e6:  F6 E2             mul       dl
0x00000000000035e8:  8B D0             mov       dx, ax
0x00000000000035ea:  33 C0             xor       ax, ax
0x00000000000035ec:  8B F1             mov       si, cx
0x00000000000035ee:  F3 AA             rep stosb byte ptr es:[di], al
0x00000000000035f0:  03 FB             add       di, bx
0x00000000000035f2:  8B CE             mov       cx, si
0x00000000000035f4:  4A                dec       dx
0x00000000000035f5:  75 F5             jne       0x35ec
0x00000000000035f7:  BA CE 03          mov       dx, 0x3ce
0x00000000000035fa:  EF                out       dx, ax
0x00000000000035fb:  FE C0             inc       al
0x00000000000035fd:  EF                out       dx, ax
0x00000000000035fe:  83 C4 04          add       sp, 4
0x0000000000003601:  C3                ret       
0x0000000000003602:  FD                std       
0x0000000000003603:  8B C2             mov       ax, dx
0x0000000000003605:  52                push      dx
0x0000000000003606:  8B F8             mov       di, ax
0x0000000000003608:  81 E7 FF 00       and       di, 0xff
0x000000000000360c:  8A C4             mov       al, ah
0x000000000000360e:  F6 26 4A 04       mul       byte ptr [0x44a]
0x0000000000003612:  F7 26 85 04       mul       word ptr [0x485]
0x0000000000003616:  03 F8             add       di, ax
0x0000000000003618:  8B 1E 85 04       mov       bx, word ptr [0x485]
0x000000000000361c:  4B                dec       bx
0x000000000000361d:  A1 4A 04          mov       ax, word ptr [0x44a]
0x0000000000003620:  F7 E3             mul       bx
0x0000000000003622:  03 F8             add       di, ax
0x0000000000003624:  D1 E7             shl       di, 1
0x0000000000003626:  D1 E7             shl       di, 1
0x0000000000003628:  D1 E7             shl       di, 1
0x000000000000362a:  83 C7 06          add       di, 6
0x000000000000362d:  5A                pop       dx
0x000000000000362e:  2B D1             sub       dx, cx
0x0000000000003630:  FE C6             inc       dh
0x0000000000003632:  FE C2             inc       dl
0x0000000000003634:  8A 46 00          mov       al, byte ptr [bp]
0x0000000000003637:  8A E6             mov       ah, dh
0x0000000000003639:  0A C0             or        al, al
0x000000000000363b:  74 04             je        0x3641
0x000000000000363d:  2A E0             sub       ah, al
0x000000000000363f:  77 04             ja        0x3645
0x0000000000003641:  8A C6             mov       al, dh
0x0000000000003643:  32 E4             xor       ah, ah
0x0000000000003645:  50                push      ax
0x0000000000003646:  8B F2             mov       si, dx
0x0000000000003648:  8B 1E 4A 04       mov       bx, word ptr [0x44a]
0x000000000000364c:  F6 E3             mul       bl
0x000000000000364e:  F7 26 85 04       mul       word ptr [0x485]
0x0000000000003652:  8B D6             mov       dx, si
0x0000000000003654:  D1 E0             shl       ax, 1
0x0000000000003656:  D1 E0             shl       ax, 1
0x0000000000003658:  D1 E0             shl       ax, 1
0x000000000000365a:  50                push      ax
0x000000000000365b:  2A DA             sub       bl, dl
0x000000000000365d:  80 DF 00          sbb       bh, 0
0x0000000000003660:  80 7E 01 07       cmp       byte ptr [bp + 1], 7
0x0000000000003664:  75 04             jne       0x366a
0x0000000000003666:  F7 D8             neg       ax
0x0000000000003668:  F7 DB             neg       bx
0x000000000000366a:  8A CA             mov       cl, dl
0x000000000000366c:  B5 00             mov       ch, 0
0x000000000000366e:  8B F7             mov       si, di
0x0000000000003670:  03 F0             add       si, ax
0x0000000000003672:  58                pop       ax
0x0000000000003673:  5A                pop       dx
0x0000000000003674:  D1 E3             shl       bx, 1
0x0000000000003676:  D1 E3             shl       bx, 1
0x0000000000003678:  D1 E3             shl       bx, 1
0x000000000000367a:  D1 E1             shl       cx, 1
0x000000000000367c:  D1 E1             shl       cx, 1
0x000000000000367e:  A0 85 04          mov       al, byte ptr [0x485]
0x0000000000003681:  F6 E6             mul       dh
0x0000000000003683:  52                push      dx
0x0000000000003684:  8B D0             mov       dx, ax
0x0000000000003686:  B8 00 A0          mov       ax, 0xa000
0x0000000000003689:  8E D8             mov       ds, ax
0x000000000000368b:  8E C0             mov       es, ax
0x000000000000368d:  0B D2             or        dx, dx
0x000000000000368f:  74 0D             je        0x369e
0x0000000000003691:  8B C1             mov       ax, cx
0x0000000000003693:  F3 A5             rep movsw word ptr es:[di], word ptr [si]
0x0000000000003695:  8B C8             mov       cx, ax
0x0000000000003697:  03 F3             add       si, bx
0x0000000000003699:  03 FB             add       di, bx
0x000000000000369b:  4A                dec       dx
0x000000000000369c:  75 F3             jne       0x3691
0x000000000000369e:  5A                pop       dx
0x000000000000369f:  2E 8E 1E 47 23    mov       ds, word ptr cs:[0x2347]
0x00000000000036a4:  A0 85 04          mov       al, byte ptr [0x485]
0x00000000000036a7:  F6 E2             mul       dl
0x00000000000036a9:  8B D0             mov       dx, ax
0x00000000000036ab:  8A 46 03          mov       al, byte ptr [bp + 3]
0x00000000000036ae:  8A E0             mov       ah, al
0x00000000000036b0:  8B F1             mov       si, cx
0x00000000000036b2:  F3 AB             rep stosw word ptr es:[di], ax
0x00000000000036b4:  03 FB             add       di, bx
0x00000000000036b6:  8B CE             mov       cx, si
0x00000000000036b8:  4A                dec       dx
0x00000000000036b9:  75 F5             jne       0x36b0
0x00000000000036bb:  83 C4 04          add       sp, 4
0x00000000000036be:  C3                ret       
0x00000000000036bf:  00 E8             add       al, ch
0x00000000000036c1:  04 00             add       al, 0
0x00000000000036c3:  89 46 10          mov       word ptr [bp + 0x10], ax
0x00000000000036c6:  C3                ret       
0x00000000000036c7:  8A 26 49 04       mov       ah, byte ptr [0x449]
0x00000000000036cb:  80 FC 07          cmp       ah, 7
0x00000000000036ce:  76 12             jbe       0x36e2
0x00000000000036d0:  80 FC 0C          cmp       ah, 0xc
0x00000000000036d3:  76 4C             jbe       0x3721
0x00000000000036d5:  80 FC 13          cmp       ah, 0x13
0x00000000000036d8:  74 2E             je        0x3708
0x00000000000036da:  77 03             ja        0x36df
0x00000000000036dc:  E9 FF 00          jmp       0x37de
0x00000000000036df:  E9 8E CD          jmp       0x470
0x00000000000036e2:  8B D0             mov       dx, ax
0x00000000000036e4:  A1 10 04          mov       ax, word ptr [0x410]
0x00000000000036e7:  24 30             and       al, 0x30
0x00000000000036e9:  3C 30             cmp       al, 0x30
0x00000000000036eb:  B8 00 B0          mov       ax, 0xb000
0x00000000000036ee:  74 02             je        0x36f2
0x00000000000036f0:  B4 B8             mov       ah, 0xb8
0x00000000000036f2:  8E C0             mov       es, ax
0x00000000000036f4:  8B C2             mov       ax, dx
0x00000000000036f6:  80 FC 02          cmp       ah, 2
0x00000000000036f9:  72 10             jb        0x370b
0x00000000000036fb:  80 FC 04          cmp       ah, 4
0x00000000000036fe:  72 29             jb        0x3729
0x0000000000003700:  80 FC 07          cmp       ah, 7
0x0000000000003703:  74 06             je        0x370b
0x0000000000003705:  EB 4A             jmp       0x3751
0x0000000000003707:  90                nop       
0x0000000000003708:  E9 73 01          jmp       0x387e
0x000000000000370b:  0A FF             or        bh, bh

0x000000000000370d:  75 13             jne        0x3722
0x000000000000370f:  8B 1E 50 04       mov        bx, word ptr [0x450]
0x0000000000003713:  A0 4A 04          mov        al, byte ptr [0x44a]
0x0000000000003716:  F6 E7             mul        bh
0x0000000000003718:  32 FF             xor        bh, bh
0x000000000000371a:  03 D8             add        bx, ax
0x000000000000371c:  D1 E3             shl        bx, 1
0x000000000000371e:  26 8B 07          mov        ax, word ptr es:[bx]
0x0000000000003721:  C3                ret        
0x0000000000003722:  E8 15 02          call       0x393a
0x0000000000003725:  26 8B 05          mov        ax, word ptr es:[di]
0x0000000000003728:  C3                ret        
0x0000000000003729:  F6 06 87 04 04    test       byte ptr [0x487], 4
0x000000000000372e:  74 DB             je         0x370b
0x0000000000003730:  E8 07 02          call       0x393a
0x0000000000003733:  8B 16 63 04       mov        dx, word ptr [0x463]
0x0000000000003737:  83 C2 06          add        dx, 6
0x000000000000373a:  8C C0             mov        ax, es
0x000000000000373c:  8E D8             mov        ds, ax
0x000000000000373e:  8B F7             mov        si, di
0x0000000000003740:  EC                in         al, dx
0x0000000000003741:  24 01             and        al, 1
0x0000000000003743:  75 FB             jne        0x3740
0x0000000000003745:  EC                in         al, dx
0x0000000000003746:  24 01             and        al, 1
0x0000000000003748:  74 FB             je         0x3745
0x000000000000374a:  AD                lodsw      ax, word ptr [si]
0x000000000000374b:  2E 8E 1E 49 23    mov        ds, word ptr cs:[0x2349]
0x0000000000003750:  C3                ret        
0x0000000000003751:  A0 51 04          mov        al, byte ptr [0x451]
0x0000000000003754:  F6 26 4A 04       mul        byte ptr [0x44a]
0x0000000000003758:  8B F8             mov        di, ax
0x000000000000375a:  D1 E7             shl        di, 1
0x000000000000375c:  D1 E7             shl        di, 1
0x000000000000375e:  A0 50 04          mov        al, byte ptr [0x450]
0x0000000000003761:  32 E4             xor        ah, ah
0x0000000000003763:  03 F8             add        di, ax
0x0000000000003765:  8A 26 49 04       mov        ah, byte ptr [0x449]
0x0000000000003769:  80 FC 06          cmp        ah, 6
0x000000000000376c:  74 02             je         0x3770
0x000000000000376e:  D1 E7             shl        di, 1
0x0000000000003770:  81 C7 F0 20       add        di, 0x20f0
0x0000000000003774:  80 FC 06          cmp        ah, 6
0x0000000000003777:  8B F7             mov        si, di
0x0000000000003779:  8C C0             mov        ax, es
0x000000000000377b:  8E D8             mov        ds, ax
0x000000000000377d:  B9 04 00          mov        cx, 4
0x0000000000003780:  74 15             je         0x3797
0x0000000000003782:  E8 78 01          call       0x38fd
0x0000000000003785:  8A FB             mov        bh, bl
0x0000000000003787:  81 EE 02 20       sub        si, 0x2002
0x000000000000378b:  E8 6F 01          call       0x38fd
0x000000000000378e:  81 C6 AE 1F       add        si, 0x1fae
0x0000000000003792:  53                push       bx
0x0000000000003793:  E2 ED             loop       0x3782
0x0000000000003795:  EB 0F             jmp        0x37a6
0x0000000000003797:  AC                lodsb      al, byte ptr [si]
0x0000000000003798:  8A E0             mov        ah, al
0x000000000000379a:  81 EE 01 20       sub        si, 0x2001
0x000000000000379e:  AC                lodsb      al, byte ptr [si]
0x000000000000379f:  81 C6 AF 1F       add        si, 0x1faf
0x00000000000037a3:  50                push       ax
0x00000000000037a4:  E2 F1             loop       0x3797
0x00000000000037a6:  8B F4             mov        si, sp
0x00000000000037a8:  8C D0             mov        ax, ss
0x00000000000037aa:  8E D8             mov        ds, ax
0x00000000000037ac:  8C C8             mov        ax, cs
0x00000000000037ae:  8E C0             mov        es, ax
0x00000000000037b0:  BF 87 58          mov        di, 0x5887
0x00000000000037b3:  BA 80 00          mov        dx, 0x80
0x00000000000037b6:  E8 59 01          call       0x3912
0x00000000000037b9:  75 1A             jne        0x37d5
0x00000000000037bb:  2E 8E 06 49 23    mov        es, word ptr cs:[0x2349]
0x00000000000037c0:  26 C4 3E 7C 00    les        di, ptr es:[0x7c]
0x00000000000037c5:  8C C0             mov        ax, es
0x00000000000037c7:  0B C7             or         ax, di
0x00000000000037c9:  74 0A             je         0x37d5
0x00000000000037cb:  BA 80 00          mov        dx, 0x80
0x00000000000037ce:  E8 41 01          call       0x3912
0x00000000000037d1:  74 02             je         0x37d5
0x00000000000037d3:  04 80             add        al, 0x80
0x00000000000037d5:  2E 8E 1E 49 23    mov        ds, word ptr cs:[0x2349]
0x00000000000037da:  83 C4 08          add        sp, 8
0x00000000000037dd:  C3                ret        
0x00000000000037de:  B8 00 A0          mov        ax, 0xa000
0x00000000000037e1:  8E C0             mov        es, ax
0x00000000000037e3:  8A C7             mov        al, bh
0x00000000000037e5:  32 E4             xor        ah, ah
0x00000000000037e7:  D1 E0             shl        ax, 1
0x00000000000037e9:  8B F0             mov        si, ax
0x00000000000037eb:  8B 84 50 04       mov        ax, word ptr [si + 0x450]
0x00000000000037ef:  8B F0             mov        si, ax
0x00000000000037f1:  81 E6 FF 00       and        si, 0xff
0x00000000000037f5:  8A C4             mov        al, ah
0x00000000000037f7:  F6 26 4A 04       mul        byte ptr [0x44a]
0x00000000000037fb:  F7 26 85 04       mul        word ptr [0x485]
0x00000000000037ff:  03 F0             add        si, ax
0x0000000000003801:  32 E4             xor        ah, ah
0x0000000000003803:  8A C7             mov        al, bh
0x0000000000003805:  F7 26 4C 04       mul        word ptr [0x44c]
0x0000000000003809:  03 F0             add        si, ax
0x000000000000380b:  A0 85 04          mov        al, byte ptr [0x485]
0x000000000000380e:  FE C8             dec        al
0x0000000000003810:  F6 26 4A 04       mul        byte ptr [0x44a]
0x0000000000003814:  03 F0             add        si, ax
0x0000000000003816:  B8 05 08          mov        ax, 0x805
0x0000000000003819:  BA CE 03          mov        dx, 0x3ce
0x000000000000381c:  EF                out        dx, ax
0x000000000000381d:  8B 0E 85 04       mov        cx, word ptr [0x485]
0x0000000000003821:  8B 1E 4A 04       mov        bx, word ptr [0x44a]
0x0000000000003825:  43                inc        bx
0x0000000000003826:  26 AC             lodsb      al, byte ptr es:[si]
0x0000000000003828:  8A E0             mov        ah, al
0x000000000000382a:  F6 D4             not        ah
0x000000000000382c:  50                push       ax
0x000000000000382d:  44                inc        sp
0x000000000000382e:  2B F3             sub        si, bx
0x0000000000003830:  E2 F4             loop       0x3826
0x0000000000003832:  B8 05 00          mov        ax, 5
0x0000000000003835:  EF                out        dx, ax
0x0000000000003836:  8B F4             mov        si, sp
0x0000000000003838:  32 C0             xor        al, al
0x000000000000383a:  2E 8E 06 49 23    mov        es, word ptr cs:[0x2349]
0x000000000000383f:  26 C4 1E 0C 01    les        bx, ptr es:[0x10c]
0x0000000000003844:  8B D6             mov        dx, si
0x0000000000003846:  83 3E 85 04 0E    cmp        word ptr [0x485], 0xe
0x000000000000384b:  75 07             jne        0x3854
0x000000000000384d:  E8 CD F7          call       0x301d
0x0000000000003850:  75 02             jne        0x3854
0x0000000000003852:  B4 05             mov        ah, 5
0x0000000000003854:  8B FB             mov        di, bx
0x0000000000003856:  8B 1E 85 04       mov        bx, word ptr [0x485]
0x000000000000385a:  B9 00 01          mov        cx, 0x100
0x000000000000385d:  51                push       cx
0x000000000000385e:  57                push       di
0x000000000000385f:  8B CB             mov        cx, bx
0x0000000000003861:  F3 36 A6          repe cmpsb byte ptr ss:[si], byte ptr es:[di]
0x0000000000003864:  5F                pop        di
0x0000000000003865:  59                pop        cx
0x0000000000003866:  74 0F             je         0x3877
0x0000000000003868:  03 FB             add        di, bx
0x000000000000386a:  0A E4             or         ah, ah
0x000000000000386c:  74 03             je         0x3871
0x000000000000386e:  83 C7 02          add        di, 2
0x0000000000003871:  8B F2             mov        si, dx
0x0000000000003873:  FE C0             inc        al
0x0000000000003875:  75 E6             jne        0x385d
0x0000000000003877:  B4 05             mov        ah, 5
0x0000000000003879:  03 26 85 04       add        sp, word ptr [0x485]
0x000000000000387d:  C3                ret        
0x000000000000387e:  B8 00 A0          mov        ax, 0xa000
0x0000000000003881:  8E C0             mov        es, ax
0x0000000000003883:  A1 50 04          mov        ax, word ptr [0x450]
0x0000000000003886:  8B F8             mov        di, ax
0x0000000000003888:  81 E7 FF 00       and        di, 0xff
0x000000000000388c:  8A C4             mov        al, ah
0x000000000000388e:  F6 26 4A 04       mul        byte ptr [0x44a]
0x0000000000003892:  F7 26 85 04       mul        word ptr [0x485]
0x0000000000003896:  03 F8             add        di, ax
0x0000000000003898:  D1 E7             shl        di, 1
0x000000000000389a:  D1 E7             shl        di, 1
0x000000000000389c:  D1 E7             shl        di, 1
0x000000000000389e:  A0 85 04          mov        al, byte ptr [0x485]
0x00000000000038a1:  FE C8             dec        al
0x00000000000038a3:  F6 26 4A 04       mul        byte ptr [0x44a]
0x00000000000038a7:  B1 03             mov        cl, 3
0x00000000000038a9:  D3 E0             shl        ax, cl
0x00000000000038ab:  8B F7             mov        si, di
0x00000000000038ad:  03 F0             add        si, ax
0x00000000000038af:  8B 16 4A 04       mov        dx, word ptr [0x44a]
0x00000000000038b3:  D3 E2             shl        dx, cl
0x00000000000038b5:  83 C2 08          add        dx, 8
0x00000000000038b8:  8B 0E 85 04       mov        cx, word ptr [0x485]
0x00000000000038bc:  B3 08             mov        bl, 8
0x00000000000038be:  32 E4             xor        ah, ah
0x00000000000038c0:  26 AC             lodsb      al, byte ptr es:[si]
0x00000000000038c2:  3C 01             cmp        al, 1
0x00000000000038c4:  F5                cmc        
0x00000000000038c5:  D0 D4             rcl        ah, 1
0x00000000000038c7:  FE CB             dec        bl
0x00000000000038c9:  75 F5             jne        0x38c0
0x00000000000038cb:  50                push       ax
0x00000000000038cc:  44                inc        sp
0x00000000000038cd:  2B F2             sub        si, dx
0x00000000000038cf:  E2 EB             loop       0x38bc
0x00000000000038d1:  8B F4             mov        si, sp
0x00000000000038d3:  32 C0             xor        al, al
0x00000000000038d5:  2E 8E 06 49 23    mov        es, word ptr cs:[0x2349]
0x00000000000038da:  26 C4 1E 0C 01    les        bx, ptr es:[0x10c]
0x00000000000038df:  8B D6             mov        dx, si
0x00000000000038e1:  8B FB             mov        di, bx
0x00000000000038e3:  8B 0E 85 04       mov        cx, word ptr [0x485]
0x00000000000038e7:  F3 36 A6          repe cmpsb byte ptr ss:[si], byte ptr es:[di]
0x00000000000038ea:  74 0A             je         0x38f6
0x00000000000038ec:  03 1E 85 04       add        bx, word ptr [0x485]
0x00000000000038f0:  8B F2             mov        si, dx
0x00000000000038f2:  FE C0             inc        al
0x00000000000038f4:  75 EB             jne        0x38e1
0x00000000000038f6:  32 E4             xor        ah, ah
0x00000000000038f8:  03 26 85 04       add        sp, word ptr [0x485]
0x00000000000038fc:  C3                ret        
0x00000000000038fd:  B2 08             mov        dl, 8
0x00000000000038ff:  32 DB             xor        bl, bl
0x0000000000003901:  AD                lodsw      ax, word ptr [si]
0x0000000000003902:  86 C4             xchg       ah, al
0x0000000000003904:  D1 E0             shl        ax, 1
0x0000000000003906:  79 01             jns        0x3909
0x0000000000003908:  F9                stc        
0x0000000000003909:  D0 D3             rcl        bl, 1
0x000000000000390b:  D1 E0             shl        ax, 1
0x000000000000390d:  FE CA             dec        dl
0x000000000000390f:  75 F3             jne        0x3904
0x0000000000003911:  C3                ret        
0x0000000000003912:  8B DF             mov        bx, di
0x0000000000003914:  55                push       bp
0x0000000000003915:  8B C6             mov        ax, si
0x0000000000003917:  8B EF             mov        bp, di
0x0000000000003919:  B9 04 00          mov        cx, 4
0x000000000000391c:  F3 A7             repe cmpsw word ptr [si], word ptr es:[di]
0x000000000000391e:  8B FD             mov        di, bp
0x0000000000003920:  74 0C             je         0x392e
0x0000000000003922:  83 C7 08          add        di, 8
0x0000000000003925:  8B F0             mov        si, ax
0x0000000000003927:  4A                dec        dx
0x0000000000003928:  75 EB             jne        0x3915
0x000000000000392a:  5D                pop        bp
0x000000000000392b:  33 C0             xor        ax, ax
0x000000000000392d:  C3                ret        
0x000000000000392e:  2B FB             sub        di, bx
0x0000000000003930:  B1 03             mov        cl, 3
0x0000000000003932:  D3 EF             shr        di, cl
0x0000000000003934:  8B C7             mov        ax, di
0x0000000000003936:  0A C9             or         cl, cl
0x0000000000003938:  5D                pop        bp
0x0000000000003939:  C3                ret        
0x000000000000393a:  8A E3             mov        ah, bl
0x000000000000393c:  8B F8             mov        di, ax
0x000000000000393e:  8A DF             mov        bl, bh
0x0000000000003940:  32 FF             xor        bh, bh
0x0000000000003942:  A1 4C 04          mov        ax, word ptr [0x44c]
0x0000000000003945:  D1 E8             shr        ax, 1
0x0000000000003947:  F7 E3             mul        bx
0x0000000000003949:  8B D0             mov        dx, ax
0x000000000000394b:  D1 E3             shl        bx, 1
0x000000000000394d:  8B 9F 50 04       mov        bx, word ptr [bx + 0x450]
0x0000000000003951:  A0 4A 04          mov        al, byte ptr [0x44a]
0x0000000000003954:  F6 E7             mul        bh
0x0000000000003956:  03 C2             add        ax, dx
0x0000000000003958:  32 FF             xor        bh, bh
0x000000000000395a:  03 C3             add        ax, bx
0x000000000000395c:  D1 E0             shl        ax, 1
0x000000000000395e:  97                xchg       ax, di
0x000000000000395f:  C3                ret        
0x0000000000003960:  8A 26 49 04       mov        ah, byte ptr [0x449]
0x0000000000003964:  80 FC 07          cmp        ah, 7
0x0000000000003967:  76 20             jbe        0x3989
0x0000000000003969:  80 FC 0C          cmp        ah, 0xc
0x000000000000396c:  76 59             jbe        0x39c7
0x000000000000396e:  80 FC 13          cmp        ah, 0x13
0x0000000000003971:  74 13             je         0x3986
0x0000000000003973:  77 0E             ja         0x3983
0x0000000000003975:  80 FC 11          cmp        ah, 0x11
0x0000000000003978:  75 06             jne        0x3980
0x000000000000397a:  80 E3 80          and        bl, 0x80
0x000000000000397d:  80 CB 3F          or         bl, 0x3f
0x0000000000003980:  E9 94 01          jmp        0x3b17
0x0000000000003983:  E9 C9 CA          jmp        0x44f
0x0000000000003986:  E9 4F 02          jmp        0x3bd8
0x0000000000003989:  8A 16 10 04       mov        dl, byte ptr [0x410]
0x000000000000398d:  80 E2 30          and        dl, 0x30
0x0000000000003990:  80 FA 30          cmp        dl, 0x30
0x0000000000003993:  BA 00 B0          mov        dx, 0xb000
0x0000000000003996:  74 02             je         0x399a
0x0000000000003998:  B6 B8             mov        dh, 0xb8
0x000000000000399a:  8E C2             mov        es, dx
0x000000000000399c:  80 FC 07          cmp        ah, 7
0x000000000000399f:  74 0C             je         0x39ad
0x00000000000039a1:  80 FC 03          cmp        ah, 3
0x00000000000039a4:  77 28             ja         0x39ce
0x00000000000039a6:  F6 06 87 04 04    test       byte ptr [0x487], 4
0x00000000000039ab:  75 24             jne        0x39d1
0x00000000000039ad:  0A FF             or         bh, bh
0x00000000000039af:  75 17             jne        0x39c8
0x00000000000039b1:  8A E3             mov        ah, bl
0x00000000000039b3:  8B F8             mov        di, ax
0x00000000000039b5:  8B 1E 50 04       mov        bx, word ptr [0x450]
0x00000000000039b9:  A0 4A 04          mov        al, byte ptr [0x44a]
0x00000000000039bc:  F6 E7             mul        bh
0x00000000000039be:  32 FF             xor        bh, bh
0x00000000000039c0:  03 C3             add        ax, bx
0x00000000000039c2:  D1 E0             shl        ax, 1
0x00000000000039c4:  97                xchg       ax, di
0x00000000000039c5:  F3 AB             rep stosw  word ptr es:[di], ax
0x00000000000039c7:  C3                ret        
0x00000000000039c8:  E8 6F FF          call       0x393a
0x00000000000039cb:  F3 AB             rep stosw  word ptr es:[di], ax
0x00000000000039cd:  C3                ret        
0x00000000000039ce:  E9 8E 00          jmp        0x3a5f
0x00000000000039d1:  E8 66 FF          call       0x393a
0x00000000000039d4:  8B 16 63 04       mov        dx, word ptr [0x463]
0x00000000000039d8:  80 C2 06          add        dl, 6
0x00000000000039db:  8A D8             mov        bl, al
0x00000000000039dd:  EC                in         al, dx
0x00000000000039de:  A8 01             test       al, 1
0x00000000000039e0:  74 FB             je         0x39dd
0x00000000000039e2:  8A C3             mov        al, bl
0x00000000000039e4:  AB                stosw      word ptr es:[di], ax
0x00000000000039e5:  E2 F6             loop       0x39dd
0x00000000000039e7:  C3                ret        
0x00000000000039e8:  8A 26 49 04       mov        ah, byte ptr [0x449]
0x00000000000039ec:  80 FC 07          cmp        ah, 7
0x00000000000039ef:  76 12             jbe        0x3a03
0x00000000000039f1:  80 FC 0C          cmp        ah, 0xc
0x00000000000039f4:  76 4B             jbe        0x3a41
0x00000000000039f6:  80 FC 13          cmp        ah, 0x13
0x00000000000039f9:  74 8B             je         0x3986
0x00000000000039fb:  77 03             ja         0x3a00
0x00000000000039fd:  E9 17 01          jmp        0x3b17
0x0000000000003a00:  E9 0A C9          jmp        0x30d
0x0000000000003a03:  8A 16 10 04       mov        dl, byte ptr [0x410]
0x0000000000003a07:  80 E2 30          and        dl, 0x30
0x0000000000003a0a:  80 FA 30          cmp        dl, 0x30
0x0000000000003a0d:  BA 00 B0          mov        dx, 0xb000
0x0000000000003a10:  74 02             je         0x3a14
0x0000000000003a12:  B6 B8             mov        dh, 0xb8
0x0000000000003a14:  8E C2             mov        es, dx
0x0000000000003a16:  80 FC 07          cmp        ah, 7
0x0000000000003a19:  74 0C             je         0x3a27
0x0000000000003a1b:  80 FC 03          cmp        ah, 3
0x0000000000003a1e:  77 3F             ja         0x3a5f
0x0000000000003a20:  F6 06 87 04 04    test       byte ptr [0x487], 4
0x0000000000003a25:  75 20             jne        0x3a47
0x0000000000003a27:  0A FF             or         bh, bh
0x0000000000003a29:  75 17             jne        0x3a42
0x0000000000003a2b:  8B F8             mov        di, ax
0x0000000000003a2d:  8B 1E 50 04       mov        bx, word ptr [0x450]
0x0000000000003a31:  A0 4A 04          mov        al, byte ptr [0x44a]
0x0000000000003a34:  F6 E7             mul        bh
0x0000000000003a36:  32 FF             xor        bh, bh
0x0000000000003a38:  03 C3             add        ax, bx
0x0000000000003a3a:  D1 E0             shl        ax, 1
0x0000000000003a3c:  97                xchg       ax, di
0x0000000000003a3d:  AA                stosb      byte ptr es:[di], al
0x0000000000003a3e:  47                inc        di
0x0000000000003a3f:  E2 FC             loop       0x3a3d
0x0000000000003a41:  C3                ret        
0x0000000000003a42:  E8 F5 FE          call       0x393a
0x0000000000003a45:  EB F6             jmp        0x3a3d
0x0000000000003a47:  E8 F0 FE          call       0x393a
0x0000000000003a4a:  8B 16 63 04       mov        dx, word ptr [0x463]
0x0000000000003a4e:  80 C2 06          add        dl, 6
0x0000000000003a51:  8A E0             mov        ah, al
0x0000000000003a53:  EC                in         al, dx
0x0000000000003a54:  A8 01             test       al, 1
0x0000000000003a56:  74 FB             je         0x3a53
0x0000000000003a58:  8A C4             mov        al, ah
0x0000000000003a5a:  AA                stosb      byte ptr es:[di], al
0x0000000000003a5b:  47                inc        di
0x0000000000003a5c:  E2 F5             loop       0x3a53
0x0000000000003a5e:  C3                ret        
0x0000000000003a5f:  8B D0             mov        dx, ax
0x0000000000003a61:  A0 51 04          mov        al, byte ptr [0x451]
0x0000000000003a64:  F6 26 4A 04       mul        byte ptr [0x44a]
0x0000000000003a68:  8B F8             mov        di, ax
0x0000000000003a6a:  D1 E7             shl        di, 1
0x0000000000003a6c:  D1 E7             shl        di, 1
0x0000000000003a6e:  A0 50 04          mov        al, byte ptr [0x450]
0x0000000000003a71:  32 E4             xor        ah, ah
0x0000000000003a73:  03 F8             add        di, ax
0x0000000000003a75:  80 FE 06          cmp        dh, 6
0x0000000000003a78:  74 02             je         0x3a7c
0x0000000000003a7a:  D1 E7             shl        di, 1
0x0000000000003a7c:  8A C2             mov        al, dl
0x0000000000003a7e:  2E 8E 1E 49 23    mov        ds, word ptr cs:[0x2349]
0x0000000000003a83:  0A C0             or         al, al
0x0000000000003a85:  79 08             jns        0x3a8f
0x0000000000003a87:  24 7F             and        al, 0x7f
0x0000000000003a89:  C5 36 7C 00       lds        si, ptr [0x7c]
0x0000000000003a8d:  EB 04             jmp        0x3a93
0x0000000000003a8f:  C5 36 0C 01       lds        si, ptr [0x10c]
0x0000000000003a93:  32 E4             xor        ah, ah
0x0000000000003a95:  D1 E0             shl        ax, 1
0x0000000000003a97:  D1 E0             shl        ax, 1
0x0000000000003a99:  D1 E0             shl        ax, 1
0x0000000000003a9b:  03 F0             add        si, ax
0x0000000000003a9d:  80 FE 06          cmp        dh, 6
0x0000000000003aa0:  75 48             jne        0x3aea
0x0000000000003aa2:  B2 04             mov        dl, 4
0x0000000000003aa4:  0A DB             or         bl, bl
0x0000000000003aa6:  78 20             js         0x3ac8
0x0000000000003aa8:  AD                lodsw      ax, word ptr [si]
0x0000000000003aa9:  AA                stosb      byte ptr es:[di], al
0x0000000000003aaa:  81 C7 FF 1F       add        di, 0x1fff
0x0000000000003aae:  8A C4             mov        al, ah
0x0000000000003ab0:  AA                stosb      byte ptr es:[di], al
0x0000000000003ab1:  81 EF B1 1F       sub        di, 0x1fb1
0x0000000000003ab5:  FE CA             dec        dl
0x0000000000003ab7:  75 EF             jne        0x3aa8
0x0000000000003ab9:  81 EF 3F 01       sub        di, 0x13f
0x0000000000003abd:  83 EE 08          sub        si, 8
0x0000000000003ac0:  E2 E0             loop       0x3aa2
0x0000000000003ac2:  2E 8E 1E 49 23    mov        ds, word ptr cs:[0x2349]
0x0000000000003ac7:  C3                ret        
0x0000000000003ac8:  AD                lodsw      ax, word ptr [si]
0x0000000000003ac9:  26 30 05          xor        byte ptr es:[di], al
0x0000000000003acc:  81 C7 00 20       add        di, 0x2000
0x0000000000003ad0:  26 30 25          xor        byte ptr es:[di], ah
0x0000000000003ad3:  81 EF B0 1F       sub        di, 0x1fb0
0x0000000000003ad7:  FE CA             dec        dl
0x0000000000003ad9:  75 ED             jne        0x3ac8
0x0000000000003adb:  81 EF 3F 01       sub        di, 0x13f
0x0000000000003adf:  83 EE 08          sub        si, 8
0x0000000000003ae2:  E2 BE             loop       0x3aa2
0x0000000000003ae4:  2E 8E 1E 49 23    mov        ds, word ptr cs:[0x2349]
0x0000000000003ae9:  C3                ret        
0x0000000000003aea:  55                push       bp
0x0000000000003aeb:  8A FB             mov        bh, bl
0x0000000000003aed:  80 E7 03          and        bh, 3
0x0000000000003af0:  8B E9             mov        bp, cx
0x0000000000003af2:  B6 04             mov        dh, 4
0x0000000000003af4:  E8 42 01          call       0x3c39
0x0000000000003af7:  81 C7 FE 1F       add        di, 0x1ffe
0x0000000000003afb:  E8 3B 01          call       0x3c39
0x0000000000003afe:  81 EF B2 1F       sub        di, 0x1fb2
0x0000000000003b02:  FE CE             dec        dh
0x0000000000003b04:  75 EE             jne        0x3af4
0x0000000000003b06:  81 EF 3E 01       sub        di, 0x13e
0x0000000000003b0a:  83 EE 08          sub        si, 8
0x0000000000003b0d:  4D                dec        bp
0x0000000000003b0e:  75 E2             jne        0x3af2
0x0000000000003b10:  2E 8E 1E 49 23    mov        ds, word ptr cs:[0x2349]
0x0000000000003b15:  5D                pop        bp
0x0000000000003b16:  C3                ret        
0x0000000000003b17:  55                push       bp
0x0000000000003b18:  8B F0             mov        si, ax
0x0000000000003b1a:  8B E9             mov        bp, cx
0x0000000000003b1c:  2E 8E 06 4B 23    mov        es, word ptr cs:[0x234b]
0x0000000000003b21:  8A C7             mov        al, bh
0x0000000000003b23:  32 E4             xor        ah, ah
0x0000000000003b25:  D1 E0             shl        ax, 1
0x0000000000003b27:  8B F8             mov        di, ax
0x0000000000003b29:  8B 85 50 04       mov        ax, word ptr [di + 0x450]
0x0000000000003b2d:  8B F8             mov        di, ax
0x0000000000003b2f:  81 E7 FF 00       and        di, 0xff
0x0000000000003b33:  A0 4A 04          mov        al, byte ptr [0x44a]
0x0000000000003b36:  F6 E4             mul        ah
0x0000000000003b38:  F7 26 85 04       mul        word ptr [0x485]
0x0000000000003b3c:  03 F8             add        di, ax
0x0000000000003b3e:  32 E4             xor        ah, ah
0x0000000000003b40:  8A C7             mov        al, bh
0x0000000000003b42:  F7 26 4C 04       mul        word ptr [0x44c]
0x0000000000003b46:  03 F8             add        di, ax
0x0000000000003b48:  8A D3             mov        dl, bl
0x0000000000003b4a:  8B 0E 85 04       mov        cx, word ptr [0x485]
0x0000000000003b4e:  8B 1E 4A 04       mov        bx, word ptr [0x44a]
0x0000000000003b52:  4B                dec        bx
0x0000000000003b53:  8B C6             mov        ax, si
0x0000000000003b55:  F6 26 85 04       mul        byte ptr [0x485]
0x0000000000003b59:  C5 36 0C 01       lds        si, ptr [0x10c]
0x0000000000003b5d:  03 F0             add        si, ax
0x0000000000003b5f:  8A E2             mov        ah, dl
0x0000000000003b61:  32 C0             xor        al, al
0x0000000000003b63:  BA CE 03          mov        dx, 0x3ce
0x0000000000003b66:  EF                out        dx, ax
0x0000000000003b67:  FE C0             inc        al
0x0000000000003b69:  F6 D4             not        ah
0x0000000000003b6b:  EF                out        dx, ax
0x0000000000003b6c:  F6 C4 80          test       ah, 0x80
0x0000000000003b6f:  74 35             je         0x3ba6
0x0000000000003b71:  BA C4 03          mov        dx, 0x3c4
0x0000000000003b74:  B8 02 0F          mov        ax, 0xf02
0x0000000000003b77:  EF                out        dx, ax
0x0000000000003b78:  56                push       si
0x0000000000003b79:  57                push       di
0x0000000000003b7a:  8B D1             mov        dx, cx
0x0000000000003b7c:  E8 9E F4          call       0x301d
0x0000000000003b7f:  75 05             jne        0x3b86
0x0000000000003b81:  83 F9 0E          cmp        cx, 0xe
0x0000000000003b84:  75 00             jne        0x3b86
0x0000000000003b86:  A4                movsb      byte ptr es:[di], byte ptr [si]
0x0000000000003b87:  03 FB             add        di, bx
0x0000000000003b89:  E2 FB             loop       0x3b86
0x0000000000003b8b:  8B CA             mov        cx, dx
0x0000000000003b8d:  5F                pop        di
0x0000000000003b8e:  5E                pop        si
0x0000000000003b8f:  47                inc        di
0x0000000000003b90:  4D                dec        bp
0x0000000000003b91:  75 E5             jne        0x3b78
0x0000000000003b93:  B8 03 00          mov        ax, 3
0x0000000000003b96:  BA CE 03          mov        dx, 0x3ce
0x0000000000003b99:  EF                out        dx, ax
0x0000000000003b9a:  33 C0             xor        ax, ax
0x0000000000003b9c:  EF                out        dx, ax
0x0000000000003b9d:  40                inc        ax
0x0000000000003b9e:  EF                out        dx, ax
0x0000000000003b9f:  2E 8E 1E 49 23    mov        ds, word ptr cs:[0x2349]
0x0000000000003ba4:  5D                pop        bp
0x0000000000003ba5:  C3                ret        
0x0000000000003ba6:  B8 03 18          mov        ax, 0x1803
0x0000000000003ba9:  EF                out        dx, ax
0x0000000000003baa:  BA C4 03          mov        dx, 0x3c4
0x0000000000003bad:  B8 02 0F          mov        ax, 0xf02
0x0000000000003bb0:  EF                out        dx, ax
0x0000000000003bb1:  56                push       si
0x0000000000003bb2:  57                push       di
0x0000000000003bb3:  8B D1             mov        dx, cx
0x0000000000003bb5:  26 8A 05          mov        al, byte ptr es:[di]
0x0000000000003bb8:  A4                movsb      byte ptr es:[di], byte ptr [si]
0x0000000000003bb9:  03 FB             add        di, bx
0x0000000000003bbb:  E2 F8             loop       0x3bb5
0x0000000000003bbd:  8B CA             mov        cx, dx
0x0000000000003bbf:  5F                pop        di
0x0000000000003bc0:  5E                pop        si
0x0000000000003bc1:  47                inc        di
0x0000000000003bc2:  4D                dec        bp
0x0000000000003bc3:  75 EC             jne        0x3bb1
0x0000000000003bc5:  B8 03 00          mov        ax, 3
0x0000000000003bc8:  BA CE 03          mov        dx, 0x3ce
0x0000000000003bcb:  EF                out        dx, ax
0x0000000000003bcc:  33 C0             xor        ax, ax
0x0000000000003bce:  EF                out        dx, ax
0x0000000000003bcf:  40                inc        ax
0x0000000000003bd0:  EF                out        dx, ax
0x0000000000003bd1:  2E 8E 1E 49 23    mov        ds, word ptr cs:[0x2349]
0x0000000000003bd6:  5D                pop        bp
0x0000000000003bd7:  C3                ret        
0x0000000000003bd8:  55                push       bp
0x0000000000003bd9:  8B E9             mov        bp, cx
0x0000000000003bdb:  8B C8             mov        cx, ax
0x0000000000003bdd:  B8 00 A0          mov        ax, 0xa000
0x0000000000003be0:  8E C0             mov        es, ax
0x0000000000003be2:  A1 50 04          mov        ax, word ptr [0x450]
0x0000000000003be5:  8B F8             mov        di, ax
0x0000000000003be7:  81 E7 FF 00       and        di, 0xff
0x0000000000003beb:  A0 4A 04          mov        al, byte ptr [0x44a]
0x0000000000003bee:  F6 E4             mul        ah
0x0000000000003bf0:  F7 26 85 04       mul        word ptr [0x485]
0x0000000000003bf4:  03 F8             add        di, ax
0x0000000000003bf6:  D1 E7             shl        di, 1
0x0000000000003bf8:  D1 E7             shl        di, 1
0x0000000000003bfa:  D1 E7             shl        di, 1
0x0000000000003bfc:  A1 85 04          mov        ax, word ptr [0x485]
0x0000000000003bff:  8B D0             mov        dx, ax
0x0000000000003c01:  F6 E1             mul        cl
0x0000000000003c03:  2E 8E 1E 49 23    mov        ds, word ptr cs:[0x2349]
0x0000000000003c08:  C5 36 0C 01       lds        si, ptr [0x10c]
0x0000000000003c0c:  03 F0             add        si, ax
0x0000000000003c0e:  57                push       di
0x0000000000003c0f:  52                push       dx
0x0000000000003c10:  B9 08 00          mov        cx, 8
0x0000000000003c13:  8A 24             mov        ah, byte ptr [si]
0x0000000000003c15:  46                inc        si
0x0000000000003c16:  D0 D4             rcl        ah, 1


0x0000000000003c18:  8A C3                mov    al, bl
0x0000000000003c1a:  72 02                jb     0x3c1e
0x0000000000003c1c:  8A C7                mov    al, bh
0x0000000000003c1e:  AA                   stosb  byte ptr es:[di], al
0x0000000000003c1f:  E2 F5                loop   0x3c16
0x0000000000003c21:  81 C7 38 01          add    di, 0x138
0x0000000000003c25:  4A                   dec    dx
0x0000000000003c26:  75 E8                jne    0x3c10
0x0000000000003c28:  5A                   pop    dx
0x0000000000003c29:  5F                   pop    di
0x0000000000003c2a:  2B F2                sub    si, dx
0x0000000000003c2c:  83 C7 08             add    di, 8
0x0000000000003c2f:  4D                   dec    bp
0x0000000000003c30:  75 DC                jne    0x3c0e
0x0000000000003c32:  2E 8E 1E 49 23       mov    ds, word ptr cs:[0x2349]
0x0000000000003c37:  5D                   pop    bp
0x0000000000003c38:  C3                   ret    
0x0000000000003c39:  B2 08                mov    dl, 8
0x0000000000003c3b:  33 C9                xor    cx, cx
0x0000000000003c3d:  AC                   lodsb  al, byte ptr [si]
0x0000000000003c3e:  D0 D8                rcr    al, 1
0x0000000000003c40:  73 02                jae    0x3c44
0x0000000000003c42:  0A CF                or     cl, bh
0x0000000000003c44:  D1 C9                ror    cx, 1
0x0000000000003c46:  D1 C9                ror    cx, 1
0x0000000000003c48:  FE CA                dec    dl
0x0000000000003c4a:  75 F2                jne    0x3c3e
0x0000000000003c4c:  8B C1                mov    ax, cx
0x0000000000003c4e:  86 C4                xchg   ah, al
0x0000000000003c50:  0A DB                or     bl, bl
0x0000000000003c52:  78 02                js     0x3c56
0x0000000000003c54:  AB                   stosw  word ptr es:[di], ax
0x0000000000003c55:  C3                   ret    
0x0000000000003c56:  26 31 05             xor    word ptr es:[di], ax
0x0000000000003c59:  83 C7 02             add    di, 2
0x0000000000003c5c:  C3                   ret    
0x0000000000003c5d:  00 81 3E 63          add    byte ptr [bx + di + 0x633e], al
0x0000000000003c61:  04 B4                add    al, 0xb4
0x0000000000003c63:  03 74 54             add    si, word ptr [si + 0x54]
0x0000000000003c66:  F6 06 87 04 08       test   byte ptr [0x487], 8
0x0000000000003c6b:  74 03                je     0x3c70
0x0000000000003c6d:  CD 42                int    0x42
0x0000000000003c6f:  C3                   ret    
0x0000000000003c70:  80 FF 00             cmp    bh, 0
0x0000000000003c73:  74 46                je     0x3cbb
0x0000000000003c75:  A0 49 04             mov    al, byte ptr [0x449]
0x0000000000003c78:  3C 04                cmp    al, 4
0x0000000000003c7a:  72 3E                jb     0x3cba
0x0000000000003c7c:  3C 13                cmp    al, 0x13
0x0000000000003c7e:  76 07                jbe    0x3c87
0x0000000000003c80:  E8 37 D2             call   0xeba
0x0000000000003c83:  A8 01                test   al, 1
0x0000000000003c85:  75 33                jne    0x3cba
0x0000000000003c87:  8A 3E 66 04          mov    bh, byte ptr [0x466]
0x0000000000003c8b:  80 E7 DF             and    bh, 0xdf
0x0000000000003c8e:  80 E3 01             and    bl, 1
0x0000000000003c91:  74 03                je     0x3c96
0x0000000000003c93:  80 CF 20             or     bh, 0x20
0x0000000000003c96:  88 3E 66 04          mov    byte ptr [0x466], bh
0x0000000000003c9a:  80 E7 10             and    bh, 0x10
0x0000000000003c9d:  0A FB                or     bh, bl
0x0000000000003c9f:  81 CB 01 02          or     bx, 0x201
0x0000000000003ca3:  E8 83 00             call   0x3d29
0x0000000000003ca6:  E8 62 00             call   0x3d0b
0x0000000000003ca9:  80 C7 02             add    bh, 2
0x0000000000003cac:  FE C3                inc    bl
0x0000000000003cae:  80 FB 03             cmp    bl, 3
0x0000000000003cb1:  76 F0                jbe    0x3ca3
0x0000000000003cb3:  BA D9 03             mov    dx, 0x3d9
0x0000000000003cb6:  A0 66 04             mov    al, byte ptr [0x466]
0x0000000000003cb9:  EE                   out    dx, al
0x0000000000003cba:  C3                   ret    
0x0000000000003cbb:  8A 26 66 04          mov    ah, byte ptr [0x466]
0x0000000000003cbf:  80 E4 E0             and    ah, 0xe0
0x0000000000003cc2:  8A FB                mov    bh, bl
0x0000000000003cc4:  80 E7 1F             and    bh, 0x1f
0x0000000000003cc7:  0A E7                or     ah, bh
0x0000000000003cc9:  88 26 66 04          mov    byte ptr [0x466], ah
0x0000000000003ccd:  8A 46 0E             mov    al, byte ptr [bp + 0xe]
0x0000000000003cd0:  24 08                and    al, 8
0x0000000000003cd2:  D0 E0                shl    al, 1
0x0000000000003cd4:  80 E7 07             and    bh, 7
0x0000000000003cd7:  0A F8                or     bh, al
0x0000000000003cd9:  B3 11                mov    bl, 0x11
0x0000000000003cdb:  E8 4B 00             call   0x3d29
0x0000000000003cde:  B3 10                mov    bl, 0x10
0x0000000000003ce0:  E8 28 00             call   0x3d0b
0x0000000000003ce3:  A0 49 04             mov    al, byte ptr [0x449]
0x0000000000003ce6:  3C 03                cmp    al, 3
0x0000000000003ce8:  76 13                jbe    0x3cfd
0x0000000000003cea:  3C 13                cmp    al, 0x13
0x0000000000003cec:  76 07                jbe    0x3cf5
0x0000000000003cee:  E8 C9 D1             call   0xeba
0x0000000000003cf1:  A8 01                test   al, 1
0x0000000000003cf3:  75 08                jne    0x3cfd
0x0000000000003cf5:  32 DB                xor    bl, bl
0x0000000000003cf7:  E8 2F 00             call   0x3d29
0x0000000000003cfa:  E8 0E 00             call   0x3d0b
0x0000000000003cfd:  8A 1E 66 04          mov    bl, byte ptr [0x466]
0x0000000000003d01:  80 E3 20             and    bl, 0x20
0x0000000000003d04:  B1 05                mov    cl, 5
0x0000000000003d06:  D2 EB                shr    bl, cl
0x0000000000003d08:  E9 6A FF             jmp    0x3c75
0x0000000000003d0b:  50                   push   ax
0x0000000000003d0c:  57                   push   di
0x0000000000003d0d:  06                   push   es
0x0000000000003d0e:  C4 3E A8 04          les    di, ptr [0x4a8]
0x0000000000003d12:  26 C4 7D 04          les    di, ptr es:[di + 4]
0x0000000000003d16:  8C C0                mov    ax, es
0x0000000000003d18:  0B C7                or     ax, di
0x0000000000003d1a:  74 09                je     0x3d25
0x0000000000003d1c:  8A C3                mov    al, bl
0x0000000000003d1e:  B4 00                mov    ah, 0
0x0000000000003d20:  03 F8                add    di, ax
0x0000000000003d22:  8A C7                mov    al, bh
0x0000000000003d24:  AA                   stosb  byte ptr es:[di], al
0x0000000000003d25:  07                   pop    es
0x0000000000003d26:  5F                   pop    di
0x0000000000003d27:  58                   pop    ax
0x0000000000003d28:  C3                   ret    
0x0000000000003d29:  50                   push   ax
0x0000000000003d2a:  51                   push   cx
0x0000000000003d2b:  52                   push   dx
0x0000000000003d2c:  E8 9F CE             call   0xbce
0x0000000000003d2f:  80 C2 06             add    dl, 6
0x0000000000003d32:  33 C9                xor    cx, cx
0x0000000000003d34:  EC                   in     al, dx
0x0000000000003d35:  24 08                and    al, 8
0x0000000000003d37:  E1 FB                loope  0x3d34
0x0000000000003d39:  BA C0 03             mov    dx, 0x3c0
0x0000000000003d3c:  8A C3                mov    al, bl
0x0000000000003d3e:  9C                   pushf  
0x0000000000003d3f:  FA                   cli    
0x0000000000003d40:  EE                   out    dx, al
0x0000000000003d41:  8A C7                mov    al, bh
0x0000000000003d43:  EB 00                jmp    0x3d45
0x0000000000003d45:  EE                   out    dx, al
0x0000000000003d46:  B0 20                mov    al, 0x20
0x0000000000003d48:  EE                   out    dx, al
0x0000000000003d49:  9D                   popf   
0x0000000000003d4a:  5A                   pop    dx
0x0000000000003d4b:  59                   pop    cx
0x0000000000003d4c:  58                   pop    ax
0x0000000000003d4d:  C3                   ret    
0x0000000000003d4e:  77 1A                ja     0x3d6a
0x0000000000003d50:  06                   push   es
0x0000000000003d51:  57                   push   di
0x0000000000003d52:  50                   push   ax
0x0000000000003d53:  52                   push   dx
0x0000000000003d54:  8B F8                mov    di, ax
0x0000000000003d56:  2E 8E 06 4B 23       mov    es, word ptr cs:[0x234b]
0x0000000000003d5b:  B8 40 01             mov    ax, 0x140
0x0000000000003d5e:  F7 E2                mul    dx
0x0000000000003d60:  03 C1                add    ax, cx
0x0000000000003d62:  97                   xchg   ax, di
0x0000000000003d63:  AA                   stosb  byte ptr es:[di], al
0x0000000000003d64:  5A                   pop    dx
0x0000000000003d65:  58                   pop    ax
0x0000000000003d66:  5F                   pop    di
0x0000000000003d67:  07                   pop    es
0x0000000000003d68:  1F                   pop    ds
0x0000000000003d69:  CF                   iret   
0x0000000000003d6a:  E9 F0 C4             jmp    0x25d
0x0000000000003d6d:  80 FC 04             cmp    ah, 4
0x0000000000003d70:  72 2F                jb     0x3da1
0x0000000000003d72:  80 FC 07             cmp    ah, 7
0x0000000000003d75:  74 2A                je     0x3da1
0x0000000000003d77:  80 FC 08             cmp    ah, 8
0x0000000000003d7a:  73 40                jae    0x3dbc
0x0000000000003d7c:  06                   push   es
0x0000000000003d7d:  57                   push   di
0x0000000000003d7e:  53                   push   bx
0x0000000000003d7f:  51                   push   cx
0x0000000000003d80:  52                   push   dx
0x0000000000003d81:  8B D8                mov    bx, ax
0x0000000000003d83:  E8 51 01             call   0x3ed7
0x0000000000003d86:  8A C4                mov    al, ah
0x0000000000003d88:  D2 C8                ror    al, cl
0x0000000000003d8a:  F6 D0                not    al
0x0000000000003d8c:  22 C3                and    al, bl
0x0000000000003d8e:  D2 E0                shl    al, cl
0x0000000000003d90:  0A DB                or     bl, bl
0x0000000000003d92:  78 0F                js     0x3da3
0x0000000000003d94:  26 22 25             and    ah, byte ptr es:[di]
0x0000000000003d97:  0A C4                or     al, ah
0x0000000000003d99:  AA                   stosb  byte ptr es:[di], al
0x0000000000003d9a:  8B C3                mov    ax, bx
0x0000000000003d9c:  5A                   pop    dx
0x0000000000003d9d:  59                   pop    cx
0x0000000000003d9e:  5B                   pop    bx
0x0000000000003d9f:  5F                   pop    di
0x0000000000003da0:  07                   pop    es
0x0000000000003da1:  1F                   pop    ds
0x0000000000003da2:  CF                   iret   
0x0000000000003da3:  26 30 05             xor    byte ptr es:[di], al
0x0000000000003da6:  EB F2                jmp    0x3d9a
0x0000000000003da8:  1E                   push   ds
0x0000000000003da9:  2E 8E 1E 49 23       mov    ds, word ptr cs:[0x2349]
0x0000000000003dae:  8A 26 49 04          mov    ah, byte ptr [0x449]
0x0000000000003db2:  80 FC 0D             cmp    ah, 0xd
0x0000000000003db5:  72 B6                jb     0x3d6d
0x0000000000003db7:  80 FC 13             cmp    ah, 0x13
0x0000000000003dba:  73 92                jae    0x3d4e
0x0000000000003dbc:  53                   push   bx
0x0000000000003dbd:  51                   push   cx
0x0000000000003dbe:  52                   push   dx
0x0000000000003dbf:  87 D9                xchg   cx, bx
0x0000000000003dc1:  8A CB                mov    cl, bl
0x0000000000003dc3:  D1 EB                shr    bx, 1
0x0000000000003dc5:  D1 EB                shr    bx, 1
0x0000000000003dc7:  D1 EB                shr    bx, 1
0x0000000000003dc9:  0A ED                or     ch, ch
0x0000000000003dcb:  75 4B                jne    0x3e18
0x0000000000003dcd:  8A E8                mov    ch, al
0x0000000000003dcf:  A1 4A 04             mov    ax, word ptr [0x44a]
0x0000000000003dd2:  F7 E2                mul    dx
0x0000000000003dd4:  03 D8                add    bx, ax
0x0000000000003dd6:  BA C4 03             mov    dx, 0x3c4
0x0000000000003dd9:  B0 02                mov    al, 2
0x0000000000003ddb:  E8 73 CD             call   0xb51
0x0000000000003dde:  80 CC 0F             or     ah, 0xf
0x0000000000003de1:  EF                   out    dx, ax
0x0000000000003de2:  BA CE 03             mov    dx, 0x3ce
0x0000000000003de5:  33 C0                xor    ax, ax
0x0000000000003de7:  EF                   out    dx, ax
0x0000000000003de8:  B8 01 0F             mov    ax, 0xf01
0x0000000000003deb:  EF                   out    dx, ax
0x0000000000003dec:  80 E1 07             and    cl, 7
0x0000000000003def:  B8 08 80             mov    ax, 0x8008
0x0000000000003df2:  D2 EC                shr    ah, cl
0x0000000000003df4:  EF                   out    dx, ax
0x0000000000003df5:  B8 00 A0             mov    ax, 0xa000
0x0000000000003df8:  8E D8                mov    ds, ax
0x0000000000003dfa:  0A ED                or     ch, ch
0x0000000000003dfc:  78 24                js     0x3e22
0x0000000000003dfe:  08 07                or     byte ptr [bx], al
0x0000000000003e00:  8A E5                mov    ah, ch
0x0000000000003e02:  EF                   out    dx, ax
0x0000000000003e03:  08 07                or     byte ptr [bx], al
0x0000000000003e05:  B8 08 FF             mov    ax, 0xff08
0x0000000000003e08:  EF                   out    dx, ax
0x0000000000003e09:  33 C0                xor    ax, ax
0x0000000000003e0b:  EF                   out    dx, ax
0x0000000000003e0c:  FE C0                inc    al
0x0000000000003e0e:  EF                   out    dx, ax
0x0000000000003e0f:  8A C5                mov    al, ch
0x0000000000003e11:  B4 0C                mov    ah, 0xc
0x0000000000003e13:  5A                   pop    dx
0x0000000000003e14:  59                   pop    cx
0x0000000000003e15:  5B                   pop    bx
0x0000000000003e16:  1F                   pop    ds
0x0000000000003e17:  CF                   iret   
0x0000000000003e18:  03 1E 4C 04          add    bx, word ptr [0x44c]
0x0000000000003e1c:  FE CD                dec    ch
0x0000000000003e1e:  75 F8                jne    0x3e18
0x0000000000003e20:  EB AB                jmp    0x3dcd
0x0000000000003e22:  B8 03 18             mov    ax, 0x1803
0x0000000000003e25:  EF                   out    dx, ax
0x0000000000003e26:  8A E5                mov    ah, ch
0x0000000000003e28:  32 C0                xor    al, al
0x0000000000003e2a:  EF                   out    dx, ax
0x0000000000003e2b:  08 07                or     byte ptr [bx], al
0x0000000000003e2d:  B8 03 00             mov    ax, 3
0x0000000000003e30:  EF                   out    dx, ax
0x0000000000003e31:  EB D2                jmp    0x3e05
0x0000000000003e33:  77 18                ja     0x3e4d
0x0000000000003e35:  52                   push   dx
0x0000000000003e36:  57                   push   di
0x0000000000003e37:  2E 8E 1E 4B 23       mov    ds, word ptr cs:[0x234b]
0x0000000000003e3c:  B8 40 01             mov    ax, 0x140
0x0000000000003e3f:  F7 E2                mul    dx
0x0000000000003e41:  03 C1                add    ax, cx
0x0000000000003e43:  8B F8                mov    di, ax
0x0000000000003e45:  8A 05                mov    al, byte ptr [di]
0x0000000000003e47:  B4 0D                mov    ah, 0xd
0x0000000000003e49:  5F                   pop    di
0x0000000000003e4a:  5A                   pop    dx
0x0000000000003e4b:  1F                   pop    ds
0x0000000000003e4c:  CF                   iret   
0x0000000000003e4d:  E9 85 C3             jmp    0x1d5
0x0000000000003e50:  80 FC 04             cmp    ah, 4
0x0000000000003e53:  72 20                jb     0x3e75
0x0000000000003e55:  80 FC 07             cmp    ah, 7
0x0000000000003e58:  74 1B                je     0x3e75
0x0000000000003e5a:  80 FC 08             cmp    ah, 8
0x0000000000003e5d:  73 2C                jae    0x3e8b
0x0000000000003e5f:  06                   push   es
0x0000000000003e60:  57                   push   di
0x0000000000003e61:  51                   push   cx
0x0000000000003e62:  52                   push   dx
0x0000000000003e63:  E8 71 00             call   0x3ed7
0x0000000000003e66:  F6 D4                not    ah
0x0000000000003e68:  26 22 25             and    ah, byte ptr es:[di]
0x0000000000003e6b:  D2 EC                shr    ah, cl
0x0000000000003e6d:  8A C4                mov    al, ah
0x0000000000003e6f:  B4 0D                mov    ah, 0xd
0x0000000000003e71:  5A                   pop    dx
0x0000000000003e72:  59                   pop    cx
0x0000000000003e73:  5F                   pop    di
0x0000000000003e74:  07                   pop    es
0x0000000000003e75:  1F                   pop    ds
0x0000000000003e76:  CF                   iret   
0x0000000000003e77:  1E                   push   ds
0x0000000000003e78:  2E 8E 1E 49 23       mov    ds, word ptr cs:[0x2349]
0x0000000000003e7d:  8A 26 49 04          mov    ah, byte ptr [0x449]
0x0000000000003e81:  80 FC 0D             cmp    ah, 0xd
0x0000000000003e84:  72 CA                jb     0x3e50
0x0000000000003e86:  80 FC 13             cmp    ah, 0x13
0x0000000000003e89:  73 A8                jae    0x3e33
0x0000000000003e8b:  56                   push   si
0x0000000000003e8c:  53                   push   bx
0x0000000000003e8d:  51                   push   cx
0x0000000000003e8e:  52                   push   dx
0x0000000000003e8f:  8B F1                mov    si, cx
0x0000000000003e91:  D1 EE                shr    si, 1
0x0000000000003e93:  D1 EE                shr    si, 1
0x0000000000003e95:  D1 EE                shr    si, 1
0x0000000000003e97:  0A FF                or     bh, bh
0x0000000000003e99:  75 32                jne    0x3ecd
0x0000000000003e9b:  A1 4A 04             mov    ax, word ptr [0x44a]
0x0000000000003e9e:  F7 E2                mul    dx
0x0000000000003ea0:  03 F0                add    si, ax
0x0000000000003ea2:  80 E1 07             and    cl, 7
0x0000000000003ea5:  B3 80                mov    bl, 0x80
0x0000000000003ea7:  D2 EB                shr    bl, cl
0x0000000000003ea9:  2E 8E 1E 4B 23       mov    ds, word ptr cs:[0x234b]
0x0000000000003eae:  BA CE 03             mov    dx, 0x3ce
0x0000000000003eb1:  32 C9                xor    cl, cl
0x0000000000003eb3:  B8 04 03             mov    ax, 0x304
0x0000000000003eb6:  EF                   out    dx, ax
0x0000000000003eb7:  8A 2C                mov    ch, byte ptr [si]
0x0000000000003eb9:  22 EB                and    ch, bl
0x0000000000003ebb:  F6 DD                neg    ch
0x0000000000003ebd:  D1 C1                rol    cx, 1
0x0000000000003ebf:  FE CC                dec    ah
0x0000000000003ec1:  79 F3                jns    0x3eb6
0x0000000000003ec3:  8A C1                mov    al, cl
0x0000000000003ec5:  B4 0D                mov    ah, 0xd
0x0000000000003ec7:  5A                   pop    dx
0x0000000000003ec8:  59                   pop    cx
0x0000000000003ec9:  5B                   pop    bx
0x0000000000003eca:  5E                   pop    si
0x0000000000003ecb:  1F                   pop    ds
0x0000000000003ecc:  CF                   iret   
0x0000000000003ecd:  03 36 4C 04          add    si, word ptr [0x44c]
0x0000000000003ed1:  FE CF                dec    bh
0x0000000000003ed3:  75 F8                jne    0x3ecd
0x0000000000003ed5:  EB C4                jmp    0x3e9b
0x0000000000003ed7:  B8 00 B8             mov    ax, 0xb800
0x0000000000003eda:  8E C0                mov    es, ax
0x0000000000003edc:  B0 28                mov    al, 0x28
0x0000000000003ede:  F6 E2                mul    dl
0x0000000000003ee0:  A8 08                test   al, 8
0x0000000000003ee2:  74 03                je     0x3ee7
0x0000000000003ee4:  05 D8 1F             add    ax, 0x1fd8
0x0000000000003ee7:  8B F8                mov    di, ax
0x0000000000003ee9:  8A C1                mov    al, cl
0x0000000000003eeb:  F6 D0                not    al
0x0000000000003eed:  80 3E 49 04 06       cmp    byte ptr [0x449], 6
0x0000000000003ef2:  72 08                jb     0x3efc
0x0000000000003ef4:  D1 E9                shr    cx, 1
0x0000000000003ef6:  B4 FE                mov    ah, 0xfe
0x0000000000003ef8:  24 07                and    al, 7
0x0000000000003efa:  EB 06                jmp    0x3f02
0x0000000000003efc:  B4 FC                mov    ah, 0xfc
0x0000000000003efe:  D0 E0                shl    al, 1
0x0000000000003f00:  24 06                and    al, 6
0x0000000000003f02:  D1 E9                shr    cx, 1
0x0000000000003f04:  D1 E9                shr    cx, 1
0x0000000000003f06:  03 F9                add    di, cx
0x0000000000003f08:  8A C8                mov    cl, al
0x0000000000003f0a:  D2 C4                rol    ah, cl
0x0000000000003f0c:  C3                   ret    
0x0000000000003f0d:  74 12                je     0x3f21
0x0000000000003f0f:  3C 0A                cmp    al, 0xa
0x0000000000003f11:  74 68                je     0x3f7b
0x0000000000003f13:  3C 08                cmp    al, 8
0x0000000000003f15:  74 0F                je     0x3f26
0x0000000000003f17:  3C 07                cmp    al, 7
0x0000000000003f19:  75 49                jne    0x3f64
0x0000000000003f1b:  E8 DD 00             call   0x3ffb
0x0000000000003f1e:  E9 C9 00             jmp    0x3fea
0x0000000000003f21:  32 D2                xor    dl, dl
0x0000000000003f23:  E9 A1 00             jmp    0x3fc7
0x0000000000003f26:  FE CA                dec    dl
0x0000000000003f28:  79 03                jns    0x3f2d
0x0000000000003f2a:  E9 BD 00             jmp    0x3fea
0x0000000000003f2d:  E9 97 00             jmp    0x3fc7
0x0000000000003f30:  8A 0E 62 04          mov    cl, byte ptr [0x462]
0x0000000000003f34:  32 ED                xor    ch, ch
0x0000000000003f36:  8B F9                mov    di, cx
0x0000000000003f38:  D1 E7                shl    di, 1
0x0000000000003f3a:  8A F9                mov    bh, cl
0x0000000000003f3c:  8B 95 50 04          mov    dx, word ptr [di + 0x450]
0x0000000000003f40:  3C 0D                cmp    al, 0xd
0x0000000000003f42:  76 C9                jbe    0x3f0d
0x0000000000003f44:  EB 1E                jmp    0x3f64
0x0000000000003f46:  50                   push   ax
0x0000000000003f47:  53                   push   bx
0x0000000000003f48:  51                   push   cx
0x0000000000003f49:  52                   push   dx
0x0000000000003f4a:  56                   push   si
0x0000000000003f4b:  57                   push   di
0x0000000000003f4c:  55                   push   bp
0x0000000000003f4d:  06                   push   es
0x0000000000003f4e:  1E                   push   ds
0x0000000000003f4f:  2E 8E 1E 49 23       mov    ds, word ptr cs:[0x2349]
0x0000000000003f54:  8A 3E 62 04          mov    bh, byte ptr [0x462]
0x0000000000003f58:  0A FF                or     bh, bh
0x0000000000003f5a:  75 D4                jne    0x3f30
0x0000000000003f5c:  8B 16 50 04          mov    dx, word ptr [0x450]
0x0000000000003f60:  3C 0D                cmp    al, 0xd
0x0000000000003f62:  76 A9                jbe    0x3f0d
0x0000000000003f64:  52                   push   dx
0x0000000000003f65:  33 C9                xor    cx, cx
0x0000000000003f67:  FE C1                inc    cl
0x0000000000003f69:  E8 7C FA             call   0x39e8
0x0000000000003f6c:  5A                   pop    dx
0x0000000000003f6d:  FE C2                inc    dl
0x0000000000003f6f:  3A 16 4A 04          cmp    dl, byte ptr [0x44a]
0x0000000000003f73:  75 52                jne    0x3fc7
0x0000000000003f75:  32 D2                xor    dl, dl
0x0000000000003f77:  8A 3E 62 04          mov    bh, byte ptr [0x462]
0x0000000000003f7b:  FE C6                inc    dh
0x0000000000003f7d:  3A 36 84 04          cmp    dh, byte ptr [0x484]
0x0000000000003f81:  76 44                jbe    0x3fc7
0x0000000000003f83:  FE CE                dec    dh
0x0000000000003f85:  52                   push   dx
0x0000000000003f86:  E8 3E F7             call   0x36c7
0x0000000000003f89:  8A FC                mov    bh, ah
0x0000000000003f8b:  A0 49 04             mov    al, byte ptr [0x449]
0x0000000000003f8e:  3C 04                cmp    al, 4
0x0000000000003f90:  72 1D                jb     0x3faf
0x0000000000003f92:  3C 07                cmp    al, 7
0x0000000000003f94:  74 14                je     0x3faa
0x0000000000003f96:  3C 13                cmp    al, 0x13
0x0000000000003f98:  76 07                jbe    0x3fa1
0x0000000000003f9a:  E8 1D CF             call   0xeba
0x0000000000003f9d:  A8 01                test   al, 1
0x0000000000003f9f:  75 09                jne    0x3faa
0x0000000000003fa1:  32 FF                xor    bh, bh
0x0000000000003fa3:  80 3E 49 04 06       cmp    byte ptr [0x449], 6
0x0000000000003fa8:  76 05                jbe    0x3faf
0x0000000000003faa:  E8 2F C1             call   0xdc
0x0000000000003fad:  EB 12                jmp    0x3fc1
0x0000000000003faf:  8A 16 4A 04          mov    dl, byte ptr [0x44a]
0x0000000000003fb3:  FE CA                dec    dl
0x0000000000003fb5:  8A 36 84 04          mov    dh, byte ptr [0x484]
0x0000000000003fb9:  33 C9                xor    cx, cx
0x0000000000003fbb:  B8 01 06             mov    ax, 0x601
0x0000000000003fbe:  E8 3F F2             call   0x3200
0x0000000000003fc1:  2E 8E 1E 49 23       mov    ds, word ptr cs:[0x2349]
0x0000000000003fc6:  5A                   pop    dx
0x0000000000003fc7:  A0 62 04             mov    al, byte ptr [0x462]
0x0000000000003fca:  0A C0                or     al, al
0x0000000000003fcc:  75 26                jne    0x3ff4
0x0000000000003fce:  89 16 50 04          mov    word ptr [0x450], dx
0x0000000000003fd2:  A0 4A 04             mov    al, byte ptr [0x44a]
0x0000000000003fd5:  F6 E6                mul    dh
0x0000000000003fd7:  02 C2                add    al, dl
0x0000000000003fd9:  80 D4 00             adc    ah, 0
0x0000000000003fdc:  8A D8                mov    bl, al
0x0000000000003fde:  B0 0E                mov    al, 0xe
0x0000000000003fe0:  8B 16 63 04          mov    dx, word ptr [0x463]
0x0000000000003fe4:  EF                   out    dx, ax
0x0000000000003fe5:  8A E3                mov    ah, bl
0x0000000000003fe7:  FE C0                inc    al
0x0000000000003fe9:  EF                   out    dx, ax
0x0000000000003fea:  1F                   pop    ds
0x0000000000003feb:  07                   pop    es
0x0000000000003fec:  5D                   pop    bp
0x0000000000003fed:  5F                   pop    di
0x0000000000003fee:  5E                   pop    si
0x0000000000003fef:  5A                   pop    dx
0x0000000000003ff0:  59                   pop    cx
0x0000000000003ff1:  5B                   pop    bx
0x0000000000003ff2:  58                   pop    ax
0x0000000000003ff3:  CF                   iret   
0x0000000000003ff4:  8A F8                mov    bh, al
0x0000000000003ff6:  E8 66 F1             call   0x315f
0x0000000000003ff9:  EB EF                jmp    0x3fea
0x0000000000003ffb:  50                   push   ax
0x0000000000003ffc:  53                   push   bx
0x0000000000003ffd:  51                   push   cx
0x0000000000003ffe:  52                   push   dx
0x0000000000003fff:  B0 02                mov    al, 2
0x0000000000004001:  B9 44 02             mov    cx, 0x244
0x0000000000004004:  E8 9A 0B             call   0x4ba1
0x0000000000004007:  5A                   pop    dx
0x0000000000004008:  59                   pop    cx
0x0000000000004009:  5B                   pop    bx
0x000000000000400a:  58                   pop    ax
0x000000000000400b:  C3                   ret    
0x000000000000400c:  A0 87 04             mov    al, byte ptr [0x487]
0x000000000000400f:  24 80                and    al, 0x80
0x0000000000004011:  0A 06 49 04          or     al, byte ptr [0x449]
0x0000000000004015:  88 46 10             mov    byte ptr [bp + 0x10], al
0x0000000000004018:  A0 4A 04             mov    al, byte ptr [0x44a]
0x000000000000401b:  88 46 11             mov    byte ptr [bp + 0x11], al
0x000000000000401e:  A0 62 04             mov    al, byte ptr [0x462]
0x0000000000004021:  88 46 0F             mov    byte ptr [bp + 0xf], al
0x0000000000004024:  C3                   ret    
0x0000000000004025:  00 78 40             add    byte ptr [bx + si + 0x40], bh
0x0000000000004028:  76 40                jbe    0x406a
0x000000000000402a:  7F 40                jg     0x406c
0x000000000000402c:  A0 40 7E             mov    al, byte ptr [0x7e40]
0x000000000000402f:  40                   inc    ax
0x0000000000004030:  7E 40                jle    0x4072
0x0000000000004032:  7E 40                jle    0x4074
0x0000000000004034:  CC                   int3   
0x0000000000004035:  40                   inc    ax
0x0000000000004036:  CA 40 D3             retf   0xd340
0x0000000000004039:  40                   inc    ax
0x000000000000403a:  7E 40                jle    0x407c
0x000000000000403c:  7E 40                jle    0x407e
0x000000000000403e:  7E 40                jle    0x4080
0x0000000000004040:  7E 40                jle    0x4082
0x0000000000004042:  7E 40                jle    0x4084
0x0000000000004044:  7E 40                jle    0x4086
0x0000000000004046:  ED                   in     ax, dx
0x0000000000004047:  40                   inc    ax
0x0000000000004048:  7E 40                jle    0x408a
0x000000000000404a:  F2 40                inc    ax
0x000000000000404c:  11 41 7E             adc    word ptr [bx + di + 0x7e], ax
0x000000000000404f:  40                   inc    ax
0x0000000000004050:  48                   dec    ax
0x0000000000004051:  41                   inc    cx
0x0000000000004052:  7E 40                jle    0x4094
0x0000000000004054:  55                   push   bp
0x0000000000004055:  41                   inc    cx
0x0000000000004056:  68 41 78             push   0x7841
0x0000000000004059:  41                   inc    cx
0x000000000000405a:  82 41 A3 41          add    byte ptr [bx + di - 0x5d], 0x41
0x000000000000405e:  3C 1B                cmp    al, 0x1b
0x0000000000004060:  77 1C                ja     0x407e
0x0000000000004062:  F7 06 87 04 08 00    test   word ptr [0x487], 8
0x0000000000004068:  75 0B                jne    0x4075
0x000000000000406a:  32 E4                xor    ah, ah
0x000000000000406c:  D1 E0                shl    ax, 1
0x000000000000406e:  8B F0                mov    si, ax
0x0000000000004070:  2E FF A4 26 40       jmp    word ptr cs:[si + 0x4026]
0x0000000000004075:  C3                   ret    
0x0000000000004076:  B3 11                mov    bl, 0x11
0x0000000000004078:  E8 AE FC             call   0x3d29
0x000000000000407b:  E8 8D FC             call   0x3d0b
0x000000000000407e:  C3                   ret    
0x000000000000407f:  B9 10 00             mov    cx, 0x10
0x0000000000004082:  32 DB                xor    bl, bl
0x0000000000004084:  8B F2                mov    si, dx
0x0000000000004086:  26 8A 3C             mov    bh, byte ptr es:[si]
0x0000000000004089:  46                   inc    si
0x000000000000408a:  E8 9C FC             call   0x3d29
0x000000000000408d:  E8 7B FC             call   0x3d0b
0x0000000000004090:  FE C3                inc    bl
0x0000000000004092:  E2 F2                loop   0x4086
0x0000000000004094:  26 8A 3C             mov    bh, byte ptr es:[si]
0x0000000000004097:  E8 71 FC             call   0x3d0b
0x000000000000409a:  FE C3                inc    bl
0x000000000000409c:  E8 8A FC             call   0x3d29
0x000000000000409f:  C3                   ret    
0x00000000000040a0:  B3 10                mov    bl, 0x10
0x00000000000040a2:  E8 0E 01             call   0x41b3
0x00000000000040a5:  80 7E 0E 00          cmp    byte ptr [bp + 0xe], 0
0x00000000000040a9:  74 10                je     0x40bb
0x00000000000040ab:  80 7E 0E 01          cmp    byte ptr [bp + 0xe], 1
0x00000000000040af:  75 18                jne    0x40c9
0x00000000000040b1:  80 CF 08             or     bh, 8
0x00000000000040b4:  A0 65 04             mov    al, byte ptr [0x465]
0x00000000000040b7:  0C 20                or     al, 0x20
0x00000000000040b9:  EB 08                jmp    0x40c3
0x00000000000040bb:  80 E7 F7             and    bh, 0xf7
0x00000000000040be:  A0 65 04             mov    al, byte ptr [0x465]
0x00000000000040c1:  24 DF                and    al, 0xdf
0x00000000000040c3:  A2 65 04             mov    byte ptr [0x465], al
0x00000000000040c6:  E8 60 FC             call   0x3d29
0x00000000000040c9:  C3                   ret    
0x00000000000040ca:  B3 11                mov    bl, 0x11
0x00000000000040cc:  E8 E4 00             call   0x41b3
0x00000000000040cf:  88 7E 0F             mov    byte ptr [bp + 0xf], bh
0x00000000000040d2:  C3                   ret    
0x00000000000040d3:  B9 10 00             mov    cx, 0x10
0x00000000000040d6:  32 DB                xor    bl, bl
0x00000000000040d8:  8B FA                mov    di, dx
0x00000000000040da:  E8 D6 00             call   0x41b3
0x00000000000040dd:  8A C7                mov    al, bh
0x00000000000040df:  AA                   stosb  byte ptr es:[di], al
0x00000000000040e0:  FE C3                inc    bl
0x00000000000040e2:  E2 F6                loop   0x40da
0x00000000000040e4:  FE C3                inc    bl
0x00000000000040e6:  E8 CA 00             call   0x41b3
0x00000000000040e9:  8A C7                mov    al, bh
0x00000000000040eb:  AA                   stosb  byte ptr es:[di], al
0x00000000000040ec:  C3                   ret    
0x00000000000040ed:  8A E6                mov    ah, dh
0x00000000000040ef:  E9 E4 00             jmp    0x41d6
0x00000000000040f2:  8B F2                mov    si, dx
0x00000000000040f4:  8B F9                mov    di, cx
0x00000000000040f6:  53                   push   bx
0x00000000000040f7:  B3 01                mov    bl, 1
0x00000000000040f9:  E8 32 CA             call   0xb2e
0x00000000000040fc:  5B                   pop    bx
0x00000000000040fd:  26 AD                lodsw  ax, word ptr es:[si]
0x00000000000040ff:  8A EC                mov    ch, ah
0x0000000000004101:  8A E0                mov    ah, al
0x0000000000004103:  26 AC                lodsb  al, byte ptr es:[si]
0x0000000000004105:  8A C8                mov    cl, al
0x0000000000004107:  E8 1E 01             call   0x4228
0x000000000000410a:  E8 66 0C             call   0x4d73
0x000000000000410d:  4F                   dec    di
0x000000000000410e:  75 ED                jne    0x40fd
0x0000000000004110:  C3                   ret    
0x0000000000004111:  0A DB                or     bl, bl
0x0000000000004113:  74 1C                je     0x4131
0x0000000000004115:  B3 10                mov    bl, 0x10
0x0000000000004117:  E8 99 00             call   0x41b3
0x000000000000411a:  8A 46 0F             mov    al, byte ptr [bp + 0xf]
0x000000000000411d:  24 0F                and    al, 0xf
0x000000000000411f:  F6 C7 80             test   bh, 0x80
0x0000000000004122:  75 05                jne    0x4129
0x0000000000004124:  24 03                and    al, 3
0x0000000000004126:  C0 E0 02             shl    al, 2
0x0000000000004129:  B3 14                mov    bl, 0x14
0x000000000000412b:  8A F8                mov    bh, al
0x000000000000412d:  E8 F9 FB             call   0x3d29
0x0000000000004130:  C3                   ret    
0x0000000000004131:  B3 10                mov    bl, 0x10
0x0000000000004133:  E8 7D 00             call   0x41b3
0x0000000000004136:  80 E7 7F             and    bh, 0x7f
0x0000000000004139:  80 7E 0F 00          cmp    byte ptr [bp + 0xf], 0
0x000000000000413d:  74 03                je     0x4142
0x000000000000413f:  80 CF 80             or     bh, 0x80
0x0000000000004142:  B3 10                mov    bl, 0x10
0x0000000000004144:  E8 E2 FB             call   0x3d29
0x0000000000004147:  C3                   ret    
0x0000000000004148:  E8 C7 00             call   0x4212
0x000000000000414b:  88 66 0B             mov    byte ptr [bp + 0xb], ah
0x000000000000414e:  88 6E 0D             mov    byte ptr [bp + 0xd], ch
0x0000000000004151:  88 4E 0C             mov    byte ptr [bp + 0xc], cl
0x0000000000004154:  C3                   ret    
0x0000000000004155:  8B FA                mov    di, dx
0x0000000000004157:  8B F1                mov    si, cx
0x0000000000004159:  E8 FA 0B             call   0x4d56
0x000000000000415c:  8A C4                mov    al, ah
0x000000000000415e:  8A E5                mov    ah, ch
0x0000000000004160:  AB                   stosw  word ptr es:[di], ax
0x0000000000004161:  8A C1                mov    al, cl
0x0000000000004163:  AA                   stosb  byte ptr es:[di], al
0x0000000000004164:  4E                   dec    si
0x0000000000004165:  75 F2                jne    0x4159
0x0000000000004167:  C3                   ret    
0x0000000000004168:  55                   push   bp
0x0000000000004169:  BD 71 41             mov    bp, 0x4171
0x000000000000416c:  E8 2A EF             call   0x3099
0x000000000000416f:  5D                   pop    bp
0x0000000000004170:  C3                   ret    
0x0000000000004171:  BA C6 03             mov    dx, 0x3c6
0x0000000000004174:  8A C3                mov    al, bl
0x0000000000004176:  EE                   out    dx, al
0x0000000000004177:  C3                   ret    
0x0000000000004178:  BA C6 03             mov    dx, 0x3c6
0x000000000000417b:  EC                   in     al, dx
0x000000000000417c:  32 E4                xor    ah, ah
0x000000000000417e:  89 46 0E             mov    word ptr [bp + 0xe], ax
0x0000000000004181:  C3                   ret    
0x0000000000004182:  B3 14                mov    bl, 0x14
0x0000000000004184:  E8 2C 00             call   0x41b3
0x0000000000004187:  8A CF                mov    cl, bh
0x0000000000004189:  80 E1 0F             and    cl, 0xf
0x000000000000418c:  B3 10                mov    bl, 0x10
0x000000000000418e:  E8 22 00             call   0x41b3
0x0000000000004191:  B3 01                mov    bl, 1
0x0000000000004193:  F6 C7 80             test   bh, 0x80
0x0000000000004196:  75 05                jne    0x419d
0x0000000000004198:  B3 00                mov    bl, 0
0x000000000000419a:  C0 E9 02             shr    cl, 2
0x000000000000419d:  8A F9                mov    bh, cl
0x000000000000419f:  89 5E 0E             mov    word ptr [bp + 0xe], bx
0x00000000000041a2:  C3                   ret    
0x00000000000041a3:  8B F1                mov    si, cx
0x00000000000041a5:  E8 AE 0B             call   0x4d56
0x00000000000041a8:  E8 84 00             call   0x422f
0x00000000000041ab:  4B                   dec    bx
0x00000000000041ac:  E8 C4 0B             call   0x4d73
0x00000000000041af:  4E                   dec    si
0x00000000000041b0:  75 F3                jne    0x41a5
0x00000000000041b2:  C3                   ret    
0x00000000000041b3:  52                   push   dx
0x00000000000041b4:  E8 17 CA             call   0xbce
0x00000000000041b7:  80 C2 06             add    dl, 6
0x00000000000041ba:  EC                   in     al, dx
0x00000000000041bb:  24 08                and    al, 8
0x00000000000041bd:  74 FB                je     0x41ba
0x00000000000041bf:  52                   push   dx
0x00000000000041c0:  BA C0 03             mov    dx, 0x3c0
0x00000000000041c3:  8A C3                mov    al, bl
0x00000000000041c5:  EE                   out    dx, al
0x00000000000041c6:  EB 00                jmp    0x41c8
0x00000000000041c8:  42                   inc    dx
0x00000000000041c9:  EC                   in     al, dx
0x00000000000041ca:  5A                   pop    dx
0x00000000000041cb:  8A F8                mov    bh, al
0x00000000000041cd:  EC                   in     al, dx
0x00000000000041ce:  BA C0 03             mov    dx, 0x3c0
0x00000000000041d1:  B0 20                mov    al, 0x20
0x00000000000041d3:  EE                   out    dx, al
0x00000000000041d4:  5A                   pop    dx
0x00000000000041d5:  C3                   ret    
0x00000000000041d6:  E8 4F 00             call   0x4228
0x00000000000041d9:  E8 F2 C9             call   0xbce
0x00000000000041dc:  80 C2 06             add    dl, 6
0x00000000000041df:  E8 A6 EE             call   0x3088
0x00000000000041e2:  75 20                jne    0x4204
0x00000000000041e4:  51                   push   cx
0x00000000000041e5:  B1 01                mov    cl, 1
0x00000000000041e7:  E8 4C EE             call   0x3036
0x00000000000041ea:  59                   pop    cx
0x00000000000041eb:  60                   pushaw 
0x00000000000041ec:  9C                   pushf  
0x00000000000041ed:  50                   push   ax
0x00000000000041ee:  FA                   cli    
0x00000000000041ef:  EC                   in     al, dx
0x00000000000041f0:  24 08                and    al, 8
0x00000000000041f2:  74 FB                je     0x41ef
0x00000000000041f4:  58                   pop    ax
0x00000000000041f5:  9D                   popf   
0x00000000000041f6:  E8 82 0B             call   0x4d7b
0x00000000000041f9:  61                   popaw  
0x00000000000041fa:  51                   push   cx
0x00000000000041fb:  B1 00                mov    cl, 0
0x00000000000041fd:  E8 36 EE             call   0x3036
0x0000000000004200:  59                   pop    cx
0x0000000000004201:  EB 0E                jmp    0x4211
0x0000000000004203:  90                   nop    
0x0000000000004204:  9C                   pushf  
0x0000000000004205:  50                   push   ax
0x0000000000004206:  FA                   cli    
0x0000000000004207:  EC                   in     al, dx
0x0000000000004208:  24 08                and    al, 8
0x000000000000420a:  74 FB                je     0x4207
0x000000000000420c:  58                   pop    ax
0x000000000000420d:  9D                   popf   
0x000000000000420e:  E8 6A 0B             call   0x4d7b
0x0000000000004211:  C3                   ret    
0x0000000000004212:  E8 B9 C9             call   0xbce
0x0000000000004215:  80 C2 06             add    dl, 6
0x0000000000004218:  9C                   pushf  
0x0000000000004219:  FA                   cli    
0x000000000000421a:  EC                   in     al, dx
0x000000000000421b:  24 08                and    al, 8
0x000000000000421d:  74 FB                je     0x421a
0x000000000000421f:  E9 36 0B             jmp    0x4d58
0x0000000000004222:  66 26 85 4B 14       test   dword ptr es:[bp + di + 0x14], ecx
0x0000000000004227:  0E                   push   cs
0x0000000000004228:  F6 06 89 04 06       test   byte ptr [0x489], 6
0x000000000000422d:  74 44                je     0x4273
0x000000000000422f:  53                   push   bx
0x0000000000004230:  52                   push   dx
0x0000000000004231:  25 00 3F             and    ax, 0x3f00
0x0000000000004234:  86 C4                xchg   ah, al
0x0000000000004236:  2E F7 26 22 42       mul    word ptr cs:[0x4222]
0x000000000000423b:  52                   push   dx
0x000000000000423c:  50                   push   ax
0x000000000000423d:  8A C5                mov    al, ch
0x000000000000423f:  24 3F                and    al, 0x3f
0x0000000000004241:  32 E4                xor    ah, ah
0x0000000000004243:  2E F7 26 24 42       mul    word ptr cs:[0x4224]
0x0000000000004248:  52                   push   dx
0x0000000000004249:  50                   push   ax
0x000000000000424a:  8A C1                mov    al, cl
0x000000000000424c:  24 3F                and    al, 0x3f
0x000000000000424e:  32 E4                xor    ah, ah
0x0000000000004250:  2E F7 26 26 42       mul    word ptr cs:[0x4226]
0x0000000000004255:  5B                   pop    bx
0x0000000000004256:  03 C3                add    ax, bx
0x0000000000004258:  5B                   pop    bx
0x0000000000004259:  13 D3                adc    dx, bx
0x000000000000425b:  5B                   pop    bx
0x000000000000425c:  03 C3                add    ax, bx
0x000000000000425e:  5B                   pop    bx
0x000000000000425f:  13 D3                adc    dx, bx
0x0000000000004261:  03 C0                add    ax, ax
0x0000000000004263:  13 D2                adc    dx, dx
0x0000000000004265:  05 00 80             add    ax, 0x8000
0x0000000000004268:  83 D2 00             adc    dx, 0
0x000000000000426b:  8A E2                mov    ah, dl
0x000000000000426d:  8A CA                mov    cl, dl
0x000000000000426f:  8A EA                mov    ch, dl
0x0000000000004271:  5A                   pop    dx
0x0000000000004272:  5B                   pop    bx
0x0000000000004273:  C3                   ret    
0x0000000000004274:  C7 42 D1 42 E5       mov    word ptr [bp + si - 0x2f], 0xe542
0x0000000000004279:  42                   inc    dx
0x000000000000427a:  F6 42 FF 42          test   byte ptr [bp + si - 1], 0x42
0x000000000000427e:  C6 42 C6 42          mov    byte ptr [bp + si - 0x3a], 0x42
0x0000000000004282:  C6 42 10 43          mov    byte ptr [bp + si + 0x10], 0x43
0x0000000000004286:  15 43 2B             adc    ax, 0x2b43
0x0000000000004289:  43                   inc    bx
0x000000000000428a:  C6 42 3E 43          mov    byte ptr [bp + si + 0x3e], 0x43
0x000000000000428e:  C6 42 C6 42          mov    byte ptr [bp + si - 0x3a], 0x42
0x0000000000004292:  C6 42 21 44          mov    byte ptr [bp + si + 0x21], 0x44
0x0000000000004296:  69 44 36 44 48       imul   ax, word ptr [si + 0x36], 0x4844
0x000000000000429b:  44                   inc    sp
0x000000000000429c:  57                   push   di
0x000000000000429d:  44                   inc    sp
0x000000000000429e:  C6 42 C6 42          mov    byte ptr [bp + si - 0x3a], 0x42
0x00000000000042a2:  C6 42 A8 44          mov    byte ptr [bp + si - 0x58], 0x44
0x00000000000042a6:  8B 76 04             mov    si, word ptr [bp + 4]
0x00000000000042a9:  80 E3 3F             and    bl, 0x3f
0x00000000000042ac:  8A E0                mov    ah, al
0x00000000000042ae:  24 0F                and    al, 0xf
0x00000000000042b0:  80 E4 30             and    ah, 0x30
0x00000000000042b3:  D0 EC                shr    ah, 1
0x00000000000042b5:  0A C4                or     al, ah
0x00000000000042b7:  3C 19                cmp    al, 0x19
0x00000000000042b9:  73 0B                jae    0x42c6
0x00000000000042bb:  B4 00                mov    ah, 0
0x00000000000042bd:  8B F8                mov    di, ax
0x00000000000042bf:  D1 E7                shl    di, 1
0x00000000000042c1:  2E FF A5 74 42       jmp    word ptr cs:[di + 0x4274]
0x00000000000042c6:  C3                   ret    

0x00000000000042c7:  80 3E 49 04 5F       cmp   byte ptr [0x449], 0x5f
0x00000000000042cc:  74 F8                je    0x42c6
0x00000000000042ce:  E9 3F 09             jmp   0x4c10
0x00000000000042d1:  BE 87 60             mov   si, 0x6087
0x00000000000042d4:  8C C8                mov   ax, cs
0x00000000000042d6:  8E C0                mov   es, ax
0x00000000000042d8:  E8 22 02             call  0x44fd
0x00000000000042db:  33 D2                xor   dx, dx
0x00000000000042dd:  B9 00 01             mov   cx, 0x100
0x00000000000042e0:  B7 0E                mov   bh, 0xe
0x00000000000042e2:  E9 2B 09             jmp   0x4c10
0x00000000000042e5:  BE 87 58             mov   si, 0x5887
0x00000000000042e8:  8C C8                mov   ax, cs
0x00000000000042ea:  8E C0                mov   es, ax
0x00000000000042ec:  33 D2                xor   dx, dx
0x00000000000042ee:  B9 00 01             mov   cx, 0x100
0x00000000000042f1:  B7 08                mov   bh, 8
0x00000000000042f3:  E9 1A 09             jmp   0x4c10
0x00000000000042f6:  B0 03                mov   al, 3
0x00000000000042f8:  8A E3                mov   ah, bl
0x00000000000042fa:  BA C4 03             mov   dx, 0x3c4
0x00000000000042fd:  EF                   out   dx, ax
0x00000000000042fe:  C3                   ret   
0x00000000000042ff:  BE 87 6E             mov   si, 0x6e87
0x0000000000004302:  8C C8                mov   ax, cs
0x0000000000004304:  8E C0                mov   es, ax
0x0000000000004306:  33 D2                xor   dx, dx
0x0000000000004308:  B9 00 01             mov   cx, 0x100
0x000000000000430b:  B7 10                mov   bh, 0x10
0x000000000000430d:  E9 00 09             jmp   0x4c10
0x0000000000004310:  E8 FD 08             call  0x4c10
0x0000000000004313:  EB 3C                jmp   0x4351
0x0000000000004315:  BE 87 60             mov   si, 0x6087
0x0000000000004318:  8C C8                mov   ax, cs
0x000000000000431a:  8E C0                mov   es, ax
0x000000000000431c:  E8 DE 01             call  0x44fd
0x000000000000431f:  33 D2                xor   dx, dx
0x0000000000004321:  B9 00 01             mov   cx, 0x100
0x0000000000004324:  B7 0E                mov   bh, 0xe
0x0000000000004326:  E8 E7 08             call  0x4c10
0x0000000000004329:  EB 26                jmp   0x4351
0x000000000000432b:  BE 87 58             mov   si, 0x5887
0x000000000000432e:  8C C8                mov   ax, cs
0x0000000000004330:  8E C0                mov   es, ax
0x0000000000004332:  33 D2                xor   dx, dx
0x0000000000004334:  B9 00 01             mov   cx, 0x100
0x0000000000004337:  B7 08                mov   bh, 8
0x0000000000004339:  E8 D4 08             call  0x4c10
0x000000000000433c:  EB 13                jmp   0x4351
0x000000000000433e:  BE 87 6E             mov   si, 0x6e87
0x0000000000004341:  8C C8                mov   ax, cs
0x0000000000004343:  8E C0                mov   es, ax
0x0000000000004345:  33 D2                xor   dx, dx
0x0000000000004347:  B9 00 01             mov   cx, 0x100
0x000000000000434a:  B7 10                mov   bh, 0x10
0x000000000000434c:  E8 C1 08             call  0x4c10
0x000000000000434f:  EB 00                jmp   0x4351
0x0000000000004351:  88 3E 85 04          mov   byte ptr [0x485], bh
0x0000000000004355:  E8 76 C8             call  0xbce
0x0000000000004358:  B0 15                mov   al, 0x15
0x000000000000435a:  E8 F4 C7             call  0xb51
0x000000000000435d:  8A DC                mov   bl, ah
0x000000000000435f:  B0 07                mov   al, 7
0x0000000000004361:  E8 ED C7             call  0xb51
0x0000000000004364:  80 E4 08             and   ah, 8
0x0000000000004367:  C0 EC 03             shr   ah, 3
0x000000000000436a:  8A FC                mov   bh, ah
0x000000000000436c:  B0 09                mov   al, 9
0x000000000000436e:  E8 E0 C7             call  0xb51
0x0000000000004371:  8A CC                mov   cl, ah
0x0000000000004373:  80 E4 20             and   ah, 0x20
0x0000000000004376:  C0 EC 04             shr   ah, 4
0x0000000000004379:  0A FC                or    bh, ah
0x000000000000437b:  F6 C1 80             test  cl, 0x80
0x000000000000437e:  74 02                je    0x4382
0x0000000000004380:  D1 EB                shr   bx, 1
0x0000000000004382:  8B CB                mov   cx, bx
0x0000000000004384:  BB C8 00             mov   bx, 0xc8
0x0000000000004387:  81 F9 D2 00          cmp   cx, 0xd2
0x000000000000438b:  76 1D                jbe   0x43aa
0x000000000000438d:  BB 5E 01             mov   bx, 0x15e
0x0000000000004390:  81 F9 68 01          cmp   cx, 0x168
0x0000000000004394:  76 14                jbe   0x43aa
0x0000000000004396:  BB 90 01             mov   bx, 0x190
0x0000000000004399:  81 F9 9A 01          cmp   cx, 0x19a
0x000000000000439d:  76 0B                jbe   0x43aa
0x000000000000439f:  BB E0 01             mov   bx, 0x1e0
0x00000000000043a2:  81 F9 EA 01          cmp   cx, 0x1ea
0x00000000000043a6:  76 02                jbe   0x43aa
0x00000000000043a8:  8B D9                mov   bx, cx
0x00000000000043aa:  8B C3                mov   ax, bx
0x00000000000043ac:  33 D2                xor   dx, dx
0x00000000000043ae:  F7 36 85 04          div   word ptr [0x485]
0x00000000000043b2:  FE C8                dec   al
0x00000000000043b4:  A2 84 04             mov   byte ptr [0x484], al
0x00000000000043b7:  FE C0                inc   al
0x00000000000043b9:  8B 0E 4A 04          mov   cx, word ptr [0x44a]
0x00000000000043bd:  D1 E1                shl   cx, 1
0x00000000000043bf:  32 E4                xor   ah, ah
0x00000000000043c1:  F7 E1                mul   cx
0x00000000000043c3:  05 00 01             add   ax, 0x100
0x00000000000043c6:  A3 4C 04             mov   word ptr [0x44c], ax
0x00000000000043c9:  8B 16 63 04          mov   dx, word ptr [0x463]
0x00000000000043cd:  8A 26 85 04          mov   ah, byte ptr [0x485]
0x00000000000043d1:  FE CC                dec   ah
0x00000000000043d3:  80 3E 49 04 07       cmp   byte ptr [0x449], 7
0x00000000000043d8:  75 03                jne   0x43dd
0x00000000000043da:  B0 14                mov   al, 0x14
0x00000000000043dc:  EF                   out   dx, ax
0x00000000000043dd:  8A EC                mov   ch, ah
0x00000000000043df:  B0 09                mov   al, 9
0x00000000000043e1:  E8 6D C7             call  0xb51
0x00000000000043e4:  80 E4 E0             and   ah, 0xe0
0x00000000000043e7:  0A E5                or    ah, ch
0x00000000000043e9:  EF                   out   dx, ax
0x00000000000043ea:  8A E5                mov   ah, ch
0x00000000000043ec:  8A EC                mov   ch, ah
0x00000000000043ee:  8A CC                mov   cl, ah
0x00000000000043f0:  FE CD                dec   ch
0x00000000000043f2:  80 FC 0C             cmp   ah, 0xc
0x00000000000043f5:  76 04                jbe   0x43fb
0x00000000000043f7:  81 E9 01 01          sub   cx, 0x101
0x00000000000043fb:  89 0E 60 04          mov   word ptr [0x460], cx
0x00000000000043ff:  B0 0A                mov   al, 0xa
0x0000000000004401:  8A E5                mov   ah, ch
0x0000000000004403:  EF                   out   dx, ax
0x0000000000004404:  FE C0                inc   al
0x0000000000004406:  8A E1                mov   ah, cl
0x0000000000004408:  EF                   out   dx, ax
0x0000000000004409:  A0 84 04             mov   al, byte ptr [0x484]
0x000000000000440c:  FE C0                inc   al
0x000000000000440e:  F6 26 85 04          mul   byte ptr [0x485]
0x0000000000004412:  81 FB C8 00          cmp   bx, 0xc8
0x0000000000004416:  75 02                jne   0x441a
0x0000000000004418:  D1 E0                shl   ax, 1
0x000000000000441a:  48                   dec   ax
0x000000000000441b:  8A E0                mov   ah, al
0x000000000000441d:  B0 12                mov   al, 0x12
0x000000000000441f:  EF                   out   dx, ax
0x0000000000004420:  C3                   ret   
0x0000000000004421:  8C C7                mov   di, es
0x0000000000004423:  2E 8E 06 49 23       mov   es, word ptr cs:[0x2349]
0x0000000000004428:  9C                   pushf 
0x0000000000004429:  FA                   cli   
0x000000000000442a:  26 89 36 7C 00       mov   word ptr es:[0x7c], si
0x000000000000442f:  26 89 3E 7E 00       mov   word ptr es:[0x7e], di
0x0000000000004434:  9D                   popf  
0x0000000000004435:  C3                   ret   
0x0000000000004436:  2E 8E 06 49 23       mov   es, word ptr cs:[0x2349]
0x000000000000443b:  BE 87 60             mov   si, 0x6087
0x000000000000443e:  8C CF                mov   di, cs
0x0000000000004440:  E8 CD 00             call  0x4510
0x0000000000004443:  B9 0E 00             mov   cx, 0xe
0x0000000000004446:  EB 28                jmp   0x4470
0x0000000000004448:  2E 8E 06 49 23       mov   es, word ptr cs:[0x2349]
0x000000000000444d:  BE 87 58             mov   si, 0x5887
0x0000000000004450:  8C CF                mov   di, cs
0x0000000000004452:  B9 08 00             mov   cx, 8
0x0000000000004455:  EB 19                jmp   0x4470
0x0000000000004457:  2E 8E 06 49 23       mov   es, word ptr cs:[0x2349]
0x000000000000445c:  BE 87 6E             mov   si, 0x6e87
0x000000000000445f:  8C CF                mov   di, cs
0x0000000000004461:  B9 10 00             mov   cx, 0x10
0x0000000000004464:  EB 0A                jmp   0x4470
0x0000000000004466:  0D 18 2A             or    ax, 0x2a18
0x0000000000004469:  8C C7                mov   di, es
0x000000000000446b:  2E 8E 06 49 23       mov   es, word ptr cs:[0x2349]
0x0000000000004470:  9C                   pushf 
0x0000000000004471:  FA                   cli   
0x0000000000004472:  26 89 36 0C 01       mov   word ptr es:[0x10c], si
0x0000000000004477:  26 89 3E 0E 01       mov   word ptr es:[0x10e], di
0x000000000000447c:  9D                   popf  
0x000000000000447d:  80 FB 04             cmp   bl, 4
0x0000000000004480:  72 02                jb    0x4484
0x0000000000004482:  B3 03                mov   bl, 3
0x0000000000004484:  FE CA                dec   dl
0x0000000000004486:  0A DB                or    bl, bl
0x0000000000004488:  74 09                je    0x4493
0x000000000000448a:  FE CB                dec   bl
0x000000000000448c:  B7 00                mov   bh, 0
0x000000000000448e:  2E 8A 97 66 44       mov   dl, byte ptr cs:[bx + 0x4466]
0x0000000000004493:  89 0E 85 04          mov   word ptr [0x485], cx
0x0000000000004497:  88 16 84 04          mov   byte ptr [0x484], dl
0x000000000000449b:  C3                   ret   
0x000000000000449c:  87 60 87             xchg  word ptr [bx + si - 0x79], sp
0x000000000000449f:  58                   pop   ax
0x00000000000044a0:  87 5C 87             xchg  word ptr [si - 0x79], bx
0x00000000000044a3:  6E                   outsb dx, byte ptr [si]
0x00000000000044a4:  87 6E 87             xchg  word ptr [bp - 0x79], bp
0x00000000000044a7:  7E 2E                jle   0x44d7
0x00000000000044a9:  8E 06 49 23          mov   es, word ptr [0x2349]
0x00000000000044ad:  0A FF                or    bh, bh
0x00000000000044af:  75 07                jne   0x44b8
0x00000000000044b1:  26 C4 1E 7C 00       les   bx, ptr es:[0x7c]
0x00000000000044b6:  EB 32                jmp   0x44ea
0x00000000000044b8:  FE CF                dec   bh
0x00000000000044ba:  75 07                jne   0x44c3
0x00000000000044bc:  26 C4 1E 0C 01       les   bx, ptr es:[0x10c]
0x00000000000044c1:  EB 27                jmp   0x44ea
0x00000000000044c3:  FE CF                dec   bh
0x00000000000044c5:  80 FF 05             cmp   bh, 5
0x00000000000044c8:  77 32                ja    0x44fc
0x00000000000044ca:  8A DF                mov   bl, bh
0x00000000000044cc:  B7 00                mov   bh, 0
0x00000000000044ce:  03 DB                add   bx, bx
0x00000000000044d0:  0B DB                or    bx, bx
0x00000000000044d2:  75 0D                jne   0x44e1
0x00000000000044d4:  53                   push  bx
0x00000000000044d5:  E8 2B EB             call  0x3003
0x00000000000044d8:  8B C3                mov   ax, bx
0x00000000000044da:  5B                   pop   bx
0x00000000000044db:  74 04                je    0x44e1
0x00000000000044dd:  8B D8                mov   bx, ax
0x00000000000044df:  EB 09                jmp   0x44ea
0x00000000000044e1:  8C C8                mov   ax, cs
0x00000000000044e3:  8E C0                mov   es, ax
0x00000000000044e5:  2E 8B 9F 9C 44       mov   bx, word ptr cs:[bx + 0x449c]
0x00000000000044ea:  89 5E 04             mov   word ptr [bp + 4], bx
0x00000000000044ed:  8C 46 02             mov   word ptr [bp + 2], es
0x00000000000044f0:  A1 85 04             mov   ax, word ptr [0x485]
0x00000000000044f3:  89 46 0C             mov   word ptr [bp + 0xc], ax
0x00000000000044f6:  A0 84 04             mov   al, byte ptr [0x484]
0x00000000000044f9:  88 46 0A             mov   byte ptr [bp + 0xa], al
0x00000000000044fc:  C3                   ret   
0x00000000000044fd:  C3                   ret   
0x00000000000044fe:  06                   push  es
0x00000000000044ff:  53                   push  bx
0x0000000000004500:  E8 00 EB             call  0x3003
0x0000000000004503:  8B D3                mov   dx, bx
0x0000000000004505:  8C C1                mov   cx, es
0x0000000000004507:  5B                   pop   bx
0x0000000000004508:  07                   pop   es
0x0000000000004509:  74 04                je    0x450f
0x000000000000450b:  8B F2                mov   si, dx
0x000000000000450d:  8E C1                mov   es, cx
0x000000000000450f:  C3                   ret   
0x0000000000004510:  50                   push  ax
0x0000000000004511:  06                   push  es
0x0000000000004512:  53                   push  bx
0x0000000000004513:  E8 ED EA             call  0x3003
0x0000000000004516:  8B C3                mov   ax, bx
0x0000000000004518:  8C C1                mov   cx, es
0x000000000000451a:  5B                   pop   bx
0x000000000000451b:  07                   pop   es
0x000000000000451c:  74 04                je    0x4522
0x000000000000451e:  8B F0                mov   si, ax
0x0000000000004520:  8B F9                mov   di, cx
0x0000000000004522:  58                   pop   ax
0x0000000000004523:  C3                   ret   
0x0000000000004524:  BD 45 6C             mov   bp, 0x6c45
0x0000000000004527:  46                   inc   si
0x0000000000004528:  80 46 8F 46          add   byte ptr [bp - 0x71], 0x46
0x000000000000452c:  A8 46                test  al, 0x46
0x000000000000452e:  E2 46                loop  0x4576
0x0000000000004530:  2B 47 80             sub   ax, word ptr [bx - 0x80]
0x0000000000004533:  FB                   sti   
0x0000000000004534:  80 72 08 E8          xor   byte ptr [bp + si + 8], 0xe8
0x0000000000004538:  9D                   popf  
0x0000000000004539:  C3                   ret   
0x000000000000453a:  89 46 10             mov   word ptr [bp + 0x10], ax
0x000000000000453d:  EB 24                jmp   0x4563
0x000000000000453f:  80 EB 10             sub   bl, 0x10
0x0000000000004542:  74 20                je    0x4564
0x0000000000004544:  80 EB 10             sub   bl, 0x10
0x0000000000004547:  74 47                je    0x4590
0x0000000000004549:  80 EB 10             sub   bl, 0x10
0x000000000000454c:  72 12                jb    0x4560
0x000000000000454e:  80 FB 06             cmp   bl, 6
0x0000000000004551:  77 0D                ja    0x4560
0x0000000000004553:  32 FF                xor   bh, bh
0x0000000000004555:  D1 E3                shl   bx, 1
0x0000000000004557:  C6 46 10 12          mov   byte ptr [bp + 0x10], 0x12
0x000000000000455b:  2E FF A7 24 45       jmp   word ptr cs:[bx + 0x4524]
0x0000000000004560:  E8 A1 CC             call  0x1204
0x0000000000004563:  C3                   ret   
0x0000000000004564:  8A 2E 88 04          mov   ch, byte ptr [0x488]
0x0000000000004568:  B1 04                mov   cl, 4
0x000000000000456a:  8A C5                mov   al, ch
0x000000000000456c:  D2 ED                shr   ch, cl
0x000000000000456e:  8A C8                mov   cl, al
0x0000000000004570:  80 E1 0F             and   cl, 0xf
0x0000000000004573:  89 4E 0C             mov   word ptr [bp + 0xc], cx
0x0000000000004576:  A0 87 04             mov   al, byte ptr [0x487]
0x0000000000004579:  D0 E8                shr   al, 1
0x000000000000457b:  24 01                and   al, 1
0x000000000000457d:  88 46 0F             mov   byte ptr [bp + 0xf], al
0x0000000000004580:  A0 87 04             mov   al, byte ptr [0x487]
0x0000000000004583:  24 7F                and   al, 0x7f
0x0000000000004585:  B1 05                mov   cl, 5
0x0000000000004587:  D2 E8                shr   al, cl
0x0000000000004589:  88 46 0E             mov   byte ptr [bp + 0xe], al
0x000000000000458c:  88 46 10             mov   byte ptr [bp + 0x10], al
0x000000000000458f:  C3                   ret   
0x0000000000004590:  1E                   push  ds
0x0000000000004591:  2E 8E 1E 49 23       mov   ds, word ptr cs:[0x2349]
0x0000000000004596:  9C                   pushf 
0x0000000000004597:  FA                   cli   
0x0000000000004598:  C7 06 14 00 4B 47    mov   word ptr [0x14], 0x474b
0x000000000000459e:  8C 0E 16 00          mov   word ptr [0x16], cs
0x00000000000045a2:  9D                   popf  
0x00000000000045a3:  1F                   pop   ds
0x00000000000045a4:  C3                   ret   
0x00000000000045a5:  F3 45                inc   bp
0x00000000000045a7:  EE                   out   dx, al
0x00000000000045a8:  45                   inc   bp
0x00000000000045a9:  E9 45 03             jmp   0x48f1
0x00000000000045ac:  46                   inc   si
0x00000000000045ad:  1D 46 18             sbb   ax, 0x1846
0x00000000000045b0:  46                   inc   si
0x00000000000045b1:  32 46 2D             xor   al, byte ptr [bp + 0x2d]
0x00000000000045b4:  46                   inc   si
0x00000000000045b5:  47                   inc   di
0x00000000000045b6:  46                   inc   si
0x00000000000045b7:  42                   inc   dx
0x00000000000045b8:  46                   inc   si
0x00000000000045b9:  5C                   pop   sp
0x00000000000045ba:  46                   inc   si
0x00000000000045bb:  57                   push  di
0x00000000000045bc:  46                   inc   si
0x00000000000045bd:  3C 02                cmp   al, 2
0x00000000000045bf:  77 28                ja    0x45e9
0x00000000000045c1:  F6 06 87 04 08       test  byte ptr [0x487], 8
0x00000000000045c6:  75 21                jne   0x45e9
0x00000000000045c8:  8A D8                mov   bl, al
0x00000000000045ca:  32 FF                xor   bh, bh
0x00000000000045cc:  C1 E3 03             shl   bx, 3
0x00000000000045cf:  8B F3                mov   si, bx
0x00000000000045d1:  8A 1E 87 04          mov   bl, byte ptr [0x487]
0x00000000000045d5:  80 E3 02             and   bl, 2
0x00000000000045d8:  A0 89 04             mov   al, byte ptr [0x489]
0x00000000000045db:  24 01                and   al, 1
0x00000000000045dd:  0A D8                or    bl, al
0x00000000000045df:  80 E3 03             and   bl, 3
0x00000000000045e2:  D1 E3                shl   bx, 1
0x00000000000045e4:  2E FF A0 A5 45       jmp   word ptr cs:[bx + si + 0x45a5]
0x00000000000045e9:  C6 46 10 00          mov   byte ptr [bp + 0x10], 0
0x00000000000045ed:  C3                   ret   
0x00000000000045ee:  80 0E 89 04 80       or    byte ptr [0x489], 0x80
0x00000000000045f3:  80 26 89 04 EF       and   byte ptr [0x489], 0xef
0x00000000000045f8:  80 26 88 04 F0       and   byte ptr [0x488], 0xf0
0x00000000000045fd:  80 0E 88 04 08       or    byte ptr [0x488], 8
0x0000000000004602:  C3                   ret   
0x0000000000004603:  80 0E 89 04 80       or    byte ptr [0x489], 0x80
0x0000000000004608:  80 26 89 04 EF       and   byte ptr [0x489], 0xef
0x000000000000460d:  80 26 88 04 F0       and   byte ptr [0x488], 0xf0
0x0000000000004612:  80 0E 88 04 0B       or    byte ptr [0x488], 0xb
0x0000000000004617:  C3                   ret   
0x0000000000004618:  80 26 89 04 7F       and   byte ptr [0x489], 0x7f
0x000000000000461d:  80 26 89 04 EF       and   byte ptr [0x489], 0xef
0x0000000000004622:  80 26 88 04 F0       and   byte ptr [0x488], 0xf0
0x0000000000004627:  80 0E 88 04 09       or    byte ptr [0x488], 9
0x000000000000462c:  C3                   ret   
0x000000000000462d:  80 26 89 04 7F       and   byte ptr [0x489], 0x7f
0x0000000000004632:  80 26 89 04 EF       and   byte ptr [0x489], 0xef
0x0000000000004637:  80 26 88 04 F0       and   byte ptr [0x488], 0xf0
0x000000000000463c:  80 0E 88 04 0B       or    byte ptr [0x488], 0xb
0x0000000000004641:  C3                   ret   
0x0000000000004642:  80 26 89 04 7F       and   byte ptr [0x489], 0x7f
0x0000000000004647:  80 0E 89 04 10       or    byte ptr [0x489], 0x10
0x000000000000464c:  80 26 88 04 F0       and   byte ptr [0x488], 0xf0
0x0000000000004651:  80 0E 88 04 09       or    byte ptr [0x488], 9
0x0000000000004656:  C3                   ret   
0x0000000000004657:  80 26 89 04 7F       and   byte ptr [0x489], 0x7f
0x000000000000465c:  80 0E 89 04 10       or    byte ptr [0x489], 0x10
0x0000000000004661:  80 26 88 04 F0       and   byte ptr [0x488], 0xf0
0x0000000000004666:  80 0E 88 04 0B       or    byte ptr [0x488], 0xb
0x000000000000466b:  C3                   ret   
0x000000000000466c:  3C 01                cmp   al, 1
0x000000000000466e:  77 33                ja    0x46a3
0x0000000000004670:  B0 00                mov   al, 0
0x0000000000004672:  75 02                jne   0x4676
0x0000000000004674:  B0 08                mov   al, 8
0x0000000000004676:  80 26 89 04 F7       and   byte ptr [0x489], 0xf7
0x000000000000467b:  08 06 89 04          or    byte ptr [0x489], al
0x000000000000467f:  C3                   ret   
0x0000000000004680:  3C 01                cmp   al, 1
0x0000000000004682:  77 1F                ja    0x46a3
0x0000000000004684:  B0 00                mov   al, 0
0x0000000000004686:  74 02                je    0x468a
0x0000000000004688:  B0 0E                mov   al, 0xe
0x000000000000468a:  BA E8 46             mov   dx, 0x46e8
0x000000000000468d:  EE                   out   dx, al
0x000000000000468e:  C3                   ret   
0x000000000000468f:  3C 01                cmp   al, 1
0x0000000000004691:  77 10                ja    0x46a3
0x0000000000004693:  B0 00                mov   al, 0
0x0000000000004695:  74 02                je    0x4699
0x0000000000004697:  B0 02                mov   al, 2
0x0000000000004699:  80 26 89 04 FD       and   byte ptr [0x489], 0xfd
0x000000000000469e:  08 06 89 04          or    byte ptr [0x489], al
0x00000000000046a2:  C3                   ret   
0x00000000000046a3:  C6 46 10 00          mov   byte ptr [bp + 0x10], 0
0x00000000000046a7:  C3                   ret   
0x00000000000046a8:  3C 01                cmp   al, 1
0x00000000000046aa:  77 F7                ja    0x46a3
0x00000000000046ac:  B0 00                mov   al, 0
0x00000000000046ae:  75 02                jne   0x46b2
0x00000000000046b0:  B0 01                mov   al, 1
0x00000000000046b2:  80 26 87 04 FE       and   byte ptr [0x487], 0xfe
0x00000000000046b7:  08 06 87 04          or    byte ptr [0x487], al
0x00000000000046bb:  C3                   ret   
0x00000000000046bc:  2E 8E 06 49 23       mov   es, word ptr cs:[0x2349]
0x00000000000046c1:  BE B4 01             mov   si, 0x1b4
0x00000000000046c4:  AD                   lodsw ax, word ptr [si]
0x00000000000046c5:  50                   push  ax
0x00000000000046c6:  AD                   lodsw ax, word ptr [si]
0x00000000000046c7:  50                   push  ax
0x00000000000046c8:  BF B4 01             mov   di, 0x1b4
0x00000000000046cb:  BE 08 01             mov   si, 0x108
0x00000000000046ce:  A5                   movsw word ptr es:[di], word ptr [si]
0x00000000000046cf:  A5                   movsw word ptr es:[di], word ptr [si]
0x00000000000046d0:  BF 08 01             mov   di, 0x108
0x00000000000046d3:  5E                   pop   si
0x00000000000046d4:  58                   pop   ax
0x00000000000046d5:  AB                   stosw word ptr es:[di], ax
0x00000000000046d6:  8B C6                mov   ax, si
0x00000000000046d8:  AB                   stosw word ptr es:[di], ax
0x00000000000046d9:  C3                   ret   
0x00000000000046da:  F5                   cmc   
0x00000000000046db:  46                   inc   si
0x00000000000046dc:  14 47                adc   al, 0x47
0x00000000000046de:  FC                   cld   
0x00000000000046df:  46                   inc   si
0x00000000000046e0:  15 47 C6             adc   ax, 0xc647
0x00000000000046e3:  46                   inc   si
0x00000000000046e4:  10 00                adc   byte ptr [bx + si], al
0x00000000000046e6:  3C 03                cmp   al, 3
0x00000000000046e8:  77 2A                ja    0x4714
0x00000000000046ea:  8A D8                mov   bl, al
0x00000000000046ec:  32 FF                xor   bh, bh
0x00000000000046ee:  D1 E3                shl   bx, 1
0x00000000000046f0:  2E FF A7 DA 46       jmp   word ptr cs:[bx + 0x46da]
0x00000000000046f5:  B8 80 12             mov   ax, 0x1280
0x00000000000046f8:  B3 35                mov   bl, 0x35
0x00000000000046fa:  CD 42                int   0x42
0x00000000000046fc:  F6 06 89 04 40       test  byte ptr [0x489], 0x40
0x0000000000004701:  74 11                je    0x4714
0x0000000000004703:  8B FA                mov   di, dx
0x0000000000004705:  E8 FA 03             call  0x4b02
0x0000000000004708:  E8 B1 FF             call  0x46bc
0x000000000000470b:  B0 01                mov   al, 1
0x000000000000470d:  E8 70 FF             call  0x4680
0x0000000000004710:  C6 46 10 12          mov   byte ptr [bp + 0x10], 0x12
0x0000000000004714:  C3                   ret   
0x0000000000004715:  F6 06 89 04 40       test  byte ptr [0x489], 0x40
0x000000000000471a:  74 F8                je    0x4714
0x000000000000471c:  8B F2                mov   si, dx
0x000000000000471e:  E8 11 04             call  0x4b32
0x0000000000004721:  B0 00                mov   al, 0
0x0000000000004723:  E8 5A FF             call  0x4680
0x0000000000004726:  C6 46 10 12          mov   byte ptr [bp + 0x10], 0x12
0x000000000000472a:  C3                   ret   
0x000000000000472b:  3C 01                cmp   al, 1
0x000000000000472d:  77 17                ja    0x4746
0x000000000000472f:  B1 05                mov   cl, 5
0x0000000000004731:  D2 E0                shl   al, cl
0x0000000000004733:  8A D8                mov   bl, al
0x0000000000004735:  BA C4 03             mov   dx, 0x3c4
0x0000000000004738:  B0 01                mov   al, 1
0x000000000000473a:  E8 59 04             call  0x4b96
0x000000000000473d:  80 E4 DF             and   ah, 0xdf
0x0000000000004740:  0A E3                or    ah, bl
0x0000000000004742:  B0 01                mov   al, 1
0x0000000000004744:  EF                   out   dx, ax
0x0000000000004745:  C3                   ret   
0x0000000000004746:  C6 46 10 00          mov   byte ptr [bp + 0x10], 0
0x000000000000474a:  C3                   ret   
0x000000000000474b:  1E                   push  ds
0x000000000000474c:  55                   push  bp
0x000000000000474d:  52                   push  dx
0x000000000000474e:  51                   push  cx
0x000000000000474f:  53                   push  bx
0x0000000000004750:  50                   push  ax
0x0000000000004751:  2E 8E 1E 47 23       mov   ds, word ptr cs:[0x2347]
0x0000000000004756:  B0 01                mov   al, 1
0x0000000000004758:  38 06 00 05          cmp   byte ptr [0x500], al
0x000000000000475c:  74 68                je    0x47c6
0x000000000000475e:  A2 00 05             mov   byte ptr [0x500], al
0x0000000000004761:  33 D2                xor   dx, dx
0x0000000000004763:  B4 02                mov   ah, 2
0x0000000000004765:  CD 17                int   0x17
0x0000000000004767:  B1 FF                mov   cl, 0xff
0x0000000000004769:  F6 C4 80             test  ah, 0x80
0x000000000000476c:  74 54                je    0x47c2
0x000000000000476e:  F6 C4 20             test  ah, 0x20
0x0000000000004771:  75 4F                jne   0x47c2
0x0000000000004773:  FB                   sti   
0x0000000000004774:  B4 0F                mov   ah, 0xf
0x0000000000004776:  CD 10                int   0x10
0x0000000000004778:  8A CC                mov   cl, ah
0x000000000000477a:  8A 2E 84 04          mov   ch, byte ptr [0x484]
0x000000000000477e:  FE C5                inc   ch
0x0000000000004780:  B4 03                mov   ah, 3
0x0000000000004782:  51                   push  cx
0x0000000000004783:  CD 10                int   0x10
0x0000000000004785:  59                   pop   cx
0x0000000000004786:  52                   push  dx
0x0000000000004787:  8B EC                mov   bp, sp
0x0000000000004789:  B6 FF                mov   dh, 0xff
0x000000000000478b:  EB 19                jmp   0x47a6
0x000000000000478d:  B8 00 02             mov   ax, 0x200
0x0000000000004790:  CD 10                int   0x10
0x0000000000004792:  B8 00 08             mov   ax, 0x800
0x0000000000004795:  CD 10                int   0x10
0x0000000000004797:  0A C0                or    al, al
0x0000000000004799:  75 02                jne   0x479d
0x000000000000479b:  B0 20                mov   al, 0x20
0x000000000000479d:  E8 2D 00             call  0x47cd
0x00000000000047a0:  FE C2                inc   dl
0x00000000000047a2:  3A D1                cmp   dl, cl
0x00000000000047a4:  75 E7                jne   0x478d
0x00000000000047a6:  B0 0A                mov   al, 0xa
0x00000000000047a8:  E8 22 00             call  0x47cd
0x00000000000047ab:  B0 0D                mov   al, 0xd
0x00000000000047ad:  E8 1D 00             call  0x47cd
0x00000000000047b0:  32 D2                xor   dl, dl
0x00000000000047b2:  FE C6                inc   dh
0x00000000000047b4:  3A F5                cmp   dh, ch
0x00000000000047b6:  75 D5                jne   0x478d
0x00000000000047b8:  B1 00                mov   cl, 0
0x00000000000047ba:  8B E5                mov   sp, bp
0x00000000000047bc:  5A                   pop   dx
0x00000000000047bd:  B8 00 02             mov   ax, 0x200
0x00000000000047c0:  CD 10                int   0x10
0x00000000000047c2:  88 0E 00 05          mov   byte ptr [0x500], cl
0x00000000000047c6:  58                   pop   ax
0x00000000000047c7:  5B                   pop   bx
0x00000000000047c8:  59                   pop   cx
0x00000000000047c9:  5A                   pop   dx
0x00000000000047ca:  5D                   pop   bp
0x00000000000047cb:  1F                   pop   ds
0x00000000000047cc:  CF                   iret  
0x00000000000047cd:  52                   push  dx
0x00000000000047ce:  32 E4                xor   ah, ah
0x00000000000047d0:  33 D2                xor   dx, dx
0x00000000000047d2:  CD 17                int   0x17
0x00000000000047d4:  F6 C4 25             test  ah, 0x25
0x00000000000047d7:  5A                   pop   dx
0x00000000000047d8:  74 04                je    0x47de
0x00000000000047da:  B1 FF                mov   cl, 0xff
0x00000000000047dc:  EB DC                jmp   0x47ba
0x00000000000047de:  C3                   ret   
0x00000000000047df:  E3 73                jcxz  0x4854
0x00000000000047e1:  3C 03                cmp   al, 3
0x00000000000047e3:  77 6F                ja    0x4854
0x00000000000047e5:  8A E7                mov   ah, bh
0x00000000000047e7:  86 3E 62 04          xchg  byte ptr [0x462], bh
0x00000000000047eb:  53                   push  bx
0x00000000000047ec:  A8 01                test  al, 1
0x00000000000047ee:  75 0B                jne   0x47fb
0x00000000000047f0:  8A DC                mov   bl, ah
0x00000000000047f2:  32 FF                xor   bh, bh
0x00000000000047f4:  D1 E3                shl   bx, 1
0x00000000000047f6:  8B 97 50 04          mov   dx, word ptr [bx + 0x450]
0x00000000000047fa:  52                   push  dx
0x00000000000047fb:  8B 76 04             mov   si, word ptr [bp + 4]
0x00000000000047fe:  8B 4E 0C             mov   cx, word ptr [bp + 0xc]
0x0000000000004801:  8B 56 0A             mov   dx, word ptr [bp + 0xa]
0x0000000000004804:  51                   push  cx
0x0000000000004805:  8A 7E 0F             mov   bh, byte ptr [bp + 0xf]
0x0000000000004808:  8B CA                mov   cx, dx
0x000000000000480a:  E8 52 E9             call  0x315f
0x000000000000480d:  8B D1                mov   dx, cx
0x000000000000480f:  8E 46 02             mov   es, word ptr [bp + 2]
0x0000000000004812:  26 AC                lodsb al, byte ptr es:[si]
0x0000000000004814:  3C 0D                cmp   al, 0xd
0x0000000000004816:  76 3D                jbe   0x4855
0x0000000000004818:  8B 5E 0E             mov   bx, word ptr [bp + 0xe]
0x000000000000481b:  F6 46 10 02          test  byte ptr [bp + 0x10], 2
0x000000000000481f:  74 04                je    0x4825
0x0000000000004821:  26 8A 1C             mov   bl, byte ptr es:[si]
0x0000000000004824:  46                   inc   si
0x0000000000004825:  56                   push  si
0x0000000000004826:  52                   push  dx
0x0000000000004827:  55                   push  bp
0x0000000000004828:  B9 01 00             mov   cx, 1
0x000000000000482b:  E8 32 F1             call  0x3960
0x000000000000482e:  2E 8E 1E 49 23       mov   ds, word ptr cs:[0x2349]
0x0000000000004833:  5D                   pop   bp
0x0000000000004834:  5A                   pop   dx
0x0000000000004835:  FE C2                inc   dl
0x0000000000004837:  3A 16 4A 04          cmp   dl, byte ptr [0x44a]
0x000000000000483b:  72 3B                jb    0x4878
0x000000000000483d:  FE C6                inc   dh
0x000000000000483f:  32 D2                xor   dl, dl
0x0000000000004841:  3A 36 84 04          cmp   dh, byte ptr [0x484]
0x0000000000004845:  76 31                jbe   0x4878
0x0000000000004847:  52                   push  dx
0x0000000000004848:  B0 0A                mov   al, 0xa
0x000000000000484a:  9C                   pushf 
0x000000000000484b:  0E                   push  cs
0x000000000000484c:  E8 F7 F6             call  0x3f46
0x000000000000484f:  5A                   pop   dx
0x0000000000004850:  FE CE                dec   dh
0x0000000000004852:  EB 24                jmp   0x4878
0x0000000000004854:  C3                   ret   
0x0000000000004855:  3C 07                cmp   al, 7
0x0000000000004857:  74 0E                je    0x4867
0x0000000000004859:  3C 08                cmp   al, 8
0x000000000000485b:  74 0A                je    0x4867
0x000000000000485d:  3C 0A                cmp   al, 0xa
0x000000000000485f:  74 06                je    0x4867
0x0000000000004861:  3C 0D                cmp   al, 0xd
0x0000000000004863:  74 02                je    0x4867
0x0000000000004865:  EB B1                jmp   0x4818
0x0000000000004867:  56                   push  si
0x0000000000004868:  9C                   pushf 
0x0000000000004869:  0E                   push  cs

0x000000000000486a:  E8 D9 F6             call        0x3f46
0x000000000000486d:  8A 5E 0F             mov         bl, byte ptr [bp + 0xf]
0x0000000000004870:  32 FF                xor         bh, bh
0x0000000000004872:  D1 E3                shl         bx, 1
0x0000000000004874:  8B 97 50 04          mov         dx, word ptr [bx + 0x450]
0x0000000000004878:  5E                   pop         si
0x0000000000004879:  59                   pop         cx
0x000000000000487a:  E2 88                loop        0x4804
0x000000000000487c:  F6 46 10 01          test        byte ptr [bp + 0x10], 1
0x0000000000004880:  75 01                jne         0x4883
0x0000000000004882:  5A                   pop         dx
0x0000000000004883:  8A 7E 0F             mov         bh, byte ptr [bp + 0xf]
0x0000000000004886:  E8 D6 E8             call        0x315f
0x0000000000004889:  5B                   pop         bx
0x000000000000488a:  86 3E 62 04          xchg        byte ptr [0x462], bh
0x000000000000488e:  8A 1E 62 04          mov         bl, byte ptr [0x462]
0x0000000000004892:  32 FF                xor         bh, bh
0x0000000000004894:  D1 E3                shl         bx, 1
0x0000000000004896:  8B 97 50 04          mov         dx, word ptr [bx + 0x450]
0x000000000000489a:  8A FB                mov         bh, bl
0x000000000000489c:  D0 EF                shr         bh, 1
0x000000000000489e:  E8 BE E8             call        0x315f
0x00000000000048a1:  C3                   ret         
0x00000000000048a2:  0A C0                or          al, al
0x00000000000048a4:  75 0C                jne         0x48b2
0x00000000000048a6:  E8 50 00             call        0x48f9
0x00000000000048a9:  89 4E 0E             mov         word ptr [bp + 0xe], cx
0x00000000000048ac:  C7 46 10 1A 00       mov         word ptr [bp + 0x10], 0x1a
0x00000000000048b1:  C3                   ret         
0x00000000000048b2:  FE C8                dec         al
0x00000000000048b4:  75 42                jne         0x48f8
0x00000000000048b6:  B2 FF                mov         dl, 0xff
0x00000000000048b8:  BB 10 00             mov         bx, 0x10
0x00000000000048bb:  E8 37 E7             call        0x2ff5
0x00000000000048be:  74 2F                je          0x48ef
0x00000000000048c0:  26 C4 5F 02          les         bx, ptr es:[bx + 2]
0x00000000000048c4:  8C C0                mov         ax, es
0x00000000000048c6:  0B C3                or          ax, bx
0x00000000000048c8:  74 25                je          0x48ef
0x00000000000048ca:  26 8A 0F             mov         cl, byte ptr es:[bx]
0x00000000000048cd:  32 ED                xor         ch, ch
0x00000000000048cf:  E3 1E                jcxz        0x48ef
0x00000000000048d1:  8B FB                mov         di, bx
0x00000000000048d3:  83 C7 04             add         di, 4
0x00000000000048d6:  8B 46 0E             mov         ax, word ptr [bp + 0xe]
0x00000000000048d9:  F2 AF                repne scasw ax, word ptr es:[di]
0x00000000000048db:  74 0E                je          0x48eb
0x00000000000048dd:  26 8A 0F             mov         cl, byte ptr es:[bx]
0x00000000000048e0:  8B FB                mov         di, bx
0x00000000000048e2:  83 C7 04             add         di, 4
0x00000000000048e5:  86 C4                xchg        ah, al
0x00000000000048e7:  F2 AF                repne scasw ax, word ptr es:[di]
0x00000000000048e9:  75 04                jne         0x48ef
0x00000000000048eb:  B2 0F                mov         dl, 0xf
0x00000000000048ed:  2A D1                sub         dl, cl
0x00000000000048ef:  88 16 8A 04          mov         byte ptr [0x48a], dl
0x00000000000048f3:  C7 46 10 1A 00       mov         word ptr [bp + 0x10], 0x1a
0x00000000000048f8:  C3                   ret         
0x00000000000048f9:  E8 1E 00             call        0x491a
0x00000000000048fc:  74 1B                je          0x4919
0x00000000000048fe:  0A C9                or          cl, cl
0x0000000000004900:  74 15                je          0x4917
0x0000000000004902:  A0 10 04             mov         al, byte ptr [0x410]
0x0000000000004905:  24 30                and         al, 0x30
0x0000000000004907:  3C 30                cmp         al, 0x30
0x0000000000004909:  74 07                je          0x4912
0x000000000000490b:  F6 C1 01             test        cl, 1
0x000000000000490e:  75 07                jne         0x4917
0x0000000000004910:  EB 07                jmp         0x4919
0x0000000000004912:  F6 C1 01             test        cl, 1
0x0000000000004915:  75 02                jne         0x4919
0x0000000000004917:  86 CD                xchg        ch, cl
0x0000000000004919:  C3                   ret         
0x000000000000491a:  06                   push        es
0x000000000000491b:  B9 FF FF             mov         cx, 0xffff
0x000000000000491e:  BB 10 00             mov         bx, 0x10
0x0000000000004921:  E8 D1 E6             call        0x2ff5
0x0000000000004924:  74 1E                je          0x4944
0x0000000000004926:  26 C4 5F 02          les         bx, ptr es:[bx + 2]
0x000000000000492a:  8C C0                mov         ax, es
0x000000000000492c:  0B C3                or          ax, bx
0x000000000000492e:  74 14                je          0x4944
0x0000000000004930:  A0 8A 04             mov         al, byte ptr [0x48a]
0x0000000000004933:  26 3A 07             cmp         al, byte ptr es:[bx]
0x0000000000004936:  73 0C                jae         0x4944
0x0000000000004938:  32 E4                xor         ah, ah
0x000000000000493a:  D1 E0                shl         ax, 1
0x000000000000493c:  05 04 00             add         ax, 4
0x000000000000493f:  8B F0                mov         si, ax
0x0000000000004941:  26 8B 08             mov         cx, word ptr es:[bx + si]
0x0000000000004944:  83 F9 FF             cmp         cx, -1
0x0000000000004947:  07                   pop         es
0x0000000000004948:  C3                   ret         
0x0000000000004949:  10 00                adc         byte ptr [bx + si], al
0x000000000000494b:  10 00                adc         byte ptr [bx + si], al
0x000000000000494d:  10 00                adc         byte ptr [bx + si], al
0x000000000000494f:  10 00                adc         byte ptr [bx + si], al
0x0000000000004951:  04 00                add         al, 0
0x0000000000004953:  04 00                add         al, 0
0x0000000000004955:  02 00                add         al, byte ptr [bx + si]
0x0000000000004957:  00 00                add         byte ptr [bx + si], al
0x0000000000004959:  00 00                add         byte ptr [bx + si], al
0x000000000000495b:  00 00                add         byte ptr [bx + si], al
0x000000000000495d:  00 00                add         byte ptr [bx + si], al
0x000000000000495f:  00 00                add         byte ptr [bx + si], al
0x0000000000004961:  00 00                add         byte ptr [bx + si], al
0x0000000000004963:  10 00                adc         byte ptr [bx + si], al
0x0000000000004965:  10 00                adc         byte ptr [bx + si], al
0x0000000000004967:  00 00                add         byte ptr [bx + si], al
0x0000000000004969:  10 00                adc         byte ptr [bx + si], al
0x000000000000496b:  02 00                add         al, byte ptr [bx + si]
0x000000000000496d:  10 00                adc         byte ptr [bx + si], al
0x000000000000496f:  00 01                add         byte ptr [bx + di], al
0x0000000000004971:  08 08                or          byte ptr [bx + si], cl
0x0000000000004973:  08 08                or          byte ptr [bx + si], cl
0x0000000000004975:  01 01                add         word ptr [bx + di], ax
0x0000000000004977:  01 08                add         word ptr [bx + si], cx
0x0000000000004979:  00 00                add         byte ptr [bx + si], al
0x000000000000497b:  00 00                add         byte ptr [bx + si], al
0x000000000000497d:  00 08                add         byte ptr [bx + si], cl
0x000000000000497f:  04 02                add         al, 2
0x0000000000004981:  02 01                add         al, byte ptr [bx + di]
0x0000000000004983:  01 01                add         word ptr [bx + di], ax
0x0000000000004985:  0B DB                or          bx, bx
0x0000000000004987:  74 05                je          0x498e
0x0000000000004989:  C6 46 10 00          mov         byte ptr [bp + 0x10], 0
0x000000000000498d:  C3                   ret         
0x000000000000498e:  C6 46 10 1B          mov         byte ptr [bp + 0x10], 0x1b
0x0000000000004992:  B8 0E 53             mov         ax, 0x530e
0x0000000000004995:  AB                   stosw       word ptr es:[di], ax
0x0000000000004996:  8C C8                mov         ax, cs
0x0000000000004998:  AB                   stosw       word ptr es:[di], ax
0x0000000000004999:  B9 0F 00             mov         cx, 0xf
0x000000000000499c:  BE 49 04             mov         si, 0x449
0x000000000000499f:  F3 A5                rep movsw   word ptr es:[di], word ptr [si]
0x00000000000049a1:  A0 84 04             mov         al, byte ptr [0x484]
0x00000000000049a4:  FE C0                inc         al
0x00000000000049a6:  AA                   stosb       byte ptr es:[di], al
0x00000000000049a7:  A1 85 04             mov         ax, word ptr [0x485]
0x00000000000049aa:  AB                   stosw       word ptr es:[di], ax
0x00000000000049ab:  E8 4B FF             call        0x48f9
0x00000000000049ae:  8B C1                mov         ax, cx
0x00000000000049b0:  AB                   stosw       word ptr es:[di], ax
0x00000000000049b1:  A0 49 04             mov         al, byte ptr [0x449]
0x00000000000049b4:  32 E4                xor         ah, ah
0x00000000000049b6:  D1 E0                shl         ax, 1
0x00000000000049b8:  8B D8                mov         bx, ax
0x00000000000049ba:  2E 8B 87 49 49       mov         ax, word ptr cs:[bx + 0x4949]
0x00000000000049bf:  AB                   stosw       word ptr es:[di], ax
0x00000000000049c0:  D1 EB                shr         bx, 1
0x00000000000049c2:  2E 8A 87 71 49       mov         al, byte ptr cs:[bx + 0x4971]
0x00000000000049c7:  AA                   stosb       byte ptr es:[di], al
0x00000000000049c8:  B3 03                mov         bl, 3
0x00000000000049ca:  A0 49 04             mov         al, byte ptr [0x449]
0x00000000000049cd:  3C 11                cmp         al, 0x11
0x00000000000049cf:  74 49                je          0x4a1a
0x00000000000049d1:  3C 12                cmp         al, 0x12
0x00000000000049d3:  74 45                je          0x4a1a
0x00000000000049d5:  B3 00                mov         bl, 0
0x00000000000049d7:  3C 13                cmp         al, 0x13
0x00000000000049d9:  74 3F                je          0x4a1a
0x00000000000049db:  3C 04                cmp         al, 4
0x00000000000049dd:  72 12                jb          0x49f1
0x00000000000049df:  3C 06                cmp         al, 6
0x00000000000049e1:  76 37                jbe         0x4a1a
0x00000000000049e3:  3C 09                cmp         al, 9
0x00000000000049e5:  72 0A                jb          0x49f1
0x00000000000049e7:  3C 0E                cmp         al, 0xe
0x00000000000049e9:  76 2F                jbe         0x4a1a
0x00000000000049eb:  B3 01                mov         bl, 1
0x00000000000049ed:  3C 10                cmp         al, 0x10
0x00000000000049ef:  76 29                jbe         0x4a1a
0x00000000000049f1:  B3 02                mov         bl, 2
0x00000000000049f3:  F6 06 89 04 10       test        byte ptr [0x489], 0x10
0x00000000000049f8:  75 20                jne         0x4a1a
0x00000000000049fa:  B3 01                mov         bl, 1
0x00000000000049fc:  F6 06 87 04 02       test        byte ptr [0x487], 2
0x0000000000004a01:  75 17                jne         0x4a1a
0x0000000000004a03:  8A 26 88 04          mov         ah, byte ptr [0x488]
0x0000000000004a07:  80 E4 0F             and         ah, 0xf
0x0000000000004a0a:  80 FC 03             cmp         ah, 3
0x0000000000004a0d:  74 0B                je          0x4a1a
0x0000000000004a0f:  80 FC 09             cmp         ah, 9
0x0000000000004a12:  74 06                je          0x4a1a
0x0000000000004a14:  3C 07                cmp         al, 7
0x0000000000004a16:  74 02                je          0x4a1a
0x0000000000004a18:  B3 00                mov         bl, 0
0x0000000000004a1a:  8A C3                mov         al, bl
0x0000000000004a1c:  AA                   stosb       byte ptr es:[di], al
0x0000000000004a1d:  BA C4 03             mov         dx, 0x3c4
0x0000000000004a20:  B0 03                mov         al, 3
0x0000000000004a22:  E8 71 01             call        0x4b96
0x0000000000004a25:  8A C4                mov         al, ah
0x0000000000004a27:  24 03                and         al, 3
0x0000000000004a29:  F6 C4 10             test        ah, 0x10
0x0000000000004a2c:  74 02                je          0x4a30
0x0000000000004a2e:  0C 04                or          al, 4
0x0000000000004a30:  AA                   stosb       byte ptr es:[di], al
0x0000000000004a31:  8A C4                mov         al, ah
0x0000000000004a33:  24 0C                and         al, 0xc
0x0000000000004a35:  C0 E8 02             shr         al, 2
0x0000000000004a38:  F6 C4 20             test        ah, 0x20
0x0000000000004a3b:  74 02                je          0x4a3f
0x0000000000004a3d:  0C 04                or          al, 4
0x0000000000004a3f:  AA                   stosb       byte ptr es:[di], al
0x0000000000004a40:  B3 10                mov         bl, 0x10
0x0000000000004a42:  E8 6E F7             call        0x41b3
0x0000000000004a45:  8A C7                mov         al, bh
0x0000000000004a47:  24 08                and         al, 8
0x0000000000004a49:  C0 E0 02             shl         al, 2
0x0000000000004a4c:  B1 04                mov         cl, 4
0x0000000000004a4e:  8A 26 89 04          mov         ah, byte ptr [0x489]
0x0000000000004a52:  80 E4 0F             and         ah, 0xf
0x0000000000004a55:  0A E0                or          ah, al
0x0000000000004a57:  A0 87 04             mov         al, byte ptr [0x487]
0x0000000000004a5a:  24 01                and         al, 1
0x0000000000004a5c:  D2 E0                shl         al, cl
0x0000000000004a5e:  34 10                xor         al, 0x10
0x0000000000004a60:  0A C4                or          al, ah
0x0000000000004a62:  AA                   stosb       byte ptr es:[di], al
0x0000000000004a63:  B0 04                mov         al, 4
0x0000000000004a65:  E8 63 C2             call        0xccb
0x0000000000004a68:  75 14                jne         0x4a7e
0x0000000000004a6a:  B0 08                mov         al, 8
0x0000000000004a6c:  BA C4 03             mov         dx, 0x3c4
0x0000000000004a6f:  E8 DF C0             call        0xb51
0x0000000000004a72:  80 E4 40             and         ah, 0x40
0x0000000000004a75:  80 F4 40             xor         ah, 0x40
0x0000000000004a78:  B1 04                mov         cl, 4
0x0000000000004a7a:  D2 EC                shr         ah, cl
0x0000000000004a7c:  8A C4                mov         al, ah
0x0000000000004a7e:  0C 11                or          al, 0x11
0x0000000000004a80:  AA                   stosb       byte ptr es:[di], al
0x0000000000004a81:  33 C0                xor         ax, ax
0x0000000000004a83:  AB                   stosw       word ptr es:[di], ax
0x0000000000004a84:  A0 87 04             mov         al, byte ptr [0x487]
0x0000000000004a87:  B1 05                mov         cl, 5
0x0000000000004a89:  D2 E8                shr         al, cl
0x0000000000004a8b:  24 03                and         al, 3
0x0000000000004a8d:  AA                   stosb       byte ptr es:[di], al
0x0000000000004a8e:  32 ED                xor         ch, ch
0x0000000000004a90:  06                   push        es
0x0000000000004a91:  C4 1E A8 04          les         bx, ptr [0x4a8]
0x0000000000004a95:  26 8B 47 04          mov         ax, word ptr es:[bx + 4]
0x0000000000004a99:  26 0B 47 06          or          ax, word ptr es:[bx + 6]
0x0000000000004a9d:  3D 01 00             cmp         ax, 1
0x0000000000004aa0:  D0 DD                rcr         ch, 1
0x0000000000004aa2:  26 8B 47 08          mov         ax, word ptr es:[bx + 8]
0x0000000000004aa6:  26 0B 47 0A          or          ax, word ptr es:[bx + 0xa]
0x0000000000004aaa:  3D 01 00             cmp         ax, 1
0x0000000000004aad:  D0 DD                rcr         ch, 1
0x0000000000004aaf:  26 8B 47 0C          mov         ax, word ptr es:[bx + 0xc]
0x0000000000004ab3:  26 0B 47 0E          or          ax, word ptr es:[bx + 0xe]
0x0000000000004ab7:  3D 01 00             cmp         ax, 1
0x0000000000004aba:  D0 DD                rcr         ch, 1
0x0000000000004abc:  26 C4 5F 10          les         bx, ptr es:[bx + 0x10]
0x0000000000004ac0:  B1 04                mov         cl, 4
0x0000000000004ac2:  D2 ED                shr         ch, cl
0x0000000000004ac4:  8C C0                mov         ax, es
0x0000000000004ac6:  0B C3                or          ax, bx
0x0000000000004ac8:  74 2D                je          0x4af7
0x0000000000004aca:  D2 E5                shl         ch, cl
0x0000000000004acc:  B1 02                mov         cl, 2
0x0000000000004ace:  26 8B 47 0A          mov         ax, word ptr es:[bx + 0xa]
0x0000000000004ad2:  26 0B 47 0C          or          ax, word ptr es:[bx + 0xc]
0x0000000000004ad6:  3D 01 00             cmp         ax, 1
0x0000000000004ad9:  D0 DD                rcr         ch, 1
0x0000000000004adb:  8C C8                mov         ax, cs
0x0000000000004add:  26 39 47 04          cmp         word ptr es:[bx + 4], ax
0x0000000000004ae1:  F8                   clc         
0x0000000000004ae2:  74 01                je          0x4ae5
0x0000000000004ae4:  F5                   cmc         
0x0000000000004ae5:  D0 DD                rcr         ch, 1
0x0000000000004ae7:  D2 ED                shr         ch, cl
0x0000000000004ae9:  26 8B 47 06          mov         ax, word ptr es:[bx + 6]
0x0000000000004aed:  26 0B 47 08          or          ax, word ptr es:[bx + 8]
0x0000000000004af1:  3D 01 00             cmp         ax, 1
0x0000000000004af4:  80 D5 00             adc         ch, 0
0x0000000000004af7:  07                   pop         es
0x0000000000004af8:  AA                   stosb       byte ptr es:[di], al
0x0000000000004af9:  B9 0D 00             mov         cx, 0xd
0x0000000000004afc:  32 C0                xor         al, al
0x0000000000004afe:  F3 AA                rep stosb   byte ptr es:[di], al
0x0000000000004b00:  C3                   ret         
0x0000000000004b01:  00 A0 10 04          add         byte ptr [bx + si + 0x410], ah
0x0000000000004b05:  24 30                and         al, 0x30
0x0000000000004b07:  AA                   stosb       byte ptr es:[di], al
0x0000000000004b08:  BE 49 04             mov         si, 0x449
0x0000000000004b0b:  B9 0F 00             mov         cx, 0xf
0x0000000000004b0e:  F3 A5                rep movsw   word ptr es:[di], word ptr [si]
0x0000000000004b10:  BE 84 04             mov         si, 0x484
0x0000000000004b13:  B9 07 00             mov         cx, 7
0x0000000000004b16:  F3 A4                rep movsb   byte ptr es:[di], byte ptr [si]
0x0000000000004b18:  BE A8 04             mov         si, 0x4a8
0x0000000000004b1b:  A5                   movsw       word ptr es:[di], word ptr [si]
0x0000000000004b1c:  A5                   movsw       word ptr es:[di], word ptr [si]
0x0000000000004b1d:  BE 14 00             mov         si, 0x14
0x0000000000004b20:  A5                   movsw       word ptr es:[di], word ptr [si]
0x0000000000004b21:  A5                   movsw       word ptr es:[di], word ptr [si]
0x0000000000004b22:  BE 74 00             mov         si, 0x74
0x0000000000004b25:  A5                   movsw       word ptr es:[di], word ptr [si]
0x0000000000004b26:  A5                   movsw       word ptr es:[di], word ptr [si]
0x0000000000004b27:  BE 7C 00             mov         si, 0x7c
0x0000000000004b2a:  A5                   movsw       word ptr es:[di], word ptr [si]
0x0000000000004b2b:  A5                   movsw       word ptr es:[di], word ptr [si]
0x0000000000004b2c:  BE 0C 01             mov         si, 0x10c
0x0000000000004b2f:  A5                   movsw       word ptr es:[di], word ptr [si]
0x0000000000004b30:  A5                   movsw       word ptr es:[di], word ptr [si]
0x0000000000004b31:  C3                   ret         
0x0000000000004b32:  80 26 10 04 CF       and         byte ptr [0x410], 0xcf
0x0000000000004b37:  26 AC                lodsb       al, byte ptr es:[si]
0x0000000000004b39:  08 06 10 04          or          byte ptr [0x410], al
0x0000000000004b3d:  06                   push        es
0x0000000000004b3e:  1E                   push        ds
0x0000000000004b3f:  8C D8                mov         ax, ds
0x0000000000004b41:  8C C7                mov         di, es
0x0000000000004b43:  97                   xchg        ax, di
0x0000000000004b44:  8E D8                mov         ds, ax
0x0000000000004b46:  8E C7                mov         es, di
0x0000000000004b48:  BF 49 04             mov         di, 0x449
0x0000000000004b4b:  B9 0F 00             mov         cx, 0xf
0x0000000000004b4e:  F3 A5                rep movsw   word ptr es:[di], word ptr [si]
0x0000000000004b50:  BF 84 04             mov         di, 0x484
0x0000000000004b53:  B9 07 00             mov         cx, 7
0x0000000000004b56:  F3 A4                rep movsb   byte ptr es:[di], byte ptr [si]
0x0000000000004b58:  1F                   pop         ds
0x0000000000004b59:  07                   pop         es
0x0000000000004b5a:  26 AD                lodsw       ax, word ptr es:[si]
0x0000000000004b5c:  A3 A8 04             mov         word ptr [0x4a8], ax
0x0000000000004b5f:  26 AD                lodsw       ax, word ptr es:[si]
0x0000000000004b61:  A3 AA 04             mov         word ptr [0x4aa], ax
0x0000000000004b64:  BF 14 00             mov         di, 0x14
0x0000000000004b67:  26 AD                lodsw       ax, word ptr es:[si]
0x0000000000004b69:  89 05                mov         word ptr [di], ax
0x0000000000004b6b:  26 AD                lodsw       ax, word ptr es:[si]
0x0000000000004b6d:  89 45 02             mov         word ptr [di + 2], ax
0x0000000000004b70:  BF 74 00             mov         di, 0x74
0x0000000000004b73:  26 AD                lodsw       ax, word ptr es:[si]
0x0000000000004b75:  89 05                mov         word ptr [di], ax
0x0000000000004b77:  26 AD                lodsw       ax, word ptr es:[si]
0x0000000000004b79:  89 45 02             mov         word ptr [di + 2], ax
0x0000000000004b7c:  BF 7C 00             mov         di, 0x7c
0x0000000000004b7f:  26 AD                lodsw       ax, word ptr es:[si]
0x0000000000004b81:  89 05                mov         word ptr [di], ax
0x0000000000004b83:  26 AD                lodsw       ax, word ptr es:[si]
0x0000000000004b85:  89 45 02             mov         word ptr [di + 2], ax
0x0000000000004b88:  BF 0C 01             mov         di, 0x10c
0x0000000000004b8b:  26 AD                lodsw       ax, word ptr es:[si]
0x0000000000004b8d:  89 05                mov         word ptr [di], ax
0x0000000000004b8f:  26 AD                lodsw       ax, word ptr es:[si]
0x0000000000004b91:  89 45 02             mov         word ptr [di + 2], ax
0x0000000000004b94:  C3                   ret         
0x0000000000004b95:  00 EE                add         dh, ch
0x0000000000004b97:  42                   inc         dx
0x0000000000004b98:  FE C0                inc         al
0x0000000000004b9a:  8A E0                mov         ah, al
0x0000000000004b9c:  EC                   in          al, dx
0x0000000000004b9d:  4A                   dec         dx
0x0000000000004b9e:  86 C4                xchg        ah, al
0x0000000000004ba0:  C3                   ret         
0x0000000000004ba1:  8A D8                mov         bl, al
0x0000000000004ba3:  E4 61                in          al, 0x61
0x0000000000004ba5:  EB 00                jmp         0x4ba7
0x0000000000004ba7:  8A F8                mov         bh, al
0x0000000000004ba9:  24 FC                and         al, 0xfc
0x0000000000004bab:  0A C3                or          al, bl
0x0000000000004bad:  0C 01                or          al, 1
0x0000000000004baf:  E6 61                out         0x61, al
0x0000000000004bb1:  EB 00                jmp         0x4bb3
0x0000000000004bb3:  B0 B6                mov         al, 0xb6
0x0000000000004bb5:  E6 43                out         0x43, al
0x0000000000004bb7:  EB 00                jmp         0x4bb9
0x0000000000004bb9:  B0 50                mov         al, 0x50
0x0000000000004bbb:  E6 42                out         0x42, al
0x0000000000004bbd:  EB 00                jmp         0x4bbf
0x0000000000004bbf:  B0 05                mov         al, 5
0x0000000000004bc1:  E6 42                out         0x42, al
0x0000000000004bc3:  BA FF FF             mov         dx, 0xffff
0x0000000000004bc6:  B0 80                mov         al, 0x80
0x0000000000004bc8:  E6 43                out         0x43, al
0x0000000000004bca:  EB 00                jmp         0x4bcc
0x0000000000004bcc:  E4 42                in          al, 0x42
0x0000000000004bce:  EB 00                jmp         0x4bd0
0x0000000000004bd0:  8A E0                mov         ah, al
0x0000000000004bd2:  E4 42                in          al, 0x42
0x0000000000004bd4:  86 C4                xchg        ah, al
0x0000000000004bd6:  3B C2                cmp         ax, dx
0x0000000000004bd8:  8B D0                mov         dx, ax
0x0000000000004bda:  72 EA                jb          0x4bc6
0x0000000000004bdc:  E2 E8                loop        0x4bc6
0x0000000000004bde:  E4 61                in          al, 0x61
0x0000000000004be0:  EB 00                jmp         0x4be2
0x0000000000004be2:  22 C7                and         al, bh
0x0000000000004be4:  E6 61                out         0x61, al
0x0000000000004be6:  C3                   ret         
0x0000000000004be7:  50                   push        ax
0x0000000000004be8:  53                   push        bx
0x0000000000004be9:  51                   push        cx
0x0000000000004bea:  52                   push        dx
0x0000000000004beb:  50                   push        ax
0x0000000000004bec:  B9 CC 06             mov         cx, 0x6cc
0x0000000000004bef:  B0 03                mov         al, 3
0x0000000000004bf1:  E8 AD FF             call        0x4ba1
0x0000000000004bf4:  58                   pop         ax
0x0000000000004bf5:  50                   push        ax
0x0000000000004bf6:  B9 2C 01             mov         cx, 0x12c
0x0000000000004bf9:  B0 00                mov         al, 0
0x0000000000004bfb:  E8 A3 FF             call        0x4ba1
0x0000000000004bfe:  B9 44 02             mov         cx, 0x244
0x0000000000004c01:  B0 02                mov         al, 2
0x0000000000004c03:  E8 9B FF             call        0x4ba1
0x0000000000004c06:  58                   pop         ax
0x0000000000004c07:  FE C8                dec         al
0x0000000000004c09:  75 EA                jne         0x4bf5
0x0000000000004c0b:  5A                   pop         dx
0x0000000000004c0c:  59                   pop         cx
0x0000000000004c0d:  5B                   pop         bx
0x0000000000004c0e:  58                   pop         ax
0x0000000000004c0f:  C3                   ret         
0x0000000000004c10:  50                   push        ax
0x0000000000004c11:  53                   push        bx
0x0000000000004c12:  51                   push        cx
0x0000000000004c13:  52                   push        dx
0x0000000000004c14:  57                   push        di
0x0000000000004c15:  56                   push        si
0x0000000000004c16:  1E                   push        ds
0x0000000000004c17:  06                   push        es
0x0000000000004c18:  E8 2B 01             call        0x4d46
0x0000000000004c1b:  E8 AD C0             call        0xccb
0x0000000000004c1e:  75 34                jne         0x4c54
0x0000000000004c20:  52                   push        dx
0x0000000000004c21:  53                   push        bx
0x0000000000004c22:  BA C4 03             mov         dx, 0x3c4
0x0000000000004c25:  B0 1F                mov         al, 0x1f
0x0000000000004c27:  E8 27 BF             call        0xb51
0x0000000000004c2a:  50                   push        ax
0x0000000000004c2b:  B0 0F                mov         al, 0xf
0x0000000000004c2d:  E8 21 BF             call        0xb51
0x0000000000004c30:  8B D8                mov         bx, ax
0x0000000000004c32:  A0 49 04             mov         al, byte ptr [0x449]
0x0000000000004c35:  3C 14                cmp         al, 0x14
0x0000000000004c37:  74 08                je          0x4c41
0x0000000000004c39:  3C 54                cmp         al, 0x54
0x0000000000004c3b:  74 04                je          0x4c41
0x0000000000004c3d:  3C 55                cmp         al, 0x55
0x0000000000004c3f:  75 06                jne         0x4c47
0x0000000000004c41:  B0 0F                mov         al, 0xf
0x0000000000004c43:  80 CC 40             or          ah, 0x40
0x0000000000004c46:  EF                   out         dx, ax
0x0000000000004c47:  58                   pop         ax
0x0000000000004c48:  EF                   out         dx, ax
0x0000000000004c49:  51                   push        cx
0x0000000000004c4a:  B9 00 08             mov         cx, 0x800
0x0000000000004c4d:  E2 FE                loop        0x4c4d
0x0000000000004c4f:  59                   pop         cx
0x0000000000004c50:  58                   pop         ax
0x0000000000004c51:  5A                   pop         dx
0x0000000000004c52:  93                   xchg        ax, bx
0x0000000000004c53:  50                   push        ax
0x0000000000004c54:  52                   push        dx
0x0000000000004c55:  BA C4 03             mov         dx, 0x3c4
0x0000000000004c58:  B8 02 04             mov         ax, 0x402
0x0000000000004c5b:  EF                   out         dx, ax
0x0000000000004c5c:  B8 04 07             mov         ax, 0x704
0x0000000000004c5f:  EF                   out         dx, ax
0x0000000000004c60:  BA CE 03             mov         dx, 0x3ce
0x0000000000004c63:  B8 04 02             mov         ax, 0x204
0x0000000000004c66:  EF                   out         dx, ax
0x0000000000004c67:  B8 05 00             mov         ax, 5
0x0000000000004c6a:  EF                   out         dx, ax
0x0000000000004c6b:  B8 06 04             mov         ax, 0x406
0x0000000000004c6e:  EF                   out         dx, ax
0x0000000000004c6f:  5A                   pop         dx
0x0000000000004c70:  8C C0                mov         ax, es
0x0000000000004c72:  8E D8                mov         ds, ax
0x0000000000004c74:  B8 00 A0             mov         ax, 0xa000
0x0000000000004c77:  8E C0                mov         es, ax
0x0000000000004c79:  53                   push        bx
0x0000000000004c7a:  80 E3 07             and         bl, 7
0x0000000000004c7d:  C0 CB 02             ror         bl, 2
0x0000000000004c80:  D0 DB                rcr         bl, 1
0x0000000000004c82:  73 03                jae         0x4c87
0x0000000000004c84:  80 C3 10             add         bl, 0x10
0x0000000000004c87:  D0 E3                shl         bl, 1
0x0000000000004c89:  8A E3                mov         ah, bl
0x0000000000004c8b:  B0 00                mov         al, 0
0x0000000000004c8d:  8B F8                mov         di, ax
0x0000000000004c8f:  0B D2                or          dx, dx
0x0000000000004c91:  74 07                je          0x4c9a
0x0000000000004c93:  B8 20 00             mov         ax, 0x20
0x0000000000004c96:  F7 E2                mul         dx
0x0000000000004c98:  03 F8                add         di, ax
0x0000000000004c9a:  BA 20 00             mov         dx, 0x20
0x0000000000004c9d:  2A D7                sub         dl, bh
0x0000000000004c9f:  E3 0C                jcxz        0x4cad
0x0000000000004ca1:  51                   push        cx
0x0000000000004ca2:  8A CF                mov         cl, bh
0x0000000000004ca4:  B5 00                mov         ch, 0
0x0000000000004ca6:  F3 A4                rep movsb   byte ptr es:[di], byte ptr [si]
0x0000000000004ca8:  03 FA                add         di, dx
0x0000000000004caa:  59                   pop         cx
0x0000000000004cab:  E2 F4                loop        0x4ca1
0x0000000000004cad:  5B                   pop         bx
0x0000000000004cae:  BA C4 03             mov         dx, 0x3c4
0x0000000000004cb1:  E8 17 C0             call        0xccb
0x0000000000004cb4:  75 0C                jne         0x4cc2
0x0000000000004cb6:  59                   pop         cx
0x0000000000004cb7:  B0 1F                mov         al, 0x1f
0x0000000000004cb9:  E8 95 BE             call        0xb51
0x0000000000004cbc:  50                   push        ax
0x0000000000004cbd:  8B C1                mov         ax, cx
0x0000000000004cbf:  EF                   out         dx, ax
0x0000000000004cc0:  58                   pop         ax
0x0000000000004cc1:  EF                   out         dx, ax
0x0000000000004cc2:  07                   pop         es
0x0000000000004cc3:  1F                   pop         ds
0x0000000000004cc4:  E8 2E 00             call        0x4cf5
0x0000000000004cc7:  BA C4 03             mov         dx, 0x3c4
0x0000000000004cca:  B8 02 03             mov         ax, 0x302
0x0000000000004ccd:  EF                   out         dx, ax
0x0000000000004cce:  B8 04 03             mov         ax, 0x304
0x0000000000004cd1:  EF                   out         dx, ax
0x0000000000004cd2:  BA CE 03             mov         dx, 0x3ce
0x0000000000004cd5:  B8 04 00             mov         ax, 4
0x0000000000004cd8:  EF                   out         dx, ax
0x0000000000004cd9:  B8 05 10             mov         ax, 0x1005
0x0000000000004cdc:  EF                   out         dx, ax
0x0000000000004cdd:  B8 06 0A             mov         ax, 0xa06
0x0000000000004ce0:  81 3E 63 04 B4 03    cmp         word ptr [0x463], 0x3b4
0x0000000000004ce6:  74 02                je          0x4cea
0x0000000000004ce8:  B4 0E                mov         ah, 0xe
0x0000000000004cea:  EF                   out         dx, ax
0x0000000000004ceb:  E8 45 00             call        0x4d33
0x0000000000004cee:  5E                   pop         si
0x0000000000004cef:  5F                   pop         di
0x0000000000004cf0:  5A                   pop         dx
0x0000000000004cf1:  59                   pop         cx
0x0000000000004cf2:  5B                   pop         bx
0x0000000000004cf3:  58                   pop         ax
0x0000000000004cf4:  C3                   ret         
0x0000000000004cf5:  50                   push        ax
0x0000000000004cf6:  51                   push        cx
0x0000000000004cf7:  57                   push        di
0x0000000000004cf8:  56                   push        si
0x0000000000004cf9:  06                   push        es
0x0000000000004cfa:  B9 00 A0             mov         cx, 0xa000
0x0000000000004cfd:  8E C1                mov         es, cx
0x0000000000004cff:  F6 C3 C0             test        bl, 0xc0
0x0000000000004d02:  74 29                je          0x4d2d
0x0000000000004d04:  B9 07 00             mov         cx, 7
0x0000000000004d07:  BE 87 6E             mov         si, 0x6e87
0x0000000000004d0a:  F6 C3 80             test        bl, 0x80
0x0000000000004d0d:  75 05                jne         0x4d14
0x0000000000004d0f:  BE 87 7E             mov         si, 0x7e87
0x0000000000004d12:  B1 08                mov         cl, 8
0x0000000000004d14:  2E 8A 24             mov         ah, byte ptr cs:[si]
0x0000000000004d17:  46                   inc         si
0x0000000000004d18:  0A E4                or          ah, ah
0x0000000000004d1a:  74 11                je          0x4d2d
0x0000000000004d1c:  32 C0                xor         al, al
0x0000000000004d1e:  C1 E8 03             shr         ax, 3
0x0000000000004d21:  8B F8                mov         di, ax
0x0000000000004d23:  51                   push        cx
0x0000000000004d24:  9C                   pushf       
0x0000000000004d25:  FA                   cli         
0x0000000000004d26:  F3 2E A5             rep movsw   word ptr es:[di], word ptr cs:[si]
0x0000000000004d29:  9D                   popf        
0x0000000000004d2a:  59                   pop         cx
0x0000000000004d2b:  EB E7                jmp         0x4d14
0x0000000000004d2d:  07                   pop         es
0x0000000000004d2e:  5E                   pop         si
0x0000000000004d2f:  5F                   pop         di
0x0000000000004d30:  59                   pop         cx
0x0000000000004d31:  58                   pop         ax
0x0000000000004d32:  C3                   ret         
0x0000000000004d33:  52                   push        dx
0x0000000000004d34:  E8 97 BE             call        0xbce
0x0000000000004d37:  80 C2 06             add         dl, 6
0x0000000000004d3a:  52                   push        dx
0x0000000000004d3b:  EC                   in          al, dx
0x0000000000004d3c:  BA C0 03             mov         dx, 0x3c0
0x0000000000004d3f:  B0 20                mov         al, 0x20
0x0000000000004d41:  EE                   out         dx, al
0x0000000000004d42:  5A                   pop         dx
0x0000000000004d43:  EC                   in          al, dx
0x0000000000004d44:  5A                   pop         dx
0x0000000000004d45:  C3                   ret         
0x0000000000004d46:  52                   push        dx
0x0000000000004d47:  E8 84 BE             call        0xbce
0x0000000000004d4a:  83 C2 06             add         dx, 6
0x0000000000004d4d:  EC                   in          al, dx
0x0000000000004d4e:  32 C0                xor         al, al
0x0000000000004d50:  BA C0 03             mov         dx, 0x3c0
0x0000000000004d53:  EE                   out         dx, al
0x0000000000004d54:  5A                   pop         dx
0x0000000000004d55:  C3                   ret         
0x0000000000004d56:  9C                   pushf       
0x0000000000004d57:  FA                   cli         
0x0000000000004d58:  BA C7 03             mov         dx, 0x3c7
0x0000000000004d5b:  8A C3                mov         al, bl
0x0000000000004d5d:  EE                   out         dx, al
0x0000000000004d5e:  EB 00                jmp         0x4d60
0x0000000000004d60:  83 C2 02             add         dx, 2
0x0000000000004d63:  EC                   in          al, dx
0x0000000000004d64:  EB 00                jmp         0x4d66
0x0000000000004d66:  8A E0                mov         ah, al
0x0000000000004d68:  EC                   in          al, dx
0x0000000000004d69:  EB 00                jmp         0x4d6b
0x0000000000004d6b:  8A E8                mov         ch, al
0x0000000000004d6d:  EC                   in          al, dx
0x0000000000004d6e:  8A C8                mov         cl, al
0x0000000000004d70:  43                   inc         bx
0x0000000000004d71:  9D                   popf        
0x0000000000004d72:  C3                   ret         
0x0000000000004d73:  9C                   pushf       
0x0000000000004d74:  FA                   cli         
0x0000000000004d75:  E8 03 00             call        0x4d7b
0x0000000000004d78:  43                   inc         bx
0x0000000000004d79:  9D                   popf        
0x0000000000004d7a:  C3                   ret         
0x0000000000004d7b:  BA C8 03             mov         dx, 0x3c8
0x0000000000004d7e:  8A C3                mov         al, bl
0x0000000000004d80:  EE                   out         dx, al
0x0000000000004d81:  E4 80                in          al, 0x80
0x0000000000004d83:  42                   inc         dx
0x0000000000004d84:  8A C4                mov         al, ah
0x0000000000004d86:  EE                   out         dx, al
0x0000000000004d87:  E4 80                in          al, 0x80
0x0000000000004d89:  8A C5                mov         al, ch
0x0000000000004d8b:  EE                   out         dx, al
0x0000000000004d8c:  E4 80                in          al, 0x80
0x0000000000004d8e:  8A C1                mov         al, cl
0x0000000000004d90:  EE                   out         dx, al
0x0000000000004d91:  C3                   ret         
0x0000000000004d92:  52                   push        dx
0x0000000000004d93:  BA C4 03             mov         dx, 0x3c4
0x0000000000004d96:  EC                   in          al, dx
0x0000000000004d97:  50                   push        ax
0x0000000000004d98:  B0 01                mov         al, 1
0x0000000000004d9a:  E8 B4 BD             call        0xb51
0x0000000000004d9d:  80 CC 20             or          ah, 0x20
0x0000000000004da0:  EF                   out         dx, ax
0x0000000000004da1:  58                   pop         ax
0x0000000000004da2:  EE                   out         dx, al
0x0000000000004da3:  5A                   pop         dx
0x0000000000004da4:  C3                   ret         
0x0000000000004da5:  52                   push        dx
0x0000000000004da6:  BA C4 03             mov         dx, 0x3c4
0x0000000000004da9:  EC                   in          al, dx
0x0000000000004daa:  50                   push        ax
0x0000000000004dab:  B0 01                mov         al, 1
0x0000000000004dad:  E8 A1 BD             call        0xb51
0x0000000000004db0:  80 E4 DF             and         ah, 0xdf
0x0000000000004db3:  9C                   pushf       
0x0000000000004db4:  FA                   cli         
0x0000000000004db5:  EF                   out         dx, ax
0x0000000000004db6:  9D                   popf        
0x0000000000004db7:  58                   pop         ax
0x0000000000004db8:  EE                   out         dx, al
0x0000000000004db9:  5A                   pop         dx
0x0000000000004dba:  C3                   ret         
0x0000000000004dbb:  E8 D4 FF             call        0x4d92
0x0000000000004dbe:  BE 00 01             mov         si, 0x100
0x0000000000004dc1:  33 DB                xor         bx, bx
0x0000000000004dc3:  32 E4                xor         ah, ah
0x0000000000004dc5:  33 C9                xor         cx, cx
0x0000000000004dc7:  E8 A9 FF             call        0x4d73
0x0000000000004dca:  4E                   dec         si
0x0000000000004dcb:  75 FA                jne         0x4dc7
0x0000000000004dcd:  E8 D5 FF             call        0x4da5
0x0000000000004dd0:  C3                   ret         
0x0000000000004dd1:  50                   push        ax
0x0000000000004dd2:  53                   push        bx
0x0000000000004dd3:  1E                   push        ds
0x0000000000004dd4:  06                   push        es
0x0000000000004dd5:  56                   push        si
0x0000000000004dd6:  57                   push        di
0x0000000000004dd7:  51                   push        cx
0x0000000000004dd8:  52                   push        dx
0x0000000000004dd9:  9C                   pushf       
0x0000000000004dda:  8C D8                mov         ax, ds
0x0000000000004ddc:  8E C0                mov         es, ax
0x0000000000004dde:  6A 00                push        0
0x0000000000004de0:  1F                   pop         ds
0x0000000000004de1:  8B FE                mov         di, si
0x0000000000004de3:  E8 60 FF             call        0x4d46
0x0000000000004de6:  83 C6 05             add         si, 5
0x0000000000004de9:  B9 04 00             mov         cx, 4
0x0000000000004dec:  B0 01                mov         al, 1
0x0000000000004dee:  BA C4 03             mov         dx, 0x3c4
0x0000000000004df1:  E8 E2 00             call        0x4ed6
0x0000000000004df4:  B8 00 03             mov         ax, 0x300
0x0000000000004df7:  EF                   out         dx, ax
0x0000000000004df8:  26 8A 04             mov         al, byte ptr es:[si]
0x0000000000004dfb:  46                   inc         si
0x0000000000004dfc:  BA C2 03             mov         dx, 0x3c2
0x0000000000004dff:  EE                   out         dx, al
0x0000000000004e00:  E8 CB BD             call        0xbce
0x0000000000004e03:  89 16 63 04          mov         word ptr [0x463], dx
0x0000000000004e07:  B0 11                mov         al, 0x11
0x0000000000004e09:  E8 45 BD             call        0xb51
0x0000000000004e0c:  80 E4 7F             and         ah, 0x7f
0x0000000000004e0f:  EF                   out         dx, ax
0x0000000000004e10:  B9 19 00             mov         cx, 0x19
0x0000000000004e13:  B0 00                mov         al, 0
0x0000000000004e15:  E8 BE 00             call        0x4ed6
0x0000000000004e18:  83 C2 06             add         dx, 6
0x0000000000004e1b:  EC                   in          al, dx
0x0000000000004e1c:  8B FE                mov         di, si
0x0000000000004e1e:  B9 10 00             mov         cx, 0x10
0x0000000000004e21:  BA C0 03             mov         dx, 0x3c0
0x0000000000004e24:  F6 06 89 04 08       test        byte ptr [0x489], 8
0x0000000000004e29:  75 1F                jne         0x4e4a
0x0000000000004e2b:  32 E4                xor         ah, ah
0x0000000000004e2d:  9D                   popf        
0x0000000000004e2e:  9C                   pushf       
0x0000000000004e2f:  72 0F                jb          0x4e40
0x0000000000004e31:  26 8A 04             mov         al, byte ptr es:[si]
0x0000000000004e34:  C1 E0 04             shl         ax, 4
0x0000000000004e37:  8B FE                mov         di, si
0x0000000000004e39:  BE B8 57             mov         si, 0x57b8
0x0000000000004e3c:  03 F0                add         si, ax
0x0000000000004e3e:  32 E4                xor         ah, ah
0x0000000000004e40:  8A C4                mov         al, ah
0x0000000000004e42:  EE                   out         dx, al
0x0000000000004e43:  FE C4                inc         ah
0x0000000000004e45:  26 AC                lodsb       al, byte ptr es:[si]
0x0000000000004e47:  EE                   out         dx, al
0x0000000000004e48:  E2 F6                loop        0x4e40
0x0000000000004e4a:  9D                   popf        
0x0000000000004e4b:  9C                   pushf       
0x0000000000004e4c:  72 1A                jb          0x4e68
0x0000000000004e4e:  8B F7                mov         si, di
0x0000000000004e50:  46                   inc         si
0x0000000000004e51:  8B FE                mov         di, si
0x0000000000004e53:  26 8A 04             mov         al, byte ptr es:[si]
0x0000000000004e56:  32 E4                xor         ah, ah
0x0000000000004e58:  C0 E0 02             shl         al, 2
0x0000000000004e5b:  BE 48 58             mov         si, 0x5848
0x0000000000004e5e:  03 F0                add         si, ax
0x0000000000004e60:  B9 05 00             mov         cx, 5
0x0000000000004e63:  B4 10                mov         ah, 0x10
0x0000000000004e65:  EB 08                jmp         0x4e6f
0x0000000000004e67:  90                   nop         
0x0000000000004e68:  02 E1                add         ah, cl
0x0000000000004e6a:  03 F1                add         si, cx
0x0000000000004e6c:  B9 05 00             mov         cx, 5
0x0000000000004e6f:  80 FC 11             cmp         ah, 0x11
0x0000000000004e72:  75 09                jne         0x4e7d
0x0000000000004e74:  46                   inc         si
0x0000000000004e75:  F6 06 89 04 08       test        byte ptr [0x489], 8
0x0000000000004e7a:  75 10                jne         0x4e8c
0x0000000000004e7c:  4E                   dec         si
0x0000000000004e7d:  8A C4                mov         al, ah
0x0000000000004e7f:  EE                   out         dx, al
0x0000000000004e80:  EB 00                jmp         0x4e82
0x0000000000004e82:  32 C0                xor         al, al
0x0000000000004e84:  80 FC 14             cmp         ah, 0x14
0x0000000000004e87:  74 02                je          0x4e8b
0x0000000000004e89:  26 AC                lodsb       al, byte ptr es:[si]
0x0000000000004e8b:  EE                   out         dx, al
0x0000000000004e8c:  FE C4                inc         ah
0x0000000000004e8e:  E2 DF                loop        0x4e6f
0x0000000000004e90:  9D                   popf        
0x0000000000004e91:  73 0E                jae         0x4ea1
0x0000000000004e93:  32 C0                xor         al, al
0x0000000000004e95:  B9 09 00             mov         cx, 9
0x0000000000004e98:  BA CE 03             mov         dx, 0x3ce
0x0000000000004e9b:  E8 38 00             call        0x4ed6
0x0000000000004e9e:  EB 2D                jmp         0x4ecd
0x0000000000004ea0:  90                   nop         
0x0000000000004ea1:  8B F7                mov         si, di
0x0000000000004ea3:  46                   inc         si
0x0000000000004ea4:  B9 05 00             mov         cx, 5
0x0000000000004ea7:  32 C0                xor         al, al
0x0000000000004ea9:  B4 00                mov         ah, 0
0x0000000000004eab:  BA CE 03             mov         dx, 0x3ce
0x0000000000004eae:  EF                   out         dx, ax
0x0000000000004eaf:  FE C0                inc         al
0x0000000000004eb1:  E2 FB                loop        0x4eae
0x0000000000004eb3:  26 8A 04             mov         al, byte ptr es:[si]
0x0000000000004eb6:  32 E4                xor         ah, ah
0x0000000000004eb8:  B1 03                mov         cl, 3
0x0000000000004eba:  F6 E1                mul         cl
0x0000000000004ebc:  BE 6C 58             mov         si, 0x586c
0x0000000000004ebf:  03 F0                add         si, ax
0x0000000000004ec1:  B0 05                mov         al, 5
0x0000000000004ec3:  B9 03 00             mov         cx, 3
0x0000000000004ec6:  E8 0D 00             call        0x4ed6
0x0000000000004ec9:  B8 08 FF             mov         ax, 0xff08
0x0000000000004ecc:  EF                   out         dx, ax
0x0000000000004ecd:  5A                   pop         dx
0x0000000000004ece:  59                   pop         cx
0x0000000000004ecf:  5F                   pop         di
0x0000000000004ed0:  5E                   pop         si
0x0000000000004ed1:  07                   pop         es
0x0000000000004ed2:  1F                   pop         ds
0x0000000000004ed3:  5B                   pop         bx
0x0000000000004ed4:  58                   pop         ax
0x0000000000004ed5:  C3                   ret         
0x0000000000004ed6:  26 8A 24             mov         ah, byte ptr es:[si]
0x0000000000004ed9:  46                   inc         si
0x0000000000004eda:  EF                   out         dx, ax
0x0000000000004edb:  FE C0                inc         al
0x0000000000004edd:  E2 F7                loop        0x4ed6
0x0000000000004edf:  C3                   ret         
0x0000000000004ee0:  F6 06 89 04 08       test        byte ptr [0x489], 8
0x0000000000004ee5:  74 01                je          0x4ee8
0x0000000000004ee7:  C3                   ret         
0x0000000000004ee8:  BA C6 03             mov         dx, 0x3c6
0x0000000000004eeb:  EC                   in          al, dx
0x0000000000004eec:  FE C0                inc         al
0x0000000000004eee:  74 08                je          0x4ef8
0x0000000000004ef0:  55                   push        bp
0x0000000000004ef1:  BD D0 4F             mov         bp, 0x4fd0
0x0000000000004ef4:  E8 A2 E1             call        0x3099
0x0000000000004ef7:  5D                   pop         bp
0x0000000000004ef8:  33 DB                xor         bx, bx
0x0000000000004efa:  B9 08 08             mov         cx, 0x808
0x0000000000004efd:  BE 1A 51             mov         si, 0x511a
0x0000000000004f00:  A0 49 04             mov         al, byte ptr [0x449]
0x0000000000004f03:  3C 07                cmp         al, 7
0x0000000000004f05:  74 16                je          0x4f1d
0x0000000000004f07:  3C 0F                cmp         al, 0xf
0x0000000000004f09:  74 12                je          0x4f1d
0x0000000000004f0b:  3C 13                cmp         al, 0x13
0x0000000000004f0d:  74 77                je          0x4f86
0x0000000000004f0f:  72 0E                jb          0x4f1f
0x0000000000004f11:  F6 C4 02             test        ah, 2
0x0000000000004f14:  74 07                je          0x4f1d
0x0000000000004f16:  F6 C4 04             test        ah, 4
0x0000000000004f19:  74 53                je          0x4f6e
0x0000000000004f1b:  EB 69                jmp         0x4f86
0x0000000000004f1d:  EB 63                jmp         0x4f82
0x0000000000004f1f:  3C 04                cmp         al, 4
0x0000000000004f21:  72 0E                jb          0x4f31
0x0000000000004f23:  3C 06                cmp         al, 6
0x0000000000004f25:  76 22                jbe         0x4f49
0x0000000000004f27:  3C 08                cmp         al, 8
0x0000000000004f29:  74 43                je          0x4f6e
0x0000000000004f2b:  3C 0E                cmp         al, 0xe
0x0000000000004f2d:  76 1A                jbe         0x4f49
0x0000000000004f2f:  EB 3D                jmp         0x4f6e
0x0000000000004f31:  F6 06 89 04 10       test        byte ptr [0x489], 0x10
0x0000000000004f36:  75 36                jne         0x4f6e
0x0000000000004f38:  8A 26 88 04          mov         ah, byte ptr [0x488]
0x0000000000004f3c:  80 E4 0F             and         ah, 0xf
0x0000000000004f3f:  80 FC 03             cmp         ah, 3
0x0000000000004f42:  74 2A                je          0x4f6e
0x0000000000004f44:  80 FC 09             cmp         ah, 9
0x0000000000004f47:  74 25                je          0x4f6e
0x0000000000004f49:  B9 20 00             mov         cx, 0x20
0x0000000000004f4c:  BE 9A 50             mov         si, 0x509a
0x0000000000004f4f:  F6 06 89 04 06       test        byte ptr [0x489], 6
0x0000000000004f54:  75 09                jne         0x4f5f
0x0000000000004f56:  56                   push        si
0x0000000000004f57:  51                   push        cx
0x0000000000004f58:  E8 E3 00             call        0x503e
0x0000000000004f5b:  59                   pop         cx
0x0000000000004f5c:  5E                   pop         si
0x0000000000004f5d:  EB 1F                jmp         0x4f7e
0x0000000000004f5f:  B9 01 20             mov         cx, 0x2001
0x0000000000004f62:  BE BA 50             mov         si, 0x50ba
0x0000000000004f65:  56                   push        si
0x0000000000004f66:  51                   push        cx
0x0000000000004f67:  E8 B3 00             call        0x501d
0x0000000000004f6a:  59                   pop         cx
0x0000000000004f6b:  5E                   pop         si
0x0000000000004f6c:  EB 14                jmp         0x4f82
0x0000000000004f6e:  B9 01 40             mov         cx, 0x4001
0x0000000000004f71:  BE DA 50             mov         si, 0x50da
0x0000000000004f74:  F6 06 89 04 06       test        byte ptr [0x489], 6
0x0000000000004f79:  75 07                jne         0x4f82
0x0000000000004f7b:  E9 04 01             jmp         0x5082
0x0000000000004f7e:  E8 BD 00             call        0x503e
0x0000000000004f81:  C3                   ret         
0x0000000000004f82:  E8 98 00             call        0x501d
0x0000000000004f85:  C3                   ret         
0x0000000000004f86:  B9 08 00             mov         cx, 8
0x0000000000004f89:  BE 9A 50             mov         si, 0x509a
0x0000000000004f8c:  F6 06 89 04 06       test        byte ptr [0x489], 6
0x0000000000004f91:  75 0D                jne         0x4fa0
0x0000000000004f93:  51                   push        cx
0x0000000000004f94:  E8 A7 00             call        0x503e
0x0000000000004f97:  59                   pop         cx
0x0000000000004f98:  BE AA 50             mov         si, 0x50aa
0x0000000000004f9b:  E8 A0 00             call        0x503e
0x0000000000004f9e:  EB 11                jmp         0x4fb1
0x0000000000004fa0:  B9 01 08             mov         cx, 0x801
0x0000000000004fa3:  BE BA 50             mov         si, 0x50ba
0x0000000000004fa6:  51                   push        cx
0x0000000000004fa7:  E8 73 00             call        0x501d
0x0000000000004faa:  59                   pop         cx
0x0000000000004fab:  BE CA 50             mov         si, 0x50ca
0x0000000000004fae:  E8 6C 00             call        0x501d
0x0000000000004fb1:  B9 01 10             mov         cx, 0x1001
0x0000000000004fb4:  BE 22 51             mov         si, 0x5122
0x0000000000004fb7:  E8 63 00             call        0x501d
0x0000000000004fba:  B9 09 00             mov         cx, 9
0x0000000000004fbd:  BE 32 51             mov         si, 0x5132
0x0000000000004fc0:  2E 8A 14             mov         dl, byte ptr cs:[si]
0x0000000000004fc3:  2E 8A 7C 01          mov         bh, byte ptr cs:[si + 1]
0x0000000000004fc7:  E8 0A 00             call        0x4fd4
0x0000000000004fca:  83 C6 02             add         si, 2
0x0000000000004fcd:  E2 F1                loop        0x4fc0
0x0000000000004fcf:  C3                   ret         
0x0000000000004fd0:  B0 FF                mov         al, 0xff
0x0000000000004fd2:  EE                   out         dx, al
0x0000000000004fd3:  C3                   ret         
0x0000000000004fd4:  55                   push        bp
0x0000000000004fd5:  BD DD 4F             mov         bp, 0x4fdd
0x0000000000004fd8:  E8 BE E0             call        0x3099
0x0000000000004fdb:  5D                   pop         bp
0x0000000000004fdc:  C3                   ret         
0x0000000000004fdd:  56                   push        si
0x0000000000004fde:  51                   push        cx
0x0000000000004fdf:  BE 44 51             mov         si, 0x5144
0x0000000000004fe2:  B9 18 00             mov         cx, 0x18
0x0000000000004fe5:  51                   push        cx
0x0000000000004fe6:  2E 8A 04             mov         al, byte ptr cs:[si]
0x0000000000004fe9:  F6 E7                mul         bh
0x0000000000004feb:  05 7F 00             add         ax, 0x7f
0x0000000000004fee:  02 E2                add         ah, dl
0x0000000000004ff0:  8A F4                mov         dh, ah
0x0000000000004ff2:  2E 8A 44 10          mov         al, byte ptr cs:[si + 0x10]
0x0000000000004ff6:  F6 E7                mul         bh
0x0000000000004ff8:  05 7F 00             add         ax, 0x7f
0x0000000000004ffb:  02 E2                add         ah, dl
0x0000000000004ffd:  8A EC                mov         ch, ah
0x0000000000004fff:  2E 8A 44 08          mov         al, byte ptr cs:[si + 8]
0x0000000000005003:  F6 E7                mul         bh
0x0000000000005005:  05 7F 00             add         ax, 0x7f
0x0000000000005008:  02 E2                add         ah, dl
0x000000000000500a:  8A CC                mov         cl, ah
0x000000000000500c:  8A E6                mov         ah, dh
0x000000000000500e:  52                   push        dx
0x000000000000500f:  E8 16 F2             call        0x4228
0x0000000000005012:  E8 5E FD             call        0x4d73
0x0000000000005015:  5A                   pop         dx
0x0000000000005016:  46                   inc         si
0x0000000000005017:  59                   pop         cx
0x0000000000005018:  E2 CB                loop        0x4fe5
0x000000000000501a:  59                   pop         cx
0x000000000000501b:  5E                   pop         si
0x000000000000501c:  C3                   ret         
0x000000000000501d:  55                   push        bp
0x000000000000501e:  BD 26 50             mov         bp, 0x5026
0x0000000000005021:  E8 75 E0             call        0x3099
0x0000000000005024:  5D                   pop         bp
0x0000000000005025:  C3                   ret         
0x0000000000005026:  51                   push        cx
0x0000000000005027:  51                   push        cx
0x0000000000005028:  2E 8A 2C             mov         ch, byte ptr cs:[si]
0x000000000000502b:  8A CD                mov         cl, ch
0x000000000000502d:  8A E5                mov         ah, ch
0x000000000000502f:  E8 41 FD             call        0x4d73
0x0000000000005032:  59                   pop         cx
0x0000000000005033:  FE C9                dec         cl
0x0000000000005035:  75 F0                jne         0x5027
0x0000000000005037:  46                   inc         si
0x0000000000005038:  59                   pop         cx
0x0000000000005039:  FE CD                dec         ch
0x000000000000503b:  75 E9                jne         0x5026
0x000000000000503d:  C3                   ret         
0x000000000000503e:  55                   push        bp
0x000000000000503f:  BD 47 50             mov         bp, 0x5047
0x0000000000005042:  E8 54 E0             call        0x3099
0x0000000000005045:  5D                   pop         bp
0x0000000000005046:  C3                   ret         
0x0000000000005047:  2E 8A 04             mov         al, byte ptr cs:[si]
0x000000000000504a:  E8 04 00             call        0x5051
0x000000000000504d:  46                   inc         si
0x000000000000504e:  E2 F7                loop        0x5047
0x0000000000005050:  C3                   ret         
0x0000000000005051:  51                   push        cx
0x0000000000005052:  32 E4                xor         ah, ah
0x0000000000005054:  A8 04                test        al, 4
0x0000000000005056:  74 02                je          0x505a
0x0000000000005058:  B4 2A                mov         ah, 0x2a
0x000000000000505a:  A8 20                test        al, 0x20
0x000000000000505c:  74 03                je          0x5061
0x000000000000505e:  80 C4 15             add         ah, 0x15
0x0000000000005061:  33 C9                xor         cx, cx
0x0000000000005063:  A8 02                test        al, 2
0x0000000000005065:  74 02                je          0x5069
0x0000000000005067:  B5 2A                mov         ch, 0x2a
0x0000000000005069:  A8 10                test        al, 0x10
0x000000000000506b:  74 03                je          0x5070
0x000000000000506d:  80 C5 15             add         ch, 0x15
0x0000000000005070:  A8 01       test al, 1
0x0000000000005072:  74 02       je   0x5076
0x0000000000005074:  B1 2A       mov  cl, 0x2a
0x0000000000005076:  A8 08       test al, 8
0x0000000000005078:  74 03       je   0x507d
0x000000000000507a:  80 C1 15    add  cl, 0x15
0x000000000000507d:  E8 F3 FC    call 0x4d73
0x0000000000005080:  59          pop  cx
0x0000000000005081:  C3          ret  
0x0000000000005082:  55          push bp
0x0000000000005083:  BD 8B 50    mov  bp, 0x508b
0x0000000000005086:  E8 10 E0    call 0x3099
0x0000000000005089:  5D          pop  bp
0x000000000000508a:  C3          ret  
0x000000000000508b:  B9 40 00    mov  cx, 0x40
0x000000000000508e:  32 C0       xor  al, al
0x0000000000005090:  50          push ax
0x0000000000005091:  E8 BD FF    call 0x5051
0x0000000000005094:  58          pop  ax
0x0000000000005095:  FE C0       inc  al
0x0000000000005097:  E2 F7       loop 0x5090
0x0000000000005099:  C3          ret  

db  0001 0203 0405 1407 0001 0203 0405 1407 3839 3A3B 3C3D 3E3F 3839 3A3B 3C3D 3E3F 0005 111C 080B 1428 0005 111C 080B 1428 0E18 2D32 2024 383F 0E18 2D32 2024 383F 0005 111C 080B 2528 0207 1B20 0F14 282C 0C11 252A 141E 3236 0F13 272C 1B20 3439 060B 1F24 1318 2C30 090D 2126 151A 2E33 1317 2B30 1F24 383D 0E18 2D32 2024 383F 002A 2A3F 002A 2A3F 0005 080B 0E11 1418 1C20 2428 2D32 383F 00FC 1F80 2D48 0070 0E38 1420 0040 0820 0B13 0010 2030 4040 4040 4040 4040 4030 2010 0000 0000 0000 0000 0010 2030 4040 4040 4040 4040 4030 2010 2020 2020 2056 4C42 2020 2020 5043 4920 2020 2049 5341 2020 2020 2020 2020 2863 2920 4469 616D 6F6E 6420 4D75 6C74 696D 6564 6961 2053 7973 7465 6D73 2C20 496E 632E 0D0A 314D 6232 4D62 3531 326B 2044 6973 706C 6179 204D 656D 6F72 7920 496E 7374 616C 6C65 6420 0D0A 0D0A

0x00000000000051d8:  55             push  bp
0x00000000000051d9:  0E             push  cs
0x00000000000051da:  07             pop   es
0x00000000000051db:  B8 00 00       mov   ax, 0
0x00000000000051de:  E8 E9 D5       call  0x27ca
0x00000000000051e1:  50             push  ax
0x00000000000051e2:  BD 6C 51       mov   bp, 0x516c
0x00000000000051e5:  BA 00 00       mov   dx, 0
0x00000000000051e8:  B9 03 00       mov   cx, 3
0x00000000000051eb:  BB 1F 00       mov   bx, 0x1f
0x00000000000051ee:  B8 01 13       mov   ax, 0x1301
0x00000000000051f1:  CD 10          int   0x10
0x00000000000051f3:  BA 02 00       mov   dx, 2
0x00000000000051f6:  BD 38 00       mov   bp, 0x38
0x00000000000051f9:  B9 0C 00       mov   cx, 0xc
0x00000000000051fc:  CD 10          int   0x10
0x00000000000051fe:  81 F9 10 00    cmp   cx, 0x10
0x0000000000005202:  F8             clc   
0x0000000000005203:  74 01          je    0x5206
0x0000000000005205:  F9             stc   
0x0000000000005206:  58             pop   ax
0x0000000000005207:  9C             pushf 
0x0000000000005208:  BE 70 51       mov   si, 0x5170
0x000000000000520b:  86 E0          xchg  al, ah
0x000000000000520d:  C0 E8 04       shr   al, 4
0x0000000000005210:  BB 07 00       mov   bx, 7
0x0000000000005213:  F7 E3          mul   bx
0x0000000000005215:  03 F0          add   si, ax
0x0000000000005217:  8B EE          mov   bp, si
0x0000000000005219:  BA 0E 00       mov   dx, 0xe
0x000000000000521c:  B9 07 00       mov   cx, 7
0x000000000000521f:  BB 1F 00       mov   bx, 0x1f
0x0000000000005222:  B8 01 13       mov   ax, 0x1301
0x0000000000005225:  CD 10          int   0x10
0x0000000000005227:  BD 49 00       mov   bp, 0x49
0x000000000000522a:  BA 15 00       mov   dx, 0x15
0x000000000000522d:  B9 0D 00       mov   cx, 0xd
0x0000000000005230:  CD 10          int   0x10
0x0000000000005232:  BA 0C 00       mov   dx, 0xc
0x0000000000005235:  81 C2 16 00    add   dx, 0x16
0x0000000000005239:  9D             popf  
0x000000000000523a:  73 15          jae   0x5251
0x000000000000523c:  BD 6C 51       mov   bp, 0x516c
0x000000000000523f:  BA 0C 00       mov   dx, 0xc
0x0000000000005242:  81 C2 16 00    add   dx, 0x16
0x0000000000005246:  B9 04 00       mov   cx, 4
0x0000000000005249:  B8 01 13       mov   ax, 0x1301
0x000000000000524c:  CD 10          int   0x10
0x000000000000524e:  83 C2 04       add   dx, 4
0x0000000000005251:  BD 85 51       mov   bp, 0x5185
0x0000000000005254:  B9 2B 00       mov   cx, 0x2b
0x0000000000005257:  CD 10          int   0x10
0x0000000000005259:  E8 DB BF       call  0x1237
0x000000000000525c:  BD B3 51       mov   bp, 0x51b3
0x000000000000525f:  B9 03 00       mov   cx, 3
0x0000000000005262:  3C 20          cmp   al, 0x20
0x0000000000005264:  74 11          je    0x5277
0x0000000000005266:  BD B0 51       mov   bp, 0x51b0
0x0000000000005269:  3C 10          cmp   al, 0x10
0x000000000000526b:  74 0A          je    0x5277
0x000000000000526d:  BD B6 51       mov   bp, 0x51b6
0x0000000000005270:  B9 04 00       mov   cx, 4
0x0000000000005273:  3C 08          cmp   al, 8
0x0000000000005275:  74 00          je    0x5277
0x0000000000005277:  BA 02 01       mov   dx, 0x102
0x000000000000527a:  BB 07 00       mov   bx, 7
0x000000000000527d:  B8 01 13       mov   ax, 0x1301
0x0000000000005280:  CD 10          int   0x10
0x0000000000005282:  BD BA 51       mov   bp, 0x51ba
0x0000000000005285:  03 D1          add   dx, cx
0x0000000000005287:  B9 1E 00       mov   cx, 0x1e
0x000000000000528a:  CD 10          int   0x10
0x000000000000528c:  5D             pop   bp
0x000000000000528d:  C3             ret   
0x000000000000528e:  1E             push  ds
0x000000000000528f:  8C CF          mov   di, cs
0x0000000000005291:  8E DF          mov   ds, di
0x0000000000005293:  81 FF 00 C0    cmp   di, 0xc000
0x0000000000005297:  B9 B4 52       mov   cx, 0x52b4
0x000000000000529a:  74 14          je    0x52b0
0x000000000000529c:  8C C9          mov   cx, cs
0x000000000000529e:  BF B4 52       mov   di, 0x52b4
0x00000000000052a1:  89 4D 02       mov   word ptr [di + 2], cx
0x00000000000052a4:  89 4D 12       mov   word ptr [di + 0x12], cx
0x00000000000052a7:  BF D0 52       mov   di, 0x52d0
0x00000000000052aa:  89 4D 04       mov   word ptr [di + 4], cx
0x00000000000052ad:  B9 B4 52       mov   cx, 0x52b4
0x00000000000052b0:  8B F9          mov   di, cx
0x00000000000052b2:  1F             pop   ds
0x00000000000052b3:  C3             ret   

db 1E53 00C0 0000 0000 0000 0000 0000 0000 D052 00C0 0000 0000 0000 0000 1A00 EA52 00C0 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 1001 0800 0000 0001 0002 0201 0004 0401 0005 0205 0006 0106 0506 0008 0108 0007 0207 0607 FFE0 0F00 0000 0007 0208 FF0E 0000 3F00 2818 0800 0809 0300 0263 2D27 2890 2BA0 BF1F 00C7 0607 0000 0000 9C8E 8F14 1F96 B9A3 FF00 0000 2818 0800 0809 0300 0263 2D27 2890 2BA0 BF1F 00C7 0607 0000 0000 9C8E 8F14 1F96 B9A3 FF00 0000 5018 0800 1001 0300 0263 5F4F 5082 5581 BF1F 00C7 0607 0000 0000 9C8E 8F28 1F96 B9A3 FF00 0000 5018 0800 1001 0300 0263 5F4F 5082 5581 BF1F 00C7 0607 0000 0000 9C8E 8F28 1F96 B9A3 FF00 0000 2818 0800 4009 0300 0263 2D27 2890 2B80 BF1F 00C1 0000 0000 0000 9C8E 8F14 0096 B9A2 FF00 0101 2818 0800 4009 0300 0263 2D27 2890 2B80 BF1F 00C1 0000 0000 0000 9C8E 8F14 0096 B9A2 FF00 0101 5018 0800 4001 0100 0663 5F4F 5082 5480 BF1F 00C1 0000 0000 0000 9C8E 8F28 0096 B9C2 FF01 0802 5018 0E00 1000 0300 03A6 5F4F 5082 5581 BF1F 004D 0B0C 0000 0000 8385 5D28 0D63 BAA3 FF02 0203 2818 0800 2009 0F00 0663 2D27 2890 2B80 BF1F 00C0 0000 0000 0000 9C8E 8F14 0096 B9E3 FF00 0304 5018 0800 4001 0F00 0663 5F4F 5082 5480 BF1F 00C0 0000 0000 0000 9C8E 8F28 0096 B9E3 FF00 0304 5018 0E00 8005 0F00 00A2 604F 561A 50E0 701F 0000 0000 0000 0000 5E0E 5D14 005E 6E8B FF03 0405 5018 0E00 8005 0F00 00A7 5B4F 5317 50BA 6C1F 0000 0000 0000 0000 5E8B 5D14 0F5F 0A8B FF04 0505 5018 0E00 8001 0F00 06A2 5F4F 5082 5480 BF1F 0040 0000 0000 0000 8385 5D28 0F63 BAE3 FF03 0406 5018 0E00 8001 0F00 06A3 5F4F 5082 5480 BF1F 0040 0000 0000 0000 8385 5D28 0F63 BAE3 FF05 0304 2818 0E00 0809 0300 02A3 2D27 2890 2BA0 BF1F 004D 0B0C 0000 0000 8385 5D14 1F63 BAA3 FF06 0000 2818 0E00 0809 0300 02A3 2D27 2890 2BA0 BF1F 004D 0B0C 0000 0000 8385 5D14 1F63 BAA3 FF06 0000 5018 0E00 1001 0300 02A3 5F4F 5082 5581 BF1F 004D 0B0C 0000 0000 8385 5D28 1F63 BAA3 FF06 0000 5018 0E00 1001 0300 02A3 5F4F 5082 5581 BF1F 004D 0B0C 0000 0000 8385 5D28 1F63 BAA3 FF06 0000 2818 1000 0808 0300 0267 2D27 2890 2BA0 BF1F 004F 0D0E 0000 0000 9C8E 8F14 1F96 B9A3 FF06 0600 5018 1000 1000 0300 0267 5F4F 5082 5581 BF1F 004F 0D0E 0000 0000 9C8E 8F28 1F96 B9A3 FF06 0600 5018 1000 1000 0300 0266 5F4F 5082 5581 BF1F 004F 0D0E 0000 0000 9C8E 8F28 0F96 B9A3 FF02 0203 501D 1000 A001 0F00 06E3 5F4F 5082 5480 0B3E 0040 0000 0000 0000 EA8C DF28 00E7 04C3 FF07 0307 501D 1000 A001 0F00 06E3 5F4F 5082 5480 0B3E 0040 0000 0000 0000 EA8C DF28 00E7 04E3 FF06 0304 2818 0800 2001 0F00 0E63 5F4F 5082 5480 BF1F 0041 0000 0000 0000 9C8E 8F28 4096 B9A3 FF08 0708 8418 1000 2001 0300 026B A083 8483 8A9E BF1F 004F 0D0E 0000 0000 9C8E 8F42 1F95 BAA3 FF06 0000 842A 0800 3001 0300 02AB A083 8483 8A9E BF1F 0047 0506 0000 0000 8385 5D42 1F63 BAA3 FF06 0000 8418 0E00 2001 0300 02AB A083 8483 8A9E BF1F 004D 0B0C 0000 0000 8385 5D42 1F63 BAA3 FF06 0000 6424 1000 F001 0F00 062F 7B63 649E 6992 6FF0 0060 0000 0000 0000 588A 5732 0058 6FE3 FF06 0304 802F 1000 C001 0F00 062F 997F 809C 8319 961F 0040 0000 0000 0000 8084 7F40 0080 96E3 FF06 0304 A03F 1000 8001 0F00 06EF BD9F A080 A419 2AB2 0060 0000 0000 0000 0B80 FF50 0000 2AE3 FF06 0304 5018 1000 8001 0F00 0663 604F 5082 5480 BF1F 0040 0000 0000 0000 9CAE 8F28 0097 B8E3 FF08 0304 0001 0203 0405 0607 1011 1213 1415 1617 0017 1717 1717 1717 1717 1717 1717 1717 0008 0808 0808 0808 1018 1818 1818 1818 0008 0000 1818 0000 0008 0000 0018 0000 0001 0000 0407 0000 0001 0000 0407 0000 0001 0203 0405 1407 3839 3A3B 3C3D 3E3F 0001 0203 0405 1407 3839 3A3B 3C3D 3E3F 003F 3F3F 3F3F 3F3F 3F3F 3F3F 3F3F 3F3F 0001 0203 0405 0607 0809 0A0B 0C0D 0E0F 0800 0F00 0100 0300 0E00 0F08 0100 0F00 0B00 0500 0100 0500 0C00 0F08 4100 0F00 0100 0100 100E 0030 0F00 000D 0010 0A00 0005 0F10 070F 0005 0500 0501 4005 0F00 0000 0000 0000 007E 81A5 81BD 9981 7E7E FFDB FFC3 E7FF 7E6C FEFE FE7C 3810 0010 387C FE7C 3810 0038 7C38 FEFE 7C38 7C10 1038 7CFE 7C38 7C00 0018 3C3C 1800 00FF FFE7 C3C3 E7FF FF00 3C66 4242 663C 00FF C399 BDBD 99C3 FF0F 070F 7DCC CCCC 783C 6666 663C 187E 183F 333F 3030 70F0 E07F 637F 6363 67E6 C099 5A3C E7E7
db 3C5A 9980 E0F8 FEF8 E080 0002 0E3E FE3E 0E02 0018 3C7E 1818 7E3C 1866 6666 6666 0066 007F DBDB 7B1B 1B1B 003E 6338 6C6C 38CC 7800 0000 007E 7E7E 0018 3C7E 187E 3C18 FF18 3C7E 1818 1818 0018 1818 187E 3C18 0000 180C FE0C 1800 0000 3060 FE60 3000 0000 00C0 C0C0 FE00 0000 2466 FF66 2400 0000 183C 7EFF FF00 0000 FFFF 7E3C 1800 0000 0000 0000 0000 0030 7878 7830 0030 006C 6C6C 0000 0000 006C 6CFE 6CFE 6C6C 0030 7CC0 780C F830 0000 C6CC 1830 66C6 0038 6C38 76DC CC76 0060 60C0 0000 0000 0018 3060 6060 3018 0060 3018 1818 3060 0000 663C FF3C 6600 0000 3030 FC30 3000 0000 0000 0000 3030 6000 0000 FC00 0000 0000 0000 0000 3030 0006 0C18 3060 C080 007C C6CE DEF6 E67C 0030 7030 3030 30FC 0078 CC0C 3860 CCFC 0078 CC0C 380C CC78 001C 3C6C CCFE 0C1E 00FC C0F8 0C0C CC78 0038 60C0 F8CC CC78 00FC CC0C 1830 3030 0078 CCCC 78CC CC78 0078 CCCC 7C0C 1870 0000 3030 0000 3030 0000 3030 0000 3030 6018 3060 C060 3018 0000 00FC 0000 FC00 0060 3018 0C18 3060 0078 CC0C 1830 0030 007C C6DE DEDE C078 0030 78CC CCFC CCCC 00FC 6666 7C66 66FC 003C 66C0 C0C0 663C 00F8 6C66 6666 6CF8 007E 6060 7860 607E 007E 6060 7860 6060 003C 66C0 C0CE 663E 00CC CCCC FCCC CCCC 0078 3030 3030 3078 001E 0C0C 0CCC CC78 00E6 666C 786C 66E6 0060 6060 6060 607E 00C6 EEFE FED6 C6C6 00C6 E6F6 DECE C6C6 0038 6CC6 C6C6 6C38 00FC 6666 7C60 60F0 0078 CCCC CCDC 781C 00FC 6666 7C6C 66E6 0078 CCE0 701C CC78 00FC 3030 3030 3030 00CC CCCC CCCC CCFC 00CC CCCC CCCC 7830 00C6 C6C6 D6FE EEC6 00C6 C66C 3838 6CC6 00CC CCCC 7830 3078 00FE 060C 1830 60FE 0078 6060 6060 6078 00C0 6030 180C 0602 0078 1818 1818 1878 0010 386C C600 0000 0000 0000 0000 0000 FF30 3018 0000 0000 0000 0078 0C7C CC76 00E0 6060 7C66 66DC 0000 0078 CCC0 CC78 001C 0C0C 7CCC CC76 0000 0078 CCFC C078 0038 6C60 F060 60F0 0000 0076 CCCC 7C0C F8E0 606C 7666 66E6 0030 0070 3030 3078 000C 000C 0C0C CCCC 78E0 6066 6C78 6CE6 0070 3030 3030 3078 0000 00CC FEFE D6C6 0000 00F8 CCCC CCCC 0000 0078 CCCC CC78 0000 00DC 6666 7C60 F000 0076 CCCC 7C0C 1E00 00DC 7666 60F0 0000 007C C078 0CF8 0010 307C 3030 3418 0000 00CC CCCC CC76 0000 00CC CCCC 7830 0000 00C6 D6FE FE6C 0000 00C6 6C38 6CC6 0000 00CC CCCC 7C0C F800 00FC 9830 64FC 001C 3030 E030 301C 0018 1818 0018 1818 00E0 3030 1C30 30E0 0076 DC00 0000 0000 0000 1038 6CC6 C6FE 0078 CCC0 CC78 180C 7800 CC00 CCCC CC7E 001C 0078 CCFC C078 007E C33C 063E 663F 00CC 0078 0C7C CC7E 00E0 0078 0C7C CC7E 0030 3078 0C7C CC7E 0000 0078 C0C0 780C 387E C33C 667E 603C 00CC 0078 CCFC C078 00E0 0078 CCFC C078 00CC 0070 3030 3078 007C C638 1818 183C 00E0 0070 3030 3078 00C6 386C C6FE C6C6 0030 3000 78CC FCCC 001C 00FC 6078 60FC 0000 007F 0C7F CC7F 003E 6CCC FECC CCCE 0078 CC00 78CC CC78 0000 CC00 78CC CC78 0000 E000 78CC CC78 0078 CC00 CCCC CC7E 0000 E000 CCCC CC7E 0000 CC00 CCCC 7C0C F8C3 183C 6666 3C18 00CC 00CC CCCC CC78 0018 187E C0C0 7E18 1838 6C64 F060 E6FC 00CC CC78 FC30 FC30 30F8 CCCC FAC6 CFC6 C70E 1B18 3C18 18D8 701C 0078 0C7C CC7E 0038 0070 3030 3078 0000 1C00 78CC CC78 0000 1C00 CCCC CC7E 0000 F800 F8CC CCCC 00FC 00CC ECFC DCCC 003C 6C6C 3E00 7E00 0038 6C6C 3800 7C00 0030 0030 60C0 CC78 0000 0000 FCC0 C000 0000 0000 FC0C 0C00 00C3 C6CC DE33 66CC 0FC3 C6CC DB37 6FCF 0318 1800 1818 1818 0000 3366 CC66 3300 0000 CC66 3366 CC00 0022 8822 8822 8822 8855 AA55 AA55 AA55 AADB 77DB EEDB 77DB EE18 1818 1818 1818 1818 1818 18F8 1818 1818 18F8 18F8 1818 1836 3636 36F6 3636 3600 0000 00FE 3636 3600 00F8 18F8 1818 1836 36F6 06F6 3636 3636 3636 3636 3636 3600 00FE 06F6 3636 3636 36F6 06FE 0000 0036 3636 36FE 0000 0018 18F8 18F8 0000 0000 0000 00F8 1818 1818 1818 181F 0000 0018 1818 18FF 0000 0000 0000 00FF 1818 1818 1818 181F 1818 1800 0000 00FF 0000 0018 1818 18FF 1818 1818 181F 181F 1818 1836 3636 3637 3636 3636 3637 303F 0000 0000 003F 3037 3636 3636 36F7 00FF 0000 0000 00FF 00F7 3636 3636 3637 3037 3636 3600 00FF 00FF 0000 0036 36F7 00F7 3636 3618 18FF 00FF 0000 0036 3636 36FF 0000 0000 00FF 00FF 1818 1800 0000 00FF 3636 3636 3636 363F 0000 0018 181F 181F 0000 0000 001F 181F 1818 1800 0000 003F 3636 3636 3636 36FF 3636 3618 18FF 18FF 1818 1818 1818 18F8 
db 0000 0000 0000 001F 1818 18FF FFFF FFFF FFFF FF00 0000 00FF FFFF FFF0 F0F0 F0F0 F0F0 F00F 0F0F 0F0F 0F0F 0FFF FFFF FF00 0000 0000 0076 DCC8 DC76 0000 78CC F8CC F8C0 C000 FCCC C0C0 C0C0 0000 FE6C 6C6C 6C6C 00FC CC60 3060 CCFC 0000 007E D8D8 D870 0000 6666 6666 7C60 C000 76DC 1818 1818 00FC 3078 CCCC 7830 FC38 6CC6 FEC6 6C38 0038 6CC6 C66C 6CEE 001C 3018 7CCC CC78 0000 007E DBDB 7E00 0006 0C7E DBDB 7E60 C038 60C0 F8C0 6038 0078 CCCC CCCC CCCC 0000 FC00 FC00 FC00 0030 30FC 3030 00FC 0060 3018 3060 00FC 0018 3060 3018 00FC 000E 1B1B 1818 1818 1818 1818 1818 D8D8 7030 3000 FC00 3030 0000 76DC 0076 DC00 0038 6C6C 3800 0000 0000 0000 1818 0000 0000 0000 0018 0000 000F 0C0C 0CEC 6C3C 1C78 6C6C 6C6C 0000 0070 1830 6078 0000 0000 003C 3C3C 3C00 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 007E 81A5 8181 BD99 817E 0000 0000 007E FFDB FFFF C3E7 FF7E 0000 0000 0000 6CFE FEFE FE7C 3810 0000 0000 0000 1038 7CFE 7C38 1000 0000 0000 0018 3C3C E7E7 E718 183C 0000 0000 0018 3C7E FFFF 7E18 183C 0000 0000 0000 0000 183C 3C18 0000 0000 00FF FFFF FFFF E7C3 C3E7 FFFF FFFF FF00 0000 003C 6642 4266 3C00 0000 00FF FFFF FFC3 99BD BD99 C3FF FFFF FF00 001E 0E1A 3278 CCCC CC78 0000 0000 003C 6666 663C 187E 1818 0000 0000 003F 333F 3030 3070 F0E0 0000 0000 007F 637F 6363 6367 E7E6 C000 0000 0018 18DB 3CE7 3CDB 1818 0000 0000 0080 C0E0 F8FE F8E0 C080 0000 0000 0002 060E 3EFE 3E0E 0602 0000 0000 0018 3C7E 1818 187E 3C18 0000 0000 0066 6666 6666 6600 6666 0000 0000 007F DBDB DB7B 1B1B 1B1B 0000 0000 7CC6 6038 6CC6 C66C 380C C67C 0000 0000 0000 0000 00FE FEFE 0000 0000 0018 3C7E 1818 187E 3C18 7E00 0000 0018 3C7E 1818 1818 1818 0000 0000 0018 1818 1818 187E 3C18 0000 0000 0000 0018 0CFE 0C18 0000 0000 0000 0000 0030 60FE 6030 0000 0000 0000 0000 0000 C0C0 C0FE 0000 0000 0000 0000 0028 6CFE 6C28 0000 0000 0000 0000 1038 387C 7CFE FE00 0000 0000 0000 FEFE 7C7C 3838 1000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0018 3C3C 3C18 1800 1818 0000 0000 6666 6624 0000 0000 0000 0000 0000 006C 6CFE 6C6C 6CFE 6C6C 0000 0018 187C C6C2 C07C 0686 C67C 1818 0000 0000 00C2 C60C 1830 66C6 0000 0000 0038 6C6C 3876 DCCC CC76 0000 0000 3030 3060 0000 0000 0000 0000 0000 000C 1830 3030 3030 180C 0000 0000 0030 180C 0C0C 0C0C 1830 0000 0000 0000 0066 3CFF 3C66 0000 0000 0000 0000 0018 187E 1818 0000 0000 0000 0000 0000 0000 0018 1818 3000 0000 0000 0000 00FE 0000 0000 0000 0000 0000 0000 0000 0000 1818 0000 0000 0002 060C 1830 60C0 8000 0000 0000 007C C6CE DEF6 E6C6 C67C 0000 0000 0018 3878 1818 1818 187E 0000 0000 007C C606 0C18 3060 C6FE 0000 0000 007C C606 063C 0606 C67C 0000 0000 000C 1C3C 6CCC FE0C 0C1E 0000 0000 00FE C0C0 C0FC 0606 C67C 0000 0000 0038 60C0 C0FC C6C6 C67C 0000 0000 00FE C606 0C18 3030 3030 0000 0000 007C C6C6 C67C C6C6 C67C 0000 0000 007C C6C6 C67E 0606 0C78 0000 0000 0000 1818 0000 0018 1800 0000 0000 0000 1818 0000 0018 1830 0000 0000 0006 0C18 3060 3018 0C06 0000 0000 0000 0000 7E00 007E 0000 0000 0000 0060 3018 0C06 0C18 3060 0000 0000 007C C6C6 0C18 1800 1818 0000 0000 007C C6C6 DEDE DEDC C07C 0000 0000 0010 386C C6C6 FEC6 C6C6 0000 0000 00FC 6666 667C 6666 66FC 0000 0000 003C 66C2 C0C0 C0C2 663C 0000 0000 00F8 6C66 6666 6666 6CF8 0000 0000 00FE 6662 6878 6862 66FE 0000 0000 00FE 6662 6878 6860 60F0 0000 0000 003C 66C2 C0C0 DEC6 663A 0000 0000 00C6 C6C6 C6FE C6C6 C6C6 0000 0000 003C 1818 1818 1818 183C 0000 0000 001E 0C0C 0C0C 0CCC CC78 0000 0000 00E6 666C 6C78 6C6C 66E6 0000 0000 00F0 6060 6060 6062 66FE 0000 0000 00C6 EEFE FED6 C6C6 C6C6 0000 0000 00C6 E6F6 FEDE CEC6 C6C6 0000 0000 0038 6CC6 C6C6 C6C6 6C38 0000 0000 00FC 6666 667C 6060 60F0 0000 0000 007C C6C6 C6C6 D6DE 7C0C 0E00 0000 00FC 6666 667C 6C66 66E6 0000 0000 007C C6C6 6038 0CC6 C67C 0000 0000 007E 7E5A 1818 1818 183C 0000 0000 00C6 C6C6 C6C6 C6C6 C67C 0000 0000 00C6 C6C6 C6C6 C66C 3810 0000 0000 00C6 C6C6 C6D6 D6FE 7C6C 0000 0000 00C6 C66C 3838 386C C6C6 0000 0000 0066 6666 663C 1818 183C 0000 0000 00FE C68C 1830 60C2 C6FE 0000 0000 003C 3030 3030 3030 303C 0000 0000 0080 C0E0 7038 1C0E 0602 0000 0000 003C 0C0C 0C0C 
db 0C0C 0C3C 0000 0010 386C C600 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 00FF 0030 3018 0000 0000 0000 0000 0000 0000 0000 0000 780C 7CCC CC76 0000 0000 00E0 6060 786C 6666 667C 0000 0000 0000 0000 7CC6 C0C0 C67C 0000 0000 001C 0C0C 3C6C CCCC CC76 0000 0000 0000 0000 7CC6 FEC0 C67C 0000 0000 0038 6C64 60F0 6060 60F0 0000 0000 0000 0000 76CC CCCC 7C0C CC78 0000 00E0 6060 6C76 6666 66E6 0000 0000 0018 1800 3818 1818 183C 0000 0000 0006 0600 0E06 0606 0666 663C 0000 00E0 6060 666C 786C 66E6 0000 0000 0038 1818 1818 1818 183C 0000 0000 0000 0000 ECFE D6D6 D6C6 0000 0000 0000 0000 DC66 6666 6666 0000 0000 0000 0000 7CC6 C6C6 C67C 0000 0000 0000 0000 DC66 6666 7C60 60F0 0000 0000 0000 76CC CCCC 7C0C 0C1E 0000 0000 0000 DC76 6660 60F0 0000 0000 0000 0000 7CC6 701C C67C 0000 0000 0010 3030 FC30 3030 361C 0000 0000 0000 0000 CCCC CCCC CC76 0000 0000 0000 0000 6666 6666 3C18 0000 0000 0000 0000 C6C6 D6D6 FE6C 0000 0000 0000 0000 C66C 3838 6CC6 0000 0000 0000 0000 C6C6 C6C6 7E06 0CF8 0000 0000 0000 FECC 1830 66FE 0000 0000 000E 1818 1870 1818 180E 0000 0000 0018 1818 1800 1818 1818 0000 0000 0070 1818 180E 1818 1870 0000 0000 0076 DC00 0000 0000 0000 0000 0000 0000 0010 386C C6C6 FE00 0000 0000 003C 66C2 C0C0 C266 3C0C 067C 0000 00CC CC00 CCCC CCCC CC76 0000 0000 0C18 3000 7CC6 FEC0 C67C 0000 0000 1038 6C00 780C 7CCC CC76 0000 0000 00CC CC00 780C 7CCC CC76 0000 0000 6030 1800 780C 7CCC CC76 0000 0000 386C 3800 780C 7CCC CC76 0000 0000 0000 003C 6660 663C 0C06 3C00 0000 1038 6C00 7CC6 FEC0 C67C 0000 0000 00CC CC00 7CC6 FEC0 C67C 0000 0000 6030 1800 7CC6 FEC0 C67C 0000 0000 0066 6600 3818 1818 183C 0000 0000 183C 6600 3818 1818 183C 0000 0000 6030 1800 3818 1818 183C 0000 0000 C6C6 1038 6CC6 C6FE C6C6 0000 0038 6C38 0038 6CC6 C6FE C6C6 0000 0018 3060 00FE 6660 7C60 66FE 0000 0000 0000 00CC 7636 7ED8 D86E 0000 0000 003E 6CCC CCFE CCCC CCCE 0000 0000 1038 6C00 7CC6 C6C6 C67C 0000 0000 00C6 C600 7CC6 C6C6 C67C 0000 0000 6030 1800 7CC6 C6C6 C67C 0000 0000 3078 CC00 CCCC CCCC CC76 0000 0000 6030 1800 CCCC CCCC CC76 0000 0000 00C6 C600 C6C6 C6C6 7E06 0C78 0000 C6C6 386C C6C6 C6C6 6C38 0000 0000 C6C6 00C6 C6C6 C6C6 C67C 0000 0000 1818 3C66 6060 663C 1818 0000 0000 386C 6460 F060 6060 E6FC 0000 0000 0066 663C 187E 187E 1818 0000 0000 F8CC CCF8 C4CC DECC CCC6 0000 0000 0E1B 1818 187E 1818 1818 D870 0000 1830 6000 780C 7CCC CC76 0000 0000 0C18 3000 3818 1818 183C 0000 0000 1830 6000 7CC6 C6C6 C67C 0000 0000 1830 6000 CCCC CCCC CC76 0000 0000 0076 DC00 DC66 6666 6666 0000 0076 DC00 C6E6 F6FE DECE C6C6 0000 0000 3C6C 6C3E 007E 0000 0000 0000 0000 386C 6C38 007C 0000 0000 0000 0000 0030 3000 3030 60C6 C67C 0000 0000 0000 0000 00FE C0C0 C000 0000 0000 0000 0000 00FE 0606 0600 0000 0000 C0C0 C6CC D830 60DC 860C 183E 0000 C0C0 C6CC D830 66CE 9E3E 0606 0000 0018 1800 1818 3C3C 3C18 0000 0000 0000 0036 6CD8 6C36 0000 0000 0000 0000 00D8 6C36 6CD8 0000 0000 0011 4411 4411 4411 4411 4411 4411 4455 AA55 AA55 AA55 AA55 AA55 AA55 AADD 77DD 77DD 77DD 77DD 77DD 77DD 7718 1818 1818 1818 1818 1818 1818 1818 1818 1818 1818 F818 1818 1818 1818 1818 1818 F818 F818 1818 1818 1836 3636 3636 3636 F636 3636 3636 3600 0000 0000 0000 FE36 3636 3636 3600 0000 0000 F818 F818 1818 1818 1836 3636 3636 F606 F636 3636 3636 3636 3636 3636 3636 3636 3636 3636 3600 0000 0000 FE06 F636 3636 3636 3636 3636 3636 F606 FE00 0000 0000 0036 3636 3636 3636 FE00 0000 0000 0018 1818 1818 F818 F800 0000 0000 0000 0000 0000 0000 F818 1818 1818 1818 1818 1818 1818 1F00 0000 0000 0018 1818 1818 1818 FF00 0000 0000 0000 0000 0000 0000 FF18 1818 1818 1818 1818 1818 1818 1F18 1818 1818 1800 0000 0000 0000 FF00 0000 0000 0018 1818 1818 1818 FF18 1818 1818 1818 1818 1818 1F18 1F18 1818 1818 1836 3636 3636 3636 3736 3636 3636 3636 3636 3636 3730 3F00 0000 0000 0000 0000 0000 3F30 3736 3636 3636 3636 3636 3636 F700 FF00 0000 0000 0000 0000 0000 FF00 F736 3636 3636 3636 3636 3636 3730 3736 3636 3636 3600 0000 0000 FF00 FF00 0000 0000 0036 3636 3636 F700 F736 3636 3636 3618 1818 1818 FF00 FF00 0000 0000 0036 3636 3636 3636 FF00 0000 0000 
db 0000 0000 0000 FF00 FF18 1818 1818 1800 0000 0000 0000 FF36 3636 3636 3636 3636 3636 3636 3F00 0000 0000 0018 1818 1818 1F18 1F00 0000 0000 0000 0000 0000 1F18 1F18 1818 1818 1800 0000 0000 0000 3F36 3636 3636 3636 3636 3636 3636 FF36 3636 3636 3618 1818 1818 FF18 FF18 1818 1818 1818 1818 1818 1818 F800 0000 0000 0000 0000 0000 0000 1F18 1818 1818 18FF FFFF FFFF FFFF FFFF FFFF FFFF FF00 0000 0000 0000 FFFF FFFF FFFF FFF0 F0F0 F0F0 F0F0 F0F0 F0F0 F0F0 F00F 0F0F 0F0F 0F0F 0F0F 0F0F 0F0F 0FFF FFFF FFFF FFFF 0000 0000 0000 0000 0000 0000 76DC D8D8 DC76 0000 0000 0000 007C C6FC C6C6 FCC0 C040 0000 00FE C6C6 C0C0 C0C0 C0C0 0000 0000 0000 00FE 6C6C 6C6C 6C6C 0000 0000 00FE C660 3018 3060 C6FE 0000 0000 0000 0000 7ED8 D8D8 D870 0000 0000 0000 0066 6666 667C 6060 C000 0000 0000 0076 DC18 1818 1818 0000 0000 007E 183C 6666 663C 187E 0000 0000 0038 6CC6 C6FE C6C6 6C38 0000 0000 0038 6CC6 C6C6 6C6C 6CEE 0000 0000 001E 3018 0C3E 6666 663C 0000 0000 0000 0000 7EDB DB7E 0000 0000 0000 0003 067E DBDB F37E 60C0 0000 0000 001C 3060 607C 6060 301C 0000 0000 0000 7CC6 C6C6 C6C6 C6C6 0000 0000 0000 FE00 00FE 0000 FE00 0000 0000 0000 1818 7E18 1800 00FF 0000 0000 0030 180C 060C 1830 007E 0000 0000 000C 1830 6030 180C 007E 0000 0000 000E 1B1B 1818 1818 1818 1818 1818 1818 1818 1818 18D8 D870 0000 0000 0000 1818 007E 0018 1800 0000 0000 0000 0076 DC00 76DC 0000 0000 0000 386C 6C38 0000 0000 0000 0000 0000 0000 0000 0018 1800 0000 0000 0000 0000 0000 0000 1800 0000 0000 0000 0F0C 0C0C 0C0C EC6C 3C1C 0000 0000 D86C 6C6C 6C6C 0000 0000 0000 0000 70D8 3060 C8F8 0000 0000 0000 0000 0000 007C 7C7C 7C7C 7C00 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 007E 81A5 8181 BD99 8181 7E00 0000 0000 007E FFDB FFFF C3E7 FFFF 7E00 0000 0000 0000 006C FEFE FEFE 7C38 1000 0000 0000 0000 0010 387C FE7C 3810 0000 0000 0000 0000 183C 3CE7 E7E7 1818 3C00 0000 0000 0000 183C 7EFF FF7E 1818 3C00 0000 0000 0000 0000 0018 3C3C 1800 0000 0000 00FF FFFF FFFF FFE7 C3C3 E7FF FFFF FFFF FF00 0000 0000 3C66 4242 663C 0000 0000 00FF FFFF FFFF C399 BDBD 99C3 FFFF FFFF FF00 001E 0E1A 3278 CCCC CCCC 7800 0000 0000 003C 6666 6666 3C18 7E18 1800 0000 0000 003F 333F 3030 3030 70F0 E000 0000 0000 007F 637F 6363 6363 67E7 E6C0 0000 0000 0000 1818 DB3C E73C DB18 1800 0000 0000 80C0 E0F0 F8FE F8F0 E0C0 8000 0000 0000 0206 0E1E 3EFE 3E1E 0E06 0200 0000 0000 0018 3C7E 1818 187E 3C18 0000 0000 0000 0066 6666 6666 6666 0066 6600 0000 0000 007F DBDB DB7B 1B1B 1B1B 1B00 0000 0000 7CC6 6038 6CC6 C66C 380C C67C 0000 0000 0000 0000 0000 00FE FEFE FE00 0000 0000 0018 3C7E 1818 187E 3C18 7E00 0000 0000 0018 3C7E 1818 1818 1818 1800 0000 0000 0018 1818 1818 1818 7E3C 1800 0000 0000 0000 0000 180C FE0C 1800 0000 0000 0000 0000 0000 3060 FE60 3000 0000 0000 0000 0000 0000 00C0 C0C0 FE00 0000 0000 0000 0000 0000 286C FE6C 2800 0000 0000 0000 0000 0010 3838 7C7C FEFE 0000 0000 0000 0000 00FE FE7C 7C38 3810 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0018 3C3C 3C18 1818 0018 1800 0000 0000 6666 6624 0000 0000 0000 0000 0000 0000 0000 6C6C FE6C 6C6C FE6C 6C00 0000 0018 187C C6C2 C07C 0606 86C6 7C18 1800 0000 0000 00C2 C60C 1830 60C6 8600 0000 0000 0038 6C6C 3876 DCCC CCCC 7600 0000 0000 3030 3060 0000 0000 0000 0000 0000 0000 000C 1830 3030 3030 3018 0C00 0000 0000 0030 180C 0C0C 0C0C 0C18 3000 0000 0000 0000 0000 663C FF3C 6600 0000 0000 0000 0000 0000 1818 7E18 1800 0000 0000 0000 0000 0000 0000 0000 1818 1830 0000 0000 0000 0000 0000 FE00 0000 0000 0000 0000 0000 0000 0000 0000 0018 1800 0000 0000 0000 0002 060C 1830 60C0 8000 0000 0000 007C C6C6 CEDE F6E6 C6C6 7C00 0000 0000 0018 3878 1818 1818 1818 7E00 0000 0000 007C C606 0C18 3060 C0C6 FE00 0000 0000 007C C606 063C 0606 06C6 7C00 0000 0000 000C 1C3C 6CCC FE0C 0C0C 1E00 0000 0000 00FE C0C0 C0FC 0606 06C6 7C00 0000 0000 0038 60C0 C0FC C6C6 C6C6 7C00 0000 0000 00FE C606 060C 1830 3030 3000 0000 0000 007C C6C6 C67C C6C6 C6C6 7C00 0000 0000 007C C6C6 C67E 0606 060C 7800 0000 0000 0000 0018 1800 0000 1818 0000 0000 0000 0000 0018 1800 0000 1818 3000 
db 0000 0000 0000 060C 1830 6030 180C 0600 0000 0000 0000 0000 7E00 007E 0000 0000 0000 0000 0000 6030 180C 060C 1830 6000 0000 0000 007C C6C6 0C18 1818 0018 1800 0000 0000 0000 7CC6 C6DE DEDE DCC0 7C00 0000 0000 0010 386C C6C6 FEC6 C6C6 C600 0000 0000 00FC 6666 667C 6666 6666 FC00 0000 0000 003C 66C2 C0C0 C0C0 C266 3C00 0000 0000 00F8 6C66 6666 6666 666C F800 0000 0000 00FE 6662 6878 6860 6266 FE00 0000 0000 00FE 6662 6878 6860 6060 F000 0000 0000 003C 66C2 C0C0 DEC6 C666 3A00 0000 0000 00C6 C6C6 C6FE C6C6 C6C6 C600 0000 0000 003C 1818 1818 1818 1818 3C00 0000 0000 001E 0C0C 0C0C 0CCC CCCC 7800 0000 0000 00E6 6666 6C78 786C 6666 E600 0000 0000 00F0 6060 6060 6060 6266 FE00 0000 0000 00C6 EEFE FED6 C6C6 C6C6 C600 0000 0000 00C6 E6F6 FEDE CEC6 C6C6 C600 0000 0000 007C C6C6 C6C6 C6C6 C6C6 7C00 0000 0000 00FC 6666 667C 6060 6060 F000 0000 0000 007C C6C6 C6C6 C6C6 D6DE 7C0C 0E00 0000 00FC 6666 667C 6C66 6666 E600 0000 0000 007C C6C6 6038 0C06 C6C6 7C00 0000 0000 007E 7E5A 1818 1818 1818 3C00 0000 0000 00C6 C6C6 C6C6 C6C6 C6C6 7C00 0000 0000 00C6 C6C6 C6C6 C6C6 6C38 1000 0000 0000 00C6 C6C6 C6D6 D6D6 FEEE 6C00 0000 0000 00C6 C66C 7C38 387C 6CC6 C600 0000 0000 0066 6666 663C 1818 1818 3C00 0000 0000 00FE C686 0C18 3060 C2C6 FE00 0000 0000 003C 3030 3030 3030 3030 3C00 0000 0000 0000 80C0 E070 381C 0E06 0200 0000 0000 003C 0C0C 0C0C 0C0C 0C0C 3C00 0000 0010 386C C600 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 FF00 0030 3018 0000 0000 0000 0000 0000 0000 0000 0000 0000 780C 7CCC CCCC 7600 0000 0000 00E0 6060 786C 6666 6666 7C00 0000 0000 0000 0000 7CC6 C0C0 C0C6 7C00 0000 0000 001C 0C0C 3C6C CCCC CCCC 7600 0000 0000 0000 0000 7CC6 FEC0 C0C6 7C00 0000 0000 0038 6C64 60F0 6060 6060 F000 0000 0000 0000 0000 76CC CCCC CCCC 7C0C CC78 0000 00E0 6060 6C76 6666 6666 E600 0000 0000 0018 1800 3818 1818 1818 3C00 0000 0000 0006 0600 0E06 0606 0606 0666 663C 0000 00E0 6060 666C 7878 6C66 E600 0000 0000 0038 1818 1818 1818 1818 3C00 0000 0000 0000 0000 ECFE D6D6 D6D6 C600 0000 0000 0000 0000 DC66 6666 6666 6600 0000 0000 0000 0000 7CC6 C6C6 C6C6 7C00 0000 0000 0000 0000 DC66 6666 6666 7C60 60F0 0000 0000 0000 76CC CCCC CCCC 7C0C 0C1E 0000 0000 0000 DC76 6660 6060 F000 0000 0000 0000 0000 7CC6 6038 0CC6 7C00 0000 0000 0010 3030 FC30 3030 3036 1C00 0000 0000 0000 0000 CCCC CCCC CCCC 7600 0000 0000 0000 0000 6666 6666 663C 1800 0000 0000 0000 0000 C6C6 D6D6 D6FE 6C00 0000 0000 0000 0000 C66C 3838 386C C600 0000 0000 0000 0000 C6C6 C6C6 C6C6 7E06 0CF8 0000 0000 0000 FECC 1830 60C6 FE00 0000 0000 000E 1818 1870 1818 1818 0E00 0000 0000 0018 1818 1800 1818 1818 1800 0000 0000 0070 1818 180E 1818 1818 7000 0000 0000 0076 DC00 0000 0000 0000 0000 0000 0000 0000 0010 386C C6C6 C6FE 0000 0000 0000 003C 66C2 C0C0 C0C2 663C 0C06 7C00 0000 00CC 0000 CCCC CCCC CCCC 7600 0000 0000 0C18 3000 7CC6 FEC0 C0C6 7C00 0000 0000 1038 6C00 780C 7CCC CCCC 7600 0000 0000 00CC 0000 780C 7CCC CCCC 7600 0000 0000 6030 1800 780C 7CCC CCCC 7600 0000 0000 386C 3800 780C 7CCC CCCC 7600 0000 0000 0000 003C 6660 6066 3C0C 063C 0000 0000 1038 6C00 7CC6 FEC0 C0C6 7C00 0000 0000 00C6 0000 7CC6 FEC0 C0C6 7C00 0000 0000 6030 1800 7CC6 FEC0 C0C6 7C00 0000 0000 0066 0000 3818 1818 1818 3C00 0000 0000 183C 6600 3818 1818 1818 3C00 0000 0000 6030 1800 3818 1818 1818 3C00 0000 0000 C600 1038 6CC6 C6FE C6C6 C600 0000 0038 6C38 0038 6CC6 C6FE C6C6 C600 0000 0018 3060 00FE 6660 7C60 6066 FE00 0000 0000 0000 0000 CC76 367E D8D8 6E00 0000 0000 003E 6CCC CCFE CCCC CCCC CE00 0000 0000 1038 6C00 7CC6 C6C6 C6C6 7C00 0000 0000 00C6 0000 7CC6 C6C6 C6C6 7C00 0000 0000 6030 1800 7CC6 C6C6 C6C6 7C00 0000 0000 3078 CC00 CCCC CCCC CCCC 7600 0000 0000 6030 1800 CCCC CCCC CCCC 7600 0000 0000 00C6 0000 C6C6 C6C6 C6C6 7E06 0C78 0000 C600 7CC6 C6C6 C6C6 C6C6 7C00 0000 0000 C600 C6C6 C6C6 C6C6 C6C6 7C00 0000 0000 1818 3C66 6060 6066 3C18 1800 0000 0000 386C 6460 F060 6060 60E6 FC00 0000 0000 0066 663C 187E 187E 1818 1800 0000 0000 F8CC CCF8 C4CC DECC CCCC C600 0000 0000 0E1B 1818 187E 1818 1818 18D8 7000 0000 1830 6000 780C 7CCC CCCC 7600 
db 0000 0000 0C18 3000 3818 1818 1818 3C00 0000 0000 1830 6000 7CC6 C6C6 C6C6 7C00 0000 0000 1830 6000 CCCC CCCC CCCC 7600 0000 0000 0076 DC00 DC66 6666 6666 6600 0000 0076 DC00 C6E6 F6FE DECE C6C6 C600 0000 0000 3C6C 6C3E 007E 0000 0000 0000 0000 0000 386C 6C38 007C 0000 0000 0000 0000 0000 0030 3000 3030 60C0 C6C6 7C00 0000 0000 0000 0000 00FE C0C0 C0C0 0000 0000 0000 0000 0000 00FE 0606 0606 0000 0000 0000 C0C0 C2C6 CC18 3060 DC86 0C18 3E00 0000 C0C0 C2C6 CC18 3066 CE9E 3E06 0600 0000 0018 1800 1818 183C 3C3C 1800 0000 0000 0000 0000 366C D86C 3600 0000 0000 0000 0000 0000 D86C 366C D800 0000 0000 0011 4411 4411 4411 4411 4411 4411 4411 4455 AA55 AA55 AA55 AA55 AA55 AA55 AA55 AADD 77DD 77DD 77DD 77DD 77DD 77DD 77DD 7718 1818 1818 1818 1818 1818 1818 1818 1818 1818 1818 1818 F818 1818 1818 1818 1818 1818 1818 F818 F818 1818 1818 1818 1836 3636 3636 3636 F636 3636 3636 3636 3600 0000 0000 0000 FE36 3636 3636 3636 3600 0000 0000 F818 F818 1818 1818 1818 1836 3636 3636 F606 F636 3636 3636 3636 3636 3636 3636 3636 3636 3636 3636 3636 3600 0000 0000 FE06 F636 3636 3636 3636 3636 3636 3636 F606 FE00 0000 0000 0000 0036 3636 3636 3636 FE00 0000 0000 0000 0018 1818 1818 F818 F800 0000 0000 0000 0000 0000 0000 0000 F818 1818 1818 1818 1818 1818 1818 1818 1F00 0000 0000 0000 0018 1818 1818 1818 FF00 0000 0000 0000 0000 0000 0000 0000 FF18 1818 1818 1818 1818 1818 1818 1818 1F18 1818 1818 1818 1800 0000 0000 0000 FF00 0000 0000 0000 0018 1818 1818 1818 FF18 1818 1818 1818 1818 1818 1818 1F18 1F18 1818 1818 1818 1836 3636 3636 3636 3736 3636 3636 3636 3636 3636 3636 3730 3F00 0000 0000 0000 0000 0000 0000 3F30 3736 3636 3636 3636 3636 3636 3636 F700 FF00 0000 0000 0000 0000 0000 0000 FF00 F736 3636 3636 3636 3636 3636 3636 3730 3736 3636 3636 3636 3600 0000 0000 FF00 FF00 0000 0000 0000 0036 3636 3636 F700 F736 3636 3636 3636 3618 1818 1818 FF00 FF00 0000 0000 0000 0036 3636 3636 3636 FF00 0000 0000 0000 0000 0000 0000 FF00 FF18 1818 1818 1818 1800 0000 0000 0000 FF36 3636 3636 3636 3636 3636 3636 3636 3F00 0000 0000 0000 0018 1818 1818 1F18 1F00 0000 0000 0000 0000 0000 0000 1F18 1F18 1818 1818 1818 1800 0000 0000 0000 3F36 3636 3636 3636 3636 3636 3636 3636 FF36 3636 3636 3636 3618 1818 1818 FF18 FF18 1818 1818 1818 1818 1818 1818 1818 F800 0000 0000 0000 0000 0000 0000 0000 1F18 1818 1818 1818 18FF FFFF FFFF FFFF FFFF FFFF FFFF FFFF FF00 0000 0000 0000 FFFF FFFF FFFF FFFF FFF0 F0F0 F0F0 F0F0 F0F0 F0F0 F0F0 F0F0 F00F 0F0F 0F0F 0F0F 0F0F 0F0F 0F0F 0F0F 0FFF FFFF FFFF FFFF 0000 0000 0000 0000 0000 0000 0000 76DC D8D8 D8DC 7600 0000 0000 0078 CCCC CCD8 CCC6 C6C6 CC00 0000 0000 00FE C6C6 C0C0 C0C0 C0C0 C000 0000 0000 0000 00FE 6C6C 6C6C 6C6C 6C00 0000 0000 0000 FEC6 6030 1830 60C6 FE00 0000 0000 0000 0000 7ED8 D8D8 D8D8 7000 0000 0000 0000 0066 6666 6666 7C60 60C0 0000 0000 0000 0076 DC18 1818 1818 1800 0000 0000 0000 7E18 3C66 6666 3C18 7E00 0000 0000 0000 386C C6C6 FEC6 C66C 3800 0000 0000 0038 6CC6 C6C6 6C6C 6C6C EE00 0000 0000 001E 3018 0C3E 6666 6666 3C00 0000 0000 0000 0000 7EDB DBDB 7E00 0000 0000 0000 0000 0306 7EDB DBF3 7E60 C000 0000 0000 001C 3060 607C 6060 6030 1C00 0000 0000 0000 7CC6 C6C6 C6C6 C6C6 C600 0000 0000 0000 00FE 0000 FE00 00FE 0000 0000 0000 0000 0018 187E 1818 0000 FF00 0000 0000 0000 3018 0C06 0C18 3000 7E00 0000 0000 0000 0C18 3060 3018 0C00 7E00 0000 0000 000E 1B1B 1818 1818 1818 1818 1818 1818 1818 1818 1818 18D8 D8D8 7000 0000 0000 0000 0018 1800 7E00 1818 0000 0000 0000 0000 0000 76DC 0076 DC00 0000 0000 0000 386C 6C38 0000 0000 0000 0000 0000 0000 0000 0000 0000 1818 0000 0000 0000 0000 0000 0000 0000 0018 0000 0000 0000 0000 0F0C 0C0C 0C0C EC6C 6C3C 1C00 0000 0000 D86C 6C6C 6C6C 0000 0000 0000 0000 0000 70D8 3060 C8F8 0000 0000 0000 0000 0000 0000 007C 7C7C 7C7C 7C7C 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 001D 0000 0000 0024 66FF 6624 0000 0000 0000 3000 007C C6C6 CEDE F6E6 C6C6 7C00 0000 004D 0000 C3E7 FFFF DBC3 C3C3 C3C3 0000 0000 5400 00FF DB99 1818 1818 1818 3C00 0000 0056 0000 C3C3 C3C3 C3C3 C366 3C18 0000 0000 5700 00C3 C3C3 C3C3 
db DBDB FF66 6600 0000 0058 0000 C3C3 663C 1818 3C66 C3C3 0000 0000 5900 00C3 C3C3 663C 1818 1818 3C00 0000 005A 0000 FFC3 860C 1830 60C1 C3FF 0000 0000 6D00 0000 0000 E6FF DBDB DBDB DB00 0000 0076 0000 0000 00C3 C3C3 C366 3C18 0000 0000 7700 0000 0000 C3C3 C3DB DBFF 6600 0000 0078 0000 0000 00C3 663C 183C 66C3 0000 0000 9100 0000 0000 6E3B 1B7E D8DC 7700 0000 009B 0018 187E C3C0 C0C0 C37E 1818 0000 0000 9D00 00C3 663C 18FF 18FF 1818 1800 0000 009E 00FC 6666 7C62 666F 6666 66F3 0000 0000 AB00 C0C0 C2C6 CC18 3060 CE9B 060C 1F00 00AC 00C0 C0C2 C6CC 1830 66CE 963E 0606 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0000 0078

