INCLUDE Irvine32.inc

.data
    rawReadings    SBYTE -128, -2, 0, 127
    correction     SBYTE 3
    referenceValue SWORD 10

    correctedReadings SDWORD ?, ?, ?, ?
    deviations SDWORD ?, ?, ?, ?
    totalDeviation SDWORD ?

    correctedMsg BYTE "Corrected readings: ", 0
    deviationsMsg BYTE "Deviations: ", 0
    totalMsg BYTE "Total deviation: ", 0
    spaceMsg BYTE " ", 0

.code
main PROC
    mov esi, 0
    mov ecx, 4
    mov edi, 0
    
CalibrationLoop:
    movsx eax, rawReadings[esi]
    movsx ebx, correction
    add eax, ebx
    
    mov correctedReadings[esi*4], eax

    movsx edx, referenceValue
    sub eax, edx
    
    mov deviations[esi*4], eax
    add edi, eax

    inc esi
    loop CalibrationLoop

    mov totalDeviation, edi

    mov edx, OFFSET correctedMsg
    call WriteString

    mov esi, 0
    mov ecx, 4

PrintCorrectedLoop:
    mov eax, correctedReadings[esi*4]
    call WriteInt

    mov edx, OFFSET spaceMsg
    call WriteString

    inc esi
    loop PrintCorrectedLoop

    call Crlf

    mov edx, OFFSET deviationsMsg
    call WriteString

    mov esi, 0
    mov ecx, 4

PrintDeviationsLoop:
    mov eax, deviations[esi*4]
    call WriteInt

    mov edx, OFFSET spaceMsg
    call WriteString

    inc esi
    loop PrintDeviationsLoop

    call Crlf

    mov edx, OFFSET totalMsg
    call WriteString

    mov eax, totalDeviation
    call WriteInt

    call Crlf
    
    exit
main ENDP
END main