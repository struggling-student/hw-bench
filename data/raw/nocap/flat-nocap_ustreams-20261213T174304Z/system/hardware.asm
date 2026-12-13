
<results-root>/flat-nocap_ustreams-20261213T174304Z/build/hardware:     file format elf64-x86-64


Disassembly of section .init:

0000000000403000 <_init>:
  403000:	f3 0f 1e fa          	endbr64 
  403004:	48 83 ec 08          	sub    $0x8,%rsp
  403008:	48 8b 05 c9 3f 01 00 	mov    0x13fc9(%rip),%rax        # 416fd8 <__gmon_start__>
  40300f:	48 85 c0             	test   %rax,%rax
  403012:	74 02                	je     403016 <_init+0x16>
  403014:	ff d0                	callq  *%rax
  403016:	48 83 c4 08          	add    $0x8,%rsp
  40301a:	c3                   	retq   

Disassembly of section .plt:

0000000000403020 <.plt>:
  403020:	ff 35 e2 3f 01 00    	pushq  0x13fe2(%rip)        # 417008 <_GLOBAL_OFFSET_TABLE_+0x8>
  403026:	ff 25 e4 3f 01 00    	jmpq   *0x13fe4(%rip)        # 417010 <_GLOBAL_OFFSET_TABLE_+0x10>
  40302c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000403030 <_ZNSo3putEc@plt>:
  403030:	ff 25 e2 3f 01 00    	jmpq   *0x13fe2(%rip)        # 417018 <_ZNSo3putEc@GLIBCXX_3.4>
  403036:	68 00 00 00 00       	pushq  $0x0
  40303b:	e9 e0 ff ff ff       	jmpq   403020 <.plt>

0000000000403040 <__errno_location@plt>:
  403040:	ff 25 da 3f 01 00    	jmpq   *0x13fda(%rip)        # 417020 <__errno_location@GLIBC_2.2.5>
  403046:	68 01 00 00 00       	pushq  $0x1
  40304b:	e9 d0 ff ff ff       	jmpq   403020 <.plt>

0000000000403050 <syscall@plt>:
  403050:	ff 25 d2 3f 01 00    	jmpq   *0x13fd2(%rip)        # 417028 <syscall@GLIBC_2.2.5>
  403056:	68 02 00 00 00       	pushq  $0x2
  40305b:	e9 c0 ff ff ff       	jmpq   403020 <.plt>

0000000000403060 <GOMP_single_start@plt>:
  403060:	ff 25 ca 3f 01 00    	jmpq   *0x13fca(%rip)        # 417030 <GOMP_single_start@GOMP_1.0>
  403066:	68 03 00 00 00       	pushq  $0x3
  40306b:	e9 b0 ff ff ff       	jmpq   403020 <.plt>

0000000000403070 <_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv@plt>:
  403070:	ff 25 c2 3f 01 00    	jmpq   *0x13fc2(%rip)        # 417038 <_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv@GLIBCXX_3.4>
  403076:	68 04 00 00 00       	pushq  $0x4
  40307b:	e9 a0 ff ff ff       	jmpq   403020 <.plt>

0000000000403080 <_ZNSt10filesystem7__cxx114pathdVERKS1_@plt>:
  403080:	ff 25 ba 3f 01 00    	jmpq   *0x13fba(%rip)        # 417040 <_ZNSt10filesystem7__cxx114pathdVERKS1_@GLIBCXX_3.4.26>
  403086:	68 05 00 00 00       	pushq  $0x5
  40308b:	e9 90 ff ff ff       	jmpq   403020 <.plt>

0000000000403090 <_ZNSt14basic_ifstreamIcSt11char_traitsIcEED1Ev@plt>:
  403090:	ff 25 b2 3f 01 00    	jmpq   *0x13fb2(%rip)        # 417048 <_ZNSt14basic_ifstreamIcSt11char_traitsIcEED1Ev@GLIBCXX_3.4>
  403096:	68 06 00 00 00       	pushq  $0x6
  40309b:	e9 80 ff ff ff       	jmpq   403020 <.plt>

00000000004030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>:
  4030a0:	ff 25 aa 3f 01 00    	jmpq   *0x13faa(%rip)        # 417050 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@GLIBCXX_3.4.26>
  4030a6:	68 07 00 00 00       	pushq  $0x7
  4030ab:	e9 70 ff ff ff       	jmpq   403020 <.plt>

00000000004030b0 <_ZNSt10filesystem7__cxx114path5_ListC1Ev@plt>:
  4030b0:	ff 25 a2 3f 01 00    	jmpq   *0x13fa2(%rip)        # 417058 <_ZNSt10filesystem7__cxx114path5_ListC1Ev@GLIBCXX_3.4.26>
  4030b6:	68 08 00 00 00       	pushq  $0x8
  4030bb:	e9 60 ff ff ff       	jmpq   403020 <.plt>

00000000004030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>:
  4030c0:	ff 25 9a 3f 01 00    	jmpq   *0x13f9a(%rip)        # 417060 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@GLIBCXX_3.4.21>
  4030c6:	68 09 00 00 00       	pushq  $0x9
  4030cb:	e9 50 ff ff ff       	jmpq   403020 <.plt>

00000000004030d0 <_ZNSt8ios_baseC2Ev@plt>:
  4030d0:	ff 25 92 3f 01 00    	jmpq   *0x13f92(%rip)        # 417068 <_ZNSt8ios_baseC2Ev@GLIBCXX_3.4>
  4030d6:	68 0a 00 00 00       	pushq  $0xa
  4030db:	e9 40 ff ff ff       	jmpq   403020 <.plt>

00000000004030e0 <nanosleep@plt>:
  4030e0:	ff 25 8a 3f 01 00    	jmpq   *0x13f8a(%rip)        # 417070 <nanosleep@GLIBC_2.2.5>
  4030e6:	68 0b 00 00 00       	pushq  $0xb
  4030eb:	e9 30 ff ff ff       	jmpq   403020 <.plt>

00000000004030f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@plt>:
  4030f0:	ff 25 82 3f 01 00    	jmpq   *0x13f82(%rip)        # 417078 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@GLIBCXX_3.4.21>
  4030f6:	68 0c 00 00 00       	pushq  $0xc
  4030fb:	e9 20 ff ff ff       	jmpq   403020 <.plt>

0000000000403100 <_ZNSt8ios_baseD2Ev@plt>:
  403100:	ff 25 7a 3f 01 00    	jmpq   *0x13f7a(%rip)        # 417080 <_ZNSt8ios_baseD2Ev@GLIBCXX_3.4>
  403106:	68 0d 00 00 00       	pushq  $0xd
  40310b:	e9 10 ff ff ff       	jmpq   403020 <.plt>

0000000000403110 <write@plt>:
  403110:	ff 25 72 3f 01 00    	jmpq   *0x13f72(%rip)        # 417088 <write@GLIBC_2.2.5>
  403116:	68 0e 00 00 00       	pushq  $0xe
  40311b:	e9 00 ff ff ff       	jmpq   403020 <.plt>

0000000000403120 <_ZSt17__throw_bad_allocv@plt>:
  403120:	ff 25 6a 3f 01 00    	jmpq   *0x13f6a(%rip)        # 417090 <_ZSt17__throw_bad_allocv@GLIBCXX_3.4>
  403126:	68 0f 00 00 00       	pushq  $0xf
  40312b:	e9 f0 fe ff ff       	jmpq   403020 <.plt>

0000000000403130 <_ZNSt10filesystem6statusERKNS_7__cxx114pathE@plt>:
  403130:	ff 25 62 3f 01 00    	jmpq   *0x13f62(%rip)        # 417098 <_ZNSt10filesystem6statusERKNS_7__cxx114pathE@GLIBCXX_3.4.26>
  403136:	68 10 00 00 00       	pushq  $0x10
  40313b:	e9 e0 fe ff ff       	jmpq   403020 <.plt>

0000000000403140 <_ZNSt13runtime_errorC1EPKc@plt>:
  403140:	ff 25 5a 3f 01 00    	jmpq   *0x13f5a(%rip)        # 4170a0 <_ZNSt13runtime_errorC1EPKc@GLIBCXX_3.4.21>
  403146:	68 11 00 00 00       	pushq  $0x11
  40314b:	e9 d0 fe ff ff       	jmpq   403020 <.plt>

0000000000403150 <__cxa_begin_catch@plt>:
  403150:	ff 25 52 3f 01 00    	jmpq   *0x13f52(%rip)        # 4170a8 <__cxa_begin_catch@CXXABI_1.3>
  403156:	68 12 00 00 00       	pushq  $0x12
  40315b:	e9 c0 fe ff ff       	jmpq   403020 <.plt>

0000000000403160 <strlen@plt>:
  403160:	ff 25 4a 3f 01 00    	jmpq   *0x13f4a(%rip)        # 4170b0 <strlen@GLIBC_2.2.5>
  403166:	68 13 00 00 00       	pushq  $0x13
  40316b:	e9 b0 fe ff ff       	jmpq   403020 <.plt>

0000000000403170 <__cxa_allocate_exception@plt>:
  403170:	ff 25 42 3f 01 00    	jmpq   *0x13f42(%rip)        # 4170b8 <__cxa_allocate_exception@CXXABI_1.3>
  403176:	68 14 00 00 00       	pushq  $0x14
  40317b:	e9 a0 fe ff ff       	jmpq   403020 <.plt>

0000000000403180 <_ZSt20__throw_length_errorPKc@plt>:
  403180:	ff 25 3a 3f 01 00    	jmpq   *0x13f3a(%rip)        # 4170c0 <_ZSt20__throw_length_errorPKc@GLIBCXX_3.4>
  403186:	68 15 00 00 00       	pushq  $0x15
  40318b:	e9 90 fe ff ff       	jmpq   403020 <.plt>

0000000000403190 <_ZNSi10_M_extractImEERSiRT_@plt>:
  403190:	ff 25 32 3f 01 00    	jmpq   *0x13f32(%rip)        # 4170c8 <_ZNSi10_M_extractImEERSiRT_@GLIBCXX_3.4.9>
  403196:	68 16 00 00 00       	pushq  $0x16
  40319b:	e9 80 fe ff ff       	jmpq   403020 <.plt>

00000000004031a0 <memset@plt>:
  4031a0:	ff 25 2a 3f 01 00    	jmpq   *0x13f2a(%rip)        # 4170d0 <memset@GLIBC_2.2.5>
  4031a6:	68 17 00 00 00       	pushq  $0x17
  4031ab:	e9 70 fe ff ff       	jmpq   403020 <.plt>

00000000004031b0 <GOMP_atomic_start@plt>:
  4031b0:	ff 25 22 3f 01 00    	jmpq   *0x13f22(%rip)        # 4170d8 <GOMP_atomic_start@GOMP_1.0>
  4031b6:	68 18 00 00 00       	pushq  $0x18
  4031bb:	e9 60 fe ff ff       	jmpq   403020 <.plt>

00000000004031c0 <_ZSt24__throw_invalid_argumentPKc@plt>:
  4031c0:	ff 25 1a 3f 01 00    	jmpq   *0x13f1a(%rip)        # 4170e0 <_ZSt24__throw_invalid_argumentPKc@GLIBCXX_3.4>
  4031c6:	68 19 00 00 00       	pushq  $0x19
  4031cb:	e9 50 fe ff ff       	jmpq   403020 <.plt>

00000000004031d0 <_ZNSt10filesystem6renameERKNS_7__cxx114pathES3_@plt>:
  4031d0:	ff 25 12 3f 01 00    	jmpq   *0x13f12(%rip)        # 4170e8 <_ZNSt10filesystem6renameERKNS_7__cxx114pathES3_@GLIBCXX_3.4.26>
  4031d6:	68 1a 00 00 00       	pushq  $0x1a
  4031db:	e9 40 fe ff ff       	jmpq   403020 <.plt>

00000000004031e0 <_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathE@plt>:
  4031e0:	ff 25 0a 3f 01 00    	jmpq   *0x13f0a(%rip)        # 4170f0 <_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathE@GLIBCXX_3.4.26>
  4031e6:	68 1b 00 00 00       	pushq  $0x1b
  4031eb:	e9 30 fe ff ff       	jmpq   403020 <.plt>

00000000004031f0 <_ZNSo9_M_insertIyEERSoT_@plt>:
  4031f0:	ff 25 02 3f 01 00    	jmpq   *0x13f02(%rip)        # 4170f8 <_ZNSo9_M_insertIyEERSoT_@GLIBCXX_3.4.9>
  4031f6:	68 1c 00 00 00       	pushq  $0x1c
  4031fb:	e9 20 fe ff ff       	jmpq   403020 <.plt>

0000000000403200 <_ZNSo9_M_insertImEERSoT_@plt>:
  403200:	ff 25 fa 3e 01 00    	jmpq   *0x13efa(%rip)        # 417100 <_ZNSo9_M_insertImEERSoT_@GLIBCXX_3.4.9>
  403206:	68 1d 00 00 00       	pushq  $0x1d
  40320b:	e9 10 fe ff ff       	jmpq   403020 <.plt>

0000000000403210 <_ZSt19__throw_logic_errorPKc@plt>:
  403210:	ff 25 f2 3e 01 00    	jmpq   *0x13ef2(%rip)        # 417108 <_ZSt19__throw_logic_errorPKc@GLIBCXX_3.4>
  403216:	68 1e 00 00 00       	pushq  $0x1e
  40321b:	e9 00 fe ff ff       	jmpq   403020 <.plt>

0000000000403220 <__cxa_free_exception@plt>:
  403220:	ff 25 ea 3e 01 00    	jmpq   *0x13eea(%rip)        # 417110 <__cxa_free_exception@CXXABI_1.3>
  403226:	68 1f 00 00 00       	pushq  $0x1f
  40322b:	e9 f0 fd ff ff       	jmpq   403020 <.plt>

0000000000403230 <open@plt>:
  403230:	ff 25 e2 3e 01 00    	jmpq   *0x13ee2(%rip)        # 417118 <open@GLIBC_2.2.5>
  403236:	68 20 00 00 00       	pushq  $0x20
  40323b:	e9 e0 fd ff ff       	jmpq   403020 <.plt>

0000000000403240 <aligned_alloc@plt>:
  403240:	ff 25 da 3e 01 00    	jmpq   *0x13eda(%rip)        # 417120 <aligned_alloc@GLIBC_2.16>
  403246:	68 21 00 00 00       	pushq  $0x21
  40324b:	e9 d0 fd ff ff       	jmpq   403020 <.plt>

0000000000403250 <GOMP_atomic_end@plt>:
  403250:	ff 25 d2 3e 01 00    	jmpq   *0x13ed2(%rip)        # 417128 <GOMP_atomic_end@GOMP_1.0>
  403256:	68 22 00 00 00       	pushq  $0x22
  40325b:	e9 c0 fd ff ff       	jmpq   403020 <.plt>

0000000000403260 <strtod@plt>:
  403260:	ff 25 ca 3e 01 00    	jmpq   *0x13eca(%rip)        # 417130 <strtod@GLIBC_2.2.5>
  403266:	68 23 00 00 00       	pushq  $0x23
  40326b:	e9 b0 fd ff ff       	jmpq   403020 <.plt>

0000000000403270 <_ZSt28__throw_bad_array_new_lengthv@plt>:
  403270:	ff 25 c2 3e 01 00    	jmpq   *0x13ec2(%rip)        # 417138 <_ZSt28__throw_bad_array_new_lengthv@GLIBCXX_3.4.29>
  403276:	68 24 00 00 00       	pushq  $0x24
  40327b:	e9 a0 fd ff ff       	jmpq   403020 <.plt>

0000000000403280 <_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@plt>:
  403280:	ff 25 ba 3e 01 00    	jmpq   *0x13eba(%rip)        # 417140 <_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@GLIBCXX_3.4.26>
  403286:	68 25 00 00 00       	pushq  $0x25
  40328b:	e9 90 fd ff ff       	jmpq   403020 <.plt>

0000000000403290 <memcpy@plt>:
  403290:	ff 25 b2 3e 01 00    	jmpq   *0x13eb2(%rip)        # 417148 <memcpy@GLIBC_2.14>
  403296:	68 26 00 00 00       	pushq  $0x26
  40329b:	e9 80 fd ff ff       	jmpq   403020 <.plt>

00000000004032a0 <__cxa_atexit@plt>:
  4032a0:	ff 25 aa 3e 01 00    	jmpq   *0x13eaa(%rip)        # 417150 <__cxa_atexit@GLIBC_2.2.5>
  4032a6:	68 27 00 00 00       	pushq  $0x27
  4032ab:	e9 70 fd ff ff       	jmpq   403020 <.plt>

00000000004032b0 <_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode@plt>:
  4032b0:	ff 25 a2 3e 01 00    	jmpq   *0x13ea2(%rip)        # 417158 <_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode@GLIBCXX_3.4>
  4032b6:	68 28 00 00 00       	pushq  $0x28
  4032bb:	e9 60 fd ff ff       	jmpq   403020 <.plt>

00000000004032c0 <clock_gettime@plt>:
  4032c0:	ff 25 9a 3e 01 00    	jmpq   *0x13e9a(%rip)        # 417160 <clock_gettime@GLIBC_2.17>
  4032c6:	68 29 00 00 00       	pushq  $0x29
  4032cb:	e9 50 fd ff ff       	jmpq   403020 <.plt>

00000000004032d0 <_ZNSo9_M_insertIlEERSoT_@plt>:
  4032d0:	ff 25 92 3e 01 00    	jmpq   *0x13e92(%rip)        # 417168 <_ZNSo9_M_insertIlEERSoT_@GLIBCXX_3.4.9>
  4032d6:	68 2a 00 00 00       	pushq  $0x2a
  4032db:	e9 40 fd ff ff       	jmpq   403020 <.plt>

00000000004032e0 <_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@plt>:
  4032e0:	ff 25 8a 3e 01 00    	jmpq   *0x13e8a(%rip)        # 417170 <_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@GLIBCXX_3.4>
  4032e6:	68 2b 00 00 00       	pushq  $0x2b
  4032eb:	e9 30 fd ff ff       	jmpq   403020 <.plt>

00000000004032f0 <_Znwm@plt>:
  4032f0:	ff 25 82 3e 01 00    	jmpq   *0x13e82(%rip)        # 417178 <_Znwm@GLIBCXX_3.4>
  4032f6:	68 2c 00 00 00       	pushq  $0x2c
  4032fb:	e9 20 fd ff ff       	jmpq   403020 <.plt>

0000000000403300 <_ZdlPvm@plt>:
  403300:	ff 25 7a 3e 01 00    	jmpq   *0x13e7a(%rip)        # 417180 <_ZdlPvm@CXXABI_1.3.9>
  403306:	68 2d 00 00 00       	pushq  $0x2d
  40330b:	e9 10 fd ff ff       	jmpq   403020 <.plt>

0000000000403310 <_ZNSt13runtime_errorD1Ev@plt>:
  403310:	ff 25 72 3e 01 00    	jmpq   *0x13e72(%rip)        # 417188 <_ZNSt13runtime_errorD1Ev@GLIBCXX_3.4>
  403316:	68 2e 00 00 00       	pushq  $0x2e
  40331b:	e9 00 fd ff ff       	jmpq   403020 <.plt>

0000000000403320 <_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev@plt>:
  403320:	ff 25 6a 3e 01 00    	jmpq   *0x13e6a(%rip)        # 417190 <_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev@GLIBCXX_3.4>
  403326:	68 2f 00 00 00       	pushq  $0x2f
  40332b:	e9 f0 fc ff ff       	jmpq   403020 <.plt>

0000000000403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>:
  403330:	ff 25 62 3e 01 00    	jmpq   *0x13e62(%rip)        # 417198 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@GLIBCXX_3.4.9>
  403336:	68 30 00 00 00       	pushq  $0x30
  40333b:	e9 e0 fc ff ff       	jmpq   403020 <.plt>

0000000000403340 <_ZNKSt5ctypeIcE13_M_widen_initEv@plt>:
  403340:	ff 25 5a 3e 01 00    	jmpq   *0x13e5a(%rip)        # 4171a0 <_ZNKSt5ctypeIcE13_M_widen_initEv@GLIBCXX_3.4.11>
  403346:	68 31 00 00 00       	pushq  $0x31
  40334b:	e9 d0 fc ff ff       	jmpq   403020 <.plt>

0000000000403350 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@plt>:
  403350:	ff 25 52 3e 01 00    	jmpq   *0x13e52(%rip)        # 4171a8 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@GLIBCXX_3.4.21>
  403356:	68 32 00 00 00       	pushq  $0x32
  40335b:	e9 c0 fc ff ff       	jmpq   403020 <.plt>

0000000000403360 <free@plt>:
  403360:	ff 25 4a 3e 01 00    	jmpq   *0x13e4a(%rip)        # 4171b0 <free@GLIBC_2.2.5>
  403366:	68 33 00 00 00       	pushq  $0x33
  40336b:	e9 b0 fc ff ff       	jmpq   403020 <.plt>

0000000000403370 <madvise@plt>:
  403370:	ff 25 42 3e 01 00    	jmpq   *0x13e42(%rip)        # 4171b8 <madvise@GLIBC_2.2.5>
  403376:	68 34 00 00 00       	pushq  $0x34
  40337b:	e9 a0 fc ff ff       	jmpq   403020 <.plt>

0000000000403380 <getenv@plt>:
  403380:	ff 25 3a 3e 01 00    	jmpq   *0x13e3a(%rip)        # 4171c0 <getenv@GLIBC_2.2.5>
  403386:	68 35 00 00 00       	pushq  $0x35
  40338b:	e9 90 fc ff ff       	jmpq   403020 <.plt>

0000000000403390 <_ZSt16__throw_bad_castv@plt>:
  403390:	ff 25 32 3e 01 00    	jmpq   *0x13e32(%rip)        # 4171c8 <_ZSt16__throw_bad_castv@GLIBCXX_3.4>
  403396:	68 36 00 00 00       	pushq  $0x36
  40339b:	e9 80 fc ff ff       	jmpq   403020 <.plt>

00000000004033a0 <strtoull@plt>:
  4033a0:	ff 25 2a 3e 01 00    	jmpq   *0x13e2a(%rip)        # 4171d0 <strtoull@GLIBC_2.2.5>
  4033a6:	68 37 00 00 00       	pushq  $0x37
  4033ab:	e9 70 fc ff ff       	jmpq   403020 <.plt>

00000000004033b0 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@plt>:
  4033b0:	ff 25 22 3e 01 00    	jmpq   *0x13e22(%rip)        # 4171d8 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@GLIBCXX_3.4>
  4033b6:	68 38 00 00 00       	pushq  $0x38
  4033bb:	e9 60 fc ff ff       	jmpq   403020 <.plt>

00000000004033c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE5rfindEPKcmm@plt>:
  4033c0:	ff 25 1a 3e 01 00    	jmpq   *0x13e1a(%rip)        # 4171e0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE5rfindEPKcmm@GLIBCXX_3.4.21>
  4033c6:	68 39 00 00 00       	pushq  $0x39
  4033cb:	e9 50 fc ff ff       	jmpq   403020 <.plt>

00000000004033d0 <strtol@plt>:
  4033d0:	ff 25 12 3e 01 00    	jmpq   *0x13e12(%rip)        # 4171e8 <strtol@GLIBC_2.2.5>
  4033d6:	68 3a 00 00 00       	pushq  $0x3a
  4033db:	e9 40 fc ff ff       	jmpq   403020 <.plt>

00000000004033e0 <_ZNSt6localeD1Ev@plt>:
  4033e0:	ff 25 0a 3e 01 00    	jmpq   *0x13e0a(%rip)        # 4171f0 <_ZNSt6localeD1Ev@GLIBCXX_3.4>
  4033e6:	68 3b 00 00 00       	pushq  $0x3b
  4033eb:	e9 30 fc ff ff       	jmpq   403020 <.plt>

00000000004033f0 <read@plt>:
  4033f0:	ff 25 02 3e 01 00    	jmpq   *0x13e02(%rip)        # 4171f8 <read@GLIBC_2.2.5>
  4033f6:	68 3c 00 00 00       	pushq  $0x3c
  4033fb:	e9 20 fc ff ff       	jmpq   403020 <.plt>

0000000000403400 <_ZSt20__throw_out_of_rangePKc@plt>:
  403400:	ff 25 fa 3d 01 00    	jmpq   *0x13dfa(%rip)        # 417200 <_ZSt20__throw_out_of_rangePKc@GLIBCXX_3.4>
  403406:	68 3d 00 00 00       	pushq  $0x3d
  40340b:	e9 10 fc ff ff       	jmpq   403020 <.plt>

0000000000403410 <__cxa_rethrow@plt>:
  403410:	ff 25 f2 3d 01 00    	jmpq   *0x13df2(%rip)        # 417208 <__cxa_rethrow@CXXABI_1.3>
  403416:	68 3e 00 00 00       	pushq  $0x3e
  40341b:	e9 00 fc ff ff       	jmpq   403020 <.plt>

0000000000403420 <_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev@plt>:
  403420:	ff 25 ea 3d 01 00    	jmpq   *0x13dea(%rip)        # 417210 <_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev@GLIBCXX_3.4>
  403426:	68 3f 00 00 00       	pushq  $0x3f
  40342b:	e9 f0 fb ff ff       	jmpq   403020 <.plt>

0000000000403430 <GOMP_parallel@plt>:
  403430:	ff 25 e2 3d 01 00    	jmpq   *0x13de2(%rip)        # 417218 <GOMP_parallel@GOMP_4.0>
  403436:	68 40 00 00 00       	pushq  $0x40
  40343b:	e9 e0 fb ff ff       	jmpq   403020 <.plt>

0000000000403440 <_ZSt24__throw_out_of_range_fmtPKcz@plt>:
  403440:	ff 25 da 3d 01 00    	jmpq   *0x13dda(%rip)        # 417220 <_ZSt24__throw_out_of_range_fmtPKcz@GLIBCXX_3.4.20>
  403446:	68 41 00 00 00       	pushq  $0x41
  40344b:	e9 d0 fb ff ff       	jmpq   403020 <.plt>

0000000000403450 <_ZNSt8ios_base4InitC1Ev@plt>:
  403450:	ff 25 d2 3d 01 00    	jmpq   *0x13dd2(%rip)        # 417228 <_ZNSt8ios_base4InitC1Ev@GLIBCXX_3.4>
  403456:	68 42 00 00 00       	pushq  $0x42
  40345b:	e9 c0 fb ff ff       	jmpq   403020 <.plt>

0000000000403460 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@plt>:
  403460:	ff 25 ca 3d 01 00    	jmpq   *0x13dca(%rip)        # 417230 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@GLIBCXX_3.4.21>
  403466:	68 43 00 00 00       	pushq  $0x43
  40346b:	e9 b0 fb ff ff       	jmpq   403020 <.plt>

0000000000403470 <_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev@plt>:
  403470:	ff 25 c2 3d 01 00    	jmpq   *0x13dc2(%rip)        # 417238 <_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev@GLIBCXX_3.4>
  403476:	68 44 00 00 00       	pushq  $0x44
  40347b:	e9 a0 fb ff ff       	jmpq   403020 <.plt>

0000000000403480 <omp_get_thread_num@plt>:
  403480:	ff 25 ba 3d 01 00    	jmpq   *0x13dba(%rip)        # 417240 <omp_get_thread_num@OMP_1.0>
  403486:	68 45 00 00 00       	pushq  $0x45
  40348b:	e9 90 fb ff ff       	jmpq   403020 <.plt>

0000000000403490 <_ZNSo9_M_insertIdEERSoT_@plt>:
  403490:	ff 25 b2 3d 01 00    	jmpq   *0x13db2(%rip)        # 417248 <_ZNSo9_M_insertIdEERSoT_@GLIBCXX_3.4.9>
  403496:	68 46 00 00 00       	pushq  $0x46
  40349b:	e9 80 fb ff ff       	jmpq   403020 <.plt>

00000000004034a0 <memmove@plt>:
  4034a0:	ff 25 aa 3d 01 00    	jmpq   *0x13daa(%rip)        # 417250 <memmove@GLIBC_2.2.5>
  4034a6:	68 47 00 00 00       	pushq  $0x47
  4034ab:	e9 70 fb ff ff       	jmpq   403020 <.plt>

00000000004034b0 <__cxa_end_catch@plt>:
  4034b0:	ff 25 a2 3d 01 00    	jmpq   *0x13da2(%rip)        # 417258 <__cxa_end_catch@CXXABI_1.3>
  4034b6:	68 48 00 00 00       	pushq  $0x48
  4034bb:	e9 60 fb ff ff       	jmpq   403020 <.plt>

00000000004034c0 <__gxx_personality_v0@plt>:
  4034c0:	ff 25 9a 3d 01 00    	jmpq   *0x13d9a(%rip)        # 417260 <__gxx_personality_v0@CXXABI_1.3>
  4034c6:	68 49 00 00 00       	pushq  $0x49
  4034cb:	e9 50 fb ff ff       	jmpq   403020 <.plt>

00000000004034d0 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt>:
  4034d0:	ff 25 92 3d 01 00    	jmpq   *0x13d92(%rip)        # 417268 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@GLIBCXX_3.4>
  4034d6:	68 4a 00 00 00       	pushq  $0x4a
  4034db:	e9 40 fb ff ff       	jmpq   403020 <.plt>

00000000004034e0 <__cxa_throw@plt>:
  4034e0:	ff 25 8a 3d 01 00    	jmpq   *0x13d8a(%rip)        # 417270 <__cxa_throw@CXXABI_1.3>
  4034e6:	68 4b 00 00 00       	pushq  $0x4b
  4034eb:	e9 30 fb ff ff       	jmpq   403020 <.plt>

00000000004034f0 <_ZNSolsEi@plt>:
  4034f0:	ff 25 82 3d 01 00    	jmpq   *0x13d82(%rip)        # 417278 <_ZNSolsEi@GLIBCXX_3.4>
  4034f6:	68 4c 00 00 00       	pushq  $0x4c
  4034fb:	e9 20 fb ff ff       	jmpq   403020 <.plt>

0000000000403500 <_Unwind_Resume@plt>:
  403500:	ff 25 7a 3d 01 00    	jmpq   *0x13d7a(%rip)        # 417280 <_Unwind_Resume@GCC_3.0>
  403506:	68 4d 00 00 00       	pushq  $0x4d
  40350b:	e9 10 fb ff ff       	jmpq   403020 <.plt>

0000000000403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>:
  403510:	ff 25 72 3d 01 00    	jmpq   *0x13d72(%rip)        # 417288 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@GLIBCXX_3.4.21>
  403516:	68 4e 00 00 00       	pushq  $0x4e
  40351b:	e9 00 fb ff ff       	jmpq   403020 <.plt>

0000000000403520 <GOMP_barrier@plt>:
  403520:	ff 25 6a 3d 01 00    	jmpq   *0x13d6a(%rip)        # 417290 <GOMP_barrier@GOMP_1.0>
  403526:	68 4f 00 00 00       	pushq  $0x4f
  40352b:	e9 f0 fa ff ff       	jmpq   403020 <.plt>

0000000000403530 <_ZSt7getlineIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EES4_@plt>:
  403530:	ff 25 62 3d 01 00    	jmpq   *0x13d62(%rip)        # 417298 <_ZSt7getlineIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EES4_@GLIBCXX_3.4.21>
  403536:	68 50 00 00 00       	pushq  $0x50
  40353b:	e9 e0 fa ff ff       	jmpq   403020 <.plt>

0000000000403540 <_ZNSt12__basic_fileIcED1Ev@plt>:
  403540:	ff 25 5a 3d 01 00    	jmpq   *0x13d5a(%rip)        # 4172a0 <_ZNSt12__basic_fileIcED1Ev@GLIBCXX_3.4>
  403546:	68 51 00 00 00       	pushq  $0x51
  40354b:	e9 d0 fa ff ff       	jmpq   403020 <.plt>

0000000000403550 <omp_get_num_threads@plt>:
  403550:	ff 25 52 3d 01 00    	jmpq   *0x13d52(%rip)        # 4172a8 <omp_get_num_threads@OMP_1.0>
  403556:	68 52 00 00 00       	pushq  $0x52
  40355b:	e9 c0 fa ff ff       	jmpq   403020 <.plt>

0000000000403560 <_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_@plt>:
  403560:	ff 25 4a 3d 01 00    	jmpq   *0x13d4a(%rip)        # 4172b0 <_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_@GLIBCXX_3.4.26>
  403566:	68 53 00 00 00       	pushq  $0x53
  40356b:	e9 b0 fa ff ff       	jmpq   403020 <.plt>

0000000000403570 <close@plt>:
  403570:	ff 25 42 3d 01 00    	jmpq   *0x13d42(%rip)        # 4172b8 <close@GLIBC_2.2.5>
  403576:	68 54 00 00 00       	pushq  $0x54
  40357b:	e9 a0 fa ff ff       	jmpq   403020 <.plt>

0000000000403580 <_ZNSt8ios_base4InitD1Ev@plt>:
  403580:	ff 25 3a 3d 01 00    	jmpq   *0x13d3a(%rip)        # 4172c0 <_ZNSt8ios_base4InitD1Ev@GLIBCXX_3.4>
  403586:	68 55 00 00 00       	pushq  $0x55
  40358b:	e9 90 fa ff ff       	jmpq   403020 <.plt>

Disassembly of section .text:

0000000000403590 <_Z11alloc_bytesmb3Thp.cold>:
  403590:	bf 10 00 00 00       	mov    $0x10,%edi
  403595:	e8 d6 fb ff ff       	callq  403170 <__cxa_allocate_exception@plt>
  40359a:	48 89 c7             	mov    %rax,%rdi
  40359d:	be 13 30 41 00       	mov    $0x413013,%esi
  4035a2:	48 89 c5             	mov    %rax,%rbp
  4035a5:	e8 96 fb ff ff       	callq  403140 <_ZNSt13runtime_errorC1EPKc@plt>
  4035aa:	ba 10 33 40 00       	mov    $0x403310,%edx
  4035af:	be a0 6d 41 00       	mov    $0x416da0,%esi
  4035b4:	48 89 ef             	mov    %rbp,%rdi
  4035b7:	e8 24 ff ff ff       	callq  4034e0 <__cxa_throw@plt>
  4035bc:	49 89 c4             	mov    %rax,%r12
  4035bf:	48 89 ef             	mov    %rbp,%rdi
  4035c2:	c5 f8 77             	vzeroupper 
  4035c5:	e8 56 fc ff ff       	callq  403220 <__cxa_free_exception@plt>
  4035ca:	4c 89 e7             	mov    %r12,%rdi
  4035cd:	e8 2e ff ff ff       	callq  403500 <_Unwind_Resume@plt>

00000000004035d2 <_Z12anon_huge_kbv.cold>:
  4035d2:	48 8d 7c 24 70       	lea    0x70(%rsp),%rdi
  4035d7:	c5 f8 77             	vzeroupper 
  4035da:	e8 91 fe ff ff       	callq  403470 <_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev@plt>
  4035df:	48 8b 43 e8          	mov    -0x18(%rbx),%rax
  4035e3:	48 89 5c 24 60       	mov    %rbx,0x60(%rsp)
  4035e8:	48 8b 1d 91 37 01 00 	mov    0x13791(%rip),%rbx        # 416d80 <_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  4035ef:	48 89 5c 04 60       	mov    %rbx,0x60(%rsp,%rax,1)
  4035f4:	48 c7 44 24 68 00 00 	movq   $0x0,0x68(%rsp)
  4035fb:	00 00 
  4035fd:	48 8d bc 24 60 01 00 	lea    0x160(%rsp),%rdi
  403604:	00 
  403605:	48 c7 84 24 60 01 00 	movq   $0x416b90,0x160(%rsp)
  40360c:	00 90 6b 41 00 
  403611:	e8 ea fa ff ff       	callq  403100 <_ZNSt8ios_baseD2Ev@plt>
  403616:	4c 89 e7             	mov    %r12,%rdi
  403619:	e8 e2 fe ff ff       	callq  403500 <_Unwind_Resume@plt>
  40361e:	41 83 3c 24 00       	cmpl   $0x0,(%r12)
  403623:	75 08                	jne    40362d <_Z12anon_huge_kbv.cold+0x5b>
  403625:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  403629:	41 89 04 24          	mov    %eax,(%r12)
  40362d:	48 8b 7c 24 40       	mov    0x40(%rsp),%rdi
  403632:	48 8d 44 24 50       	lea    0x50(%rsp),%rax
  403637:	48 39 c7             	cmp    %rax,%rdi
  40363a:	74 50                	je     40368c <_Z12anon_huge_kbv.cold+0xba>
  40363c:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
  403641:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403645:	c5 f8 77             	vzeroupper 
  403648:	e8 b3 fc ff ff       	callq  403300 <_ZdlPvm@plt>
  40364d:	49 89 dc             	mov    %rbx,%r12
  403650:	48 8b 7c 24 20       	mov    0x20(%rsp),%rdi
  403655:	4c 39 ef             	cmp    %r13,%rdi
  403658:	74 0e                	je     403668 <_Z12anon_huge_kbv.cold+0x96>
  40365a:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
  40365f:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403663:	e8 98 fc ff ff       	callq  403300 <_ZdlPvm@plt>
  403668:	48 8d 7c 24 60       	lea    0x60(%rsp),%rdi
  40366d:	e8 1e fa ff ff       	callq  403090 <_ZNSt14basic_ifstreamIcSt11char_traitsIcEED1Ev@plt>
  403672:	4c 89 e7             	mov    %r12,%rdi
  403675:	e8 86 fe ff ff       	callq  403500 <_Unwind_Resume@plt>
  40367a:	c5 f8 77             	vzeroupper 
  40367d:	e8 ce fa ff ff       	callq  403150 <__cxa_begin_catch@plt>
  403682:	e8 29 fe ff ff       	callq  4034b0 <__cxa_end_catch@plt>
  403687:	e9 13 96 00 00       	jmpq   40cc9f <_Z12anon_huge_kbv+0x1ef>
  40368c:	c5 f8 77             	vzeroupper 
  40368f:	eb bc                	jmp    40364d <_Z12anon_huge_kbv.cold+0x7b>

0000000000403691 <_Z6windowid.cold>:
  403691:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  403696:	83 38 00             	cmpl   $0x0,(%rax)
  403699:	75 03                	jne    40369e <_Z6windowid.cold+0xd>
  40369b:	44 89 28             	mov    %r13d,(%rax)
  40369e:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  4036a5:	00 
  4036a6:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  4036ad:	00 
  4036ae:	48 39 c7             	cmp    %rax,%rdi
  4036b1:	0f 84 30 01 00 00    	je     4037e7 <_Z6windowid.cold+0x156>
  4036b7:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  4036be:	00 
  4036bf:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4036c3:	c5 f8 77             	vzeroupper 
  4036c6:	e8 35 fc ff ff       	callq  403300 <_ZdlPvm@plt>
  4036cb:	48 8d bc 24 f0 00 00 	lea    0xf0(%rsp),%rdi
  4036d2:	00 
  4036d3:	e8 28 c5 00 00       	callq  40fc00 <_ZNSt10filesystem7__cxx114pathD1Ev>
  4036d8:	48 89 df             	mov    %rbx,%rdi
  4036db:	e8 20 fe ff ff       	callq  403500 <_Unwind_Resume@plt>
  4036e0:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  4036e7:	00 
  4036e8:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  4036ef:	00 
  4036f0:	48 39 c7             	cmp    %rax,%rdi
  4036f3:	0f 84 3b 01 00 00    	je     403834 <_Z6windowid.cold+0x1a3>
  4036f9:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  403700:	00 
  403701:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403705:	c5 f8 77             	vzeroupper 
  403708:	e8 f3 fb ff ff       	callq  403300 <_ZdlPvm@plt>
  40370d:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  403714:	00 
  403715:	e8 e6 c4 00 00       	callq  40fc00 <_ZNSt10filesystem7__cxx114pathD1Ev>
  40371a:	48 8b bc 24 d0 00 00 	mov    0xd0(%rsp),%rdi
  403721:	00 
  403722:	4c 39 ff             	cmp    %r15,%rdi
  403725:	75 5c                	jne    403783 <_Z6windowid.cold+0xf2>
  403727:	48 8d bc 24 20 01 00 	lea    0x120(%rsp),%rdi
  40372e:	00 
  40372f:	e8 cc c4 00 00       	callq  40fc00 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403734:	48 8b 7c 24 70       	mov    0x70(%rsp),%rdi
  403739:	48 8d 84 24 80 00 00 	lea    0x80(%rsp),%rax
  403740:	00 
  403741:	48 39 c7             	cmp    %rax,%rdi
  403744:	74 85                	je     4036cb <_Z6windowid.cold+0x3a>
  403746:	48 8b 84 24 80 00 00 	mov    0x80(%rsp),%rax
  40374d:	00 
  40374e:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403752:	e8 a9 fb ff ff       	callq  403300 <_ZdlPvm@plt>
  403757:	e9 6f ff ff ff       	jmpq   4036cb <_Z6windowid.cold+0x3a>
  40375c:	48 8b bc 24 d0 00 00 	mov    0xd0(%rsp),%rdi
  403763:	00 
  403764:	4c 39 ff             	cmp    %r15,%rdi
  403767:	0f 84 82 00 00 00    	je     4037ef <_Z6windowid.cold+0x15e>
  40376d:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  403774:	00 
  403775:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403779:	c5 f8 77             	vzeroupper 
  40377c:	e8 7f fb ff ff       	callq  403300 <_ZdlPvm@plt>
  403781:	eb a4                	jmp    403727 <_Z6windowid.cold+0x96>
  403783:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  40378a:	00 
  40378b:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40378f:	e8 6c fb ff ff       	callq  403300 <_ZdlPvm@plt>
  403794:	eb 91                	jmp    403727 <_Z6windowid.cold+0x96>
  403796:	48 8b b4 24 a0 01 00 	mov    0x1a0(%rsp),%rsi
  40379d:	00 
  40379e:	48 85 f6             	test   %rsi,%rsi
  4037a1:	74 3f                	je     4037e2 <_Z6windowid.cold+0x151>
  4037a3:	48 8d bc 24 a0 01 00 	lea    0x1a0(%rsp),%rdi
  4037aa:	00 
  4037ab:	c5 f8 77             	vzeroupper 
  4037ae:	e8 ed f8 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  4037b3:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  4037ba:	00 
  4037bb:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  4037c2:	00 
  4037c3:	48 39 c7             	cmp    %rax,%rdi
  4037c6:	0f 84 4e ff ff ff    	je     40371a <_Z6windowid.cold+0x89>
  4037cc:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  4037d3:	00 
  4037d4:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4037d8:	e8 23 fb ff ff       	callq  403300 <_ZdlPvm@plt>
  4037dd:	e9 38 ff ff ff       	jmpq   40371a <_Z6windowid.cold+0x89>
  4037e2:	c5 f8 77             	vzeroupper 
  4037e5:	eb cc                	jmp    4037b3 <_Z6windowid.cold+0x122>
  4037e7:	c5 f8 77             	vzeroupper 
  4037ea:	e9 dc fe ff ff       	jmpq   4036cb <_Z6windowid.cold+0x3a>
  4037ef:	c5 f8 77             	vzeroupper 
  4037f2:	e9 30 ff ff ff       	jmpq   403727 <_Z6windowid.cold+0x96>
  4037f7:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  4037fc:	83 38 00             	cmpl   $0x0,(%rax)
  4037ff:	75 02                	jne    403803 <_Z6windowid.cold+0x172>
  403801:	89 18                	mov    %ebx,(%rax)
  403803:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  40380a:	00 
  40380b:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  403812:	00 
  403813:	48 39 c7             	cmp    %rax,%rdi
  403816:	74 24                	je     40383c <_Z6windowid.cold+0x1ab>
  403818:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  40381f:	00 
  403820:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403824:	c5 f8 77             	vzeroupper 
  403827:	e8 d4 fa ff ff       	callq  403300 <_ZdlPvm@plt>
  40382c:	4c 89 e3             	mov    %r12,%rbx
  40382f:	e9 97 fe ff ff       	jmpq   4036cb <_Z6windowid.cold+0x3a>
  403834:	c5 f8 77             	vzeroupper 
  403837:	e9 d1 fe ff ff       	jmpq   40370d <_Z6windowid.cold+0x7c>
  40383c:	c5 f8 77             	vzeroupper 
  40383f:	eb eb                	jmp    40382c <_Z6windowid.cold+0x19b>
  403841:	48 8d bc 24 88 01 00 	lea    0x188(%rsp),%rdi
  403848:	00 
  403849:	c5 f8 77             	vzeroupper 
  40384c:	e8 1f fc ff ff       	callq  403470 <_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev@plt>
  403851:	48 8b 05 d0 33 01 00 	mov    0x133d0(%rip),%rax        # 416c28 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x8>
  403858:	48 8b 0d d1 33 01 00 	mov    0x133d1(%rip),%rcx        # 416c30 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  40385f:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  403866:	00 
  403867:	48 8b 40 e8          	mov    -0x18(%rax),%rax
  40386b:	48 89 8c 04 80 01 00 	mov    %rcx,0x180(%rsp,%rax,1)
  403872:	00 
  403873:	48 8d bc 24 78 02 00 	lea    0x278(%rsp),%rdi
  40387a:	00 
  40387b:	48 c7 84 24 78 02 00 	movq   $0x416b90,0x278(%rsp)
  403882:	00 90 6b 41 00 
  403887:	e8 74 f8 ff ff       	callq  403100 <_ZNSt8ios_baseD2Ev@plt>
  40388c:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  403891:	e8 6a c3 00 00       	callq  40fc00 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403896:	48 8d bc 24 20 01 00 	lea    0x120(%rsp),%rdi
  40389d:	00 
  40389e:	e8 5d c3 00 00       	callq  40fc00 <_ZNSt10filesystem7__cxx114pathD1Ev>
  4038a3:	48 8b bc 24 d0 00 00 	mov    0xd0(%rsp),%rdi
  4038aa:	00 
  4038ab:	4c 39 ff             	cmp    %r15,%rdi
  4038ae:	74 11                	je     4038c1 <_Z6windowid.cold+0x230>
  4038b0:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  4038b7:	00 
  4038b8:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4038bc:	e8 3f fa ff ff       	callq  403300 <_ZdlPvm@plt>
  4038c1:	48 8b bc 24 90 00 00 	mov    0x90(%rsp),%rdi
  4038c8:	00 
  4038c9:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  4038d0:	00 
  4038d1:	48 39 c7             	cmp    %rax,%rdi
  4038d4:	74 11                	je     4038e7 <_Z6windowid.cold+0x256>
  4038d6:	48 8b 84 24 a0 00 00 	mov    0xa0(%rsp),%rax
  4038dd:	00 
  4038de:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4038e2:	e8 19 fa ff ff       	callq  403300 <_ZdlPvm@plt>
  4038e7:	48 8b bc 24 b0 00 00 	mov    0xb0(%rsp),%rdi
  4038ee:	00 
  4038ef:	48 8d 84 24 c0 00 00 	lea    0xc0(%rsp),%rax
  4038f6:	00 
  4038f7:	48 39 c7             	cmp    %rax,%rdi
  4038fa:	0f 84 34 fe ff ff    	je     403734 <_Z6windowid.cold+0xa3>
  403900:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
  403907:	00 
  403908:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40390c:	e8 ef f9 ff ff       	callq  403300 <_ZdlPvm@plt>
  403911:	e9 1e fe ff ff       	jmpq   403734 <_Z6windowid.cold+0xa3>
  403916:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40391d:	00 
  40391e:	c5 f8 77             	vzeroupper 
  403921:	e8 fa fa ff ff       	callq  403420 <_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev@plt>
  403926:	e9 61 ff ff ff       	jmpq   40388c <_Z6windowid.cold+0x1fb>
  40392b:	48 8b b4 24 10 01 00 	mov    0x110(%rsp),%rsi
  403932:	00 
  403933:	48 85 f6             	test   %rsi,%rsi
  403936:	74 3e                	je     403976 <_Z6windowid.cold+0x2e5>
  403938:	48 8d bc 24 10 01 00 	lea    0x110(%rsp),%rdi
  40393f:	00 
  403940:	c5 f8 77             	vzeroupper 
  403943:	e8 58 f7 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  403948:	48 8b bc 24 f0 00 00 	mov    0xf0(%rsp),%rdi
  40394f:	00 
  403950:	48 8d 84 24 00 01 00 	lea    0x100(%rsp),%rax
  403957:	00 
  403958:	48 39 c7             	cmp    %rax,%rdi
  40395b:	74 11                	je     40396e <_Z6windowid.cold+0x2dd>
  40395d:	48 8b 84 24 00 01 00 	mov    0x100(%rsp),%rax
  403964:	00 
  403965:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403969:	e8 92 f9 ff ff       	callq  403300 <_ZdlPvm@plt>
  40396e:	4c 89 e7             	mov    %r12,%rdi
  403971:	e8 8a fb ff ff       	callq  403500 <_Unwind_Resume@plt>
  403976:	c5 f8 77             	vzeroupper 
  403979:	eb cd                	jmp    403948 <_Z6windowid.cold+0x2b7>
  40397b:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  403982:	00 
  403983:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40398a:	00 
  40398b:	48 39 c7             	cmp    %rax,%rdi
  40398e:	74 19                	je     4039a9 <_Z6windowid.cold+0x318>
  403990:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  403997:	00 
  403998:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40399c:	c5 f8 77             	vzeroupper 
  40399f:	e8 5c f9 ff ff       	callq  403300 <_ZdlPvm@plt>
  4039a4:	e9 22 fd ff ff       	jmpq   4036cb <_Z6windowid.cold+0x3a>
  4039a9:	c5 f8 77             	vzeroupper 
  4039ac:	e9 1a fd ff ff       	jmpq   4036cb <_Z6windowid.cold+0x3a>
  4039b1:	48 8d bc 24 88 01 00 	lea    0x188(%rsp),%rdi
  4039b8:	00 
  4039b9:	c5 f8 77             	vzeroupper 
  4039bc:	e8 af fa ff ff       	callq  403470 <_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev@plt>
  4039c1:	48 8b 05 60 32 01 00 	mov    0x13260(%rip),%rax        # 416c28 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x8>
  4039c8:	48 8b 0d 61 32 01 00 	mov    0x13261(%rip),%rcx        # 416c30 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  4039cf:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  4039d6:	00 
  4039d7:	48 8b 40 e8          	mov    -0x18(%rax),%rax
  4039db:	48 89 8c 04 80 01 00 	mov    %rcx,0x180(%rsp,%rax,1)
  4039e2:	00 
  4039e3:	48 8d bc 24 78 02 00 	lea    0x278(%rsp),%rdi
  4039ea:	00 
  4039eb:	48 c7 84 24 78 02 00 	movq   $0x416b90,0x278(%rsp)
  4039f2:	00 90 6b 41 00 
  4039f7:	e8 04 f7 ff ff       	callq  403100 <_ZNSt8ios_baseD2Ev@plt>
  4039fc:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  403a01:	e8 fa c1 00 00       	callq  40fc00 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403a06:	e9 1c fd ff ff       	jmpq   403727 <_Z6windowid.cold+0x96>
  403a0b:	c5 f8 77             	vzeroupper 
  403a0e:	e8 3d f7 ff ff       	callq  403150 <__cxa_begin_catch@plt>
  403a13:	e8 98 fa ff ff       	callq  4034b0 <__cxa_end_catch@plt>
  403a18:	e9 7a aa 00 00       	jmpq   40e497 <_Z6windowid+0x15d7>
  403a1d:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  403a22:	c5 f8 77             	vzeroupper 
  403a25:	e8 d6 c1 00 00       	callq  40fc00 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403a2a:	e9 de fc ff ff       	jmpq   40370d <_Z6windowid.cold+0x7c>
  403a2f:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  403a36:	00 
  403a37:	c5 f8 77             	vzeroupper 
  403a3a:	e8 e1 f9 ff ff       	callq  403420 <_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev@plt>
  403a3f:	eb bb                	jmp    4039fc <_Z6windowid.cold+0x36b>
  403a41:	48 8b bc 24 90 00 00 	mov    0x90(%rsp),%rdi
  403a48:	00 
  403a49:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  403a50:	00 
  403a51:	48 39 c7             	cmp    %rax,%rdi
  403a54:	74 65                	je     403abb <_Z6windowid.cold+0x42a>
  403a56:	48 8b 84 24 a0 00 00 	mov    0xa0(%rsp),%rax
  403a5d:	00 
  403a5e:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403a62:	c5 f8 77             	vzeroupper 
  403a65:	e8 96 f8 ff ff       	callq  403300 <_ZdlPvm@plt>
  403a6a:	e9 78 fe ff ff       	jmpq   4038e7 <_Z6windowid.cold+0x256>
  403a6f:	48 8b b4 24 40 01 00 	mov    0x140(%rsp),%rsi
  403a76:	00 
  403a77:	48 85 f6             	test   %rsi,%rsi
  403a7a:	74 47                	je     403ac3 <_Z6windowid.cold+0x432>
  403a7c:	48 8d bc 24 40 01 00 	lea    0x140(%rsp),%rdi
  403a83:	00 
  403a84:	c5 f8 77             	vzeroupper 
  403a87:	e8 14 f6 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  403a8c:	48 8b bc 24 20 01 00 	mov    0x120(%rsp),%rdi
  403a93:	00 
  403a94:	48 8d 84 24 30 01 00 	lea    0x130(%rsp),%rax
  403a9b:	00 
  403a9c:	48 39 c7             	cmp    %rax,%rdi
  403a9f:	0f 84 fe fd ff ff    	je     4038a3 <_Z6windowid.cold+0x212>
  403aa5:	48 8b 84 24 30 01 00 	mov    0x130(%rsp),%rax
  403aac:	00 
  403aad:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403ab1:	e8 4a f8 ff ff       	callq  403300 <_ZdlPvm@plt>
  403ab6:	e9 e8 fd ff ff       	jmpq   4038a3 <_Z6windowid.cold+0x212>
  403abb:	c5 f8 77             	vzeroupper 
  403abe:	e9 24 fe ff ff       	jmpq   4038e7 <_Z6windowid.cold+0x256>
  403ac3:	c5 f8 77             	vzeroupper 
  403ac6:	eb c4                	jmp    403a8c <_Z6windowid.cold+0x3fb>
  403ac8:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  403acd:	c5 f8 77             	vzeroupper 
  403ad0:	e8 2b c1 00 00       	callq  40fc00 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403ad5:	e9 bc fd ff ff       	jmpq   403896 <_Z6windowid.cold+0x205>
  403ada:	48 8b bc 24 90 00 00 	mov    0x90(%rsp),%rdi
  403ae1:	00 
  403ae2:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  403ae9:	00 
  403aea:	48 39 c7             	cmp    %rax,%rdi
  403aed:	74 71                	je     403b60 <_Z6windowid.cold+0x4cf>
  403aef:	48 8b 84 24 a0 00 00 	mov    0xa0(%rsp),%rax
  403af6:	00 
  403af7:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403afb:	c5 f8 77             	vzeroupper 
  403afe:	e8 fd f7 ff ff       	callq  403300 <_ZdlPvm@plt>
  403b03:	48 8b bc 24 b0 00 00 	mov    0xb0(%rsp),%rdi
  403b0a:	00 
  403b0b:	48 8d 84 24 c0 00 00 	lea    0xc0(%rsp),%rax
  403b12:	00 
  403b13:	48 39 c7             	cmp    %rax,%rdi
  403b16:	0f 84 0b fc ff ff    	je     403727 <_Z6windowid.cold+0x96>
  403b1c:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
  403b23:	00 
  403b24:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403b28:	e8 d3 f7 ff ff       	callq  403300 <_ZdlPvm@plt>
  403b2d:	e9 f5 fb ff ff       	jmpq   403727 <_Z6windowid.cold+0x96>
  403b32:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  403b39:	00 
  403b3a:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  403b41:	00 
  403b42:	48 39 c7             	cmp    %rax,%rdi
  403b45:	74 1e                	je     403b65 <_Z6windowid.cold+0x4d4>
  403b47:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  403b4e:	00 
  403b4f:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403b53:	c5 f8 77             	vzeroupper 
  403b56:	e8 a5 f7 ff ff       	callq  403300 <_ZdlPvm@plt>
  403b5b:	e9 36 fd ff ff       	jmpq   403896 <_Z6windowid.cold+0x205>
  403b60:	c5 f8 77             	vzeroupper 
  403b63:	eb 9e                	jmp    403b03 <_Z6windowid.cold+0x472>
  403b65:	c5 f8 77             	vzeroupper 
  403b68:	e9 29 fd ff ff       	jmpq   403896 <_Z6windowid.cold+0x205>
  403b6d:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  403b74:	00 
  403b75:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  403b7c:	00 
  403b7d:	48 39 c7             	cmp    %rax,%rdi
  403b80:	0f 84 e5 02 00 00    	je     403e6b <_Z6windowid.cold+0x7da>
  403b86:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  403b8d:	00 
  403b8e:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403b92:	c5 f8 77             	vzeroupper 
  403b95:	e8 66 f7 ff ff       	callq  403300 <_ZdlPvm@plt>
  403b9a:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  403b9f:	e8 5c c0 00 00       	callq  40fc00 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403ba4:	48 8b bc 24 d0 00 00 	mov    0xd0(%rsp),%rdi
  403bab:	00 
  403bac:	4c 39 ff             	cmp    %r15,%rdi
  403baf:	74 11                	je     403bc2 <_Z6windowid.cold+0x531>
  403bb1:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  403bb8:	00 
  403bb9:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403bbd:	e8 3e f7 ff ff       	callq  403300 <_ZdlPvm@plt>
  403bc2:	48 8b bc 24 90 00 00 	mov    0x90(%rsp),%rdi
  403bc9:	00 
  403bca:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  403bd1:	00 
  403bd2:	48 39 c7             	cmp    %rax,%rdi
  403bd5:	0f 84 28 ff ff ff    	je     403b03 <_Z6windowid.cold+0x472>
  403bdb:	48 8b 84 24 a0 00 00 	mov    0xa0(%rsp),%rax
  403be2:	00 
  403be3:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403be7:	e8 14 f7 ff ff       	callq  403300 <_ZdlPvm@plt>
  403bec:	e9 12 ff ff ff       	jmpq   403b03 <_Z6windowid.cold+0x472>
  403bf1:	48 8b b4 24 70 01 00 	mov    0x170(%rsp),%rsi
  403bf8:	00 
  403bf9:	48 85 f6             	test   %rsi,%rsi
  403bfc:	0f 84 8b 00 00 00    	je     403c8d <_Z6windowid.cold+0x5fc>
  403c02:	48 8d bc 24 70 01 00 	lea    0x170(%rsp),%rdi
  403c09:	00 
  403c0a:	c5 f8 77             	vzeroupper 
  403c0d:	e8 8e f4 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  403c12:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  403c19:	00 
  403c1a:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  403c21:	00 
  403c22:	48 39 c7             	cmp    %rax,%rdi
  403c25:	0f 84 79 ff ff ff    	je     403ba4 <_Z6windowid.cold+0x513>
  403c2b:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  403c32:	00 
  403c33:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403c37:	e8 c4 f6 ff ff       	callq  403300 <_ZdlPvm@plt>
  403c3c:	e9 63 ff ff ff       	jmpq   403ba4 <_Z6windowid.cold+0x513>
  403c41:	48 8d bc 24 20 01 00 	lea    0x120(%rsp),%rdi
  403c48:	00 
  403c49:	c5 f8 77             	vzeroupper 
  403c4c:	e8 af bf 00 00       	callq  40fc00 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403c51:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  403c58:	00 
  403c59:	e8 a2 bf 00 00       	callq  40fc00 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403c5e:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  403c65:	00 
  403c66:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  403c6d:	00 
  403c6e:	48 39 c7             	cmp    %rax,%rdi
  403c71:	0f 84 bd fa ff ff    	je     403734 <_Z6windowid.cold+0xa3>
  403c77:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  403c7e:	00 
  403c7f:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403c83:	e8 78 f6 ff ff       	callq  403300 <_ZdlPvm@plt>
  403c88:	e9 a7 fa ff ff       	jmpq   403734 <_Z6windowid.cold+0xa3>
  403c8d:	c5 f8 77             	vzeroupper 
  403c90:	eb 80                	jmp    403c12 <_Z6windowid.cold+0x581>
  403c92:	48 89 c3             	mov    %rax,%rbx
  403c95:	c5 f8 77             	vzeroupper 
  403c98:	e9 8a fa ff ff       	jmpq   403727 <_Z6windowid.cold+0x96>
  403c9d:	bf 10 00 00 00       	mov    $0x10,%edi
  403ca2:	e8 c9 f4 ff ff       	callq  403170 <__cxa_allocate_exception@plt>
  403ca7:	48 89 c7             	mov    %rax,%rdi
  403caa:	be 8e 30 41 00       	mov    $0x41308e,%esi
  403caf:	49 89 c4             	mov    %rax,%r12
  403cb2:	e8 89 f4 ff ff       	callq  403140 <_ZNSt13runtime_errorC1EPKc@plt>
  403cb7:	ba 10 33 40 00       	mov    $0x403310,%edx
  403cbc:	be a0 6d 41 00       	mov    $0x416da0,%esi
  403cc1:	4c 89 e7             	mov    %r12,%rdi
  403cc4:	e8 17 f8 ff ff       	callq  4034e0 <__cxa_throw@plt>
  403cc9:	48 89 c3             	mov    %rax,%rbx
  403ccc:	4c 89 e7             	mov    %r12,%rdi
  403ccf:	c5 f8 77             	vzeroupper 
  403cd2:	e8 49 f5 ff ff       	callq  403220 <__cxa_free_exception@plt>
  403cd7:	e9 4b fa ff ff       	jmpq   403727 <_Z6windowid.cold+0x96>
  403cdc:	48 8d bc 24 90 01 00 	lea    0x190(%rsp),%rdi
  403ce3:	00 
  403ce4:	c5 f8 77             	vzeroupper 
  403ce7:	e8 84 f7 ff ff       	callq  403470 <_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev@plt>
  403cec:	4c 89 e8             	mov    %r13,%rax
  403cef:	48 8b 53 e8          	mov    -0x18(%rbx),%rdx
  403cf3:	48 89 9c 24 80 01 00 	mov    %rbx,0x180(%rsp)
  403cfa:	00 
  403cfb:	4c 89 a4 14 80 01 00 	mov    %r12,0x180(%rsp,%rdx,1)
  403d02:	00 
  403d03:	48 c7 84 24 88 01 00 	movq   $0x0,0x188(%rsp)
  403d0a:	00 00 00 00 00 
  403d0f:	48 89 c3             	mov    %rax,%rbx
  403d12:	48 8d bc 24 80 02 00 	lea    0x280(%rsp),%rdi
  403d19:	00 
  403d1a:	48 c7 84 24 80 02 00 	movq   $0x416b90,0x280(%rsp)
  403d21:	00 90 6b 41 00 
  403d26:	e8 d5 f3 ff ff       	callq  403100 <_ZNSt8ios_baseD2Ev@plt>
  403d2b:	e9 f7 f9 ff ff       	jmpq   403727 <_Z6windowid.cold+0x96>
  403d30:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  403d37:	00 
  403d38:	c5 f8 77             	vzeroupper 
  403d3b:	e8 50 f3 ff ff       	callq  403090 <_ZNSt14basic_ifstreamIcSt11char_traitsIcEED1Ev@plt>
  403d40:	e9 e2 f9 ff ff       	jmpq   403727 <_Z6windowid.cold+0x96>
  403d45:	c5 f8 77             	vzeroupper 
  403d48:	e8 03 f4 ff ff       	callq  403150 <__cxa_begin_catch@plt>
  403d4d:	e8 5e f7 ff ff       	callq  4034b0 <__cxa_end_catch@plt>
  403d52:	e9 ef ab 00 00       	jmpq   40e946 <_Z6windowid+0x1a86>
  403d57:	c5 f8 77             	vzeroupper 
  403d5a:	e8 f1 f3 ff ff       	callq  403150 <__cxa_begin_catch@plt>
  403d5f:	e8 4c f7 ff ff       	callq  4034b0 <__cxa_end_catch@plt>
  403d64:	e9 43 9b 00 00       	jmpq   40d8ac <_Z6windowid+0x9ec>
  403d69:	48 8b bc 24 20 01 00 	mov    0x120(%rsp),%rdi
  403d70:	00 
  403d71:	48 8d 84 24 30 01 00 	lea    0x130(%rsp),%rax
  403d78:	00 
  403d79:	48 39 c7             	cmp    %rax,%rdi
  403d7c:	74 69                	je     403de7 <_Z6windowid.cold+0x756>
  403d7e:	48 8b 84 24 30 01 00 	mov    0x130(%rsp),%rax
  403d85:	00 
  403d86:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403d8a:	c5 f8 77             	vzeroupper 
  403d8d:	e8 6e f5 ff ff       	callq  403300 <_ZdlPvm@plt>
  403d92:	e9 ba fe ff ff       	jmpq   403c51 <_Z6windowid.cold+0x5c0>
  403d97:	48 8b b4 24 a0 01 00 	mov    0x1a0(%rsp),%rsi
  403d9e:	00 
  403d9f:	48 85 f6             	test   %rsi,%rsi
  403da2:	0f 84 cb 00 00 00    	je     403e73 <_Z6windowid.cold+0x7e2>
  403da8:	48 8d bc 24 a0 01 00 	lea    0x1a0(%rsp),%rdi
  403daf:	00 
  403db0:	c5 f8 77             	vzeroupper 
  403db3:	e8 e8 f2 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  403db8:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  403dbf:	00 
  403dc0:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  403dc7:	00 
  403dc8:	48 39 c7             	cmp    %rax,%rdi
  403dcb:	0f 84 8d fe ff ff    	je     403c5e <_Z6windowid.cold+0x5cd>
  403dd1:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  403dd8:	00 
  403dd9:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403ddd:	e8 1e f5 ff ff       	callq  403300 <_ZdlPvm@plt>
  403de2:	e9 77 fe ff ff       	jmpq   403c5e <_Z6windowid.cold+0x5cd>
  403de7:	c5 f8 77             	vzeroupper 
  403dea:	e9 62 fe ff ff       	jmpq   403c51 <_Z6windowid.cold+0x5c0>
  403def:	bf 10 00 00 00       	mov    $0x10,%edi
  403df4:	e8 77 f3 ff ff       	callq  403170 <__cxa_allocate_exception@plt>
  403df9:	48 89 c7             	mov    %rax,%rdi
  403dfc:	be b1 30 41 00       	mov    $0x4130b1,%esi
  403e01:	49 89 c4             	mov    %rax,%r12
  403e04:	e8 37 f3 ff ff       	callq  403140 <_ZNSt13runtime_errorC1EPKc@plt>
  403e09:	ba 10 33 40 00       	mov    $0x403310,%edx
  403e0e:	be a0 6d 41 00       	mov    $0x416da0,%esi
  403e13:	4c 89 e7             	mov    %r12,%rdi
  403e16:	e8 c5 f6 ff ff       	callq  4034e0 <__cxa_throw@plt>
  403e1b:	e9 a9 fe ff ff       	jmpq   403cc9 <_Z6windowid.cold+0x638>
  403e20:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  403e27:	00 
  403e28:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  403e2f:	00 
  403e30:	48 39 c7             	cmp    %rax,%rdi
  403e33:	74 2e                	je     403e63 <_Z6windowid.cold+0x7d2>
  403e35:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  403e3c:	00 
  403e3d:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403e41:	c5 f8 77             	vzeroupper 
  403e44:	e8 b7 f4 ff ff       	callq  403300 <_ZdlPvm@plt>
  403e49:	e9 e6 f8 ff ff       	jmpq   403734 <_Z6windowid.cold+0xa3>
  403e4e:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  403e55:	00 
  403e56:	c5 f8 77             	vzeroupper 
  403e59:	e8 a2 bd 00 00       	callq  40fc00 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403e5e:	e9 37 fd ff ff       	jmpq   403b9a <_Z6windowid.cold+0x509>
  403e63:	c5 f8 77             	vzeroupper 
  403e66:	e9 c9 f8 ff ff       	jmpq   403734 <_Z6windowid.cold+0xa3>
  403e6b:	c5 f8 77             	vzeroupper 
  403e6e:	e9 27 fd ff ff       	jmpq   403b9a <_Z6windowid.cold+0x509>
  403e73:	c5 f8 77             	vzeroupper 
  403e76:	e9 3d ff ff ff       	jmpq   403db8 <_Z6windowid.cold+0x727>

0000000000403e7b <main.cold>:
  403e7b:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  403e82:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  403e89:	48 39 c7             	cmp    %rax,%rdi
  403e8c:	0f 84 29 01 00 00    	je     403fbb <main.cold+0x140>
  403e92:	48 8b 85 10 f6 ff ff 	mov    -0x9f0(%rbp),%rax
  403e99:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403e9d:	c5 f8 77             	vzeroupper 
  403ea0:	e8 5b f4 ff ff       	callq  403300 <_ZdlPvm@plt>
  403ea5:	48 8b bd 50 f5 ff ff 	mov    -0xab0(%rbp),%rdi
  403eac:	4c 39 ef             	cmp    %r13,%rdi
  403eaf:	74 10                	je     403ec1 <main.cold+0x46>
  403eb1:	48 8b 85 60 f5 ff ff 	mov    -0xaa0(%rbp),%rax
  403eb8:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403ebc:	e8 3f f4 ff ff       	callq  403300 <_ZdlPvm@plt>
  403ec1:	48 8b bd f0 f3 ff ff 	mov    -0xc10(%rbp),%rdi
  403ec8:	48 8d 85 00 f4 ff ff 	lea    -0xc00(%rbp),%rax
  403ecf:	48 39 c7             	cmp    %rax,%rdi
  403ed2:	74 10                	je     403ee4 <main.cold+0x69>
  403ed4:	48 8b 85 00 f4 ff ff 	mov    -0xc00(%rbp),%rax
  403edb:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403edf:	e8 1c f4 ff ff       	callq  403300 <_ZdlPvm@plt>
  403ee4:	48 8b bd d0 f3 ff ff 	mov    -0xc30(%rbp),%rdi
  403eeb:	48 8d 85 e0 f3 ff ff 	lea    -0xc20(%rbp),%rax
  403ef2:	48 39 c7             	cmp    %rax,%rdi
  403ef5:	74 10                	je     403f07 <main.cold+0x8c>
  403ef7:	48 8b 85 e0 f3 ff ff 	mov    -0xc20(%rbp),%rax
  403efe:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403f02:	e8 f9 f3 ff ff       	callq  403300 <_ZdlPvm@plt>
  403f07:	4d 89 f4             	mov    %r14,%r12
  403f0a:	48 8b bd b0 f3 ff ff 	mov    -0xc50(%rbp),%rdi
  403f11:	48 8d 85 c0 f3 ff ff 	lea    -0xc40(%rbp),%rax
  403f18:	48 39 c7             	cmp    %rax,%rdi
  403f1b:	74 10                	je     403f2d <main.cold+0xb2>
  403f1d:	48 8b 85 c0 f3 ff ff 	mov    -0xc40(%rbp),%rax
  403f24:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403f28:	e8 d3 f3 ff ff       	callq  403300 <_ZdlPvm@plt>
  403f2d:	48 89 df             	mov    %rbx,%rdi
  403f30:	49 ff cc             	dec    %r12
  403f33:	0f 85 6e 04 00 00    	jne    4043a7 <main.cold+0x52c>
  403f39:	e8 12 f2 ff ff       	callq  403150 <__cxa_begin_catch@plt>
  403f3e:	48 89 c7             	mov    %rax,%rdi
  403f41:	48 8b 00             	mov    (%rax),%rax
  403f44:	ff 50 10             	callq  *0x10(%rax)
  403f47:	48 89 c6             	mov    %rax,%rsi
  403f4a:	bf 20 74 41 00       	mov    $0x417420,%edi
  403f4f:	e8 8c f3 ff ff       	callq  4032e0 <_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@plt>
  403f54:	48 89 c7             	mov    %rax,%rdi
  403f57:	ba 01 00 00 00       	mov    $0x1,%edx
  403f5c:	48 8d b5 00 f6 ff ff 	lea    -0xa00(%rbp),%rsi
  403f63:	c6 85 00 f6 ff ff 0a 	movb   $0xa,-0xa00(%rbp)
  403f6a:	e8 c1 f3 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  403f6f:	e8 3c f5 ff ff       	callq  4034b0 <__cxa_end_catch@plt>
  403f74:	41 bc 01 00 00 00    	mov    $0x1,%r12d
  403f7a:	e9 18 0d 00 00       	jmpq   404c97 <main+0x897>
  403f7f:	41 83 3c 24 00       	cmpl   $0x0,(%r12)
  403f84:	75 0a                	jne    403f90 <main.cold+0x115>
  403f86:	8b 85 e0 f1 ff ff    	mov    -0xe20(%rbp),%eax
  403f8c:	41 89 04 24          	mov    %eax,(%r12)
  403f90:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  403f97:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  403f9e:	48 39 c7             	cmp    %rax,%rdi
  403fa1:	74 20                	je     403fc3 <main.cold+0x148>
  403fa3:	48 8b 85 10 f6 ff ff 	mov    -0x9f0(%rbp),%rax
  403faa:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403fae:	c5 f8 77             	vzeroupper 
  403fb1:	e8 4a f3 ff ff       	callq  403300 <_ZdlPvm@plt>
  403fb6:	e9 ea fe ff ff       	jmpq   403ea5 <main.cold+0x2a>
  403fbb:	c5 f8 77             	vzeroupper 
  403fbe:	e9 e2 fe ff ff       	jmpq   403ea5 <main.cold+0x2a>
  403fc3:	c5 f8 77             	vzeroupper 
  403fc6:	e9 da fe ff ff       	jmpq   403ea5 <main.cold+0x2a>
  403fcb:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  403fd2:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  403fd9:	48 39 c7             	cmp    %rax,%rdi
  403fdc:	0f 84 7e 01 00 00    	je     404160 <main.cold+0x2e5>
  403fe2:	48 8b 85 10 f6 ff ff 	mov    -0x9f0(%rbp),%rax
  403fe9:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403fed:	c5 f8 77             	vzeroupper 
  403ff0:	e8 0b f3 ff ff       	callq  403300 <_ZdlPvm@plt>
  403ff5:	e9 ab fe ff ff       	jmpq   403ea5 <main.cold+0x2a>
  403ffa:	31 db                	xor    %ebx,%ebx
  403ffc:	c5 f8 77             	vzeroupper 
  403fff:	84 db                	test   %bl,%bl
  404001:	74 23                	je     404026 <main.cold+0x1ab>
  404003:	48 8b bd 70 f4 ff ff 	mov    -0xb90(%rbp),%rdi
  40400a:	48 8d 85 80 f4 ff ff 	lea    -0xb80(%rbp),%rax
  404011:	48 39 c7             	cmp    %rax,%rdi
  404014:	74 10                	je     404026 <main.cold+0x1ab>
  404016:	48 8b 85 80 f4 ff ff 	mov    -0xb80(%rbp),%rax
  40401d:	48 8d 70 01          	lea    0x1(%rax),%rsi
  404021:	e8 da f2 ff ff       	callq  403300 <_ZdlPvm@plt>
  404026:	4d 89 f4             	mov    %r14,%r12
  404029:	4c 89 eb             	mov    %r13,%rbx
  40402c:	48 8b bd 30 f4 ff ff 	mov    -0xbd0(%rbp),%rdi
  404033:	48 8d 85 40 f4 ff ff 	lea    -0xbc0(%rbp),%rax
  40403a:	48 39 c7             	cmp    %rax,%rdi
  40403d:	74 10                	je     40404f <main.cold+0x1d4>
  40403f:	48 8b 85 40 f4 ff ff 	mov    -0xbc0(%rbp),%rax
  404046:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40404a:	e8 b1 f2 ff ff       	callq  403300 <_ZdlPvm@plt>
  40404f:	48 8b bd 10 f4 ff ff 	mov    -0xbf0(%rbp),%rdi
  404056:	48 8d 85 20 f4 ff ff 	lea    -0xbe0(%rbp),%rax
  40405d:	48 39 c7             	cmp    %rax,%rdi
  404060:	74 10                	je     404072 <main.cold+0x1f7>
  404062:	48 8b 85 20 f4 ff ff 	mov    -0xbe0(%rbp),%rax
  404069:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40406d:	e8 8e f2 ff ff       	callq  403300 <_ZdlPvm@plt>
  404072:	48 8d bd 90 f3 ff ff 	lea    -0xc70(%rbp),%rdi
  404079:	4d 89 e5             	mov    %r12,%r13
  40407c:	e8 2f be 00 00       	callq  40feb0 <_ZN11PerfControlD1Ev>
  404081:	49 89 dc             	mov    %rbx,%r12
  404084:	48 8b bd 70 f3 ff ff 	mov    -0xc90(%rbp),%rdi
  40408b:	48 8b b5 80 f3 ff ff 	mov    -0xc80(%rbp),%rsi
  404092:	48 29 fe             	sub    %rdi,%rsi
  404095:	48 85 ff             	test   %rdi,%rdi
  404098:	74 05                	je     40409f <main.cold+0x224>
  40409a:	e8 61 f2 ff ff       	callq  403300 <_ZdlPvm@plt>
  40409f:	48 8b bd 50 f3 ff ff 	mov    -0xcb0(%rbp),%rdi
  4040a6:	48 8b b5 60 f3 ff ff 	mov    -0xca0(%rbp),%rsi
  4040ad:	48 29 fe             	sub    %rdi,%rsi
  4040b0:	48 85 ff             	test   %rdi,%rdi
  4040b3:	74 05                	je     4040ba <main.cold+0x23f>
  4040b5:	e8 46 f2 ff ff       	callq  403300 <_ZdlPvm@plt>
  4040ba:	48 8b bd 30 f3 ff ff 	mov    -0xcd0(%rbp),%rdi
  4040c1:	48 8b b5 40 f3 ff ff 	mov    -0xcc0(%rbp),%rsi
  4040c8:	48 29 fe             	sub    %rdi,%rsi
  4040cb:	48 85 ff             	test   %rdi,%rdi
  4040ce:	74 05                	je     4040d5 <main.cold+0x25a>
  4040d0:	e8 2b f2 ff ff       	callq  403300 <_ZdlPvm@plt>
  4040d5:	48 8b bd 10 f3 ff ff 	mov    -0xcf0(%rbp),%rdi
  4040dc:	48 8b b5 20 f3 ff ff 	mov    -0xce0(%rbp),%rsi
  4040e3:	48 29 fe             	sub    %rdi,%rsi
  4040e6:	48 85 ff             	test   %rdi,%rdi
  4040e9:	74 05                	je     4040f0 <main.cold+0x275>
  4040eb:	e8 10 f2 ff ff       	callq  403300 <_ZdlPvm@plt>
  4040f0:	4c 89 eb             	mov    %r13,%rbx
  4040f3:	4d 89 e6             	mov    %r12,%r14
  4040f6:	48 8b bd e8 f1 ff ff 	mov    -0xe18(%rbp),%rdi
  4040fd:	e8 1e c7 00 00       	callq  410820 <_ZNSt6vectorIS_IdSaIdEESaIS1_EED1Ev>
  404102:	48 8b bd d0 f2 ff ff 	mov    -0xd30(%rbp),%rdi
  404109:	48 8b b5 e0 f2 ff ff 	mov    -0xd20(%rbp),%rsi
  404110:	48 29 fe             	sub    %rdi,%rsi
  404113:	48 85 ff             	test   %rdi,%rdi
  404116:	74 05                	je     40411d <main.cold+0x2a2>
  404118:	e8 e3 f1 ff ff       	callq  403300 <_ZdlPvm@plt>
  40411d:	48 8b bd b0 f2 ff ff 	mov    -0xd50(%rbp),%rdi
  404124:	48 8b b5 c0 f2 ff ff 	mov    -0xd40(%rbp),%rsi
  40412b:	48 29 fe             	sub    %rdi,%rsi
  40412e:	48 85 ff             	test   %rdi,%rdi
  404131:	74 05                	je     404138 <main.cold+0x2bd>
  404133:	e8 c8 f1 ff ff       	callq  403300 <_ZdlPvm@plt>
  404138:	48 8b bd 90 f2 ff ff 	mov    -0xd70(%rbp),%rdi
  40413f:	48 8b b5 a0 f2 ff ff 	mov    -0xd60(%rbp),%rsi
  404146:	48 29 fe             	sub    %rdi,%rsi
  404149:	48 85 ff             	test   %rdi,%rdi
  40414c:	74 05                	je     404153 <main.cold+0x2d8>
  40414e:	e8 ad f1 ff ff       	callq  403300 <_ZdlPvm@plt>
  404153:	4c 89 ff             	mov    %r15,%rdi
  404156:	e8 d5 c3 00 00       	callq  410530 <_ZN8CountersD1Ev>
  40415b:	e9 61 fd ff ff       	jmpq   403ec1 <main.cold+0x46>
  404160:	c5 f8 77             	vzeroupper 
  404163:	e9 3d fd ff ff       	jmpq   403ea5 <main.cold+0x2a>
  404168:	84 db                	test   %bl,%bl
  40416a:	0f 84 27 02 00 00    	je     404397 <main.cold+0x51c>
  404170:	48 8b bd 90 f4 ff ff 	mov    -0xb70(%rbp),%rdi
  404177:	48 8d 85 a0 f4 ff ff 	lea    -0xb60(%rbp),%rax
  40417e:	48 39 c7             	cmp    %rax,%rdi
  404181:	0f 84 18 02 00 00    	je     40439f <main.cold+0x524>
  404187:	48 8b 85 a0 f4 ff ff 	mov    -0xb60(%rbp),%rax
  40418e:	48 8d 70 01          	lea    0x1(%rax),%rsi
  404192:	c5 f8 77             	vzeroupper 
  404195:	e8 66 f1 ff ff       	callq  403300 <_ZdlPvm@plt>
  40419a:	e9 60 fe ff ff       	jmpq   403fff <main.cold+0x184>
  40419f:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  4041a6:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  4041ad:	48 39 c7             	cmp    %rax,%rdi
  4041b0:	74 43                	je     4041f5 <main.cold+0x37a>
  4041b2:	48 8b 85 10 f6 ff ff 	mov    -0x9f0(%rbp),%rax
  4041b9:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4041bd:	c5 f8 77             	vzeroupper 
  4041c0:	e8 3b f1 ff ff       	callq  403300 <_ZdlPvm@plt>
  4041c5:	e9 db fc ff ff       	jmpq   403ea5 <main.cold+0x2a>
  4041ca:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  4041d1:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  4041d8:	48 39 c7             	cmp    %rax,%rdi
  4041db:	74 20                	je     4041fd <main.cold+0x382>
  4041dd:	48 8b 85 10 f6 ff ff 	mov    -0x9f0(%rbp),%rax
  4041e4:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4041e8:	c5 f8 77             	vzeroupper 
  4041eb:	e8 10 f1 ff ff       	callq  403300 <_ZdlPvm@plt>
  4041f0:	e9 b0 fc ff ff       	jmpq   403ea5 <main.cold+0x2a>
  4041f5:	c5 f8 77             	vzeroupper 
  4041f8:	e9 a8 fc ff ff       	jmpq   403ea5 <main.cold+0x2a>
  4041fd:	c5 f8 77             	vzeroupper 
  404200:	e9 a0 fc ff ff       	jmpq   403ea5 <main.cold+0x2a>
  404205:	48 8b bd 00 f5 ff ff 	mov    -0xb00(%rbp),%rdi
  40420c:	48 8d 85 10 f5 ff ff 	lea    -0xaf0(%rbp),%rax
  404213:	48 39 c7             	cmp    %rax,%rdi
  404216:	74 48                	je     404260 <main.cold+0x3e5>
  404218:	48 8b 85 10 f5 ff ff 	mov    -0xaf0(%rbp),%rax
  40421f:	48 8d 70 01          	lea    0x1(%rax),%rsi
  404223:	c5 f8 77             	vzeroupper 
  404226:	e8 d5 f0 ff ff       	callq  403300 <_ZdlPvm@plt>
  40422b:	45 84 e4             	test   %r12b,%r12b
  40422e:	0f 84 cb fd ff ff    	je     403fff <main.cold+0x184>
  404234:	48 8b bd b0 f4 ff ff 	mov    -0xb50(%rbp),%rdi
  40423b:	48 8d 85 c0 f4 ff ff 	lea    -0xb40(%rbp),%rax
  404242:	48 39 c7             	cmp    %rax,%rdi
  404245:	0f 84 b4 fd ff ff    	je     403fff <main.cold+0x184>
  40424b:	48 8b 85 c0 f4 ff ff 	mov    -0xb40(%rbp),%rax
  404252:	48 8d 70 01          	lea    0x1(%rax),%rsi
  404256:	e8 a5 f0 ff ff       	callq  403300 <_ZdlPvm@plt>
  40425b:	e9 9f fd ff ff       	jmpq   403fff <main.cold+0x184>
  404260:	c5 f8 77             	vzeroupper 
  404263:	eb c6                	jmp    40422b <main.cold+0x3b0>
  404265:	41 83 3c 24 00       	cmpl   $0x0,(%r12)
  40426a:	75 0a                	jne    404276 <main.cold+0x3fb>
  40426c:	8b 85 d0 f1 ff ff    	mov    -0xe30(%rbp),%eax
  404272:	41 89 04 24          	mov    %eax,(%r12)
  404276:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  40427d:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  404284:	48 39 c7             	cmp    %rax,%rdi
  404287:	74 58                	je     4042e1 <main.cold+0x466>
  404289:	48 8b 85 10 f6 ff ff 	mov    -0x9f0(%rbp),%rax
  404290:	48 8d 70 01          	lea    0x1(%rax),%rsi
  404294:	c5 f8 77             	vzeroupper 
  404297:	e8 64 f0 ff ff       	callq  403300 <_ZdlPvm@plt>
  40429c:	e9 04 fc ff ff       	jmpq   403ea5 <main.cold+0x2a>
  4042a1:	41 83 3c 24 00       	cmpl   $0x0,(%r12)
  4042a6:	75 0a                	jne    4042b2 <main.cold+0x437>
  4042a8:	8b 85 e0 f1 ff ff    	mov    -0xe20(%rbp),%eax
  4042ae:	41 89 04 24          	mov    %eax,(%r12)
  4042b2:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  4042b9:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  4042c0:	48 39 c7             	cmp    %rax,%rdi
  4042c3:	0f 84 e3 00 00 00    	je     4043ac <main.cold+0x531>
  4042c9:	48 8b 85 10 f6 ff ff 	mov    -0x9f0(%rbp),%rax
  4042d0:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4042d4:	c5 f8 77             	vzeroupper 
  4042d7:	e8 24 f0 ff ff       	callq  403300 <_ZdlPvm@plt>
  4042dc:	e9 c4 fb ff ff       	jmpq   403ea5 <main.cold+0x2a>
  4042e1:	c5 f8 77             	vzeroupper 
  4042e4:	e9 bc fb ff ff       	jmpq   403ea5 <main.cold+0x2a>
  4042e9:	48 8b bd 50 f4 ff ff 	mov    -0xbb0(%rbp),%rdi
  4042f0:	48 8d 85 60 f4 ff ff 	lea    -0xba0(%rbp),%rax
  4042f7:	48 39 c7             	cmp    %rax,%rdi
  4042fa:	74 18                	je     404314 <main.cold+0x499>
  4042fc:	48 8b 85 60 f4 ff ff 	mov    -0xba0(%rbp),%rax
  404303:	48 8d 70 01          	lea    0x1(%rax),%rsi
  404307:	c5 f8 77             	vzeroupper 
  40430a:	e8 f1 ef ff ff       	callq  403300 <_ZdlPvm@plt>
  40430f:	e9 18 fd ff ff       	jmpq   40402c <main.cold+0x1b1>
  404314:	c5 f8 77             	vzeroupper 
  404317:	e9 10 fd ff ff       	jmpq   40402c <main.cold+0x1b1>
  40431c:	bf 10 00 00 00       	mov    $0x10,%edi
  404321:	e8 4a ee ff ff       	callq  403170 <__cxa_allocate_exception@plt>
  404326:	48 89 c7             	mov    %rax,%rdi
  404329:	be 40 36 41 00       	mov    $0x413640,%esi
  40432e:	49 89 c6             	mov    %rax,%r14
  404331:	e8 0a ee ff ff       	callq  403140 <_ZNSt13runtime_errorC1EPKc@plt>
  404336:	ba 10 33 40 00       	mov    $0x403310,%edx
  40433b:	be a0 6d 41 00       	mov    $0x416da0,%esi
  404340:	4c 89 f7             	mov    %r14,%rdi
  404343:	e8 98 f1 ff ff       	callq  4034e0 <__cxa_throw@plt>
  404348:	49 89 c5             	mov    %rax,%r13
  40434b:	49 89 d4             	mov    %rdx,%r12
  40434e:	c5 f8 77             	vzeroupper 
  404351:	e9 2e fd ff ff       	jmpq   404084 <main.cold+0x209>
  404356:	49 89 c5             	mov    %rax,%r13
  404359:	49 89 d4             	mov    %rdx,%r12
  40435c:	4c 89 f7             	mov    %r14,%rdi
  40435f:	c5 f8 77             	vzeroupper 
  404362:	e8 b9 ee ff ff       	callq  403220 <__cxa_free_exception@plt>
  404367:	e9 18 fd ff ff       	jmpq   404084 <main.cold+0x209>
  40436c:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  404373:	48 8b b5 10 f6 ff ff 	mov    -0x9f0(%rbp),%rsi
  40437a:	48 29 fe             	sub    %rdi,%rsi
  40437d:	48 85 ff             	test   %rdi,%rdi
  404380:	74 0d                	je     40438f <main.cold+0x514>
  404382:	c5 f8 77             	vzeroupper 
  404385:	e8 76 ef ff ff       	callq  403300 <_ZdlPvm@plt>
  40438a:	e9 f5 fc ff ff       	jmpq   404084 <main.cold+0x209>
  40438f:	c5 f8 77             	vzeroupper 
  404392:	e9 ed fc ff ff       	jmpq   404084 <main.cold+0x209>
  404397:	c5 f8 77             	vzeroupper 
  40439a:	e9 87 fc ff ff       	jmpq   404026 <main.cold+0x1ab>
  40439f:	c5 f8 77             	vzeroupper 
  4043a2:	e9 58 fc ff ff       	jmpq   403fff <main.cold+0x184>
  4043a7:	e8 54 f1 ff ff       	callq  403500 <_Unwind_Resume@plt>
  4043ac:	c5 f8 77             	vzeroupper 
  4043af:	e9 f1 fa ff ff       	jmpq   403ea5 <main.cold+0x2a>
  4043b4:	49 89 c4             	mov    %rax,%r12
  4043b7:	c5 f8 77             	vzeroupper 
  4043ba:	e8 f1 f0 ff ff       	callq  4034b0 <__cxa_end_catch@plt>
  4043bf:	4c 89 e7             	mov    %r12,%rdi
  4043c2:	e8 39 f1 ff ff       	callq  403500 <_Unwind_Resume@plt>
  4043c7:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  4043ce:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  4043d5:	48 39 c7             	cmp    %rax,%rdi
  4043d8:	74 18                	je     4043f2 <main.cold+0x577>
  4043da:	48 8b 85 10 f6 ff ff 	mov    -0x9f0(%rbp),%rax
  4043e1:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4043e5:	c5 f8 77             	vzeroupper 
  4043e8:	e8 13 ef ff ff       	callq  403300 <_ZdlPvm@plt>
  4043ed:	e9 b3 fa ff ff       	jmpq   403ea5 <main.cold+0x2a>
  4043f2:	c5 f8 77             	vzeroupper 
  4043f5:	e9 ab fa ff ff       	jmpq   403ea5 <main.cold+0x2a>
  4043fa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000404400 <main>:
  404400:	4c 8d 54 24 08       	lea    0x8(%rsp),%r10
  404405:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  404409:	41 ff 72 f8          	pushq  -0x8(%r10)
  40440d:	55                   	push   %rbp
  40440e:	48 89 e5             	mov    %rsp,%rbp
  404411:	41 57                	push   %r15
  404413:	41 56                	push   %r14
  404415:	41 55                	push   %r13
  404417:	41 54                	push   %r12
  404419:	41 52                	push   %r10
  40441b:	53                   	push   %rbx
  40441c:	89 fb                	mov    %edi,%ebx
  40441e:	48 81 ec 40 0e 00 00 	sub    $0xe40,%rsp
  404425:	89 bd f0 f1 ff ff    	mov    %edi,-0xe10(%rbp)
  40442b:	48 89 b5 e8 f1 ff ff 	mov    %rsi,-0xe18(%rbp)
  404432:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  404439:	be f4 30 41 00       	mov    $0x4130f4,%esi
  40443e:	e8 0d 84 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  404443:	be bb 31 41 00       	mov    $0x4131bb,%esi
  404448:	48 8d bd d0 f3 ff ff 	lea    -0xc30(%rbp),%rdi
  40444f:	48 c7 85 28 f2 ff ff 	movq   $0x0,-0xdd8(%rbp)
  404456:	00 00 00 00 
  40445a:	c7 85 14 f2 ff ff 01 	movl   $0x1,-0xdec(%rbp)
  404461:	00 00 00 
  404464:	48 c7 85 30 f2 ff ff 	movq   $0x10000,-0xdd0(%rbp)
  40446b:	00 00 01 00 
  40446f:	e8 dc 83 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  404474:	be bb 31 41 00       	mov    $0x4131bb,%esi
  404479:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  404480:	e8 cb 83 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  404485:	83 fb 01             	cmp    $0x1,%ebx
  404488:	0f 8e 40 04 00 00    	jle    4048ce <main+0x4ce>
  40448e:	c5 fb 10 35 1a f5 00 	vmovsd 0xf51a(%rip),%xmm6        # 4139b0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x250>
  404495:	00 
  404496:	48 b8 00 00 00 00 02 	movabs $0x200000000,%rax
  40449d:	00 00 00 
  4044a0:	c6 85 d4 f1 ff ff 00 	movb   $0x0,-0xe2c(%rbp)
  4044a7:	c6 85 d8 f1 ff ff 00 	movb   $0x0,-0xe28(%rbp)
  4044ae:	c7 85 a8 f1 ff ff 00 	movl   $0x0,-0xe58(%rbp)
  4044b5:	00 00 00 
  4044b8:	c7 85 bc f1 ff ff 05 	movl   $0x5,-0xe44(%rbp)
  4044bf:	00 00 00 
  4044c2:	48 c7 85 b0 f1 ff ff 	movq   $0x0,-0xe50(%rbp)
  4044c9:	00 00 00 00 
  4044cd:	48 89 85 c8 f1 ff ff 	mov    %rax,-0xe38(%rbp)
  4044d4:	bb 01 00 00 00       	mov    $0x1,%ebx
  4044d9:	c5 fb 11 b5 a0 f1 ff 	vmovsd %xmm6,-0xe60(%rbp)
  4044e0:	ff 
  4044e1:	c5 fb 11 b5 c0 f1 ff 	vmovsd %xmm6,-0xe40(%rbp)
  4044e8:	ff 
  4044e9:	4c 8d bd 50 f5 ff ff 	lea    -0xab0(%rbp),%r15
  4044f0:	4c 8d ad 60 f5 ff ff 	lea    -0xaa0(%rbp),%r13
  4044f7:	e9 9e 00 00 00       	jmpq   40459a <main+0x19a>
  4044fc:	0f 1f 40 00          	nopl   0x0(%rax)
  404500:	be d0 31 41 00       	mov    $0x4131d0,%esi
  404505:	4c 89 ff             	mov    %r15,%rdi
  404508:	e8 b3 eb ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  40450d:	85 c0                	test   %eax,%eax
  40450f:	0f 84 6b 01 00 00    	je     404680 <main+0x280>
  404515:	ff c3                	inc    %ebx
  404517:	39 9d f0 f1 ff ff    	cmp    %ebx,-0xe10(%rbp)
  40451d:	0f 8e 12 09 00 00    	jle    404e35 <main+0xa35>
  404523:	be dc 31 41 00       	mov    $0x4131dc,%esi
  404528:	4c 89 ff             	mov    %r15,%rdi
  40452b:	e8 90 eb ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404530:	85 c0                	test   %eax,%eax
  404532:	0f 85 58 01 00 00    	jne    404690 <main+0x290>
  404538:	48 8b 95 e0 f1 ff ff 	mov    -0xe20(%rbp),%rdx
  40453f:	48 8b 85 e8 f1 ff ff 	mov    -0xe18(%rbp),%rax
  404546:	4c 8b 64 10 08       	mov    0x8(%rax,%rdx,1),%r12
  40454b:	4c 89 e7             	mov    %r12,%rdi
  40454e:	e8 0d ec ff ff       	callq  403160 <strlen@plt>
  404553:	48 8b 95 b8 f3 ff ff 	mov    -0xc48(%rbp),%rdx
  40455a:	49 89 c0             	mov    %rax,%r8
  40455d:	4c 89 e1             	mov    %r12,%rcx
  404560:	31 f6                	xor    %esi,%esi
  404562:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  404569:	e8 f2 ee ff ff       	callq  403460 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@plt>
  40456e:	66 90                	xchg   %ax,%ax
  404570:	48 8b bd 50 f5 ff ff 	mov    -0xab0(%rbp),%rdi
  404577:	4c 39 ef             	cmp    %r13,%rdi
  40457a:	74 10                	je     40458c <main+0x18c>
  40457c:	48 8b 85 60 f5 ff ff 	mov    -0xaa0(%rbp),%rax
  404583:	48 8d 70 01          	lea    0x1(%rax),%rsi
  404587:	e8 74 ed ff ff       	callq  403300 <_ZdlPvm@plt>
  40458c:	ff c3                	inc    %ebx
  40458e:	39 9d f0 f1 ff ff    	cmp    %ebx,-0xe10(%rbp)
  404594:	0f 8e 8e 03 00 00    	jle    404928 <main+0x528>
  40459a:	48 63 c3             	movslq %ebx,%rax
  40459d:	48 8d 0c c5 00 00 00 	lea    0x0(,%rax,8),%rcx
  4045a4:	00 
  4045a5:	48 89 8d e0 f1 ff ff 	mov    %rcx,-0xe20(%rbp)
  4045ac:	48 8b 8d e8 f1 ff ff 	mov    -0xe18(%rbp),%rcx
  4045b3:	4c 89 ad 50 f5 ff ff 	mov    %r13,-0xab0(%rbp)
  4045ba:	4c 8b 24 c1          	mov    (%rcx,%rax,8),%r12
  4045be:	4d 85 e4             	test   %r12,%r12
  4045c1:	0f 84 47 2a 00 00    	je     40700e <main+0x2c0e>
  4045c7:	4c 89 e7             	mov    %r12,%rdi
  4045ca:	e8 91 eb ff ff       	callq  403160 <strlen@plt>
  4045cf:	48 89 85 00 f6 ff ff 	mov    %rax,-0xa00(%rbp)
  4045d6:	49 89 c6             	mov    %rax,%r14
  4045d9:	48 83 f8 0f          	cmp    $0xf,%rax
  4045dd:	77 51                	ja     404630 <main+0x230>
  4045df:	48 83 f8 01          	cmp    $0x1,%rax
  4045e3:	75 3b                	jne    404620 <main+0x220>
  4045e5:	41 0f b6 14 24       	movzbl (%r12),%edx
  4045ea:	88 95 60 f5 ff ff    	mov    %dl,-0xaa0(%rbp)
  4045f0:	4c 89 ea             	mov    %r13,%rdx
  4045f3:	48 89 85 58 f5 ff ff 	mov    %rax,-0xaa8(%rbp)
  4045fa:	c6 04 02 00          	movb   $0x0,(%rdx,%rax,1)
  4045fe:	be c3 31 41 00       	mov    $0x4131c3,%esi
  404603:	4c 89 ff             	mov    %r15,%rdi
  404606:	e8 b5 ea ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  40460b:	85 c0                	test   %eax,%eax
  40460d:	0f 85 ed fe ff ff    	jne    404500 <main+0x100>
  404613:	c6 85 d8 f1 ff ff 01 	movb   $0x1,-0xe28(%rbp)
  40461a:	e9 51 ff ff ff       	jmpq   404570 <main+0x170>
  40461f:	90                   	nop
  404620:	48 85 c0             	test   %rax,%rax
  404623:	0f 85 85 2c 00 00    	jne    4072ae <main+0x2eae>
  404629:	4c 89 ea             	mov    %r13,%rdx
  40462c:	eb c5                	jmp    4045f3 <main+0x1f3>
  40462e:	66 90                	xchg   %ax,%ax
  404630:	31 d2                	xor    %edx,%edx
  404632:	48 8d b5 00 f6 ff ff 	lea    -0xa00(%rbp),%rsi
  404639:	4c 89 ff             	mov    %r15,%rdi
  40463c:	e8 cf ee ff ff       	callq  403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  404641:	48 89 85 50 f5 ff ff 	mov    %rax,-0xab0(%rbp)
  404648:	48 89 c7             	mov    %rax,%rdi
  40464b:	48 8b 85 00 f6 ff ff 	mov    -0xa00(%rbp),%rax
  404652:	48 89 85 60 f5 ff ff 	mov    %rax,-0xaa0(%rbp)
  404659:	4c 89 f2             	mov    %r14,%rdx
  40465c:	4c 89 e6             	mov    %r12,%rsi
  40465f:	e8 2c ec ff ff       	callq  403290 <memcpy@plt>
  404664:	48 8b 85 00 f6 ff ff 	mov    -0xa00(%rbp),%rax
  40466b:	48 8b 95 50 f5 ff ff 	mov    -0xab0(%rbp),%rdx
  404672:	e9 7c ff ff ff       	jmpq   4045f3 <main+0x1f3>
  404677:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40467e:	00 00 
  404680:	c6 85 d4 f1 ff ff 01 	movb   $0x1,-0xe2c(%rbp)
  404687:	e9 e4 fe ff ff       	jmpq   404570 <main+0x170>
  40468c:	0f 1f 40 00          	nopl   0x0(%rax)
  404690:	be e3 31 41 00       	mov    $0x4131e3,%esi
  404695:	4c 89 ff             	mov    %r15,%rdi
  404698:	e8 23 ea ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  40469d:	85 c0                	test   %eax,%eax
  40469f:	0f 85 13 01 00 00    	jne    4047b8 <main+0x3b8>
  4046a5:	48 8b 85 e8 f1 ff ff 	mov    -0xe18(%rbp),%rax
  4046ac:	48 8b 8d e0 f1 ff ff 	mov    -0xe20(%rbp),%rcx
  4046b3:	4c 8b 74 08 08       	mov    0x8(%rax,%rcx,1),%r14
  4046b8:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  4046bf:	48 89 85 00 f6 ff ff 	mov    %rax,-0xa00(%rbp)
  4046c6:	4d 85 f6             	test   %r14,%r14
  4046c9:	0f 84 c1 2b 00 00    	je     407290 <main+0x2e90>
  4046cf:	4c 89 f7             	mov    %r14,%rdi
  4046d2:	e8 89 ea ff ff       	callq  403160 <strlen@plt>
  4046d7:	48 89 85 00 f5 ff ff 	mov    %rax,-0xb00(%rbp)
  4046de:	49 89 c4             	mov    %rax,%r12
  4046e1:	48 83 f8 0f          	cmp    $0xf,%rax
  4046e5:	0f 87 e7 05 00 00    	ja     404cd2 <main+0x8d2>
  4046eb:	48 83 f8 01          	cmp    $0x1,%rax
  4046ef:	0f 85 bd 05 00 00    	jne    404cb2 <main+0x8b2>
  4046f5:	41 0f b6 06          	movzbl (%r14),%eax
  4046f9:	88 85 10 f6 ff ff    	mov    %al,-0x9f0(%rbp)
  4046ff:	48 8d 85 00 f5 ff ff 	lea    -0xb00(%rbp),%rax
  404706:	48 89 85 e0 f1 ff ff 	mov    %rax,-0xe20(%rbp)
  40470d:	48 8b 85 00 f5 ff ff 	mov    -0xb00(%rbp),%rax
  404714:	48 8b 95 00 f6 ff ff 	mov    -0xa00(%rbp),%rdx
  40471b:	48 89 85 08 f6 ff ff 	mov    %rax,-0x9f8(%rbp)
  404722:	c6 04 02 00          	movb   $0x0,(%rdx,%rax,1)
  404726:	e8 15 e9 ff ff       	callq  403040 <__errno_location@plt>
  40472b:	49 89 c4             	mov    %rax,%r12
  40472e:	4c 8b b5 00 f6 ff ff 	mov    -0xa00(%rbp),%r14
  404735:	8b 00                	mov    (%rax),%eax
  404737:	41 c7 04 24 00 00 00 	movl   $0x0,(%r12)
  40473e:	00 
  40473f:	48 8b b5 e0 f1 ff ff 	mov    -0xe20(%rbp),%rsi
  404746:	ba 0a 00 00 00       	mov    $0xa,%edx
  40474b:	4c 89 f7             	mov    %r14,%rdi
  40474e:	89 85 d0 f1 ff ff    	mov    %eax,-0xe30(%rbp)
  404754:	e8 47 ec ff ff       	callq  4033a0 <strtoull@plt>
  404759:	48 89 85 c8 f1 ff ff 	mov    %rax,-0xe38(%rbp)
  404760:	4c 3b b5 00 f5 ff ff 	cmp    -0xb00(%rbp),%r14
  404767:	0f 84 a0 2b 00 00    	je     40730d <main+0x2f0d>
  40476d:	41 8b 04 24          	mov    (%r12),%eax
  404771:	83 f8 22             	cmp    $0x22,%eax
  404774:	0f 84 89 2b 00 00    	je     407303 <main+0x2f03>
  40477a:	85 c0                	test   %eax,%eax
  40477c:	75 0a                	jne    404788 <main+0x388>
  40477e:	8b 85 d0 f1 ff ff    	mov    -0xe30(%rbp),%eax
  404784:	41 89 04 24          	mov    %eax,(%r12)
  404788:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  40478f:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  404796:	48 39 c7             	cmp    %rax,%rdi
  404799:	0f 84 d1 fd ff ff    	je     404570 <main+0x170>
  40479f:	48 8b 85 10 f6 ff ff 	mov    -0x9f0(%rbp),%rax
  4047a6:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4047aa:	e8 51 eb ff ff       	callq  403300 <_ZdlPvm@plt>
  4047af:	e9 bc fd ff ff       	jmpq   404570 <main+0x170>
  4047b4:	0f 1f 40 00          	nopl   0x0(%rax)
  4047b8:	be f2 31 41 00       	mov    $0x4131f2,%esi
  4047bd:	4c 89 ff             	mov    %r15,%rdi
  4047c0:	e8 fb e8 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  4047c5:	85 c0                	test   %eax,%eax
  4047c7:	75 67                	jne    404830 <main+0x430>
  4047c9:	48 8b 85 e8 f1 ff ff 	mov    -0xe18(%rbp),%rax
  4047d0:	48 8b 8d e0 f1 ff ff 	mov    -0xe20(%rbp),%rcx
  4047d7:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  4047de:	48 8b 74 08 08       	mov    0x8(%rax,%rcx,1),%rsi
  4047e3:	e8 68 80 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  4047e8:	48 8b 95 00 f6 ff ff 	mov    -0xa00(%rbp),%rdx
  4047ef:	41 b8 0a 00 00 00    	mov    $0xa,%r8d
  4047f5:	31 c9                	xor    %ecx,%ecx
  4047f7:	be eb 31 41 00       	mov    $0x4131eb,%esi
  4047fc:	bf a0 33 40 00       	mov    $0x4033a0,%edi
  404801:	e8 fa be 00 00       	callq  410700 <_ZN9__gnu_cxx6__stoaIyycJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_>
  404806:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  40480d:	48 89 85 28 f2 ff ff 	mov    %rax,-0xdd8(%rbp)
  404814:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  40481b:	48 39 c7             	cmp    %rax,%rdi
  40481e:	0f 85 7b ff ff ff    	jne    40479f <main+0x39f>
  404824:	e9 47 fd ff ff       	jmpq   404570 <main+0x170>
  404829:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  404830:	be 05 32 41 00       	mov    $0x413205,%esi
  404835:	4c 89 ff             	mov    %r15,%rdi
  404838:	e8 83 e8 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  40483d:	85 c0                	test   %eax,%eax
  40483f:	0f 85 d4 04 00 00    	jne    404d19 <main+0x919>
  404845:	48 8b 85 e8 f1 ff ff 	mov    -0xe18(%rbp),%rax
  40484c:	48 8b 95 e0 f1 ff ff 	mov    -0xe20(%rbp),%rdx
  404853:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  40485a:	48 8b 74 10 08       	mov    0x8(%rax,%rdx,1),%rsi
  40485f:	e8 ec 7f 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  404864:	e8 d7 e7 ff ff       	callq  403040 <__errno_location@plt>
  404869:	49 89 c4             	mov    %rax,%r12
  40486c:	8b 00                	mov    (%rax),%eax
  40486e:	4c 8b b5 00 f6 ff ff 	mov    -0xa00(%rbp),%r14
  404875:	41 c7 04 24 00 00 00 	movl   $0x0,(%r12)
  40487c:	00 
  40487d:	89 85 e0 f1 ff ff    	mov    %eax,-0xe20(%rbp)
  404883:	48 8d 85 00 f5 ff ff 	lea    -0xb00(%rbp),%rax
  40488a:	48 89 c6             	mov    %rax,%rsi
  40488d:	4c 89 f7             	mov    %r14,%rdi
  404890:	e8 cb e9 ff ff       	callq  403260 <strtod@plt>
  404895:	c5 fb 11 85 c0 f1 ff 	vmovsd %xmm0,-0xe40(%rbp)
  40489c:	ff 
  40489d:	4c 3b b5 00 f5 ff ff 	cmp    -0xb00(%rbp),%r14
  4048a4:	0f 84 45 2a 00 00    	je     4072ef <main+0x2eef>
  4048aa:	41 8b 04 24          	mov    (%r12),%eax
  4048ae:	83 f8 22             	cmp    $0x22,%eax
  4048b1:	0f 84 42 2a 00 00    	je     4072f9 <main+0x2ef9>
  4048b7:	85 c0                	test   %eax,%eax
  4048b9:	0f 85 c9 fe ff ff    	jne    404788 <main+0x388>
  4048bf:	8b 85 e0 f1 ff ff    	mov    -0xe20(%rbp),%eax
  4048c5:	41 89 04 24          	mov    %eax,(%r12)
  4048c9:	e9 ba fe ff ff       	jmpq   404788 <main+0x388>
  4048ce:	b8 01 00 00 00       	mov    $0x1,%eax
  4048d3:	48 c1 e0 21          	shl    $0x21,%rax
  4048d7:	c5 fb 10 25 d1 f0 00 	vmovsd 0xf0d1(%rip),%xmm4        # 4139b0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x250>
  4048de:	00 
  4048df:	c6 85 d4 f1 ff ff 00 	movb   $0x0,-0xe2c(%rbp)
  4048e6:	c6 85 d8 f1 ff ff 00 	movb   $0x0,-0xe28(%rbp)
  4048ed:	c7 85 a8 f1 ff ff 00 	movl   $0x0,-0xe58(%rbp)
  4048f4:	00 00 00 
  4048f7:	c7 85 bc f1 ff ff 05 	movl   $0x5,-0xe44(%rbp)
  4048fe:	00 00 00 
  404901:	48 c7 85 b0 f1 ff ff 	movq   $0x0,-0xe50(%rbp)
  404908:	00 00 00 00 
  40490c:	48 89 85 c8 f1 ff ff 	mov    %rax,-0xe38(%rbp)
  404913:	c5 fb 11 a5 a0 f1 ff 	vmovsd %xmm4,-0xe60(%rbp)
  40491a:	ff 
  40491b:	c5 fb 11 a5 c0 f1 ff 	vmovsd %xmm4,-0xe40(%rbp)
  404922:	ff 
  404923:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  404928:	be bb 31 41 00       	mov    $0x4131bb,%esi
  40492d:	48 8d bd d0 f3 ff ff 	lea    -0xc30(%rbp),%rdi
  404934:	e8 87 e7 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404939:	41 89 c0             	mov    %eax,%r8d
  40493c:	31 c0                	xor    %eax,%eax
  40493e:	45 85 c0             	test   %r8d,%r8d
  404941:	0f 85 8c 04 00 00    	jne    404dd3 <main+0x9d3>
  404947:	be bb 31 41 00       	mov    $0x4131bb,%esi
  40494c:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  404953:	89 85 18 f2 ff ff    	mov    %eax,-0xde8(%rbp)
  404959:	e8 62 e7 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  40495e:	85 c0                	test   %eax,%eax
  404960:	0f 85 3c 04 00 00    	jne    404da2 <main+0x9a2>
  404966:	83 bd 18 f2 ff ff 04 	cmpl   $0x4,-0xde8(%rbp)
  40496d:	0f 84 b5 02 00 00    	je     404c28 <main+0x828>
  404973:	45 31 ed             	xor    %r13d,%r13d
  404976:	c5 c1 57 ff          	vxorpd %xmm7,%xmm7,%xmm7
  40497a:	c5 f9 2f bd c0 f1 ff 	vcomisd -0xe40(%rbp),%xmm7
  404981:	ff 
  404982:	0f 83 a0 02 00 00    	jae    404c28 <main+0x828>
  404988:	83 bd bc f1 ff ff 00 	cmpl   $0x0,-0xe44(%rbp)
  40498f:	0f 8e 93 02 00 00    	jle    404c28 <main+0x828>
  404995:	8b 85 14 f2 ff ff    	mov    -0xdec(%rbp),%eax
  40499b:	ff c8                	dec    %eax
  40499d:	3d ff 03 00 00       	cmp    $0x3ff,%eax
  4049a2:	0f 87 80 02 00 00    	ja     404c28 <main+0x828>
  4049a8:	be f4 30 41 00       	mov    $0x4130f4,%esi
  4049ad:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  4049b4:	e8 07 e7 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  4049b9:	85 c0                	test   %eax,%eax
  4049bb:	be 01 31 41 00       	mov    $0x413101,%esi
  4049c0:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  4049c7:	0f 94 85 03 f2 ff ff 	sete   -0xdfd(%rbp)
  4049ce:	e8 ed e6 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  4049d3:	85 c0                	test   %eax,%eax
  4049d5:	be 3a 31 41 00       	mov    $0x41313a,%esi
  4049da:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  4049e1:	0f 94 85 04 f2 ff ff 	sete   -0xdfc(%rbp)
  4049e8:	e8 d3 e6 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  4049ed:	85 c0                	test   %eax,%eax
  4049ef:	be 71 32 41 00       	mov    $0x413271,%esi
  4049f4:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  4049fb:	0f 94 85 05 f2 ff ff 	sete   -0xdfb(%rbp)
  404a02:	e8 b9 e6 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404a07:	85 c0                	test   %eax,%eax
  404a09:	be 2c 31 41 00       	mov    $0x41312c,%esi
  404a0e:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  404a15:	0f 94 85 06 f2 ff ff 	sete   -0xdfa(%rbp)
  404a1c:	e8 9f e6 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404a21:	85 c0                	test   %eax,%eax
  404a23:	be 11 31 41 00       	mov    $0x413111,%esi
  404a28:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  404a2f:	0f 94 85 07 f2 ff ff 	sete   -0xdf9(%rbp)
  404a36:	e8 85 e6 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404a3b:	85 c0                	test   %eax,%eax
  404a3d:	be 1d 31 41 00       	mov    $0x41311d,%esi
  404a42:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  404a49:	0f 94 85 08 f2 ff ff 	sete   -0xdf8(%rbp)
  404a50:	e8 6b e6 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404a55:	85 c0                	test   %eax,%eax
  404a57:	be 7c 31 41 00       	mov    $0x41317c,%esi
  404a5c:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  404a63:	0f 94 85 09 f2 ff ff 	sete   -0xdf7(%rbp)
  404a6a:	e8 51 e6 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404a6f:	85 c0                	test   %eax,%eax
  404a71:	be 81 31 41 00       	mov    $0x413181,%esi
  404a76:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  404a7d:	0f 94 85 0a f2 ff ff 	sete   -0xdf6(%rbp)
  404a84:	e8 37 e6 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404a89:	85 c0                	test   %eax,%eax
  404a8b:	be 84 32 41 00       	mov    $0x413284,%esi
  404a90:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  404a97:	0f 94 85 0b f2 ff ff 	sete   -0xdf5(%rbp)
  404a9e:	e8 1d e6 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404aa3:	85 c0                	test   %eax,%eax
  404aa5:	be 77 31 41 00       	mov    $0x413177,%esi
  404aaa:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  404ab1:	0f 94 85 0c f2 ff ff 	sete   -0xdf4(%rbp)
  404ab8:	e8 03 e6 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404abd:	85 c0                	test   %eax,%eax
  404abf:	be 79 32 41 00       	mov    $0x413279,%esi
  404ac4:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  404acb:	0f 94 85 0d f2 ff ff 	sete   -0xdf3(%rbp)
  404ad2:	e8 e9 e5 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404ad7:	85 c0                	test   %eax,%eax
  404ad9:	be 7e 32 41 00       	mov    $0x41327e,%esi
  404ade:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  404ae5:	0f 94 85 0e f2 ff ff 	sete   -0xdf2(%rbp)
  404aec:	e8 cf e5 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404af1:	85 c0                	test   %eax,%eax
  404af3:	be dc 30 41 00       	mov    $0x4130dc,%esi
  404af8:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  404aff:	0f 94 85 0f f2 ff ff 	sete   -0xdf1(%rbp)
  404b06:	e8 b5 e5 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404b0b:	85 c0                	test   %eax,%eax
  404b0d:	0f b6 b5 03 f2 ff ff 	movzbl -0xdfd(%rbp),%esi
  404b14:	0f 94 c0             	sete   %al
  404b17:	88 85 10 f2 ff ff    	mov    %al,-0xdf0(%rbp)
  404b1d:	40 84 f6             	test   %sil,%sil
  404b20:	0f 85 d1 03 00 00    	jne    404ef7 <main+0xaf7>
  404b26:	80 bd 04 f2 ff ff 00 	cmpb   $0x0,-0xdfc(%rbp)
  404b2d:	0f 85 c4 03 00 00    	jne    404ef7 <main+0xaf7>
  404b33:	80 bd 08 f2 ff ff 00 	cmpb   $0x0,-0xdf8(%rbp)
  404b3a:	0f 85 b7 03 00 00    	jne    404ef7 <main+0xaf7>
  404b40:	80 bd 09 f2 ff ff 00 	cmpb   $0x0,-0xdf7(%rbp)
  404b47:	0f 85 aa 03 00 00    	jne    404ef7 <main+0xaf7>
  404b4d:	80 bd 05 f2 ff ff 00 	cmpb   $0x0,-0xdfb(%rbp)
  404b54:	0f 85 9d 03 00 00    	jne    404ef7 <main+0xaf7>
  404b5a:	80 bd 06 f2 ff ff 00 	cmpb   $0x0,-0xdfa(%rbp)
  404b61:	0f 85 90 03 00 00    	jne    404ef7 <main+0xaf7>
  404b67:	0f b6 8d 07 f2 ff ff 	movzbl -0xdf9(%rbp),%ecx
  404b6e:	84 c9                	test   %cl,%cl
  404b70:	0f 85 81 03 00 00    	jne    404ef7 <main+0xaf7>
  404b76:	80 bd 0a f2 ff ff 00 	cmpb   $0x0,-0xdf6(%rbp)
  404b7d:	75 31                	jne    404bb0 <main+0x7b0>
  404b7f:	80 bd 0b f2 ff ff 00 	cmpb   $0x0,-0xdf5(%rbp)
  404b86:	75 28                	jne    404bb0 <main+0x7b0>
  404b88:	80 bd 0c f2 ff ff 00 	cmpb   $0x0,-0xdf4(%rbp)
  404b8f:	75 1f                	jne    404bb0 <main+0x7b0>
  404b91:	80 bd 0d f2 ff ff 00 	cmpb   $0x0,-0xdf3(%rbp)
  404b98:	75 16                	jne    404bb0 <main+0x7b0>
  404b9a:	80 bd 0e f2 ff ff 00 	cmpb   $0x0,-0xdf2(%rbp)
  404ba1:	75 0d                	jne    404bb0 <main+0x7b0>
  404ba3:	80 bd 0f f2 ff ff 00 	cmpb   $0x0,-0xdf1(%rbp)
  404baa:	75 04                	jne    404bb0 <main+0x7b0>
  404bac:	84 c0                	test   %al,%al
  404bae:	74 78                	je     404c28 <main+0x828>
  404bb0:	48 83 bd 28 f2 ff ff 	cmpq   $0x0,-0xdd8(%rbp)
  404bb7:	00 
  404bb8:	c6 85 11 f2 ff ff 00 	movb   $0x0,-0xdef(%rbp)
  404bbf:	75 67                	jne    404c28 <main+0x828>
  404bc1:	83 bd 18 f2 ff ff 00 	cmpl   $0x0,-0xde8(%rbp)
  404bc8:	0f 85 9f 03 00 00    	jne    404f6d <main+0xb6d>
  404bce:	c6 85 d0 f1 ff ff 00 	movb   $0x0,-0xe30(%rbp)
  404bd5:	48 8b 85 b0 f1 ff ff 	mov    -0xe50(%rbp),%rax
  404bdc:	48 c7 85 38 f2 ff ff 	movq   $0x10,-0xdc8(%rbp)
  404be3:	10 00 00 00 
  404be7:	48 85 c0             	test   %rax,%rax
  404bea:	0f 84 16 10 00 00    	je     405c06 <main+0x1806>
  404bf0:	48 c1 e8 04          	shr    $0x4,%rax
  404bf4:	48 83 e0 c0          	and    $0xffffffffffffffc0,%rax
  404bf8:	80 bd d0 f1 ff ff 00 	cmpb   $0x0,-0xe30(%rbp)
  404bff:	48 89 85 40 f2 ff ff 	mov    %rax,-0xdc0(%rbp)
  404c06:	74 20                	je     404c28 <main+0x828>
  404c08:	31 d2                	xor    %edx,%edx
  404c0a:	48 f7 85 b0 f1 ff ff 	testq  $0x1ff,-0xe50(%rbp)
  404c11:	ff 01 00 00 
  404c15:	75 11                	jne    404c28 <main+0x828>
  404c17:	48 83 f8 3f          	cmp    $0x3f,%rax
  404c1b:	0f 87 8f 03 00 00    	ja     404fb0 <main+0xbb0>
  404c21:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  404c28:	41 bc 02 00 00 00    	mov    $0x2,%r12d
  404c2e:	48 8b bd f0 f3 ff ff 	mov    -0xc10(%rbp),%rdi
  404c35:	48 8d 85 00 f4 ff ff 	lea    -0xc00(%rbp),%rax
  404c3c:	48 39 c7             	cmp    %rax,%rdi
  404c3f:	74 10                	je     404c51 <main+0x851>
  404c41:	48 8b 85 00 f4 ff ff 	mov    -0xc00(%rbp),%rax
  404c48:	48 8d 70 01          	lea    0x1(%rax),%rsi
  404c4c:	e8 af e6 ff ff       	callq  403300 <_ZdlPvm@plt>
  404c51:	48 8b bd d0 f3 ff ff 	mov    -0xc30(%rbp),%rdi
  404c58:	48 8d 85 e0 f3 ff ff 	lea    -0xc20(%rbp),%rax
  404c5f:	48 39 c7             	cmp    %rax,%rdi
  404c62:	74 10                	je     404c74 <main+0x874>
  404c64:	48 8b 85 e0 f3 ff ff 	mov    -0xc20(%rbp),%rax
  404c6b:	48 8d 70 01          	lea    0x1(%rax),%rsi
  404c6f:	e8 8c e6 ff ff       	callq  403300 <_ZdlPvm@plt>
  404c74:	48 8b bd b0 f3 ff ff 	mov    -0xc50(%rbp),%rdi
  404c7b:	48 8d 85 c0 f3 ff ff 	lea    -0xc40(%rbp),%rax
  404c82:	48 39 c7             	cmp    %rax,%rdi
  404c85:	74 10                	je     404c97 <main+0x897>
  404c87:	48 8b 85 c0 f3 ff ff 	mov    -0xc40(%rbp),%rax
  404c8e:	48 8d 70 01          	lea    0x1(%rax),%rsi
  404c92:	e8 69 e6 ff ff       	callq  403300 <_ZdlPvm@plt>
  404c97:	48 81 c4 40 0e 00 00 	add    $0xe40,%rsp
  404c9e:	5b                   	pop    %rbx
  404c9f:	41 5a                	pop    %r10
  404ca1:	44 89 e0             	mov    %r12d,%eax
  404ca4:	41 5c                	pop    %r12
  404ca6:	41 5d                	pop    %r13
  404ca8:	41 5e                	pop    %r14
  404caa:	41 5f                	pop    %r15
  404cac:	5d                   	pop    %rbp
  404cad:	49 8d 62 f8          	lea    -0x8(%r10),%rsp
  404cb1:	c3                   	retq   
  404cb2:	48 8d 85 00 f5 ff ff 	lea    -0xb00(%rbp),%rax
  404cb9:	48 89 85 e0 f1 ff ff 	mov    %rax,-0xe20(%rbp)
  404cc0:	4d 85 e4             	test   %r12,%r12
  404cc3:	0f 84 44 fa ff ff    	je     40470d <main+0x30d>
  404cc9:	48 8d bd 10 f6 ff ff 	lea    -0x9f0(%rbp),%rdi
  404cd0:	eb 37                	jmp    404d09 <main+0x909>
  404cd2:	48 8d 85 00 f5 ff ff 	lea    -0xb00(%rbp),%rax
  404cd9:	31 d2                	xor    %edx,%edx
  404cdb:	48 89 c6             	mov    %rax,%rsi
  404cde:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  404ce5:	48 89 85 e0 f1 ff ff 	mov    %rax,-0xe20(%rbp)
  404cec:	e8 1f e8 ff ff       	callq  403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  404cf1:	48 89 85 00 f6 ff ff 	mov    %rax,-0xa00(%rbp)
  404cf8:	48 89 c7             	mov    %rax,%rdi
  404cfb:	48 8b 85 00 f5 ff ff 	mov    -0xb00(%rbp),%rax
  404d02:	48 89 85 10 f6 ff ff 	mov    %rax,-0x9f0(%rbp)
  404d09:	4c 89 e2             	mov    %r12,%rdx
  404d0c:	4c 89 f6             	mov    %r14,%rsi
  404d0f:	e8 7c e5 ff ff       	callq  403290 <memcpy@plt>
  404d14:	e9 f4 f9 ff ff       	jmpq   40470d <main+0x30d>
  404d19:	be 14 32 41 00       	mov    $0x413214,%esi
  404d1e:	4c 89 ff             	mov    %r15,%rdi
  404d21:	e8 9a e3 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404d26:	85 c0                	test   %eax,%eax
  404d28:	0f 84 2c 01 00 00    	je     404e5a <main+0xa5a>
  404d2e:	be 22 32 41 00       	mov    $0x413222,%esi
  404d33:	4c 89 ff             	mov    %r15,%rdi
  404d36:	e8 85 e3 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404d3b:	85 c0                	test   %eax,%eax
  404d3d:	0f 85 39 0b 00 00    	jne    40587c <main+0x147c>
  404d43:	48 8b 85 e8 f1 ff ff 	mov    -0xe18(%rbp),%rax
  404d4a:	48 8b 95 e0 f1 ff ff 	mov    -0xe20(%rbp),%rdx
  404d51:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  404d58:	48 8b 74 10 08       	mov    0x8(%rax,%rdx,1),%rsi
  404d5d:	e8 ee 7a 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  404d62:	48 8b 95 00 f6 ff ff 	mov    -0xa00(%rbp),%rdx
  404d69:	41 b8 0a 00 00 00    	mov    $0xa,%r8d
  404d6f:	31 c9                	xor    %ecx,%ecx
  404d71:	be 77 30 41 00       	mov    $0x413077,%esi
  404d76:	bf d0 33 40 00       	mov    $0x4033d0,%edi
  404d7b:	e8 d0 b8 00 00       	callq  410650 <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_>
  404d80:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  404d87:	89 85 14 f2 ff ff    	mov    %eax,-0xdec(%rbp)
  404d8d:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  404d94:	48 39 c7             	cmp    %rax,%rdi
  404d97:	0f 85 02 fa ff ff    	jne    40479f <main+0x39f>
  404d9d:	e9 ce f7 ff ff       	jmpq   404570 <main+0x170>
  404da2:	be 6a 32 41 00       	mov    $0x41326a,%esi
  404da7:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  404dae:	e8 0d e3 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404db3:	85 c0                	test   %eax,%eax
  404db5:	0f 85 fe 00 00 00    	jne    404eb9 <main+0xab9>
  404dbb:	83 bd 18 f2 ff ff 04 	cmpl   $0x4,-0xde8(%rbp)
  404dc2:	41 bd 01 00 00 00    	mov    $0x1,%r13d
  404dc8:	0f 85 a8 fb ff ff    	jne    404976 <main+0x576>
  404dce:	e9 55 fe ff ff       	jmpq   404c28 <main+0x828>
  404dd3:	be 58 32 41 00       	mov    $0x413258,%esi
  404dd8:	48 8d bd d0 f3 ff ff 	lea    -0xc30(%rbp),%rdi
  404ddf:	e8 dc e2 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404de4:	41 89 c0             	mov    %eax,%r8d
  404de7:	b8 01 00 00 00       	mov    $0x1,%eax
  404dec:	45 85 c0             	test   %r8d,%r8d
  404def:	0f 84 52 fb ff ff    	je     404947 <main+0x547>
  404df5:	be 5f 32 41 00       	mov    $0x41325f,%esi
  404dfa:	48 8d bd d0 f3 ff ff 	lea    -0xc30(%rbp),%rdi
  404e01:	e8 ba e2 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404e06:	41 89 c0             	mov    %eax,%r8d
  404e09:	b8 02 00 00 00       	mov    $0x2,%eax
  404e0e:	45 85 c0             	test   %r8d,%r8d
  404e11:	0f 84 30 fb ff ff    	je     404947 <main+0x547>
  404e17:	be 65 32 41 00       	mov    $0x413265,%esi
  404e1c:	48 8d bd d0 f3 ff ff 	lea    -0xc30(%rbp),%rdi
  404e23:	e8 98 e2 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404e28:	83 f8 01             	cmp    $0x1,%eax
  404e2b:	19 c0                	sbb    %eax,%eax
  404e2d:	83 c0 04             	add    $0x4,%eax
  404e30:	e9 12 fb ff ff       	jmpq   404947 <main+0x547>
  404e35:	48 8b bd 50 f5 ff ff 	mov    -0xab0(%rbp),%rdi
  404e3c:	4c 39 ef             	cmp    %r13,%rdi
  404e3f:	0f 84 e3 fd ff ff    	je     404c28 <main+0x828>
  404e45:	48 8b 85 60 f5 ff ff 	mov    -0xaa0(%rbp),%rax
  404e4c:	48 8d 70 01          	lea    0x1(%rax),%rsi
  404e50:	e8 ab e4 ff ff       	callq  403300 <_ZdlPvm@plt>
  404e55:	e9 ce fd ff ff       	jmpq   404c28 <main+0x828>
  404e5a:	48 8b 85 e8 f1 ff ff 	mov    -0xe18(%rbp),%rax
  404e61:	48 8b 95 e0 f1 ff ff 	mov    -0xe20(%rbp),%rdx
  404e68:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  404e6f:	48 8b 74 10 08       	mov    0x8(%rax,%rdx,1),%rsi
  404e74:	e8 d7 79 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  404e79:	48 8b 95 00 f6 ff ff 	mov    -0xa00(%rbp),%rdx
  404e80:	41 b8 0a 00 00 00    	mov    $0xa,%r8d
  404e86:	31 c9                	xor    %ecx,%ecx
  404e88:	be 77 30 41 00       	mov    $0x413077,%esi
  404e8d:	bf d0 33 40 00       	mov    $0x4033d0,%edi
  404e92:	e8 b9 b7 00 00       	callq  410650 <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_>
  404e97:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  404e9e:	89 85 bc f1 ff ff    	mov    %eax,-0xe44(%rbp)
  404ea4:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  404eab:	48 39 c7             	cmp    %rax,%rdi
  404eae:	0f 85 eb f8 ff ff    	jne    40479f <main+0x39f>
  404eb4:	e9 b7 f6 ff ff       	jmpq   404570 <main+0x170>
  404eb9:	be 6d 32 41 00       	mov    $0x41326d,%esi
  404ebe:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  404ec5:	e8 f6 e1 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404eca:	85 c0                	test   %eax,%eax
  404ecc:	0f 85 56 fd ff ff    	jne    404c28 <main+0x828>
  404ed2:	83 bd 18 f2 ff ff 04 	cmpl   $0x4,-0xde8(%rbp)
  404ed9:	0f 84 49 fd ff ff    	je     404c28 <main+0x828>
  404edf:	80 bd d4 f1 ff ff 00 	cmpb   $0x0,-0xe2c(%rbp)
  404ee6:	0f 85 3c fd ff ff    	jne    404c28 <main+0x828>
  404eec:	41 bd 02 00 00 00    	mov    $0x2,%r13d
  404ef2:	e9 7f fa ff ff       	jmpq   404976 <main+0x576>
  404ef7:	0f b6 8d 08 f2 ff ff 	movzbl -0xdf8(%rbp),%ecx
  404efe:	0f b6 85 09 f2 ff ff 	movzbl -0xdf7(%rbp),%eax
  404f05:	89 f2                	mov    %esi,%edx
  404f07:	09 c8                	or     %ecx,%eax
  404f09:	88 85 d0 f1 ff ff    	mov    %al,-0xe30(%rbp)
  404f0f:	48 8b 85 28 f2 ff ff 	mov    -0xdd8(%rbp),%rax
  404f16:	0b 95 04 f2 ff ff    	or     -0xdfc(%rbp),%edx
  404f1c:	88 95 11 f2 ff ff    	mov    %dl,-0xdef(%rbp)
  404f22:	48 85 c0             	test   %rax,%rax
  404f25:	74 24                	je     404f4b <main+0xb4b>
  404f27:	80 bd 07 f2 ff ff 01 	cmpb   $0x1,-0xdf9(%rbp)
  404f2e:	0f 85 f4 fc ff ff    	jne    404c28 <main+0x828>
  404f34:	48 3d ff 01 00 00    	cmp    $0x1ff,%rax
  404f3a:	0f 86 e8 fc ff ff    	jbe    404c28 <main+0x828>
  404f40:	a9 ff 01 00 00       	test   $0x1ff,%eax
  404f45:	0f 85 dd fc ff ff    	jne    404c28 <main+0x828>
  404f4b:	83 bd 18 f2 ff ff 00 	cmpl   $0x0,-0xde8(%rbp)
  404f52:	0f 84 fe 09 00 00    	je     405956 <main+0x1556>
  404f58:	84 d2                	test   %dl,%dl
  404f5a:	0f 85 fe 09 00 00    	jne    40595e <main+0x155e>
  404f60:	80 bd d0 f1 ff ff 00 	cmpb   $0x0,-0xe30(%rbp)
  404f67:	0f 85 ab 0b 00 00    	jne    405b18 <main+0x1718>
  404f6d:	80 bd 05 f2 ff ff 00 	cmpb   $0x0,-0xdfb(%rbp)
  404f74:	75 0d                	jne    404f83 <main+0xb83>
  404f76:	80 bd 07 f2 ff ff 00 	cmpb   $0x0,-0xdf9(%rbp)
  404f7d:	0f 84 a5 fc ff ff    	je     404c28 <main+0x828>
  404f83:	48 83 bd b0 f1 ff ff 	cmpq   $0x0,-0xe50(%rbp)
  404f8a:	00 
  404f8b:	48 c7 85 38 f2 ff ff 	movq   $0x10,-0xdc8(%rbp)
  404f92:	10 00 00 00 
  404f96:	0f 85 77 0d 00 00    	jne    405d13 <main+0x1913>
  404f9c:	c6 85 d0 f1 ff ff 00 	movb   $0x0,-0xe30(%rbp)
  404fa3:	31 d2                	xor    %edx,%edx
  404fa5:	48 c7 85 40 f2 ff ff 	movq   $0x0,-0xdc0(%rbp)
  404fac:	00 00 00 00 
  404fb0:	48 8b bd 30 f2 ff ff 	mov    -0xdd0(%rbp),%rdi
  404fb7:	48 8d 47 ff          	lea    -0x1(%rdi),%rax
  404fbb:	48 3d ff ff ff 00    	cmp    $0xffffff,%rax
  404fc1:	0f 87 61 fc ff ff    	ja     404c28 <main+0x828>
  404fc7:	0f b6 85 06 f2 ff ff 	movzbl -0xdfa(%rbp),%eax
  404fce:	83 f0 01             	xor    $0x1,%eax
  404fd1:	48 81 ff 00 00 01 00 	cmp    $0x10000,%rdi
  404fd8:	40 0f 95 c7          	setne  %dil
  404fdc:	40 20 f8             	and    %dil,%al
  404fdf:	88 85 bb f1 ff ff    	mov    %al,-0xe45(%rbp)
  404fe5:	0f 85 3d fc ff ff    	jne    404c28 <main+0x828>
  404feb:	31 c0                	xor    %eax,%eax
  404fed:	40 84 f6             	test   %sil,%sil
  404ff0:	75 10                	jne    405002 <main+0xc02>
  404ff2:	b8 01 00 00 00       	mov    $0x1,%eax
  404ff7:	84 d2                	test   %dl,%dl
  404ff9:	75 07                	jne    405002 <main+0xc02>
  404ffb:	b8 03 00 00 00       	mov    $0x3,%eax
  405000:	29 c8                	sub    %ecx,%eax
  405002:	83 bd a8 f1 ff ff 00 	cmpl   $0x0,-0xe58(%rbp)
  405009:	89 85 1c f2 ff ff    	mov    %eax,-0xde4(%rbp)
  40500f:	0f 85 02 0a 00 00    	jne    405a17 <main+0x1617>
  405015:	80 bd 05 f2 ff ff 01 	cmpb   $0x1,-0xdfb(%rbp)
  40501c:	19 c0                	sbb    %eax,%eax
  40501e:	83 e0 04             	and    $0x4,%eax
  405021:	83 c0 08             	add    $0x8,%eax
  405024:	89 85 20 f2 ff ff    	mov    %eax,-0xde0(%rbp)
  40502a:	48 8d 85 24 f2 ff ff 	lea    -0xddc(%rbp),%rax
  405031:	48 8d b5 00 f6 ff ff 	lea    -0xa00(%rbp),%rsi
  405038:	31 c9                	xor    %ecx,%ecx
  40503a:	31 d2                	xor    %edx,%edx
  40503c:	bf e0 75 40 00       	mov    $0x4075e0,%edi
  405041:	c7 85 24 f2 ff ff 00 	movl   $0x0,-0xddc(%rbp)
  405048:	00 00 00 
  40504b:	c6 85 12 f2 ff ff 01 	movb   $0x1,-0xdee(%rbp)
  405052:	48 89 85 00 f6 ff ff 	mov    %rax,-0xa00(%rbp)
  405059:	4c 8d bd 50 f5 ff ff 	lea    -0xab0(%rbp),%r15
  405060:	e8 cb e3 ff ff       	callq  403430 <GOMP_parallel@plt>
  405065:	8b b5 24 f2 ff ff    	mov    -0xddc(%rbp),%esi
  40506b:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40506f:	4c 89 ff             	mov    %r15,%rdi
  405072:	48 c7 85 d0 f5 ff ff 	movq   $0x0,-0xa30(%rbp)
  405079:	00 00 00 00 
  40507d:	48 c7 85 d8 f5 ff ff 	movq   $0x0,-0xa28(%rbp)
  405084:	00 00 00 00 
  405088:	c6 85 e0 f5 ff ff 00 	movb   $0x0,-0xa20(%rbp)
  40508f:	c5 fd 7f 85 50 f5 ff 	vmovdqa %ymm0,-0xab0(%rbp)
  405096:	ff 
  405097:	c5 fd 7f 85 70 f5 ff 	vmovdqa %ymm0,-0xa90(%rbp)
  40509e:	ff 
  40509f:	c5 fd 7f 85 90 f5 ff 	vmovdqa %ymm0,-0xa70(%rbp)
  4050a6:	ff 
  4050a7:	c5 fd 7f 85 b0 f5 ff 	vmovdqa %ymm0,-0xa50(%rbp)
  4050ae:	ff 
  4050af:	c5 f8 77             	vzeroupper 
  4050b2:	e8 29 ae 00 00       	callq  40fee0 <_ZN8Counters4openEi>
  4050b7:	0f b6 bd 11 f2 ff ff 	movzbl -0xdef(%rbp),%edi
  4050be:	48 c7 85 48 f2 ff ff 	movq   $0x0,-0xdb8(%rbp)
  4050c5:	00 00 00 00 
  4050c9:	48 c7 85 50 f2 ff ff 	movq   $0x0,-0xdb0(%rbp)
  4050d0:	00 00 00 00 
  4050d4:	48 c7 85 58 f2 ff ff 	movq   $0x0,-0xda8(%rbp)
  4050db:	00 00 00 00 
  4050df:	48 c7 85 60 f2 ff ff 	movq   $0x0,-0xda0(%rbp)
  4050e6:	00 00 00 00 
  4050ea:	48 c7 85 68 f2 ff ff 	movq   $0x0,-0xd98(%rbp)
  4050f1:	00 00 00 00 
  4050f5:	48 c7 85 90 f2 ff ff 	movq   $0x0,-0xd70(%rbp)
  4050fc:	00 00 00 00 
  405100:	48 c7 85 98 f2 ff ff 	movq   $0x0,-0xd68(%rbp)
  405107:	00 00 00 00 
  40510b:	48 c7 85 a0 f2 ff ff 	movq   $0x0,-0xd60(%rbp)
  405112:	00 00 00 00 
  405116:	48 c7 85 b0 f2 ff ff 	movq   $0x0,-0xd50(%rbp)
  40511d:	00 00 00 00 
  405121:	48 c7 85 b8 f2 ff ff 	movq   $0x0,-0xd48(%rbp)
  405128:	00 00 00 00 
  40512c:	48 c7 85 c0 f2 ff ff 	movq   $0x0,-0xd40(%rbp)
  405133:	00 00 00 00 
  405137:	48 c7 85 d0 f2 ff ff 	movq   $0x0,-0xd30(%rbp)
  40513e:	00 00 00 00 
  405142:	48 c7 85 d8 f2 ff ff 	movq   $0x0,-0xd28(%rbp)
  405149:	00 00 00 00 
  40514d:	48 c7 85 e0 f2 ff ff 	movq   $0x0,-0xd20(%rbp)
  405154:	00 00 00 00 
  405158:	48 c7 85 f0 f2 ff ff 	movq   $0x0,-0xd10(%rbp)
  40515f:	00 00 00 00 
  405163:	48 c7 85 f8 f2 ff ff 	movq   $0x0,-0xd08(%rbp)
  40516a:	00 00 00 00 
  40516e:	48 c7 85 00 f3 ff ff 	movq   $0x0,-0xd00(%rbp)
  405175:	00 00 00 00 
  405179:	48 c7 85 70 f2 ff ff 	movq   $0x0,-0xd90(%rbp)
  405180:	00 00 00 00 
  405184:	0f b6 85 05 f2 ff ff 	movzbl -0xdfb(%rbp),%eax
  40518b:	40 84 ff             	test   %dil,%dil
  40518e:	0f 85 b8 09 00 00    	jne    405b4c <main+0x174c>
  405194:	80 bd d0 f1 ff ff 00 	cmpb   $0x0,-0xe30(%rbp)
  40519b:	0f 85 6c 0a 00 00    	jne    405c0d <main+0x180d>
  4051a1:	84 c0                	test   %al,%al
  4051a3:	0f 84 78 01 00 00    	je     405321 <main+0xf21>
  4051a9:	8b 85 20 f2 ff ff    	mov    -0xde0(%rbp),%eax
  4051af:	c1 e0 03             	shl    $0x3,%eax
  4051b2:	48 63 f0             	movslq %eax,%rsi
  4051b5:	0f 89 64 0a 00 00    	jns    405c1f <main+0x181f>
  4051bb:	48 f7 de             	neg    %rsi
  4051be:	31 c0                	xor    %eax,%eax
  4051c0:	f3 48 0f bc c6       	tzcnt  %rsi,%rax
  4051c5:	b9 06 00 00 00       	mov    $0x6,%ecx
  4051ca:	39 c8                	cmp    %ecx,%eax
  4051cc:	0f 4e c8             	cmovle %eax,%ecx
  4051cf:	c4 e2 fb f7 d6       	shrx   %rax,%rsi,%rdx
  4051d4:	b8 01 00 00 00       	mov    $0x1,%eax
  4051d9:	eb 0d                	jmp    4051e8 <main+0xde8>
  4051db:	45 31 c0             	xor    %r8d,%r8d
  4051de:	f3 4c 0f bc c2       	tzcnt  %rdx,%r8
  4051e3:	c4 e2 bb f7 d2       	shrx   %r8,%rdx,%rdx
  4051e8:	48 39 d0             	cmp    %rdx,%rax
  4051eb:	76 02                	jbe    4051ef <main+0xdef>
  4051ed:	48 92                	xchg   %rax,%rdx
  4051ef:	48 29 c2             	sub    %rax,%rdx
  4051f2:	75 e7                	jne    4051db <main+0xddb>
  4051f4:	c4 e2 f1 f7 c8       	shlx   %rcx,%rax,%rcx
  4051f9:	31 d2                	xor    %edx,%edx
  4051fb:	b8 40 00 00 00       	mov    $0x40,%eax
  405200:	48 f7 f1             	div    %rcx
  405203:	48 0f af c6          	imul   %rsi,%rax
  405207:	48 89 c1             	mov    %rax,%rcx
  40520a:	40 84 ff             	test   %dil,%dil
  40520d:	0f 85 46 09 00 00    	jne    405b59 <main+0x1759>
  405213:	48 8b 85 c8 f1 ff ff 	mov    -0xe38(%rbp),%rax
  40521a:	31 d2                	xor    %edx,%edx
  40521c:	48 c1 e8 04          	shr    $0x4,%rax
  405220:	48 f7 f1             	div    %rcx
  405223:	48 0f af c1          	imul   %rcx,%rax
  405227:	48 89 85 48 f2 ff ff 	mov    %rax,-0xdb8(%rbp)
  40522e:	48 85 c0             	test   %rax,%rax
  405231:	0f 84 51 09 00 00    	je     405b88 <main+0x1788>
  405237:	ba 02 00 00 00       	mov    $0x2,%edx
  40523c:	48 0f af d0          	imul   %rax,%rdx
  405240:	44 0f b6 a5 d4 f1 ff 	movzbl -0xe2c(%rbp),%r12d
  405247:	ff 
  405248:	48 8d 3c c5 00 00 00 	lea    0x0(,%rax,8),%rdi
  40524f:	00 
  405250:	48 8d 1c d5 00 00 00 	lea    0x0(,%rdx,8),%rbx
  405257:	00 
  405258:	44 89 e6             	mov    %r12d,%esi
  40525b:	44 89 ea             	mov    %r13d,%edx
  40525e:	48 89 9d c8 f1 ff ff 	mov    %rbx,-0xe38(%rbp)
  405265:	e8 36 77 00 00       	callq  40c9a0 <_Z11alloc_bytesmb3Thp>
  40526a:	48 89 85 50 f2 ff ff 	mov    %rax,-0xdb0(%rbp)
  405271:	48 8b 85 48 f2 ff ff 	mov    -0xdb8(%rbp),%rax
  405278:	44 89 ea             	mov    %r13d,%edx
  40527b:	48 8d 3c c5 00 00 00 	lea    0x0(,%rax,8),%rdi
  405282:	00 
  405283:	44 89 e6             	mov    %r12d,%esi
  405286:	e8 15 77 00 00       	callq  40c9a0 <_Z11alloc_bytesmb3Thp>
  40528b:	80 bd 11 f2 ff ff 00 	cmpb   $0x0,-0xdef(%rbp)
  405292:	48 89 85 58 f2 ff ff 	mov    %rax,-0xda8(%rbp)
  405299:	74 21                	je     4052bc <main+0xebc>
  40529b:	48 8b 85 48 f2 ff ff 	mov    -0xdb8(%rbp),%rax
  4052a2:	44 89 ea             	mov    %r13d,%edx
  4052a5:	48 8d 3c c5 00 00 00 	lea    0x0(,%rax,8),%rdi
  4052ac:	00 
  4052ad:	44 89 e6             	mov    %r12d,%esi
  4052b0:	e8 eb 76 00 00       	callq  40c9a0 <_Z11alloc_bytesmb3Thp>
  4052b5:	48 89 85 60 f2 ff ff 	mov    %rax,-0xda0(%rbp)
  4052bc:	48 8d 85 18 f2 ff ff 	lea    -0xde8(%rbp),%rax
  4052c3:	c4 e1 f9 6e c0       	vmovq  %rax,%xmm0
  4052c8:	48 8d 85 48 f2 ff ff 	lea    -0xdb8(%rbp),%rax
  4052cf:	c4 e3 f9 22 c0 01    	vpinsrq $0x1,%rax,%xmm0,%xmm0
  4052d5:	48 8d 85 50 f2 ff ff 	lea    -0xdb0(%rbp),%rax
  4052dc:	c5 f9 7f 85 00 f6 ff 	vmovdqa %xmm0,-0xa00(%rbp)
  4052e3:	ff 
  4052e4:	c4 e1 f9 6e c0       	vmovq  %rax,%xmm0
  4052e9:	48 8d 85 58 f2 ff ff 	lea    -0xda8(%rbp),%rax
  4052f0:	c4 e3 f9 22 c0 01    	vpinsrq $0x1,%rax,%xmm0,%xmm0
  4052f6:	31 c9                	xor    %ecx,%ecx
  4052f8:	48 8d 85 60 f2 ff ff 	lea    -0xda0(%rbp),%rax
  4052ff:	31 d2                	xor    %edx,%edx
  405301:	48 8d b5 00 f6 ff ff 	lea    -0xa00(%rbp),%rsi
  405308:	bf 50 c0 40 00       	mov    $0x40c050,%edi
  40530d:	48 89 85 20 f6 ff ff 	mov    %rax,-0x9e0(%rbp)
  405314:	c5 f9 7f 85 10 f6 ff 	vmovdqa %xmm0,-0x9f0(%rbp)
  40531b:	ff 
  40531c:	e8 0f e1 ff ff       	callq  403430 <GOMP_parallel@plt>
  405321:	48 83 bd 40 f2 ff ff 	cmpq   $0x0,-0xdc0(%rbp)
  405328:	00 
  405329:	48 c7 85 10 f3 ff ff 	movq   $0x0,-0xcf0(%rbp)
  405330:	00 00 00 00 
  405334:	48 c7 85 18 f3 ff ff 	movq   $0x0,-0xce8(%rbp)
  40533b:	00 00 00 00 
  40533f:	48 c7 85 20 f3 ff ff 	movq   $0x0,-0xce0(%rbp)
  405346:	00 00 00 00 
  40534a:	48 c7 85 30 f3 ff ff 	movq   $0x0,-0xcd0(%rbp)
  405351:	00 00 00 00 
  405355:	48 c7 85 38 f3 ff ff 	movq   $0x0,-0xcc8(%rbp)
  40535c:	00 00 00 00 
  405360:	48 c7 85 40 f3 ff ff 	movq   $0x0,-0xcc0(%rbp)
  405367:	00 00 00 00 
  40536b:	48 c7 85 50 f3 ff ff 	movq   $0x0,-0xcb0(%rbp)
  405372:	00 00 00 00 
  405376:	48 c7 85 58 f3 ff ff 	movq   $0x0,-0xca8(%rbp)
  40537d:	00 00 00 00 
  405381:	48 c7 85 60 f3 ff ff 	movq   $0x0,-0xca0(%rbp)
  405388:	00 00 00 00 
  40538c:	48 c7 85 70 f3 ff ff 	movq   $0x0,-0xc90(%rbp)
  405393:	00 00 00 00 
  405397:	48 c7 85 78 f3 ff ff 	movq   $0x0,-0xc88(%rbp)
  40539e:	00 00 00 00 
  4053a2:	48 c7 85 80 f3 ff ff 	movq   $0x0,-0xc80(%rbp)
  4053a9:	00 00 00 00 
  4053ad:	0f 84 6a 01 00 00    	je     40551d <main+0x111d>
  4053b3:	b8 06 00 00 00       	mov    $0x6,%eax
  4053b8:	31 db                	xor    %ebx,%ebx
  4053ba:	45 31 e4             	xor    %r12d,%r12d
  4053bd:	c4 62 fb f7 b5 48 f2 	shrx   %rax,-0xdb8(%rbp),%r14
  4053c4:	ff ff 
  4053c6:	eb 78                	jmp    405440 <main+0x1040>
  4053c8:	48 63 c8             	movslq %eax,%rcx
  4053cb:	31 d2                	xor    %edx,%edx
  4053cd:	48 89 d8             	mov    %rbx,%rax
  4053d0:	48 f7 f1             	div    %rcx
  4053d3:	48 8d b5 00 f6 ff ff 	lea    -0xa00(%rbp),%rsi
  4053da:	48 8d bd 10 f3 ff ff 	lea    -0xcf0(%rbp),%rdi
  4053e1:	48 c1 e0 06          	shl    $0x6,%rax
  4053e5:	48 89 85 00 f6 ff ff 	mov    %rax,-0xa00(%rbp)
  4053ec:	48 8d 85 f0 f2 ff ff 	lea    -0xd10(%rbp),%rax
  4053f3:	48 89 85 e8 f1 ff ff 	mov    %rax,-0xe18(%rbp)
  4053fa:	e8 81 a1 00 00       	callq  40f580 <_ZNSt6vectorImSaImEE12emplace_backIJmEEERmDpOT_.isra.0>
  4053ff:	48 63 8d 24 f2 ff ff 	movslq -0xddc(%rbp),%rcx
  405406:	4c 01 f3             	add    %r14,%rbx
  405409:	48 89 d8             	mov    %rbx,%rax
  40540c:	31 d2                	xor    %edx,%edx
  40540e:	48 f7 f1             	div    %rcx
  405411:	48 8d b5 00 f6 ff ff 	lea    -0xa00(%rbp),%rsi
  405418:	48 8d bd 30 f3 ff ff 	lea    -0xcd0(%rbp),%rdi
  40541f:	41 ff c4             	inc    %r12d
  405422:	48 c1 e0 06          	shl    $0x6,%rax
  405426:	48 89 85 00 f6 ff ff 	mov    %rax,-0xa00(%rbp)
  40542d:	48 8d 85 f0 f2 ff ff 	lea    -0xd10(%rbp),%rax
  405434:	48 89 85 e8 f1 ff ff 	mov    %rax,-0xe18(%rbp)
  40543b:	e8 40 a1 00 00       	callq  40f580 <_ZNSt6vectorImSaImEE12emplace_backIJmEEERmDpOT_.isra.0>
  405440:	8b 85 24 f2 ff ff    	mov    -0xddc(%rbp),%eax
  405446:	44 39 e0             	cmp    %r12d,%eax
  405449:	0f 8f 79 ff ff ff    	jg     4053c8 <main+0xfc8>
  40544f:	4c 8b b5 18 f3 ff ff 	mov    -0xce8(%rbp),%r14
  405456:	4c 8b a5 10 f3 ff ff 	mov    -0xcf0(%rbp),%r12
  40545d:	48 8b bd 50 f3 ff ff 	mov    -0xcb0(%rbp),%rdi
  405464:	48 8b 95 60 f3 ff ff 	mov    -0xca0(%rbp),%rdx
  40546b:	4c 89 f3             	mov    %r14,%rbx
  40546e:	4c 29 e3             	sub    %r12,%rbx
  405471:	48 29 fa             	sub    %rdi,%rdx
  405474:	48 39 d3             	cmp    %rdx,%rbx
  405477:	0f 87 02 08 00 00    	ja     405c7f <main+0x187f>
  40547d:	4c 8b 85 58 f3 ff ff 	mov    -0xca8(%rbp),%r8
  405484:	4c 89 c2             	mov    %r8,%rdx
  405487:	48 29 fa             	sub    %rdi,%rdx
  40548a:	48 39 d3             	cmp    %rdx,%rbx
  40548d:	0f 87 97 07 00 00    	ja     405c2a <main+0x182a>
  405493:	4d 39 e6             	cmp    %r12,%r14
  405496:	74 18                	je     4054b0 <main+0x10b0>
  405498:	48 89 da             	mov    %rbx,%rdx
  40549b:	4c 89 e6             	mov    %r12,%rsi
  40549e:	e8 fd df ff ff       	callq  4034a0 <memmove@plt>
  4054a3:	8b 85 24 f2 ff ff    	mov    -0xddc(%rbp),%eax
  4054a9:	48 8b bd 50 f3 ff ff 	mov    -0xcb0(%rbp),%rdi
  4054b0:	4c 8b 85 70 f3 ff ff 	mov    -0xc90(%rbp),%r8
  4054b7:	48 8b 95 80 f3 ff ff 	mov    -0xc80(%rbp),%rdx
  4054be:	48 01 df             	add    %rbx,%rdi
  4054c1:	4c 63 e0             	movslq %eax,%r12
  4054c4:	4c 29 c2             	sub    %r8,%rdx
  4054c7:	48 89 bd 58 f3 ff ff 	mov    %rdi,-0xca8(%rbp)
  4054ce:	49 39 d4             	cmp    %rdx,%r12
  4054d1:	0f 87 be 1a 00 00    	ja     406f95 <main+0x2b95>
  4054d7:	48 8b bd 78 f3 ff ff 	mov    -0xc88(%rbp),%rdi
  4054de:	48 89 fa             	mov    %rdi,%rdx
  4054e1:	4c 29 c2             	sub    %r8,%rdx
  4054e4:	49 39 d4             	cmp    %rdx,%r12
  4054e7:	0f 86 76 1a 00 00    	jbe    406f63 <main+0x2b63>
  4054ed:	48 85 d2             	test   %rdx,%rdx
  4054f0:	0f 85 c7 1d 00 00    	jne    4072bd <main+0x2ebd>
  4054f6:	48 89 f8             	mov    %rdi,%rax
  4054f9:	48 2b 85 70 f3 ff ff 	sub    -0xc90(%rbp),%rax
  405500:	4c 89 e2             	mov    %r12,%rdx
  405503:	48 29 c2             	sub    %rax,%rdx
  405506:	74 0e                	je     405516 <main+0x1116>
  405508:	48 8d 1c 17          	lea    (%rdi,%rdx,1),%rbx
  40550c:	31 f6                	xor    %esi,%esi
  40550e:	e8 8d dc ff ff       	callq  4031a0 <memset@plt>
  405513:	48 89 df             	mov    %rbx,%rdi
  405516:	48 89 bd 78 f3 ff ff 	mov    %rdi,-0xc88(%rbp)
  40551d:	48 8d 85 f0 f2 ff ff 	lea    -0xd10(%rbp),%rax
  405524:	c4 e1 f9 6e e8       	vmovq  %rax,%xmm5
  405529:	48 89 85 e8 f1 ff ff 	mov    %rax,-0xe18(%rbp)
  405530:	48 8d 85 70 f2 ff ff 	lea    -0xd90(%rbp),%rax
  405537:	c4 e3 d1 22 f8 01    	vpinsrq $0x1,%rax,%xmm5,%xmm7
  40553d:	80 bd 07 f2 ff ff 00 	cmpb   $0x0,-0xdf9(%rbp)
  405544:	c5 f9 7f bd f0 f1 ff 	vmovdqa %xmm7,-0xe10(%rbp)
  40554b:	ff 
  40554c:	0f 84 66 01 00 00    	je     4056b8 <main+0x12b8>
  405552:	80 bd d8 f1 ff ff 00 	cmpb   $0x0,-0xe28(%rbp)
  405559:	0f 84 b0 19 00 00    	je     406f0f <main+0x2b0f>
  40555f:	48 8b 85 c8 f1 ff ff 	mov    -0xe38(%rbp),%rax
  405566:	48 25 00 fe ff ff    	and    $0xfffffffffffffe00,%rax
  40556c:	48 89 85 70 f2 ff ff 	mov    %rax,-0xd90(%rbp)
  405573:	48 3d ff 01 00 00    	cmp    $0x1ff,%rax
  405579:	0f 86 d9 19 00 00    	jbe    406f58 <main+0x2b58>
  40557f:	48 63 b5 24 f2 ff ff 	movslq -0xddc(%rbp),%rsi
  405586:	48 8d 9d 90 f2 ff ff 	lea    -0xd70(%rbp),%rbx
  40558d:	48 0f af c6          	imul   %rsi,%rax
  405591:	48 8d 95 00 f6 ff ff 	lea    -0xa00(%rbp),%rdx
  405598:	48 89 df             	mov    %rbx,%rdi
  40559b:	48 89 85 c8 f1 ff ff 	mov    %rax,-0xe38(%rbp)
  4055a2:	48 c7 85 00 f6 ff ff 	movq   $0x0,-0xa00(%rbp)
  4055a9:	00 00 00 00 
  4055ad:	e8 7e b3 00 00       	callq  410930 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_>
  4055b2:	4c 8d a5 b0 f2 ff ff 	lea    -0xd50(%rbp),%r12
  4055b9:	48 63 b5 24 f2 ff ff 	movslq -0xddc(%rbp),%rsi
  4055c0:	48 8d 95 00 f6 ff ff 	lea    -0xa00(%rbp),%rdx
  4055c7:	4c 89 e7             	mov    %r12,%rdi
  4055ca:	48 c7 85 00 f6 ff ff 	movq   $0x0,-0xa00(%rbp)
  4055d1:	00 00 00 00 
  4055d5:	e8 56 b6 00 00       	callq  410c30 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd>
  4055da:	48 63 b5 24 f2 ff ff 	movslq -0xddc(%rbp),%rsi
  4055e1:	48 8d 95 00 f6 ff ff 	lea    -0xa00(%rbp),%rdx
  4055e8:	48 8d bd d0 f2 ff ff 	lea    -0xd30(%rbp),%rdi
  4055ef:	48 c7 85 00 f6 ff ff 	movq   $0x0,-0xa00(%rbp)
  4055f6:	00 00 00 00 
  4055fa:	e8 31 b9 00 00       	callq  410f30 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm>
  4055ff:	48 63 b5 24 f2 ff ff 	movslq -0xddc(%rbp),%rsi
  405606:	48 8b bd e8 f1 ff ff 	mov    -0xe18(%rbp),%rdi
  40560d:	48 8d 95 00 f6 ff ff 	lea    -0xa00(%rbp),%rdx
  405614:	48 c7 85 00 f6 ff ff 	movq   $0x0,-0xa00(%rbp)
  40561b:	00 00 00 00 
  40561f:	48 c7 85 08 f6 ff ff 	movq   $0x0,-0x9f8(%rbp)
  405626:	00 00 00 00 
  40562a:	48 c7 85 10 f6 ff ff 	movq   $0x0,-0x9f0(%rbp)
  405631:	00 00 00 00 
  405635:	e8 e6 be 00 00       	callq  411520 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_>
  40563a:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  405641:	48 85 ff             	test   %rdi,%rdi
  405644:	74 0f                	je     405655 <main+0x1255>
  405646:	48 8b b5 10 f6 ff ff 	mov    -0x9f0(%rbp),%rsi
  40564d:	48 29 fe             	sub    %rdi,%rsi
  405650:	e8 ab dc ff ff       	callq  403300 <_ZdlPvm@plt>
  405655:	0f b6 85 d4 f1 ff ff 	movzbl -0xe2c(%rbp),%eax
  40565c:	c5 f9 6f a5 f0 f1 ff 	vmovdqa -0xe10(%rbp),%xmm4
  405663:	ff 
  405664:	88 85 34 f6 ff ff    	mov    %al,-0x9cc(%rbp)
  40566a:	48 8d 85 28 f2 ff ff 	lea    -0xdd8(%rbp),%rax
  405671:	48 89 85 00 f6 ff ff 	mov    %rax,-0xa00(%rbp)
  405678:	31 c9                	xor    %ecx,%ecx
  40567a:	48 8d 85 18 f2 ff ff 	lea    -0xde8(%rbp),%rax
  405681:	31 d2                	xor    %edx,%edx
  405683:	48 8d b5 00 f6 ff ff 	lea    -0xa00(%rbp),%rsi
  40568a:	bf 00 f3 40 00       	mov    $0x40f300,%edi
  40568f:	44 89 ad 30 f6 ff ff 	mov    %r13d,-0x9d0(%rbp)
  405696:	48 89 85 08 f6 ff ff 	mov    %rax,-0x9f8(%rbp)
  40569d:	48 89 9d 10 f6 ff ff 	mov    %rbx,-0x9f0(%rbp)
  4056a4:	4c 89 a5 18 f6 ff ff 	mov    %r12,-0x9e8(%rbp)
  4056ab:	c5 f9 7f a5 20 f6 ff 	vmovdqa %xmm4,-0x9e0(%rbp)
  4056b2:	ff 
  4056b3:	e8 78 dd ff ff       	callq  403430 <GOMP_parallel@plt>
  4056b8:	80 bd 06 f2 ff ff 00 	cmpb   $0x0,-0xdfa(%rbp)
  4056bf:	0f 84 69 06 00 00    	je     405d2e <main+0x192e>
  4056c5:	83 bd 24 f2 ff ff 01 	cmpl   $0x1,-0xddc(%rbp)
  4056cc:	0f 85 4a ec ff ff    	jne    40431c <main.cold+0x4a1>
  4056d2:	48 8b 85 c8 f1 ff ff 	mov    -0xe38(%rbp),%rax
  4056d9:	48 c1 e8 06          	shr    $0x6,%rax
  4056dd:	48 89 85 48 f2 ff ff 	mov    %rax,-0xdb8(%rbp)
  4056e4:	48 83 f8 01          	cmp    $0x1,%rax
  4056e8:	0f 86 6a 18 00 00    	jbe    406f58 <main+0x2b58>
  4056ee:	48 c1 e0 06          	shl    $0x6,%rax
  4056f2:	0f b6 b5 d4 f1 ff ff 	movzbl -0xe2c(%rbp),%esi
  4056f9:	48 89 c7             	mov    %rax,%rdi
  4056fc:	44 89 ea             	mov    %r13d,%edx
  4056ff:	48 89 85 c8 f1 ff ff 	mov    %rax,-0xe38(%rbp)
  405706:	e8 95 72 00 00       	callq  40c9a0 <_Z11alloc_bytesmb3Thp>
  40570b:	4c 8b a5 48 f2 ff ff 	mov    -0xdb8(%rbp),%r12
  405712:	48 89 85 d8 f1 ff ff 	mov    %rax,-0xe28(%rbp)
  405719:	48 b8 ff ff ff ff ff 	movabs $0xfffffffffffffff,%rax
  405720:	ff ff 0f 
  405723:	49 39 c4             	cmp    %rax,%r12
  405726:	0f 87 6b 19 00 00    	ja     407097 <main+0x2c97>
  40572c:	4a 8d 1c e5 00 00 00 	lea    0x0(,%r12,8),%rbx
  405733:	00 
  405734:	4d 85 e4             	test   %r12,%r12
  405737:	0f 84 96 1b 00 00    	je     4072d3 <main+0x2ed3>
  40573d:	48 89 df             	mov    %rbx,%rdi
  405740:	e8 ab db ff ff       	callq  4032f0 <_Znwm@plt>
  405745:	49 ff cc             	dec    %r12
  405748:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
  40574f:	49 89 c6             	mov    %rax,%r14
  405752:	4c 8d 2c 18          	lea    (%rax,%rbx,1),%r13
  405756:	48 8d 78 08          	lea    0x8(%rax),%rdi
  40575a:	74 0e                	je     40576a <main+0x136a>
  40575c:	48 8d 53 f8          	lea    -0x8(%rbx),%rdx
  405760:	31 f6                	xor    %esi,%esi
  405762:	e8 39 da ff ff       	callq  4031a0 <memset@plt>
  405767:	4c 89 ef             	mov    %r13,%rdi
  40576a:	48 89 fa             	mov    %rdi,%rdx
  40576d:	4c 29 f2             	sub    %r14,%rdx
  405770:	48 c1 ea 03          	shr    $0x3,%rdx
  405774:	31 c0                	xor    %eax,%eax
  405776:	eb 07                	jmp    40577f <main+0x137f>
  405778:	49 89 04 c6          	mov    %rax,(%r14,%rax,8)
  40577c:	48 ff c0             	inc    %rax
  40577f:	48 39 d0             	cmp    %rdx,%rax
  405782:	75 f4                	jne    405778 <main+0x1378>
  405784:	48 c7 85 00 f6 ff ff 	movq   $0x7,-0xa00(%rbp)
  40578b:	07 00 00 00 
  40578f:	ba 01 00 00 00       	mov    $0x1,%edx
  405794:	48 be 2d 7f 95 4c 2d 	movabs $0x5851f42d4c957f2d,%rsi
  40579b:	f4 51 58 
  40579e:	48 8b 84 d5 f8 f5 ff 	mov    -0xa08(%rbp,%rdx,8),%rax
  4057a5:	ff 
  4057a6:	48 89 c1             	mov    %rax,%rcx
  4057a9:	48 c1 e9 3e          	shr    $0x3e,%rcx
  4057ad:	48 31 c8             	xor    %rcx,%rax
  4057b0:	48 0f af c6          	imul   %rsi,%rax
  4057b4:	48 01 d0             	add    %rdx,%rax
  4057b7:	48 89 84 d5 00 f6 ff 	mov    %rax,-0xa00(%rbp,%rdx,8)
  4057be:	ff 
  4057bf:	48 ff c2             	inc    %rdx
  4057c2:	48 81 fa 38 01 00 00 	cmp    $0x138,%rdx
  4057c9:	75 d3                	jne    40579e <main+0x139e>
  4057cb:	48 89 fe             	mov    %rdi,%rsi
  4057ce:	48 8d 95 00 f6 ff ff 	lea    -0xa00(%rbp),%rdx
  4057d5:	4c 89 f7             	mov    %r14,%rdi
  4057d8:	48 c7 45 c0 38 01 00 	movq   $0x138,-0x40(%rbp)
  4057df:	00 
  4057e0:	e8 bb c3 00 00       	callq  411ba0 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_>
  4057e5:	48 8b b5 48 f2 ff ff 	mov    -0xdb8(%rbp),%rsi
  4057ec:	31 c9                	xor    %ecx,%ecx
  4057ee:	eb 2d                	jmp    40581d <main+0x141d>
  4057f0:	48 ff c1             	inc    %rcx
  4057f3:	b8 06 00 00 00       	mov    $0x6,%eax
  4057f8:	c4 c2 f9 f7 7c ce f8 	shlx   %rax,-0x8(%r14,%rcx,8),%rdi
  4057ff:	31 d2                	xor    %edx,%edx
  405801:	48 89 c8             	mov    %rcx,%rax
  405804:	48 f7 f6             	div    %rsi
  405807:	48 8b 9d d8 f1 ff ff 	mov    -0xe28(%rbp),%rbx
  40580e:	49 8b 04 d6          	mov    (%r14,%rdx,8),%rax
  405812:	48 c1 e0 06          	shl    $0x6,%rax
  405816:	48 01 d8             	add    %rbx,%rax
  405819:	48 89 04 3b          	mov    %rax,(%rbx,%rdi,1)
  40581d:	48 39 ce             	cmp    %rcx,%rsi
  405820:	75 ce                	jne    4057f0 <main+0x13f0>
  405822:	48 8b 85 d8 f1 ff ff 	mov    -0xe28(%rbp),%rax
  405829:	48 89 85 68 f2 ff ff 	mov    %rax,-0xd98(%rbp)
  405830:	4d 85 f6             	test   %r14,%r14
  405833:	74 15                	je     40584a <main+0x144a>
  405835:	4c 89 ee             	mov    %r13,%rsi
  405838:	4c 29 f6             	sub    %r14,%rsi
  40583b:	4c 89 f7             	mov    %r14,%rdi
  40583e:	e8 bd da ff ff       	callq  403300 <_ZdlPvm@plt>
  405843:	48 8b b5 48 f2 ff ff 	mov    -0xdb8(%rbp),%rsi
  40584a:	31 c0                	xor    %eax,%eax
  40584c:	eb 0d                	jmp    40585b <main+0x145b>
  40584e:	48 8b 12             	mov    (%rdx),%rdx
  405851:	48 ff c0             	inc    %rax
  405854:	48 89 95 68 f2 ff ff 	mov    %rdx,-0xd98(%rbp)
  40585b:	48 8b 95 68 f2 ff ff 	mov    -0xd98(%rbp),%rdx
  405862:	48 39 c6             	cmp    %rax,%rsi
  405865:	75 e7                	jne    40584e <main+0x144e>
  405867:	48 39 95 d8 f1 ff ff 	cmp    %rdx,-0xe28(%rbp)
  40586e:	0f 94 c0             	sete   %al
  405871:	20 85 12 f2 ff ff    	and    %al,-0xdee(%rbp)
  405877:	e9 bd 04 00 00       	jmpq   405d39 <main+0x1939>
  40587c:	be 26 32 41 00       	mov    $0x413226,%esi
  405881:	4c 89 ff             	mov    %r15,%rdi
  405884:	e8 37 d8 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  405889:	85 c0                	test   %eax,%eax
  40588b:	75 5f                	jne    4058ec <main+0x14ec>
  40588d:	48 8b 85 e8 f1 ff ff 	mov    -0xe18(%rbp),%rax
  405894:	48 8b 95 e0 f1 ff ff 	mov    -0xe20(%rbp),%rdx
  40589b:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  4058a2:	48 8b 74 10 08       	mov    0x8(%rax,%rdx,1),%rsi
  4058a7:	e8 a4 6f 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  4058ac:	48 8b 95 00 f6 ff ff 	mov    -0xa00(%rbp),%rdx
  4058b3:	41 b8 0a 00 00 00    	mov    $0xa,%r8d
  4058b9:	31 c9                	xor    %ecx,%ecx
  4058bb:	be 77 30 41 00       	mov    $0x413077,%esi
  4058c0:	bf d0 33 40 00       	mov    $0x4033d0,%edi
  4058c5:	e8 86 ad 00 00       	callq  410650 <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_>
  4058ca:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  4058d1:	89 85 a8 f1 ff ff    	mov    %eax,-0xe58(%rbp)
  4058d7:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  4058de:	48 39 c7             	cmp    %rax,%rdi
  4058e1:	0f 85 b8 ee ff ff    	jne    40479f <main+0x39f>
  4058e7:	e9 84 ec ff ff       	jmpq   404570 <main+0x170>
  4058ec:	be 2f 32 41 00       	mov    $0x41322f,%esi
  4058f1:	4c 89 ff             	mov    %r15,%rdi
  4058f4:	e8 c7 d7 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  4058f9:	85 c0                	test   %eax,%eax
  4058fb:	75 24                	jne    405921 <main+0x1521>
  4058fd:	48 8b 85 e8 f1 ff ff 	mov    -0xe18(%rbp),%rax
  405904:	48 8b 8d e0 f1 ff ff 	mov    -0xe20(%rbp),%rcx
  40590b:	48 8d bd d0 f3 ff ff 	lea    -0xc30(%rbp),%rdi
  405912:	48 8b 74 08 08       	mov    0x8(%rax,%rcx,1),%rsi
  405917:	e8 04 67 00 00       	callq  40c020 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6assignEPKc.isra.0>
  40591c:	e9 4f ec ff ff       	jmpq   404570 <main+0x170>
  405921:	be 36 32 41 00       	mov    $0x413236,%esi
  405926:	4c 89 ff             	mov    %r15,%rdi
  405929:	e8 92 d7 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  40592e:	85 c0                	test   %eax,%eax
  405930:	75 70                	jne    4059a2 <main+0x15a2>
  405932:	48 8b 85 e8 f1 ff ff 	mov    -0xe18(%rbp),%rax
  405939:	48 8b 8d e0 f1 ff ff 	mov    -0xe20(%rbp),%rcx
  405940:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  405947:	48 8b 74 08 08       	mov    0x8(%rax,%rcx,1),%rsi
  40594c:	e8 cf 66 00 00       	callq  40c020 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6assignEPKc.isra.0>
  405951:	e9 1a ec ff ff       	jmpq   404570 <main+0x170>
  405956:	84 d2                	test   %dl,%dl
  405958:	0f 84 77 f2 ff ff    	je     404bd5 <main+0x7d5>
  40595e:	48 83 bd b0 f1 ff ff 	cmpq   $0x0,-0xe50(%rbp)
  405965:	00 
  405966:	48 c7 85 38 f2 ff ff 	movq   $0x18,-0xdc8(%rbp)
  40596d:	18 00 00 00 
  405971:	ba 01 00 00 00       	mov    $0x1,%edx
  405976:	0f 84 29 f6 ff ff    	je     404fa5 <main+0xba5>
  40597c:	48 8b 85 b0 f1 ff ff 	mov    -0xe50(%rbp),%rax
  405983:	bf 18 00 00 00       	mov    $0x18,%edi
  405988:	31 d2                	xor    %edx,%edx
  40598a:	48 f7 f7             	div    %rdi
  40598d:	ba 01 00 00 00       	mov    $0x1,%edx
  405992:	48 83 e0 c0          	and    $0xffffffffffffffc0,%rax
  405996:	48 89 85 40 f2 ff ff 	mov    %rax,-0xdc0(%rbp)
  40599d:	e9 68 f2 ff ff       	jmpq   404c0a <main+0x80a>
  4059a2:	be 3c 32 41 00       	mov    $0x41323c,%esi
  4059a7:	4c 89 ff             	mov    %r15,%rdi
  4059aa:	e8 11 d7 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  4059af:	85 c0                	test   %eax,%eax
  4059b1:	0f 85 c3 00 00 00    	jne    405a7a <main+0x167a>
  4059b7:	48 8b 85 e8 f1 ff ff 	mov    -0xe18(%rbp),%rax
  4059be:	48 8b 8d e0 f1 ff ff 	mov    -0xe20(%rbp),%rcx
  4059c5:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  4059cc:	48 8b 74 08 08       	mov    0x8(%rax,%rcx,1),%rsi
  4059d1:	e8 7a 6e 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  4059d6:	48 8b 95 00 f6 ff ff 	mov    -0xa00(%rbp),%rdx
  4059dd:	41 b8 0a 00 00 00    	mov    $0xa,%r8d
  4059e3:	31 c9                	xor    %ecx,%ecx
  4059e5:	be eb 31 41 00       	mov    $0x4131eb,%esi
  4059ea:	bf a0 33 40 00       	mov    $0x4033a0,%edi
  4059ef:	e8 0c ad 00 00       	callq  410700 <_ZN9__gnu_cxx6__stoaIyycJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_>
  4059f4:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  4059fb:	48 89 85 b0 f1 ff ff 	mov    %rax,-0xe50(%rbp)
  405a02:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  405a09:	48 39 c7             	cmp    %rax,%rdi
  405a0c:	0f 85 8d ed ff ff    	jne    40479f <main+0x39f>
  405a12:	e9 59 eb ff ff       	jmpq   404570 <main+0x170>
  405a17:	8b 85 a8 f1 ff ff    	mov    -0xe58(%rbp),%eax
  405a1d:	80 bd 0f f2 ff ff 00 	cmpb   $0x0,-0xdf1(%rbp)
  405a24:	89 85 20 f2 ff ff    	mov    %eax,-0xde0(%rbp)
  405a2a:	74 1f                	je     405a4b <main+0x164b>
  405a2c:	8b 9d a8 f1 ff ff    	mov    -0xe58(%rbp),%ebx
  405a32:	83 fb 18             	cmp    $0x18,%ebx
  405a35:	77 14                	ja     405a4b <main+0x164b>
  405a37:	48 c7 c0 bf ef ff fe 	mov    $0xfffffffffeffefbf,%rax
  405a3e:	c4 e2 e2 f7 c0       	sarx   %rbx,%rax,%rax
  405a43:	a8 01                	test   $0x1,%al
  405a45:	0f 84 df f5 ff ff    	je     40502a <main+0xc2a>
  405a4b:	80 bd 05 f2 ff ff 00 	cmpb   $0x0,-0xdfb(%rbp)
  405a52:	0f 84 d0 f1 ff ff    	je     404c28 <main+0x828>
  405a58:	8b 9d a8 f1 ff ff    	mov    -0xe58(%rbp),%ebx
  405a5e:	89 d8                	mov    %ebx,%eax
  405a60:	83 e0 fb             	and    $0xfffffffb,%eax
  405a63:	83 f8 08             	cmp    $0x8,%eax
  405a66:	0f 84 be f5 ff ff    	je     40502a <main+0xc2a>
  405a6c:	83 fb 10             	cmp    $0x10,%ebx
  405a6f:	0f 84 b5 f5 ff ff    	je     40502a <main+0xc2a>
  405a75:	e9 ae f1 ff ff       	jmpq   404c28 <main+0x828>
  405a7a:	be 4a 32 41 00       	mov    $0x41324a,%esi
  405a7f:	4c 89 ff             	mov    %r15,%rdi
  405a82:	e8 39 d6 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  405a87:	85 c0                	test   %eax,%eax
  405a89:	0f 85 a6 f3 ff ff    	jne    404e35 <main+0xa35>
  405a8f:	48 8b 85 e8 f1 ff ff 	mov    -0xe18(%rbp),%rax
  405a96:	48 8b 8d e0 f1 ff ff 	mov    -0xe20(%rbp),%rcx
  405a9d:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  405aa4:	48 8b 74 08 08       	mov    0x8(%rax,%rcx,1),%rsi
  405aa9:	e8 a2 6d 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  405aae:	e8 8d d5 ff ff       	callq  403040 <__errno_location@plt>
  405ab3:	49 89 c4             	mov    %rax,%r12
  405ab6:	8b 00                	mov    (%rax),%eax
  405ab8:	4c 8b b5 00 f6 ff ff 	mov    -0xa00(%rbp),%r14
  405abf:	41 c7 04 24 00 00 00 	movl   $0x0,(%r12)
  405ac6:	00 
  405ac7:	89 85 e0 f1 ff ff    	mov    %eax,-0xe20(%rbp)
  405acd:	48 8d 85 00 f5 ff ff 	lea    -0xb00(%rbp),%rax
  405ad4:	ba 0a 00 00 00       	mov    $0xa,%edx
  405ad9:	48 89 c6             	mov    %rax,%rsi
  405adc:	4c 89 f7             	mov    %r14,%rdi
  405adf:	e8 ec d8 ff ff       	callq  4033d0 <strtol@plt>
  405ae4:	4c 3b b5 00 f5 ff ff 	cmp    -0xb00(%rbp),%r14
  405aeb:	0f 84 ef 17 00 00    	je     4072e0 <main+0x2ee0>
  405af1:	41 8b 14 24          	mov    (%r12),%edx
  405af5:	83 fa 22             	cmp    $0x22,%edx
  405af8:	0f 84 a6 17 00 00    	je     4072a4 <main+0x2ea4>
  405afe:	85 d2                	test   %edx,%edx
  405b00:	75 0a                	jne    405b0c <main+0x170c>
  405b02:	8b 8d e0 f1 ff ff    	mov    -0xe20(%rbp),%ecx
  405b08:	41 89 0c 24          	mov    %ecx,(%r12)
  405b0c:	48 89 85 30 f2 ff ff 	mov    %rax,-0xdd0(%rbp)
  405b13:	e9 70 ec ff ff       	jmpq   404788 <main+0x388>
  405b18:	48 83 bd b0 f1 ff ff 	cmpq   $0x0,-0xe50(%rbp)
  405b1f:	00 
  405b20:	48 c7 85 38 f2 ff ff 	movq   $0x10,-0xdc8(%rbp)
  405b27:	10 00 00 00 
  405b2b:	0f 84 74 f4 ff ff    	je     404fa5 <main+0xba5>
  405b31:	48 8b 85 b0 f1 ff ff 	mov    -0xe50(%rbp),%rax
  405b38:	48 c1 e8 04          	shr    $0x4,%rax
  405b3c:	48 83 e0 c0          	and    $0xffffffffffffffc0,%rax
  405b40:	48 89 85 40 f2 ff ff 	mov    %rax,-0xdc0(%rbp)
  405b47:	e9 be f0 ff ff       	jmpq   404c0a <main+0x80a>
  405b4c:	b9 40 00 00 00       	mov    $0x40,%ecx
  405b51:	84 c0                	test   %al,%al
  405b53:	0f 85 50 f6 ff ff    	jne    4051a9 <main+0xda9>
  405b59:	48 8b 85 c8 f1 ff ff 	mov    -0xe38(%rbp),%rax
  405b60:	be 18 00 00 00       	mov    $0x18,%esi
  405b65:	31 d2                	xor    %edx,%edx
  405b67:	48 f7 f6             	div    %rsi
  405b6a:	31 d2                	xor    %edx,%edx
  405b6c:	48 f7 f1             	div    %rcx
  405b6f:	ba 03 00 00 00       	mov    $0x3,%edx
  405b74:	48 0f af c1          	imul   %rcx,%rax
  405b78:	48 89 85 48 f2 ff ff 	mov    %rax,-0xdb8(%rbp)
  405b7f:	48 85 c0             	test   %rax,%rax
  405b82:	0f 85 b4 f6 ff ff    	jne    40523c <main+0xe3c>
  405b88:	48 8d 85 f0 f2 ff ff 	lea    -0xd10(%rbp),%rax
  405b8f:	48 89 85 e8 f1 ff ff 	mov    %rax,-0xe18(%rbp)
  405b96:	41 bc 02 00 00 00    	mov    $0x2,%r12d
  405b9c:	48 8b bd e8 f1 ff ff 	mov    -0xe18(%rbp),%rdi
  405ba3:	e8 78 ac 00 00       	callq  410820 <_ZNSt6vectorIS_IdSaIdEESaIS1_EED1Ev>
  405ba8:	48 8b bd d0 f2 ff ff 	mov    -0xd30(%rbp),%rdi
  405baf:	48 85 ff             	test   %rdi,%rdi
  405bb2:	74 0f                	je     405bc3 <main+0x17c3>
  405bb4:	48 8b b5 e0 f2 ff ff 	mov    -0xd20(%rbp),%rsi
  405bbb:	48 29 fe             	sub    %rdi,%rsi
  405bbe:	e8 3d d7 ff ff       	callq  403300 <_ZdlPvm@plt>
  405bc3:	48 8b bd b0 f2 ff ff 	mov    -0xd50(%rbp),%rdi
  405bca:	48 85 ff             	test   %rdi,%rdi
  405bcd:	74 0f                	je     405bde <main+0x17de>
  405bcf:	48 8b b5 c0 f2 ff ff 	mov    -0xd40(%rbp),%rsi
  405bd6:	48 29 fe             	sub    %rdi,%rsi
  405bd9:	e8 22 d7 ff ff       	callq  403300 <_ZdlPvm@plt>
  405bde:	48 8b bd 90 f2 ff ff 	mov    -0xd70(%rbp),%rdi
  405be5:	48 85 ff             	test   %rdi,%rdi
  405be8:	74 0f                	je     405bf9 <main+0x17f9>
  405bea:	48 8b b5 a0 f2 ff ff 	mov    -0xd60(%rbp),%rsi
  405bf1:	48 29 fe             	sub    %rdi,%rsi
  405bf4:	e8 07 d7 ff ff       	callq  403300 <_ZdlPvm@plt>
  405bf9:	4c 89 ff             	mov    %r15,%rdi
  405bfc:	e8 2f a9 00 00       	callq  410530 <_ZN8CountersD1Ev>
  405c01:	e9 28 f0 ff ff       	jmpq   404c2e <main+0x82e>
  405c06:	31 d2                	xor    %edx,%edx
  405c08:	e9 98 f3 ff ff       	jmpq   404fa5 <main+0xba5>
  405c0d:	84 c0                	test   %al,%al
  405c0f:	0f 85 94 f5 ff ff    	jne    4051a9 <main+0xda9>
  405c15:	b9 40 00 00 00       	mov    $0x40,%ecx
  405c1a:	e9 f4 f5 ff ff       	jmpq   405213 <main+0xe13>
  405c1f:	48 85 f6             	test   %rsi,%rsi
  405c22:	0f 85 96 f5 ff ff    	jne    4051be <main+0xdbe>
  405c28:	0f 0b                	ud2    
  405c2a:	48 85 d2             	test   %rdx,%rdx
  405c2d:	74 1d                	je     405c4c <main+0x184c>
  405c2f:	4c 89 e6             	mov    %r12,%rsi
  405c32:	e8 69 d8 ff ff       	callq  4034a0 <memmove@plt>
  405c37:	4c 8b b5 18 f3 ff ff 	mov    -0xce8(%rbp),%r14
  405c3e:	4c 8b a5 10 f3 ff ff 	mov    -0xcf0(%rbp),%r12
  405c45:	4c 8b 85 58 f3 ff ff 	mov    -0xca8(%rbp),%r8
  405c4c:	4c 89 c0             	mov    %r8,%rax
  405c4f:	48 2b 85 50 f3 ff ff 	sub    -0xcb0(%rbp),%rax
  405c56:	49 8d 34 04          	lea    (%r12,%rax,1),%rsi
  405c5a:	49 39 f6             	cmp    %rsi,%r14
  405c5d:	74 0e                	je     405c6d <main+0x186d>
  405c5f:	4c 89 f2             	mov    %r14,%rdx
  405c62:	48 29 f2             	sub    %rsi,%rdx
  405c65:	4c 89 c7             	mov    %r8,%rdi
  405c68:	e8 33 d8 ff ff       	callq  4034a0 <memmove@plt>
  405c6d:	8b 85 24 f2 ff ff    	mov    -0xddc(%rbp),%eax
  405c73:	48 8b bd 50 f3 ff ff 	mov    -0xcb0(%rbp),%rdi
  405c7a:	e9 31 f8 ff ff       	jmpq   4054b0 <main+0x10b0>
  405c7f:	48 85 db             	test   %rbx,%rbx
  405c82:	0f 84 2e 16 00 00    	je     4072b6 <main+0x2eb6>
  405c88:	48 b8 f8 ff ff ff ff 	movabs $0x7ffffffffffffff8,%rax
  405c8f:	ff ff 7f 
  405c92:	48 39 c3             	cmp    %rax,%rbx
  405c95:	48 8d 85 f0 f2 ff ff 	lea    -0xd10(%rbp),%rax
  405c9c:	48 89 85 e8 f1 ff ff 	mov    %rax,-0xe18(%rbp)
  405ca3:	0f 87 f1 15 00 00    	ja     40729a <main+0x2e9a>
  405ca9:	48 89 df             	mov    %rbx,%rdi
  405cac:	e8 3f d6 ff ff       	callq  4032f0 <_Znwm@plt>
  405cb1:	48 89 c1             	mov    %rax,%rcx
  405cb4:	4d 39 e6             	cmp    %r12,%r14
  405cb7:	74 11                	je     405cca <main+0x18ca>
  405cb9:	48 89 cf             	mov    %rcx,%rdi
  405cbc:	48 89 da             	mov    %rbx,%rdx
  405cbf:	4c 89 e6             	mov    %r12,%rsi
  405cc2:	e8 c9 d5 ff ff       	callq  403290 <memcpy@plt>
  405cc7:	48 89 c1             	mov    %rax,%rcx
  405cca:	48 8b bd 50 f3 ff ff 	mov    -0xcb0(%rbp),%rdi
  405cd1:	48 85 ff             	test   %rdi,%rdi
  405cd4:	74 1d                	je     405cf3 <main+0x18f3>
  405cd6:	48 8b b5 60 f3 ff ff 	mov    -0xca0(%rbp),%rsi
  405cdd:	48 89 8d f0 f1 ff ff 	mov    %rcx,-0xe10(%rbp)
  405ce4:	48 29 fe             	sub    %rdi,%rsi
  405ce7:	e8 14 d6 ff ff       	callq  403300 <_ZdlPvm@plt>
  405cec:	48 8b 8d f0 f1 ff ff 	mov    -0xe10(%rbp),%rcx
  405cf3:	48 8d 04 19          	lea    (%rcx,%rbx,1),%rax
  405cf7:	48 89 85 60 f3 ff ff 	mov    %rax,-0xca0(%rbp)
  405cfe:	48 89 8d 50 f3 ff ff 	mov    %rcx,-0xcb0(%rbp)
  405d05:	8b 85 24 f2 ff ff    	mov    -0xddc(%rbp),%eax
  405d0b:	48 89 cf             	mov    %rcx,%rdi
  405d0e:	e9 9d f7 ff ff       	jmpq   4054b0 <main+0x10b0>
  405d13:	48 8b 85 b0 f1 ff ff 	mov    -0xe50(%rbp),%rax
  405d1a:	48 c1 e8 04          	shr    $0x4,%rax
  405d1e:	48 83 e0 c0          	and    $0xffffffffffffffc0,%rax
  405d22:	48 89 85 40 f2 ff ff 	mov    %rax,-0xdc0(%rbp)
  405d29:	e9 fa ee ff ff       	jmpq   404c28 <main+0x828>
  405d2e:	48 c7 85 d8 f1 ff ff 	movq   $0x0,-0xe28(%rbp)
  405d35:	00 00 00 00 
  405d39:	48 8d 85 78 f2 ff ff 	lea    -0xd88(%rbp),%rax
  405d40:	0f b6 8d 0a f2 ff ff 	movzbl -0xdf6(%rbp),%ecx
  405d47:	c4 e1 f9 6e e8       	vmovq  %rax,%xmm5
  405d4c:	48 8d 85 24 f2 ff ff 	lea    -0xddc(%rbp),%rax
  405d53:	48 c7 85 78 f2 ff ff 	movq   $0x0,-0xd88(%rbp)
  405d5a:	00 00 00 00 
  405d5e:	c4 e3 d1 22 e8 01    	vpinsrq $0x1,%rax,%xmm5,%xmm5
  405d64:	84 c9                	test   %cl,%cl
  405d66:	75 0d                	jne    405d75 <main+0x1975>
  405d68:	80 bd 0b f2 ff ff 00 	cmpb   $0x0,-0xdf5(%rbp)
  405d6f:	0f 84 85 00 00 00    	je     405dfa <main+0x19fa>
  405d75:	c5 fb 10 1d 5b db 00 	vmovsd 0xdb5b(%rip),%xmm3        # 4138d8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x178>
  405d7c:	00 
  405d7d:	c5 fb 10 3d 23 db 00 	vmovsd 0xdb23(%rip),%xmm7        # 4138a8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x148>
  405d84:	00 
  405d85:	c5 fa 10 15 63 dc 00 	vmovss 0xdc63(%rip),%xmm2        # 4139f0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x290>
  405d8c:	00 
  405d8d:	c5 fa 10 0d 5f dc 00 	vmovss 0xdc5f(%rip),%xmm1        # 4139f4 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x294>
  405d94:	00 
  405d95:	c5 fa 10 35 5f dc 00 	vmovss 0xdc5f(%rip),%xmm6        # 4139fc <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x29c>
  405d9c:	00 
  405d9d:	c5 7b 10 85 a0 f1 ff 	vmovsd -0xe60(%rbp),%xmm8
  405da4:	ff 
  405da5:	c5 d9 57 e4          	vxorpd %xmm4,%xmm4,%xmm4
  405da9:	31 d2                	xor    %edx,%edx
  405dab:	ff c2                	inc    %edx
  405dad:	84 c9                	test   %cl,%cl
  405daf:	0f 84 be 0b 00 00    	je     406973 <main+0x2573>
  405db5:	c5 f8 57 c0          	vxorps %xmm0,%xmm0,%xmm0
  405db9:	c5 fa 2a c2          	vcvtsi2ss %edx,%xmm0,%xmm0
  405dbd:	b8 c0 c6 2d 00       	mov    $0x2dc6c0,%eax
  405dc2:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  405dc8:	c4 e2 69 b9 c1       	vfmadd231ss %xmm1,%xmm2,%xmm0
  405dcd:	ff c8                	dec    %eax
  405dcf:	75 f7                	jne    405dc8 <main+0x19c8>
  405dd1:	c5 fa 59 c6          	vmulss %xmm6,%xmm0,%xmm0
  405dd5:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  405dd9:	c5 db 58 e0          	vaddsd %xmm0,%xmm4,%xmm4
  405ddd:	83 fa 0c             	cmp    $0xc,%edx
  405de0:	75 c9                	jne    405dab <main+0x19ab>
  405de2:	c5 c1 57 ff          	vxorpd %xmm7,%xmm7,%xmm7
  405de6:	c5 c3 2a 85 24 f2 ff 	vcvtsi2sdl -0xddc(%rbp),%xmm7,%xmm0
  405ded:	ff 
  405dee:	c5 fb 59 c4          	vmulsd %xmm4,%xmm0,%xmm0
  405df2:	c5 fb 11 85 78 f2 ff 	vmovsd %xmm0,-0xd88(%rbp)
  405df9:	ff 
  405dfa:	48 8d 85 10 f2 ff ff 	lea    -0xdf0(%rbp),%rax
  405e01:	48 89 85 00 f6 ff ff 	mov    %rax,-0xa00(%rbp)
  405e08:	48 8d 85 06 f2 ff ff 	lea    -0xdfa(%rbp),%rax
  405e0f:	48 89 85 08 f6 ff ff 	mov    %rax,-0x9f8(%rbp)
  405e16:	48 8d 85 30 f2 ff ff 	lea    -0xdd0(%rbp),%rax
  405e1d:	48 89 85 10 f6 ff ff 	mov    %rax,-0x9f0(%rbp)
  405e24:	48 8d 85 68 f2 ff ff 	lea    -0xd98(%rbp),%rax
  405e2b:	48 89 85 18 f6 ff ff 	mov    %rax,-0x9e8(%rbp)
  405e32:	48 8d 85 40 f2 ff ff 	lea    -0xdc0(%rbp),%rax
  405e39:	48 89 85 20 f6 ff ff 	mov    %rax,-0x9e0(%rbp)
  405e40:	48 8d 85 10 f3 ff ff 	lea    -0xcf0(%rbp),%rax
  405e47:	48 89 85 28 f6 ff ff 	mov    %rax,-0x9d8(%rbp)
  405e4e:	48 8d 85 30 f3 ff ff 	lea    -0xcd0(%rbp),%rax
  405e55:	48 89 85 30 f6 ff ff 	mov    %rax,-0x9d0(%rbp)
  405e5c:	48 8d 85 50 f3 ff ff 	lea    -0xcb0(%rbp),%rax
  405e63:	48 89 85 38 f6 ff ff 	mov    %rax,-0x9c8(%rbp)
  405e6a:	48 8d 85 1c f2 ff ff 	lea    -0xde4(%rbp),%rax
  405e71:	48 89 85 40 f6 ff ff 	mov    %rax,-0x9c0(%rbp)
  405e78:	48 8d 85 50 f2 ff ff 	lea    -0xdb0(%rbp),%rax
  405e7f:	48 89 85 48 f6 ff ff 	mov    %rax,-0x9b8(%rbp)
  405e86:	48 8d 85 58 f2 ff ff 	lea    -0xda8(%rbp),%rax
  405e8d:	48 89 85 50 f6 ff ff 	mov    %rax,-0x9b0(%rbp)
  405e94:	48 8d 85 60 f2 ff ff 	lea    -0xda0(%rbp),%rax
  405e9b:	48 89 85 58 f6 ff ff 	mov    %rax,-0x9a8(%rbp)
  405ea2:	48 8d 85 70 f3 ff ff 	lea    -0xc90(%rbp),%rax
  405ea9:	48 89 85 60 f6 ff ff 	mov    %rax,-0x9a0(%rbp)
  405eb0:	48 8d 85 04 f2 ff ff 	lea    -0xdfc(%rbp),%rax
  405eb7:	48 89 85 68 f6 ff ff 	mov    %rax,-0x998(%rbp)
  405ebe:	48 8d 85 09 f2 ff ff 	lea    -0xdf7(%rbp),%rax
  405ec5:	48 89 85 70 f6 ff ff 	mov    %rax,-0x990(%rbp)
  405ecc:	48 8d 85 88 f2 ff ff 	lea    -0xd78(%rbp),%rax
  405ed3:	48 89 85 78 f6 ff ff 	mov    %rax,-0x988(%rbp)
  405eda:	48 8d 85 38 f2 ff ff 	lea    -0xdc8(%rbp),%rax
  405ee1:	48 89 85 80 f6 ff ff 	mov    %rax,-0x980(%rbp)
  405ee8:	48 8d 85 11 f2 ff ff 	lea    -0xdef(%rbp),%rax
  405eef:	48 89 85 88 f6 ff ff 	mov    %rax,-0x978(%rbp)
  405ef6:	48 8d 85 03 f2 ff ff 	lea    -0xdfd(%rbp),%rax
  405efd:	48 89 85 90 f6 ff ff 	mov    %rax,-0x970(%rbp)
  405f04:	48 8d 85 48 f2 ff ff 	lea    -0xdb8(%rbp),%rax
  405f0b:	48 89 85 98 f6 ff ff 	mov    %rax,-0x968(%rbp)
  405f12:	48 8d 85 08 f2 ff ff 	lea    -0xdf8(%rbp),%rax
  405f19:	48 89 85 a0 f6 ff ff 	mov    %rax,-0x960(%rbp)
  405f20:	48 8d 85 07 f2 ff ff 	lea    -0xdf9(%rbp),%rax
  405f27:	48 89 85 a8 f6 ff ff 	mov    %rax,-0x958(%rbp)
  405f2e:	48 8d 85 90 f2 ff ff 	lea    -0xd70(%rbp),%rax
  405f35:	48 89 85 b0 f6 ff ff 	mov    %rax,-0x950(%rbp)
  405f3c:	48 8d 85 70 f2 ff ff 	lea    -0xd90(%rbp),%rax
  405f43:	48 89 85 b8 f6 ff ff 	mov    %rax,-0x948(%rbp)
  405f4a:	48 8d 85 28 f2 ff ff 	lea    -0xdd8(%rbp),%rax
  405f51:	48 89 85 c0 f6 ff ff 	mov    %rax,-0x940(%rbp)
  405f58:	48 8d 85 d0 f2 ff ff 	lea    -0xd30(%rbp),%rax
  405f5f:	48 89 85 c8 f6 ff ff 	mov    %rax,-0x938(%rbp)
  405f66:	48 8d 85 18 f2 ff ff 	lea    -0xde8(%rbp),%rax
  405f6d:	48 89 85 d0 f6 ff ff 	mov    %rax,-0x930(%rbp)
  405f74:	48 8b 85 e8 f1 ff ff 	mov    -0xe18(%rbp),%rax
  405f7b:	48 c7 85 80 f2 ff ff 	movq   $0x0,-0xd80(%rbp)
  405f82:	00 00 00 00 
  405f86:	48 89 85 d8 f6 ff ff 	mov    %rax,-0x928(%rbp)
  405f8d:	48 8d 85 b0 f2 ff ff 	lea    -0xd50(%rbp),%rax
  405f94:	48 89 85 e0 f6 ff ff 	mov    %rax,-0x920(%rbp)
  405f9b:	48 8d 85 80 f2 ff ff 	lea    -0xd80(%rbp),%rax
  405fa2:	48 c7 85 88 f2 ff ff 	movq   $0x0,-0xd78(%rbp)
  405fa9:	00 00 00 00 
  405fad:	48 89 85 e8 f6 ff ff 	mov    %rax,-0x918(%rbp)
  405fb4:	48 8d 85 12 f2 ff ff 	lea    -0xdee(%rbp),%rax
  405fbb:	48 89 85 f0 f6 ff ff 	mov    %rax,-0x910(%rbp)
  405fc2:	48 8d 85 05 f2 ff ff 	lea    -0xdfb(%rbp),%rax
  405fc9:	48 89 85 f8 f6 ff ff 	mov    %rax,-0x908(%rbp)
  405fd0:	48 8d 85 20 f2 ff ff 	lea    -0xde0(%rbp),%rax
  405fd7:	48 89 85 00 f7 ff ff 	mov    %rax,-0x900(%rbp)
  405fde:	48 8d 85 14 f2 ff ff 	lea    -0xdec(%rbp),%rax
  405fe5:	48 89 85 08 f7 ff ff 	mov    %rax,-0x8f8(%rbp)
  405fec:	48 8d 85 0c f2 ff ff 	lea    -0xdf4(%rbp),%rax
  405ff3:	48 89 85 10 f7 ff ff 	mov    %rax,-0x8f0(%rbp)
  405ffa:	48 8d 85 0d f2 ff ff 	lea    -0xdf3(%rbp),%rax
  406001:	48 89 85 18 f7 ff ff 	mov    %rax,-0x8e8(%rbp)
  406008:	48 8d 85 0e f2 ff ff 	lea    -0xdf2(%rbp),%rax
  40600f:	48 89 85 20 f7 ff ff 	mov    %rax,-0x8e0(%rbp)
  406016:	48 8d 85 0f f2 ff ff 	lea    -0xdf1(%rbp),%rax
  40601d:	48 89 85 28 f7 ff ff 	mov    %rax,-0x8d8(%rbp)
  406024:	48 8d 85 0a f2 ff ff 	lea    -0xdf6(%rbp),%rax
  40602b:	48 89 85 30 f7 ff ff 	mov    %rax,-0x8d0(%rbp)
  406032:	48 8d bd 90 f3 ff ff 	lea    -0xc70(%rbp),%rdi
  406039:	48 8d 85 0b f2 ff ff 	lea    -0xdf5(%rbp),%rax
  406040:	48 89 85 38 f7 ff ff 	mov    %rax,-0x8c8(%rbp)
  406047:	c5 f9 7f ad 40 f7 ff 	vmovdqa %xmm5,-0x8c0(%rbp)
  40604e:	ff 
  40604f:	e8 ac 9c 00 00       	callq  40fd00 <_ZN11PerfControlC1Ev>
  406054:	83 bd 90 f3 ff ff 00 	cmpl   $0x0,-0xc70(%rbp)
  40605b:	0f 89 89 0e 00 00    	jns    406eea <main+0x2aea>
  406061:	80 bd 06 f2 ff ff 00 	cmpb   $0x0,-0xdfa(%rbp)
  406068:	0f 84 5b 0e 00 00    	je     406ec9 <main+0x2ac9>
  40606e:	80 bd 10 f2 ff ff 00 	cmpb   $0x0,-0xdf0(%rbp)
  406075:	be dc 30 41 00       	mov    $0x4130dc,%esi
  40607a:	0f 85 a9 00 00 00    	jne    406129 <main+0x1d29>
  406080:	80 bd 03 f2 ff ff 00 	cmpb   $0x0,-0xdfd(%rbp)
  406087:	be ed 30 41 00       	mov    $0x4130ed,%esi
  40608c:	0f 85 97 00 00 00    	jne    406129 <main+0x1d29>
  406092:	80 bd 04 f2 ff ff 00 	cmpb   $0x0,-0xdfc(%rbp)
  406099:	be fa 30 41 00       	mov    $0x4130fa,%esi
  40609e:	0f 85 85 00 00 00    	jne    406129 <main+0x1d29>
  4060a4:	80 bd 08 f2 ff ff 00 	cmpb   $0x0,-0xdf8(%rbp)
  4060ab:	be 0a 31 41 00       	mov    $0x41310a,%esi
  4060b0:	75 77                	jne    406129 <main+0x1d29>
  4060b2:	80 bd 09 f2 ff ff 00 	cmpb   $0x0,-0xdf7(%rbp)
  4060b9:	be 16 31 41 00       	mov    $0x413116,%esi
  4060be:	75 69                	jne    406129 <main+0x1d29>
  4060c0:	80 bd 07 f2 ff ff 00 	cmpb   $0x0,-0xdf9(%rbp)
  4060c7:	be 25 31 41 00       	mov    $0x413125,%esi
  4060cc:	75 5b                	jne    406129 <main+0x1d29>
  4060ce:	80 bd 05 f2 ff ff 00 	cmpb   $0x0,-0xdfb(%rbp)
  4060d5:	be 31 31 41 00       	mov    $0x413131,%esi
  4060da:	75 4d                	jne    406129 <main+0x1d29>
  4060dc:	80 bd 06 f2 ff ff 00 	cmpb   $0x0,-0xdfa(%rbp)
  4060e3:	be 40 31 41 00       	mov    $0x413140,%esi
  4060e8:	75 3f                	jne    406129 <main+0x1d29>
  4060ea:	80 bd 0c f2 ff ff 00 	cmpb   $0x0,-0xdf4(%rbp)
  4060f1:	be 53 31 41 00       	mov    $0x413153,%esi
  4060f6:	75 31                	jne    406129 <main+0x1d29>
  4060f8:	80 bd 0d f2 ff ff 00 	cmpb   $0x0,-0xdf3(%rbp)
  4060ff:	be 4e 31 41 00       	mov    $0x41314e,%esi
  406104:	75 23                	jne    406129 <main+0x1d29>
  406106:	80 bd 0e f2 ff ff 00 	cmpb   $0x0,-0xdf2(%rbp)
  40610d:	be 5c 31 41 00       	mov    $0x41315c,%esi
  406112:	75 15                	jne    406129 <main+0x1d29>
  406114:	80 bd 0f f2 ff ff 00 	cmpb   $0x0,-0xdf1(%rbp)
  40611b:	be 66 31 41 00       	mov    $0x413166,%esi
  406120:	b8 e1 30 41 00       	mov    $0x4130e1,%eax
  406125:	48 0f 44 f0          	cmove  %rax,%rsi
  406129:	48 8d bd 10 f4 ff ff 	lea    -0xbf0(%rbp),%rdi
  406130:	e8 1b 67 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  406135:	80 bd 11 f2 ff ff 00 	cmpb   $0x0,-0xdef(%rbp)
  40613c:	be 90 32 41 00       	mov    $0x413290,%esi
  406141:	75 0d                	jne    406150 <main+0x1d50>
  406143:	80 bd d0 f1 ff ff 00 	cmpb   $0x0,-0xe30(%rbp)
  40614a:	0f 84 c8 0e 00 00    	je     407018 <main+0x2c18>
  406150:	48 8d bd 30 f4 ff ff 	lea    -0xbd0(%rbp),%rdi
  406157:	e8 f4 66 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  40615c:	80 bd 0c f2 ff ff 00 	cmpb   $0x0,-0xdf4(%rbp)
  406163:	0f 85 c4 0d 00 00    	jne    406f2d <main+0x2b2d>
  406169:	0f b6 9d 0d f2 ff ff 	movzbl -0xdf3(%rbp),%ebx
  406170:	84 db                	test   %bl,%bl
  406172:	0f 85 02 11 00 00    	jne    40727a <main+0x2e7a>
  406178:	80 bd 0e f2 ff ff 00 	cmpb   $0x0,-0xdf2(%rbp)
  40617f:	0f 85 df 10 00 00    	jne    407264 <main+0x2e64>
  406185:	0f b6 9d 0f f2 ff ff 	movzbl -0xdf1(%rbp),%ebx
  40618c:	84 db                	test   %bl,%bl
  40618e:	0f 85 9a 0f 00 00    	jne    40712e <main+0x2d2e>
  406194:	80 bd 04 f2 ff ff 00 	cmpb   $0x0,-0xdfc(%rbp)
  40619b:	0f 85 77 0f 00 00    	jne    407118 <main+0x2d18>
  4061a1:	80 bd 09 f2 ff ff 00 	cmpb   $0x0,-0xdf7(%rbp)
  4061a8:	0f 85 6a 0f 00 00    	jne    407118 <main+0x2d18>
  4061ae:	80 bd 10 f2 ff ff 00 	cmpb   $0x0,-0xdf0(%rbp)
  4061b5:	0f 85 47 0f 00 00    	jne    407102 <main+0x2d02>
  4061bb:	0f b6 9d 07 f2 ff ff 	movzbl -0xdf9(%rbp),%ebx
  4061c2:	84 db                	test   %bl,%bl
  4061c4:	0f 84 01 0f 00 00    	je     4070cb <main+0x2ccb>
  4061ca:	48 83 bd 28 f2 ff ff 	cmpq   $0x0,-0xdd8(%rbp)
  4061d1:	00 
  4061d2:	be e8 35 41 00       	mov    $0x4135e8,%esi
  4061d7:	b8 18 36 41 00       	mov    $0x413618,%eax
  4061dc:	48 0f 44 f0          	cmove  %rax,%rsi
  4061e0:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  4061e7:	e8 64 66 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  4061ec:	0f b6 9d d0 f1 ff ff 	movzbl -0xe30(%rbp),%ebx
  4061f3:	0a 9d 11 f2 ff ff    	or     -0xdef(%rbp),%bl
  4061f9:	0f 84 a2 0e 00 00    	je     4070a1 <main+0x2ca1>
  4061ff:	48 8b 05 fa 10 01 00 	mov    0x110fa(%rip),%rax        # 417300 <_ZSt4cout@@GLIBCXX_3.4>
  406206:	ba 0e 00 00 00       	mov    $0xe,%edx
  40620b:	48 8b 40 e8          	mov    -0x18(%rax),%rax
  40620f:	be 1e 33 41 00       	mov    $0x41331e,%esi
  406214:	bf 00 73 41 00       	mov    $0x417300,%edi
  406219:	48 c7 80 08 73 41 00 	movq   $0xf,0x417308(%rax)
  406220:	0f 00 00 00 
  406224:	e8 07 d1 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406229:	48 8b 95 18 f4 ff ff 	mov    -0xbe8(%rbp),%rdx
  406230:	48 8b b5 10 f4 ff ff 	mov    -0xbf0(%rbp),%rsi
  406237:	bf 00 73 41 00       	mov    $0x417300,%edi
  40623c:	e8 ef d0 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406241:	ba 0c 00 00 00       	mov    $0xc,%edx
  406246:	be 2d 33 41 00       	mov    $0x41332d,%esi
  40624b:	48 89 c7             	mov    %rax,%rdi
  40624e:	49 89 c4             	mov    %rax,%r12
  406251:	e8 da d0 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406256:	48 8b 95 b8 f3 ff ff 	mov    -0xc48(%rbp),%rdx
  40625d:	48 8b b5 b0 f3 ff ff 	mov    -0xc50(%rbp),%rsi
  406264:	4c 89 e7             	mov    %r12,%rdi
  406267:	e8 c4 d0 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  40626c:	ba 0b 00 00 00       	mov    $0xb,%edx
  406271:	be 3a 33 41 00       	mov    $0x41333a,%esi
  406276:	48 89 c7             	mov    %rax,%rdi
  406279:	49 89 c4             	mov    %rax,%r12
  40627c:	e8 af d0 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406281:	48 8b 95 38 f4 ff ff 	mov    -0xbc8(%rbp),%rdx
  406288:	48 8b b5 30 f4 ff ff 	mov    -0xbd0(%rbp),%rsi
  40628f:	4c 89 e7             	mov    %r12,%rdi
  406292:	e8 99 d0 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406297:	ba 14 00 00 00       	mov    $0x14,%edx
  40629c:	be 46 33 41 00       	mov    $0x413346,%esi
  4062a1:	48 89 c7             	mov    %rax,%rdi
  4062a4:	49 89 c4             	mov    %rax,%r12
  4062a7:	e8 84 d0 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4062ac:	48 8b 95 58 f4 ff ff 	mov    -0xba8(%rbp),%rdx
  4062b3:	48 8b b5 50 f4 ff ff 	mov    -0xbb0(%rbp),%rsi
  4062ba:	4c 89 e7             	mov    %r12,%rdi
  4062bd:	e8 6e d0 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4062c2:	ba 0c 00 00 00       	mov    $0xc,%edx
  4062c7:	be 5b 33 41 00       	mov    $0x41335b,%esi
  4062cc:	48 89 c7             	mov    %rax,%rdi
  4062cf:	49 89 c4             	mov    %rax,%r12
  4062d2:	e8 59 d0 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4062d7:	8b b5 24 f2 ff ff    	mov    -0xddc(%rbp),%esi
  4062dd:	4c 89 e7             	mov    %r12,%rdi
  4062e0:	e8 0b d2 ff ff       	callq  4034f0 <_ZNSolsEi@plt>
  4062e5:	ba 15 00 00 00       	mov    $0x15,%edx
  4062ea:	be 68 33 41 00       	mov    $0x413368,%esi
  4062ef:	48 89 c7             	mov    %rax,%rdi
  4062f2:	49 89 c4             	mov    %rax,%r12
  4062f5:	e8 36 d0 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4062fa:	31 f6                	xor    %esi,%esi
  4062fc:	84 db                	test   %bl,%bl
  4062fe:	48 0f 45 b5 c8 f1 ff 	cmovne -0xe38(%rbp),%rsi
  406305:	ff 
  406306:	4c 89 e7             	mov    %r12,%rdi
  406309:	e8 f2 ce ff ff       	callq  403200 <_ZNSo9_M_insertImEERSoT_@plt>
  40630e:	ba 14 00 00 00       	mov    $0x14,%edx
  406313:	be 7e 33 41 00       	mov    $0x41337e,%esi
  406318:	48 89 c7             	mov    %rax,%rdi
  40631b:	49 89 c4             	mov    %rax,%r12
  40631e:	e8 0d d0 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406323:	48 8b b5 70 f2 ff ff 	mov    -0xd90(%rbp),%rsi
  40632a:	4c 89 e7             	mov    %r12,%rdi
  40632d:	e8 ce ce ff ff       	callq  403200 <_ZNSo9_M_insertImEERSoT_@plt>
  406332:	ba 14 00 00 00       	mov    $0x14,%edx
  406337:	be 93 33 41 00       	mov    $0x413393,%esi
  40633c:	48 89 c7             	mov    %rax,%rdi
  40633f:	49 89 c4             	mov    %rax,%r12
  406342:	e8 e9 cf ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406347:	48 8b b5 28 f2 ff ff 	mov    -0xdd8(%rbp),%rsi
  40634e:	4c 89 e7             	mov    %r12,%rdi
  406351:	e8 aa ce ff ff       	callq  403200 <_ZNSo9_M_insertImEERSoT_@plt>
  406356:	ba 0d 00 00 00       	mov    $0xd,%edx
  40635b:	be a8 33 41 00       	mov    $0x4133a8,%esi
  406360:	48 89 c7             	mov    %rax,%rdi
  406363:	49 89 c4             	mov    %rax,%r12
  406366:	e8 c5 cf ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  40636b:	0f b6 b5 d4 f1 ff ff 	movzbl -0xe2c(%rbp),%esi
  406372:	4c 89 e7             	mov    %r12,%rdi
  406375:	e8 76 d1 ff ff       	callq  4034f0 <_ZNSolsEi@plt>
  40637a:	ba 05 00 00 00       	mov    $0x5,%edx
  40637f:	be b6 33 41 00       	mov    $0x4133b6,%esi
  406384:	48 89 c7             	mov    %rax,%rdi
  406387:	49 89 c4             	mov    %rax,%r12
  40638a:	e8 a1 cf ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  40638f:	8b b5 14 f2 ff ff    	mov    -0xdec(%rbp),%esi
  406395:	4c 89 e7             	mov    %r12,%rdi
  406398:	e8 53 d1 ff ff       	callq  4034f0 <_ZNSolsEi@plt>
  40639d:	ba 0a 00 00 00       	mov    $0xa,%edx
  4063a2:	be bc 33 41 00       	mov    $0x4133bc,%esi
  4063a7:	48 89 c7             	mov    %rax,%rdi
  4063aa:	49 89 c4             	mov    %rax,%r12
  4063ad:	e8 7e cf ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4063b2:	80 bd 05 f2 ff ff 00 	cmpb   $0x0,-0xdfb(%rbp)
  4063b9:	75 0b                	jne    4063c6 <main+0x1fc6>
  4063bb:	31 f6                	xor    %esi,%esi
  4063bd:	80 bd 0f f2 ff ff 00 	cmpb   $0x0,-0xdf1(%rbp)
  4063c4:	74 06                	je     4063cc <main+0x1fcc>
  4063c6:	8b b5 20 f2 ff ff    	mov    -0xde0(%rbp),%esi
  4063cc:	4c 89 e7             	mov    %r12,%rdi
  4063cf:	e8 1c d1 ff ff       	callq  4034f0 <_ZNSolsEi@plt>
  4063d4:	ba 0c 00 00 00       	mov    $0xc,%edx
  4063d9:	be c7 33 41 00       	mov    $0x4133c7,%esi
  4063de:	48 89 c7             	mov    %rax,%rdi
  4063e1:	49 89 c4             	mov    %rax,%r12
  4063e4:	e8 47 cf ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4063e9:	48 8d 85 00 f5 ff ff 	lea    -0xb00(%rbp),%rax
  4063f0:	4c 89 fe             	mov    %r15,%rsi
  4063f3:	48 89 c7             	mov    %rax,%rdi
  4063f6:	48 89 85 e0 f1 ff ff 	mov    %rax,-0xe20(%rbp)
  4063fd:	e8 0e 9d 00 00       	callq  410110 <_ZNK8Counters4readEv>
  406402:	80 bd 00 f5 ff ff 00 	cmpb   $0x0,-0xb00(%rbp)
  406409:	be b0 31 41 00       	mov    $0x4131b0,%esi
  40640e:	b8 b5 31 41 00       	mov    $0x4131b5,%eax
  406413:	48 0f 44 f0          	cmove  %rax,%rsi
  406417:	4c 89 e7             	mov    %r12,%rdi
  40641a:	e8 c1 ce ff ff       	callq  4032e0 <_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@plt>
  40641f:	48 89 c7             	mov    %rax,%rdi
  406422:	be d4 33 41 00       	mov    $0x4133d4,%esi
  406427:	e8 b4 ce ff ff       	callq  4032e0 <_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@plt>
  40642c:	c7 85 d4 f1 ff ff 00 	movl   $0x0,-0xe2c(%rbp)
  406433:	00 00 00 
  406436:	c5 fb 10 85 c0 f1 ff 	vmovsd -0xe40(%rbp),%xmm0
  40643d:	ff 
  40643e:	8b bd d4 f1 ff ff    	mov    -0xe2c(%rbp),%edi
  406444:	e8 77 6a 00 00       	callq  40cec0 <_Z6windowid>
  406449:	c5 fb 10 25 ff d4 00 	vmovsd 0xd4ff(%rip),%xmm4        # 413950 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1f0>
  406450:	00 
  406451:	48 89 85 98 f1 ff ff 	mov    %rax,-0xe68(%rbp)
  406458:	c5 db 59 85 c0 f1 ff 	vmulsd -0xe40(%rbp),%xmm4,%xmm0
  40645f:	ff 
  406460:	4c 89 fe             	mov    %r15,%rsi
  406463:	62 f1 ff 08 78 d8    	vcvttsd2usi %xmm0,%rbx
  406469:	48 01 c3             	add    %rax,%rbx
  40646c:	48 8d 85 b0 f4 ff ff 	lea    -0xb50(%rbp),%rax
  406473:	48 89 c7             	mov    %rax,%rdi
  406476:	48 89 85 b0 f1 ff ff 	mov    %rax,-0xe50(%rbp)
  40647d:	e8 8e 9c 00 00       	callq  410110 <_ZNK8Counters4readEv>
  406482:	48 8b b5 e0 f1 ff ff 	mov    -0xe20(%rbp),%rsi
  406489:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40648d:	bf 01 00 00 00       	mov    $0x1,%edi
  406492:	c5 f9 7f 85 00 f5 ff 	vmovdqa %xmm0,-0xb00(%rbp)
  406499:	ff 
  40649a:	e8 21 ce ff ff       	callq  4032c0 <clock_gettime@plt>
  40649f:	48 69 85 00 f5 ff ff 	imul   $0x3b9aca00,-0xb00(%rbp),%rax
  4064a6:	00 ca 9a 3b 
  4064aa:	48 c7 85 f0 f1 ff ff 	movq   $0x0,-0xe10(%rbp)
  4064b1:	00 00 00 00 
  4064b5:	45 31 ed             	xor    %r13d,%r13d
  4064b8:	48 03 85 08 f5 ff ff 	add    -0xaf8(%rbp),%rax
  4064bf:	48 89 85 a0 f1 ff ff 	mov    %rax,-0xe60(%rbp)
  4064c6:	45 31 f6             	xor    %r14d,%r14d
  4064c9:	48 89 de             	mov    %rbx,%rsi
  4064cc:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  4064d3:	e8 98 53 00 00       	callq  40b870 <_ZZ4mainENKUlmE_clEm>
  4064d8:	48 8b b5 e0 f1 ff ff 	mov    -0xe20(%rbp),%rsi
  4064df:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  4064e3:	bf 01 00 00 00       	mov    $0x1,%edi
  4064e8:	48 ff 85 f0 f1 ff ff 	incq   -0xe10(%rbp)
  4064ef:	49 01 c6             	add    %rax,%r14
  4064f2:	4c 03 ad 88 f2 ff ff 	add    -0xd78(%rbp),%r13
  4064f9:	c5 f9 7f 85 00 f5 ff 	vmovdqa %xmm0,-0xb00(%rbp)
  406500:	ff 
  406501:	e8 ba cd ff ff       	callq  4032c0 <clock_gettime@plt>
  406506:	48 69 85 00 f5 ff ff 	imul   $0x3b9aca00,-0xb00(%rbp),%rax
  40650d:	00 ca 9a 3b 
  406511:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  406515:	48 03 85 08 f5 ff ff 	add    -0xaf8(%rbp),%rax
  40651c:	48 39 c3             	cmp    %rax,%rbx
  40651f:	77 a8                	ja     4064c9 <main+0x20c9>
  406521:	4c 8b a5 e0 f1 ff ff 	mov    -0xe20(%rbp),%r12
  406528:	bf 01 00 00 00       	mov    $0x1,%edi
  40652d:	4c 89 e6             	mov    %r12,%rsi
  406530:	c5 f9 7f 85 00 f5 ff 	vmovdqa %xmm0,-0xb00(%rbp)
  406537:	ff 
  406538:	e8 83 cd ff ff       	callq  4032c0 <clock_gettime@plt>
  40653d:	48 69 9d 00 f5 ff ff 	imul   $0x3b9aca00,-0xb00(%rbp),%rbx
  406544:	00 ca 9a 3b 
  406548:	4c 89 fe             	mov    %r15,%rsi
  40654b:	4c 89 e7             	mov    %r12,%rdi
  40654e:	48 03 9d 08 f5 ff ff 	add    -0xaf8(%rbp),%rbx
  406555:	e8 b6 9b 00 00       	callq  410110 <_ZNK8Counters4readEv>
  40655a:	0f b6 85 00 f5 ff ff 	movzbl -0xb00(%rbp),%eax
  406561:	c5 d9 57 e4          	vxorpd %xmm4,%xmm4,%xmm4
  406565:	88 85 ba f1 ff ff    	mov    %al,-0xe46(%rbp)
  40656b:	48 89 d8             	mov    %rbx,%rax
  40656e:	48 2b 85 a0 f1 ff ff 	sub    -0xe60(%rbp),%rax
  406575:	62 f1 df 08 7b c0    	vcvtusi2sd %rax,%xmm4,%xmm0
  40657b:	c5 fb 10 25 75 d3 00 	vmovsd 0xd375(%rip),%xmm4        # 4138f8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x198>
  406582:	00 
  406583:	83 bd d4 f1 ff ff 00 	cmpl   $0x0,-0xe2c(%rbp)
  40658a:	c5 db 59 e0          	vmulsd %xmm0,%xmm4,%xmm4
  40658e:	c5 fb 11 85 a8 f1 ff 	vmovsd %xmm0,-0xe58(%rbp)
  406595:	ff 
  406596:	c4 c1 f9 7e e4       	vmovq  %xmm4,%r12
  40659b:	74 1d                	je     4065ba <main+0x21ba>
  40659d:	ba 01 00 00 00       	mov    $0x1,%edx
  4065a2:	48 8d b5 13 f2 ff ff 	lea    -0xded(%rbp),%rsi
  4065a9:	bf 00 73 41 00       	mov    $0x417300,%edi
  4065ae:	c6 85 13 f2 ff ff 2c 	movb   $0x2c,-0xded(%rbp)
  4065b5:	e8 76 cd ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4065ba:	ba 13 00 00 00       	mov    $0x13,%edx
  4065bf:	be ea 33 41 00       	mov    $0x4133ea,%esi
  4065c4:	bf 00 73 41 00       	mov    $0x417300,%edi
  4065c9:	e8 62 cd ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4065ce:	c4 c1 f9 6e c4       	vmovq  %r12,%xmm0
  4065d3:	bf 00 73 41 00       	mov    $0x417300,%edi
  4065d8:	e8 b3 ce ff ff       	callq  403490 <_ZNSo9_M_insertIdEERSoT_@plt>
  4065dd:	ba 0c 00 00 00       	mov    $0xc,%edx
  4065e2:	be fe 33 41 00       	mov    $0x4133fe,%esi
  4065e7:	48 89 c7             	mov    %rax,%rdi
  4065ea:	49 89 c4             	mov    %rax,%r12
  4065ed:	e8 3e cd ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4065f2:	48 8b b5 a0 f1 ff ff 	mov    -0xe60(%rbp),%rsi
  4065f9:	4c 89 e7             	mov    %r12,%rdi
  4065fc:	e8 ff cb ff ff       	callq  403200 <_ZNSo9_M_insertImEERSoT_@plt>
  406601:	ba 0a 00 00 00       	mov    $0xa,%edx
  406606:	be 0b 34 41 00       	mov    $0x41340b,%esi
  40660b:	48 89 c7             	mov    %rax,%rdi
  40660e:	49 89 c4             	mov    %rax,%r12
  406611:	e8 1a cd ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406616:	48 89 de             	mov    %rbx,%rsi
  406619:	4c 89 e7             	mov    %r12,%rdi
  40661c:	e8 df cb ff ff       	callq  403200 <_ZNSo9_M_insertImEERSoT_@plt>
  406621:	ba 14 00 00 00       	mov    $0x14,%edx
  406626:	be 16 34 41 00       	mov    $0x413416,%esi
  40662b:	48 89 c7             	mov    %rax,%rdi
  40662e:	49 89 c4             	mov    %rax,%r12
  406631:	e8 fa cc ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406636:	48 8b b5 98 f1 ff ff 	mov    -0xe68(%rbp),%rsi
  40663d:	4c 89 e7             	mov    %r12,%rdi
  406640:	e8 bb cb ff ff       	callq  403200 <_ZNSo9_M_insertImEERSoT_@plt>
  406645:	ba 0e 00 00 00       	mov    $0xe,%edx
  40664a:	be 2b 34 41 00       	mov    $0x41342b,%esi
  40664f:	48 89 c7             	mov    %rax,%rdi
  406652:	49 89 c4             	mov    %rax,%r12
  406655:	e8 d6 cc ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  40665a:	31 f6                	xor    %esi,%esi
  40665c:	80 bd 06 f2 ff ff 00 	cmpb   $0x0,-0xdfa(%rbp)
  406663:	75 0b                	jne    406670 <main+0x2270>
  406665:	80 bd 07 f2 ff ff 00 	cmpb   $0x0,-0xdf9(%rbp)
  40666c:	49 0f 44 f6          	cmove  %r14,%rsi
  406670:	4c 89 e7             	mov    %r12,%rdi
  406673:	e8 88 cb ff ff       	callq  403200 <_ZNSo9_M_insertImEERSoT_@plt>
  406678:	ba 11 00 00 00       	mov    $0x11,%edx
  40667d:	be 3a 34 41 00       	mov    $0x41343a,%esi
  406682:	48 89 c7             	mov    %rax,%rdi
  406685:	49 89 c4             	mov    %rax,%r12
  406688:	e8 a3 cc ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  40668d:	80 bd 07 f2 ff ff 00 	cmpb   $0x0,-0xdf9(%rbp)
  406694:	75 2f                	jne    4066c5 <main+0x22c5>
  406696:	48 83 bd 40 f2 ff ff 	cmpq   $0x0,-0xdc0(%rbp)
  40669d:	00 
  40669e:	75 25                	jne    4066c5 <main+0x22c5>
  4066a0:	80 bd 11 f2 ff ff 00 	cmpb   $0x0,-0xdef(%rbp)
  4066a7:	75 0d                	jne    4066b6 <main+0x22b6>
  4066a9:	80 bd d0 f1 ff ff 00 	cmpb   $0x0,-0xe30(%rbp)
  4066b0:	0f 84 8d 08 00 00    	je     406f43 <main+0x2b43>
  4066b6:	4c 8b ad f0 f1 ff ff 	mov    -0xe10(%rbp),%r13
  4066bd:	4c 0f af ad c8 f1 ff 	imul   -0xe38(%rbp),%r13
  4066c4:	ff 
  4066c5:	4c 89 ee             	mov    %r13,%rsi
  4066c8:	4c 89 e7             	mov    %r12,%rdi
  4066cb:	e8 30 cb ff ff       	callq  403200 <_ZNSo9_M_insertImEERSoT_@plt>
  4066d0:	ba 09 00 00 00       	mov    $0x9,%edx
  4066d5:	be 4c 34 41 00       	mov    $0x41344c,%esi
  4066da:	48 89 c7             	mov    %rax,%rdi
  4066dd:	49 89 c4             	mov    %rax,%r12
  4066e0:	e8 4b cc ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4066e5:	31 f6                	xor    %esi,%esi
  4066e7:	80 bd 06 f2 ff ff 00 	cmpb   $0x0,-0xdfa(%rbp)
  4066ee:	49 0f 45 f6          	cmovne %r14,%rsi
  4066f2:	4c 89 e7             	mov    %r12,%rdi
  4066f5:	e8 06 cb ff ff       	callq  403200 <_ZNSo9_M_insertImEERSoT_@plt>
  4066fa:	80 bd b0 f4 ff ff 00 	cmpb   $0x0,-0xb50(%rbp)
  406701:	74 0d                	je     406710 <main+0x2310>
  406703:	80 bd ba f1 ff ff 00 	cmpb   $0x0,-0xe46(%rbp)
  40670a:	0f 85 9c 02 00 00    	jne    4069ac <main+0x25ac>
  406710:	80 bd 06 f2 ff ff 00 	cmpb   $0x0,-0xdfa(%rbp)
  406717:	74 41                	je     40675a <main+0x235a>
  406719:	ba 0f 00 00 00       	mov    $0xf,%edx
  40671e:	be d4 34 41 00       	mov    $0x4134d4,%esi
  406723:	bf 00 73 41 00       	mov    $0x417300,%edi
  406728:	e8 03 cc ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  40672d:	c5 fb 10 05 83 d2 00 	vmovsd 0xd283(%rip),%xmm0        # 4139b8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x258>
  406734:	00 
  406735:	4d 85 f6             	test   %r14,%r14
  406738:	74 16                	je     406750 <main+0x2350>
  40673a:	c5 d9 57 e4          	vxorpd %xmm4,%xmm4,%xmm4
  40673e:	62 d1 df 08 7b c6    	vcvtusi2sd %r14,%xmm4,%xmm0
  406744:	c5 fb 10 ad a8 f1 ff 	vmovsd -0xe58(%rbp),%xmm5
  40674b:	ff 
  40674c:	c5 d3 5e c0          	vdivsd %xmm0,%xmm5,%xmm0
  406750:	bf 00 73 41 00       	mov    $0x417300,%edi
  406755:	e8 36 cd ff ff       	callq  403490 <_ZNSo9_M_insertIdEERSoT_@plt>
  40675a:	ba 01 00 00 00       	mov    $0x1,%edx
  40675f:	48 8d b5 70 f4 ff ff 	lea    -0xb90(%rbp),%rsi
  406766:	bf 00 73 41 00       	mov    $0x417300,%edi
  40676b:	c6 85 70 f4 ff ff 7d 	movb   $0x7d,-0xb90(%rbp)
  406772:	e8 b9 cb ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406777:	ff 85 d4 f1 ff ff    	incl   -0xe2c(%rbp)
  40677d:	8b 85 d4 f1 ff ff    	mov    -0xe2c(%rbp),%eax
  406783:	3b 85 bc f1 ff ff    	cmp    -0xe44(%rbp),%eax
  406789:	0f 85 a7 fc ff ff    	jne    406436 <main+0x2036>
  40678f:	83 bd 90 f3 ff ff 00 	cmpl   $0x0,-0xc70(%rbp)
  406796:	78 7c                	js     406814 <main+0x2414>
  406798:	48 8b 9d e0 f1 ff ff 	mov    -0xe20(%rbp),%rbx
  40679f:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  4067a3:	48 89 de             	mov    %rbx,%rsi
  4067a6:	bf 01 00 00 00       	mov    $0x1,%edi
  4067ab:	c5 f9 7f 85 00 f5 ff 	vmovdqa %xmm0,-0xb00(%rbp)
  4067b2:	ff 
  4067b3:	e8 08 cb ff ff       	callq  4032c0 <clock_gettime@plt>
  4067b8:	48 69 85 00 f5 ff ff 	imul   $0x3b9aca00,-0xb00(%rbp),%rax
  4067bf:	00 ca 9a 3b 
  4067c3:	be e4 34 41 00       	mov    $0x4134e4,%esi
  4067c8:	48 8d bd 90 f3 ff ff 	lea    -0xc70(%rbp),%rdi
  4067cf:	48 03 85 08 f5 ff ff 	add    -0xaf8(%rbp),%rax
  4067d6:	48 89 85 98 f3 ff ff 	mov    %rax,-0xc68(%rbp)
  4067dd:	e8 5e 94 00 00       	callq  40fc40 <_ZN11PerfControl4sendEPKc>
  4067e2:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  4067e6:	48 89 de             	mov    %rbx,%rsi
  4067e9:	bf 01 00 00 00       	mov    $0x1,%edi
  4067ee:	c5 f9 7f 85 00 f5 ff 	vmovdqa %xmm0,-0xb00(%rbp)
  4067f5:	ff 
  4067f6:	e8 c5 ca ff ff       	callq  4032c0 <clock_gettime@plt>
  4067fb:	48 69 85 00 f5 ff ff 	imul   $0x3b9aca00,-0xb00(%rbp),%rax
  406802:	00 ca 9a 3b 
  406806:	48 03 85 08 f5 ff ff 	add    -0xaf8(%rbp),%rax
  40680d:	48 89 85 a0 f3 ff ff 	mov    %rax,-0xc60(%rbp)
  406814:	44 0f b6 9d 11 f2 ff 	movzbl -0xdef(%rbp),%r11d
  40681b:	ff 
  40681c:	0f b6 9d 05 f2 ff ff 	movzbl -0xdfb(%rbp),%ebx
  406823:	45 84 db             	test   %r11b,%r11b
  406826:	75 11                	jne    406839 <main+0x2439>
  406828:	80 bd d0 f1 ff ff 00 	cmpb   $0x0,-0xe30(%rbp)
  40682f:	75 08                	jne    406839 <main+0x2439>
  406831:	84 db                	test   %bl,%bl
  406833:	0f 84 d3 02 00 00    	je     406b0c <main+0x270c>
  406839:	4c 8b 8d 48 f2 ff ff 	mov    -0xdb8(%rbp),%r9
  406840:	8b 85 14 f2 ff ff    	mov    -0xdec(%rbp),%eax
  406846:	4d 89 c8             	mov    %r9,%r8
  406849:	49 c1 e8 0a          	shr    $0xa,%r8
  40684d:	89 85 f0 f1 ff ff    	mov    %eax,-0xe10(%rbp)
  406853:	8b 8d 24 f2 ff ff    	mov    -0xddc(%rbp),%ecx
  406859:	b8 01 00 00 00       	mov    $0x1,%eax
  40685e:	48 8b b5 10 f3 ff ff 	mov    -0xcf0(%rbp),%rsi
  406865:	48 8b bd 30 f3 ff ff 	mov    -0xcd0(%rbp),%rdi
  40686c:	4c 8b b5 58 f2 ff ff 	mov    -0xda8(%rbp),%r14
  406873:	4c 8b ad 60 f2 ff ff 	mov    -0xda0(%rbp),%r13
  40687a:	4c 8b a5 50 f2 ff ff 	mov    -0xdb0(%rbp),%r12
  406881:	c5 fa 7e 15 77 d1 00 	vmovq  0xd177(%rip),%xmm2        # 413a00 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x2a0>
  406888:	00 
  406889:	c5 fb 10 3d 5f d0 00 	vmovsd 0xd05f(%rip),%xmm7        # 4138f0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x190>
  406890:	00 
  406891:	c5 fb 10 35 bf d0 00 	vmovsd 0xd0bf(%rip),%xmm6        # 413958 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1f8>
  406898:	00 
  406899:	c5 fb 10 2d 3f d0 00 	vmovsd 0xd03f(%rip),%xmm5        # 4138e0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x180>
  4068a0:	00 
  4068a1:	c5 fb 10 25 2f d0 00 	vmovsd 0xd02f(%rip),%xmm4        # 4138d8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x178>
  4068a8:	00 
  4068a9:	c5 fb 10 1d 8f cf 00 	vmovsd 0xcf8f(%rip),%xmm3        # 413840 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  4068b0:	00 
  4068b1:	4c 0f 44 c0          	cmove  %rax,%r8
  4068b5:	31 d2                	xor    %edx,%edx
  4068b7:	c4 e1 f8 90 8d 40 f2 	kmovq  -0xdc0(%rbp),%k1
  4068be:	ff ff 
  4068c0:	c4 e1 f8 90 85 70 f3 	kmovq  -0xc90(%rbp),%k0
  4068c7:	ff ff 
  4068c9:	c4 e1 f8 90 95 50 f3 	kmovq  -0xcb0(%rbp),%k2
  4068d0:	ff ff 
  4068d2:	49 39 d1             	cmp    %rdx,%r9
  4068d5:	0f 86 31 02 00 00    	jbe    406b0c <main+0x270c>
  4068db:	c4 e1 f8 98 c9       	kortestq %k1,%k1
  4068e0:	74 45                	je     406927 <main+0x2527>
  4068e2:	31 c0                	xor    %eax,%eax
  4068e4:	eb 17                	jmp    4068fd <main+0x24fd>
  4068e6:	4c 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%r10
  4068ed:	00 
  4068ee:	48 3b 14 c6          	cmp    (%rsi,%rax,8),%rdx
  4068f2:	72 06                	jb     4068fa <main+0x24fa>
  4068f4:	48 3b 14 c7          	cmp    (%rdi,%rax,8),%rdx
  4068f8:	72 0c                	jb     406906 <main+0x2506>
  4068fa:	48 ff c0             	inc    %rax
  4068fd:	39 c1                	cmp    %eax,%ecx
  4068ff:	7f e5                	jg     4068e6 <main+0x24e6>
  406901:	4c 01 c2             	add    %r8,%rdx
  406904:	eb cc                	jmp    4068d2 <main+0x24d2>
  406906:	c4 c1 fb 92 da       	kmovq  %r10,%k3
  40690b:	c4 61 fb 93 d0       	kmovq  %k0,%r10
  406910:	41 80 3c 02 00       	cmpb   $0x0,(%r10,%rax,1)
  406915:	75 10                	jne    406927 <main+0x2527>
  406917:	c4 e1 fb 93 c2       	kmovq  %k2,%rax
  40691c:	c4 61 fb 93 d3       	kmovq  %k3,%r10
  406921:	4a 3b 14 10          	cmp    (%rax,%r10,1),%rdx
  406925:	73 da                	jae    406901 <main+0x2501>
  406927:	c4 c1 7b 10 04 d6    	vmovsd (%r14,%rdx,8),%xmm0
  40692d:	45 84 db             	test   %r11b,%r11b
  406930:	74 61                	je     406993 <main+0x2593>
  406932:	c4 c2 e1 b9 44 d5 00 	vfmadd231sd 0x0(%r13,%rdx,8),%xmm3,%xmm0
  406939:	c4 c1 7b 10 0c d4    	vmovsd (%r12,%rdx,8),%xmm1
  40693f:	31 c0                	xor    %eax,%eax
  406941:	c5 71 54 c2          	vandpd %xmm2,%xmm1,%xmm8
  406945:	c4 c1 79 2e f8       	vucomisd %xmm8,%xmm7
  40694a:	72 0f                	jb     40695b <main+0x255b>
  40694c:	c5 f3 5c c0          	vsubsd %xmm0,%xmm1,%xmm0
  406950:	c5 f9 54 c2          	vandpd %xmm2,%xmm0,%xmm0
  406954:	c5 f9 2f f0          	vcomisd %xmm0,%xmm6
  406958:	0f 97 c0             	seta   %al
  40695b:	c5 f3 58 8d 80 f2 ff 	vaddsd -0xd80(%rbp),%xmm1,%xmm1
  406962:	ff 
  406963:	20 85 12 f2 ff ff    	and    %al,-0xdee(%rbp)
  406969:	c5 fb 11 8d 80 f2 ff 	vmovsd %xmm1,-0xd80(%rbp)
  406970:	ff 
  406971:	eb 8e                	jmp    406901 <main+0x2501>
  406973:	c5 f9 57 c0          	vxorpd %xmm0,%xmm0,%xmm0
  406977:	c5 fb 2a c2          	vcvtsi2sd %edx,%xmm0,%xmm0
  40697b:	b8 c0 c6 2d 00       	mov    $0x2dc6c0,%eax
  406980:	c4 e2 b9 b9 c3       	vfmadd231sd %xmm3,%xmm8,%xmm0
  406985:	ff c8                	dec    %eax
  406987:	75 f7                	jne    406980 <main+0x2580>
  406989:	c4 e2 f9 b9 e7       	vfmadd231sd %xmm7,%xmm0,%xmm4
  40698e:	e9 4a f4 ff ff       	jmpq   405ddd <main+0x19dd>
  406993:	84 db                	test   %bl,%bl
  406995:	74 a2                	je     406939 <main+0x2539>
  406997:	31 c0                	xor    %eax,%eax
  406999:	eb 07                	jmp    4069a2 <main+0x25a2>
  40699b:	c4 e2 d9 99 c5       	vfmadd132sd %xmm5,%xmm4,%xmm0
  4069a0:	ff c0                	inc    %eax
  4069a2:	39 85 f0 f1 ff ff    	cmp    %eax,-0xe10(%rbp)
  4069a8:	7f f1                	jg     40699b <main+0x259b>
  4069aa:	eb 8d                	jmp    406939 <main+0x2539>
  4069ac:	ba 0a 00 00 00       	mov    $0xa,%edx
  4069b1:	be 56 34 41 00       	mov    $0x413456,%esi
  4069b6:	bf 00 73 41 00       	mov    $0x417300,%edi
  4069bb:	e8 70 c9 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4069c0:	c5 fb 10 85 08 f5 ff 	vmovsd -0xaf8(%rbp),%xmm0
  4069c7:	ff 
  4069c8:	bf 00 73 41 00       	mov    $0x417300,%edi
  4069cd:	c5 fb 5c 85 b8 f4 ff 	vsubsd -0xb48(%rbp),%xmm0,%xmm0
  4069d4:	ff 
  4069d5:	e8 b6 ca ff ff       	callq  403490 <_ZNSo9_M_insertIdEERSoT_@plt>
  4069da:	ba 13 00 00 00       	mov    $0x13,%edx
  4069df:	be 61 34 41 00       	mov    $0x413461,%esi
  4069e4:	48 89 c7             	mov    %rax,%rdi
  4069e7:	49 89 c4             	mov    %rax,%r12
  4069ea:	e8 41 c9 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4069ef:	c5 fb 10 8d 10 f5 ff 	vmovsd -0xaf0(%rbp),%xmm1
  4069f6:	ff 
  4069f7:	c5 d9 57 e4          	vxorpd %xmm4,%xmm4,%xmm4
  4069fb:	c5 f9 2f e1          	vcomisd %xmm1,%xmm4
  4069ff:	c5 fb 10 05 b1 cf 00 	vmovsd 0xcfb1(%rip),%xmm0        # 4139b8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x258>
  406a06:	00 
  406a07:	77 08                	ja     406a11 <main+0x2611>
  406a09:	c5 f3 5c 85 c0 f4 ff 	vsubsd -0xb40(%rbp),%xmm1,%xmm0
  406a10:	ff 
  406a11:	4c 89 e7             	mov    %r12,%rdi
  406a14:	e8 77 ca ff ff       	callq  403490 <_ZNSo9_M_insertIdEERSoT_@plt>
  406a19:	ba 11 00 00 00       	mov    $0x11,%edx
  406a1e:	be 75 34 41 00       	mov    $0x413475,%esi
  406a23:	48 89 c7             	mov    %rax,%rdi
  406a26:	49 89 c4             	mov    %rax,%r12
  406a29:	e8 02 c9 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406a2e:	c5 fb 10 85 18 f5 ff 	vmovsd -0xae8(%rbp),%xmm0
  406a35:	ff 
  406a36:	4c 89 e7             	mov    %r12,%rdi
  406a39:	c5 fb 5d 85 c8 f4 ff 	vminsd -0xb38(%rbp),%xmm0,%xmm0
  406a40:	ff 
  406a41:	e8 4a ca ff ff       	callq  403490 <_ZNSo9_M_insertIdEERSoT_@plt>
  406a46:	ba 13 00 00 00       	mov    $0x13,%edx
  406a4b:	be 87 34 41 00       	mov    $0x413487,%esi
  406a50:	48 89 c7             	mov    %rax,%rdi
  406a53:	49 89 c4             	mov    %rax,%r12
  406a56:	e8 d5 c8 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406a5b:	8b b5 40 f5 ff ff    	mov    -0xac0(%rbp),%esi
  406a61:	4c 89 e7             	mov    %r12,%rdi
  406a64:	e8 87 ca ff ff       	callq  4034f0 <_ZNSolsEi@plt>
  406a69:	c5 fb 10 85 d0 f4 ff 	vmovsd -0xb30(%rbp),%xmm0
  406a70:	ff 
  406a71:	c5 d9 57 e4          	vxorpd %xmm4,%xmm4,%xmm4
  406a75:	c5 f9 2f c4          	vcomisd %xmm4,%xmm0
  406a79:	c5 fb 10 8d 20 f5 ff 	vmovsd -0xae0(%rbp),%xmm1
  406a80:	ff 
  406a81:	72 0a                	jb     406a8d <main+0x268d>
  406a83:	c5 f9 2f cc          	vcomisd %xmm4,%xmm1
  406a87:	0f 83 1e 04 00 00    	jae    406eab <main+0x2aab>
  406a8d:	c5 fb 10 85 d8 f4 ff 	vmovsd -0xb28(%rbp),%xmm0
  406a94:	ff 
  406a95:	c5 d9 57 e4          	vxorpd %xmm4,%xmm4,%xmm4
  406a99:	c5 f9 2f c4          	vcomisd %xmm4,%xmm0
  406a9d:	c5 fb 10 8d 28 f5 ff 	vmovsd -0xad8(%rbp),%xmm1
  406aa4:	ff 
  406aa5:	72 0a                	jb     406ab1 <main+0x26b1>
  406aa7:	c5 f9 2f cc          	vcomisd %xmm4,%xmm1
  406aab:	0f 83 09 04 00 00    	jae    406eba <main+0x2aba>
  406ab1:	c5 fb 10 85 e0 f4 ff 	vmovsd -0xb20(%rbp),%xmm0
  406ab8:	ff 
  406ab9:	c5 c1 57 ff          	vxorpd %xmm7,%xmm7,%xmm7
  406abd:	c5 f9 2f c7          	vcomisd %xmm7,%xmm0
  406ac1:	c5 fb 10 8d 30 f5 ff 	vmovsd -0xad0(%rbp),%xmm1
  406ac8:	ff 
  406ac9:	72 0a                	jb     406ad5 <main+0x26d5>
  406acb:	c5 f9 2f cf          	vcomisd %xmm7,%xmm1
  406acf:	0f 83 2b 04 00 00    	jae    406f00 <main+0x2b00>
  406ad5:	c5 fb 10 85 e8 f4 ff 	vmovsd -0xb18(%rbp),%xmm0
  406adc:	ff 
  406add:	c5 d1 57 ed          	vxorpd %xmm5,%xmm5,%xmm5
  406ae1:	c5 f9 2f c5          	vcomisd %xmm5,%xmm0
  406ae5:	c5 fb 10 8d 38 f5 ff 	vmovsd -0xac8(%rbp),%xmm1
  406aec:	ff 
  406aed:	0f 82 1d fc ff ff    	jb     406710 <main+0x2310>
  406af3:	c5 f9 2f cd          	vcomisd %xmm5,%xmm1
  406af7:	0f 82 13 fc ff ff    	jb     406710 <main+0x2310>
  406afd:	bf c3 34 41 00       	mov    $0x4134c3,%edi
  406b02:	e8 d9 5c 00 00       	callq  40c7e0 <_ZZ4mainENKUlPKcddE0_clES0_dd.part.0>
  406b07:	e9 04 fc ff ff       	jmpq   406710 <main+0x2310>
  406b0c:	80 bd 06 f2 ff ff 00 	cmpb   $0x0,-0xdfa(%rbp)
  406b13:	74 5d                	je     406b72 <main+0x2772>
  406b15:	48 8b 85 68 f2 ff ff 	mov    -0xd98(%rbp),%rax
  406b1c:	48 8b 9d d8 f1 ff ff 	mov    -0xe28(%rbp),%rbx
  406b23:	0f b6 8d 12 f2 ff ff 	movzbl -0xdee(%rbp),%ecx
  406b2a:	48 39 d8             	cmp    %rbx,%rax
  406b2d:	72 1b                	jb     406b4a <main+0x274a>
  406b2f:	ba 06 00 00 00       	mov    $0x6,%edx
  406b34:	c4 e2 e9 f7 95 48 f2 	shlx   %rdx,-0xdb8(%rbp),%rdx
  406b3b:	ff ff 
  406b3d:	48 01 da             	add    %rbx,%rdx
  406b40:	48 39 d0             	cmp    %rdx,%rax
  406b43:	0f 92 85 bb f1 ff ff 	setb   -0xe45(%rbp)
  406b4a:	48 2b 85 d8 f1 ff ff 	sub    -0xe28(%rbp),%rax
  406b51:	48 c1 f8 06          	sar    $0x6,%rax
  406b55:	c5 c1 57 ff          	vxorpd %xmm7,%xmm7,%xmm7
  406b59:	c4 e1 c3 2a c0       	vcvtsi2sd %rax,%xmm7,%xmm0
  406b5e:	22 8d bb f1 ff ff    	and    -0xe45(%rbp),%cl
  406b64:	88 8d 12 f2 ff ff    	mov    %cl,-0xdee(%rbp)
  406b6a:	c5 fb 11 85 80 f2 ff 	vmovsd %xmm0,-0xd80(%rbp)
  406b71:	ff 
  406b72:	ba 01 00 00 00       	mov    $0x1,%edx
  406b77:	48 8d b5 90 f4 ff ff 	lea    -0xb70(%rbp),%rsi
  406b7e:	bf 00 73 41 00       	mov    $0x417300,%edi
  406b83:	c6 85 90 f4 ff ff 5d 	movb   $0x5d,-0xb70(%rbp)
  406b8a:	e8 a1 c7 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406b8f:	83 bd 90 f3 ff ff 00 	cmpl   $0x0,-0xc70(%rbp)
  406b96:	78 6a                	js     406c02 <main+0x2802>
  406b98:	ba 16 00 00 00       	mov    $0x16,%edx
  406b9d:	be ed 34 41 00       	mov    $0x4134ed,%esi
  406ba2:	bf 00 73 41 00       	mov    $0x417300,%edi
  406ba7:	e8 84 c7 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406bac:	48 8b b5 98 f3 ff ff 	mov    -0xc68(%rbp),%rsi
  406bb3:	bf 00 73 41 00       	mov    $0x417300,%edi
  406bb8:	e8 43 c6 ff ff       	callq  403200 <_ZNSo9_M_insertImEERSoT_@plt>
  406bbd:	48 8b b5 b0 f1 ff ff 	mov    -0xe50(%rbp),%rsi
  406bc4:	48 89 c7             	mov    %rax,%rdi
  406bc7:	ba 01 00 00 00       	mov    $0x1,%edx
  406bcc:	c6 85 b0 f4 ff ff 2c 	movb   $0x2c,-0xb50(%rbp)
  406bd3:	e8 58 c7 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406bd8:	48 8b b5 a0 f3 ff ff 	mov    -0xc60(%rbp),%rsi
  406bdf:	48 89 c7             	mov    %rax,%rdi
  406be2:	e8 19 c6 ff ff       	callq  403200 <_ZNSo9_M_insertImEERSoT_@plt>
  406be7:	48 8b b5 e0 f1 ff ff 	mov    -0xe20(%rbp),%rsi
  406bee:	48 89 c7             	mov    %rax,%rdi
  406bf1:	ba 01 00 00 00       	mov    $0x1,%edx
  406bf6:	c6 85 00 f5 ff ff 5d 	movb   $0x5d,-0xb00(%rbp)
  406bfd:	e8 2e c7 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406c02:	ba 0c 00 00 00       	mov    $0xc,%edx
  406c07:	be 04 35 41 00       	mov    $0x413504,%esi
  406c0c:	bf 00 73 41 00       	mov    $0x417300,%edi
  406c11:	e8 1a c7 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406c16:	c5 fb 10 85 80 f2 ff 	vmovsd -0xd80(%rbp),%xmm0
  406c1d:	ff 
  406c1e:	bf 00 73 41 00       	mov    $0x417300,%edi
  406c23:	e8 68 c8 ff ff       	callq  403490 <_ZNSo9_M_insertIdEERSoT_@plt>
  406c28:	ba 09 00 00 00       	mov    $0x9,%edx
  406c2d:	be 11 35 41 00       	mov    $0x413511,%esi
  406c32:	48 89 c7             	mov    %rax,%rdi
  406c35:	49 89 c4             	mov    %rax,%r12
  406c38:	e8 f3 c6 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406c3d:	80 bd 12 f2 ff ff 00 	cmpb   $0x0,-0xdee(%rbp)
  406c44:	be b0 31 41 00       	mov    $0x4131b0,%esi
  406c49:	b8 b5 31 41 00       	mov    $0x4131b5,%eax
  406c4e:	48 0f 44 f0          	cmove  %rax,%rsi
  406c52:	4c 89 e7             	mov    %r12,%rdi
  406c55:	e8 86 c6 ff ff       	callq  4032e0 <_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@plt>
  406c5a:	ba 09 00 00 00       	mov    $0x9,%edx
  406c5f:	be 1b 35 41 00       	mov    $0x41351b,%esi
  406c64:	48 89 c7             	mov    %rax,%rdi
  406c67:	49 89 c4             	mov    %rax,%r12
  406c6a:	e8 c1 c6 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406c6f:	48 8b 95 d8 f3 ff ff 	mov    -0xc28(%rbp),%rdx
  406c76:	48 8b b5 d0 f3 ff ff 	mov    -0xc30(%rbp),%rsi
  406c7d:	4c 89 e7             	mov    %r12,%rdi
  406c80:	e8 ab c6 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406c85:	ba 09 00 00 00       	mov    $0x9,%edx
  406c8a:	be 25 35 41 00       	mov    $0x413525,%esi
  406c8f:	48 89 c7             	mov    %rax,%rdi
  406c92:	49 89 c4             	mov    %rax,%r12
  406c95:	e8 96 c6 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406c9a:	48 8b 95 f8 f3 ff ff 	mov    -0xc08(%rbp),%rdx
  406ca1:	48 8b b5 f0 f3 ff ff 	mov    -0xc10(%rbp),%rsi
  406ca8:	4c 89 e7             	mov    %r12,%rdi
  406cab:	e8 80 c6 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406cb0:	ba 10 00 00 00       	mov    $0x10,%edx
  406cb5:	be 2f 35 41 00       	mov    $0x41352f,%esi
  406cba:	48 89 c7             	mov    %rax,%rdi
  406cbd:	49 89 c4             	mov    %rax,%r12
  406cc0:	e8 6b c6 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406cc5:	48 8b b5 40 f2 ff ff 	mov    -0xdc0(%rbp),%rsi
  406ccc:	4c 89 e7             	mov    %r12,%rdi
  406ccf:	48 0f af b5 38 f2 ff 	imul   -0xdc8(%rbp),%rsi
  406cd6:	ff 
  406cd7:	e8 24 c5 ff ff       	callq  403200 <_ZNSo9_M_insertImEERSoT_@plt>
  406cdc:	ba 0f 00 00 00       	mov    $0xf,%edx
  406ce1:	be 40 35 41 00       	mov    $0x413540,%esi
  406ce6:	48 89 c7             	mov    %rax,%rdi
  406ce9:	49 89 c4             	mov    %rax,%r12
  406cec:	e8 3f c6 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406cf1:	31 f6                	xor    %esi,%esi
  406cf3:	80 bd 06 f2 ff ff 00 	cmpb   $0x0,-0xdfa(%rbp)
  406cfa:	74 07                	je     406d03 <main+0x2903>
  406cfc:	48 8b b5 30 f2 ff ff 	mov    -0xdd0(%rbp),%rsi
  406d03:	4c 89 e7             	mov    %r12,%rdi
  406d06:	e8 c5 c5 ff ff       	callq  4032d0 <_ZNSo9_M_insertIlEERSoT_@plt>
  406d0b:	ba 18 00 00 00       	mov    $0x18,%edx
  406d10:	be 50 35 41 00       	mov    $0x413550,%esi
  406d15:	48 89 c7             	mov    %rax,%rdi
  406d18:	49 89 c4             	mov    %rax,%r12
  406d1b:	e8 10 c6 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406d20:	4c 89 e7             	mov    %r12,%rdi
  406d23:	8b 35 0b 08 01 00    	mov    0x1080b(%rip),%esi        # 417534 <thp_madvise_failures>
  406d29:	e8 c2 c7 ff ff       	callq  4034f0 <_ZNSolsEi@plt>
  406d2e:	ba 10 00 00 00       	mov    $0x10,%edx
  406d33:	be 69 35 41 00       	mov    $0x413569,%esi
  406d38:	48 89 c7             	mov    %rax,%rdi
  406d3b:	49 89 c4             	mov    %rax,%r12
  406d3e:	e8 ed c5 ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  406d43:	e8 68 5d 00 00       	callq  40cab0 <_Z12anon_huge_kbv>
  406d48:	48 89 c6             	mov    %rax,%rsi
  406d4b:	4c 89 e7             	mov    %r12,%rdi
  406d4e:	e8 7d c5 ff ff       	callq  4032d0 <_ZNSo9_M_insertIlEERSoT_@plt>
  406d53:	48 89 c7             	mov    %rax,%rdi
  406d56:	be 7a 35 41 00       	mov    $0x41357a,%esi
  406d5b:	e8 80 c5 ff ff       	callq  4032e0 <_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@plt>
  406d60:	48 8b bd 50 f2 ff ff 	mov    -0xdb0(%rbp),%rdi
  406d67:	e8 f4 c5 ff ff       	callq  403360 <free@plt>
  406d6c:	48 8b bd 58 f2 ff ff 	mov    -0xda8(%rbp),%rdi
  406d73:	e8 e8 c5 ff ff       	callq  403360 <free@plt>
  406d78:	48 8b bd 60 f2 ff ff 	mov    -0xda0(%rbp),%rdi
  406d7f:	e8 dc c5 ff ff       	callq  403360 <free@plt>
  406d84:	48 8b bd d8 f1 ff ff 	mov    -0xe28(%rbp),%rdi
  406d8b:	e8 d0 c5 ff ff       	callq  403360 <free@plt>
  406d90:	48 8b 9d 90 f2 ff ff 	mov    -0xd70(%rbp),%rbx
  406d97:	4c 8b a5 98 f2 ff ff 	mov    -0xd68(%rbp),%r12
  406d9e:	eb 0c                	jmp    406dac <main+0x29ac>
  406da0:	48 8b 3b             	mov    (%rbx),%rdi
  406da3:	48 83 c3 08          	add    $0x8,%rbx
  406da7:	e8 b4 c5 ff ff       	callq  403360 <free@plt>
  406dac:	49 39 dc             	cmp    %rbx,%r12
  406daf:	75 ef                	jne    406da0 <main+0x29a0>
  406db1:	44 0f b6 a5 12 f2 ff 	movzbl -0xdee(%rbp),%r12d
  406db8:	ff 
  406db9:	48 8b bd 50 f4 ff ff 	mov    -0xbb0(%rbp),%rdi
  406dc0:	41 83 f4 01          	xor    $0x1,%r12d
  406dc4:	48 8d 85 60 f4 ff ff 	lea    -0xba0(%rbp),%rax
  406dcb:	45 0f b6 e4          	movzbl %r12b,%r12d
  406dcf:	48 39 c7             	cmp    %rax,%rdi
  406dd2:	74 10                	je     406de4 <main+0x29e4>
  406dd4:	48 8b 85 60 f4 ff ff 	mov    -0xba0(%rbp),%rax
  406ddb:	48 8d 70 01          	lea    0x1(%rax),%rsi
  406ddf:	e8 1c c5 ff ff       	callq  403300 <_ZdlPvm@plt>
  406de4:	48 8b bd 30 f4 ff ff 	mov    -0xbd0(%rbp),%rdi
  406deb:	48 8d 85 40 f4 ff ff 	lea    -0xbc0(%rbp),%rax
  406df2:	48 39 c7             	cmp    %rax,%rdi
  406df5:	74 10                	je     406e07 <main+0x2a07>
  406df7:	48 8b 85 40 f4 ff ff 	mov    -0xbc0(%rbp),%rax
  406dfe:	48 8d 70 01          	lea    0x1(%rax),%rsi
  406e02:	e8 f9 c4 ff ff       	callq  403300 <_ZdlPvm@plt>
  406e07:	48 8b bd 10 f4 ff ff 	mov    -0xbf0(%rbp),%rdi
  406e0e:	48 8d 85 20 f4 ff ff 	lea    -0xbe0(%rbp),%rax
  406e15:	48 39 c7             	cmp    %rax,%rdi
  406e18:	74 10                	je     406e2a <main+0x2a2a>
  406e1a:	48 8b 85 20 f4 ff ff 	mov    -0xbe0(%rbp),%rax
  406e21:	48 8d 70 01          	lea    0x1(%rax),%rsi
  406e25:	e8 d6 c4 ff ff       	callq  403300 <_ZdlPvm@plt>
  406e2a:	48 8d bd 90 f3 ff ff 	lea    -0xc70(%rbp),%rdi
  406e31:	e8 7a 90 00 00       	callq  40feb0 <_ZN11PerfControlD1Ev>
  406e36:	48 8b bd 70 f3 ff ff 	mov    -0xc90(%rbp),%rdi
  406e3d:	48 85 ff             	test   %rdi,%rdi
  406e40:	74 0f                	je     406e51 <main+0x2a51>
  406e42:	48 8b b5 80 f3 ff ff 	mov    -0xc80(%rbp),%rsi
  406e49:	48 29 fe             	sub    %rdi,%rsi
  406e4c:	e8 af c4 ff ff       	callq  403300 <_ZdlPvm@plt>
  406e51:	48 8b bd 50 f3 ff ff 	mov    -0xcb0(%rbp),%rdi
  406e58:	48 85 ff             	test   %rdi,%rdi
  406e5b:	74 0f                	je     406e6c <main+0x2a6c>
  406e5d:	48 8b b5 60 f3 ff ff 	mov    -0xca0(%rbp),%rsi
  406e64:	48 29 fe             	sub    %rdi,%rsi
  406e67:	e8 94 c4 ff ff       	callq  403300 <_ZdlPvm@plt>
  406e6c:	48 8b bd 30 f3 ff ff 	mov    -0xcd0(%rbp),%rdi
  406e73:	48 85 ff             	test   %rdi,%rdi
  406e76:	74 0f                	je     406e87 <main+0x2a87>
  406e78:	48 8b b5 40 f3 ff ff 	mov    -0xcc0(%rbp),%rsi
  406e7f:	48 29 fe             	sub    %rdi,%rsi
  406e82:	e8 79 c4 ff ff       	callq  403300 <_ZdlPvm@plt>
  406e87:	48 8b bd 10 f3 ff ff 	mov    -0xcf0(%rbp),%rdi
  406e8e:	48 85 ff             	test   %rdi,%rdi
  406e91:	0f 84 05 ed ff ff    	je     405b9c <main+0x179c>
  406e97:	48 8b b5 20 f3 ff ff 	mov    -0xce0(%rbp),%rsi
  406e9e:	48 29 fe             	sub    %rdi,%rsi
  406ea1:	e8 5a c4 ff ff       	callq  403300 <_ZdlPvm@plt>
  406ea6:	e9 f1 ec ff ff       	jmpq   405b9c <main+0x179c>
  406eab:	bf 9b 34 41 00       	mov    $0x41349b,%edi
  406eb0:	e8 2b 59 00 00       	callq  40c7e0 <_ZZ4mainENKUlPKcddE0_clES0_dd.part.0>
  406eb5:	e9 d3 fb ff ff       	jmpq   406a8d <main+0x268d>
  406eba:	bf a8 34 41 00       	mov    $0x4134a8,%edi
  406ebf:	e8 1c 59 00 00       	callq  40c7e0 <_ZZ4mainENKUlPKcddE0_clES0_dd.part.0>
  406ec4:	e9 e8 fb ff ff       	jmpq   406ab1 <main+0x26b1>
  406ec9:	31 f6                	xor    %esi,%esi
  406ecb:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  406ed2:	e8 99 49 00 00       	callq  40b870 <_ZZ4mainENKUlmE_clEm>
  406ed7:	31 f6                	xor    %esi,%esi
  406ed9:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  406ee0:	e8 8b 49 00 00       	callq  40b870 <_ZZ4mainENKUlmE_clEm>
  406ee5:	e9 84 f1 ff ff       	jmpq   40606e <main+0x1c6e>
  406eea:	be 89 32 41 00       	mov    $0x413289,%esi
  406eef:	48 8d bd 90 f3 ff ff 	lea    -0xc70(%rbp),%rdi
  406ef6:	e8 45 8d 00 00       	callq  40fc40 <_ZN11PerfControl4sendEPKc>
  406efb:	e9 61 f1 ff ff       	jmpq   406061 <main+0x1c61>
  406f00:	bf b3 34 41 00       	mov    $0x4134b3,%edi
  406f05:	e8 d6 58 00 00       	callq  40c7e0 <_ZZ4mainENKUlPKcddE0_clES0_dd.part.0>
  406f0a:	e9 c6 fb ff ff       	jmpq   406ad5 <main+0x26d5>
  406f0f:	48 63 8d 24 f2 ff ff 	movslq -0xddc(%rbp),%rcx
  406f16:	48 8b 85 c8 f1 ff ff 	mov    -0xe38(%rbp),%rax
  406f1d:	31 d2                	xor    %edx,%edx
  406f1f:	48 f7 f1             	div    %rcx
  406f22:	48 25 00 fe ff ff    	and    $0xfffffffffffffe00,%rax
  406f28:	e9 3f e6 ff ff       	jmpq   40556c <main+0x116c>
  406f2d:	be 91 32 41 00       	mov    $0x413291,%esi
  406f32:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  406f39:	e8 12 59 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  406f3e:	e9 a9 f2 ff ff       	jmpq   4061ec <main+0x1dec>
  406f43:	45 31 ed             	xor    %r13d,%r13d
  406f46:	80 bd 05 f2 ff ff 00 	cmpb   $0x0,-0xdfb(%rbp)
  406f4d:	0f 84 72 f7 ff ff    	je     4066c5 <main+0x22c5>
  406f53:	e9 5e f7 ff ff       	jmpq   4066b6 <main+0x22b6>
  406f58:	41 bc 02 00 00 00    	mov    $0x2,%r12d
  406f5e:	e9 d3 fe ff ff       	jmpq   406e36 <main+0x2a36>
  406f63:	4d 85 e4             	test   %r12,%r12
  406f66:	74 14                	je     406f7c <main+0x2b7c>
  406f68:	4b 8d 1c 20          	lea    (%r8,%r12,1),%rbx
  406f6c:	4c 89 c7             	mov    %r8,%rdi
  406f6f:	4c 89 e2             	mov    %r12,%rdx
  406f72:	31 f6                	xor    %esi,%esi
  406f74:	e8 27 c2 ff ff       	callq  4031a0 <memset@plt>
  406f79:	49 89 d8             	mov    %rbx,%r8
  406f7c:	4c 39 85 78 f3 ff ff 	cmp    %r8,-0xc88(%rbp)
  406f83:	0f 84 94 e5 ff ff    	je     40551d <main+0x111d>
  406f89:	4c 89 85 78 f3 ff ff 	mov    %r8,-0xc88(%rbp)
  406f90:	e9 88 e5 ff ff       	jmpq   40551d <main+0x111d>
  406f95:	85 c0                	test   %eax,%eax
  406f97:	0f 88 83 03 00 00    	js     407320 <main+0x2f20>
  406f9d:	4d 85 e4             	test   %r12,%r12
  406fa0:	0f 84 71 03 00 00    	je     407317 <main+0x2f17>
  406fa6:	48 8d 85 f0 f2 ff ff 	lea    -0xd10(%rbp),%rax
  406fad:	4c 89 e7             	mov    %r12,%rdi
  406fb0:	48 89 85 e8 f1 ff ff 	mov    %rax,-0xe18(%rbp)
  406fb7:	e8 34 c3 ff ff       	callq  4032f0 <_Znwm@plt>
  406fbc:	4c 89 e2             	mov    %r12,%rdx
  406fbf:	31 f6                	xor    %esi,%esi
  406fc1:	48 89 c7             	mov    %rax,%rdi
  406fc4:	4a 8d 1c 20          	lea    (%rax,%r12,1),%rbx
  406fc8:	e8 d3 c1 ff ff       	callq  4031a0 <memset@plt>
  406fcd:	48 89 c1             	mov    %rax,%rcx
  406fd0:	48 8b bd 70 f3 ff ff 	mov    -0xc90(%rbp),%rdi
  406fd7:	c4 e1 f9 6e f1       	vmovq  %rcx,%xmm6
  406fdc:	c4 e3 c9 22 c3 01    	vpinsrq $0x1,%rbx,%xmm6,%xmm0
  406fe2:	48 8b b5 80 f3 ff ff 	mov    -0xc80(%rbp),%rsi
  406fe9:	c5 f9 7f 85 70 f3 ff 	vmovdqa %xmm0,-0xc90(%rbp)
  406ff0:	ff 
  406ff1:	48 89 9d 80 f3 ff ff 	mov    %rbx,-0xc80(%rbp)
  406ff8:	48 85 ff             	test   %rdi,%rdi
  406ffb:	0f 84 1c e5 ff ff    	je     40551d <main+0x111d>
  407001:	48 29 fe             	sub    %rdi,%rsi
  407004:	e8 f7 c2 ff ff       	callq  403300 <_ZdlPvm@plt>
  407009:	e9 0f e5 ff ff       	jmpq   40551d <main+0x111d>
  40700e:	bf 80 35 41 00       	mov    $0x413580,%edi
  407013:	e8 f8 c1 ff ff       	callq  403210 <_ZSt19__throw_logic_errorPKc@plt>
  407018:	80 bd 06 f2 ff ff 00 	cmpb   $0x0,-0xdfa(%rbp)
  40701f:	0f 85 2b f1 ff ff    	jne    406150 <main+0x1d50>
  407025:	80 bd 07 f2 ff ff 00 	cmpb   $0x0,-0xdf9(%rbp)
  40702c:	0f 85 1e f1 ff ff    	jne    406150 <main+0x1d50>
  407032:	80 bd 10 f2 ff ff 00 	cmpb   $0x0,-0xdf0(%rbp)
  407039:	0f 85 11 f1 ff ff    	jne    406150 <main+0x1d50>
  40703f:	80 bd 0c f2 ff ff 00 	cmpb   $0x0,-0xdf4(%rbp)
  407046:	be 84 32 41 00       	mov    $0x413284,%esi
  40704b:	0f 85 ff f0 ff ff    	jne    406150 <main+0x1d50>
  407051:	80 bd 0f f2 ff ff 00 	cmpb   $0x0,-0xdf1(%rbp)
  407058:	0f 85 f2 f0 ff ff    	jne    406150 <main+0x1d50>
  40705e:	80 bd 0d f2 ff ff 00 	cmpb   $0x0,-0xdf3(%rbp)
  407065:	be 77 31 41 00       	mov    $0x413177,%esi
  40706a:	0f 85 e0 f0 ff ff    	jne    406150 <main+0x1d50>
  407070:	80 bd 0e f2 ff ff 00 	cmpb   $0x0,-0xdf2(%rbp)
  407077:	0f 85 d3 f0 ff ff    	jne    406150 <main+0x1d50>
  40707d:	80 bd 0a f2 ff ff 00 	cmpb   $0x0,-0xdf6(%rbp)
  407084:	be 7c 31 41 00       	mov    $0x41317c,%esi
  407089:	b8 81 31 41 00       	mov    $0x413181,%eax
  40708e:	48 0f 44 f0          	cmove  %rax,%rsi
  407092:	e9 b9 f0 ff ff       	jmpq   406150 <main+0x1d50>
  407097:	bf f8 36 41 00       	mov    $0x4136f8,%edi
  40709c:	e8 df c0 ff ff       	callq  403180 <_ZSt20__throw_length_errorPKc@plt>
  4070a1:	0f b6 9d 05 f2 ff ff 	movzbl -0xdfb(%rbp),%ebx
  4070a8:	84 db                	test   %bl,%bl
  4070aa:	0f 85 4f f1 ff ff    	jne    4061ff <main+0x1dff>
  4070b0:	0f b6 9d 06 f2 ff ff 	movzbl -0xdfa(%rbp),%ebx
  4070b7:	84 db                	test   %bl,%bl
  4070b9:	0f 85 40 f1 ff ff    	jne    4061ff <main+0x1dff>
  4070bf:	0f b6 9d 07 f2 ff ff 	movzbl -0xdf9(%rbp),%ebx
  4070c6:	e9 34 f1 ff ff       	jmpq   4061ff <main+0x1dff>
  4070cb:	44 0f b6 a5 05 f2 ff 	movzbl -0xdfb(%rbp),%r12d
  4070d2:	ff 
  4070d3:	45 84 e4             	test   %r12b,%r12b
  4070d6:	0f 85 e3 00 00 00    	jne    4071bf <main+0x2dbf>
  4070dc:	80 bd 06 f2 ff ff 00 	cmpb   $0x0,-0xdfa(%rbp)
  4070e3:	be 86 31 41 00       	mov    $0x413186,%esi
  4070e8:	b8 a2 31 41 00       	mov    $0x4131a2,%eax
  4070ed:	48 0f 44 f0          	cmove  %rax,%rsi
  4070f1:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  4070f8:	e8 53 57 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  4070fd:	e9 ea f0 ff ff       	jmpq   4061ec <main+0x1dec>
  407102:	be f7 32 41 00       	mov    $0x4132f7,%esi
  407107:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  40710e:	e8 3d 57 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  407113:	e9 d4 f0 ff ff       	jmpq   4061ec <main+0x1dec>
  407118:	be df 32 41 00       	mov    $0x4132df,%esi
  40711d:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  407124:	e8 27 57 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  407129:	e9 be f0 ff ff       	jmpq   4061ec <main+0x1dec>
  40712e:	8b b5 20 f2 ff ff    	mov    -0xde0(%rbp),%esi
  407134:	48 8d bd 70 f4 ff ff 	lea    -0xb90(%rbp),%rdi
  40713b:	e8 c0 88 00 00       	callq  40fa00 <_ZNSt7__cxx119to_stringEi>
  407140:	48 8d 95 70 f4 ff ff 	lea    -0xb90(%rbp),%rdx
  407147:	be d2 32 41 00       	mov    $0x4132d2,%esi
  40714c:	48 8d bd 90 f4 ff ff 	lea    -0xb70(%rbp),%rdi
  407153:	e8 48 96 00 00       	callq  4107a0 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_OS8_>
  407158:	ba ca 32 41 00       	mov    $0x4132ca,%edx
  40715d:	48 8d b5 90 f4 ff ff 	lea    -0xb70(%rbp),%rsi
  407164:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  40716b:	e8 20 97 00 00       	callq  410890 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_PKS5_>
  407170:	48 8b bd 90 f4 ff ff 	mov    -0xb70(%rbp),%rdi
  407177:	48 8d 85 a0 f4 ff ff 	lea    -0xb60(%rbp),%rax
  40717e:	48 39 c7             	cmp    %rax,%rdi
  407181:	74 10                	je     407193 <main+0x2d93>
  407183:	48 8b 85 a0 f4 ff ff 	mov    -0xb60(%rbp),%rax
  40718a:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40718e:	e8 6d c1 ff ff       	callq  403300 <_ZdlPvm@plt>
  407193:	48 8b bd 70 f4 ff ff 	mov    -0xb90(%rbp),%rdi
  40719a:	48 8d 85 80 f4 ff ff 	lea    -0xb80(%rbp),%rax
  4071a1:	48 39 c7             	cmp    %rax,%rdi
  4071a4:	0f 84 42 f0 ff ff    	je     4061ec <main+0x1dec>
  4071aa:	48 8b 85 80 f4 ff ff 	mov    -0xb80(%rbp),%rax
  4071b1:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4071b5:	e8 46 c1 ff ff       	callq  403300 <_ZdlPvm@plt>
  4071ba:	e9 2d f0 ff ff       	jmpq   4061ec <main+0x1dec>
  4071bf:	48 8d 85 b0 f4 ff ff 	lea    -0xb50(%rbp),%rax
  4071c6:	8b b5 20 f2 ff ff    	mov    -0xde0(%rbp),%esi
  4071cc:	48 89 c7             	mov    %rax,%rdi
  4071cf:	48 89 85 b0 f1 ff ff 	mov    %rax,-0xe50(%rbp)
  4071d6:	e8 25 88 00 00       	callq  40fa00 <_ZNSt7__cxx119to_stringEi>
  4071db:	48 8d 85 00 f5 ff ff 	lea    -0xb00(%rbp),%rax
  4071e2:	48 8b 95 b0 f1 ff ff 	mov    -0xe50(%rbp),%rdx
  4071e9:	be 02 33 41 00       	mov    $0x413302,%esi
  4071ee:	48 89 c7             	mov    %rax,%rdi
  4071f1:	48 89 85 e0 f1 ff ff 	mov    %rax,-0xe20(%rbp)
  4071f8:	e8 a3 95 00 00       	callq  4107a0 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_OS8_>
  4071fd:	48 8b b5 e0 f1 ff ff 	mov    -0xe20(%rbp),%rsi
  407204:	ba 0a 33 41 00       	mov    $0x41330a,%edx
  407209:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  407210:	e8 7b 96 00 00       	callq  410890 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_PKS5_>
  407215:	48 8b bd 00 f5 ff ff 	mov    -0xb00(%rbp),%rdi
  40721c:	48 8d 85 10 f5 ff ff 	lea    -0xaf0(%rbp),%rax
  407223:	48 39 c7             	cmp    %rax,%rdi
  407226:	74 10                	je     407238 <main+0x2e38>
  407228:	48 8b 85 10 f5 ff ff 	mov    -0xaf0(%rbp),%rax
  40722f:	48 8d 70 01          	lea    0x1(%rax),%rsi
  407233:	e8 c8 c0 ff ff       	callq  403300 <_ZdlPvm@plt>
  407238:	48 8b bd b0 f4 ff ff 	mov    -0xb50(%rbp),%rdi
  40723f:	48 8d 85 c0 f4 ff ff 	lea    -0xb40(%rbp),%rax
  407246:	48 39 c7             	cmp    %rax,%rdi
  407249:	0f 84 9d ef ff ff    	je     4061ec <main+0x1dec>
  40724f:	48 8b 85 c0 f4 ff ff 	mov    -0xb40(%rbp),%rax
  407256:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40725a:	e8 a1 c0 ff ff       	callq  403300 <_ZdlPvm@plt>
  40725f:	e9 88 ef ff ff       	jmpq   4061ec <main+0x1dec>
  407264:	be bc 32 41 00       	mov    $0x4132bc,%esi
  407269:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  407270:	e8 db 55 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  407275:	e9 72 ef ff ff       	jmpq   4061ec <main+0x1dec>
  40727a:	be a4 32 41 00       	mov    $0x4132a4,%esi
  40727f:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  407286:	e8 c5 55 00 00       	callq  40c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  40728b:	e9 5c ef ff ff       	jmpq   4061ec <main+0x1dec>
  407290:	bf 80 35 41 00       	mov    $0x413580,%edi
  407295:	e8 76 bf ff ff       	callq  403210 <_ZSt19__throw_logic_errorPKc@plt>
  40729a:	48 85 db             	test   %rbx,%rbx
  40729d:	79 4b                	jns    4072ea <main+0x2eea>
  40729f:	e8 cc bf ff ff       	callq  403270 <_ZSt28__throw_bad_array_new_lengthv@plt>
  4072a4:	bf 61 30 41 00       	mov    $0x413061,%edi
  4072a9:	e8 52 c1 ff ff       	callq  403400 <_ZSt20__throw_out_of_rangePKc@plt>
  4072ae:	4c 89 ef             	mov    %r13,%rdi
  4072b1:	e9 a3 d3 ff ff       	jmpq   404659 <main+0x259>
  4072b6:	31 c9                	xor    %ecx,%ecx
  4072b8:	e9 f7 e9 ff ff       	jmpq   405cb4 <main+0x18b4>
  4072bd:	4c 89 c7             	mov    %r8,%rdi
  4072c0:	31 f6                	xor    %esi,%esi
  4072c2:	e8 d9 be ff ff       	callq  4031a0 <memset@plt>
  4072c7:	48 8b bd 78 f3 ff ff 	mov    -0xc88(%rbp),%rdi
  4072ce:	e9 23 e2 ff ff       	jmpq   4054f6 <main+0x10f6>
  4072d3:	45 31 ed             	xor    %r13d,%r13d
  4072d6:	45 31 f6             	xor    %r14d,%r14d
  4072d9:	31 ff                	xor    %edi,%edi
  4072db:	e9 8a e4 ff ff       	jmpq   40576a <main+0x136a>
  4072e0:	bf 61 30 41 00       	mov    $0x413061,%edi
  4072e5:	e8 d6 be ff ff       	callq  4031c0 <_ZSt24__throw_invalid_argumentPKc@plt>
  4072ea:	e8 31 be ff ff       	callq  403120 <_ZSt17__throw_bad_allocv@plt>
  4072ef:	bf 0f 32 41 00       	mov    $0x41320f,%edi
  4072f4:	e8 c7 be ff ff       	callq  4031c0 <_ZSt24__throw_invalid_argumentPKc@plt>
  4072f9:	bf 0f 32 41 00       	mov    $0x41320f,%edi
  4072fe:	e8 fd c0 ff ff       	callq  403400 <_ZSt20__throw_out_of_rangePKc@plt>
  407303:	bf eb 31 41 00       	mov    $0x4131eb,%edi
  407308:	e8 f3 c0 ff ff       	callq  403400 <_ZSt20__throw_out_of_rangePKc@plt>
  40730d:	bf eb 31 41 00       	mov    $0x4131eb,%edi
  407312:	e8 a9 be ff ff       	callq  4031c0 <_ZSt24__throw_invalid_argumentPKc@plt>
  407317:	31 c9                	xor    %ecx,%ecx
  407319:	31 db                	xor    %ebx,%ebx
  40731b:	e9 b0 fc ff ff       	jmpq   406fd0 <main+0x2bd0>
  407320:	48 8d 85 f0 f2 ff ff 	lea    -0xd10(%rbp),%rax
  407327:	bf f8 36 41 00       	mov    $0x4136f8,%edi
  40732c:	48 89 85 e8 f1 ff ff 	mov    %rax,-0xe18(%rbp)
  407333:	e8 48 be ff ff       	callq  403180 <_ZSt20__throw_length_errorPKc@plt>
  407338:	48 89 c3             	mov    %rax,%rbx
  40733b:	49 89 d6             	mov    %rdx,%r14
  40733e:	e9 38 cb ff ff       	jmpq   403e7b <main.cold>
  407343:	48 89 c3             	mov    %rax,%rbx
  407346:	49 89 d6             	mov    %rdx,%r14
  407349:	e9 31 cc ff ff       	jmpq   403f7f <main.cold+0x104>
  40734e:	49 89 c6             	mov    %rax,%r14
  407351:	49 89 d5             	mov    %rdx,%r13
  407354:	c5 f8 77             	vzeroupper 
  407357:	e9 a3 cc ff ff       	jmpq   403fff <main.cold+0x184>
  40735c:	48 89 c3             	mov    %rax,%rbx
  40735f:	49 89 d6             	mov    %rdx,%r14
  407362:	e9 64 cc ff ff       	jmpq   403fcb <main.cold+0x150>
  407367:	49 89 c6             	mov    %rax,%r14
  40736a:	49 89 d5             	mov    %rdx,%r13
  40736d:	e9 f6 cd ff ff       	jmpq   404168 <main.cold+0x2ed>
  407372:	eb da                	jmp    40734e <main+0x2f4e>
  407374:	48 89 c3             	mov    %rax,%rbx
  407377:	49 89 d6             	mov    %rdx,%r14
  40737a:	e9 20 ce ff ff       	jmpq   40419f <main.cold+0x324>
  40737f:	48 89 c3             	mov    %rax,%rbx
  407382:	49 89 d6             	mov    %rdx,%r14
  407385:	e9 40 ce ff ff       	jmpq   4041ca <main.cold+0x34f>
  40738a:	49 89 c6             	mov    %rax,%r14
  40738d:	49 89 d5             	mov    %rdx,%r13
  407390:	e9 70 ce ff ff       	jmpq   404205 <main.cold+0x38a>
  407395:	49 89 c6             	mov    %rax,%r14
  407398:	49 89 d5             	mov    %rdx,%r13
  40739b:	c5 f8 77             	vzeroupper 
  40739e:	e9 88 ce ff ff       	jmpq   40422b <main.cold+0x3b0>
  4073a3:	48 89 c3             	mov    %rax,%rbx
  4073a6:	49 89 d6             	mov    %rdx,%r14
  4073a9:	e9 b7 ce ff ff       	jmpq   404265 <main.cold+0x3ea>
  4073ae:	48 89 c3             	mov    %rax,%rbx
  4073b1:	49 89 d6             	mov    %rdx,%r14
  4073b4:	e9 e8 ce ff ff       	jmpq   4042a1 <main.cold+0x426>
  4073b9:	49 89 c4             	mov    %rax,%r12
  4073bc:	48 89 d3             	mov    %rdx,%rbx
  4073bf:	e9 25 cf ff ff       	jmpq   4042e9 <main.cold+0x46e>
  4073c4:	49 89 c6             	mov    %rax,%r14
  4073c7:	49 89 d5             	mov    %rdx,%r13
  4073ca:	e9 2b cc ff ff       	jmpq   403ffa <main.cold+0x17f>
  4073cf:	49 89 c4             	mov    %rax,%r12
  4073d2:	48 89 d3             	mov    %rdx,%rbx
  4073d5:	c5 f8 77             	vzeroupper 
  4073d8:	e9 95 cc ff ff       	jmpq   404072 <main.cold+0x1f7>
  4073dd:	49 89 c6             	mov    %rax,%r14
  4073e0:	49 89 d5             	mov    %rdx,%r13
  4073e3:	e9 12 cc ff ff       	jmpq   403ffa <main.cold+0x17f>
  4073e8:	49 89 c6             	mov    %rax,%r14
  4073eb:	49 89 d5             	mov    %rdx,%r13
  4073ee:	e9 07 cc ff ff       	jmpq   403ffa <main.cold+0x17f>
  4073f3:	49 89 c4             	mov    %rax,%r12
  4073f6:	48 89 d3             	mov    %rdx,%rbx
  4073f9:	c5 f8 77             	vzeroupper 
  4073fc:	e9 4e cc ff ff       	jmpq   40404f <main.cold+0x1d4>
  407401:	49 89 c6             	mov    %rax,%r14
  407404:	49 89 d5             	mov    %rdx,%r13
  407407:	e9 ee cb ff ff       	jmpq   403ffa <main.cold+0x17f>
  40740c:	49 89 c5             	mov    %rax,%r13
  40740f:	49 89 d4             	mov    %rdx,%r12
  407412:	e9 55 cf ff ff       	jmpq   40436c <main.cold+0x4f1>
  407417:	e9 32 ff ff ff       	jmpq   40734e <main+0x2f4e>
  40741c:	e9 2d ff ff ff       	jmpq   40734e <main+0x2f4e>
  407421:	49 89 c6             	mov    %rax,%r14
  407424:	49 89 d5             	mov    %rdx,%r13
  407427:	e9 ce cb ff ff       	jmpq   403ffa <main.cold+0x17f>
  40742c:	48 89 c3             	mov    %rax,%rbx
  40742f:	49 89 d6             	mov    %rdx,%r14
  407432:	c5 f8 77             	vzeroupper 
  407435:	e9 aa ca ff ff       	jmpq   403ee4 <main.cold+0x69>
  40743a:	48 89 c3             	mov    %rax,%rbx
  40743d:	49 89 d6             	mov    %rdx,%r14
  407440:	c5 f8 77             	vzeroupper 
  407443:	e9 5d ca ff ff       	jmpq   403ea5 <main.cold+0x2a>
  407448:	48 89 c3             	mov    %rax,%rbx
  40744b:	49 89 d4             	mov    %rdx,%r12
  40744e:	c5 f8 77             	vzeroupper 
  407451:	e9 b4 ca ff ff       	jmpq   403f0a <main.cold+0x8f>
  407456:	49 89 c6             	mov    %rax,%r14
  407459:	49 89 d5             	mov    %rdx,%r13
  40745c:	e9 99 cb ff ff       	jmpq   403ffa <main.cold+0x17f>
  407461:	48 89 c3             	mov    %rax,%rbx
  407464:	49 89 d6             	mov    %rdx,%r14
  407467:	c5 f8 77             	vzeroupper 
  40746a:	e9 52 ca ff ff       	jmpq   403ec1 <main.cold+0x46>
  40746f:	48 89 c7             	mov    %rax,%rdi
  407472:	49 89 d4             	mov    %rdx,%r12
  407475:	c5 f8 77             	vzeroupper 
  407478:	e9 b3 ca ff ff       	jmpq   403f30 <main.cold+0xb5>
  40747d:	48 89 c3             	mov    %rax,%rbx
  407480:	49 89 d6             	mov    %rdx,%r14
  407483:	c5 f8 77             	vzeroupper 
  407486:	e9 c8 cc ff ff       	jmpq   404153 <main.cold+0x2d8>
  40748b:	48 89 c3             	mov    %rax,%rbx
  40748e:	49 89 d6             	mov    %rdx,%r14
  407491:	48 8d 85 f0 f2 ff ff 	lea    -0xd10(%rbp),%rax
  407498:	48 89 85 e8 f1 ff ff 	mov    %rax,-0xe18(%rbp)
  40749f:	c5 f8 77             	vzeroupper 
  4074a2:	e9 4f cc ff ff       	jmpq   4040f6 <main.cold+0x27b>
  4074a7:	e9 9c ce ff ff       	jmpq   404348 <main.cold+0x4cd>
  4074ac:	48 89 c3             	mov    %rax,%rbx
  4074af:	49 89 d6             	mov    %rdx,%r14
  4074b2:	e9 10 cf ff ff       	jmpq   4043c7 <main.cold+0x54c>
  4074b7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  4074be:	00 00 

00000000004074c0 <_GLOBAL__sub_I__Z8clock_nsv>:
  4074c0:	48 83 ec 08          	sub    $0x8,%rsp
  4074c4:	bf 38 75 41 00       	mov    $0x417538,%edi
  4074c9:	e8 82 bf ff ff       	callq  403450 <_ZNSt8ios_base4InitC1Ev@plt>
  4074ce:	ba 08 30 41 00       	mov    $0x413008,%edx
  4074d3:	be 38 75 41 00       	mov    $0x417538,%esi
  4074d8:	bf 80 35 40 00       	mov    $0x403580,%edi
  4074dd:	48 83 c4 08          	add    $0x8,%rsp
  4074e1:	e9 ba bd ff ff       	jmpq   4032a0 <__cxa_atexit@plt>
  4074e6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  4074ed:	00 00 00 

00000000004074f0 <_start>:
  4074f0:	f3 0f 1e fa          	endbr64 
  4074f4:	31 ed                	xor    %ebp,%ebp
  4074f6:	49 89 d1             	mov    %rdx,%r9
  4074f9:	5e                   	pop    %rsi
  4074fa:	48 89 e2             	mov    %rsp,%rdx
  4074fd:	48 83 e4 f0          	and    $0xfffffffffffffff0,%rsp
  407501:	50                   	push   %rax
  407502:	54                   	push   %rsp
  407503:	45 31 c0             	xor    %r8d,%r8d
  407506:	31 c9                	xor    %ecx,%ecx
  407508:	48 c7 c7 00 44 40 00 	mov    $0x404400,%rdi
  40750f:	ff 15 b3 fa 00 00    	callq  *0xfab3(%rip)        # 416fc8 <__libc_start_main@GLIBC_2.34>
  407515:	f4                   	hlt    
  407516:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40751d:	00 00 00 

0000000000407520 <_dl_relocate_static_pie>:
  407520:	f3 0f 1e fa          	endbr64 
  407524:	c3                   	retq   
  407525:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40752c:	00 00 00 
  40752f:	90                   	nop

0000000000407530 <deregister_tm_clones>:
  407530:	48 8d 3d 99 fd 00 00 	lea    0xfd99(%rip),%rdi        # 4172d0 <__TMC_END__>
  407537:	48 8d 05 92 fd 00 00 	lea    0xfd92(%rip),%rax        # 4172d0 <__TMC_END__>
  40753e:	48 39 f8             	cmp    %rdi,%rax
  407541:	74 15                	je     407558 <deregister_tm_clones+0x28>
  407543:	48 8b 05 86 fa 00 00 	mov    0xfa86(%rip),%rax        # 416fd0 <_ITM_deregisterTMCloneTable>
  40754a:	48 85 c0             	test   %rax,%rax
  40754d:	74 09                	je     407558 <deregister_tm_clones+0x28>
  40754f:	ff e0                	jmpq   *%rax
  407551:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  407558:	c3                   	retq   
  407559:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

0000000000407560 <register_tm_clones>:
  407560:	48 8d 3d 69 fd 00 00 	lea    0xfd69(%rip),%rdi        # 4172d0 <__TMC_END__>
  407567:	48 8d 35 62 fd 00 00 	lea    0xfd62(%rip),%rsi        # 4172d0 <__TMC_END__>
  40756e:	48 29 fe             	sub    %rdi,%rsi
  407571:	48 89 f0             	mov    %rsi,%rax
  407574:	48 c1 ee 3f          	shr    $0x3f,%rsi
  407578:	48 c1 f8 03          	sar    $0x3,%rax
  40757c:	48 01 c6             	add    %rax,%rsi
  40757f:	48 d1 fe             	sar    %rsi
  407582:	74 14                	je     407598 <register_tm_clones+0x38>
  407584:	48 8b 05 55 fa 00 00 	mov    0xfa55(%rip),%rax        # 416fe0 <_ITM_registerTMCloneTable>
  40758b:	48 85 c0             	test   %rax,%rax
  40758e:	74 08                	je     407598 <register_tm_clones+0x38>
  407590:	ff e0                	jmpq   *%rax
  407592:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  407598:	c3                   	retq   
  407599:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

00000000004075a0 <__do_global_dtors_aux>:
  4075a0:	f3 0f 1e fa          	endbr64 
  4075a4:	80 3d 85 ff 00 00 00 	cmpb   $0x0,0xff85(%rip)        # 417530 <completed.0>
  4075ab:	75 13                	jne    4075c0 <__do_global_dtors_aux+0x20>
  4075ad:	55                   	push   %rbp
  4075ae:	48 89 e5             	mov    %rsp,%rbp
  4075b1:	e8 7a ff ff ff       	callq  407530 <deregister_tm_clones>
  4075b6:	c6 05 73 ff 00 00 01 	movb   $0x1,0xff73(%rip)        # 417530 <completed.0>
  4075bd:	5d                   	pop    %rbp
  4075be:	c3                   	retq   
  4075bf:	90                   	nop
  4075c0:	c3                   	retq   
  4075c1:	66 66 2e 0f 1f 84 00 	data16 nopw %cs:0x0(%rax,%rax,1)
  4075c8:	00 00 00 00 
  4075cc:	0f 1f 40 00          	nopl   0x0(%rax)

00000000004075d0 <frame_dummy>:
  4075d0:	f3 0f 1e fa          	endbr64 
  4075d4:	eb 8a                	jmp    407560 <register_tm_clones>
  4075d6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  4075dd:	00 00 00 

00000000004075e0 <main._omp_fn.0>:
  4075e0:	53                   	push   %rbx
  4075e1:	48 89 fb             	mov    %rdi,%rbx
  4075e4:	e8 77 ba ff ff       	callq  403060 <GOMP_single_start@plt>
  4075e9:	84 c0                	test   %al,%al
  4075eb:	74 0e                	je     4075fb <main._omp_fn.0+0x1b>
  4075ed:	e8 5e bf ff ff       	callq  403550 <omp_get_num_threads@plt>
  4075f2:	41 89 c0             	mov    %eax,%r8d
  4075f5:	48 8b 03             	mov    (%rbx),%rax
  4075f8:	44 89 00             	mov    %r8d,(%rax)
  4075fb:	5b                   	pop    %rbx
  4075fc:	e9 1f bf ff ff       	jmpq   403520 <GOMP_barrier@plt>
  407601:	66 66 2e 0f 1f 84 00 	data16 nopw %cs:0x0(%rax,%rax,1)
  407608:	00 00 00 00 
  40760c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000407610 <_ZZ4mainENKUlmE_clEm._omp_fn.1>:
  407610:	55                   	push   %rbp
  407611:	48 89 e5             	mov    %rsp,%rbp
  407614:	41 55                	push   %r13
  407616:	41 54                	push   %r12
  407618:	53                   	push   %rbx
  407619:	4c 8b 27             	mov    (%rdi),%r12
  40761c:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  407620:	49 8b 84 24 98 00 00 	mov    0x98(%r12),%rax
  407627:	00 
  407628:	4c 8b 28             	mov    (%rax),%r13
  40762b:	4d 85 ed             	test   %r13,%r13
  40762e:	0f 84 47 01 00 00    	je     40777b <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x16b>
  407634:	e8 17 bf ff ff       	callq  403550 <omp_get_num_threads@plt>
  407639:	89 c3                	mov    %eax,%ebx
  40763b:	e8 40 be ff ff       	callq  403480 <omp_get_thread_num@plt>
  407640:	48 63 c8             	movslq %eax,%rcx
  407643:	48 63 f3             	movslq %ebx,%rsi
  407646:	4c 89 e8             	mov    %r13,%rax
  407649:	31 d2                	xor    %edx,%edx
  40764b:	48 f7 f6             	div    %rsi
  40764e:	48 39 d1             	cmp    %rdx,%rcx
  407651:	0f 82 39 01 00 00    	jb     407790 <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x180>
  407657:	48 0f af c8          	imul   %rax,%rcx
  40765b:	48 01 ca             	add    %rcx,%rdx
  40765e:	48 8d 0c 10          	lea    (%rax,%rdx,1),%rcx
  407662:	48 39 ca             	cmp    %rcx,%rdx
  407665:	0f 83 10 01 00 00    	jae    40777b <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x16b>
  40766b:	4d 8b 44 24 48       	mov    0x48(%r12),%r8
  407670:	49 8b 7c 24 58       	mov    0x58(%r12),%rdi
  407675:	4d 8b 08             	mov    (%r8),%r9
  407678:	48 8b 3f             	mov    (%rdi),%rdi
  40767b:	4c 8d 04 d5 00 00 00 	lea    0x0(,%rdx,8),%r8
  407682:	00 
  407683:	49 8b 74 24 50       	mov    0x50(%r12),%rsi
  407688:	4f 8d 14 01          	lea    (%r9,%r8,1),%r10
  40768c:	4d 8d 58 08          	lea    0x8(%r8),%r11
  407690:	4e 8d 24 1f          	lea    (%rdi,%r11,1),%r12
  407694:	4c 89 d3             	mov    %r10,%rbx
  407697:	4c 29 e3             	sub    %r12,%rbx
  40769a:	48 8b 36             	mov    (%rsi),%rsi
  40769d:	48 83 fb 10          	cmp    $0x10,%rbx
  4076a1:	0f 97 c3             	seta   %bl
  4076a4:	4d 89 d4             	mov    %r10,%r12
  4076a7:	49 01 f3             	add    %rsi,%r11
  4076aa:	4d 29 dc             	sub    %r11,%r12
  4076ad:	49 83 fc 10          	cmp    $0x10,%r12
  4076b1:	41 0f 97 c3          	seta   %r11b
  4076b5:	44 84 db             	test   %r11b,%bl
  4076b8:	0f 84 e2 00 00 00    	je     4077a0 <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x190>
  4076be:	48 83 f8 01          	cmp    $0x1,%rax
  4076c2:	0f 84 d8 00 00 00    	je     4077a0 <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x190>
  4076c8:	48 8d 48 ff          	lea    -0x1(%rax),%rcx
  4076cc:	48 83 f9 02          	cmp    $0x2,%rcx
  4076d0:	0f 86 ff 00 00 00    	jbe    4077d5 <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x1c5>
  4076d6:	49 89 c3             	mov    %rax,%r11
  4076d9:	49 c1 eb 02          	shr    $0x2,%r11
  4076dd:	c4 e2 7d 19 0d 5a c1 	vbroadcastsd 0xc15a(%rip),%ymm1        # 413840 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  4076e4:	00 00 
  4076e6:	4a 8d 1c 06          	lea    (%rsi,%r8,1),%rbx
  4076ea:	49 c1 e3 05          	shl    $0x5,%r11
  4076ee:	49 01 f8             	add    %rdi,%r8
  4076f1:	31 c9                	xor    %ecx,%ecx
  4076f3:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  4076f8:	c4 c1 7d 10 04 08    	vmovupd (%r8,%rcx,1),%ymm0
  4076fe:	c4 e2 f5 a8 04 0b    	vfmadd213pd (%rbx,%rcx,1),%ymm1,%ymm0
  407704:	c4 c1 7d 11 04 0a    	vmovupd %ymm0,(%r10,%rcx,1)
  40770a:	48 83 c1 20          	add    $0x20,%rcx
  40770e:	49 39 cb             	cmp    %rcx,%r11
  407711:	75 e5                	jne    4076f8 <_ZZ4mainENKUlmE_clEm._omp_fn.1+0xe8>
  407713:	49 89 c0             	mov    %rax,%r8
  407716:	49 83 e0 fc          	and    $0xfffffffffffffffc,%r8
  40771a:	4c 01 c2             	add    %r8,%rdx
  40771d:	48 89 d1             	mov    %rdx,%rcx
  407720:	4c 39 c0             	cmp    %r8,%rax
  407723:	0f 84 a7 00 00 00    	je     4077d0 <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x1c0>
  407729:	4c 29 c0             	sub    %r8,%rax
  40772c:	48 83 f8 01          	cmp    $0x1,%rax
  407730:	0f 84 a7 00 00 00    	je     4077dd <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x1cd>
  407736:	c5 f8 77             	vzeroupper 
  407739:	c5 f9 10 04 d7       	vmovupd (%rdi,%rdx,8),%xmm0
  40773e:	c5 f9 10 1c d6       	vmovupd (%rsi,%rdx,8),%xmm3
  407743:	62 f2 e5 18 98 05 f3 	vfmadd132pd 0xc0f3(%rip){1to2},%xmm3,%xmm0        # 413840 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  40774a:	c0 00 00 
  40774d:	c4 c1 79 11 04 d1    	vmovupd %xmm0,(%r9,%rdx,8)
  407753:	48 89 c2             	mov    %rax,%rdx
  407756:	48 83 e2 fe          	and    $0xfffffffffffffffe,%rdx
  40775a:	48 01 d1             	add    %rdx,%rcx
  40775d:	48 39 d0             	cmp    %rdx,%rax
  407760:	74 19                	je     40777b <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x16b>
  407762:	c5 fb 10 04 cf       	vmovsd (%rdi,%rcx,8),%xmm0
  407767:	c5 fb 10 14 ce       	vmovsd (%rsi,%rcx,8),%xmm2
  40776c:	c4 e2 e9 99 05 cb c0 	vfmadd132sd 0xc0cb(%rip),%xmm2,%xmm0        # 413840 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  407773:	00 00 
  407775:	c4 c1 7b 11 04 c9    	vmovsd %xmm0,(%r9,%rcx,8)
  40777b:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40777f:	5b                   	pop    %rbx
  407780:	41 5c                	pop    %r12
  407782:	41 5d                	pop    %r13
  407784:	5d                   	pop    %rbp
  407785:	c3                   	retq   
  407786:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40778d:	00 00 00 
  407790:	48 ff c0             	inc    %rax
  407793:	31 d2                	xor    %edx,%edx
  407795:	e9 bd fe ff ff       	jmpq   407657 <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x47>
  40779a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4077a0:	c5 fb 10 0d 98 c0 00 	vmovsd 0xc098(%rip),%xmm1        # 413840 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  4077a7:	00 
  4077a8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  4077af:	00 
  4077b0:	c5 fb 10 04 d7       	vmovsd (%rdi,%rdx,8),%xmm0
  4077b5:	c4 e2 f1 a9 04 d6    	vfmadd213sd (%rsi,%rdx,8),%xmm1,%xmm0
  4077bb:	c4 c1 7b 11 04 d1    	vmovsd %xmm0,(%r9,%rdx,8)
  4077c1:	48 ff c2             	inc    %rdx
  4077c4:	48 39 d1             	cmp    %rdx,%rcx
  4077c7:	75 e7                	jne    4077b0 <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x1a0>
  4077c9:	eb b0                	jmp    40777b <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x16b>
  4077cb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  4077d0:	c5 f8 77             	vzeroupper 
  4077d3:	eb a6                	jmp    40777b <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x16b>
  4077d5:	48 89 d1             	mov    %rdx,%rcx
  4077d8:	e9 5c ff ff ff       	jmpq   407739 <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x129>
  4077dd:	c5 f8 77             	vzeroupper 
  4077e0:	eb 80                	jmp    407762 <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x152>
  4077e2:	66 66 2e 0f 1f 84 00 	data16 nopw %cs:0x0(%rax,%rax,1)
  4077e9:	00 00 00 00 
  4077ed:	0f 1f 00             	nopl   (%rax)

00000000004077f0 <_ZZ4mainENKUlmE_clEm._omp_fn.3>:
  4077f0:	55                   	push   %rbp
  4077f1:	48 89 e5             	mov    %rsp,%rbp
  4077f4:	41 55                	push   %r13
  4077f6:	41 54                	push   %r12
  4077f8:	53                   	push   %rbx
  4077f9:	4c 8b 2f             	mov    (%rdi),%r13
  4077fc:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  407800:	49 8b 85 98 00 00 00 	mov    0x98(%r13),%rax
  407807:	4c 8b 20             	mov    (%rax),%r12
  40780a:	4d 85 e4             	test   %r12,%r12
  40780d:	0f 84 eb 00 00 00    	je     4078fe <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x10e>
  407813:	e8 38 bd ff ff       	callq  403550 <omp_get_num_threads@plt>
  407818:	89 c3                	mov    %eax,%ebx
  40781a:	e8 61 bc ff ff       	callq  403480 <omp_get_thread_num@plt>
  40781f:	48 63 c8             	movslq %eax,%rcx
  407822:	48 63 f3             	movslq %ebx,%rsi
  407825:	4c 89 e0             	mov    %r12,%rax
  407828:	31 d2                	xor    %edx,%edx
  40782a:	48 f7 f6             	div    %rsi
  40782d:	48 39 d1             	cmp    %rdx,%rcx
  407830:	0f 82 f2 00 00 00    	jb     407928 <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x138>
  407836:	48 0f af c8          	imul   %rax,%rcx
  40783a:	48 01 ca             	add    %rcx,%rdx
  40783d:	48 8d 0c 10          	lea    (%rax,%rdx,1),%rcx
  407841:	48 39 ca             	cmp    %rcx,%rdx
  407844:	0f 83 b4 00 00 00    	jae    4078fe <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x10e>
  40784a:	49 8b 7d 48          	mov    0x48(%r13),%rdi
  40784e:	49 8b 75 50          	mov    0x50(%r13),%rsi
  407852:	48 8b 3f             	mov    (%rdi),%rdi
  407855:	4c 8d 04 d5 00 00 00 	lea    0x0(,%rdx,8),%r8
  40785c:	00 
  40785d:	48 8b 36             	mov    (%rsi),%rsi
  407860:	4e 8d 14 07          	lea    (%rdi,%r8,1),%r10
  407864:	4e 8d 5c 06 08       	lea    0x8(%rsi,%r8,1),%r11
  407869:	4d 89 d1             	mov    %r10,%r9
  40786c:	4d 29 d9             	sub    %r11,%r9
  40786f:	49 83 f9 10          	cmp    $0x10,%r9
  407873:	0f 86 97 00 00 00    	jbe    407910 <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x120>
  407879:	48 83 f8 01          	cmp    $0x1,%rax
  40787d:	0f 84 8d 00 00 00    	je     407910 <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x120>
  407883:	48 8d 48 ff          	lea    -0x1(%rax),%rcx
  407887:	48 83 f9 02          	cmp    $0x2,%rcx
  40788b:	0f 86 ac 00 00 00    	jbe    40793d <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x14d>
  407891:	49 89 c1             	mov    %rax,%r9
  407894:	49 c1 e9 02          	shr    $0x2,%r9
  407898:	49 01 f0             	add    %rsi,%r8
  40789b:	49 c1 e1 05          	shl    $0x5,%r9
  40789f:	31 c9                	xor    %ecx,%ecx
  4078a1:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  4078a8:	c4 c1 7d 10 0c 08    	vmovupd (%r8,%rcx,1),%ymm1
  4078ae:	c4 c1 7d 11 0c 0a    	vmovupd %ymm1,(%r10,%rcx,1)
  4078b4:	48 83 c1 20          	add    $0x20,%rcx
  4078b8:	49 39 c9             	cmp    %rcx,%r9
  4078bb:	75 eb                	jne    4078a8 <_ZZ4mainENKUlmE_clEm._omp_fn.3+0xb8>
  4078bd:	49 89 c0             	mov    %rax,%r8
  4078c0:	49 83 e0 fc          	and    $0xfffffffffffffffc,%r8
  4078c4:	4c 01 c2             	add    %r8,%rdx
  4078c7:	48 89 d1             	mov    %rdx,%rcx
  4078ca:	4c 39 c0             	cmp    %r8,%rax
  4078cd:	74 69                	je     407938 <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x148>
  4078cf:	4c 29 c0             	sub    %r8,%rax
  4078d2:	48 83 f8 01          	cmp    $0x1,%rax
  4078d6:	74 6a                	je     407942 <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x152>
  4078d8:	c5 f8 77             	vzeroupper 
  4078db:	c5 f9 10 14 d6       	vmovupd (%rsi,%rdx,8),%xmm2
  4078e0:	c5 f9 11 14 d7       	vmovupd %xmm2,(%rdi,%rdx,8)
  4078e5:	48 89 c2             	mov    %rax,%rdx
  4078e8:	48 83 e2 fe          	and    $0xfffffffffffffffe,%rdx
  4078ec:	48 01 d1             	add    %rdx,%rcx
  4078ef:	48 39 d0             	cmp    %rdx,%rax
  4078f2:	74 0a                	je     4078fe <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x10e>
  4078f4:	c5 fb 10 04 ce       	vmovsd (%rsi,%rcx,8),%xmm0
  4078f9:	c5 fb 11 04 cf       	vmovsd %xmm0,(%rdi,%rcx,8)
  4078fe:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  407902:	5b                   	pop    %rbx
  407903:	41 5c                	pop    %r12
  407905:	41 5d                	pop    %r13
  407907:	5d                   	pop    %rbp
  407908:	c3                   	retq   
  407909:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  407910:	c5 fb 10 04 d6       	vmovsd (%rsi,%rdx,8),%xmm0
  407915:	c5 fb 11 04 d7       	vmovsd %xmm0,(%rdi,%rdx,8)
  40791a:	48 ff c2             	inc    %rdx
  40791d:	48 39 d1             	cmp    %rdx,%rcx
  407920:	75 ee                	jne    407910 <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x120>
  407922:	eb da                	jmp    4078fe <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x10e>
  407924:	0f 1f 40 00          	nopl   0x0(%rax)
  407928:	48 ff c0             	inc    %rax
  40792b:	31 d2                	xor    %edx,%edx
  40792d:	e9 04 ff ff ff       	jmpq   407836 <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x46>
  407932:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  407938:	c5 f8 77             	vzeroupper 
  40793b:	eb c1                	jmp    4078fe <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x10e>
  40793d:	48 89 d1             	mov    %rdx,%rcx
  407940:	eb 99                	jmp    4078db <_ZZ4mainENKUlmE_clEm._omp_fn.3+0xeb>
  407942:	c5 f8 77             	vzeroupper 
  407945:	eb ad                	jmp    4078f4 <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x104>
  407947:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40794e:	00 00 

0000000000407950 <_ZZ4mainENKUlmE_clEm._omp_fn.6>:
  407950:	55                   	push   %rbp
  407951:	48 89 e5             	mov    %rsp,%rbp
  407954:	41 55                	push   %r13
  407956:	41 54                	push   %r12
  407958:	49 89 fc             	mov    %rdi,%r12
  40795b:	53                   	push   %rbx
  40795c:	48 83 e4 c0          	and    $0xffffffffffffffc0,%rsp
  407960:	48 81 ec 80 19 00 00 	sub    $0x1980,%rsp
  407967:	48 8b 1f             	mov    (%rdi),%rbx
  40796a:	48 8b 83 10 01 00 00 	mov    0x110(%rbx),%rax
  407971:	80 38 00             	cmpb   $0x0,(%rax)
  407974:	75 10                	jne    407986 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x36>
  407976:	48 8b 83 18 01 00 00 	mov    0x118(%rbx),%rax
  40797d:	80 38 00             	cmpb   $0x0,(%rax)
  407980:	0f 84 74 10 00 00    	je     4089fa <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x10aa>
  407986:	64 80 3c 25 f0 ff ff 	cmpb   $0x0,%fs:0xfffffffffffffff0
  40798d:	ff 00 
  40798f:	0f 84 b0 13 00 00    	je     408d45 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x13f5>
  407995:	64 0f b6 04 25 f8 ff 	movzbl %fs:0xfffffffffffffff8,%eax
  40799c:	ff ff 
  40799e:	84 c0                	test   %al,%al
  4079a0:	75 39                	jne    4079db <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x8b>
  4079a2:	48 8b 1d f7 bf 00 00 	mov    0xbff7(%rip),%rbx        # 4139a0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x240>
  4079a9:	41 bd 01 00 00 00    	mov    $0x1,%r13d
  4079af:	e8 fc b7 ff ff       	callq  4031b0 <GOMP_atomic_start@plt>
  4079b4:	c4 e1 f9 6e f3       	vmovq  %rbx,%xmm6
  4079b9:	c4 c1 4b 58 44 24 38 	vaddsd 0x38(%r12),%xmm6,%xmm0
  4079c0:	45 09 6c 24 40       	or     %r13d,0x40(%r12)
  4079c5:	c4 c1 7b 11 44 24 38 	vmovsd %xmm0,0x38(%r12)
  4079cc:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  4079d0:	5b                   	pop    %rbx
  4079d1:	41 5c                	pop    %r12
  4079d3:	41 5d                	pop    %r13
  4079d5:	5d                   	pop    %rbp
  4079d6:	e9 75 b8 ff ff       	jmpq   403250 <GOMP_atomic_end@plt>
  4079db:	48 8b 05 9e be 00 00 	mov    0xbe9e(%rip),%rax        # 413880 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x120>
  4079e2:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  4079e6:	c5 f9 7f 84 24 50 01 	vmovdqa %xmm0,0x150(%rsp)
  4079ed:	00 00 
  4079ef:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  4079f6:	00 
  4079f7:	b8 10 10 00 00       	mov    $0x1010,%eax
  4079fc:	c5 f9 7f 84 24 70 01 	vmovdqa %xmm0,0x170(%rsp)
  407a03:	00 00 
  407a05:	c5 f9 7f 84 24 40 01 	vmovdqa %xmm0,0x140(%rsp)
  407a0c:	00 00 
  407a0e:	c7 84 24 58 01 00 00 	movl   $0x400040,0x158(%rsp)
  407a15:	40 00 40 00 
  407a19:	c6 84 24 40 01 00 00 	movb   $0x1,0x140(%rsp)
  407a20:	01 
  407a21:	c7 84 24 70 01 00 00 	movl   $0x10101010,0x170(%rsp)
  407a28:	10 10 10 10 
  407a2c:	66 89 84 24 74 01 00 	mov    %ax,0x174(%rsp)
  407a33:	00 
  407a34:	c5 f9 7f 84 24 60 01 	vmovdqa %xmm0,0x160(%rsp)
  407a3b:	00 00 
  407a3d:	c4 e2 78 49 84 24 40 	ldtilecfg 0x140(%rsp)
  407a44:	01 00 00 
  407a47:	48 8b 83 10 01 00 00 	mov    0x110(%rbx),%rax
  407a4e:	80 38 00             	cmpb   $0x0,(%rax)
  407a51:	0f 84 20 13 00 00    	je     408d77 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x1427>
  407a57:	c4 e2 7d 79 05 92 bf 	vpbroadcastw 0xbf92(%rip),%ymm0        # 4139f2 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x292>
  407a5e:	00 00 
  407a60:	48 8d 94 24 80 01 00 	lea    0x180(%rsp),%rdx
  407a67:	00 
  407a68:	c5 fd 7f 84 24 80 01 	vmovdqa %ymm0,0x180(%rsp)
  407a6f:	00 00 
  407a71:	c5 fd 7f 84 24 a0 01 	vmovdqa %ymm0,0x1a0(%rsp)
  407a78:	00 00 
  407a7a:	c5 fd 7f 84 24 c0 01 	vmovdqa %ymm0,0x1c0(%rsp)
  407a81:	00 00 
  407a83:	c5 fd 7f 84 24 e0 01 	vmovdqa %ymm0,0x1e0(%rsp)
  407a8a:	00 00 
  407a8c:	c5 fd 7f 84 24 00 02 	vmovdqa %ymm0,0x200(%rsp)
  407a93:	00 00 
  407a95:	c5 fd 7f 84 24 20 02 	vmovdqa %ymm0,0x220(%rsp)
  407a9c:	00 00 
  407a9e:	c5 fd 7f 84 24 40 02 	vmovdqa %ymm0,0x240(%rsp)
  407aa5:	00 00 
  407aa7:	c5 fd 7f 84 24 60 02 	vmovdqa %ymm0,0x260(%rsp)
  407aae:	00 00 
  407ab0:	c5 fd 7f 84 24 80 02 	vmovdqa %ymm0,0x280(%rsp)
  407ab7:	00 00 
  407ab9:	c5 fd 7f 84 24 a0 02 	vmovdqa %ymm0,0x2a0(%rsp)
  407ac0:	00 00 
  407ac2:	c5 fd 7f 84 24 c0 02 	vmovdqa %ymm0,0x2c0(%rsp)
  407ac9:	00 00 
  407acb:	c5 fd 7f 84 24 e0 02 	vmovdqa %ymm0,0x2e0(%rsp)
  407ad2:	00 00 
  407ad4:	c5 fd 7f 84 24 00 03 	vmovdqa %ymm0,0x300(%rsp)
  407adb:	00 00 
  407add:	c5 fd 7f 84 24 20 03 	vmovdqa %ymm0,0x320(%rsp)
  407ae4:	00 00 
  407ae6:	c5 fd 7f 84 24 40 03 	vmovdqa %ymm0,0x340(%rsp)
  407aed:	00 00 
  407aef:	c5 fd 7f 84 24 60 03 	vmovdqa %ymm0,0x360(%rsp)
  407af6:	00 00 
  407af8:	c5 fd 7f 84 24 80 03 	vmovdqa %ymm0,0x380(%rsp)
  407aff:	00 00 
  407b01:	c5 fd 7f 84 24 a0 03 	vmovdqa %ymm0,0x3a0(%rsp)
  407b08:	00 00 
  407b0a:	c5 fd 7f 84 24 c0 03 	vmovdqa %ymm0,0x3c0(%rsp)
  407b11:	00 00 
  407b13:	c5 fd 7f 84 24 e0 03 	vmovdqa %ymm0,0x3e0(%rsp)
  407b1a:	00 00 
  407b1c:	c5 fd 7f 84 24 00 04 	vmovdqa %ymm0,0x400(%rsp)
  407b23:	00 00 
  407b25:	c5 fd 7f 84 24 20 04 	vmovdqa %ymm0,0x420(%rsp)
  407b2c:	00 00 
  407b2e:	c5 fd 7f 84 24 40 04 	vmovdqa %ymm0,0x440(%rsp)
  407b35:	00 00 
  407b37:	c5 fd 7f 84 24 60 04 	vmovdqa %ymm0,0x460(%rsp)
  407b3e:	00 00 
  407b40:	c5 fd 7f 84 24 80 04 	vmovdqa %ymm0,0x480(%rsp)
  407b47:	00 00 
  407b49:	c5 fd 7f 84 24 a0 04 	vmovdqa %ymm0,0x4a0(%rsp)
  407b50:	00 00 
  407b52:	c5 fd 7f 84 24 c0 04 	vmovdqa %ymm0,0x4c0(%rsp)
  407b59:	00 00 
  407b5b:	c5 fd 7f 84 24 e0 04 	vmovdqa %ymm0,0x4e0(%rsp)
  407b62:	00 00 
  407b64:	c5 fd 7f 84 24 00 05 	vmovdqa %ymm0,0x500(%rsp)
  407b6b:	00 00 
  407b6d:	c5 fd 7f 84 24 20 05 	vmovdqa %ymm0,0x520(%rsp)
  407b74:	00 00 
  407b76:	c5 fd 7f 84 24 40 05 	vmovdqa %ymm0,0x540(%rsp)
  407b7d:	00 00 
  407b7f:	b8 40 00 00 00       	mov    $0x40,%eax
  407b84:	c5 fd 7f 84 24 60 05 	vmovdqa %ymm0,0x560(%rsp)
  407b8b:	00 00 
  407b8d:	c5 fd 7f 84 24 80 05 	vmovdqa %ymm0,0x580(%rsp)
  407b94:	00 00 
  407b96:	c5 fd 7f 84 24 a0 05 	vmovdqa %ymm0,0x5a0(%rsp)
  407b9d:	00 00 
  407b9f:	c5 fd 7f 84 24 c0 05 	vmovdqa %ymm0,0x5c0(%rsp)
  407ba6:	00 00 
  407ba8:	c5 fd 7f 84 24 e0 05 	vmovdqa %ymm0,0x5e0(%rsp)
  407baf:	00 00 
  407bb1:	c5 fd 7f 84 24 00 06 	vmovdqa %ymm0,0x600(%rsp)
  407bb8:	00 00 
  407bba:	c5 fd 7f 84 24 20 06 	vmovdqa %ymm0,0x620(%rsp)
  407bc1:	00 00 
  407bc3:	c5 fd 7f 84 24 40 06 	vmovdqa %ymm0,0x640(%rsp)
  407bca:	00 00 
  407bcc:	c5 fd 7f 84 24 60 06 	vmovdqa %ymm0,0x660(%rsp)
  407bd3:	00 00 
  407bd5:	c5 fd 7f 84 24 80 06 	vmovdqa %ymm0,0x680(%rsp)
  407bdc:	00 00 
  407bde:	c5 fd 7f 84 24 a0 06 	vmovdqa %ymm0,0x6a0(%rsp)
  407be5:	00 00 
  407be7:	c5 fd 7f 84 24 c0 06 	vmovdqa %ymm0,0x6c0(%rsp)
  407bee:	00 00 
  407bf0:	c5 fd 7f 84 24 e0 06 	vmovdqa %ymm0,0x6e0(%rsp)
  407bf7:	00 00 
  407bf9:	c5 fd 7f 84 24 00 07 	vmovdqa %ymm0,0x700(%rsp)
  407c00:	00 00 
  407c02:	c5 fd 7f 84 24 20 07 	vmovdqa %ymm0,0x720(%rsp)
  407c09:	00 00 
  407c0b:	c5 fd 7f 84 24 40 07 	vmovdqa %ymm0,0x740(%rsp)
  407c12:	00 00 
  407c14:	c5 fd 7f 84 24 60 07 	vmovdqa %ymm0,0x760(%rsp)
  407c1b:	00 00 
  407c1d:	c5 fd 7f 84 24 80 07 	vmovdqa %ymm0,0x780(%rsp)
  407c24:	00 00 
  407c26:	c5 fd 7f 84 24 a0 07 	vmovdqa %ymm0,0x7a0(%rsp)
  407c2d:	00 00 
  407c2f:	c5 fd 7f 84 24 c0 07 	vmovdqa %ymm0,0x7c0(%rsp)
  407c36:	00 00 
  407c38:	c5 fd 7f 84 24 e0 07 	vmovdqa %ymm0,0x7e0(%rsp)
  407c3f:	00 00 
  407c41:	c5 fd 7f 84 24 00 08 	vmovdqa %ymm0,0x800(%rsp)
  407c48:	00 00 
  407c4a:	c5 fd 7f 84 24 20 08 	vmovdqa %ymm0,0x820(%rsp)
  407c51:	00 00 
  407c53:	c5 fd 7f 84 24 40 08 	vmovdqa %ymm0,0x840(%rsp)
  407c5a:	00 00 
  407c5c:	c5 fd 7f 84 24 60 08 	vmovdqa %ymm0,0x860(%rsp)
  407c63:	00 00 
  407c65:	c5 fd 7f 84 24 80 08 	vmovdqa %ymm0,0x880(%rsp)
  407c6c:	00 00 
  407c6e:	c5 fd 7f 84 24 a0 08 	vmovdqa %ymm0,0x8a0(%rsp)
  407c75:	00 00 
  407c77:	c5 fd 7f 84 24 c0 08 	vmovdqa %ymm0,0x8c0(%rsp)
  407c7e:	00 00 
  407c80:	c5 fd 7f 84 24 e0 08 	vmovdqa %ymm0,0x8e0(%rsp)
  407c87:	00 00 
  407c89:	c5 fd 7f 84 24 00 09 	vmovdqa %ymm0,0x900(%rsp)
  407c90:	00 00 
  407c92:	c5 fd 7f 84 24 20 09 	vmovdqa %ymm0,0x920(%rsp)
  407c99:	00 00 
  407c9b:	c5 fd 7f 84 24 40 09 	vmovdqa %ymm0,0x940(%rsp)
  407ca2:	00 00 
  407ca4:	c5 fd 7f 84 24 60 09 	vmovdqa %ymm0,0x960(%rsp)
  407cab:	00 00 
  407cad:	c4 e2 7b 4b 24 02    	tileloadd (%rdx,%rax,1),%tmm4
  407cb3:	48 8d 94 24 80 05 00 	lea    0x580(%rsp),%rdx
  407cba:	00 
  407cbb:	c4 e2 7b 4b 2c 02    	tileloadd (%rdx,%rax,1),%tmm5
  407cc1:	ba 00 04 00 00       	mov    $0x400,%edx
  407cc6:	c4 e2 7b 49 c0       	tilezero %tmm0
  407ccb:	c4 e2 7b 49 c8       	tilezero %tmm1
  407cd0:	c4 e2 7b 49 d0       	tilezero %tmm2
  407cd5:	c4 e2 7b 49 d8       	tilezero %tmm3
  407cda:	b8 00 01 00 00       	mov    $0x100,%eax
  407cdf:	90                   	nop
  407ce0:	c4 e2 52 5c c4       	tdpbf16ps %tmm5,%tmm4,%tmm0
  407ce5:	c4 e2 52 5c cc       	tdpbf16ps %tmm5,%tmm4,%tmm1
  407cea:	c4 e2 52 5c d4       	tdpbf16ps %tmm5,%tmm4,%tmm2
  407cef:	c4 e2 52 5c dc       	tdpbf16ps %tmm5,%tmm4,%tmm3
  407cf4:	ff c8                	dec    %eax
  407cf6:	75 e8                	jne    407ce0 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x390>
  407cf8:	ff ca                	dec    %edx
  407cfa:	75 ca                	jne    407cc6 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x376>
  407cfc:	48 8d 8c 24 80 09 00 	lea    0x980(%rsp),%rcx
  407d03:	00 
  407d04:	b8 40 00 00 00       	mov    $0x40,%eax
  407d09:	c4 e2 7a 4b 04 01    	tilestored %tmm0,(%rcx,%rax,1)
  407d0f:	48 8d 94 24 80 0d 00 	lea    0xd80(%rsp),%rdx
  407d16:	00 
  407d17:	c4 e2 7a 4b 0c 02    	tilestored %tmm1,(%rdx,%rax,1)
  407d1d:	48 8d 94 24 80 11 00 	lea    0x1180(%rsp),%rdx
  407d24:	00 
  407d25:	c4 e2 7a 4b 14 02    	tilestored %tmm2,(%rdx,%rax,1)
  407d2b:	48 8d 94 24 80 15 00 	lea    0x1580(%rsp),%rdx
  407d32:	00 
  407d33:	c4 e2 7a 4b 1c 02    	tilestored %tmm3,(%rdx,%rax,1)
  407d39:	62 61 7d 28 6f 0d 1d 	vmovdqa32 0xbc1d(%rip),%ymm25        # 413960 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x200>
  407d40:	bc 00 00 
  407d43:	c4 e2 7d 58 3d 34 bc 	vpbroadcastd 0xbc34(%rip),%ymm7        # 413980 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x220>
  407d4a:	00 00 
  407d4c:	48 8b 1d 4d bc 00 00 	mov    0xbc4d(%rip),%rbx        # 4139a0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x240>
  407d53:	62 61 7d 28 6f 05 23 	vmovdqa32 0xbc23(%rip),%ymm24        # 413980 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x220>
  407d5a:	bc 00 00 
  407d5d:	62 e2 7d 28 18 3d 5d 	vbroadcastss 0xbc5d(%rip),%ymm23        # 4139c4 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x264>
  407d64:	bc 00 00 
  407d67:	45 31 ed             	xor    %r13d,%r13d
  407d6a:	c5 fd 7f bc 24 20 01 	vmovdqa %ymm7,0x120(%rsp)
  407d71:	00 00 
  407d73:	62 01 7d 28 6f d1    	vmovdqa32 %ymm25,%ymm26
  407d79:	48 81 c1 00 04 00 00 	add    $0x400,%rcx
  407d80:	48 8d 91 00 fc ff ff 	lea    -0x400(%rcx),%rdx
  407d87:	62 01 25 00 ef db    	vpxord %xmm27,%xmm27,%xmm27
  407d8d:	c5 fc 28 72 20       	vmovaps 0x20(%rdx),%ymm6
  407d92:	c5 fc 28 1a          	vmovaps (%rdx),%ymm3
  407d96:	62 b3 7d 28 19 f4 01 	vextractf32x4 $0x1,%ymm6,%xmm20
  407d9d:	c5 fc 28 72 40       	vmovaps 0x40(%rdx),%ymm6
  407da2:	62 b3 7d 28 19 dd 01 	vextractf32x4 $0x1,%ymm3,%xmm21
  407da9:	c4 e3 7d 19 f1 01    	vextractf128 $0x1,%ymm6,%xmm1
  407daf:	c5 fc 28 72 60       	vmovaps 0x60(%rdx),%ymm6
  407db4:	c5 fc 28 9a 20 01 00 	vmovaps 0x120(%rdx),%ymm3
  407dbb:	00 
  407dbc:	c4 e3 7d 19 f0 01    	vextractf128 $0x1,%ymm6,%xmm0
  407dc2:	c5 fc 28 b2 80 00 00 	vmovaps 0x80(%rdx),%ymm6
  407dc9:	00 
  407dca:	c5 fc 5a c0          	vcvtps2pd %xmm0,%ymm0
  407dce:	c4 c3 7d 19 f5 01    	vextractf128 $0x1,%ymm6,%xmm13
  407dd4:	c5 fc 28 b2 a0 00 00 	vmovaps 0xa0(%rdx),%ymm6
  407ddb:	00 
  407ddc:	c5 fd 29 84 24 00 01 	vmovapd %ymm0,0x100(%rsp)
  407de3:	00 00 
  407de5:	c4 c3 7d 19 f4 01    	vextractf128 $0x1,%ymm6,%xmm12
  407deb:	c5 fc 28 b2 c0 00 00 	vmovaps 0xc0(%rdx),%ymm6
  407df2:	00 
  407df3:	c5 fc 28 82 a0 01 00 	vmovaps 0x1a0(%rdx),%ymm0
  407dfa:	00 
  407dfb:	c4 c3 7d 19 f1 01    	vextractf128 $0x1,%ymm6,%xmm9
  407e01:	c4 e3 7d 19 dd 01    	vextractf128 $0x1,%ymm3,%xmm5
  407e07:	c5 fc 28 b2 e0 00 00 	vmovaps 0xe0(%rdx),%ymm6
  407e0e:	00 
  407e0f:	c5 fc 28 9a 40 01 00 	vmovaps 0x140(%rdx),%ymm3
  407e16:	00 
  407e17:	62 93 7d 28 19 c7 01 	vextractf32x4 $0x1,%ymm0,%xmm31
  407e1e:	62 61 7c 28 5a 72 02 	vcvtps2pd 0x20(%rdx),%ymm30
  407e25:	62 61 7c 28 5a 6a 04 	vcvtps2pd 0x40(%rdx),%ymm29
  407e2c:	c5 7c 5a b2 40 01 00 	vcvtps2pd 0x140(%rdx),%ymm14
  407e33:	00 
  407e34:	62 e1 7c 28 5a 32    	vcvtps2pd (%rdx),%ymm22
  407e3a:	62 e1 7c 28 5a 5a 06 	vcvtps2pd 0x60(%rdx),%ymm19
  407e41:	62 e1 7c 28 5a 52 08 	vcvtps2pd 0x80(%rdx),%ymm18
  407e48:	62 e1 7c 28 5a 4a 0a 	vcvtps2pd 0xa0(%rdx),%ymm17
  407e4f:	62 e1 7c 28 5a 42 0c 	vcvtps2pd 0xc0(%rdx),%ymm16
  407e56:	c5 7c 5a ba e0 00 00 	vcvtps2pd 0xe0(%rdx),%ymm15
  407e5d:	00 
  407e5e:	62 61 7c 28 5a 62 10 	vcvtps2pd 0x100(%rdx),%ymm28
  407e65:	62 61 7c 28 5a 4a 12 	vcvtps2pd 0x120(%rdx),%ymm25
  407e6c:	c5 7c 5a 9a 60 01 00 	vcvtps2pd 0x160(%rdx),%ymm11
  407e73:	00 
  407e74:	c5 7c 5a 92 80 01 00 	vcvtps2pd 0x180(%rdx),%ymm10
  407e7b:	00 
  407e7c:	c5 7c 5a 82 a0 01 00 	vcvtps2pd 0x1a0(%rdx),%ymm8
  407e83:	00 
  407e84:	c5 fc 28 92 80 01 00 	vmovaps 0x180(%rdx),%ymm2
  407e8b:	00 
  407e8c:	62 91 7c 28 5a c7    	vcvtps2pd %xmm31,%ymm0
  407e92:	c4 e3 7d 19 f7 01    	vextractf128 $0x1,%ymm6,%xmm7
  407e98:	62 61 7c 28 5a 7a 1c 	vcvtps2pd 0x1c0(%rdx),%ymm31
  407e9f:	c5 fc 28 b2 00 01 00 	vmovaps 0x100(%rdx),%ymm6
  407ea6:	00 
  407ea7:	c4 e3 7d 19 dc 01    	vextractf128 $0x1,%ymm3,%xmm4
  407ead:	c5 fd 29 44 24 40    	vmovapd %ymm0,0x40(%rsp)
  407eb3:	c5 fc 28 9a 60 01 00 	vmovaps 0x160(%rdx),%ymm3
  407eba:	00 
  407ebb:	c5 fc 5a c9          	vcvtps2pd %xmm1,%ymm1
  407ebf:	c5 fd 29 8c 24 e0 00 	vmovapd %ymm1,0xe0(%rsp)
  407ec6:	00 00 
  407ec8:	62 61 fd 28 29 7c 24 	vmovapd %ymm31,0x60(%rsp)
  407ecf:	03 
  407ed0:	c5 fc 28 82 c0 01 00 	vmovaps 0x1c0(%rdx),%ymm0
  407ed7:	00 
  407ed8:	62 e1 fd 08 13 74 24 	vmovlpd %xmm22,0x38(%rsp)
  407edf:	07 
  407ee0:	62 93 7d 28 19 c7 01 	vextractf32x4 $0x1,%ymm0,%xmm31
  407ee7:	62 91 7c 28 5a c7    	vcvtps2pd %xmm31,%ymm0
  407eed:	c5 fd 29 84 24 80 00 	vmovapd %ymm0,0x80(%rsp)
  407ef4:	00 00 
  407ef6:	c5 fc 28 82 e0 01 00 	vmovaps 0x1e0(%rdx),%ymm0
  407efd:	00 
  407efe:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
  407f03:	62 61 7c 28 5a 7a 1e 	vcvtps2pd 0x1e0(%rdx),%ymm31
  407f0a:	62 61 fd 28 29 7c 24 	vmovapd %ymm31,0xa0(%rsp)
  407f11:	05 
  407f12:	62 93 7d 28 19 c7 01 	vextractf32x4 $0x1,%ymm0,%xmm31
  407f19:	c4 e1 f9 6e c8       	vmovq  %rax,%xmm1
  407f1e:	62 91 7c 28 5a c7    	vcvtps2pd %xmm31,%ymm0
  407f24:	c5 fd 29 84 24 c0 00 	vmovapd %ymm0,0xc0(%rsp)
  407f2b:	00 00 
  407f2d:	c4 e1 f9 6e c3       	vmovq  %rbx,%xmm0
  407f32:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  407f36:	62 b1 cd 00 15 ce    	vunpckhpd %xmm22,%xmm22,%xmm1
  407f3c:	62 a3 fd 28 19 f6 01 	vextractf64x2 $0x1,%ymm22,%xmm22
  407f43:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  407f47:	62 e1 fd 08 13 74 24 	vmovlpd %xmm22,0x38(%rsp)
  407f4e:	07 
  407f4f:	48 8b 74 24 38       	mov    0x38(%rsp),%rsi
  407f54:	c4 e1 f9 7e c8       	vmovq  %xmm1,%rax
  407f59:	62 61 fd 08 6e f8    	vmovq  %rax,%xmm31
  407f5f:	c4 e1 f9 6e ce       	vmovq  %rsi,%xmm1
  407f64:	62 91 f7 08 58 cf    	vaddsd %xmm31,%xmm1,%xmm1
  407f6a:	62 21 cd 00 15 fe    	vunpckhpd %xmm22,%xmm22,%xmm31
  407f70:	62 a1 7c 28 5a ed    	vcvtps2pd %xmm21,%ymm21
  407f76:	62 f1 87 00 58 c9    	vaddsd %xmm1,%xmm31,%xmm1
  407f7c:	62 e1 fd 08 13 6c 24 	vmovlpd %xmm21,0x38(%rsp)
  407f83:	07 
  407f84:	48 8b 74 24 38       	mov    0x38(%rsp),%rsi
  407f89:	c4 e1 f9 7e c8       	vmovq  %xmm1,%rax
  407f8e:	62 e1 fd 08 6e f0    	vmovq  %rax,%xmm22
  407f94:	c4 e1 f9 6e ce       	vmovq  %rsi,%xmm1
  407f99:	62 b1 f7 08 58 ce    	vaddsd %xmm22,%xmm1,%xmm1
  407f9f:	62 21 d5 00 15 fd    	vunpckhpd %xmm21,%xmm21,%xmm31
  407fa5:	62 a3 fd 28 19 ed 01 	vextractf64x2 $0x1,%ymm21,%xmm21
  407fac:	62 e1 fd 08 13 6c 24 	vmovlpd %xmm21,0x38(%rsp)
  407fb3:	07 
  407fb4:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
  407fb9:	62 61 87 00 58 f9    	vaddsd %xmm1,%xmm31,%xmm31
  407fbf:	c4 e1 f9 6e c8       	vmovq  %rax,%xmm1
  407fc4:	62 61 fd 08 13 74 24 	vmovlpd %xmm30,0x38(%rsp)
  407fcb:	07 
  407fcc:	62 01 f7 08 58 ff    	vaddsd %xmm31,%xmm1,%xmm31
  407fd2:	62 a1 d5 00 15 f5    	vunpckhpd %xmm21,%xmm21,%xmm22
  407fd8:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
  407fdd:	62 81 cf 00 58 f7    	vaddsd %xmm31,%xmm22,%xmm22
  407fe3:	c4 e1 f9 6e c8       	vmovq  %rax,%xmm1
  407fe8:	62 01 8d 00 15 fe    	vunpckhpd %xmm30,%xmm30,%xmm31
  407fee:	62 a1 f7 08 58 f6    	vaddsd %xmm22,%xmm1,%xmm22
  407ff4:	62 a1 7c 28 5a e4    	vcvtps2pd %xmm20,%ymm20
  407ffa:	c5 fd 28 8c 24 e0 00 	vmovapd 0xe0(%rsp),%ymm1
  408001:	00 00 
  408003:	62 21 87 00 58 fe    	vaddsd %xmm22,%xmm31,%xmm31
  408009:	62 23 fd 28 19 f6 01 	vextractf64x2 $0x1,%ymm30,%xmm22
  408010:	62 e1 fd 08 13 74 24 	vmovlpd %xmm22,0x38(%rsp)
  408017:	07 
  408018:	62 61 ff 08 10 74 24 	vmovsd 0x38(%rsp),%xmm30
  40801f:	07 
  408020:	62 a1 cd 00 15 f6    	vunpckhpd %xmm22,%xmm22,%xmm22
  408026:	62 01 8f 00 58 f7    	vaddsd %xmm31,%xmm30,%xmm30
  40802c:	62 e1 fd 08 13 64 24 	vmovlpd %xmm20,0x38(%rsp)
  408033:	07 
  408034:	62 61 ff 08 10 7c 24 	vmovsd 0x38(%rsp),%xmm31
  40803b:	07 
  40803c:	62 81 cf 00 58 f6    	vaddsd %xmm30,%xmm22,%xmm22
  408042:	62 21 dd 00 15 f4    	vunpckhpd %xmm20,%xmm20,%xmm30
  408048:	62 a3 fd 28 19 e4 01 	vextractf64x2 $0x1,%ymm20,%xmm20
  40804f:	62 a1 87 00 58 f6    	vaddsd %xmm22,%xmm31,%xmm22
  408055:	62 e1 fd 08 13 64 24 	vmovlpd %xmm20,0x38(%rsp)
  40805c:	07 
  40805d:	62 a1 dd 00 15 ec    	vunpckhpd %xmm20,%xmm20,%xmm21
  408063:	62 21 8f 00 58 f6    	vaddsd %xmm22,%xmm30,%xmm30
  408069:	62 e1 ff 08 10 74 24 	vmovsd 0x38(%rsp),%xmm22
  408070:	07 
  408071:	62 61 fd 08 13 6c 24 	vmovlpd %xmm29,0x38(%rsp)
  408078:	07 
  408079:	62 81 cf 00 58 f6    	vaddsd %xmm30,%xmm22,%xmm22
  40807f:	62 61 ff 08 10 74 24 	vmovsd 0x38(%rsp),%xmm30
  408086:	07 
  408087:	c5 f9 13 8c 24 e0 00 	vmovlpd %xmm1,0xe0(%rsp)
  40808e:	00 00 
  408090:	62 a1 d7 00 58 ee    	vaddsd %xmm22,%xmm21,%xmm21
  408096:	62 81 95 00 15 f5    	vunpckhpd %xmm29,%xmm29,%xmm22
  40809c:	c4 41 7c 5a ed       	vcvtps2pd %xmm13,%ymm13
  4080a1:	62 a1 8f 00 58 ed    	vaddsd %xmm21,%xmm30,%xmm21
  4080a7:	c4 41 7c 5a e4       	vcvtps2pd %xmm12,%ymm12
  4080ac:	c4 41 7c 5a c9       	vcvtps2pd %xmm9,%ymm9
  4080b1:	62 a1 cf 00 58 f5    	vaddsd %xmm21,%xmm22,%xmm22
  4080b7:	62 23 fd 28 19 ed 01 	vextractf64x2 $0x1,%ymm29,%xmm21
  4080be:	62 e1 fd 08 13 6c 24 	vmovlpd %xmm21,0x38(%rsp)
  4080c5:	07 
  4080c6:	62 61 ff 08 10 6c 24 	vmovsd 0x38(%rsp),%xmm29
  4080cd:	07 
  4080ce:	62 a1 d5 00 15 ed    	vunpckhpd %xmm21,%xmm21,%xmm21
  4080d4:	62 a1 97 00 58 f6    	vaddsd %xmm22,%xmm29,%xmm22
  4080da:	62 61 ff 08 10 6c 24 	vmovsd 0xe0(%rsp),%xmm29
  4080e1:	1c 
  4080e2:	62 e1 fd 08 13 5c 24 	vmovlpd %xmm19,0xe0(%rsp)
  4080e9:	1c 
  4080ea:	62 a1 d7 00 58 ee    	vaddsd %xmm22,%xmm21,%xmm21
  4080f0:	62 e1 f5 08 15 f1    	vunpckhpd %xmm1,%xmm1,%xmm22
  4080f6:	62 f3 fd 28 19 c9 01 	vextractf64x2 $0x1,%ymm1,%xmm1
  4080fd:	62 a1 97 00 58 ed    	vaddsd %xmm21,%xmm29,%xmm21
  408103:	62 e1 f5 08 15 e1    	vunpckhpd %xmm1,%xmm1,%xmm20
  408109:	c5 fc 5a ff          	vcvtps2pd %xmm7,%ymm7
  40810d:	62 a1 cf 00 58 f5    	vaddsd %xmm21,%xmm22,%xmm22
  408113:	c4 e3 7d 19 f6 01    	vextractf128 $0x1,%ymm6,%xmm6
  408119:	c5 fc 5a f6          	vcvtps2pd %xmm6,%ymm6
  40811d:	62 a1 f7 08 58 ee    	vaddsd %xmm22,%xmm1,%xmm21
  408123:	62 e1 ff 08 10 74 24 	vmovsd 0xe0(%rsp),%xmm22
  40812a:	1c 
  40812b:	c5 fc 5a ed          	vcvtps2pd %xmm5,%ymm5
  40812f:	62 a1 df 00 58 e5    	vaddsd %xmm21,%xmm20,%xmm20
  408135:	62 a1 e5 00 15 eb    	vunpckhpd %xmm19,%xmm19,%xmm21
  40813b:	62 a3 fd 28 19 db 01 	vextractf64x2 $0x1,%ymm19,%xmm19
  408142:	62 a1 cf 00 58 e4    	vaddsd %xmm20,%xmm22,%xmm20
  408148:	62 e1 fd 08 13 5c 24 	vmovlpd %xmm19,0xe0(%rsp)
  40814f:	1c 
  408150:	62 e1 ff 08 10 74 24 	vmovsd 0xe0(%rsp),%xmm22
  408157:	1c 
  408158:	62 a1 d7 00 58 ec    	vaddsd %xmm20,%xmm21,%xmm21
  40815e:	c5 fd 28 84 24 00 01 	vmovapd 0x100(%rsp),%ymm0
  408165:	00 00 
  408167:	62 a1 e5 00 15 e3    	vunpckhpd %xmm19,%xmm19,%xmm20
  40816d:	62 a1 cf 00 58 ed    	vaddsd %xmm21,%xmm22,%xmm21
  408173:	c5 f9 13 84 24 00 01 	vmovlpd %xmm0,0x100(%rsp)
  40817a:	00 00 
  40817c:	62 e1 ff 08 10 74 24 	vmovsd 0x100(%rsp),%xmm22
  408183:	20 
  408184:	62 a1 df 00 58 e5    	vaddsd %xmm21,%xmm20,%xmm20
  40818a:	62 e1 fd 08 15 e8    	vunpckhpd %xmm0,%xmm0,%xmm21
  408190:	62 f3 fd 28 19 c0 01 	vextractf64x2 $0x1,%ymm0,%xmm0
  408197:	62 a1 cf 00 58 e4    	vaddsd %xmm20,%xmm22,%xmm20
  40819d:	62 e1 fd 08 15 d8    	vunpckhpd %xmm0,%xmm0,%xmm19
  4081a3:	62 e1 fd 08 13 54 24 	vmovlpd %xmm18,0x100(%rsp)
  4081aa:	20 
  4081ab:	62 a1 d7 00 58 ec    	vaddsd %xmm20,%xmm21,%xmm21
  4081b1:	c5 fc 5a e4          	vcvtps2pd %xmm4,%ymm4
  4081b5:	c4 e3 7d 19 db 01    	vextractf128 $0x1,%ymm3,%xmm3
  4081bb:	62 a1 ff 08 58 e5    	vaddsd %xmm21,%xmm0,%xmm20
  4081c1:	62 e1 ff 08 10 6c 24 	vmovsd 0x100(%rsp),%xmm21
  4081c8:	20 
  4081c9:	c5 fc 5a db          	vcvtps2pd %xmm3,%ymm3
  4081cd:	62 a1 e7 00 58 dc    	vaddsd %xmm20,%xmm19,%xmm19
  4081d3:	62 a1 ed 00 15 e2    	vunpckhpd %xmm18,%xmm18,%xmm20
  4081d9:	62 a3 fd 28 19 d2 01 	vextractf64x2 $0x1,%ymm18,%xmm18
  4081e0:	62 a1 d7 00 58 db    	vaddsd %xmm19,%xmm21,%xmm19
  4081e6:	62 e1 fd 08 13 54 24 	vmovlpd %xmm18,0x100(%rsp)
  4081ed:	20 
  4081ee:	62 e1 ff 08 10 6c 24 	vmovsd 0x100(%rsp),%xmm21
  4081f5:	20 
  4081f6:	62 a1 df 00 58 e3    	vaddsd %xmm19,%xmm20,%xmm20
  4081fc:	62 a1 ed 00 15 da    	vunpckhpd %xmm18,%xmm18,%xmm19
  408202:	c5 79 13 ac 24 00 01 	vmovlpd %xmm13,0x100(%rsp)
  408209:	00 00 
  40820b:	62 a1 d7 00 58 e4    	vaddsd %xmm20,%xmm21,%xmm20
  408211:	62 e1 ff 08 10 6c 24 	vmovsd 0x100(%rsp),%xmm21
  408218:	20 
  408219:	62 e1 fd 08 13 4c 24 	vmovlpd %xmm17,0x100(%rsp)
  408220:	20 
  408221:	62 a1 e7 00 58 dc    	vaddsd %xmm20,%xmm19,%xmm19
  408227:	62 c1 95 08 15 e5    	vunpckhpd %xmm13,%xmm13,%xmm20
  40822d:	62 53 fd 28 19 ed 01 	vextractf64x2 $0x1,%ymm13,%xmm13
  408234:	62 a1 d7 00 58 db    	vaddsd %xmm19,%xmm21,%xmm19
  40823a:	62 c1 95 08 15 d5    	vunpckhpd %xmm13,%xmm13,%xmm18
  408240:	c4 e3 7d 19 d2 01    	vextractf128 $0x1,%ymm2,%xmm2
  408246:	62 a1 df 00 58 e3    	vaddsd %xmm19,%xmm20,%xmm20
  40824c:	c5 fc 5a d2          	vcvtps2pd %xmm2,%ymm2
  408250:	48 81 c2 00 02 00 00 	add    $0x200,%rdx
  408257:	62 a1 97 08 58 dc    	vaddsd %xmm20,%xmm13,%xmm19
  40825d:	62 e1 ff 08 10 64 24 	vmovsd 0x100(%rsp),%xmm20
  408264:	20 
  408265:	62 43 fd 28 19 cd 01 	vextractf64x2 $0x1,%ymm25,%xmm13
  40826c:	62 a1 ef 00 58 d3    	vaddsd %xmm19,%xmm18,%xmm18
  408272:	62 a1 f5 00 15 d9    	vunpckhpd %xmm17,%xmm17,%xmm19
  408278:	62 a3 fd 28 19 c9 01 	vextractf64x2 $0x1,%ymm17,%xmm17
  40827f:	62 a1 df 00 58 d2    	vaddsd %xmm18,%xmm20,%xmm18
  408285:	62 e1 fd 08 13 4c 24 	vmovlpd %xmm17,0x100(%rsp)
  40828c:	20 
  40828d:	62 e1 ff 08 10 64 24 	vmovsd 0x100(%rsp),%xmm20
  408294:	20 
  408295:	62 a1 e7 00 58 da    	vaddsd %xmm18,%xmm19,%xmm19
  40829b:	62 a1 f5 00 15 d1    	vunpckhpd %xmm17,%xmm17,%xmm18
  4082a1:	c5 79 13 a4 24 00 01 	vmovlpd %xmm12,0x100(%rsp)
  4082a8:	00 00 
  4082aa:	62 a1 df 00 58 db    	vaddsd %xmm19,%xmm20,%xmm19
  4082b0:	62 e1 ff 08 10 64 24 	vmovsd 0x100(%rsp),%xmm20
  4082b7:	20 
  4082b8:	62 e1 fd 08 13 44 24 	vmovlpd %xmm16,0x100(%rsp)
  4082bf:	20 
  4082c0:	62 a1 ef 00 58 d3    	vaddsd %xmm19,%xmm18,%xmm18
  4082c6:	62 c1 9d 08 15 dc    	vunpckhpd %xmm12,%xmm12,%xmm19
  4082cc:	62 53 fd 28 19 e4 01 	vextractf64x2 $0x1,%ymm12,%xmm12
  4082d3:	62 a1 df 00 58 d2    	vaddsd %xmm18,%xmm20,%xmm18
  4082d9:	62 c1 9d 08 15 cc    	vunpckhpd %xmm12,%xmm12,%xmm17
  4082df:	62 a1 e7 00 58 da    	vaddsd %xmm18,%xmm19,%xmm19
  4082e5:	62 a1 9f 08 58 d3    	vaddsd %xmm19,%xmm12,%xmm18
  4082eb:	62 e1 ff 08 10 5c 24 	vmovsd 0x100(%rsp),%xmm19
  4082f2:	20 
  4082f3:	62 53 fd 28 19 f4 01 	vextractf64x2 $0x1,%ymm14,%xmm12
  4082fa:	62 a1 f7 00 58 ca    	vaddsd %xmm18,%xmm17,%xmm17
  408300:	62 a1 fd 00 15 d0    	vunpckhpd %xmm16,%xmm16,%xmm18
  408306:	62 a3 fd 28 19 c0 01 	vextractf64x2 $0x1,%ymm16,%xmm16
  40830d:	62 a1 e7 00 58 c9    	vaddsd %xmm17,%xmm19,%xmm17
  408313:	62 e1 fd 08 13 44 24 	vmovlpd %xmm16,0x100(%rsp)
  40831a:	20 
  40831b:	62 e1 ff 08 10 5c 24 	vmovsd 0x100(%rsp),%xmm19
  408322:	20 
  408323:	62 a1 ef 00 58 d1    	vaddsd %xmm17,%xmm18,%xmm18
  408329:	62 a1 fd 00 15 c8    	vunpckhpd %xmm16,%xmm16,%xmm17
  40832f:	c5 79 13 8c 24 00 01 	vmovlpd %xmm9,0x100(%rsp)
  408336:	00 00 
  408338:	62 a1 e7 00 58 d2    	vaddsd %xmm18,%xmm19,%xmm18
  40833e:	62 e1 ff 08 10 5c 24 	vmovsd 0x100(%rsp),%xmm19
  408345:	20 
  408346:	c5 79 13 bc 24 00 01 	vmovlpd %xmm15,0x100(%rsp)
  40834d:	00 00 
  40834f:	62 a1 f7 00 58 ca    	vaddsd %xmm18,%xmm17,%xmm17
  408355:	62 c1 b5 08 15 d1    	vunpckhpd %xmm9,%xmm9,%xmm18
  40835b:	62 53 fd 28 19 c9 01 	vextractf64x2 $0x1,%ymm9,%xmm9
  408362:	62 a1 e7 00 58 c9    	vaddsd %xmm17,%xmm19,%xmm17
  408368:	62 c1 b5 08 15 c1    	vunpckhpd %xmm9,%xmm9,%xmm16
  40836e:	62 a1 ef 00 58 d1    	vaddsd %xmm17,%xmm18,%xmm18
  408374:	62 a1 b7 08 58 ca    	vaddsd %xmm18,%xmm9,%xmm17
  40837a:	62 e1 ff 08 10 54 24 	vmovsd 0x100(%rsp),%xmm18
  408381:	20 
  408382:	c5 f9 13 bc 24 00 01 	vmovlpd %xmm7,0x100(%rsp)
  408389:	00 00 
  40838b:	62 a1 ff 00 58 c1    	vaddsd %xmm17,%xmm16,%xmm16
  408391:	62 c1 85 08 15 cf    	vunpckhpd %xmm15,%xmm15,%xmm17
  408397:	62 53 fd 28 19 ff 01 	vextractf64x2 $0x1,%ymm15,%xmm15
  40839e:	62 a1 ef 00 58 c0    	vaddsd %xmm16,%xmm18,%xmm16
  4083a4:	62 e1 ff 08 10 54 24 	vmovsd 0x100(%rsp),%xmm18
  4083ab:	20 
  4083ac:	62 61 fd 08 13 64 24 	vmovlpd %xmm28,0x100(%rsp)
  4083b3:	20 
  4083b4:	62 a1 f7 00 58 c8    	vaddsd %xmm16,%xmm17,%xmm17
  4083ba:	62 c1 85 08 15 c7    	vunpckhpd %xmm15,%xmm15,%xmm16
  4083c0:	62 a1 87 08 58 c9    	vaddsd %xmm17,%xmm15,%xmm17
  4083c6:	62 a1 ff 00 58 c1    	vaddsd %xmm17,%xmm16,%xmm16
  4083cc:	62 e1 c5 08 15 cf    	vunpckhpd %xmm7,%xmm7,%xmm17
  4083d2:	62 f3 fd 28 19 ff 01 	vextractf64x2 $0x1,%ymm7,%xmm7
  4083d9:	62 a1 ef 00 58 c0    	vaddsd %xmm16,%xmm18,%xmm16
  4083df:	c5 41 15 ff          	vunpckhpd %xmm7,%xmm7,%xmm15
  4083e3:	62 a1 f7 00 58 c8    	vaddsd %xmm16,%xmm17,%xmm17
  4083e9:	62 a1 c7 08 58 c1    	vaddsd %xmm17,%xmm7,%xmm16
  4083ef:	62 e1 ff 08 10 4c 24 	vmovsd 0x100(%rsp),%xmm17
  4083f6:	20 
  4083f7:	c5 f9 13 b4 24 00 01 	vmovlpd %xmm6,0x100(%rsp)
  4083fe:	00 00 
  408400:	62 31 87 08 58 f8    	vaddsd %xmm16,%xmm15,%xmm15
  408406:	62 81 9d 00 15 c4    	vunpckhpd %xmm28,%xmm28,%xmm16
  40840c:	62 51 f7 00 58 ff    	vaddsd %xmm15,%xmm17,%xmm15
  408412:	62 e1 ff 08 10 4c 24 	vmovsd 0x100(%rsp),%xmm17
  408419:	20 
  40841a:	62 c1 ff 00 58 c7    	vaddsd %xmm15,%xmm16,%xmm16
  408420:	62 43 fd 28 19 e7 01 	vextractf64x2 $0x1,%ymm28,%xmm15
  408427:	62 a1 87 08 58 c0    	vaddsd %xmm16,%xmm15,%xmm16
  40842d:	c4 41 01 15 ff       	vunpckhpd %xmm15,%xmm15,%xmm15
  408432:	62 31 87 08 58 f8    	vaddsd %xmm16,%xmm15,%xmm15
  408438:	62 e1 cd 08 15 c6    	vunpckhpd %xmm6,%xmm6,%xmm16
  40843e:	62 f3 fd 28 19 f6 01 	vextractf64x2 $0x1,%ymm6,%xmm6
  408445:	62 51 f7 00 58 ff    	vaddsd %xmm15,%xmm17,%xmm15
  40844b:	62 c1 ff 00 58 c7    	vaddsd %xmm15,%xmm16,%xmm16
  408451:	62 31 cf 08 58 f8    	vaddsd %xmm16,%xmm6,%xmm15
  408457:	c5 c9 15 f6          	vunpckhpd %xmm6,%xmm6,%xmm6
  40845b:	c4 c1 4b 58 f7       	vaddsd %xmm15,%xmm6,%xmm6
  408460:	62 11 b5 00 15 f9    	vunpckhpd %xmm25,%xmm25,%xmm15
  408466:	62 f1 b7 00 58 f6    	vaddsd %xmm6,%xmm25,%xmm6
  40846c:	c5 03 58 fe          	vaddsd %xmm6,%xmm15,%xmm15
  408470:	c4 c1 13 58 f7       	vaddsd %xmm15,%xmm13,%xmm6
  408475:	c4 41 11 15 ed       	vunpckhpd %xmm13,%xmm13,%xmm13
  40847a:	c5 13 58 ee          	vaddsd %xmm6,%xmm13,%xmm13
  40847e:	c5 d1 15 f5          	vunpckhpd %xmm5,%xmm5,%xmm6
  408482:	c4 41 53 58 ed       	vaddsd %xmm13,%xmm5,%xmm13
  408487:	62 f3 fd 28 19 ed 01 	vextractf64x2 $0x1,%ymm5,%xmm5
  40848e:	c4 c1 4b 58 f5       	vaddsd %xmm13,%xmm6,%xmm6
  408493:	c5 d3 58 f6          	vaddsd %xmm6,%xmm5,%xmm6
  408497:	c5 d1 15 ed          	vunpckhpd %xmm5,%xmm5,%xmm5
  40849b:	c5 d3 58 ee          	vaddsd %xmm6,%xmm5,%xmm5
  40849f:	c4 c1 09 15 f6       	vunpckhpd %xmm14,%xmm14,%xmm6
  4084a4:	c5 8b 58 ed          	vaddsd %xmm5,%xmm14,%xmm5
  4084a8:	c5 cb 58 f5          	vaddsd %xmm5,%xmm6,%xmm6
  4084ac:	c5 9b 58 ee          	vaddsd %xmm6,%xmm12,%xmm5
  4084b0:	c4 41 19 15 e4       	vunpckhpd %xmm12,%xmm12,%xmm12
  4084b5:	c5 1b 58 e5          	vaddsd %xmm5,%xmm12,%xmm12
  4084b9:	c5 d9 15 ec          	vunpckhpd %xmm4,%xmm4,%xmm5
  4084bd:	c4 c1 5b 58 f4       	vaddsd %xmm12,%xmm4,%xmm6
  4084c2:	62 f3 fd 28 19 e4 01 	vextractf64x2 $0x1,%ymm4,%xmm4
  4084c9:	c5 d3 58 ee          	vaddsd %xmm6,%xmm5,%xmm5
  4084cd:	c5 fd 28 74 24 40    	vmovapd 0x40(%rsp),%ymm6
  4084d3:	c5 db 58 ed          	vaddsd %xmm5,%xmm4,%xmm5
  4084d7:	c5 d9 15 e4          	vunpckhpd %xmm4,%xmm4,%xmm4
  4084db:	62 f3 fd 28 19 f1 01 	vextractf64x2 $0x1,%ymm6,%xmm1
  4084e2:	c5 db 58 ed          	vaddsd %xmm5,%xmm4,%xmm5
  4084e6:	c4 c1 21 15 e3       	vunpckhpd %xmm11,%xmm11,%xmm4
  4084eb:	c5 a3 58 ed          	vaddsd %xmm5,%xmm11,%xmm5
  4084ef:	62 53 fd 28 19 db 01 	vextractf64x2 $0x1,%ymm11,%xmm11
  4084f6:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  4084fa:	c5 a3 58 ec          	vaddsd %xmm4,%xmm11,%xmm5
  4084fe:	c4 c1 21 15 e3       	vunpckhpd %xmm11,%xmm11,%xmm4
  408503:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  408507:	c5 e1 15 eb          	vunpckhpd %xmm3,%xmm3,%xmm5
  40850b:	c5 e3 58 e4          	vaddsd %xmm4,%xmm3,%xmm4
  40850f:	c5 d3 58 ec          	vaddsd %xmm4,%xmm5,%xmm5
  408513:	62 f3 fd 28 19 dc 01 	vextractf64x2 $0x1,%ymm3,%xmm4
  40851a:	c5 db 58 dd          	vaddsd %xmm5,%xmm4,%xmm3
  40851e:	c5 d9 15 e4          	vunpckhpd %xmm4,%xmm4,%xmm4
  408522:	c5 db 58 e3          	vaddsd %xmm3,%xmm4,%xmm4
  408526:	c4 c1 29 15 da       	vunpckhpd %xmm10,%xmm10,%xmm3
  40852b:	c5 ab 58 e4          	vaddsd %xmm4,%xmm10,%xmm4
  40852f:	62 53 fd 28 19 d2 01 	vextractf64x2 $0x1,%ymm10,%xmm10
  408536:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  40853a:	c5 ab 58 db          	vaddsd %xmm3,%xmm10,%xmm3
  40853e:	c4 41 29 15 d2       	vunpckhpd %xmm10,%xmm10,%xmm10
  408543:	c5 2b 58 d3          	vaddsd %xmm3,%xmm10,%xmm10
  408547:	c5 e9 15 da          	vunpckhpd %xmm2,%xmm2,%xmm3
  40854b:	c4 c1 6b 58 e2       	vaddsd %xmm10,%xmm2,%xmm4
  408550:	62 f3 fd 28 19 d2 01 	vextractf64x2 $0x1,%ymm2,%xmm2
  408557:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  40855b:	c5 eb 58 db          	vaddsd %xmm3,%xmm2,%xmm3
  40855f:	c5 e9 15 d2          	vunpckhpd %xmm2,%xmm2,%xmm2
  408563:	c5 eb 58 d3          	vaddsd %xmm3,%xmm2,%xmm2
  408567:	c4 c1 39 15 d8       	vunpckhpd %xmm8,%xmm8,%xmm3
  40856c:	c5 bb 58 d2          	vaddsd %xmm2,%xmm8,%xmm2
  408570:	62 53 fd 28 19 c0 01 	vextractf64x2 $0x1,%ymm8,%xmm8
  408577:	c4 41 39 15 c8       	vunpckhpd %xmm8,%xmm8,%xmm9
  40857c:	c5 e3 58 da          	vaddsd %xmm2,%xmm3,%xmm3
  408580:	c5 bb 58 d3          	vaddsd %xmm3,%xmm8,%xmm2
  408584:	c5 33 58 ca          	vaddsd %xmm2,%xmm9,%xmm9
  408588:	c5 c9 15 d6          	vunpckhpd %xmm6,%xmm6,%xmm2
  40858c:	c4 c1 4b 58 d9       	vaddsd %xmm9,%xmm6,%xmm3
  408591:	c5 fd 28 74 24 60    	vmovapd 0x60(%rsp),%ymm6
  408597:	c5 eb 58 d3          	vaddsd %xmm3,%xmm2,%xmm2
  40859b:	62 d3 fd 28 19 f0 01 	vextractf64x2 $0x1,%ymm6,%xmm8
  4085a2:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  4085a6:	c5 f1 15 c9          	vunpckhpd %xmm1,%xmm1,%xmm1
  4085aa:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  4085ae:	c5 c9 15 d6          	vunpckhpd %xmm6,%xmm6,%xmm2
  4085b2:	c5 cb 58 c9          	vaddsd %xmm1,%xmm6,%xmm1
  4085b6:	c5 fd 28 b4 24 80 00 	vmovapd 0x80(%rsp),%ymm6
  4085bd:	00 00 
  4085bf:	c5 fc 28 a2 00 fe ff 	vmovaps -0x200(%rdx),%ymm4
  4085c6:	ff 
  4085c7:	c5 eb 58 d1          	vaddsd %xmm1,%xmm2,%xmm2
  4085cb:	62 f3 fd 28 19 f0 01 	vextractf64x2 $0x1,%ymm6,%xmm0
  4085d2:	62 e1 7c 28 28 52 f2 	vmovaps -0x1c0(%rdx),%ymm18
  4085d9:	c5 bb 58 ca          	vaddsd %xmm2,%xmm8,%xmm1
  4085dd:	c4 41 39 15 c0       	vunpckhpd %xmm8,%xmm8,%xmm8
  4085e2:	c5 fc 28 aa 80 fe ff 	vmovaps -0x180(%rdx),%ymm5
  4085e9:	ff 
  4085ea:	c5 3b 58 c1          	vaddsd %xmm1,%xmm8,%xmm8
  4085ee:	c5 c9 15 ce          	vunpckhpd %xmm6,%xmm6,%xmm1
  4085f2:	62 f2 2d 20 7f 62 f1 	vpermt2ps -0x1e0(%rdx),%ymm26,%ymm4
  4085f9:	c4 c1 4b 58 d0       	vaddsd %xmm8,%xmm6,%xmm2
  4085fe:	c5 fd 28 b4 24 a0 00 	vmovapd 0xa0(%rsp),%ymm6
  408605:	00 00 
  408607:	c5 7c 28 ba c0 fe ff 	vmovaps -0x140(%rdx),%ymm15
  40860e:	ff 
  40860f:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  408613:	62 f3 fd 28 19 f7 01 	vextractf64x2 $0x1,%ymm6,%xmm7
  40861a:	62 e2 2d 20 7f 52 f3 	vpermt2ps -0x1a0(%rdx),%ymm26,%ymm18
  408621:	c5 fb 58 c9          	vaddsd %xmm1,%xmm0,%xmm1
  408625:	c5 f9 15 c0          	vunpckhpd %xmm0,%xmm0,%xmm0
  408629:	62 f2 2d 20 7f 6a f5 	vpermt2ps -0x160(%rdx),%ymm26,%ymm5
  408630:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  408634:	c5 c9 15 ce          	vunpckhpd %xmm6,%xmm6,%xmm1
  408638:	62 e1 7c 28 28 4a fa 	vmovaps -0xc0(%rdx),%ymm17
  40863f:	c5 cb 58 c0          	vaddsd %xmm0,%xmm6,%xmm0
  408643:	c5 fd 28 b4 24 c0 00 	vmovapd 0xc0(%rsp),%ymm6
  40864a:	00 00 
  40864c:	c5 fc 28 52 80       	vmovaps -0x80(%rdx),%ymm2
  408651:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  408655:	c5 7c 28 ec          	vmovaps %ymm4,%ymm13
  408659:	62 72 2d 20 7f 7a f7 	vpermt2ps -0x120(%rdx),%ymm26,%ymm15
  408660:	c5 c3 58 c1          	vaddsd %xmm1,%xmm7,%xmm0
  408664:	c5 c1 15 ff          	vunpckhpd %xmm7,%xmm7,%xmm7
  408668:	62 32 2d 20 7f ea    	vpermt2ps %ymm18,%ymm26,%ymm13
  40866e:	c5 c3 58 f8          	vaddsd %xmm0,%xmm7,%xmm7
  408672:	c5 c9 15 c6          	vunpckhpd %xmm6,%xmm6,%xmm0
  408676:	62 b2 3d 20 7f e2    	vpermt2ps %ymm18,%ymm24,%ymm4
  40867c:	c5 cb 58 cf          	vaddsd %xmm7,%xmm6,%xmm1
  408680:	c5 7c 28 8a 40 fe ff 	vmovaps -0x1c0(%rdx),%ymm9
  408687:	ff 
  408688:	c5 fc 28 ba 80 fe ff 	vmovaps -0x180(%rdx),%ymm7
  40868f:	ff 
  408690:	c5 fb 58 c9          	vaddsd %xmm1,%xmm0,%xmm1
  408694:	62 f3 fd 28 19 f0 01 	vextractf64x2 $0x1,%ymm6,%xmm0
  40869b:	c5 7c 28 b2 c0 fe ff 	vmovaps -0x140(%rdx),%ymm14
  4086a2:	ff 
  4086a3:	c5 fb 58 d9          	vaddsd %xmm1,%xmm0,%xmm3
  4086a7:	c5 fc 28 8a 00 ff ff 	vmovaps -0x100(%rdx),%ymm1
  4086ae:	ff 
  4086af:	c5 fc 28 b2 00 fe ff 	vmovaps -0x200(%rdx),%ymm6
  4086b6:	ff 
  4086b7:	62 f2 2d 20 7f 4a f9 	vpermt2ps -0xe0(%rdx),%ymm26,%ymm1
  4086be:	c5 7c 28 9a 00 ff ff 	vmovaps -0x100(%rdx),%ymm11
  4086c5:	ff 
  4086c6:	c5 7c 28 82 40 ff ff 	vmovaps -0xc0(%rdx),%ymm8
  4086cd:	ff 
  4086ce:	62 e1 7c 28 28 42 fc 	vmovaps -0x80(%rdx),%ymm16
  4086d5:	62 e1 7c 28 28 d5    	vmovaps %ymm5,%ymm18
  4086db:	c5 7c 28 62 c0       	vmovaps -0x40(%rdx),%ymm12
  4086e0:	62 e2 2d 20 7f 4a fb 	vpermt2ps -0xa0(%rdx),%ymm26,%ymm17
  4086e7:	62 c2 2d 20 7f d7    	vpermt2ps %ymm15,%ymm26,%ymm18
  4086ed:	62 d2 3d 20 7f ef    	vpermt2ps %ymm15,%ymm24,%ymm5
  4086f3:	62 f2 2d 20 7f 52 fd 	vpermt2ps -0x60(%rdx),%ymm26,%ymm2
  4086fa:	c5 7c 28 f9          	vmovaps %ymm1,%ymm15
  4086fe:	62 72 3d 20 7f 4a f3 	vpermt2ps -0x1a0(%rdx),%ymm24,%ymm9
  408705:	62 72 3d 20 7f 72 f7 	vpermt2ps -0x120(%rdx),%ymm24,%ymm14
  40870c:	62 72 3d 20 7f 42 fb 	vpermt2ps -0xa0(%rdx),%ymm24,%ymm8
  408713:	62 f2 3d 20 7f 72 f1 	vpermt2ps -0x1e0(%rdx),%ymm24,%ymm6
  40871a:	62 f2 3d 20 7f 7a f5 	vpermt2ps -0x160(%rdx),%ymm24,%ymm7
  408721:	62 72 3d 20 7f 5a f9 	vpermt2ps -0xe0(%rdx),%ymm24,%ymm11
  408728:	62 e2 3d 20 7f 42 fd 	vpermt2ps -0x60(%rdx),%ymm24,%ymm16
  40872f:	62 32 2d 20 7f f9    	vpermt2ps %ymm17,%ymm26,%ymm15
  408735:	62 72 2d 20 7f 62 ff 	vpermt2ps -0x20(%rdx),%ymm26,%ymm12
  40873c:	62 b2 3d 20 7f c9    	vpermt2ps %ymm17,%ymm24,%ymm1
  408742:	62 e1 7c 28 28 ca    	vmovaps %ymm2,%ymm17
  408748:	62 c2 2d 20 7f cc    	vpermt2ps %ymm12,%ymm26,%ymm17
  40874e:	62 d2 3d 20 7f d4    	vpermt2ps %ymm12,%ymm24,%ymm2
  408754:	c5 7c 28 e6          	vmovaps %ymm6,%ymm12
  408758:	62 52 2d 20 7f e1    	vpermt2ps %ymm9,%ymm26,%ymm12
  40875e:	62 d2 3d 20 7f f1    	vpermt2ps %ymm9,%ymm24,%ymm6
  408764:	c5 7c 28 52 c0       	vmovaps -0x40(%rdx),%ymm10
  408769:	c5 7c 28 cf          	vmovaps %ymm7,%ymm9
  40876d:	62 52 2d 20 7f ce    	vpermt2ps %ymm14,%ymm26,%ymm9
  408773:	62 d2 3d 20 7f fe    	vpermt2ps %ymm14,%ymm24,%ymm7
  408779:	c4 41 7c 28 f3       	vmovaps %ymm11,%ymm14
  40877e:	62 72 3d 20 7f 52 ff 	vpermt2ps -0x20(%rdx),%ymm24,%ymm10
  408785:	62 52 2d 20 7f f0    	vpermt2ps %ymm8,%ymm26,%ymm14
  40878b:	62 52 3d 20 7f d8    	vpermt2ps %ymm8,%ymm24,%ymm11
  408791:	62 c1 7c 28 28 e7    	vmovaps %ymm15,%ymm20
  408797:	62 31 7c 28 28 c0    	vmovaps %ymm16,%ymm8
  40879d:	62 52 2d 20 7f c2    	vpermt2ps %ymm10,%ymm26,%ymm8
  4087a3:	62 c2 3d 20 7f c2    	vpermt2ps %ymm10,%ymm24,%ymm16
  4087a9:	62 a2 2d 20 7f e1    	vpermt2ps %ymm17,%ymm26,%ymm20
  4087af:	62 32 3d 20 7f f9    	vpermt2ps %ymm17,%ymm24,%ymm15
  4087b5:	c4 41 7c 28 d5       	vmovaps %ymm13,%ymm10
  4087ba:	62 c1 7c 28 28 cc    	vmovaps %ymm12,%ymm17
  4087c0:	62 c1 7c 28 28 de    	vmovaps %ymm14,%ymm19
  4087c6:	62 32 2d 20 7f d2    	vpermt2ps %ymm18,%ymm26,%ymm10
  4087cc:	62 32 3d 20 7f ea    	vpermt2ps %ymm18,%ymm24,%ymm13
  4087d2:	62 c2 2d 20 7f c9    	vpermt2ps %ymm9,%ymm26,%ymm17
  4087d8:	62 c2 2d 20 7f d8    	vpermt2ps %ymm8,%ymm26,%ymm19
  4087de:	62 52 3d 20 7f f0    	vpermt2ps %ymm8,%ymm24,%ymm14
  4087e4:	62 e1 7c 28 28 d1    	vmovaps %ymm1,%ymm18
  4087ea:	c5 7c 28 c6          	vmovaps %ymm6,%ymm8
  4087ee:	62 f2 3d 20 7f f7    	vpermt2ps %ymm7,%ymm24,%ymm6
  4087f4:	62 f2 3d 20 7f ca    	vpermt2ps %ymm2,%ymm24,%ymm1
  4087fa:	62 e2 2d 20 7f d2    	vpermt2ps %ymm2,%ymm26,%ymm18
  408800:	c5 fc 28 d6          	vmovaps %ymm6,%ymm2
  408804:	62 b1 7c 28 28 f1    	vmovaps %ymm17,%ymm6
  40880a:	62 b2 2d 20 7f f3    	vpermt2ps %ymm19,%ymm26,%ymm6
  408810:	62 52 3d 20 7f e1    	vpermt2ps %ymm9,%ymm24,%ymm12
  408816:	62 b1 4c 28 c2 cf 04 	vcmpneqps %ymm23,%ymm6,%k1
  40881d:	c5 7c 28 cc          	vmovaps %ymm4,%ymm9
  408821:	c5 7c 29 d6          	vmovaps %ymm10,%ymm6
  408825:	62 72 2d 20 7f cd    	vpermt2ps %ymm5,%ymm26,%ymm9
  40882b:	62 b2 2d 20 7f f4    	vpermt2ps %ymm20,%ymm26,%ymm6
  408831:	62 b1 4c 28 c2 c7 04 	vcmpneqps %ymm23,%ymm6,%k0
  408838:	c5 7c 29 ce          	vmovaps %ymm9,%ymm6
  40883c:	62 f2 3d 20 7f e5    	vpermt2ps %ymm5,%ymm24,%ymm4
  408842:	62 72 2d 20 7f c7    	vpermt2ps %ymm7,%ymm26,%ymm8
  408848:	c5 7c 29 dd          	vmovaps %ymm11,%ymm5
  40884c:	62 b2 2d 20 7f f2    	vpermt2ps %ymm18,%ymm26,%ymm6
  408852:	62 b1 4c 28 c2 df 04 	vcmpneqps %ymm23,%ymm6,%k3
  408859:	62 b2 2d 20 7f e8    	vpermt2ps %ymm16,%ymm26,%ymm5
  40885f:	c5 7c 29 c6          	vmovaps %ymm8,%ymm6
  408863:	62 f2 2d 20 7f f5    	vpermt2ps %ymm5,%ymm26,%ymm6
  408869:	62 b1 4c 28 c2 e7 04 	vcmpneqps %ymm23,%ymm6,%k4
  408870:	c5 7c 29 ee          	vmovaps %ymm13,%ymm6
  408874:	62 d2 2d 20 7f f7    	vpermt2ps %ymm15,%ymm26,%ymm6
  40887a:	62 b1 4c 28 c2 ef 04 	vcmpneqps %ymm23,%ymm6,%k5
  408881:	c5 7c 29 e6          	vmovaps %ymm12,%ymm6
  408885:	62 d2 2d 20 7f f6    	vpermt2ps %ymm14,%ymm26,%ymm6
  40888b:	62 b1 4c 28 c2 f7 04 	vcmpneqps %ymm23,%ymm6,%k6
  408892:	c5 fc 28 f4          	vmovaps %ymm4,%ymm6
  408896:	62 f2 2d 20 7f f1    	vpermt2ps %ymm1,%ymm26,%ymm6
  40889c:	62 b1 4c 28 c2 ff 04 	vcmpneqps %ymm23,%ymm6,%k7
  4088a3:	c5 f5 45 c8          	korb   %k0,%k1,%k1
  4088a7:	c5 f9 93 c3          	kmovb  %k3,%eax
  4088ab:	62 32 3d 20 7f d8    	vpermt2ps %ymm16,%ymm24,%ymm11
  4088b1:	c5 fc 28 f2          	vmovaps %ymm2,%ymm6
  4088b5:	c5 f9 93 f1          	kmovb  %k1,%esi
  4088b9:	09 c6                	or     %eax,%esi
  4088bb:	62 d2 2d 20 7f f3    	vpermt2ps %ymm11,%ymm26,%ymm6
  4088c1:	c5 f9 93 c4          	kmovb  %k4,%eax
  4088c5:	09 c6                	or     %eax,%esi
  4088c7:	62 b1 4c 28 c2 d7 04 	vcmpneqps %ymm23,%ymm6,%k2
  4088ce:	c5 f9 93 c5          	kmovb  %k5,%eax
  4088d2:	62 32 3d 20 7f d4    	vpermt2ps %ymm20,%ymm24,%ymm10
  4088d8:	09 c6                	or     %eax,%esi
  4088da:	62 b1 7c 28 28 f9    	vmovaps %ymm17,%ymm7
  4088e0:	c5 f9 93 c6          	kmovb  %k6,%eax
  4088e4:	62 b1 2c 28 c2 df 04 	vcmpneqps %ymm23,%ymm10,%k3
  4088eb:	09 c6                	or     %eax,%esi
  4088ed:	62 b2 3d 20 7f fb    	vpermt2ps %ymm19,%ymm24,%ymm7
  4088f3:	c5 f9 93 c7          	kmovb  %k7,%eax
  4088f7:	62 b1 44 28 c2 e7 04 	vcmpneqps %ymm23,%ymm7,%k4
  4088fe:	09 c6                	or     %eax,%esi
  408900:	62 32 3d 20 7f ca    	vpermt2ps %ymm18,%ymm24,%ymm9
  408906:	c5 f9 93 c2          	kmovb  %k2,%eax
  40890a:	62 72 3d 20 7f c5    	vpermt2ps %ymm5,%ymm24,%ymm8
  408910:	09 c6                	or     %eax,%esi
  408912:	62 b1 34 28 c2 ef 04 	vcmpneqps %ymm23,%ymm9,%k5
  408919:	c5 7c 29 ee          	vmovaps %ymm13,%ymm6
  40891d:	c5 7c 29 e5          	vmovaps %ymm12,%ymm5
  408921:	c5 f9 93 c3          	kmovb  %k3,%eax
  408925:	62 b1 3c 28 c2 f7 04 	vcmpneqps %ymm23,%ymm8,%k6
  40892c:	09 c6                	or     %eax,%esi
  40892e:	62 d2 3d 20 7f f7    	vpermt2ps %ymm15,%ymm24,%ymm6
  408934:	62 d2 3d 20 7f ee    	vpermt2ps %ymm14,%ymm24,%ymm5
  40893a:	62 b1 54 28 c2 c7 04 	vcmpneqps %ymm23,%ymm5,%k0
  408941:	c5 f9 93 c4          	kmovb  %k4,%eax
  408945:	62 b1 4c 28 c2 ff 04 	vcmpneqps %ymm23,%ymm6,%k7
  40894c:	09 c6                	or     %eax,%esi
  40894e:	62 f2 3d 20 7f e1    	vpermt2ps %ymm1,%ymm24,%ymm4
  408954:	c5 f9 93 c5          	kmovb  %k5,%eax
  408958:	09 c6                	or     %eax,%esi
  40895a:	62 b1 5c 28 c2 d7 04 	vcmpneqps %ymm23,%ymm4,%k2
  408961:	c5 f9 93 c6          	kmovb  %k6,%eax
  408965:	62 d2 3d 20 7f d3    	vpermt2ps %ymm11,%ymm24,%ymm2
  40896b:	09 c6                	or     %eax,%esi
  40896d:	c5 f9 15 c0          	vunpckhpd %xmm0,%xmm0,%xmm0
  408971:	c5 f9 93 c7          	kmovb  %k7,%eax
  408975:	09 c6                	or     %eax,%esi
  408977:	c5 f9 93 c0          	kmovb  %k0,%eax
  40897b:	62 b1 6c 28 c2 c7 04 	vcmpneqps %ymm23,%ymm2,%k0
  408982:	09 c6                	or     %eax,%esi
  408984:	c5 fb 58 db          	vaddsd %xmm3,%xmm0,%xmm3
  408988:	c5 f9 93 c2          	kmovb  %k2,%eax
  40898c:	09 c6                	or     %eax,%esi
  40898e:	c5 f9 92 ce          	kmovb  %esi,%k1
  408992:	c5 f5 45 c8          	korb   %k0,%k1,%k1
  408996:	62 f1 7d a9 6f 4c 24 	vmovdqa32 0x120(%rsp),%ymm1{%k1}{z}
  40899d:	09 
  40899e:	62 61 25 20 eb d9    	vpord  %ymm1,%ymm27,%ymm27
  4089a4:	c4 e1 f9 7e db       	vmovq  %xmm3,%rbx
  4089a9:	48 39 d1             	cmp    %rdx,%rcx
  4089ac:	0f 85 db f3 ff ff    	jne    407d8d <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x43d>
  4089b2:	62 91 7d 08 6f cb    	vmovdqa32 %xmm27,%xmm1
  4089b8:	62 63 7d 28 39 d8 01 	vextracti32x4 $0x1,%ymm27,%xmm0
  4089bf:	c5 f9 eb c1          	vpor   %xmm1,%xmm0,%xmm0
  4089c3:	c5 f1 73 d8 08       	vpsrldq $0x8,%xmm0,%xmm1
  4089c8:	c5 f9 eb c1          	vpor   %xmm1,%xmm0,%xmm0
  4089cc:	c5 f1 73 d8 04       	vpsrldq $0x4,%xmm0,%xmm1
  4089d1:	c5 f9 eb c1          	vpor   %xmm1,%xmm0,%xmm0
  4089d5:	c5 f9 7e c0          	vmovd  %xmm0,%eax
  4089d9:	41 09 c5             	or     %eax,%r13d
  4089dc:	48 8d 84 24 80 19 00 	lea    0x1980(%rsp),%rax
  4089e3:	00 
  4089e4:	48 39 c1             	cmp    %rax,%rcx
  4089e7:	0f 85 8c f3 ff ff    	jne    407d79 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x429>
  4089ed:	c4 e2 78 49 c0       	tilerelease 
  4089f2:	c5 f8 77             	vzeroupper 
  4089f5:	e9 b5 ef ff ff       	jmpq   4079af <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x5f>
  4089fa:	48 8b 83 20 01 00 00 	mov    0x120(%rbx),%rax
  408a01:	80 38 00             	cmpb   $0x0,(%rax)
  408a04:	0f 84 cd 10 00 00    	je     409ad7 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x2187>
  408a0a:	c5 e1 ef db          	vpxor  %xmm3,%xmm3,%xmm3
  408a0e:	62 f2 7d 48 58 05 e0 	vpbroadcastd 0xafe0(%rip),%zmm0        # 4139f8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x298>
  408a15:	af 00 00 
  408a18:	b8 c0 c6 2d 00       	mov    $0x2dc6c0,%eax
  408a1d:	62 f1 fd 48 6f e3    	vmovdqa64 %zmm3,%zmm4
  408a23:	62 f1 fd 48 6f eb    	vmovdqa64 %zmm3,%zmm5
  408a29:	62 f1 fd 48 6f f3    	vmovdqa64 %zmm3,%zmm6
  408a2f:	62 f1 fd 48 6f cb    	vmovdqa64 %zmm3,%zmm1
  408a35:	62 f1 fd 48 6f fb    	vmovdqa64 %zmm3,%zmm7
  408a3b:	62 f1 fd 48 6f d3    	vmovdqa64 %zmm3,%zmm2
  408a41:	62 71 fd 48 6f c3    	vmovdqa64 %zmm3,%zmm8
  408a47:	62 71 fd 48 6f cb    	vmovdqa64 %zmm3,%zmm9
  408a4d:	62 71 fd 48 6f d3    	vmovdqa64 %zmm3,%zmm10
  408a53:	62 71 fd 48 6f db    	vmovdqa64 %zmm3,%zmm11
  408a59:	62 71 fd 48 6f e3    	vmovdqa64 %zmm3,%zmm12
  408a5f:	62 72 7d 48 50 e0    	vpdpbusd %zmm0,%zmm0,%zmm12
  408a65:	62 72 7d 48 50 d8    	vpdpbusd %zmm0,%zmm0,%zmm11
  408a6b:	62 72 7d 48 50 d0    	vpdpbusd %zmm0,%zmm0,%zmm10
  408a71:	62 72 7d 48 50 c8    	vpdpbusd %zmm0,%zmm0,%zmm9
  408a77:	62 72 7d 48 50 c0    	vpdpbusd %zmm0,%zmm0,%zmm8
  408a7d:	62 f2 7d 48 50 d0    	vpdpbusd %zmm0,%zmm0,%zmm2
  408a83:	62 f2 7d 48 50 f8    	vpdpbusd %zmm0,%zmm0,%zmm7
  408a89:	62 f2 7d 48 50 c8    	vpdpbusd %zmm0,%zmm0,%zmm1
  408a8f:	62 f2 7d 48 50 f0    	vpdpbusd %zmm0,%zmm0,%zmm6
  408a95:	62 f2 7d 48 50 e8    	vpdpbusd %zmm0,%zmm0,%zmm5
  408a9b:	62 f2 7d 48 50 e0    	vpdpbusd %zmm0,%zmm0,%zmm4
  408aa1:	62 f2 7d 48 50 d8    	vpdpbusd %zmm0,%zmm0,%zmm3
  408aa7:	ff c8                	dec    %eax
  408aa9:	75 b4                	jne    408a5f <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x110f>
  408aab:	62 53 fd 48 3b e5 01 	vextracti64x4 $0x1,%zmm12,%ymm13
  408ab2:	c4 41 15 fe e4       	vpaddd %ymm12,%ymm13,%ymm12
  408ab7:	62 53 fd 28 39 e5 01 	vextracti64x2 $0x1,%ymm12,%xmm13
  408abe:	c4 41 19 fe e5       	vpaddd %xmm13,%xmm12,%xmm12
  408ac3:	c4 41 79 70 ec 4e    	vpshufd $0x4e,%xmm12,%xmm13
  408ac9:	c4 41 11 fe e4       	vpaddd %xmm12,%xmm13,%xmm12
  408ace:	c4 63 79 16 e2 01    	vpextrd $0x1,%xmm12,%edx
  408ad4:	c5 79 7e e0          	vmovd  %xmm12,%eax
  408ad8:	c5 f8 57 c0          	vxorps %xmm0,%xmm0,%xmm0
  408adc:	01 d0                	add    %edx,%eax
  408ade:	c5 7b 2a e0          	vcvtsi2sd %eax,%xmm0,%xmm12
  408ae2:	45 31 ed             	xor    %r13d,%r13d
  408ae5:	c5 1b 58 2d b3 ae 00 	vaddsd 0xaeb3(%rip),%xmm12,%xmm13        # 4139a0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x240>
  408aec:	00 
  408aed:	62 53 fd 48 3b dc 01 	vextracti64x4 $0x1,%zmm11,%ymm12
  408af4:	c4 41 1d fe db       	vpaddd %ymm11,%ymm12,%ymm11
  408af9:	62 53 fd 28 39 dc 01 	vextracti64x2 $0x1,%ymm11,%xmm12
  408b00:	c4 41 19 fe e3       	vpaddd %xmm11,%xmm12,%xmm12
  408b05:	c4 41 79 70 dc 4e    	vpshufd $0x4e,%xmm12,%xmm11
  408b0b:	c4 41 21 fe dc       	vpaddd %xmm12,%xmm11,%xmm11
  408b10:	c5 79 7e da          	vmovd  %xmm11,%edx
  408b14:	c4 63 79 16 d8 01    	vpextrd $0x1,%xmm11,%eax
  408b1a:	01 d0                	add    %edx,%eax
  408b1c:	c5 7b 2a d8          	vcvtsi2sd %eax,%xmm0,%xmm11
  408b20:	c4 41 23 58 ed       	vaddsd %xmm13,%xmm11,%xmm13
  408b25:	62 53 fd 48 3b d3 01 	vextracti64x4 $0x1,%zmm10,%ymm11
  408b2c:	c4 41 25 fe d2       	vpaddd %ymm10,%ymm11,%ymm10
  408b31:	62 53 fd 28 39 d3 01 	vextracti64x2 $0x1,%ymm10,%xmm11
  408b38:	c4 41 21 fe da       	vpaddd %xmm10,%xmm11,%xmm11
  408b3d:	c4 41 79 70 d3 4e    	vpshufd $0x4e,%xmm11,%xmm10
  408b43:	c4 41 29 fe d3       	vpaddd %xmm11,%xmm10,%xmm10
  408b48:	c4 63 79 16 d2 01    	vpextrd $0x1,%xmm10,%edx
  408b4e:	c5 79 7e d0          	vmovd  %xmm10,%eax
  408b52:	01 d0                	add    %edx,%eax
  408b54:	c5 7b 2a d0          	vcvtsi2sd %eax,%xmm0,%xmm10
  408b58:	c4 41 2b 58 dd       	vaddsd %xmm13,%xmm10,%xmm11
  408b5d:	62 53 fd 48 3b ca 01 	vextracti64x4 $0x1,%zmm9,%ymm10
  408b64:	c4 41 2d fe c9       	vpaddd %ymm9,%ymm10,%ymm9
  408b69:	62 53 fd 28 39 ca 01 	vextracti64x2 $0x1,%ymm9,%xmm10
  408b70:	c4 41 29 fe d1       	vpaddd %xmm9,%xmm10,%xmm10
  408b75:	c4 41 79 70 ca 4e    	vpshufd $0x4e,%xmm10,%xmm9
  408b7b:	c4 41 31 fe ca       	vpaddd %xmm10,%xmm9,%xmm9
  408b80:	c5 79 7e ca          	vmovd  %xmm9,%edx
  408b84:	c4 63 79 16 c8 01    	vpextrd $0x1,%xmm9,%eax
  408b8a:	01 d0                	add    %edx,%eax
  408b8c:	c5 7b 2a c8          	vcvtsi2sd %eax,%xmm0,%xmm9
  408b90:	c4 41 33 58 db       	vaddsd %xmm11,%xmm9,%xmm11
  408b95:	62 53 fd 48 3b c1 01 	vextracti64x4 $0x1,%zmm8,%ymm9
  408b9c:	c4 41 35 fe c0       	vpaddd %ymm8,%ymm9,%ymm8
  408ba1:	62 53 fd 28 39 c1 01 	vextracti64x2 $0x1,%ymm8,%xmm9
  408ba8:	c4 41 31 fe c8       	vpaddd %xmm8,%xmm9,%xmm9
  408bad:	c4 41 79 70 c1 4e    	vpshufd $0x4e,%xmm9,%xmm8
  408bb3:	c4 41 39 fe c1       	vpaddd %xmm9,%xmm8,%xmm8
  408bb8:	62 d3 fd 48 3b d1 01 	vextracti64x4 $0x1,%zmm2,%ymm9
  408bbf:	c4 c1 6d fe d1       	vpaddd %ymm9,%ymm2,%ymm2
  408bc4:	62 d3 fd 28 39 d1 01 	vextracti64x2 $0x1,%ymm2,%xmm9
  408bcb:	c5 79 7e c2          	vmovd  %xmm8,%edx
  408bcf:	c5 31 fe ca          	vpaddd %xmm2,%xmm9,%xmm9
  408bd3:	c4 63 79 16 c0 01    	vpextrd $0x1,%xmm8,%eax
  408bd9:	01 d0                	add    %edx,%eax
  408bdb:	c4 c1 79 70 d1 4e    	vpshufd $0x4e,%xmm9,%xmm2
  408be1:	c4 c1 69 fe d1       	vpaddd %xmm9,%xmm2,%xmm2
  408be6:	c5 7b 2a c0          	vcvtsi2sd %eax,%xmm0,%xmm8
  408bea:	c5 f9 7e d2          	vmovd  %xmm2,%edx
  408bee:	c4 e3 79 16 d0 01    	vpextrd $0x1,%xmm2,%eax
  408bf4:	01 d0                	add    %edx,%eax
  408bf6:	c5 fb 2a d0          	vcvtsi2sd %eax,%xmm0,%xmm2
  408bfa:	c4 41 3b 58 c3       	vaddsd %xmm11,%xmm8,%xmm8
  408bff:	c4 41 6b 58 c0       	vaddsd %xmm8,%xmm2,%xmm8
  408c04:	62 f3 fd 48 3b fa 01 	vextracti64x4 $0x1,%zmm7,%ymm2
  408c0b:	c5 ed fe d7          	vpaddd %ymm7,%ymm2,%ymm2
  408c0f:	62 f3 fd 28 39 d7 01 	vextracti64x2 $0x1,%ymm2,%xmm7
  408c16:	c5 e9 fe d7          	vpaddd %xmm7,%xmm2,%xmm2
  408c1a:	c5 f9 70 fa 4e       	vpshufd $0x4e,%xmm2,%xmm7
  408c1f:	c5 c1 fe d2          	vpaddd %xmm2,%xmm7,%xmm2
  408c23:	c5 f9 7e d2          	vmovd  %xmm2,%edx
  408c27:	c4 e3 79 16 d0 01    	vpextrd $0x1,%xmm2,%eax
  408c2d:	01 d0                	add    %edx,%eax
  408c2f:	c5 fb 2a d0          	vcvtsi2sd %eax,%xmm0,%xmm2
  408c33:	c4 41 6b 58 c0       	vaddsd %xmm8,%xmm2,%xmm8
  408c38:	62 f3 fd 48 3b ca 01 	vextracti64x4 $0x1,%zmm1,%ymm2
  408c3f:	c5 f5 fe ca          	vpaddd %ymm2,%ymm1,%ymm1
  408c43:	62 f3 fd 28 39 ca 01 	vextracti64x2 $0x1,%ymm1,%xmm2
  408c4a:	c5 f1 fe ca          	vpaddd %xmm2,%xmm1,%xmm1
  408c4e:	c5 f9 70 d1 4e       	vpshufd $0x4e,%xmm1,%xmm2
  408c53:	c5 e9 fe c9          	vpaddd %xmm1,%xmm2,%xmm1
  408c57:	c5 f9 7e ca          	vmovd  %xmm1,%edx
  408c5b:	c4 e3 79 16 c8 01    	vpextrd $0x1,%xmm1,%eax
  408c61:	01 d0                	add    %edx,%eax
  408c63:	c5 fb 2a c8          	vcvtsi2sd %eax,%xmm0,%xmm1
  408c67:	c4 c1 73 58 d0       	vaddsd %xmm8,%xmm1,%xmm2
  408c6c:	62 f3 fd 48 3b f1 01 	vextracti64x4 $0x1,%zmm6,%ymm1
  408c73:	c5 f5 fe ce          	vpaddd %ymm6,%ymm1,%ymm1
  408c77:	62 f3 fd 28 39 ce 01 	vextracti64x2 $0x1,%ymm1,%xmm6
  408c7e:	c5 c9 fe f1          	vpaddd %xmm1,%xmm6,%xmm6
  408c82:	c5 f9 70 ce 4e       	vpshufd $0x4e,%xmm6,%xmm1
  408c87:	c5 f1 fe ce          	vpaddd %xmm6,%xmm1,%xmm1
  408c8b:	c5 f9 7e ca          	vmovd  %xmm1,%edx
  408c8f:	c4 e3 79 16 c8 01    	vpextrd $0x1,%xmm1,%eax
  408c95:	01 d0                	add    %edx,%eax
  408c97:	c5 fb 2a c8          	vcvtsi2sd %eax,%xmm0,%xmm1
  408c9b:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  408c9f:	62 f3 fd 48 3b e9 01 	vextracti64x4 $0x1,%zmm5,%ymm1
  408ca6:	c5 f5 fe cd          	vpaddd %ymm5,%ymm1,%ymm1
  408caa:	62 f3 fd 28 39 cd 01 	vextracti64x2 $0x1,%ymm1,%xmm5
  408cb1:	c5 d1 fe e9          	vpaddd %xmm1,%xmm5,%xmm5
  408cb5:	c5 f9 70 cd 4e       	vpshufd $0x4e,%xmm5,%xmm1
  408cba:	c5 f1 fe cd          	vpaddd %xmm5,%xmm1,%xmm1
  408cbe:	c5 f9 7e ca          	vmovd  %xmm1,%edx
  408cc2:	c4 e3 79 16 c8 01    	vpextrd $0x1,%xmm1,%eax
  408cc8:	01 d0                	add    %edx,%eax
  408cca:	c5 fb 2a c8          	vcvtsi2sd %eax,%xmm0,%xmm1
  408cce:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  408cd2:	62 f3 fd 48 3b e1 01 	vextracti64x4 $0x1,%zmm4,%ymm1
  408cd9:	c5 f5 fe cc          	vpaddd %ymm4,%ymm1,%ymm1
  408cdd:	62 f3 fd 28 39 cc 01 	vextracti64x2 $0x1,%ymm1,%xmm4
  408ce4:	c5 d9 fe e1          	vpaddd %xmm1,%xmm4,%xmm4
  408ce8:	c5 f9 70 cc 4e       	vpshufd $0x4e,%xmm4,%xmm1
  408ced:	c5 f1 fe cc          	vpaddd %xmm4,%xmm1,%xmm1
  408cf1:	c5 f9 7e ca          	vmovd  %xmm1,%edx
  408cf5:	c4 e3 79 16 c8 01    	vpextrd $0x1,%xmm1,%eax
  408cfb:	01 d0                	add    %edx,%eax
  408cfd:	c5 fb 2a c8          	vcvtsi2sd %eax,%xmm0,%xmm1
  408d01:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  408d05:	62 f3 fd 48 3b d9 01 	vextracti64x4 $0x1,%zmm3,%ymm1
  408d0c:	c5 f5 fe cb          	vpaddd %ymm3,%ymm1,%ymm1
  408d10:	62 f3 fd 28 39 cb 01 	vextracti64x2 $0x1,%ymm1,%xmm3
  408d17:	c5 e1 fe d9          	vpaddd %xmm1,%xmm3,%xmm3
  408d1b:	c5 f9 70 cb 4e       	vpshufd $0x4e,%xmm3,%xmm1
  408d20:	c5 f1 fe cb          	vpaddd %xmm3,%xmm1,%xmm1
  408d24:	c5 f9 7e ca          	vmovd  %xmm1,%edx
  408d28:	c4 e3 79 16 c8 01    	vpextrd $0x1,%xmm1,%eax
  408d2e:	01 d0                	add    %edx,%eax
  408d30:	c5 fb 2a c0          	vcvtsi2sd %eax,%xmm0,%xmm0
  408d34:	c5 fb 58 f2          	vaddsd %xmm2,%xmm0,%xmm6
  408d38:	c4 e1 f9 7e f3       	vmovq  %xmm6,%rbx
  408d3d:	c5 f8 77             	vzeroupper 
  408d40:	e9 6a ec ff ff       	jmpq   4079af <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x5f>
  408d45:	31 c0                	xor    %eax,%eax
  408d47:	ba 12 00 00 00       	mov    $0x12,%edx
  408d4c:	be 23 10 00 00       	mov    $0x1023,%esi
  408d51:	bf 9e 00 00 00       	mov    $0x9e,%edi
  408d56:	e8 f5 a2 ff ff       	callq  403050 <syscall@plt>
  408d5b:	48 85 c0             	test   %rax,%rax
  408d5e:	0f 94 c0             	sete   %al
  408d61:	64 88 04 25 f8 ff ff 	mov    %al,%fs:0xfffffffffffffff8
  408d68:	ff 
  408d69:	64 c6 04 25 f0 ff ff 	movb   $0x1,%fs:0xfffffffffffffff0
  408d70:	ff 01 
  408d72:	e9 27 ec ff ff       	jmpq   40799e <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x4e>
  408d77:	48 8d 9c 24 80 01 00 	lea    0x180(%rsp),%rbx
  408d7e:	00 
  408d7f:	48 89 df             	mov    %rbx,%rdi
  408d82:	ba 00 04 00 00       	mov    $0x400,%edx
  408d87:	be 01 00 00 00       	mov    $0x1,%esi
  408d8c:	e8 0f a4 ff ff       	callq  4031a0 <memset@plt>
  408d91:	48 8d 8c 24 80 05 00 	lea    0x580(%rsp),%rcx
  408d98:	00 
  408d99:	48 89 cf             	mov    %rcx,%rdi
  408d9c:	ba 00 04 00 00       	mov    $0x400,%edx
  408da1:	be 01 00 00 00       	mov    $0x1,%esi
  408da6:	e8 f5 a3 ff ff       	callq  4031a0 <memset@plt>
  408dab:	48 89 c1             	mov    %rax,%rcx
  408dae:	b8 40 00 00 00       	mov    $0x40,%eax
  408db3:	c4 e2 7b 4b 24 03    	tileloadd (%rbx,%rax,1),%tmm4
  408db9:	c4 e2 7b 4b 2c 01    	tileloadd (%rcx,%rax,1),%tmm5
  408dbf:	ba 00 04 00 00       	mov    $0x400,%edx
  408dc4:	c4 e2 7b 49 c0       	tilezero %tmm0
  408dc9:	c4 e2 7b 49 c8       	tilezero %tmm1
  408dce:	c4 e2 7b 49 d0       	tilezero %tmm2
  408dd3:	c4 e2 7b 49 d8       	tilezero %tmm3
  408dd8:	b8 00 01 00 00       	mov    $0x100,%eax
  408ddd:	0f 1f 00             	nopl   (%rax)
  408de0:	c4 e2 53 5e c4       	tdpbssd %tmm5,%tmm4,%tmm0
  408de5:	c4 e2 53 5e cc       	tdpbssd %tmm5,%tmm4,%tmm1
  408dea:	c4 e2 53 5e d4       	tdpbssd %tmm5,%tmm4,%tmm2
  408def:	c4 e2 53 5e dc       	tdpbssd %tmm5,%tmm4,%tmm3
  408df4:	ff c8                	dec    %eax
  408df6:	75 e8                	jne    408de0 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x1490>
  408df8:	ff ca                	dec    %edx
  408dfa:	75 c8                	jne    408dc4 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x1474>
  408dfc:	48 8d 8c 24 80 09 00 	lea    0x980(%rsp),%rcx
  408e03:	00 
  408e04:	b8 40 00 00 00       	mov    $0x40,%eax
  408e09:	c4 e2 7a 4b 04 01    	tilestored %tmm0,(%rcx,%rax,1)
  408e0f:	48 8d 94 24 80 0d 00 	lea    0xd80(%rsp),%rdx
  408e16:	00 
  408e17:	c4 e2 7a 4b 0c 02    	tilestored %tmm1,(%rdx,%rax,1)
  408e1d:	48 8d 94 24 80 11 00 	lea    0x1180(%rsp),%rdx
  408e24:	00 
  408e25:	c4 e2 7a 4b 14 02    	tilestored %tmm2,(%rdx,%rax,1)
  408e2b:	48 8d 94 24 80 15 00 	lea    0x1580(%rsp),%rdx
  408e32:	00 
  408e33:	c4 e2 7a 4b 1c 02    	tilestored %tmm3,(%rdx,%rax,1)
  408e39:	62 61 7d 28 6f 0d 1d 	vmovdqa32 0xab1d(%rip),%ymm25        # 413960 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x200>
  408e40:	ab 00 00 
  408e43:	c4 e2 7d 58 1d 34 ab 	vpbroadcastd 0xab34(%rip),%ymm3        # 413980 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x220>
  408e4a:	00 00 
  408e4c:	48 8b 1d 4d ab 00 00 	mov    0xab4d(%rip),%rbx        # 4139a0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x240>
  408e53:	62 61 7d 28 6f 05 23 	vmovdqa32 0xab23(%rip),%ymm24        # 413980 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x220>
  408e5a:	ab 00 00 
  408e5d:	62 e2 7d 28 58 3d 59 	vpbroadcastd 0xab59(%rip),%ymm23        # 4139c0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x260>
  408e64:	ab 00 00 
  408e67:	45 31 ed             	xor    %r13d,%r13d
  408e6a:	c5 fd 7f 9c 24 20 01 	vmovdqa %ymm3,0x120(%rsp)
  408e71:	00 00 
  408e73:	62 01 7d 28 6f d1    	vmovdqa32 %ymm25,%ymm26
  408e79:	48 81 c1 00 04 00 00 	add    $0x400,%rcx
  408e80:	48 8d 91 00 fc ff ff 	lea    -0x400(%rcx),%rdx
  408e87:	62 01 25 00 ef db    	vpxord %xmm27,%xmm27,%xmm27
  408e8d:	c5 fd 6f 32          	vmovdqa (%rdx),%ymm6
  408e91:	c5 fd 6f 9a 20 01 00 	vmovdqa 0x120(%rdx),%ymm3
  408e98:	00 
  408e99:	62 b3 7d 28 39 f5 01 	vextracti32x4 $0x1,%ymm6,%xmm21
  408ea0:	c5 fd 6f 72 40       	vmovdqa 0x40(%rdx),%ymm6
  408ea5:	c5 fd 6f 7a 20       	vmovdqa 0x20(%rdx),%ymm7
  408eaa:	c4 e3 7d 39 f1 01    	vextracti128 $0x1,%ymm6,%xmm1
  408eb0:	c5 fd 6f 72 60       	vmovdqa 0x60(%rdx),%ymm6
  408eb5:	c4 e3 7d 39 dd 01    	vextracti128 $0x1,%ymm3,%xmm5
  408ebb:	c4 e3 7d 39 f0 01    	vextracti128 $0x1,%ymm6,%xmm0
  408ec1:	c5 fd 6f b2 80 00 00 	vmovdqa 0x80(%rdx),%ymm6
  408ec8:	00 
  408ec9:	c5 fe e6 c0          	vcvtdq2pd %xmm0,%ymm0
  408ecd:	c4 c3 7d 39 f5 01    	vextracti128 $0x1,%ymm6,%xmm13
  408ed3:	c5 fd 6f b2 a0 00 00 	vmovdqa 0xa0(%rdx),%ymm6
  408eda:	00 
  408edb:	c5 fd 29 44 24 60    	vmovapd %ymm0,0x60(%rsp)
  408ee1:	c4 c3 7d 39 f4 01    	vextracti128 $0x1,%ymm6,%xmm12
  408ee7:	c5 fd 6f b2 c0 00 00 	vmovdqa 0xc0(%rdx),%ymm6
  408eee:	00 
  408eef:	c5 fd 6f 82 a0 01 00 	vmovdqa 0x1a0(%rdx),%ymm0
  408ef6:	00 
  408ef7:	c5 fd 6f 9a 40 01 00 	vmovdqa 0x140(%rdx),%ymm3
  408efe:	00 
  408eff:	c4 c3 7d 39 f1 01    	vextracti128 $0x1,%ymm6,%xmm9
  408f05:	c5 fd 6f b2 e0 00 00 	vmovdqa 0xe0(%rdx),%ymm6
  408f0c:	00 
  408f0d:	62 93 7d 28 39 c7 01 	vextracti32x4 $0x1,%ymm0,%xmm31
  408f14:	62 61 7e 28 e6 72 02 	vcvtdq2pd 0x20(%rdx),%ymm30
  408f1b:	62 61 7e 28 e6 6a 04 	vcvtdq2pd 0x40(%rdx),%ymm29
  408f22:	c5 7e e6 b2 40 01 00 	vcvtdq2pd 0x140(%rdx),%ymm14
  408f29:	00 
  408f2a:	62 e1 7e 28 e6 32    	vcvtdq2pd (%rdx),%ymm22
  408f30:	62 e1 7e 28 e6 5a 06 	vcvtdq2pd 0x60(%rdx),%ymm19
  408f37:	62 e1 7e 28 e6 52 08 	vcvtdq2pd 0x80(%rdx),%ymm18
  408f3e:	62 e1 7e 28 e6 4a 0a 	vcvtdq2pd 0xa0(%rdx),%ymm17
  408f45:	62 e1 7e 28 e6 42 0c 	vcvtdq2pd 0xc0(%rdx),%ymm16
  408f4c:	c5 7e e6 ba e0 00 00 	vcvtdq2pd 0xe0(%rdx),%ymm15
  408f53:	00 
  408f54:	62 61 7e 28 e6 62 10 	vcvtdq2pd 0x100(%rdx),%ymm28
  408f5b:	62 61 7e 28 e6 4a 12 	vcvtdq2pd 0x120(%rdx),%ymm25
  408f62:	c5 7e e6 9a 60 01 00 	vcvtdq2pd 0x160(%rdx),%ymm11
  408f69:	00 
  408f6a:	c5 7e e6 92 80 01 00 	vcvtdq2pd 0x180(%rdx),%ymm10
  408f71:	00 
  408f72:	c5 7e e6 82 a0 01 00 	vcvtdq2pd 0x1a0(%rdx),%ymm8
  408f79:	00 
  408f7a:	c5 fd 6f 92 80 01 00 	vmovdqa 0x180(%rdx),%ymm2
  408f81:	00 
  408f82:	62 91 7e 28 e6 c7    	vcvtdq2pd %xmm31,%ymm0
  408f88:	62 b3 7d 28 39 fc 01 	vextracti32x4 $0x1,%ymm7,%xmm20
  408f8f:	62 61 7e 28 e6 7a 1c 	vcvtdq2pd 0x1c0(%rdx),%ymm31
  408f96:	c4 e3 7d 39 f7 01    	vextracti128 $0x1,%ymm6,%xmm7
  408f9c:	c4 e3 7d 39 dc 01    	vextracti128 $0x1,%ymm3,%xmm4
  408fa2:	c5 fd 6f b2 00 01 00 	vmovdqa 0x100(%rdx),%ymm6
  408fa9:	00 
  408faa:	c5 fd 6f 9a 60 01 00 	vmovdqa 0x160(%rdx),%ymm3
  408fb1:	00 
  408fb2:	c5 fd 29 84 24 80 00 	vmovapd %ymm0,0x80(%rsp)
  408fb9:	00 00 
  408fbb:	c5 fe e6 c9          	vcvtdq2pd %xmm1,%ymm1
  408fbf:	c5 fd 29 4c 24 40    	vmovapd %ymm1,0x40(%rsp)
  408fc5:	62 61 fd 28 29 7c 24 	vmovapd %ymm31,0xa0(%rsp)
  408fcc:	05 
  408fcd:	c5 fd 6f 82 c0 01 00 	vmovdqa 0x1c0(%rdx),%ymm0
  408fd4:	00 
  408fd5:	62 e1 fd 08 13 74 24 	vmovlpd %xmm22,0x38(%rsp)
  408fdc:	07 
  408fdd:	62 93 7d 28 39 c7 01 	vextracti32x4 $0x1,%ymm0,%xmm31
  408fe4:	62 91 7e 28 e6 c7    	vcvtdq2pd %xmm31,%ymm0
  408fea:	c5 fd 29 84 24 c0 00 	vmovapd %ymm0,0xc0(%rsp)
  408ff1:	00 00 
  408ff3:	c5 fd 6f 82 e0 01 00 	vmovdqa 0x1e0(%rdx),%ymm0
  408ffa:	00 
  408ffb:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
  409000:	62 61 7e 28 e6 7a 1e 	vcvtdq2pd 0x1e0(%rdx),%ymm31
  409007:	62 61 fd 28 29 7c 24 	vmovapd %ymm31,0xe0(%rsp)
  40900e:	07 
  40900f:	62 93 7d 28 39 c7 01 	vextracti32x4 $0x1,%ymm0,%xmm31
  409016:	c4 e1 f9 6e c8       	vmovq  %rax,%xmm1
  40901b:	62 91 7e 28 e6 c7    	vcvtdq2pd %xmm31,%ymm0
  409021:	c5 fd 29 84 24 00 01 	vmovapd %ymm0,0x100(%rsp)
  409028:	00 00 
  40902a:	c4 e1 f9 6e c3       	vmovq  %rbx,%xmm0
  40902f:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  409033:	62 b1 cd 00 15 ce    	vunpckhpd %xmm22,%xmm22,%xmm1
  409039:	62 a3 fd 28 19 f6 01 	vextractf64x2 $0x1,%ymm22,%xmm22
  409040:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  409044:	62 e1 fd 08 13 74 24 	vmovlpd %xmm22,0x38(%rsp)
  40904b:	07 
  40904c:	48 8b 74 24 38       	mov    0x38(%rsp),%rsi
  409051:	c4 e1 f9 7e c8       	vmovq  %xmm1,%rax
  409056:	62 61 fd 08 6e f8    	vmovq  %rax,%xmm31
  40905c:	c4 e1 f9 6e ce       	vmovq  %rsi,%xmm1
  409061:	62 91 f7 08 58 cf    	vaddsd %xmm31,%xmm1,%xmm1
  409067:	62 21 cd 00 15 fe    	vunpckhpd %xmm22,%xmm22,%xmm31
  40906d:	62 a1 7e 28 e6 ed    	vcvtdq2pd %xmm21,%ymm21
  409073:	62 f1 87 00 58 c9    	vaddsd %xmm1,%xmm31,%xmm1
  409079:	62 e1 fd 08 13 6c 24 	vmovlpd %xmm21,0x38(%rsp)
  409080:	07 
  409081:	48 8b 74 24 38       	mov    0x38(%rsp),%rsi
  409086:	c4 e1 f9 7e c8       	vmovq  %xmm1,%rax
  40908b:	62 e1 fd 08 6e f0    	vmovq  %rax,%xmm22
  409091:	c4 e1 f9 6e ce       	vmovq  %rsi,%xmm1
  409096:	62 b1 f7 08 58 ce    	vaddsd %xmm22,%xmm1,%xmm1
  40909c:	62 21 d5 00 15 fd    	vunpckhpd %xmm21,%xmm21,%xmm31
  4090a2:	62 a3 fd 28 19 ed 01 	vextractf64x2 $0x1,%ymm21,%xmm21
  4090a9:	62 e1 fd 08 13 6c 24 	vmovlpd %xmm21,0x38(%rsp)
  4090b0:	07 
  4090b1:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
  4090b6:	62 61 87 00 58 f9    	vaddsd %xmm1,%xmm31,%xmm31
  4090bc:	c4 e1 f9 6e c8       	vmovq  %rax,%xmm1
  4090c1:	62 61 fd 08 13 74 24 	vmovlpd %xmm30,0x38(%rsp)
  4090c8:	07 
  4090c9:	62 01 f7 08 58 ff    	vaddsd %xmm31,%xmm1,%xmm31
  4090cf:	62 a1 d5 00 15 f5    	vunpckhpd %xmm21,%xmm21,%xmm22
  4090d5:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
  4090da:	62 81 cf 00 58 f7    	vaddsd %xmm31,%xmm22,%xmm22
  4090e0:	c4 e1 f9 6e c8       	vmovq  %rax,%xmm1
  4090e5:	62 01 8d 00 15 fe    	vunpckhpd %xmm30,%xmm30,%xmm31
  4090eb:	62 a1 f7 08 58 f6    	vaddsd %xmm22,%xmm1,%xmm22
  4090f1:	62 a1 7e 28 e6 e4    	vcvtdq2pd %xmm20,%ymm20
  4090f7:	c5 fd 28 4c 24 40    	vmovapd 0x40(%rsp),%ymm1
  4090fd:	62 21 87 00 58 fe    	vaddsd %xmm22,%xmm31,%xmm31
  409103:	62 23 fd 28 19 f6 01 	vextractf64x2 $0x1,%ymm30,%xmm22
  40910a:	62 e1 fd 08 13 74 24 	vmovlpd %xmm22,0x38(%rsp)
  409111:	07 
  409112:	62 61 ff 08 10 74 24 	vmovsd 0x38(%rsp),%xmm30
  409119:	07 
  40911a:	62 a1 cd 00 15 f6    	vunpckhpd %xmm22,%xmm22,%xmm22
  409120:	62 01 8f 00 58 f7    	vaddsd %xmm31,%xmm30,%xmm30
  409126:	62 e1 fd 08 13 64 24 	vmovlpd %xmm20,0x38(%rsp)
  40912d:	07 
  40912e:	62 61 ff 08 10 7c 24 	vmovsd 0x38(%rsp),%xmm31
  409135:	07 
  409136:	62 81 cf 00 58 f6    	vaddsd %xmm30,%xmm22,%xmm22
  40913c:	62 21 dd 00 15 f4    	vunpckhpd %xmm20,%xmm20,%xmm30
  409142:	62 a3 fd 28 19 e4 01 	vextractf64x2 $0x1,%ymm20,%xmm20
  409149:	62 a1 87 00 58 f6    	vaddsd %xmm22,%xmm31,%xmm22
  40914f:	62 e1 fd 08 13 64 24 	vmovlpd %xmm20,0x38(%rsp)
  409156:	07 
  409157:	62 a1 dd 00 15 ec    	vunpckhpd %xmm20,%xmm20,%xmm21
  40915d:	62 21 8f 00 58 f6    	vaddsd %xmm22,%xmm30,%xmm30
  409163:	62 e1 ff 08 10 74 24 	vmovsd 0x38(%rsp),%xmm22
  40916a:	07 
  40916b:	62 61 fd 08 13 6c 24 	vmovlpd %xmm29,0x38(%rsp)
  409172:	07 
  409173:	62 81 cf 00 58 f6    	vaddsd %xmm30,%xmm22,%xmm22
  409179:	62 61 ff 08 10 74 24 	vmovsd 0x38(%rsp),%xmm30
  409180:	07 
  409181:	c5 f9 13 4c 24 40    	vmovlpd %xmm1,0x40(%rsp)
  409187:	62 a1 d7 00 58 ee    	vaddsd %xmm22,%xmm21,%xmm21
  40918d:	62 81 95 00 15 f5    	vunpckhpd %xmm29,%xmm29,%xmm22
  409193:	c4 41 7e e6 ed       	vcvtdq2pd %xmm13,%ymm13
  409198:	62 a1 8f 00 58 ed    	vaddsd %xmm21,%xmm30,%xmm21
  40919e:	c4 41 7e e6 e4       	vcvtdq2pd %xmm12,%ymm12
  4091a3:	c4 41 7e e6 c9       	vcvtdq2pd %xmm9,%ymm9
  4091a8:	62 a1 cf 00 58 f5    	vaddsd %xmm21,%xmm22,%xmm22
  4091ae:	62 23 fd 28 19 ed 01 	vextractf64x2 $0x1,%ymm29,%xmm21
  4091b5:	62 e1 fd 08 13 6c 24 	vmovlpd %xmm21,0x38(%rsp)
  4091bc:	07 
  4091bd:	62 61 ff 08 10 6c 24 	vmovsd 0x38(%rsp),%xmm29
  4091c4:	07 
  4091c5:	62 a1 d5 00 15 ed    	vunpckhpd %xmm21,%xmm21,%xmm21
  4091cb:	62 a1 97 00 58 f6    	vaddsd %xmm22,%xmm29,%xmm22
  4091d1:	62 61 ff 08 10 6c 24 	vmovsd 0x40(%rsp),%xmm29
  4091d8:	08 
  4091d9:	62 e1 fd 08 13 5c 24 	vmovlpd %xmm19,0x40(%rsp)
  4091e0:	08 
  4091e1:	62 a1 d7 00 58 ee    	vaddsd %xmm22,%xmm21,%xmm21
  4091e7:	62 e1 f5 08 15 f1    	vunpckhpd %xmm1,%xmm1,%xmm22
  4091ed:	62 f3 fd 28 19 c9 01 	vextractf64x2 $0x1,%ymm1,%xmm1
  4091f4:	62 a1 97 00 58 ed    	vaddsd %xmm21,%xmm29,%xmm21
  4091fa:	62 e1 f5 08 15 e1    	vunpckhpd %xmm1,%xmm1,%xmm20
  409200:	c5 fe e6 ff          	vcvtdq2pd %xmm7,%ymm7
  409204:	62 a1 cf 00 58 f5    	vaddsd %xmm21,%xmm22,%xmm22
  40920a:	c4 e3 7d 39 f6 01    	vextracti128 $0x1,%ymm6,%xmm6
  409210:	c5 fe e6 f6          	vcvtdq2pd %xmm6,%ymm6
  409214:	62 a1 f7 08 58 ee    	vaddsd %xmm22,%xmm1,%xmm21
  40921a:	62 e1 ff 08 10 74 24 	vmovsd 0x40(%rsp),%xmm22
  409221:	08 
  409222:	c5 fe e6 ed          	vcvtdq2pd %xmm5,%ymm5
  409226:	62 a1 df 00 58 e5    	vaddsd %xmm21,%xmm20,%xmm20
  40922c:	62 a1 e5 00 15 eb    	vunpckhpd %xmm19,%xmm19,%xmm21
  409232:	62 a3 fd 28 19 db 01 	vextractf64x2 $0x1,%ymm19,%xmm19
  409239:	62 a1 cf 00 58 e4    	vaddsd %xmm20,%xmm22,%xmm20
  40923f:	62 e1 fd 08 13 5c 24 	vmovlpd %xmm19,0x40(%rsp)
  409246:	08 
  409247:	62 e1 ff 08 10 74 24 	vmovsd 0x40(%rsp),%xmm22
  40924e:	08 
  40924f:	62 a1 d7 00 58 ec    	vaddsd %xmm20,%xmm21,%xmm21
  409255:	c5 fd 28 44 24 60    	vmovapd 0x60(%rsp),%ymm0
  40925b:	62 a1 e5 00 15 e3    	vunpckhpd %xmm19,%xmm19,%xmm20
  409261:	62 a1 cf 00 58 ed    	vaddsd %xmm21,%xmm22,%xmm21
  409267:	c5 f9 13 44 24 60    	vmovlpd %xmm0,0x60(%rsp)
  40926d:	62 e1 ff 08 10 74 24 	vmovsd 0x60(%rsp),%xmm22
  409274:	0c 
  409275:	62 a1 df 00 58 e5    	vaddsd %xmm21,%xmm20,%xmm20
  40927b:	62 e1 fd 08 15 e8    	vunpckhpd %xmm0,%xmm0,%xmm21
  409281:	62 f3 fd 28 19 c0 01 	vextractf64x2 $0x1,%ymm0,%xmm0
  409288:	62 a1 cf 00 58 e4    	vaddsd %xmm20,%xmm22,%xmm20
  40928e:	62 e1 fd 08 15 d8    	vunpckhpd %xmm0,%xmm0,%xmm19
  409294:	62 e1 fd 08 13 54 24 	vmovlpd %xmm18,0x60(%rsp)
  40929b:	0c 
  40929c:	62 a1 d7 00 58 ec    	vaddsd %xmm20,%xmm21,%xmm21
  4092a2:	c5 fe e6 e4          	vcvtdq2pd %xmm4,%ymm4
  4092a6:	c4 e3 7d 39 db 01    	vextracti128 $0x1,%ymm3,%xmm3
  4092ac:	62 a1 ff 08 58 e5    	vaddsd %xmm21,%xmm0,%xmm20
  4092b2:	62 e1 ff 08 10 6c 24 	vmovsd 0x60(%rsp),%xmm21
  4092b9:	0c 
  4092ba:	c5 fe e6 db          	vcvtdq2pd %xmm3,%ymm3
  4092be:	62 a1 e7 00 58 dc    	vaddsd %xmm20,%xmm19,%xmm19
  4092c4:	62 a1 ed 00 15 e2    	vunpckhpd %xmm18,%xmm18,%xmm20
  4092ca:	62 a3 fd 28 19 d2 01 	vextractf64x2 $0x1,%ymm18,%xmm18
  4092d1:	62 a1 d7 00 58 db    	vaddsd %xmm19,%xmm21,%xmm19
  4092d7:	62 e1 fd 08 13 54 24 	vmovlpd %xmm18,0x60(%rsp)
  4092de:	0c 
  4092df:	62 e1 ff 08 10 6c 24 	vmovsd 0x60(%rsp),%xmm21
  4092e6:	0c 
  4092e7:	62 a1 df 00 58 e3    	vaddsd %xmm19,%xmm20,%xmm20
  4092ed:	62 a1 ed 00 15 da    	vunpckhpd %xmm18,%xmm18,%xmm19
  4092f3:	c5 79 13 6c 24 60    	vmovlpd %xmm13,0x60(%rsp)
  4092f9:	62 a1 d7 00 58 e4    	vaddsd %xmm20,%xmm21,%xmm20
  4092ff:	62 e1 ff 08 10 6c 24 	vmovsd 0x60(%rsp),%xmm21
  409306:	0c 
  409307:	62 e1 fd 08 13 4c 24 	vmovlpd %xmm17,0x60(%rsp)
  40930e:	0c 
  40930f:	62 a1 e7 00 58 dc    	vaddsd %xmm20,%xmm19,%xmm19
  409315:	62 c1 95 08 15 e5    	vunpckhpd %xmm13,%xmm13,%xmm20
  40931b:	62 53 fd 28 19 ed 01 	vextractf64x2 $0x1,%ymm13,%xmm13
  409322:	62 a1 d7 00 58 db    	vaddsd %xmm19,%xmm21,%xmm19
  409328:	62 c1 95 08 15 d5    	vunpckhpd %xmm13,%xmm13,%xmm18
  40932e:	c4 e3 7d 39 d2 01    	vextracti128 $0x1,%ymm2,%xmm2
  409334:	62 a1 df 00 58 e3    	vaddsd %xmm19,%xmm20,%xmm20
  40933a:	c5 fe e6 d2          	vcvtdq2pd %xmm2,%ymm2
  40933e:	48 81 c2 00 02 00 00 	add    $0x200,%rdx
  409345:	62 a1 97 08 58 dc    	vaddsd %xmm20,%xmm13,%xmm19
  40934b:	62 e1 ff 08 10 64 24 	vmovsd 0x60(%rsp),%xmm20
  409352:	0c 
  409353:	62 43 fd 28 19 cd 01 	vextractf64x2 $0x1,%ymm25,%xmm13
  40935a:	62 a1 ef 00 58 d3    	vaddsd %xmm19,%xmm18,%xmm18
  409360:	62 a1 f5 00 15 d9    	vunpckhpd %xmm17,%xmm17,%xmm19
  409366:	62 a3 fd 28 19 c9 01 	vextractf64x2 $0x1,%ymm17,%xmm17
  40936d:	62 a1 df 00 58 d2    	vaddsd %xmm18,%xmm20,%xmm18
  409373:	62 e1 fd 08 13 4c 24 	vmovlpd %xmm17,0x60(%rsp)
  40937a:	0c 
  40937b:	62 e1 ff 08 10 64 24 	vmovsd 0x60(%rsp),%xmm20
  409382:	0c 
  409383:	62 a1 e7 00 58 da    	vaddsd %xmm18,%xmm19,%xmm19
  409389:	62 a1 f5 00 15 d1    	vunpckhpd %xmm17,%xmm17,%xmm18
  40938f:	c5 79 13 64 24 60    	vmovlpd %xmm12,0x60(%rsp)
  409395:	62 a1 df 00 58 db    	vaddsd %xmm19,%xmm20,%xmm19
  40939b:	62 e1 ff 08 10 64 24 	vmovsd 0x60(%rsp),%xmm20
  4093a2:	0c 
  4093a3:	62 e1 fd 08 13 44 24 	vmovlpd %xmm16,0x60(%rsp)
  4093aa:	0c 
  4093ab:	62 a1 ef 00 58 d3    	vaddsd %xmm19,%xmm18,%xmm18
  4093b1:	62 c1 9d 08 15 dc    	vunpckhpd %xmm12,%xmm12,%xmm19
  4093b7:	62 53 fd 28 19 e4 01 	vextractf64x2 $0x1,%ymm12,%xmm12
  4093be:	62 a1 df 00 58 d2    	vaddsd %xmm18,%xmm20,%xmm18
  4093c4:	62 c1 9d 08 15 cc    	vunpckhpd %xmm12,%xmm12,%xmm17
  4093ca:	62 a1 e7 00 58 da    	vaddsd %xmm18,%xmm19,%xmm19
  4093d0:	62 a1 9f 08 58 d3    	vaddsd %xmm19,%xmm12,%xmm18
  4093d6:	62 e1 ff 08 10 5c 24 	vmovsd 0x60(%rsp),%xmm19
  4093dd:	0c 
  4093de:	62 53 fd 28 19 f4 01 	vextractf64x2 $0x1,%ymm14,%xmm12
  4093e5:	62 a1 f7 00 58 ca    	vaddsd %xmm18,%xmm17,%xmm17
  4093eb:	62 a1 fd 00 15 d0    	vunpckhpd %xmm16,%xmm16,%xmm18
  4093f1:	62 a3 fd 28 19 c0 01 	vextractf64x2 $0x1,%ymm16,%xmm16
  4093f8:	62 a1 e7 00 58 c9    	vaddsd %xmm17,%xmm19,%xmm17
  4093fe:	62 e1 fd 08 13 44 24 	vmovlpd %xmm16,0x60(%rsp)
  409405:	0c 
  409406:	62 e1 ff 08 10 5c 24 	vmovsd 0x60(%rsp),%xmm19
  40940d:	0c 
  40940e:	62 a1 ef 00 58 d1    	vaddsd %xmm17,%xmm18,%xmm18
  409414:	62 a1 fd 00 15 c8    	vunpckhpd %xmm16,%xmm16,%xmm17
  40941a:	c5 79 13 4c 24 60    	vmovlpd %xmm9,0x60(%rsp)
  409420:	62 a1 e7 00 58 d2    	vaddsd %xmm18,%xmm19,%xmm18
  409426:	62 e1 ff 08 10 5c 24 	vmovsd 0x60(%rsp),%xmm19
  40942d:	0c 
  40942e:	c5 79 13 7c 24 60    	vmovlpd %xmm15,0x60(%rsp)
  409434:	62 a1 f7 00 58 ca    	vaddsd %xmm18,%xmm17,%xmm17
  40943a:	62 c1 b5 08 15 d1    	vunpckhpd %xmm9,%xmm9,%xmm18
  409440:	62 53 fd 28 19 c9 01 	vextractf64x2 $0x1,%ymm9,%xmm9
  409447:	62 a1 e7 00 58 c9    	vaddsd %xmm17,%xmm19,%xmm17
  40944d:	62 c1 b5 08 15 c1    	vunpckhpd %xmm9,%xmm9,%xmm16
  409453:	62 a1 ef 00 58 d1    	vaddsd %xmm17,%xmm18,%xmm18
  409459:	62 a1 b7 08 58 ca    	vaddsd %xmm18,%xmm9,%xmm17
  40945f:	62 e1 ff 08 10 54 24 	vmovsd 0x60(%rsp),%xmm18
  409466:	0c 
  409467:	c5 f9 13 7c 24 60    	vmovlpd %xmm7,0x60(%rsp)
  40946d:	62 a1 ff 00 58 c1    	vaddsd %xmm17,%xmm16,%xmm16
  409473:	62 c1 85 08 15 cf    	vunpckhpd %xmm15,%xmm15,%xmm17
  409479:	62 53 fd 28 19 ff 01 	vextractf64x2 $0x1,%ymm15,%xmm15
  409480:	62 a1 ef 00 58 c0    	vaddsd %xmm16,%xmm18,%xmm16
  409486:	62 e1 ff 08 10 54 24 	vmovsd 0x60(%rsp),%xmm18
  40948d:	0c 
  40948e:	62 61 fd 08 13 64 24 	vmovlpd %xmm28,0x60(%rsp)
  409495:	0c 
  409496:	62 a1 f7 00 58 c8    	vaddsd %xmm16,%xmm17,%xmm17
  40949c:	62 c1 85 08 15 c7    	vunpckhpd %xmm15,%xmm15,%xmm16
  4094a2:	62 a1 87 08 58 c9    	vaddsd %xmm17,%xmm15,%xmm17
  4094a8:	62 a1 ff 00 58 c1    	vaddsd %xmm17,%xmm16,%xmm16
  4094ae:	62 e1 c5 08 15 cf    	vunpckhpd %xmm7,%xmm7,%xmm17
  4094b4:	62 f3 fd 28 19 ff 01 	vextractf64x2 $0x1,%ymm7,%xmm7
  4094bb:	62 a1 ef 00 58 c0    	vaddsd %xmm16,%xmm18,%xmm16
  4094c1:	c5 41 15 ff          	vunpckhpd %xmm7,%xmm7,%xmm15
  4094c5:	62 a1 f7 00 58 c8    	vaddsd %xmm16,%xmm17,%xmm17
  4094cb:	62 a1 c7 08 58 c1    	vaddsd %xmm17,%xmm7,%xmm16
  4094d1:	62 e1 ff 08 10 4c 24 	vmovsd 0x60(%rsp),%xmm17
  4094d8:	0c 
  4094d9:	c5 f9 13 74 24 60    	vmovlpd %xmm6,0x60(%rsp)
  4094df:	62 31 87 08 58 f8    	vaddsd %xmm16,%xmm15,%xmm15
  4094e5:	62 81 9d 00 15 c4    	vunpckhpd %xmm28,%xmm28,%xmm16
  4094eb:	62 51 f7 00 58 ff    	vaddsd %xmm15,%xmm17,%xmm15
  4094f1:	62 e1 ff 08 10 4c 24 	vmovsd 0x60(%rsp),%xmm17
  4094f8:	0c 
  4094f9:	62 c1 ff 00 58 c7    	vaddsd %xmm15,%xmm16,%xmm16
  4094ff:	62 43 fd 28 19 e7 01 	vextractf64x2 $0x1,%ymm28,%xmm15
  409506:	62 a1 87 08 58 c0    	vaddsd %xmm16,%xmm15,%xmm16
  40950c:	c4 41 01 15 ff       	vunpckhpd %xmm15,%xmm15,%xmm15
  409511:	62 31 87 08 58 f8    	vaddsd %xmm16,%xmm15,%xmm15
  409517:	62 e1 cd 08 15 c6    	vunpckhpd %xmm6,%xmm6,%xmm16
  40951d:	62 f3 fd 28 19 f6 01 	vextractf64x2 $0x1,%ymm6,%xmm6
  409524:	62 51 f7 00 58 ff    	vaddsd %xmm15,%xmm17,%xmm15
  40952a:	62 c1 ff 00 58 c7    	vaddsd %xmm15,%xmm16,%xmm16
  409530:	62 31 cf 08 58 f8    	vaddsd %xmm16,%xmm6,%xmm15
  409536:	c5 c9 15 f6          	vunpckhpd %xmm6,%xmm6,%xmm6
  40953a:	c4 c1 4b 58 f7       	vaddsd %xmm15,%xmm6,%xmm6
  40953f:	62 11 b5 00 15 f9    	vunpckhpd %xmm25,%xmm25,%xmm15
  409545:	62 f1 b7 00 58 f6    	vaddsd %xmm6,%xmm25,%xmm6
  40954b:	c5 03 58 fe          	vaddsd %xmm6,%xmm15,%xmm15
  40954f:	c4 c1 13 58 f7       	vaddsd %xmm15,%xmm13,%xmm6
  409554:	c4 41 11 15 ed       	vunpckhpd %xmm13,%xmm13,%xmm13
  409559:	c5 13 58 ee          	vaddsd %xmm6,%xmm13,%xmm13
  40955d:	c5 d1 15 f5          	vunpckhpd %xmm5,%xmm5,%xmm6
  409561:	c4 41 53 58 ed       	vaddsd %xmm13,%xmm5,%xmm13
  409566:	62 f3 fd 28 19 ed 01 	vextractf64x2 $0x1,%ymm5,%xmm5
  40956d:	c4 c1 4b 58 f5       	vaddsd %xmm13,%xmm6,%xmm6
  409572:	c5 d3 58 f6          	vaddsd %xmm6,%xmm5,%xmm6
  409576:	c5 d1 15 ed          	vunpckhpd %xmm5,%xmm5,%xmm5
  40957a:	c5 d3 58 ee          	vaddsd %xmm6,%xmm5,%xmm5
  40957e:	c4 c1 09 15 f6       	vunpckhpd %xmm14,%xmm14,%xmm6
  409583:	c5 8b 58 ed          	vaddsd %xmm5,%xmm14,%xmm5
  409587:	c5 cb 58 f5          	vaddsd %xmm5,%xmm6,%xmm6
  40958b:	c5 9b 58 ee          	vaddsd %xmm6,%xmm12,%xmm5
  40958f:	c4 41 19 15 e4       	vunpckhpd %xmm12,%xmm12,%xmm12
  409594:	c5 1b 58 e5          	vaddsd %xmm5,%xmm12,%xmm12
  409598:	c5 d9 15 ec          	vunpckhpd %xmm4,%xmm4,%xmm5
  40959c:	c4 c1 5b 58 f4       	vaddsd %xmm12,%xmm4,%xmm6
  4095a1:	62 f3 fd 28 19 e4 01 	vextractf64x2 $0x1,%ymm4,%xmm4
  4095a8:	c5 d3 58 ee          	vaddsd %xmm6,%xmm5,%xmm5
  4095ac:	c5 fd 28 b4 24 80 00 	vmovapd 0x80(%rsp),%ymm6
  4095b3:	00 00 
  4095b5:	c5 db 58 ed          	vaddsd %xmm5,%xmm4,%xmm5
  4095b9:	c5 d9 15 e4          	vunpckhpd %xmm4,%xmm4,%xmm4
  4095bd:	62 f3 fd 28 19 f1 01 	vextractf64x2 $0x1,%ymm6,%xmm1
  4095c4:	c5 db 58 ed          	vaddsd %xmm5,%xmm4,%xmm5
  4095c8:	c4 c1 21 15 e3       	vunpckhpd %xmm11,%xmm11,%xmm4
  4095cd:	c5 a3 58 ed          	vaddsd %xmm5,%xmm11,%xmm5
  4095d1:	62 53 fd 28 19 db 01 	vextractf64x2 $0x1,%ymm11,%xmm11
  4095d8:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  4095dc:	c5 a3 58 ec          	vaddsd %xmm4,%xmm11,%xmm5
  4095e0:	c4 c1 21 15 e3       	vunpckhpd %xmm11,%xmm11,%xmm4
  4095e5:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  4095e9:	c5 e1 15 eb          	vunpckhpd %xmm3,%xmm3,%xmm5
  4095ed:	c5 e3 58 e4          	vaddsd %xmm4,%xmm3,%xmm4
  4095f1:	c5 d3 58 ec          	vaddsd %xmm4,%xmm5,%xmm5
  4095f5:	62 f3 fd 28 19 dc 01 	vextractf64x2 $0x1,%ymm3,%xmm4
  4095fc:	c5 db 58 dd          	vaddsd %xmm5,%xmm4,%xmm3
  409600:	c5 d9 15 e4          	vunpckhpd %xmm4,%xmm4,%xmm4
  409604:	c5 db 58 e3          	vaddsd %xmm3,%xmm4,%xmm4
  409608:	c4 c1 29 15 da       	vunpckhpd %xmm10,%xmm10,%xmm3
  40960d:	c5 ab 58 e4          	vaddsd %xmm4,%xmm10,%xmm4
  409611:	62 53 fd 28 19 d2 01 	vextractf64x2 $0x1,%ymm10,%xmm10
  409618:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  40961c:	c5 ab 58 db          	vaddsd %xmm3,%xmm10,%xmm3
  409620:	c4 41 29 15 d2       	vunpckhpd %xmm10,%xmm10,%xmm10
  409625:	c5 2b 58 d3          	vaddsd %xmm3,%xmm10,%xmm10
  409629:	c5 e9 15 da          	vunpckhpd %xmm2,%xmm2,%xmm3
  40962d:	c4 c1 6b 58 e2       	vaddsd %xmm10,%xmm2,%xmm4
  409632:	62 f3 fd 28 19 d2 01 	vextractf64x2 $0x1,%ymm2,%xmm2
  409639:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  40963d:	c5 eb 58 db          	vaddsd %xmm3,%xmm2,%xmm3
  409641:	c5 e9 15 d2          	vunpckhpd %xmm2,%xmm2,%xmm2
  409645:	c5 eb 58 d3          	vaddsd %xmm3,%xmm2,%xmm2
  409649:	c4 c1 39 15 d8       	vunpckhpd %xmm8,%xmm8,%xmm3
  40964e:	c5 bb 58 d2          	vaddsd %xmm2,%xmm8,%xmm2
  409652:	62 53 fd 28 19 c0 01 	vextractf64x2 $0x1,%ymm8,%xmm8
  409659:	c4 41 39 15 c8       	vunpckhpd %xmm8,%xmm8,%xmm9
  40965e:	c5 e3 58 da          	vaddsd %xmm2,%xmm3,%xmm3
  409662:	c5 bb 58 d3          	vaddsd %xmm3,%xmm8,%xmm2
  409666:	c5 33 58 ca          	vaddsd %xmm2,%xmm9,%xmm9
  40966a:	c5 c9 15 d6          	vunpckhpd %xmm6,%xmm6,%xmm2
  40966e:	c4 c1 4b 58 d9       	vaddsd %xmm9,%xmm6,%xmm3
  409673:	c5 fd 28 b4 24 a0 00 	vmovapd 0xa0(%rsp),%ymm6
  40967a:	00 00 
  40967c:	c5 eb 58 d3          	vaddsd %xmm3,%xmm2,%xmm2
  409680:	62 d3 fd 28 19 f0 01 	vextractf64x2 $0x1,%ymm6,%xmm8
  409687:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  40968b:	c5 f1 15 c9          	vunpckhpd %xmm1,%xmm1,%xmm1
  40968f:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  409693:	c5 c9 15 d6          	vunpckhpd %xmm6,%xmm6,%xmm2
  409697:	c5 cb 58 c9          	vaddsd %xmm1,%xmm6,%xmm1
  40969b:	c5 fd 28 b4 24 c0 00 	vmovapd 0xc0(%rsp),%ymm6
  4096a2:	00 00 
  4096a4:	c5 fd 6f a2 00 fe ff 	vmovdqa -0x200(%rdx),%ymm4
  4096ab:	ff 
  4096ac:	c5 eb 58 d1          	vaddsd %xmm1,%xmm2,%xmm2
  4096b0:	62 f3 fd 28 19 f0 01 	vextractf64x2 $0x1,%ymm6,%xmm0
  4096b7:	62 e1 7d 28 6f 52 f2 	vmovdqa32 -0x1c0(%rdx),%ymm18
  4096be:	c5 bb 58 ca          	vaddsd %xmm2,%xmm8,%xmm1
  4096c2:	c4 41 39 15 c0       	vunpckhpd %xmm8,%xmm8,%xmm8
  4096c7:	c5 fd 6f aa 80 fe ff 	vmovdqa -0x180(%rdx),%ymm5
  4096ce:	ff 
  4096cf:	c5 3b 58 c1          	vaddsd %xmm1,%xmm8,%xmm8
  4096d3:	c5 c9 15 ce          	vunpckhpd %xmm6,%xmm6,%xmm1
  4096d7:	62 f2 2d 20 7e 62 f1 	vpermt2d -0x1e0(%rdx),%ymm26,%ymm4
  4096de:	c4 c1 4b 58 d0       	vaddsd %xmm8,%xmm6,%xmm2
  4096e3:	c5 fd 28 b4 24 e0 00 	vmovapd 0xe0(%rsp),%ymm6
  4096ea:	00 00 
  4096ec:	c5 7d 6f ba c0 fe ff 	vmovdqa -0x140(%rdx),%ymm15
  4096f3:	ff 
  4096f4:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  4096f8:	62 f3 fd 28 19 f7 01 	vextractf64x2 $0x1,%ymm6,%xmm7
  4096ff:	62 e2 2d 20 7e 52 f3 	vpermt2d -0x1a0(%rdx),%ymm26,%ymm18
  409706:	c5 fb 58 c9          	vaddsd %xmm1,%xmm0,%xmm1
  40970a:	c5 f9 15 c0          	vunpckhpd %xmm0,%xmm0,%xmm0
  40970e:	62 f2 2d 20 7e 6a f5 	vpermt2d -0x160(%rdx),%ymm26,%ymm5
  409715:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  409719:	c5 c9 15 ce          	vunpckhpd %xmm6,%xmm6,%xmm1
  40971d:	62 e1 7d 28 6f 4a fa 	vmovdqa32 -0xc0(%rdx),%ymm17
  409724:	c5 cb 58 c0          	vaddsd %xmm0,%xmm6,%xmm0
  409728:	c5 fd 28 b4 24 00 01 	vmovapd 0x100(%rsp),%ymm6
  40972f:	00 00 
  409731:	c5 fd 6f 52 80       	vmovdqa -0x80(%rdx),%ymm2
  409736:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  40973a:	c5 7d 6f ec          	vmovdqa %ymm4,%ymm13
  40973e:	62 72 2d 20 7e 7a f7 	vpermt2d -0x120(%rdx),%ymm26,%ymm15
  409745:	c5 c3 58 c1          	vaddsd %xmm1,%xmm7,%xmm0
  409749:	c5 c1 15 ff          	vunpckhpd %xmm7,%xmm7,%xmm7
  40974d:	62 32 2d 20 7e ea    	vpermt2d %ymm18,%ymm26,%ymm13
  409753:	c5 c3 58 f8          	vaddsd %xmm0,%xmm7,%xmm7
  409757:	c5 c9 15 c6          	vunpckhpd %xmm6,%xmm6,%xmm0
  40975b:	62 b2 3d 20 7e e2    	vpermt2d %ymm18,%ymm24,%ymm4
  409761:	c5 cb 58 cf          	vaddsd %xmm7,%xmm6,%xmm1
  409765:	c5 7d 6f 8a 40 fe ff 	vmovdqa -0x1c0(%rdx),%ymm9
  40976c:	ff 
  40976d:	c5 fd 6f ba 80 fe ff 	vmovdqa -0x180(%rdx),%ymm7
  409774:	ff 
  409775:	c5 fb 58 c9          	vaddsd %xmm1,%xmm0,%xmm1
  409779:	62 f3 fd 28 19 f0 01 	vextractf64x2 $0x1,%ymm6,%xmm0
  409780:	c5 7d 6f b2 c0 fe ff 	vmovdqa -0x140(%rdx),%ymm14
  409787:	ff 
  409788:	c5 fb 58 d9          	vaddsd %xmm1,%xmm0,%xmm3
  40978c:	c5 fd 6f 8a 00 ff ff 	vmovdqa -0x100(%rdx),%ymm1
  409793:	ff 
  409794:	c5 fd 6f b2 00 fe ff 	vmovdqa -0x200(%rdx),%ymm6
  40979b:	ff 
  40979c:	62 f2 2d 20 7e 4a f9 	vpermt2d -0xe0(%rdx),%ymm26,%ymm1
  4097a3:	c5 7d 6f 9a 00 ff ff 	vmovdqa -0x100(%rdx),%ymm11
  4097aa:	ff 
  4097ab:	c5 7d 6f 82 40 ff ff 	vmovdqa -0xc0(%rdx),%ymm8
  4097b2:	ff 
  4097b3:	62 e1 7d 28 6f 42 fc 	vmovdqa32 -0x80(%rdx),%ymm16
  4097ba:	62 e1 7d 28 6f d5    	vmovdqa32 %ymm5,%ymm18
  4097c0:	c5 7d 6f 62 c0       	vmovdqa -0x40(%rdx),%ymm12
  4097c5:	62 e2 2d 20 7e 4a fb 	vpermt2d -0xa0(%rdx),%ymm26,%ymm17
  4097cc:	62 c2 2d 20 7e d7    	vpermt2d %ymm15,%ymm26,%ymm18
  4097d2:	62 d2 3d 20 7e ef    	vpermt2d %ymm15,%ymm24,%ymm5
  4097d8:	62 f2 2d 20 7e 52 fd 	vpermt2d -0x60(%rdx),%ymm26,%ymm2
  4097df:	c5 7d 6f f9          	vmovdqa %ymm1,%ymm15
  4097e3:	62 72 3d 20 7e 4a f3 	vpermt2d -0x1a0(%rdx),%ymm24,%ymm9
  4097ea:	62 72 3d 20 7e 72 f7 	vpermt2d -0x120(%rdx),%ymm24,%ymm14
  4097f1:	62 72 3d 20 7e 42 fb 	vpermt2d -0xa0(%rdx),%ymm24,%ymm8
  4097f8:	62 f2 3d 20 7e 72 f1 	vpermt2d -0x1e0(%rdx),%ymm24,%ymm6
  4097ff:	62 f2 3d 20 7e 7a f5 	vpermt2d -0x160(%rdx),%ymm24,%ymm7
  409806:	62 72 3d 20 7e 5a f9 	vpermt2d -0xe0(%rdx),%ymm24,%ymm11
  40980d:	62 e2 3d 20 7e 42 fd 	vpermt2d -0x60(%rdx),%ymm24,%ymm16
  409814:	62 32 2d 20 7e f9    	vpermt2d %ymm17,%ymm26,%ymm15
  40981a:	62 72 2d 20 7e 62 ff 	vpermt2d -0x20(%rdx),%ymm26,%ymm12
  409821:	62 b2 3d 20 7e c9    	vpermt2d %ymm17,%ymm24,%ymm1
  409827:	62 e1 7d 28 6f ca    	vmovdqa32 %ymm2,%ymm17
  40982d:	62 c2 2d 20 7e cc    	vpermt2d %ymm12,%ymm26,%ymm17
  409833:	62 d2 3d 20 7e d4    	vpermt2d %ymm12,%ymm24,%ymm2
  409839:	c5 7d 6f e6          	vmovdqa %ymm6,%ymm12
  40983d:	62 52 2d 20 7e e1    	vpermt2d %ymm9,%ymm26,%ymm12
  409843:	62 d2 3d 20 7e f1    	vpermt2d %ymm9,%ymm24,%ymm6
  409849:	c5 7d 6f 52 c0       	vmovdqa -0x40(%rdx),%ymm10
  40984e:	c5 7d 6f cf          	vmovdqa %ymm7,%ymm9
  409852:	62 52 2d 20 7e ce    	vpermt2d %ymm14,%ymm26,%ymm9
  409858:	62 d2 3d 20 7e fe    	vpermt2d %ymm14,%ymm24,%ymm7
  40985e:	c4 41 7d 6f f3       	vmovdqa %ymm11,%ymm14
  409863:	62 72 3d 20 7e 52 ff 	vpermt2d -0x20(%rdx),%ymm24,%ymm10
  40986a:	62 52 2d 20 7e f0    	vpermt2d %ymm8,%ymm26,%ymm14
  409870:	62 52 3d 20 7e d8    	vpermt2d %ymm8,%ymm24,%ymm11
  409876:	62 31 7d 28 6f c0    	vmovdqa32 %ymm16,%ymm8
  40987c:	62 52 2d 20 7e c2    	vpermt2d %ymm10,%ymm26,%ymm8
  409882:	62 c2 3d 20 7e c2    	vpermt2d %ymm10,%ymm24,%ymm16
  409888:	62 c1 7d 28 6f de    	vmovdqa32 %ymm14,%ymm19
  40988e:	c4 41 7d 6f d5       	vmovdqa %ymm13,%ymm10
  409893:	62 32 2d 20 7e d2    	vpermt2d %ymm18,%ymm26,%ymm10
  409899:	62 32 3d 20 7e ea    	vpermt2d %ymm18,%ymm24,%ymm13
  40989f:	62 c2 2d 20 7e d8    	vpermt2d %ymm8,%ymm26,%ymm19
  4098a5:	62 52 3d 20 7e f0    	vpermt2d %ymm8,%ymm24,%ymm14
  4098ab:	62 c1 7d 28 6f e7    	vmovdqa32 %ymm15,%ymm20
  4098b1:	62 e1 7d 28 6f d1    	vmovdqa32 %ymm1,%ymm18
  4098b7:	c5 7d 6f c6          	vmovdqa %ymm6,%ymm8
  4098bb:	62 f2 3d 20 7e f7    	vpermt2d %ymm7,%ymm24,%ymm6
  4098c1:	62 f2 3d 20 7e ca    	vpermt2d %ymm2,%ymm24,%ymm1
  4098c7:	62 a2 2d 20 7e e1    	vpermt2d %ymm17,%ymm26,%ymm20
  4098cd:	62 32 3d 20 7e f9    	vpermt2d %ymm17,%ymm24,%ymm15
  4098d3:	62 e2 2d 20 7e d2    	vpermt2d %ymm2,%ymm26,%ymm18
  4098d9:	62 c1 7d 28 6f cc    	vmovdqa32 %ymm12,%ymm17
  4098df:	c5 fd 6f d6          	vmovdqa %ymm6,%ymm2
  4098e3:	c5 7d 7f d6          	vmovdqa %ymm10,%ymm6
  4098e7:	62 c2 2d 20 7e c9    	vpermt2d %ymm9,%ymm26,%ymm17
  4098ed:	62 b2 2d 20 7e f4    	vpermt2d %ymm20,%ymm26,%ymm6
  4098f3:	62 52 3d 20 7e e1    	vpermt2d %ymm9,%ymm24,%ymm12
  4098f9:	62 b3 4d 28 1f cf 04 	vpcmpneqd %ymm23,%ymm6,%k1
  409900:	c5 7d 6f cc          	vmovdqa %ymm4,%ymm9
  409904:	62 b1 7d 28 6f f1    	vmovdqa32 %ymm17,%ymm6
  40990a:	62 72 2d 20 7e cd    	vpermt2d %ymm5,%ymm26,%ymm9
  409910:	62 b2 2d 20 7e f3    	vpermt2d %ymm19,%ymm26,%ymm6
  409916:	62 b3 4d 28 1f c7 04 	vpcmpneqd %ymm23,%ymm6,%k0
  40991d:	c5 7d 7f ce          	vmovdqa %ymm9,%ymm6
  409921:	62 f2 3d 20 7e e5    	vpermt2d %ymm5,%ymm24,%ymm4
  409927:	62 72 2d 20 7e c7    	vpermt2d %ymm7,%ymm26,%ymm8
  40992d:	c5 7d 7f dd          	vmovdqa %ymm11,%ymm5
  409931:	62 b2 2d 20 7e f2    	vpermt2d %ymm18,%ymm26,%ymm6
  409937:	62 b3 4d 28 1f d7 04 	vpcmpneqd %ymm23,%ymm6,%k2
  40993e:	62 b2 2d 20 7e e8    	vpermt2d %ymm16,%ymm26,%ymm5
  409944:	c5 7d 7f c6          	vmovdqa %ymm8,%ymm6
  409948:	62 f2 2d 20 7e f5    	vpermt2d %ymm5,%ymm26,%ymm6
  40994e:	62 b3 4d 28 1f df 04 	vpcmpneqd %ymm23,%ymm6,%k3
  409955:	c5 7d 7f ee          	vmovdqa %ymm13,%ymm6
  409959:	62 d2 2d 20 7e f7    	vpermt2d %ymm15,%ymm26,%ymm6
  40995f:	62 b3 4d 28 1f e7 04 	vpcmpneqd %ymm23,%ymm6,%k4
  409966:	c5 7d 7f e6          	vmovdqa %ymm12,%ymm6
  40996a:	62 d2 2d 20 7e f6    	vpermt2d %ymm14,%ymm26,%ymm6
  409970:	62 b3 4d 28 1f ef 04 	vpcmpneqd %ymm23,%ymm6,%k5
  409977:	c5 fd 6f f4          	vmovdqa %ymm4,%ymm6
  40997b:	62 f2 2d 20 7e f1    	vpermt2d %ymm1,%ymm26,%ymm6
  409981:	62 b3 4d 28 1f f7 04 	vpcmpneqd %ymm23,%ymm6,%k6
  409988:	c5 f5 45 c8          	korb   %k0,%k1,%k1
  40998c:	c5 f9 93 c2          	kmovb  %k2,%eax
  409990:	62 32 3d 20 7e d8    	vpermt2d %ymm16,%ymm24,%ymm11
  409996:	c5 fd 6f f2          	vmovdqa %ymm2,%ymm6
  40999a:	c5 f9 93 f1          	kmovb  %k1,%esi
  40999e:	09 c6                	or     %eax,%esi
  4099a0:	62 d2 2d 20 7e f3    	vpermt2d %ymm11,%ymm26,%ymm6
  4099a6:	c5 f9 93 c3          	kmovb  %k3,%eax
  4099aa:	09 c6                	or     %eax,%esi
  4099ac:	62 b3 4d 28 1f ff 04 	vpcmpneqd %ymm23,%ymm6,%k7
  4099b3:	c5 f9 93 c4          	kmovb  %k4,%eax
  4099b7:	62 32 3d 20 7e d4    	vpermt2d %ymm20,%ymm24,%ymm10
  4099bd:	09 c6                	or     %eax,%esi
  4099bf:	62 b1 7d 28 6f f9    	vmovdqa32 %ymm17,%ymm7
  4099c5:	c5 f9 93 c5          	kmovb  %k5,%eax
  4099c9:	62 b3 2d 28 1f d7 04 	vpcmpneqd %ymm23,%ymm10,%k2
  4099d0:	09 c6                	or     %eax,%esi
  4099d2:	62 b2 3d 20 7e fb    	vpermt2d %ymm19,%ymm24,%ymm7
  4099d8:	c5 f9 93 c6          	kmovb  %k6,%eax
  4099dc:	62 b3 45 28 1f df 04 	vpcmpneqd %ymm23,%ymm7,%k3
  4099e3:	09 c6                	or     %eax,%esi
  4099e5:	62 32 3d 20 7e ca    	vpermt2d %ymm18,%ymm24,%ymm9
  4099eb:	c5 f9 93 c7          	kmovb  %k7,%eax
  4099ef:	62 72 3d 20 7e c5    	vpermt2d %ymm5,%ymm24,%ymm8
  4099f5:	09 c6                	or     %eax,%esi
  4099f7:	62 b3 35 28 1f e7 04 	vpcmpneqd %ymm23,%ymm9,%k4
  4099fe:	c5 7d 7f ee          	vmovdqa %ymm13,%ymm6
  409a02:	c5 f9 93 c2          	kmovb  %k2,%eax
  409a06:	62 b3 3d 28 1f ef 04 	vpcmpneqd %ymm23,%ymm8,%k5
  409a0d:	09 c6                	or     %eax,%esi
  409a0f:	62 d2 3d 20 7e f7    	vpermt2d %ymm15,%ymm24,%ymm6
  409a15:	c5 7d 7f e5          	vmovdqa %ymm12,%ymm5
  409a19:	c5 f9 93 c3          	kmovb  %k3,%eax
  409a1d:	62 b3 4d 28 1f f7 04 	vpcmpneqd %ymm23,%ymm6,%k6
  409a24:	09 c6                	or     %eax,%esi
  409a26:	62 d2 3d 20 7e ee    	vpermt2d %ymm14,%ymm24,%ymm5
  409a2c:	62 f2 3d 20 7e e1    	vpermt2d %ymm1,%ymm24,%ymm4
  409a32:	c5 f9 93 c4          	kmovb  %k4,%eax
  409a36:	62 b3 55 28 1f ff 04 	vpcmpneqd %ymm23,%ymm5,%k7
  409a3d:	09 c6                	or     %eax,%esi
  409a3f:	62 b3 5d 28 1f d7 04 	vpcmpneqd %ymm23,%ymm4,%k2
  409a46:	c5 f9 93 c5          	kmovb  %k5,%eax
  409a4a:	62 d2 3d 20 7e d3    	vpermt2d %ymm11,%ymm24,%ymm2
  409a50:	09 c6                	or     %eax,%esi
  409a52:	62 b3 6d 28 1f c7 04 	vpcmpneqd %ymm23,%ymm2,%k0
  409a59:	c5 f9 93 c6          	kmovb  %k6,%eax
  409a5d:	c5 f9 15 c0          	vunpckhpd %xmm0,%xmm0,%xmm0
  409a61:	09 c6                	or     %eax,%esi
  409a63:	c5 fb 58 db          	vaddsd %xmm3,%xmm0,%xmm3
  409a67:	c5 f9 93 c7          	kmovb  %k7,%eax
  409a6b:	09 c6                	or     %eax,%esi
  409a6d:	c5 f9 93 c2          	kmovb  %k2,%eax
  409a71:	09 c6                	or     %eax,%esi
  409a73:	c5 f9 92 ce          	kmovb  %esi,%k1
  409a77:	c5 f5 45 c8          	korb   %k0,%k1,%k1
  409a7b:	62 f1 7d a9 6f 4c 24 	vmovdqa32 0x120(%rsp),%ymm1{%k1}{z}
  409a82:	09 
  409a83:	62 61 25 20 eb d9    	vpord  %ymm1,%ymm27,%ymm27
  409a89:	c4 e1 f9 7e db       	vmovq  %xmm3,%rbx
  409a8e:	48 39 d1             	cmp    %rdx,%rcx
  409a91:	0f 85 f6 f3 ff ff    	jne    408e8d <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x153d>
  409a97:	62 91 7d 08 6f cb    	vmovdqa32 %xmm27,%xmm1
  409a9d:	62 63 7d 28 39 d8 01 	vextracti32x4 $0x1,%ymm27,%xmm0
  409aa4:	c5 f9 eb c1          	vpor   %xmm1,%xmm0,%xmm0
  409aa8:	c5 f1 73 d8 08       	vpsrldq $0x8,%xmm0,%xmm1
  409aad:	c5 f9 eb c1          	vpor   %xmm1,%xmm0,%xmm0
  409ab1:	c5 f1 73 d8 04       	vpsrldq $0x4,%xmm0,%xmm1
  409ab6:	c5 f9 eb c1          	vpor   %xmm1,%xmm0,%xmm0
  409aba:	c5 f9 7e c0          	vmovd  %xmm0,%eax
  409abe:	41 09 c5             	or     %eax,%r13d
  409ac1:	48 8d 84 24 80 19 00 	lea    0x1980(%rsp),%rax
  409ac8:	00 
  409ac9:	48 39 c1             	cmp    %rax,%rcx
  409acc:	0f 85 a7 f3 ff ff    	jne    408e79 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x1529>
  409ad2:	e9 16 ef ff ff       	jmpq   4089ed <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x109d>
  409ad7:	48 8b 83 28 01 00 00 	mov    0x128(%rbx),%rax
  409ade:	80 38 00             	cmpb   $0x0,(%rax)
  409ae1:	0f 85 7d 03 00 00    	jne    409e64 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x2514>
  409ae7:	48 8b 83 30 01 00 00 	mov    0x130(%rbx),%rax
  409aee:	80 38 00             	cmpb   $0x0,(%rax)
  409af1:	b8 c0 c6 2d 00       	mov    $0x2dc6c0,%eax
  409af6:	0f 84 bc 10 00 00    	je     40abb8 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x3268>
  409afc:	62 f2 7d 48 18 05 ea 	vbroadcastss 0x9eea(%rip),%zmm0        # 4139f0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x290>
  409b03:	9e 00 00 
  409b06:	62 f2 7d 48 18 15 b8 	vbroadcastss 0x9eb8(%rip),%zmm2        # 4139c8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x268>
  409b0d:	9e 00 00 
  409b10:	62 f2 7d 48 18 1d b2 	vbroadcastss 0x9eb2(%rip),%zmm3        # 4139cc <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x26c>
  409b17:	9e 00 00 
  409b1a:	62 f2 7d 48 18 25 ac 	vbroadcastss 0x9eac(%rip),%zmm4        # 4139d0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x270>
  409b21:	9e 00 00 
  409b24:	62 f2 7d 48 18 2d a6 	vbroadcastss 0x9ea6(%rip),%zmm5        # 4139d4 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x274>
  409b2b:	9e 00 00 
  409b2e:	62 f2 7d 48 18 35 a0 	vbroadcastss 0x9ea0(%rip),%zmm6        # 4139d8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x278>
  409b35:	9e 00 00 
  409b38:	62 f2 7d 48 18 3d 9a 	vbroadcastss 0x9e9a(%rip),%zmm7        # 4139dc <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x27c>
  409b3f:	9e 00 00 
  409b42:	62 72 7d 48 18 05 94 	vbroadcastss 0x9e94(%rip),%zmm8        # 4139e0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x280>
  409b49:	9e 00 00 
  409b4c:	62 72 7d 48 18 0d 8e 	vbroadcastss 0x9e8e(%rip),%zmm9        # 4139e4 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x284>
  409b53:	9e 00 00 
  409b56:	62 72 7d 48 18 15 88 	vbroadcastss 0x9e88(%rip),%zmm10        # 4139e8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x288>
  409b5d:	9e 00 00 
  409b60:	62 72 7d 48 18 1d 82 	vbroadcastss 0x9e82(%rip),%zmm11        # 4139ec <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x28c>
  409b67:	9e 00 00 
  409b6a:	62 72 7d 48 18 25 60 	vbroadcastss 0x9d60(%rip),%zmm12        # 4138d4 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x174>
  409b71:	9d 00 00 
  409b74:	62 f2 7d 48 18 0d 76 	vbroadcastss 0x9e76(%rip),%zmm1        # 4139f4 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x294>
  409b7b:	9e 00 00 
  409b7e:	62 71 7c 48 28 e8    	vmovaps %zmm0,%zmm13
  409b84:	62 72 75 48 98 e8    	vfmadd132ps %zmm0,%zmm1,%zmm13
  409b8a:	62 72 75 48 98 e0    	vfmadd132ps %zmm0,%zmm1,%zmm12
  409b90:	62 72 75 48 98 d8    	vfmadd132ps %zmm0,%zmm1,%zmm11
  409b96:	62 72 75 48 98 d0    	vfmadd132ps %zmm0,%zmm1,%zmm10
  409b9c:	62 72 75 48 98 c8    	vfmadd132ps %zmm0,%zmm1,%zmm9
  409ba2:	62 72 75 48 98 c0    	vfmadd132ps %zmm0,%zmm1,%zmm8
  409ba8:	62 f2 75 48 98 f8    	vfmadd132ps %zmm0,%zmm1,%zmm7
  409bae:	62 f2 75 48 98 f0    	vfmadd132ps %zmm0,%zmm1,%zmm6
  409bb4:	62 f2 75 48 98 e8    	vfmadd132ps %zmm0,%zmm1,%zmm5
  409bba:	62 f2 75 48 98 e0    	vfmadd132ps %zmm0,%zmm1,%zmm4
  409bc0:	62 f2 75 48 98 d8    	vfmadd132ps %zmm0,%zmm1,%zmm3
  409bc6:	62 f2 75 48 98 d0    	vfmadd132ps %zmm0,%zmm1,%zmm2
  409bcc:	ff c8                	dec    %eax
  409bce:	75 b4                	jne    409b84 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x2234>
  409bd0:	62 73 fd 48 1b e8 01 	vextractf64x4 $0x1,%zmm13,%ymm0
  409bd7:	c4 c1 7c 58 c5       	vaddps %ymm13,%ymm0,%ymm0
  409bdc:	45 31 ed             	xor    %r13d,%r13d
  409bdf:	c4 e3 7d 19 c1 01    	vextractf128 $0x1,%ymm0,%xmm1
  409be5:	c5 f0 58 c0          	vaddps %xmm0,%xmm1,%xmm0
  409be9:	c4 e3 79 04 c8 4e    	vpermilps $0x4e,%xmm0,%xmm1
  409bef:	c5 f0 58 c8          	vaddps %xmm0,%xmm1,%xmm1
  409bf3:	c5 f8 28 c1          	vmovaps %xmm1,%xmm0
  409bf7:	c5 f0 c6 c9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm1
  409bfc:	c5 fa 58 c1          	vaddss %xmm1,%xmm0,%xmm0
  409c00:	62 73 fd 48 1b e1 01 	vextractf64x4 $0x1,%zmm12,%ymm1
  409c07:	c4 c1 74 58 cc       	vaddps %ymm12,%ymm1,%ymm1
  409c0c:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  409c10:	c5 fb 58 05 88 9d 00 	vaddsd 0x9d88(%rip),%xmm0,%xmm0        # 4139a0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x240>
  409c17:	00 
  409c18:	c4 c3 7d 19 cc 01    	vextractf128 $0x1,%ymm1,%xmm12
  409c1e:	c5 98 58 c9          	vaddps %xmm1,%xmm12,%xmm1
  409c22:	c4 63 79 04 e1 4e    	vpermilps $0x4e,%xmm1,%xmm12
  409c28:	c5 18 58 e1          	vaddps %xmm1,%xmm12,%xmm12
  409c2c:	c5 78 29 e1          	vmovaps %xmm12,%xmm1
  409c30:	c4 41 18 c6 e4 55    	vshufps $0x55,%xmm12,%xmm12,%xmm12
  409c36:	c4 c1 72 58 cc       	vaddss %xmm12,%xmm1,%xmm1
  409c3b:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409c3f:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  409c43:	62 73 fd 48 1b d8 01 	vextractf64x4 $0x1,%zmm11,%ymm0
  409c4a:	c4 c1 7c 58 c3       	vaddps %ymm11,%ymm0,%ymm0
  409c4f:	c4 c3 7d 19 c3 01    	vextractf128 $0x1,%ymm0,%xmm11
  409c55:	c5 a0 58 c0          	vaddps %xmm0,%xmm11,%xmm0
  409c59:	c4 63 79 04 d8 4e    	vpermilps $0x4e,%xmm0,%xmm11
  409c5f:	c5 20 58 d8          	vaddps %xmm0,%xmm11,%xmm11
  409c63:	c5 78 29 d8          	vmovaps %xmm11,%xmm0
  409c67:	c4 41 20 c6 db 55    	vshufps $0x55,%xmm11,%xmm11,%xmm11
  409c6d:	c4 c1 7a 58 c3       	vaddss %xmm11,%xmm0,%xmm0
  409c72:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  409c76:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  409c7a:	62 73 fd 48 1b d1 01 	vextractf64x4 $0x1,%zmm10,%ymm1
  409c81:	c4 c1 74 58 ca       	vaddps %ymm10,%ymm1,%ymm1
  409c86:	c4 c3 7d 19 ca 01    	vextractf128 $0x1,%ymm1,%xmm10
  409c8c:	c5 a8 58 c9          	vaddps %xmm1,%xmm10,%xmm1
  409c90:	c4 63 79 04 d1 4e    	vpermilps $0x4e,%xmm1,%xmm10
  409c96:	c5 28 58 d1          	vaddps %xmm1,%xmm10,%xmm10
  409c9a:	c5 78 29 d1          	vmovaps %xmm10,%xmm1
  409c9e:	c4 41 28 c6 d2 55    	vshufps $0x55,%xmm10,%xmm10,%xmm10
  409ca4:	c4 c1 72 58 ca       	vaddss %xmm10,%xmm1,%xmm1
  409ca9:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409cad:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  409cb1:	62 73 fd 48 1b c8 01 	vextractf64x4 $0x1,%zmm9,%ymm0
  409cb8:	c4 c1 7c 58 c1       	vaddps %ymm9,%ymm0,%ymm0
  409cbd:	c4 c3 7d 19 c1 01    	vextractf128 $0x1,%ymm0,%xmm9
  409cc3:	c5 b0 58 c0          	vaddps %xmm0,%xmm9,%xmm0
  409cc7:	c4 63 79 04 c8 4e    	vpermilps $0x4e,%xmm0,%xmm9
  409ccd:	c5 30 58 c8          	vaddps %xmm0,%xmm9,%xmm9
  409cd1:	c5 78 29 c8          	vmovaps %xmm9,%xmm0
  409cd5:	c4 41 30 c6 c9 55    	vshufps $0x55,%xmm9,%xmm9,%xmm9
  409cdb:	c4 c1 7a 58 c1       	vaddss %xmm9,%xmm0,%xmm0
  409ce0:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  409ce4:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  409ce8:	62 73 fd 48 1b c1 01 	vextractf64x4 $0x1,%zmm8,%ymm1
  409cef:	c4 c1 74 58 c8       	vaddps %ymm8,%ymm1,%ymm1
  409cf4:	c4 c3 7d 19 c8 01    	vextractf128 $0x1,%ymm1,%xmm8
  409cfa:	c5 b8 58 c9          	vaddps %xmm1,%xmm8,%xmm1
  409cfe:	c4 63 79 04 c1 4e    	vpermilps $0x4e,%xmm1,%xmm8
  409d04:	c5 38 58 c1          	vaddps %xmm1,%xmm8,%xmm8
  409d08:	c5 78 29 c1          	vmovaps %xmm8,%xmm1
  409d0c:	c4 41 38 c6 c0 55    	vshufps $0x55,%xmm8,%xmm8,%xmm8
  409d12:	c4 c1 72 58 c8       	vaddss %xmm8,%xmm1,%xmm1
  409d17:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409d1b:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  409d1f:	62 f3 fd 48 1b f8 01 	vextractf64x4 $0x1,%zmm7,%ymm0
  409d26:	c5 fc 58 c7          	vaddps %ymm7,%ymm0,%ymm0
  409d2a:	c4 e3 7d 19 c7 01    	vextractf128 $0x1,%ymm0,%xmm7
  409d30:	c5 c0 58 c0          	vaddps %xmm0,%xmm7,%xmm0
  409d34:	c4 e3 79 04 f8 4e    	vpermilps $0x4e,%xmm0,%xmm7
  409d3a:	c5 c0 58 f8          	vaddps %xmm0,%xmm7,%xmm7
  409d3e:	c5 f8 28 c7          	vmovaps %xmm7,%xmm0
  409d42:	c5 c0 c6 ff 55       	vshufps $0x55,%xmm7,%xmm7,%xmm7
  409d47:	c5 fa 58 c7          	vaddss %xmm7,%xmm0,%xmm0
  409d4b:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  409d4f:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  409d53:	62 f3 fd 48 1b f1 01 	vextractf64x4 $0x1,%zmm6,%ymm1
  409d5a:	c5 f4 58 ce          	vaddps %ymm6,%ymm1,%ymm1
  409d5e:	c4 e3 7d 19 ce 01    	vextractf128 $0x1,%ymm1,%xmm6
  409d64:	c5 c8 58 c9          	vaddps %xmm1,%xmm6,%xmm1
  409d68:	c4 e3 79 04 f1 4e    	vpermilps $0x4e,%xmm1,%xmm6
  409d6e:	c5 c8 58 f1          	vaddps %xmm1,%xmm6,%xmm6
  409d72:	c5 f8 28 ce          	vmovaps %xmm6,%xmm1
  409d76:	c5 c8 c6 f6 55       	vshufps $0x55,%xmm6,%xmm6,%xmm6
  409d7b:	c5 f2 58 ce          	vaddss %xmm6,%xmm1,%xmm1
  409d7f:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409d83:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  409d87:	62 f3 fd 48 1b e8 01 	vextractf64x4 $0x1,%zmm5,%ymm0
  409d8e:	c5 fc 58 c5          	vaddps %ymm5,%ymm0,%ymm0
  409d92:	c4 e3 7d 19 c5 01    	vextractf128 $0x1,%ymm0,%xmm5
  409d98:	c5 d0 58 c0          	vaddps %xmm0,%xmm5,%xmm0
  409d9c:	c4 e3 79 04 e8 4e    	vpermilps $0x4e,%xmm0,%xmm5
  409da2:	c5 d0 58 e8          	vaddps %xmm0,%xmm5,%xmm5
  409da6:	c5 f8 28 c5          	vmovaps %xmm5,%xmm0
  409daa:	c5 d0 c6 ed 55       	vshufps $0x55,%xmm5,%xmm5,%xmm5
  409daf:	c5 fa 58 c5          	vaddss %xmm5,%xmm0,%xmm0
  409db3:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  409db7:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  409dbb:	62 f3 fd 48 1b e1 01 	vextractf64x4 $0x1,%zmm4,%ymm1
  409dc2:	c5 f4 58 cc          	vaddps %ymm4,%ymm1,%ymm1
  409dc6:	c4 e3 7d 19 cc 01    	vextractf128 $0x1,%ymm1,%xmm4
  409dcc:	c5 d8 58 c9          	vaddps %xmm1,%xmm4,%xmm1
  409dd0:	c4 e3 79 04 e1 4e    	vpermilps $0x4e,%xmm1,%xmm4
  409dd6:	c5 d8 58 e1          	vaddps %xmm1,%xmm4,%xmm4
  409dda:	c5 f8 28 cc          	vmovaps %xmm4,%xmm1
  409dde:	c5 d8 c6 e4 55       	vshufps $0x55,%xmm4,%xmm4,%xmm4
  409de3:	c5 f2 58 cc          	vaddss %xmm4,%xmm1,%xmm1
  409de7:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409deb:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  409def:	62 f3 fd 48 1b d8 01 	vextractf64x4 $0x1,%zmm3,%ymm0
  409df6:	c5 fc 58 c3          	vaddps %ymm3,%ymm0,%ymm0
  409dfa:	c4 e3 7d 19 c3 01    	vextractf128 $0x1,%ymm0,%xmm3
  409e00:	c5 e0 58 c0          	vaddps %xmm0,%xmm3,%xmm0
  409e04:	c4 e3 79 04 d8 4e    	vpermilps $0x4e,%xmm0,%xmm3
  409e0a:	c5 e0 58 d8          	vaddps %xmm0,%xmm3,%xmm3
  409e0e:	c5 f8 28 c3          	vmovaps %xmm3,%xmm0
  409e12:	c5 e0 c6 db 55       	vshufps $0x55,%xmm3,%xmm3,%xmm3
  409e17:	c5 fa 58 c3          	vaddss %xmm3,%xmm0,%xmm0
  409e1b:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  409e1f:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  409e23:	62 f3 fd 48 1b d1 01 	vextractf64x4 $0x1,%zmm2,%ymm1
  409e2a:	c5 f4 58 ca          	vaddps %ymm2,%ymm1,%ymm1
  409e2e:	c4 e3 7d 19 ca 01    	vextractf128 $0x1,%ymm1,%xmm2
  409e34:	c5 e8 58 d1          	vaddps %xmm1,%xmm2,%xmm2
  409e38:	c4 e3 79 04 ca 4e    	vpermilps $0x4e,%xmm2,%xmm1
  409e3e:	c5 f0 58 ca          	vaddps %xmm2,%xmm1,%xmm1
  409e42:	c5 f8 28 d1          	vmovaps %xmm1,%xmm2
  409e46:	c5 f0 c6 c9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm1
  409e4b:	c5 ea 58 c9          	vaddss %xmm1,%xmm2,%xmm1
  409e4f:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409e53:	c5 f3 58 f8          	vaddsd %xmm0,%xmm1,%xmm7
  409e57:	c4 e1 f9 7e fb       	vmovq  %xmm7,%rbx
  409e5c:	c5 f8 77             	vzeroupper 
  409e5f:	e9 4b db ff ff       	jmpq   4079af <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x5f>
  409e64:	48 8b 83 00 01 00 00 	mov    0x100(%rbx),%rax
  409e6b:	8b 00                	mov    (%rax),%eax
  409e6d:	83 f8 06             	cmp    $0x6,%eax
  409e70:	0f 84 9f 01 00 00    	je     40a015 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x26c5>
  409e76:	83 f8 18             	cmp    $0x18,%eax
  409e79:	0f 85 36 02 00 00    	jne    40a0b5 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x2765>
  409e7f:	31 f6                	xor    %esi,%esi
  409e81:	ba 00 06 00 00       	mov    $0x600,%edx
  409e86:	48 8d bc 24 80 09 00 	lea    0x980(%rsp),%rdi
  409e8d:	00 
  409e8e:	e8 0d 93 ff ff       	callq  4031a0 <memset@plt>
  409e93:	62 f2 7d 48 79 0d 55 	vpbroadcastw 0x9b55(%rip),%zmm1        # 4139f2 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x292>
  409e9a:	9b 00 00 
  409e9d:	31 f6                	xor    %esi,%esi
  409e9f:	48 8d 8c 24 80 0f 00 	lea    0xf80(%rsp),%rcx
  409ea6:	00 
  409ea7:	48 8d 94 24 80 09 00 	lea    0x980(%rsp),%rdx
  409eae:	00 
  409eaf:	48 89 d0             	mov    %rdx,%rax
  409eb2:	62 f1 7c 48 28 00    	vmovaps (%rax),%zmm0
  409eb8:	48 83 c0 40          	add    $0x40,%rax
  409ebc:	62 f2 76 48 52 c1    	vdpbf16ps %zmm1,%zmm1,%zmm0
  409ec2:	62 f2 76 48 52 c1    	vdpbf16ps %zmm1,%zmm1,%zmm0
  409ec8:	62 f1 7c 48 29 40 ff 	vmovaps %zmm0,-0x40(%rax)
  409ecf:	48 39 c1             	cmp    %rax,%rcx
  409ed2:	75 de                	jne    409eb2 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x2562>
  409ed4:	83 c6 02             	add    $0x2,%esi
  409ed7:	81 fe be c6 2d 00    	cmp    $0x2dc6be,%esi
  409edd:	75 c8                	jne    409ea7 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x2557>
  409edf:	48 8d b4 24 80 09 00 	lea    0x980(%rsp),%rsi
  409ee6:	00 
  409ee7:	62 f1 7c 48 28 06    	vmovaps (%rsi),%zmm0
  409eed:	b8 02 00 00 00       	mov    $0x2,%eax
  409ef2:	eb 09                	jmp    409efd <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x25ad>
  409ef4:	0f 1f 40 00          	nopl   0x0(%rax)
  409ef8:	b8 01 00 00 00       	mov    $0x1,%eax
  409efd:	62 f2 76 48 52 c1    	vdpbf16ps %zmm1,%zmm1,%zmm0
  409f03:	83 f8 01             	cmp    $0x1,%eax
  409f06:	75 f0                	jne    409ef8 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x25a8>
  409f08:	62 f1 7c 48 29 06    	vmovaps %zmm0,(%rsi)
  409f0e:	48 83 c6 40          	add    $0x40,%rsi
  409f12:	48 39 f1             	cmp    %rsi,%rcx
  409f15:	75 d0                	jne    409ee7 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x2597>
  409f17:	c5 d9 57 e4          	vxorpd %xmm4,%xmm4,%xmm4
  409f1b:	c5 db 10 c4          	vmovsd %xmm4,%xmm4,%xmm0
  409f1f:	c5 fc 28 12          	vmovaps (%rdx),%ymm2
  409f23:	62 f1 7c 48 28 32    	vmovaps (%rdx),%zmm6
  409f29:	c5 ea 5a ca          	vcvtss2sd %xmm2,%xmm2,%xmm1
  409f2d:	c5 f3 58 c0          	vaddsd %xmm0,%xmm1,%xmm0
  409f31:	c5 e8 c6 ca 55       	vshufps $0x55,%xmm2,%xmm2,%xmm1
  409f36:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409f3a:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  409f3e:	c5 e8 15 c2          	vunpckhps %xmm2,%xmm2,%xmm0
  409f42:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  409f46:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  409f4a:	c5 e8 c6 ca ff       	vshufps $0xff,%xmm2,%xmm2,%xmm1
  409f4f:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409f53:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  409f57:	c4 e3 7d 19 d0 01    	vextractf128 $0x1,%ymm2,%xmm0
  409f5d:	c5 fa 5a d0          	vcvtss2sd %xmm0,%xmm0,%xmm2
  409f61:	c5 eb 58 c9          	vaddsd %xmm1,%xmm2,%xmm1
  409f65:	c5 f8 c6 d0 55       	vshufps $0x55,%xmm0,%xmm0,%xmm2
  409f6a:	c5 ea 5a d2          	vcvtss2sd %xmm2,%xmm2,%xmm2
  409f6e:	c5 eb 58 d1          	vaddsd %xmm1,%xmm2,%xmm2
  409f72:	c5 f8 15 c8          	vunpckhps %xmm0,%xmm0,%xmm1
  409f76:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409f7a:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  409f7e:	c5 f8 c6 c0 ff       	vshufps $0xff,%xmm0,%xmm0,%xmm0
  409f83:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  409f87:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  409f8b:	62 f3 7d 48 1b f1 01 	vextractf32x8 $0x1,%zmm6,%ymm1
  409f92:	c5 f2 5a d9          	vcvtss2sd %xmm1,%xmm1,%xmm3
  409f96:	c5 e3 58 d8          	vaddsd %xmm0,%xmm3,%xmm3
  409f9a:	c5 f0 c6 c1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm0
  409f9f:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  409fa3:	c5 fb 58 c3          	vaddsd %xmm3,%xmm0,%xmm0
  409fa7:	c5 f0 15 d9          	vunpckhps %xmm1,%xmm1,%xmm3
  409fab:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  409faf:	c5 e3 58 d8          	vaddsd %xmm0,%xmm3,%xmm3
  409fb3:	c5 f0 c6 c1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm0
  409fb8:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  409fbc:	c5 fb 58 c3          	vaddsd %xmm3,%xmm0,%xmm0
  409fc0:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  409fc6:	c5 f2 5a d1          	vcvtss2sd %xmm1,%xmm1,%xmm2
  409fca:	c5 eb 58 c0          	vaddsd %xmm0,%xmm2,%xmm0
  409fce:	c5 f0 c6 d1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm2
  409fd3:	c5 ea 5a d2          	vcvtss2sd %xmm2,%xmm2,%xmm2
  409fd7:	c5 eb 58 d0          	vaddsd %xmm0,%xmm2,%xmm2
  409fdb:	c5 f0 15 c1          	vunpckhps %xmm1,%xmm1,%xmm0
  409fdf:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  409fe3:	c5 fb 58 c2          	vaddsd %xmm2,%xmm0,%xmm0
  409fe7:	48 83 c2 40          	add    $0x40,%rdx
  409feb:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  409ff0:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409ff4:	c5 f3 58 c0          	vaddsd %xmm0,%xmm1,%xmm0
  409ff8:	48 39 d1             	cmp    %rdx,%rcx
  409ffb:	0f 85 1e ff ff ff    	jne    409f1f <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x25cf>
  40a001:	c5 fb 58 fc          	vaddsd %xmm4,%xmm0,%xmm7
  40a005:	45 31 ed             	xor    %r13d,%r13d
  40a008:	c4 e1 f9 7e fb       	vmovq  %xmm7,%rbx
  40a00d:	c5 f8 77             	vzeroupper 
  40a010:	e9 9a d9 ff ff       	jmpq   4079af <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x5f>
  40a015:	c5 f8 57 c0          	vxorps %xmm0,%xmm0,%xmm0
  40a019:	62 f2 7d 48 79 0d cf 	vpbroadcastw 0x99cf(%rip),%zmm1        # 4139f2 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x292>
  40a020:	99 00 00 
  40a023:	b8 c0 c6 2d 00       	mov    $0x2dc6c0,%eax
  40a028:	62 f1 7c 48 28 d0    	vmovaps %zmm0,%zmm2
  40a02e:	62 f1 7c 48 28 d8    	vmovaps %zmm0,%zmm3
  40a034:	62 f1 7c 48 28 e0    	vmovaps %zmm0,%zmm4
  40a03a:	62 f1 7c 48 28 e8    	vmovaps %zmm0,%zmm5
  40a040:	62 f1 7c 48 28 f8    	vmovaps %zmm0,%zmm7
  40a046:	62 f2 76 48 52 f9    	vdpbf16ps %zmm1,%zmm1,%zmm7
  40a04c:	62 f2 76 48 52 e9    	vdpbf16ps %zmm1,%zmm1,%zmm5
  40a052:	62 f2 76 48 52 e1    	vdpbf16ps %zmm1,%zmm1,%zmm4
  40a058:	62 f2 76 48 52 d9    	vdpbf16ps %zmm1,%zmm1,%zmm3
  40a05e:	62 f2 76 48 52 d1    	vdpbf16ps %zmm1,%zmm1,%zmm2
  40a064:	62 f2 76 48 52 c1    	vdpbf16ps %zmm1,%zmm1,%zmm0
  40a06a:	ff c8                	dec    %eax
  40a06c:	75 d8                	jne    40a046 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x26f6>
  40a06e:	c5 c9 57 f6          	vxorpd %xmm6,%xmm6,%xmm6
  40a072:	c5 42 5a cf          	vcvtss2sd %xmm7,%xmm7,%xmm9
  40a076:	c5 33 58 ce          	vaddsd %xmm6,%xmm9,%xmm9
  40a07a:	c5 40 c6 d7 55       	vshufps $0x55,%xmm7,%xmm7,%xmm10
  40a07f:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  40a084:	c4 41 2b 58 d1       	vaddsd %xmm9,%xmm10,%xmm10
  40a089:	c5 40 15 cf          	vunpckhps %xmm7,%xmm7,%xmm9
  40a08d:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  40a092:	c4 41 33 58 ca       	vaddsd %xmm10,%xmm9,%xmm9
  40a097:	c4 e3 7d 19 f9 01    	vextractf128 $0x1,%ymm7,%xmm1
  40a09d:	c5 40 c6 c7 ff       	vshufps $0xff,%xmm7,%xmm7,%xmm8
  40a0a2:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  40a0a7:	c4 41 3b 58 c1       	vaddsd %xmm9,%xmm8,%xmm8
  40a0ac:	c5 72 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm9
  40a0b0:	e9 4b 06 00 00       	jmpq   40a700 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x2db0>
  40a0b5:	c5 f8 57 c0          	vxorps %xmm0,%xmm0,%xmm0
  40a0b9:	62 f2 7d 48 79 0d 2f 	vpbroadcastw 0x992f(%rip),%zmm1        # 4139f2 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x292>
  40a0c0:	99 00 00 
  40a0c3:	b8 c0 c6 2d 00       	mov    $0x2dc6c0,%eax
  40a0c8:	62 f1 7c 48 28 d0    	vmovaps %zmm0,%zmm2
  40a0ce:	62 f1 7c 48 28 d8    	vmovaps %zmm0,%zmm3
  40a0d4:	62 f1 7c 48 28 e0    	vmovaps %zmm0,%zmm4
  40a0da:	62 f1 7c 48 28 e8    	vmovaps %zmm0,%zmm5
  40a0e0:	62 f1 7c 48 28 f8    	vmovaps %zmm0,%zmm7
  40a0e6:	62 71 7c 48 28 c0    	vmovaps %zmm0,%zmm8
  40a0ec:	62 71 7c 48 28 c8    	vmovaps %zmm0,%zmm9
  40a0f2:	62 71 7c 48 28 d0    	vmovaps %zmm0,%zmm10
  40a0f8:	62 71 7c 48 28 d8    	vmovaps %zmm0,%zmm11
  40a0fe:	62 71 7c 48 28 e0    	vmovaps %zmm0,%zmm12
  40a104:	62 71 7c 48 28 e8    	vmovaps %zmm0,%zmm13
  40a10a:	62 72 76 48 52 e9    	vdpbf16ps %zmm1,%zmm1,%zmm13
  40a110:	62 72 76 48 52 e1    	vdpbf16ps %zmm1,%zmm1,%zmm12
  40a116:	62 72 76 48 52 d9    	vdpbf16ps %zmm1,%zmm1,%zmm11
  40a11c:	62 72 76 48 52 d1    	vdpbf16ps %zmm1,%zmm1,%zmm10
  40a122:	62 72 76 48 52 c9    	vdpbf16ps %zmm1,%zmm1,%zmm9
  40a128:	62 72 76 48 52 c1    	vdpbf16ps %zmm1,%zmm1,%zmm8
  40a12e:	62 f2 76 48 52 f9    	vdpbf16ps %zmm1,%zmm1,%zmm7
  40a134:	62 f2 76 48 52 e9    	vdpbf16ps %zmm1,%zmm1,%zmm5
  40a13a:	62 f2 76 48 52 e1    	vdpbf16ps %zmm1,%zmm1,%zmm4
  40a140:	62 f2 76 48 52 d9    	vdpbf16ps %zmm1,%zmm1,%zmm3
  40a146:	62 f2 76 48 52 d1    	vdpbf16ps %zmm1,%zmm1,%zmm2
  40a14c:	62 f2 76 48 52 c1    	vdpbf16ps %zmm1,%zmm1,%zmm0
  40a152:	ff c8                	dec    %eax
  40a154:	75 b4                	jne    40a10a <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x27ba>
  40a156:	c5 c9 57 f6          	vxorpd %xmm6,%xmm6,%xmm6
  40a15a:	c4 41 12 5a fd       	vcvtss2sd %xmm13,%xmm13,%xmm15
  40a15f:	c5 03 58 fe          	vaddsd %xmm6,%xmm15,%xmm15
  40a163:	62 c1 14 08 c6 c5 55 	vshufps $0x55,%xmm13,%xmm13,%xmm16
  40a16a:	62 a1 7e 00 5a c0    	vcvtss2sd %xmm16,%xmm16,%xmm16
  40a170:	62 c1 ff 00 58 c7    	vaddsd %xmm15,%xmm16,%xmm16
  40a176:	c4 41 10 15 fd       	vunpckhps %xmm13,%xmm13,%xmm15
  40a17b:	c4 41 02 5a ff       	vcvtss2sd %xmm15,%xmm15,%xmm15
  40a180:	62 31 87 08 58 f8    	vaddsd %xmm16,%xmm15,%xmm15
  40a186:	c4 41 10 c6 f5 ff    	vshufps $0xff,%xmm13,%xmm13,%xmm14
  40a18c:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  40a191:	c4 41 0b 58 f7       	vaddsd %xmm15,%xmm14,%xmm14
  40a196:	c4 63 7d 19 e9 01    	vextractf128 $0x1,%ymm13,%xmm1
  40a19c:	c5 72 5a f9          	vcvtss2sd %xmm1,%xmm1,%xmm15
  40a1a0:	c4 41 03 58 fe       	vaddsd %xmm14,%xmm15,%xmm15
  40a1a5:	c5 70 c6 f1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm14
  40a1aa:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  40a1af:	c4 41 0b 58 f7       	vaddsd %xmm15,%xmm14,%xmm14
  40a1b4:	c5 70 15 f9          	vunpckhps %xmm1,%xmm1,%xmm15
  40a1b8:	c4 41 02 5a ff       	vcvtss2sd %xmm15,%xmm15,%xmm15
  40a1bd:	c4 41 03 58 fe       	vaddsd %xmm14,%xmm15,%xmm15
  40a1c2:	c5 70 c6 f1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm14
  40a1c7:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  40a1cc:	c4 41 0b 58 f7       	vaddsd %xmm15,%xmm14,%xmm14
  40a1d1:	62 73 7d 48 1b e9 01 	vextractf32x8 $0x1,%zmm13,%ymm1
  40a1d8:	c5 72 5a f9          	vcvtss2sd %xmm1,%xmm1,%xmm15
  40a1dc:	c4 41 03 58 f6       	vaddsd %xmm14,%xmm15,%xmm14
  40a1e1:	c5 70 c6 f9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm15
  40a1e6:	c4 41 02 5a ff       	vcvtss2sd %xmm15,%xmm15,%xmm15
  40a1eb:	c4 41 03 58 fe       	vaddsd %xmm14,%xmm15,%xmm15
  40a1f0:	c5 70 15 f1          	vunpckhps %xmm1,%xmm1,%xmm14
  40a1f4:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  40a1f9:	c4 41 0b 58 f7       	vaddsd %xmm15,%xmm14,%xmm14
  40a1fe:	c5 70 c6 e9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm13
  40a203:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  40a208:	c4 41 13 58 ee       	vaddsd %xmm14,%xmm13,%xmm13
  40a20d:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  40a213:	c5 72 5a f1          	vcvtss2sd %xmm1,%xmm1,%xmm14
  40a217:	c4 41 0b 58 ed       	vaddsd %xmm13,%xmm14,%xmm13
  40a21c:	c5 70 c6 f1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm14
  40a221:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  40a226:	c4 41 0b 58 f5       	vaddsd %xmm13,%xmm14,%xmm14
  40a22b:	c5 70 15 e9          	vunpckhps %xmm1,%xmm1,%xmm13
  40a22f:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  40a234:	c4 41 13 58 ee       	vaddsd %xmm14,%xmm13,%xmm13
  40a239:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  40a23e:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a242:	c4 c1 73 58 cd       	vaddsd %xmm13,%xmm1,%xmm1
  40a247:	c4 41 1a 5a fc       	vcvtss2sd %xmm12,%xmm12,%xmm15
  40a24c:	c4 41 18 c6 f4 ff    	vshufps $0xff,%xmm12,%xmm12,%xmm14
  40a252:	c5 83 58 c9          	vaddsd %xmm1,%xmm15,%xmm1
  40a256:	c4 41 18 c6 fc 55    	vshufps $0x55,%xmm12,%xmm12,%xmm15
  40a25c:	c4 41 02 5a ff       	vcvtss2sd %xmm15,%xmm15,%xmm15
  40a261:	c5 03 58 f9          	vaddsd %xmm1,%xmm15,%xmm15
  40a265:	c4 c1 18 15 cc       	vunpckhps %xmm12,%xmm12,%xmm1
  40a26a:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a26e:	c4 c1 73 58 cf       	vaddsd %xmm15,%xmm1,%xmm1
  40a273:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  40a278:	c5 0b 58 f1          	vaddsd %xmm1,%xmm14,%xmm14
  40a27c:	c4 63 7d 19 e1 01    	vextractf128 $0x1,%ymm12,%xmm1
  40a282:	c5 72 5a e9          	vcvtss2sd %xmm1,%xmm1,%xmm13
  40a286:	c4 41 13 58 f6       	vaddsd %xmm14,%xmm13,%xmm14
  40a28b:	c5 70 c6 e9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm13
  40a290:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  40a295:	c4 41 13 58 ee       	vaddsd %xmm14,%xmm13,%xmm13
  40a29a:	c5 70 15 f1          	vunpckhps %xmm1,%xmm1,%xmm14
  40a29e:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  40a2a3:	c4 41 0b 58 f5       	vaddsd %xmm13,%xmm14,%xmm14
  40a2a8:	c5 70 c6 e9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm13
  40a2ad:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  40a2b2:	c4 41 13 58 ee       	vaddsd %xmm14,%xmm13,%xmm13
  40a2b7:	62 73 7d 48 1b e1 01 	vextractf32x8 $0x1,%zmm12,%ymm1
  40a2be:	c5 72 5a f1          	vcvtss2sd %xmm1,%xmm1,%xmm14
  40a2c2:	c4 41 0b 58 ed       	vaddsd %xmm13,%xmm14,%xmm13
  40a2c7:	c5 70 c6 f1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm14
  40a2cc:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  40a2d1:	c4 41 0b 58 f5       	vaddsd %xmm13,%xmm14,%xmm14
  40a2d6:	c5 70 15 e9          	vunpckhps %xmm1,%xmm1,%xmm13
  40a2da:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  40a2df:	c4 41 13 58 ee       	vaddsd %xmm14,%xmm13,%xmm13
  40a2e4:	c5 70 c6 e1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm12
  40a2e9:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  40a2ee:	c4 41 1b 58 e5       	vaddsd %xmm13,%xmm12,%xmm12
  40a2f3:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  40a2f9:	c5 72 5a e9          	vcvtss2sd %xmm1,%xmm1,%xmm13
  40a2fd:	c4 41 13 58 e4       	vaddsd %xmm12,%xmm13,%xmm12
  40a302:	c5 70 c6 e9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm13
  40a307:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  40a30c:	c4 41 13 58 ec       	vaddsd %xmm12,%xmm13,%xmm13
  40a311:	c5 70 15 e1          	vunpckhps %xmm1,%xmm1,%xmm12
  40a315:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  40a31a:	c4 41 1b 58 e5       	vaddsd %xmm13,%xmm12,%xmm12
  40a31f:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  40a324:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a328:	c4 c1 73 58 cc       	vaddsd %xmm12,%xmm1,%xmm1
  40a32d:	c4 41 22 5a f3       	vcvtss2sd %xmm11,%xmm11,%xmm14
  40a332:	c4 41 20 c6 eb ff    	vshufps $0xff,%xmm11,%xmm11,%xmm13
  40a338:	c5 8b 58 c9          	vaddsd %xmm1,%xmm14,%xmm1
  40a33c:	c4 41 20 c6 f3 55    	vshufps $0x55,%xmm11,%xmm11,%xmm14
  40a342:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  40a347:	c5 0b 58 f1          	vaddsd %xmm1,%xmm14,%xmm14
  40a34b:	c4 c1 20 15 cb       	vunpckhps %xmm11,%xmm11,%xmm1
  40a350:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a354:	c4 c1 73 58 ce       	vaddsd %xmm14,%xmm1,%xmm1
  40a359:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  40a35e:	c5 13 58 e9          	vaddsd %xmm1,%xmm13,%xmm13
  40a362:	c4 63 7d 19 d9 01    	vextractf128 $0x1,%ymm11,%xmm1
  40a368:	c5 72 5a e1          	vcvtss2sd %xmm1,%xmm1,%xmm12
  40a36c:	c4 41 1b 58 ed       	vaddsd %xmm13,%xmm12,%xmm13
  40a371:	c5 70 c6 e1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm12
  40a376:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  40a37b:	c4 41 1b 58 e5       	vaddsd %xmm13,%xmm12,%xmm12
  40a380:	c5 70 15 e9          	vunpckhps %xmm1,%xmm1,%xmm13
  40a384:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  40a389:	c4 41 13 58 ec       	vaddsd %xmm12,%xmm13,%xmm13
  40a38e:	c5 70 c6 e1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm12
  40a393:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  40a398:	c4 41 1b 58 e5       	vaddsd %xmm13,%xmm12,%xmm12
  40a39d:	62 73 7d 48 1b d9 01 	vextractf32x8 $0x1,%zmm11,%ymm1
  40a3a4:	c5 72 5a e9          	vcvtss2sd %xmm1,%xmm1,%xmm13
  40a3a8:	c4 41 13 58 e4       	vaddsd %xmm12,%xmm13,%xmm12
  40a3ad:	c5 70 c6 e9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm13
  40a3b2:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  40a3b7:	c4 41 13 58 ec       	vaddsd %xmm12,%xmm13,%xmm13
  40a3bc:	c5 70 15 e1          	vunpckhps %xmm1,%xmm1,%xmm12
  40a3c0:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  40a3c5:	c4 41 1b 58 e5       	vaddsd %xmm13,%xmm12,%xmm12
  40a3ca:	c5 70 c6 d9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm11
  40a3cf:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  40a3d4:	c4 41 23 58 dc       	vaddsd %xmm12,%xmm11,%xmm11
  40a3d9:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  40a3df:	c5 72 5a e1          	vcvtss2sd %xmm1,%xmm1,%xmm12
  40a3e3:	c4 41 1b 58 db       	vaddsd %xmm11,%xmm12,%xmm11
  40a3e8:	c5 70 c6 e1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm12
  40a3ed:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  40a3f2:	c4 41 1b 58 e3       	vaddsd %xmm11,%xmm12,%xmm12
  40a3f7:	c5 70 15 d9          	vunpckhps %xmm1,%xmm1,%xmm11
  40a3fb:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  40a400:	c4 41 23 58 dc       	vaddsd %xmm12,%xmm11,%xmm11
  40a405:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  40a40a:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a40e:	c4 c1 73 58 cb       	vaddsd %xmm11,%xmm1,%xmm1
  40a413:	c4 41 2a 5a ea       	vcvtss2sd %xmm10,%xmm10,%xmm13
  40a418:	c4 41 28 c6 e2 ff    	vshufps $0xff,%xmm10,%xmm10,%xmm12
  40a41e:	c5 93 58 c9          	vaddsd %xmm1,%xmm13,%xmm1
  40a422:	c4 41 28 c6 ea 55    	vshufps $0x55,%xmm10,%xmm10,%xmm13
  40a428:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  40a42d:	c5 13 58 e9          	vaddsd %xmm1,%xmm13,%xmm13
  40a431:	c4 c1 28 15 ca       	vunpckhps %xmm10,%xmm10,%xmm1
  40a436:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a43a:	c4 c1 73 58 cd       	vaddsd %xmm13,%xmm1,%xmm1
  40a43f:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  40a444:	c5 1b 58 e1          	vaddsd %xmm1,%xmm12,%xmm12
  40a448:	c4 63 7d 19 d1 01    	vextractf128 $0x1,%ymm10,%xmm1
  40a44e:	c5 72 5a d9          	vcvtss2sd %xmm1,%xmm1,%xmm11
  40a452:	c4 41 23 58 e4       	vaddsd %xmm12,%xmm11,%xmm12
  40a457:	c5 70 c6 d9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm11
  40a45c:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  40a461:	c4 41 23 58 dc       	vaddsd %xmm12,%xmm11,%xmm11
  40a466:	c5 70 15 e1          	vunpckhps %xmm1,%xmm1,%xmm12
  40a46a:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  40a46f:	c4 41 1b 58 e3       	vaddsd %xmm11,%xmm12,%xmm12
  40a474:	c5 70 c6 d9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm11
  40a479:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  40a47e:	c4 41 23 58 dc       	vaddsd %xmm12,%xmm11,%xmm11
  40a483:	62 73 7d 48 1b d1 01 	vextractf32x8 $0x1,%zmm10,%ymm1
  40a48a:	c5 72 5a e1          	vcvtss2sd %xmm1,%xmm1,%xmm12
  40a48e:	c4 41 1b 58 db       	vaddsd %xmm11,%xmm12,%xmm11
  40a493:	c5 70 c6 e1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm12
  40a498:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  40a49d:	c4 41 1b 58 e3       	vaddsd %xmm11,%xmm12,%xmm12
  40a4a2:	c5 70 15 d9          	vunpckhps %xmm1,%xmm1,%xmm11
  40a4a6:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  40a4ab:	c4 41 23 58 dc       	vaddsd %xmm12,%xmm11,%xmm11
  40a4b0:	c5 70 c6 d1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm10
  40a4b5:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  40a4ba:	c4 41 2b 58 d3       	vaddsd %xmm11,%xmm10,%xmm10
  40a4bf:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  40a4c5:	c5 72 5a d9          	vcvtss2sd %xmm1,%xmm1,%xmm11
  40a4c9:	c4 41 23 58 d2       	vaddsd %xmm10,%xmm11,%xmm10
  40a4ce:	c5 70 c6 d9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm11
  40a4d3:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  40a4d8:	c4 41 23 58 da       	vaddsd %xmm10,%xmm11,%xmm11
  40a4dd:	c5 70 15 d1          	vunpckhps %xmm1,%xmm1,%xmm10
  40a4e1:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  40a4e6:	c4 41 2b 58 d3       	vaddsd %xmm11,%xmm10,%xmm10
  40a4eb:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  40a4f0:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a4f4:	c4 c1 73 58 ca       	vaddsd %xmm10,%xmm1,%xmm1
  40a4f9:	c4 41 32 5a e1       	vcvtss2sd %xmm9,%xmm9,%xmm12
  40a4fe:	c4 41 30 c6 d9 ff    	vshufps $0xff,%xmm9,%xmm9,%xmm11
  40a504:	c5 9b 58 c9          	vaddsd %xmm1,%xmm12,%xmm1
  40a508:	c4 41 30 c6 e1 55    	vshufps $0x55,%xmm9,%xmm9,%xmm12
  40a50e:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  40a513:	c5 1b 58 e1          	vaddsd %xmm1,%xmm12,%xmm12
  40a517:	c4 c1 30 15 c9       	vunpckhps %xmm9,%xmm9,%xmm1
  40a51c:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a520:	c4 c1 73 58 cc       	vaddsd %xmm12,%xmm1,%xmm1
  40a525:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  40a52a:	c5 23 58 d9          	vaddsd %xmm1,%xmm11,%xmm11
  40a52e:	c4 63 7d 19 c9 01    	vextractf128 $0x1,%ymm9,%xmm1
  40a534:	c5 72 5a d1          	vcvtss2sd %xmm1,%xmm1,%xmm10
  40a538:	c4 41 2b 58 db       	vaddsd %xmm11,%xmm10,%xmm11
  40a53d:	c5 70 c6 d1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm10
  40a542:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  40a547:	c4 41 2b 58 d3       	vaddsd %xmm11,%xmm10,%xmm10
  40a54c:	c5 70 15 d9          	vunpckhps %xmm1,%xmm1,%xmm11
  40a550:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  40a555:	c4 41 23 58 da       	vaddsd %xmm10,%xmm11,%xmm11
  40a55a:	c5 70 c6 d1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm10
  40a55f:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  40a564:	c4 41 2b 58 d3       	vaddsd %xmm11,%xmm10,%xmm10
  40a569:	62 73 7d 48 1b c9 01 	vextractf32x8 $0x1,%zmm9,%ymm1
  40a570:	c5 72 5a d9          	vcvtss2sd %xmm1,%xmm1,%xmm11
  40a574:	c4 41 23 58 d2       	vaddsd %xmm10,%xmm11,%xmm10
  40a579:	c5 70 c6 d9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm11
  40a57e:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  40a583:	c4 41 23 58 da       	vaddsd %xmm10,%xmm11,%xmm11
  40a588:	c5 70 15 d1          	vunpckhps %xmm1,%xmm1,%xmm10
  40a58c:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  40a591:	c4 41 2b 58 d3       	vaddsd %xmm11,%xmm10,%xmm10
  40a596:	c5 70 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm9
  40a59b:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  40a5a0:	c4 41 33 58 ca       	vaddsd %xmm10,%xmm9,%xmm9
  40a5a5:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  40a5ab:	c5 72 5a d1          	vcvtss2sd %xmm1,%xmm1,%xmm10
  40a5af:	c4 41 2b 58 c9       	vaddsd %xmm9,%xmm10,%xmm9
  40a5b4:	c5 70 c6 d1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm10
  40a5b9:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  40a5be:	c4 41 2b 58 d1       	vaddsd %xmm9,%xmm10,%xmm10
  40a5c3:	c5 70 15 c9          	vunpckhps %xmm1,%xmm1,%xmm9
  40a5c7:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  40a5cc:	c4 41 33 58 ca       	vaddsd %xmm10,%xmm9,%xmm9
  40a5d1:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  40a5d6:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a5da:	c4 c1 73 58 c9       	vaddsd %xmm9,%xmm1,%xmm1
  40a5df:	c4 41 3a 5a d8       	vcvtss2sd %xmm8,%xmm8,%xmm11
  40a5e4:	c4 41 38 c6 d0 ff    	vshufps $0xff,%xmm8,%xmm8,%xmm10
  40a5ea:	c5 a3 58 c9          	vaddsd %xmm1,%xmm11,%xmm1
  40a5ee:	c4 41 38 c6 d8 55    	vshufps $0x55,%xmm8,%xmm8,%xmm11
  40a5f4:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  40a5f9:	c5 23 58 d9          	vaddsd %xmm1,%xmm11,%xmm11
  40a5fd:	c4 c1 38 15 c8       	vunpckhps %xmm8,%xmm8,%xmm1
  40a602:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a606:	c4 c1 73 58 cb       	vaddsd %xmm11,%xmm1,%xmm1
  40a60b:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  40a610:	c5 2b 58 d1          	vaddsd %xmm1,%xmm10,%xmm10
  40a614:	c4 63 7d 19 c1 01    	vextractf128 $0x1,%ymm8,%xmm1
  40a61a:	c5 72 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm9
  40a61e:	c4 41 33 58 d2       	vaddsd %xmm10,%xmm9,%xmm10
  40a623:	c5 70 c6 c9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm9
  40a628:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  40a62d:	c4 41 33 58 ca       	vaddsd %xmm10,%xmm9,%xmm9
  40a632:	c5 70 15 d1          	vunpckhps %xmm1,%xmm1,%xmm10
  40a636:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  40a63b:	c4 41 2b 58 d1       	vaddsd %xmm9,%xmm10,%xmm10
  40a640:	c5 70 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm9
  40a645:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  40a64a:	c4 41 33 58 ca       	vaddsd %xmm10,%xmm9,%xmm9
  40a64f:	62 73 7d 48 1b c1 01 	vextractf32x8 $0x1,%zmm8,%ymm1
  40a656:	c5 72 5a d1          	vcvtss2sd %xmm1,%xmm1,%xmm10
  40a65a:	c4 41 2b 58 c9       	vaddsd %xmm9,%xmm10,%xmm9
  40a65f:	c5 70 c6 d1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm10
  40a664:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  40a669:	c4 41 2b 58 d1       	vaddsd %xmm9,%xmm10,%xmm10
  40a66e:	c5 70 15 c9          	vunpckhps %xmm1,%xmm1,%xmm9
  40a672:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  40a677:	c4 41 33 58 ca       	vaddsd %xmm10,%xmm9,%xmm9
  40a67c:	c5 70 c6 c1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm8
  40a681:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  40a686:	c4 41 3b 58 c1       	vaddsd %xmm9,%xmm8,%xmm8
  40a68b:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  40a691:	c5 72 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm9
  40a695:	c4 41 33 58 c0       	vaddsd %xmm8,%xmm9,%xmm8
  40a69a:	c5 70 c6 c9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm9
  40a69f:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  40a6a4:	c4 41 33 58 c8       	vaddsd %xmm8,%xmm9,%xmm9
  40a6a9:	c5 70 15 c1          	vunpckhps %xmm1,%xmm1,%xmm8
  40a6ad:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  40a6b2:	c4 41 3b 58 c1       	vaddsd %xmm9,%xmm8,%xmm8
  40a6b7:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  40a6bc:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a6c0:	c4 c1 73 58 c8       	vaddsd %xmm8,%xmm1,%xmm1
  40a6c5:	c5 42 5a d7          	vcvtss2sd %xmm7,%xmm7,%xmm10
  40a6c9:	c5 40 c6 cf ff       	vshufps $0xff,%xmm7,%xmm7,%xmm9
  40a6ce:	c5 ab 58 c9          	vaddsd %xmm1,%xmm10,%xmm1
  40a6d2:	c5 40 c6 d7 55       	vshufps $0x55,%xmm7,%xmm7,%xmm10
  40a6d7:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  40a6dc:	c5 2b 58 d1          	vaddsd %xmm1,%xmm10,%xmm10
  40a6e0:	c5 c0 15 cf          	vunpckhps %xmm7,%xmm7,%xmm1
  40a6e4:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a6e8:	c4 c1 73 58 ca       	vaddsd %xmm10,%xmm1,%xmm1
  40a6ed:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  40a6f2:	c5 33 58 c9          	vaddsd %xmm1,%xmm9,%xmm9
  40a6f6:	c4 e3 7d 19 f9 01    	vextractf128 $0x1,%ymm7,%xmm1
  40a6fc:	c5 72 5a c1          	vcvtss2sd %xmm1,%xmm1,%xmm8
  40a700:	c4 41 33 58 c8       	vaddsd %xmm8,%xmm9,%xmm9
  40a705:	c5 70 c6 c1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm8
  40a70a:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  40a70f:	c4 41 3b 58 c1       	vaddsd %xmm9,%xmm8,%xmm8
  40a714:	c5 70 15 c9          	vunpckhps %xmm1,%xmm1,%xmm9
  40a718:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  40a71d:	c4 41 33 58 c8       	vaddsd %xmm8,%xmm9,%xmm9
  40a722:	c5 70 c6 c1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm8
  40a727:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  40a72c:	c4 41 3b 58 c1       	vaddsd %xmm9,%xmm8,%xmm8
  40a731:	62 f3 7d 48 1b f9 01 	vextractf32x8 $0x1,%zmm7,%ymm1
  40a738:	c5 72 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm9
  40a73c:	c4 41 33 58 c0       	vaddsd %xmm8,%xmm9,%xmm8
  40a741:	c5 70 c6 c9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm9
  40a746:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  40a74b:	c4 41 33 58 c8       	vaddsd %xmm8,%xmm9,%xmm9
  40a750:	c5 70 15 c1          	vunpckhps %xmm1,%xmm1,%xmm8
  40a754:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  40a759:	c4 41 3b 58 c1       	vaddsd %xmm9,%xmm8,%xmm8
  40a75e:	c5 f0 c6 f9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm7
  40a763:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  40a767:	c4 c1 43 58 f8       	vaddsd %xmm8,%xmm7,%xmm7
  40a76c:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  40a772:	c5 72 5a c1          	vcvtss2sd %xmm1,%xmm1,%xmm8
  40a776:	c5 bb 58 ff          	vaddsd %xmm7,%xmm8,%xmm7
  40a77a:	c5 70 c6 c1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm8
  40a77f:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  40a784:	c5 3b 58 c7          	vaddsd %xmm7,%xmm8,%xmm8
  40a788:	c5 f0 15 f9          	vunpckhps %xmm1,%xmm1,%xmm7
  40a78c:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  40a790:	c4 c1 43 58 f8       	vaddsd %xmm8,%xmm7,%xmm7
  40a795:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  40a79a:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a79e:	c5 f3 58 cf          	vaddsd %xmm7,%xmm1,%xmm1
  40a7a2:	c5 52 5a cd          	vcvtss2sd %xmm5,%xmm5,%xmm9
  40a7a6:	c5 50 c6 c5 ff       	vshufps $0xff,%xmm5,%xmm5,%xmm8
  40a7ab:	c5 b3 58 c9          	vaddsd %xmm1,%xmm9,%xmm1
  40a7af:	c5 50 c6 cd 55       	vshufps $0x55,%xmm5,%xmm5,%xmm9
  40a7b4:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  40a7b9:	c5 33 58 c9          	vaddsd %xmm1,%xmm9,%xmm9
  40a7bd:	c5 d0 15 cd          	vunpckhps %xmm5,%xmm5,%xmm1
  40a7c1:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a7c5:	c4 c1 73 58 c9       	vaddsd %xmm9,%xmm1,%xmm1
  40a7ca:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  40a7cf:	45 31 ed             	xor    %r13d,%r13d
  40a7d2:	c5 3b 58 c1          	vaddsd %xmm1,%xmm8,%xmm8
  40a7d6:	c4 e3 7d 19 e9 01    	vextractf128 $0x1,%ymm5,%xmm1
  40a7dc:	c5 f2 5a f9          	vcvtss2sd %xmm1,%xmm1,%xmm7
  40a7e0:	c4 41 43 58 c0       	vaddsd %xmm8,%xmm7,%xmm8
  40a7e5:	c5 f0 c6 f9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm7
  40a7ea:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  40a7ee:	c4 c1 43 58 f8       	vaddsd %xmm8,%xmm7,%xmm7
  40a7f3:	c5 70 15 c1          	vunpckhps %xmm1,%xmm1,%xmm8
  40a7f7:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  40a7fc:	c5 3b 58 c7          	vaddsd %xmm7,%xmm8,%xmm8
  40a800:	c5 f0 c6 f9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm7
  40a805:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  40a809:	c4 c1 43 58 f8       	vaddsd %xmm8,%xmm7,%xmm7
  40a80e:	62 f3 7d 48 1b e9 01 	vextractf32x8 $0x1,%zmm5,%ymm1
  40a815:	c5 72 5a c1          	vcvtss2sd %xmm1,%xmm1,%xmm8
  40a819:	c5 bb 58 ff          	vaddsd %xmm7,%xmm8,%xmm7
  40a81d:	c5 70 c6 c1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm8
  40a822:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  40a827:	c5 3b 58 c7          	vaddsd %xmm7,%xmm8,%xmm8
  40a82b:	c5 f0 15 f9          	vunpckhps %xmm1,%xmm1,%xmm7
  40a82f:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  40a833:	c4 c1 43 58 f8       	vaddsd %xmm8,%xmm7,%xmm7
  40a838:	c5 f0 c6 e9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm5
  40a83d:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  40a841:	c5 d3 58 ef          	vaddsd %xmm7,%xmm5,%xmm5
  40a845:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  40a84b:	c5 f2 5a f9          	vcvtss2sd %xmm1,%xmm1,%xmm7
  40a84f:	c5 c3 58 ed          	vaddsd %xmm5,%xmm7,%xmm5
  40a853:	c5 f0 c6 f9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm7
  40a858:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  40a85c:	c5 c3 58 fd          	vaddsd %xmm5,%xmm7,%xmm7
  40a860:	c5 f0 15 e9          	vunpckhps %xmm1,%xmm1,%xmm5
  40a864:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  40a868:	c5 d3 58 ef          	vaddsd %xmm7,%xmm5,%xmm5
  40a86c:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  40a871:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a875:	c5 f3 58 cd          	vaddsd %xmm5,%xmm1,%xmm1
  40a879:	c5 5a 5a c4          	vcvtss2sd %xmm4,%xmm4,%xmm8
  40a87d:	c5 d8 c6 fc ff       	vshufps $0xff,%xmm4,%xmm4,%xmm7
  40a882:	c5 bb 58 c9          	vaddsd %xmm1,%xmm8,%xmm1
  40a886:	c5 58 c6 c4 55       	vshufps $0x55,%xmm4,%xmm4,%xmm8
  40a88b:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  40a890:	c5 3b 58 c1          	vaddsd %xmm1,%xmm8,%xmm8
  40a894:	c5 d8 15 cc          	vunpckhps %xmm4,%xmm4,%xmm1
  40a898:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a89c:	c4 c1 73 58 c8       	vaddsd %xmm8,%xmm1,%xmm1
  40a8a1:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  40a8a5:	c5 c3 58 f9          	vaddsd %xmm1,%xmm7,%xmm7
  40a8a9:	c4 e3 7d 19 e1 01    	vextractf128 $0x1,%ymm4,%xmm1
  40a8af:	c5 f2 5a e9          	vcvtss2sd %xmm1,%xmm1,%xmm5
  40a8b3:	c5 d3 58 ff          	vaddsd %xmm7,%xmm5,%xmm7
  40a8b7:	c5 f0 c6 e9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm5
  40a8bc:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  40a8c0:	c5 d3 58 ef          	vaddsd %xmm7,%xmm5,%xmm5
  40a8c4:	c5 f0 15 f9          	vunpckhps %xmm1,%xmm1,%xmm7
  40a8c8:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  40a8cc:	c5 c3 58 fd          	vaddsd %xmm5,%xmm7,%xmm7
  40a8d0:	c5 f0 c6 e9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm5
  40a8d5:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  40a8d9:	c5 d3 58 ef          	vaddsd %xmm7,%xmm5,%xmm5
  40a8dd:	62 f3 7d 48 1b e1 01 	vextractf32x8 $0x1,%zmm4,%ymm1
  40a8e4:	c5 f2 5a f9          	vcvtss2sd %xmm1,%xmm1,%xmm7
  40a8e8:	c5 c3 58 ed          	vaddsd %xmm5,%xmm7,%xmm5
  40a8ec:	c5 f0 c6 f9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm7
  40a8f1:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  40a8f5:	c5 c3 58 fd          	vaddsd %xmm5,%xmm7,%xmm7
  40a8f9:	c5 f0 15 e9          	vunpckhps %xmm1,%xmm1,%xmm5
  40a8fd:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  40a901:	c5 d3 58 ef          	vaddsd %xmm7,%xmm5,%xmm5
  40a905:	c5 f0 c6 e1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm4
  40a90a:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  40a90e:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  40a912:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  40a918:	c5 f2 5a e9          	vcvtss2sd %xmm1,%xmm1,%xmm5
  40a91c:	c5 d3 58 e4          	vaddsd %xmm4,%xmm5,%xmm4
  40a920:	c5 f0 c6 e9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm5
  40a925:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  40a929:	c5 d3 58 ec          	vaddsd %xmm4,%xmm5,%xmm5
  40a92d:	c5 f0 15 e1          	vunpckhps %xmm1,%xmm1,%xmm4
  40a931:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  40a935:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  40a939:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  40a93e:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a942:	c5 f3 58 cc          	vaddsd %xmm4,%xmm1,%xmm1
  40a946:	c5 e2 5a fb          	vcvtss2sd %xmm3,%xmm3,%xmm7
  40a94a:	c5 e0 c6 eb ff       	vshufps $0xff,%xmm3,%xmm3,%xmm5
  40a94f:	c5 c3 58 c9          	vaddsd %xmm1,%xmm7,%xmm1
  40a953:	c5 e0 c6 fb 55       	vshufps $0x55,%xmm3,%xmm3,%xmm7
  40a958:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  40a95c:	c5 c3 58 f9          	vaddsd %xmm1,%xmm7,%xmm7
  40a960:	c5 e0 15 cb          	vunpckhps %xmm3,%xmm3,%xmm1
  40a964:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40a968:	c5 f3 58 cf          	vaddsd %xmm7,%xmm1,%xmm1
  40a96c:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  40a970:	c5 d3 58 e9          	vaddsd %xmm1,%xmm5,%xmm5
  40a974:	c4 e3 7d 19 d9 01    	vextractf128 $0x1,%ymm3,%xmm1
  40a97a:	c5 f2 5a e1          	vcvtss2sd %xmm1,%xmm1,%xmm4
  40a97e:	c5 db 58 ed          	vaddsd %xmm5,%xmm4,%xmm5
  40a982:	c5 f0 c6 e1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm4
  40a987:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  40a98b:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  40a98f:	c5 f0 15 e9          	vunpckhps %xmm1,%xmm1,%xmm5
  40a993:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  40a997:	c5 d3 58 ec          	vaddsd %xmm4,%xmm5,%xmm5
  40a99b:	c5 f0 c6 e1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm4
  40a9a0:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  40a9a4:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  40a9a8:	62 f3 7d 48 1b d9 01 	vextractf32x8 $0x1,%zmm3,%ymm1
  40a9af:	c5 f2 5a e9          	vcvtss2sd %xmm1,%xmm1,%xmm5
  40a9b3:	c5 d3 58 e4          	vaddsd %xmm4,%xmm5,%xmm4
  40a9b7:	c5 f0 c6 e9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm5
  40a9bc:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  40a9c0:	c5 d3 58 ec          	vaddsd %xmm4,%xmm5,%xmm5
  40a9c4:	c5 f0 15 e1          	vunpckhps %xmm1,%xmm1,%xmm4
  40a9c8:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  40a9cc:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  40a9d0:	c5 f0 c6 d9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm3
  40a9d5:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  40a9d9:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  40a9dd:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  40a9e3:	c5 f2 5a e1          	vcvtss2sd %xmm1,%xmm1,%xmm4
  40a9e7:	c5 db 58 db          	vaddsd %xmm3,%xmm4,%xmm3
  40a9eb:	c5 f0 c6 e1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm4
  40a9f0:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  40a9f4:	c5 db 58 e3          	vaddsd %xmm3,%xmm4,%xmm4
  40a9f8:	c5 f0 15 d9          	vunpckhps %xmm1,%xmm1,%xmm3
  40a9fc:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  40aa00:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  40aa04:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  40aa09:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40aa0d:	c5 f3 58 cb          	vaddsd %xmm3,%xmm1,%xmm1
  40aa11:	c5 ea 5a ea          	vcvtss2sd %xmm2,%xmm2,%xmm5
  40aa15:	c5 e8 c6 e2 ff       	vshufps $0xff,%xmm2,%xmm2,%xmm4
  40aa1a:	c5 d3 58 c9          	vaddsd %xmm1,%xmm5,%xmm1
  40aa1e:	c5 e8 c6 ea 55       	vshufps $0x55,%xmm2,%xmm2,%xmm5
  40aa23:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  40aa27:	c5 d3 58 e9          	vaddsd %xmm1,%xmm5,%xmm5
  40aa2b:	c5 e8 15 ca          	vunpckhps %xmm2,%xmm2,%xmm1
  40aa2f:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40aa33:	c5 f3 58 cd          	vaddsd %xmm5,%xmm1,%xmm1
  40aa37:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  40aa3b:	c5 db 58 e1          	vaddsd %xmm1,%xmm4,%xmm4
  40aa3f:	c4 e3 7d 19 d1 01    	vextractf128 $0x1,%ymm2,%xmm1
  40aa45:	c5 f2 5a d9          	vcvtss2sd %xmm1,%xmm1,%xmm3
  40aa49:	c5 e3 58 e4          	vaddsd %xmm4,%xmm3,%xmm4
  40aa4d:	c5 f0 c6 d9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm3
  40aa52:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  40aa56:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  40aa5a:	c5 f0 15 e1          	vunpckhps %xmm1,%xmm1,%xmm4
  40aa5e:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  40aa62:	c5 db 58 e3          	vaddsd %xmm3,%xmm4,%xmm4
  40aa66:	c5 f0 c6 d9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm3
  40aa6b:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  40aa6f:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  40aa73:	62 f3 7d 48 1b d1 01 	vextractf32x8 $0x1,%zmm2,%ymm1
  40aa7a:	c5 f2 5a e1          	vcvtss2sd %xmm1,%xmm1,%xmm4
  40aa7e:	c5 db 58 db          	vaddsd %xmm3,%xmm4,%xmm3
  40aa82:	c5 f0 c6 e1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm4
  40aa87:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  40aa8b:	c5 db 58 e3          	vaddsd %xmm3,%xmm4,%xmm4
  40aa8f:	c5 f0 15 d9          	vunpckhps %xmm1,%xmm1,%xmm3
  40aa93:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  40aa97:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  40aa9b:	c5 f0 c6 d1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm2
  40aaa0:	c5 ea 5a d2          	vcvtss2sd %xmm2,%xmm2,%xmm2
  40aaa4:	c5 eb 58 d3          	vaddsd %xmm3,%xmm2,%xmm2
  40aaa8:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  40aaae:	c5 f2 5a d9          	vcvtss2sd %xmm1,%xmm1,%xmm3
  40aab2:	c5 e3 58 d2          	vaddsd %xmm2,%xmm3,%xmm2
  40aab6:	c5 f0 c6 d9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm3
  40aabb:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  40aabf:	c5 e3 58 da          	vaddsd %xmm2,%xmm3,%xmm3
  40aac3:	c5 f0 15 d1          	vunpckhps %xmm1,%xmm1,%xmm2
  40aac7:	c5 ea 5a d2          	vcvtss2sd %xmm2,%xmm2,%xmm2
  40aacb:	c5 eb 58 d3          	vaddsd %xmm3,%xmm2,%xmm2
  40aacf:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  40aad4:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40aad8:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  40aadc:	c5 fa 5a e0          	vcvtss2sd %xmm0,%xmm0,%xmm4
  40aae0:	c5 f8 c6 d8 ff       	vshufps $0xff,%xmm0,%xmm0,%xmm3
  40aae5:	c5 db 58 c9          	vaddsd %xmm1,%xmm4,%xmm1
  40aae9:	c5 f8 c6 e0 55       	vshufps $0x55,%xmm0,%xmm0,%xmm4
  40aaee:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  40aaf2:	c5 db 58 e1          	vaddsd %xmm1,%xmm4,%xmm4
  40aaf6:	c5 f8 15 c8          	vunpckhps %xmm0,%xmm0,%xmm1
  40aafa:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40aafe:	c5 f3 58 cc          	vaddsd %xmm4,%xmm1,%xmm1
  40ab02:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  40ab06:	c5 e3 58 d9          	vaddsd %xmm1,%xmm3,%xmm3
  40ab0a:	c4 e3 7d 19 c1 01    	vextractf128 $0x1,%ymm0,%xmm1
  40ab10:	c5 f2 5a d1          	vcvtss2sd %xmm1,%xmm1,%xmm2
  40ab14:	c5 eb 58 d3          	vaddsd %xmm3,%xmm2,%xmm2
  40ab18:	c5 f0 c6 d9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm3
  40ab1d:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  40ab21:	c5 e3 58 da          	vaddsd %xmm2,%xmm3,%xmm3
  40ab25:	c5 f0 15 d1          	vunpckhps %xmm1,%xmm1,%xmm2
  40ab29:	c5 ea 5a d2          	vcvtss2sd %xmm2,%xmm2,%xmm2
  40ab2d:	c5 eb 58 d3          	vaddsd %xmm3,%xmm2,%xmm2
  40ab31:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  40ab36:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40ab3a:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  40ab3e:	62 f3 7d 48 1b c0 01 	vextractf32x8 $0x1,%zmm0,%ymm0
  40ab45:	c5 fa 5a d8          	vcvtss2sd %xmm0,%xmm0,%xmm3
  40ab49:	c5 e3 58 d9          	vaddsd %xmm1,%xmm3,%xmm3
  40ab4d:	c5 f8 c6 c8 55       	vshufps $0x55,%xmm0,%xmm0,%xmm1
  40ab52:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40ab56:	c5 f3 58 cb          	vaddsd %xmm3,%xmm1,%xmm1
  40ab5a:	c5 f8 15 d8          	vunpckhps %xmm0,%xmm0,%xmm3
  40ab5e:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  40ab62:	c5 e3 58 d9          	vaddsd %xmm1,%xmm3,%xmm3
  40ab66:	c5 f8 c6 c8 ff       	vshufps $0xff,%xmm0,%xmm0,%xmm1
  40ab6b:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40ab6f:	c5 f3 58 cb          	vaddsd %xmm3,%xmm1,%xmm1
  40ab73:	c4 e3 7d 19 c0 01    	vextractf128 $0x1,%ymm0,%xmm0
  40ab79:	c5 fa 5a d0          	vcvtss2sd %xmm0,%xmm0,%xmm2
  40ab7d:	c5 eb 58 c9          	vaddsd %xmm1,%xmm2,%xmm1
  40ab81:	c5 f8 c6 d0 55       	vshufps $0x55,%xmm0,%xmm0,%xmm2
  40ab86:	c5 ea 5a d2          	vcvtss2sd %xmm2,%xmm2,%xmm2
  40ab8a:	c5 eb 58 d1          	vaddsd %xmm1,%xmm2,%xmm2
  40ab8e:	c5 f8 15 c8          	vunpckhps %xmm0,%xmm0,%xmm1
  40ab92:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40ab96:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  40ab9a:	c5 f8 c6 c0 ff       	vshufps $0xff,%xmm0,%xmm0,%xmm0
  40ab9f:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  40aba3:	c5 fb 58 c9          	vaddsd %xmm1,%xmm0,%xmm1
  40aba7:	c5 f3 58 de          	vaddsd %xmm6,%xmm1,%xmm3
  40abab:	c4 e1 f9 7e db       	vmovq  %xmm3,%rbx
  40abb0:	c5 f8 77             	vzeroupper 
  40abb3:	e9 f7 cd ff ff       	jmpq   4079af <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x5f>
  40abb8:	62 f2 fd 48 19 0d ee 	vbroadcastsd 0x8dee(%rip),%zmm1        # 4139b0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x250>
  40abbf:	8d 00 00 
  40abc2:	62 f2 fd 48 19 05 bc 	vbroadcastsd 0x8cbc(%rip),%zmm0        # 413888 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x128>
  40abc9:	8c 00 00 
  40abcc:	62 f2 fd 48 19 1d ba 	vbroadcastsd 0x8cba(%rip),%zmm3        # 413890 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x130>
  40abd3:	8c 00 00 
  40abd6:	62 f2 fd 48 19 25 b8 	vbroadcastsd 0x8cb8(%rip),%zmm4        # 413898 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x138>
  40abdd:	8c 00 00 
  40abe0:	62 f2 fd 48 19 2d b6 	vbroadcastsd 0x8cb6(%rip),%zmm5        # 4138a0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x140>
  40abe7:	8c 00 00 
  40abea:	62 f2 fd 48 19 35 b4 	vbroadcastsd 0x8cb4(%rip),%zmm6        # 4138a8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x148>
  40abf1:	8c 00 00 
  40abf4:	62 72 fd 48 19 05 b2 	vbroadcastsd 0x8cb2(%rip),%zmm8        # 4138b0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x150>
  40abfb:	8c 00 00 
  40abfe:	62 72 fd 48 19 0d b0 	vbroadcastsd 0x8cb0(%rip),%zmm9        # 4138b8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x158>
  40ac05:	8c 00 00 
  40ac08:	62 72 fd 48 19 15 ae 	vbroadcastsd 0x8cae(%rip),%zmm10        # 4138c0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x160>
  40ac0f:	8c 00 00 
  40ac12:	62 72 fd 48 19 1d ac 	vbroadcastsd 0x8cac(%rip),%zmm11        # 4138c8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x168>
  40ac19:	8c 00 00 
  40ac1c:	62 72 fd 48 19 25 1a 	vbroadcastsd 0x8c1a(%rip),%zmm12        # 413840 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  40ac23:	8c 00 00 
  40ac26:	62 72 fd 48 19 2d a0 	vbroadcastsd 0x8ca0(%rip),%zmm13        # 4138d0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x170>
  40ac2d:	8c 00 00 
  40ac30:	62 f2 fd 48 19 15 9e 	vbroadcastsd 0x8c9e(%rip),%zmm2        # 4138d8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x178>
  40ac37:	8c 00 00 
  40ac3a:	62 f1 fd 48 28 f9    	vmovapd %zmm1,%zmm7
  40ac40:	62 f2 ed 48 98 f9    	vfmadd132pd %zmm1,%zmm2,%zmm7
  40ac46:	62 72 ed 48 98 e9    	vfmadd132pd %zmm1,%zmm2,%zmm13
  40ac4c:	62 72 ed 48 98 e1    	vfmadd132pd %zmm1,%zmm2,%zmm12
  40ac52:	62 72 ed 48 98 d9    	vfmadd132pd %zmm1,%zmm2,%zmm11
  40ac58:	62 72 ed 48 98 d1    	vfmadd132pd %zmm1,%zmm2,%zmm10
  40ac5e:	62 72 ed 48 98 c9    	vfmadd132pd %zmm1,%zmm2,%zmm9
  40ac64:	62 72 ed 48 98 c1    	vfmadd132pd %zmm1,%zmm2,%zmm8
  40ac6a:	62 f2 ed 48 98 f1    	vfmadd132pd %zmm1,%zmm2,%zmm6
  40ac70:	62 f2 ed 48 98 e9    	vfmadd132pd %zmm1,%zmm2,%zmm5
  40ac76:	62 f2 ed 48 98 e1    	vfmadd132pd %zmm1,%zmm2,%zmm4
  40ac7c:	62 f2 ed 48 98 d9    	vfmadd132pd %zmm1,%zmm2,%zmm3
  40ac82:	62 f2 ed 48 98 c1    	vfmadd132pd %zmm1,%zmm2,%zmm0
  40ac88:	ff c8                	dec    %eax
  40ac8a:	75 b4                	jne    40ac40 <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x32f0>
  40ac8c:	62 f3 fd 48 1b fa 01 	vextractf64x4 $0x1,%zmm7,%ymm2
  40ac93:	c5 ed 58 d7          	vaddpd %ymm7,%ymm2,%ymm2
  40ac97:	62 73 fd 48 1b ef 01 	vextractf64x4 $0x1,%zmm13,%ymm7
  40ac9e:	c4 c1 45 58 fd       	vaddpd %ymm13,%ymm7,%ymm7
  40aca3:	62 f3 fd 28 19 d1 01 	vextractf64x2 $0x1,%ymm2,%xmm1
  40acaa:	c5 f1 58 ca          	vaddpd %xmm2,%xmm1,%xmm1
  40acae:	45 31 ed             	xor    %r13d,%r13d
  40acb1:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  40acb5:	c5 f3 58 15 e3 8c 00 	vaddsd 0x8ce3(%rip),%xmm1,%xmm2        # 4139a0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x240>
  40acbc:	00 
  40acbd:	62 f3 fd 28 19 f9 01 	vextractf64x2 $0x1,%ymm7,%xmm1
  40acc4:	c5 f1 58 cf          	vaddpd %xmm7,%xmm1,%xmm1
  40acc8:	62 73 fd 48 1b e7 01 	vextractf64x4 $0x1,%zmm12,%ymm7
  40accf:	c4 c1 45 58 fc       	vaddpd %ymm12,%ymm7,%ymm7
  40acd4:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  40acd8:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  40acdc:	62 f3 fd 28 19 f9 01 	vextractf64x2 $0x1,%ymm7,%xmm1
  40ace3:	c5 f1 58 cf          	vaddpd %xmm7,%xmm1,%xmm1
  40ace7:	62 73 fd 48 1b df 01 	vextractf64x4 $0x1,%zmm11,%ymm7
  40acee:	c4 c1 45 58 fb       	vaddpd %ymm11,%ymm7,%ymm7
  40acf3:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  40acf7:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  40acfb:	62 f3 fd 28 19 f9 01 	vextractf64x2 $0x1,%ymm7,%xmm1
  40ad02:	c5 f1 58 cf          	vaddpd %xmm7,%xmm1,%xmm1
  40ad06:	62 73 fd 48 1b d7 01 	vextractf64x4 $0x1,%zmm10,%ymm7
  40ad0d:	c4 c1 45 58 fa       	vaddpd %ymm10,%ymm7,%ymm7
  40ad12:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  40ad16:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  40ad1a:	62 f3 fd 28 19 f9 01 	vextractf64x2 $0x1,%ymm7,%xmm1
  40ad21:	c5 f1 58 cf          	vaddpd %xmm7,%xmm1,%xmm1
  40ad25:	62 73 fd 48 1b cf 01 	vextractf64x4 $0x1,%zmm9,%ymm7
  40ad2c:	c4 c1 45 58 f9       	vaddpd %ymm9,%ymm7,%ymm7
  40ad31:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  40ad35:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  40ad39:	62 f3 fd 28 19 f9 01 	vextractf64x2 $0x1,%ymm7,%xmm1
  40ad40:	c5 f1 58 cf          	vaddpd %xmm7,%xmm1,%xmm1
  40ad44:	62 73 fd 48 1b c7 01 	vextractf64x4 $0x1,%zmm8,%ymm7
  40ad4b:	c4 c1 45 58 f8       	vaddpd %ymm8,%ymm7,%ymm7
  40ad50:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  40ad54:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  40ad58:	62 f3 fd 28 19 f9 01 	vextractf64x2 $0x1,%ymm7,%xmm1
  40ad5f:	c5 f1 58 cf          	vaddpd %xmm7,%xmm1,%xmm1
  40ad63:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  40ad67:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  40ad6b:	62 f3 fd 48 1b f1 01 	vextractf64x4 $0x1,%zmm6,%ymm1
  40ad72:	c5 f5 58 f6          	vaddpd %ymm6,%ymm1,%ymm6
  40ad76:	62 f3 fd 28 19 f1 01 	vextractf64x2 $0x1,%ymm6,%xmm1
  40ad7d:	c5 f1 58 ce          	vaddpd %xmm6,%xmm1,%xmm1
  40ad81:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  40ad85:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  40ad89:	62 f3 fd 48 1b e9 01 	vextractf64x4 $0x1,%zmm5,%ymm1
  40ad90:	c5 f5 58 ed          	vaddpd %ymm5,%ymm1,%ymm5
  40ad94:	62 f3 fd 28 19 e9 01 	vextractf64x2 $0x1,%ymm5,%xmm1
  40ad9b:	c5 f1 58 cd          	vaddpd %xmm5,%xmm1,%xmm1
  40ad9f:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  40ada3:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  40ada7:	62 f3 fd 48 1b e1 01 	vextractf64x4 $0x1,%zmm4,%ymm1
  40adae:	c5 f5 58 e4          	vaddpd %ymm4,%ymm1,%ymm4
  40adb2:	62 f3 fd 28 19 e1 01 	vextractf64x2 $0x1,%ymm4,%xmm1
  40adb9:	c5 f1 58 cc          	vaddpd %xmm4,%xmm1,%xmm1
  40adbd:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  40adc1:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  40adc5:	62 f3 fd 48 1b d9 01 	vextractf64x4 $0x1,%zmm3,%ymm1
  40adcc:	c5 f5 58 db          	vaddpd %ymm3,%ymm1,%ymm3
  40add0:	62 f3 fd 28 19 d9 01 	vextractf64x2 $0x1,%ymm3,%xmm1
  40add7:	c5 f1 58 cb          	vaddpd %xmm3,%xmm1,%xmm1
  40addb:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  40addf:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  40ade3:	62 f3 fd 48 1b c2 01 	vextractf64x4 $0x1,%zmm0,%ymm2
  40adea:	c5 fd 58 c2          	vaddpd %ymm2,%ymm0,%ymm0
  40adee:	62 f3 fd 28 19 c2 01 	vextractf64x2 $0x1,%ymm0,%xmm2
  40adf5:	c5 f9 58 c2          	vaddpd %xmm2,%xmm0,%xmm0
  40adf9:	c5 f9 7c c0          	vhaddpd %xmm0,%xmm0,%xmm0
  40adfd:	c5 fb 58 f1          	vaddsd %xmm1,%xmm0,%xmm6
  40ae01:	c4 e1 f9 7e f3       	vmovq  %xmm6,%rbx
  40ae06:	c5 f8 77             	vzeroupper 
  40ae09:	e9 a1 cb ff ff       	jmpq   4079af <_ZZ4mainENKUlmE_clEm._omp_fn.6+0x5f>
  40ae0e:	66 90                	xchg   %ax,%ax

000000000040ae10 <_ZZ4mainENKUlmE_clEm._omp_fn.2>:
  40ae10:	55                   	push   %rbp
  40ae11:	48 89 e5             	mov    %rsp,%rbp
  40ae14:	41 55                	push   %r13
  40ae16:	4c 8b 2f             	mov    (%rdi),%r13
  40ae19:	41 54                	push   %r12
  40ae1b:	53                   	push   %rbx
  40ae1c:	49 8b 85 98 00 00 00 	mov    0x98(%r13),%rax
  40ae23:	48 83 e4 c0          	and    $0xffffffffffffffc0,%rsp
  40ae27:	48 8b 18             	mov    (%rax),%rbx
  40ae2a:	48 85 db             	test   %rbx,%rbx
  40ae2d:	74 7f                	je     40aeae <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x9e>
  40ae2f:	e8 1c 87 ff ff       	callq  403550 <omp_get_num_threads@plt>
  40ae34:	4c 63 e0             	movslq %eax,%r12
  40ae37:	e8 44 86 ff ff       	callq  403480 <omp_get_thread_num@plt>
  40ae3c:	48 63 c8             	movslq %eax,%rcx
  40ae3f:	48 8d 43 07          	lea    0x7(%rbx),%rax
  40ae43:	48 c1 e8 03          	shr    $0x3,%rax
  40ae47:	31 d2                	xor    %edx,%edx
  40ae49:	49 f7 f4             	div    %r12
  40ae4c:	48 39 d1             	cmp    %rdx,%rcx
  40ae4f:	72 6f                	jb     40aec0 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0xb0>
  40ae51:	48 0f af c8          	imul   %rax,%rcx
  40ae55:	48 01 ca             	add    %rcx,%rdx
  40ae58:	48 01 d0             	add    %rdx,%rax
  40ae5b:	48 39 c2             	cmp    %rax,%rdx
  40ae5e:	73 4e                	jae    40aeae <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x9e>
  40ae60:	62 f2 fd 48 19 0d d6 	vbroadcastsd 0x89d6(%rip),%zmm1        # 413840 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  40ae67:	89 00 00 
  40ae6a:	48 c1 e2 03          	shl    $0x3,%rdx
  40ae6e:	48 c1 e0 03          	shl    $0x3,%rax
  40ae72:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40ae78:	49 8b 4d 58          	mov    0x58(%r13),%rcx
  40ae7c:	48 8b 31             	mov    (%rcx),%rsi
  40ae7f:	49 8b 4d 50          	mov    0x50(%r13),%rcx
  40ae83:	62 f1 fd 48 28 04 d6 	vmovapd (%rsi,%rdx,8),%zmm0
  40ae8a:	48 8b 09             	mov    (%rcx),%rcx
  40ae8d:	62 f2 f5 48 a8 04 d1 	vfmadd213pd (%rcx,%rdx,8),%zmm1,%zmm0
  40ae94:	49 8b 4d 48          	mov    0x48(%r13),%rcx
  40ae98:	48 8b 09             	mov    (%rcx),%rcx
  40ae9b:	62 f1 fd 48 2b 04 d1 	vmovntpd %zmm0,(%rcx,%rdx,8)
  40aea2:	48 83 c2 08          	add    $0x8,%rdx
  40aea6:	48 39 d0             	cmp    %rdx,%rax
  40aea9:	77 cd                	ja     40ae78 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x68>
  40aeab:	c5 f8 77             	vzeroupper 
  40aeae:	0f ae f8             	sfence 
  40aeb1:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40aeb5:	5b                   	pop    %rbx
  40aeb6:	41 5c                	pop    %r12
  40aeb8:	41 5d                	pop    %r13
  40aeba:	5d                   	pop    %rbp
  40aebb:	c3                   	retq   
  40aebc:	0f 1f 40 00          	nopl   0x0(%rax)
  40aec0:	48 ff c0             	inc    %rax
  40aec3:	31 d2                	xor    %edx,%edx
  40aec5:	eb 8a                	jmp    40ae51 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x41>
  40aec7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40aece:	00 00 

000000000040aed0 <_ZZ4mainENKUlmE_clEm._omp_fn.4>:
  40aed0:	55                   	push   %rbp
  40aed1:	48 89 e5             	mov    %rsp,%rbp
  40aed4:	41 55                	push   %r13
  40aed6:	4c 8b 2f             	mov    (%rdi),%r13
  40aed9:	41 54                	push   %r12
  40aedb:	53                   	push   %rbx
  40aedc:	49 8b 85 98 00 00 00 	mov    0x98(%r13),%rax
  40aee3:	48 83 e4 c0          	and    $0xffffffffffffffc0,%rsp
  40aee7:	48 8b 18             	mov    (%rax),%rbx
  40aeea:	48 85 db             	test   %rbx,%rbx
  40aeed:	74 69                	je     40af58 <_ZZ4mainENKUlmE_clEm._omp_fn.4+0x88>
  40aeef:	e8 5c 86 ff ff       	callq  403550 <omp_get_num_threads@plt>
  40aef4:	4c 63 e0             	movslq %eax,%r12
  40aef7:	e8 84 85 ff ff       	callq  403480 <omp_get_thread_num@plt>
  40aefc:	48 63 c8             	movslq %eax,%rcx
  40aeff:	48 8d 43 07          	lea    0x7(%rbx),%rax
  40af03:	48 c1 e8 03          	shr    $0x3,%rax
  40af07:	31 d2                	xor    %edx,%edx
  40af09:	49 f7 f4             	div    %r12
  40af0c:	48 39 d1             	cmp    %rdx,%rcx
  40af0f:	72 5f                	jb     40af70 <_ZZ4mainENKUlmE_clEm._omp_fn.4+0xa0>
  40af11:	48 0f af c8          	imul   %rax,%rcx
  40af15:	48 01 ca             	add    %rcx,%rdx
  40af18:	48 01 d0             	add    %rdx,%rax
  40af1b:	48 39 c2             	cmp    %rax,%rdx
  40af1e:	73 38                	jae    40af58 <_ZZ4mainENKUlmE_clEm._omp_fn.4+0x88>
  40af20:	48 c1 e2 03          	shl    $0x3,%rdx
  40af24:	48 c1 e0 03          	shl    $0x3,%rax
  40af28:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40af2f:	00 
  40af30:	49 8b 75 50          	mov    0x50(%r13),%rsi
  40af34:	49 8b 4d 48          	mov    0x48(%r13),%rcx
  40af38:	48 8b 36             	mov    (%rsi),%rsi
  40af3b:	48 8b 09             	mov    (%rcx),%rcx
  40af3e:	62 f1 fd 48 28 04 d6 	vmovapd (%rsi,%rdx,8),%zmm0
  40af45:	62 f1 fd 48 2b 04 d1 	vmovntpd %zmm0,(%rcx,%rdx,8)
  40af4c:	48 83 c2 08          	add    $0x8,%rdx
  40af50:	48 39 d0             	cmp    %rdx,%rax
  40af53:	77 db                	ja     40af30 <_ZZ4mainENKUlmE_clEm._omp_fn.4+0x60>
  40af55:	c5 f8 77             	vzeroupper 
  40af58:	0f ae f8             	sfence 
  40af5b:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40af5f:	5b                   	pop    %rbx
  40af60:	41 5c                	pop    %r12
  40af62:	41 5d                	pop    %r13
  40af64:	5d                   	pop    %rbp
  40af65:	c3                   	retq   
  40af66:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40af6d:	00 00 00 
  40af70:	48 ff c0             	inc    %rax
  40af73:	31 d2                	xor    %edx,%edx
  40af75:	eb 9a                	jmp    40af11 <_ZZ4mainENKUlmE_clEm._omp_fn.4+0x41>
  40af77:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40af7e:	00 00 

000000000040af80 <_Z11sweep_blockILi12EEvPKdPdmi._omp_fn.0>:
  40af80:	55                   	push   %rbp
  40af81:	48 89 e5             	mov    %rsp,%rbp
  40af84:	41 55                	push   %r13
  40af86:	41 54                	push   %r12
  40af88:	53                   	push   %rbx
  40af89:	48 8b 5f 10          	mov    0x10(%rdi),%rbx
  40af8d:	48 83 e4 c0          	and    $0xffffffffffffffc0,%rsp
  40af91:	48 85 db             	test   %rbx,%rbx
  40af94:	0f 84 a5 01 00 00    	je     40b13f <_Z11sweep_blockILi12EEvPKdPdmi._omp_fn.0+0x1bf>
  40af9a:	49 89 fd             	mov    %rdi,%r13
  40af9d:	e8 ae 85 ff ff       	callq  403550 <omp_get_num_threads@plt>
  40afa2:	4c 63 e0             	movslq %eax,%r12
  40afa5:	e8 d6 84 ff ff       	callq  403480 <omp_get_thread_num@plt>
  40afaa:	48 63 c8             	movslq %eax,%rcx
  40afad:	48 ba ab aa aa aa aa 	movabs $0xaaaaaaaaaaaaaaab,%rdx
  40afb4:	aa aa aa 
  40afb7:	48 8d 43 5f          	lea    0x5f(%rbx),%rax
  40afbb:	48 f7 e2             	mul    %rdx
  40afbe:	48 89 d0             	mov    %rdx,%rax
  40afc1:	48 c1 e8 06          	shr    $0x6,%rax
  40afc5:	31 d2                	xor    %edx,%edx
  40afc7:	49 f7 f4             	div    %r12
  40afca:	48 39 d1             	cmp    %rdx,%rcx
  40afcd:	0f 82 77 01 00 00    	jb     40b14a <_Z11sweep_blockILi12EEvPKdPdmi._omp_fn.0+0x1ca>
  40afd3:	48 0f af c8          	imul   %rax,%rcx
  40afd7:	48 01 ca             	add    %rcx,%rdx
  40afda:	48 01 d0             	add    %rdx,%rax
  40afdd:	48 39 c2             	cmp    %rax,%rdx
  40afe0:	0f 83 59 01 00 00    	jae    40b13f <_Z11sweep_blockILi12EEvPKdPdmi._omp_fn.0+0x1bf>
  40afe6:	48 8d 14 52          	lea    (%rdx,%rdx,2),%rdx
  40afea:	49 8b 4d 00          	mov    0x0(%r13),%rcx
  40afee:	48 89 d7             	mov    %rdx,%rdi
  40aff1:	4c 8d 04 40          	lea    (%rax,%rax,2),%r8
  40aff5:	48 c1 e2 08          	shl    $0x8,%rdx
  40aff9:	41 8b 75 18          	mov    0x18(%r13),%esi
  40affd:	62 f2 fd 48 19 0d d9 	vbroadcastsd 0x88d9(%rip),%zmm1        # 4138e0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x180>
  40b004:	88 00 00 
  40b007:	62 f2 fd 48 19 05 c7 	vbroadcastsd 0x88c7(%rip),%zmm0        # 4138d8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x178>
  40b00e:	88 00 00 
  40b011:	48 01 d1             	add    %rdx,%rcx
  40b014:	48 c1 e7 05          	shl    $0x5,%rdi
  40b018:	49 c1 e0 05          	shl    $0x5,%r8
  40b01c:	49 03 55 08          	add    0x8(%r13),%rdx
  40b020:	62 71 fd 48 28 29    	vmovapd (%rcx),%zmm13
  40b026:	62 71 fd 48 28 61 01 	vmovapd 0x40(%rcx),%zmm12
  40b02d:	62 71 fd 48 28 59 02 	vmovapd 0x80(%rcx),%zmm11
  40b034:	62 71 fd 48 28 51 03 	vmovapd 0xc0(%rcx),%zmm10
  40b03b:	62 71 fd 48 28 49 04 	vmovapd 0x100(%rcx),%zmm9
  40b042:	62 71 fd 48 28 41 05 	vmovapd 0x140(%rcx),%zmm8
  40b049:	62 f1 fd 48 28 79 06 	vmovapd 0x180(%rcx),%zmm7
  40b050:	62 f1 fd 48 28 71 07 	vmovapd 0x1c0(%rcx),%zmm6
  40b057:	62 f1 fd 48 28 69 08 	vmovapd 0x200(%rcx),%zmm5
  40b05e:	62 f1 fd 48 28 61 09 	vmovapd 0x240(%rcx),%zmm4
  40b065:	62 f1 fd 48 28 59 0a 	vmovapd 0x280(%rcx),%zmm3
  40b06c:	62 f1 fd 48 28 51 0b 	vmovapd 0x2c0(%rcx),%zmm2
  40b073:	85 f6                	test   %esi,%esi
  40b075:	7e 57                	jle    40b0ce <_Z11sweep_blockILi12EEvPKdPdmi._omp_fn.0+0x14e>
  40b077:	31 c0                	xor    %eax,%eax
  40b079:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40b080:	ff c0                	inc    %eax
  40b082:	62 72 fd 48 98 e9    	vfmadd132pd %zmm1,%zmm0,%zmm13
  40b088:	62 72 fd 48 98 e1    	vfmadd132pd %zmm1,%zmm0,%zmm12
  40b08e:	62 72 fd 48 98 d9    	vfmadd132pd %zmm1,%zmm0,%zmm11
  40b094:	62 72 fd 48 98 d1    	vfmadd132pd %zmm1,%zmm0,%zmm10
  40b09a:	62 72 fd 48 98 c9    	vfmadd132pd %zmm1,%zmm0,%zmm9
  40b0a0:	62 72 fd 48 98 c1    	vfmadd132pd %zmm1,%zmm0,%zmm8
  40b0a6:	62 f2 fd 48 98 f9    	vfmadd132pd %zmm1,%zmm0,%zmm7
  40b0ac:	62 f2 fd 48 98 f1    	vfmadd132pd %zmm1,%zmm0,%zmm6
  40b0b2:	62 f2 fd 48 98 e9    	vfmadd132pd %zmm1,%zmm0,%zmm5
  40b0b8:	62 f2 fd 48 98 e1    	vfmadd132pd %zmm1,%zmm0,%zmm4
  40b0be:	62 f2 fd 48 98 d9    	vfmadd132pd %zmm1,%zmm0,%zmm3
  40b0c4:	62 f2 fd 48 98 d1    	vfmadd132pd %zmm1,%zmm0,%zmm2
  40b0ca:	39 c6                	cmp    %eax,%esi
  40b0cc:	75 b2                	jne    40b080 <_Z11sweep_blockILi12EEvPKdPdmi._omp_fn.0+0x100>
  40b0ce:	48 83 c7 60          	add    $0x60,%rdi
  40b0d2:	62 71 fd 48 29 2a    	vmovapd %zmm13,(%rdx)
  40b0d8:	62 71 fd 48 29 62 01 	vmovapd %zmm12,0x40(%rdx)
  40b0df:	62 71 fd 48 29 5a 02 	vmovapd %zmm11,0x80(%rdx)
  40b0e6:	62 71 fd 48 29 52 03 	vmovapd %zmm10,0xc0(%rdx)
  40b0ed:	62 71 fd 48 29 4a 04 	vmovapd %zmm9,0x100(%rdx)
  40b0f4:	62 71 fd 48 29 42 05 	vmovapd %zmm8,0x140(%rdx)
  40b0fb:	62 f1 fd 48 29 7a 06 	vmovapd %zmm7,0x180(%rdx)
  40b102:	62 f1 fd 48 29 72 07 	vmovapd %zmm6,0x1c0(%rdx)
  40b109:	62 f1 fd 48 29 6a 08 	vmovapd %zmm5,0x200(%rdx)
  40b110:	62 f1 fd 48 29 62 09 	vmovapd %zmm4,0x240(%rdx)
  40b117:	62 f1 fd 48 29 5a 0a 	vmovapd %zmm3,0x280(%rdx)
  40b11e:	62 f1 fd 48 29 52 0b 	vmovapd %zmm2,0x2c0(%rdx)
  40b125:	48 81 c1 00 03 00 00 	add    $0x300,%rcx
  40b12c:	48 81 c2 00 03 00 00 	add    $0x300,%rdx
  40b133:	49 39 f8             	cmp    %rdi,%r8
  40b136:	0f 87 e4 fe ff ff    	ja     40b020 <_Z11sweep_blockILi12EEvPKdPdmi._omp_fn.0+0xa0>
  40b13c:	c5 f8 77             	vzeroupper 
  40b13f:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40b143:	5b                   	pop    %rbx
  40b144:	41 5c                	pop    %r12
  40b146:	41 5d                	pop    %r13
  40b148:	5d                   	pop    %rbp
  40b149:	c3                   	retq   
  40b14a:	48 ff c0             	inc    %rax
  40b14d:	31 d2                	xor    %edx,%edx
  40b14f:	e9 7f fe ff ff       	jmpq   40afd3 <_Z11sweep_blockILi12EEvPKdPdmi._omp_fn.0+0x53>
  40b154:	66 66 2e 0f 1f 84 00 	data16 nopw %cs:0x0(%rax,%rax,1)
  40b15b:	00 00 00 00 
  40b15f:	90                   	nop

000000000040b160 <_Z11sweep_blockILi16EEvPKdPdmi._omp_fn.0>:
  40b160:	55                   	push   %rbp
  40b161:	48 89 e5             	mov    %rsp,%rbp
  40b164:	41 55                	push   %r13
  40b166:	41 54                	push   %r12
  40b168:	53                   	push   %rbx
  40b169:	48 8b 5f 10          	mov    0x10(%rdi),%rbx
  40b16d:	48 83 e4 c0          	and    $0xffffffffffffffc0,%rsp
  40b171:	48 85 db             	test   %rbx,%rbx
  40b174:	0f 84 e1 01 00 00    	je     40b35b <_Z11sweep_blockILi16EEvPKdPdmi._omp_fn.0+0x1fb>
  40b17a:	49 89 fc             	mov    %rdi,%r12
  40b17d:	e8 ce 83 ff ff       	callq  403550 <omp_get_num_threads@plt>
  40b182:	41 89 c5             	mov    %eax,%r13d
  40b185:	e8 f6 82 ff ff       	callq  403480 <omp_get_thread_num@plt>
  40b18a:	48 63 c8             	movslq %eax,%rcx
  40b18d:	48 8d 43 7f          	lea    0x7f(%rbx),%rax
  40b191:	48 c1 e8 07          	shr    $0x7,%rax
  40b195:	49 63 f5             	movslq %r13d,%rsi
  40b198:	31 d2                	xor    %edx,%edx
  40b19a:	48 f7 f6             	div    %rsi
  40b19d:	48 39 d1             	cmp    %rdx,%rcx
  40b1a0:	0f 82 c0 01 00 00    	jb     40b366 <_Z11sweep_blockILi16EEvPKdPdmi._omp_fn.0+0x206>
  40b1a6:	48 0f af c8          	imul   %rax,%rcx
  40b1aa:	48 01 ca             	add    %rcx,%rdx
  40b1ad:	48 01 d0             	add    %rdx,%rax
  40b1b0:	48 39 c2             	cmp    %rax,%rdx
  40b1b3:	0f 83 a2 01 00 00    	jae    40b35b <_Z11sweep_blockILi16EEvPKdPdmi._omp_fn.0+0x1fb>
  40b1b9:	49 8b 0c 24          	mov    (%r12),%rcx
  40b1bd:	49 89 d0             	mov    %rdx,%r8
  40b1c0:	48 c1 e0 07          	shl    $0x7,%rax
  40b1c4:	48 c1 e2 0a          	shl    $0xa,%rdx
  40b1c8:	41 8b 74 24 18       	mov    0x18(%r12),%esi
  40b1cd:	62 f2 fd 48 19 0d 09 	vbroadcastsd 0x8709(%rip),%zmm1        # 4138e0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x180>
  40b1d4:	87 00 00 
  40b1d7:	62 f2 fd 48 19 05 f7 	vbroadcastsd 0x86f7(%rip),%zmm0        # 4138d8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x178>
  40b1de:	86 00 00 
  40b1e1:	48 01 d1             	add    %rdx,%rcx
  40b1e4:	49 c1 e0 07          	shl    $0x7,%r8
  40b1e8:	48 89 c7             	mov    %rax,%rdi
  40b1eb:	49 03 54 24 08       	add    0x8(%r12),%rdx
  40b1f0:	62 e1 fd 48 28 09    	vmovapd (%rcx),%zmm17
  40b1f6:	62 e1 fd 48 28 41 01 	vmovapd 0x40(%rcx),%zmm16
  40b1fd:	62 71 fd 48 28 79 02 	vmovapd 0x80(%rcx),%zmm15
  40b204:	62 71 fd 48 28 71 03 	vmovapd 0xc0(%rcx),%zmm14
  40b20b:	62 71 fd 48 28 69 04 	vmovapd 0x100(%rcx),%zmm13
  40b212:	62 71 fd 48 28 61 05 	vmovapd 0x140(%rcx),%zmm12
  40b219:	62 71 fd 48 28 59 06 	vmovapd 0x180(%rcx),%zmm11
  40b220:	62 71 fd 48 28 51 07 	vmovapd 0x1c0(%rcx),%zmm10
  40b227:	62 71 fd 48 28 49 08 	vmovapd 0x200(%rcx),%zmm9
  40b22e:	62 71 fd 48 28 41 09 	vmovapd 0x240(%rcx),%zmm8
  40b235:	62 f1 fd 48 28 79 0a 	vmovapd 0x280(%rcx),%zmm7
  40b23c:	62 f1 fd 48 28 71 0b 	vmovapd 0x2c0(%rcx),%zmm6
  40b243:	62 f1 fd 48 28 69 0c 	vmovapd 0x300(%rcx),%zmm5
  40b24a:	62 f1 fd 48 28 61 0d 	vmovapd 0x340(%rcx),%zmm4
  40b251:	62 f1 fd 48 28 59 0e 	vmovapd 0x380(%rcx),%zmm3
  40b258:	62 f1 fd 48 28 51 0f 	vmovapd 0x3c0(%rcx),%zmm2
  40b25f:	85 f6                	test   %esi,%esi
  40b261:	7e 6b                	jle    40b2ce <_Z11sweep_blockILi16EEvPKdPdmi._omp_fn.0+0x16e>
  40b263:	31 c0                	xor    %eax,%eax
  40b265:	0f 1f 00             	nopl   (%rax)
  40b268:	ff c0                	inc    %eax
  40b26a:	62 e2 fd 48 98 c9    	vfmadd132pd %zmm1,%zmm0,%zmm17
  40b270:	62 e2 fd 48 98 c1    	vfmadd132pd %zmm1,%zmm0,%zmm16
  40b276:	62 72 fd 48 98 f9    	vfmadd132pd %zmm1,%zmm0,%zmm15
  40b27c:	62 72 fd 48 98 f1    	vfmadd132pd %zmm1,%zmm0,%zmm14
  40b282:	62 72 fd 48 98 e9    	vfmadd132pd %zmm1,%zmm0,%zmm13
  40b288:	62 72 fd 48 98 e1    	vfmadd132pd %zmm1,%zmm0,%zmm12
  40b28e:	62 72 fd 48 98 d9    	vfmadd132pd %zmm1,%zmm0,%zmm11
  40b294:	62 72 fd 48 98 d1    	vfmadd132pd %zmm1,%zmm0,%zmm10
  40b29a:	62 72 fd 48 98 c9    	vfmadd132pd %zmm1,%zmm0,%zmm9
  40b2a0:	62 72 fd 48 98 c1    	vfmadd132pd %zmm1,%zmm0,%zmm8
  40b2a6:	62 f2 fd 48 98 f9    	vfmadd132pd %zmm1,%zmm0,%zmm7
  40b2ac:	62 f2 fd 48 98 f1    	vfmadd132pd %zmm1,%zmm0,%zmm6
  40b2b2:	62 f2 fd 48 98 e9    	vfmadd132pd %zmm1,%zmm0,%zmm5
  40b2b8:	62 f2 fd 48 98 e1    	vfmadd132pd %zmm1,%zmm0,%zmm4
  40b2be:	62 f2 fd 48 98 d9    	vfmadd132pd %zmm1,%zmm0,%zmm3
  40b2c4:	62 f2 fd 48 98 d1    	vfmadd132pd %zmm1,%zmm0,%zmm2
  40b2ca:	39 c6                	cmp    %eax,%esi
  40b2cc:	75 9a                	jne    40b268 <_Z11sweep_blockILi16EEvPKdPdmi._omp_fn.0+0x108>
  40b2ce:	49 83 e8 80          	sub    $0xffffffffffffff80,%r8
  40b2d2:	62 e1 fd 48 29 0a    	vmovapd %zmm17,(%rdx)
  40b2d8:	62 e1 fd 48 29 42 01 	vmovapd %zmm16,0x40(%rdx)
  40b2df:	62 71 fd 48 29 7a 02 	vmovapd %zmm15,0x80(%rdx)
  40b2e6:	62 71 fd 48 29 72 03 	vmovapd %zmm14,0xc0(%rdx)
  40b2ed:	62 71 fd 48 29 6a 04 	vmovapd %zmm13,0x100(%rdx)
  40b2f4:	62 71 fd 48 29 62 05 	vmovapd %zmm12,0x140(%rdx)
  40b2fb:	62 71 fd 48 29 5a 06 	vmovapd %zmm11,0x180(%rdx)
  40b302:	62 71 fd 48 29 52 07 	vmovapd %zmm10,0x1c0(%rdx)
  40b309:	62 71 fd 48 29 4a 08 	vmovapd %zmm9,0x200(%rdx)
  40b310:	62 71 fd 48 29 42 09 	vmovapd %zmm8,0x240(%rdx)
  40b317:	62 f1 fd 48 29 7a 0a 	vmovapd %zmm7,0x280(%rdx)
  40b31e:	62 f1 fd 48 29 72 0b 	vmovapd %zmm6,0x2c0(%rdx)
  40b325:	62 f1 fd 48 29 6a 0c 	vmovapd %zmm5,0x300(%rdx)
  40b32c:	62 f1 fd 48 29 62 0d 	vmovapd %zmm4,0x340(%rdx)
  40b333:	62 f1 fd 48 29 5a 0e 	vmovapd %zmm3,0x380(%rdx)
  40b33a:	62 f1 fd 48 29 52 0f 	vmovapd %zmm2,0x3c0(%rdx)
  40b341:	48 81 c1 00 04 00 00 	add    $0x400,%rcx
  40b348:	48 81 c2 00 04 00 00 	add    $0x400,%rdx
  40b34f:	4c 39 c7             	cmp    %r8,%rdi
  40b352:	0f 87 98 fe ff ff    	ja     40b1f0 <_Z11sweep_blockILi16EEvPKdPdmi._omp_fn.0+0x90>
  40b358:	c5 f8 77             	vzeroupper 
  40b35b:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40b35f:	5b                   	pop    %rbx
  40b360:	41 5c                	pop    %r12
  40b362:	41 5d                	pop    %r13
  40b364:	5d                   	pop    %rbp
  40b365:	c3                   	retq   
  40b366:	48 ff c0             	inc    %rax
  40b369:	31 d2                	xor    %edx,%edx
  40b36b:	e9 36 fe ff ff       	jmpq   40b1a6 <_Z11sweep_blockILi16EEvPKdPdmi._omp_fn.0+0x46>

000000000040b370 <_Z11sweep_blockILi8EEvPKdPdmi._omp_fn.0>:
  40b370:	55                   	push   %rbp
  40b371:	48 89 e5             	mov    %rsp,%rbp
  40b374:	41 55                	push   %r13
  40b376:	41 54                	push   %r12
  40b378:	53                   	push   %rbx
  40b379:	48 8b 5f 10          	mov    0x10(%rdi),%rbx
  40b37d:	48 83 e4 c0          	and    $0xffffffffffffffc0,%rsp
  40b381:	48 85 db             	test   %rbx,%rbx
  40b384:	0f 84 41 01 00 00    	je     40b4cb <_Z11sweep_blockILi8EEvPKdPdmi._omp_fn.0+0x15b>
  40b38a:	49 89 fd             	mov    %rdi,%r13
  40b38d:	e8 be 81 ff ff       	callq  403550 <omp_get_num_threads@plt>
  40b392:	4c 63 e0             	movslq %eax,%r12
  40b395:	e8 e6 80 ff ff       	callq  403480 <omp_get_thread_num@plt>
  40b39a:	48 63 c8             	movslq %eax,%rcx
  40b39d:	48 8d 43 3f          	lea    0x3f(%rbx),%rax
  40b3a1:	48 c1 e8 06          	shr    $0x6,%rax
  40b3a5:	31 d2                	xor    %edx,%edx
  40b3a7:	49 f7 f4             	div    %r12
  40b3aa:	48 39 d1             	cmp    %rdx,%rcx
  40b3ad:	0f 82 23 01 00 00    	jb     40b4d6 <_Z11sweep_blockILi8EEvPKdPdmi._omp_fn.0+0x166>
  40b3b3:	48 0f af c8          	imul   %rax,%rcx
  40b3b7:	48 01 ca             	add    %rcx,%rdx
  40b3ba:	48 01 d0             	add    %rdx,%rax
  40b3bd:	48 39 c2             	cmp    %rax,%rdx
  40b3c0:	0f 83 05 01 00 00    	jae    40b4cb <_Z11sweep_blockILi8EEvPKdPdmi._omp_fn.0+0x15b>
  40b3c6:	49 8b 4d 00          	mov    0x0(%r13),%rcx
  40b3ca:	49 89 d0             	mov    %rdx,%r8
  40b3cd:	48 c1 e0 06          	shl    $0x6,%rax
  40b3d1:	48 c1 e2 09          	shl    $0x9,%rdx
  40b3d5:	41 8b 75 18          	mov    0x18(%r13),%esi
  40b3d9:	62 f2 fd 48 19 0d fd 	vbroadcastsd 0x84fd(%rip),%zmm1        # 4138e0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x180>
  40b3e0:	84 00 00 
  40b3e3:	62 f2 fd 48 19 05 eb 	vbroadcastsd 0x84eb(%rip),%zmm0        # 4138d8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x178>
  40b3ea:	84 00 00 
  40b3ed:	48 01 d1             	add    %rdx,%rcx
  40b3f0:	49 c1 e0 06          	shl    $0x6,%r8
  40b3f4:	48 89 c7             	mov    %rax,%rdi
  40b3f7:	49 03 55 08          	add    0x8(%r13),%rdx
  40b3fb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40b400:	62 71 fd 48 28 09    	vmovapd (%rcx),%zmm9
  40b406:	62 71 fd 48 28 41 01 	vmovapd 0x40(%rcx),%zmm8
  40b40d:	62 f1 fd 48 28 79 02 	vmovapd 0x80(%rcx),%zmm7
  40b414:	62 f1 fd 48 28 71 03 	vmovapd 0xc0(%rcx),%zmm6
  40b41b:	62 f1 fd 48 28 69 04 	vmovapd 0x100(%rcx),%zmm5
  40b422:	62 f1 fd 48 28 61 05 	vmovapd 0x140(%rcx),%zmm4
  40b429:	62 f1 fd 48 28 59 06 	vmovapd 0x180(%rcx),%zmm3
  40b430:	62 f1 fd 48 28 51 07 	vmovapd 0x1c0(%rcx),%zmm2
  40b437:	85 f6                	test   %esi,%esi
  40b439:	7e 3b                	jle    40b476 <_Z11sweep_blockILi8EEvPKdPdmi._omp_fn.0+0x106>
  40b43b:	31 c0                	xor    %eax,%eax
  40b43d:	0f 1f 00             	nopl   (%rax)
  40b440:	ff c0                	inc    %eax
  40b442:	62 72 fd 48 98 c9    	vfmadd132pd %zmm1,%zmm0,%zmm9
  40b448:	62 72 fd 48 98 c1    	vfmadd132pd %zmm1,%zmm0,%zmm8
  40b44e:	62 f2 fd 48 98 f9    	vfmadd132pd %zmm1,%zmm0,%zmm7
  40b454:	62 f2 fd 48 98 f1    	vfmadd132pd %zmm1,%zmm0,%zmm6
  40b45a:	62 f2 fd 48 98 e9    	vfmadd132pd %zmm1,%zmm0,%zmm5
  40b460:	62 f2 fd 48 98 e1    	vfmadd132pd %zmm1,%zmm0,%zmm4
  40b466:	62 f2 fd 48 98 d9    	vfmadd132pd %zmm1,%zmm0,%zmm3
  40b46c:	62 f2 fd 48 98 d1    	vfmadd132pd %zmm1,%zmm0,%zmm2
  40b472:	39 c6                	cmp    %eax,%esi
  40b474:	75 ca                	jne    40b440 <_Z11sweep_blockILi8EEvPKdPdmi._omp_fn.0+0xd0>
  40b476:	49 83 c0 40          	add    $0x40,%r8
  40b47a:	62 71 fd 48 29 0a    	vmovapd %zmm9,(%rdx)
  40b480:	62 71 fd 48 29 42 01 	vmovapd %zmm8,0x40(%rdx)
  40b487:	62 f1 fd 48 29 7a 02 	vmovapd %zmm7,0x80(%rdx)
  40b48e:	62 f1 fd 48 29 72 03 	vmovapd %zmm6,0xc0(%rdx)
  40b495:	62 f1 fd 48 29 6a 04 	vmovapd %zmm5,0x100(%rdx)
  40b49c:	62 f1 fd 48 29 62 05 	vmovapd %zmm4,0x140(%rdx)
  40b4a3:	62 f1 fd 48 29 5a 06 	vmovapd %zmm3,0x180(%rdx)
  40b4aa:	62 f1 fd 48 29 52 07 	vmovapd %zmm2,0x1c0(%rdx)
  40b4b1:	48 81 c1 00 02 00 00 	add    $0x200,%rcx
  40b4b8:	48 81 c2 00 02 00 00 	add    $0x200,%rdx
  40b4bf:	4c 39 c7             	cmp    %r8,%rdi
  40b4c2:	0f 87 38 ff ff ff    	ja     40b400 <_Z11sweep_blockILi8EEvPKdPdmi._omp_fn.0+0x90>
  40b4c8:	c5 f8 77             	vzeroupper 
  40b4cb:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40b4cf:	5b                   	pop    %rbx
  40b4d0:	41 5c                	pop    %r12
  40b4d2:	41 5d                	pop    %r13
  40b4d4:	5d                   	pop    %rbp
  40b4d5:	c3                   	retq   
  40b4d6:	48 ff c0             	inc    %rax
  40b4d9:	31 d2                	xor    %edx,%edx
  40b4db:	e9 d3 fe ff ff       	jmpq   40b3b3 <_Z11sweep_blockILi8EEvPKdPdmi._omp_fn.0+0x43>

000000000040b4e0 <_ZZ4mainENKUlmE_clEm._omp_fn.0>:
  40b4e0:	55                   	push   %rbp
  40b4e1:	48 89 e5             	mov    %rsp,%rbp
  40b4e4:	41 57                	push   %r15
  40b4e6:	41 56                	push   %r14
  40b4e8:	41 55                	push   %r13
  40b4ea:	41 54                	push   %r12
  40b4ec:	53                   	push   %rbx
  40b4ed:	48 83 e4 c0          	and    $0xffffffffffffffc0,%rsp
  40b4f1:	48 83 ec 40          	sub    $0x40,%rsp
  40b4f5:	4c 8b 67 08          	mov    0x8(%rdi),%r12
  40b4f9:	48 89 7c 24 10       	mov    %rdi,0x10(%rsp)
  40b4fe:	e8 7d 7f ff ff       	callq  403480 <omp_get_thread_num@plt>
  40b503:	48 63 f8             	movslq %eax,%rdi
  40b506:	49 8b 44 24 28       	mov    0x28(%r12),%rax
  40b50b:	48 89 7c 24 20       	mov    %rdi,0x20(%rsp)
  40b510:	48 8b 00             	mov    (%rax),%rax
  40b513:	48 8b 0c f8          	mov    (%rax,%rdi,8),%rcx
  40b517:	49 8b 44 24 30       	mov    0x30(%r12),%rax
  40b51c:	48 89 4c 24 18       	mov    %rcx,0x18(%rsp)
  40b521:	48 8b 00             	mov    (%rax),%rax
  40b524:	4c 8b 34 f8          	mov    (%rax,%rdi,8),%r14
  40b528:	4c 39 f1             	cmp    %r14,%rcx
  40b52b:	72 23                	jb     40b550 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x70>
  40b52d:	45 31 ed             	xor    %r13d,%r13d
  40b530:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
  40b535:	f0 4c 01 68 68       	lock add %r13,0x68(%rax)
  40b53a:	48 8d 65 d8          	lea    -0x28(%rbp),%rsp
  40b53e:	5b                   	pop    %rbx
  40b53f:	41 5c                	pop    %r12
  40b541:	41 5d                	pop    %r13
  40b543:	41 5e                	pop    %r14
  40b545:	41 5f                	pop    %r15
  40b547:	5d                   	pop    %rbp
  40b548:	c3                   	retq   
  40b549:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40b550:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
  40b555:	45 31 ed             	xor    %r13d,%r13d
  40b558:	48 8b 00             	mov    (%rax),%rax
  40b55b:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
  40b560:	49 8b 44 24 38       	mov    0x38(%r12),%rax
  40b565:	48 8b 00             	mov    (%rax),%rax
  40b568:	4c 8b 3c f8          	mov    (%rax,%rdi,8),%r15
  40b56c:	0f 1f 40 00          	nopl   0x0(%rax)
  40b570:	49 8b 44 24 20       	mov    0x20(%r12),%rax
  40b575:	49 8b 54 24 48       	mov    0x48(%r12),%rdx
  40b57a:	48 8b 38             	mov    (%rax),%rdi
  40b57d:	49 8b 44 24 58       	mov    0x58(%r12),%rax
  40b582:	48 8b 32             	mov    (%rdx),%rsi
  40b585:	48 8b 08             	mov    (%rax),%rcx
  40b588:	49 8b 54 24 40       	mov    0x40(%r12),%rdx
  40b58d:	49 8b 44 24 50       	mov    0x50(%r12),%rax
  40b592:	49 8d 1c 3f          	lea    (%r15,%rdi,1),%rbx
  40b596:	48 8b 00             	mov    (%rax),%rax
  40b599:	8b 12                	mov    (%rdx),%edx
  40b59b:	49 39 de             	cmp    %rbx,%r14
  40b59e:	0f 87 0c 01 00 00    	ja     40b6b0 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x1d0>
  40b5a4:	83 fa 02             	cmp    $0x2,%edx
  40b5a7:	0f 84 5b 02 00 00    	je     40b808 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x328>
  40b5ad:	0f 87 bd 00 00 00    	ja     40b670 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x190>
  40b5b3:	4c 89 f3             	mov    %r14,%rbx
  40b5b6:	85 d2                	test   %edx,%edx
  40b5b8:	0f 84 9a 02 00 00    	je     40b858 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x378>
  40b5be:	4a 8d 34 fe          	lea    (%rsi,%r15,8),%rsi
  40b5c2:	4c 89 fa             	mov    %r15,%rdx
  40b5c5:	49 39 df             	cmp    %rbx,%r15
  40b5c8:	73 35                	jae    40b5ff <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x11f>
  40b5ca:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40b5d0:	62 f1 fd 48 28 0c d0 	vmovapd (%rax,%rdx,8),%zmm1
  40b5d7:	62 f1 fd 48 28 05 5f 	vmovapd 0x825f(%rip),%zmm0        # 413840 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  40b5de:	82 00 00 
  40b5e1:	48 83 c6 40          	add    $0x40,%rsi
  40b5e5:	62 f2 f5 48 98 04 d1 	vfmadd132pd (%rcx,%rdx,8),%zmm1,%zmm0
  40b5ec:	48 83 c2 08          	add    $0x8,%rdx
  40b5f0:	62 f1 fd 48 2b 46 ff 	vmovntpd %zmm0,-0x40(%rsi)
  40b5f7:	48 39 da             	cmp    %rbx,%rdx
  40b5fa:	72 d4                	jb     40b5d0 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0xf0>
  40b5fc:	c5 f8 77             	vzeroupper 
  40b5ff:	4d 29 fd             	sub    %r15,%r13
  40b602:	49 01 dd             	add    %rbx,%r13
  40b605:	49 39 de             	cmp    %rbx,%r14
  40b608:	0f 84 82 00 00 00    	je     40b690 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x1b0>
  40b60e:	49 89 df             	mov    %rbx,%r15
  40b611:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40b615:	48 8d 74 24 30       	lea    0x30(%rsp),%rsi
  40b61a:	bf 01 00 00 00       	mov    $0x1,%edi
  40b61f:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40b625:	e8 96 7c ff ff       	callq  4032c0 <clock_gettime@plt>
  40b62a:	48 69 44 24 30 00 ca 	imul   $0x3b9aca00,0x30(%rsp),%rax
  40b631:	9a 3b 
  40b633:	48 03 44 24 38       	add    0x38(%rsp),%rax
  40b638:	48 39 44 24 28       	cmp    %rax,0x28(%rsp)
  40b63d:	0f 87 2d ff ff ff    	ja     40b570 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x90>
  40b643:	49 8b 44 24 68       	mov    0x68(%r12),%rax
  40b648:	80 38 00             	cmpb   $0x0,(%rax)
  40b64b:	0f 84 ef 01 00 00    	je     40b840 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x360>
  40b651:	0f ae f8             	sfence 
  40b654:	49 8b 44 24 38       	mov    0x38(%r12),%rax
  40b659:	48 8b 5c 24 20       	mov    0x20(%rsp),%rbx
  40b65e:	48 8b 00             	mov    (%rax),%rax
  40b661:	4c 89 3c d8          	mov    %r15,(%rax,%rbx,8)
  40b665:	e9 c6 fe ff ff       	jmpq   40b530 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x50>
  40b66a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40b670:	83 fa 03             	cmp    $0x3,%edx
  40b673:	0f 85 7f 01 00 00    	jne    40b7f8 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x318>
  40b679:	4c 89 f3             	mov    %r14,%rbx
  40b67c:	4d 39 f7             	cmp    %r14,%r15
  40b67f:	0f 82 25 01 00 00    	jb     40b7aa <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x2ca>
  40b685:	0f 1f 00             	nopl   (%rax)
  40b688:	4d 29 fd             	sub    %r15,%r13
  40b68b:	4d 01 f5             	add    %r14,%r13
  40b68e:	66 90                	xchg   %ax,%ax
  40b690:	49 8b 44 24 60       	mov    0x60(%r12),%rax
  40b695:	48 8b 74 24 20       	mov    0x20(%rsp),%rsi
  40b69a:	48 8b 00             	mov    (%rax),%rax
  40b69d:	4c 8b 7c 24 18       	mov    0x18(%rsp),%r15
  40b6a2:	c6 04 30 01          	movb   $0x1,(%rax,%rsi,1)
  40b6a6:	e9 66 ff ff ff       	jmpq   40b611 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x131>
  40b6ab:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40b6b0:	83 fa 02             	cmp    $0x2,%edx
  40b6b3:	0f 84 27 01 00 00    	je     40b7e0 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x300>
  40b6b9:	0f 87 e1 00 00 00    	ja     40b7a0 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x2c0>
  40b6bf:	85 d2                	test   %edx,%edx
  40b6c1:	0f 85 f7 fe ff ff    	jne    40b5be <_ZZ4mainENKUlmE_clEm._omp_fn.0+0xde>
  40b6c7:	49 39 df             	cmp    %rbx,%r15
  40b6ca:	0f 83 18 01 00 00    	jae    40b7e8 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x308>
  40b6d0:	49 89 d8             	mov    %rbx,%r8
  40b6d3:	4d 29 f8             	sub    %r15,%r8
  40b6d6:	49 8d 50 ff          	lea    -0x1(%r8),%rdx
  40b6da:	48 83 fa 02          	cmp    $0x2,%rdx
  40b6de:	0f 86 82 01 00 00    	jbe    40b866 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x386>
  40b6e4:	4d 89 c1             	mov    %r8,%r9
  40b6e7:	4a 8d 3c fd 00 00 00 	lea    0x0(,%r15,8),%rdi
  40b6ee:	00 
  40b6ef:	49 c1 e9 02          	shr    $0x2,%r9
  40b6f3:	4c 8d 1c 38          	lea    (%rax,%rdi,1),%r11
  40b6f7:	4c 8d 14 39          	lea    (%rcx,%rdi,1),%r10
  40b6fb:	49 c1 e1 05          	shl    $0x5,%r9
  40b6ff:	48 01 f7             	add    %rsi,%rdi
  40b702:	31 d2                	xor    %edx,%edx
  40b704:	0f 1f 40 00          	nopl   0x0(%rax)
  40b708:	c4 c1 7d 10 04 12    	vmovupd (%r10,%rdx,1),%ymm0
  40b70e:	c4 c1 7d 10 1c 13    	vmovupd (%r11,%rdx,1),%ymm3
  40b714:	c4 e2 e5 98 05 23 81 	vfmadd132pd 0x8123(%rip),%ymm3,%ymm0        # 413840 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  40b71b:	00 00 
  40b71d:	c5 fd 11 04 17       	vmovupd %ymm0,(%rdi,%rdx,1)
  40b722:	48 83 c2 20          	add    $0x20,%rdx
  40b726:	4c 39 ca             	cmp    %r9,%rdx
  40b729:	75 dd                	jne    40b708 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x228>
  40b72b:	4c 89 c7             	mov    %r8,%rdi
  40b72e:	48 83 e7 fc          	and    $0xfffffffffffffffc,%rdi
  40b732:	49 8d 14 3f          	lea    (%r15,%rdi,1),%rdx
  40b736:	49 39 f8             	cmp    %rdi,%r8
  40b739:	0f 84 bd fe ff ff    	je     40b5fc <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x11c>
  40b73f:	c5 f8 77             	vzeroupper 
  40b742:	49 29 f8             	sub    %rdi,%r8
  40b745:	49 83 f8 01          	cmp    $0x1,%r8
  40b749:	74 2e                	je     40b779 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x299>
  40b74b:	4c 01 ff             	add    %r15,%rdi
  40b74e:	c5 f9 10 04 f9       	vmovupd (%rcx,%rdi,8),%xmm0
  40b753:	c5 f9 10 2c f8       	vmovupd (%rax,%rdi,8),%xmm5
  40b758:	c4 e2 d1 98 05 df 80 	vfmadd132pd 0x80df(%rip),%xmm5,%xmm0        # 413840 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  40b75f:	00 00 
  40b761:	c5 f9 11 04 fe       	vmovupd %xmm0,(%rsi,%rdi,8)
  40b766:	4c 89 c7             	mov    %r8,%rdi
  40b769:	48 83 e7 fe          	and    $0xfffffffffffffffe,%rdi
  40b76d:	48 01 fa             	add    %rdi,%rdx
  40b770:	4c 39 c7             	cmp    %r8,%rdi
  40b773:	0f 84 86 fe ff ff    	je     40b5ff <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x11f>
  40b779:	c5 fb 10 04 d1       	vmovsd (%rcx,%rdx,8),%xmm0
  40b77e:	c5 fb 10 24 d0       	vmovsd (%rax,%rdx,8),%xmm4
  40b783:	c4 e2 d9 99 05 b4 80 	vfmadd132sd 0x80b4(%rip),%xmm4,%xmm0        # 413840 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  40b78a:	00 00 
  40b78c:	c5 fb 11 04 d6       	vmovsd %xmm0,(%rsi,%rdx,8)
  40b791:	e9 69 fe ff ff       	jmpq   40b5ff <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x11f>
  40b796:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40b79d:	00 00 00 
  40b7a0:	83 fa 03             	cmp    $0x3,%edx
  40b7a3:	75 43                	jne    40b7e8 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x308>
  40b7a5:	49 39 df             	cmp    %rbx,%r15
  40b7a8:	73 3e                	jae    40b7e8 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x308>
  40b7aa:	4a 8d 0c fe          	lea    (%rsi,%r15,8),%rcx
  40b7ae:	4c 89 fa             	mov    %r15,%rdx
  40b7b1:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40b7b8:	62 f1 fd 48 28 14 d0 	vmovapd (%rax,%rdx,8),%zmm2
  40b7bf:	48 83 c2 08          	add    $0x8,%rdx
  40b7c3:	62 f1 fd 48 2b 11    	vmovntpd %zmm2,(%rcx)
  40b7c9:	48 83 c1 40          	add    $0x40,%rcx
  40b7cd:	48 39 da             	cmp    %rbx,%rdx
  40b7d0:	72 e6                	jb     40b7b8 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x2d8>
  40b7d2:	e9 25 fe ff ff       	jmpq   40b5fc <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x11c>
  40b7d7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40b7de:	00 00 
  40b7e0:	49 39 df             	cmp    %rbx,%r15
  40b7e3:	72 2f                	jb     40b814 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x334>
  40b7e5:	0f 1f 00             	nopl   (%rax)
  40b7e8:	49 01 fd             	add    %rdi,%r13
  40b7eb:	49 89 df             	mov    %rbx,%r15
  40b7ee:	e9 1e fe ff ff       	jmpq   40b611 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x131>
  40b7f3:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40b7f8:	4d 01 f5             	add    %r14,%r13
  40b7fb:	4d 29 fd             	sub    %r15,%r13
  40b7fe:	e9 8d fe ff ff       	jmpq   40b690 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x1b0>
  40b803:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40b808:	4c 89 f3             	mov    %r14,%rbx
  40b80b:	4d 39 f7             	cmp    %r14,%r15
  40b80e:	0f 83 74 fe ff ff    	jae    40b688 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x1a8>
  40b814:	4a 8d 3c fd 00 00 00 	lea    0x0(,%r15,8),%rdi
  40b81b:	00 
  40b81c:	48 89 da             	mov    %rbx,%rdx
  40b81f:	4c 8d 04 38          	lea    (%rax,%rdi,1),%r8
  40b823:	4c 29 fa             	sub    %r15,%rdx
  40b826:	48 01 f7             	add    %rsi,%rdi
  40b829:	48 c1 e2 03          	shl    $0x3,%rdx
  40b82d:	4c 89 c6             	mov    %r8,%rsi
  40b830:	e8 6b 7c ff ff       	callq  4034a0 <memmove@plt>
  40b835:	e9 c5 fd ff ff       	jmpq   40b5ff <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x11f>
  40b83a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40b840:	49 8b 44 24 70       	mov    0x70(%r12),%rax
  40b845:	80 38 00             	cmpb   $0x0,(%rax)
  40b848:	0f 85 03 fe ff ff    	jne    40b651 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x171>
  40b84e:	e9 01 fe ff ff       	jmpq   40b654 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x174>
  40b853:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40b858:	4d 39 f7             	cmp    %r14,%r15
  40b85b:	0f 82 6f fe ff ff    	jb     40b6d0 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x1f0>
  40b861:	e9 22 fe ff ff       	jmpq   40b688 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x1a8>
  40b866:	4c 89 fa             	mov    %r15,%rdx
  40b869:	31 ff                	xor    %edi,%edi
  40b86b:	e9 d2 fe ff ff       	jmpq   40b742 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x262>

000000000040b870 <_ZZ4mainENKUlmE_clEm>:
  40b870:	55                   	push   %rbp
  40b871:	48 89 e5             	mov    %rsp,%rbp
  40b874:	41 55                	push   %r13
  40b876:	41 54                	push   %r12
  40b878:	53                   	push   %rbx
  40b879:	48 89 f3             	mov    %rsi,%rbx
  40b87c:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  40b880:	48 81 ec a0 00 00 00 	sub    $0xa0,%rsp
  40b887:	48 8b 07             	mov    (%rdi),%rax
  40b88a:	80 38 00             	cmpb   $0x0,(%rax)
  40b88d:	0f 85 15 01 00 00    	jne    40b9a8 <_ZZ4mainENKUlmE_clEm+0x138>
  40b893:	48 8b 47 08          	mov    0x8(%rdi),%rax
  40b897:	49 89 fc             	mov    %rdi,%r12
  40b89a:	80 38 00             	cmpb   $0x0,(%rax)
  40b89d:	0f 85 6d 01 00 00    	jne    40ba10 <_ZZ4mainENKUlmE_clEm+0x1a0>
  40b8a3:	48 8b 47 20          	mov    0x20(%rdi),%rax
  40b8a7:	48 8b 00             	mov    (%rax),%rax
  40b8aa:	48 85 c0             	test   %rax,%rax
  40b8ad:	0f 85 96 01 00 00    	jne    40ba49 <_ZZ4mainENKUlmE_clEm+0x1d9>
  40b8b3:	48 8b 97 90 00 00 00 	mov    0x90(%rdi),%rdx
  40b8ba:	80 3a 00             	cmpb   $0x0,(%rdx)
  40b8bd:	0f 85 78 02 00 00    	jne    40bb3b <_ZZ4mainENKUlmE_clEm+0x2cb>
  40b8c3:	48 8b 57 68          	mov    0x68(%rdi),%rdx
  40b8c7:	80 3a 00             	cmpb   $0x0,(%rdx)
  40b8ca:	0f 85 c3 02 00 00    	jne    40bb93 <_ZZ4mainENKUlmE_clEm+0x323>
  40b8d0:	48 8b 97 a0 00 00 00 	mov    0xa0(%rdi),%rdx
  40b8d7:	80 3a 00             	cmpb   $0x0,(%rdx)
  40b8da:	0f 85 17 05 00 00    	jne    40bdf7 <_ZZ4mainENKUlmE_clEm+0x587>
  40b8e0:	48 8b 57 70          	mov    0x70(%rdi),%rdx
  40b8e4:	44 0f b6 2a          	movzbl (%rdx),%r13d
  40b8e8:	45 84 ed             	test   %r13b,%r13b
  40b8eb:	0f 85 b7 05 00 00    	jne    40bea8 <_ZZ4mainENKUlmE_clEm+0x638>
  40b8f1:	48 8b 97 a8 00 00 00 	mov    0xa8(%rdi),%rdx
  40b8f8:	80 3a 00             	cmpb   $0x0,(%rdx)
  40b8fb:	0f 85 ec 05 00 00    	jne    40beed <_ZZ4mainENKUlmE_clEm+0x67d>
  40b901:	48 8b 87 f8 00 00 00 	mov    0xf8(%rdi),%rax
  40b908:	0f b6 18             	movzbl (%rax),%ebx
  40b90b:	84 db                	test   %bl,%bl
  40b90d:	0f 84 d2 02 00 00    	je     40bbe5 <_ZZ4mainENKUlmE_clEm+0x375>
  40b913:	48 8b 97 08 01 00 00 	mov    0x108(%rdi),%rdx
  40b91a:	48 8b 87 00 01 00 00 	mov    0x100(%rdi),%rax
  40b921:	8b 3a                	mov    (%rdx),%edi
  40b923:	49 8b 94 24 98 00 00 	mov    0x98(%r12),%rdx
  40b92a:	00 
  40b92b:	8b 00                	mov    (%rax),%eax
  40b92d:	48 8b 32             	mov    (%rdx),%rsi
  40b930:	49 8b 54 24 48       	mov    0x48(%r12),%rdx
  40b935:	48 8b 0a             	mov    (%rdx),%rcx
  40b938:	49 8b 54 24 50       	mov    0x50(%r12),%rdx
  40b93d:	48 8b 12             	mov    (%rdx),%rdx
  40b940:	c4 e1 f9 6e f2       	vmovq  %rdx,%xmm6
  40b945:	c4 e3 c9 22 c1 01    	vpinsrq $0x1,%rcx,%xmm6,%xmm0
  40b94b:	83 f8 0c             	cmp    $0xc,%eax
  40b94e:	0f 84 29 05 00 00    	je     40be7d <_ZZ4mainENKUlmE_clEm+0x60d>
  40b954:	83 f8 10             	cmp    $0x10,%eax
  40b957:	0f 85 df 04 00 00    	jne    40be3c <_ZZ4mainENKUlmE_clEm+0x5cc>
  40b95d:	89 7c 24 38          	mov    %edi,0x38(%rsp)
  40b961:	48 89 74 24 30       	mov    %rsi,0x30(%rsp)
  40b966:	31 c9                	xor    %ecx,%ecx
  40b968:	31 d2                	xor    %edx,%edx
  40b96a:	48 8d 74 24 20       	lea    0x20(%rsp),%rsi
  40b96f:	bf 60 b1 40 00       	mov    $0x40b160,%edi
  40b974:	c5 f9 7f 44 24 20    	vmovdqa %xmm0,0x20(%rsp)
  40b97a:	e8 b1 7a ff ff       	callq  403430 <GOMP_parallel@plt>
  40b97f:	49 8b 84 24 08 01 00 	mov    0x108(%r12),%rax
  40b986:	00 
  40b987:	49 8b 94 24 98 00 00 	mov    0x98(%r12),%rdx
  40b98e:	00 
  40b98f:	48 63 00             	movslq (%rax),%rax
  40b992:	48 0f af 02          	imul   (%rdx),%rax
  40b996:	48 01 c0             	add    %rax,%rax
  40b999:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40b99d:	5b                   	pop    %rbx
  40b99e:	41 5c                	pop    %r12
  40b9a0:	41 5d                	pop    %r13
  40b9a2:	5d                   	pop    %rbp
  40b9a3:	c3                   	retq   
  40b9a4:	0f 1f 40 00          	nopl   0x0(%rax)
  40b9a8:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40b9ac:	48 8d 74 24 20       	lea    0x20(%rsp),%rsi
  40b9b1:	bf 01 00 00 00       	mov    $0x1,%edi
  40b9b6:	c5 f9 7f 44 24 20    	vmovdqa %xmm0,0x20(%rsp)
  40b9bc:	e8 ff 78 ff ff       	callq  4032c0 <clock_gettime@plt>
  40b9c1:	48 69 44 24 20 00 ca 	imul   $0x3b9aca00,0x20(%rsp),%rax
  40b9c8:	9a 3b 
  40b9ca:	48 03 44 24 28       	add    0x28(%rsp),%rax
  40b9cf:	48 39 c3             	cmp    %rax,%rbx
  40b9d2:	0f 86 56 01 00 00    	jbe    40bb2e <_ZZ4mainENKUlmE_clEm+0x2be>
  40b9d8:	48 c7 44 24 20 00 00 	movq   $0x0,0x20(%rsp)
  40b9df:	00 00 
  40b9e1:	48 c7 44 24 28 40 4b 	movq   $0x4c4b40,0x28(%rsp)
  40b9e8:	4c 00 
  40b9ea:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40b9f0:	48 8d 74 24 20       	lea    0x20(%rsp),%rsi
  40b9f5:	48 89 f7             	mov    %rsi,%rdi
  40b9f8:	e8 e3 76 ff ff       	callq  4030e0 <nanosleep@plt>
  40b9fd:	83 f8 ff             	cmp    $0xffffffff,%eax
  40ba00:	75 a6                	jne    40b9a8 <_ZZ4mainENKUlmE_clEm+0x138>
  40ba02:	e8 39 76 ff ff       	callq  403040 <__errno_location@plt>
  40ba07:	83 38 04             	cmpl   $0x4,(%rax)
  40ba0a:	74 e4                	je     40b9f0 <_ZZ4mainENKUlmE_clEm+0x180>
  40ba0c:	eb 9a                	jmp    40b9a8 <_ZZ4mainENKUlmE_clEm+0x138>
  40ba0e:	66 90                	xchg   %ax,%ax
  40ba10:	48 8b 47 10          	mov    0x10(%rdi),%rax
  40ba14:	48 8b 00             	mov    (%rax),%rax
  40ba17:	48 85 c0             	test   %rax,%rax
  40ba1a:	0f 8e 79 ff ff ff    	jle    40b999 <_ZZ4mainENKUlmE_clEm+0x129>
  40ba20:	48 8b 77 18          	mov    0x18(%rdi),%rsi
  40ba24:	31 d2                	xor    %edx,%edx
  40ba26:	48 8b 0e             	mov    (%rsi),%rcx
  40ba29:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40ba30:	48 8b 09             	mov    (%rcx),%rcx
  40ba33:	48 ff c2             	inc    %rdx
  40ba36:	48 89 0e             	mov    %rcx,(%rsi)
  40ba39:	48 39 c2             	cmp    %rax,%rdx
  40ba3c:	75 f2                	jne    40ba30 <_ZZ4mainENKUlmE_clEm+0x1c0>
  40ba3e:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40ba42:	5b                   	pop    %rbx
  40ba43:	41 5c                	pop    %r12
  40ba45:	41 5d                	pop    %r13
  40ba47:	5d                   	pop    %rbp
  40ba48:	c3                   	retq   
  40ba49:	48 8d 4f 28          	lea    0x28(%rdi),%rcx
  40ba4d:	48 8d 47 20          	lea    0x20(%rdi),%rax
  40ba51:	48 8d 57 30          	lea    0x30(%rdi),%rdx
  40ba55:	c4 e1 f9 6e ef       	vmovq  %rdi,%xmm5
  40ba5a:	c4 e1 f9 6e c9       	vmovq  %rcx,%xmm1
  40ba5f:	c4 e3 f1 22 ca 01    	vpinsrq $0x1,%rdx,%xmm1,%xmm1
  40ba65:	c4 e3 d1 22 c0 01    	vpinsrq $0x1,%rax,%xmm5,%xmm0
  40ba6b:	c4 e3 7d 38 c1 01    	vinserti128 $0x1,%xmm1,%ymm0,%ymm0
  40ba71:	48 8d 47 38          	lea    0x38(%rdi),%rax
  40ba75:	48 8d 5f 48          	lea    0x48(%rdi),%rbx
  40ba79:	48 8d 57 50          	lea    0x50(%rdi),%rdx
  40ba7d:	c5 fe 7f 44 24 28    	vmovdqu %ymm0,0x28(%rsp)
  40ba83:	c4 e1 f9 6e cb       	vmovq  %rbx,%xmm1
  40ba88:	c4 e1 f9 6e c0       	vmovq  %rax,%xmm0
  40ba8d:	48 8d 47 40          	lea    0x40(%rdi),%rax
  40ba91:	c4 e3 f1 22 ca 01    	vpinsrq $0x1,%rdx,%xmm1,%xmm1
  40ba97:	c4 e3 f9 22 c0 01    	vpinsrq $0x1,%rax,%xmm0,%xmm0
  40ba9d:	c4 e3 7d 38 c1 01    	vinserti128 $0x1,%xmm1,%ymm0,%ymm0
  40baa3:	48 8d 47 58          	lea    0x58(%rdi),%rax
  40baa7:	48 8d 4f 68          	lea    0x68(%rdi),%rcx
  40baab:	48 8d 57 70          	lea    0x70(%rdi),%rdx
  40baaf:	c5 fe 7f 44 24 48    	vmovdqu %ymm0,0x48(%rsp)
  40bab5:	c4 e1 f9 6e c9       	vmovq  %rcx,%xmm1
  40baba:	c4 e1 f9 6e c0       	vmovq  %rax,%xmm0
  40babf:	48 8d 47 60          	lea    0x60(%rdi),%rax
  40bac3:	c4 e3 f1 22 ca 01    	vpinsrq $0x1,%rdx,%xmm1,%xmm1
  40bac9:	c4 e3 f9 22 c0 01    	vpinsrq $0x1,%rax,%xmm0,%xmm0
  40bacf:	48 89 74 24 20       	mov    %rsi,0x20(%rsp)
  40bad4:	c4 e3 7d 38 c1 01    	vinserti128 $0x1,%xmm1,%ymm0,%ymm0
  40bada:	31 c9                	xor    %ecx,%ecx
  40badc:	31 d2                	xor    %edx,%edx
  40bade:	48 8d 74 24 20       	lea    0x20(%rsp),%rsi
  40bae3:	bf e0 b4 40 00       	mov    $0x40b4e0,%edi
  40bae8:	48 c7 84 24 88 00 00 	movq   $0x0,0x88(%rsp)
  40baef:	00 00 00 00 00 
  40baf4:	c5 fe 7f 44 24 68    	vmovdqu %ymm0,0x68(%rsp)
  40bafa:	c5 f8 77             	vzeroupper 
  40bafd:	e8 2e 79 ff ff       	callq  403430 <GOMP_parallel@plt>
  40bb02:	49 8b 8c 24 80 00 00 	mov    0x80(%r12),%rcx
  40bb09:	00 
  40bb0a:	48 8b 84 24 88 00 00 	mov    0x88(%rsp),%rax
  40bb11:	00 
  40bb12:	48 8b 19             	mov    (%rcx),%rbx
  40bb15:	49 8b 54 24 78       	mov    0x78(%r12),%rdx
  40bb1a:	48 0f af d8          	imul   %rax,%rbx
  40bb1e:	48 89 1a             	mov    %rbx,(%rdx)
  40bb21:	49 8b 94 24 88 00 00 	mov    0x88(%r12),%rdx
  40bb28:	00 
  40bb29:	80 3a 00             	cmpb   $0x0,(%rdx)
  40bb2c:	75 57                	jne    40bb85 <_ZZ4mainENKUlmE_clEm+0x315>
  40bb2e:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40bb32:	5b                   	pop    %rbx
  40bb33:	41 5c                	pop    %r12
  40bb35:	41 5d                	pop    %r13
  40bb37:	31 c0                	xor    %eax,%eax
  40bb39:	5d                   	pop    %rbp
  40bb3a:	c3                   	retq   
  40bb3b:	48 8d 47 48          	lea    0x48(%rdi),%rax
  40bb3f:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
  40bb44:	48 8d 47 50          	lea    0x50(%rdi),%rax
  40bb48:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
  40bb4d:	48 8d 47 58          	lea    0x58(%rdi),%rax
  40bb51:	48 89 7c 24 20       	mov    %rdi,0x20(%rsp)
  40bb56:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
  40bb5b:	31 c9                	xor    %ecx,%ecx
  40bb5d:	48 8d 87 98 00 00 00 	lea    0x98(%rdi),%rax
  40bb64:	31 d2                	xor    %edx,%edx
  40bb66:	48 8d 74 24 20       	lea    0x20(%rsp),%rsi
  40bb6b:	bf 10 76 40 00       	mov    $0x407610,%edi
  40bb70:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
  40bb75:	e8 b6 78 ff ff       	callq  403430 <GOMP_parallel@plt>
  40bb7a:	49 8b 84 24 98 00 00 	mov    0x98(%r12),%rax
  40bb81:	00 
  40bb82:	48 8b 00             	mov    (%rax),%rax
  40bb85:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40bb89:	5b                   	pop    %rbx
  40bb8a:	41 5c                	pop    %r12
  40bb8c:	41 5d                	pop    %r13
  40bb8e:	48 01 c0             	add    %rax,%rax
  40bb91:	5d                   	pop    %rbp
  40bb92:	c3                   	retq   
  40bb93:	48 8d 47 48          	lea    0x48(%rdi),%rax
  40bb97:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
  40bb9c:	48 8d 47 50          	lea    0x50(%rdi),%rax
  40bba0:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
  40bba5:	48 8d 47 58          	lea    0x58(%rdi),%rax
  40bba9:	48 89 7c 24 20       	mov    %rdi,0x20(%rsp)
  40bbae:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
  40bbb3:	31 c9                	xor    %ecx,%ecx
  40bbb5:	48 8d 87 98 00 00 00 	lea    0x98(%rdi),%rax
  40bbbc:	31 d2                	xor    %edx,%edx
  40bbbe:	48 8d 74 24 20       	lea    0x20(%rsp),%rsi
  40bbc3:	bf 10 ae 40 00       	mov    $0x40ae10,%edi
  40bbc8:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
  40bbcd:	e8 5e 78 ff ff       	callq  403430 <GOMP_parallel@plt>
  40bbd2:	49 8b 84 24 98 00 00 	mov    0x98(%r12),%rax
  40bbd9:	00 
  40bbda:	48 8b 00             	mov    (%rax),%rax
  40bbdd:	48 01 c0             	add    %rax,%rax
  40bbe0:	e9 b4 fd ff ff       	jmpq   40b999 <_ZZ4mainENKUlmE_clEm+0x129>
  40bbe5:	48 8d 87 00 01 00 00 	lea    0x100(%rdi),%rax
  40bbec:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
  40bbf1:	48 8d 87 10 01 00 00 	lea    0x110(%rdi),%rax
  40bbf8:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
  40bbfd:	48 8d 87 18 01 00 00 	lea    0x118(%rdi),%rax
  40bc04:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
  40bc09:	48 8d 87 20 01 00 00 	lea    0x120(%rdi),%rax
  40bc10:	c4 e1 f9 6e c0       	vmovq  %rax,%xmm0
  40bc15:	48 8d 87 28 01 00 00 	lea    0x128(%rdi),%rax
  40bc1c:	c4 e3 f9 22 c0 01    	vpinsrq $0x1,%rax,%xmm0,%xmm0
  40bc22:	48 89 7c 24 20       	mov    %rdi,0x20(%rsp)
  40bc27:	48 8d 87 30 01 00 00 	lea    0x130(%rdi),%rax
  40bc2e:	31 d2                	xor    %edx,%edx
  40bc30:	31 c9                	xor    %ecx,%ecx
  40bc32:	48 8d 74 24 20       	lea    0x20(%rsp),%rsi
  40bc37:	bf 50 79 40 00       	mov    $0x407950,%edi
  40bc3c:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
  40bc41:	c7 44 24 60 00 00 00 	movl   $0x0,0x60(%rsp)
  40bc48:	00 
  40bc49:	48 c7 44 24 58 00 00 	movq   $0x0,0x58(%rsp)
  40bc50:	00 00 
  40bc52:	c5 f9 7f 44 24 40    	vmovdqa %xmm0,0x40(%rsp)
  40bc58:	e8 d3 77 ff ff       	callq  403430 <GOMP_parallel@plt>
  40bc5d:	8b 44 24 60          	mov    0x60(%rsp),%eax
  40bc61:	c5 fb 10 4c 24 58    	vmovsd 0x58(%rsp),%xmm1
  40bc67:	49 8b 94 24 e8 00 00 	mov    0xe8(%r12),%rdx
  40bc6e:	00 
  40bc6f:	c5 fb 11 0a          	vmovsd %xmm1,(%rdx)
  40bc73:	85 c0                	test   %eax,%eax
  40bc75:	75 21                	jne    40bc98 <_ZZ4mainENKUlmE_clEm+0x428>
  40bc77:	c5 f1 54 05 81 7d 00 	vandpd 0x7d81(%rip),%xmm1,%xmm0        # 413a00 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x2a0>
  40bc7e:	00 
  40bc7f:	c5 fb 10 15 69 7c 00 	vmovsd 0x7c69(%rip),%xmm2        # 4138f0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x190>
  40bc86:	00 
  40bc87:	c5 f9 2e d0          	vucomisd %xmm0,%xmm2
  40bc8b:	72 0b                	jb     40bc98 <_ZZ4mainENKUlmE_clEm+0x428>
  40bc8d:	c5 f9 2f 0d 0b 7d 00 	vcomisd 0x7d0b(%rip),%xmm1        # 4139a0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x240>
  40bc94:	00 
  40bc95:	0f 97 c3             	seta   %bl
  40bc98:	49 8b 94 24 f0 00 00 	mov    0xf0(%r12),%rdx
  40bc9f:	00 
  40bca0:	49 8b 8c 24 30 01 00 	mov    0x130(%r12),%rcx
  40bca7:	00 
  40bca8:	22 1a                	and    (%rdx),%bl
  40bcaa:	88 1a                	mov    %bl,(%rdx)
  40bcac:	80 39 00             	cmpb   $0x0,(%rcx)
  40bcaf:	0f 84 b2 01 00 00    	je     40be67 <_ZZ4mainENKUlmE_clEm+0x5f7>
  40bcb5:	49 8b 84 24 40 01 00 	mov    0x140(%r12),%rax
  40bcbc:	00 
  40bcbd:	c5 fa 7e 1d 3b 7d 00 	vmovq  0x7d3b(%rip),%xmm3        # 413a00 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x2a0>
  40bcc4:	00 
  40bcc5:	c5 fb 10 00          	vmovsd (%rax),%xmm0
  40bcc9:	c5 f3 5c d0          	vsubsd %xmm0,%xmm1,%xmm2
  40bccd:	c5 f9 54 c3          	vandpd %xmm3,%xmm0,%xmm0
  40bcd1:	c5 e9 54 d3          	vandpd %xmm3,%xmm2,%xmm2
  40bcd5:	c5 fb 10 1d 0b 7c 00 	vmovsd 0x7c0b(%rip),%xmm3        # 4138e8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x188>
  40bcdc:	00 
  40bcdd:	c5 fb 59 c3          	vmulsd %xmm3,%xmm0,%xmm0
  40bce1:	c5 fb 5f c3          	vmaxsd %xmm3,%xmm0,%xmm0
  40bce5:	c5 f9 2f c2          	vcomisd %xmm2,%xmm0
  40bce9:	0f 97 c0             	seta   %al
  40bcec:	21 c3                	and    %eax,%ebx
  40bcee:	88 1a                	mov    %bl,(%rdx)
  40bcf0:	49 8b b4 24 20 01 00 	mov    0x120(%r12),%rsi
  40bcf7:	00 
  40bcf8:	49 8b 84 24 48 01 00 	mov    0x148(%r12),%rax
  40bcff:	00 
  40bd00:	80 3e 00             	cmpb   $0x0,(%rsi)
  40bd03:	48 63 00             	movslq (%rax),%rax
  40bd06:	c5 e8 57 d2          	vxorps %xmm2,%xmm2,%xmm2
  40bd0a:	74 3a                	je     40bd46 <_ZZ4mainENKUlmE_clEm+0x4d6>
  40bd0c:	c5 eb 2a c0          	vcvtsi2sd %eax,%xmm2,%xmm0
  40bd10:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  40bd16:	c5 fb 59 05 6a 7b 00 	vmulsd 0x7b6a(%rip),%xmm0,%xmm0        # 413888 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x128>
  40bd1d:	00 
  40bd1e:	c5 fb 59 05 da 7b 00 	vmulsd 0x7bda(%rip),%xmm0,%xmm0        # 413900 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1a0>
  40bd25:	00 
  40bd26:	c5 fb 59 05 9a 7b 00 	vmulsd 0x7b9a(%rip),%xmm0,%xmm0        # 4138c8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x168>
  40bd2d:	00 
  40bd2e:	c5 fb 59 05 d2 7b 00 	vmulsd 0x7bd2(%rip),%xmm0,%xmm0        # 413908 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1a8>
  40bd35:	00 
  40bd36:	c5 f9 2e c1          	vucomisd %xmm1,%xmm0
  40bd3a:	40 0f 9b c7          	setnp  %dil
  40bd3e:	41 0f 45 f8          	cmovne %r8d,%edi
  40bd42:	21 fb                	and    %edi,%ebx
  40bd44:	88 1a                	mov    %bl,(%rdx)
  40bd46:	49 8b bc 24 28 01 00 	mov    0x128(%r12),%rdi
  40bd4d:	00 
  40bd4e:	80 3f 00             	cmpb   $0x0,(%rdi)
  40bd51:	74 41                	je     40bd94 <_ZZ4mainENKUlmE_clEm+0x524>
  40bd53:	4d 8b 84 24 00 01 00 	mov    0x100(%r12),%r8
  40bd5a:	00 
  40bd5b:	41 b9 00 00 00 00    	mov    $0x0,%r9d
  40bd61:	c4 c1 6b 2a 00       	vcvtsi2sdl (%r8),%xmm2,%xmm0
  40bd66:	c5 eb 2a d0          	vcvtsi2sd %eax,%xmm2,%xmm2
  40bd6a:	c5 fb 59 c2          	vmulsd %xmm2,%xmm0,%xmm0
  40bd6e:	c5 fb 59 05 8a 7b 00 	vmulsd 0x7b8a(%rip),%xmm0,%xmm0        # 413900 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1a0>
  40bd75:	00 
  40bd76:	c5 fb 58 c0          	vaddsd %xmm0,%xmm0,%xmm0
  40bd7a:	c5 fb 59 05 86 7b 00 	vmulsd 0x7b86(%rip),%xmm0,%xmm0        # 413908 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1a8>
  40bd81:	00 
  40bd82:	c5 f9 2e c1          	vucomisd %xmm1,%xmm0
  40bd86:	41 0f 9b c0          	setnp  %r8b
  40bd8a:	45 0f 45 c1          	cmovne %r9d,%r8d
  40bd8e:	41 21 d8             	and    %ebx,%r8d
  40bd91:	44 88 02             	mov    %r8b,(%rdx)
  40bd94:	4d 8b 84 24 10 01 00 	mov    0x110(%r12),%r8
  40bd9b:	00 
  40bd9c:	48 ba 00 00 00 00 04 	movabs $0x400000000,%rdx
  40bda3:	00 00 00 
  40bda6:	41 80 38 00          	cmpb   $0x0,(%r8)
  40bdaa:	75 42                	jne    40bdee <_ZZ4mainENKUlmE_clEm+0x57e>
  40bdac:	4d 8b 84 24 18 01 00 	mov    0x118(%r12),%r8
  40bdb3:	00 
  40bdb4:	48 ba 00 00 00 00 08 	movabs $0x800000000,%rdx
  40bdbb:	00 00 00 
  40bdbe:	41 80 38 00          	cmpb   $0x0,(%r8)
  40bdc2:	75 2a                	jne    40bdee <_ZZ4mainENKUlmE_clEm+0x57e>
  40bdc4:	80 3e 00             	cmpb   $0x0,(%rsi)
  40bdc7:	48 ba 00 80 a8 12 01 	movabs $0x112a88000,%rdx
  40bdce:	00 00 00 
  40bdd1:	75 1b                	jne    40bdee <_ZZ4mainENKUlmE_clEm+0x57e>
  40bdd3:	80 3f 00             	cmpb   $0x0,(%rdi)
  40bdd6:	0f 84 29 02 00 00    	je     40c005 <_ZZ4mainENKUlmE_clEm+0x795>
  40bddc:	49 8b 94 24 00 01 00 	mov    0x100(%r12),%rdx
  40bde3:	00 
  40bde4:	48 63 12             	movslq (%rdx),%rdx
  40bde7:	48 69 d2 00 b0 71 0b 	imul   $0xb71b000,%rdx,%rdx
  40bdee:	48 0f af c2          	imul   %rdx,%rax
  40bdf2:	e9 a2 fb ff ff       	jmpq   40b999 <_ZZ4mainENKUlmE_clEm+0x129>
  40bdf7:	48 8d 57 48          	lea    0x48(%rdi),%rdx
  40bdfb:	48 89 54 24 28       	mov    %rdx,0x28(%rsp)
  40be00:	48 8d 57 50          	lea    0x50(%rdi),%rdx
  40be04:	48 89 7c 24 20       	mov    %rdi,0x20(%rsp)
  40be09:	48 89 54 24 30       	mov    %rdx,0x30(%rsp)
  40be0e:	49 81 c4 98 00 00 00 	add    $0x98,%r12
  40be15:	31 c9                	xor    %ecx,%ecx
  40be17:	31 d2                	xor    %edx,%edx
  40be19:	48 8d 74 24 20       	lea    0x20(%rsp),%rsi
  40be1e:	bf f0 77 40 00       	mov    $0x4077f0,%edi
  40be23:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  40be28:	4c 89 64 24 38       	mov    %r12,0x38(%rsp)
  40be2d:	e8 fe 75 ff ff       	callq  403430 <GOMP_parallel@plt>
  40be32:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
  40be37:	e9 5d fb ff ff       	jmpq   40b999 <_ZZ4mainENKUlmE_clEm+0x129>
  40be3c:	89 7c 24 38          	mov    %edi,0x38(%rsp)
  40be40:	48 89 74 24 30       	mov    %rsi,0x30(%rsp)
  40be45:	48 89 4c 24 28       	mov    %rcx,0x28(%rsp)
  40be4a:	48 89 54 24 20       	mov    %rdx,0x20(%rsp)
  40be4f:	31 c9                	xor    %ecx,%ecx
  40be51:	31 d2                	xor    %edx,%edx
  40be53:	48 8d 74 24 20       	lea    0x20(%rsp),%rsi
  40be58:	bf 70 b3 40 00       	mov    $0x40b370,%edi
  40be5d:	e8 ce 75 ff ff       	callq  403430 <GOMP_parallel@plt>
  40be62:	e9 18 fb ff ff       	jmpq   40b97f <_ZZ4mainENKUlmE_clEm+0x10f>
  40be67:	49 8b 84 24 38 01 00 	mov    0x138(%r12),%rax
  40be6e:	00 
  40be6f:	80 38 00             	cmpb   $0x0,(%rax)
  40be72:	0f 84 78 fe ff ff    	je     40bcf0 <_ZZ4mainENKUlmE_clEm+0x480>
  40be78:	e9 38 fe ff ff       	jmpq   40bcb5 <_ZZ4mainENKUlmE_clEm+0x445>
  40be7d:	89 7c 24 38          	mov    %edi,0x38(%rsp)
  40be81:	48 89 74 24 30       	mov    %rsi,0x30(%rsp)
  40be86:	48 89 4c 24 28       	mov    %rcx,0x28(%rsp)
  40be8b:	48 89 54 24 20       	mov    %rdx,0x20(%rsp)
  40be90:	31 c9                	xor    %ecx,%ecx
  40be92:	31 d2                	xor    %edx,%edx
  40be94:	48 8d 74 24 20       	lea    0x20(%rsp),%rsi
  40be99:	bf 80 af 40 00       	mov    $0x40af80,%edi
  40be9e:	e8 8d 75 ff ff       	callq  403430 <GOMP_parallel@plt>
  40bea3:	e9 d7 fa ff ff       	jmpq   40b97f <_ZZ4mainENKUlmE_clEm+0x10f>
  40bea8:	48 8d 57 48          	lea    0x48(%rdi),%rdx
  40beac:	48 89 54 24 28       	mov    %rdx,0x28(%rsp)
  40beb1:	48 8d 57 50          	lea    0x50(%rdi),%rdx
  40beb5:	48 89 7c 24 20       	mov    %rdi,0x20(%rsp)
  40beba:	48 89 54 24 30       	mov    %rdx,0x30(%rsp)
  40bebf:	49 81 c4 98 00 00 00 	add    $0x98,%r12
  40bec6:	31 c9                	xor    %ecx,%ecx
  40bec8:	31 d2                	xor    %edx,%edx
  40beca:	48 8d 74 24 20       	lea    0x20(%rsp),%rsi
  40becf:	bf d0 ae 40 00       	mov    $0x40aed0,%edi
  40bed4:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  40bed9:	4c 89 64 24 38       	mov    %r12,0x38(%rsp)
  40bede:	e8 4d 75 ff ff       	callq  403430 <GOMP_parallel@plt>
  40bee3:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
  40bee8:	e9 ac fa ff ff       	jmpq   40b999 <_ZZ4mainENKUlmE_clEm+0x129>
  40beed:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  40bef2:	48 8d 87 b8 00 00 00 	lea    0xb8(%rdi),%rax
  40bef9:	48 8d 97 b0 00 00 00 	lea    0xb0(%rdi),%rdx
  40bf00:	48 8d 8f c0 00 00 00 	lea    0xc0(%rdi),%rcx
  40bf07:	c4 e1 f9 6e ff       	vmovq  %rdi,%xmm7
  40bf0c:	c5 f9 57 c0          	vxorpd %xmm0,%xmm0,%xmm0
  40bf10:	c4 e1 f9 6e c8       	vmovq  %rax,%xmm1
  40bf15:	c4 e3 f1 22 c9 01    	vpinsrq $0x1,%rcx,%xmm1,%xmm1
  40bf1b:	c5 f9 29 44 24 70    	vmovapd %xmm0,0x70(%rsp)
  40bf21:	c4 e3 c1 22 c2 01    	vpinsrq $0x1,%rdx,%xmm7,%xmm0
  40bf27:	c4 e3 7d 38 c1 01    	vinserti128 $0x1,%xmm1,%ymm0,%ymm0
  40bf2d:	48 8d 87 c8 00 00 00 	lea    0xc8(%rdi),%rax
  40bf34:	c5 fe 7f 44 24 28    	vmovdqu %ymm0,0x28(%rsp)
  40bf3a:	c4 e1 f9 6e c0       	vmovq  %rax,%xmm0
  40bf3f:	48 8d 87 d8 00 00 00 	lea    0xd8(%rdi),%rax
  40bf46:	48 8d 97 d0 00 00 00 	lea    0xd0(%rdi),%rdx
  40bf4d:	48 8d 8f e0 00 00 00 	lea    0xe0(%rdi),%rcx
  40bf54:	c4 e1 f9 6e c8       	vmovq  %rax,%xmm1
  40bf59:	c4 e3 f1 22 c9 01    	vpinsrq $0x1,%rcx,%xmm1,%xmm1
  40bf5f:	c4 e3 f9 22 c2 01    	vpinsrq $0x1,%rdx,%xmm0,%xmm0
  40bf65:	48 89 74 24 20       	mov    %rsi,0x20(%rsp)
  40bf6a:	c4 e3 7d 38 c1 01    	vinserti128 $0x1,%xmm1,%ymm0,%ymm0
  40bf70:	31 c9                	xor    %ecx,%ecx
  40bf72:	31 d2                	xor    %edx,%edx
  40bf74:	48 8d 74 24 20       	lea    0x20(%rsp),%rsi
  40bf79:	bf c0 c2 40 00       	mov    $0x40c2c0,%edi
  40bf7e:	48 c7 44 24 68 00 00 	movq   $0x0,0x68(%rsp)
  40bf85:	00 00 
  40bf87:	c5 fe 7f 44 24 48    	vmovdqu %ymm0,0x48(%rsp)
  40bf8d:	c5 f8 77             	vzeroupper 
  40bf90:	e8 9b 74 ff ff       	callq  403430 <GOMP_parallel@plt>
  40bf95:	c5 fb 10 44 24 70    	vmovsd 0x70(%rsp),%xmm0
  40bf9b:	c5 fa 7e 15 5d 7a 00 	vmovq  0x7a5d(%rip),%xmm2        # 413a00 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x2a0>
  40bfa2:	00 
  40bfa3:	c5 fb 10 25 45 79 00 	vmovsd 0x7945(%rip),%xmm4        # 4138f0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x190>
  40bfaa:	00 
  40bfab:	c5 f9 54 ca          	vandpd %xmm2,%xmm0,%xmm1
  40bfaf:	c5 f9 2e e1          	vucomisd %xmm1,%xmm4
  40bfb3:	49 8b 94 24 e8 00 00 	mov    0xe8(%r12),%rdx
  40bfba:	00 
  40bfbb:	c5 fb 10 5c 24 78    	vmovsd 0x78(%rsp),%xmm3
  40bfc1:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
  40bfc6:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
  40bfcb:	c5 fb 11 02          	vmovsd %xmm0,(%rdx)
  40bfcf:	72 1c                	jb     40bfed <_ZZ4mainENKUlmE_clEm+0x77d>
  40bfd1:	c5 e1 54 ca          	vandpd %xmm2,%xmm3,%xmm1
  40bfd5:	c5 f3 59 0d 1b 79 00 	vmulsd 0x791b(%rip),%xmm1,%xmm1        # 4138f8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x198>
  40bfdc:	00 
  40bfdd:	c5 fb 5c c3          	vsubsd %xmm3,%xmm0,%xmm0
  40bfe1:	c5 f9 54 c2          	vandpd %xmm2,%xmm0,%xmm0
  40bfe5:	c5 f9 2f c8          	vcomisd %xmm0,%xmm1
  40bfe9:	41 0f 93 c5          	setae  %r13b
  40bfed:	49 8b 94 24 f0 00 00 	mov    0xf0(%r12),%rdx
  40bff4:	00 
  40bff5:	44 20 2a             	and    %r13b,(%rdx)
  40bff8:	49 8b 54 24 78       	mov    0x78(%r12),%rdx
  40bffd:	48 89 0a             	mov    %rcx,(%rdx)
  40c000:	e9 94 f9 ff ff       	jmpq   40b999 <_ZZ4mainENKUlmE_clEm+0x129>
  40c005:	80 39 01             	cmpb   $0x1,(%rcx)
  40c008:	48 19 d2             	sbb    %rdx,%rdx
  40c00b:	48 81 e2 00 f0 aa dd 	and    $0xffffffffddaaf000,%rdx
  40c012:	48 81 c2 00 20 aa 44 	add    $0x44aa2000,%rdx
  40c019:	e9 d0 fd ff ff       	jmpq   40bdee <_ZZ4mainENKUlmE_clEm+0x57e>
  40c01e:	66 90                	xchg   %ax,%ax

000000000040c020 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6assignEPKc.isra.0>:
  40c020:	41 54                	push   %r12
  40c022:	49 89 f4             	mov    %rsi,%r12
  40c025:	55                   	push   %rbp
  40c026:	48 89 fd             	mov    %rdi,%rbp
  40c029:	48 89 f7             	mov    %rsi,%rdi
  40c02c:	48 83 ec 08          	sub    $0x8,%rsp
  40c030:	e8 2b 71 ff ff       	callq  403160 <strlen@plt>
  40c035:	48 8b 55 08          	mov    0x8(%rbp),%rdx
  40c039:	48 83 c4 08          	add    $0x8,%rsp
  40c03d:	48 89 ef             	mov    %rbp,%rdi
  40c040:	5d                   	pop    %rbp
  40c041:	4c 89 e1             	mov    %r12,%rcx
  40c044:	49 89 c0             	mov    %rax,%r8
  40c047:	31 f6                	xor    %esi,%esi
  40c049:	41 5c                	pop    %r12
  40c04b:	e9 10 74 ff ff       	jmpq   403460 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@plt>

000000000040c050 <main._omp_fn.1>:
  40c050:	41 57                	push   %r15
  40c052:	41 56                	push   %r14
  40c054:	41 55                	push   %r13
  40c056:	41 54                	push   %r12
  40c058:	55                   	push   %rbp
  40c059:	53                   	push   %rbx
  40c05a:	48 83 ec 08          	sub    $0x8,%rsp
  40c05e:	48 8b 47 08          	mov    0x8(%rdi),%rax
  40c062:	48 8b 18             	mov    (%rax),%rbx
  40c065:	48 85 db             	test   %rbx,%rbx
  40c068:	0f 84 6b 01 00 00    	je     40c1d9 <main._omp_fn.1+0x189>
  40c06e:	48 89 fd             	mov    %rdi,%rbp
  40c071:	e8 da 74 ff ff       	callq  403550 <omp_get_num_threads@plt>
  40c076:	41 89 c4             	mov    %eax,%r12d
  40c079:	e8 02 74 ff ff       	callq  403480 <omp_get_thread_num@plt>
  40c07e:	48 63 c8             	movslq %eax,%rcx
  40c081:	49 63 f4             	movslq %r12d,%rsi
  40c084:	48 89 d8             	mov    %rbx,%rax
  40c087:	31 d2                	xor    %edx,%edx
  40c089:	48 f7 f6             	div    %rsi
  40c08c:	48 39 d1             	cmp    %rdx,%rcx
  40c08f:	0f 82 13 02 00 00    	jb     40c2a8 <main._omp_fn.1+0x258>
  40c095:	48 0f af c8          	imul   %rax,%rcx
  40c099:	48 01 d1             	add    %rdx,%rcx
  40c09c:	48 8d 3c 08          	lea    (%rax,%rcx,1),%rdi
  40c0a0:	48 39 f9             	cmp    %rdi,%rcx
  40c0a3:	0f 83 30 01 00 00    	jae    40c1d9 <main._omp_fn.1+0x189>
  40c0a9:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40c0ad:	c5 fb 10 2d 1b 78 00 	vmovsd 0x781b(%rip),%xmm5        # 4138d0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x170>
  40c0b4:	00 
  40c0b5:	48 8b 18             	mov    (%rax),%rbx
  40c0b8:	48 8b 45 00          	mov    0x0(%rbp),%rax
  40c0bc:	c5 fb 10 25 5c 78 00 	vmovsd 0x785c(%rip),%xmm4        # 413920 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1c0>
  40c0c3:	00 
  40c0c4:	8b 30                	mov    (%rax),%esi
  40c0c6:	48 8b 45 18          	mov    0x18(%rbp),%rax
  40c0ca:	c5 f0 57 c9          	vxorps %xmm1,%xmm1,%xmm1
  40c0ce:	4c 8b 18             	mov    (%rax),%r11
  40c0d1:	48 8b 45 20          	mov    0x20(%rbp),%rax
  40c0d5:	4c 8d 0c 8d 00 00 00 	lea    0x0(,%rcx,4),%r9
  40c0dc:	00 
  40c0dd:	4c 8b 10             	mov    (%rax),%r10
  40c0e0:	49 be f1 f0 f0 f0 f0 	movabs $0xf0f0f0f0f0f0f0f1,%r14
  40c0e7:	f0 f0 f0 
  40c0ea:	4d 8d 04 ca          	lea    (%r10,%rcx,8),%r8
  40c0ee:	49 bd 16 7c 4a 7f b9 	movabs $0x9e3779b97f4a7c16,%r13
  40c0f5:	79 37 9e 
  40c0f8:	49 bc b9 e5 e4 1c 6d 	movabs $0xbf58476d1ce4e5b9,%r12
  40c0ff:	47 58 bf 
  40c102:	48 bd eb 11 31 13 bb 	movabs $0x94d049bb133111eb,%rbp
  40c109:	49 d0 94 
  40c10c:	49 bf 17 7c 4a 7f b9 	movabs $0x9e3779b97f4a7c17,%r15
  40c113:	79 37 9e 
  40c116:	e9 83 00 00 00       	jmpq   40c19e <main._omp_fn.1+0x14e>
  40c11b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40c120:	83 fe 01             	cmp    $0x1,%esi
  40c123:	0f 84 c7 00 00 00    	je     40c1f0 <main._omp_fn.1+0x1a0>
  40c129:	48 89 c8             	mov    %rcx,%rax
  40c12c:	49 f7 e6             	mul    %r14
  40c12f:	48 89 d0             	mov    %rdx,%rax
  40c132:	48 c1 e8 04          	shr    $0x4,%rax
  40c136:	48 83 e2 f0          	and    $0xfffffffffffffff0,%rdx
  40c13a:	48 01 c2             	add    %rax,%rdx
  40c13d:	48 89 c8             	mov    %rcx,%rax
  40c140:	48 29 d0             	sub    %rdx,%rax
  40c143:	c4 e1 f3 2a c0       	vcvtsi2sd %rax,%xmm1,%xmm0
  40c148:	c4 e2 d9 a9 05 5f 78 	vfmadd213sd 0x785f(%rip),%xmm4,%xmm0        # 4139b0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x250>
  40c14f:	00 00 
  40c151:	c4 c1 7b 11 04 cb    	vmovsd %xmm0,(%r11,%rcx,8)
  40c157:	4d 85 d2             	test   %r10,%r10
  40c15a:	74 32                	je     40c18e <main._omp_fn.1+0x13e>
  40c15c:	48 b8 c5 4e ec c4 4e 	movabs $0x4ec4ec4ec4ec4ec5,%rax
  40c163:	ec c4 4e 
  40c166:	48 f7 e1             	mul    %rcx
  40c169:	48 c1 ea 02          	shr    $0x2,%rdx
  40c16d:	48 8d 04 52          	lea    (%rdx,%rdx,2),%rax
  40c171:	48 8d 14 82          	lea    (%rdx,%rax,4),%rdx
  40c175:	48 89 c8             	mov    %rcx,%rax
  40c178:	48 29 d0             	sub    %rdx,%rax
  40c17b:	c4 e1 f3 2a c0       	vcvtsi2sd %rax,%xmm1,%xmm0
  40c180:	c4 e2 d9 ad 05 47 77 	vfnmadd213sd 0x7747(%rip),%xmm4,%xmm0        # 4138d0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x170>
  40c187:	00 00 
  40c189:	c4 c1 7b 11 00       	vmovsd %xmm0,(%r8)
  40c18e:	48 ff c1             	inc    %rcx
  40c191:	49 83 c0 08          	add    $0x8,%r8
  40c195:	49 83 c1 04          	add    $0x4,%r9
  40c199:	48 39 cf             	cmp    %rcx,%rdi
  40c19c:	74 3b                	je     40c1d9 <main._omp_fn.1+0x189>
  40c19e:	48 c7 04 cb 00 00 00 	movq   $0x0,(%rbx,%rcx,8)
  40c1a5:	00 
  40c1a6:	83 fe 02             	cmp    $0x2,%esi
  40c1a9:	0f 84 d9 00 00 00    	je     40c288 <main._omp_fn.1+0x238>
  40c1af:	83 fe 03             	cmp    $0x3,%esi
  40c1b2:	0f 85 68 ff ff ff    	jne    40c120 <main._omp_fn.1+0xd0>
  40c1b8:	49 c7 04 cb 00 00 00 	movq   $0x0,(%r11,%rcx,8)
  40c1bf:	00 
  40c1c0:	c5 f9 57 c0          	vxorpd %xmm0,%xmm0,%xmm0
  40c1c4:	4d 85 d2             	test   %r10,%r10
  40c1c7:	75 c0                	jne    40c189 <main._omp_fn.1+0x139>
  40c1c9:	48 ff c1             	inc    %rcx
  40c1cc:	49 83 c0 08          	add    $0x8,%r8
  40c1d0:	49 83 c1 04          	add    $0x4,%r9
  40c1d4:	48 39 cf             	cmp    %rcx,%rdi
  40c1d7:	75 c5                	jne    40c19e <main._omp_fn.1+0x14e>
  40c1d9:	48 83 c4 08          	add    $0x8,%rsp
  40c1dd:	5b                   	pop    %rbx
  40c1de:	5d                   	pop    %rbp
  40c1df:	41 5c                	pop    %r12
  40c1e1:	41 5d                	pop    %r13
  40c1e3:	41 5e                	pop    %r14
  40c1e5:	41 5f                	pop    %r15
  40c1e7:	c3                   	retq   
  40c1e8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40c1ef:	00 
  40c1f0:	4b 8d 04 29          	lea    (%r9,%r13,1),%rax
  40c1f4:	48 89 c2             	mov    %rax,%rdx
  40c1f7:	48 c1 ea 1e          	shr    $0x1e,%rdx
  40c1fb:	48 31 c2             	xor    %rax,%rdx
  40c1fe:	49 0f af d4          	imul   %r12,%rdx
  40c202:	c5 fb 10 1d 0e 77 00 	vmovsd 0x770e(%rip),%xmm3        # 413918 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1b8>
  40c209:	00 
  40c20a:	c5 fb 10 15 9e 77 00 	vmovsd 0x779e(%rip),%xmm2        # 4139b0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x250>
  40c211:	00 
  40c212:	48 89 d0             	mov    %rdx,%rax
  40c215:	48 c1 e8 1b          	shr    $0x1b,%rax
  40c219:	48 31 d0             	xor    %rdx,%rax
  40c21c:	48 0f af c5          	imul   %rbp,%rax
  40c220:	48 89 c2             	mov    %rax,%rdx
  40c223:	48 c1 ea 1f          	shr    $0x1f,%rdx
  40c227:	48 31 d0             	xor    %rdx,%rax
  40c22a:	48 c1 e8 0b          	shr    $0xb,%rax
  40c22e:	c4 e1 f3 2a c0       	vcvtsi2sd %rax,%xmm1,%xmm0
  40c233:	c4 e2 e9 99 c3       	vfmadd132sd %xmm3,%xmm2,%xmm0
  40c238:	c4 c1 7b 11 04 cb    	vmovsd %xmm0,(%r11,%rcx,8)
  40c23e:	4d 85 d2             	test   %r10,%r10
  40c241:	0f 84 47 ff ff ff    	je     40c18e <main._omp_fn.1+0x13e>
  40c247:	4b 8d 04 39          	lea    (%r9,%r15,1),%rax
  40c24b:	48 89 c2             	mov    %rax,%rdx
  40c24e:	48 c1 ea 1e          	shr    $0x1e,%rdx
  40c252:	48 31 c2             	xor    %rax,%rdx
  40c255:	49 0f af d4          	imul   %r12,%rdx
  40c259:	48 89 d0             	mov    %rdx,%rax
  40c25c:	48 c1 e8 1b          	shr    $0x1b,%rax
  40c260:	48 31 d0             	xor    %rdx,%rax
  40c263:	48 0f af c5          	imul   %rbp,%rax
  40c267:	48 89 c2             	mov    %rax,%rdx
  40c26a:	48 c1 ea 1f          	shr    $0x1f,%rdx
  40c26e:	48 31 d0             	xor    %rdx,%rax
  40c271:	48 c1 e8 0b          	shr    $0xb,%rax
  40c275:	c4 e1 f3 2a c0       	vcvtsi2sd %rax,%xmm1,%xmm0
  40c27a:	c4 e2 e9 99 c3       	vfmadd132sd %xmm3,%xmm2,%xmm0
  40c27f:	e9 05 ff ff ff       	jmpq   40c189 <main._omp_fn.1+0x139>
  40c284:	0f 1f 40 00          	nopl   0x0(%rax)
  40c288:	c5 fb 10 05 80 76 00 	vmovsd 0x7680(%rip),%xmm0        # 413910 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1b0>
  40c28f:	00 
  40c290:	c4 c1 7b 11 2c cb    	vmovsd %xmm5,(%r11,%rcx,8)
  40c296:	4d 85 d2             	test   %r10,%r10
  40c299:	0f 85 ea fe ff ff    	jne    40c189 <main._omp_fn.1+0x139>
  40c29f:	e9 ea fe ff ff       	jmpq   40c18e <main._omp_fn.1+0x13e>
  40c2a4:	0f 1f 40 00          	nopl   0x0(%rax)
  40c2a8:	48 ff c0             	inc    %rax
  40c2ab:	31 d2                	xor    %edx,%edx
  40c2ad:	e9 e3 fd ff ff       	jmpq   40c095 <main._omp_fn.1+0x45>
  40c2b2:	66 66 2e 0f 1f 84 00 	data16 nopw %cs:0x0(%rax,%rax,1)
  40c2b9:	00 00 00 00 
  40c2bd:	0f 1f 00             	nopl   (%rax)

000000000040c2c0 <_ZZ4mainENKUlmE_clEm._omp_fn.5>:
  40c2c0:	55                   	push   %rbp
  40c2c1:	48 89 e5             	mov    %rsp,%rbp
  40c2c4:	41 57                	push   %r15
  40c2c6:	41 56                	push   %r14
  40c2c8:	41 55                	push   %r13
  40c2ca:	41 54                	push   %r12
  40c2cc:	53                   	push   %rbx
  40c2cd:	48 83 e4 c0          	and    $0xffffffffffffffc0,%rsp
  40c2d1:	48 83 c4 80          	add    $0xffffffffffffff80,%rsp
  40c2d5:	48 8b 07             	mov    (%rdi),%rax
  40c2d8:	4c 8b 7f 08          	mov    0x8(%rdi),%r15
  40c2dc:	48 89 7c 24 28       	mov    %rdi,0x28(%rsp)
  40c2e1:	48 89 44 24 60       	mov    %rax,0x60(%rsp)
  40c2e6:	e8 95 71 ff ff       	callq  403480 <omp_get_thread_num@plt>
  40c2eb:	48 63 d8             	movslq %eax,%rbx
  40c2ee:	49 8b 87 b0 00 00 00 	mov    0xb0(%r15),%rax
  40c2f5:	48 89 5c 24 30       	mov    %rbx,0x30(%rsp)
  40c2fa:	48 8b 00             	mov    (%rax),%rax
  40c2fd:	4c 8b 2c d8          	mov    (%rax,%rbx,8),%r13
  40c301:	49 8b 87 b8 00 00 00 	mov    0xb8(%r15),%rax
  40c308:	48 8b 30             	mov    (%rax),%rsi
  40c30b:	49 8b 87 c0 00 00 00 	mov    0xc0(%r15),%rax
  40c312:	48 89 f1             	mov    %rsi,%rcx
  40c315:	48 8b 38             	mov    (%rax),%rdi
  40c318:	48 c1 e9 03          	shr    $0x3,%rcx
  40c31c:	48 85 ff             	test   %rdi,%rdi
  40c31f:	0f 84 b0 02 00 00    	je     40c5d5 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x315>
  40c325:	49 8b 87 c8 00 00 00 	mov    0xc8(%r15),%rax
  40c32c:	4c 89 6c 24 50       	mov    %r13,0x50(%rsp)
  40c331:	48 8b 00             	mov    (%rax),%rax
  40c334:	c4 41 39 57 c0       	vxorpd %xmm8,%xmm8,%xmm8
  40c339:	4c 8b 24 d8          	mov    (%rax,%rbx,8),%r12
  40c33d:	48 8d 04 5b          	lea    (%rbx,%rbx,2),%rax
  40c341:	48 c1 e0 03          	shl    $0x3,%rax
  40c345:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
  40c34a:	48 8d 44 24 70       	lea    0x70(%rsp),%rax
  40c34f:	48 89 44 24 58       	mov    %rax,0x58(%rsp)
  40c354:	31 db                	xor    %ebx,%ebx
  40c356:	4d 89 e5             	mov    %r12,%r13
  40c359:	49 89 dc             	mov    %rbx,%r12
  40c35c:	48 89 cb             	mov    %rcx,%rbx
  40c35f:	90                   	nop
  40c360:	48 89 de             	mov    %rbx,%rsi
  40c363:	48 c1 ef 03          	shr    $0x3,%rdi
  40c367:	4c 29 ee             	sub    %r13,%rsi
  40c36a:	48 39 fe             	cmp    %rdi,%rsi
  40c36d:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
  40c372:	48 0f 47 f7          	cmova  %rdi,%rsi
  40c376:	4a 8d 14 e8          	lea    (%rax,%r13,8),%rdx
  40c37a:	48 85 f6             	test   %rsi,%rsi
  40c37d:	0f 84 4d 04 00 00    	je     40c7d0 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x510>
  40c383:	48 8d 04 f5 f8 ff ff 	lea    -0x8(,%rsi,8),%rax
  40c38a:	ff 
  40c38b:	c5 c1 57 ff          	vxorpd %xmm7,%xmm7,%xmm7
  40c38f:	48 25 00 fe ff ff    	and    $0xfffffffffffffe00,%rax
  40c395:	48 8d 8c 02 00 02 00 	lea    0x200(%rdx,%rax,1),%rcx
  40c39c:	00 
  40c39d:	62 f1 fd 48 28 c7    	vmovapd %zmm7,%zmm0
  40c3a3:	62 f1 fd 48 28 f7    	vmovapd %zmm7,%zmm6
  40c3a9:	62 f1 fd 48 28 df    	vmovapd %zmm7,%zmm3
  40c3af:	62 f1 fd 48 28 ef    	vmovapd %zmm7,%zmm5
  40c3b5:	62 f1 fd 48 28 cf    	vmovapd %zmm7,%zmm1
  40c3bb:	62 f1 fd 48 28 e7    	vmovapd %zmm7,%zmm4
  40c3c1:	62 f1 fd 48 28 d7    	vmovapd %zmm7,%zmm2
  40c3c7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40c3ce:	00 00 
  40c3d0:	62 f1 ed 48 58 12    	vaddpd (%rdx),%zmm2,%zmm2
  40c3d6:	62 f1 dd 48 58 62 01 	vaddpd 0x40(%rdx),%zmm4,%zmm4
  40c3dd:	62 f1 f5 48 58 4a 02 	vaddpd 0x80(%rdx),%zmm1,%zmm1
  40c3e4:	62 f1 d5 48 58 6a 03 	vaddpd 0xc0(%rdx),%zmm5,%zmm5
  40c3eb:	62 f1 e5 48 58 5a 04 	vaddpd 0x100(%rdx),%zmm3,%zmm3
  40c3f2:	62 f1 cd 48 58 72 05 	vaddpd 0x140(%rdx),%zmm6,%zmm6
  40c3f9:	62 f1 fd 48 58 42 06 	vaddpd 0x180(%rdx),%zmm0,%zmm0
  40c400:	62 f1 c5 48 58 7a 07 	vaddpd 0x1c0(%rdx),%zmm7,%zmm7
  40c407:	48 81 c2 00 02 00 00 	add    $0x200,%rdx
  40c40e:	48 39 d1             	cmp    %rdx,%rcx
  40c411:	75 bd                	jne    40c3d0 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x110>
  40c413:	62 f1 fd 48 58 c7    	vaddpd %zmm7,%zmm0,%zmm0
  40c419:	62 f1 e5 48 58 de    	vaddpd %zmm6,%zmm3,%zmm3
  40c41f:	62 f1 f5 48 58 cd    	vaddpd %zmm5,%zmm1,%zmm1
  40c425:	62 f1 ed 48 58 d4    	vaddpd %zmm4,%zmm2,%zmm2
  40c42b:	62 f1 fd 48 58 c3    	vaddpd %zmm3,%zmm0,%zmm0
  40c431:	62 f1 f5 48 58 ca    	vaddpd %zmm2,%zmm1,%zmm1
  40c437:	62 f1 fd 48 58 c1    	vaddpd %zmm1,%zmm0,%zmm0
  40c43d:	49 8b 97 d0 00 00 00 	mov    0xd0(%r15),%rdx
  40c444:	49 8d 4c 35 00       	lea    0x0(%r13,%rsi,1),%rcx
  40c449:	8b 02                	mov    (%rdx),%eax
  40c44b:	85 c0                	test   %eax,%eax
  40c44d:	0f 85 5d 01 00 00    	jne    40c5b0 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x2f0>
  40c453:	c5 c1 57 ff          	vxorpd %xmm7,%xmm7,%xmm7
  40c457:	48 b8 f1 f0 f0 f0 f0 	movabs $0xf0f0f0f0f0f0f0f1,%rax
  40c45e:	f0 f0 f0 
  40c461:	48 f7 e1             	mul    %rcx
  40c464:	c4 e1 c3 2a ce       	vcvtsi2sd %rsi,%xmm7,%xmm1
  40c469:	c5 fb 10 2d b7 74 00 	vmovsd 0x74b7(%rip),%xmm5        # 413928 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1c8>
  40c470:	00 
  40c471:	48 89 d0             	mov    %rdx,%rax
  40c474:	48 89 d7             	mov    %rdx,%rdi
  40c477:	48 c1 ea 04          	shr    $0x4,%rdx
  40c47b:	c5 f3 10 e1          	vmovsd %xmm1,%xmm1,%xmm4
  40c47f:	c4 e1 c3 2a ca       	vcvtsi2sd %rdx,%xmm7,%xmm1
  40c484:	48 c1 e8 04          	shr    $0x4,%rax
  40c488:	48 83 e7 f0          	and    $0xfffffffffffffff0,%rdi
  40c48c:	48 01 c7             	add    %rax,%rdi
  40c48f:	48 89 c8             	mov    %rcx,%rax
  40c492:	48 29 f8             	sub    %rdi,%rax
  40c495:	c5 f3 59 d5          	vmulsd %xmm5,%xmm1,%xmm2
  40c499:	c5 e1 57 db          	vxorpd %xmm3,%xmm3,%xmm3
  40c49d:	c4 e1 c3 2a c8       	vcvtsi2sd %rax,%xmm7,%xmm1
  40c4a2:	48 85 c0             	test   %rax,%rax
  40c4a5:	74 08                	je     40c4af <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x1ef>
  40c4a7:	48 ff c8             	dec    %rax
  40c4aa:	c4 e1 c3 2a d8       	vcvtsi2sd %rax,%xmm7,%xmm3
  40c4af:	c5 f3 59 cb          	vmulsd %xmm3,%xmm1,%xmm1
  40c4b3:	48 b8 f1 f0 f0 f0 f0 	movabs $0xf0f0f0f0f0f0f0f1,%rax
  40c4ba:	f0 f0 f0 
  40c4bd:	49 f7 e5             	mul    %r13
  40c4c0:	c5 fb 10 35 48 74 00 	vmovsd 0x7448(%rip),%xmm6        # 413910 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1b0>
  40c4c7:	00 
  40c4c8:	c5 c1 57 ff          	vxorpd %xmm7,%xmm7,%xmm7
  40c4cc:	48 89 d0             	mov    %rdx,%rax
  40c4cf:	48 89 d7             	mov    %rdx,%rdi
  40c4d2:	48 c1 ea 04          	shr    $0x4,%rdx
  40c4d6:	c4 e2 e9 99 ce       	vfmadd132sd %xmm6,%xmm2,%xmm1
  40c4db:	c4 e1 c3 2a d2       	vcvtsi2sd %rdx,%xmm7,%xmm2
  40c4e0:	48 c1 e8 04          	shr    $0x4,%rax
  40c4e4:	48 83 e7 f0          	and    $0xfffffffffffffff0,%rdi
  40c4e8:	48 01 c7             	add    %rax,%rdi
  40c4eb:	4c 89 e8             	mov    %r13,%rax
  40c4ee:	48 29 f8             	sub    %rdi,%rax
  40c4f1:	c5 eb 59 dd          	vmulsd %xmm5,%xmm2,%xmm3
  40c4f5:	c4 e1 c3 2a d0       	vcvtsi2sd %rax,%xmm7,%xmm2
  40c4fa:	c5 d1 57 ed          	vxorpd %xmm5,%xmm5,%xmm5
  40c4fe:	48 85 c0             	test   %rax,%rax
  40c501:	74 08                	je     40c50b <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x24b>
  40c503:	48 ff c8             	dec    %rax
  40c506:	c4 e1 c3 2a e8       	vcvtsi2sd %rax,%xmm7,%xmm5
  40c50b:	c5 eb 59 d5          	vmulsd %xmm5,%xmm2,%xmm2
  40c50f:	c4 e2 e1 99 d6       	vfmadd132sd %xmm6,%xmm3,%xmm2
  40c514:	c5 f3 5c ca          	vsubsd %xmm2,%xmm1,%xmm1
  40c518:	c4 e2 d9 99 0d ff 73 	vfmadd132sd 0x73ff(%rip),%xmm4,%xmm1        # 413920 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1c0>
  40c51f:	00 00 
  40c521:	48 89 c8             	mov    %rcx,%rax
  40c524:	31 d2                	xor    %edx,%edx
  40c526:	48 f7 f3             	div    %rbx
  40c529:	c5 fd 28 d0          	vmovapd %ymm0,%ymm2
  40c52d:	62 f3 fd 48 1b c0 01 	vextractf64x4 $0x1,%zmm0,%ymm0
  40c534:	c5 fd 58 c2          	vaddpd %ymm2,%ymm0,%ymm0
  40c538:	49 01 f4             	add    %rsi,%r12
  40c53b:	48 8b 74 24 58       	mov    0x58(%rsp),%rsi
  40c540:	c5 f9 28 d0          	vmovapd %xmm0,%xmm2
  40c544:	62 f3 fd 28 19 c0 01 	vextractf64x2 $0x1,%ymm0,%xmm0
  40c54b:	c5 f9 58 c2          	vaddpd %xmm2,%xmm0,%xmm0
  40c54f:	bf 01 00 00 00       	mov    $0x1,%edi
  40c554:	c5 f9 7c c0          	vhaddpd %xmm0,%xmm0,%xmm0
  40c558:	c5 f9 14 c1          	vunpcklpd %xmm1,%xmm0,%xmm0
  40c55c:	c5 39 58 c0          	vaddpd %xmm0,%xmm8,%xmm8
  40c560:	49 89 d6             	mov    %rdx,%r14
  40c563:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40c567:	49 89 d5             	mov    %rdx,%r13
  40c56a:	c5 79 29 44 24 40    	vmovapd %xmm8,0x40(%rsp)
  40c570:	c5 f9 7f 44 24 70    	vmovdqa %xmm0,0x70(%rsp)
  40c576:	c5 f8 77             	vzeroupper 
  40c579:	e8 42 6d ff ff       	callq  4032c0 <clock_gettime@plt>
  40c57e:	48 69 44 24 70 00 ca 	imul   $0x3b9aca00,0x70(%rsp),%rax
  40c585:	9a 3b 
  40c587:	c5 79 28 44 24 40    	vmovapd 0x40(%rsp),%xmm8
  40c58d:	48 03 44 24 78       	add    0x78(%rsp),%rax
  40c592:	48 39 44 24 60       	cmp    %rax,0x60(%rsp)
  40c597:	0f 86 09 02 00 00    	jbe    40c7a6 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x4e6>
  40c59d:	49 8b 87 c0 00 00 00 	mov    0xc0(%r15),%rax
  40c5a4:	48 8b 38             	mov    (%rax),%rdi
  40c5a7:	e9 b4 fd ff ff       	jmpq   40c360 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0xa0>
  40c5ac:	0f 1f 40 00          	nopl   0x0(%rax)
  40c5b0:	49 8b 87 d8 00 00 00 	mov    0xd8(%r15),%rax
  40c5b7:	31 d2                	xor    %edx,%edx
  40c5b9:	4c 8b 10             	mov    (%rax),%r10
  40c5bc:	4c 89 e8             	mov    %r13,%rax
  40c5bf:	48 f7 f7             	div    %rdi
  40c5c2:	48 8b 7c 24 38       	mov    0x38(%rsp),%rdi
  40c5c7:	49 8b 14 3a          	mov    (%r10,%rdi,1),%rdx
  40c5cb:	c5 fb 10 0c c2       	vmovsd (%rdx,%rax,8),%xmm1
  40c5d0:	e9 4c ff ff ff       	jmpq   40c521 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x261>
  40c5d5:	31 d2                	xor    %edx,%edx
  40c5d7:	b8 00 00 40 00       	mov    $0x400000,%eax
  40c5dc:	48 f7 f6             	div    %rsi
  40c5df:	4c 89 7c 24 50       	mov    %r15,0x50(%rsp)
  40c5e4:	ba 01 00 00 00       	mov    $0x1,%edx
  40c5e9:	48 8d 59 ff          	lea    -0x1(%rcx),%rbx
  40c5ed:	4d 89 ef             	mov    %r13,%r15
  40c5f0:	c4 41 39 57 c0       	vxorpd %xmm8,%xmm8,%xmm8
  40c5f5:	48 85 c0             	test   %rax,%rax
  40c5f8:	48 0f 45 d0          	cmovne %rax,%rdx
  40c5fc:	48 c1 eb 06          	shr    $0x6,%rbx
  40c600:	48 ff c3             	inc    %rbx
  40c603:	48 8d 44 24 70       	lea    0x70(%rsp),%rax
  40c608:	48 c1 e3 09          	shl    $0x9,%rbx
  40c60c:	48 89 44 24 58       	mov    %rax,0x58(%rsp)
  40c611:	4c 01 eb             	add    %r13,%rbx
  40c614:	49 89 dd             	mov    %rbx,%r13
  40c617:	49 89 d4             	mov    %rdx,%r12
  40c61a:	45 31 f6             	xor    %r14d,%r14d
  40c61d:	48 89 cb             	mov    %rcx,%rbx
  40c620:	c5 f9 57 c0          	vxorpd %xmm0,%xmm0,%xmm0
  40c624:	31 d2                	xor    %edx,%edx
  40c626:	62 f1 fd 48 28 f8    	vmovapd %zmm0,%zmm7
  40c62c:	62 f1 fd 48 28 d8    	vmovapd %zmm0,%zmm3
  40c632:	62 f1 fd 48 28 f0    	vmovapd %zmm0,%zmm6
  40c638:	62 f1 fd 48 28 c8    	vmovapd %zmm0,%zmm1
  40c63e:	62 f1 fd 48 28 e8    	vmovapd %zmm0,%zmm5
  40c644:	62 f1 fd 48 28 d0    	vmovapd %zmm0,%zmm2
  40c64a:	62 f1 fd 48 28 e0    	vmovapd %zmm0,%zmm4
  40c650:	4c 89 f8             	mov    %r15,%rax
  40c653:	48 85 db             	test   %rbx,%rbx
  40c656:	74 4a                	je     40c6a2 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x3e2>
  40c658:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40c65f:	00 
  40c660:	62 f1 dd 48 58 20    	vaddpd (%rax),%zmm4,%zmm4
  40c666:	62 f1 ed 48 58 50 01 	vaddpd 0x40(%rax),%zmm2,%zmm2
  40c66d:	62 f1 d5 48 58 68 02 	vaddpd 0x80(%rax),%zmm5,%zmm5
  40c674:	62 f1 f5 48 58 48 03 	vaddpd 0xc0(%rax),%zmm1,%zmm1
  40c67b:	62 f1 cd 48 58 70 04 	vaddpd 0x100(%rax),%zmm6,%zmm6
  40c682:	62 f1 e5 48 58 58 05 	vaddpd 0x140(%rax),%zmm3,%zmm3
  40c689:	62 f1 c5 48 58 78 06 	vaddpd 0x180(%rax),%zmm7,%zmm7
  40c690:	62 f1 fd 48 58 40 07 	vaddpd 0x1c0(%rax),%zmm0,%zmm0
  40c697:	48 05 00 02 00 00    	add    $0x200,%rax
  40c69d:	49 39 c5             	cmp    %rax,%r13
  40c6a0:	75 be                	jne    40c660 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x3a0>
  40c6a2:	48 ff c2             	inc    %rdx
  40c6a5:	4c 39 e2             	cmp    %r12,%rdx
  40c6a8:	75 a6                	jne    40c650 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x390>
  40c6aa:	62 f1 fd 48 58 c7    	vaddpd %zmm7,%zmm0,%zmm0
  40c6b0:	62 f1 e5 48 58 de    	vaddpd %zmm6,%zmm3,%zmm3
  40c6b6:	62 f1 f5 48 58 cd    	vaddpd %zmm5,%zmm1,%zmm1
  40c6bc:	62 f1 ed 48 58 d4    	vaddpd %zmm4,%zmm2,%zmm2
  40c6c2:	62 f1 fd 48 58 c3    	vaddpd %zmm3,%zmm0,%zmm0
  40c6c8:	48 8b 74 24 58       	mov    0x58(%rsp),%rsi
  40c6cd:	62 f1 f5 48 58 ca    	vaddpd %zmm2,%zmm1,%zmm1
  40c6d3:	49 01 d6             	add    %rdx,%r14
  40c6d6:	bf 01 00 00 00       	mov    $0x1,%edi
  40c6db:	62 f1 fd 48 58 c1    	vaddpd %zmm1,%zmm0,%zmm0
  40c6e1:	62 f3 fd 48 1b c1 01 	vextractf64x4 $0x1,%zmm0,%ymm1
  40c6e8:	c5 f5 58 c8          	vaddpd %ymm0,%ymm1,%ymm1
  40c6ec:	62 f3 fd 28 19 c8 01 	vextractf64x2 $0x1,%ymm1,%xmm0
  40c6f3:	c5 f9 58 c1          	vaddpd %xmm1,%xmm0,%xmm0
  40c6f7:	c5 f9 7c c0          	vhaddpd %xmm0,%xmm0,%xmm0
  40c6fb:	c5 3b 58 c0          	vaddsd %xmm0,%xmm8,%xmm8
  40c6ff:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40c703:	c5 f9 7f 44 24 70    	vmovdqa %xmm0,0x70(%rsp)
  40c709:	c5 7b 11 44 24 40    	vmovsd %xmm8,0x40(%rsp)
  40c70f:	c5 f8 77             	vzeroupper 
  40c712:	e8 a9 6b ff ff       	callq  4032c0 <clock_gettime@plt>
  40c717:	48 69 44 24 70 00 ca 	imul   $0x3b9aca00,0x70(%rsp),%rax
  40c71e:	9a 3b 
  40c720:	c5 7b 10 44 24 40    	vmovsd 0x40(%rsp),%xmm8
  40c726:	48 03 44 24 78       	add    0x78(%rsp),%rax
  40c72b:	48 39 44 24 60       	cmp    %rax,0x60(%rsp)
  40c730:	0f 87 ea fe ff ff    	ja     40c620 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x360>
  40c736:	4c 8b 7c 24 50       	mov    0x50(%rsp),%r15
  40c73b:	c5 d9 57 e4          	vxorpd %xmm4,%xmm4,%xmm4
  40c73f:	49 8b 87 b8 00 00 00 	mov    0xb8(%r15),%rax
  40c746:	62 d1 df 08 7b c6    	vcvtusi2sd %r14,%xmm4,%xmm0
  40c74c:	48 8b 18             	mov    (%rax),%rbx
  40c74f:	49 8b 87 e0 00 00 00 	mov    0xe0(%r15),%rax
  40c756:	48 8b 7c 24 30       	mov    0x30(%rsp),%rdi
  40c75b:	48 8b 00             	mov    (%rax),%rax
  40c75e:	49 0f af de          	imul   %r14,%rbx
  40c762:	c5 fb 59 04 f8       	vmulsd (%rax,%rdi,8),%xmm0,%xmm0
  40c767:	c5 39 14 c0          	vunpcklpd %xmm0,%xmm8,%xmm8
  40c76b:	c5 b9 58 f4          	vaddpd %xmm4,%xmm8,%xmm6
  40c76f:	c5 f9 29 74 24 60    	vmovapd %xmm6,0x60(%rsp)
  40c775:	e8 36 6a ff ff       	callq  4031b0 <GOMP_atomic_start@plt>
  40c77a:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
  40c77f:	c5 f9 28 64 24 60    	vmovapd 0x60(%rsp),%xmm4
  40c785:	48 01 58 48          	add    %rbx,0x48(%rax)
  40c789:	c5 d9 58 40 50       	vaddpd 0x50(%rax),%xmm4,%xmm0
  40c78e:	c5 f9 11 40 50       	vmovupd %xmm0,0x50(%rax)
  40c793:	48 8d 65 d8          	lea    -0x28(%rbp),%rsp
  40c797:	5b                   	pop    %rbx
  40c798:	41 5c                	pop    %r12
  40c79a:	41 5d                	pop    %r13
  40c79c:	41 5e                	pop    %r14
  40c79e:	41 5f                	pop    %r15
  40c7a0:	5d                   	pop    %rbp
  40c7a1:	e9 aa 6a ff ff       	jmpq   403250 <GOMP_atomic_end@plt>
  40c7a6:	49 8b 87 c8 00 00 00 	mov    0xc8(%r15),%rax
  40c7ad:	c5 f9 57 c0          	vxorpd %xmm0,%xmm0,%xmm0
  40c7b1:	c5 b9 58 e0          	vaddpd %xmm0,%xmm8,%xmm4
  40c7b5:	48 8b 00             	mov    (%rax),%rax
  40c7b8:	48 8b 7c 24 30       	mov    0x30(%rsp),%rdi
  40c7bd:	4c 89 e3             	mov    %r12,%rbx
  40c7c0:	4c 89 34 f8          	mov    %r14,(%rax,%rdi,8)
  40c7c4:	c5 f9 29 64 24 60    	vmovapd %xmm4,0x60(%rsp)
  40c7ca:	48 c1 e3 03          	shl    $0x3,%rbx
  40c7ce:	eb a5                	jmp    40c775 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x4b5>
  40c7d0:	c5 f9 57 c0          	vxorpd %xmm0,%xmm0,%xmm0
  40c7d4:	e9 64 fc ff ff       	jmpq   40c43d <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x17d>
  40c7d9:	90                   	nop
  40c7da:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

000000000040c7e0 <_ZZ4mainENKUlPKcddE0_clES0_dd.part.0>:
  40c7e0:	41 56                	push   %r14
  40c7e2:	ba 02 00 00 00       	mov    $0x2,%edx
  40c7e7:	be 10 30 41 00       	mov    $0x413010,%esi
  40c7ec:	55                   	push   %rbp
  40c7ed:	48 89 fd             	mov    %rdi,%rbp
  40c7f0:	bf 00 73 41 00       	mov    $0x417300,%edi
  40c7f5:	53                   	push   %rbx
  40c7f6:	c4 c1 f9 7e c6       	vmovq  %xmm0,%r14
  40c7fb:	c4 e1 f9 7e cb       	vmovq  %xmm1,%rbx
  40c800:	e8 2b 6b ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  40c805:	48 89 ef             	mov    %rbp,%rdi
  40c808:	e8 53 69 ff ff       	callq  403160 <strlen@plt>
  40c80d:	48 89 c2             	mov    %rax,%rdx
  40c810:	48 89 ee             	mov    %rbp,%rsi
  40c813:	bf 00 73 41 00       	mov    $0x417300,%edi
  40c818:	e8 13 6b ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  40c81d:	bf 00 73 41 00       	mov    $0x417300,%edi
  40c822:	ba 02 00 00 00       	mov    $0x2,%edx
  40c827:	be 77 35 41 00       	mov    $0x413577,%esi
  40c82c:	e8 ff 6a ff ff       	callq  403330 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  40c831:	c4 e1 f9 6e d3       	vmovq  %rbx,%xmm2
  40c836:	c4 c1 f9 6e de       	vmovq  %r14,%xmm3
  40c83b:	5b                   	pop    %rbx
  40c83c:	c5 eb 5c c3          	vsubsd %xmm3,%xmm2,%xmm0
  40c840:	5d                   	pop    %rbp
  40c841:	bf 00 73 41 00       	mov    $0x417300,%edi
  40c846:	41 5e                	pop    %r14
  40c848:	e9 43 6c ff ff       	jmpq   403490 <_ZNSo9_M_insertIdEERSoT_@plt>
  40c84d:	90                   	nop
  40c84e:	66 90                	xchg   %ax,%ax

000000000040c850 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>:
  40c850:	41 55                	push   %r13
  40c852:	41 54                	push   %r12
  40c854:	4c 8d 67 10          	lea    0x10(%rdi),%r12
  40c858:	55                   	push   %rbp
  40c859:	53                   	push   %rbx
  40c85a:	48 83 ec 18          	sub    $0x18,%rsp
  40c85e:	4c 89 27             	mov    %r12,(%rdi)
  40c861:	48 85 f6             	test   %rsi,%rsi
  40c864:	0f 84 8c 00 00 00    	je     40c8f6 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0+0xa6>
  40c86a:	48 89 fb             	mov    %rdi,%rbx
  40c86d:	48 89 f7             	mov    %rsi,%rdi
  40c870:	48 89 f5             	mov    %rsi,%rbp
  40c873:	e8 e8 68 ff ff       	callq  403160 <strlen@plt>
  40c878:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  40c87d:	49 89 c5             	mov    %rax,%r13
  40c880:	48 83 f8 0f          	cmp    $0xf,%rax
  40c884:	77 3a                	ja     40c8c0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0+0x70>
  40c886:	48 83 f8 01          	cmp    $0x1,%rax
  40c88a:	75 24                	jne    40c8b0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0+0x60>
  40c88c:	0f b6 55 00          	movzbl 0x0(%rbp),%edx
  40c890:	88 53 10             	mov    %dl,0x10(%rbx)
  40c893:	48 89 43 08          	mov    %rax,0x8(%rbx)
  40c897:	41 c6 04 04 00       	movb   $0x0,(%r12,%rax,1)
  40c89c:	48 83 c4 18          	add    $0x18,%rsp
  40c8a0:	5b                   	pop    %rbx
  40c8a1:	5d                   	pop    %rbp
  40c8a2:	41 5c                	pop    %r12
  40c8a4:	41 5d                	pop    %r13
  40c8a6:	c3                   	retq   
  40c8a7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40c8ae:	00 00 
  40c8b0:	48 85 c0             	test   %rax,%rax
  40c8b3:	74 de                	je     40c893 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0+0x43>
  40c8b5:	eb 27                	jmp    40c8de <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0+0x8e>
  40c8b7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40c8be:	00 00 
  40c8c0:	31 d2                	xor    %edx,%edx
  40c8c2:	48 8d 74 24 08       	lea    0x8(%rsp),%rsi
  40c8c7:	48 89 df             	mov    %rbx,%rdi
  40c8ca:	e8 41 6c ff ff       	callq  403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40c8cf:	48 89 03             	mov    %rax,(%rbx)
  40c8d2:	49 89 c4             	mov    %rax,%r12
  40c8d5:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
  40c8da:	48 89 43 10          	mov    %rax,0x10(%rbx)
  40c8de:	4c 89 e7             	mov    %r12,%rdi
  40c8e1:	4c 89 ea             	mov    %r13,%rdx
  40c8e4:	48 89 ee             	mov    %rbp,%rsi
  40c8e7:	e8 a4 69 ff ff       	callq  403290 <memcpy@plt>
  40c8ec:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
  40c8f1:	4c 8b 23             	mov    (%rbx),%r12
  40c8f4:	eb 9d                	jmp    40c893 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0+0x43>
  40c8f6:	bf 80 35 41 00       	mov    $0x413580,%edi
  40c8fb:	e8 10 69 ff ff       	callq  403210 <_ZSt19__throw_logic_errorPKc@plt>

000000000040c900 <_Z8clock_nsv>:
  40c900:	48 83 ec 18          	sub    $0x18,%rsp
  40c904:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40c908:	48 89 e6             	mov    %rsp,%rsi
  40c90b:	bf 01 00 00 00       	mov    $0x1,%edi
  40c910:	c5 f9 7f 04 24       	vmovdqa %xmm0,(%rsp)
  40c915:	e8 a6 69 ff ff       	callq  4032c0 <clock_gettime@plt>
  40c91a:	48 69 04 24 00 ca 9a 	imul   $0x3b9aca00,(%rsp),%rax
  40c921:	3b 
  40c922:	48 03 44 24 08       	add    0x8(%rsp),%rax
  40c927:	48 83 c4 18          	add    $0x18,%rsp
  40c92b:	c3                   	retq   
  40c92c:	0f 1f 40 00          	nopl   0x0(%rax)

000000000040c930 <_Z9perf_openjmm>:
  40c930:	48 83 ec 58          	sub    $0x58,%rsp
  40c934:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40c938:	89 3c 24             	mov    %edi,(%rsp)
  40c93b:	48 89 74 24 08       	mov    %rsi,0x8(%rsp)
  40c940:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40c946:	48 89 e6             	mov    %rsp,%rsi
  40c949:	48 89 54 24 38       	mov    %rdx,0x38(%rsp)
  40c94e:	45 31 c9             	xor    %r9d,%r9d
  40c951:	41 b8 ff ff ff ff    	mov    $0xffffffff,%r8d
  40c957:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
  40c95c:	31 d2                	xor    %edx,%edx
  40c95e:	bf 2a 01 00 00       	mov    $0x12a,%edi
  40c963:	31 c0                	xor    %eax,%eax
  40c965:	48 c7 44 24 40 00 00 	movq   $0x0,0x40(%rsp)
  40c96c:	00 00 
  40c96e:	c7 44 24 04 48 00 00 	movl   $0x48,0x4(%rsp)
  40c975:	00 
  40c976:	48 c7 44 24 20 03 00 	movq   $0x3,0x20(%rsp)
  40c97d:	00 00 
  40c97f:	48 c7 44 24 28 60 00 	movq   $0x60,0x28(%rsp)
  40c986:	00 00 
  40c988:	c5 f9 7f 44 24 10    	vmovdqa %xmm0,0x10(%rsp)
  40c98e:	e8 bd 66 ff ff       	callq  403050 <syscall@plt>
  40c993:	48 83 c4 58          	add    $0x58,%rsp
  40c997:	c3                   	retq   
  40c998:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40c99f:	00 

000000000040c9a0 <_Z11alloc_bytesmb3Thp>:
  40c9a0:	41 54                	push   %r12
  40c9a2:	83 fa 01             	cmp    $0x1,%edx
  40c9a5:	0f 94 c0             	sete   %al
  40c9a8:	55                   	push   %rbp
  40c9a9:	40 08 f0             	or     %sil,%al
  40c9ac:	53                   	push   %rbx
  40c9ad:	89 d3                	mov    %edx,%ebx
  40c9af:	74 57                	je     40ca08 <_Z11alloc_bytesmb3Thp+0x68>
  40c9b1:	48 81 ff ff ff 1f 00 	cmp    $0x1fffff,%rdi
  40c9b8:	76 4e                	jbe    40ca08 <_Z11alloc_bytesmb3Thp+0x68>
  40c9ba:	85 d2                	test   %edx,%edx
  40c9bc:	0f 85 de 00 00 00    	jne    40caa0 <_Z11alloc_bytesmb3Thp+0x100>
  40c9c2:	48 8d af ff ff 1f 00 	lea    0x1fffff(%rdi),%rbp
  40c9c9:	48 81 e5 00 00 e0 ff 	and    $0xffffffffffe00000,%rbp
  40c9d0:	48 89 ee             	mov    %rbp,%rsi
  40c9d3:	bf 00 00 20 00       	mov    $0x200000,%edi
  40c9d8:	e8 63 68 ff ff       	callq  403240 <aligned_alloc@plt>
  40c9dd:	49 89 c4             	mov    %rax,%r12
  40c9e0:	48 85 c0             	test   %rax,%rax
  40c9e3:	0f 84 c2 00 00 00    	je     40caab <_Z11alloc_bytesmb3Thp+0x10b>
  40c9e9:	48 89 ee             	mov    %rbp,%rsi
  40c9ec:	4c 89 e7             	mov    %r12,%rdi
  40c9ef:	ba 0e 00 00 00       	mov    $0xe,%edx
  40c9f4:	e8 77 69 ff ff       	callq  403370 <madvise@plt>
  40c9f9:	5b                   	pop    %rbx
  40c9fa:	5d                   	pop    %rbp
  40c9fb:	4c 89 e0             	mov    %r12,%rax
  40c9fe:	41 5c                	pop    %r12
  40ca00:	c3                   	retq   
  40ca01:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40ca08:	85 db                	test   %ebx,%ebx
  40ca0a:	74 64                	je     40ca70 <_Z11alloc_bytesmb3Thp+0xd0>
  40ca0c:	41 b8 00 10 00 00    	mov    $0x1000,%r8d
  40ca12:	49 8d 44 38 ff       	lea    -0x1(%r8,%rdi,1),%rax
  40ca17:	31 d2                	xor    %edx,%edx
  40ca19:	49 f7 f0             	div    %r8
  40ca1c:	4c 89 c7             	mov    %r8,%rdi
  40ca1f:	49 0f af c0          	imul   %r8,%rax
  40ca23:	48 89 c6             	mov    %rax,%rsi
  40ca26:	48 89 c5             	mov    %rax,%rbp
  40ca29:	e8 12 68 ff ff       	callq  403240 <aligned_alloc@plt>
  40ca2e:	49 89 c4             	mov    %rax,%r12
  40ca31:	48 85 c0             	test   %rax,%rax
  40ca34:	0f 84 56 6b ff ff    	je     403590 <_Z11alloc_bytesmb3Thp.cold>
  40ca3a:	ba 0f 00 00 00       	mov    $0xf,%edx
  40ca3f:	83 fb 02             	cmp    $0x2,%ebx
  40ca42:	74 0a                	je     40ca4e <_Z11alloc_bytesmb3Thp+0xae>
  40ca44:	83 fb 01             	cmp    $0x1,%ebx
  40ca47:	75 a0                	jne    40c9e9 <_Z11alloc_bytesmb3Thp+0x49>
  40ca49:	ba 0e 00 00 00       	mov    $0xe,%edx
  40ca4e:	48 89 ee             	mov    %rbp,%rsi
  40ca51:	4c 89 e7             	mov    %r12,%rdi
  40ca54:	e8 17 69 ff ff       	callq  403370 <madvise@plt>
  40ca59:	85 c0                	test   %eax,%eax
  40ca5b:	74 31                	je     40ca8e <_Z11alloc_bytesmb3Thp+0xee>
  40ca5d:	f0 ff 05 d0 aa 00 00 	lock incl 0xaad0(%rip)        # 417534 <thp_madvise_failures>
  40ca64:	5b                   	pop    %rbx
  40ca65:	5d                   	pop    %rbp
  40ca66:	4c 89 e0             	mov    %r12,%rax
  40ca69:	41 5c                	pop    %r12
  40ca6b:	c3                   	retq   
  40ca6c:	0f 1f 40 00          	nopl   0x0(%rax)
  40ca70:	48 8d 77 3f          	lea    0x3f(%rdi),%rsi
  40ca74:	48 83 e6 c0          	and    $0xffffffffffffffc0,%rsi
  40ca78:	bf 40 00 00 00       	mov    $0x40,%edi
  40ca7d:	e8 be 67 ff ff       	callq  403240 <aligned_alloc@plt>
  40ca82:	49 89 c4             	mov    %rax,%r12
  40ca85:	48 85 c0             	test   %rax,%rax
  40ca88:	0f 84 02 6b ff ff    	je     403590 <_Z11alloc_bytesmb3Thp.cold>
  40ca8e:	5b                   	pop    %rbx
  40ca8f:	5d                   	pop    %rbp
  40ca90:	4c 89 e0             	mov    %r12,%rax
  40ca93:	41 5c                	pop    %r12
  40ca95:	c3                   	retq   
  40ca96:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40ca9d:	00 00 00 
  40caa0:	41 b8 00 00 20 00    	mov    $0x200000,%r8d
  40caa6:	e9 67 ff ff ff       	jmpq   40ca12 <_Z11alloc_bytesmb3Thp+0x72>
  40caab:	e9 e0 6a ff ff       	jmpq   403590 <_Z11alloc_bytesmb3Thp.cold>

000000000040cab0 <_Z12anon_huge_kbv>:
  40cab0:	55                   	push   %rbp
  40cab1:	48 89 e5             	mov    %rsp,%rbp
  40cab4:	41 57                	push   %r15
  40cab6:	41 56                	push   %r14
  40cab8:	41 55                	push   %r13
  40caba:	41 54                	push   %r12
  40cabc:	53                   	push   %rbx
  40cabd:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  40cac1:	48 81 ec 80 02 00 00 	sub    $0x280,%rsp
  40cac8:	48 8d bc 24 60 01 00 	lea    0x160(%rsp),%rdi
  40cacf:	00 
  40cad0:	e8 fb 65 ff ff       	callq  4030d0 <_ZNSt8ios_baseC2Ev@plt>
  40cad5:	31 c0                	xor    %eax,%eax
  40cad7:	66 89 84 24 40 02 00 	mov    %ax,0x240(%rsp)
  40cade:	00 
  40cadf:	48 8b 1d 92 a2 00 00 	mov    0xa292(%rip),%rbx        # 416d78 <_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x8>
  40cae6:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40caea:	c5 fe 7f 84 24 48 02 	vmovdqu %ymm0,0x248(%rsp)
  40caf1:	00 00 
  40caf3:	48 8b 43 e8          	mov    -0x18(%rbx),%rax
  40caf7:	48 8b 0d 82 a2 00 00 	mov    0xa282(%rip),%rcx        # 416d80 <_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  40cafe:	48 c7 84 24 60 01 00 	movq   $0x416b90,0x160(%rsp)
  40cb05:	00 90 6b 41 00 
  40cb0a:	48 c7 84 24 38 02 00 	movq   $0x0,0x238(%rsp)
  40cb11:	00 00 00 00 00 
  40cb16:	48 89 5c 24 60       	mov    %rbx,0x60(%rsp)
  40cb1b:	48 89 4c 04 60       	mov    %rcx,0x60(%rsp,%rax,1)
  40cb20:	48 c7 44 24 68 00 00 	movq   $0x0,0x68(%rsp)
  40cb27:	00 00 
  40cb29:	48 8d 7c 24 60       	lea    0x60(%rsp),%rdi
  40cb2e:	31 f6                	xor    %esi,%esi
  40cb30:	48 03 7b e8          	add    -0x18(%rbx),%rdi
  40cb34:	c5 f8 77             	vzeroupper 
  40cb37:	e8 74 68 ff ff       	callq  4033b0 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@plt>
  40cb3c:	48 8d 7c 24 70       	lea    0x70(%rsp),%rdi
  40cb41:	48 c7 44 24 60 58 6c 	movq   $0x416c58,0x60(%rsp)
  40cb48:	41 00 
  40cb4a:	48 c7 84 24 60 01 00 	movq   $0x416c80,0x160(%rsp)
  40cb51:	00 80 6c 41 00 
  40cb56:	e8 c5 67 ff ff       	callq  403320 <_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev@plt>
  40cb5b:	48 8d 74 24 70       	lea    0x70(%rsp),%rsi
  40cb60:	48 8d bc 24 60 01 00 	lea    0x160(%rsp),%rdi
  40cb67:	00 
  40cb68:	e8 43 68 ff ff       	callq  4033b0 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@plt>
  40cb6d:	ba 08 00 00 00       	mov    $0x8,%edx
  40cb72:	be 25 30 41 00       	mov    $0x413025,%esi
  40cb77:	48 8d 7c 24 70       	lea    0x70(%rsp),%rdi
  40cb7c:	e8 2f 67 ff ff       	callq  4032b0 <_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode@plt>
  40cb81:	48 8b 54 24 60       	mov    0x60(%rsp),%rdx
  40cb86:	48 8d 7c 24 60       	lea    0x60(%rsp),%rdi
  40cb8b:	48 03 7a e8          	add    -0x18(%rdx),%rdi
  40cb8f:	48 85 c0             	test   %rax,%rax
  40cb92:	0f 84 48 02 00 00    	je     40cde0 <_Z12anon_huge_kbv+0x330>
  40cb98:	31 f6                	xor    %esi,%esi
  40cb9a:	e8 31 69 ff ff       	callq  4034d0 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt>
  40cb9f:	4c 8d 6c 24 30       	lea    0x30(%rsp),%r13
  40cba4:	4c 89 6c 24 20       	mov    %r13,0x20(%rsp)
  40cba9:	48 c7 44 24 28 00 00 	movq   $0x0,0x28(%rsp)
  40cbb0:	00 00 
  40cbb2:	c6 44 24 30 00       	movb   $0x0,0x30(%rsp)
  40cbb7:	eb 49                	jmp    40cc02 <_Z12anon_huge_kbv+0x152>
  40cbb9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40cbc0:	41 0f be 54 24 43    	movsbl 0x43(%r12),%edx
  40cbc6:	48 8d 74 24 20       	lea    0x20(%rsp),%rsi
  40cbcb:	48 8d 7c 24 60       	lea    0x60(%rsp),%rdi
  40cbd0:	e8 5b 69 ff ff       	callq  403530 <_ZSt7getlineIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EES4_@plt>
  40cbd5:	48 8b 10             	mov    (%rax),%rdx
  40cbd8:	48 8b 52 e8          	mov    -0x18(%rdx),%rdx
  40cbdc:	f6 44 10 20 05       	testb  $0x5,0x20(%rax,%rdx,1)
  40cbe1:	75 75                	jne    40cc58 <_Z12anon_huge_kbv+0x1a8>
  40cbe3:	31 d2                	xor    %edx,%edx
  40cbe5:	b9 0e 00 00 00       	mov    $0xe,%ecx
  40cbea:	be 3d 30 41 00       	mov    $0x41303d,%esi
  40cbef:	48 8d 7c 24 20       	lea    0x20(%rsp),%rdi
  40cbf4:	e8 c7 67 ff ff       	callq  4033c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE5rfindEPKcmm@plt>
  40cbf9:	48 85 c0             	test   %rax,%rax
  40cbfc:	0f 84 0e 01 00 00    	je     40cd10 <_Z12anon_huge_kbv+0x260>
  40cc02:	48 8b 44 24 60       	mov    0x60(%rsp),%rax
  40cc07:	48 8b 40 e8          	mov    -0x18(%rax),%rax
  40cc0b:	4c 8b a4 04 50 01 00 	mov    0x150(%rsp,%rax,1),%r12
  40cc12:	00 
  40cc13:	4d 85 e4             	test   %r12,%r12
  40cc16:	0f 84 2d 02 00 00    	je     40ce49 <_Z12anon_huge_kbv+0x399>
  40cc1c:	41 80 7c 24 38 00    	cmpb   $0x0,0x38(%r12)
  40cc22:	75 9c                	jne    40cbc0 <_Z12anon_huge_kbv+0x110>
  40cc24:	4c 89 e7             	mov    %r12,%rdi
  40cc27:	e8 14 67 ff ff       	callq  403340 <_ZNKSt5ctypeIcE13_M_widen_initEv@plt>
  40cc2c:	49 8b 04 24          	mov    (%r12),%rax
  40cc30:	ba 0a 00 00 00       	mov    $0xa,%edx
  40cc35:	48 8b 40 30          	mov    0x30(%rax),%rax
  40cc39:	48 3d b0 f5 40 00    	cmp    $0x40f5b0,%rax
  40cc3f:	74 85                	je     40cbc6 <_Z12anon_huge_kbv+0x116>
  40cc41:	be 0a 00 00 00       	mov    $0xa,%esi
  40cc46:	4c 89 e7             	mov    %r12,%rdi
  40cc49:	ff d0                	callq  *%rax
  40cc4b:	0f be d0             	movsbl %al,%edx
  40cc4e:	e9 73 ff ff ff       	jmpq   40cbc6 <_Z12anon_huge_kbv+0x116>
  40cc53:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40cc58:	49 c7 c6 ff ff ff ff 	mov    $0xffffffffffffffff,%r14
  40cc5f:	48 8b 7c 24 20       	mov    0x20(%rsp),%rdi
  40cc64:	4c 39 ef             	cmp    %r13,%rdi
  40cc67:	74 0e                	je     40cc77 <_Z12anon_huge_kbv+0x1c7>
  40cc69:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
  40cc6e:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40cc72:	e8 89 66 ff ff       	callq  403300 <_ZdlPvm@plt>
  40cc77:	48 8d 7c 24 70       	lea    0x70(%rsp),%rdi
  40cc7c:	48 c7 44 24 60 58 6c 	movq   $0x416c58,0x60(%rsp)
  40cc83:	41 00 
  40cc85:	48 c7 84 24 60 01 00 	movq   $0x416c80,0x160(%rsp)
  40cc8c:	00 80 6c 41 00 
  40cc91:	48 c7 44 24 70 a0 6c 	movq   $0x416ca0,0x70(%rsp)
  40cc98:	41 00 
  40cc9a:	e8 d1 63 ff ff       	callq  403070 <_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv@plt>
  40cc9f:	48 8d bc 24 d8 00 00 	lea    0xd8(%rsp),%rdi
  40cca6:	00 
  40cca7:	e8 94 68 ff ff       	callq  403540 <_ZNSt12__basic_fileIcED1Ev@plt>
  40ccac:	48 8d bc 24 a8 00 00 	lea    0xa8(%rsp),%rdi
  40ccb3:	00 
  40ccb4:	48 c7 44 24 70 b0 6b 	movq   $0x416bb0,0x70(%rsp)
  40ccbb:	41 00 
  40ccbd:	e8 1e 67 ff ff       	callq  4033e0 <_ZNSt6localeD1Ev@plt>
  40ccc2:	48 8b 43 e8          	mov    -0x18(%rbx),%rax
  40ccc6:	48 89 5c 24 60       	mov    %rbx,0x60(%rsp)
  40cccb:	48 8b 1d ae a0 00 00 	mov    0xa0ae(%rip),%rbx        # 416d80 <_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  40ccd2:	48 8d bc 24 60 01 00 	lea    0x160(%rsp),%rdi
  40ccd9:	00 
  40ccda:	48 89 5c 04 60       	mov    %rbx,0x60(%rsp,%rax,1)
  40ccdf:	48 c7 44 24 68 00 00 	movq   $0x0,0x68(%rsp)
  40cce6:	00 00 
  40cce8:	48 c7 84 24 60 01 00 	movq   $0x416b90,0x160(%rsp)
  40ccef:	00 90 6b 41 00 
  40ccf4:	e8 07 64 ff ff       	callq  403100 <_ZNSt8ios_baseD2Ev@plt>
  40ccf9:	48 8d 65 d8          	lea    -0x28(%rbp),%rsp
  40ccfd:	5b                   	pop    %rbx
  40ccfe:	41 5c                	pop    %r12
  40cd00:	41 5d                	pop    %r13
  40cd02:	4c 89 f0             	mov    %r14,%rax
  40cd05:	41 5e                	pop    %r14
  40cd07:	41 5f                	pop    %r15
  40cd09:	5d                   	pop    %rbp
  40cd0a:	c3                   	retq   
  40cd0b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40cd10:	4c 8b 64 24 28       	mov    0x28(%rsp),%r12
  40cd15:	49 83 fc 0d          	cmp    $0xd,%r12
  40cd19:	0f 86 4f 01 00 00    	jbe    40ce6e <_Z12anon_huge_kbv+0x3be>
  40cd1f:	48 8d 44 24 50       	lea    0x50(%rsp),%rax
  40cd24:	49 83 ec 0e          	sub    $0xe,%r12
  40cd28:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
  40cd2d:	4c 89 64 24 18       	mov    %r12,0x18(%rsp)
  40cd32:	4c 8b 7c 24 20       	mov    0x20(%rsp),%r15
  40cd37:	49 83 fc 0f          	cmp    $0xf,%r12
  40cd3b:	0f 87 c7 00 00 00    	ja     40ce08 <_Z12anon_huge_kbv+0x358>
  40cd41:	49 83 fc 01          	cmp    $0x1,%r12
  40cd45:	0f 85 a5 00 00 00    	jne    40cdf0 <_Z12anon_huge_kbv+0x340>
  40cd4b:	41 0f b6 47 0e       	movzbl 0xe(%r15),%eax
  40cd50:	4c 8d 74 24 18       	lea    0x18(%rsp),%r14
  40cd55:	88 44 24 50          	mov    %al,0x50(%rsp)
  40cd59:	48 8d 44 24 50       	lea    0x50(%rsp),%rax
  40cd5e:	4c 89 64 24 48       	mov    %r12,0x48(%rsp)
  40cd63:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40cd68:	e8 d3 62 ff ff       	callq  403040 <__errno_location@plt>
  40cd6d:	49 89 c4             	mov    %rax,%r12
  40cd70:	4c 8b 7c 24 40       	mov    0x40(%rsp),%r15
  40cd75:	8b 00                	mov    (%rax),%eax
  40cd77:	41 c7 04 24 00 00 00 	movl   $0x0,(%r12)
  40cd7e:	00 
  40cd7f:	4c 89 f6             	mov    %r14,%rsi
  40cd82:	ba 0a 00 00 00       	mov    $0xa,%edx
  40cd87:	4c 89 ff             	mov    %r15,%rdi
  40cd8a:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  40cd8e:	e8 3d 66 ff ff       	callq  4033d0 <strtol@plt>
  40cd93:	49 89 c6             	mov    %rax,%r14
  40cd96:	4c 3b 7c 24 18       	cmp    0x18(%rsp),%r15
  40cd9b:	0f 84 c3 00 00 00    	je     40ce64 <_Z12anon_huge_kbv+0x3b4>
  40cda1:	41 8b 04 24          	mov    (%r12),%eax
  40cda5:	83 f8 22             	cmp    $0x22,%eax
  40cda8:	0f 84 ac 00 00 00    	je     40ce5a <_Z12anon_huge_kbv+0x3aa>
  40cdae:	85 c0                	test   %eax,%eax
  40cdb0:	75 08                	jne    40cdba <_Z12anon_huge_kbv+0x30a>
  40cdb2:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  40cdb6:	41 89 04 24          	mov    %eax,(%r12)
  40cdba:	48 8b 7c 24 40       	mov    0x40(%rsp),%rdi
  40cdbf:	48 8d 44 24 50       	lea    0x50(%rsp),%rax
  40cdc4:	48 39 c7             	cmp    %rax,%rdi
  40cdc7:	0f 84 92 fe ff ff    	je     40cc5f <_Z12anon_huge_kbv+0x1af>
  40cdcd:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
  40cdd2:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40cdd6:	e8 25 65 ff ff       	callq  403300 <_ZdlPvm@plt>
  40cddb:	e9 7f fe ff ff       	jmpq   40cc5f <_Z12anon_huge_kbv+0x1af>
  40cde0:	8b 77 20             	mov    0x20(%rdi),%esi
  40cde3:	83 ce 04             	or     $0x4,%esi
  40cde6:	e8 e5 66 ff ff       	callq  4034d0 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt>
  40cdeb:	e9 af fd ff ff       	jmpq   40cb9f <_Z12anon_huge_kbv+0xef>
  40cdf0:	4d 85 e4             	test   %r12,%r12
  40cdf3:	75 59                	jne    40ce4e <_Z12anon_huge_kbv+0x39e>
  40cdf5:	48 8d 44 24 50       	lea    0x50(%rsp),%rax
  40cdfa:	4c 8d 74 24 18       	lea    0x18(%rsp),%r14
  40cdff:	e9 5a ff ff ff       	jmpq   40cd5e <_Z12anon_huge_kbv+0x2ae>
  40ce04:	0f 1f 40 00          	nopl   0x0(%rax)
  40ce08:	4c 8d 74 24 18       	lea    0x18(%rsp),%r14
  40ce0d:	31 d2                	xor    %edx,%edx
  40ce0f:	4c 89 f6             	mov    %r14,%rsi
  40ce12:	48 8d 7c 24 40       	lea    0x40(%rsp),%rdi
  40ce17:	e8 f4 66 ff ff       	callq  403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40ce1c:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
  40ce21:	48 89 c7             	mov    %rax,%rdi
  40ce24:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
  40ce29:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
  40ce2e:	4c 89 e2             	mov    %r12,%rdx
  40ce31:	49 8d 77 0e          	lea    0xe(%r15),%rsi
  40ce35:	e8 56 64 ff ff       	callq  403290 <memcpy@plt>
  40ce3a:	4c 8b 64 24 18       	mov    0x18(%rsp),%r12
  40ce3f:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
  40ce44:	e9 15 ff ff ff       	jmpq   40cd5e <_Z12anon_huge_kbv+0x2ae>
  40ce49:	e8 42 65 ff ff       	callq  403390 <_ZSt16__throw_bad_castv@plt>
  40ce4e:	48 8d 7c 24 50       	lea    0x50(%rsp),%rdi
  40ce53:	4c 8d 74 24 18       	lea    0x18(%rsp),%r14
  40ce58:	eb d4                	jmp    40ce2e <_Z12anon_huge_kbv+0x37e>
  40ce5a:	bf 61 30 41 00       	mov    $0x413061,%edi
  40ce5f:	e8 9c 65 ff ff       	callq  403400 <_ZSt20__throw_out_of_rangePKc@plt>
  40ce64:	bf 61 30 41 00       	mov    $0x413061,%edi
  40ce69:	e8 52 63 ff ff       	callq  4031c0 <_ZSt24__throw_invalid_argumentPKc@plt>
  40ce6e:	4c 89 e1             	mov    %r12,%rcx
  40ce71:	ba 0e 00 00 00       	mov    $0xe,%edx
  40ce76:	be 4c 30 41 00       	mov    $0x41304c,%esi
  40ce7b:	bf b0 35 41 00       	mov    $0x4135b0,%edi
  40ce80:	e8 bb 65 ff ff       	callq  403440 <_ZSt24__throw_out_of_range_fmtPKcz@plt>
  40ce85:	49 89 c4             	mov    %rax,%r12
  40ce88:	c5 f8 77             	vzeroupper 
  40ce8b:	e9 4f 67 ff ff       	jmpq   4035df <_Z12anon_huge_kbv.cold+0xd>
  40ce90:	49 89 c4             	mov    %rax,%r12
  40ce93:	c5 f8 77             	vzeroupper 
  40ce96:	e9 62 67 ff ff       	jmpq   4035fd <_Z12anon_huge_kbv.cold+0x2b>
  40ce9b:	48 89 c3             	mov    %rax,%rbx
  40ce9e:	e9 7b 67 ff ff       	jmpq   40361e <_Z12anon_huge_kbv.cold+0x4c>
  40cea3:	48 89 c7             	mov    %rax,%rdi
  40cea6:	e9 cf 67 ff ff       	jmpq   40367a <_Z12anon_huge_kbv.cold+0xa8>
  40ceab:	49 89 c4             	mov    %rax,%r12
  40ceae:	c5 f8 77             	vzeroupper 
  40ceb1:	e9 9a 67 ff ff       	jmpq   403650 <_Z12anon_huge_kbv.cold+0x7e>
  40ceb6:	49 89 c4             	mov    %rax,%r12
  40ceb9:	e9 14 67 ff ff       	jmpq   4035d2 <_Z12anon_huge_kbv.cold>
  40cebe:	66 90                	xchg   %ax,%ax

000000000040cec0 <_Z6windowid>:
  40cec0:	55                   	push   %rbp
  40cec1:	48 89 e5             	mov    %rsp,%rbp
  40cec4:	41 57                	push   %r15
  40cec6:	41 56                	push   %r14
  40cec8:	41 55                	push   %r13
  40ceca:	41 54                	push   %r12
  40cecc:	41 89 fc             	mov    %edi,%r12d
  40cecf:	bf 66 30 41 00       	mov    $0x413066,%edi
  40ced4:	53                   	push   %rbx
  40ced5:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  40ced9:	48 81 ec a0 03 00 00 	sub    $0x3a0,%rsp
  40cee0:	e8 9b 64 ff ff       	callq  403380 <getenv@plt>
  40cee5:	48 85 c0             	test   %rax,%rax
  40cee8:	0f 84 0f 1c 00 00    	je     40eafd <_Z6windowid+0x1c3d>
  40ceee:	48 89 c7             	mov    %rax,%rdi
  40cef1:	49 89 c5             	mov    %rax,%r13
  40cef4:	e8 67 62 ff ff       	callq  403160 <strlen@plt>
  40cef9:	48 8d 8c 24 00 01 00 	lea    0x100(%rsp),%rcx
  40cf00:	00 
  40cf01:	48 89 8c 24 f0 00 00 	mov    %rcx,0xf0(%rsp)
  40cf08:	00 
  40cf09:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40cf10:	00 
  40cf11:	49 89 c6             	mov    %rax,%r14
  40cf14:	48 83 f8 0f          	cmp    $0xf,%rax
  40cf18:	0f 87 92 01 00 00    	ja     40d0b0 <_Z6windowid+0x1f0>
  40cf1e:	48 83 f8 01          	cmp    $0x1,%rax
  40cf22:	0f 85 6a 1d 00 00    	jne    40ec92 <_Z6windowid+0x1dd2>
  40cf28:	41 0f b6 55 00       	movzbl 0x0(%r13),%edx
  40cf2d:	88 94 24 00 01 00 00 	mov    %dl,0x100(%rsp)
  40cf34:	48 8d 94 24 00 01 00 	lea    0x100(%rsp),%rdx
  40cf3b:	00 
  40cf3c:	48 89 84 24 f8 00 00 	mov    %rax,0xf8(%rsp)
  40cf43:	00 
  40cf44:	c6 04 02 00          	movb   $0x0,(%rdx,%rax,1)
  40cf48:	48 8d bc 24 10 01 00 	lea    0x110(%rsp),%rdi
  40cf4f:	00 
  40cf50:	e8 5b 61 ff ff       	callq  4030b0 <_ZNSt10filesystem7__cxx114path5_ListC1Ev@plt>
  40cf55:	48 8d bc 24 f0 00 00 	lea    0xf0(%rsp),%rdi
  40cf5c:	00 
  40cf5d:	e8 1e 63 ff ff       	callq  403280 <_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@plt>
  40cf62:	48 8d bc 24 f0 00 00 	lea    0xf0(%rsp),%rdi
  40cf69:	00 
  40cf6a:	e8 71 62 ff ff       	callq  4031e0 <_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathE@plt>
  40cf6f:	bf b8 36 41 00       	mov    $0x4136b8,%edi
  40cf74:	e8 07 64 ff ff       	callq  403380 <getenv@plt>
  40cf79:	49 89 c5             	mov    %rax,%r13
  40cf7c:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40cf83:	00 
  40cf84:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40cf8b:	00 
  40cf8c:	4d 85 ed             	test   %r13,%r13
  40cf8f:	0f 84 61 20 00 00    	je     40eff6 <_Z6windowid+0x2136>
  40cf95:	4c 89 ef             	mov    %r13,%rdi
  40cf98:	e8 c3 61 ff ff       	callq  403160 <strlen@plt>
  40cf9d:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40cfa4:	00 
  40cfa5:	49 89 c6             	mov    %rax,%r14
  40cfa8:	48 83 f8 0f          	cmp    $0xf,%rax
  40cfac:	0f 87 86 1c 00 00    	ja     40ec38 <_Z6windowid+0x1d78>
  40cfb2:	48 83 f8 01          	cmp    $0x1,%rax
  40cfb6:	0f 85 59 1c 00 00    	jne    40ec15 <_Z6windowid+0x1d55>
  40cfbc:	48 8d 8c 24 50 01 00 	lea    0x150(%rsp),%rcx
  40cfc3:	00 
  40cfc4:	41 0f b6 55 00       	movzbl 0x0(%r13),%edx
  40cfc9:	48 89 4c 24 50       	mov    %rcx,0x50(%rsp)
  40cfce:	88 94 24 90 01 00 00 	mov    %dl,0x190(%rsp)
  40cfd5:	48 8d 94 24 90 01 00 	lea    0x190(%rsp),%rdx
  40cfdc:	00 
  40cfdd:	48 89 84 24 88 01 00 	mov    %rax,0x188(%rsp)
  40cfe4:	00 
  40cfe5:	c6 04 02 00          	movb   $0x0,(%rdx,%rax,1)
  40cfe9:	e8 52 60 ff ff       	callq  403040 <__errno_location@plt>
  40cfee:	48 8b 9c 24 80 01 00 	mov    0x180(%rsp),%rbx
  40cff5:	00 
  40cff6:	44 8b 28             	mov    (%rax),%r13d
  40cff9:	c7 00 00 00 00 00    	movl   $0x0,(%rax)
  40cfff:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
  40d004:	ba 0a 00 00 00       	mov    $0xa,%edx
  40d009:	48 89 df             	mov    %rbx,%rdi
  40d00c:	48 89 44 24 58       	mov    %rax,0x58(%rsp)
  40d011:	e8 ba 63 ff ff       	callq  4033d0 <strtol@plt>
  40d016:	48 89 44 24 48       	mov    %rax,0x48(%rsp)
  40d01b:	48 3b 9c 24 50 01 00 	cmp    0x150(%rsp),%rbx
  40d022:	00 
  40d023:	0f 84 d7 1f 00 00    	je     40f000 <_Z6windowid+0x2140>
  40d029:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40d02e:	8b 10                	mov    (%rax),%edx
  40d030:	83 fa 22             	cmp    $0x22,%edx
  40d033:	0f 84 d1 1f 00 00    	je     40f00a <_Z6windowid+0x214a>
  40d039:	b8 00 00 00 80       	mov    $0x80000000,%eax
  40d03e:	48 03 44 24 48       	add    0x48(%rsp),%rax
  40d043:	48 c1 e8 20          	shr    $0x20,%rax
  40d047:	0f 85 bd 1f 00 00    	jne    40f00a <_Z6windowid+0x214a>
  40d04d:	85 d2                	test   %edx,%edx
  40d04f:	75 08                	jne    40d059 <_Z6windowid+0x199>
  40d051:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40d056:	44 89 28             	mov    %r13d,(%rax)
  40d059:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  40d060:	00 
  40d061:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40d068:	00 
  40d069:	48 39 c7             	cmp    %rax,%rdi
  40d06c:	74 11                	je     40d07f <_Z6windowid+0x1bf>
  40d06e:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  40d075:	00 
  40d076:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40d07a:	e8 81 62 ff ff       	callq  403300 <_ZdlPvm@plt>
  40d07f:	bf c7 30 41 00       	mov    $0x4130c7,%edi
  40d084:	e8 f7 62 ff ff       	callq  403380 <getenv@plt>
  40d089:	49 89 c5             	mov    %rax,%r13
  40d08c:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40d093:	00 
  40d094:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40d09b:	00 
  40d09c:	4d 85 ed             	test   %r13,%r13
  40d09f:	75 61                	jne    40d102 <_Z6windowid+0x242>
  40d0a1:	bf 80 35 41 00       	mov    $0x413580,%edi
  40d0a6:	e8 65 61 ff ff       	callq  403210 <_ZSt19__throw_logic_errorPKc@plt>
  40d0ab:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40d0b0:	48 8d bc 24 f0 00 00 	lea    0xf0(%rsp),%rdi
  40d0b7:	00 
  40d0b8:	31 d2                	xor    %edx,%edx
  40d0ba:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40d0c1:	00 
  40d0c2:	e8 49 64 ff ff       	callq  403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40d0c7:	48 89 84 24 f0 00 00 	mov    %rax,0xf0(%rsp)
  40d0ce:	00 
  40d0cf:	48 89 c7             	mov    %rax,%rdi
  40d0d2:	48 8b 84 24 80 01 00 	mov    0x180(%rsp),%rax
  40d0d9:	00 
  40d0da:	48 89 84 24 00 01 00 	mov    %rax,0x100(%rsp)
  40d0e1:	00 
  40d0e2:	4c 89 f2             	mov    %r14,%rdx
  40d0e5:	4c 89 ee             	mov    %r13,%rsi
  40d0e8:	e8 a3 61 ff ff       	callq  403290 <memcpy@plt>
  40d0ed:	48 8b 84 24 80 01 00 	mov    0x180(%rsp),%rax
  40d0f4:	00 
  40d0f5:	48 8b 94 24 f0 00 00 	mov    0xf0(%rsp),%rdx
  40d0fc:	00 
  40d0fd:	e9 3a fe ff ff       	jmpq   40cf3c <_Z6windowid+0x7c>
  40d102:	4c 89 ef             	mov    %r13,%rdi
  40d105:	e8 56 60 ff ff       	callq  403160 <strlen@plt>
  40d10a:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40d111:	00 
  40d112:	49 89 c6             	mov    %rax,%r14
  40d115:	48 83 f8 0f          	cmp    $0xf,%rax
  40d119:	0f 87 91 1a 00 00    	ja     40ebb0 <_Z6windowid+0x1cf0>
  40d11f:	48 83 f8 01          	cmp    $0x1,%rax
  40d123:	0f 85 d6 1a 00 00    	jne    40ebff <_Z6windowid+0x1d3f>
  40d129:	41 0f b6 55 00       	movzbl 0x0(%r13),%edx
  40d12e:	88 94 24 90 01 00 00 	mov    %dl,0x190(%rsp)
  40d135:	48 8d 94 24 90 01 00 	lea    0x190(%rsp),%rdx
  40d13c:	00 
  40d13d:	48 89 84 24 88 01 00 	mov    %rax,0x188(%rsp)
  40d144:	00 
  40d145:	c6 04 02 00          	movb   $0x0,(%rdx,%rax,1)
  40d149:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40d14e:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
  40d153:	4c 8b ac 24 80 01 00 	mov    0x180(%rsp),%r13
  40d15a:	00 
  40d15b:	8b 18                	mov    (%rax),%ebx
  40d15d:	c7 00 00 00 00 00    	movl   $0x0,(%rax)
  40d163:	ba 0a 00 00 00       	mov    $0xa,%edx
  40d168:	4c 89 ef             	mov    %r13,%rdi
  40d16b:	e8 60 62 ff ff       	callq  4033d0 <strtol@plt>
  40d170:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
  40d175:	4c 3b ac 24 50 01 00 	cmp    0x150(%rsp),%r13
  40d17c:	00 
  40d17d:	0f 84 7d 1f 00 00    	je     40f100 <_Z6windowid+0x2240>
  40d183:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40d188:	8b 10                	mov    (%rax),%edx
  40d18a:	83 fa 22             	cmp    $0x22,%edx
  40d18d:	0f 84 30 1e 00 00    	je     40efc3 <_Z6windowid+0x2103>
  40d193:	b8 00 00 00 80       	mov    $0x80000000,%eax
  40d198:	48 03 44 24 28       	add    0x28(%rsp),%rax
  40d19d:	48 c1 e8 20          	shr    $0x20,%rax
  40d1a1:	0f 85 1c 1e 00 00    	jne    40efc3 <_Z6windowid+0x2103>
  40d1a7:	85 d2                	test   %edx,%edx
  40d1a9:	75 07                	jne    40d1b2 <_Z6windowid+0x2f2>
  40d1ab:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40d1b0:	89 18                	mov    %ebx,(%rax)
  40d1b2:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  40d1b9:	00 
  40d1ba:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40d1c1:	00 
  40d1c2:	48 39 c7             	cmp    %rax,%rdi
  40d1c5:	74 11                	je     40d1d8 <_Z6windowid+0x318>
  40d1c7:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  40d1ce:	00 
  40d1cf:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40d1d3:	e8 28 61 ff ff       	callq  403300 <_ZdlPvm@plt>
  40d1d8:	44 89 e0             	mov    %r12d,%eax
  40d1db:	c1 f8 1f             	sar    $0x1f,%eax
  40d1de:	45 89 e5             	mov    %r12d,%r13d
  40d1e1:	41 31 c4             	xor    %eax,%r12d
  40d1e4:	41 29 c4             	sub    %eax,%r12d
  40d1e7:	41 c1 ed 1f          	shr    $0x1f,%r13d
  40d1eb:	41 83 fc 09          	cmp    $0x9,%r12d
  40d1ef:	0f 86 88 1d 00 00    	jbe    40ef7d <_Z6windowid+0x20bd>
  40d1f5:	41 83 fc 63          	cmp    $0x63,%r12d
  40d1f9:	0f 86 88 1d 00 00    	jbe    40ef87 <_Z6windowid+0x20c7>
  40d1ff:	41 81 fc e7 03 00 00 	cmp    $0x3e7,%r12d
  40d206:	0f 86 85 1d 00 00    	jbe    40ef91 <_Z6windowid+0x20d1>
  40d20c:	44 89 e2             	mov    %r12d,%edx
  40d20f:	41 81 fc 0f 27 00 00 	cmp    $0x270f,%r12d
  40d216:	0f 86 7f 1d 00 00    	jbe    40ef9b <_Z6windowid+0x20db>
  40d21c:	bb 01 00 00 00       	mov    $0x1,%ebx
  40d221:	48 be 4b 59 86 38 d6 	movabs $0x346dc5d63886594b,%rsi
  40d228:	c5 6d 34 
  40d22b:	eb 24                	jmp    40d251 <_Z6windowid+0x391>
  40d22d:	0f 1f 00             	nopl   (%rax)
  40d230:	83 fa 63             	cmp    $0x63,%edx
  40d233:	0f 86 44 1c 00 00    	jbe    40ee7d <_Z6windowid+0x1fbd>
  40d239:	81 fa e7 03 00 00    	cmp    $0x3e7,%edx
  40d23f:	0f 86 30 1c 00 00    	jbe    40ee75 <_Z6windowid+0x1fb5>
  40d245:	81 fa 0f 27 00 00    	cmp    $0x270f,%edx
  40d24b:	0f 86 34 1c 00 00    	jbe    40ee85 <_Z6windowid+0x1fc5>
  40d251:	48 89 d0             	mov    %rdx,%rax
  40d254:	48 89 d1             	mov    %rdx,%rcx
  40d257:	48 f7 e6             	mul    %rsi
  40d25a:	89 d8                	mov    %ebx,%eax
  40d25c:	83 c3 04             	add    $0x4,%ebx
  40d25f:	48 c1 ea 0b          	shr    $0xb,%rdx
  40d263:	48 81 f9 9f 86 01 00 	cmp    $0x1869f,%rcx
  40d26a:	77 c4                	ja     40d230 <_Z6windowid+0x370>
  40d26c:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40d273:	00 
  40d274:	41 8d 74 1d 00       	lea    0x0(%r13,%rbx,1),%esi
  40d279:	ba 2d 00 00 00       	mov    $0x2d,%edx
  40d27e:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40d285:	00 
  40d286:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40d28d:	00 
  40d28e:	e8 bd 60 ff ff       	callq  403350 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@plt>
  40d293:	45 0f b6 ed          	movzbl %r13b,%r13d
  40d297:	4c 03 ac 24 80 01 00 	add    0x180(%rsp),%r13
  40d29e:	00 
  40d29f:	ff cb                	dec    %ebx
  40d2a1:	41 83 fc 63          	cmp    $0x63,%r12d
  40d2a5:	76 52                	jbe    40d2f9 <_Z6windowid+0x439>
  40d2a7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40d2ae:	00 00 
  40d2b0:	44 89 e2             	mov    %r12d,%edx
  40d2b3:	48 69 d2 1f 85 eb 51 	imul   $0x51eb851f,%rdx,%rdx
  40d2ba:	44 89 e0             	mov    %r12d,%eax
  40d2bd:	48 c1 ea 25          	shr    $0x25,%rdx
  40d2c1:	6b ca 64             	imul   $0x64,%edx,%ecx
  40d2c4:	29 c8                	sub    %ecx,%eax
  40d2c6:	01 c0                	add    %eax,%eax
  40d2c8:	8d 70 01             	lea    0x1(%rax),%esi
  40d2cb:	0f b6 b6 60 37 41 00 	movzbl 0x413760(%rsi),%esi
  40d2d2:	0f b6 80 60 37 41 00 	movzbl 0x413760(%rax),%eax
  40d2d9:	44 89 e1             	mov    %r12d,%ecx
  40d2dc:	41 89 d4             	mov    %edx,%r12d
  40d2df:	89 da                	mov    %ebx,%edx
  40d2e1:	41 88 74 15 00       	mov    %sil,0x0(%r13,%rdx,1)
  40d2e6:	8d 53 ff             	lea    -0x1(%rbx),%edx
  40d2e9:	41 88 44 15 00       	mov    %al,0x0(%r13,%rdx,1)
  40d2ee:	83 eb 02             	sub    $0x2,%ebx
  40d2f1:	81 f9 0f 27 00 00    	cmp    $0x270f,%ecx
  40d2f7:	77 b7                	ja     40d2b0 <_Z6windowid+0x3f0>
  40d2f9:	41 8d 44 24 30       	lea    0x30(%r12),%eax
  40d2fe:	41 83 fc 09          	cmp    $0x9,%r12d
  40d302:	76 1c                	jbe    40d320 <_Z6windowid+0x460>
  40d304:	45 01 e4             	add    %r12d,%r12d
  40d307:	41 8d 44 24 01       	lea    0x1(%r12),%eax
  40d30c:	0f b6 80 60 37 41 00 	movzbl 0x413760(%rax),%eax
  40d313:	41 88 45 01          	mov    %al,0x1(%r13)
  40d317:	41 0f b6 84 24 60 37 	movzbl 0x413760(%r12),%eax
  40d31e:	41 00 
  40d320:	41 88 45 00          	mov    %al,0x0(%r13)
  40d324:	41 b8 03 00 00 00    	mov    $0x3,%r8d
  40d32a:	b9 7c 30 41 00       	mov    $0x41307c,%ecx
  40d32f:	31 d2                	xor    %edx,%edx
  40d331:	31 f6                	xor    %esi,%esi
  40d333:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40d33a:	00 
  40d33b:	e8 20 61 ff ff       	callq  403460 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@plt>
  40d340:	48 8d 8c 24 80 00 00 	lea    0x80(%rsp),%rcx
  40d347:	00 
  40d348:	48 89 4c 24 70       	mov    %rcx,0x70(%rsp)
  40d34d:	48 8d 50 10          	lea    0x10(%rax),%rdx
  40d351:	48 8b 08             	mov    (%rax),%rcx
  40d354:	48 39 d1             	cmp    %rdx,%rcx
  40d357:	0f 84 a1 1a 00 00    	je     40edfe <_Z6windowid+0x1f3e>
  40d35d:	48 89 4c 24 70       	mov    %rcx,0x70(%rsp)
  40d362:	48 8b 48 10          	mov    0x10(%rax),%rcx
  40d366:	48 89 8c 24 80 00 00 	mov    %rcx,0x80(%rsp)
  40d36d:	00 
  40d36e:	48 8b 48 08          	mov    0x8(%rax),%rcx
  40d372:	c6 40 10 00          	movb   $0x0,0x10(%rax)
  40d376:	48 89 4c 24 78       	mov    %rcx,0x78(%rsp)
  40d37b:	48 89 10             	mov    %rdx,(%rax)
  40d37e:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
  40d385:	00 
  40d386:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40d38d:	00 
  40d38e:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  40d395:	00 
  40d396:	48 39 c7             	cmp    %rax,%rdi
  40d399:	74 11                	je     40d3ac <_Z6windowid+0x4ec>
  40d39b:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  40d3a2:	00 
  40d3a3:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40d3a7:	e8 54 5f ff ff       	callq  403300 <_ZdlPvm@plt>
  40d3ac:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
  40d3b1:	41 89 c5             	mov    %eax,%r13d
  40d3b4:	41 89 c4             	mov    %eax,%r12d
  40d3b7:	41 f7 dc             	neg    %r12d
  40d3ba:	41 c1 ed 1f          	shr    $0x1f,%r13d
  40d3be:	48 85 c0             	test   %rax,%rax
  40d3c1:	44 0f 49 e0          	cmovns %eax,%r12d
  40d3c5:	41 83 fc 09          	cmp    $0x9,%r12d
  40d3c9:	0f 86 ea 1b 00 00    	jbe    40efb9 <_Z6windowid+0x20f9>
  40d3cf:	41 83 fc 63          	cmp    $0x63,%r12d
  40d3d3:	0f 86 9a 1b 00 00    	jbe    40ef73 <_Z6windowid+0x20b3>
  40d3d9:	41 81 fc e7 03 00 00 	cmp    $0x3e7,%r12d
  40d3e0:	0f 86 bf 1b 00 00    	jbe    40efa5 <_Z6windowid+0x20e5>
  40d3e6:	44 89 e2             	mov    %r12d,%edx
  40d3e9:	41 81 fc 0f 27 00 00 	cmp    $0x270f,%r12d
  40d3f0:	0f 86 b9 1b 00 00    	jbe    40efaf <_Z6windowid+0x20ef>
  40d3f6:	bb 01 00 00 00       	mov    $0x1,%ebx
  40d3fb:	48 be 4b 59 86 38 d6 	movabs $0x346dc5d63886594b,%rsi
  40d402:	c5 6d 34 
  40d405:	eb 2a                	jmp    40d431 <_Z6windowid+0x571>
  40d407:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40d40e:	00 00 
  40d410:	83 fa 63             	cmp    $0x63,%edx
  40d413:	0f 86 54 1a 00 00    	jbe    40ee6d <_Z6windowid+0x1fad>
  40d419:	81 fa e7 03 00 00    	cmp    $0x3e7,%edx
  40d41f:	0f 86 40 1a 00 00    	jbe    40ee65 <_Z6windowid+0x1fa5>
  40d425:	81 fa 0f 27 00 00    	cmp    $0x270f,%edx
  40d42b:	0f 86 5c 1a 00 00    	jbe    40ee8d <_Z6windowid+0x1fcd>
  40d431:	48 89 d0             	mov    %rdx,%rax
  40d434:	48 89 d1             	mov    %rdx,%rcx
  40d437:	48 f7 e6             	mul    %rsi
  40d43a:	89 d8                	mov    %ebx,%eax
  40d43c:	83 c3 04             	add    $0x4,%ebx
  40d43f:	48 c1 ea 0b          	shr    $0xb,%rdx
  40d443:	48 81 f9 9f 86 01 00 	cmp    $0x1869f,%rcx
  40d44a:	77 c4                	ja     40d410 <_Z6windowid+0x550>
  40d44c:	48 8d 84 24 c0 00 00 	lea    0xc0(%rsp),%rax
  40d453:	00 
  40d454:	41 8d 74 1d 00       	lea    0x0(%r13,%rbx,1),%esi
  40d459:	ba 2d 00 00 00       	mov    $0x2d,%edx
  40d45e:	48 8d bc 24 b0 00 00 	lea    0xb0(%rsp),%rdi
  40d465:	00 
  40d466:	48 89 84 24 b0 00 00 	mov    %rax,0xb0(%rsp)
  40d46d:	00 
  40d46e:	e8 dd 5e ff ff       	callq  403350 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@plt>
  40d473:	45 0f b6 ed          	movzbl %r13b,%r13d
  40d477:	4c 03 ac 24 b0 00 00 	add    0xb0(%rsp),%r13
  40d47e:	00 
  40d47f:	ff cb                	dec    %ebx
  40d481:	41 83 fc 63          	cmp    $0x63,%r12d
  40d485:	76 52                	jbe    40d4d9 <_Z6windowid+0x619>
  40d487:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40d48e:	00 00 
  40d490:	44 89 e2             	mov    %r12d,%edx
  40d493:	48 69 d2 1f 85 eb 51 	imul   $0x51eb851f,%rdx,%rdx
  40d49a:	44 89 e0             	mov    %r12d,%eax
  40d49d:	48 c1 ea 25          	shr    $0x25,%rdx
  40d4a1:	6b ca 64             	imul   $0x64,%edx,%ecx
  40d4a4:	29 c8                	sub    %ecx,%eax
  40d4a6:	01 c0                	add    %eax,%eax
  40d4a8:	8d 70 01             	lea    0x1(%rax),%esi
  40d4ab:	0f b6 b6 60 37 41 00 	movzbl 0x413760(%rsi),%esi
  40d4b2:	0f b6 80 60 37 41 00 	movzbl 0x413760(%rax),%eax
  40d4b9:	44 89 e1             	mov    %r12d,%ecx
  40d4bc:	41 89 d4             	mov    %edx,%r12d
  40d4bf:	89 da                	mov    %ebx,%edx
  40d4c1:	41 88 74 15 00       	mov    %sil,0x0(%r13,%rdx,1)
  40d4c6:	8d 53 ff             	lea    -0x1(%rbx),%edx
  40d4c9:	41 88 44 15 00       	mov    %al,0x0(%r13,%rdx,1)
  40d4ce:	83 eb 02             	sub    $0x2,%ebx
  40d4d1:	81 f9 0f 27 00 00    	cmp    $0x270f,%ecx
  40d4d7:	77 b7                	ja     40d490 <_Z6windowid+0x5d0>
  40d4d9:	41 8d 44 24 30       	lea    0x30(%r12),%eax
  40d4de:	41 83 fc 09          	cmp    $0x9,%r12d
  40d4e2:	76 1c                	jbe    40d500 <_Z6windowid+0x640>
  40d4e4:	45 01 e4             	add    %r12d,%r12d
  40d4e7:	41 8d 44 24 01       	lea    0x1(%r12),%eax
  40d4ec:	0f b6 80 60 37 41 00 	movzbl 0x413760(%rax),%eax
  40d4f3:	41 88 45 01          	mov    %al,0x1(%r13)
  40d4f7:	41 0f b6 84 24 60 37 	movzbl 0x413760(%r12),%eax
  40d4fe:	41 00 
  40d500:	41 88 45 00          	mov    %al,0x0(%r13)
  40d504:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40d50b:	00 
  40d50c:	48 89 84 24 90 00 00 	mov    %rax,0x90(%rsp)
  40d513:	00 
  40d514:	4c 8b 6c 24 70       	mov    0x70(%rsp),%r13
  40d519:	4c 8b 64 24 78       	mov    0x78(%rsp),%r12
  40d51e:	4c 89 e8             	mov    %r13,%rax
  40d521:	4c 01 e0             	add    %r12,%rax
  40d524:	74 09                	je     40d52f <_Z6windowid+0x66f>
  40d526:	4d 85 ed             	test   %r13,%r13
  40d529:	0f 84 db 1b 00 00    	je     40f10a <_Z6windowid+0x224a>
  40d52f:	4c 89 a4 24 80 01 00 	mov    %r12,0x180(%rsp)
  40d536:	00 
  40d537:	49 83 fc 0f          	cmp    $0xf,%r12
  40d53b:	0f 87 31 18 00 00    	ja     40ed72 <_Z6windowid+0x1eb2>
  40d541:	49 83 fc 01          	cmp    $0x1,%r12
  40d545:	0f 85 11 18 00 00    	jne    40ed5c <_Z6windowid+0x1e9c>
  40d54b:	41 0f b6 45 00       	movzbl 0x0(%r13),%eax
  40d550:	88 84 24 a0 00 00 00 	mov    %al,0xa0(%rsp)
  40d557:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40d55e:	00 
  40d55f:	4c 89 a4 24 98 00 00 	mov    %r12,0x98(%rsp)
  40d566:	00 
  40d567:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40d56c:	48 b8 ff ff ff ff ff 	movabs $0x3fffffffffffffff,%rax
  40d573:	ff ff 3f 
  40d576:	48 2b 84 24 98 00 00 	sub    0x98(%rsp),%rax
  40d57d:	00 
  40d57e:	48 83 f8 05          	cmp    $0x5,%rax
  40d582:	0f 86 5a 1b 00 00    	jbe    40f0e2 <_Z6windowid+0x2222>
  40d588:	ba 06 00 00 00       	mov    $0x6,%edx
  40d58d:	be 80 30 41 00       	mov    $0x413080,%esi
  40d592:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
  40d599:	00 
  40d59a:	e8 51 5b ff ff       	callq  4030f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@plt>
  40d59f:	4c 8b 8c 24 90 00 00 	mov    0x90(%rsp),%r9
  40d5a6:	00 
  40d5a7:	b8 0f 00 00 00       	mov    $0xf,%eax
  40d5ac:	48 8d 9c 24 a0 00 00 	lea    0xa0(%rsp),%rbx
  40d5b3:	00 
  40d5b4:	4c 8b 84 24 98 00 00 	mov    0x98(%rsp),%r8
  40d5bb:	00 
  40d5bc:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
  40d5c3:	00 
  40d5c4:	49 39 d9             	cmp    %rbx,%r9
  40d5c7:	48 89 c7             	mov    %rax,%rdi
  40d5ca:	48 0f 45 bc 24 a0 00 	cmovne 0xa0(%rsp),%rdi
  40d5d1:	00 00 
  40d5d3:	49 8d 0c 10          	lea    (%r8,%rdx,1),%rcx
  40d5d7:	48 8b b4 24 b0 00 00 	mov    0xb0(%rsp),%rsi
  40d5de:	00 
  40d5df:	48 39 f9             	cmp    %rdi,%rcx
  40d5e2:	76 1d                	jbe    40d601 <_Z6windowid+0x741>
  40d5e4:	48 8d 9c 24 c0 00 00 	lea    0xc0(%rsp),%rbx
  40d5eb:	00 
  40d5ec:	48 39 de             	cmp    %rbx,%rsi
  40d5ef:	48 0f 45 84 24 c0 00 	cmovne 0xc0(%rsp),%rax
  40d5f6:	00 00 
  40d5f8:	48 39 c1             	cmp    %rax,%rcx
  40d5fb:	0f 86 4b 18 00 00    	jbe    40ee4c <_Z6windowid+0x1f8c>
  40d601:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
  40d608:	00 
  40d609:	e8 e2 5a ff ff       	callq  4030f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@plt>
  40d60e:	4c 8d bc 24 e0 00 00 	lea    0xe0(%rsp),%r15
  40d615:	00 
  40d616:	4c 89 bc 24 d0 00 00 	mov    %r15,0xd0(%rsp)
  40d61d:	00 
  40d61e:	48 8d 50 10          	lea    0x10(%rax),%rdx
  40d622:	48 8b 08             	mov    (%rax),%rcx
  40d625:	48 39 d1             	cmp    %rdx,%rcx
  40d628:	0f 84 bd 17 00 00    	je     40edeb <_Z6windowid+0x1f2b>
  40d62e:	48 89 8c 24 d0 00 00 	mov    %rcx,0xd0(%rsp)
  40d635:	00 
  40d636:	48 8b 48 10          	mov    0x10(%rax),%rcx
  40d63a:	48 89 8c 24 e0 00 00 	mov    %rcx,0xe0(%rsp)
  40d641:	00 
  40d642:	48 8b 48 08          	mov    0x8(%rax),%rcx
  40d646:	48 89 8c 24 d8 00 00 	mov    %rcx,0xd8(%rsp)
  40d64d:	00 
  40d64e:	48 89 10             	mov    %rdx,(%rax)
  40d651:	c6 40 10 00          	movb   $0x0,0x10(%rax)
  40d655:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
  40d65c:	00 
  40d65d:	48 8d 84 24 30 01 00 	lea    0x130(%rsp),%rax
  40d664:	00 
  40d665:	48 89 84 24 20 01 00 	mov    %rax,0x120(%rsp)
  40d66c:	00 
  40d66d:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
  40d674:	00 
  40d675:	4c 39 f8             	cmp    %r15,%rax
  40d678:	0f 84 56 17 00 00    	je     40edd4 <_Z6windowid+0x1f14>
  40d67e:	48 89 84 24 20 01 00 	mov    %rax,0x120(%rsp)
  40d685:	00 
  40d686:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  40d68d:	00 
  40d68e:	48 89 84 24 30 01 00 	mov    %rax,0x130(%rsp)
  40d695:	00 
  40d696:	48 8b 84 24 d8 00 00 	mov    0xd8(%rsp),%rax
  40d69d:	00 
  40d69e:	48 8d bc 24 40 01 00 	lea    0x140(%rsp),%rdi
  40d6a5:	00 
  40d6a6:	48 89 84 24 28 01 00 	mov    %rax,0x128(%rsp)
  40d6ad:	00 
  40d6ae:	4c 89 bc 24 d0 00 00 	mov    %r15,0xd0(%rsp)
  40d6b5:	00 
  40d6b6:	48 c7 84 24 d8 00 00 	movq   $0x0,0xd8(%rsp)
  40d6bd:	00 00 00 00 00 
  40d6c2:	c6 84 24 e0 00 00 00 	movb   $0x0,0xe0(%rsp)
  40d6c9:	00 
  40d6ca:	e8 e1 59 ff ff       	callq  4030b0 <_ZNSt10filesystem7__cxx114path5_ListC1Ev@plt>
  40d6cf:	48 8d bc 24 20 01 00 	lea    0x120(%rsp),%rdi
  40d6d6:	00 
  40d6d7:	e8 a4 5b ff ff       	callq  403280 <_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@plt>
  40d6dc:	4c 8b ac 24 f0 00 00 	mov    0xf0(%rsp),%r13
  40d6e3:	00 
  40d6e4:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40d6eb:	00 
  40d6ec:	4c 8b a4 24 f8 00 00 	mov    0xf8(%rsp),%r12
  40d6f3:	00 
  40d6f4:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40d6fb:	00 
  40d6fc:	4c 89 e8             	mov    %r13,%rax
  40d6ff:	4c 01 e0             	add    %r12,%rax
  40d702:	74 09                	je     40d70d <_Z6windowid+0x84d>
  40d704:	4d 85 ed             	test   %r13,%r13
  40d707:	0f 84 e9 19 00 00    	je     40f0f6 <_Z6windowid+0x2236>
  40d70d:	4c 89 a4 24 80 01 00 	mov    %r12,0x180(%rsp)
  40d714:	00 
  40d715:	49 83 fc 0f          	cmp    $0xf,%r12
  40d719:	0f 87 ee 15 00 00    	ja     40ed0d <_Z6windowid+0x1e4d>
  40d71f:	49 83 fc 01          	cmp    $0x1,%r12
  40d723:	0f 85 ce 15 00 00    	jne    40ecf7 <_Z6windowid+0x1e37>
  40d729:	41 0f b6 45 00       	movzbl 0x0(%r13),%eax
  40d72e:	88 84 24 60 01 00 00 	mov    %al,0x160(%rsp)
  40d735:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40d73c:	00 
  40d73d:	4c 89 a4 24 58 01 00 	mov    %r12,0x158(%rsp)
  40d744:	00 
  40d745:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40d74a:	48 8d b4 24 10 01 00 	lea    0x110(%rsp),%rsi
  40d751:	00 
  40d752:	48 8d bc 24 70 01 00 	lea    0x170(%rsp),%rdi
  40d759:	00 
  40d75a:	e8 01 5e ff ff       	callq  403560 <_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_@plt>
  40d75f:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40d764:	48 8d b4 24 20 01 00 	lea    0x120(%rsp),%rsi
  40d76b:	00 
  40d76c:	e8 0f 59 ff ff       	callq  403080 <_ZNSt10filesystem7__cxx114pathdVERKS1_@plt>
  40d771:	48 8d bc 24 78 02 00 	lea    0x278(%rsp),%rdi
  40d778:	00 
  40d779:	4c 8b a4 24 50 01 00 	mov    0x150(%rsp),%r12
  40d780:	00 
  40d781:	e8 4a 59 ff ff       	callq  4030d0 <_ZNSt8ios_baseC2Ev@plt>
  40d786:	31 c9                	xor    %ecx,%ecx
  40d788:	66 89 8c 24 58 03 00 	mov    %cx,0x358(%rsp)
  40d78f:	00 
  40d790:	48 8b 05 91 94 00 00 	mov    0x9491(%rip),%rax        # 416c28 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x8>
  40d797:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40d79b:	c5 fd 7f 84 24 60 03 	vmovdqa %ymm0,0x360(%rsp)
  40d7a2:	00 00 
  40d7a4:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40d7ab:	00 
  40d7ac:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40d7b3:	00 
  40d7b4:	48 03 78 e8          	add    -0x18(%rax),%rdi
  40d7b8:	48 8b 05 71 94 00 00 	mov    0x9471(%rip),%rax        # 416c30 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  40d7bf:	31 f6                	xor    %esi,%esi
  40d7c1:	48 c7 84 24 78 02 00 	movq   $0x416b90,0x278(%rsp)
  40d7c8:	00 90 6b 41 00 
  40d7cd:	48 c7 84 24 50 03 00 	movq   $0x0,0x350(%rsp)
  40d7d4:	00 00 00 00 00 
  40d7d9:	48 89 07             	mov    %rax,(%rdi)
  40d7dc:	c5 f8 77             	vzeroupper 
  40d7df:	e8 cc 5b ff ff       	callq  4033b0 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@plt>
  40d7e4:	48 8d bc 24 88 01 00 	lea    0x188(%rsp),%rdi
  40d7eb:	00 
  40d7ec:	48 c7 84 24 80 01 00 	movq   $0x416d28,0x180(%rsp)
  40d7f3:	00 28 6d 41 00 
  40d7f8:	48 c7 84 24 78 02 00 	movq   $0x416d50,0x278(%rsp)
  40d7ff:	00 50 6d 41 00 
  40d804:	e8 17 5b ff ff       	callq  403320 <_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev@plt>
  40d809:	48 8d b4 24 88 01 00 	lea    0x188(%rsp),%rsi
  40d810:	00 
  40d811:	48 8d bc 24 78 02 00 	lea    0x278(%rsp),%rdi
  40d818:	00 
  40d819:	e8 92 5b ff ff       	callq  4033b0 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@plt>
  40d81e:	ba 10 00 00 00       	mov    $0x10,%edx
  40d823:	4c 89 e6             	mov    %r12,%rsi
  40d826:	48 8d bc 24 88 01 00 	lea    0x188(%rsp),%rdi
  40d82d:	00 
  40d82e:	e8 7d 5a ff ff       	callq  4032b0 <_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode@plt>
  40d833:	48 8b 94 24 80 01 00 	mov    0x180(%rsp),%rdx
  40d83a:	00 
  40d83b:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40d842:	00 
  40d843:	48 03 7a e8          	add    -0x18(%rdx),%rdi
  40d847:	48 85 c0             	test   %rax,%rax
  40d84a:	0f 84 74 15 00 00    	je     40edc4 <_Z6windowid+0x1f04>
  40d850:	31 f6                	xor    %esi,%esi
  40d852:	e8 79 5c ff ff       	callq  4034d0 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt>
  40d857:	ba 28 6d 41 00       	mov    $0x416d28,%edx
  40d85c:	b8 a0 6c 41 00       	mov    $0x416ca0,%eax
  40d861:	c4 e1 f9 6e d2       	vmovq  %rdx,%xmm2
  40d866:	c4 e3 e9 22 c8 01    	vpinsrq $0x1,%rax,%xmm2,%xmm1
  40d86c:	be 31 00 00 00       	mov    $0x31,%esi
  40d871:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40d878:	00 
  40d879:	c5 f9 7f 4c 24 10    	vmovdqa %xmm1,0x10(%rsp)
  40d87f:	e8 ac 57 ff ff       	callq  403030 <_ZNSo3putEc@plt>
  40d884:	c5 f9 6f 74 24 10    	vmovdqa 0x10(%rsp),%xmm6
  40d88a:	48 8d bc 24 88 01 00 	lea    0x188(%rsp),%rdi
  40d891:	00 
  40d892:	48 c7 84 24 78 02 00 	movq   $0x416d50,0x278(%rsp)
  40d899:	00 50 6d 41 00 
  40d89e:	c5 f9 7f b4 24 80 01 	vmovdqa %xmm6,0x180(%rsp)
  40d8a5:	00 00 
  40d8a7:	e8 c4 57 ff ff       	callq  403070 <_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv@plt>
  40d8ac:	48 8d bc 24 f0 01 00 	lea    0x1f0(%rsp),%rdi
  40d8b3:	00 
  40d8b4:	e8 87 5c ff ff       	callq  403540 <_ZNSt12__basic_fileIcED1Ev@plt>
  40d8b9:	48 8d bc 24 c0 01 00 	lea    0x1c0(%rsp),%rdi
  40d8c0:	00 
  40d8c1:	48 c7 84 24 88 01 00 	movq   $0x416bb0,0x188(%rsp)
  40d8c8:	00 b0 6b 41 00 
  40d8cd:	e8 0e 5b ff ff       	callq  4033e0 <_ZNSt6localeD1Ev@plt>
  40d8d2:	48 8b 05 4f 93 00 00 	mov    0x934f(%rip),%rax        # 416c28 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x8>
  40d8d9:	48 8b 0d 50 93 00 00 	mov    0x9350(%rip),%rcx        # 416c30 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  40d8e0:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40d8e7:	00 
  40d8e8:	48 8b 40 e8          	mov    -0x18(%rax),%rax
  40d8ec:	48 8d bc 24 78 02 00 	lea    0x278(%rsp),%rdi
  40d8f3:	00 
  40d8f4:	48 89 8c 04 80 01 00 	mov    %rcx,0x180(%rsp,%rax,1)
  40d8fb:	00 
  40d8fc:	48 c7 84 24 78 02 00 	movq   $0x416b90,0x278(%rsp)
  40d903:	00 90 6b 41 00 
  40d908:	e8 f3 57 ff ff       	callq  403100 <_ZNSt8ios_baseD2Ev@plt>
  40d90d:	48 8b b4 24 70 01 00 	mov    0x170(%rsp),%rsi
  40d914:	00 
  40d915:	48 85 f6             	test   %rsi,%rsi
  40d918:	74 0d                	je     40d927 <_Z6windowid+0xa67>
  40d91a:	48 8d bc 24 70 01 00 	lea    0x170(%rsp),%rdi
  40d921:	00 
  40d922:	e8 79 57 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40d927:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  40d92e:	00 
  40d92f:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40d936:	00 
  40d937:	48 39 c7             	cmp    %rax,%rdi
  40d93a:	74 11                	je     40d94d <_Z6windowid+0xa8d>
  40d93c:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  40d943:	00 
  40d944:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40d948:	e8 b3 59 ff ff       	callq  403300 <_ZdlPvm@plt>
  40d94d:	48 8b b4 24 40 01 00 	mov    0x140(%rsp),%rsi
  40d954:	00 
  40d955:	48 85 f6             	test   %rsi,%rsi
  40d958:	74 0d                	je     40d967 <_Z6windowid+0xaa7>
  40d95a:	48 8d bc 24 40 01 00 	lea    0x140(%rsp),%rdi
  40d961:	00 
  40d962:	e8 39 57 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40d967:	48 8b bc 24 20 01 00 	mov    0x120(%rsp),%rdi
  40d96e:	00 
  40d96f:	48 8d 84 24 30 01 00 	lea    0x130(%rsp),%rax
  40d976:	00 
  40d977:	48 39 c7             	cmp    %rax,%rdi
  40d97a:	74 11                	je     40d98d <_Z6windowid+0xacd>
  40d97c:	48 8b 84 24 30 01 00 	mov    0x130(%rsp),%rax
  40d983:	00 
  40d984:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40d988:	e8 73 59 ff ff       	callq  403300 <_ZdlPvm@plt>
  40d98d:	48 8b bc 24 d0 00 00 	mov    0xd0(%rsp),%rdi
  40d994:	00 
  40d995:	4c 39 ff             	cmp    %r15,%rdi
  40d998:	74 11                	je     40d9ab <_Z6windowid+0xaeb>
  40d99a:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  40d9a1:	00 
  40d9a2:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40d9a6:	e8 55 59 ff ff       	callq  403300 <_ZdlPvm@plt>
  40d9ab:	48 8b bc 24 90 00 00 	mov    0x90(%rsp),%rdi
  40d9b2:	00 
  40d9b3:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40d9ba:	00 
  40d9bb:	48 39 c7             	cmp    %rax,%rdi
  40d9be:	74 11                	je     40d9d1 <_Z6windowid+0xb11>
  40d9c0:	48 8b 84 24 a0 00 00 	mov    0xa0(%rsp),%rax
  40d9c7:	00 
  40d9c8:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40d9cc:	e8 2f 59 ff ff       	callq  403300 <_ZdlPvm@plt>
  40d9d1:	48 8b bc 24 b0 00 00 	mov    0xb0(%rsp),%rdi
  40d9d8:	00 
  40d9d9:	48 8d 84 24 c0 00 00 	lea    0xc0(%rsp),%rax
  40d9e0:	00 
  40d9e1:	48 39 c7             	cmp    %rax,%rdi
  40d9e4:	74 11                	je     40d9f7 <_Z6windowid+0xb37>
  40d9e6:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
  40d9ed:	00 
  40d9ee:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40d9f2:	e8 09 59 ff ff       	callq  403300 <_ZdlPvm@plt>
  40d9f7:	4c 8b 6c 24 70       	mov    0x70(%rsp),%r13
  40d9fc:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40da03:	00 
  40da04:	4c 8b 64 24 78       	mov    0x78(%rsp),%r12
  40da09:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40da10:	00 
  40da11:	4c 89 e8             	mov    %r13,%rax
  40da14:	4c 01 e0             	add    %r12,%rax
  40da17:	74 09                	je     40da22 <_Z6windowid+0xb62>
  40da19:	4d 85 ed             	test   %r13,%r13
  40da1c:	0f 84 f2 15 00 00    	je     40f014 <_Z6windowid+0x2154>
  40da22:	4c 89 a4 24 80 01 00 	mov    %r12,0x180(%rsp)
  40da29:	00 
  40da2a:	49 83 fc 0f          	cmp    $0xf,%r12
  40da2e:	0f 87 74 12 00 00    	ja     40eca8 <_Z6windowid+0x1de8>
  40da34:	49 83 fc 01          	cmp    $0x1,%r12
  40da38:	0f 85 5c 11 00 00    	jne    40eb9a <_Z6windowid+0x1cda>
  40da3e:	41 0f b6 45 00       	movzbl 0x0(%r13),%eax
  40da43:	88 84 24 60 01 00 00 	mov    %al,0x160(%rsp)
  40da4a:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40da51:	00 
  40da52:	4c 89 a4 24 58 01 00 	mov    %r12,0x158(%rsp)
  40da59:	00 
  40da5a:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40da5f:	48 b8 ff ff ff ff ff 	movabs $0x3fffffffffffffff,%rax
  40da66:	ff ff 3f 
  40da69:	48 2b 84 24 58 01 00 	sub    0x158(%rsp),%rax
  40da70:	00 
  40da71:	48 83 f8 05          	cmp    $0x5,%rax
  40da75:	0f 86 a3 15 00 00    	jbe    40f01e <_Z6windowid+0x215e>
  40da7b:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40da80:	ba 06 00 00 00       	mov    $0x6,%edx
  40da85:	be 87 30 41 00       	mov    $0x413087,%esi
  40da8a:	e8 61 56 ff ff       	callq  4030f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@plt>
  40da8f:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40da96:	00 
  40da97:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40da9e:	00 
  40da9f:	48 8b 84 24 50 01 00 	mov    0x150(%rsp),%rax
  40daa6:	00 
  40daa7:	48 8d 8c 24 60 01 00 	lea    0x160(%rsp),%rcx
  40daae:	00 
  40daaf:	48 39 c8             	cmp    %rcx,%rax
  40dab2:	0f 84 59 13 00 00    	je     40ee11 <_Z6windowid+0x1f51>
  40dab8:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40dabf:	00 
  40dac0:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  40dac7:	00 
  40dac8:	48 89 84 24 90 01 00 	mov    %rax,0x190(%rsp)
  40dacf:	00 
  40dad0:	48 8b 84 24 58 01 00 	mov    0x158(%rsp),%rax
  40dad7:	00 
  40dad8:	48 8d bc 24 a0 01 00 	lea    0x1a0(%rsp),%rdi
  40dadf:	00 
  40dae0:	48 89 84 24 88 01 00 	mov    %rax,0x188(%rsp)
  40dae7:	00 
  40dae8:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40daef:	00 
  40daf0:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40daf7:	00 
  40daf8:	48 c7 84 24 58 01 00 	movq   $0x0,0x158(%rsp)
  40daff:	00 00 00 00 00 
  40db04:	c6 84 24 60 01 00 00 	movb   $0x0,0x160(%rsp)
  40db0b:	00 
  40db0c:	e8 9f 55 ff ff       	callq  4030b0 <_ZNSt10filesystem7__cxx114path5_ListC1Ev@plt>
  40db11:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40db18:	00 
  40db19:	e8 62 57 ff ff       	callq  403280 <_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@plt>
  40db1e:	4c 8b ac 24 f0 00 00 	mov    0xf0(%rsp),%r13
  40db25:	00 
  40db26:	48 8d 84 24 30 01 00 	lea    0x130(%rsp),%rax
  40db2d:	00 
  40db2e:	4c 8b a4 24 f8 00 00 	mov    0xf8(%rsp),%r12
  40db35:	00 
  40db36:	48 89 84 24 20 01 00 	mov    %rax,0x120(%rsp)
  40db3d:	00 
  40db3e:	4c 89 e8             	mov    %r13,%rax
  40db41:	4c 01 e0             	add    %r12,%rax
  40db44:	74 09                	je     40db4f <_Z6windowid+0xc8f>
  40db46:	4d 85 ed             	test   %r13,%r13
  40db49:	0f 84 d9 14 00 00    	je     40f028 <_Z6windowid+0x2168>
  40db4f:	4c 89 a4 24 d0 00 00 	mov    %r12,0xd0(%rsp)
  40db56:	00 
  40db57:	49 83 fc 0f          	cmp    $0xf,%r12
  40db5b:	0f 87 e7 0f 00 00    	ja     40eb48 <_Z6windowid+0x1c88>
  40db61:	49 83 fc 01          	cmp    $0x1,%r12
  40db65:	0f 85 c7 0f 00 00    	jne    40eb32 <_Z6windowid+0x1c72>
  40db6b:	41 0f b6 45 00       	movzbl 0x0(%r13),%eax
  40db70:	88 84 24 30 01 00 00 	mov    %al,0x130(%rsp)
  40db77:	48 8d 84 24 30 01 00 	lea    0x130(%rsp),%rax
  40db7e:	00 
  40db7f:	4c 89 a4 24 28 01 00 	mov    %r12,0x128(%rsp)
  40db86:	00 
  40db87:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40db8c:	48 8d b4 24 10 01 00 	lea    0x110(%rsp),%rsi
  40db93:	00 
  40db94:	48 8d bc 24 40 01 00 	lea    0x140(%rsp),%rdi
  40db9b:	00 
  40db9c:	e8 bf 59 ff ff       	callq  403560 <_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_@plt>
  40dba1:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40dba8:	00 
  40dba9:	48 8d bc 24 20 01 00 	lea    0x120(%rsp),%rdi
  40dbb0:	00 
  40dbb1:	e8 ca 54 ff ff       	callq  403080 <_ZNSt10filesystem7__cxx114pathdVERKS1_@plt>
  40dbb6:	48 8b b4 24 a0 01 00 	mov    0x1a0(%rsp),%rsi
  40dbbd:	00 
  40dbbe:	48 85 f6             	test   %rsi,%rsi
  40dbc1:	74 0d                	je     40dbd0 <_Z6windowid+0xd10>
  40dbc3:	48 8d bc 24 a0 01 00 	lea    0x1a0(%rsp),%rdi
  40dbca:	00 
  40dbcb:	e8 d0 54 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40dbd0:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  40dbd7:	00 
  40dbd8:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40dbdf:	00 
  40dbe0:	48 39 c7             	cmp    %rax,%rdi
  40dbe3:	74 11                	je     40dbf6 <_Z6windowid+0xd36>
  40dbe5:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  40dbec:	00 
  40dbed:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40dbf1:	e8 0a 57 ff ff       	callq  403300 <_ZdlPvm@plt>
  40dbf6:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  40dbfd:	00 
  40dbfe:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40dc05:	00 
  40dc06:	48 39 c7             	cmp    %rax,%rdi
  40dc09:	74 11                	je     40dc1c <_Z6windowid+0xd5c>
  40dc0b:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  40dc12:	00 
  40dc13:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40dc17:	e8 e4 56 ff ff       	callq  403300 <_ZdlPvm@plt>
  40dc1c:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40dc20:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40dc27:	00 
  40dc28:	bf 01 00 00 00       	mov    $0x1,%edi
  40dc2d:	c5 f9 7f 84 24 80 01 	vmovdqa %xmm0,0x180(%rsp)
  40dc34:	00 00 
  40dc36:	e8 85 56 ff ff       	callq  4032c0 <clock_gettime@plt>
  40dc3b:	48 69 94 24 80 01 00 	imul   $0x3b9aca00,0x180(%rsp),%rdx
  40dc42:	00 00 ca 9a 3b 
  40dc47:	48 b8 00 b0 8e f0 1b 	movabs $0x1bf08eb000,%rax
  40dc4e:	00 00 00 
  40dc51:	48 03 84 24 88 01 00 	add    0x188(%rsp),%rax
  40dc58:	00 
  40dc59:	48 01 d0             	add    %rdx,%rax
  40dc5c:	48 83 7c 24 48 00    	cmpq   $0x0,0x48(%rsp)
  40dc62:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
  40dc67:	0f 85 dd 08 00 00    	jne    40e54a <_Z6windowid+0x168a>
  40dc6d:	8b 44 24 28          	mov    0x28(%rsp),%eax
  40dc71:	49 bd 4b 59 86 38 d6 	movabs $0x346dc5d63886594b,%r13
  40dc78:	c5 6d 34 
  40dc7b:	ff c8                	dec    %eax
  40dc7d:	89 44 24 40          	mov    %eax,0x40(%rsp)
  40dc81:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40dc88:	48 83 7c 24 28 00    	cmpq   $0x0,0x28(%rsp)
  40dc8e:	0f 8e b0 04 00 00    	jle    40e144 <_Z6windowid+0x1284>
  40dc94:	8b 44 24 40          	mov    0x40(%rsp),%eax
  40dc98:	c6 44 24 47 01       	movb   $0x1,0x47(%rsp)
  40dc9d:	48 ff c0             	inc    %rax
  40dca0:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
  40dca5:	41 be 01 00 00 00    	mov    $0x1,%r14d
  40dcab:	bb 01 00 00 00       	mov    $0x1,%ebx
  40dcb0:	48 8d 84 24 c0 00 00 	lea    0xc0(%rsp),%rax
  40dcb7:	00 
  40dcb8:	89 de                	mov    %ebx,%esi
  40dcba:	ba 2d 00 00 00       	mov    $0x2d,%edx
  40dcbf:	48 8d bc 24 b0 00 00 	lea    0xb0(%rsp),%rdi
  40dcc6:	00 
  40dcc7:	44 89 74 24 48       	mov    %r14d,0x48(%rsp)
  40dccc:	48 89 84 24 b0 00 00 	mov    %rax,0xb0(%rsp)
  40dcd3:	00 
  40dcd4:	45 8d 66 ff          	lea    -0x1(%r14),%r12d
  40dcd8:	e8 73 56 ff ff       	callq  403350 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@plt>
  40dcdd:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
  40dce4:	00 
  40dce5:	ff cb                	dec    %ebx
  40dce7:	41 83 fc 63          	cmp    $0x63,%r12d
  40dceb:	76 49                	jbe    40dd36 <_Z6windowid+0xe76>
  40dced:	0f 1f 00             	nopl   (%rax)
  40dcf0:	44 89 e2             	mov    %r12d,%edx
  40dcf3:	48 69 d2 1f 85 eb 51 	imul   $0x51eb851f,%rdx,%rdx
  40dcfa:	44 89 e0             	mov    %r12d,%eax
  40dcfd:	48 c1 ea 25          	shr    $0x25,%rdx
  40dd01:	6b f2 64             	imul   $0x64,%edx,%esi
  40dd04:	29 f0                	sub    %esi,%eax
  40dd06:	01 c0                	add    %eax,%eax
  40dd08:	8d 78 01             	lea    0x1(%rax),%edi
  40dd0b:	0f b6 bf 60 37 41 00 	movzbl 0x413760(%rdi),%edi
  40dd12:	0f b6 80 60 37 41 00 	movzbl 0x413760(%rax),%eax
  40dd19:	44 89 e6             	mov    %r12d,%esi
  40dd1c:	41 89 d4             	mov    %edx,%r12d
  40dd1f:	89 da                	mov    %ebx,%edx
  40dd21:	40 88 3c 11          	mov    %dil,(%rcx,%rdx,1)
  40dd25:	8d 53 ff             	lea    -0x1(%rbx),%edx
  40dd28:	88 04 11             	mov    %al,(%rcx,%rdx,1)
  40dd2b:	83 eb 02             	sub    $0x2,%ebx
  40dd2e:	81 fe 0f 27 00 00    	cmp    $0x270f,%esi
  40dd34:	77 ba                	ja     40dcf0 <_Z6windowid+0xe30>
  40dd36:	41 8d 44 24 30       	lea    0x30(%r12),%eax
  40dd3b:	41 83 fc 09          	cmp    $0x9,%r12d
  40dd3f:	76 1b                	jbe    40dd5c <_Z6windowid+0xe9c>
  40dd41:	45 01 e4             	add    %r12d,%r12d
  40dd44:	41 8d 44 24 01       	lea    0x1(%r12),%eax
  40dd49:	0f b6 80 60 37 41 00 	movzbl 0x413760(%rax),%eax
  40dd50:	88 41 01             	mov    %al,0x1(%rcx)
  40dd53:	41 0f b6 84 24 60 37 	movzbl 0x413760(%r12),%eax
  40dd5a:	41 00 
  40dd5c:	88 01                	mov    %al,(%rcx)
  40dd5e:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40dd65:	00 
  40dd66:	48 89 84 24 90 00 00 	mov    %rax,0x90(%rsp)
  40dd6d:	00 
  40dd6e:	48 8b 5c 24 70       	mov    0x70(%rsp),%rbx
  40dd73:	4c 8b 64 24 78       	mov    0x78(%rsp),%r12
  40dd78:	48 89 d8             	mov    %rbx,%rax
  40dd7b:	4c 01 e0             	add    %r12,%rax
  40dd7e:	74 09                	je     40dd89 <_Z6windowid+0xec9>
  40dd80:	48 85 db             	test   %rbx,%rbx
  40dd83:	0f 84 af 12 00 00    	je     40f038 <_Z6windowid+0x2178>
  40dd89:	4c 89 a4 24 80 01 00 	mov    %r12,0x180(%rsp)
  40dd90:	00 
  40dd91:	49 83 fc 0f          	cmp    $0xf,%r12
  40dd95:	0f 87 95 08 00 00    	ja     40e630 <_Z6windowid+0x1770>
  40dd9b:	49 83 fc 01          	cmp    $0x1,%r12
  40dd9f:	0f 85 4b 08 00 00    	jne    40e5f0 <_Z6windowid+0x1730>
  40dda5:	0f b6 03             	movzbl (%rbx),%eax
  40dda8:	88 84 24 a0 00 00 00 	mov    %al,0xa0(%rsp)
  40ddaf:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40ddb6:	00 
  40ddb7:	4c 89 a4 24 98 00 00 	mov    %r12,0x98(%rsp)
  40ddbe:	00 
  40ddbf:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40ddc4:	48 b8 ff ff ff ff ff 	movabs $0x3fffffffffffffff,%rax
  40ddcb:	ff ff 3f 
  40ddce:	48 2b 84 24 98 00 00 	sub    0x98(%rsp),%rax
  40ddd5:	00 
  40ddd6:	48 83 f8 05          	cmp    $0x5,%rax
  40ddda:	0f 86 62 12 00 00    	jbe    40f042 <_Z6windowid+0x2182>
  40dde0:	ba 06 00 00 00       	mov    $0x6,%edx
  40dde5:	be 80 30 41 00       	mov    $0x413080,%esi
  40ddea:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
  40ddf1:	00 
  40ddf2:	e8 f9 52 ff ff       	callq  4030f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@plt>
  40ddf7:	48 8b 8c 24 90 00 00 	mov    0x90(%rsp),%rcx
  40ddfe:	00 
  40ddff:	48 8d 9c 24 a0 00 00 	lea    0xa0(%rsp),%rbx
  40de06:	00 
  40de07:	4c 8b 84 24 98 00 00 	mov    0x98(%rsp),%r8
  40de0e:	00 
  40de0f:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
  40de16:	00 
  40de17:	48 39 d9             	cmp    %rbx,%rcx
  40de1a:	bf 0f 00 00 00       	mov    $0xf,%edi
  40de1f:	48 0f 45 bc 24 a0 00 	cmovne 0xa0(%rsp),%rdi
  40de26:	00 00 
  40de28:	49 8d 04 10          	lea    (%r8,%rdx,1),%rax
  40de2c:	48 8b b4 24 b0 00 00 	mov    0xb0(%rsp),%rsi
  40de33:	00 
  40de34:	48 39 f8             	cmp    %rdi,%rax
  40de37:	76 22                	jbe    40de5b <_Z6windowid+0xf9b>
  40de39:	48 8d 9c 24 c0 00 00 	lea    0xc0(%rsp),%rbx
  40de40:	00 
  40de41:	48 39 de             	cmp    %rbx,%rsi
  40de44:	bf 0f 00 00 00       	mov    $0xf,%edi
  40de49:	48 0f 45 bc 24 c0 00 	cmovne 0xc0(%rsp),%rdi
  40de50:	00 00 
  40de52:	48 39 f8             	cmp    %rdi,%rax
  40de55:	0f 86 cd 08 00 00    	jbe    40e728 <_Z6windowid+0x1868>
  40de5b:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
  40de62:	00 
  40de63:	e8 88 52 ff ff       	callq  4030f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@plt>
  40de68:	4c 89 bc 24 d0 00 00 	mov    %r15,0xd0(%rsp)
  40de6f:	00 
  40de70:	48 8d 50 10          	lea    0x10(%rax),%rdx
  40de74:	48 8b 08             	mov    (%rax),%rcx
  40de77:	48 39 d1             	cmp    %rdx,%rcx
  40de7a:	0f 84 70 08 00 00    	je     40e6f0 <_Z6windowid+0x1830>
  40de80:	48 89 8c 24 d0 00 00 	mov    %rcx,0xd0(%rsp)
  40de87:	00 
  40de88:	48 8b 48 10          	mov    0x10(%rax),%rcx
  40de8c:	48 89 8c 24 e0 00 00 	mov    %rcx,0xe0(%rsp)
  40de93:	00 
  40de94:	48 8b 48 08          	mov    0x8(%rax),%rcx
  40de98:	48 89 8c 24 d8 00 00 	mov    %rcx,0xd8(%rsp)
  40de9f:	00 
  40dea0:	48 89 10             	mov    %rdx,(%rax)
  40dea3:	c6 40 10 00          	movb   $0x0,0x10(%rax)
  40dea7:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
  40deae:	00 
  40deaf:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40deb6:	00 
  40deb7:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40debe:	00 
  40debf:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
  40dec6:	00 
  40dec7:	4c 39 f8             	cmp    %r15,%rax
  40deca:	0f 84 08 08 00 00    	je     40e6d8 <_Z6windowid+0x1818>
  40ded0:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40ded7:	00 
  40ded8:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  40dedf:	00 
  40dee0:	48 89 84 24 60 01 00 	mov    %rax,0x160(%rsp)
  40dee7:	00 
  40dee8:	48 8b 84 24 d8 00 00 	mov    0xd8(%rsp),%rax
  40deef:	00 
  40def0:	48 8d bc 24 70 01 00 	lea    0x170(%rsp),%rdi
  40def7:	00 
  40def8:	48 89 84 24 58 01 00 	mov    %rax,0x158(%rsp)
  40deff:	00 
  40df00:	4c 89 bc 24 d0 00 00 	mov    %r15,0xd0(%rsp)
  40df07:	00 
  40df08:	48 c7 84 24 d8 00 00 	movq   $0x0,0xd8(%rsp)
  40df0f:	00 00 00 00 00 
  40df14:	c6 84 24 e0 00 00 00 	movb   $0x0,0xe0(%rsp)
  40df1b:	00 
  40df1c:	e8 8f 51 ff ff       	callq  4030b0 <_ZNSt10filesystem7__cxx114path5_ListC1Ev@plt>
  40df21:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40df26:	e8 55 53 ff ff       	callq  403280 <_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@plt>
  40df2b:	48 8b 9c 24 f0 00 00 	mov    0xf0(%rsp),%rbx
  40df32:	00 
  40df33:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40df3a:	00 
  40df3b:	4c 8b a4 24 f8 00 00 	mov    0xf8(%rsp),%r12
  40df42:	00 
  40df43:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40df4a:	00 
  40df4b:	48 89 d8             	mov    %rbx,%rax
  40df4e:	4c 01 e0             	add    %r12,%rax
  40df51:	74 09                	je     40df5c <_Z6windowid+0x109c>
  40df53:	48 85 db             	test   %rbx,%rbx
  40df56:	0f 84 f0 10 00 00    	je     40f04c <_Z6windowid+0x218c>
  40df5c:	4c 89 64 24 68       	mov    %r12,0x68(%rsp)
  40df61:	49 83 fc 0f          	cmp    $0xf,%r12
  40df65:	0f 87 1d 07 00 00    	ja     40e688 <_Z6windowid+0x17c8>
  40df6b:	49 83 fc 01          	cmp    $0x1,%r12
  40df6f:	0f 85 9b 06 00 00    	jne    40e610 <_Z6windowid+0x1750>
  40df75:	0f b6 03             	movzbl (%rbx),%eax
  40df78:	88 84 24 90 01 00 00 	mov    %al,0x190(%rsp)
  40df7f:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40df86:	00 
  40df87:	4c 89 a4 24 88 01 00 	mov    %r12,0x188(%rsp)
  40df8e:	00 
  40df8f:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40df94:	48 8d b4 24 10 01 00 	lea    0x110(%rsp),%rsi
  40df9b:	00 
  40df9c:	48 8d bc 24 a0 01 00 	lea    0x1a0(%rsp),%rdi
  40dfa3:	00 
  40dfa4:	e8 b7 55 ff ff       	callq  403560 <_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_@plt>
  40dfa9:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
  40dfae:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40dfb5:	00 
  40dfb6:	e8 c5 50 ff ff       	callq  403080 <_ZNSt10filesystem7__cxx114pathdVERKS1_@plt>
  40dfbb:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40dfc2:	00 
  40dfc3:	e8 68 51 ff ff       	callq  403130 <_ZNSt10filesystem6statusERKNS_7__cxx114pathE@plt>
  40dfc8:	ff c0                	inc    %eax
  40dfca:	3c 01                	cmp    $0x1,%al
  40dfcc:	48 8b b4 24 a0 01 00 	mov    0x1a0(%rsp),%rsi
  40dfd3:	00 
  40dfd4:	0f 97 c0             	seta   %al
  40dfd7:	20 44 24 47          	and    %al,0x47(%rsp)
  40dfdb:	48 85 f6             	test   %rsi,%rsi
  40dfde:	74 0d                	je     40dfed <_Z6windowid+0x112d>
  40dfe0:	48 8d bc 24 a0 01 00 	lea    0x1a0(%rsp),%rdi
  40dfe7:	00 
  40dfe8:	e8 b3 50 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40dfed:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  40dff4:	00 
  40dff5:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40dffc:	00 
  40dffd:	48 39 c7             	cmp    %rax,%rdi
  40e000:	74 11                	je     40e013 <_Z6windowid+0x1153>
  40e002:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  40e009:	00 
  40e00a:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40e00e:	e8 ed 52 ff ff       	callq  403300 <_ZdlPvm@plt>
  40e013:	48 8b b4 24 70 01 00 	mov    0x170(%rsp),%rsi
  40e01a:	00 
  40e01b:	48 85 f6             	test   %rsi,%rsi
  40e01e:	74 0d                	je     40e02d <_Z6windowid+0x116d>
  40e020:	48 8d bc 24 70 01 00 	lea    0x170(%rsp),%rdi
  40e027:	00 
  40e028:	e8 73 50 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40e02d:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  40e034:	00 
  40e035:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40e03c:	00 
  40e03d:	48 39 c7             	cmp    %rax,%rdi
  40e040:	74 11                	je     40e053 <_Z6windowid+0x1193>
  40e042:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  40e049:	00 
  40e04a:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40e04e:	e8 ad 52 ff ff       	callq  403300 <_ZdlPvm@plt>
  40e053:	48 8b bc 24 d0 00 00 	mov    0xd0(%rsp),%rdi
  40e05a:	00 
  40e05b:	4c 39 ff             	cmp    %r15,%rdi
  40e05e:	74 11                	je     40e071 <_Z6windowid+0x11b1>
  40e060:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  40e067:	00 
  40e068:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40e06c:	e8 8f 52 ff ff       	callq  403300 <_ZdlPvm@plt>
  40e071:	48 8b bc 24 90 00 00 	mov    0x90(%rsp),%rdi
  40e078:	00 
  40e079:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40e080:	00 
  40e081:	48 39 c7             	cmp    %rax,%rdi
  40e084:	74 11                	je     40e097 <_Z6windowid+0x11d7>
  40e086:	48 8b 84 24 a0 00 00 	mov    0xa0(%rsp),%rax
  40e08d:	00 
  40e08e:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40e092:	e8 69 52 ff ff       	callq  403300 <_ZdlPvm@plt>
  40e097:	48 8b bc 24 b0 00 00 	mov    0xb0(%rsp),%rdi
  40e09e:	00 
  40e09f:	48 8d 84 24 c0 00 00 	lea    0xc0(%rsp),%rax
  40e0a6:	00 
  40e0a7:	48 39 c7             	cmp    %rax,%rdi
  40e0aa:	74 11                	je     40e0bd <_Z6windowid+0x11fd>
  40e0ac:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
  40e0b3:	00 
  40e0b4:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40e0b8:	e8 43 52 ff ff       	callq  403300 <_ZdlPvm@plt>
  40e0bd:	4c 39 74 24 38       	cmp    %r14,0x38(%rsp)
  40e0c2:	0f 84 b0 06 00 00    	je     40e778 <_Z6windowid+0x18b8>
  40e0c8:	49 83 fe 09          	cmp    $0x9,%r14
  40e0cc:	0f 86 84 0f 00 00    	jbe    40f056 <_Z6windowid+0x2196>
  40e0d2:	8b 44 24 48          	mov    0x48(%rsp),%eax
  40e0d6:	83 f8 63             	cmp    $0x63,%eax
  40e0d9:	0f 86 f7 09 00 00    	jbe    40ead6 <_Z6windowid+0x1c16>
  40e0df:	3d e7 03 00 00       	cmp    $0x3e7,%eax
  40e0e4:	0f 86 06 0a 00 00    	jbe    40eaf0 <_Z6windowid+0x1c30>
  40e0ea:	3d 0f 27 00 00       	cmp    $0x270f,%eax
  40e0ef:	0f 86 ee 09 00 00    	jbe    40eae3 <_Z6windowid+0x1c23>
  40e0f5:	4c 89 f2             	mov    %r14,%rdx
  40e0f8:	bb 01 00 00 00       	mov    $0x1,%ebx
  40e0fd:	eb 22                	jmp    40e121 <_Z6windowid+0x1261>
  40e0ff:	90                   	nop
  40e100:	83 fa 63             	cmp    $0x63,%edx
  40e103:	0f 86 ff 05 00 00    	jbe    40e708 <_Z6windowid+0x1848>
  40e109:	81 fa e7 03 00 00    	cmp    $0x3e7,%edx
  40e10f:	0f 86 03 06 00 00    	jbe    40e718 <_Z6windowid+0x1858>
  40e115:	81 fa 0f 27 00 00    	cmp    $0x270f,%edx
  40e11b:	0f 86 47 06 00 00    	jbe    40e768 <_Z6windowid+0x18a8>
  40e121:	48 89 d0             	mov    %rdx,%rax
  40e124:	48 89 d1             	mov    %rdx,%rcx
  40e127:	49 f7 e5             	mul    %r13
  40e12a:	89 d8                	mov    %ebx,%eax
  40e12c:	83 c3 04             	add    $0x4,%ebx
  40e12f:	48 c1 ea 0b          	shr    $0xb,%rdx
  40e133:	48 81 f9 9f 86 01 00 	cmp    $0x1869f,%rcx
  40e13a:	77 c4                	ja     40e100 <_Z6windowid+0x1240>
  40e13c:	49 ff c6             	inc    %r14
  40e13f:	e9 6c fb ff ff       	jmpq   40dcb0 <_Z6windowid+0xdf0>
  40e144:	4c 8b 6c 24 70       	mov    0x70(%rsp),%r13
  40e149:	4c 8b 64 24 78       	mov    0x78(%rsp),%r12
  40e14e:	4c 89 e8             	mov    %r13,%rax
  40e151:	4c 01 e0             	add    %r12,%rax
  40e154:	4c 89 bc 24 d0 00 00 	mov    %r15,0xd0(%rsp)
  40e15b:	00 
  40e15c:	74 09                	je     40e167 <_Z6windowid+0x12a7>
  40e15e:	4d 85 ed             	test   %r13,%r13
  40e161:	0f 84 85 0f 00 00    	je     40f0ec <_Z6windowid+0x222c>
  40e167:	4c 89 a4 24 80 01 00 	mov    %r12,0x180(%rsp)
  40e16e:	00 
  40e16f:	49 83 fc 0f          	cmp    $0xf,%r12
  40e173:	0f 87 81 0d 00 00    	ja     40eefa <_Z6windowid+0x203a>
  40e179:	49 83 fc 01          	cmp    $0x1,%r12
  40e17d:	0f 84 b5 0c 00 00    	je     40ee38 <_Z6windowid+0x1f78>
  40e183:	4d 85 e4             	test   %r12,%r12
  40e186:	0f 85 55 0e 00 00    	jne    40efe1 <_Z6windowid+0x2121>
  40e18c:	4c 89 f8             	mov    %r15,%rax
  40e18f:	4c 89 a4 24 d8 00 00 	mov    %r12,0xd8(%rsp)
  40e196:	00 
  40e197:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40e19c:	48 b8 ff ff ff ff ff 	movabs $0x3fffffffffffffff,%rax
  40e1a3:	ff ff 3f 
  40e1a6:	48 2b 84 24 d8 00 00 	sub    0xd8(%rsp),%rax
  40e1ad:	00 
  40e1ae:	48 83 f8 03          	cmp    $0x3,%rax
  40e1b2:	0f 86 1f 0e 00 00    	jbe    40efd7 <_Z6windowid+0x2117>
  40e1b8:	ba 04 00 00 00       	mov    $0x4,%edx
  40e1bd:	be ac 30 41 00       	mov    $0x4130ac,%esi
  40e1c2:	48 8d bc 24 d0 00 00 	lea    0xd0(%rsp),%rdi
  40e1c9:	00 
  40e1ca:	e8 21 4f ff ff       	callq  4030f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@plt>
  40e1cf:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40e1d6:	00 
  40e1d7:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40e1de:	00 
  40e1df:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
  40e1e6:	00 
  40e1e7:	4c 39 f8             	cmp    %r15,%rax
  40e1ea:	0f 84 6c 0d 00 00    	je     40ef5c <_Z6windowid+0x209c>
  40e1f0:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40e1f7:	00 
  40e1f8:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  40e1ff:	00 
  40e200:	48 89 84 24 90 01 00 	mov    %rax,0x190(%rsp)
  40e207:	00 
  40e208:	48 8b 84 24 d8 00 00 	mov    0xd8(%rsp),%rax
  40e20f:	00 
  40e210:	48 8d bc 24 a0 01 00 	lea    0x1a0(%rsp),%rdi
  40e217:	00 
  40e218:	48 89 84 24 88 01 00 	mov    %rax,0x188(%rsp)
  40e21f:	00 
  40e220:	4c 89 bc 24 d0 00 00 	mov    %r15,0xd0(%rsp)
  40e227:	00 
  40e228:	48 c7 84 24 d8 00 00 	movq   $0x0,0xd8(%rsp)
  40e22f:	00 00 00 00 00 
  40e234:	c6 84 24 e0 00 00 00 	movb   $0x0,0xe0(%rsp)
  40e23b:	00 
  40e23c:	e8 6f 4e ff ff       	callq  4030b0 <_ZNSt10filesystem7__cxx114path5_ListC1Ev@plt>
  40e241:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40e248:	00 
  40e249:	e8 32 50 ff ff       	callq  403280 <_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@plt>
  40e24e:	4c 8b ac 24 f0 00 00 	mov    0xf0(%rsp),%r13
  40e255:	00 
  40e256:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40e25d:	00 
  40e25e:	4c 8b a4 24 f8 00 00 	mov    0xf8(%rsp),%r12
  40e265:	00 
  40e266:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40e26d:	00 
  40e26e:	4c 89 e8             	mov    %r13,%rax
  40e271:	4c 01 e0             	add    %r12,%rax
  40e274:	74 09                	je     40e27f <_Z6windowid+0x13bf>
  40e276:	4d 85 ed             	test   %r13,%r13
  40e279:	0f 84 4e 0d 00 00    	je     40efcd <_Z6windowid+0x210d>
  40e27f:	4c 89 a4 24 b0 00 00 	mov    %r12,0xb0(%rsp)
  40e286:	00 
  40e287:	49 83 fc 0f          	cmp    $0xf,%r12
  40e28b:	0f 87 1a 0c 00 00    	ja     40eeab <_Z6windowid+0x1feb>
  40e291:	49 83 fc 01          	cmp    $0x1,%r12
  40e295:	0f 85 fa 0b 00 00    	jne    40ee95 <_Z6windowid+0x1fd5>
  40e29b:	41 0f b6 45 00       	movzbl 0x0(%r13),%eax
  40e2a0:	88 84 24 60 01 00 00 	mov    %al,0x160(%rsp)
  40e2a7:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40e2ae:	00 
  40e2af:	4c 89 a4 24 58 01 00 	mov    %r12,0x158(%rsp)
  40e2b6:	00 
  40e2b7:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40e2bc:	48 8d b4 24 10 01 00 	lea    0x110(%rsp),%rsi
  40e2c3:	00 
  40e2c4:	48 8d bc 24 70 01 00 	lea    0x170(%rsp),%rdi
  40e2cb:	00 
  40e2cc:	e8 8f 52 ff ff       	callq  403560 <_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_@plt>
  40e2d1:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40e2d6:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40e2dd:	00 
  40e2de:	e8 9d 4d ff ff       	callq  403080 <_ZNSt10filesystem7__cxx114pathdVERKS1_@plt>
  40e2e3:	48 8b b4 24 a0 01 00 	mov    0x1a0(%rsp),%rsi
  40e2ea:	00 
  40e2eb:	48 85 f6             	test   %rsi,%rsi
  40e2ee:	74 0d                	je     40e2fd <_Z6windowid+0x143d>
  40e2f0:	48 8d bc 24 a0 01 00 	lea    0x1a0(%rsp),%rdi
  40e2f7:	00 
  40e2f8:	e8 a3 4d ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40e2fd:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  40e304:	00 
  40e305:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40e30c:	00 
  40e30d:	48 39 c7             	cmp    %rax,%rdi
  40e310:	74 11                	je     40e323 <_Z6windowid+0x1463>
  40e312:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  40e319:	00 
  40e31a:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40e31e:	e8 dd 4f ff ff       	callq  403300 <_ZdlPvm@plt>
  40e323:	48 8b bc 24 d0 00 00 	mov    0xd0(%rsp),%rdi
  40e32a:	00 
  40e32b:	4c 39 ff             	cmp    %r15,%rdi
  40e32e:	74 11                	je     40e341 <_Z6windowid+0x1481>
  40e330:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  40e337:	00 
  40e338:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40e33c:	e8 bf 4f ff ff       	callq  403300 <_ZdlPvm@plt>
  40e341:	48 8d bc 24 78 02 00 	lea    0x278(%rsp),%rdi
  40e348:	00 
  40e349:	4c 8b a4 24 50 01 00 	mov    0x150(%rsp),%r12
  40e350:	00 
  40e351:	e8 7a 4d ff ff       	callq  4030d0 <_ZNSt8ios_baseC2Ev@plt>
  40e356:	31 d2                	xor    %edx,%edx
  40e358:	66 89 94 24 58 03 00 	mov    %dx,0x358(%rsp)
  40e35f:	00 
  40e360:	48 8b 05 c1 88 00 00 	mov    0x88c1(%rip),%rax        # 416c28 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x8>
  40e367:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40e36b:	c5 fd 7f 84 24 60 03 	vmovdqa %ymm0,0x360(%rsp)
  40e372:	00 00 
  40e374:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40e37b:	00 
  40e37c:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40e383:	00 
  40e384:	48 03 78 e8          	add    -0x18(%rax),%rdi
  40e388:	48 8b 05 a1 88 00 00 	mov    0x88a1(%rip),%rax        # 416c30 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  40e38f:	31 f6                	xor    %esi,%esi
  40e391:	48 c7 84 24 78 02 00 	movq   $0x416b90,0x278(%rsp)
  40e398:	00 90 6b 41 00 
  40e39d:	48 c7 84 24 50 03 00 	movq   $0x0,0x350(%rsp)
  40e3a4:	00 00 00 00 00 
  40e3a9:	48 89 07             	mov    %rax,(%rdi)
  40e3ac:	c5 f8 77             	vzeroupper 
  40e3af:	e8 fc 4f ff ff       	callq  4033b0 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@plt>
  40e3b4:	48 8d bc 24 88 01 00 	lea    0x188(%rsp),%rdi
  40e3bb:	00 
  40e3bc:	48 c7 84 24 80 01 00 	movq   $0x416d28,0x180(%rsp)
  40e3c3:	00 28 6d 41 00 
  40e3c8:	48 c7 84 24 78 02 00 	movq   $0x416d50,0x278(%rsp)
  40e3cf:	00 50 6d 41 00 
  40e3d4:	e8 47 4f ff ff       	callq  403320 <_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev@plt>
  40e3d9:	48 8d b4 24 88 01 00 	lea    0x188(%rsp),%rsi
  40e3e0:	00 
  40e3e1:	48 8d bc 24 78 02 00 	lea    0x278(%rsp),%rdi
  40e3e8:	00 
  40e3e9:	e8 c2 4f ff ff       	callq  4033b0 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@plt>
  40e3ee:	ba 10 00 00 00       	mov    $0x10,%edx
  40e3f3:	4c 89 e6             	mov    %r12,%rsi
  40e3f6:	48 8d bc 24 88 01 00 	lea    0x188(%rsp),%rdi
  40e3fd:	00 
  40e3fe:	e8 ad 4e ff ff       	callq  4032b0 <_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode@plt>
  40e403:	48 8b 94 24 80 01 00 	mov    0x180(%rsp),%rdx
  40e40a:	00 
  40e40b:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40e412:	00 
  40e413:	48 03 7a e8          	add    -0x18(%rdx),%rdi
  40e417:	48 85 c0             	test   %rax,%rax
  40e41a:	0f 84 2c 0b 00 00    	je     40ef4c <_Z6windowid+0x208c>
  40e420:	31 f6                	xor    %esi,%esi
  40e422:	e8 a9 50 ff ff       	callq  4034d0 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt>
  40e427:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40e42b:	48 8d b4 24 d0 00 00 	lea    0xd0(%rsp),%rsi
  40e432:	00 
  40e433:	bf 01 00 00 00       	mov    $0x1,%edi
  40e438:	c5 f9 7f 84 24 d0 00 	vmovdqa %xmm0,0xd0(%rsp)
  40e43f:	00 00 
  40e441:	e8 7a 4e ff ff       	callq  4032c0 <clock_gettime@plt>
  40e446:	48 69 94 24 d0 00 00 	imul   $0x3b9aca00,0xd0(%rsp),%rdx
  40e44d:	00 00 ca 9a 3b 
  40e452:	48 8b 84 24 d8 00 00 	mov    0xd8(%rsp),%rax
  40e459:	00 
  40e45a:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40e461:	00 
  40e462:	48 8d b4 02 80 b2 e6 	lea    0xee6b280(%rdx,%rax,1),%rsi
  40e469:	0e 
  40e46a:	e8 81 4d ff ff       	callq  4031f0 <_ZNSo9_M_insertIyEERSoT_@plt>
  40e46f:	c5 f9 6f 7c 24 10    	vmovdqa 0x10(%rsp),%xmm7
  40e475:	48 8d bc 24 88 01 00 	lea    0x188(%rsp),%rdi
  40e47c:	00 
  40e47d:	48 c7 84 24 78 02 00 	movq   $0x416d50,0x278(%rsp)
  40e484:	00 50 6d 41 00 
  40e489:	c5 f9 7f bc 24 80 01 	vmovdqa %xmm7,0x180(%rsp)
  40e490:	00 00 
  40e492:	e8 d9 4b ff ff       	callq  403070 <_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv@plt>
  40e497:	48 8d bc 24 f0 01 00 	lea    0x1f0(%rsp),%rdi
  40e49e:	00 
  40e49f:	e8 9c 50 ff ff       	callq  403540 <_ZNSt12__basic_fileIcED1Ev@plt>
  40e4a4:	48 8d bc 24 c0 01 00 	lea    0x1c0(%rsp),%rdi
  40e4ab:	00 
  40e4ac:	48 c7 84 24 88 01 00 	movq   $0x416bb0,0x188(%rsp)
  40e4b3:	00 b0 6b 41 00 
  40e4b8:	e8 23 4f ff ff       	callq  4033e0 <_ZNSt6localeD1Ev@plt>
  40e4bd:	48 8b 05 64 87 00 00 	mov    0x8764(%rip),%rax        # 416c28 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x8>
  40e4c4:	48 8b 0d 65 87 00 00 	mov    0x8765(%rip),%rcx        # 416c30 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  40e4cb:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40e4d2:	00 
  40e4d3:	48 8b 40 e8          	mov    -0x18(%rax),%rax
  40e4d7:	48 8d bc 24 78 02 00 	lea    0x278(%rsp),%rdi
  40e4de:	00 
  40e4df:	48 89 8c 04 80 01 00 	mov    %rcx,0x180(%rsp,%rax,1)
  40e4e6:	00 
  40e4e7:	48 c7 84 24 78 02 00 	movq   $0x416b90,0x278(%rsp)
  40e4ee:	00 90 6b 41 00 
  40e4f3:	e8 08 4c ff ff       	callq  403100 <_ZNSt8ios_baseD2Ev@plt>
  40e4f8:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40e4fd:	48 8d b4 24 20 01 00 	lea    0x120(%rsp),%rsi
  40e504:	00 
  40e505:	e8 c6 4c ff ff       	callq  4031d0 <_ZNSt10filesystem6renameERKNS_7__cxx114pathES3_@plt>
  40e50a:	48 8b b4 24 70 01 00 	mov    0x170(%rsp),%rsi
  40e511:	00 
  40e512:	48 85 f6             	test   %rsi,%rsi
  40e515:	74 0d                	je     40e524 <_Z6windowid+0x1664>
  40e517:	48 8d bc 24 70 01 00 	lea    0x170(%rsp),%rdi
  40e51e:	00 
  40e51f:	e8 7c 4b ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40e524:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  40e52b:	00 
  40e52c:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40e533:	00 
  40e534:	48 39 c7             	cmp    %rax,%rdi
  40e537:	74 11                	je     40e54a <_Z6windowid+0x168a>
  40e539:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  40e540:	00 
  40e541:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40e545:	e8 b6 4d ff ff       	callq  403300 <_ZdlPvm@plt>
  40e54a:	48 8d bc 24 20 01 00 	lea    0x120(%rsp),%rdi
  40e551:	00 
  40e552:	e8 d9 4b ff ff       	callq  403130 <_ZNSt10filesystem6statusERKNS_7__cxx114pathE@plt>
  40e557:	ff c0                	inc    %eax
  40e559:	3c 01                	cmp    $0x1,%al
  40e55b:	0f 87 a7 02 00 00    	ja     40e808 <_Z6windowid+0x1948>
  40e561:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40e565:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40e56c:	00 
  40e56d:	bf 01 00 00 00       	mov    $0x1,%edi
  40e572:	c5 f9 7f 84 24 80 01 	vmovdqa %xmm0,0x180(%rsp)
  40e579:	00 00 
  40e57b:	e8 40 4d ff ff       	callq  4032c0 <clock_gettime@plt>
  40e580:	48 69 84 24 80 01 00 	imul   $0x3b9aca00,0x180(%rsp),%rax
  40e587:	00 00 ca 9a 3b 
  40e58c:	48 03 84 24 88 01 00 	add    0x188(%rsp),%rax
  40e593:	00 
  40e594:	48 39 44 24 30       	cmp    %rax,0x30(%rsp)
  40e599:	0f 82 50 58 ff ff    	jb     403def <_Z6windowid.cold+0x75e>
  40e59f:	48 c7 84 24 80 01 00 	movq   $0x0,0x180(%rsp)
  40e5a6:	00 00 00 00 00 
  40e5ab:	48 c7 84 24 88 01 00 	movq   $0x1e8480,0x188(%rsp)
  40e5b2:	00 80 84 1e 00 
  40e5b7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40e5be:	00 00 
  40e5c0:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40e5c7:	00 
  40e5c8:	48 89 f7             	mov    %rsi,%rdi
  40e5cb:	e8 10 4b ff ff       	callq  4030e0 <nanosleep@plt>
  40e5d0:	83 f8 ff             	cmp    $0xffffffff,%eax
  40e5d3:	0f 85 71 ff ff ff    	jne    40e54a <_Z6windowid+0x168a>
  40e5d9:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40e5de:	83 38 04             	cmpl   $0x4,(%rax)
  40e5e1:	74 dd                	je     40e5c0 <_Z6windowid+0x1700>
  40e5e3:	e9 62 ff ff ff       	jmpq   40e54a <_Z6windowid+0x168a>
  40e5e8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40e5ef:	00 
  40e5f0:	4d 85 e4             	test   %r12,%r12
  40e5f3:	0f 85 67 0a 00 00    	jne    40f060 <_Z6windowid+0x21a0>
  40e5f9:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40e600:	00 
  40e601:	e9 b1 f7 ff ff       	jmpq   40ddb7 <_Z6windowid+0xef7>
  40e606:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40e60d:	00 00 00 
  40e610:	4d 85 e4             	test   %r12,%r12
  40e613:	0f 85 54 0a 00 00    	jne    40f06d <_Z6windowid+0x21ad>
  40e619:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40e620:	00 
  40e621:	e9 61 f9 ff ff       	jmpq   40df87 <_Z6windowid+0x10c7>
  40e626:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40e62d:	00 00 00 
  40e630:	31 d2                	xor    %edx,%edx
  40e632:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40e639:	00 
  40e63a:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
  40e641:	00 
  40e642:	e8 c9 4e ff ff       	callq  403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40e647:	48 89 84 24 90 00 00 	mov    %rax,0x90(%rsp)
  40e64e:	00 
  40e64f:	48 89 c7             	mov    %rax,%rdi
  40e652:	48 8b 84 24 80 01 00 	mov    0x180(%rsp),%rax
  40e659:	00 
  40e65a:	48 89 84 24 a0 00 00 	mov    %rax,0xa0(%rsp)
  40e661:	00 
  40e662:	4c 89 e2             	mov    %r12,%rdx
  40e665:	48 89 de             	mov    %rbx,%rsi
  40e668:	e8 23 4c ff ff       	callq  403290 <memcpy@plt>
  40e66d:	4c 8b a4 24 80 01 00 	mov    0x180(%rsp),%r12
  40e674:	00 
  40e675:	48 8b 84 24 90 00 00 	mov    0x90(%rsp),%rax
  40e67c:	00 
  40e67d:	e9 35 f7 ff ff       	jmpq   40ddb7 <_Z6windowid+0xef7>
  40e682:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40e688:	31 d2                	xor    %edx,%edx
  40e68a:	48 8d 74 24 68       	lea    0x68(%rsp),%rsi
  40e68f:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40e696:	00 
  40e697:	e8 74 4e ff ff       	callq  403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40e69c:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40e6a3:	00 
  40e6a4:	48 89 c7             	mov    %rax,%rdi
  40e6a7:	48 8b 44 24 68       	mov    0x68(%rsp),%rax
  40e6ac:	48 89 84 24 90 01 00 	mov    %rax,0x190(%rsp)
  40e6b3:	00 
  40e6b4:	4c 89 e2             	mov    %r12,%rdx
  40e6b7:	48 89 de             	mov    %rbx,%rsi
  40e6ba:	e8 d1 4b ff ff       	callq  403290 <memcpy@plt>
  40e6bf:	4c 8b 64 24 68       	mov    0x68(%rsp),%r12
  40e6c4:	48 8b 84 24 80 01 00 	mov    0x180(%rsp),%rax
  40e6cb:	00 
  40e6cc:	e9 b6 f8 ff ff       	jmpq   40df87 <_Z6windowid+0x10c7>
  40e6d1:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40e6d8:	c5 f9 6f 9c 24 e0 00 	vmovdqa 0xe0(%rsp),%xmm3
  40e6df:	00 00 
  40e6e1:	c5 f9 7f 9c 24 60 01 	vmovdqa %xmm3,0x160(%rsp)
  40e6e8:	00 00 
  40e6ea:	e9 f9 f7 ff ff       	jmpq   40dee8 <_Z6windowid+0x1028>
  40e6ef:	90                   	nop
  40e6f0:	c5 fa 6f 60 10       	vmovdqu 0x10(%rax),%xmm4
  40e6f5:	c5 f9 7f a4 24 e0 00 	vmovdqa %xmm4,0xe0(%rsp)
  40e6fc:	00 00 
  40e6fe:	e9 91 f7 ff ff       	jmpq   40de94 <_Z6windowid+0xfd4>
  40e703:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40e708:	8d 58 05             	lea    0x5(%rax),%ebx
  40e70b:	49 ff c6             	inc    %r14
  40e70e:	e9 9d f5 ff ff       	jmpq   40dcb0 <_Z6windowid+0xdf0>
  40e713:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40e718:	8d 58 06             	lea    0x6(%rax),%ebx
  40e71b:	49 ff c6             	inc    %r14
  40e71e:	e9 8d f5 ff ff       	jmpq   40dcb0 <_Z6windowid+0xdf0>
  40e723:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40e728:	31 d2                	xor    %edx,%edx
  40e72a:	31 f6                	xor    %esi,%esi
  40e72c:	48 8d bc 24 b0 00 00 	lea    0xb0(%rsp),%rdi
  40e733:	00 
  40e734:	e8 27 4d ff ff       	callq  403460 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@plt>
  40e739:	4c 89 bc 24 d0 00 00 	mov    %r15,0xd0(%rsp)
  40e740:	00 
  40e741:	48 8d 50 10          	lea    0x10(%rax),%rdx
  40e745:	48 8b 08             	mov    (%rax),%rcx
  40e748:	48 39 d1             	cmp    %rdx,%rcx
  40e74b:	0f 85 2f f7 ff ff    	jne    40de80 <_Z6windowid+0xfc0>
  40e751:	c5 fa 6f 68 10       	vmovdqu 0x10(%rax),%xmm5
  40e756:	c5 f9 7f ac 24 e0 00 	vmovdqa %xmm5,0xe0(%rsp)
  40e75d:	00 00 
  40e75f:	e9 30 f7 ff ff       	jmpq   40de94 <_Z6windowid+0xfd4>
  40e764:	0f 1f 40 00          	nopl   0x0(%rax)
  40e768:	8d 58 07             	lea    0x7(%rax),%ebx
  40e76b:	49 ff c6             	inc    %r14
  40e76e:	e9 3d f5 ff ff       	jmpq   40dcb0 <_Z6windowid+0xdf0>
  40e773:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40e778:	80 7c 24 47 00       	cmpb   $0x0,0x47(%rsp)
  40e77d:	0f 85 c1 f9 ff ff    	jne    40e144 <_Z6windowid+0x1284>
  40e783:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40e787:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40e78e:	00 
  40e78f:	bf 01 00 00 00       	mov    $0x1,%edi
  40e794:	c5 f9 7f 84 24 80 01 	vmovdqa %xmm0,0x180(%rsp)
  40e79b:	00 00 
  40e79d:	e8 1e 4b ff ff       	callq  4032c0 <clock_gettime@plt>
  40e7a2:	48 69 84 24 80 01 00 	imul   $0x3b9aca00,0x180(%rsp),%rax
  40e7a9:	00 00 ca 9a 3b 
  40e7ae:	48 03 84 24 88 01 00 	add    0x188(%rsp),%rax
  40e7b5:	00 
  40e7b6:	48 39 44 24 30       	cmp    %rax,0x30(%rsp)
  40e7bb:	0f 82 dc 54 ff ff    	jb     403c9d <_Z6windowid.cold+0x60c>
  40e7c1:	48 c7 84 24 80 01 00 	movq   $0x0,0x180(%rsp)
  40e7c8:	00 00 00 00 00 
  40e7cd:	48 c7 84 24 88 01 00 	movq   $0x1e8480,0x188(%rsp)
  40e7d4:	00 80 84 1e 00 
  40e7d9:	eb 13                	jmp    40e7ee <_Z6windowid+0x192e>
  40e7db:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40e7e0:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40e7e5:	83 38 04             	cmpl   $0x4,(%rax)
  40e7e8:	0f 85 9a f4 ff ff    	jne    40dc88 <_Z6windowid+0xdc8>
  40e7ee:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40e7f5:	00 
  40e7f6:	48 89 f7             	mov    %rsi,%rdi
  40e7f9:	e8 e2 48 ff ff       	callq  4030e0 <nanosleep@plt>
  40e7fe:	83 f8 ff             	cmp    $0xffffffff,%eax
  40e801:	74 dd                	je     40e7e0 <_Z6windowid+0x1920>
  40e803:	e9 80 f4 ff ff       	jmpq   40dc88 <_Z6windowid+0xdc8>
  40e808:	48 8d bc 24 80 02 00 	lea    0x280(%rsp),%rdi
  40e80f:	00 
  40e810:	4c 8b ac 24 20 01 00 	mov    0x120(%rsp),%r13
  40e817:	00 
  40e818:	e8 b3 48 ff ff       	callq  4030d0 <_ZNSt8ios_baseC2Ev@plt>
  40e81d:	31 c0                	xor    %eax,%eax
  40e81f:	66 89 84 24 60 03 00 	mov    %ax,0x360(%rsp)
  40e826:	00 
  40e827:	48 8b 1d 4a 85 00 00 	mov    0x854a(%rip),%rbx        # 416d78 <_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x8>
  40e82e:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40e832:	c5 fe 7f 84 24 68 03 	vmovdqu %ymm0,0x368(%rsp)
  40e839:	00 00 
  40e83b:	48 8b 43 e8          	mov    -0x18(%rbx),%rax
  40e83f:	4c 8b 25 3a 85 00 00 	mov    0x853a(%rip),%r12        # 416d80 <_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  40e846:	48 c7 84 24 80 02 00 	movq   $0x416b90,0x280(%rsp)
  40e84d:	00 90 6b 41 00 
  40e852:	48 c7 84 24 58 03 00 	movq   $0x0,0x358(%rsp)
  40e859:	00 00 00 00 00 
  40e85e:	48 89 9c 24 80 01 00 	mov    %rbx,0x180(%rsp)
  40e865:	00 
  40e866:	4c 89 a4 04 80 01 00 	mov    %r12,0x180(%rsp,%rax,1)
  40e86d:	00 
  40e86e:	48 c7 84 24 88 01 00 	movq   $0x0,0x188(%rsp)
  40e875:	00 00 00 00 00 
  40e87a:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40e881:	00 
  40e882:	31 f6                	xor    %esi,%esi
  40e884:	48 03 7b e8          	add    -0x18(%rbx),%rdi
  40e888:	c5 f8 77             	vzeroupper 
  40e88b:	e8 20 4b ff ff       	callq  4033b0 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@plt>
  40e890:	48 8d bc 24 90 01 00 	lea    0x190(%rsp),%rdi
  40e897:	00 
  40e898:	48 c7 84 24 80 01 00 	movq   $0x416c58,0x180(%rsp)
  40e89f:	00 58 6c 41 00 
  40e8a4:	48 c7 84 24 80 02 00 	movq   $0x416c80,0x280(%rsp)
  40e8ab:	00 80 6c 41 00 
  40e8b0:	e8 6b 4a ff ff       	callq  403320 <_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev@plt>
  40e8b5:	48 8d b4 24 90 01 00 	lea    0x190(%rsp),%rsi
  40e8bc:	00 
  40e8bd:	48 8d bc 24 80 02 00 	lea    0x280(%rsp),%rdi
  40e8c4:	00 
  40e8c5:	e8 e6 4a ff ff       	callq  4033b0 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@plt>
  40e8ca:	ba 08 00 00 00       	mov    $0x8,%edx
  40e8cf:	4c 89 ee             	mov    %r13,%rsi
  40e8d2:	48 8d bc 24 90 01 00 	lea    0x190(%rsp),%rdi
  40e8d9:	00 
  40e8da:	e8 d1 49 ff ff       	callq  4032b0 <_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode@plt>
  40e8df:	48 8b 94 24 80 01 00 	mov    0x180(%rsp),%rdx
  40e8e6:	00 
  40e8e7:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40e8ee:	00 
  40e8ef:	48 03 7a e8          	add    -0x18(%rdx),%rdi
  40e8f3:	48 85 c0             	test   %rax,%rax
  40e8f6:	0f 84 2c 05 00 00    	je     40ee28 <_Z6windowid+0x1f68>
  40e8fc:	31 f6                	xor    %esi,%esi
  40e8fe:	e8 cd 4b ff ff       	callq  4034d0 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt>
  40e903:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
  40e908:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40e90f:	00 
  40e910:	e8 7b 48 ff ff       	callq  403190 <_ZNSi10_M_extractImEERSiRT_@plt>
  40e915:	48 8d bc 24 90 01 00 	lea    0x190(%rsp),%rdi
  40e91c:	00 
  40e91d:	48 c7 84 24 80 01 00 	movq   $0x416c58,0x180(%rsp)
  40e924:	00 58 6c 41 00 
  40e929:	48 c7 84 24 80 02 00 	movq   $0x416c80,0x280(%rsp)
  40e930:	00 80 6c 41 00 
  40e935:	48 c7 84 24 90 01 00 	movq   $0x416ca0,0x190(%rsp)
  40e93c:	00 a0 6c 41 00 
  40e941:	e8 2a 47 ff ff       	callq  403070 <_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv@plt>
  40e946:	48 8d bc 24 f8 01 00 	lea    0x1f8(%rsp),%rdi
  40e94d:	00 
  40e94e:	e8 ed 4b ff ff       	callq  403540 <_ZNSt12__basic_fileIcED1Ev@plt>
  40e953:	48 8d bc 24 c8 01 00 	lea    0x1c8(%rsp),%rdi
  40e95a:	00 
  40e95b:	48 c7 84 24 90 01 00 	movq   $0x416bb0,0x190(%rsp)
  40e962:	00 b0 6b 41 00 
  40e967:	e8 74 4a ff ff       	callq  4033e0 <_ZNSt6localeD1Ev@plt>
  40e96c:	48 8b 43 e8          	mov    -0x18(%rbx),%rax
  40e970:	48 8d bc 24 80 02 00 	lea    0x280(%rsp),%rdi
  40e977:	00 
  40e978:	48 89 9c 24 80 01 00 	mov    %rbx,0x180(%rsp)
  40e97f:	00 
  40e980:	4c 89 a4 04 80 01 00 	mov    %r12,0x180(%rsp,%rax,1)
  40e987:	00 
  40e988:	48 c7 84 24 88 01 00 	movq   $0x0,0x188(%rsp)
  40e98f:	00 00 00 00 00 
  40e994:	48 c7 84 24 80 02 00 	movq   $0x416b90,0x280(%rsp)
  40e99b:	00 90 6b 41 00 
  40e9a0:	e8 5b 47 ff ff       	callq  403100 <_ZNSt8ios_baseD2Ev@plt>
  40e9a5:	0f 1f 00             	nopl   (%rax)
  40e9a8:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40e9ac:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40e9b3:	00 
  40e9b4:	bf 01 00 00 00       	mov    $0x1,%edi
  40e9b9:	c5 f9 7f 84 24 80 01 	vmovdqa %xmm0,0x180(%rsp)
  40e9c0:	00 00 
  40e9c2:	e8 f9 48 ff ff       	callq  4032c0 <clock_gettime@plt>
  40e9c7:	48 69 84 24 80 01 00 	imul   $0x3b9aca00,0x180(%rsp),%rax
  40e9ce:	00 00 ca 9a 3b 
  40e9d3:	4c 8b a4 24 50 01 00 	mov    0x150(%rsp),%r12
  40e9da:	00 
  40e9db:	48 03 84 24 88 01 00 	add    0x188(%rsp),%rax
  40e9e2:	00 
  40e9e3:	49 39 c4             	cmp    %rax,%r12
  40e9e6:	76 39                	jbe    40ea21 <_Z6windowid+0x1b61>
  40e9e8:	48 c7 84 24 80 01 00 	movq   $0x0,0x180(%rsp)
  40e9ef:	00 00 00 00 00 
  40e9f4:	48 c7 84 24 88 01 00 	movq   $0x4e20,0x188(%rsp)
  40e9fb:	00 20 4e 00 00 
  40ea00:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40ea07:	00 
  40ea08:	48 89 f7             	mov    %rsi,%rdi
  40ea0b:	e8 d0 46 ff ff       	callq  4030e0 <nanosleep@plt>
  40ea10:	83 f8 ff             	cmp    $0xffffffff,%eax
  40ea13:	75 93                	jne    40e9a8 <_Z6windowid+0x1ae8>
  40ea15:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40ea1a:	83 38 04             	cmpl   $0x4,(%rax)
  40ea1d:	74 e1                	je     40ea00 <_Z6windowid+0x1b40>
  40ea1f:	eb 87                	jmp    40e9a8 <_Z6windowid+0x1ae8>
  40ea21:	48 8b b4 24 40 01 00 	mov    0x140(%rsp),%rsi
  40ea28:	00 
  40ea29:	48 85 f6             	test   %rsi,%rsi
  40ea2c:	74 0d                	je     40ea3b <_Z6windowid+0x1b7b>
  40ea2e:	48 8d bc 24 40 01 00 	lea    0x140(%rsp),%rdi
  40ea35:	00 
  40ea36:	e8 65 46 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40ea3b:	48 8b bc 24 20 01 00 	mov    0x120(%rsp),%rdi
  40ea42:	00 
  40ea43:	48 8d 84 24 30 01 00 	lea    0x130(%rsp),%rax
  40ea4a:	00 
  40ea4b:	48 39 c7             	cmp    %rax,%rdi
  40ea4e:	74 11                	je     40ea61 <_Z6windowid+0x1ba1>
  40ea50:	48 8b 84 24 30 01 00 	mov    0x130(%rsp),%rax
  40ea57:	00 
  40ea58:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40ea5c:	e8 9f 48 ff ff       	callq  403300 <_ZdlPvm@plt>
  40ea61:	48 8b 7c 24 70       	mov    0x70(%rsp),%rdi
  40ea66:	48 8d 84 24 80 00 00 	lea    0x80(%rsp),%rax
  40ea6d:	00 
  40ea6e:	48 39 c7             	cmp    %rax,%rdi
  40ea71:	74 11                	je     40ea84 <_Z6windowid+0x1bc4>
  40ea73:	48 8b 84 24 80 00 00 	mov    0x80(%rsp),%rax
  40ea7a:	00 
  40ea7b:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40ea7f:	e8 7c 48 ff ff       	callq  403300 <_ZdlPvm@plt>
  40ea84:	48 8b b4 24 10 01 00 	mov    0x110(%rsp),%rsi
  40ea8b:	00 
  40ea8c:	48 85 f6             	test   %rsi,%rsi
  40ea8f:	74 0d                	je     40ea9e <_Z6windowid+0x1bde>
  40ea91:	48 8d bc 24 10 01 00 	lea    0x110(%rsp),%rdi
  40ea98:	00 
  40ea99:	e8 02 46 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40ea9e:	48 8b bc 24 f0 00 00 	mov    0xf0(%rsp),%rdi
  40eaa5:	00 
  40eaa6:	48 8d 84 24 00 01 00 	lea    0x100(%rsp),%rax
  40eaad:	00 
  40eaae:	48 39 c7             	cmp    %rax,%rdi
  40eab1:	74 11                	je     40eac4 <_Z6windowid+0x1c04>
  40eab3:	48 8b 84 24 00 01 00 	mov    0x100(%rsp),%rax
  40eaba:	00 
  40eabb:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40eabf:	e8 3c 48 ff ff       	callq  403300 <_ZdlPvm@plt>
  40eac4:	48 8d 65 d8          	lea    -0x28(%rbp),%rsp
  40eac8:	5b                   	pop    %rbx
  40eac9:	4c 89 e0             	mov    %r12,%rax
  40eacc:	41 5c                	pop    %r12
  40eace:	41 5d                	pop    %r13
  40ead0:	41 5e                	pop    %r14
  40ead2:	41 5f                	pop    %r15
  40ead4:	5d                   	pop    %rbp
  40ead5:	c3                   	retq   
  40ead6:	bb 02 00 00 00       	mov    $0x2,%ebx
  40eadb:	49 ff c6             	inc    %r14
  40eade:	e9 cd f1 ff ff       	jmpq   40dcb0 <_Z6windowid+0xdf0>
  40eae3:	bb 04 00 00 00       	mov    $0x4,%ebx
  40eae8:	49 ff c6             	inc    %r14
  40eaeb:	e9 c0 f1 ff ff       	jmpq   40dcb0 <_Z6windowid+0xdf0>
  40eaf0:	bb 03 00 00 00       	mov    $0x3,%ebx
  40eaf5:	49 ff c6             	inc    %r14
  40eaf8:	e9 b3 f1 ff ff       	jmpq   40dcb0 <_Z6windowid+0xdf0>
  40eafd:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40eb01:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40eb08:	00 
  40eb09:	bf 01 00 00 00       	mov    $0x1,%edi
  40eb0e:	c5 f9 7f 84 24 80 01 	vmovdqa %xmm0,0x180(%rsp)
  40eb15:	00 00 
  40eb17:	e8 a4 47 ff ff       	callq  4032c0 <clock_gettime@plt>
  40eb1c:	4c 69 a4 24 80 01 00 	imul   $0x3b9aca00,0x180(%rsp),%r12
  40eb23:	00 00 ca 9a 3b 
  40eb28:	4c 03 a4 24 88 01 00 	add    0x188(%rsp),%r12
  40eb2f:	00 
  40eb30:	eb 92                	jmp    40eac4 <_Z6windowid+0x1c04>
  40eb32:	4d 85 e4             	test   %r12,%r12
  40eb35:	0f 85 3f 05 00 00    	jne    40f07a <_Z6windowid+0x21ba>
  40eb3b:	48 8d 84 24 30 01 00 	lea    0x130(%rsp),%rax
  40eb42:	00 
  40eb43:	e9 37 f0 ff ff       	jmpq   40db7f <_Z6windowid+0xcbf>
  40eb48:	31 d2                	xor    %edx,%edx
  40eb4a:	48 8d b4 24 d0 00 00 	lea    0xd0(%rsp),%rsi
  40eb51:	00 
  40eb52:	48 8d bc 24 20 01 00 	lea    0x120(%rsp),%rdi
  40eb59:	00 
  40eb5a:	e8 b1 49 ff ff       	callq  403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40eb5f:	48 89 84 24 20 01 00 	mov    %rax,0x120(%rsp)
  40eb66:	00 
  40eb67:	48 89 c7             	mov    %rax,%rdi
  40eb6a:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
  40eb71:	00 
  40eb72:	48 89 84 24 30 01 00 	mov    %rax,0x130(%rsp)
  40eb79:	00 
  40eb7a:	4c 89 e2             	mov    %r12,%rdx
  40eb7d:	4c 89 ee             	mov    %r13,%rsi
  40eb80:	e8 0b 47 ff ff       	callq  403290 <memcpy@plt>
  40eb85:	4c 8b a4 24 d0 00 00 	mov    0xd0(%rsp),%r12
  40eb8c:	00 
  40eb8d:	48 8b 84 24 20 01 00 	mov    0x120(%rsp),%rax
  40eb94:	00 
  40eb95:	e9 e5 ef ff ff       	jmpq   40db7f <_Z6windowid+0xcbf>
  40eb9a:	4d 85 e4             	test   %r12,%r12
  40eb9d:	0f 85 e4 04 00 00    	jne    40f087 <_Z6windowid+0x21c7>
  40eba3:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40ebaa:	00 
  40ebab:	e9 a2 ee ff ff       	jmpq   40da52 <_Z6windowid+0xb92>
  40ebb0:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
  40ebb5:	31 d2                	xor    %edx,%edx
  40ebb7:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40ebbe:	00 
  40ebbf:	e8 4c 49 ff ff       	callq  403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40ebc4:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40ebcb:	00 
  40ebcc:	48 89 c7             	mov    %rax,%rdi
  40ebcf:	48 8b 84 24 50 01 00 	mov    0x150(%rsp),%rax
  40ebd6:	00 
  40ebd7:	48 89 84 24 90 01 00 	mov    %rax,0x190(%rsp)
  40ebde:	00 
  40ebdf:	4c 89 f2             	mov    %r14,%rdx
  40ebe2:	4c 89 ee             	mov    %r13,%rsi
  40ebe5:	e8 a6 46 ff ff       	callq  403290 <memcpy@plt>
  40ebea:	48 8b 84 24 50 01 00 	mov    0x150(%rsp),%rax
  40ebf1:	00 
  40ebf2:	48 8b 94 24 80 01 00 	mov    0x180(%rsp),%rdx
  40ebf9:	00 
  40ebfa:	e9 3e e5 ff ff       	jmpq   40d13d <_Z6windowid+0x27d>
  40ebff:	4d 85 f6             	test   %r14,%r14
  40ec02:	0f 85 8c 04 00 00    	jne    40f094 <_Z6windowid+0x21d4>
  40ec08:	48 8d 94 24 90 01 00 	lea    0x190(%rsp),%rdx
  40ec0f:	00 
  40ec10:	e9 28 e5 ff ff       	jmpq   40d13d <_Z6windowid+0x27d>
  40ec15:	48 85 c0             	test   %rax,%rax
  40ec18:	0f 85 83 04 00 00    	jne    40f0a1 <_Z6windowid+0x21e1>
  40ec1e:	48 8d 8c 24 50 01 00 	lea    0x150(%rsp),%rcx
  40ec25:	00 
  40ec26:	48 89 4c 24 50       	mov    %rcx,0x50(%rsp)
  40ec2b:	48 8d 94 24 90 01 00 	lea    0x190(%rsp),%rdx
  40ec32:	00 
  40ec33:	e9 a5 e3 ff ff       	jmpq   40cfdd <_Z6windowid+0x11d>
  40ec38:	48 8d 84 24 50 01 00 	lea    0x150(%rsp),%rax
  40ec3f:	00 
  40ec40:	31 d2                	xor    %edx,%edx
  40ec42:	48 89 c6             	mov    %rax,%rsi
  40ec45:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40ec4c:	00 
  40ec4d:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
  40ec52:	e8 b9 48 ff ff       	callq  403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40ec57:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40ec5e:	00 
  40ec5f:	48 89 c7             	mov    %rax,%rdi
  40ec62:	48 8b 84 24 50 01 00 	mov    0x150(%rsp),%rax
  40ec69:	00 
  40ec6a:	48 89 84 24 90 01 00 	mov    %rax,0x190(%rsp)
  40ec71:	00 
  40ec72:	4c 89 f2             	mov    %r14,%rdx
  40ec75:	4c 89 ee             	mov    %r13,%rsi
  40ec78:	e8 13 46 ff ff       	callq  403290 <memcpy@plt>
  40ec7d:	48 8b 84 24 50 01 00 	mov    0x150(%rsp),%rax
  40ec84:	00 
  40ec85:	48 8b 94 24 80 01 00 	mov    0x180(%rsp),%rdx
  40ec8c:	00 
  40ec8d:	e9 4b e3 ff ff       	jmpq   40cfdd <_Z6windowid+0x11d>
  40ec92:	48 85 c0             	test   %rax,%rax
  40ec95:	0f 85 20 04 00 00    	jne    40f0bb <_Z6windowid+0x21fb>
  40ec9b:	48 8d 94 24 00 01 00 	lea    0x100(%rsp),%rdx
  40eca2:	00 
  40eca3:	e9 94 e2 ff ff       	jmpq   40cf3c <_Z6windowid+0x7c>
  40eca8:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40ecad:	31 d2                	xor    %edx,%edx
  40ecaf:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40ecb6:	00 
  40ecb7:	e8 54 48 ff ff       	callq  403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40ecbc:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40ecc3:	00 
  40ecc4:	48 89 c7             	mov    %rax,%rdi
  40ecc7:	48 8b 84 24 80 01 00 	mov    0x180(%rsp),%rax
  40ecce:	00 
  40eccf:	48 89 84 24 60 01 00 	mov    %rax,0x160(%rsp)
  40ecd6:	00 
  40ecd7:	4c 89 e2             	mov    %r12,%rdx
  40ecda:	4c 89 ee             	mov    %r13,%rsi
  40ecdd:	e8 ae 45 ff ff       	callq  403290 <memcpy@plt>
  40ece2:	4c 8b a4 24 80 01 00 	mov    0x180(%rsp),%r12
  40ece9:	00 
  40ecea:	48 8b 84 24 50 01 00 	mov    0x150(%rsp),%rax
  40ecf1:	00 
  40ecf2:	e9 5b ed ff ff       	jmpq   40da52 <_Z6windowid+0xb92>
  40ecf7:	4d 85 e4             	test   %r12,%r12
  40ecfa:	0f 85 c8 03 00 00    	jne    40f0c8 <_Z6windowid+0x2208>
  40ed00:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40ed07:	00 
  40ed08:	e9 30 ea ff ff       	jmpq   40d73d <_Z6windowid+0x87d>
  40ed0d:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40ed12:	31 d2                	xor    %edx,%edx
  40ed14:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40ed1b:	00 
  40ed1c:	e8 ef 47 ff ff       	callq  403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40ed21:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40ed28:	00 
  40ed29:	48 89 c7             	mov    %rax,%rdi
  40ed2c:	48 8b 84 24 80 01 00 	mov    0x180(%rsp),%rax
  40ed33:	00 
  40ed34:	48 89 84 24 60 01 00 	mov    %rax,0x160(%rsp)
  40ed3b:	00 
  40ed3c:	4c 89 e2             	mov    %r12,%rdx
  40ed3f:	4c 89 ee             	mov    %r13,%rsi
  40ed42:	e8 49 45 ff ff       	callq  403290 <memcpy@plt>
  40ed47:	4c 8b a4 24 80 01 00 	mov    0x180(%rsp),%r12
  40ed4e:	00 
  40ed4f:	48 8b 84 24 50 01 00 	mov    0x150(%rsp),%rax
  40ed56:	00 
  40ed57:	e9 e1 e9 ff ff       	jmpq   40d73d <_Z6windowid+0x87d>
  40ed5c:	4d 85 e4             	test   %r12,%r12
  40ed5f:	0f 85 70 03 00 00    	jne    40f0d5 <_Z6windowid+0x2215>
  40ed65:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40ed6c:	00 
  40ed6d:	e9 ed e7 ff ff       	jmpq   40d55f <_Z6windowid+0x69f>
  40ed72:	31 d2                	xor    %edx,%edx
  40ed74:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40ed7b:	00 
  40ed7c:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
  40ed83:	00 
  40ed84:	e8 87 47 ff ff       	callq  403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40ed89:	48 89 84 24 90 00 00 	mov    %rax,0x90(%rsp)
  40ed90:	00 
  40ed91:	48 89 c7             	mov    %rax,%rdi
  40ed94:	48 8b 84 24 80 01 00 	mov    0x180(%rsp),%rax
  40ed9b:	00 
  40ed9c:	48 89 84 24 a0 00 00 	mov    %rax,0xa0(%rsp)
  40eda3:	00 
  40eda4:	4c 89 e2             	mov    %r12,%rdx
  40eda7:	4c 89 ee             	mov    %r13,%rsi
  40edaa:	e8 e1 44 ff ff       	callq  403290 <memcpy@plt>
  40edaf:	4c 8b a4 24 80 01 00 	mov    0x180(%rsp),%r12
  40edb6:	00 
  40edb7:	48 8b 84 24 90 00 00 	mov    0x90(%rsp),%rax
  40edbe:	00 
  40edbf:	e9 9b e7 ff ff       	jmpq   40d55f <_Z6windowid+0x69f>
  40edc4:	8b 77 20             	mov    0x20(%rdi),%esi
  40edc7:	83 ce 04             	or     $0x4,%esi
  40edca:	e8 01 47 ff ff       	callq  4034d0 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt>
  40edcf:	e9 83 ea ff ff       	jmpq   40d857 <_Z6windowid+0x997>
  40edd4:	c5 f9 6f 8c 24 e0 00 	vmovdqa 0xe0(%rsp),%xmm1
  40eddb:	00 00 
  40eddd:	c5 f9 7f 8c 24 30 01 	vmovdqa %xmm1,0x130(%rsp)
  40ede4:	00 00 
  40ede6:	e9 ab e8 ff ff       	jmpq   40d696 <_Z6windowid+0x7d6>
  40edeb:	c5 fa 6f 78 10       	vmovdqu 0x10(%rax),%xmm7
  40edf0:	c5 f9 7f bc 24 e0 00 	vmovdqa %xmm7,0xe0(%rsp)
  40edf7:	00 00 
  40edf9:	e9 44 e8 ff ff       	jmpq   40d642 <_Z6windowid+0x782>
  40edfe:	c5 fa 6f 78 10       	vmovdqu 0x10(%rax),%xmm7
  40ee03:	c5 f9 7f bc 24 80 00 	vmovdqa %xmm7,0x80(%rsp)
  40ee0a:	00 00 
  40ee0c:	e9 5d e5 ff ff       	jmpq   40d36e <_Z6windowid+0x4ae>
  40ee11:	c5 f9 6f 94 24 60 01 	vmovdqa 0x160(%rsp),%xmm2
  40ee18:	00 00 
  40ee1a:	c5 f9 7f 94 24 90 01 	vmovdqa %xmm2,0x190(%rsp)
  40ee21:	00 00 
  40ee23:	e9 a8 ec ff ff       	jmpq   40dad0 <_Z6windowid+0xc10>
  40ee28:	8b 77 20             	mov    0x20(%rdi),%esi
  40ee2b:	83 ce 04             	or     $0x4,%esi
  40ee2e:	e8 9d 46 ff ff       	callq  4034d0 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt>
  40ee33:	e9 cb fa ff ff       	jmpq   40e903 <_Z6windowid+0x1a43>
  40ee38:	41 0f b6 45 00       	movzbl 0x0(%r13),%eax
  40ee3d:	88 84 24 e0 00 00 00 	mov    %al,0xe0(%rsp)
  40ee44:	4c 89 f8             	mov    %r15,%rax
  40ee47:	e9 43 f3 ff ff       	jmpq   40e18f <_Z6windowid+0x12cf>
  40ee4c:	4c 89 c9             	mov    %r9,%rcx
  40ee4f:	31 d2                	xor    %edx,%edx
  40ee51:	31 f6                	xor    %esi,%esi
  40ee53:	48 8d bc 24 b0 00 00 	lea    0xb0(%rsp),%rdi
  40ee5a:	00 
  40ee5b:	e8 00 46 ff ff       	callq  403460 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@plt>
  40ee60:	e9 a9 e7 ff ff       	jmpq   40d60e <_Z6windowid+0x74e>
  40ee65:	8d 58 06             	lea    0x6(%rax),%ebx
  40ee68:	e9 df e5 ff ff       	jmpq   40d44c <_Z6windowid+0x58c>
  40ee6d:	8d 58 05             	lea    0x5(%rax),%ebx
  40ee70:	e9 d7 e5 ff ff       	jmpq   40d44c <_Z6windowid+0x58c>
  40ee75:	8d 58 06             	lea    0x6(%rax),%ebx
  40ee78:	e9 ef e3 ff ff       	jmpq   40d26c <_Z6windowid+0x3ac>
  40ee7d:	8d 58 05             	lea    0x5(%rax),%ebx
  40ee80:	e9 e7 e3 ff ff       	jmpq   40d26c <_Z6windowid+0x3ac>
  40ee85:	8d 58 07             	lea    0x7(%rax),%ebx
  40ee88:	e9 df e3 ff ff       	jmpq   40d26c <_Z6windowid+0x3ac>
  40ee8d:	8d 58 07             	lea    0x7(%rax),%ebx
  40ee90:	e9 b7 e5 ff ff       	jmpq   40d44c <_Z6windowid+0x58c>
  40ee95:	4d 85 e4             	test   %r12,%r12
  40ee98:	0f 85 4b 01 00 00    	jne    40efe9 <_Z6windowid+0x2129>
  40ee9e:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40eea5:	00 
  40eea6:	e9 04 f4 ff ff       	jmpq   40e2af <_Z6windowid+0x13ef>
  40eeab:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40eeb0:	31 d2                	xor    %edx,%edx
  40eeb2:	48 8d b4 24 b0 00 00 	lea    0xb0(%rsp),%rsi
  40eeb9:	00 
  40eeba:	e8 51 46 ff ff       	callq  403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40eebf:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40eec6:	00 
  40eec7:	48 89 c7             	mov    %rax,%rdi
  40eeca:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
  40eed1:	00 
  40eed2:	48 89 84 24 60 01 00 	mov    %rax,0x160(%rsp)
  40eed9:	00 
  40eeda:	4c 89 e2             	mov    %r12,%rdx
  40eedd:	4c 89 ee             	mov    %r13,%rsi
  40eee0:	e8 ab 43 ff ff       	callq  403290 <memcpy@plt>
  40eee5:	4c 8b a4 24 b0 00 00 	mov    0xb0(%rsp),%r12
  40eeec:	00 
  40eeed:	48 8b 84 24 50 01 00 	mov    0x150(%rsp),%rax
  40eef4:	00 
  40eef5:	e9 b5 f3 ff ff       	jmpq   40e2af <_Z6windowid+0x13ef>
  40eefa:	31 d2                	xor    %edx,%edx
  40eefc:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40ef03:	00 
  40ef04:	48 8d bc 24 d0 00 00 	lea    0xd0(%rsp),%rdi
  40ef0b:	00 
  40ef0c:	e8 ff 45 ff ff       	callq  403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40ef11:	48 89 84 24 d0 00 00 	mov    %rax,0xd0(%rsp)
  40ef18:	00 
  40ef19:	48 89 c7             	mov    %rax,%rdi
  40ef1c:	48 8b 84 24 80 01 00 	mov    0x180(%rsp),%rax
  40ef23:	00 
  40ef24:	48 89 84 24 e0 00 00 	mov    %rax,0xe0(%rsp)
  40ef2b:	00 
  40ef2c:	4c 89 e2             	mov    %r12,%rdx
  40ef2f:	4c 89 ee             	mov    %r13,%rsi
  40ef32:	e8 59 43 ff ff       	callq  403290 <memcpy@plt>
  40ef37:	4c 8b a4 24 80 01 00 	mov    0x180(%rsp),%r12
  40ef3e:	00 
  40ef3f:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
  40ef46:	00 
  40ef47:	e9 43 f2 ff ff       	jmpq   40e18f <_Z6windowid+0x12cf>
  40ef4c:	8b 77 20             	mov    0x20(%rdi),%esi
  40ef4f:	83 ce 04             	or     $0x4,%esi
  40ef52:	e8 79 45 ff ff       	callq  4034d0 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt>
  40ef57:	e9 cb f4 ff ff       	jmpq   40e427 <_Z6windowid+0x1567>
  40ef5c:	c5 f9 6f b4 24 e0 00 	vmovdqa 0xe0(%rsp),%xmm6
  40ef63:	00 00 
  40ef65:	c5 f9 7f b4 24 90 01 	vmovdqa %xmm6,0x190(%rsp)
  40ef6c:	00 00 
  40ef6e:	e9 95 f2 ff ff       	jmpq   40e208 <_Z6windowid+0x1348>
  40ef73:	bb 02 00 00 00       	mov    $0x2,%ebx
  40ef78:	e9 cf e4 ff ff       	jmpq   40d44c <_Z6windowid+0x58c>
  40ef7d:	bb 01 00 00 00       	mov    $0x1,%ebx
  40ef82:	e9 e5 e2 ff ff       	jmpq   40d26c <_Z6windowid+0x3ac>
  40ef87:	bb 02 00 00 00       	mov    $0x2,%ebx
  40ef8c:	e9 db e2 ff ff       	jmpq   40d26c <_Z6windowid+0x3ac>
  40ef91:	bb 03 00 00 00       	mov    $0x3,%ebx
  40ef96:	e9 d1 e2 ff ff       	jmpq   40d26c <_Z6windowid+0x3ac>
  40ef9b:	bb 04 00 00 00       	mov    $0x4,%ebx
  40efa0:	e9 c7 e2 ff ff       	jmpq   40d26c <_Z6windowid+0x3ac>
  40efa5:	bb 03 00 00 00       	mov    $0x3,%ebx
  40efaa:	e9 9d e4 ff ff       	jmpq   40d44c <_Z6windowid+0x58c>
  40efaf:	bb 04 00 00 00       	mov    $0x4,%ebx
  40efb4:	e9 93 e4 ff ff       	jmpq   40d44c <_Z6windowid+0x58c>
  40efb9:	bb 01 00 00 00       	mov    $0x1,%ebx
  40efbe:	e9 89 e4 ff ff       	jmpq   40d44c <_Z6windowid+0x58c>
  40efc3:	bf 77 30 41 00       	mov    $0x413077,%edi
  40efc8:	e8 33 44 ff ff       	callq  403400 <_ZSt20__throw_out_of_rangePKc@plt>
  40efcd:	bf 80 35 41 00       	mov    $0x413580,%edi
  40efd2:	e8 39 42 ff ff       	callq  403210 <_ZSt19__throw_logic_errorPKc@plt>
  40efd7:	bf 29 37 41 00       	mov    $0x413729,%edi
  40efdc:	e8 9f 41 ff ff       	callq  403180 <_ZSt20__throw_length_errorPKc@plt>
  40efe1:	4c 89 ff             	mov    %r15,%rdi
  40efe4:	e9 43 ff ff ff       	jmpq   40ef2c <_Z6windowid+0x206c>
  40efe9:	48 8d bc 24 60 01 00 	lea    0x160(%rsp),%rdi
  40eff0:	00 
  40eff1:	e9 e4 fe ff ff       	jmpq   40eeda <_Z6windowid+0x201a>
  40eff6:	bf 80 35 41 00       	mov    $0x413580,%edi
  40effb:	e8 10 42 ff ff       	callq  403210 <_ZSt19__throw_logic_errorPKc@plt>
  40f000:	bf 77 30 41 00       	mov    $0x413077,%edi
  40f005:	e8 b6 41 ff ff       	callq  4031c0 <_ZSt24__throw_invalid_argumentPKc@plt>
  40f00a:	bf 77 30 41 00       	mov    $0x413077,%edi
  40f00f:	e8 ec 43 ff ff       	callq  403400 <_ZSt20__throw_out_of_rangePKc@plt>
  40f014:	bf 80 35 41 00       	mov    $0x413580,%edi
  40f019:	e8 f2 41 ff ff       	callq  403210 <_ZSt19__throw_logic_errorPKc@plt>
  40f01e:	bf 29 37 41 00       	mov    $0x413729,%edi
  40f023:	e8 58 41 ff ff       	callq  403180 <_ZSt20__throw_length_errorPKc@plt>
  40f028:	bf 80 35 41 00       	mov    $0x413580,%edi
  40f02d:	e8 de 41 ff ff       	callq  403210 <_ZSt19__throw_logic_errorPKc@plt>
  40f032:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40f038:	bf 80 35 41 00       	mov    $0x413580,%edi
  40f03d:	e8 ce 41 ff ff       	callq  403210 <_ZSt19__throw_logic_errorPKc@plt>
  40f042:	bf 29 37 41 00       	mov    $0x413729,%edi
  40f047:	e8 34 41 ff ff       	callq  403180 <_ZSt20__throw_length_errorPKc@plt>
  40f04c:	bf 80 35 41 00       	mov    $0x413580,%edi
  40f051:	e8 ba 41 ff ff       	callq  403210 <_ZSt19__throw_logic_errorPKc@plt>
  40f056:	bb 01 00 00 00       	mov    $0x1,%ebx
  40f05b:	e9 dc f0 ff ff       	jmpq   40e13c <_Z6windowid+0x127c>
  40f060:	48 8d bc 24 a0 00 00 	lea    0xa0(%rsp),%rdi
  40f067:	00 
  40f068:	e9 f5 f5 ff ff       	jmpq   40e662 <_Z6windowid+0x17a2>
  40f06d:	48 8d bc 24 90 01 00 	lea    0x190(%rsp),%rdi
  40f074:	00 
  40f075:	e9 3a f6 ff ff       	jmpq   40e6b4 <_Z6windowid+0x17f4>
  40f07a:	48 8d bc 24 30 01 00 	lea    0x130(%rsp),%rdi
  40f081:	00 
  40f082:	e9 f3 fa ff ff       	jmpq   40eb7a <_Z6windowid+0x1cba>
  40f087:	48 8d bc 24 60 01 00 	lea    0x160(%rsp),%rdi
  40f08e:	00 
  40f08f:	e9 43 fc ff ff       	jmpq   40ecd7 <_Z6windowid+0x1e17>
  40f094:	48 8d bc 24 90 01 00 	lea    0x190(%rsp),%rdi
  40f09b:	00 
  40f09c:	e9 3e fb ff ff       	jmpq   40ebdf <_Z6windowid+0x1d1f>
  40f0a1:	48 8d 84 24 50 01 00 	lea    0x150(%rsp),%rax
  40f0a8:	00 
  40f0a9:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
  40f0ae:	48 8d bc 24 90 01 00 	lea    0x190(%rsp),%rdi
  40f0b5:	00 
  40f0b6:	e9 b7 fb ff ff       	jmpq   40ec72 <_Z6windowid+0x1db2>
  40f0bb:	48 8d bc 24 00 01 00 	lea    0x100(%rsp),%rdi
  40f0c2:	00 
  40f0c3:	e9 1a e0 ff ff       	jmpq   40d0e2 <_Z6windowid+0x222>
  40f0c8:	48 8d bc 24 60 01 00 	lea    0x160(%rsp),%rdi
  40f0cf:	00 
  40f0d0:	e9 67 fc ff ff       	jmpq   40ed3c <_Z6windowid+0x1e7c>
  40f0d5:	48 8d bc 24 a0 00 00 	lea    0xa0(%rsp),%rdi
  40f0dc:	00 
  40f0dd:	e9 c2 fc ff ff       	jmpq   40eda4 <_Z6windowid+0x1ee4>
  40f0e2:	bf 29 37 41 00       	mov    $0x413729,%edi
  40f0e7:	e8 94 40 ff ff       	callq  403180 <_ZSt20__throw_length_errorPKc@plt>
  40f0ec:	bf 80 35 41 00       	mov    $0x413580,%edi
  40f0f1:	e8 1a 41 ff ff       	callq  403210 <_ZSt19__throw_logic_errorPKc@plt>
  40f0f6:	bf 80 35 41 00       	mov    $0x413580,%edi
  40f0fb:	e8 10 41 ff ff       	callq  403210 <_ZSt19__throw_logic_errorPKc@plt>
  40f100:	bf 77 30 41 00       	mov    $0x413077,%edi
  40f105:	e8 b6 40 ff ff       	callq  4031c0 <_ZSt24__throw_invalid_argumentPKc@plt>
  40f10a:	bf 80 35 41 00       	mov    $0x413580,%edi
  40f10f:	e8 fc 40 ff ff       	callq  403210 <_ZSt19__throw_logic_errorPKc@plt>
  40f114:	48 89 c3             	mov    %rax,%rbx
  40f117:	e9 75 45 ff ff       	jmpq   403691 <_Z6windowid.cold>
  40f11c:	48 89 c3             	mov    %rax,%rbx
  40f11f:	c5 f8 77             	vzeroupper 
  40f122:	e9 e6 45 ff ff       	jmpq   40370d <_Z6windowid.cold+0x7c>
  40f127:	48 89 c3             	mov    %rax,%rbx
  40f12a:	e9 2d 46 ff ff       	jmpq   40375c <_Z6windowid.cold+0xcb>
  40f12f:	48 89 c3             	mov    %rax,%rbx
  40f132:	e9 5f 46 ff ff       	jmpq   403796 <_Z6windowid.cold+0x105>
  40f137:	48 89 c3             	mov    %rax,%rbx
  40f13a:	c5 f8 77             	vzeroupper 
  40f13d:	e9 71 46 ff ff       	jmpq   4037b3 <_Z6windowid.cold+0x122>
  40f142:	48 89 c3             	mov    %rax,%rbx
  40f145:	e9 96 45 ff ff       	jmpq   4036e0 <_Z6windowid.cold+0x4f>
  40f14a:	49 89 c4             	mov    %rax,%r12
  40f14d:	e9 a5 46 ff ff       	jmpq   4037f7 <_Z6windowid.cold+0x166>
  40f152:	48 89 c3             	mov    %rax,%rbx
  40f155:	c5 f8 77             	vzeroupper 
  40f158:	e9 f4 46 ff ff       	jmpq   403851 <_Z6windowid.cold+0x1c0>
  40f15d:	48 89 c3             	mov    %rax,%rbx
  40f160:	e9 dc 46 ff ff       	jmpq   403841 <_Z6windowid.cold+0x1b0>
  40f165:	48 89 c3             	mov    %rax,%rbx
  40f168:	e9 a9 47 ff ff       	jmpq   403916 <_Z6windowid.cold+0x285>
  40f16d:	49 89 c4             	mov    %rax,%r12
  40f170:	e9 b6 47 ff ff       	jmpq   40392b <_Z6windowid.cold+0x29a>
  40f175:	48 89 c3             	mov    %rax,%rbx
  40f178:	c5 f8 77             	vzeroupper 
  40f17b:	e9 4b 45 ff ff       	jmpq   4036cb <_Z6windowid.cold+0x3a>
  40f180:	48 89 c3             	mov    %rax,%rbx
  40f183:	c5 f8 77             	vzeroupper 
  40f186:	e9 5c 47 ff ff       	jmpq   4038e7 <_Z6windowid.cold+0x256>
  40f18b:	49 89 c4             	mov    %rax,%r12
  40f18e:	c5 f8 77             	vzeroupper 
  40f191:	e9 b2 47 ff ff       	jmpq   403948 <_Z6windowid.cold+0x2b7>
  40f196:	48 89 c3             	mov    %rax,%rbx
  40f199:	e9 dd 47 ff ff       	jmpq   40397b <_Z6windowid.cold+0x2ea>
  40f19e:	48 89 c3             	mov    %rax,%rbx
  40f1a1:	c5 f8 77             	vzeroupper 
  40f1a4:	e9 ca 46 ff ff       	jmpq   403873 <_Z6windowid.cold+0x1e2>
  40f1a9:	48 89 c3             	mov    %rax,%rbx
  40f1ac:	c5 f8 77             	vzeroupper 
  40f1af:	e9 48 48 ff ff       	jmpq   4039fc <_Z6windowid.cold+0x36b>
  40f1b4:	48 89 c3             	mov    %rax,%rbx
  40f1b7:	e9 f5 47 ff ff       	jmpq   4039b1 <_Z6windowid.cold+0x320>
  40f1bc:	48 89 c7             	mov    %rax,%rdi
  40f1bf:	e9 47 48 ff ff       	jmpq   403a0b <_Z6windowid.cold+0x37a>
  40f1c4:	48 89 c3             	mov    %rax,%rbx
  40f1c7:	c5 f8 77             	vzeroupper 
  40f1ca:	e9 14 48 ff ff       	jmpq   4039e3 <_Z6windowid.cold+0x352>
  40f1cf:	48 89 c3             	mov    %rax,%rbx
  40f1d2:	c5 f8 77             	vzeroupper 
  40f1d5:	e9 e7 47 ff ff       	jmpq   4039c1 <_Z6windowid.cold+0x330>
  40f1da:	48 89 c3             	mov    %rax,%rbx
  40f1dd:	e9 3b 48 ff ff       	jmpq   403a1d <_Z6windowid.cold+0x38c>
  40f1e2:	48 89 c3             	mov    %rax,%rbx
  40f1e5:	e9 45 48 ff ff       	jmpq   403a2f <_Z6windowid.cold+0x39e>
  40f1ea:	48 89 c3             	mov    %rax,%rbx
  40f1ed:	e9 4f 48 ff ff       	jmpq   403a41 <_Z6windowid.cold+0x3b0>
  40f1f2:	48 89 c3             	mov    %rax,%rbx
  40f1f5:	c5 f8 77             	vzeroupper 
  40f1f8:	e9 37 45 ff ff       	jmpq   403734 <_Z6windowid.cold+0xa3>
  40f1fd:	48 89 c3             	mov    %rax,%rbx
  40f200:	e9 6a 48 ff ff       	jmpq   403a6f <_Z6windowid.cold+0x3de>
  40f205:	48 89 c3             	mov    %rax,%rbx
  40f208:	c5 f8 77             	vzeroupper 
  40f20b:	e9 b1 46 ff ff       	jmpq   4038c1 <_Z6windowid.cold+0x230>
  40f210:	48 89 c3             	mov    %rax,%rbx
  40f213:	c5 f8 77             	vzeroupper 
  40f216:	e9 71 48 ff ff       	jmpq   403a8c <_Z6windowid.cold+0x3fb>
  40f21b:	48 89 c3             	mov    %rax,%rbx
  40f21e:	e9 a5 48 ff ff       	jmpq   403ac8 <_Z6windowid.cold+0x437>
  40f223:	48 89 c3             	mov    %rax,%rbx
  40f226:	e9 af 48 ff ff       	jmpq   403ada <_Z6windowid.cold+0x449>
  40f22b:	48 89 c3             	mov    %rax,%rbx
  40f22e:	e9 ff 48 ff ff       	jmpq   403b32 <_Z6windowid.cold+0x4a1>
  40f233:	48 89 c3             	mov    %rax,%rbx
  40f236:	c5 f8 77             	vzeroupper 
  40f239:	e9 84 49 ff ff       	jmpq   403bc2 <_Z6windowid.cold+0x531>
  40f23e:	48 89 c3             	mov    %rax,%rbx
  40f241:	c5 f8 77             	vzeroupper 
  40f244:	e9 c9 49 ff ff       	jmpq   403c12 <_Z6windowid.cold+0x581>
  40f249:	48 89 c3             	mov    %rax,%rbx
  40f24c:	e9 a0 49 ff ff       	jmpq   403bf1 <_Z6windowid.cold+0x560>
  40f251:	48 89 c3             	mov    %rax,%rbx
  40f254:	e9 e8 49 ff ff       	jmpq   403c41 <_Z6windowid.cold+0x5b0>
  40f259:	e9 34 4a ff ff       	jmpq   403c92 <_Z6windowid.cold+0x601>
  40f25e:	48 89 c3             	mov    %rax,%rbx
  40f261:	c5 f8 77             	vzeroupper 
  40f264:	e9 e8 49 ff ff       	jmpq   403c51 <_Z6windowid.cold+0x5c0>
  40f269:	48 89 c3             	mov    %rax,%rbx
  40f26c:	c5 f8 77             	vzeroupper 
  40f26f:	e9 22 46 ff ff       	jmpq   403896 <_Z6windowid.cold+0x205>
  40f274:	48 89 c3             	mov    %rax,%rbx
  40f277:	e9 d2 4b ff ff       	jmpq   403e4e <_Z6windowid.cold+0x7bd>
  40f27c:	48 89 c3             	mov    %rax,%rbx
  40f27f:	e9 ca 4b ff ff       	jmpq   403e4e <_Z6windowid.cold+0x7bd>
  40f284:	48 89 c3             	mov    %rax,%rbx
  40f287:	c5 f8 77             	vzeroupper 
  40f28a:	e9 0b 49 ff ff       	jmpq   403b9a <_Z6windowid.cold+0x509>
  40f28f:	48 89 c3             	mov    %rax,%rbx
  40f292:	c5 f8 77             	vzeroupper 
  40f295:	e9 78 4a ff ff       	jmpq   403d12 <_Z6windowid.cold+0x681>
  40f29a:	c5 f8 77             	vzeroupper 
  40f29d:	e9 4d 4a ff ff       	jmpq   403cef <_Z6windowid.cold+0x65e>
  40f2a2:	49 89 c5             	mov    %rax,%r13
  40f2a5:	e9 32 4a ff ff       	jmpq   403cdc <_Z6windowid.cold+0x64b>
  40f2aa:	48 89 c3             	mov    %rax,%rbx
  40f2ad:	e9 7e 4a ff ff       	jmpq   403d30 <_Z6windowid.cold+0x69f>
  40f2b2:	48 89 c7             	mov    %rax,%rdi
  40f2b5:	e9 8b 4a ff ff       	jmpq   403d45 <_Z6windowid.cold+0x6b4>
  40f2ba:	48 89 c7             	mov    %rax,%rdi
  40f2bd:	e9 95 4a ff ff       	jmpq   403d57 <_Z6windowid.cold+0x6c6>
  40f2c2:	48 89 c3             	mov    %rax,%rbx
  40f2c5:	e9 9f 4a ff ff       	jmpq   403d69 <_Z6windowid.cold+0x6d8>
  40f2ca:	48 89 c3             	mov    %rax,%rbx
  40f2cd:	c5 f8 77             	vzeroupper 
  40f2d0:	e9 e3 4a ff ff       	jmpq   403db8 <_Z6windowid.cold+0x727>
  40f2d5:	48 89 c3             	mov    %rax,%rbx
  40f2d8:	e9 43 4b ff ff       	jmpq   403e20 <_Z6windowid.cold+0x78f>
  40f2dd:	48 89 c3             	mov    %rax,%rbx
  40f2e0:	e9 88 48 ff ff       	jmpq   403b6d <_Z6windowid.cold+0x4dc>
  40f2e5:	48 89 c3             	mov    %rax,%rbx
  40f2e8:	e9 aa 4a ff ff       	jmpq   403d97 <_Z6windowid.cold+0x706>
  40f2ed:	48 89 c3             	mov    %rax,%rbx
  40f2f0:	c5 f8 77             	vzeroupper 
  40f2f3:	e9 0b 48 ff ff       	jmpq   403b03 <_Z6windowid.cold+0x472>
  40f2f8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40f2ff:	00 

000000000040f300 <main._omp_fn.2>:
  40f300:	41 57                	push   %r15
  40f302:	41 56                	push   %r14
  40f304:	41 55                	push   %r13
  40f306:	41 54                	push   %r12
  40f308:	49 89 fc             	mov    %rdi,%r12
  40f30b:	55                   	push   %rbp
  40f30c:	53                   	push   %rbx
  40f30d:	48 83 ec 38          	sub    $0x38,%rsp
  40f311:	e8 6a 41 ff ff       	callq  403480 <omp_get_thread_num@plt>
  40f316:	89 c3                	mov    %eax,%ebx
  40f318:	49 8b 44 24 28       	mov    0x28(%r12),%rax
  40f31d:	41 0f b6 74 24 34    	movzbl 0x34(%r12),%esi
  40f323:	41 8b 54 24 30       	mov    0x30(%r12),%edx
  40f328:	48 8b 38             	mov    (%rax),%rdi
  40f32b:	e8 70 d6 ff ff       	callq  40c9a0 <_Z11alloc_bytesmb3Thp>
  40f330:	49 89 c6             	mov    %rax,%r14
  40f333:	49 8b 74 24 08       	mov    0x8(%r12),%rsi
  40f338:	49 8b 44 24 28       	mov    0x28(%r12),%rax
  40f33d:	48 63 cb             	movslq %ebx,%rcx
  40f340:	4c 8b 28             	mov    (%rax),%r13
  40f343:	8b 06                	mov    (%rsi),%eax
  40f345:	49 c1 ed 03          	shr    $0x3,%r13
  40f349:	85 c0                	test   %eax,%eax
  40f34b:	0f 85 c7 01 00 00    	jne    40f518 <main._omp_fn.2+0x218>
  40f351:	31 ed                	xor    %ebp,%ebp
  40f353:	49 8b 14 24          	mov    (%r12),%rdx
  40f357:	48 c7 44 24 28 00 00 	movq   $0x0,0x28(%rsp)
  40f35e:	00 00 
  40f360:	4c 8b 3a             	mov    (%rdx),%r15
  40f363:	c5 e9 57 d2          	vxorpd %xmm2,%xmm2,%xmm2
  40f367:	4d 85 ff             	test   %r15,%r15
  40f36a:	0f 95 c2             	setne  %dl
  40f36d:	85 c0                	test   %eax,%eax
  40f36f:	41 0f 95 c1          	setne  %r9b
  40f373:	41 21 d1             	and    %edx,%r9d
  40f376:	49 c1 ef 03          	shr    $0x3,%r15
  40f37a:	4d 85 ed             	test   %r13,%r13
  40f37d:	0f 84 65 01 00 00    	je     40f4e8 <main._omp_fn.2+0x1e8>
  40f383:	4c 8d 04 49          	lea    (%rcx,%rcx,2),%r8
  40f387:	c5 e0 57 db          	vxorps %xmm3,%xmm3,%xmm3
  40f38b:	49 c1 e0 03          	shl    $0x3,%r8
  40f38f:	31 db                	xor    %ebx,%ebx
  40f391:	c5 eb 10 ca          	vmovsd %xmm2,%xmm2,%xmm1
  40f395:	49 bb f1 f0 f0 f0 f0 	movabs $0xf0f0f0f0f0f0f0f1,%r11
  40f39c:	f0 f0 f0 
  40f39f:	49 ba 18 7c 4a 7f b9 	movabs $0x9e3779b97f4a7c18,%r10
  40f3a6:	79 37 9e 
  40f3a9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40f3b0:	c5 fb 10 05 18 45 00 	vmovsd 0x4518(%rip),%xmm0        # 4138d0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x170>
  40f3b7:	00 
  40f3b8:	83 f8 02             	cmp    $0x2,%eax
  40f3bb:	74 42                	je     40f3ff <main._omp_fn.2+0xff>
  40f3bd:	c5 eb 10 c2          	vmovsd %xmm2,%xmm2,%xmm0
  40f3c1:	83 f8 03             	cmp    $0x3,%eax
  40f3c4:	74 39                	je     40f3ff <main._omp_fn.2+0xff>
  40f3c6:	83 f8 01             	cmp    $0x1,%eax
  40f3c9:	0f 84 b9 00 00 00    	je     40f488 <main._omp_fn.2+0x188>
  40f3cf:	48 89 e8             	mov    %rbp,%rax
  40f3d2:	49 f7 e3             	mul    %r11
  40f3d5:	c5 fb 10 2d d3 45 00 	vmovsd 0x45d3(%rip),%xmm5        # 4139b0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x250>
  40f3dc:	00 
  40f3dd:	48 89 d0             	mov    %rdx,%rax
  40f3e0:	48 c1 e8 04          	shr    $0x4,%rax
  40f3e4:	48 83 e2 f0          	and    $0xfffffffffffffff0,%rdx
  40f3e8:	48 01 c2             	add    %rax,%rdx
  40f3eb:	48 89 e8             	mov    %rbp,%rax
  40f3ee:	48 29 d0             	sub    %rdx,%rax
  40f3f1:	c4 e1 e3 2a c0       	vcvtsi2sd %rax,%xmm3,%xmm0
  40f3f6:	c4 e2 d1 99 05 21 45 	vfmadd132sd 0x4521(%rip),%xmm5,%xmm0        # 413920 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1c0>
  40f3fd:	00 00 
  40f3ff:	c4 c1 7b 11 04 de    	vmovsd %xmm0,(%r14,%rbx,8)
  40f405:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  40f409:	48 ff c3             	inc    %rbx
  40f40c:	45 84 c9             	test   %r9b,%r9b
  40f40f:	74 5d                	je     40f46e <main._omp_fn.2+0x16e>
  40f411:	48 89 d8             	mov    %rbx,%rax
  40f414:	31 d2                	xor    %edx,%edx
  40f416:	49 f7 f7             	div    %r15
  40f419:	c5 fb 58 44 24 28    	vaddsd 0x28(%rsp),%xmm0,%xmm0
  40f41f:	c5 fb 11 44 24 28    	vmovsd %xmm0,0x28(%rsp)
  40f425:	48 85 d2             	test   %rdx,%rdx
  40f428:	74 16                	je     40f440 <main._omp_fn.2+0x140>
  40f42a:	49 39 dd             	cmp    %rbx,%r13
  40f42d:	74 11                	je     40f440 <main._omp_fn.2+0x140>
  40f42f:	8b 06                	mov    (%rsi),%eax
  40f431:	48 ff c5             	inc    %rbp
  40f434:	e9 77 ff ff ff       	jmpq   40f3b0 <main._omp_fn.2+0xb0>
  40f439:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40f440:	49 8b 44 24 20       	mov    0x20(%r12),%rax
  40f445:	48 8b 38             	mov    (%rax),%rdi
  40f448:	4c 01 c7             	add    %r8,%rdi
  40f44b:	48 8b 77 08          	mov    0x8(%rdi),%rsi
  40f44f:	48 3b 77 10          	cmp    0x10(%rdi),%rsi
  40f453:	0f 84 cf 00 00 00    	je     40f528 <main._omp_fn.2+0x228>
  40f459:	c5 fb 11 06          	vmovsd %xmm0,(%rsi)
  40f45d:	48 83 c6 08          	add    $0x8,%rsi
  40f461:	48 89 77 08          	mov    %rsi,0x8(%rdi)
  40f465:	48 c7 44 24 28 00 00 	movq   $0x0,0x28(%rsp)
  40f46c:	00 00 
  40f46e:	48 ff c5             	inc    %rbp
  40f471:	49 39 dd             	cmp    %rbx,%r13
  40f474:	74 76                	je     40f4ec <main._omp_fn.2+0x1ec>
  40f476:	49 8b 74 24 08       	mov    0x8(%r12),%rsi
  40f47b:	8b 06                	mov    (%rsi),%eax
  40f47d:	e9 2e ff ff ff       	jmpq   40f3b0 <main._omp_fn.2+0xb0>
  40f482:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40f488:	49 8d 04 aa          	lea    (%r10,%rbp,4),%rax
  40f48c:	48 89 c2             	mov    %rax,%rdx
  40f48f:	48 c1 ea 1e          	shr    $0x1e,%rdx
  40f493:	48 31 c2             	xor    %rax,%rdx
  40f496:	48 b8 b9 e5 e4 1c 6d 	movabs $0xbf58476d1ce4e5b9,%rax
  40f49d:	47 58 bf 
  40f4a0:	48 0f af d0          	imul   %rax,%rdx
  40f4a4:	48 bf eb 11 31 13 bb 	movabs $0x94d049bb133111eb,%rdi
  40f4ab:	49 d0 94 
  40f4ae:	c5 fb 10 25 fa 44 00 	vmovsd 0x44fa(%rip),%xmm4        # 4139b0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x250>
  40f4b5:	00 
  40f4b6:	48 89 d0             	mov    %rdx,%rax
  40f4b9:	48 c1 e8 1b          	shr    $0x1b,%rax
  40f4bd:	48 31 d0             	xor    %rdx,%rax
  40f4c0:	48 0f af c7          	imul   %rdi,%rax
  40f4c4:	48 89 c2             	mov    %rax,%rdx
  40f4c7:	48 c1 ea 1f          	shr    $0x1f,%rdx
  40f4cb:	48 31 d0             	xor    %rdx,%rax
  40f4ce:	48 c1 e8 0b          	shr    $0xb,%rax
  40f4d2:	c4 e1 e3 2a c0       	vcvtsi2sd %rax,%xmm3,%xmm0
  40f4d7:	c4 e2 d9 99 05 38 44 	vfmadd132sd 0x4438(%rip),%xmm4,%xmm0        # 413918 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1b8>
  40f4de:	00 00 
  40f4e0:	e9 1a ff ff ff       	jmpq   40f3ff <main._omp_fn.2+0xff>
  40f4e5:	0f 1f 00             	nopl   (%rax)
  40f4e8:	c5 eb 10 ca          	vmovsd %xmm2,%xmm2,%xmm1
  40f4ec:	49 8b 44 24 10       	mov    0x10(%r12),%rax
  40f4f1:	48 8b 00             	mov    (%rax),%rax
  40f4f4:	4c 89 34 c8          	mov    %r14,(%rax,%rcx,8)
  40f4f8:	49 8b 44 24 18       	mov    0x18(%r12),%rax
  40f4fd:	48 8b 00             	mov    (%rax),%rax
  40f500:	c5 fb 11 0c c8       	vmovsd %xmm1,(%rax,%rcx,8)
  40f505:	48 83 c4 38          	add    $0x38,%rsp
  40f509:	5b                   	pop    %rbx
  40f50a:	5d                   	pop    %rbp
  40f50b:	41 5c                	pop    %r12
  40f50d:	41 5d                	pop    %r13
  40f50f:	41 5e                	pop    %r14
  40f511:	41 5f                	pop    %r15
  40f513:	c3                   	retq   
  40f514:	0f 1f 40 00          	nopl   0x0(%rax)
  40f518:	4c 89 ed             	mov    %r13,%rbp
  40f51b:	48 0f af e9          	imul   %rcx,%rbp
  40f51f:	e9 2f fe ff ff       	jmpq   40f353 <main._omp_fn.2+0x53>
  40f524:	0f 1f 40 00          	nopl   0x0(%rax)
  40f528:	48 8d 54 24 28       	lea    0x28(%rsp),%rdx
  40f52d:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
  40f532:	48 89 4c 24 10       	mov    %rcx,0x10(%rsp)
  40f537:	44 88 4c 24 07       	mov    %r9b,0x7(%rsp)
  40f53c:	c5 fb 11 4c 24 08    	vmovsd %xmm1,0x8(%rsp)
  40f542:	e8 e9 1c 00 00       	callq  411230 <_ZNSt6vectorIdSaIdEE17_M_realloc_insertIJRKdEEEvN9__gnu_cxx17__normal_iteratorIPdS1_EEDpOT_>
  40f547:	4c 8b 44 24 18       	mov    0x18(%rsp),%r8
  40f54c:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
  40f551:	c5 fb 10 4c 24 08    	vmovsd 0x8(%rsp),%xmm1
  40f557:	44 0f b6 4c 24 07    	movzbl 0x7(%rsp),%r9d
  40f55d:	c5 e0 57 db          	vxorps %xmm3,%xmm3,%xmm3
  40f561:	49 ba 18 7c 4a 7f b9 	movabs $0x9e3779b97f4a7c18,%r10
  40f568:	79 37 9e 
  40f56b:	49 bb f1 f0 f0 f0 f0 	movabs $0xf0f0f0f0f0f0f0f1,%r11
  40f572:	f0 f0 f0 
  40f575:	c5 e9 57 d2          	vxorpd %xmm2,%xmm2,%xmm2
  40f579:	e9 e7 fe ff ff       	jmpq   40f465 <main._omp_fn.2+0x165>
  40f57e:	66 90                	xchg   %ax,%ax

000000000040f580 <_ZNSt6vectorImSaImEE12emplace_backIJmEEERmDpOT_.isra.0>:
  40f580:	48 89 f2             	mov    %rsi,%rdx
  40f583:	48 8b 77 08          	mov    0x8(%rdi),%rsi
  40f587:	48 3b 77 10          	cmp    0x10(%rdi),%rsi
  40f58b:	74 13                	je     40f5a0 <_ZNSt6vectorImSaImEE12emplace_backIJmEEERmDpOT_.isra.0+0x20>
  40f58d:	48 8b 02             	mov    (%rdx),%rax
  40f590:	48 83 c6 08          	add    $0x8,%rsi
  40f594:	48 89 46 f8          	mov    %rax,-0x8(%rsi)
  40f598:	48 89 77 08          	mov    %rsi,0x8(%rdi)
  40f59c:	c3                   	retq   
  40f59d:	0f 1f 00             	nopl   (%rax)
  40f5a0:	e9 db 1d 00 00       	jmpq   411380 <_ZNSt6vectorImSaImEE17_M_realloc_insertIJmEEEvN9__gnu_cxx17__normal_iteratorIPmS1_EEDpOT_>
  40f5a5:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40f5ac:	00 00 00 
  40f5af:	90                   	nop

000000000040f5b0 <_ZNKSt5ctypeIcE8do_widenEc>:
  40f5b0:	89 f0                	mov    %esi,%eax
  40f5b2:	c3                   	retq   
  40f5b3:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40f5ba:	00 00 00 
  40f5bd:	0f 1f 00             	nopl   (%rax)

000000000040f5c0 <_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0>:
  40f5c0:	48 39 fe             	cmp    %rdi,%rsi
  40f5c3:	0f 84 17 01 00 00    	je     40f6e0 <_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0+0x120>
  40f5c9:	41 56                	push   %r14
  40f5cb:	41 54                	push   %r12
  40f5cd:	55                   	push   %rbp
  40f5ce:	48 89 f5             	mov    %rsi,%rbp
  40f5d1:	53                   	push   %rbx
  40f5d2:	48 89 fb             	mov    %rdi,%rbx
  40f5d5:	48 83 ec 18          	sub    $0x18,%rsp
  40f5d9:	4c 8b 76 08          	mov    0x8(%rsi),%r14
  40f5dd:	48 8b 3f             	mov    (%rdi),%rdi
  40f5e0:	48 8b 36             	mov    (%rsi),%rsi
  40f5e3:	48 8b 43 10          	mov    0x10(%rbx),%rax
  40f5e7:	4d 89 f4             	mov    %r14,%r12
  40f5ea:	49 29 f4             	sub    %rsi,%r12
  40f5ed:	48 29 f8             	sub    %rdi,%rax
  40f5f0:	49 39 c4             	cmp    %rax,%r12
  40f5f3:	77 3b                	ja     40f630 <_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0+0x70>
  40f5f5:	4c 8b 43 08          	mov    0x8(%rbx),%r8
  40f5f9:	4c 89 c2             	mov    %r8,%rdx
  40f5fc:	48 29 fa             	sub    %rdi,%rdx
  40f5ff:	49 39 d4             	cmp    %rdx,%r12
  40f602:	0f 87 98 00 00 00    	ja     40f6a0 <_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0+0xe0>
  40f608:	49 39 f6             	cmp    %rsi,%r14
  40f60b:	0f 84 b6 00 00 00    	je     40f6c7 <_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0+0x107>
  40f611:	4c 89 e2             	mov    %r12,%rdx
  40f614:	e8 87 3e ff ff       	callq  4034a0 <memmove@plt>
  40f619:	4c 03 23             	add    (%rbx),%r12
  40f61c:	4c 89 63 08          	mov    %r12,0x8(%rbx)
  40f620:	48 83 c4 18          	add    $0x18,%rsp
  40f624:	5b                   	pop    %rbx
  40f625:	5d                   	pop    %rbp
  40f626:	41 5c                	pop    %r12
  40f628:	41 5e                	pop    %r14
  40f62a:	c3                   	retq   
  40f62b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40f630:	4d 85 e4             	test   %r12,%r12
  40f633:	0f 84 d7 00 00 00    	je     40f710 <_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0+0x150>
  40f639:	48 b8 f8 ff ff ff ff 	movabs $0x7ffffffffffffff8,%rax
  40f640:	ff ff 7f 
  40f643:	49 39 c4             	cmp    %rax,%r12
  40f646:	0f 87 d4 00 00 00    	ja     40f720 <_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0+0x160>
  40f64c:	4c 89 e7             	mov    %r12,%rdi
  40f64f:	48 89 74 24 08       	mov    %rsi,0x8(%rsp)
  40f654:	e8 97 3c ff ff       	callq  4032f0 <_Znwm@plt>
  40f659:	48 8b 74 24 08       	mov    0x8(%rsp),%rsi
  40f65e:	48 89 c5             	mov    %rax,%rbp
  40f661:	49 39 f6             	cmp    %rsi,%r14
  40f664:	74 0b                	je     40f671 <_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0+0xb1>
  40f666:	4c 89 e2             	mov    %r12,%rdx
  40f669:	48 89 ef             	mov    %rbp,%rdi
  40f66c:	e8 1f 3c ff ff       	callq  403290 <memcpy@plt>
  40f671:	48 8b 3b             	mov    (%rbx),%rdi
  40f674:	48 85 ff             	test   %rdi,%rdi
  40f677:	74 0c                	je     40f685 <_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0+0xc5>
  40f679:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  40f67d:	48 29 fe             	sub    %rdi,%rsi
  40f680:	e8 7b 3c ff ff       	callq  403300 <_ZdlPvm@plt>
  40f685:	49 01 ec             	add    %rbp,%r12
  40f688:	48 89 2b             	mov    %rbp,(%rbx)
  40f68b:	4c 89 63 10          	mov    %r12,0x10(%rbx)
  40f68f:	4c 89 63 08          	mov    %r12,0x8(%rbx)
  40f693:	48 83 c4 18          	add    $0x18,%rsp
  40f697:	5b                   	pop    %rbx
  40f698:	5d                   	pop    %rbp
  40f699:	41 5c                	pop    %r12
  40f69b:	41 5e                	pop    %r14
  40f69d:	c3                   	retq   
  40f69e:	66 90                	xchg   %ax,%ax
  40f6a0:	48 85 d2             	test   %rdx,%rdx
  40f6a3:	74 1a                	je     40f6bf <_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0+0xff>
  40f6a5:	e8 f6 3d ff ff       	callq  4034a0 <memmove@plt>
  40f6aa:	4c 8b 43 08          	mov    0x8(%rbx),%r8
  40f6ae:	48 8b 3b             	mov    (%rbx),%rdi
  40f6b1:	4c 89 c2             	mov    %r8,%rdx
  40f6b4:	4c 8b 75 08          	mov    0x8(%rbp),%r14
  40f6b8:	48 8b 75 00          	mov    0x0(%rbp),%rsi
  40f6bc:	48 29 fa             	sub    %rdi,%rdx
  40f6bf:	48 01 d6             	add    %rdx,%rsi
  40f6c2:	4c 39 f6             	cmp    %r14,%rsi
  40f6c5:	75 21                	jne    40f6e8 <_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0+0x128>
  40f6c7:	49 01 fc             	add    %rdi,%r12
  40f6ca:	4c 89 63 08          	mov    %r12,0x8(%rbx)
  40f6ce:	48 83 c4 18          	add    $0x18,%rsp
  40f6d2:	5b                   	pop    %rbx
  40f6d3:	5d                   	pop    %rbp
  40f6d4:	41 5c                	pop    %r12
  40f6d6:	41 5e                	pop    %r14
  40f6d8:	c3                   	retq   
  40f6d9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40f6e0:	c3                   	retq   
  40f6e1:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40f6e8:	4c 89 f2             	mov    %r14,%rdx
  40f6eb:	48 29 f2             	sub    %rsi,%rdx
  40f6ee:	4c 89 c7             	mov    %r8,%rdi
  40f6f1:	e8 aa 3d ff ff       	callq  4034a0 <memmove@plt>
  40f6f6:	4c 03 23             	add    (%rbx),%r12
  40f6f9:	4c 89 63 08          	mov    %r12,0x8(%rbx)
  40f6fd:	48 83 c4 18          	add    $0x18,%rsp
  40f701:	5b                   	pop    %rbx
  40f702:	5d                   	pop    %rbp
  40f703:	41 5c                	pop    %r12
  40f705:	41 5e                	pop    %r14
  40f707:	c3                   	retq   
  40f708:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40f70f:	00 
  40f710:	31 ed                	xor    %ebp,%ebp
  40f712:	e9 4a ff ff ff       	jmpq   40f661 <_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0+0xa1>
  40f717:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40f71e:	00 00 
  40f720:	4d 85 e4             	test   %r12,%r12
  40f723:	79 05                	jns    40f72a <_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0+0x16a>
  40f725:	e8 46 3b ff ff       	callq  403270 <_ZSt28__throw_bad_array_new_lengthv@plt>
  40f72a:	e8 f1 39 ff ff       	callq  403120 <_ZSt17__throw_bad_allocv@plt>
  40f72f:	90                   	nop

000000000040f730 <_ZN8Counters4openEi._omp_fn.0>:
  40f730:	55                   	push   %rbp
  40f731:	48 89 fd             	mov    %rdi,%rbp
  40f734:	53                   	push   %rbx
  40f735:	48 83 ec 58          	sub    $0x58,%rsp
  40f739:	e8 42 3d ff ff       	callq  403480 <omp_get_thread_num@plt>
  40f73e:	48 63 d8             	movslq %eax,%rbx
  40f741:	39 5d 08             	cmp    %ebx,0x8(%rbp)
  40f744:	7f 0a                	jg     40f750 <_ZN8Counters4openEi._omp_fn.0+0x20>
  40f746:	48 83 c4 58          	add    $0x58,%rsp
  40f74a:	5b                   	pop    %rbx
  40f74b:	5d                   	pop    %rbp
  40f74c:	c3                   	retq   
  40f74d:	0f 1f 00             	nopl   (%rax)
  40f750:	48 8b 6d 00          	mov    0x0(%rbp),%rbp
  40f754:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40f758:	48 89 e6             	mov    %rsp,%rsi
  40f75b:	45 31 c9             	xor    %r9d,%r9d
  40f75e:	41 b8 ff ff ff ff    	mov    $0xffffffff,%r8d
  40f764:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
  40f769:	31 d2                	xor    %edx,%edx
  40f76b:	bf 2a 01 00 00       	mov    $0x12a,%edi
  40f770:	31 c0                	xor    %eax,%eax
  40f772:	c5 f9 7f 44 24 10    	vmovdqa %xmm0,0x10(%rsp)
  40f778:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40f77e:	48 c7 44 24 40 00 00 	movq   $0x0,0x40(%rsp)
  40f785:	00 00 
  40f787:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
  40f78e:	c7 44 24 04 48 00 00 	movl   $0x48,0x4(%rsp)
  40f795:	00 
  40f796:	48 c7 44 24 08 00 00 	movq   $0x0,0x8(%rsp)
  40f79d:	00 00 
  40f79f:	48 c7 44 24 20 03 00 	movq   $0x3,0x20(%rsp)
  40f7a6:	00 00 
  40f7a8:	48 c7 44 24 28 60 00 	movq   $0x60,0x28(%rsp)
  40f7af:	00 00 
  40f7b1:	e8 9a 38 ff ff       	callq  403050 <syscall@plt>
  40f7b6:	48 8b 55 00          	mov    0x0(%rbp),%rdx
  40f7ba:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40f7be:	89 04 9a             	mov    %eax,(%rdx,%rbx,4)
  40f7c1:	48 89 e6             	mov    %rsp,%rsi
  40f7c4:	45 31 c9             	xor    %r9d,%r9d
  40f7c7:	41 b8 ff ff ff ff    	mov    $0xffffffff,%r8d
  40f7cd:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
  40f7d2:	31 d2                	xor    %edx,%edx
  40f7d4:	bf 2a 01 00 00       	mov    $0x12a,%edi
  40f7d9:	31 c0                	xor    %eax,%eax
  40f7db:	c5 f9 7f 44 24 10    	vmovdqa %xmm0,0x10(%rsp)
  40f7e1:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40f7e7:	48 c7 44 24 40 00 00 	movq   $0x0,0x40(%rsp)
  40f7ee:	00 00 
  40f7f0:	c7 04 24 04 00 00 00 	movl   $0x4,(%rsp)
  40f7f7:	c7 44 24 04 48 00 00 	movl   $0x48,0x4(%rsp)
  40f7fe:	00 
  40f7ff:	48 c7 44 24 08 b7 02 	movq   $0x2b7,0x8(%rsp)
  40f806:	00 00 
  40f808:	48 c7 44 24 20 03 00 	movq   $0x3,0x20(%rsp)
  40f80f:	00 00 
  40f811:	48 c7 44 24 28 60 00 	movq   $0x60,0x28(%rsp)
  40f818:	00 00 
  40f81a:	e8 31 38 ff ff       	callq  403050 <syscall@plt>
  40f81f:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  40f823:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40f827:	89 04 9a             	mov    %eax,(%rdx,%rbx,4)
  40f82a:	48 89 e6             	mov    %rsp,%rsi
  40f82d:	45 31 c9             	xor    %r9d,%r9d
  40f830:	41 b8 ff ff ff ff    	mov    $0xffffffff,%r8d
  40f836:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
  40f83b:	31 d2                	xor    %edx,%edx
  40f83d:	bf 2a 01 00 00       	mov    $0x12a,%edi
  40f842:	31 c0                	xor    %eax,%eax
  40f844:	c5 f9 7f 44 24 10    	vmovdqa %xmm0,0x10(%rsp)
  40f84a:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40f850:	48 c7 44 24 40 00 00 	movq   $0x0,0x40(%rsp)
  40f857:	00 00 
  40f859:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
  40f860:	c7 44 24 04 48 00 00 	movl   $0x48,0x4(%rsp)
  40f867:	00 
  40f868:	48 c7 44 24 08 01 00 	movq   $0x1,0x8(%rsp)
  40f86f:	00 00 
  40f871:	48 c7 44 24 20 03 00 	movq   $0x3,0x20(%rsp)
  40f878:	00 00 
  40f87a:	48 c7 44 24 28 60 00 	movq   $0x60,0x28(%rsp)
  40f881:	00 00 
  40f883:	e8 c8 37 ff ff       	callq  403050 <syscall@plt>
  40f888:	48 8b 55 30          	mov    0x30(%rbp),%rdx
  40f88c:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40f890:	89 04 9a             	mov    %eax,(%rdx,%rbx,4)
  40f893:	48 89 e6             	mov    %rsp,%rsi
  40f896:	45 31 c9             	xor    %r9d,%r9d
  40f899:	41 b8 ff ff ff ff    	mov    $0xffffffff,%r8d
  40f89f:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
  40f8a4:	31 d2                	xor    %edx,%edx
  40f8a6:	bf 2a 01 00 00       	mov    $0x12a,%edi
  40f8ab:	31 c0                	xor    %eax,%eax
  40f8ad:	c5 f9 7f 44 24 10    	vmovdqa %xmm0,0x10(%rsp)
  40f8b3:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40f8b9:	48 c7 44 24 40 00 00 	movq   $0x0,0x40(%rsp)
  40f8c0:	00 00 
  40f8c2:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
  40f8c9:	c7 44 24 04 48 00 00 	movl   $0x48,0x4(%rsp)
  40f8d0:	00 
  40f8d1:	48 c7 44 24 08 09 00 	movq   $0x9,0x8(%rsp)
  40f8d8:	00 00 
  40f8da:	48 c7 44 24 20 03 00 	movq   $0x3,0x20(%rsp)
  40f8e1:	00 00 
  40f8e3:	48 c7 44 24 28 60 00 	movq   $0x60,0x28(%rsp)
  40f8ea:	00 00 
  40f8ec:	e8 5f 37 ff ff       	callq  403050 <syscall@plt>
  40f8f1:	48 8b 55 48          	mov    0x48(%rbp),%rdx
  40f8f5:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40f8f9:	89 04 9a             	mov    %eax,(%rdx,%rbx,4)
  40f8fc:	48 b8 77 04 00 3c 07 	movabs $0x73c000477,%rax
  40f903:	00 00 00 
  40f906:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40f90c:	48 89 e6             	mov    %rsp,%rsi
  40f90f:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
  40f914:	45 31 c9             	xor    %r9d,%r9d
  40f917:	41 b8 ff ff ff ff    	mov    $0xffffffff,%r8d
  40f91d:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
  40f922:	31 d2                	xor    %edx,%edx
  40f924:	bf 2a 01 00 00       	mov    $0x12a,%edi
  40f929:	31 c0                	xor    %eax,%eax
  40f92b:	c5 f9 7f 44 24 10    	vmovdqa %xmm0,0x10(%rsp)
  40f931:	48 c7 44 24 40 00 00 	movq   $0x0,0x40(%rsp)
  40f938:	00 00 
  40f93a:	c7 04 24 04 00 00 00 	movl   $0x4,(%rsp)
  40f941:	c7 44 24 04 48 00 00 	movl   $0x48,0x4(%rsp)
  40f948:	00 
  40f949:	48 c7 44 24 08 2a 01 	movq   $0x12a,0x8(%rsp)
  40f950:	00 00 
  40f952:	48 c7 44 24 20 03 00 	movq   $0x3,0x20(%rsp)
  40f959:	00 00 
  40f95b:	48 c7 44 24 28 60 00 	movq   $0x60,0x28(%rsp)
  40f962:	00 00 
  40f964:	e8 e7 36 ff ff       	callq  403050 <syscall@plt>
  40f969:	48 8b 55 60          	mov    0x60(%rbp),%rdx
  40f96d:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40f971:	89 04 9a             	mov    %eax,(%rdx,%rbx,4)
  40f974:	48 b8 22 08 f8 bf 0f 	movabs $0xfbff80822,%rax
  40f97b:	00 00 00 
  40f97e:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40f984:	41 b8 ff ff ff ff    	mov    $0xffffffff,%r8d
  40f98a:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
  40f98f:	48 89 e6             	mov    %rsp,%rsi
  40f992:	45 31 c9             	xor    %r9d,%r9d
  40f995:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
  40f99a:	31 d2                	xor    %edx,%edx
  40f99c:	bf 2a 01 00 00       	mov    $0x12a,%edi
  40f9a1:	31 c0                	xor    %eax,%eax
  40f9a3:	48 c7 44 24 40 00 00 	movq   $0x0,0x40(%rsp)
  40f9aa:	00 00 
  40f9ac:	c7 04 24 04 00 00 00 	movl   $0x4,(%rsp)
  40f9b3:	c7 44 24 04 48 00 00 	movl   $0x48,0x4(%rsp)
  40f9ba:	00 
  40f9bb:	48 c7 44 24 08 2b 01 	movq   $0x12b,0x8(%rsp)
  40f9c2:	00 00 
  40f9c4:	48 c7 44 24 20 03 00 	movq   $0x3,0x20(%rsp)
  40f9cb:	00 00 
  40f9cd:	48 c7 44 24 28 60 00 	movq   $0x60,0x28(%rsp)
  40f9d4:	00 00 
  40f9d6:	c5 f9 7f 44 24 10    	vmovdqa %xmm0,0x10(%rsp)
  40f9dc:	e8 6f 36 ff ff       	callq  403050 <syscall@plt>
  40f9e1:	49 89 c0             	mov    %rax,%r8
  40f9e4:	48 8b 45 78          	mov    0x78(%rbp),%rax
  40f9e8:	44 89 04 98          	mov    %r8d,(%rax,%rbx,4)
  40f9ec:	48 83 c4 58          	add    $0x58,%rsp
  40f9f0:	5b                   	pop    %rbx
  40f9f1:	5d                   	pop    %rbp
  40f9f2:	c3                   	retq   
  40f9f3:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40f9fa:	00 00 00 
  40f9fd:	0f 1f 00             	nopl   (%rax)

000000000040fa00 <_ZNSt7__cxx119to_stringEi>:
  40fa00:	41 56                	push   %r14
  40fa02:	89 f0                	mov    %esi,%eax
  40fa04:	c1 f8 1f             	sar    $0x1f,%eax
  40fa07:	41 55                	push   %r13
  40fa09:	41 89 f6             	mov    %esi,%r14d
  40fa0c:	49 89 fd             	mov    %rdi,%r13
  40fa0f:	41 54                	push   %r12
  40fa11:	41 c1 ee 1f          	shr    $0x1f,%r14d
  40fa15:	55                   	push   %rbp
  40fa16:	89 f5                	mov    %esi,%ebp
  40fa18:	31 c5                	xor    %eax,%ebp
  40fa1a:	29 c5                	sub    %eax,%ebp
  40fa1c:	53                   	push   %rbx
  40fa1d:	83 fd 09             	cmp    $0x9,%ebp
  40fa20:	0f 86 86 01 00 00    	jbe    40fbac <_ZNSt7__cxx119to_stringEi+0x1ac>
  40fa26:	83 fd 63             	cmp    $0x63,%ebp
  40fa29:	0f 86 9f 01 00 00    	jbe    40fbce <_ZNSt7__cxx119to_stringEi+0x1ce>
  40fa2f:	81 fd e7 03 00 00    	cmp    $0x3e7,%ebp
  40fa35:	0f 86 b3 01 00 00    	jbe    40fbee <_ZNSt7__cxx119to_stringEi+0x1ee>
  40fa3b:	89 eb                	mov    %ebp,%ebx
  40fa3d:	48 89 da             	mov    %rbx,%rdx
  40fa40:	81 fd 0f 27 00 00    	cmp    $0x270f,%ebp
  40fa46:	0f 86 92 01 00 00    	jbe    40fbde <_ZNSt7__cxx119to_stringEi+0x1de>
  40fa4c:	b9 01 00 00 00       	mov    $0x1,%ecx
  40fa51:	48 bf 4b 59 86 38 d6 	movabs $0x346dc5d63886594b,%rdi
  40fa58:	c5 6d 34 
  40fa5b:	eb 24                	jmp    40fa81 <_ZNSt7__cxx119to_stringEi+0x81>
  40fa5d:	0f 1f 00             	nopl   (%rax)
  40fa60:	83 fa 63             	cmp    $0x63,%edx
  40fa63:	0f 86 c7 00 00 00    	jbe    40fb30 <_ZNSt7__cxx119to_stringEi+0x130>
  40fa69:	81 fa e7 03 00 00    	cmp    $0x3e7,%edx
  40fa6f:	0f 86 1b 01 00 00    	jbe    40fb90 <_ZNSt7__cxx119to_stringEi+0x190>
  40fa75:	81 fa 0f 27 00 00    	cmp    $0x270f,%edx
  40fa7b:	0f 86 1f 01 00 00    	jbe    40fba0 <_ZNSt7__cxx119to_stringEi+0x1a0>
  40fa81:	48 89 d0             	mov    %rdx,%rax
  40fa84:	48 89 d6             	mov    %rdx,%rsi
  40fa87:	48 f7 e7             	mul    %rdi
  40fa8a:	89 c8                	mov    %ecx,%eax
  40fa8c:	83 c1 04             	add    $0x4,%ecx
  40fa8f:	48 c1 ea 0b          	shr    $0xb,%rdx
  40fa93:	48 81 fe 9f 86 01 00 	cmp    $0x1869f,%rsi
  40fa9a:	77 c4                	ja     40fa60 <_ZNSt7__cxx119to_stringEi+0x60>
  40fa9c:	44 8d 60 03          	lea    0x3(%rax),%r12d
  40faa0:	49 8d 45 10          	lea    0x10(%r13),%rax
  40faa4:	49 89 45 00          	mov    %rax,0x0(%r13)
  40faa8:	41 8d 34 0e          	lea    (%r14,%rcx,1),%esi
  40faac:	ba 2d 00 00 00       	mov    $0x2d,%edx
  40fab1:	4c 89 ef             	mov    %r13,%rdi
  40fab4:	e8 97 38 ff ff       	callq  403350 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@plt>
  40fab9:	41 0f b6 ce          	movzbl %r14b,%ecx
  40fabd:	49 03 4d 00          	add    0x0(%r13),%rcx
  40fac1:	eb 07                	jmp    40faca <_ZNSt7__cxx119to_stringEi+0xca>
  40fac3:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40fac8:	89 eb                	mov    %ebp,%ebx
  40faca:	48 69 d3 1f 85 eb 51 	imul   $0x51eb851f,%rbx,%rdx
  40fad1:	89 e8                	mov    %ebp,%eax
  40fad3:	48 c1 ea 25          	shr    $0x25,%rdx
  40fad7:	6b f2 64             	imul   $0x64,%edx,%esi
  40fada:	29 f0                	sub    %esi,%eax
  40fadc:	01 c0                	add    %eax,%eax
  40fade:	8d 78 01             	lea    0x1(%rax),%edi
  40fae1:	0f b6 bf 60 37 41 00 	movzbl 0x413760(%rdi),%edi
  40fae8:	0f b6 80 60 37 41 00 	movzbl 0x413760(%rax),%eax
  40faef:	89 ee                	mov    %ebp,%esi
  40faf1:	89 d5                	mov    %edx,%ebp
  40faf3:	44 89 e2             	mov    %r12d,%edx
  40faf6:	40 88 3c 11          	mov    %dil,(%rcx,%rdx,1)
  40fafa:	41 8d 54 24 ff       	lea    -0x1(%r12),%edx
  40faff:	88 04 11             	mov    %al,(%rcx,%rdx,1)
  40fb02:	41 83 ec 02          	sub    $0x2,%r12d
  40fb06:	81 fe 0f 27 00 00    	cmp    $0x270f,%esi
  40fb0c:	77 ba                	ja     40fac8 <_ZNSt7__cxx119to_stringEi+0xc8>
  40fb0e:	81 fe e7 03 00 00    	cmp    $0x3e7,%esi
  40fb14:	77 4c                	ja     40fb62 <_ZNSt7__cxx119to_stringEi+0x162>
  40fb16:	83 c5 30             	add    $0x30,%ebp
  40fb19:	40 88 29             	mov    %bpl,(%rcx)
  40fb1c:	4c 89 e8             	mov    %r13,%rax
  40fb1f:	5b                   	pop    %rbx
  40fb20:	5d                   	pop    %rbp
  40fb21:	41 5c                	pop    %r12
  40fb23:	41 5d                	pop    %r13
  40fb25:	41 5e                	pop    %r14
  40fb27:	c3                   	retq   
  40fb28:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40fb2f:	00 
  40fb30:	83 c0 05             	add    $0x5,%eax
  40fb33:	41 89 cc             	mov    %ecx,%r12d
  40fb36:	49 8d 55 10          	lea    0x10(%r13),%rdx
  40fb3a:	49 89 55 00          	mov    %rdx,0x0(%r13)
  40fb3e:	41 8d 34 06          	lea    (%r14,%rax,1),%esi
  40fb42:	ba 2d 00 00 00       	mov    $0x2d,%edx
  40fb47:	4c 89 ef             	mov    %r13,%rdi
  40fb4a:	e8 01 38 ff ff       	callq  403350 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@plt>
  40fb4f:	41 0f b6 ce          	movzbl %r14b,%ecx
  40fb53:	49 03 4d 00          	add    0x0(%r13),%rcx
  40fb57:	89 eb                	mov    %ebp,%ebx
  40fb59:	83 fd 63             	cmp    $0x63,%ebp
  40fb5c:	0f 87 68 ff ff ff    	ja     40faca <_ZNSt7__cxx119to_stringEi+0xca>
  40fb62:	01 ed                	add    %ebp,%ebp
  40fb64:	8d 45 01             	lea    0x1(%rbp),%eax
  40fb67:	0f b6 80 60 37 41 00 	movzbl 0x413760(%rax),%eax
  40fb6e:	0f b6 ad 60 37 41 00 	movzbl 0x413760(%rbp),%ebp
  40fb75:	88 41 01             	mov    %al,0x1(%rcx)
  40fb78:	40 88 29             	mov    %bpl,(%rcx)
  40fb7b:	4c 89 e8             	mov    %r13,%rax
  40fb7e:	5b                   	pop    %rbx
  40fb7f:	5d                   	pop    %rbp
  40fb80:	41 5c                	pop    %r12
  40fb82:	41 5d                	pop    %r13
  40fb84:	41 5e                	pop    %r14
  40fb86:	c3                   	retq   
  40fb87:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40fb8e:	00 00 
  40fb90:	8d 48 06             	lea    0x6(%rax),%ecx
  40fb93:	44 8d 60 05          	lea    0x5(%rax),%r12d
  40fb97:	e9 04 ff ff ff       	jmpq   40faa0 <_ZNSt7__cxx119to_stringEi+0xa0>
  40fb9c:	0f 1f 40 00          	nopl   0x0(%rax)
  40fba0:	8d 48 07             	lea    0x7(%rax),%ecx
  40fba3:	44 8d 60 06          	lea    0x6(%rax),%r12d
  40fba7:	e9 f4 fe ff ff       	jmpq   40faa0 <_ZNSt7__cxx119to_stringEi+0xa0>
  40fbac:	48 8d 47 10          	lea    0x10(%rdi),%rax
  40fbb0:	48 89 07             	mov    %rax,(%rdi)
  40fbb3:	41 8d 76 01          	lea    0x1(%r14),%esi
  40fbb7:	ba 2d 00 00 00       	mov    $0x2d,%edx
  40fbbc:	e8 8f 37 ff ff       	callq  403350 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@plt>
  40fbc1:	41 0f b6 ce          	movzbl %r14b,%ecx
  40fbc5:	49 03 4d 00          	add    0x0(%r13),%rcx
  40fbc9:	e9 48 ff ff ff       	jmpq   40fb16 <_ZNSt7__cxx119to_stringEi+0x116>
  40fbce:	b8 02 00 00 00       	mov    $0x2,%eax
  40fbd3:	41 bc 01 00 00 00    	mov    $0x1,%r12d
  40fbd9:	e9 58 ff ff ff       	jmpq   40fb36 <_ZNSt7__cxx119to_stringEi+0x136>
  40fbde:	41 bc 03 00 00 00    	mov    $0x3,%r12d
  40fbe4:	b9 04 00 00 00       	mov    $0x4,%ecx
  40fbe9:	e9 b2 fe ff ff       	jmpq   40faa0 <_ZNSt7__cxx119to_stringEi+0xa0>
  40fbee:	41 bc 02 00 00 00    	mov    $0x2,%r12d
  40fbf4:	b9 03 00 00 00       	mov    $0x3,%ecx
  40fbf9:	89 eb                	mov    %ebp,%ebx
  40fbfb:	e9 a0 fe ff ff       	jmpq   40faa0 <_ZNSt7__cxx119to_stringEi+0xa0>

000000000040fc00 <_ZNSt10filesystem7__cxx114pathD1Ev>:
  40fc00:	53                   	push   %rbx
  40fc01:	48 89 fb             	mov    %rdi,%rbx
  40fc04:	48 8b 77 20          	mov    0x20(%rdi),%rsi
  40fc08:	48 85 f6             	test   %rsi,%rsi
  40fc0b:	74 09                	je     40fc16 <_ZNSt10filesystem7__cxx114pathD1Ev+0x16>
  40fc0d:	48 8d 7f 20          	lea    0x20(%rdi),%rdi
  40fc11:	e8 8a 34 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40fc16:	48 8b 3b             	mov    (%rbx),%rdi
  40fc19:	48 8d 43 10          	lea    0x10(%rbx),%rax
  40fc1d:	48 39 c7             	cmp    %rax,%rdi
  40fc20:	74 0e                	je     40fc30 <_ZNSt10filesystem7__cxx114pathD1Ev+0x30>
  40fc22:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  40fc26:	5b                   	pop    %rbx
  40fc27:	48 ff c6             	inc    %rsi
  40fc2a:	e9 d1 36 ff ff       	jmpq   403300 <_ZdlPvm@plt>
  40fc2f:	90                   	nop
  40fc30:	5b                   	pop    %rbx
  40fc31:	c3                   	retq   
  40fc32:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40fc39:	00 00 00 
  40fc3c:	0f 1f 40 00          	nopl   0x0(%rax)

000000000040fc40 <_ZN11PerfControl4sendEPKc>:
  40fc40:	55                   	push   %rbp
  40fc41:	48 89 f5             	mov    %rsi,%rbp
  40fc44:	53                   	push   %rbx
  40fc45:	48 89 fb             	mov    %rdi,%rbx
  40fc48:	48 89 f7             	mov    %rsi,%rdi
  40fc4b:	48 83 ec 18          	sub    $0x18,%rsp
  40fc4f:	e8 0c 35 ff ff       	callq  403160 <strlen@plt>
  40fc54:	8b 3b                	mov    (%rbx),%edi
  40fc56:	48 89 c2             	mov    %rax,%rdx
  40fc59:	48 89 ee             	mov    %rbp,%rsi
  40fc5c:	e8 af 34 ff ff       	callq  403110 <write@plt>
  40fc61:	48 85 c0             	test   %rax,%rax
  40fc64:	78 30                	js     40fc96 <_ZN11PerfControl4sendEPKc+0x56>
  40fc66:	c6 44 24 0f 00       	movb   $0x0,0xf(%rsp)
  40fc6b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40fc70:	8b 7b 04             	mov    0x4(%rbx),%edi
  40fc73:	ba 01 00 00 00       	mov    $0x1,%edx
  40fc78:	48 8d 74 24 0f       	lea    0xf(%rsp),%rsi
  40fc7d:	e8 6e 37 ff ff       	callq  4033f0 <read@plt>
  40fc82:	48 83 f8 01          	cmp    $0x1,%rax
  40fc86:	75 3a                	jne    40fcc2 <_ZN11PerfControl4sendEPKc+0x82>
  40fc88:	80 7c 24 0f 0a       	cmpb   $0xa,0xf(%rsp)
  40fc8d:	75 e1                	jne    40fc70 <_ZN11PerfControl4sendEPKc+0x30>
  40fc8f:	48 83 c4 18          	add    $0x18,%rsp
  40fc93:	5b                   	pop    %rbx
  40fc94:	5d                   	pop    %rbp
  40fc95:	c3                   	retq   
  40fc96:	bf 10 00 00 00       	mov    $0x10,%edi
  40fc9b:	e8 d0 34 ff ff       	callq  403170 <__cxa_allocate_exception@plt>
  40fca0:	48 89 c7             	mov    %rax,%rdi
  40fca3:	be 64 36 41 00       	mov    $0x413664,%esi
  40fca8:	48 89 c5             	mov    %rax,%rbp
  40fcab:	e8 90 34 ff ff       	callq  403140 <_ZNSt13runtime_errorC1EPKc@plt>
  40fcb0:	ba 10 33 40 00       	mov    $0x403310,%edx
  40fcb5:	be a0 6d 41 00       	mov    $0x416da0,%esi
  40fcba:	48 89 ef             	mov    %rbp,%rdi
  40fcbd:	e8 1e 38 ff ff       	callq  4034e0 <__cxa_throw@plt>
  40fcc2:	bf 10 00 00 00       	mov    $0x10,%edi
  40fcc7:	e8 a4 34 ff ff       	callq  403170 <__cxa_allocate_exception@plt>
  40fccc:	48 89 c7             	mov    %rax,%rdi
  40fccf:	be 7e 36 41 00       	mov    $0x41367e,%esi
  40fcd4:	48 89 c5             	mov    %rax,%rbp
  40fcd7:	e8 64 34 ff ff       	callq  403140 <_ZNSt13runtime_errorC1EPKc@plt>
  40fcdc:	eb d2                	jmp    40fcb0 <_ZN11PerfControl4sendEPKc+0x70>
  40fcde:	48 89 c3             	mov    %rax,%rbx
  40fce1:	eb 02                	jmp    40fce5 <_ZN11PerfControl4sendEPKc+0xa5>
  40fce3:	eb f9                	jmp    40fcde <_ZN11PerfControl4sendEPKc+0x9e>
  40fce5:	48 89 ef             	mov    %rbp,%rdi
  40fce8:	c5 f8 77             	vzeroupper 
  40fceb:	e8 30 35 ff ff       	callq  403220 <__cxa_free_exception@plt>
  40fcf0:	48 89 df             	mov    %rbx,%rdi
  40fcf3:	e8 08 38 ff ff       	callq  403500 <_Unwind_Resume@plt>
  40fcf8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40fcff:	00 

000000000040fd00 <_ZN11PerfControlC1Ev>:
  40fd00:	41 57                	push   %r15
  40fd02:	41 56                	push   %r14
  40fd04:	41 55                	push   %r13
  40fd06:	41 54                	push   %r12
  40fd08:	55                   	push   %rbp
  40fd09:	53                   	push   %rbx
  40fd0a:	48 89 fb             	mov    %rdi,%rbx
  40fd0d:	48 83 ec 38          	sub    $0x38,%rsp
  40fd11:	48 c7 07 ff ff ff ff 	movq   $0xffffffffffffffff,(%rdi)
  40fd18:	48 c7 47 08 00 00 00 	movq   $0x0,0x8(%rdi)
  40fd1f:	00 
  40fd20:	48 c7 47 10 00 00 00 	movq   $0x0,0x10(%rdi)
  40fd27:	00 
  40fd28:	bf 96 36 41 00       	mov    $0x413696,%edi
  40fd2d:	e8 4e 36 ff ff       	callq  403380 <getenv@plt>
  40fd32:	bf a7 36 41 00       	mov    $0x4136a7,%edi
  40fd37:	48 89 c5             	mov    %rax,%rbp
  40fd3a:	e8 41 36 ff ff       	callq  403380 <getenv@plt>
  40fd3f:	bf b8 36 41 00       	mov    $0x4136b8,%edi
  40fd44:	49 89 c4             	mov    %rax,%r12
  40fd47:	e8 34 36 ff ff       	callq  403380 <getenv@plt>
  40fd4c:	48 85 ed             	test   %rbp,%rbp
  40fd4f:	74 0b                	je     40fd5c <_ZN11PerfControlC1Ev+0x5c>
  40fd51:	4d 85 e4             	test   %r12,%r12
  40fd54:	74 06                	je     40fd5c <_ZN11PerfControlC1Ev+0x5c>
  40fd56:	80 7d 00 00          	cmpb   $0x0,0x0(%rbp)
  40fd5a:	75 14                	jne    40fd70 <_ZN11PerfControlC1Ev+0x70>
  40fd5c:	48 83 c4 38          	add    $0x38,%rsp
  40fd60:	5b                   	pop    %rbx
  40fd61:	5d                   	pop    %rbp
  40fd62:	41 5c                	pop    %r12
  40fd64:	41 5d                	pop    %r13
  40fd66:	41 5e                	pop    %r14
  40fd68:	41 5f                	pop    %r15
  40fd6a:	c3                   	retq   
  40fd6b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40fd70:	49 89 c5             	mov    %rax,%r13
  40fd73:	48 85 c0             	test   %rax,%rax
  40fd76:	74 76                	je     40fdee <_ZN11PerfControlC1Ev+0xee>
  40fd78:	4c 8d 74 24 20       	lea    0x20(%rsp),%r14
  40fd7d:	48 89 c7             	mov    %rax,%rdi
  40fd80:	4c 89 74 24 10       	mov    %r14,0x10(%rsp)
  40fd85:	e8 d6 33 ff ff       	callq  403160 <strlen@plt>
  40fd8a:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  40fd8f:	49 89 c7             	mov    %rax,%r15
  40fd92:	48 83 f8 0f          	cmp    $0xf,%rax
  40fd96:	0f 87 bc 00 00 00    	ja     40fe58 <_ZN11PerfControlC1Ev+0x158>
  40fd9c:	48 83 f8 01          	cmp    $0x1,%rax
  40fda0:	0f 85 a2 00 00 00    	jne    40fe48 <_ZN11PerfControlC1Ev+0x148>
  40fda6:	41 0f b6 55 00       	movzbl 0x0(%r13),%edx
  40fdab:	88 54 24 20          	mov    %dl,0x20(%rsp)
  40fdaf:	4c 89 f2             	mov    %r14,%rdx
  40fdb2:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  40fdb7:	c6 04 02 00          	movb   $0x0,(%rdx,%rax,1)
  40fdbb:	48 8d 7c 24 10       	lea    0x10(%rsp),%rdi
  40fdc0:	be cc 36 41 00       	mov    $0x4136cc,%esi
  40fdc5:	e8 f6 32 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  40fdca:	48 8b 7c 24 10       	mov    0x10(%rsp),%rdi
  40fdcf:	41 89 c5             	mov    %eax,%r13d
  40fdd2:	4c 39 f7             	cmp    %r14,%rdi
  40fdd5:	74 0e                	je     40fde5 <_ZN11PerfControlC1Ev+0xe5>
  40fdd7:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
  40fddc:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40fde0:	e8 1b 35 ff ff       	callq  403300 <_ZdlPvm@plt>
  40fde5:	45 85 ed             	test   %r13d,%r13d
  40fde8:	0f 85 6e ff ff ff    	jne    40fd5c <_ZN11PerfControlC1Ev+0x5c>
  40fdee:	be 01 00 00 00       	mov    $0x1,%esi
  40fdf3:	48 89 ef             	mov    %rbp,%rdi
  40fdf6:	31 c0                	xor    %eax,%eax
  40fdf8:	e8 33 34 ff ff       	callq  403230 <open@plt>
  40fdfd:	89 03                	mov    %eax,(%rbx)
  40fdff:	31 f6                	xor    %esi,%esi
  40fe01:	31 c0                	xor    %eax,%eax
  40fe03:	4c 89 e7             	mov    %r12,%rdi
  40fe06:	e8 25 34 ff ff       	callq  403230 <open@plt>
  40fe0b:	89 43 04             	mov    %eax,0x4(%rbx)
  40fe0e:	0b 03                	or     (%rbx),%eax
  40fe10:	0f 89 46 ff ff ff    	jns    40fd5c <_ZN11PerfControlC1Ev+0x5c>
  40fe16:	bf 10 00 00 00       	mov    $0x10,%edi
  40fe1b:	e8 50 33 ff ff       	callq  403170 <__cxa_allocate_exception@plt>
  40fe20:	48 89 c7             	mov    %rax,%rdi
  40fe23:	be d0 36 41 00       	mov    $0x4136d0,%esi
  40fe28:	48 89 c5             	mov    %rax,%rbp
  40fe2b:	e8 10 33 ff ff       	callq  403140 <_ZNSt13runtime_errorC1EPKc@plt>
  40fe30:	ba 10 33 40 00       	mov    $0x403310,%edx
  40fe35:	be a0 6d 41 00       	mov    $0x416da0,%esi
  40fe3a:	48 89 ef             	mov    %rbp,%rdi
  40fe3d:	e8 9e 36 ff ff       	callq  4034e0 <__cxa_throw@plt>
  40fe42:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40fe48:	48 85 c0             	test   %rax,%rax
  40fe4b:	75 48                	jne    40fe95 <_ZN11PerfControlC1Ev+0x195>
  40fe4d:	4c 89 f2             	mov    %r14,%rdx
  40fe50:	e9 5d ff ff ff       	jmpq   40fdb2 <_ZN11PerfControlC1Ev+0xb2>
  40fe55:	0f 1f 00             	nopl   (%rax)
  40fe58:	48 8d 7c 24 10       	lea    0x10(%rsp),%rdi
  40fe5d:	31 d2                	xor    %edx,%edx
  40fe5f:	48 8d 74 24 08       	lea    0x8(%rsp),%rsi
  40fe64:	e8 a7 36 ff ff       	callq  403510 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40fe69:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
  40fe6e:	48 89 c7             	mov    %rax,%rdi
  40fe71:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
  40fe76:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
  40fe7b:	4c 89 fa             	mov    %r15,%rdx
  40fe7e:	4c 89 ee             	mov    %r13,%rsi
  40fe81:	e8 0a 34 ff ff       	callq  403290 <memcpy@plt>
  40fe86:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
  40fe8b:	48 8b 54 24 10       	mov    0x10(%rsp),%rdx
  40fe90:	e9 1d ff ff ff       	jmpq   40fdb2 <_ZN11PerfControlC1Ev+0xb2>
  40fe95:	4c 89 f7             	mov    %r14,%rdi
  40fe98:	eb e1                	jmp    40fe7b <_ZN11PerfControlC1Ev+0x17b>
  40fe9a:	49 89 c4             	mov    %rax,%r12
  40fe9d:	48 89 ef             	mov    %rbp,%rdi
  40fea0:	c5 f8 77             	vzeroupper 
  40fea3:	e8 78 33 ff ff       	callq  403220 <__cxa_free_exception@plt>
  40fea8:	4c 89 e7             	mov    %r12,%rdi
  40feab:	e8 50 36 ff ff       	callq  403500 <_Unwind_Resume@plt>

000000000040feb0 <_ZN11PerfControlD1Ev>:
  40feb0:	53                   	push   %rbx
  40feb1:	48 89 fb             	mov    %rdi,%rbx
  40feb4:	8b 3f                	mov    (%rdi),%edi
  40feb6:	85 ff                	test   %edi,%edi
  40feb8:	78 05                	js     40febf <_ZN11PerfControlD1Ev+0xf>
  40feba:	e8 b1 36 ff ff       	callq  403570 <close@plt>
  40febf:	8b 7b 04             	mov    0x4(%rbx),%edi
  40fec2:	85 ff                	test   %edi,%edi
  40fec4:	79 0a                	jns    40fed0 <_ZN11PerfControlD1Ev+0x20>
  40fec6:	5b                   	pop    %rbx
  40fec7:	c3                   	retq   
  40fec8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40fecf:	00 
  40fed0:	e8 9b 36 ff ff       	callq  403570 <close@plt>
  40fed5:	5b                   	pop    %rbx
  40fed6:	c3                   	retq   
  40fed7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40fede:	00 00 

000000000040fee0 <_ZN8Counters4openEi>:
  40fee0:	41 57                	push   %r15
  40fee2:	48 8d 47 18          	lea    0x18(%rdi),%rax
  40fee6:	41 56                	push   %r14
  40fee8:	49 89 fe             	mov    %rdi,%r14
  40feeb:	41 55                	push   %r13
  40feed:	41 54                	push   %r12
  40feef:	55                   	push   %rbp
  40fef0:	48 89 fd             	mov    %rdi,%rbp
  40fef3:	53                   	push   %rbx
  40fef4:	48 63 de             	movslq %esi,%rbx
  40fef7:	4c 8d 24 9d 00 00 00 	lea    0x0(,%rbx,4),%r12
  40fefe:	00 
  40feff:	48 83 ec 48          	sub    $0x48,%rsp
  40ff03:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  40ff08:	48 8d 47 30          	lea    0x30(%rdi),%rax
  40ff0c:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
  40ff11:	48 8d 47 48          	lea    0x48(%rdi),%rax
  40ff15:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
  40ff1a:	48 8d 47 60          	lea    0x60(%rdi),%rax
  40ff1e:	c4 e1 f9 6e c0       	vmovq  %rax,%xmm0
  40ff23:	48 8d 47 78          	lea    0x78(%rdi),%rax
  40ff27:	c4 e3 f9 22 c0 01    	vpinsrq $0x1,%rax,%xmm0,%xmm0
  40ff2d:	89 74 24 0c          	mov    %esi,0xc(%rsp)
  40ff31:	48 89 7c 24 10       	mov    %rdi,0x10(%rsp)
  40ff36:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40ff3c:	4c 8d 7c 24 18       	lea    0x18(%rsp),%r15
  40ff41:	eb 5a                	jmp    40ff9d <_ZN8Counters4openEi+0xbd>
  40ff43:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40ff48:	4c 39 ef             	cmp    %r13,%rdi
  40ff4b:	74 12                	je     40ff5f <_ZN8Counters4openEi+0x7f>
  40ff4d:	be ff 00 00 00       	mov    $0xff,%esi
  40ff52:	4c 89 14 24          	mov    %r10,(%rsp)
  40ff56:	e8 45 32 ff ff       	callq  4031a0 <memset@plt>
  40ff5b:	4c 8b 14 24          	mov    (%rsp),%r10
  40ff5f:	48 89 da             	mov    %rbx,%rdx
  40ff62:	4c 29 d2             	sub    %r10,%rdx
  40ff65:	48 c1 e2 02          	shl    $0x2,%rdx
  40ff69:	4d 8d 54 15 00       	lea    0x0(%r13,%rdx,1),%r10
  40ff6e:	4d 39 d5             	cmp    %r10,%r13
  40ff71:	74 15                	je     40ff88 <_ZN8Counters4openEi+0xa8>
  40ff73:	be ff 00 00 00       	mov    $0xff,%esi
  40ff78:	4c 89 ef             	mov    %r13,%rdi
  40ff7b:	4c 89 14 24          	mov    %r10,(%rsp)
  40ff7f:	e8 1c 32 ff ff       	callq  4031a0 <memset@plt>
  40ff84:	4c 8b 14 24          	mov    (%rsp),%r10
  40ff88:	4d 89 56 08          	mov    %r10,0x8(%r14)
  40ff8c:	48 8d 44 24 40       	lea    0x40(%rsp),%rax
  40ff91:	4c 39 f8             	cmp    %r15,%rax
  40ff94:	74 72                	je     410008 <_ZN8Counters4openEi+0x128>
  40ff96:	4d 8b 37             	mov    (%r15),%r14
  40ff99:	49 83 c7 08          	add    $0x8,%r15
  40ff9d:	49 8b 3e             	mov    (%r14),%rdi
  40ffa0:	49 8b 76 10          	mov    0x10(%r14),%rsi
  40ffa4:	48 29 fe             	sub    %rdi,%rsi
  40ffa7:	48 89 f0             	mov    %rsi,%rax
  40ffaa:	48 c1 f8 02          	sar    $0x2,%rax
  40ffae:	48 39 c3             	cmp    %rax,%rbx
  40ffb1:	0f 87 b9 00 00 00    	ja     410070 <_ZN8Counters4openEi+0x190>
  40ffb7:	4d 8b 6e 08          	mov    0x8(%r14),%r13
  40ffbb:	4c 89 ea             	mov    %r13,%rdx
  40ffbe:	48 29 fa             	sub    %rdi,%rdx
  40ffc1:	49 89 d2             	mov    %rdx,%r10
  40ffc4:	49 c1 fa 02          	sar    $0x2,%r10
  40ffc8:	4c 39 d3             	cmp    %r10,%rbx
  40ffcb:	0f 87 77 ff ff ff    	ja     40ff48 <_ZN8Counters4openEi+0x68>
  40ffd1:	49 89 fa             	mov    %rdi,%r10
  40ffd4:	48 85 db             	test   %rbx,%rbx
  40ffd7:	74 1d                	je     40fff6 <_ZN8Counters4openEi+0x116>
  40ffd9:	4d 01 e2             	add    %r12,%r10
  40ffdc:	4c 39 d7             	cmp    %r10,%rdi
  40ffdf:	74 15                	je     40fff6 <_ZN8Counters4openEi+0x116>
  40ffe1:	4c 89 e2             	mov    %r12,%rdx
  40ffe4:	be ff 00 00 00       	mov    $0xff,%esi
  40ffe9:	4c 89 14 24          	mov    %r10,(%rsp)
  40ffed:	e8 ae 31 ff ff       	callq  4031a0 <memset@plt>
  40fff2:	4c 8b 14 24          	mov    (%rsp),%r10
  40fff6:	4d 39 d5             	cmp    %r10,%r13
  40fff9:	75 8d                	jne    40ff88 <_ZN8Counters4openEi+0xa8>
  40fffb:	48 8d 44 24 40       	lea    0x40(%rsp),%rax
  410000:	4c 39 f8             	cmp    %r15,%rax
  410003:	75 91                	jne    40ff96 <_ZN8Counters4openEi+0xb6>
  410005:	0f 1f 00             	nopl   (%rax)
  410008:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  41000c:	48 8d 74 24 10       	lea    0x10(%rsp),%rsi
  410011:	89 c2                	mov    %eax,%edx
  410013:	31 c9                	xor    %ecx,%ecx
  410015:	bf 30 f7 40 00       	mov    $0x40f730,%edi
  41001a:	48 89 6c 24 10       	mov    %rbp,0x10(%rsp)
  41001f:	89 44 24 18          	mov    %eax,0x18(%rsp)
  410023:	e8 08 34 ff ff       	callq  403430 <GOMP_parallel@plt>
  410028:	48 8b 55 00          	mov    0x0(%rbp),%rdx
  41002c:	48 8b 75 08          	mov    0x8(%rbp),%rsi
  410030:	c6 85 90 00 00 00 01 	movb   $0x1,0x90(%rbp)
  410037:	48 39 d6             	cmp    %rdx,%rsi
  41003a:	74 24                	je     410060 <_ZN8Counters4openEi+0x180>
  41003c:	b9 01 00 00 00       	mov    $0x1,%ecx
  410041:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  410048:	8b 02                	mov    (%rdx),%eax
  41004a:	48 83 c2 04          	add    $0x4,%rdx
  41004e:	f7 d0                	not    %eax
  410050:	c1 e8 1f             	shr    $0x1f,%eax
  410053:	21 c1                	and    %eax,%ecx
  410055:	48 39 f2             	cmp    %rsi,%rdx
  410058:	75 ee                	jne    410048 <_ZN8Counters4openEi+0x168>
  41005a:	88 8d 90 00 00 00    	mov    %cl,0x90(%rbp)
  410060:	48 83 c4 48          	add    $0x48,%rsp
  410064:	5b                   	pop    %rbx
  410065:	5d                   	pop    %rbp
  410066:	41 5c                	pop    %r12
  410068:	41 5d                	pop    %r13
  41006a:	41 5e                	pop    %r14
  41006c:	41 5f                	pop    %r15
  41006e:	c3                   	retq   
  41006f:	90                   	nop
  410070:	48 b8 ff ff ff ff ff 	movabs $0x1fffffffffffffff,%rax
  410077:	ff ff 1f 
  41007a:	48 39 c3             	cmp    %rax,%rbx
  41007d:	77 7b                	ja     4100fa <_ZN8Counters4openEi+0x21a>
  41007f:	48 85 db             	test   %rbx,%rbx
  410082:	74 5c                	je     4100e0 <_ZN8Counters4openEi+0x200>
  410084:	4c 89 e7             	mov    %r12,%rdi
  410087:	e8 64 32 ff ff       	callq  4032f0 <_Znwm@plt>
  41008c:	4e 8d 2c 20          	lea    (%rax,%r12,1),%r13
  410090:	49 89 c2             	mov    %rax,%r10
  410093:	49 39 c5             	cmp    %rax,%r13
  410096:	74 53                	je     4100eb <_ZN8Counters4openEi+0x20b>
  410098:	be ff 00 00 00       	mov    $0xff,%esi
  41009d:	48 89 c7             	mov    %rax,%rdi
  4100a0:	4c 89 e2             	mov    %r12,%rdx
  4100a3:	e8 f8 30 ff ff       	callq  4031a0 <memset@plt>
  4100a8:	49 8b 3e             	mov    (%r14),%rdi
  4100ab:	49 8b 76 10          	mov    0x10(%r14),%rsi
  4100af:	49 89 c2             	mov    %rax,%r10
  4100b2:	48 29 fe             	sub    %rdi,%rsi
  4100b5:	4c 89 e8             	mov    %r13,%rax
  4100b8:	c4 c1 f9 6e ca       	vmovq  %r10,%xmm1
  4100bd:	c4 c3 f1 22 c5 01    	vpinsrq $0x1,%r13,%xmm1,%xmm0
  4100c3:	49 89 46 10          	mov    %rax,0x10(%r14)
  4100c7:	c4 c1 7a 7f 06       	vmovdqu %xmm0,(%r14)
  4100cc:	48 85 ff             	test   %rdi,%rdi
  4100cf:	0f 84 b7 fe ff ff    	je     40ff8c <_ZN8Counters4openEi+0xac>
  4100d5:	e8 26 32 ff ff       	callq  403300 <_ZdlPvm@plt>
  4100da:	e9 ad fe ff ff       	jmpq   40ff8c <_ZN8Counters4openEi+0xac>
  4100df:	90                   	nop
  4100e0:	4c 89 e0             	mov    %r12,%rax
  4100e3:	45 31 d2             	xor    %r10d,%r10d
  4100e6:	45 31 ed             	xor    %r13d,%r13d
  4100e9:	eb cd                	jmp    4100b8 <_ZN8Counters4openEi+0x1d8>
  4100eb:	49 8b 3e             	mov    (%r14),%rdi
  4100ee:	49 8b 76 10          	mov    0x10(%r14),%rsi
  4100f2:	4c 89 e8             	mov    %r13,%rax
  4100f5:	48 29 fe             	sub    %rdi,%rsi
  4100f8:	eb be                	jmp    4100b8 <_ZN8Counters4openEi+0x1d8>
  4100fa:	bf f8 36 41 00       	mov    $0x4136f8,%edi
  4100ff:	e8 7c 30 ff ff       	callq  403180 <_ZSt20__throw_length_errorPKc@plt>
  410104:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  41010b:	00 00 00 
  41010e:	66 90                	xchg   %ax,%ax

0000000000410110 <_ZNK8Counters4readEv>:
  410110:	55                   	push   %rbp
  410111:	48 89 e5             	mov    %rsp,%rbp
  410114:	41 57                	push   %r15
  410116:	41 56                	push   %r14
  410118:	41 55                	push   %r13
  41011a:	41 54                	push   %r12
  41011c:	49 89 fc             	mov    %rdi,%r12
  41011f:	53                   	push   %rbx
  410120:	48 83 ec 38          	sub    $0x38,%rsp
  410124:	c5 fd 28 05 74 38 00 	vmovapd 0x3874(%rip),%ymm0        # 4139a0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x240>
  41012b:	00 
  41012c:	48 8b 05 85 38 00 00 	mov    0x3885(%rip),%rax        # 4139b8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x258>
  410133:	44 0f b6 b6 90 00 00 	movzbl 0x90(%rsi),%r14d
  41013a:	00 
  41013b:	c5 fd 11 47 08       	vmovupd %ymm0,0x8(%rdi)
  410140:	c6 07 00             	movb   $0x0,(%rdi)
  410143:	c5 fb 12 05 6d 38 00 	vmovddup 0x386d(%rip),%xmm0        # 4139b8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x258>
  41014a:	00 
  41014b:	48 89 47 38          	mov    %rax,0x38(%rdi)
  41014f:	c7 47 40 00 00 00 00 	movl   $0x0,0x40(%rdi)
  410156:	c5 f9 11 47 28       	vmovupd %xmm0,0x28(%rdi)
  41015b:	45 84 f6             	test   %r14b,%r14b
  41015e:	0f 84 44 01 00 00    	je     4102a8 <_ZNK8Counters4readEv+0x198>
  410164:	48 8b 4e 08          	mov    0x8(%rsi),%rcx
  410168:	48 8b 16             	mov    (%rsi),%rdx
  41016b:	48 89 c8             	mov    %rcx,%rax
  41016e:	48 29 d0             	sub    %rdx,%rax
  410171:	48 c1 f8 02          	sar    $0x2,%rax
  410175:	c6 07 01             	movb   $0x1,(%rdi)
  410178:	89 47 40             	mov    %eax,0x40(%rdi)
  41017b:	48 89 f3             	mov    %rsi,%rbx
  41017e:	48 39 d1             	cmp    %rdx,%rcx
  410181:	0f 84 8c 03 00 00    	je     410513 <_ZNK8Counters4readEv+0x403>
  410187:	45 31 ff             	xor    %r15d,%r15d
  41018a:	c5 f8 77             	vzeroupper 
  41018d:	eb 1e                	jmp    4101ad <_ZNK8Counters4readEv+0x9d>
  41018f:	90                   	nop
  410190:	45 31 f6             	xor    %r14d,%r14d
  410193:	48 8b 13             	mov    (%rbx),%rdx
  410196:	48 8b 43 08          	mov    0x8(%rbx),%rax
  41019a:	49 ff c7             	inc    %r15
  41019d:	48 29 d0             	sub    %rdx,%rax
  4101a0:	48 c1 f8 02          	sar    $0x2,%rax
  4101a4:	49 39 c7             	cmp    %rax,%r15
  4101a7:	0f 83 23 01 00 00    	jae    4102d0 <_ZNK8Counters4readEv+0x1c0>
  4101ad:	42 8b 3c ba          	mov    (%rdx,%r15,4),%edi
  4101b1:	48 8d 74 24 10       	lea    0x10(%rsp),%rsi
  4101b6:	ba 18 00 00 00       	mov    $0x18,%edx
  4101bb:	4e 8d 2c bd 00 00 00 	lea    0x0(,%r15,4),%r13
  4101c2:	00 
  4101c3:	e8 28 32 ff ff       	callq  4033f0 <read@plt>
  4101c8:	48 83 f8 18          	cmp    $0x18,%rax
  4101cc:	0f 85 ee 00 00 00    	jne    4102c0 <_ZNK8Counters4readEv+0x1b0>
  4101d2:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
  4101d7:	48 85 c0             	test   %rax,%rax
  4101da:	0f 84 e0 00 00 00    	je     4102c0 <_ZNK8Counters4readEv+0x1b0>
  4101e0:	c5 f0 57 c9          	vxorps %xmm1,%xmm1,%xmm1
  4101e4:	62 f1 f7 08 7b d0    	vcvtusi2sd %rax,%xmm1,%xmm2
  4101ea:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
  4101ef:	ba 01 00 00 00       	mov    $0x1,%edx
  4101f4:	48 85 c0             	test   %rax,%rax
  4101f7:	48 0f 45 d0          	cmovne %rax,%rdx
  4101fb:	62 f1 f7 08 7b d8    	vcvtusi2sd %rax,%xmm1,%xmm3
  410201:	62 f1 f7 08 7b c2    	vcvtusi2sd %rdx,%xmm1,%xmm0
  410207:	48 8b 43 18          	mov    0x18(%rbx),%rax
  41020b:	42 8b 3c 28          	mov    (%rax,%r13,1),%edi
  41020f:	c5 eb 5e c0          	vdivsd %xmm0,%xmm2,%xmm0
  410213:	c4 c1 7b 5d 44 24 18 	vminsd 0x18(%r12),%xmm0,%xmm0
  41021a:	c4 c1 7b 11 44 24 18 	vmovsd %xmm0,0x18(%r12)
  410221:	62 f1 f7 08 7b 44 24 	vcvtusi2sdq 0x10(%rsp),%xmm1,%xmm0
  410228:	02 
  410229:	c5 fb 59 c3          	vmulsd %xmm3,%xmm0,%xmm0
  41022d:	c5 fb 5e c2          	vdivsd %xmm2,%xmm0,%xmm0
  410231:	c4 c1 7b 58 44 24 08 	vaddsd 0x8(%r12),%xmm0,%xmm0
  410238:	c4 c1 7b 11 44 24 08 	vmovsd %xmm0,0x8(%r12)
  41023f:	85 ff                	test   %edi,%edi
  410241:	0f 88 49 ff ff ff    	js     410190 <_ZNK8Counters4readEv+0x80>
  410247:	ba 18 00 00 00       	mov    $0x18,%edx
  41024c:	48 8d 74 24 10       	lea    0x10(%rsp),%rsi
  410251:	e8 9a 31 ff ff       	callq  4033f0 <read@plt>
  410256:	48 83 f8 18          	cmp    $0x18,%rax
  41025a:	c5 f0 57 c9          	vxorps %xmm1,%xmm1,%xmm1
  41025e:	0f 85 2c ff ff ff    	jne    410190 <_ZNK8Counters4readEv+0x80>
  410264:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
  410269:	48 85 c0             	test   %rax,%rax
  41026c:	0f 84 1e ff ff ff    	je     410190 <_ZNK8Counters4readEv+0x80>
  410272:	62 f1 f7 08 7b 54 24 	vcvtusi2sdq 0x18(%rsp),%xmm1,%xmm2
  410279:	03 
  41027a:	62 f1 f7 08 7b 44 24 	vcvtusi2sdq 0x10(%rsp),%xmm1,%xmm0
  410281:	02 
  410282:	c5 fb 59 c2          	vmulsd %xmm2,%xmm0,%xmm0
  410286:	62 f1 f7 08 7b d0    	vcvtusi2sd %rax,%xmm1,%xmm2
  41028c:	c5 fb 5e c2          	vdivsd %xmm2,%xmm0,%xmm0
  410290:	c4 c1 7b 58 44 24 10 	vaddsd 0x10(%r12),%xmm0,%xmm0
  410297:	c4 c1 7b 11 44 24 10 	vmovsd %xmm0,0x10(%r12)
  41029e:	e9 f0 fe ff ff       	jmpq   410193 <_ZNK8Counters4readEv+0x83>
  4102a3:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  4102a8:	c5 f8 77             	vzeroupper 
  4102ab:	48 83 c4 38          	add    $0x38,%rsp
  4102af:	5b                   	pop    %rbx
  4102b0:	4c 89 e0             	mov    %r12,%rax
  4102b3:	41 5c                	pop    %r12
  4102b5:	41 5d                	pop    %r13
  4102b7:	41 5e                	pop    %r14
  4102b9:	41 5f                	pop    %r15
  4102bb:	5d                   	pop    %rbp
  4102bc:	c3                   	retq   
  4102bd:	0f 1f 00             	nopl   (%rax)
  4102c0:	41 c6 04 24 00       	movb   $0x0,(%r12)
  4102c5:	eb e4                	jmp    4102ab <_ZNK8Counters4readEv+0x19b>
  4102c7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  4102ce:	00 00 
  4102d0:	45 84 f6             	test   %r14b,%r14b
  4102d3:	75 0c                	jne    4102e1 <_ZNK8Counters4readEv+0x1d1>
  4102d5:	48 8b 05 dc 36 00 00 	mov    0x36dc(%rip),%rax        # 4139b8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x258>
  4102dc:	49 89 44 24 10       	mov    %rax,0x10(%r12)
  4102e1:	4c 8b 7b 30          	mov    0x30(%rbx),%r15
  4102e5:	4c 8b 73 38          	mov    0x38(%rbx),%r14
  4102e9:	4d 39 f7             	cmp    %r14,%r15
  4102ec:	0f 84 29 02 00 00    	je     41051b <_ZNK8Counters4readEv+0x40b>
  4102f2:	c5 d9 57 e4          	vxorpd %xmm4,%xmm4,%xmm4
  4102f6:	c5 fb 11 64 24 08    	vmovsd %xmm4,0x8(%rsp)
  4102fc:	c4 c1 f9 7e e5       	vmovq  %xmm4,%r13
  410301:	eb 5d                	jmp    410360 <_ZNK8Counters4readEv+0x250>
  410303:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  410308:	ba 18 00 00 00       	mov    $0x18,%edx
  41030d:	48 8d 74 24 10       	lea    0x10(%rsp),%rsi
  410312:	e8 d9 30 ff ff       	callq  4033f0 <read@plt>
  410317:	48 83 f8 18          	cmp    $0x18,%rax
  41031b:	c5 f0 57 c9          	vxorps %xmm1,%xmm1,%xmm1
  41031f:	75 46                	jne    410367 <_ZNK8Counters4readEv+0x257>
  410321:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
  410326:	48 85 c0             	test   %rax,%rax
  410329:	74 3c                	je     410367 <_ZNK8Counters4readEv+0x257>
  41032b:	62 f1 f7 08 7b 54 24 	vcvtusi2sdq 0x18(%rsp),%xmm1,%xmm2
  410332:	03 
  410333:	62 f1 f7 08 7b 44 24 	vcvtusi2sdq 0x10(%rsp),%xmm1,%xmm0
  41033a:	02 
  41033b:	c4 c1 f9 6e ed       	vmovq  %r13,%xmm5
  410340:	49 83 c7 04          	add    $0x4,%r15
  410344:	c5 fb 59 c2          	vmulsd %xmm2,%xmm0,%xmm0
  410348:	62 f1 f7 08 7b d0    	vcvtusi2sd %rax,%xmm1,%xmm2
  41034e:	c5 fb 5e c2          	vdivsd %xmm2,%xmm0,%xmm0
  410352:	c5 d3 58 e0          	vaddsd %xmm0,%xmm5,%xmm4
  410356:	c4 c1 f9 7e e5       	vmovq  %xmm4,%r13
  41035b:	4d 39 fe             	cmp    %r15,%r14
  41035e:	74 11                	je     410371 <_ZNK8Counters4readEv+0x261>
  410360:	41 8b 3f             	mov    (%r15),%edi
  410363:	85 ff                	test   %edi,%edi
  410365:	79 a1                	jns    410308 <_ZNK8Counters4readEv+0x1f8>
  410367:	49 bd 00 00 00 00 00 	movabs $0xbff0000000000000,%r13
  41036e:	00 f0 bf 
  410371:	4c 8b 7b 48          	mov    0x48(%rbx),%r15
  410375:	4c 8b 73 50          	mov    0x50(%rbx),%r14
  410379:	4d 89 6c 24 20       	mov    %r13,0x20(%r12)
  41037e:	4c 8b 6c 24 08       	mov    0x8(%rsp),%r13
  410383:	4d 39 f7             	cmp    %r14,%r15
  410386:	75 60                	jne    4103e8 <_ZNK8Counters4readEv+0x2d8>
  410388:	eb 6f                	jmp    4103f9 <_ZNK8Counters4readEv+0x2e9>
  41038a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  410390:	ba 18 00 00 00       	mov    $0x18,%edx
  410395:	48 8d 74 24 10       	lea    0x10(%rsp),%rsi
  41039a:	e8 51 30 ff ff       	callq  4033f0 <read@plt>
  41039f:	48 83 f8 18          	cmp    $0x18,%rax
  4103a3:	c5 f0 57 c9          	vxorps %xmm1,%xmm1,%xmm1
  4103a7:	75 46                	jne    4103ef <_ZNK8Counters4readEv+0x2df>
  4103a9:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
  4103ae:	48 85 c0             	test   %rax,%rax
  4103b1:	74 3c                	je     4103ef <_ZNK8Counters4readEv+0x2df>
  4103b3:	62 f1 f7 08 7b 54 24 	vcvtusi2sdq 0x18(%rsp),%xmm1,%xmm2
  4103ba:	03 
  4103bb:	62 f1 f7 08 7b 44 24 	vcvtusi2sdq 0x10(%rsp),%xmm1,%xmm0
  4103c2:	02 
  4103c3:	c4 c1 f9 6e fd       	vmovq  %r13,%xmm7
  4103c8:	49 83 c7 04          	add    $0x4,%r15
  4103cc:	c5 fb 59 c2          	vmulsd %xmm2,%xmm0,%xmm0
  4103d0:	62 f1 f7 08 7b d0    	vcvtusi2sd %rax,%xmm1,%xmm2
  4103d6:	c5 fb 5e c2          	vdivsd %xmm2,%xmm0,%xmm0
  4103da:	c5 c3 58 f0          	vaddsd %xmm0,%xmm7,%xmm6
  4103de:	c4 c1 f9 7e f5       	vmovq  %xmm6,%r13
  4103e3:	4d 39 fe             	cmp    %r15,%r14
  4103e6:	74 11                	je     4103f9 <_ZNK8Counters4readEv+0x2e9>
  4103e8:	41 8b 3f             	mov    (%r15),%edi
  4103eb:	85 ff                	test   %edi,%edi
  4103ed:	79 a1                	jns    410390 <_ZNK8Counters4readEv+0x280>
  4103ef:	49 bd 00 00 00 00 00 	movabs $0xbff0000000000000,%r13
  4103f6:	00 f0 bf 
  4103f9:	4c 8b 7b 60          	mov    0x60(%rbx),%r15
  4103fd:	4c 8b 73 68          	mov    0x68(%rbx),%r14
  410401:	4d 89 6c 24 28       	mov    %r13,0x28(%r12)
  410406:	4c 8b 6c 24 08       	mov    0x8(%rsp),%r13
  41040b:	4d 39 f7             	cmp    %r14,%r15
  41040e:	75 60                	jne    410470 <_ZNK8Counters4readEv+0x360>
  410410:	eb 6f                	jmp    410481 <_ZNK8Counters4readEv+0x371>
  410412:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  410418:	ba 18 00 00 00       	mov    $0x18,%edx
  41041d:	48 8d 74 24 10       	lea    0x10(%rsp),%rsi
  410422:	e8 c9 2f ff ff       	callq  4033f0 <read@plt>
  410427:	48 83 f8 18          	cmp    $0x18,%rax
  41042b:	c5 f0 57 c9          	vxorps %xmm1,%xmm1,%xmm1
  41042f:	75 46                	jne    410477 <_ZNK8Counters4readEv+0x367>
  410431:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
  410436:	48 85 c0             	test   %rax,%rax
  410439:	74 3c                	je     410477 <_ZNK8Counters4readEv+0x367>
  41043b:	62 f1 f7 08 7b 54 24 	vcvtusi2sdq 0x18(%rsp),%xmm1,%xmm2
  410442:	03 
  410443:	62 f1 f7 08 7b 44 24 	vcvtusi2sdq 0x10(%rsp),%xmm1,%xmm0
  41044a:	02 
  41044b:	c4 c1 f9 6e ed       	vmovq  %r13,%xmm5
  410450:	49 83 c7 04          	add    $0x4,%r15
  410454:	c5 fb 59 c2          	vmulsd %xmm2,%xmm0,%xmm0
  410458:	62 f1 f7 08 7b d0    	vcvtusi2sd %rax,%xmm1,%xmm2
  41045e:	c5 fb 5e c2          	vdivsd %xmm2,%xmm0,%xmm0
  410462:	c5 d3 58 e0          	vaddsd %xmm0,%xmm5,%xmm4
  410466:	c4 c1 f9 7e e5       	vmovq  %xmm4,%r13
  41046b:	4d 39 fe             	cmp    %r15,%r14
  41046e:	74 11                	je     410481 <_ZNK8Counters4readEv+0x371>
  410470:	41 8b 3f             	mov    (%r15),%edi
  410473:	85 ff                	test   %edi,%edi
  410475:	79 a1                	jns    410418 <_ZNK8Counters4readEv+0x308>
  410477:	49 bd 00 00 00 00 00 	movabs $0xbff0000000000000,%r13
  41047e:	00 f0 bf 
  410481:	4c 8b 73 78          	mov    0x78(%rbx),%r14
  410485:	48 8b 9b 80 00 00 00 	mov    0x80(%rbx),%rbx
  41048c:	4d 89 6c 24 30       	mov    %r13,0x30(%r12)
  410491:	4c 8b 6c 24 08       	mov    0x8(%rsp),%r13
  410496:	49 39 de             	cmp    %rbx,%r14
  410499:	75 5d                	jne    4104f8 <_ZNK8Counters4readEv+0x3e8>
  41049b:	eb 6c                	jmp    410509 <_ZNK8Counters4readEv+0x3f9>
  41049d:	0f 1f 00             	nopl   (%rax)
  4104a0:	ba 18 00 00 00       	mov    $0x18,%edx
  4104a5:	48 8d 74 24 10       	lea    0x10(%rsp),%rsi
  4104aa:	e8 41 2f ff ff       	callq  4033f0 <read@plt>
  4104af:	48 83 f8 18          	cmp    $0x18,%rax
  4104b3:	75 4a                	jne    4104ff <_ZNK8Counters4readEv+0x3ef>
  4104b5:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
  4104ba:	48 85 c0             	test   %rax,%rax
  4104bd:	74 40                	je     4104ff <_ZNK8Counters4readEv+0x3ef>
  4104bf:	c5 f0 57 c9          	vxorps %xmm1,%xmm1,%xmm1
  4104c3:	62 f1 f7 08 7b 54 24 	vcvtusi2sdq 0x18(%rsp),%xmm1,%xmm2
  4104ca:	03 
  4104cb:	62 f1 f7 08 7b 44 24 	vcvtusi2sdq 0x10(%rsp),%xmm1,%xmm0
  4104d2:	02 
  4104d3:	c4 c1 f9 6e fd       	vmovq  %r13,%xmm7
  4104d8:	49 83 c6 04          	add    $0x4,%r14
  4104dc:	c5 fb 59 c2          	vmulsd %xmm2,%xmm0,%xmm0
  4104e0:	62 f1 f7 08 7b d0    	vcvtusi2sd %rax,%xmm1,%xmm2
  4104e6:	c5 fb 5e c2          	vdivsd %xmm2,%xmm0,%xmm0
  4104ea:	c5 c3 58 f0          	vaddsd %xmm0,%xmm7,%xmm6
  4104ee:	c4 c1 f9 7e f5       	vmovq  %xmm6,%r13
  4104f3:	4c 39 f3             	cmp    %r14,%rbx
  4104f6:	74 11                	je     410509 <_ZNK8Counters4readEv+0x3f9>
  4104f8:	41 8b 3e             	mov    (%r14),%edi
  4104fb:	85 ff                	test   %edi,%edi
  4104fd:	79 a1                	jns    4104a0 <_ZNK8Counters4readEv+0x390>
  4104ff:	49 bd 00 00 00 00 00 	movabs $0xbff0000000000000,%r13
  410506:	00 f0 bf 
  410509:	4d 89 6c 24 38       	mov    %r13,0x38(%r12)
  41050e:	e9 98 fd ff ff       	jmpq   4102ab <_ZNK8Counters4readEv+0x19b>
  410513:	c5 f8 77             	vzeroupper 
  410516:	e9 c6 fd ff ff       	jmpq   4102e1 <_ZNK8Counters4readEv+0x1d1>
  41051b:	c5 d1 57 ed          	vxorpd %xmm5,%xmm5,%xmm5
  41051f:	c5 fb 11 6c 24 08    	vmovsd %xmm5,0x8(%rsp)
  410525:	c4 c1 f9 7e ed       	vmovq  %xmm5,%r13
  41052a:	e9 42 fe ff ff       	jmpq   410371 <_ZNK8Counters4readEv+0x261>
  41052f:	90                   	nop

0000000000410530 <_ZN8CountersD1Ev>:
  410530:	41 56                	push   %r14
  410532:	48 8d 47 18          	lea    0x18(%rdi),%rax
  410536:	41 55                	push   %r13
  410538:	49 89 fd             	mov    %rdi,%r13
  41053b:	41 54                	push   %r12
  41053d:	55                   	push   %rbp
  41053e:	53                   	push   %rbx
  41053f:	48 83 ec 30          	sub    $0x30,%rsp
  410543:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  410548:	48 8d 47 30          	lea    0x30(%rdi),%rax
  41054c:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
  410551:	48 8d 47 48          	lea    0x48(%rdi),%rax
  410555:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  41055a:	48 8d 47 60          	lea    0x60(%rdi),%rax
  41055e:	c4 e1 f9 6e c0       	vmovq  %rax,%xmm0
  410563:	48 89 3c 24          	mov    %rdi,(%rsp)
  410567:	48 8d 47 78          	lea    0x78(%rdi),%rax
  41056b:	c4 e3 f9 22 c0 01    	vpinsrq $0x1,%rax,%xmm0,%xmm0
  410571:	c5 f9 7f 44 24 20    	vmovdqa %xmm0,0x20(%rsp)
  410577:	49 89 e4             	mov    %rsp,%r12
  41057a:	4c 8d 74 24 30       	lea    0x30(%rsp),%r14
  41057f:	90                   	nop
  410580:	49 8b 04 24          	mov    (%r12),%rax
  410584:	48 8b 18             	mov    (%rax),%rbx
  410587:	48 8b 68 08          	mov    0x8(%rax),%rbp
  41058b:	48 39 dd             	cmp    %rbx,%rbp
  41058e:	74 14                	je     4105a4 <_ZN8CountersD1Ev+0x74>
  410590:	8b 3b                	mov    (%rbx),%edi
  410592:	85 ff                	test   %edi,%edi
  410594:	78 05                	js     41059b <_ZN8CountersD1Ev+0x6b>
  410596:	e8 d5 2f ff ff       	callq  403570 <close@plt>
  41059b:	48 83 c3 04          	add    $0x4,%rbx
  41059f:	48 39 dd             	cmp    %rbx,%rbp
  4105a2:	75 ec                	jne    410590 <_ZN8CountersD1Ev+0x60>
  4105a4:	49 83 c4 08          	add    $0x8,%r12
  4105a8:	4d 39 e6             	cmp    %r12,%r14
  4105ab:	75 d3                	jne    410580 <_ZN8CountersD1Ev+0x50>
  4105ad:	49 8b 7d 78          	mov    0x78(%r13),%rdi
  4105b1:	48 85 ff             	test   %rdi,%rdi
  4105b4:	74 0f                	je     4105c5 <_ZN8CountersD1Ev+0x95>
  4105b6:	49 8b b5 88 00 00 00 	mov    0x88(%r13),%rsi
  4105bd:	48 29 fe             	sub    %rdi,%rsi
  4105c0:	e8 3b 2d ff ff       	callq  403300 <_ZdlPvm@plt>
  4105c5:	49 8b 7d 60          	mov    0x60(%r13),%rdi
  4105c9:	48 85 ff             	test   %rdi,%rdi
  4105cc:	74 0c                	je     4105da <_ZN8CountersD1Ev+0xaa>
  4105ce:	49 8b 75 70          	mov    0x70(%r13),%rsi
  4105d2:	48 29 fe             	sub    %rdi,%rsi
  4105d5:	e8 26 2d ff ff       	callq  403300 <_ZdlPvm@plt>
  4105da:	49 8b 7d 48          	mov    0x48(%r13),%rdi
  4105de:	48 85 ff             	test   %rdi,%rdi
  4105e1:	74 0c                	je     4105ef <_ZN8CountersD1Ev+0xbf>
  4105e3:	49 8b 75 58          	mov    0x58(%r13),%rsi
  4105e7:	48 29 fe             	sub    %rdi,%rsi
  4105ea:	e8 11 2d ff ff       	callq  403300 <_ZdlPvm@plt>
  4105ef:	49 8b 7d 30          	mov    0x30(%r13),%rdi
  4105f3:	48 85 ff             	test   %rdi,%rdi
  4105f6:	74 0c                	je     410604 <_ZN8CountersD1Ev+0xd4>
  4105f8:	49 8b 75 40          	mov    0x40(%r13),%rsi
  4105fc:	48 29 fe             	sub    %rdi,%rsi
  4105ff:	e8 fc 2c ff ff       	callq  403300 <_ZdlPvm@plt>
  410604:	49 8b 7d 18          	mov    0x18(%r13),%rdi
  410608:	48 85 ff             	test   %rdi,%rdi
  41060b:	74 0c                	je     410619 <_ZN8CountersD1Ev+0xe9>
  41060d:	49 8b 75 28          	mov    0x28(%r13),%rsi
  410611:	48 29 fe             	sub    %rdi,%rsi
  410614:	e8 e7 2c ff ff       	callq  403300 <_ZdlPvm@plt>
  410619:	49 8b 7d 00          	mov    0x0(%r13),%rdi
  41061d:	48 85 ff             	test   %rdi,%rdi
  410620:	74 18                	je     41063a <_ZN8CountersD1Ev+0x10a>
  410622:	49 8b 75 10          	mov    0x10(%r13),%rsi
  410626:	48 83 c4 30          	add    $0x30,%rsp
  41062a:	5b                   	pop    %rbx
  41062b:	5d                   	pop    %rbp
  41062c:	41 5c                	pop    %r12
  41062e:	41 5d                	pop    %r13
  410630:	48 29 fe             	sub    %rdi,%rsi
  410633:	41 5e                	pop    %r14
  410635:	e9 c6 2c ff ff       	jmpq   403300 <_ZdlPvm@plt>
  41063a:	48 83 c4 30          	add    $0x30,%rsp
  41063e:	5b                   	pop    %rbx
  41063f:	5d                   	pop    %rbp
  410640:	41 5c                	pop    %r12
  410642:	41 5d                	pop    %r13
  410644:	41 5e                	pop    %r14
  410646:	c3                   	retq   
  410647:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  41064e:	00 00 

0000000000410650 <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_>:
  410650:	41 57                	push   %r15
  410652:	49 89 ff             	mov    %rdi,%r15
  410655:	41 56                	push   %r14
  410657:	41 55                	push   %r13
  410659:	49 89 f5             	mov    %rsi,%r13
  41065c:	41 54                	push   %r12
  41065e:	49 89 cc             	mov    %rcx,%r12
  410661:	55                   	push   %rbp
  410662:	48 89 d5             	mov    %rdx,%rbp
  410665:	53                   	push   %rbx
  410666:	48 83 ec 28          	sub    $0x28,%rsp
  41066a:	44 89 44 24 0c       	mov    %r8d,0xc(%rsp)
  41066f:	e8 cc 29 ff ff       	callq  403040 <__errno_location@plt>
  410674:	44 8b 30             	mov    (%rax),%r14d
  410677:	c7 00 00 00 00 00    	movl   $0x0,(%rax)
  41067d:	8b 54 24 0c          	mov    0xc(%rsp),%edx
  410681:	48 8d 74 24 18       	lea    0x18(%rsp),%rsi
  410686:	48 89 ef             	mov    %rbp,%rdi
  410689:	48 89 c3             	mov    %rax,%rbx
  41068c:	41 ff d7             	callq  *%r15
  41068f:	48 8b 4c 24 18       	mov    0x18(%rsp),%rcx
  410694:	48 39 e9             	cmp    %rbp,%rcx
  410697:	74 3f                	je     4106d8 <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x88>
  410699:	8b 33                	mov    (%rbx),%esi
  41069b:	83 fe 22             	cmp    $0x22,%esi
  41069e:	74 30                	je     4106d0 <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x80>
  4106a0:	ba 00 00 00 80       	mov    $0x80000000,%edx
  4106a5:	48 01 c2             	add    %rax,%rdx
  4106a8:	48 c1 ea 20          	shr    $0x20,%rdx
  4106ac:	75 22                	jne    4106d0 <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x80>
  4106ae:	4d 85 e4             	test   %r12,%r12
  4106b1:	74 07                	je     4106ba <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x6a>
  4106b3:	48 29 e9             	sub    %rbp,%rcx
  4106b6:	49 89 0c 24          	mov    %rcx,(%r12)
  4106ba:	85 f6                	test   %esi,%esi
  4106bc:	75 03                	jne    4106c1 <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x71>
  4106be:	44 89 33             	mov    %r14d,(%rbx)
  4106c1:	48 83 c4 28          	add    $0x28,%rsp
  4106c5:	5b                   	pop    %rbx
  4106c6:	5d                   	pop    %rbp
  4106c7:	41 5c                	pop    %r12
  4106c9:	41 5d                	pop    %r13
  4106cb:	41 5e                	pop    %r14
  4106cd:	41 5f                	pop    %r15
  4106cf:	c3                   	retq   
  4106d0:	4c 89 ef             	mov    %r13,%rdi
  4106d3:	e8 28 2d ff ff       	callq  403400 <_ZSt20__throw_out_of_rangePKc@plt>
  4106d8:	4c 89 ef             	mov    %r13,%rdi
  4106db:	e8 e0 2a ff ff       	callq  4031c0 <_ZSt24__throw_invalid_argumentPKc@plt>
  4106e0:	48 89 c7             	mov    %rax,%rdi
  4106e3:	83 3b 00             	cmpl   $0x0,(%rbx)
  4106e6:	75 03                	jne    4106eb <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x9b>
  4106e8:	44 89 33             	mov    %r14d,(%rbx)
  4106eb:	c5 f8 77             	vzeroupper 
  4106ee:	e8 0d 2e ff ff       	callq  403500 <_Unwind_Resume@plt>
  4106f3:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  4106fa:	00 00 00 
  4106fd:	0f 1f 00             	nopl   (%rax)

0000000000410700 <_ZN9__gnu_cxx6__stoaIyycJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_>:
  410700:	41 57                	push   %r15
  410702:	49 89 ff             	mov    %rdi,%r15
  410705:	41 56                	push   %r14
  410707:	49 89 f6             	mov    %rsi,%r14
  41070a:	41 55                	push   %r13
  41070c:	41 54                	push   %r12
  41070e:	49 89 cc             	mov    %rcx,%r12
  410711:	55                   	push   %rbp
  410712:	48 89 d5             	mov    %rdx,%rbp
  410715:	53                   	push   %rbx
  410716:	48 83 ec 28          	sub    $0x28,%rsp
  41071a:	44 89 44 24 0c       	mov    %r8d,0xc(%rsp)
  41071f:	e8 1c 29 ff ff       	callq  403040 <__errno_location@plt>
  410724:	44 8b 28             	mov    (%rax),%r13d
  410727:	c7 00 00 00 00 00    	movl   $0x0,(%rax)
  41072d:	8b 54 24 0c          	mov    0xc(%rsp),%edx
  410731:	48 8d 74 24 18       	lea    0x18(%rsp),%rsi
  410736:	48 89 ef             	mov    %rbp,%rdi
  410739:	48 89 c3             	mov    %rax,%rbx
  41073c:	41 ff d7             	callq  *%r15
  41073f:	48 8b 54 24 18       	mov    0x18(%rsp),%rdx
  410744:	48 39 ea             	cmp    %rbp,%rdx
  410747:	74 31                	je     41077a <_ZN9__gnu_cxx6__stoaIyycJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x7a>
  410749:	8b 0b                	mov    (%rbx),%ecx
  41074b:	83 f9 22             	cmp    $0x22,%ecx
  41074e:	74 22                	je     410772 <_ZN9__gnu_cxx6__stoaIyycJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x72>
  410750:	4d 85 e4             	test   %r12,%r12
  410753:	74 07                	je     41075c <_ZN9__gnu_cxx6__stoaIyycJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x5c>
  410755:	48 29 ea             	sub    %rbp,%rdx
  410758:	49 89 14 24          	mov    %rdx,(%r12)
  41075c:	85 c9                	test   %ecx,%ecx
  41075e:	75 03                	jne    410763 <_ZN9__gnu_cxx6__stoaIyycJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x63>
  410760:	44 89 2b             	mov    %r13d,(%rbx)
  410763:	48 83 c4 28          	add    $0x28,%rsp
  410767:	5b                   	pop    %rbx
  410768:	5d                   	pop    %rbp
  410769:	41 5c                	pop    %r12
  41076b:	41 5d                	pop    %r13
  41076d:	41 5e                	pop    %r14
  41076f:	41 5f                	pop    %r15
  410771:	c3                   	retq   
  410772:	4c 89 f7             	mov    %r14,%rdi
  410775:	e8 86 2c ff ff       	callq  403400 <_ZSt20__throw_out_of_rangePKc@plt>
  41077a:	4c 89 f7             	mov    %r14,%rdi
  41077d:	e8 3e 2a ff ff       	callq  4031c0 <_ZSt24__throw_invalid_argumentPKc@plt>
  410782:	48 89 c7             	mov    %rax,%rdi
  410785:	83 3b 00             	cmpl   $0x0,(%rbx)
  410788:	75 03                	jne    41078d <_ZN9__gnu_cxx6__stoaIyycJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x8d>
  41078a:	44 89 2b             	mov    %r13d,(%rbx)
  41078d:	c5 f8 77             	vzeroupper 
  410790:	e8 6b 2d ff ff       	callq  403500 <_Unwind_Resume@plt>
  410795:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  41079c:	00 00 00 
  41079f:	90                   	nop

00000000004107a0 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_OS8_>:
  4107a0:	41 55                	push   %r13
  4107a2:	49 89 f5             	mov    %rsi,%r13
  4107a5:	41 54                	push   %r12
  4107a7:	49 89 fc             	mov    %rdi,%r12
  4107aa:	48 89 f7             	mov    %rsi,%rdi
  4107ad:	55                   	push   %rbp
  4107ae:	48 89 d5             	mov    %rdx,%rbp
  4107b1:	e8 aa 29 ff ff       	callq  403160 <strlen@plt>
  4107b6:	49 89 c0             	mov    %rax,%r8
  4107b9:	4c 89 e9             	mov    %r13,%rcx
  4107bc:	31 d2                	xor    %edx,%edx
  4107be:	31 f6                	xor    %esi,%esi
  4107c0:	48 89 ef             	mov    %rbp,%rdi
  4107c3:	e8 98 2c ff ff       	callq  403460 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@plt>
  4107c8:	49 8d 54 24 10       	lea    0x10(%r12),%rdx
  4107cd:	49 89 14 24          	mov    %rdx,(%r12)
  4107d1:	48 8d 50 10          	lea    0x10(%rax),%rdx
  4107d5:	48 8b 08             	mov    (%rax),%rcx
  4107d8:	48 39 d1             	cmp    %rdx,%rcx
  4107db:	74 33                	je     410810 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_OS8_+0x70>
  4107dd:	49 89 0c 24          	mov    %rcx,(%r12)
  4107e1:	48 8b 48 10          	mov    0x10(%rax),%rcx
  4107e5:	49 89 4c 24 10       	mov    %rcx,0x10(%r12)
  4107ea:	48 8b 48 08          	mov    0x8(%rax),%rcx
  4107ee:	48 89 10             	mov    %rdx,(%rax)
  4107f1:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
  4107f8:	00 
  4107f9:	49 89 4c 24 08       	mov    %rcx,0x8(%r12)
  4107fe:	c6 40 10 00          	movb   $0x0,0x10(%rax)
  410802:	4c 89 e0             	mov    %r12,%rax
  410805:	5d                   	pop    %rbp
  410806:	41 5c                	pop    %r12
  410808:	41 5d                	pop    %r13
  41080a:	c3                   	retq   
  41080b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  410810:	c5 fa 6f 40 10       	vmovdqu 0x10(%rax),%xmm0
  410815:	c4 c1 7a 7f 44 24 10 	vmovdqu %xmm0,0x10(%r12)
  41081c:	eb cc                	jmp    4107ea <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_OS8_+0x4a>
  41081e:	66 90                	xchg   %ax,%ax

0000000000410820 <_ZNSt6vectorIS_IdSaIdEESaIS1_EED1Ev>:
  410820:	41 54                	push   %r12
  410822:	49 89 fc             	mov    %rdi,%r12
  410825:	55                   	push   %rbp
  410826:	53                   	push   %rbx
  410827:	48 8b 5f 08          	mov    0x8(%rdi),%rbx
  41082b:	48 8b 2f             	mov    (%rdi),%rbp
  41082e:	48 39 eb             	cmp    %rbp,%rbx
  410831:	74 27                	je     41085a <_ZNSt6vectorIS_IdSaIdEESaIS1_EED1Ev+0x3a>
  410833:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  410838:	48 8b 7d 00          	mov    0x0(%rbp),%rdi
  41083c:	48 85 ff             	test   %rdi,%rdi
  41083f:	74 37                	je     410878 <_ZNSt6vectorIS_IdSaIdEESaIS1_EED1Ev+0x58>
  410841:	48 8b 75 10          	mov    0x10(%rbp),%rsi
  410845:	48 83 c5 18          	add    $0x18,%rbp
  410849:	48 29 fe             	sub    %rdi,%rsi
  41084c:	e8 af 2a ff ff       	callq  403300 <_ZdlPvm@plt>
  410851:	48 39 eb             	cmp    %rbp,%rbx
  410854:	75 e2                	jne    410838 <_ZNSt6vectorIS_IdSaIdEESaIS1_EED1Ev+0x18>
  410856:	49 8b 2c 24          	mov    (%r12),%rbp
  41085a:	48 85 ed             	test   %rbp,%rbp
  41085d:	74 29                	je     410888 <_ZNSt6vectorIS_IdSaIdEESaIS1_EED1Ev+0x68>
  41085f:	49 8b 74 24 10       	mov    0x10(%r12),%rsi
  410864:	5b                   	pop    %rbx
  410865:	48 29 ee             	sub    %rbp,%rsi
  410868:	48 89 ef             	mov    %rbp,%rdi
  41086b:	5d                   	pop    %rbp
  41086c:	41 5c                	pop    %r12
  41086e:	e9 8d 2a ff ff       	jmpq   403300 <_ZdlPvm@plt>
  410873:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  410878:	48 83 c5 18          	add    $0x18,%rbp
  41087c:	48 39 eb             	cmp    %rbp,%rbx
  41087f:	75 b7                	jne    410838 <_ZNSt6vectorIS_IdSaIdEESaIS1_EED1Ev+0x18>
  410881:	eb d3                	jmp    410856 <_ZNSt6vectorIS_IdSaIdEESaIS1_EED1Ev+0x36>
  410883:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  410888:	5b                   	pop    %rbx
  410889:	5d                   	pop    %rbp
  41088a:	41 5c                	pop    %r12
  41088c:	c3                   	retq   
  41088d:	0f 1f 00             	nopl   (%rax)

0000000000410890 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_PKS5_>:
  410890:	41 55                	push   %r13
  410892:	49 89 d5             	mov    %rdx,%r13
  410895:	41 54                	push   %r12
  410897:	49 89 fc             	mov    %rdi,%r12
  41089a:	48 89 d7             	mov    %rdx,%rdi
  41089d:	55                   	push   %rbp
  41089e:	48 89 f5             	mov    %rsi,%rbp
  4108a1:	e8 ba 28 ff ff       	callq  403160 <strlen@plt>
  4108a6:	48 89 c2             	mov    %rax,%rdx
  4108a9:	48 b8 ff ff ff ff ff 	movabs $0x3fffffffffffffff,%rax
  4108b0:	ff ff 3f 
  4108b3:	48 2b 45 08          	sub    0x8(%rbp),%rax
  4108b7:	48 39 c2             	cmp    %rax,%rdx
  4108ba:	77 62                	ja     41091e <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_PKS5_+0x8e>
  4108bc:	4c 89 ee             	mov    %r13,%rsi
  4108bf:	48 89 ef             	mov    %rbp,%rdi
  4108c2:	e8 29 28 ff ff       	callq  4030f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@plt>
  4108c7:	49 8d 54 24 10       	lea    0x10(%r12),%rdx
  4108cc:	49 89 14 24          	mov    %rdx,(%r12)
  4108d0:	48 8d 50 10          	lea    0x10(%rax),%rdx
  4108d4:	48 8b 08             	mov    (%rax),%rcx
  4108d7:	48 39 d1             	cmp    %rdx,%rcx
  4108da:	74 34                	je     410910 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_PKS5_+0x80>
  4108dc:	49 89 0c 24          	mov    %rcx,(%r12)
  4108e0:	48 8b 48 10          	mov    0x10(%rax),%rcx
  4108e4:	49 89 4c 24 10       	mov    %rcx,0x10(%r12)
  4108e9:	48 8b 48 08          	mov    0x8(%rax),%rcx
  4108ed:	48 89 10             	mov    %rdx,(%rax)
  4108f0:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
  4108f7:	00 
  4108f8:	49 89 4c 24 08       	mov    %rcx,0x8(%r12)
  4108fd:	c6 40 10 00          	movb   $0x0,0x10(%rax)
  410901:	4c 89 e0             	mov    %r12,%rax
  410904:	5d                   	pop    %rbp
  410905:	41 5c                	pop    %r12
  410907:	41 5d                	pop    %r13
  410909:	c3                   	retq   
  41090a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  410910:	c5 fa 6f 40 10       	vmovdqu 0x10(%rax),%xmm0
  410915:	c4 c1 7a 7f 44 24 10 	vmovdqu %xmm0,0x10(%r12)
  41091c:	eb cb                	jmp    4108e9 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_PKS5_+0x59>
  41091e:	bf 29 37 41 00       	mov    $0x413729,%edi
  410923:	e8 58 28 ff ff       	callq  403180 <_ZSt20__throw_length_errorPKc@plt>
  410928:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  41092f:	00 

0000000000410930 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_>:
  410930:	55                   	push   %rbp
  410931:	48 89 f0             	mov    %rsi,%rax
  410934:	48 89 e5             	mov    %rsp,%rbp
  410937:	41 55                	push   %r13
  410939:	41 54                	push   %r12
  41093b:	49 89 d4             	mov    %rdx,%r12
  41093e:	53                   	push   %rbx
  41093f:	48 89 fb             	mov    %rdi,%rbx
  410942:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  410946:	48 8b 3f             	mov    (%rdi),%rdi
  410949:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  41094d:	48 29 fe             	sub    %rdi,%rsi
  410950:	48 89 f2             	mov    %rsi,%rdx
  410953:	48 c1 fa 03          	sar    $0x3,%rdx
  410957:	48 39 c2             	cmp    %rax,%rdx
  41095a:	0f 82 c8 01 00 00    	jb     410b28 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1f8>
  410960:	48 8b 4b 08          	mov    0x8(%rbx),%rcx
  410964:	48 89 ce             	mov    %rcx,%rsi
  410967:	48 29 fe             	sub    %rdi,%rsi
  41096a:	48 c1 fe 03          	sar    $0x3,%rsi
  41096e:	48 39 f0             	cmp    %rsi,%rax
  410971:	0f 86 09 01 00 00    	jbe    410a80 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x150>
  410977:	4d 8b 0c 24          	mov    (%r12),%r9
  41097b:	48 39 cf             	cmp    %rcx,%rdi
  41097e:	74 6e                	je     4109ee <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0xbe>
  410980:	4c 8d 41 f8          	lea    -0x8(%rcx),%r8
  410984:	49 29 f8             	sub    %rdi,%r8
  410987:	4d 89 c2             	mov    %r8,%r10
  41098a:	49 c1 ea 03          	shr    $0x3,%r10
  41098e:	48 89 fa             	mov    %rdi,%rdx
  410991:	49 ff c2             	inc    %r10
  410994:	49 83 f8 10          	cmp    $0x10,%r8
  410998:	76 33                	jbe    4109cd <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x9d>
  41099a:	4d 89 d0             	mov    %r10,%r8
  41099d:	49 c1 e8 02          	shr    $0x2,%r8
  4109a1:	49 c1 e0 05          	shl    $0x5,%r8
  4109a5:	62 d2 fd 28 7c c1    	vpbroadcastq %r9,%ymm0
  4109ab:	49 01 f8             	add    %rdi,%r8
  4109ae:	66 90                	xchg   %ax,%ax
  4109b0:	c5 fe 7f 02          	vmovdqu %ymm0,(%rdx)
  4109b4:	48 83 c2 20          	add    $0x20,%rdx
  4109b8:	49 39 d0             	cmp    %rdx,%r8
  4109bb:	75 f3                	jne    4109b0 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x80>
  4109bd:	4c 89 d2             	mov    %r10,%rdx
  4109c0:	48 83 e2 fc          	and    $0xfffffffffffffffc,%rdx
  4109c4:	48 8d 3c d7          	lea    (%rdi,%rdx,8),%rdi
  4109c8:	49 39 d2             	cmp    %rdx,%r10
  4109cb:	74 1d                	je     4109ea <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0xba>
  4109cd:	48 8d 57 08          	lea    0x8(%rdi),%rdx
  4109d1:	4c 89 0f             	mov    %r9,(%rdi)
  4109d4:	48 39 d1             	cmp    %rdx,%rcx
  4109d7:	74 11                	je     4109ea <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0xba>
  4109d9:	48 8d 57 10          	lea    0x10(%rdi),%rdx
  4109dd:	4c 89 4f 08          	mov    %r9,0x8(%rdi)
  4109e1:	48 39 d1             	cmp    %rdx,%rcx
  4109e4:	74 04                	je     4109ea <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0xba>
  4109e6:	4c 89 4f 10          	mov    %r9,0x10(%rdi)
  4109ea:	4d 8b 0c 24          	mov    (%r12),%r9
  4109ee:	48 29 f0             	sub    %rsi,%rax
  4109f1:	48 c1 e0 03          	shl    $0x3,%rax
  4109f5:	48 8d 3c 01          	lea    (%rcx,%rax,1),%rdi
  4109f9:	48 39 f9             	cmp    %rdi,%rcx
  4109fc:	74 6c                	je     410a6a <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x13a>
  4109fe:	48 83 e8 08          	sub    $0x8,%rax
  410a02:	48 89 c6             	mov    %rax,%rsi
  410a05:	48 c1 ee 03          	shr    $0x3,%rsi
  410a09:	48 89 ca             	mov    %rcx,%rdx
  410a0c:	48 ff c6             	inc    %rsi
  410a0f:	48 83 f8 10          	cmp    $0x10,%rax
  410a13:	76 38                	jbe    410a4d <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x11d>
  410a15:	48 89 f0             	mov    %rsi,%rax
  410a18:	48 c1 e8 02          	shr    $0x2,%rax
  410a1c:	48 c1 e0 05          	shl    $0x5,%rax
  410a20:	62 d2 fd 28 7c c1    	vpbroadcastq %r9,%ymm0
  410a26:	48 01 c8             	add    %rcx,%rax
  410a29:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  410a30:	c5 fe 7f 02          	vmovdqu %ymm0,(%rdx)
  410a34:	48 83 c2 20          	add    $0x20,%rdx
  410a38:	48 39 d0             	cmp    %rdx,%rax
  410a3b:	75 f3                	jne    410a30 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x100>
  410a3d:	48 89 f0             	mov    %rsi,%rax
  410a40:	48 83 e0 fc          	and    $0xfffffffffffffffc,%rax
  410a44:	48 8d 0c c1          	lea    (%rcx,%rax,8),%rcx
  410a48:	48 39 c6             	cmp    %rax,%rsi
  410a4b:	74 1d                	je     410a6a <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x13a>
  410a4d:	48 8d 41 08          	lea    0x8(%rcx),%rax
  410a51:	4c 89 09             	mov    %r9,(%rcx)
  410a54:	48 39 c7             	cmp    %rax,%rdi
  410a57:	74 11                	je     410a6a <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x13a>
  410a59:	48 8d 41 10          	lea    0x10(%rcx),%rax
  410a5d:	4c 89 49 08          	mov    %r9,0x8(%rcx)
  410a61:	48 39 c7             	cmp    %rax,%rdi
  410a64:	74 04                	je     410a6a <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x13a>
  410a66:	4c 89 49 10          	mov    %r9,0x10(%rcx)
  410a6a:	48 89 7b 08          	mov    %rdi,0x8(%rbx)
  410a6e:	c5 f8 77             	vzeroupper 
  410a71:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  410a75:	5b                   	pop    %rbx
  410a76:	41 5c                	pop    %r12
  410a78:	41 5d                	pop    %r13
  410a7a:	5d                   	pop    %rbp
  410a7b:	c3                   	retq   
  410a7c:	0f 1f 40 00          	nopl   0x0(%rax)
  410a80:	48 89 fe             	mov    %rdi,%rsi
  410a83:	48 85 c0             	test   %rax,%rax
  410a86:	0f 84 85 00 00 00    	je     410b11 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1e1>
  410a8c:	48 c1 e0 03          	shl    $0x3,%rax
  410a90:	48 8d 34 07          	lea    (%rdi,%rax,1),%rsi
  410a94:	4d 8b 0c 24          	mov    (%r12),%r9
  410a98:	48 39 f7             	cmp    %rsi,%rdi
  410a9b:	74 74                	je     410b11 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1e1>
  410a9d:	48 83 e8 08          	sub    $0x8,%rax
  410aa1:	49 89 c0             	mov    %rax,%r8
  410aa4:	49 c1 e8 03          	shr    $0x3,%r8
  410aa8:	48 89 fa             	mov    %rdi,%rdx
  410aab:	49 ff c0             	inc    %r8
  410aae:	48 83 f8 10          	cmp    $0x10,%rax
  410ab2:	76 40                	jbe    410af4 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1c4>
  410ab4:	4c 89 c0             	mov    %r8,%rax
  410ab7:	48 c1 e8 02          	shr    $0x2,%rax
  410abb:	48 c1 e0 05          	shl    $0x5,%rax
  410abf:	62 d2 fd 28 7c c1    	vpbroadcastq %r9,%ymm0
  410ac5:	48 01 f8             	add    %rdi,%rax
  410ac8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  410acf:	00 
  410ad0:	c5 fe 7f 02          	vmovdqu %ymm0,(%rdx)
  410ad4:	48 83 c2 20          	add    $0x20,%rdx
  410ad8:	48 39 d0             	cmp    %rdx,%rax
  410adb:	75 f3                	jne    410ad0 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1a0>
  410add:	4c 89 c0             	mov    %r8,%rax
  410ae0:	48 83 e0 fc          	and    $0xfffffffffffffffc,%rax
  410ae4:	48 8d 3c c7          	lea    (%rdi,%rax,8),%rdi
  410ae8:	49 39 c0             	cmp    %rax,%r8
  410aeb:	0f 84 1f 01 00 00    	je     410c10 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x2e0>
  410af1:	c5 f8 77             	vzeroupper 
  410af4:	48 8d 47 08          	lea    0x8(%rdi),%rax
  410af8:	4c 89 0f             	mov    %r9,(%rdi)
  410afb:	48 39 c6             	cmp    %rax,%rsi
  410afe:	74 11                	je     410b11 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1e1>
  410b00:	48 8d 47 10          	lea    0x10(%rdi),%rax
  410b04:	4c 89 4f 08          	mov    %r9,0x8(%rdi)
  410b08:	48 39 c6             	cmp    %rax,%rsi
  410b0b:	74 04                	je     410b11 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1e1>
  410b0d:	4c 89 4f 10          	mov    %r9,0x10(%rdi)
  410b11:	48 39 f1             	cmp    %rsi,%rcx
  410b14:	74 04                	je     410b1a <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1ea>
  410b16:	48 89 73 08          	mov    %rsi,0x8(%rbx)
  410b1a:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  410b1e:	5b                   	pop    %rbx
  410b1f:	41 5c                	pop    %r12
  410b21:	41 5d                	pop    %r13
  410b23:	5d                   	pop    %rbp
  410b24:	c3                   	retq   
  410b25:	0f 1f 00             	nopl   (%rax)
  410b28:	48 89 c1             	mov    %rax,%rcx
  410b2b:	48 c1 e9 3c          	shr    $0x3c,%rcx
  410b2f:	0f 85 f0 00 00 00    	jne    410c25 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x2f5>
  410b35:	4c 8d 2c c5 00 00 00 	lea    0x0(,%rax,8),%r13
  410b3c:	00 
  410b3d:	48 85 c0             	test   %rax,%rax
  410b40:	0f 84 c2 00 00 00    	je     410c08 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x2d8>
  410b46:	4c 89 ef             	mov    %r13,%rdi
  410b49:	e8 a2 27 ff ff       	callq  4032f0 <_Znwm@plt>
  410b4e:	4e 8d 04 28          	lea    (%rax,%r13,1),%r8
  410b52:	49 8b 3c 24          	mov    (%r12),%rdi
  410b56:	48 89 c2             	mov    %rax,%rdx
  410b59:	49 39 c0             	cmp    %rax,%r8
  410b5c:	74 6f                	je     410bcd <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x29d>
  410b5e:	49 83 ed 08          	sub    $0x8,%r13
  410b62:	4c 89 ee             	mov    %r13,%rsi
  410b65:	48 c1 ee 03          	shr    $0x3,%rsi
  410b69:	48 ff c6             	inc    %rsi
  410b6c:	49 83 fd 10          	cmp    $0x10,%r13
  410b70:	76 3e                	jbe    410bb0 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x280>
  410b72:	48 89 f1             	mov    %rsi,%rcx
  410b75:	48 c1 e9 02          	shr    $0x2,%rcx
  410b79:	48 c1 e1 05          	shl    $0x5,%rcx
  410b7d:	62 f2 fd 28 7c c7    	vpbroadcastq %rdi,%ymm0
  410b83:	48 01 c1             	add    %rax,%rcx
  410b86:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  410b8d:	00 00 00 
  410b90:	c5 fe 7f 00          	vmovdqu %ymm0,(%rax)
  410b94:	48 83 c0 20          	add    $0x20,%rax
  410b98:	48 39 c1             	cmp    %rax,%rcx
  410b9b:	75 f3                	jne    410b90 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x260>
  410b9d:	48 89 f1             	mov    %rsi,%rcx
  410ba0:	48 83 e1 fc          	and    $0xfffffffffffffffc,%rcx
  410ba4:	48 8d 04 ca          	lea    (%rdx,%rcx,8),%rax
  410ba8:	48 39 f1             	cmp    %rsi,%rcx
  410bab:	74 73                	je     410c20 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x2f0>
  410bad:	c5 f8 77             	vzeroupper 
  410bb0:	48 8d 48 08          	lea    0x8(%rax),%rcx
  410bb4:	48 89 38             	mov    %rdi,(%rax)
  410bb7:	49 39 c8             	cmp    %rcx,%r8
  410bba:	74 11                	je     410bcd <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x29d>
  410bbc:	48 8d 48 10          	lea    0x10(%rax),%rcx
  410bc0:	48 89 78 08          	mov    %rdi,0x8(%rax)
  410bc4:	49 39 c8             	cmp    %rcx,%r8
  410bc7:	74 04                	je     410bcd <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x29d>
  410bc9:	48 89 78 10          	mov    %rdi,0x10(%rax)
  410bcd:	48 8b 3b             	mov    (%rbx),%rdi
  410bd0:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  410bd4:	48 29 fe             	sub    %rdi,%rsi
  410bd7:	c4 e1 f9 6e ca       	vmovq  %rdx,%xmm1
  410bdc:	c4 c3 f1 22 c0 01    	vpinsrq $0x1,%r8,%xmm1,%xmm0
  410be2:	4c 89 43 10          	mov    %r8,0x10(%rbx)
  410be6:	c5 fa 7f 03          	vmovdqu %xmm0,(%rbx)
  410bea:	48 85 ff             	test   %rdi,%rdi
  410bed:	0f 84 27 ff ff ff    	je     410b1a <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1ea>
  410bf3:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  410bf7:	5b                   	pop    %rbx
  410bf8:	41 5c                	pop    %r12
  410bfa:	41 5d                	pop    %r13
  410bfc:	5d                   	pop    %rbp
  410bfd:	e9 fe 26 ff ff       	jmpq   403300 <_ZdlPvm@plt>
  410c02:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  410c08:	31 d2                	xor    %edx,%edx
  410c0a:	45 31 c0             	xor    %r8d,%r8d
  410c0d:	eb c8                	jmp    410bd7 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x2a7>
  410c0f:	90                   	nop
  410c10:	c5 f8 77             	vzeroupper 
  410c13:	e9 f9 fe ff ff       	jmpq   410b11 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1e1>
  410c18:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  410c1f:	00 
  410c20:	c5 f8 77             	vzeroupper 
  410c23:	eb a8                	jmp    410bcd <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x29d>
  410c25:	bf f8 36 41 00       	mov    $0x4136f8,%edi
  410c2a:	e8 51 25 ff ff       	callq  403180 <_ZSt20__throw_length_errorPKc@plt>
  410c2f:	90                   	nop

0000000000410c30 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd>:
  410c30:	55                   	push   %rbp
  410c31:	48 89 f0             	mov    %rsi,%rax
  410c34:	48 89 e5             	mov    %rsp,%rbp
  410c37:	41 55                	push   %r13
  410c39:	41 54                	push   %r12
  410c3b:	49 89 d4             	mov    %rdx,%r12
  410c3e:	53                   	push   %rbx
  410c3f:	48 89 fb             	mov    %rdi,%rbx
  410c42:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  410c46:	48 8b 3f             	mov    (%rdi),%rdi
  410c49:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  410c4d:	48 29 fe             	sub    %rdi,%rsi
  410c50:	48 89 f2             	mov    %rsi,%rdx
  410c53:	48 c1 fa 03          	sar    $0x3,%rdx
  410c57:	48 39 c2             	cmp    %rax,%rdx
  410c5a:	0f 82 d0 01 00 00    	jb     410e30 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x200>
  410c60:	48 8b 4b 08          	mov    0x8(%rbx),%rcx
  410c64:	48 89 ce             	mov    %rcx,%rsi
  410c67:	48 29 fe             	sub    %rdi,%rsi
  410c6a:	48 c1 fe 03          	sar    $0x3,%rsi
  410c6e:	48 39 f0             	cmp    %rsi,%rax
  410c71:	0f 86 09 01 00 00    	jbe    410d80 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x150>
  410c77:	c4 c1 7b 10 04 24    	vmovsd (%r12),%xmm0
  410c7d:	48 39 cf             	cmp    %rcx,%rdi
  410c80:	74 71                	je     410cf3 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0xc3>
  410c82:	4c 8d 41 f8          	lea    -0x8(%rcx),%r8
  410c86:	49 29 f8             	sub    %rdi,%r8
  410c89:	4d 89 c1             	mov    %r8,%r9
  410c8c:	49 c1 e9 03          	shr    $0x3,%r9
  410c90:	48 89 fa             	mov    %rdi,%rdx
  410c93:	49 ff c1             	inc    %r9
  410c96:	49 83 f8 10          	cmp    $0x10,%r8
  410c9a:	76 31                	jbe    410ccd <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x9d>
  410c9c:	4d 89 c8             	mov    %r9,%r8
  410c9f:	49 c1 e8 02          	shr    $0x2,%r8
  410ca3:	49 c1 e0 05          	shl    $0x5,%r8
  410ca7:	c4 e2 7d 19 c8       	vbroadcastsd %xmm0,%ymm1
  410cac:	49 01 f8             	add    %rdi,%r8
  410caf:	90                   	nop
  410cb0:	c5 fd 11 0a          	vmovupd %ymm1,(%rdx)
  410cb4:	48 83 c2 20          	add    $0x20,%rdx
  410cb8:	49 39 d0             	cmp    %rdx,%r8
  410cbb:	75 f3                	jne    410cb0 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x80>
  410cbd:	4c 89 ca             	mov    %r9,%rdx
  410cc0:	48 83 e2 fc          	and    $0xfffffffffffffffc,%rdx
  410cc4:	48 8d 3c d7          	lea    (%rdi,%rdx,8),%rdi
  410cc8:	49 39 d1             	cmp    %rdx,%r9
  410ccb:	74 20                	je     410ced <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0xbd>
  410ccd:	48 8d 57 08          	lea    0x8(%rdi),%rdx
  410cd1:	c5 fb 11 07          	vmovsd %xmm0,(%rdi)
  410cd5:	48 39 d1             	cmp    %rdx,%rcx
  410cd8:	74 13                	je     410ced <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0xbd>
  410cda:	48 8d 57 10          	lea    0x10(%rdi),%rdx
  410cde:	c5 fb 11 47 08       	vmovsd %xmm0,0x8(%rdi)
  410ce3:	48 39 d1             	cmp    %rdx,%rcx
  410ce6:	74 05                	je     410ced <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0xbd>
  410ce8:	c5 fb 11 47 10       	vmovsd %xmm0,0x10(%rdi)
  410ced:	c4 c1 7b 10 04 24    	vmovsd (%r12),%xmm0
  410cf3:	48 29 f0             	sub    %rsi,%rax
  410cf6:	48 c1 e0 03          	shl    $0x3,%rax
  410cfa:	48 8d 3c 01          	lea    (%rcx,%rax,1),%rdi
  410cfe:	48 39 f9             	cmp    %rdi,%rcx
  410d01:	74 6a                	je     410d6d <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x13d>
  410d03:	48 83 e8 08          	sub    $0x8,%rax
  410d07:	48 89 c6             	mov    %rax,%rsi
  410d0a:	48 c1 ee 03          	shr    $0x3,%rsi
  410d0e:	48 89 ca             	mov    %rcx,%rdx
  410d11:	48 ff c6             	inc    %rsi
  410d14:	48 83 f8 10          	cmp    $0x10,%rax
  410d18:	76 33                	jbe    410d4d <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x11d>
  410d1a:	48 89 f0             	mov    %rsi,%rax
  410d1d:	48 c1 e8 02          	shr    $0x2,%rax
  410d21:	48 c1 e0 05          	shl    $0x5,%rax
  410d25:	c4 e2 7d 19 c8       	vbroadcastsd %xmm0,%ymm1
  410d2a:	48 01 c8             	add    %rcx,%rax
  410d2d:	0f 1f 00             	nopl   (%rax)
  410d30:	c5 fd 11 0a          	vmovupd %ymm1,(%rdx)
  410d34:	48 83 c2 20          	add    $0x20,%rdx
  410d38:	48 39 d0             	cmp    %rdx,%rax
  410d3b:	75 f3                	jne    410d30 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x100>
  410d3d:	48 89 f0             	mov    %rsi,%rax
  410d40:	48 83 e0 fc          	and    $0xfffffffffffffffc,%rax
  410d44:	48 8d 0c c1          	lea    (%rcx,%rax,8),%rcx
  410d48:	48 39 c6             	cmp    %rax,%rsi
  410d4b:	74 20                	je     410d6d <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x13d>
  410d4d:	48 8d 41 08          	lea    0x8(%rcx),%rax
  410d51:	c5 fb 11 01          	vmovsd %xmm0,(%rcx)
  410d55:	48 39 c7             	cmp    %rax,%rdi
  410d58:	74 13                	je     410d6d <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x13d>
  410d5a:	48 8d 41 10          	lea    0x10(%rcx),%rax
  410d5e:	c5 fb 11 41 08       	vmovsd %xmm0,0x8(%rcx)
  410d63:	48 39 c7             	cmp    %rax,%rdi
  410d66:	74 05                	je     410d6d <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x13d>
  410d68:	c5 fb 11 41 10       	vmovsd %xmm0,0x10(%rcx)
  410d6d:	48 89 7b 08          	mov    %rdi,0x8(%rbx)
  410d71:	c5 f8 77             	vzeroupper 
  410d74:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  410d78:	5b                   	pop    %rbx
  410d79:	41 5c                	pop    %r12
  410d7b:	41 5d                	pop    %r13
  410d7d:	5d                   	pop    %rbp
  410d7e:	c3                   	retq   
  410d7f:	90                   	nop
  410d80:	48 89 fe             	mov    %rdi,%rsi
  410d83:	48 85 c0             	test   %rax,%rax
  410d86:	0f 84 88 00 00 00    	je     410e14 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1e4>
  410d8c:	48 c1 e0 03          	shl    $0x3,%rax
  410d90:	48 8d 34 07          	lea    (%rdi,%rax,1),%rsi
  410d94:	c4 c1 7b 10 0c 24    	vmovsd (%r12),%xmm1
  410d9a:	48 39 f7             	cmp    %rsi,%rdi
  410d9d:	74 75                	je     410e14 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1e4>
  410d9f:	48 83 e8 08          	sub    $0x8,%rax
  410da3:	49 89 c0             	mov    %rax,%r8
  410da6:	49 c1 e8 03          	shr    $0x3,%r8
  410daa:	48 89 fa             	mov    %rdi,%rdx
  410dad:	49 ff c0             	inc    %r8
  410db0:	48 83 f8 10          	cmp    $0x10,%rax
  410db4:	76 3e                	jbe    410df4 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1c4>
  410db6:	4c 89 c0             	mov    %r8,%rax
  410db9:	48 c1 e8 02          	shr    $0x2,%rax
  410dbd:	48 c1 e0 05          	shl    $0x5,%rax
  410dc1:	c4 e2 7d 19 c1       	vbroadcastsd %xmm1,%ymm0
  410dc6:	48 01 f8             	add    %rdi,%rax
  410dc9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  410dd0:	c5 fd 11 02          	vmovupd %ymm0,(%rdx)
  410dd4:	48 83 c2 20          	add    $0x20,%rdx
  410dd8:	48 39 d0             	cmp    %rdx,%rax
  410ddb:	75 f3                	jne    410dd0 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1a0>
  410ddd:	4c 89 c0             	mov    %r8,%rax
  410de0:	48 83 e0 fc          	and    $0xfffffffffffffffc,%rax
  410de4:	48 8d 3c c7          	lea    (%rdi,%rax,8),%rdi
  410de8:	49 39 c0             	cmp    %rax,%r8
  410deb:	0f 84 1f 01 00 00    	je     410f10 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2e0>
  410df1:	c5 f8 77             	vzeroupper 
  410df4:	48 8d 47 08          	lea    0x8(%rdi),%rax
  410df8:	c5 fb 11 0f          	vmovsd %xmm1,(%rdi)
  410dfc:	48 39 c6             	cmp    %rax,%rsi
  410dff:	74 13                	je     410e14 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1e4>
  410e01:	48 8d 47 10          	lea    0x10(%rdi),%rax
  410e05:	c5 fb 11 4f 08       	vmovsd %xmm1,0x8(%rdi)
  410e0a:	48 39 c6             	cmp    %rax,%rsi
  410e0d:	74 05                	je     410e14 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1e4>
  410e0f:	c5 fb 11 4f 10       	vmovsd %xmm1,0x10(%rdi)
  410e14:	48 39 f1             	cmp    %rsi,%rcx
  410e17:	74 04                	je     410e1d <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1ed>
  410e19:	48 89 73 08          	mov    %rsi,0x8(%rbx)
  410e1d:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  410e21:	5b                   	pop    %rbx
  410e22:	41 5c                	pop    %r12
  410e24:	41 5d                	pop    %r13
  410e26:	5d                   	pop    %rbp
  410e27:	c3                   	retq   
  410e28:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  410e2f:	00 
  410e30:	48 89 c1             	mov    %rax,%rcx
  410e33:	48 c1 e9 3c          	shr    $0x3c,%rcx
  410e37:	0f 85 e8 00 00 00    	jne    410f25 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2f5>
  410e3d:	4c 8d 2c c5 00 00 00 	lea    0x0(,%rax,8),%r13
  410e44:	00 
  410e45:	48 85 c0             	test   %rax,%rax
  410e48:	0f 84 ba 00 00 00    	je     410f08 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2d8>
  410e4e:	4c 89 ef             	mov    %r13,%rdi
  410e51:	e8 9a 24 ff ff       	callq  4032f0 <_Znwm@plt>
  410e56:	4e 8d 04 28          	lea    (%rax,%r13,1),%r8
  410e5a:	c4 c1 7b 10 0c 24    	vmovsd (%r12),%xmm1
  410e60:	48 89 c2             	mov    %rax,%rdx
  410e63:	49 39 c0             	cmp    %rax,%r8
  410e66:	74 68                	je     410ed0 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2a0>
  410e68:	49 83 ed 08          	sub    $0x8,%r13
  410e6c:	4c 89 ee             	mov    %r13,%rsi
  410e6f:	48 c1 ee 03          	shr    $0x3,%rsi
  410e73:	48 ff c6             	inc    %rsi
  410e76:	49 83 fd 10          	cmp    $0x10,%r13
  410e7a:	76 34                	jbe    410eb0 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x280>
  410e7c:	48 89 f1             	mov    %rsi,%rcx
  410e7f:	48 c1 e9 02          	shr    $0x2,%rcx
  410e83:	48 c1 e1 05          	shl    $0x5,%rcx
  410e87:	c4 e2 7d 19 c1       	vbroadcastsd %xmm1,%ymm0
  410e8c:	48 01 c1             	add    %rax,%rcx
  410e8f:	90                   	nop
  410e90:	c5 fd 11 00          	vmovupd %ymm0,(%rax)
  410e94:	48 83 c0 20          	add    $0x20,%rax
  410e98:	48 39 c1             	cmp    %rax,%rcx
  410e9b:	75 f3                	jne    410e90 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x260>
  410e9d:	48 89 f1             	mov    %rsi,%rcx
  410ea0:	48 83 e1 fc          	and    $0xfffffffffffffffc,%rcx
  410ea4:	48 8d 04 ca          	lea    (%rdx,%rcx,8),%rax
  410ea8:	48 39 f1             	cmp    %rsi,%rcx
  410eab:	74 73                	je     410f20 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2f0>
  410ead:	c5 f8 77             	vzeroupper 
  410eb0:	48 8d 48 08          	lea    0x8(%rax),%rcx
  410eb4:	c5 fb 11 08          	vmovsd %xmm1,(%rax)
  410eb8:	49 39 c8             	cmp    %rcx,%r8
  410ebb:	74 13                	je     410ed0 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2a0>
  410ebd:	48 8d 48 10          	lea    0x10(%rax),%rcx
  410ec1:	c5 fb 11 48 08       	vmovsd %xmm1,0x8(%rax)
  410ec6:	49 39 c8             	cmp    %rcx,%r8
  410ec9:	74 05                	je     410ed0 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2a0>
  410ecb:	c5 fb 11 48 10       	vmovsd %xmm1,0x10(%rax)
  410ed0:	48 8b 3b             	mov    (%rbx),%rdi
  410ed3:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  410ed7:	48 29 fe             	sub    %rdi,%rsi
  410eda:	c4 e1 f9 6e d2       	vmovq  %rdx,%xmm2
  410edf:	c4 c3 e9 22 c0 01    	vpinsrq $0x1,%r8,%xmm2,%xmm0
  410ee5:	4c 89 43 10          	mov    %r8,0x10(%rbx)
  410ee9:	c5 fa 7f 03          	vmovdqu %xmm0,(%rbx)
  410eed:	48 85 ff             	test   %rdi,%rdi
  410ef0:	0f 84 27 ff ff ff    	je     410e1d <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1ed>
  410ef6:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  410efa:	5b                   	pop    %rbx
  410efb:	41 5c                	pop    %r12
  410efd:	41 5d                	pop    %r13
  410eff:	5d                   	pop    %rbp
  410f00:	e9 fb 23 ff ff       	jmpq   403300 <_ZdlPvm@plt>
  410f05:	0f 1f 00             	nopl   (%rax)
  410f08:	31 d2                	xor    %edx,%edx
  410f0a:	45 31 c0             	xor    %r8d,%r8d
  410f0d:	eb cb                	jmp    410eda <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2aa>
  410f0f:	90                   	nop
  410f10:	c5 f8 77             	vzeroupper 
  410f13:	e9 fc fe ff ff       	jmpq   410e14 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1e4>
  410f18:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  410f1f:	00 
  410f20:	c5 f8 77             	vzeroupper 
  410f23:	eb ab                	jmp    410ed0 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2a0>
  410f25:	bf f8 36 41 00       	mov    $0x4136f8,%edi
  410f2a:	e8 51 22 ff ff       	callq  403180 <_ZSt20__throw_length_errorPKc@plt>
  410f2f:	90                   	nop

0000000000410f30 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm>:
  410f30:	55                   	push   %rbp
  410f31:	48 89 f0             	mov    %rsi,%rax
  410f34:	48 89 e5             	mov    %rsp,%rbp
  410f37:	41 55                	push   %r13
  410f39:	41 54                	push   %r12
  410f3b:	49 89 d4             	mov    %rdx,%r12
  410f3e:	53                   	push   %rbx
  410f3f:	48 89 fb             	mov    %rdi,%rbx
  410f42:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  410f46:	48 8b 3f             	mov    (%rdi),%rdi
  410f49:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  410f4d:	48 29 fe             	sub    %rdi,%rsi
  410f50:	48 89 f2             	mov    %rsi,%rdx
  410f53:	48 c1 fa 03          	sar    $0x3,%rdx
  410f57:	48 39 c2             	cmp    %rax,%rdx
  410f5a:	0f 82 c8 01 00 00    	jb     411128 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1f8>
  410f60:	48 8b 4b 08          	mov    0x8(%rbx),%rcx
  410f64:	48 89 ce             	mov    %rcx,%rsi
  410f67:	48 29 fe             	sub    %rdi,%rsi
  410f6a:	48 c1 fe 03          	sar    $0x3,%rsi
  410f6e:	48 39 f0             	cmp    %rsi,%rax
  410f71:	0f 86 09 01 00 00    	jbe    411080 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x150>
  410f77:	4d 8b 0c 24          	mov    (%r12),%r9
  410f7b:	48 39 cf             	cmp    %rcx,%rdi
  410f7e:	74 6e                	je     410fee <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0xbe>
  410f80:	4c 8d 41 f8          	lea    -0x8(%rcx),%r8
  410f84:	49 29 f8             	sub    %rdi,%r8
  410f87:	4d 89 c2             	mov    %r8,%r10
  410f8a:	49 c1 ea 03          	shr    $0x3,%r10
  410f8e:	48 89 fa             	mov    %rdi,%rdx
  410f91:	49 ff c2             	inc    %r10
  410f94:	49 83 f8 10          	cmp    $0x10,%r8
  410f98:	76 33                	jbe    410fcd <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x9d>
  410f9a:	4d 89 d0             	mov    %r10,%r8
  410f9d:	49 c1 e8 02          	shr    $0x2,%r8
  410fa1:	49 c1 e0 05          	shl    $0x5,%r8
  410fa5:	62 d2 fd 28 7c c1    	vpbroadcastq %r9,%ymm0
  410fab:	49 01 f8             	add    %rdi,%r8
  410fae:	66 90                	xchg   %ax,%ax
  410fb0:	c5 fe 7f 02          	vmovdqu %ymm0,(%rdx)
  410fb4:	48 83 c2 20          	add    $0x20,%rdx
  410fb8:	49 39 d0             	cmp    %rdx,%r8
  410fbb:	75 f3                	jne    410fb0 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x80>
  410fbd:	4c 89 d2             	mov    %r10,%rdx
  410fc0:	48 83 e2 fc          	and    $0xfffffffffffffffc,%rdx
  410fc4:	48 8d 3c d7          	lea    (%rdi,%rdx,8),%rdi
  410fc8:	49 39 d2             	cmp    %rdx,%r10
  410fcb:	74 1d                	je     410fea <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0xba>
  410fcd:	48 8d 57 08          	lea    0x8(%rdi),%rdx
  410fd1:	4c 89 0f             	mov    %r9,(%rdi)
  410fd4:	48 39 d1             	cmp    %rdx,%rcx
  410fd7:	74 11                	je     410fea <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0xba>
  410fd9:	48 8d 57 10          	lea    0x10(%rdi),%rdx
  410fdd:	4c 89 4f 08          	mov    %r9,0x8(%rdi)
  410fe1:	48 39 d1             	cmp    %rdx,%rcx
  410fe4:	74 04                	je     410fea <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0xba>
  410fe6:	4c 89 4f 10          	mov    %r9,0x10(%rdi)
  410fea:	4d 8b 0c 24          	mov    (%r12),%r9
  410fee:	48 29 f0             	sub    %rsi,%rax
  410ff1:	48 c1 e0 03          	shl    $0x3,%rax
  410ff5:	48 8d 3c 01          	lea    (%rcx,%rax,1),%rdi
  410ff9:	48 39 f9             	cmp    %rdi,%rcx
  410ffc:	74 6c                	je     41106a <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x13a>
  410ffe:	48 83 e8 08          	sub    $0x8,%rax
  411002:	48 89 c6             	mov    %rax,%rsi
  411005:	48 c1 ee 03          	shr    $0x3,%rsi
  411009:	48 89 ca             	mov    %rcx,%rdx
  41100c:	48 ff c6             	inc    %rsi
  41100f:	48 83 f8 10          	cmp    $0x10,%rax
  411013:	76 38                	jbe    41104d <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x11d>
  411015:	48 89 f0             	mov    %rsi,%rax
  411018:	48 c1 e8 02          	shr    $0x2,%rax
  41101c:	48 c1 e0 05          	shl    $0x5,%rax
  411020:	62 d2 fd 28 7c c1    	vpbroadcastq %r9,%ymm0
  411026:	48 01 c8             	add    %rcx,%rax
  411029:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  411030:	c5 fe 7f 02          	vmovdqu %ymm0,(%rdx)
  411034:	48 83 c2 20          	add    $0x20,%rdx
  411038:	48 39 d0             	cmp    %rdx,%rax
  41103b:	75 f3                	jne    411030 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x100>
  41103d:	48 89 f0             	mov    %rsi,%rax
  411040:	48 83 e0 fc          	and    $0xfffffffffffffffc,%rax
  411044:	48 8d 0c c1          	lea    (%rcx,%rax,8),%rcx
  411048:	48 39 c6             	cmp    %rax,%rsi
  41104b:	74 1d                	je     41106a <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x13a>
  41104d:	48 8d 41 08          	lea    0x8(%rcx),%rax
  411051:	4c 89 09             	mov    %r9,(%rcx)
  411054:	48 39 c7             	cmp    %rax,%rdi
  411057:	74 11                	je     41106a <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x13a>
  411059:	48 8d 41 10          	lea    0x10(%rcx),%rax
  41105d:	4c 89 49 08          	mov    %r9,0x8(%rcx)
  411061:	48 39 c7             	cmp    %rax,%rdi
  411064:	74 04                	je     41106a <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x13a>
  411066:	4c 89 49 10          	mov    %r9,0x10(%rcx)
  41106a:	48 89 7b 08          	mov    %rdi,0x8(%rbx)
  41106e:	c5 f8 77             	vzeroupper 
  411071:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  411075:	5b                   	pop    %rbx
  411076:	41 5c                	pop    %r12
  411078:	41 5d                	pop    %r13
  41107a:	5d                   	pop    %rbp
  41107b:	c3                   	retq   
  41107c:	0f 1f 40 00          	nopl   0x0(%rax)
  411080:	48 89 fe             	mov    %rdi,%rsi
  411083:	48 85 c0             	test   %rax,%rax
  411086:	0f 84 85 00 00 00    	je     411111 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1e1>
  41108c:	48 c1 e0 03          	shl    $0x3,%rax
  411090:	48 8d 34 07          	lea    (%rdi,%rax,1),%rsi
  411094:	4d 8b 0c 24          	mov    (%r12),%r9
  411098:	48 39 f7             	cmp    %rsi,%rdi
  41109b:	74 74                	je     411111 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1e1>
  41109d:	48 83 e8 08          	sub    $0x8,%rax
  4110a1:	49 89 c0             	mov    %rax,%r8
  4110a4:	49 c1 e8 03          	shr    $0x3,%r8
  4110a8:	48 89 fa             	mov    %rdi,%rdx
  4110ab:	49 ff c0             	inc    %r8
  4110ae:	48 83 f8 10          	cmp    $0x10,%rax
  4110b2:	76 40                	jbe    4110f4 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1c4>
  4110b4:	4c 89 c0             	mov    %r8,%rax
  4110b7:	48 c1 e8 02          	shr    $0x2,%rax
  4110bb:	48 c1 e0 05          	shl    $0x5,%rax
  4110bf:	62 d2 fd 28 7c c1    	vpbroadcastq %r9,%ymm0
  4110c5:	48 01 f8             	add    %rdi,%rax
  4110c8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  4110cf:	00 
  4110d0:	c5 fe 7f 02          	vmovdqu %ymm0,(%rdx)
  4110d4:	48 83 c2 20          	add    $0x20,%rdx
  4110d8:	48 39 d0             	cmp    %rdx,%rax
  4110db:	75 f3                	jne    4110d0 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1a0>
  4110dd:	4c 89 c0             	mov    %r8,%rax
  4110e0:	48 83 e0 fc          	and    $0xfffffffffffffffc,%rax
  4110e4:	48 8d 3c c7          	lea    (%rdi,%rax,8),%rdi
  4110e8:	49 39 c0             	cmp    %rax,%r8
  4110eb:	0f 84 1f 01 00 00    	je     411210 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x2e0>
  4110f1:	c5 f8 77             	vzeroupper 
  4110f4:	48 8d 47 08          	lea    0x8(%rdi),%rax
  4110f8:	4c 89 0f             	mov    %r9,(%rdi)
  4110fb:	48 39 c6             	cmp    %rax,%rsi
  4110fe:	74 11                	je     411111 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1e1>
  411100:	48 8d 47 10          	lea    0x10(%rdi),%rax
  411104:	4c 89 4f 08          	mov    %r9,0x8(%rdi)
  411108:	48 39 c6             	cmp    %rax,%rsi
  41110b:	74 04                	je     411111 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1e1>
  41110d:	4c 89 4f 10          	mov    %r9,0x10(%rdi)
  411111:	48 39 f1             	cmp    %rsi,%rcx
  411114:	74 04                	je     41111a <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1ea>
  411116:	48 89 73 08          	mov    %rsi,0x8(%rbx)
  41111a:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  41111e:	5b                   	pop    %rbx
  41111f:	41 5c                	pop    %r12
  411121:	41 5d                	pop    %r13
  411123:	5d                   	pop    %rbp
  411124:	c3                   	retq   
  411125:	0f 1f 00             	nopl   (%rax)
  411128:	48 89 c1             	mov    %rax,%rcx
  41112b:	48 c1 e9 3c          	shr    $0x3c,%rcx
  41112f:	0f 85 f0 00 00 00    	jne    411225 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x2f5>
  411135:	4c 8d 2c c5 00 00 00 	lea    0x0(,%rax,8),%r13
  41113c:	00 
  41113d:	48 85 c0             	test   %rax,%rax
  411140:	0f 84 c2 00 00 00    	je     411208 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x2d8>
  411146:	4c 89 ef             	mov    %r13,%rdi
  411149:	e8 a2 21 ff ff       	callq  4032f0 <_Znwm@plt>
  41114e:	4e 8d 04 28          	lea    (%rax,%r13,1),%r8
  411152:	49 8b 3c 24          	mov    (%r12),%rdi
  411156:	48 89 c2             	mov    %rax,%rdx
  411159:	49 39 c0             	cmp    %rax,%r8
  41115c:	74 6f                	je     4111cd <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x29d>
  41115e:	49 83 ed 08          	sub    $0x8,%r13
  411162:	4c 89 ee             	mov    %r13,%rsi
  411165:	48 c1 ee 03          	shr    $0x3,%rsi
  411169:	48 ff c6             	inc    %rsi
  41116c:	49 83 fd 10          	cmp    $0x10,%r13
  411170:	76 3e                	jbe    4111b0 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x280>
  411172:	48 89 f1             	mov    %rsi,%rcx
  411175:	48 c1 e9 02          	shr    $0x2,%rcx
  411179:	48 c1 e1 05          	shl    $0x5,%rcx
  41117d:	62 f2 fd 28 7c c7    	vpbroadcastq %rdi,%ymm0
  411183:	48 01 c1             	add    %rax,%rcx
  411186:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  41118d:	00 00 00 
  411190:	c5 fe 7f 00          	vmovdqu %ymm0,(%rax)
  411194:	48 83 c0 20          	add    $0x20,%rax
  411198:	48 39 c1             	cmp    %rax,%rcx
  41119b:	75 f3                	jne    411190 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x260>
  41119d:	48 89 f1             	mov    %rsi,%rcx
  4111a0:	48 83 e1 fc          	and    $0xfffffffffffffffc,%rcx
  4111a4:	48 8d 04 ca          	lea    (%rdx,%rcx,8),%rax
  4111a8:	48 39 f1             	cmp    %rsi,%rcx
  4111ab:	74 73                	je     411220 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x2f0>
  4111ad:	c5 f8 77             	vzeroupper 
  4111b0:	48 8d 48 08          	lea    0x8(%rax),%rcx
  4111b4:	48 89 38             	mov    %rdi,(%rax)
  4111b7:	49 39 c8             	cmp    %rcx,%r8
  4111ba:	74 11                	je     4111cd <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x29d>
  4111bc:	48 8d 48 10          	lea    0x10(%rax),%rcx
  4111c0:	48 89 78 08          	mov    %rdi,0x8(%rax)
  4111c4:	49 39 c8             	cmp    %rcx,%r8
  4111c7:	74 04                	je     4111cd <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x29d>
  4111c9:	48 89 78 10          	mov    %rdi,0x10(%rax)
  4111cd:	48 8b 3b             	mov    (%rbx),%rdi
  4111d0:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  4111d4:	48 29 fe             	sub    %rdi,%rsi
  4111d7:	c4 e1 f9 6e ca       	vmovq  %rdx,%xmm1
  4111dc:	c4 c3 f1 22 c0 01    	vpinsrq $0x1,%r8,%xmm1,%xmm0
  4111e2:	4c 89 43 10          	mov    %r8,0x10(%rbx)
  4111e6:	c5 fa 7f 03          	vmovdqu %xmm0,(%rbx)
  4111ea:	48 85 ff             	test   %rdi,%rdi
  4111ed:	0f 84 27 ff ff ff    	je     41111a <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1ea>
  4111f3:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  4111f7:	5b                   	pop    %rbx
  4111f8:	41 5c                	pop    %r12
  4111fa:	41 5d                	pop    %r13
  4111fc:	5d                   	pop    %rbp
  4111fd:	e9 fe 20 ff ff       	jmpq   403300 <_ZdlPvm@plt>
  411202:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  411208:	31 d2                	xor    %edx,%edx
  41120a:	45 31 c0             	xor    %r8d,%r8d
  41120d:	eb c8                	jmp    4111d7 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x2a7>
  41120f:	90                   	nop
  411210:	c5 f8 77             	vzeroupper 
  411213:	e9 f9 fe ff ff       	jmpq   411111 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1e1>
  411218:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  41121f:	00 
  411220:	c5 f8 77             	vzeroupper 
  411223:	eb a8                	jmp    4111cd <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x29d>
  411225:	bf f8 36 41 00       	mov    $0x4136f8,%edi
  41122a:	e8 51 1f ff ff       	callq  403180 <_ZSt20__throw_length_errorPKc@plt>
  41122f:	90                   	nop

0000000000411230 <_ZNSt6vectorIdSaIdEE17_M_realloc_insertIJRKdEEEvN9__gnu_cxx17__normal_iteratorIPdS1_EEDpOT_>:
  411230:	41 57                	push   %r15
  411232:	49 89 d7             	mov    %rdx,%r15
  411235:	48 ba ff ff ff ff ff 	movabs $0xfffffffffffffff,%rdx
  41123c:	ff ff 0f 
  41123f:	41 56                	push   %r14
  411241:	41 55                	push   %r13
  411243:	41 54                	push   %r12
  411245:	55                   	push   %rbp
  411246:	53                   	push   %rbx
  411247:	48 83 ec 18          	sub    $0x18,%rsp
  41124b:	4c 8b 67 08          	mov    0x8(%rdi),%r12
  41124f:	4c 8b 37             	mov    (%rdi),%r14
  411252:	4c 89 e0             	mov    %r12,%rax
  411255:	4c 29 f0             	sub    %r14,%rax
  411258:	48 c1 f8 03          	sar    $0x3,%rax
  41125c:	48 39 d0             	cmp    %rdx,%rax
  41125f:	0f 84 06 01 00 00    	je     41136b <_ZNSt6vectorIdSaIdEE17_M_realloc_insertIJRKdEEEvN9__gnu_cxx17__normal_iteratorIPdS1_EEDpOT_+0x13b>
  411265:	48 85 c0             	test   %rax,%rax
  411268:	ba 01 00 00 00       	mov    $0x1,%edx
  41126d:	48 0f 45 d0          	cmovne %rax,%rdx
  411271:	31 c9                	xor    %ecx,%ecx
  411273:	48 01 d0             	add    %rdx,%rax
  411276:	0f 92 c1             	setb   %cl
  411279:	48 89 f2             	mov    %rsi,%rdx
  41127c:	48 89 fd             	mov    %rdi,%rbp
  41127f:	49 89 f5             	mov    %rsi,%r13
  411282:	4c 29 f2             	sub    %r14,%rdx
  411285:	48 85 c9             	test   %rcx,%rcx
  411288:	0f 85 9a 00 00 00    	jne    411328 <_ZNSt6vectorIdSaIdEE17_M_realloc_insertIJRKdEEEvN9__gnu_cxx17__normal_iteratorIPdS1_EEDpOT_+0xf8>
  41128e:	48 85 c0             	test   %rax,%rax
  411291:	0f 85 b9 00 00 00    	jne    411350 <_ZNSt6vectorIdSaIdEE17_M_realloc_insertIJRKdEEEvN9__gnu_cxx17__normal_iteratorIPdS1_EEDpOT_+0x120>
  411297:	31 db                	xor    %ebx,%ebx
  411299:	31 ff                	xor    %edi,%edi
  41129b:	c4 c1 7b 10 07       	vmovsd (%r15),%xmm0
  4112a0:	4d 29 ec             	sub    %r13,%r12
  4112a3:	4c 8d 7c 17 08       	lea    0x8(%rdi,%rdx,1),%r15
  4112a8:	4b 8d 04 27          	lea    (%r15,%r12,1),%rax
  4112ac:	c4 e1 f9 6e d7       	vmovq  %rdi,%xmm2
  4112b1:	c4 e3 e9 22 c8 01    	vpinsrq $0x1,%rax,%xmm2,%xmm1
  4112b7:	c5 fb 11 04 17       	vmovsd %xmm0,(%rdi,%rdx,1)
  4112bc:	c5 f9 7f 0c 24       	vmovdqa %xmm1,(%rsp)
  4112c1:	48 85 d2             	test   %rdx,%rdx
  4112c4:	7f 2a                	jg     4112f0 <_ZNSt6vectorIdSaIdEE17_M_realloc_insertIJRKdEEEvN9__gnu_cxx17__normal_iteratorIPdS1_EEDpOT_+0xc0>
  4112c6:	4d 85 e4             	test   %r12,%r12
  4112c9:	7f 45                	jg     411310 <_ZNSt6vectorIdSaIdEE17_M_realloc_insertIJRKdEEEvN9__gnu_cxx17__normal_iteratorIPdS1_EEDpOT_+0xe0>
  4112cb:	4d 85 f6             	test   %r14,%r14
  4112ce:	75 2d                	jne    4112fd <_ZNSt6vectorIdSaIdEE17_M_realloc_insertIJRKdEEEvN9__gnu_cxx17__normal_iteratorIPdS1_EEDpOT_+0xcd>
  4112d0:	48 89 5d 10          	mov    %rbx,0x10(%rbp)
  4112d4:	c5 f9 6f 1c 24       	vmovdqa (%rsp),%xmm3
  4112d9:	c5 fa 7f 5d 00       	vmovdqu %xmm3,0x0(%rbp)
  4112de:	48 83 c4 18          	add    $0x18,%rsp
  4112e2:	5b                   	pop    %rbx
  4112e3:	5d                   	pop    %rbp
  4112e4:	41 5c                	pop    %r12
  4112e6:	41 5d                	pop    %r13
  4112e8:	41 5e                	pop    %r14
  4112ea:	41 5f                	pop    %r15
  4112ec:	c3                   	retq   
  4112ed:	0f 1f 00             	nopl   (%rax)
  4112f0:	4c 89 f6             	mov    %r14,%rsi
  4112f3:	e8 a8 21 ff ff       	callq  4034a0 <memmove@plt>
  4112f8:	4d 85 e4             	test   %r12,%r12
  4112fb:	7f 13                	jg     411310 <_ZNSt6vectorIdSaIdEE17_M_realloc_insertIJRKdEEEvN9__gnu_cxx17__normal_iteratorIPdS1_EEDpOT_+0xe0>
  4112fd:	48 8b 75 10          	mov    0x10(%rbp),%rsi
  411301:	4c 89 f7             	mov    %r14,%rdi
  411304:	4c 29 f6             	sub    %r14,%rsi
  411307:	e8 f4 1f ff ff       	callq  403300 <_ZdlPvm@plt>
  41130c:	eb c2                	jmp    4112d0 <_ZNSt6vectorIdSaIdEE17_M_realloc_insertIJRKdEEEvN9__gnu_cxx17__normal_iteratorIPdS1_EEDpOT_+0xa0>
  41130e:	66 90                	xchg   %ax,%ax
  411310:	4c 89 e2             	mov    %r12,%rdx
  411313:	4c 89 ee             	mov    %r13,%rsi
  411316:	4c 89 ff             	mov    %r15,%rdi
  411319:	e8 72 1f ff ff       	callq  403290 <memcpy@plt>
  41131e:	4d 85 f6             	test   %r14,%r14
  411321:	74 ad                	je     4112d0 <_ZNSt6vectorIdSaIdEE17_M_realloc_insertIJRKdEEEvN9__gnu_cxx17__normal_iteratorIPdS1_EEDpOT_+0xa0>
  411323:	eb d8                	jmp    4112fd <_ZNSt6vectorIdSaIdEE17_M_realloc_insertIJRKdEEEvN9__gnu_cxx17__normal_iteratorIPdS1_EEDpOT_+0xcd>
  411325:	0f 1f 00             	nopl   (%rax)
  411328:	48 bb f8 ff ff ff ff 	movabs $0x7ffffffffffffff8,%rbx
  41132f:	ff ff 7f 
  411332:	48 89 df             	mov    %rbx,%rdi
  411335:	48 89 14 24          	mov    %rdx,(%rsp)
  411339:	e8 b2 1f ff ff       	callq  4032f0 <_Znwm@plt>
  41133e:	48 89 c7             	mov    %rax,%rdi
  411341:	48 8b 14 24          	mov    (%rsp),%rdx
  411345:	48 01 c3             	add    %rax,%rbx
  411348:	e9 4e ff ff ff       	jmpq   41129b <_ZNSt6vectorIdSaIdEE17_M_realloc_insertIJRKdEEEvN9__gnu_cxx17__normal_iteratorIPdS1_EEDpOT_+0x6b>
  41134d:	0f 1f 00             	nopl   (%rax)
  411350:	48 b9 ff ff ff ff ff 	movabs $0xfffffffffffffff,%rcx
  411357:	ff ff 0f 
  41135a:	48 39 c8             	cmp    %rcx,%rax
  41135d:	48 0f 47 c1          	cmova  %rcx,%rax
  411361:	48 8d 1c c5 00 00 00 	lea    0x0(,%rax,8),%rbx
  411368:	00 
  411369:	eb c7                	jmp    411332 <_ZNSt6vectorIdSaIdEE17_M_realloc_insertIJRKdEEEvN9__gnu_cxx17__normal_iteratorIPdS1_EEDpOT_+0x102>
  41136b:	bf 3e 37 41 00       	mov    $0x41373e,%edi
  411370:	e8 0b 1e ff ff       	callq  403180 <_ZSt20__throw_length_errorPKc@plt>
  411375:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  41137c:	00 00 00 
  41137f:	90                   	nop

0000000000411380 <_ZNSt6vectorImSaImEE17_M_realloc_insertIJmEEEvN9__gnu_cxx17__normal_iteratorIPmS1_EEDpOT_>:
  411380:	41 57                	push   %r15
  411382:	49 89 d7             	mov    %rdx,%r15
  411385:	48 ba ff ff ff ff ff 	movabs $0xfffffffffffffff,%rdx
  41138c:	ff ff 0f 
  41138f:	41 56                	push   %r14
  411391:	41 55                	push   %r13
  411393:	41 54                	push   %r12
  411395:	55                   	push   %rbp
  411396:	53                   	push   %rbx
  411397:	48 83 ec 18          	sub    $0x18,%rsp
  41139b:	4c 8b 67 08          	mov    0x8(%rdi),%r12
  41139f:	4c 8b 37             	mov    (%rdi),%r14
  4113a2:	4c 89 e0             	mov    %r12,%rax
  4113a5:	4c 29 f0             	sub    %r14,%rax
  4113a8:	48 c1 f8 03          	sar    $0x3,%rax
  4113ac:	48 39 d0             	cmp    %rdx,%rax
  4113af:	0f 84 06 01 00 00    	je     4114bb <_ZNSt6vectorImSaImEE17_M_realloc_insertIJmEEEvN9__gnu_cxx17__normal_iteratorIPmS1_EEDpOT_+0x13b>
  4113b5:	48 85 c0             	test   %rax,%rax
  4113b8:	ba 01 00 00 00       	mov    $0x1,%edx
  4113bd:	48 0f 45 d0          	cmovne %rax,%rdx
  4113c1:	31 c9                	xor    %ecx,%ecx
  4113c3:	48 01 d0             	add    %rdx,%rax
  4113c6:	0f 92 c1             	setb   %cl
  4113c9:	48 89 f2             	mov    %rsi,%rdx
  4113cc:	48 89 fd             	mov    %rdi,%rbp
  4113cf:	49 89 f5             	mov    %rsi,%r13
  4113d2:	4c 29 f2             	sub    %r14,%rdx
  4113d5:	48 85 c9             	test   %rcx,%rcx
  4113d8:	0f 85 9a 00 00 00    	jne    411478 <_ZNSt6vectorImSaImEE17_M_realloc_insertIJmEEEvN9__gnu_cxx17__normal_iteratorIPmS1_EEDpOT_+0xf8>
  4113de:	48 85 c0             	test   %rax,%rax
  4113e1:	0f 85 b9 00 00 00    	jne    4114a0 <_ZNSt6vectorImSaImEE17_M_realloc_insertIJmEEEvN9__gnu_cxx17__normal_iteratorIPmS1_EEDpOT_+0x120>
  4113e7:	31 db                	xor    %ebx,%ebx
  4113e9:	31 ff                	xor    %edi,%edi
  4113eb:	49 8b 07             	mov    (%r15),%rax
  4113ee:	4d 29 ec             	sub    %r13,%r12
  4113f1:	4c 8d 7c 17 08       	lea    0x8(%rdi,%rdx,1),%r15
  4113f6:	48 89 04 17          	mov    %rax,(%rdi,%rdx,1)
  4113fa:	c4 e1 f9 6e cf       	vmovq  %rdi,%xmm1
  4113ff:	4b 8d 04 27          	lea    (%r15,%r12,1),%rax
  411403:	c4 e3 f1 22 c0 01    	vpinsrq $0x1,%rax,%xmm1,%xmm0
  411409:	c5 f9 7f 04 24       	vmovdqa %xmm0,(%rsp)
  41140e:	48 85 d2             	test   %rdx,%rdx
  411411:	7f 2d                	jg     411440 <_ZNSt6vectorImSaImEE17_M_realloc_insertIJmEEEvN9__gnu_cxx17__normal_iteratorIPmS1_EEDpOT_+0xc0>
  411413:	4d 85 e4             	test   %r12,%r12
  411416:	7f 48                	jg     411460 <_ZNSt6vectorImSaImEE17_M_realloc_insertIJmEEEvN9__gnu_cxx17__normal_iteratorIPmS1_EEDpOT_+0xe0>
  411418:	4d 85 f6             	test   %r14,%r14
  41141b:	75 30                	jne    41144d <_ZNSt6vectorImSaImEE17_M_realloc_insertIJmEEEvN9__gnu_cxx17__normal_iteratorIPmS1_EEDpOT_+0xcd>
  41141d:	48 89 5d 10          	mov    %rbx,0x10(%rbp)
  411421:	c5 f9 6f 14 24       	vmovdqa (%rsp),%xmm2
  411426:	c5 fa 7f 55 00       	vmovdqu %xmm2,0x0(%rbp)
  41142b:	48 83 c4 18          	add    $0x18,%rsp
  41142f:	5b                   	pop    %rbx
  411430:	5d                   	pop    %rbp
  411431:	41 5c                	pop    %r12
  411433:	41 5d                	pop    %r13
  411435:	41 5e                	pop    %r14
  411437:	41 5f                	pop    %r15
  411439:	c3                   	retq   
  41143a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  411440:	4c 89 f6             	mov    %r14,%rsi
  411443:	e8 58 20 ff ff       	callq  4034a0 <memmove@plt>
  411448:	4d 85 e4             	test   %r12,%r12
  41144b:	7f 13                	jg     411460 <_ZNSt6vectorImSaImEE17_M_realloc_insertIJmEEEvN9__gnu_cxx17__normal_iteratorIPmS1_EEDpOT_+0xe0>
  41144d:	48 8b 75 10          	mov    0x10(%rbp),%rsi
  411451:	4c 89 f7             	mov    %r14,%rdi
  411454:	4c 29 f6             	sub    %r14,%rsi
  411457:	e8 a4 1e ff ff       	callq  403300 <_ZdlPvm@plt>
  41145c:	eb bf                	jmp    41141d <_ZNSt6vectorImSaImEE17_M_realloc_insertIJmEEEvN9__gnu_cxx17__normal_iteratorIPmS1_EEDpOT_+0x9d>
  41145e:	66 90                	xchg   %ax,%ax
  411460:	4c 89 e2             	mov    %r12,%rdx
  411463:	4c 89 ee             	mov    %r13,%rsi
  411466:	4c 89 ff             	mov    %r15,%rdi
  411469:	e8 22 1e ff ff       	callq  403290 <memcpy@plt>
  41146e:	4d 85 f6             	test   %r14,%r14
  411471:	74 aa                	je     41141d <_ZNSt6vectorImSaImEE17_M_realloc_insertIJmEEEvN9__gnu_cxx17__normal_iteratorIPmS1_EEDpOT_+0x9d>
  411473:	eb d8                	jmp    41144d <_ZNSt6vectorImSaImEE17_M_realloc_insertIJmEEEvN9__gnu_cxx17__normal_iteratorIPmS1_EEDpOT_+0xcd>
  411475:	0f 1f 00             	nopl   (%rax)
  411478:	48 bb f8 ff ff ff ff 	movabs $0x7ffffffffffffff8,%rbx
  41147f:	ff ff 7f 
  411482:	48 89 df             	mov    %rbx,%rdi
  411485:	48 89 14 24          	mov    %rdx,(%rsp)
  411489:	e8 62 1e ff ff       	callq  4032f0 <_Znwm@plt>
  41148e:	48 89 c7             	mov    %rax,%rdi
  411491:	48 8b 14 24          	mov    (%rsp),%rdx
  411495:	48 01 c3             	add    %rax,%rbx
  411498:	e9 4e ff ff ff       	jmpq   4113eb <_ZNSt6vectorImSaImEE17_M_realloc_insertIJmEEEvN9__gnu_cxx17__normal_iteratorIPmS1_EEDpOT_+0x6b>
  41149d:	0f 1f 00             	nopl   (%rax)
  4114a0:	48 b9 ff ff ff ff ff 	movabs $0xfffffffffffffff,%rcx
  4114a7:	ff ff 0f 
  4114aa:	48 39 c8             	cmp    %rcx,%rax
  4114ad:	48 0f 47 c1          	cmova  %rcx,%rax
  4114b1:	48 8d 1c c5 00 00 00 	lea    0x0(,%rax,8),%rbx
  4114b8:	00 
  4114b9:	eb c7                	jmp    411482 <_ZNSt6vectorImSaImEE17_M_realloc_insertIJmEEEvN9__gnu_cxx17__normal_iteratorIPmS1_EEDpOT_+0x102>
  4114bb:	bf 3e 37 41 00       	mov    $0x41373e,%edi
  4114c0:	e8 bb 1c ff ff       	callq  403180 <_ZSt20__throw_length_errorPKc@plt>
  4114c5:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  4114cc:	00 00 00 
  4114cf:	90                   	nop

00000000004114d0 <_ZNSt12_Destroy_auxILb0EE9__destroyIPSt6vectorIdSaIdEEEEvT_S6_>:
  4114d0:	55                   	push   %rbp
  4114d1:	48 89 f5             	mov    %rsi,%rbp
  4114d4:	53                   	push   %rbx
  4114d5:	48 89 fb             	mov    %rdi,%rbx
  4114d8:	48 83 ec 08          	sub    $0x8,%rsp
  4114dc:	48 39 f7             	cmp    %rsi,%rdi
  4114df:	74 24                	je     411505 <_ZNSt12_Destroy_auxILb0EE9__destroyIPSt6vectorIdSaIdEEEEvT_S6_+0x35>
  4114e1:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  4114e8:	48 8b 3b             	mov    (%rbx),%rdi
  4114eb:	48 85 ff             	test   %rdi,%rdi
  4114ee:	74 20                	je     411510 <_ZNSt12_Destroy_auxILb0EE9__destroyIPSt6vectorIdSaIdEEEEvT_S6_+0x40>
  4114f0:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  4114f4:	48 83 c3 18          	add    $0x18,%rbx
  4114f8:	48 29 fe             	sub    %rdi,%rsi
  4114fb:	e8 00 1e ff ff       	callq  403300 <_ZdlPvm@plt>
  411500:	48 39 dd             	cmp    %rbx,%rbp
  411503:	75 e3                	jne    4114e8 <_ZNSt12_Destroy_auxILb0EE9__destroyIPSt6vectorIdSaIdEEEEvT_S6_+0x18>
  411505:	48 83 c4 08          	add    $0x8,%rsp
  411509:	5b                   	pop    %rbx
  41150a:	5d                   	pop    %rbp
  41150b:	c3                   	retq   
  41150c:	0f 1f 40 00          	nopl   0x0(%rax)
  411510:	48 83 c3 18          	add    $0x18,%rbx
  411514:	48 39 dd             	cmp    %rbx,%rbp
  411517:	75 cf                	jne    4114e8 <_ZNSt12_Destroy_auxILb0EE9__destroyIPSt6vectorIdSaIdEEEEvT_S6_+0x18>
  411519:	48 83 c4 08          	add    $0x8,%rsp
  41151d:	5b                   	pop    %rbx
  41151e:	5d                   	pop    %rbp
  41151f:	c3                   	retq   

0000000000411520 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_>:
  411520:	41 57                	push   %r15
  411522:	41 56                	push   %r14
  411524:	49 89 fe             	mov    %rdi,%r14
  411527:	41 55                	push   %r13
  411529:	41 54                	push   %r12
  41152b:	55                   	push   %rbp
  41152c:	48 89 d5             	mov    %rdx,%rbp
  41152f:	48 ba ab aa aa aa aa 	movabs $0xaaaaaaaaaaaaaaab,%rdx
  411536:	aa aa aa 
  411539:	53                   	push   %rbx
  41153a:	48 89 f3             	mov    %rsi,%rbx
  41153d:	48 83 ec 28          	sub    $0x28,%rsp
  411541:	4c 8b 2f             	mov    (%rdi),%r13
  411544:	4c 8b 7f 10          	mov    0x10(%rdi),%r15
  411548:	4d 29 ef             	sub    %r13,%r15
  41154b:	4c 89 f8             	mov    %r15,%rax
  41154e:	48 c1 f8 03          	sar    $0x3,%rax
  411552:	48 0f af c2          	imul   %rdx,%rax
  411556:	48 39 f0             	cmp    %rsi,%rax
  411559:	0f 82 b1 01 00 00    	jb     411710 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x1f0>
  41155f:	4c 8b 7f 08          	mov    0x8(%rdi),%r15
  411563:	4c 89 f8             	mov    %r15,%rax
  411566:	4c 29 e8             	sub    %r13,%rax
  411569:	48 c1 f8 03          	sar    $0x3,%rax
  41156d:	48 0f af c2          	imul   %rdx,%rax
  411571:	48 39 c6             	cmp    %rax,%rsi
  411574:	0f 86 f6 00 00 00    	jbe    411670 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x150>
  41157a:	4d 39 fd             	cmp    %r15,%r13
  41157d:	74 31                	je     4115b0 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x90>
  41157f:	90                   	nop
  411580:	4c 89 ef             	mov    %r13,%rdi
  411583:	48 89 ee             	mov    %rbp,%rsi
  411586:	49 83 c5 18          	add    $0x18,%r13
  41158a:	e8 31 e0 ff ff       	callq  40f5c0 <_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0>
  41158f:	4d 39 ef             	cmp    %r13,%r15
  411592:	75 ec                	jne    411580 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x60>
  411594:	4d 8b 7e 08          	mov    0x8(%r14),%r15
  411598:	48 ba ab aa aa aa aa 	movabs $0xaaaaaaaaaaaaaaab,%rdx
  41159f:	aa aa aa 
  4115a2:	4c 89 f8             	mov    %r15,%rax
  4115a5:	49 2b 06             	sub    (%r14),%rax
  4115a8:	48 c1 f8 03          	sar    $0x3,%rax
  4115ac:	48 0f af c2          	imul   %rdx,%rax
  4115b0:	48 29 c3             	sub    %rax,%rbx
  4115b3:	0f 84 8f 03 00 00    	je     411948 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x428>
  4115b9:	48 8b 75 00          	mov    0x0(%rbp),%rsi
  4115bd:	4d 89 fc             	mov    %r15,%r12
  4115c0:	4c 8b 6d 08          	mov    0x8(%rbp),%r13
  4115c4:	49 c7 04 24 00 00 00 	movq   $0x0,(%r12)
  4115cb:	00 
  4115cc:	49 c7 44 24 08 00 00 	movq   $0x0,0x8(%r12)
  4115d3:	00 00 
  4115d5:	49 c7 44 24 10 00 00 	movq   $0x0,0x10(%r12)
  4115dc:	00 00 
  4115de:	49 29 f5             	sub    %rsi,%r13
  4115e1:	0f 84 01 01 00 00    	je     4116e8 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x1c8>
  4115e7:	48 b8 f8 ff ff ff ff 	movabs $0x7ffffffffffffff8,%rax
  4115ee:	ff ff 7f 
  4115f1:	49 39 c5             	cmp    %rax,%r13
  4115f4:	0f 87 1e 03 00 00    	ja     411918 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x3f8>
  4115fa:	4c 89 ef             	mov    %r13,%rdi
  4115fd:	e8 ee 1c ff ff       	callq  4032f0 <_Znwm@plt>
  411602:	48 89 c1             	mov    %rax,%rcx
  411605:	49 01 cd             	add    %rcx,%r13
  411608:	4d 89 6c 24 10       	mov    %r13,0x10(%r12)
  41160d:	62 f2 fd 08 7c c1    	vpbroadcastq %rcx,%xmm0
  411613:	c4 c1 7a 7f 04 24    	vmovdqu %xmm0,(%r12)
  411619:	48 8b 45 08          	mov    0x8(%rbp),%rax
  41161d:	48 8b 75 00          	mov    0x0(%rbp),%rsi
  411621:	49 89 c5             	mov    %rax,%r13
  411624:	49 29 f5             	sub    %rsi,%r13
  411627:	48 39 f0             	cmp    %rsi,%rax
  41162a:	0f 84 c0 00 00 00    	je     4116f0 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x1d0>
  411630:	48 89 cf             	mov    %rcx,%rdi
  411633:	4c 89 ea             	mov    %r13,%rdx
  411636:	48 89 34 24          	mov    %rsi,(%rsp)
  41163a:	e8 61 1e ff ff       	callq  4034a0 <memmove@plt>
  41163f:	48 89 c1             	mov    %rax,%rcx
  411642:	4c 01 e9             	add    %r13,%rcx
  411645:	49 89 4c 24 08       	mov    %rcx,0x8(%r12)
  41164a:	49 83 c4 18          	add    $0x18,%r12
  41164e:	48 ff cb             	dec    %rbx
  411651:	48 8b 34 24          	mov    (%rsp),%rsi
  411655:	0f 85 65 ff ff ff    	jne    4115c0 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0xa0>
  41165b:	4d 89 66 08          	mov    %r12,0x8(%r14)
  41165f:	48 83 c4 28          	add    $0x28,%rsp
  411663:	5b                   	pop    %rbx
  411664:	5d                   	pop    %rbp
  411665:	41 5c                	pop    %r12
  411667:	41 5d                	pop    %r13
  411669:	41 5e                	pop    %r14
  41166b:	41 5f                	pop    %r15
  41166d:	c3                   	retq   
  41166e:	66 90                	xchg   %ax,%ax
  411670:	48 85 f6             	test   %rsi,%rsi
  411673:	74 2b                	je     4116a0 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x180>
  411675:	48 8d 04 76          	lea    (%rsi,%rsi,2),%rax
  411679:	49 8d 5c c5 00       	lea    0x0(%r13,%rax,8),%rbx
  41167e:	49 39 dd             	cmp    %rbx,%r13
  411681:	74 1d                	je     4116a0 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x180>
  411683:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  411688:	4c 89 ef             	mov    %r13,%rdi
  41168b:	48 89 ee             	mov    %rbp,%rsi
  41168e:	49 83 c5 18          	add    $0x18,%r13
  411692:	e8 29 df ff ff       	callq  40f5c0 <_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0>
  411697:	4c 39 eb             	cmp    %r13,%rbx
  41169a:	75 ec                	jne    411688 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x168>
  41169c:	4d 8b 7e 08          	mov    0x8(%r14),%r15
  4116a0:	4d 39 fd             	cmp    %r15,%r13
  4116a3:	74 ba                	je     41165f <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x13f>
  4116a5:	4c 89 eb             	mov    %r13,%rbx
  4116a8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  4116af:	00 
  4116b0:	48 8b 3b             	mov    (%rbx),%rdi
  4116b3:	48 85 ff             	test   %rdi,%rdi
  4116b6:	0f 84 44 02 00 00    	je     411900 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x3e0>
  4116bc:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  4116c0:	48 83 c3 18          	add    $0x18,%rbx
  4116c4:	48 29 fe             	sub    %rdi,%rsi
  4116c7:	e8 34 1c ff ff       	callq  403300 <_ZdlPvm@plt>
  4116cc:	49 39 df             	cmp    %rbx,%r15
  4116cf:	75 df                	jne    4116b0 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x190>
  4116d1:	4d 89 6e 08          	mov    %r13,0x8(%r14)
  4116d5:	48 83 c4 28          	add    $0x28,%rsp
  4116d9:	5b                   	pop    %rbx
  4116da:	5d                   	pop    %rbp
  4116db:	41 5c                	pop    %r12
  4116dd:	41 5d                	pop    %r13
  4116df:	41 5e                	pop    %r14
  4116e1:	41 5f                	pop    %r15
  4116e3:	c3                   	retq   
  4116e4:	0f 1f 40 00          	nopl   0x0(%rax)
  4116e8:	31 c9                	xor    %ecx,%ecx
  4116ea:	e9 16 ff ff ff       	jmpq   411605 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0xe5>
  4116ef:	90                   	nop
  4116f0:	4c 01 e9             	add    %r13,%rcx
  4116f3:	49 89 4c 24 08       	mov    %rcx,0x8(%r12)
  4116f8:	49 83 c4 18          	add    $0x18,%r12
  4116fc:	48 ff cb             	dec    %rbx
  4116ff:	0f 85 bb fe ff ff    	jne    4115c0 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0xa0>
  411705:	e9 51 ff ff ff       	jmpq   41165b <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x13b>
  41170a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  411710:	48 b8 55 55 55 55 55 	movabs $0x555555555555555,%rax
  411717:	55 55 05 
  41171a:	48 39 c6             	cmp    %rax,%rsi
  41171d:	0f 87 2d 02 00 00    	ja     411950 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x430>
  411723:	48 8d 04 76          	lea    (%rsi,%rsi,2),%rax
  411727:	48 8d 3c c5 00 00 00 	lea    0x0(,%rax,8),%rdi
  41172e:	00 
  41172f:	48 89 7c 24 18       	mov    %rdi,0x18(%rsp)
  411734:	48 85 f6             	test   %rsi,%rsi
  411737:	0f 84 43 01 00 00    	je     411880 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x360>
  41173d:	e8 ae 1b ff ff       	callq  4032f0 <_Znwm@plt>
  411742:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
  411747:	4c 8b 45 08          	mov    0x8(%rbp),%r8
  41174b:	4c 8b 7d 00          	mov    0x0(%rbp),%r15
  41174f:	49 89 c4             	mov    %rax,%r12
  411752:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  411758:	4d 89 c5             	mov    %r8,%r13
  41175b:	49 c7 04 24 00 00 00 	movq   $0x0,(%r12)
  411762:	00 
  411763:	49 c7 44 24 08 00 00 	movq   $0x0,0x8(%r12)
  41176a:	00 00 
  41176c:	49 c7 44 24 10 00 00 	movq   $0x0,0x10(%r12)
  411773:	00 00 
  411775:	4d 29 fd             	sub    %r15,%r13
  411778:	0f 84 f2 00 00 00    	je     411870 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x350>
  41177e:	48 b8 f8 ff ff ff ff 	movabs $0x7ffffffffffffff8,%rax
  411785:	ff ff 7f 
  411788:	49 39 c5             	cmp    %rax,%r13
  41178b:	0f 87 97 01 00 00    	ja     411928 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x408>
  411791:	4c 89 ef             	mov    %r13,%rdi
  411794:	e8 57 1b ff ff       	callq  4032f0 <_Znwm@plt>
  411799:	4c 8b 45 08          	mov    0x8(%rbp),%r8
  41179d:	4c 8b 7d 00          	mov    0x0(%rbp),%r15
  4117a1:	4c 89 c2             	mov    %r8,%rdx
  4117a4:	48 89 c1             	mov    %rax,%rcx
  4117a7:	4c 29 fa             	sub    %r15,%rdx
  4117aa:	62 f2 fd 08 7c c1    	vpbroadcastq %rcx,%xmm0
  4117b0:	4a 8d 04 29          	lea    (%rcx,%r13,1),%rax
  4117b4:	49 89 44 24 10       	mov    %rax,0x10(%r12)
  4117b9:	c4 c1 7a 7f 04 24    	vmovdqu %xmm0,(%r12)
  4117bf:	4d 39 f8             	cmp    %r15,%r8
  4117c2:	74 20                	je     4117e4 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x2c4>
  4117c4:	48 89 cf             	mov    %rcx,%rdi
  4117c7:	4c 89 fe             	mov    %r15,%rsi
  4117ca:	4c 89 44 24 08       	mov    %r8,0x8(%rsp)
  4117cf:	48 89 14 24          	mov    %rdx,(%rsp)
  4117d3:	e8 c8 1c ff ff       	callq  4034a0 <memmove@plt>
  4117d8:	4c 8b 44 24 08       	mov    0x8(%rsp),%r8
  4117dd:	48 8b 14 24          	mov    (%rsp),%rdx
  4117e1:	48 89 c1             	mov    %rax,%rcx
  4117e4:	48 01 d1             	add    %rdx,%rcx
  4117e7:	49 89 4c 24 08       	mov    %rcx,0x8(%r12)
  4117ec:	49 83 c4 18          	add    $0x18,%r12
  4117f0:	48 ff cb             	dec    %rbx
  4117f3:	74 5b                	je     411850 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x330>
  4117f5:	4d 85 ed             	test   %r13,%r13
  4117f8:	0f 85 5a ff ff ff    	jne    411758 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x238>
  4117fe:	48 6b db 18          	imul   $0x18,%rbx,%rbx
  411802:	49 8d 2c 1c          	lea    (%r12,%rbx,1),%rbp
  411806:	4c 89 c3             	mov    %r8,%rbx
  411809:	4c 29 fb             	sub    %r15,%rbx
  41180c:	49 c7 04 24 00 00 00 	movq   $0x0,(%r12)
  411813:	00 
  411814:	49 c7 44 24 08 00 00 	movq   $0x0,0x8(%r12)
  41181b:	00 00 
  41181d:	49 89 5c 24 10       	mov    %rbx,0x10(%r12)
  411822:	4d 39 f8             	cmp    %r15,%r8
  411825:	0f 84 a4 01 00 00    	je     4119cf <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x4af>
  41182b:	31 ff                	xor    %edi,%edi
  41182d:	48 89 da             	mov    %rbx,%rdx
  411830:	4c 89 fe             	mov    %r15,%rsi
  411833:	4c 89 04 24          	mov    %r8,(%rsp)
  411837:	49 83 c4 18          	add    $0x18,%r12
  41183b:	e8 60 1c ff ff       	callq  4034a0 <memmove@plt>
  411840:	49 89 5c 24 f0       	mov    %rbx,-0x10(%r12)
  411845:	4c 39 e5             	cmp    %r12,%rbp
  411848:	4c 8b 04 24          	mov    (%rsp),%r8
  41184c:	75 be                	jne    41180c <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x2ec>
  41184e:	66 90                	xchg   %ax,%ax
  411850:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
  411855:	4d 8b 2e             	mov    (%r14),%r13
  411858:	4d 8b 7e 10          	mov    0x10(%r14),%r15
  41185c:	48 03 44 24 10       	add    0x10(%rsp),%rax
  411861:	4d 29 ef             	sub    %r13,%r15
  411864:	eb 28                	jmp    41188e <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x36e>
  411866:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  41186d:	00 00 00 
  411870:	31 d2                	xor    %edx,%edx
  411872:	31 c9                	xor    %ecx,%ecx
  411874:	e9 31 ff ff ff       	jmpq   4117aa <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x28a>
  411879:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  411880:	48 c7 44 24 10 00 00 	movq   $0x0,0x10(%rsp)
  411887:	00 00 
  411889:	31 c0                	xor    %eax,%eax
  41188b:	45 31 e4             	xor    %r12d,%r12d
  41188e:	c5 fa 7e 4c 24 10    	vmovq  0x10(%rsp),%xmm1
  411894:	49 8b 6e 08          	mov    0x8(%r14),%rbp
  411898:	c4 c3 f1 22 c4 01    	vpinsrq $0x1,%r12,%xmm1,%xmm0
  41189e:	49 89 46 10          	mov    %rax,0x10(%r14)
  4118a2:	c4 c1 7a 7f 06       	vmovdqu %xmm0,(%r14)
  4118a7:	4c 89 eb             	mov    %r13,%rbx
  4118aa:	4c 39 ed             	cmp    %r13,%rbp
  4118ad:	74 1e                	je     4118cd <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x3ad>
  4118af:	90                   	nop
  4118b0:	48 8b 3b             	mov    (%rbx),%rdi
  4118b3:	48 85 ff             	test   %rdi,%rdi
  4118b6:	74 38                	je     4118f0 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x3d0>
  4118b8:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  4118bc:	48 83 c3 18          	add    $0x18,%rbx
  4118c0:	48 29 fe             	sub    %rdi,%rsi
  4118c3:	e8 38 1a ff ff       	callq  403300 <_ZdlPvm@plt>
  4118c8:	48 39 dd             	cmp    %rbx,%rbp
  4118cb:	75 e3                	jne    4118b0 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x390>
  4118cd:	4d 85 ed             	test   %r13,%r13
  4118d0:	0f 84 89 fd ff ff    	je     41165f <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x13f>
  4118d6:	48 83 c4 28          	add    $0x28,%rsp
  4118da:	5b                   	pop    %rbx
  4118db:	5d                   	pop    %rbp
  4118dc:	41 5c                	pop    %r12
  4118de:	4c 89 ef             	mov    %r13,%rdi
  4118e1:	41 5d                	pop    %r13
  4118e3:	41 5e                	pop    %r14
  4118e5:	4c 89 fe             	mov    %r15,%rsi
  4118e8:	41 5f                	pop    %r15
  4118ea:	e9 11 1a ff ff       	jmpq   403300 <_ZdlPvm@plt>
  4118ef:	90                   	nop
  4118f0:	48 83 c3 18          	add    $0x18,%rbx
  4118f4:	48 39 dd             	cmp    %rbx,%rbp
  4118f7:	75 b7                	jne    4118b0 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x390>
  4118f9:	eb d2                	jmp    4118cd <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x3ad>
  4118fb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  411900:	48 83 c3 18          	add    $0x18,%rbx
  411904:	49 39 df             	cmp    %rbx,%r15
  411907:	0f 85 a3 fd ff ff    	jne    4116b0 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x190>
  41190d:	e9 bf fd ff ff       	jmpq   4116d1 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x1b1>
  411912:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  411918:	4d 85 ed             	test   %r13,%r13
  41191b:	79 1b                	jns    411938 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x418>
  41191d:	e8 4e 19 ff ff       	callq  403270 <_ZSt28__throw_bad_array_new_lengthv@plt>
  411922:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  411928:	4d 85 ed             	test   %r13,%r13
  41192b:	79 13                	jns    411940 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x420>
  41192d:	e8 3e 19 ff ff       	callq  403270 <_ZSt28__throw_bad_array_new_lengthv@plt>
  411932:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  411938:	e8 e3 17 ff ff       	callq  403120 <_ZSt17__throw_bad_allocv@plt>
  41193d:	0f 1f 00             	nopl   (%rax)
  411940:	e8 db 17 ff ff       	callq  403120 <_ZSt17__throw_bad_allocv@plt>
  411945:	0f 1f 00             	nopl   (%rax)
  411948:	4d 89 fc             	mov    %r15,%r12
  41194b:	e9 0b fd ff ff       	jmpq   41165b <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x13b>
  411950:	bf f8 36 41 00       	mov    $0x4136f8,%edi
  411955:	e8 26 18 ff ff       	callq  403180 <_ZSt20__throw_length_errorPKc@plt>
  41195a:	48 89 c7             	mov    %rax,%rdi
  41195d:	eb 05                	jmp    411964 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x444>
  41195f:	48 89 c7             	mov    %rax,%rdi
  411962:	eb 1a                	jmp    41197e <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x45e>
  411964:	c5 f8 77             	vzeroupper 
  411967:	e8 e4 17 ff ff       	callq  403150 <__cxa_begin_catch@plt>
  41196c:	48 8b 7c 24 10       	mov    0x10(%rsp),%rdi
  411971:	4c 89 e6             	mov    %r12,%rsi
  411974:	e8 57 fb ff ff       	callq  4114d0 <_ZNSt12_Destroy_auxILb0EE9__destroyIPSt6vectorIdSaIdEEEEvT_S6_>
  411979:	e8 92 1a ff ff       	callq  403410 <__cxa_rethrow@plt>
  41197e:	c5 f8 77             	vzeroupper 
  411981:	e8 ca 17 ff ff       	callq  403150 <__cxa_begin_catch@plt>
  411986:	4c 89 e6             	mov    %r12,%rsi
  411989:	4c 89 ff             	mov    %r15,%rdi
  41198c:	e8 3f fb ff ff       	callq  4114d0 <_ZNSt12_Destroy_auxILb0EE9__destroyIPSt6vectorIdSaIdEEEEvT_S6_>
  411991:	e8 7a 1a ff ff       	callq  403410 <__cxa_rethrow@plt>
  411996:	48 89 c5             	mov    %rax,%rbp
  411999:	eb 05                	jmp    4119a0 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x480>
  41199b:	48 89 c5             	mov    %rax,%rbp
  41199e:	eb 1f                	jmp    4119bf <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x49f>
  4119a0:	c5 f8 77             	vzeroupper 
  4119a3:	e8 08 1b ff ff       	callq  4034b0 <__cxa_end_catch@plt>
  4119a8:	48 8b 7c 24 10       	mov    0x10(%rsp),%rdi
  4119ad:	48 8b 74 24 18       	mov    0x18(%rsp),%rsi
  4119b2:	e8 49 19 ff ff       	callq  403300 <_ZdlPvm@plt>
  4119b7:	48 89 ef             	mov    %rbp,%rdi
  4119ba:	e8 41 1b ff ff       	callq  403500 <_Unwind_Resume@plt>
  4119bf:	c5 f8 77             	vzeroupper 
  4119c2:	e8 e9 1a ff ff       	callq  4034b0 <__cxa_end_catch@plt>
  4119c7:	48 89 ef             	mov    %rbp,%rdi
  4119ca:	e8 31 1b ff ff       	callq  403500 <_Unwind_Resume@plt>
  4119cf:	49 89 5c 24 08       	mov    %rbx,0x8(%r12)
  4119d4:	49 83 c4 18          	add    $0x18,%r12
  4119d8:	4c 39 e5             	cmp    %r12,%rbp
  4119db:	0f 85 2b fe ff ff    	jne    41180c <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x2ec>
  4119e1:	e9 6a fe ff ff       	jmpq   411850 <_ZNSt6vectorIS_IdSaIdEESaIS1_EE14_M_fill_assignEmRKS1_+0x330>
  4119e6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  4119ed:	00 00 00 

00000000004119f0 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv>:
  4119f0:	c4 e2 7d 59 1d 37 1f 	vpbroadcastq 0x1f37(%rip),%ymm3        # 413930 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1d0>
  4119f7:	00 00 
  4119f9:	c4 e2 7d 59 25 36 1f 	vpbroadcastq 0x1f36(%rip),%ymm4        # 413938 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1d8>
  411a00:	00 00 
  411a02:	c4 e2 7d 59 2d 35 1f 	vpbroadcastq 0x1f35(%rip),%ymm5        # 413940 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1e0>
  411a09:	00 00 
  411a0b:	c4 e2 7d 59 35 34 1f 	vpbroadcastq 0x1f34(%rip),%ymm6        # 413948 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1e8>
  411a12:	00 00 
  411a14:	48 89 f8             	mov    %rdi,%rax
  411a17:	48 8d 8f e0 04 00 00 	lea    0x4e0(%rdi),%rcx
  411a1e:	48 89 fa             	mov    %rdi,%rdx
  411a21:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  411a28:	c5 dd db 4a 08       	vpand  0x8(%rdx),%ymm4,%ymm1
  411a2d:	c5 e5 db 02          	vpand  (%rdx),%ymm3,%ymm0
  411a31:	48 83 c2 20          	add    $0x20,%rdx
  411a35:	c5 fd eb c1          	vpor   %ymm1,%ymm0,%ymm0
  411a39:	c5 f5 73 d0 01       	vpsrlq $0x1,%ymm0,%ymm1
  411a3e:	c5 fd db c5          	vpand  %ymm5,%ymm0,%ymm0
  411a42:	c5 f5 ef 8a c0 04 00 	vpxor  0x4c0(%rdx),%ymm1,%ymm1
  411a49:	00 
  411a4a:	62 f2 fe 28 27 c8    	vptestnmq %ymm0,%ymm0,%k1
  411a50:	c5 f5 ef d6          	vpxor  %ymm6,%ymm1,%ymm2
  411a54:	62 f2 ed 29 64 c1    	vpblendmq %ymm1,%ymm2,%ymm0{%k1}
  411a5a:	c5 fe 7f 42 e0       	vmovdqu %ymm0,-0x20(%rdx)
  411a5f:	48 39 ca             	cmp    %rcx,%rdx
  411a62:	75 c4                	jne    411a28 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv+0x38>
  411a64:	48 8d 88 a0 09 00 00 	lea    0x9a0(%rax),%rcx
  411a6b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  411a70:	c5 dd db 4a 08       	vpand  0x8(%rdx),%ymm4,%ymm1
  411a75:	c5 e5 db 02          	vpand  (%rdx),%ymm3,%ymm0
  411a79:	48 83 c2 20          	add    $0x20,%rdx
  411a7d:	c5 fd eb c1          	vpor   %ymm1,%ymm0,%ymm0
  411a81:	c5 f5 73 d0 01       	vpsrlq $0x1,%ymm0,%ymm1
  411a86:	c5 fd db c5          	vpand  %ymm5,%ymm0,%ymm0
  411a8a:	c5 f5 ef 8a 00 fb ff 	vpxor  -0x500(%rdx),%ymm1,%ymm1
  411a91:	ff 
  411a92:	62 f2 fe 28 27 c8    	vptestnmq %ymm0,%ymm0,%k1
  411a98:	c5 f5 ef d6          	vpxor  %ymm6,%ymm1,%ymm2
  411a9c:	62 f2 ed 29 64 c1    	vpblendmq %ymm1,%ymm2,%ymm0{%k1}
  411aa2:	c5 fe 7f 42 e0       	vmovdqu %ymm0,-0x20(%rdx)
  411aa7:	48 39 d1             	cmp    %rdx,%rcx
  411aaa:	75 c4                	jne    411a70 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv+0x80>
  411aac:	c4 e2 79 59 05 7b 1e 	vpbroadcastq 0x1e7b(%rip),%xmm0        # 413930 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1d0>
  411ab3:	00 00 
  411ab5:	c4 e2 79 59 0d 7a 1e 	vpbroadcastq 0x1e7a(%rip),%xmm1        # 413938 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1d8>
  411abc:	00 00 
  411abe:	c5 f9 db 80 a0 09 00 	vpand  0x9a0(%rax),%xmm0,%xmm0
  411ac5:	00 
  411ac6:	c5 f1 db 88 a8 09 00 	vpand  0x9a8(%rax),%xmm1,%xmm1
  411acd:	00 
  411ace:	48 8b b0 b8 09 00 00 	mov    0x9b8(%rax),%rsi
  411ad5:	48 8b 90 b0 09 00 00 	mov    0x9b0(%rax),%rdx
  411adc:	c5 f9 eb c1          	vpor   %xmm1,%xmm0,%xmm0
  411ae0:	48 89 f1             	mov    %rsi,%rcx
  411ae3:	81 e1 ff ff ff 7f    	and    $0x7fffffff,%ecx
  411ae9:	c5 f1 73 d0 01       	vpsrlq $0x1,%xmm0,%xmm1
  411aee:	48 81 e2 00 00 00 80 	and    $0xffffffff80000000,%rdx
  411af5:	62 f1 fd 18 db 05 41 	vpandq 0x1e41(%rip){1to2},%xmm0,%xmm0        # 413940 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1e0>
  411afc:	1e 00 00 
  411aff:	c5 f1 ef 88 c0 04 00 	vpxor  0x4c0(%rax),%xmm1,%xmm1
  411b06:	00 
  411b07:	48 09 ca             	or     %rcx,%rdx
  411b0a:	62 f2 fe 08 27 c8    	vptestnmq %xmm0,%xmm0,%k1
  411b10:	48 89 d1             	mov    %rdx,%rcx
  411b13:	48 d1 e9             	shr    %rcx
  411b16:	62 f1 f5 18 ef 15 28 	vpxorq 0x1e28(%rip){1to2},%xmm1,%xmm2        # 413948 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1e8>
  411b1d:	1e 00 00 
  411b20:	62 f2 ed 09 64 c1    	vpblendmq %xmm1,%xmm2,%xmm0{%k1}
  411b26:	48 33 88 d0 04 00 00 	xor    0x4d0(%rax),%rcx
  411b2d:	83 e2 01             	and    $0x1,%edx
  411b30:	c5 fa 7f 80 a0 09 00 	vmovdqu %xmm0,0x9a0(%rax)
  411b37:	00 
  411b38:	74 0d                	je     411b47 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv+0x157>
  411b3a:	48 ba e9 19 66 a9 5a 	movabs $0xb5026f5aa96619e9,%rdx
  411b41:	6f 02 b5 
  411b44:	48 31 d1             	xor    %rdx,%rcx
  411b47:	48 8b 10             	mov    (%rax),%rdx
  411b4a:	48 81 e6 00 00 00 80 	and    $0xffffffff80000000,%rsi
  411b51:	81 e2 ff ff ff 7f    	and    $0x7fffffff,%edx
  411b57:	48 09 f2             	or     %rsi,%rdx
  411b5a:	48 89 88 b0 09 00 00 	mov    %rcx,0x9b0(%rax)
  411b61:	48 89 d1             	mov    %rdx,%rcx
  411b64:	48 d1 e9             	shr    %rcx
  411b67:	48 33 88 d8 04 00 00 	xor    0x4d8(%rax),%rcx
  411b6e:	83 e2 01             	and    $0x1,%edx
  411b71:	74 0d                	je     411b80 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv+0x190>
  411b73:	48 ba e9 19 66 a9 5a 	movabs $0xb5026f5aa96619e9,%rdx
  411b7a:	6f 02 b5 
  411b7d:	48 31 d1             	xor    %rdx,%rcx
  411b80:	48 89 88 b8 09 00 00 	mov    %rcx,0x9b8(%rax)
  411b87:	48 c7 80 c0 09 00 00 	movq   $0x0,0x9c0(%rax)
  411b8e:	00 00 00 00 
  411b92:	c5 f8 77             	vzeroupper 
  411b95:	c3                   	retq   
  411b96:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  411b9d:	00 00 00 

0000000000411ba0 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_>:
  411ba0:	41 57                	push   %r15
  411ba2:	41 56                	push   %r14
  411ba4:	41 55                	push   %r13
  411ba6:	41 54                	push   %r12
  411ba8:	55                   	push   %rbp
  411ba9:	53                   	push   %rbx
  411baa:	48 83 ec 28          	sub    $0x28,%rsp
  411bae:	48 89 74 24 08       	mov    %rsi,0x8(%rsp)
  411bb3:	48 39 fe             	cmp    %rdi,%rsi
  411bb6:	0f 84 99 01 00 00    	je     411d55 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x1b5>
  411bbc:	48 89 f1             	mov    %rsi,%rcx
  411bbf:	48 29 f9             	sub    %rdi,%rcx
  411bc2:	48 c1 f9 03          	sar    $0x3,%rcx
  411bc6:	48 89 c8             	mov    %rcx,%rax
  411bc9:	48 89 d3             	mov    %rdx,%rbx
  411bcc:	48 f7 e1             	mul    %rcx
  411bcf:	48 89 fd             	mov    %rdi,%rbp
  411bd2:	4c 8d 6f 08          	lea    0x8(%rdi),%r13
  411bd6:	0f 90 c0             	seto   %al
  411bd9:	0f b6 c0             	movzbl %al,%eax
  411bdc:	48 85 c0             	test   %rax,%rax
  411bdf:	0f 84 1b 02 00 00    	je     411e00 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x260>
  411be5:	4c 3b 6c 24 08       	cmp    0x8(%rsp),%r13
  411bea:	0f 84 65 01 00 00    	je     411d55 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x1b5>
  411bf0:	49 b9 55 55 55 55 55 	movabs $0x5555555555555555,%r9
  411bf7:	55 55 55 
  411bfa:	49 bc 00 00 a6 ed ff 	movabs $0x71d67fffeda60000,%r12
  411c01:	7f d6 71 
  411c04:	49 bf 00 00 00 00 e0 	movabs $0xfff7eee000000000,%r15
  411c0b:	ee f7 ff 
  411c0e:	66 90                	xchg   %ax,%ax
  411c10:	4c 89 e8             	mov    %r13,%rax
  411c13:	48 8b 93 c0 09 00 00 	mov    0x9c0(%rbx),%rdx
  411c1a:	48 29 e8             	sub    %rbp,%rax
  411c1d:	48 c1 f8 03          	sar    $0x3,%rax
  411c21:	48 89 d1             	mov    %rdx,%rcx
  411c24:	48 83 f8 ff          	cmp    $0xffffffffffffffff,%rax
  411c28:	0f 84 3a 01 00 00    	je     411d68 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x1c8>
  411c2e:	4c 8d 70 01          	lea    0x1(%rax),%r14
  411c32:	48 81 fa 37 01 00 00 	cmp    $0x137,%rdx
  411c39:	0f 87 79 01 00 00    	ja     411db8 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x218>
  411c3f:	48 8b 34 d3          	mov    (%rbx,%rdx,8),%rsi
  411c43:	48 8d 4a 01          	lea    0x1(%rdx),%rcx
  411c47:	48 89 f2             	mov    %rsi,%rdx
  411c4a:	48 c1 ea 1d          	shr    $0x1d,%rdx
  411c4e:	4c 21 ca             	and    %r9,%rdx
  411c51:	48 31 d6             	xor    %rdx,%rsi
  411c54:	48 89 f2             	mov    %rsi,%rdx
  411c57:	48 c1 e2 11          	shl    $0x11,%rdx
  411c5b:	4c 21 e2             	and    %r12,%rdx
  411c5e:	48 31 d6             	xor    %rdx,%rsi
  411c61:	48 89 f2             	mov    %rsi,%rdx
  411c64:	48 c1 e2 25          	shl    $0x25,%rdx
  411c68:	4c 21 fa             	and    %r15,%rdx
  411c6b:	48 31 d6             	xor    %rdx,%rsi
  411c6e:	48 89 f2             	mov    %rsi,%rdx
  411c71:	48 c1 ea 2b          	shr    $0x2b,%rdx
  411c75:	48 31 d6             	xor    %rdx,%rsi
  411c78:	48 89 f2             	mov    %rsi,%rdx
  411c7b:	c4 c2 cb f6 fe       	mulx   %r14,%rsi,%rdi
  411c80:	48 89 8b c0 09 00 00 	mov    %rcx,0x9c0(%rbx)
  411c87:	49 39 f6             	cmp    %rsi,%r14
  411c8a:	0f 86 a0 00 00 00    	jbe    411d30 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x190>
  411c90:	48 f7 d0             	not    %rax
  411c93:	31 d2                	xor    %edx,%edx
  411c95:	49 f7 f6             	div    %r14
  411c98:	49 89 d0             	mov    %rdx,%r8
  411c9b:	48 39 d6             	cmp    %rdx,%rsi
  411c9e:	72 55                	jb     411cf5 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x155>
  411ca0:	e9 8b 00 00 00       	jmpq   411d30 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x190>
  411ca5:	0f 1f 00             	nopl   (%rax)
  411ca8:	48 8b 34 c3          	mov    (%rbx,%rax,8),%rsi
  411cac:	48 8d 48 01          	lea    0x1(%rax),%rcx
  411cb0:	48 89 f0             	mov    %rsi,%rax
  411cb3:	48 c1 e8 1d          	shr    $0x1d,%rax
  411cb7:	4c 21 c8             	and    %r9,%rax
  411cba:	48 31 c6             	xor    %rax,%rsi
  411cbd:	48 89 f0             	mov    %rsi,%rax
  411cc0:	48 c1 e0 11          	shl    $0x11,%rax
  411cc4:	4c 21 e0             	and    %r12,%rax
  411cc7:	48 31 c6             	xor    %rax,%rsi
  411cca:	48 89 f0             	mov    %rsi,%rax
  411ccd:	48 c1 e0 25          	shl    $0x25,%rax
  411cd1:	4c 21 f8             	and    %r15,%rax
  411cd4:	48 31 c6             	xor    %rax,%rsi
  411cd7:	48 89 f0             	mov    %rsi,%rax
  411cda:	48 c1 e8 2b          	shr    $0x2b,%rax
  411cde:	48 31 c6             	xor    %rax,%rsi
  411ce1:	48 89 f2             	mov    %rsi,%rdx
  411ce4:	c4 c2 cb f6 fe       	mulx   %r14,%rsi,%rdi
  411ce9:	48 89 8b c0 09 00 00 	mov    %rcx,0x9c0(%rbx)
  411cf0:	49 39 f0             	cmp    %rsi,%r8
  411cf3:	76 3b                	jbe    411d30 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x190>
  411cf5:	48 89 c8             	mov    %rcx,%rax
  411cf8:	48 81 f9 37 01 00 00 	cmp    $0x137,%rcx
  411cff:	76 a7                	jbe    411ca8 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x108>
  411d01:	48 89 df             	mov    %rbx,%rdi
  411d04:	4c 89 44 24 10       	mov    %r8,0x10(%rsp)
  411d09:	e8 e2 fc ff ff       	callq  4119f0 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv>
  411d0e:	48 8b 83 c0 09 00 00 	mov    0x9c0(%rbx),%rax
  411d15:	4c 8b 44 24 10       	mov    0x10(%rsp),%r8
  411d1a:	49 b9 55 55 55 55 55 	movabs $0x5555555555555555,%r9
  411d21:	55 55 55 
  411d24:	eb 82                	jmp    411ca8 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x108>
  411d26:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  411d2d:	00 00 00 
  411d30:	48 89 f8             	mov    %rdi,%rax
  411d33:	48 8d 44 c5 00       	lea    0x0(%rbp,%rax,8),%rax
  411d38:	48 8b 08             	mov    (%rax),%rcx
  411d3b:	49 8b 55 00          	mov    0x0(%r13),%rdx
  411d3f:	49 89 4d 00          	mov    %rcx,0x0(%r13)
  411d43:	49 83 c5 08          	add    $0x8,%r13
  411d47:	48 89 10             	mov    %rdx,(%rax)
  411d4a:	4c 39 6c 24 08       	cmp    %r13,0x8(%rsp)
  411d4f:	0f 85 bb fe ff ff    	jne    411c10 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x70>
  411d55:	48 83 c4 28          	add    $0x28,%rsp
  411d59:	5b                   	pop    %rbx
  411d5a:	5d                   	pop    %rbp
  411d5b:	41 5c                	pop    %r12
  411d5d:	41 5d                	pop    %r13
  411d5f:	41 5e                	pop    %r14
  411d61:	41 5f                	pop    %r15
  411d63:	c3                   	retq   
  411d64:	0f 1f 40 00          	nopl   0x0(%rax)
  411d68:	48 81 fa 37 01 00 00 	cmp    $0x137,%rdx
  411d6f:	77 6f                	ja     411de0 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x240>
  411d71:	48 8d 41 01          	lea    0x1(%rcx),%rax
  411d75:	48 89 83 c0 09 00 00 	mov    %rax,0x9c0(%rbx)
  411d7c:	48 8b 04 cb          	mov    (%rbx,%rcx,8),%rax
  411d80:	48 89 c2             	mov    %rax,%rdx
  411d83:	48 c1 ea 1d          	shr    $0x1d,%rdx
  411d87:	4c 21 ca             	and    %r9,%rdx
  411d8a:	48 31 d0             	xor    %rdx,%rax
  411d8d:	48 89 c2             	mov    %rax,%rdx
  411d90:	48 c1 e2 11          	shl    $0x11,%rdx
  411d94:	4c 21 e2             	and    %r12,%rdx
  411d97:	48 31 d0             	xor    %rdx,%rax
  411d9a:	48 89 c2             	mov    %rax,%rdx
  411d9d:	48 c1 e2 25          	shl    $0x25,%rdx
  411da1:	4c 21 fa             	and    %r15,%rdx
  411da4:	48 31 d0             	xor    %rdx,%rax
  411da7:	48 89 c2             	mov    %rax,%rdx
  411daa:	48 c1 ea 2b          	shr    $0x2b,%rdx
  411dae:	48 31 d0             	xor    %rdx,%rax
  411db1:	eb 80                	jmp    411d33 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x193>
  411db3:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  411db8:	48 89 df             	mov    %rbx,%rdi
  411dbb:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
  411dc0:	e8 2b fc ff ff       	callq  4119f0 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv>
  411dc5:	48 8b 93 c0 09 00 00 	mov    0x9c0(%rbx),%rdx
  411dcc:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
  411dd1:	49 b9 55 55 55 55 55 	movabs $0x5555555555555555,%r9
  411dd8:	55 55 55 
  411ddb:	e9 5f fe ff ff       	jmpq   411c3f <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x9f>
  411de0:	48 89 df             	mov    %rbx,%rdi
  411de3:	e8 08 fc ff ff       	callq  4119f0 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv>
  411de8:	48 8b 8b c0 09 00 00 	mov    0x9c0(%rbx),%rcx
  411def:	49 b9 55 55 55 55 55 	movabs $0x5555555555555555,%r9
  411df6:	55 55 55 
  411df9:	e9 73 ff ff ff       	jmpq   411d71 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x1d1>
  411dfe:	66 90                	xchg   %ax,%ax
  411e00:	83 e1 01             	and    $0x1,%ecx
  411e03:	0f 84 35 02 00 00    	je     41203e <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x49e>
  411e09:	4c 39 6c 24 08       	cmp    %r13,0x8(%rsp)
  411e0e:	0f 84 41 ff ff ff    	je     411d55 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x1b5>
  411e14:	49 ba 55 55 55 55 55 	movabs $0x5555555555555555,%r10
  411e1b:	55 55 55 
  411e1e:	49 be 00 00 a6 ed ff 	movabs $0x71d67fffeda60000,%r14
  411e25:	7f d6 71 
  411e28:	49 bc 00 00 00 00 e0 	movabs $0xfff7eee000000000,%r12
  411e2f:	ee f7 ff 
  411e32:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  411e38:	4d 89 ef             	mov    %r13,%r15
  411e3b:	49 29 ef             	sub    %rbp,%r15
  411e3e:	49 c1 ff 03          	sar    $0x3,%r15
  411e42:	49 8d 47 02          	lea    0x2(%r15),%rax
  411e46:	49 ff c7             	inc    %r15
  411e49:	4c 0f af f8          	imul   %rax,%r15
  411e4d:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
  411e52:	48 8b 83 c0 09 00 00 	mov    0x9c0(%rbx),%rax
  411e59:	4d 85 ff             	test   %r15,%r15
  411e5c:	0f 84 46 01 00 00    	je     411fa8 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x408>
  411e62:	48 3d 37 01 00 00    	cmp    $0x137,%rax
  411e68:	0f 87 8a 01 00 00    	ja     411ff8 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x458>
  411e6e:	48 8b 34 c3          	mov    (%rbx,%rax,8),%rsi
  411e72:	48 8d 48 01          	lea    0x1(%rax),%rcx
  411e76:	48 89 f0             	mov    %rsi,%rax
  411e79:	48 c1 e8 1d          	shr    $0x1d,%rax
  411e7d:	4c 21 d0             	and    %r10,%rax
  411e80:	48 31 c6             	xor    %rax,%rsi
  411e83:	48 89 f0             	mov    %rsi,%rax
  411e86:	48 c1 e0 11          	shl    $0x11,%rax
  411e8a:	4c 21 f0             	and    %r14,%rax
  411e8d:	48 31 c6             	xor    %rax,%rsi
  411e90:	48 89 f0             	mov    %rsi,%rax
  411e93:	48 c1 e0 25          	shl    $0x25,%rax
  411e97:	4c 21 e0             	and    %r12,%rax
  411e9a:	48 31 c6             	xor    %rax,%rsi
  411e9d:	48 89 f0             	mov    %rsi,%rax
  411ea0:	48 c1 e8 2b          	shr    $0x2b,%rax
  411ea4:	48 31 c6             	xor    %rax,%rsi
  411ea7:	48 89 f2             	mov    %rsi,%rdx
  411eaa:	c4 c2 cb f6 ff       	mulx   %r15,%rsi,%rdi
  411eaf:	48 89 8b c0 09 00 00 	mov    %rcx,0x9c0(%rbx)
  411eb6:	49 39 f7             	cmp    %rsi,%r15
  411eb9:	0f 86 a1 00 00 00    	jbe    411f60 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x3c0>
  411ebf:	4c 89 f8             	mov    %r15,%rax
  411ec2:	48 f7 d8             	neg    %rax
  411ec5:	31 d2                	xor    %edx,%edx
  411ec7:	49 f7 f7             	div    %r15
  411eca:	49 89 d0             	mov    %rdx,%r8
  411ecd:	48 39 d6             	cmp    %rdx,%rsi
  411ed0:	72 5b                	jb     411f2d <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x38d>
  411ed2:	e9 89 00 00 00       	jmpq   411f60 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x3c0>
  411ed7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  411ede:	00 00 
  411ee0:	48 8b 34 c3          	mov    (%rbx,%rax,8),%rsi
  411ee4:	48 8d 48 01          	lea    0x1(%rax),%rcx
  411ee8:	48 89 f0             	mov    %rsi,%rax
  411eeb:	48 c1 e8 1d          	shr    $0x1d,%rax
  411eef:	4c 21 d0             	and    %r10,%rax
  411ef2:	48 31 c6             	xor    %rax,%rsi
  411ef5:	48 89 f0             	mov    %rsi,%rax
  411ef8:	48 c1 e0 11          	shl    $0x11,%rax
  411efc:	4c 21 f0             	and    %r14,%rax
  411eff:	48 31 c6             	xor    %rax,%rsi
  411f02:	48 89 f0             	mov    %rsi,%rax
  411f05:	48 c1 e0 25          	shl    $0x25,%rax
  411f09:	4c 21 e0             	and    %r12,%rax
  411f0c:	48 31 c6             	xor    %rax,%rsi
  411f0f:	48 89 f0             	mov    %rsi,%rax
  411f12:	48 c1 e8 2b          	shr    $0x2b,%rax
  411f16:	48 31 c6             	xor    %rax,%rsi
  411f19:	48 89 f2             	mov    %rsi,%rdx
  411f1c:	c4 c2 cb f6 ff       	mulx   %r15,%rsi,%rdi
  411f21:	48 89 8b c0 09 00 00 	mov    %rcx,0x9c0(%rbx)
  411f28:	49 39 f0             	cmp    %rsi,%r8
  411f2b:	76 33                	jbe    411f60 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x3c0>
  411f2d:	48 89 c8             	mov    %rcx,%rax
  411f30:	48 81 f9 37 01 00 00 	cmp    $0x137,%rcx
  411f37:	76 a7                	jbe    411ee0 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x340>
  411f39:	48 89 df             	mov    %rbx,%rdi
  411f3c:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
  411f41:	e8 aa fa ff ff       	callq  4119f0 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv>
  411f46:	48 8b 83 c0 09 00 00 	mov    0x9c0(%rbx),%rax
  411f4d:	4c 8b 44 24 18       	mov    0x18(%rsp),%r8
  411f52:	49 ba 55 55 55 55 55 	movabs $0x5555555555555555,%r10
  411f59:	55 55 55 
  411f5c:	eb 82                	jmp    411ee0 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x340>
  411f5e:	66 90                	xchg   %ax,%ax
  411f60:	48 89 f8             	mov    %rdi,%rax
  411f63:	31 d2                	xor    %edx,%edx
  411f65:	48 f7 74 24 10       	divq   0x10(%rsp)
  411f6a:	49 8b 4d 00          	mov    0x0(%r13),%rcx
  411f6e:	49 83 c5 10          	add    $0x10,%r13
  411f72:	48 8d 44 c5 00       	lea    0x0(%rbp,%rax,8),%rax
  411f77:	48 8b 30             	mov    (%rax),%rsi
  411f7a:	49 89 75 f0          	mov    %rsi,-0x10(%r13)
  411f7e:	48 89 08             	mov    %rcx,(%rax)
  411f81:	48 8d 44 d5 00       	lea    0x0(%rbp,%rdx,8),%rax
  411f86:	48 8b 08             	mov    (%rax),%rcx
  411f89:	49 8b 55 f8          	mov    -0x8(%r13),%rdx
  411f8d:	49 89 4d f8          	mov    %rcx,-0x8(%r13)
  411f91:	48 89 10             	mov    %rdx,(%rax)
  411f94:	4c 39 6c 24 08       	cmp    %r13,0x8(%rsp)
  411f99:	0f 85 99 fe ff ff    	jne    411e38 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x298>
  411f9f:	e9 b1 fd ff ff       	jmpq   411d55 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x1b5>
  411fa4:	0f 1f 40 00          	nopl   0x0(%rax)
  411fa8:	48 3d 37 01 00 00    	cmp    $0x137,%rax
  411fae:	77 70                	ja     412020 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x480>
  411fb0:	48 8d 50 01          	lea    0x1(%rax),%rdx
  411fb4:	48 8b 04 c3          	mov    (%rbx,%rax,8),%rax
  411fb8:	48 89 93 c0 09 00 00 	mov    %rdx,0x9c0(%rbx)
  411fbf:	48 89 c2             	mov    %rax,%rdx
  411fc2:	48 c1 ea 1d          	shr    $0x1d,%rdx
  411fc6:	4c 21 d2             	and    %r10,%rdx
  411fc9:	48 31 d0             	xor    %rdx,%rax
  411fcc:	48 89 c2             	mov    %rax,%rdx
  411fcf:	48 c1 e2 11          	shl    $0x11,%rdx
  411fd3:	4c 21 f2             	and    %r14,%rdx
  411fd6:	48 31 d0             	xor    %rdx,%rax
  411fd9:	48 89 c2             	mov    %rax,%rdx
  411fdc:	48 c1 e2 25          	shl    $0x25,%rdx
  411fe0:	4c 21 e2             	and    %r12,%rdx
  411fe3:	48 31 d0             	xor    %rdx,%rax
  411fe6:	48 89 c2             	mov    %rax,%rdx
  411fe9:	48 c1 ea 2b          	shr    $0x2b,%rdx
  411fed:	48 31 d0             	xor    %rdx,%rax
  411ff0:	e9 6e ff ff ff       	jmpq   411f63 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x3c3>
  411ff5:	0f 1f 00             	nopl   (%rax)
  411ff8:	48 89 df             	mov    %rbx,%rdi
  411ffb:	e8 f0 f9 ff ff       	callq  4119f0 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv>
  412000:	48 8b 83 c0 09 00 00 	mov    0x9c0(%rbx),%rax
  412007:	49 ba 55 55 55 55 55 	movabs $0x5555555555555555,%r10
  41200e:	55 55 55 
  412011:	e9 58 fe ff ff       	jmpq   411e6e <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x2ce>
  412016:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  41201d:	00 00 00 
  412020:	48 89 df             	mov    %rbx,%rdi
  412023:	e8 c8 f9 ff ff       	callq  4119f0 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv>
  412028:	48 8b 83 c0 09 00 00 	mov    0x9c0(%rbx),%rax
  41202f:	49 ba 55 55 55 55 55 	movabs $0x5555555555555555,%r10
  412036:	55 55 55 
  412039:	e9 72 ff ff ff       	jmpq   411fb0 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x410>
  41203e:	48 8b 83 c0 09 00 00 	mov    0x9c0(%rbx),%rax
  412045:	48 3d 37 01 00 00    	cmp    $0x137,%rax
  41204b:	0f 87 81 00 00 00    	ja     4120d2 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x532>
  412051:	48 8d 50 01          	lea    0x1(%rax),%rdx
  412055:	48 8b 04 c3          	mov    (%rbx,%rax,8),%rax
  412059:	48 89 93 c0 09 00 00 	mov    %rdx,0x9c0(%rbx)
  412060:	48 89 c2             	mov    %rax,%rdx
  412063:	48 b9 55 55 55 55 55 	movabs $0x5555555555555555,%rcx
  41206a:	55 55 55 
  41206d:	48 c1 ea 1d          	shr    $0x1d,%rdx
  412071:	48 21 ca             	and    %rcx,%rdx
  412074:	48 31 d0             	xor    %rdx,%rax
  412077:	48 89 c2             	mov    %rax,%rdx
  41207a:	48 b9 00 00 a6 ed ff 	movabs $0x71d67fffeda60000,%rcx
  412081:	7f d6 71 
  412084:	48 c1 e2 11          	shl    $0x11,%rdx
  412088:	48 21 ca             	and    %rcx,%rdx
  41208b:	48 31 d0             	xor    %rdx,%rax
  41208e:	48 89 c2             	mov    %rax,%rdx
  412091:	48 b9 00 00 00 00 e0 	movabs $0xfff7eee000000000,%rcx
  412098:	ee f7 ff 
  41209b:	48 c1 e2 25          	shl    $0x25,%rdx
  41209f:	48 21 ca             	and    %rcx,%rdx
  4120a2:	48 31 d0             	xor    %rdx,%rax
  4120a5:	48 89 c2             	mov    %rax,%rdx
  4120a8:	48 c1 ea 2b          	shr    $0x2b,%rdx
  4120ac:	48 31 d0             	xor    %rdx,%rax
  4120af:	31 ff                	xor    %edi,%edi
  4120b1:	48 0f a4 c7 01       	shld   $0x1,%rax,%rdi
  4120b6:	48 8d 44 fd 00       	lea    0x0(%rbp,%rdi,8),%rax
  4120bb:	48 8b 55 08          	mov    0x8(%rbp),%rdx
  4120bf:	48 8b 08             	mov    (%rax),%rcx
  4120c2:	4c 8d 6d 10          	lea    0x10(%rbp),%r13
  4120c6:	48 89 4d 08          	mov    %rcx,0x8(%rbp)
  4120ca:	48 89 10             	mov    %rdx,(%rax)
  4120cd:	e9 37 fd ff ff       	jmpq   411e09 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x269>
  4120d2:	48 89 df             	mov    %rbx,%rdi
  4120d5:	e8 16 f9 ff ff       	callq  4119f0 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv>
  4120da:	48 8b 83 c0 09 00 00 	mov    0x9c0(%rbx),%rax
  4120e1:	e9 6b ff ff ff       	jmpq   412051 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x4b1>

Disassembly of section .fini:

00000000004120e8 <_fini>:
  4120e8:	f3 0f 1e fa          	endbr64 
  4120ec:	48 83 ec 08          	sub    $0x8,%rsp
  4120f0:	48 83 c4 08          	add    $0x8,%rsp
  4120f4:	c3                   	retq   
