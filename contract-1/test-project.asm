^program name TestProject
^program description TestProject - a Signum smart contract
^program activationAmount 100000000
^declare r0
^declare r1
^declare _counterTimestamp
^declare fee
^declare currentTx_txId
^declare currentTx_sender
^declare currentTx_amount
^declare currentTx_message
^const SET @currentTx_message #0000000000000008
^declare currentTx_message_0
^declare currentTx_message_1
^declare currentTx_message_2
^declare currentTx_message_3
^declare setFee_newFee
^declare deposit_balance
^declare withdraw_balance
^declare registerError_errorCode

SET @fee #0000000000989680

PCS
__loop1_continue:
FUN A_to_Tx_after_Timestamp $_counterTimestamp
FUN @currentTx_txId get_A1
BZR $currentTx_txId :__GNT_2
FUN @_counterTimestamp get_Timestamp_for_Tx_in_A
__GNT_2:
BNZ $currentTx_txId :__opt_1
FIN
__opt_1:
FUN B_to_Address_of_Tx_in_A
FUN @currentTx_sender get_B1
CLR @r0
FUN @currentTx_amount get_Amount_for_Tx_in_A
FUN message_from_Tx_in_A_to_B
FUN @currentTx_message_0 get_B1
FUN @currentTx_message_1 get_B2
FUN @currentTx_message_2 get_B3
FUN @currentTx_message_3 get_B4
SET @r0 #0000000000000001
BEQ $currentTx_message_0 $r0 :__switch3_0
SET @r0 #0000000000000002
BEQ $currentTx_message_0 $r0 :__switch3_1
SET @r0 #0000000000000003
BEQ $currentTx_message_0 $r0 :__switch3_2
JMP :__loop1_continue
__switch3_0:
SET @setFee_newFee $currentTx_message_1
JSR :__fn_setFee
JMP :__loop1_continue
__switch3_1:
JSR :__fn_deposit
JMP :__loop1_continue
__switch3_2:
JSR :__fn_withdraw
JMP :__loop1_continue

__fn_setFee:
CLR @r1
FUN set_B2 $r1
FUN B_to_Address_of_Creator
FUN @r0 get_B1
BEQ $currentTx_sender $r0 :__if4_endif
SET @registerError_errorCode #0000000000000001
JSR :__fn_registerError
RET
__if4_endif:
SET @fee $setFee_newFee
RET

__fn_deposit:
SET @r0 #0000000000000001
CLR @r1
FUN set_A1_A2 $r0 $currentTx_sender
FUN set_A3 $r1
FUN @deposit_balance Get_Map_Value_Keys_In_A
SET @r0 $deposit_balance
ADD @r0 $currentTx_amount
SET @r1 #0000000000000001
FUN set_A4 $r0
FUN Set_Map_Value_Keys_In_A
RET

__fn_withdraw:
SET @r0 #0000000000000001
CLR @r1
FUN set_A1_A2 $r0 $currentTx_sender
FUN set_A3 $r1
FUN @withdraw_balance Get_Map_Value_Keys_In_A
BGT $withdraw_balance $fee :__if5_endif
SET @registerError_errorCode #0000000000000002
JSR :__fn_registerError
RET
__if5_endif:
SET @r0 #0000000000000001
CLR @r1
FUN set_A1_A2 $r0 $currentTx_sender
FUN set_A4 $r1
FUN Set_Map_Value_Keys_In_A
SET @r0 $withdraw_balance
SUB @r0 $fee
FUN set_B1_B2 $currentTx_sender $r1
FUN send_to_Address_in_B $r0
RET

__fn_registerError:
SET @r0 #0000000000000063
FUN set_A1_A2 $r0 $currentTx_txId
FUN set_A4 $registerError_errorCode
FUN Set_Map_Value_Keys_In_A
RET
