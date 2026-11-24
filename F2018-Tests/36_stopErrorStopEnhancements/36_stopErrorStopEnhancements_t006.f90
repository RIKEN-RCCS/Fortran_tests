! Copyright © RIKEN, Japan. All rights reserved.

! RUN: %if flang %{ %flang %s -o %t %}
! RUN: %if flang %{ bash -c '%t > %t.out 2> %t.err; echo "status=$?" > %t.st' %}
! RUN: %if flang %{ FileCheck --check-prefix=OUT --implicit-check-not=after_stop %s < %t.out %}
! RUN: %if flang %{ FileCheck --check-prefix=ST %s < %t.st %}
! RUN: %if flang %{ bash -c 'FileCheck --check-prefix=REC-ST %s < %t.st > /dev/null 2>&1 || echo "recommended_differs: REC-ST"' %}
! RUN: %if flang %{ FileCheck --check-prefix=ERR --allow-empty %s < %t.err %}
! RUN: %if gfortran %{ %gfortran %s -o %t %}
! RUN: %if gfortran %{ bash -c '%t > %t.out 2> %t.err; echo "status=$?" > %t.st' %}
! RUN: %if gfortran %{ FileCheck --check-prefix=OUT --implicit-check-not=after_stop %s < %t.out %}
! RUN: %if gfortran %{ FileCheck --check-prefix=ST %s < %t.st %}
! RUN: %if gfortran %{ bash -c 'FileCheck --check-prefix=REC-ST %s < %t.st > /dev/null 2>&1 || echo "recommended_differs: REC-ST"' %}
! RUN: %if gfortran %{ FileCheck --check-prefix=ERR --allow-empty %s < %t.err %}
! RUN: %if nvfortran %{ %nvfortran %s -o %t %}
! RUN: %if nvfortran %{ bash -c '%t > %t.out 2> %t.err; echo "status=$?" > %t.st' %}
! RUN: %if nvfortran %{ FileCheck --check-prefix=OUT --implicit-check-not=after_stop %s < %t.out %}
! RUN: %if nvfortran %{ FileCheck --check-prefix=ST %s < %t.st %}
! RUN: %if nvfortran %{ bash -c 'FileCheck --check-prefix=REC-ST %s < %t.st > /dev/null 2>&1 || echo "recommended_differs: REC-ST"' %}
! RUN: %if nvfortran %{ FileCheck --check-prefix=ERR --allow-empty %s < %t.err %}

! SPEC: N2161 5.8 [S3, S4, S6]

program stopErrorStopEnhancements_t006
  use, intrinsic :: iso_fortran_env, only: output_unit
  implicit none
  integer :: n0
  logical :: q
  n0 = command_argument_count()
  q = (n0 == 0)
  write(*,'(A)') 'before_stop=T'
  flush(output_unit)
  error stop 'quiet_failure', quiet=q
  write(*,'(A)') 'after_stop=T'
end program stopErrorStopEnhancements_t006

! OUT: before_stop=T
! ST: status={{([0-9]{1,2}|1[01][0-9]|12[0-7])$}}
! ERR-NOT: quiet_failure
! REC-ST: status={{[1-9][0-9]*}}
