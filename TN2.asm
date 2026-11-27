
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
nl:     .asciiz "\n"

.text
.globl main
main:
  li  $v0, 4
  la  $a0, prompt
  syscall

  li  $v0, 5            # doc kWh, ket qua o $v0
  syscall
  add $s0, $v0, $zero   # $s0 = dien nang (kWh)

  # Bac 1: 0..100 (< 101)
  slti $t0, $s0, 101
  bne  $t0, $zero, Bac1

  # Bac 2: 101..150 (< 151)
  slti $t0, $s0, 151
  bne  $t0, $zero, Bac2

  # Bac 3: 151..200 (< 201)
  slti $t0, $s0, 201
  bne  $t0, $zero, Bac3

  # Bac 4: >= 201
  addi $s1, $zero, 4
  j    InKetQua

Bac1:
  addi $s1, $zero, 1
  j    InKetQua

Bac2:
  addi $s1, $zero, 2
  j    InKetQua

Bac3:
  addi $s1, $zero, 3

InKetQua:
  li  $v0, 4
  la  $a0, msg
  syscall

  li  $v0, 1
  add $a0, $s1, $zero
  syscall

  li  $v0, 4
  la  $a0, nl
  syscall

  li  $v0, 10
  syscall
