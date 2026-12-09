
/lpor1/store_0/usr/user/hw-bench-thesis-results/flat-nocap_smoke-20261209T120159Z/build/hardware:     file format elf64-x86-64


Disassembly of section .init:

0000000000403000 <_init>:
  403000:	f3 0f 1e fa          	endbr64 
  403004:	48 83 ec 08          	sub    $0x8,%rsp
  403008:	48 8b 05 c9 ff 00 00 	mov    0xffc9(%rip),%rax        # 412fd8 <__gmon_start__>
  40300f:	48 85 c0             	test   %rax,%rax
  403012:	74 02                	je     403016 <_init+0x16>
  403014:	ff d0                	callq  *%rax
  403016:	48 83 c4 08          	add    $0x8,%rsp
  40301a:	c3                   	retq   

Disassembly of section .plt:

0000000000403020 <.plt>:
  403020:	ff 35 e2 ff 00 00    	pushq  0xffe2(%rip)        # 413008 <_GLOBAL_OFFSET_TABLE_+0x8>
  403026:	ff 25 e4 ff 00 00    	jmpq   *0xffe4(%rip)        # 413010 <_GLOBAL_OFFSET_TABLE_+0x10>
  40302c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000403030 <_ZNSo3putEc@plt>:
  403030:	ff 25 e2 ff 00 00    	jmpq   *0xffe2(%rip)        # 413018 <_ZNSo3putEc@GLIBCXX_3.4>
  403036:	68 00 00 00 00       	pushq  $0x0
  40303b:	e9 e0 ff ff ff       	jmpq   403020 <.plt>

0000000000403040 <__errno_location@plt>:
  403040:	ff 25 da ff 00 00    	jmpq   *0xffda(%rip)        # 413020 <__errno_location@GLIBC_2.2.5>
  403046:	68 01 00 00 00       	pushq  $0x1
  40304b:	e9 d0 ff ff ff       	jmpq   403020 <.plt>

0000000000403050 <syscall@plt>:
  403050:	ff 25 d2 ff 00 00    	jmpq   *0xffd2(%rip)        # 413028 <syscall@GLIBC_2.2.5>
  403056:	68 02 00 00 00       	pushq  $0x2
  40305b:	e9 c0 ff ff ff       	jmpq   403020 <.plt>

0000000000403060 <GOMP_single_start@plt>:
  403060:	ff 25 ca ff 00 00    	jmpq   *0xffca(%rip)        # 413030 <GOMP_single_start@GOMP_1.0>
  403066:	68 03 00 00 00       	pushq  $0x3
  40306b:	e9 b0 ff ff ff       	jmpq   403020 <.plt>

0000000000403070 <_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv@plt>:
  403070:	ff 25 c2 ff 00 00    	jmpq   *0xffc2(%rip)        # 413038 <_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv@GLIBCXX_3.4>
  403076:	68 04 00 00 00       	pushq  $0x4
  40307b:	e9 a0 ff ff ff       	jmpq   403020 <.plt>

0000000000403080 <_ZNSt10filesystem7__cxx114pathdVERKS1_@plt>:
  403080:	ff 25 ba ff 00 00    	jmpq   *0xffba(%rip)        # 413040 <_ZNSt10filesystem7__cxx114pathdVERKS1_@GLIBCXX_3.4.26>
  403086:	68 05 00 00 00       	pushq  $0x5
  40308b:	e9 90 ff ff ff       	jmpq   403020 <.plt>

0000000000403090 <_ZNSt14basic_ifstreamIcSt11char_traitsIcEED1Ev@plt>:
  403090:	ff 25 b2 ff 00 00    	jmpq   *0xffb2(%rip)        # 413048 <_ZNSt14basic_ifstreamIcSt11char_traitsIcEED1Ev@GLIBCXX_3.4>
  403096:	68 06 00 00 00       	pushq  $0x6
  40309b:	e9 80 ff ff ff       	jmpq   403020 <.plt>

00000000004030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>:
  4030a0:	ff 25 aa ff 00 00    	jmpq   *0xffaa(%rip)        # 413050 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@GLIBCXX_3.4.26>
  4030a6:	68 07 00 00 00       	pushq  $0x7
  4030ab:	e9 70 ff ff ff       	jmpq   403020 <.plt>

00000000004030b0 <_ZNSt10filesystem7__cxx114path5_ListC1Ev@plt>:
  4030b0:	ff 25 a2 ff 00 00    	jmpq   *0xffa2(%rip)        # 413058 <_ZNSt10filesystem7__cxx114path5_ListC1Ev@GLIBCXX_3.4.26>
  4030b6:	68 08 00 00 00       	pushq  $0x8
  4030bb:	e9 60 ff ff ff       	jmpq   403020 <.plt>

00000000004030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>:
  4030c0:	ff 25 9a ff 00 00    	jmpq   *0xff9a(%rip)        # 413060 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@GLIBCXX_3.4.21>
  4030c6:	68 09 00 00 00       	pushq  $0x9
  4030cb:	e9 50 ff ff ff       	jmpq   403020 <.plt>

00000000004030d0 <_ZNSt8ios_baseC2Ev@plt>:
  4030d0:	ff 25 92 ff 00 00    	jmpq   *0xff92(%rip)        # 413068 <_ZNSt8ios_baseC2Ev@GLIBCXX_3.4>
  4030d6:	68 0a 00 00 00       	pushq  $0xa
  4030db:	e9 40 ff ff ff       	jmpq   403020 <.plt>

00000000004030e0 <nanosleep@plt>:
  4030e0:	ff 25 8a ff 00 00    	jmpq   *0xff8a(%rip)        # 413070 <nanosleep@GLIBC_2.2.5>
  4030e6:	68 0b 00 00 00       	pushq  $0xb
  4030eb:	e9 30 ff ff ff       	jmpq   403020 <.plt>

00000000004030f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@plt>:
  4030f0:	ff 25 82 ff 00 00    	jmpq   *0xff82(%rip)        # 413078 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@GLIBCXX_3.4.21>
  4030f6:	68 0c 00 00 00       	pushq  $0xc
  4030fb:	e9 20 ff ff ff       	jmpq   403020 <.plt>

0000000000403100 <_ZNSt8ios_baseD2Ev@plt>:
  403100:	ff 25 7a ff 00 00    	jmpq   *0xff7a(%rip)        # 413080 <_ZNSt8ios_baseD2Ev@GLIBCXX_3.4>
  403106:	68 0d 00 00 00       	pushq  $0xd
  40310b:	e9 10 ff ff ff       	jmpq   403020 <.plt>

0000000000403110 <write@plt>:
  403110:	ff 25 72 ff 00 00    	jmpq   *0xff72(%rip)        # 413088 <write@GLIBC_2.2.5>
  403116:	68 0e 00 00 00       	pushq  $0xe
  40311b:	e9 00 ff ff ff       	jmpq   403020 <.plt>

0000000000403120 <_ZNSt10filesystem6statusERKNS_7__cxx114pathE@plt>:
  403120:	ff 25 6a ff 00 00    	jmpq   *0xff6a(%rip)        # 413090 <_ZNSt10filesystem6statusERKNS_7__cxx114pathE@GLIBCXX_3.4.26>
  403126:	68 0f 00 00 00       	pushq  $0xf
  40312b:	e9 f0 fe ff ff       	jmpq   403020 <.plt>

0000000000403130 <_ZNSt13runtime_errorC1EPKc@plt>:
  403130:	ff 25 62 ff 00 00    	jmpq   *0xff62(%rip)        # 413098 <_ZNSt13runtime_errorC1EPKc@GLIBCXX_3.4.21>
  403136:	68 10 00 00 00       	pushq  $0x10
  40313b:	e9 e0 fe ff ff       	jmpq   403020 <.plt>

0000000000403140 <__cxa_begin_catch@plt>:
  403140:	ff 25 5a ff 00 00    	jmpq   *0xff5a(%rip)        # 4130a0 <__cxa_begin_catch@CXXABI_1.3>
  403146:	68 11 00 00 00       	pushq  $0x11
  40314b:	e9 d0 fe ff ff       	jmpq   403020 <.plt>

0000000000403150 <strlen@plt>:
  403150:	ff 25 52 ff 00 00    	jmpq   *0xff52(%rip)        # 4130a8 <strlen@GLIBC_2.2.5>
  403156:	68 12 00 00 00       	pushq  $0x12
  40315b:	e9 c0 fe ff ff       	jmpq   403020 <.plt>

0000000000403160 <__cxa_allocate_exception@plt>:
  403160:	ff 25 4a ff 00 00    	jmpq   *0xff4a(%rip)        # 4130b0 <__cxa_allocate_exception@CXXABI_1.3>
  403166:	68 13 00 00 00       	pushq  $0x13
  40316b:	e9 b0 fe ff ff       	jmpq   403020 <.plt>

0000000000403170 <_ZSt20__throw_length_errorPKc@plt>:
  403170:	ff 25 42 ff 00 00    	jmpq   *0xff42(%rip)        # 4130b8 <_ZSt20__throw_length_errorPKc@GLIBCXX_3.4>
  403176:	68 14 00 00 00       	pushq  $0x14
  40317b:	e9 a0 fe ff ff       	jmpq   403020 <.plt>

0000000000403180 <_ZNSi10_M_extractImEERSiRT_@plt>:
  403180:	ff 25 3a ff 00 00    	jmpq   *0xff3a(%rip)        # 4130c0 <_ZNSi10_M_extractImEERSiRT_@GLIBCXX_3.4.9>
  403186:	68 15 00 00 00       	pushq  $0x15
  40318b:	e9 90 fe ff ff       	jmpq   403020 <.plt>

0000000000403190 <memset@plt>:
  403190:	ff 25 32 ff 00 00    	jmpq   *0xff32(%rip)        # 4130c8 <memset@GLIBC_2.2.5>
  403196:	68 16 00 00 00       	pushq  $0x16
  40319b:	e9 80 fe ff ff       	jmpq   403020 <.plt>

00000000004031a0 <GOMP_atomic_start@plt>:
  4031a0:	ff 25 2a ff 00 00    	jmpq   *0xff2a(%rip)        # 4130d0 <GOMP_atomic_start@GOMP_1.0>
  4031a6:	68 17 00 00 00       	pushq  $0x17
  4031ab:	e9 70 fe ff ff       	jmpq   403020 <.plt>

00000000004031b0 <_ZSt24__throw_invalid_argumentPKc@plt>:
  4031b0:	ff 25 22 ff 00 00    	jmpq   *0xff22(%rip)        # 4130d8 <_ZSt24__throw_invalid_argumentPKc@GLIBCXX_3.4>
  4031b6:	68 18 00 00 00       	pushq  $0x18
  4031bb:	e9 60 fe ff ff       	jmpq   403020 <.plt>

00000000004031c0 <_ZNSt10filesystem6renameERKNS_7__cxx114pathES3_@plt>:
  4031c0:	ff 25 1a ff 00 00    	jmpq   *0xff1a(%rip)        # 4130e0 <_ZNSt10filesystem6renameERKNS_7__cxx114pathES3_@GLIBCXX_3.4.26>
  4031c6:	68 19 00 00 00       	pushq  $0x19
  4031cb:	e9 50 fe ff ff       	jmpq   403020 <.plt>

00000000004031d0 <_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathE@plt>:
  4031d0:	ff 25 12 ff 00 00    	jmpq   *0xff12(%rip)        # 4130e8 <_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathE@GLIBCXX_3.4.26>
  4031d6:	68 1a 00 00 00       	pushq  $0x1a
  4031db:	e9 40 fe ff ff       	jmpq   403020 <.plt>

00000000004031e0 <_ZNSo9_M_insertIyEERSoT_@plt>:
  4031e0:	ff 25 0a ff 00 00    	jmpq   *0xff0a(%rip)        # 4130f0 <_ZNSo9_M_insertIyEERSoT_@GLIBCXX_3.4.9>
  4031e6:	68 1b 00 00 00       	pushq  $0x1b
  4031eb:	e9 30 fe ff ff       	jmpq   403020 <.plt>

00000000004031f0 <_ZNSo9_M_insertImEERSoT_@plt>:
  4031f0:	ff 25 02 ff 00 00    	jmpq   *0xff02(%rip)        # 4130f8 <_ZNSo9_M_insertImEERSoT_@GLIBCXX_3.4.9>
  4031f6:	68 1c 00 00 00       	pushq  $0x1c
  4031fb:	e9 20 fe ff ff       	jmpq   403020 <.plt>

0000000000403200 <_ZSt19__throw_logic_errorPKc@plt>:
  403200:	ff 25 fa fe 00 00    	jmpq   *0xfefa(%rip)        # 413100 <_ZSt19__throw_logic_errorPKc@GLIBCXX_3.4>
  403206:	68 1d 00 00 00       	pushq  $0x1d
  40320b:	e9 10 fe ff ff       	jmpq   403020 <.plt>

0000000000403210 <__cxa_free_exception@plt>:
  403210:	ff 25 f2 fe 00 00    	jmpq   *0xfef2(%rip)        # 413108 <__cxa_free_exception@CXXABI_1.3>
  403216:	68 1e 00 00 00       	pushq  $0x1e
  40321b:	e9 00 fe ff ff       	jmpq   403020 <.plt>

0000000000403220 <open@plt>:
  403220:	ff 25 ea fe 00 00    	jmpq   *0xfeea(%rip)        # 413110 <open@GLIBC_2.2.5>
  403226:	68 1f 00 00 00       	pushq  $0x1f
  40322b:	e9 f0 fd ff ff       	jmpq   403020 <.plt>

0000000000403230 <aligned_alloc@plt>:
  403230:	ff 25 e2 fe 00 00    	jmpq   *0xfee2(%rip)        # 413118 <aligned_alloc@GLIBC_2.16>
  403236:	68 20 00 00 00       	pushq  $0x20
  40323b:	e9 e0 fd ff ff       	jmpq   403020 <.plt>

0000000000403240 <GOMP_atomic_end@plt>:
  403240:	ff 25 da fe 00 00    	jmpq   *0xfeda(%rip)        # 413120 <GOMP_atomic_end@GOMP_1.0>
  403246:	68 21 00 00 00       	pushq  $0x21
  40324b:	e9 d0 fd ff ff       	jmpq   403020 <.plt>

0000000000403250 <strtod@plt>:
  403250:	ff 25 d2 fe 00 00    	jmpq   *0xfed2(%rip)        # 413128 <strtod@GLIBC_2.2.5>
  403256:	68 22 00 00 00       	pushq  $0x22
  40325b:	e9 c0 fd ff ff       	jmpq   403020 <.plt>

0000000000403260 <_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@plt>:
  403260:	ff 25 ca fe 00 00    	jmpq   *0xfeca(%rip)        # 413130 <_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@GLIBCXX_3.4.26>
  403266:	68 23 00 00 00       	pushq  $0x23
  40326b:	e9 b0 fd ff ff       	jmpq   403020 <.plt>

0000000000403270 <memcpy@plt>:
  403270:	ff 25 c2 fe 00 00    	jmpq   *0xfec2(%rip)        # 413138 <memcpy@GLIBC_2.14>
  403276:	68 24 00 00 00       	pushq  $0x24
  40327b:	e9 a0 fd ff ff       	jmpq   403020 <.plt>

0000000000403280 <__cxa_atexit@plt>:
  403280:	ff 25 ba fe 00 00    	jmpq   *0xfeba(%rip)        # 413140 <__cxa_atexit@GLIBC_2.2.5>
  403286:	68 25 00 00 00       	pushq  $0x25
  40328b:	e9 90 fd ff ff       	jmpq   403020 <.plt>

0000000000403290 <_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode@plt>:
  403290:	ff 25 b2 fe 00 00    	jmpq   *0xfeb2(%rip)        # 413148 <_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode@GLIBCXX_3.4>
  403296:	68 26 00 00 00       	pushq  $0x26
  40329b:	e9 80 fd ff ff       	jmpq   403020 <.plt>

00000000004032a0 <clock_gettime@plt>:
  4032a0:	ff 25 aa fe 00 00    	jmpq   *0xfeaa(%rip)        # 413150 <clock_gettime@GLIBC_2.17>
  4032a6:	68 27 00 00 00       	pushq  $0x27
  4032ab:	e9 70 fd ff ff       	jmpq   403020 <.plt>

00000000004032b0 <_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@plt>:
  4032b0:	ff 25 a2 fe 00 00    	jmpq   *0xfea2(%rip)        # 413158 <_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@GLIBCXX_3.4>
  4032b6:	68 28 00 00 00       	pushq  $0x28
  4032bb:	e9 60 fd ff ff       	jmpq   403020 <.plt>

00000000004032c0 <_Znwm@plt>:
  4032c0:	ff 25 9a fe 00 00    	jmpq   *0xfe9a(%rip)        # 413160 <_Znwm@GLIBCXX_3.4>
  4032c6:	68 29 00 00 00       	pushq  $0x29
  4032cb:	e9 50 fd ff ff       	jmpq   403020 <.plt>

00000000004032d0 <_ZdlPvm@plt>:
  4032d0:	ff 25 92 fe 00 00    	jmpq   *0xfe92(%rip)        # 413168 <_ZdlPvm@CXXABI_1.3.9>
  4032d6:	68 2a 00 00 00       	pushq  $0x2a
  4032db:	e9 40 fd ff ff       	jmpq   403020 <.plt>

00000000004032e0 <_ZNSt13runtime_errorD1Ev@plt>:
  4032e0:	ff 25 8a fe 00 00    	jmpq   *0xfe8a(%rip)        # 413170 <_ZNSt13runtime_errorD1Ev@GLIBCXX_3.4>
  4032e6:	68 2b 00 00 00       	pushq  $0x2b
  4032eb:	e9 30 fd ff ff       	jmpq   403020 <.plt>

00000000004032f0 <_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev@plt>:
  4032f0:	ff 25 82 fe 00 00    	jmpq   *0xfe82(%rip)        # 413178 <_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev@GLIBCXX_3.4>
  4032f6:	68 2c 00 00 00       	pushq  $0x2c
  4032fb:	e9 20 fd ff ff       	jmpq   403020 <.plt>

0000000000403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>:
  403300:	ff 25 7a fe 00 00    	jmpq   *0xfe7a(%rip)        # 413180 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@GLIBCXX_3.4.9>
  403306:	68 2d 00 00 00       	pushq  $0x2d
  40330b:	e9 10 fd ff ff       	jmpq   403020 <.plt>

0000000000403310 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@plt>:
  403310:	ff 25 72 fe 00 00    	jmpq   *0xfe72(%rip)        # 413188 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@GLIBCXX_3.4.21>
  403316:	68 2e 00 00 00       	pushq  $0x2e
  40331b:	e9 00 fd ff ff       	jmpq   403020 <.plt>

0000000000403320 <free@plt>:
  403320:	ff 25 6a fe 00 00    	jmpq   *0xfe6a(%rip)        # 413190 <free@GLIBC_2.2.5>
  403326:	68 2f 00 00 00       	pushq  $0x2f
  40332b:	e9 f0 fc ff ff       	jmpq   403020 <.plt>

0000000000403330 <madvise@plt>:
  403330:	ff 25 62 fe 00 00    	jmpq   *0xfe62(%rip)        # 413198 <madvise@GLIBC_2.2.5>
  403336:	68 30 00 00 00       	pushq  $0x30
  40333b:	e9 e0 fc ff ff       	jmpq   403020 <.plt>

0000000000403340 <getenv@plt>:
  403340:	ff 25 5a fe 00 00    	jmpq   *0xfe5a(%rip)        # 4131a0 <getenv@GLIBC_2.2.5>
  403346:	68 31 00 00 00       	pushq  $0x31
  40334b:	e9 d0 fc ff ff       	jmpq   403020 <.plt>

0000000000403350 <strtoull@plt>:
  403350:	ff 25 52 fe 00 00    	jmpq   *0xfe52(%rip)        # 4131a8 <strtoull@GLIBC_2.2.5>
  403356:	68 32 00 00 00       	pushq  $0x32
  40335b:	e9 c0 fc ff ff       	jmpq   403020 <.plt>

0000000000403360 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@plt>:
  403360:	ff 25 4a fe 00 00    	jmpq   *0xfe4a(%rip)        # 4131b0 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@GLIBCXX_3.4>
  403366:	68 33 00 00 00       	pushq  $0x33
  40336b:	e9 b0 fc ff ff       	jmpq   403020 <.plt>

0000000000403370 <strtol@plt>:
  403370:	ff 25 42 fe 00 00    	jmpq   *0xfe42(%rip)        # 4131b8 <strtol@GLIBC_2.2.5>
  403376:	68 34 00 00 00       	pushq  $0x34
  40337b:	e9 a0 fc ff ff       	jmpq   403020 <.plt>

0000000000403380 <_ZNSt6localeD1Ev@plt>:
  403380:	ff 25 3a fe 00 00    	jmpq   *0xfe3a(%rip)        # 4131c0 <_ZNSt6localeD1Ev@GLIBCXX_3.4>
  403386:	68 35 00 00 00       	pushq  $0x35
  40338b:	e9 90 fc ff ff       	jmpq   403020 <.plt>

0000000000403390 <read@plt>:
  403390:	ff 25 32 fe 00 00    	jmpq   *0xfe32(%rip)        # 4131c8 <read@GLIBC_2.2.5>
  403396:	68 36 00 00 00       	pushq  $0x36
  40339b:	e9 80 fc ff ff       	jmpq   403020 <.plt>

00000000004033a0 <_ZSt20__throw_out_of_rangePKc@plt>:
  4033a0:	ff 25 2a fe 00 00    	jmpq   *0xfe2a(%rip)        # 4131d0 <_ZSt20__throw_out_of_rangePKc@GLIBCXX_3.4>
  4033a6:	68 37 00 00 00       	pushq  $0x37
  4033ab:	e9 70 fc ff ff       	jmpq   403020 <.plt>

00000000004033b0 <_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev@plt>:
  4033b0:	ff 25 22 fe 00 00    	jmpq   *0xfe22(%rip)        # 4131d8 <_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev@GLIBCXX_3.4>
  4033b6:	68 38 00 00 00       	pushq  $0x38
  4033bb:	e9 60 fc ff ff       	jmpq   403020 <.plt>

00000000004033c0 <GOMP_parallel@plt>:
  4033c0:	ff 25 1a fe 00 00    	jmpq   *0xfe1a(%rip)        # 4131e0 <GOMP_parallel@GOMP_4.0>
  4033c6:	68 39 00 00 00       	pushq  $0x39
  4033cb:	e9 50 fc ff ff       	jmpq   403020 <.plt>

00000000004033d0 <_ZNSt8ios_base4InitC1Ev@plt>:
  4033d0:	ff 25 12 fe 00 00    	jmpq   *0xfe12(%rip)        # 4131e8 <_ZNSt8ios_base4InitC1Ev@GLIBCXX_3.4>
  4033d6:	68 3a 00 00 00       	pushq  $0x3a
  4033db:	e9 40 fc ff ff       	jmpq   403020 <.plt>

00000000004033e0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@plt>:
  4033e0:	ff 25 0a fe 00 00    	jmpq   *0xfe0a(%rip)        # 4131f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@GLIBCXX_3.4.21>
  4033e6:	68 3b 00 00 00       	pushq  $0x3b
  4033eb:	e9 30 fc ff ff       	jmpq   403020 <.plt>

00000000004033f0 <_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev@plt>:
  4033f0:	ff 25 02 fe 00 00    	jmpq   *0xfe02(%rip)        # 4131f8 <_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev@GLIBCXX_3.4>
  4033f6:	68 3c 00 00 00       	pushq  $0x3c
  4033fb:	e9 20 fc ff ff       	jmpq   403020 <.plt>

0000000000403400 <omp_get_thread_num@plt>:
  403400:	ff 25 fa fd 00 00    	jmpq   *0xfdfa(%rip)        # 413200 <omp_get_thread_num@OMP_1.0>
  403406:	68 3d 00 00 00       	pushq  $0x3d
  40340b:	e9 10 fc ff ff       	jmpq   403020 <.plt>

0000000000403410 <_ZNSo9_M_insertIdEERSoT_@plt>:
  403410:	ff 25 f2 fd 00 00    	jmpq   *0xfdf2(%rip)        # 413208 <_ZNSo9_M_insertIdEERSoT_@GLIBCXX_3.4.9>
  403416:	68 3e 00 00 00       	pushq  $0x3e
  40341b:	e9 00 fc ff ff       	jmpq   403020 <.plt>

0000000000403420 <__cxa_end_catch@plt>:
  403420:	ff 25 ea fd 00 00    	jmpq   *0xfdea(%rip)        # 413210 <__cxa_end_catch@CXXABI_1.3>
  403426:	68 3f 00 00 00       	pushq  $0x3f
  40342b:	e9 f0 fb ff ff       	jmpq   403020 <.plt>

0000000000403430 <__gxx_personality_v0@plt>:
  403430:	ff 25 e2 fd 00 00    	jmpq   *0xfde2(%rip)        # 413218 <__gxx_personality_v0@CXXABI_1.3>
  403436:	68 40 00 00 00       	pushq  $0x40
  40343b:	e9 e0 fb ff ff       	jmpq   403020 <.plt>

0000000000403440 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt>:
  403440:	ff 25 da fd 00 00    	jmpq   *0xfdda(%rip)        # 413220 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@GLIBCXX_3.4>
  403446:	68 41 00 00 00       	pushq  $0x41
  40344b:	e9 d0 fb ff ff       	jmpq   403020 <.plt>

0000000000403450 <__cxa_throw@plt>:
  403450:	ff 25 d2 fd 00 00    	jmpq   *0xfdd2(%rip)        # 413228 <__cxa_throw@CXXABI_1.3>
  403456:	68 42 00 00 00       	pushq  $0x42
  40345b:	e9 c0 fb ff ff       	jmpq   403020 <.plt>

0000000000403460 <_ZNSolsEi@plt>:
  403460:	ff 25 ca fd 00 00    	jmpq   *0xfdca(%rip)        # 413230 <_ZNSolsEi@GLIBCXX_3.4>
  403466:	68 43 00 00 00       	pushq  $0x43
  40346b:	e9 b0 fb ff ff       	jmpq   403020 <.plt>

0000000000403470 <_Unwind_Resume@plt>:
  403470:	ff 25 c2 fd 00 00    	jmpq   *0xfdc2(%rip)        # 413238 <_Unwind_Resume@GCC_3.0>
  403476:	68 44 00 00 00       	pushq  $0x44
  40347b:	e9 a0 fb ff ff       	jmpq   403020 <.plt>

0000000000403480 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>:
  403480:	ff 25 ba fd 00 00    	jmpq   *0xfdba(%rip)        # 413240 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@GLIBCXX_3.4.21>
  403486:	68 45 00 00 00       	pushq  $0x45
  40348b:	e9 90 fb ff ff       	jmpq   403020 <.plt>

0000000000403490 <GOMP_barrier@plt>:
  403490:	ff 25 b2 fd 00 00    	jmpq   *0xfdb2(%rip)        # 413248 <GOMP_barrier@GOMP_1.0>
  403496:	68 46 00 00 00       	pushq  $0x46
  40349b:	e9 80 fb ff ff       	jmpq   403020 <.plt>

00000000004034a0 <_ZNSt12__basic_fileIcED1Ev@plt>:
  4034a0:	ff 25 aa fd 00 00    	jmpq   *0xfdaa(%rip)        # 413250 <_ZNSt12__basic_fileIcED1Ev@GLIBCXX_3.4>
  4034a6:	68 47 00 00 00       	pushq  $0x47
  4034ab:	e9 70 fb ff ff       	jmpq   403020 <.plt>

00000000004034b0 <omp_get_num_threads@plt>:
  4034b0:	ff 25 a2 fd 00 00    	jmpq   *0xfda2(%rip)        # 413258 <omp_get_num_threads@OMP_1.0>
  4034b6:	68 48 00 00 00       	pushq  $0x48
  4034bb:	e9 60 fb ff ff       	jmpq   403020 <.plt>

00000000004034c0 <_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_@plt>:
  4034c0:	ff 25 9a fd 00 00    	jmpq   *0xfd9a(%rip)        # 413260 <_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_@GLIBCXX_3.4.26>
  4034c6:	68 49 00 00 00       	pushq  $0x49
  4034cb:	e9 50 fb ff ff       	jmpq   403020 <.plt>

00000000004034d0 <close@plt>:
  4034d0:	ff 25 92 fd 00 00    	jmpq   *0xfd92(%rip)        # 413268 <close@GLIBC_2.2.5>
  4034d6:	68 4a 00 00 00       	pushq  $0x4a
  4034db:	e9 40 fb ff ff       	jmpq   403020 <.plt>

00000000004034e0 <_ZNSt8ios_base4InitD1Ev@plt>:
  4034e0:	ff 25 8a fd 00 00    	jmpq   *0xfd8a(%rip)        # 413270 <_ZNSt8ios_base4InitD1Ev@GLIBCXX_3.4>
  4034e6:	68 4b 00 00 00       	pushq  $0x4b
  4034eb:	e9 30 fb ff ff       	jmpq   403020 <.plt>

Disassembly of section .text:

00000000004034f0 <_Z11alloc_bytesmb.cold>:
  4034f0:	bf 10 00 00 00       	mov    $0x10,%edi
  4034f5:	e8 66 fc ff ff       	callq  403160 <__cxa_allocate_exception@plt>
  4034fa:	48 89 c7             	mov    %rax,%rdi
  4034fd:	be 13 00 41 00       	mov    $0x410013,%esi
  403502:	48 89 c5             	mov    %rax,%rbp
  403505:	e8 26 fc ff ff       	callq  403130 <_ZNSt13runtime_errorC1EPKc@plt>
  40350a:	ba e0 32 40 00       	mov    $0x4032e0,%edx
  40350f:	be a0 2d 41 00       	mov    $0x412da0,%esi
  403514:	48 89 ef             	mov    %rbp,%rdi
  403517:	e8 34 ff ff ff       	callq  403450 <__cxa_throw@plt>
  40351c:	49 89 c4             	mov    %rax,%r12
  40351f:	48 89 ef             	mov    %rbp,%rdi
  403522:	c5 f8 77             	vzeroupper 
  403525:	e8 e6 fc ff ff       	callq  403210 <__cxa_free_exception@plt>
  40352a:	4c 89 e7             	mov    %r12,%rdi
  40352d:	e8 3e ff ff ff       	callq  403470 <_Unwind_Resume@plt>

0000000000403532 <_Z6windowid.cold>:
  403532:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  403537:	83 38 00             	cmpl   $0x0,(%rax)
  40353a:	75 03                	jne    40353f <_Z6windowid.cold+0xd>
  40353c:	44 89 28             	mov    %r13d,(%rax)
  40353f:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  403546:	00 
  403547:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40354e:	00 
  40354f:	48 39 c7             	cmp    %rax,%rdi
  403552:	0f 84 30 01 00 00    	je     403688 <_Z6windowid.cold+0x156>
  403558:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  40355f:	00 
  403560:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403564:	c5 f8 77             	vzeroupper 
  403567:	e8 64 fd ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40356c:	48 8d bc 24 f0 00 00 	lea    0xf0(%rsp),%rdi
  403573:	00 
  403574:	e8 77 a7 00 00       	callq  40dcf0 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403579:	48 89 df             	mov    %rbx,%rdi
  40357c:	e8 ef fe ff ff       	callq  403470 <_Unwind_Resume@plt>
  403581:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  403588:	00 
  403589:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  403590:	00 
  403591:	48 39 c7             	cmp    %rax,%rdi
  403594:	0f 84 3b 01 00 00    	je     4036d5 <_Z6windowid.cold+0x1a3>
  40359a:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  4035a1:	00 
  4035a2:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4035a6:	c5 f8 77             	vzeroupper 
  4035a9:	e8 22 fd ff ff       	callq  4032d0 <_ZdlPvm@plt>
  4035ae:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  4035b5:	00 
  4035b6:	e8 35 a7 00 00       	callq  40dcf0 <_ZNSt10filesystem7__cxx114pathD1Ev>
  4035bb:	48 8b bc 24 d0 00 00 	mov    0xd0(%rsp),%rdi
  4035c2:	00 
  4035c3:	4c 39 ff             	cmp    %r15,%rdi
  4035c6:	75 5c                	jne    403624 <_Z6windowid.cold+0xf2>
  4035c8:	48 8d bc 24 20 01 00 	lea    0x120(%rsp),%rdi
  4035cf:	00 
  4035d0:	e8 1b a7 00 00       	callq  40dcf0 <_ZNSt10filesystem7__cxx114pathD1Ev>
  4035d5:	48 8b 7c 24 70       	mov    0x70(%rsp),%rdi
  4035da:	48 8d 84 24 80 00 00 	lea    0x80(%rsp),%rax
  4035e1:	00 
  4035e2:	48 39 c7             	cmp    %rax,%rdi
  4035e5:	74 85                	je     40356c <_Z6windowid.cold+0x3a>
  4035e7:	48 8b 84 24 80 00 00 	mov    0x80(%rsp),%rax
  4035ee:	00 
  4035ef:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4035f3:	e8 d8 fc ff ff       	callq  4032d0 <_ZdlPvm@plt>
  4035f8:	e9 6f ff ff ff       	jmpq   40356c <_Z6windowid.cold+0x3a>
  4035fd:	48 8b bc 24 d0 00 00 	mov    0xd0(%rsp),%rdi
  403604:	00 
  403605:	4c 39 ff             	cmp    %r15,%rdi
  403608:	0f 84 82 00 00 00    	je     403690 <_Z6windowid.cold+0x15e>
  40360e:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  403615:	00 
  403616:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40361a:	c5 f8 77             	vzeroupper 
  40361d:	e8 ae fc ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403622:	eb a4                	jmp    4035c8 <_Z6windowid.cold+0x96>
  403624:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  40362b:	00 
  40362c:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403630:	e8 9b fc ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403635:	eb 91                	jmp    4035c8 <_Z6windowid.cold+0x96>
  403637:	48 8b b4 24 a0 01 00 	mov    0x1a0(%rsp),%rsi
  40363e:	00 
  40363f:	48 85 f6             	test   %rsi,%rsi
  403642:	74 3f                	je     403683 <_Z6windowid.cold+0x151>
  403644:	48 8d bc 24 a0 01 00 	lea    0x1a0(%rsp),%rdi
  40364b:	00 
  40364c:	c5 f8 77             	vzeroupper 
  40364f:	e8 4c fa ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  403654:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  40365b:	00 
  40365c:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  403663:	00 
  403664:	48 39 c7             	cmp    %rax,%rdi
  403667:	0f 84 4e ff ff ff    	je     4035bb <_Z6windowid.cold+0x89>
  40366d:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  403674:	00 
  403675:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403679:	e8 52 fc ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40367e:	e9 38 ff ff ff       	jmpq   4035bb <_Z6windowid.cold+0x89>
  403683:	c5 f8 77             	vzeroupper 
  403686:	eb cc                	jmp    403654 <_Z6windowid.cold+0x122>
  403688:	c5 f8 77             	vzeroupper 
  40368b:	e9 dc fe ff ff       	jmpq   40356c <_Z6windowid.cold+0x3a>
  403690:	c5 f8 77             	vzeroupper 
  403693:	e9 30 ff ff ff       	jmpq   4035c8 <_Z6windowid.cold+0x96>
  403698:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40369d:	83 38 00             	cmpl   $0x0,(%rax)
  4036a0:	75 02                	jne    4036a4 <_Z6windowid.cold+0x172>
  4036a2:	89 18                	mov    %ebx,(%rax)
  4036a4:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  4036ab:	00 
  4036ac:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  4036b3:	00 
  4036b4:	48 39 c7             	cmp    %rax,%rdi
  4036b7:	74 24                	je     4036dd <_Z6windowid.cold+0x1ab>
  4036b9:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  4036c0:	00 
  4036c1:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4036c5:	c5 f8 77             	vzeroupper 
  4036c8:	e8 03 fc ff ff       	callq  4032d0 <_ZdlPvm@plt>
  4036cd:	4c 89 e3             	mov    %r12,%rbx
  4036d0:	e9 97 fe ff ff       	jmpq   40356c <_Z6windowid.cold+0x3a>
  4036d5:	c5 f8 77             	vzeroupper 
  4036d8:	e9 d1 fe ff ff       	jmpq   4035ae <_Z6windowid.cold+0x7c>
  4036dd:	c5 f8 77             	vzeroupper 
  4036e0:	eb eb                	jmp    4036cd <_Z6windowid.cold+0x19b>
  4036e2:	48 8d bc 24 88 01 00 	lea    0x188(%rsp),%rdi
  4036e9:	00 
  4036ea:	c5 f8 77             	vzeroupper 
  4036ed:	e8 fe fc ff ff       	callq  4033f0 <_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev@plt>
  4036f2:	48 8b 05 2f f5 00 00 	mov    0xf52f(%rip),%rax        # 412c28 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x8>
  4036f9:	48 8b 0d 30 f5 00 00 	mov    0xf530(%rip),%rcx        # 412c30 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  403700:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  403707:	00 
  403708:	48 8b 40 e8          	mov    -0x18(%rax),%rax
  40370c:	48 89 8c 04 80 01 00 	mov    %rcx,0x180(%rsp,%rax,1)
  403713:	00 
  403714:	48 8d bc 24 78 02 00 	lea    0x278(%rsp),%rdi
  40371b:	00 
  40371c:	48 c7 84 24 78 02 00 	movq   $0x412b90,0x278(%rsp)
  403723:	00 90 2b 41 00 
  403728:	e8 d3 f9 ff ff       	callq  403100 <_ZNSt8ios_baseD2Ev@plt>
  40372d:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  403732:	e8 b9 a5 00 00       	callq  40dcf0 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403737:	48 8d bc 24 20 01 00 	lea    0x120(%rsp),%rdi
  40373e:	00 
  40373f:	e8 ac a5 00 00       	callq  40dcf0 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403744:	48 8b bc 24 d0 00 00 	mov    0xd0(%rsp),%rdi
  40374b:	00 
  40374c:	4c 39 ff             	cmp    %r15,%rdi
  40374f:	74 11                	je     403762 <_Z6windowid.cold+0x230>
  403751:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  403758:	00 
  403759:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40375d:	e8 6e fb ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403762:	48 8b bc 24 90 00 00 	mov    0x90(%rsp),%rdi
  403769:	00 
  40376a:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  403771:	00 
  403772:	48 39 c7             	cmp    %rax,%rdi
  403775:	74 11                	je     403788 <_Z6windowid.cold+0x256>
  403777:	48 8b 84 24 a0 00 00 	mov    0xa0(%rsp),%rax
  40377e:	00 
  40377f:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403783:	e8 48 fb ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403788:	48 8b bc 24 b0 00 00 	mov    0xb0(%rsp),%rdi
  40378f:	00 
  403790:	48 8d 84 24 c0 00 00 	lea    0xc0(%rsp),%rax
  403797:	00 
  403798:	48 39 c7             	cmp    %rax,%rdi
  40379b:	0f 84 34 fe ff ff    	je     4035d5 <_Z6windowid.cold+0xa3>
  4037a1:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
  4037a8:	00 
  4037a9:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4037ad:	e8 1e fb ff ff       	callq  4032d0 <_ZdlPvm@plt>
  4037b2:	e9 1e fe ff ff       	jmpq   4035d5 <_Z6windowid.cold+0xa3>
  4037b7:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  4037be:	00 
  4037bf:	c5 f8 77             	vzeroupper 
  4037c2:	e8 e9 fb ff ff       	callq  4033b0 <_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev@plt>
  4037c7:	e9 61 ff ff ff       	jmpq   40372d <_Z6windowid.cold+0x1fb>
  4037cc:	48 8b b4 24 10 01 00 	mov    0x110(%rsp),%rsi
  4037d3:	00 
  4037d4:	48 85 f6             	test   %rsi,%rsi
  4037d7:	74 3e                	je     403817 <_Z6windowid.cold+0x2e5>
  4037d9:	48 8d bc 24 10 01 00 	lea    0x110(%rsp),%rdi
  4037e0:	00 
  4037e1:	c5 f8 77             	vzeroupper 
  4037e4:	e8 b7 f8 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  4037e9:	48 8b bc 24 f0 00 00 	mov    0xf0(%rsp),%rdi
  4037f0:	00 
  4037f1:	48 8d 84 24 00 01 00 	lea    0x100(%rsp),%rax
  4037f8:	00 
  4037f9:	48 39 c7             	cmp    %rax,%rdi
  4037fc:	74 11                	je     40380f <_Z6windowid.cold+0x2dd>
  4037fe:	48 8b 84 24 00 01 00 	mov    0x100(%rsp),%rax
  403805:	00 
  403806:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40380a:	e8 c1 fa ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40380f:	4c 89 e7             	mov    %r12,%rdi
  403812:	e8 59 fc ff ff       	callq  403470 <_Unwind_Resume@plt>
  403817:	c5 f8 77             	vzeroupper 
  40381a:	eb cd                	jmp    4037e9 <_Z6windowid.cold+0x2b7>
  40381c:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  403823:	00 
  403824:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40382b:	00 
  40382c:	48 39 c7             	cmp    %rax,%rdi
  40382f:	74 19                	je     40384a <_Z6windowid.cold+0x318>
  403831:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  403838:	00 
  403839:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40383d:	c5 f8 77             	vzeroupper 
  403840:	e8 8b fa ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403845:	e9 22 fd ff ff       	jmpq   40356c <_Z6windowid.cold+0x3a>
  40384a:	c5 f8 77             	vzeroupper 
  40384d:	e9 1a fd ff ff       	jmpq   40356c <_Z6windowid.cold+0x3a>
  403852:	48 8d bc 24 88 01 00 	lea    0x188(%rsp),%rdi
  403859:	00 
  40385a:	c5 f8 77             	vzeroupper 
  40385d:	e8 8e fb ff ff       	callq  4033f0 <_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev@plt>
  403862:	48 8b 05 bf f3 00 00 	mov    0xf3bf(%rip),%rax        # 412c28 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x8>
  403869:	48 8b 0d c0 f3 00 00 	mov    0xf3c0(%rip),%rcx        # 412c30 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  403870:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  403877:	00 
  403878:	48 8b 40 e8          	mov    -0x18(%rax),%rax
  40387c:	48 89 8c 04 80 01 00 	mov    %rcx,0x180(%rsp,%rax,1)
  403883:	00 
  403884:	48 8d bc 24 78 02 00 	lea    0x278(%rsp),%rdi
  40388b:	00 
  40388c:	48 c7 84 24 78 02 00 	movq   $0x412b90,0x278(%rsp)
  403893:	00 90 2b 41 00 
  403898:	e8 63 f8 ff ff       	callq  403100 <_ZNSt8ios_baseD2Ev@plt>
  40389d:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  4038a2:	e8 49 a4 00 00       	callq  40dcf0 <_ZNSt10filesystem7__cxx114pathD1Ev>
  4038a7:	e9 1c fd ff ff       	jmpq   4035c8 <_Z6windowid.cold+0x96>
  4038ac:	c5 f8 77             	vzeroupper 
  4038af:	e8 8c f8 ff ff       	callq  403140 <__cxa_begin_catch@plt>
  4038b4:	e8 67 fb ff ff       	callq  403420 <__cxa_end_catch@plt>
  4038b9:	e9 f9 90 00 00       	jmpq   40c9b7 <_Z6windowid+0x15d7>
  4038be:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  4038c3:	c5 f8 77             	vzeroupper 
  4038c6:	e8 25 a4 00 00       	callq  40dcf0 <_ZNSt10filesystem7__cxx114pathD1Ev>
  4038cb:	e9 de fc ff ff       	jmpq   4035ae <_Z6windowid.cold+0x7c>
  4038d0:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  4038d7:	00 
  4038d8:	c5 f8 77             	vzeroupper 
  4038db:	e8 d0 fa ff ff       	callq  4033b0 <_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev@plt>
  4038e0:	eb bb                	jmp    40389d <_Z6windowid.cold+0x36b>
  4038e2:	48 8b bc 24 90 00 00 	mov    0x90(%rsp),%rdi
  4038e9:	00 
  4038ea:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  4038f1:	00 
  4038f2:	48 39 c7             	cmp    %rax,%rdi
  4038f5:	74 65                	je     40395c <_Z6windowid.cold+0x42a>
  4038f7:	48 8b 84 24 a0 00 00 	mov    0xa0(%rsp),%rax
  4038fe:	00 
  4038ff:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403903:	c5 f8 77             	vzeroupper 
  403906:	e8 c5 f9 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40390b:	e9 78 fe ff ff       	jmpq   403788 <_Z6windowid.cold+0x256>
  403910:	48 8b b4 24 40 01 00 	mov    0x140(%rsp),%rsi
  403917:	00 
  403918:	48 85 f6             	test   %rsi,%rsi
  40391b:	74 47                	je     403964 <_Z6windowid.cold+0x432>
  40391d:	48 8d bc 24 40 01 00 	lea    0x140(%rsp),%rdi
  403924:	00 
  403925:	c5 f8 77             	vzeroupper 
  403928:	e8 73 f7 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40392d:	48 8b bc 24 20 01 00 	mov    0x120(%rsp),%rdi
  403934:	00 
  403935:	48 8d 84 24 30 01 00 	lea    0x130(%rsp),%rax
  40393c:	00 
  40393d:	48 39 c7             	cmp    %rax,%rdi
  403940:	0f 84 fe fd ff ff    	je     403744 <_Z6windowid.cold+0x212>
  403946:	48 8b 84 24 30 01 00 	mov    0x130(%rsp),%rax
  40394d:	00 
  40394e:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403952:	e8 79 f9 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403957:	e9 e8 fd ff ff       	jmpq   403744 <_Z6windowid.cold+0x212>
  40395c:	c5 f8 77             	vzeroupper 
  40395f:	e9 24 fe ff ff       	jmpq   403788 <_Z6windowid.cold+0x256>
  403964:	c5 f8 77             	vzeroupper 
  403967:	eb c4                	jmp    40392d <_Z6windowid.cold+0x3fb>
  403969:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40396e:	c5 f8 77             	vzeroupper 
  403971:	e8 7a a3 00 00       	callq  40dcf0 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403976:	e9 bc fd ff ff       	jmpq   403737 <_Z6windowid.cold+0x205>
  40397b:	48 8b bc 24 90 00 00 	mov    0x90(%rsp),%rdi
  403982:	00 
  403983:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40398a:	00 
  40398b:	48 39 c7             	cmp    %rax,%rdi
  40398e:	74 71                	je     403a01 <_Z6windowid.cold+0x4cf>
  403990:	48 8b 84 24 a0 00 00 	mov    0xa0(%rsp),%rax
  403997:	00 
  403998:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40399c:	c5 f8 77             	vzeroupper 
  40399f:	e8 2c f9 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  4039a4:	48 8b bc 24 b0 00 00 	mov    0xb0(%rsp),%rdi
  4039ab:	00 
  4039ac:	48 8d 84 24 c0 00 00 	lea    0xc0(%rsp),%rax
  4039b3:	00 
  4039b4:	48 39 c7             	cmp    %rax,%rdi
  4039b7:	0f 84 0b fc ff ff    	je     4035c8 <_Z6windowid.cold+0x96>
  4039bd:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
  4039c4:	00 
  4039c5:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4039c9:	e8 02 f9 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  4039ce:	e9 f5 fb ff ff       	jmpq   4035c8 <_Z6windowid.cold+0x96>
  4039d3:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  4039da:	00 
  4039db:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  4039e2:	00 
  4039e3:	48 39 c7             	cmp    %rax,%rdi
  4039e6:	74 1e                	je     403a06 <_Z6windowid.cold+0x4d4>
  4039e8:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  4039ef:	00 
  4039f0:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4039f4:	c5 f8 77             	vzeroupper 
  4039f7:	e8 d4 f8 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  4039fc:	e9 36 fd ff ff       	jmpq   403737 <_Z6windowid.cold+0x205>
  403a01:	c5 f8 77             	vzeroupper 
  403a04:	eb 9e                	jmp    4039a4 <_Z6windowid.cold+0x472>
  403a06:	c5 f8 77             	vzeroupper 
  403a09:	e9 29 fd ff ff       	jmpq   403737 <_Z6windowid.cold+0x205>
  403a0e:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  403a15:	00 
  403a16:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  403a1d:	00 
  403a1e:	48 39 c7             	cmp    %rax,%rdi
  403a21:	0f 84 e5 02 00 00    	je     403d0c <_Z6windowid.cold+0x7da>
  403a27:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  403a2e:	00 
  403a2f:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403a33:	c5 f8 77             	vzeroupper 
  403a36:	e8 95 f8 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403a3b:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  403a40:	e8 ab a2 00 00       	callq  40dcf0 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403a45:	48 8b bc 24 d0 00 00 	mov    0xd0(%rsp),%rdi
  403a4c:	00 
  403a4d:	4c 39 ff             	cmp    %r15,%rdi
  403a50:	74 11                	je     403a63 <_Z6windowid.cold+0x531>
  403a52:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  403a59:	00 
  403a5a:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403a5e:	e8 6d f8 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403a63:	48 8b bc 24 90 00 00 	mov    0x90(%rsp),%rdi
  403a6a:	00 
  403a6b:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  403a72:	00 
  403a73:	48 39 c7             	cmp    %rax,%rdi
  403a76:	0f 84 28 ff ff ff    	je     4039a4 <_Z6windowid.cold+0x472>
  403a7c:	48 8b 84 24 a0 00 00 	mov    0xa0(%rsp),%rax
  403a83:	00 
  403a84:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403a88:	e8 43 f8 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403a8d:	e9 12 ff ff ff       	jmpq   4039a4 <_Z6windowid.cold+0x472>
  403a92:	48 8b b4 24 70 01 00 	mov    0x170(%rsp),%rsi
  403a99:	00 
  403a9a:	48 85 f6             	test   %rsi,%rsi
  403a9d:	0f 84 8b 00 00 00    	je     403b2e <_Z6windowid.cold+0x5fc>
  403aa3:	48 8d bc 24 70 01 00 	lea    0x170(%rsp),%rdi
  403aaa:	00 
  403aab:	c5 f8 77             	vzeroupper 
  403aae:	e8 ed f5 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  403ab3:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  403aba:	00 
  403abb:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  403ac2:	00 
  403ac3:	48 39 c7             	cmp    %rax,%rdi
  403ac6:	0f 84 79 ff ff ff    	je     403a45 <_Z6windowid.cold+0x513>
  403acc:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  403ad3:	00 
  403ad4:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403ad8:	e8 f3 f7 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403add:	e9 63 ff ff ff       	jmpq   403a45 <_Z6windowid.cold+0x513>
  403ae2:	48 8d bc 24 20 01 00 	lea    0x120(%rsp),%rdi
  403ae9:	00 
  403aea:	c5 f8 77             	vzeroupper 
  403aed:	e8 fe a1 00 00       	callq  40dcf0 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403af2:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  403af9:	00 
  403afa:	e8 f1 a1 00 00       	callq  40dcf0 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403aff:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  403b06:	00 
  403b07:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  403b0e:	00 
  403b0f:	48 39 c7             	cmp    %rax,%rdi
  403b12:	0f 84 bd fa ff ff    	je     4035d5 <_Z6windowid.cold+0xa3>
  403b18:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  403b1f:	00 
  403b20:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403b24:	e8 a7 f7 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403b29:	e9 a7 fa ff ff       	jmpq   4035d5 <_Z6windowid.cold+0xa3>
  403b2e:	c5 f8 77             	vzeroupper 
  403b31:	eb 80                	jmp    403ab3 <_Z6windowid.cold+0x581>
  403b33:	48 89 c3             	mov    %rax,%rbx
  403b36:	c5 f8 77             	vzeroupper 
  403b39:	e9 8a fa ff ff       	jmpq   4035c8 <_Z6windowid.cold+0x96>
  403b3e:	bf 10 00 00 00       	mov    $0x10,%edi
  403b43:	e8 18 f6 ff ff       	callq  403160 <__cxa_allocate_exception@plt>
  403b48:	48 89 c7             	mov    %rax,%rdi
  403b4b:	be 4d 00 41 00       	mov    $0x41004d,%esi
  403b50:	49 89 c4             	mov    %rax,%r12
  403b53:	e8 d8 f5 ff ff       	callq  403130 <_ZNSt13runtime_errorC1EPKc@plt>
  403b58:	ba e0 32 40 00       	mov    $0x4032e0,%edx
  403b5d:	be a0 2d 41 00       	mov    $0x412da0,%esi
  403b62:	4c 89 e7             	mov    %r12,%rdi
  403b65:	e8 e6 f8 ff ff       	callq  403450 <__cxa_throw@plt>
  403b6a:	48 89 c3             	mov    %rax,%rbx
  403b6d:	4c 89 e7             	mov    %r12,%rdi
  403b70:	c5 f8 77             	vzeroupper 
  403b73:	e8 98 f6 ff ff       	callq  403210 <__cxa_free_exception@plt>
  403b78:	e9 4b fa ff ff       	jmpq   4035c8 <_Z6windowid.cold+0x96>
  403b7d:	48 8d bc 24 90 01 00 	lea    0x190(%rsp),%rdi
  403b84:	00 
  403b85:	c5 f8 77             	vzeroupper 
  403b88:	e8 63 f8 ff ff       	callq  4033f0 <_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev@plt>
  403b8d:	4c 89 e8             	mov    %r13,%rax
  403b90:	48 8b 53 e8          	mov    -0x18(%rbx),%rdx
  403b94:	48 89 9c 24 80 01 00 	mov    %rbx,0x180(%rsp)
  403b9b:	00 
  403b9c:	4c 89 a4 14 80 01 00 	mov    %r12,0x180(%rsp,%rdx,1)
  403ba3:	00 
  403ba4:	48 c7 84 24 88 01 00 	movq   $0x0,0x188(%rsp)
  403bab:	00 00 00 00 00 
  403bb0:	48 89 c3             	mov    %rax,%rbx
  403bb3:	48 8d bc 24 80 02 00 	lea    0x280(%rsp),%rdi
  403bba:	00 
  403bbb:	48 c7 84 24 80 02 00 	movq   $0x412b90,0x280(%rsp)
  403bc2:	00 90 2b 41 00 
  403bc7:	e8 34 f5 ff ff       	callq  403100 <_ZNSt8ios_baseD2Ev@plt>
  403bcc:	e9 f7 f9 ff ff       	jmpq   4035c8 <_Z6windowid.cold+0x96>
  403bd1:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  403bd8:	00 
  403bd9:	c5 f8 77             	vzeroupper 
  403bdc:	e8 af f4 ff ff       	callq  403090 <_ZNSt14basic_ifstreamIcSt11char_traitsIcEED1Ev@plt>
  403be1:	e9 e2 f9 ff ff       	jmpq   4035c8 <_Z6windowid.cold+0x96>
  403be6:	c5 f8 77             	vzeroupper 
  403be9:	e8 52 f5 ff ff       	callq  403140 <__cxa_begin_catch@plt>
  403bee:	e8 2d f8 ff ff       	callq  403420 <__cxa_end_catch@plt>
  403bf3:	e9 6e 92 00 00       	jmpq   40ce66 <_Z6windowid+0x1a86>
  403bf8:	c5 f8 77             	vzeroupper 
  403bfb:	e8 40 f5 ff ff       	callq  403140 <__cxa_begin_catch@plt>
  403c00:	e8 1b f8 ff ff       	callq  403420 <__cxa_end_catch@plt>
  403c05:	e9 c2 81 00 00       	jmpq   40bdcc <_Z6windowid+0x9ec>
  403c0a:	48 8b bc 24 20 01 00 	mov    0x120(%rsp),%rdi
  403c11:	00 
  403c12:	48 8d 84 24 30 01 00 	lea    0x130(%rsp),%rax
  403c19:	00 
  403c1a:	48 39 c7             	cmp    %rax,%rdi
  403c1d:	74 69                	je     403c88 <_Z6windowid.cold+0x756>
  403c1f:	48 8b 84 24 30 01 00 	mov    0x130(%rsp),%rax
  403c26:	00 
  403c27:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403c2b:	c5 f8 77             	vzeroupper 
  403c2e:	e8 9d f6 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403c33:	e9 ba fe ff ff       	jmpq   403af2 <_Z6windowid.cold+0x5c0>
  403c38:	48 8b b4 24 a0 01 00 	mov    0x1a0(%rsp),%rsi
  403c3f:	00 
  403c40:	48 85 f6             	test   %rsi,%rsi
  403c43:	0f 84 cb 00 00 00    	je     403d14 <_Z6windowid.cold+0x7e2>
  403c49:	48 8d bc 24 a0 01 00 	lea    0x1a0(%rsp),%rdi
  403c50:	00 
  403c51:	c5 f8 77             	vzeroupper 
  403c54:	e8 47 f4 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  403c59:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  403c60:	00 
  403c61:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  403c68:	00 
  403c69:	48 39 c7             	cmp    %rax,%rdi
  403c6c:	0f 84 8d fe ff ff    	je     403aff <_Z6windowid.cold+0x5cd>
  403c72:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  403c79:	00 
  403c7a:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403c7e:	e8 4d f6 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403c83:	e9 77 fe ff ff       	jmpq   403aff <_Z6windowid.cold+0x5cd>
  403c88:	c5 f8 77             	vzeroupper 
  403c8b:	e9 62 fe ff ff       	jmpq   403af2 <_Z6windowid.cold+0x5c0>
  403c90:	bf 10 00 00 00       	mov    $0x10,%edi
  403c95:	e8 c6 f4 ff ff       	callq  403160 <__cxa_allocate_exception@plt>
  403c9a:	48 89 c7             	mov    %rax,%rdi
  403c9d:	be 70 00 41 00       	mov    $0x410070,%esi
  403ca2:	49 89 c4             	mov    %rax,%r12
  403ca5:	e8 86 f4 ff ff       	callq  403130 <_ZNSt13runtime_errorC1EPKc@plt>
  403caa:	ba e0 32 40 00       	mov    $0x4032e0,%edx
  403caf:	be a0 2d 41 00       	mov    $0x412da0,%esi
  403cb4:	4c 89 e7             	mov    %r12,%rdi
  403cb7:	e8 94 f7 ff ff       	callq  403450 <__cxa_throw@plt>
  403cbc:	e9 a9 fe ff ff       	jmpq   403b6a <_Z6windowid.cold+0x638>
  403cc1:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  403cc8:	00 
  403cc9:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  403cd0:	00 
  403cd1:	48 39 c7             	cmp    %rax,%rdi
  403cd4:	74 2e                	je     403d04 <_Z6windowid.cold+0x7d2>
  403cd6:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  403cdd:	00 
  403cde:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403ce2:	c5 f8 77             	vzeroupper 
  403ce5:	e8 e6 f5 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403cea:	e9 e6 f8 ff ff       	jmpq   4035d5 <_Z6windowid.cold+0xa3>
  403cef:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  403cf6:	00 
  403cf7:	c5 f8 77             	vzeroupper 
  403cfa:	e8 f1 9f 00 00       	callq  40dcf0 <_ZNSt10filesystem7__cxx114pathD1Ev>
  403cff:	e9 37 fd ff ff       	jmpq   403a3b <_Z6windowid.cold+0x509>
  403d04:	c5 f8 77             	vzeroupper 
  403d07:	e9 c9 f8 ff ff       	jmpq   4035d5 <_Z6windowid.cold+0xa3>
  403d0c:	c5 f8 77             	vzeroupper 
  403d0f:	e9 27 fd ff ff       	jmpq   403a3b <_Z6windowid.cold+0x509>
  403d14:	c5 f8 77             	vzeroupper 
  403d17:	e9 3d ff ff ff       	jmpq   403c59 <_Z6windowid.cold+0x727>

0000000000403d1c <main.cold>:
  403d1c:	48 8b bd 00 f5 ff ff 	mov    -0xb00(%rbp),%rdi
  403d23:	48 8d 85 10 f5 ff ff 	lea    -0xaf0(%rbp),%rax
  403d2a:	48 39 c7             	cmp    %rax,%rdi
  403d2d:	0f 84 7f 01 00 00    	je     403eb2 <main.cold+0x196>
  403d33:	48 8b 85 10 f5 ff ff 	mov    -0xaf0(%rbp),%rax
  403d3a:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403d3e:	c5 f8 77             	vzeroupper 
  403d41:	e8 8a f5 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403d46:	45 84 e4             	test   %r12b,%r12b
  403d49:	74 23                	je     403d6e <main.cold+0x52>
  403d4b:	48 8b bd b0 f4 ff ff 	mov    -0xb50(%rbp),%rdi
  403d52:	48 8d 85 c0 f4 ff ff 	lea    -0xb40(%rbp),%rax
  403d59:	48 39 c7             	cmp    %rax,%rdi
  403d5c:	74 10                	je     403d6e <main.cold+0x52>
  403d5e:	48 8b 85 c0 f4 ff ff 	mov    -0xb40(%rbp),%rax
  403d65:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403d69:	e8 62 f5 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403d6e:	84 db                	test   %bl,%bl
  403d70:	74 23                	je     403d95 <main.cold+0x79>
  403d72:	48 8b bd 70 f4 ff ff 	mov    -0xb90(%rbp),%rdi
  403d79:	48 8d 85 80 f4 ff ff 	lea    -0xb80(%rbp),%rax
  403d80:	48 39 c7             	cmp    %rax,%rdi
  403d83:	74 10                	je     403d95 <main.cold+0x79>
  403d85:	48 8b 85 80 f4 ff ff 	mov    -0xb80(%rbp),%rax
  403d8c:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403d90:	e8 3b f5 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403d95:	4c 89 eb             	mov    %r13,%rbx
  403d98:	4d 89 f4             	mov    %r14,%r12
  403d9b:	48 8b bd 30 f4 ff ff 	mov    -0xbd0(%rbp),%rdi
  403da2:	48 8d 85 40 f4 ff ff 	lea    -0xbc0(%rbp),%rax
  403da9:	48 39 c7             	cmp    %rax,%rdi
  403dac:	74 10                	je     403dbe <main.cold+0xa2>
  403dae:	48 8b 85 40 f4 ff ff 	mov    -0xbc0(%rbp),%rax
  403db5:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403db9:	e8 12 f5 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403dbe:	48 8b bd 10 f4 ff ff 	mov    -0xbf0(%rbp),%rdi
  403dc5:	48 8d 85 20 f4 ff ff 	lea    -0xbe0(%rbp),%rax
  403dcc:	48 39 c7             	cmp    %rax,%rdi
  403dcf:	0f 85 ef 00 00 00    	jne    403ec4 <main.cold+0x1a8>
  403dd5:	48 8d bd d0 f3 ff ff 	lea    -0xc30(%rbp),%rdi
  403ddc:	e8 bf a1 00 00       	callq  40dfa0 <_ZN11PerfControlD1Ev>
  403de1:	48 8b bd b0 f3 ff ff 	mov    -0xc50(%rbp),%rdi
  403de8:	48 8b b5 c0 f3 ff ff 	mov    -0xc40(%rbp),%rsi
  403def:	48 29 fe             	sub    %rdi,%rsi
  403df2:	48 85 ff             	test   %rdi,%rdi
  403df5:	74 05                	je     403dfc <main.cold+0xe0>
  403df7:	e8 d4 f4 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403dfc:	48 8b bd 90 f3 ff ff 	mov    -0xc70(%rbp),%rdi
  403e03:	48 8b b5 a0 f3 ff ff 	mov    -0xc60(%rbp),%rsi
  403e0a:	48 29 fe             	sub    %rdi,%rsi
  403e0d:	48 85 ff             	test   %rdi,%rdi
  403e10:	74 05                	je     403e17 <main.cold+0xfb>
  403e12:	e8 b9 f4 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403e17:	48 8b bd 70 f3 ff ff 	mov    -0xc90(%rbp),%rdi
  403e1e:	48 8b b5 80 f3 ff ff 	mov    -0xc80(%rbp),%rsi
  403e25:	48 29 fe             	sub    %rdi,%rsi
  403e28:	48 85 ff             	test   %rdi,%rdi
  403e2b:	74 05                	je     403e32 <main.cold+0x116>
  403e2d:	e8 9e f4 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403e32:	4d 89 e6             	mov    %r12,%r14
  403e35:	4c 89 ff             	mov    %r15,%rdi
  403e38:	e8 e3 a7 00 00       	callq  40e620 <_ZN8CountersD1Ev>
  403e3d:	48 8b bd f0 f3 ff ff 	mov    -0xc10(%rbp),%rdi
  403e44:	48 8d 85 00 f4 ff ff 	lea    -0xc00(%rbp),%rax
  403e4b:	48 39 c7             	cmp    %rax,%rdi
  403e4e:	74 10                	je     403e60 <main.cold+0x144>
  403e50:	48 8b 85 00 f4 ff ff 	mov    -0xc00(%rbp),%rax
  403e57:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403e5b:	e8 70 f4 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403e60:	48 89 df             	mov    %rbx,%rdi
  403e63:	49 ff ce             	dec    %r14
  403e66:	0f 85 22 01 00 00    	jne    403f8e <main.cold+0x272>
  403e6c:	e8 cf f2 ff ff       	callq  403140 <__cxa_begin_catch@plt>
  403e71:	48 89 c7             	mov    %rax,%rdi
  403e74:	48 8b 00             	mov    (%rax),%rax
  403e77:	ff 50 10             	callq  *0x10(%rax)
  403e7a:	48 89 c6             	mov    %rax,%rsi
  403e7d:	bf a0 33 41 00       	mov    $0x4133a0,%edi
  403e82:	e8 29 f4 ff ff       	callq  4032b0 <_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@plt>
  403e87:	48 89 c7             	mov    %rax,%rdi
  403e8a:	ba 01 00 00 00       	mov    $0x1,%edx
  403e8f:	48 8d b5 00 f6 ff ff 	lea    -0xa00(%rbp),%rsi
  403e96:	c6 85 00 f6 ff ff 0a 	movb   $0xa,-0xa00(%rbp)
  403e9d:	e8 5e f4 ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  403ea2:	e8 79 f5 ff ff       	callq  403420 <__cxa_end_catch@plt>
  403ea7:	41 bc 01 00 00 00    	mov    $0x1,%r12d
  403ead:	e9 d1 06 00 00       	jmpq   404583 <main+0x533>
  403eb2:	c5 f8 77             	vzeroupper 
  403eb5:	e9 8c fe ff ff       	jmpq   403d46 <main.cold+0x2a>
  403eba:	31 db                	xor    %ebx,%ebx
  403ebc:	c5 f8 77             	vzeroupper 
  403ebf:	e9 aa fe ff ff       	jmpq   403d6e <main.cold+0x52>
  403ec4:	48 8b 85 20 f4 ff ff 	mov    -0xbe0(%rbp),%rax
  403ecb:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403ecf:	e8 fc f3 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403ed4:	e9 fc fe ff ff       	jmpq   403dd5 <main.cold+0xb9>
  403ed9:	41 83 3c 24 00       	cmpl   $0x0,(%r12)
  403ede:	75 0a                	jne    403eea <main.cold+0x1ce>
  403ee0:	8b 85 e0 f2 ff ff    	mov    -0xd20(%rbp),%eax
  403ee6:	41 89 04 24          	mov    %eax,(%r12)
  403eea:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  403ef1:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  403ef8:	48 39 c7             	cmp    %rax,%rdi
  403efb:	74 4b                	je     403f48 <main.cold+0x22c>
  403efd:	48 8b 85 10 f6 ff ff 	mov    -0x9f0(%rbp),%rax
  403f04:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403f08:	c5 f8 77             	vzeroupper 
  403f0b:	e8 c0 f3 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403f10:	48 8b bd 50 f5 ff ff 	mov    -0xab0(%rbp),%rdi
  403f17:	4c 39 ef             	cmp    %r13,%rdi
  403f1a:	0f 84 1d ff ff ff    	je     403e3d <main.cold+0x121>
  403f20:	48 8b 85 60 f5 ff ff 	mov    -0xaa0(%rbp),%rax
  403f27:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403f2b:	e8 a0 f3 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403f30:	e9 08 ff ff ff       	jmpq   403e3d <main.cold+0x121>
  403f35:	41 83 3c 24 00       	cmpl   $0x0,(%r12)
  403f3a:	75 ae                	jne    403eea <main.cold+0x1ce>
  403f3c:	8b 85 c8 f2 ff ff    	mov    -0xd38(%rbp),%eax
  403f42:	41 89 04 24          	mov    %eax,(%r12)
  403f46:	eb a2                	jmp    403eea <main.cold+0x1ce>
  403f48:	c5 f8 77             	vzeroupper 
  403f4b:	eb c3                	jmp    403f10 <main.cold+0x1f4>
  403f4d:	48 89 c3             	mov    %rax,%rbx
  403f50:	49 89 d4             	mov    %rdx,%r12
  403f53:	c5 f8 77             	vzeroupper 
  403f56:	e9 86 fe ff ff       	jmpq   403de1 <main.cold+0xc5>
  403f5b:	48 8b bd 50 f4 ff ff 	mov    -0xbb0(%rbp),%rdi
  403f62:	48 8d 85 60 f4 ff ff 	lea    -0xba0(%rbp),%rax
  403f69:	48 39 c7             	cmp    %rax,%rdi
  403f6c:	74 18                	je     403f86 <main.cold+0x26a>
  403f6e:	48 8b 85 60 f4 ff ff 	mov    -0xba0(%rbp),%rax
  403f75:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403f79:	c5 f8 77             	vzeroupper 
  403f7c:	e8 4f f3 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403f81:	e9 15 fe ff ff       	jmpq   403d9b <main.cold+0x7f>
  403f86:	c5 f8 77             	vzeroupper 
  403f89:	e9 0d fe ff ff       	jmpq   403d9b <main.cold+0x7f>
  403f8e:	e8 dd f4 ff ff       	callq  403470 <_Unwind_Resume@plt>
  403f93:	49 89 c4             	mov    %rax,%r12
  403f96:	c5 f8 77             	vzeroupper 
  403f99:	e8 82 f4 ff ff       	callq  403420 <__cxa_end_catch@plt>
  403f9e:	4c 89 e7             	mov    %r12,%rdi
  403fa1:	e8 ca f4 ff ff       	callq  403470 <_Unwind_Resume@plt>
  403fa6:	bf 10 00 00 00       	mov    $0x10,%edi
  403fab:	e8 b0 f1 ff ff       	callq  403160 <__cxa_allocate_exception@plt>
  403fb0:	48 89 c7             	mov    %rax,%rdi
  403fb3:	be 10 05 41 00       	mov    $0x410510,%esi
  403fb8:	49 89 c5             	mov    %rax,%r13
  403fbb:	e8 70 f1 ff ff       	callq  403130 <_ZNSt13runtime_errorC1EPKc@plt>
  403fc0:	ba e0 32 40 00       	mov    $0x4032e0,%edx
  403fc5:	be a0 2d 41 00       	mov    $0x412da0,%esi
  403fca:	4c 89 ef             	mov    %r13,%rdi
  403fcd:	e8 7e f4 ff ff       	callq  403450 <__cxa_throw@plt>
  403fd2:	84 db                	test   %bl,%bl
  403fd4:	74 5b                	je     404031 <main.cold+0x315>
  403fd6:	48 8b bd 90 f4 ff ff 	mov    -0xb70(%rbp),%rdi
  403fdd:	48 8d 85 a0 f4 ff ff 	lea    -0xb60(%rbp),%rax
  403fe4:	48 39 c7             	cmp    %rax,%rdi
  403fe7:	74 50                	je     404039 <main.cold+0x31d>
  403fe9:	48 8b 85 a0 f4 ff ff 	mov    -0xb60(%rbp),%rax
  403ff0:	48 8d 70 01          	lea    0x1(%rax),%rsi
  403ff4:	c5 f8 77             	vzeroupper 
  403ff7:	e8 d4 f2 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  403ffc:	e9 6d fd ff ff       	jmpq   403d6e <main.cold+0x52>
  404001:	48 89 c3             	mov    %rax,%rbx
  404004:	49 89 d4             	mov    %rdx,%r12
  404007:	4c 89 ef             	mov    %r13,%rdi
  40400a:	c5 f8 77             	vzeroupper 
  40400d:	e8 fe f1 ff ff       	callq  403210 <__cxa_free_exception@plt>
  404012:	e9 ca fd ff ff       	jmpq   403de1 <main.cold+0xc5>
  404017:	41 83 3c 24 00       	cmpl   $0x0,(%r12)
  40401c:	0f 85 c8 fe ff ff    	jne    403eea <main.cold+0x1ce>
  404022:	8b 85 e0 f2 ff ff    	mov    -0xd20(%rbp),%eax
  404028:	41 89 04 24          	mov    %eax,(%r12)
  40402c:	e9 b9 fe ff ff       	jmpq   403eea <main.cold+0x1ce>
  404031:	c5 f8 77             	vzeroupper 
  404034:	e9 5c fd ff ff       	jmpq   403d95 <main.cold+0x79>
  404039:	c5 f8 77             	vzeroupper 
  40403c:	e9 2d fd ff ff       	jmpq   403d6e <main.cold+0x52>
  404041:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  404048:	00 00 00 
  40404b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)

0000000000404050 <main>:
  404050:	4c 8d 54 24 08       	lea    0x8(%rsp),%r10
  404055:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  404059:	41 ff 72 f8          	pushq  -0x8(%r10)
  40405d:	55                   	push   %rbp
  40405e:	48 89 e5             	mov    %rsp,%rbp
  404061:	41 57                	push   %r15
  404063:	41 56                	push   %r14
  404065:	41 55                	push   %r13
  404067:	41 54                	push   %r12
  404069:	41 52                	push   %r10
  40406b:	53                   	push   %rbx
  40406c:	89 fb                	mov    %edi,%ebx
  40406e:	48 81 ec 40 0d 00 00 	sub    $0xd40,%rsp
  404075:	89 bd f0 f2 ff ff    	mov    %edi,-0xd10(%rbp)
  40407b:	48 89 b5 e8 f2 ff ff 	mov    %rsi,-0xd18(%rbp)
  404082:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  404089:	be b3 00 41 00       	mov    $0x4100b3,%esi
  40408e:	e8 ad 70 00 00       	callq  40b140 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  404093:	48 c7 85 20 f3 ff ff 	movq   $0x0,-0xce0(%rbp)
  40409a:	00 00 00 00 
  40409e:	c7 85 14 f3 ff ff 01 	movl   $0x1,-0xcec(%rbp)
  4040a5:	00 00 00 
  4040a8:	83 fb 01             	cmp    $0x1,%ebx
  4040ab:	0f 8e 61 06 00 00    	jle    404712 <main+0x6c2>
  4040b1:	c5 fb 10 35 77 c7 00 	vmovsd 0xc777(%rip),%xmm6        # 410830 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x210>
  4040b8:	00 
  4040b9:	48 b8 00 00 00 00 02 	movabs $0x200000000,%rax
  4040c0:	00 00 00 
  4040c3:	c6 85 cf f2 ff ff 00 	movb   $0x0,-0xd31(%rbp)
  4040ca:	c6 85 d0 f2 ff ff 00 	movb   $0x0,-0xd30(%rbp)
  4040d1:	c7 85 a8 f2 ff ff 00 	movl   $0x0,-0xd58(%rbp)
  4040d8:	00 00 00 
  4040db:	c7 85 b4 f2 ff ff 05 	movl   $0x5,-0xd4c(%rbp)
  4040e2:	00 00 00 
  4040e5:	48 89 85 c0 f2 ff ff 	mov    %rax,-0xd40(%rbp)
  4040ec:	bb 01 00 00 00       	mov    $0x1,%ebx
  4040f1:	c5 fb 11 b5 d8 f2 ff 	vmovsd %xmm6,-0xd28(%rbp)
  4040f8:	ff 
  4040f9:	c5 fb 11 b5 b8 f2 ff 	vmovsd %xmm6,-0xd48(%rbp)
  404100:	ff 
  404101:	4c 8d bd 50 f5 ff ff 	lea    -0xab0(%rbp),%r15
  404108:	4c 8d ad 60 f5 ff ff 	lea    -0xaa0(%rbp),%r13
  40410f:	e9 a6 00 00 00       	jmpq   4041ba <main+0x16a>
  404114:	0f 1f 40 00          	nopl   0x0(%rax)
  404118:	be 87 01 41 00       	mov    $0x410187,%esi
  40411d:	4c 89 ff             	mov    %r15,%rdi
  404120:	e8 9b ef ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404125:	85 c0                	test   %eax,%eax
  404127:	0f 84 73 01 00 00    	je     4042a0 <main+0x250>
  40412d:	ff c3                	inc    %ebx
  40412f:	39 9d f0 f2 ff ff    	cmp    %ebx,-0xd10(%rbp)
  404135:	0f 8e 53 05 00 00    	jle    40468e <main+0x63e>
  40413b:	be 93 01 41 00       	mov    $0x410193,%esi
  404140:	4c 89 ff             	mov    %r15,%rdi
  404143:	e8 78 ef ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404148:	85 c0                	test   %eax,%eax
  40414a:	0f 85 60 01 00 00    	jne    4042b0 <main+0x260>
  404150:	48 8b 8d e0 f2 ff ff 	mov    -0xd20(%rbp),%rcx
  404157:	48 8b 85 e8 f2 ff ff 	mov    -0xd18(%rbp),%rax
  40415e:	4c 8b 64 08 08       	mov    0x8(%rax,%rcx,1),%r12
  404163:	4c 89 e7             	mov    %r12,%rdi
  404166:	e8 e5 ef ff ff       	callq  403150 <strlen@plt>
  40416b:	48 8b 95 f8 f3 ff ff 	mov    -0xc08(%rbp),%rdx
  404172:	49 89 c0             	mov    %rax,%r8
  404175:	4c 89 e1             	mov    %r12,%rcx
  404178:	31 f6                	xor    %esi,%esi
  40417a:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  404181:	e8 5a f2 ff ff       	callq  4033e0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@plt>
  404186:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40418d:	00 00 00 
  404190:	48 8b bd 50 f5 ff ff 	mov    -0xab0(%rbp),%rdi
  404197:	4c 39 ef             	cmp    %r13,%rdi
  40419a:	74 10                	je     4041ac <main+0x15c>
  40419c:	48 8b 85 60 f5 ff ff 	mov    -0xaa0(%rbp),%rax
  4041a3:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4041a7:	e8 24 f1 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  4041ac:	ff c3                	inc    %ebx
  4041ae:	39 9d f0 f2 ff ff    	cmp    %ebx,-0xd10(%rbp)
  4041b4:	0f 8e 76 03 00 00    	jle    404530 <main+0x4e0>
  4041ba:	48 63 c3             	movslq %ebx,%rax
  4041bd:	48 8d 0c c5 00 00 00 	lea    0x0(,%rax,8),%rcx
  4041c4:	00 
  4041c5:	48 89 8d e0 f2 ff ff 	mov    %rcx,-0xd20(%rbp)
  4041cc:	48 8b 8d e8 f2 ff ff 	mov    -0xd18(%rbp),%rcx
  4041d3:	4c 89 ad 50 f5 ff ff 	mov    %r13,-0xab0(%rbp)
  4041da:	4c 8b 24 c1          	mov    (%rcx,%rax,8),%r12
  4041de:	4d 85 e4             	test   %r12,%r12
  4041e1:	0f 84 1f 20 00 00    	je     406206 <main+0x21b6>
  4041e7:	4c 89 e7             	mov    %r12,%rdi
  4041ea:	e8 61 ef ff ff       	callq  403150 <strlen@plt>
  4041ef:	48 89 85 00 f6 ff ff 	mov    %rax,-0xa00(%rbp)
  4041f6:	49 89 c6             	mov    %rax,%r14
  4041f9:	48 83 f8 0f          	cmp    $0xf,%rax
  4041fd:	77 51                	ja     404250 <main+0x200>
  4041ff:	48 83 f8 01          	cmp    $0x1,%rax
  404203:	75 3b                	jne    404240 <main+0x1f0>
  404205:	41 0f b6 14 24       	movzbl (%r12),%edx
  40420a:	88 95 60 f5 ff ff    	mov    %dl,-0xaa0(%rbp)
  404210:	4c 89 ea             	mov    %r13,%rdx
  404213:	48 89 85 58 f5 ff ff 	mov    %rax,-0xaa8(%rbp)
  40421a:	c6 04 02 00          	movb   $0x0,(%rdx,%rax,1)
  40421e:	be 7a 01 41 00       	mov    $0x41017a,%esi
  404223:	4c 89 ff             	mov    %r15,%rdi
  404226:	e8 95 ee ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  40422b:	85 c0                	test   %eax,%eax
  40422d:	0f 85 e5 fe ff ff    	jne    404118 <main+0xc8>
  404233:	c6 85 d0 f2 ff ff 01 	movb   $0x1,-0xd30(%rbp)
  40423a:	e9 51 ff ff ff       	jmpq   404190 <main+0x140>
  40423f:	90                   	nop
  404240:	48 85 c0             	test   %rax,%rax
  404243:	0f 85 17 20 00 00    	jne    406260 <main+0x2210>
  404249:	4c 89 ea             	mov    %r13,%rdx
  40424c:	eb c5                	jmp    404213 <main+0x1c3>
  40424e:	66 90                	xchg   %ax,%ax
  404250:	31 d2                	xor    %edx,%edx
  404252:	48 8d b5 00 f6 ff ff 	lea    -0xa00(%rbp),%rsi
  404259:	4c 89 ff             	mov    %r15,%rdi
  40425c:	e8 1f f2 ff ff       	callq  403480 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  404261:	48 89 85 50 f5 ff ff 	mov    %rax,-0xab0(%rbp)
  404268:	48 89 c7             	mov    %rax,%rdi
  40426b:	48 8b 85 00 f6 ff ff 	mov    -0xa00(%rbp),%rax
  404272:	48 89 85 60 f5 ff ff 	mov    %rax,-0xaa0(%rbp)
  404279:	4c 89 f2             	mov    %r14,%rdx
  40427c:	4c 89 e6             	mov    %r12,%rsi
  40427f:	e8 ec ef ff ff       	callq  403270 <memcpy@plt>
  404284:	48 8b 85 00 f6 ff ff 	mov    -0xa00(%rbp),%rax
  40428b:	48 8b 95 50 f5 ff ff 	mov    -0xab0(%rbp),%rdx
  404292:	e9 7c ff ff ff       	jmpq   404213 <main+0x1c3>
  404297:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40429e:	00 00 
  4042a0:	c6 85 cf f2 ff ff 01 	movb   $0x1,-0xd31(%rbp)
  4042a7:	e9 e4 fe ff ff       	jmpq   404190 <main+0x140>
  4042ac:	0f 1f 40 00          	nopl   0x0(%rax)
  4042b0:	be 9a 01 41 00       	mov    $0x41019a,%esi
  4042b5:	4c 89 ff             	mov    %r15,%rdi
  4042b8:	e8 03 ee ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  4042bd:	85 c0                	test   %eax,%eax
  4042bf:	0f 85 13 01 00 00    	jne    4043d8 <main+0x388>
  4042c5:	48 8b 85 e8 f2 ff ff 	mov    -0xd18(%rbp),%rax
  4042cc:	48 8b 95 e0 f2 ff ff 	mov    -0xd20(%rbp),%rdx
  4042d3:	4c 8b 74 10 08       	mov    0x8(%rax,%rdx,1),%r14
  4042d8:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  4042df:	48 89 85 00 f6 ff ff 	mov    %rax,-0xa00(%rbp)
  4042e6:	4d 85 f6             	test   %r14,%r14
  4042e9:	0f 84 53 1f 00 00    	je     406242 <main+0x21f2>
  4042ef:	4c 89 f7             	mov    %r14,%rdi
  4042f2:	e8 59 ee ff ff       	callq  403150 <strlen@plt>
  4042f7:	48 89 85 00 f5 ff ff 	mov    %rax,-0xb00(%rbp)
  4042fe:	49 89 c4             	mov    %rax,%r12
  404301:	48 83 f8 0f          	cmp    $0xf,%rax
  404305:	0f 87 b3 02 00 00    	ja     4045be <main+0x56e>
  40430b:	48 83 f8 01          	cmp    $0x1,%rax
  40430f:	0f 85 89 02 00 00    	jne    40459e <main+0x54e>
  404315:	41 0f b6 06          	movzbl (%r14),%eax
  404319:	88 85 10 f6 ff ff    	mov    %al,-0x9f0(%rbp)
  40431f:	48 8d 85 00 f5 ff ff 	lea    -0xb00(%rbp),%rax
  404326:	48 89 85 e0 f2 ff ff 	mov    %rax,-0xd20(%rbp)
  40432d:	48 8b 85 00 f5 ff ff 	mov    -0xb00(%rbp),%rax
  404334:	48 8b 95 00 f6 ff ff 	mov    -0xa00(%rbp),%rdx
  40433b:	48 89 85 08 f6 ff ff 	mov    %rax,-0x9f8(%rbp)
  404342:	c6 04 02 00          	movb   $0x0,(%rdx,%rax,1)
  404346:	e8 f5 ec ff ff       	callq  403040 <__errno_location@plt>
  40434b:	49 89 c4             	mov    %rax,%r12
  40434e:	4c 8b b5 00 f6 ff ff 	mov    -0xa00(%rbp),%r14
  404355:	8b 00                	mov    (%rax),%eax
  404357:	41 c7 04 24 00 00 00 	movl   $0x0,(%r12)
  40435e:	00 
  40435f:	48 8b b5 e0 f2 ff ff 	mov    -0xd20(%rbp),%rsi
  404366:	ba 0a 00 00 00       	mov    $0xa,%edx
  40436b:	4c 89 f7             	mov    %r14,%rdi
  40436e:	89 85 c8 f2 ff ff    	mov    %eax,-0xd38(%rbp)
  404374:	e8 d7 ef ff ff       	callq  403350 <strtoull@plt>
  404379:	48 89 85 c0 f2 ff ff 	mov    %rax,-0xd40(%rbp)
  404380:	4c 3b b5 00 f5 ff ff 	cmp    -0xb00(%rbp),%r14
  404387:	0f 84 97 1e 00 00    	je     406224 <main+0x21d4>
  40438d:	41 8b 04 24          	mov    (%r12),%eax
  404391:	83 f8 22             	cmp    $0x22,%eax
  404394:	0f 84 80 1e 00 00    	je     40621a <main+0x21ca>
  40439a:	85 c0                	test   %eax,%eax
  40439c:	75 0a                	jne    4043a8 <main+0x358>
  40439e:	8b 85 c8 f2 ff ff    	mov    -0xd38(%rbp),%eax
  4043a4:	41 89 04 24          	mov    %eax,(%r12)
  4043a8:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  4043af:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  4043b6:	48 39 c7             	cmp    %rax,%rdi
  4043b9:	0f 84 d1 fd ff ff    	je     404190 <main+0x140>
  4043bf:	48 8b 85 10 f6 ff ff 	mov    -0x9f0(%rbp),%rax
  4043c6:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4043ca:	e8 01 ef ff ff       	callq  4032d0 <_ZdlPvm@plt>
  4043cf:	e9 bc fd ff ff       	jmpq   404190 <main+0x140>
  4043d4:	0f 1f 40 00          	nopl   0x0(%rax)
  4043d8:	be a9 01 41 00       	mov    $0x4101a9,%esi
  4043dd:	4c 89 ff             	mov    %r15,%rdi
  4043e0:	e8 db ec ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  4043e5:	85 c0                	test   %eax,%eax
  4043e7:	0f 85 a3 00 00 00    	jne    404490 <main+0x440>
  4043ed:	48 8b 85 e8 f2 ff ff 	mov    -0xd18(%rbp),%rax
  4043f4:	48 8b 95 e0 f2 ff ff 	mov    -0xd20(%rbp),%rdx
  4043fb:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  404402:	48 8b 74 10 08       	mov    0x8(%rax,%rdx,1),%rsi
  404407:	e8 34 6d 00 00       	callq  40b140 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  40440c:	e8 2f ec ff ff       	callq  403040 <__errno_location@plt>
  404411:	49 89 c4             	mov    %rax,%r12
  404414:	8b 00                	mov    (%rax),%eax
  404416:	4c 8b b5 00 f6 ff ff 	mov    -0xa00(%rbp),%r14
  40441d:	41 c7 04 24 00 00 00 	movl   $0x0,(%r12)
  404424:	00 
  404425:	89 85 e0 f2 ff ff    	mov    %eax,-0xd20(%rbp)
  40442b:	48 8d 85 00 f5 ff ff 	lea    -0xb00(%rbp),%rax
  404432:	ba 0a 00 00 00       	mov    $0xa,%edx
  404437:	48 89 c6             	mov    %rax,%rsi
  40443a:	4c 89 f7             	mov    %r14,%rdi
  40443d:	e8 0e ef ff ff       	callq  403350 <strtoull@plt>
  404442:	4c 3b b5 00 f5 ff ff 	cmp    -0xb00(%rbp),%r14
  404449:	0f 84 07 1e 00 00    	je     406256 <main+0x2206>
  40444f:	41 8b 14 24          	mov    (%r12),%edx
  404453:	83 fa 22             	cmp    $0x22,%edx
  404456:	0f 84 f0 1d 00 00    	je     40624c <main+0x21fc>
  40445c:	85 d2                	test   %edx,%edx
  40445e:	75 0a                	jne    40446a <main+0x41a>
  404460:	8b 95 e0 f2 ff ff    	mov    -0xd20(%rbp),%edx
  404466:	41 89 14 24          	mov    %edx,(%r12)
  40446a:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  404471:	48 89 85 20 f3 ff ff 	mov    %rax,-0xce0(%rbp)
  404478:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  40447f:	48 39 c7             	cmp    %rax,%rdi
  404482:	0f 85 37 ff ff ff    	jne    4043bf <main+0x36f>
  404488:	e9 03 fd ff ff       	jmpq   404190 <main+0x140>
  40448d:	0f 1f 00             	nopl   (%rax)
  404490:	be bc 01 41 00       	mov    $0x4101bc,%esi
  404495:	4c 89 ff             	mov    %r15,%rdi
  404498:	e8 23 ec ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  40449d:	85 c0                	test   %eax,%eax
  40449f:	0f 85 60 01 00 00    	jne    404605 <main+0x5b5>
  4044a5:	48 8b 85 e8 f2 ff ff 	mov    -0xd18(%rbp),%rax
  4044ac:	48 8b 8d e0 f2 ff ff 	mov    -0xd20(%rbp),%rcx
  4044b3:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  4044ba:	48 8b 74 08 08       	mov    0x8(%rax,%rcx,1),%rsi
  4044bf:	e8 7c 6c 00 00       	callq  40b140 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  4044c4:	e8 77 eb ff ff       	callq  403040 <__errno_location@plt>
  4044c9:	49 89 c4             	mov    %rax,%r12
  4044cc:	8b 00                	mov    (%rax),%eax
  4044ce:	4c 8b b5 00 f6 ff ff 	mov    -0xa00(%rbp),%r14
  4044d5:	41 c7 04 24 00 00 00 	movl   $0x0,(%r12)
  4044dc:	00 
  4044dd:	89 85 e0 f2 ff ff    	mov    %eax,-0xd20(%rbp)
  4044e3:	48 8d 85 00 f5 ff ff 	lea    -0xb00(%rbp),%rax
  4044ea:	48 89 c6             	mov    %rax,%rsi
  4044ed:	4c 89 f7             	mov    %r14,%rdi
  4044f0:	e8 5b ed ff ff       	callq  403250 <strtod@plt>
  4044f5:	c5 fb 11 85 b8 f2 ff 	vmovsd %xmm0,-0xd48(%rbp)
  4044fc:	ff 
  4044fd:	4c 3b b5 00 f5 ff ff 	cmp    -0xb00(%rbp),%r14
  404504:	0f 84 24 1d 00 00    	je     40622e <main+0x21de>
  40450a:	41 8b 04 24          	mov    (%r12),%eax
  40450e:	83 f8 22             	cmp    $0x22,%eax
  404511:	0f 84 21 1d 00 00    	je     406238 <main+0x21e8>
  404517:	85 c0                	test   %eax,%eax
  404519:	0f 85 89 fe ff ff    	jne    4043a8 <main+0x358>
  40451f:	8b 85 e0 f2 ff ff    	mov    -0xd20(%rbp),%eax
  404525:	41 89 04 24          	mov    %eax,(%r12)
  404529:	e9 7a fe ff ff       	jmpq   4043a8 <main+0x358>
  40452e:	66 90                	xchg   %ax,%ax
  404530:	c5 f9 57 c0          	vxorpd %xmm0,%xmm0,%xmm0
  404534:	c5 f9 2f 85 b8 f2 ff 	vcomisd -0xd48(%rbp),%xmm0
  40453b:	ff 
  40453c:	73 1c                	jae    40455a <main+0x50a>
  40453e:	83 bd b4 f2 ff ff 00 	cmpl   $0x0,-0xd4c(%rbp)
  404545:	7e 13                	jle    40455a <main+0x50a>
  404547:	8b 85 14 f3 ff ff    	mov    -0xcec(%rbp),%eax
  40454d:	ff c8                	dec    %eax
  40454f:	3d ff 03 00 00       	cmp    $0x3ff,%eax
  404554:	0f 86 02 02 00 00    	jbe    40475c <main+0x70c>
  40455a:	41 bc 02 00 00 00    	mov    $0x2,%r12d
  404560:	48 8b bd f0 f3 ff ff 	mov    -0xc10(%rbp),%rdi
  404567:	48 8d 85 00 f4 ff ff 	lea    -0xc00(%rbp),%rax
  40456e:	48 39 c7             	cmp    %rax,%rdi
  404571:	74 10                	je     404583 <main+0x533>
  404573:	48 8b 85 00 f4 ff ff 	mov    -0xc00(%rbp),%rax
  40457a:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40457e:	e8 4d ed ff ff       	callq  4032d0 <_ZdlPvm@plt>
  404583:	48 81 c4 40 0d 00 00 	add    $0xd40,%rsp
  40458a:	5b                   	pop    %rbx
  40458b:	41 5a                	pop    %r10
  40458d:	44 89 e0             	mov    %r12d,%eax
  404590:	41 5c                	pop    %r12
  404592:	41 5d                	pop    %r13
  404594:	41 5e                	pop    %r14
  404596:	41 5f                	pop    %r15
  404598:	5d                   	pop    %rbp
  404599:	49 8d 62 f8          	lea    -0x8(%r10),%rsp
  40459d:	c3                   	retq   
  40459e:	48 8d 85 00 f5 ff ff 	lea    -0xb00(%rbp),%rax
  4045a5:	48 89 85 e0 f2 ff ff 	mov    %rax,-0xd20(%rbp)
  4045ac:	4d 85 e4             	test   %r12,%r12
  4045af:	0f 84 78 fd ff ff    	je     40432d <main+0x2dd>
  4045b5:	48 8d bd 10 f6 ff ff 	lea    -0x9f0(%rbp),%rdi
  4045bc:	eb 37                	jmp    4045f5 <main+0x5a5>
  4045be:	48 8d 85 00 f5 ff ff 	lea    -0xb00(%rbp),%rax
  4045c5:	31 d2                	xor    %edx,%edx
  4045c7:	48 89 c6             	mov    %rax,%rsi
  4045ca:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  4045d1:	48 89 85 e0 f2 ff ff 	mov    %rax,-0xd20(%rbp)
  4045d8:	e8 a3 ee ff ff       	callq  403480 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  4045dd:	48 89 85 00 f6 ff ff 	mov    %rax,-0xa00(%rbp)
  4045e4:	48 89 c7             	mov    %rax,%rdi
  4045e7:	48 8b 85 00 f5 ff ff 	mov    -0xb00(%rbp),%rax
  4045ee:	48 89 85 10 f6 ff ff 	mov    %rax,-0x9f0(%rbp)
  4045f5:	4c 89 e2             	mov    %r12,%rdx
  4045f8:	4c 89 f6             	mov    %r14,%rsi
  4045fb:	e8 70 ec ff ff       	callq  403270 <memcpy@plt>
  404600:	e9 28 fd ff ff       	jmpq   40432d <main+0x2dd>
  404605:	be cb 01 41 00       	mov    $0x4101cb,%esi
  40460a:	4c 89 ff             	mov    %r15,%rdi
  40460d:	e8 ae ea ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404612:	85 c0                	test   %eax,%eax
  404614:	0f 84 99 00 00 00    	je     4046b3 <main+0x663>
  40461a:	be d9 01 41 00       	mov    $0x4101d9,%esi
  40461f:	4c 89 ff             	mov    %r15,%rdi
  404622:	e8 99 ea ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404627:	85 c0                	test   %eax,%eax
  404629:	0f 85 e8 14 00 00    	jne    405b17 <main+0x1ac7>
  40462f:	48 8b 85 e8 f2 ff ff 	mov    -0xd18(%rbp),%rax
  404636:	48 8b 8d e0 f2 ff ff 	mov    -0xd20(%rbp),%rcx
  40463d:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  404644:	48 8b 74 08 08       	mov    0x8(%rax,%rcx,1),%rsi
  404649:	e8 f2 6a 00 00       	callq  40b140 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  40464e:	48 8b 95 00 f6 ff ff 	mov    -0xa00(%rbp),%rdx
  404655:	41 b8 0a 00 00 00    	mov    $0xa,%r8d
  40465b:	31 c9                	xor    %ecx,%ecx
  40465d:	be 36 00 41 00       	mov    $0x410036,%esi
  404662:	bf 70 33 40 00       	mov    $0x403370,%edi
  404667:	e8 d4 a0 00 00       	callq  40e740 <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_>
  40466c:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  404673:	89 85 14 f3 ff ff    	mov    %eax,-0xcec(%rbp)
  404679:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  404680:	48 39 c7             	cmp    %rax,%rdi
  404683:	0f 85 36 fd ff ff    	jne    4043bf <main+0x36f>
  404689:	e9 02 fb ff ff       	jmpq   404190 <main+0x140>
  40468e:	48 8b bd 50 f5 ff ff 	mov    -0xab0(%rbp),%rdi
  404695:	4c 39 ef             	cmp    %r13,%rdi
  404698:	0f 84 bc fe ff ff    	je     40455a <main+0x50a>
  40469e:	48 8b 85 60 f5 ff ff 	mov    -0xaa0(%rbp),%rax
  4046a5:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4046a9:	e8 22 ec ff ff       	callq  4032d0 <_ZdlPvm@plt>
  4046ae:	e9 a7 fe ff ff       	jmpq   40455a <main+0x50a>
  4046b3:	48 8b 85 e8 f2 ff ff 	mov    -0xd18(%rbp),%rax
  4046ba:	48 8b 95 e0 f2 ff ff 	mov    -0xd20(%rbp),%rdx
  4046c1:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  4046c8:	48 8b 74 10 08       	mov    0x8(%rax,%rdx,1),%rsi
  4046cd:	e8 6e 6a 00 00       	callq  40b140 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  4046d2:	48 8b 95 00 f6 ff ff 	mov    -0xa00(%rbp),%rdx
  4046d9:	41 b8 0a 00 00 00    	mov    $0xa,%r8d
  4046df:	31 c9                	xor    %ecx,%ecx
  4046e1:	be 36 00 41 00       	mov    $0x410036,%esi
  4046e6:	bf 70 33 40 00       	mov    $0x403370,%edi
  4046eb:	e8 50 a0 00 00       	callq  40e740 <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_>
  4046f0:	48 8b bd 00 f6 ff ff 	mov    -0xa00(%rbp),%rdi
  4046f7:	89 85 b4 f2 ff ff    	mov    %eax,-0xd4c(%rbp)
  4046fd:	48 8d 85 10 f6 ff ff 	lea    -0x9f0(%rbp),%rax
  404704:	48 39 c7             	cmp    %rax,%rdi
  404707:	0f 85 b2 fc ff ff    	jne    4043bf <main+0x36f>
  40470d:	e9 7e fa ff ff       	jmpq   404190 <main+0x140>
  404712:	b8 01 00 00 00       	mov    $0x1,%eax
  404717:	48 c1 e0 21          	shl    $0x21,%rax
  40471b:	c5 fb 10 3d 0d c1 00 	vmovsd 0xc10d(%rip),%xmm7        # 410830 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x210>
  404722:	00 
  404723:	c7 85 b4 f2 ff ff 05 	movl   $0x5,-0xd4c(%rbp)
  40472a:	00 00 00 
  40472d:	48 89 85 c0 f2 ff ff 	mov    %rax,-0xd40(%rbp)
  404734:	c7 85 a8 f2 ff ff 00 	movl   $0x0,-0xd58(%rbp)
  40473b:	00 00 00 
  40473e:	c6 85 d0 f2 ff ff 00 	movb   $0x0,-0xd30(%rbp)
  404745:	c6 85 cf f2 ff ff 00 	movb   $0x0,-0xd31(%rbp)
  40474c:	c5 fb 11 bd d8 f2 ff 	vmovsd %xmm7,-0xd28(%rbp)
  404753:	ff 
  404754:	c5 fb 11 bd b8 f2 ff 	vmovsd %xmm7,-0xd48(%rbp)
  40475b:	ff 
  40475c:	be b3 00 41 00       	mov    $0x4100b3,%esi
  404761:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  404768:	e8 53 e9 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  40476d:	85 c0                	test   %eax,%eax
  40476f:	be c0 00 41 00       	mov    $0x4100c0,%esi
  404774:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  40477b:	0f 94 85 04 f3 ff ff 	sete   -0xcfc(%rbp)
  404782:	e8 39 e9 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404787:	85 c0                	test   %eax,%eax
  404789:	be f9 00 41 00       	mov    $0x4100f9,%esi
  40478e:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  404795:	0f 94 85 05 f3 ff ff 	sete   -0xcfb(%rbp)
  40479c:	e8 1f e9 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  4047a1:	85 c0                	test   %eax,%eax
  4047a3:	be e6 01 41 00       	mov    $0x4101e6,%esi
  4047a8:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  4047af:	0f 94 85 06 f3 ff ff 	sete   -0xcfa(%rbp)
  4047b6:	e8 05 e9 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  4047bb:	85 c0                	test   %eax,%eax
  4047bd:	be eb 00 41 00       	mov    $0x4100eb,%esi
  4047c2:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  4047c9:	0f 94 85 07 f3 ff ff 	sete   -0xcf9(%rbp)
  4047d0:	e8 eb e8 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  4047d5:	85 c0                	test   %eax,%eax
  4047d7:	be d0 00 41 00       	mov    $0x4100d0,%esi
  4047dc:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  4047e3:	0f 94 85 08 f3 ff ff 	sete   -0xcf8(%rbp)
  4047ea:	e8 d1 e8 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  4047ef:	85 c0                	test   %eax,%eax
  4047f1:	be dc 00 41 00       	mov    $0x4100dc,%esi
  4047f6:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  4047fd:	0f 94 85 09 f3 ff ff 	sete   -0xcf7(%rbp)
  404804:	e8 b7 e8 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404809:	85 c0                	test   %eax,%eax
  40480b:	be 36 01 41 00       	mov    $0x410136,%esi
  404810:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  404817:	0f 94 85 0a f3 ff ff 	sete   -0xcf6(%rbp)
  40481e:	e8 9d e8 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404823:	85 c0                	test   %eax,%eax
  404825:	be 3b 01 41 00       	mov    $0x41013b,%esi
  40482a:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  404831:	0f 94 85 0b f3 ff ff 	sete   -0xcf5(%rbp)
  404838:	e8 83 e8 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  40483d:	85 c0                	test   %eax,%eax
  40483f:	be f9 01 41 00       	mov    $0x4101f9,%esi
  404844:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  40484b:	0f 94 85 0c f3 ff ff 	sete   -0xcf4(%rbp)
  404852:	e8 69 e8 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404857:	85 c0                	test   %eax,%eax
  404859:	be 40 01 41 00       	mov    $0x410140,%esi
  40485e:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  404865:	0f 94 85 0d f3 ff ff 	sete   -0xcf3(%rbp)
  40486c:	e8 4f e8 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  404871:	85 c0                	test   %eax,%eax
  404873:	be ee 01 41 00       	mov    $0x4101ee,%esi
  404878:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  40487f:	0f 94 85 0e f3 ff ff 	sete   -0xcf2(%rbp)
  404886:	e8 35 e8 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  40488b:	85 c0                	test   %eax,%eax
  40488d:	be f3 01 41 00       	mov    $0x4101f3,%esi
  404892:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  404899:	0f 94 85 0f f3 ff ff 	sete   -0xcf1(%rbp)
  4048a0:	e8 1b e8 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  4048a5:	85 c0                	test   %eax,%eax
  4048a7:	be 9b 00 41 00       	mov    $0x41009b,%esi
  4048ac:	48 8d bd f0 f3 ff ff 	lea    -0xc10(%rbp),%rdi
  4048b3:	0f 94 85 10 f3 ff ff 	sete   -0xcf0(%rbp)
  4048ba:	e8 01 e8 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  4048bf:	85 c0                	test   %eax,%eax
  4048c1:	0f b6 85 04 f3 ff ff 	movzbl -0xcfc(%rbp),%eax
  4048c8:	0f 94 c2             	sete   %dl
  4048cb:	88 95 11 f3 ff ff    	mov    %dl,-0xcef(%rbp)
  4048d1:	84 c0                	test   %al,%al
  4048d3:	0f 85 ad 00 00 00    	jne    404986 <main+0x936>
  4048d9:	80 bd 05 f3 ff ff 00 	cmpb   $0x0,-0xcfb(%rbp)
  4048e0:	0f 85 a0 00 00 00    	jne    404986 <main+0x936>
  4048e6:	80 bd 09 f3 ff ff 00 	cmpb   $0x0,-0xcf7(%rbp)
  4048ed:	0f 85 93 00 00 00    	jne    404986 <main+0x936>
  4048f3:	80 bd 0a f3 ff ff 00 	cmpb   $0x0,-0xcf6(%rbp)
  4048fa:	0f 85 86 00 00 00    	jne    404986 <main+0x936>
  404900:	80 bd 06 f3 ff ff 00 	cmpb   $0x0,-0xcfa(%rbp)
  404907:	75 7d                	jne    404986 <main+0x936>
  404909:	80 bd 07 f3 ff ff 00 	cmpb   $0x0,-0xcf9(%rbp)
  404910:	75 74                	jne    404986 <main+0x936>
  404912:	44 0f b6 ad 08 f3 ff 	movzbl -0xcf8(%rbp),%r13d
  404919:	ff 
  40491a:	45 84 ed             	test   %r13b,%r13b
  40491d:	75 67                	jne    404986 <main+0x936>
  40491f:	80 bd 0b f3 ff ff 00 	cmpb   $0x0,-0xcf5(%rbp)
  404926:	75 35                	jne    40495d <main+0x90d>
  404928:	80 bd 0c f3 ff ff 00 	cmpb   $0x0,-0xcf4(%rbp)
  40492f:	75 2c                	jne    40495d <main+0x90d>
  404931:	80 bd 0d f3 ff ff 00 	cmpb   $0x0,-0xcf3(%rbp)
  404938:	75 23                	jne    40495d <main+0x90d>
  40493a:	80 bd 0e f3 ff ff 00 	cmpb   $0x0,-0xcf2(%rbp)
  404941:	75 1a                	jne    40495d <main+0x90d>
  404943:	80 bd 0f f3 ff ff 00 	cmpb   $0x0,-0xcf1(%rbp)
  40494a:	75 11                	jne    40495d <main+0x90d>
  40494c:	80 bd 10 f3 ff ff 00 	cmpb   $0x0,-0xcf0(%rbp)
  404953:	75 08                	jne    40495d <main+0x90d>
  404955:	84 d2                	test   %dl,%dl
  404957:	0f 84 fd fb ff ff    	je     40455a <main+0x50a>
  40495d:	48 83 bd 20 f3 ff ff 	cmpq   $0x0,-0xce0(%rbp)
  404964:	00 
  404965:	0f 85 ef fb ff ff    	jne    40455a <main+0x50a>
  40496b:	83 bd a8 f2 ff ff 00 	cmpl   $0x0,-0xd58(%rbp)
  404972:	c6 85 c8 f2 ff ff 00 	movb   $0x0,-0xd38(%rbp)
  404979:	0f 85 f5 11 00 00    	jne    405b74 <main+0x1b24>
  40497f:	b8 0c 00 00 00       	mov    $0xc,%eax
  404984:	eb 68                	jmp    4049ee <main+0x99e>
  404986:	0a 85 05 f3 ff ff    	or     -0xcfb(%rbp),%al
  40498c:	88 85 c8 f2 ff ff    	mov    %al,-0xd38(%rbp)
  404992:	0f b6 85 09 f3 ff ff 	movzbl -0xcf7(%rbp),%eax
  404999:	0a 85 0a f3 ff ff    	or     -0xcf6(%rbp),%al
  40499f:	41 89 c5             	mov    %eax,%r13d
  4049a2:	48 8b 85 20 f3 ff ff 	mov    -0xce0(%rbp),%rax
  4049a9:	48 85 c0             	test   %rax,%rax
  4049ac:	74 24                	je     4049d2 <main+0x982>
  4049ae:	80 bd 08 f3 ff ff 01 	cmpb   $0x1,-0xcf8(%rbp)
  4049b5:	0f 85 9f fb ff ff    	jne    40455a <main+0x50a>
  4049bb:	48 3d ff 01 00 00    	cmp    $0x1ff,%rax
  4049c1:	0f 86 93 fb ff ff    	jbe    40455a <main+0x50a>
  4049c7:	a9 ff 01 00 00       	test   $0x1ff,%eax
  4049cc:	0f 85 88 fb ff ff    	jne    40455a <main+0x50a>
  4049d2:	83 bd a8 f2 ff ff 00 	cmpl   $0x0,-0xd58(%rbp)
  4049d9:	0f 85 95 11 00 00    	jne    405b74 <main+0x1b24>
  4049df:	80 bd 06 f3 ff ff 01 	cmpb   $0x1,-0xcfa(%rbp)
  4049e6:	19 c0                	sbb    %eax,%eax
  4049e8:	83 e0 04             	and    $0x4,%eax
  4049eb:	83 c0 08             	add    $0x8,%eax
  4049ee:	89 85 18 f3 ff ff    	mov    %eax,-0xce8(%rbp)
  4049f4:	48 8d b5 00 f6 ff ff 	lea    -0xa00(%rbp),%rsi
  4049fb:	4c 8d b5 1c f3 ff ff 	lea    -0xce4(%rbp),%r14
  404a02:	31 c9                	xor    %ecx,%ecx
  404a04:	31 d2                	xor    %edx,%edx
  404a06:	bf 10 67 40 00       	mov    $0x406710,%edi
  404a0b:	c7 85 1c f3 ff ff 00 	movl   $0x0,-0xce4(%rbp)
  404a12:	00 00 00 
  404a15:	c6 85 12 f3 ff ff 01 	movb   $0x1,-0xcee(%rbp)
  404a1c:	4c 89 b5 00 f6 ff ff 	mov    %r14,-0xa00(%rbp)
  404a23:	4c 8d bd 50 f5 ff ff 	lea    -0xab0(%rbp),%r15
  404a2a:	e8 91 e9 ff ff       	callq  4033c0 <GOMP_parallel@plt>
  404a2f:	8b b5 1c f3 ff ff    	mov    -0xce4(%rbp),%esi
  404a35:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  404a39:	4c 89 ff             	mov    %r15,%rdi
  404a3c:	48 c7 85 d0 f5 ff ff 	movq   $0x0,-0xa30(%rbp)
  404a43:	00 00 00 00 
  404a47:	48 c7 85 d8 f5 ff ff 	movq   $0x0,-0xa28(%rbp)
  404a4e:	00 00 00 00 
  404a52:	c6 85 e0 f5 ff ff 00 	movb   $0x0,-0xa20(%rbp)
  404a59:	c5 fd 7f 85 50 f5 ff 	vmovdqa %ymm0,-0xab0(%rbp)
  404a60:	ff 
  404a61:	c5 fd 7f 85 70 f5 ff 	vmovdqa %ymm0,-0xa90(%rbp)
  404a68:	ff 
  404a69:	c5 fd 7f 85 90 f5 ff 	vmovdqa %ymm0,-0xa70(%rbp)
  404a70:	ff 
  404a71:	c5 fd 7f 85 b0 f5 ff 	vmovdqa %ymm0,-0xa50(%rbp)
  404a78:	ff 
  404a79:	c5 f8 77             	vzeroupper 
  404a7c:	e8 4f 95 00 00       	callq  40dfd0 <_ZN8Counters4openEi>
  404a81:	80 bd c8 f2 ff ff 00 	cmpb   $0x0,-0xd38(%rbp)
  404a88:	48 c7 85 28 f3 ff ff 	movq   $0x0,-0xcd8(%rbp)
  404a8f:	00 00 00 00 
  404a93:	48 c7 85 30 f3 ff ff 	movq   $0x0,-0xcd0(%rbp)
  404a9a:	00 00 00 00 
  404a9e:	48 c7 85 38 f3 ff ff 	movq   $0x0,-0xcc8(%rbp)
  404aa5:	00 00 00 00 
  404aa9:	48 c7 85 40 f3 ff ff 	movq   $0x0,-0xcc0(%rbp)
  404ab0:	00 00 00 00 
  404ab4:	48 c7 85 48 f3 ff ff 	movq   $0x0,-0xcb8(%rbp)
  404abb:	00 00 00 00 
  404abf:	48 c7 85 70 f3 ff ff 	movq   $0x0,-0xc90(%rbp)
  404ac6:	00 00 00 00 
  404aca:	48 c7 85 78 f3 ff ff 	movq   $0x0,-0xc88(%rbp)
  404ad1:	00 00 00 00 
  404ad5:	48 c7 85 80 f3 ff ff 	movq   $0x0,-0xc80(%rbp)
  404adc:	00 00 00 00 
  404ae0:	48 c7 85 90 f3 ff ff 	movq   $0x0,-0xc70(%rbp)
  404ae7:	00 00 00 00 
  404aeb:	48 c7 85 98 f3 ff ff 	movq   $0x0,-0xc68(%rbp)
  404af2:	00 00 00 00 
  404af6:	48 c7 85 a0 f3 ff ff 	movq   $0x0,-0xc60(%rbp)
  404afd:	00 00 00 00 
  404b01:	48 c7 85 b0 f3 ff ff 	movq   $0x0,-0xc50(%rbp)
  404b08:	00 00 00 00 
  404b0c:	48 c7 85 b8 f3 ff ff 	movq   $0x0,-0xc48(%rbp)
  404b13:	00 00 00 00 
  404b17:	48 c7 85 c0 f3 ff ff 	movq   $0x0,-0xc40(%rbp)
  404b1e:	00 00 00 00 
  404b22:	48 c7 85 50 f3 ff ff 	movq   $0x0,-0xcb0(%rbp)
  404b29:	00 00 00 00 
  404b2d:	0f b6 85 06 f3 ff ff 	movzbl -0xcfa(%rbp),%eax
  404b34:	0f 85 2d 12 00 00    	jne    405d67 <main+0x1d17>
  404b3a:	45 84 ed             	test   %r13b,%r13b
  404b3d:	0f 85 5e 15 00 00    	jne    4060a1 <main+0x2051>
  404b43:	84 c0                	test   %al,%al
  404b45:	0f 84 66 01 00 00    	je     404cb1 <main+0xc61>
  404b4b:	8b 85 18 f3 ff ff    	mov    -0xce8(%rbp),%eax
  404b51:	c1 e0 03             	shl    $0x3,%eax
  404b54:	48 63 f0             	movslq %eax,%rsi
  404b57:	0f 89 e0 14 00 00    	jns    40603d <main+0x1fed>
  404b5d:	48 f7 de             	neg    %rsi
  404b60:	31 d2                	xor    %edx,%edx
  404b62:	f3 48 0f bc d6       	tzcnt  %rsi,%rdx
  404b67:	b9 06 00 00 00       	mov    $0x6,%ecx
  404b6c:	39 ca                	cmp    %ecx,%edx
  404b6e:	0f 4e ca             	cmovle %edx,%ecx
  404b71:	c4 e2 eb f7 c6       	shrx   %rdx,%rsi,%rax
  404b76:	89 cf                	mov    %ecx,%edi
  404b78:	ba 01 00 00 00       	mov    $0x1,%edx
  404b7d:	eb 0c                	jmp    404b8b <main+0xb3b>
  404b7f:	31 c9                	xor    %ecx,%ecx
  404b81:	f3 48 0f bc c8       	tzcnt  %rax,%rcx
  404b86:	c4 e2 f3 f7 c0       	shrx   %rcx,%rax,%rax
  404b8b:	48 39 c2             	cmp    %rax,%rdx
  404b8e:	76 02                	jbe    404b92 <main+0xb42>
  404b90:	48 92                	xchg   %rax,%rdx
  404b92:	48 29 d0             	sub    %rdx,%rax
  404b95:	75 e8                	jne    404b7f <main+0xb2f>
  404b97:	c4 e2 c1 f7 ca       	shlx   %rdi,%rdx,%rcx
  404b9c:	b8 40 00 00 00       	mov    $0x40,%eax
  404ba1:	31 d2                	xor    %edx,%edx
  404ba3:	48 f7 f1             	div    %rcx
  404ba6:	48 0f af c6          	imul   %rsi,%rax
  404baa:	80 bd c8 f2 ff ff 00 	cmpb   $0x0,-0xd38(%rbp)
  404bb1:	48 89 c1             	mov    %rax,%rcx
  404bb4:	0f 85 ba 11 00 00    	jne    405d74 <main+0x1d24>
  404bba:	48 8b 85 c0 f2 ff ff 	mov    -0xd40(%rbp),%rax
  404bc1:	31 d2                	xor    %edx,%edx
  404bc3:	48 c1 e8 04          	shr    $0x4,%rax
  404bc7:	48 f7 f1             	div    %rcx
  404bca:	48 0f af c1          	imul   %rcx,%rax
  404bce:	48 89 85 28 f3 ff ff 	mov    %rax,-0xcd8(%rbp)
  404bd5:	48 85 c0             	test   %rax,%rax
  404bd8:	0f 84 73 14 00 00    	je     406051 <main+0x2001>
  404bde:	ba 02 00 00 00       	mov    $0x2,%edx
  404be3:	48 0f af d0          	imul   %rax,%rdx
  404be7:	44 0f b6 a5 cf f2 ff 	movzbl -0xd31(%rbp),%r12d
  404bee:	ff 
  404bef:	48 8d 3c c5 00 00 00 	lea    0x0(,%rax,8),%rdi
  404bf6:	00 
  404bf7:	48 8d 1c d5 00 00 00 	lea    0x0(,%rdx,8),%rbx
  404bfe:	00 
  404bff:	44 89 e6             	mov    %r12d,%esi
  404c02:	48 89 9d c0 f2 ff ff 	mov    %rbx,-0xd40(%rbp)
  404c09:	e8 82 66 00 00       	callq  40b290 <_Z11alloc_bytesmb>
  404c0e:	48 89 85 30 f3 ff ff 	mov    %rax,-0xcd0(%rbp)
  404c15:	48 8b 85 28 f3 ff ff 	mov    -0xcd8(%rbp),%rax
  404c1c:	44 89 e6             	mov    %r12d,%esi
  404c1f:	48 8d 3c c5 00 00 00 	lea    0x0(,%rax,8),%rdi
  404c26:	00 
  404c27:	e8 64 66 00 00       	callq  40b290 <_Z11alloc_bytesmb>
  404c2c:	80 bd c8 f2 ff ff 00 	cmpb   $0x0,-0xd38(%rbp)
  404c33:	48 89 85 38 f3 ff ff 	mov    %rax,-0xcc8(%rbp)
  404c3a:	74 1e                	je     404c5a <main+0xc0a>
  404c3c:	48 8b 85 28 f3 ff ff 	mov    -0xcd8(%rbp),%rax
  404c43:	44 89 e6             	mov    %r12d,%esi
  404c46:	48 8d 3c c5 00 00 00 	lea    0x0(,%rax,8),%rdi
  404c4d:	00 
  404c4e:	e8 3d 66 00 00       	callq  40b290 <_Z11alloc_bytesmb>
  404c53:	48 89 85 40 f3 ff ff 	mov    %rax,-0xcc0(%rbp)
  404c5a:	48 8d 85 28 f3 ff ff 	lea    -0xcd8(%rbp),%rax
  404c61:	c4 e1 f9 6e c0       	vmovq  %rax,%xmm0
  404c66:	48 8d 85 30 f3 ff ff 	lea    -0xcd0(%rbp),%rax
  404c6d:	c4 e3 f9 22 c0 01    	vpinsrq $0x1,%rax,%xmm0,%xmm0
  404c73:	48 8d 85 38 f3 ff ff 	lea    -0xcc8(%rbp),%rax
  404c7a:	c5 f9 7f 85 00 f6 ff 	vmovdqa %xmm0,-0xa00(%rbp)
  404c81:	ff 
  404c82:	c4 e1 f9 6e c0       	vmovq  %rax,%xmm0
  404c87:	48 8d 85 40 f3 ff ff 	lea    -0xcc0(%rbp),%rax
  404c8e:	c4 e3 f9 22 c0 01    	vpinsrq $0x1,%rax,%xmm0,%xmm0
  404c94:	31 c9                	xor    %ecx,%ecx
  404c96:	31 d2                	xor    %edx,%edx
  404c98:	48 8d b5 00 f6 ff ff 	lea    -0xa00(%rbp),%rsi
  404c9f:	bf a0 65 40 00       	mov    $0x4065a0,%edi
  404ca4:	c5 f9 7f 85 10 f6 ff 	vmovdqa %xmm0,-0x9f0(%rbp)
  404cab:	ff 
  404cac:	e8 0f e7 ff ff       	callq  4033c0 <GOMP_parallel@plt>
  404cb1:	4c 8d a5 70 f3 ff ff 	lea    -0xc90(%rbp),%r12
  404cb8:	48 8d 9d 90 f3 ff ff 	lea    -0xc70(%rbp),%rbx
  404cbf:	c4 c1 f9 6e fc       	vmovq  %r12,%xmm7
  404cc4:	c4 e3 c1 22 fb 01    	vpinsrq $0x1,%rbx,%xmm7,%xmm7
  404cca:	80 bd 08 f3 ff ff 00 	cmpb   $0x0,-0xcf8(%rbp)
  404cd1:	c5 f9 7f bd f0 f2 ff 	vmovdqa %xmm7,-0xd10(%rbp)
  404cd8:	ff 
  404cd9:	0f 84 df 00 00 00    	je     404dbe <main+0xd6e>
  404cdf:	80 bd d0 f2 ff ff 00 	cmpb   $0x0,-0xd30(%rbp)
  404ce6:	0f 84 c7 13 00 00    	je     4060b3 <main+0x2063>
  404cec:	48 8b 85 c0 f2 ff ff 	mov    -0xd40(%rbp),%rax
  404cf3:	48 25 00 fe ff ff    	and    $0xfffffffffffffe00,%rax
  404cf9:	48 89 85 50 f3 ff ff 	mov    %rax,-0xcb0(%rbp)
  404d00:	48 3d ff 01 00 00    	cmp    $0x1ff,%rax
  404d06:	0f 86 4d 13 00 00    	jbe    406059 <main+0x2009>
  404d0c:	48 63 b5 1c f3 ff ff 	movslq -0xce4(%rbp),%rsi
  404d13:	48 8d 95 00 f6 ff ff 	lea    -0xa00(%rbp),%rdx
  404d1a:	48 0f af c6          	imul   %rsi,%rax
  404d1e:	4c 89 e7             	mov    %r12,%rdi
  404d21:	48 c7 85 00 f6 ff ff 	movq   $0x0,-0xa00(%rbp)
  404d28:	00 00 00 00 
  404d2c:	48 89 85 c0 f2 ff ff 	mov    %rax,-0xd40(%rbp)
  404d33:	e8 d8 9b 00 00       	callq  40e910 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_>
  404d38:	48 63 b5 1c f3 ff ff 	movslq -0xce4(%rbp),%rsi
  404d3f:	48 8d 95 00 f6 ff ff 	lea    -0xa00(%rbp),%rdx
  404d46:	48 89 df             	mov    %rbx,%rdi
  404d49:	48 c7 85 00 f6 ff ff 	movq   $0x0,-0xa00(%rbp)
  404d50:	00 00 00 00 
  404d54:	e8 b7 9e 00 00       	callq  40ec10 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd>
  404d59:	48 63 b5 1c f3 ff ff 	movslq -0xce4(%rbp),%rsi
  404d60:	48 8d 95 00 f6 ff ff 	lea    -0xa00(%rbp),%rdx
  404d67:	48 8d bd b0 f3 ff ff 	lea    -0xc50(%rbp),%rdi
  404d6e:	48 c7 85 00 f6 ff ff 	movq   $0x0,-0xa00(%rbp)
  404d75:	00 00 00 00 
  404d79:	e8 92 a1 00 00       	callq  40ef10 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm>
  404d7e:	0f b6 85 cf f2 ff ff 	movzbl -0xd31(%rbp),%eax
  404d85:	c5 f9 6f a5 f0 f2 ff 	vmovdqa -0xd10(%rbp),%xmm4
  404d8c:	ff 
  404d8d:	88 85 18 f6 ff ff    	mov    %al,-0x9e8(%rbp)
  404d93:	31 c9                	xor    %ecx,%ecx
  404d95:	48 8d 85 50 f3 ff ff 	lea    -0xcb0(%rbp),%rax
  404d9c:	31 d2                	xor    %edx,%edx
  404d9e:	48 8d b5 00 f6 ff ff 	lea    -0xa00(%rbp),%rsi
  404da5:	bf 20 b3 40 00       	mov    $0x40b320,%edi
  404daa:	48 89 85 10 f6 ff ff 	mov    %rax,-0x9f0(%rbp)
  404db1:	c5 f9 7f a5 00 f6 ff 	vmovdqa %xmm4,-0xa00(%rbp)
  404db8:	ff 
  404db9:	e8 02 e6 ff ff       	callq  4033c0 <GOMP_parallel@plt>
  404dbe:	80 bd 07 f3 ff ff 00 	cmpb   $0x0,-0xcf9(%rbp)
  404dc5:	0f 84 c6 12 00 00    	je     406091 <main+0x2041>
  404dcb:	83 bd 1c f3 ff ff 01 	cmpl   $0x1,-0xce4(%rbp)
  404dd2:	0f 85 ce f1 ff ff    	jne    403fa6 <main.cold+0x28a>
  404dd8:	48 8b 85 c0 f2 ff ff 	mov    -0xd40(%rbp),%rax
  404ddf:	48 c1 e8 06          	shr    $0x6,%rax
  404de3:	48 89 85 28 f3 ff ff 	mov    %rax,-0xcd8(%rbp)
  404dea:	48 83 f8 01          	cmp    $0x1,%rax
  404dee:	0f 86 65 12 00 00    	jbe    406059 <main+0x2009>
  404df4:	48 c1 e0 06          	shl    $0x6,%rax
  404df8:	0f b6 b5 cf f2 ff ff 	movzbl -0xd31(%rbp),%esi
  404dff:	48 89 c7             	mov    %rax,%rdi
  404e02:	48 89 85 c0 f2 ff ff 	mov    %rax,-0xd40(%rbp)
  404e09:	e8 82 64 00 00       	callq  40b290 <_Z11alloc_bytesmb>
  404e0e:	48 8b 95 28 f3 ff ff 	mov    -0xcd8(%rbp),%rdx
  404e15:	48 89 85 a0 f2 ff ff 	mov    %rax,-0xd60(%rbp)
  404e1c:	48 b8 ff ff ff ff ff 	movabs $0xfffffffffffffff,%rax
  404e23:	ff ff 0f 
  404e26:	48 89 95 e8 f2 ff ff 	mov    %rdx,-0xd18(%rbp)
  404e2d:	48 39 c2             	cmp    %rax,%rdx
  404e30:	0f 87 da 13 00 00    	ja     406210 <main+0x21c0>
  404e36:	48 8b 8d e8 f2 ff ff 	mov    -0xd18(%rbp),%rcx
  404e3d:	48 8d 04 cd 00 00 00 	lea    0x0(,%rcx,8),%rax
  404e44:	00 
  404e45:	48 85 c9             	test   %rcx,%rcx
  404e48:	0f 84 12 13 00 00    	je     406160 <main+0x2110>
  404e4e:	48 89 c7             	mov    %rax,%rdi
  404e51:	48 89 85 f0 f2 ff ff 	mov    %rax,-0xd10(%rbp)
  404e58:	e8 63 e4 ff ff       	callq  4032c0 <_Znwm@plt>
  404e5d:	49 89 c0             	mov    %rax,%r8
  404e60:	48 8b 85 f0 f2 ff ff 	mov    -0xd10(%rbp),%rax
  404e67:	48 83 bd e8 f2 ff ff 	cmpq   $0x1,-0xd18(%rbp)
  404e6e:	01 
  404e6f:	49 8d 14 00          	lea    (%r8,%rax,1),%rdx
  404e73:	48 89 95 f0 f2 ff ff 	mov    %rdx,-0xd10(%rbp)
  404e7a:	49 c7 00 00 00 00 00 	movq   $0x0,(%r8)
  404e81:	49 8d 78 08          	lea    0x8(%r8),%rdi
  404e85:	74 23                	je     404eaa <main+0xe5a>
  404e87:	48 83 e8 08          	sub    $0x8,%rax
  404e8b:	48 89 c2             	mov    %rax,%rdx
  404e8e:	31 f6                	xor    %esi,%esi
  404e90:	4c 89 85 e8 f2 ff ff 	mov    %r8,-0xd18(%rbp)
  404e97:	e8 f4 e2 ff ff       	callq  403190 <memset@plt>
  404e9c:	48 8b bd f0 f2 ff ff 	mov    -0xd10(%rbp),%rdi
  404ea3:	4c 8b 85 e8 f2 ff ff 	mov    -0xd18(%rbp),%r8
  404eaa:	48 89 fa             	mov    %rdi,%rdx
  404ead:	4c 29 c2             	sub    %r8,%rdx
  404eb0:	48 c1 ea 03          	shr    $0x3,%rdx
  404eb4:	31 c0                	xor    %eax,%eax
  404eb6:	eb 07                	jmp    404ebf <main+0xe6f>
  404eb8:	49 89 04 c0          	mov    %rax,(%r8,%rax,8)
  404ebc:	48 ff c0             	inc    %rax
  404ebf:	48 39 c2             	cmp    %rax,%rdx
  404ec2:	75 f4                	jne    404eb8 <main+0xe68>
  404ec4:	48 c7 85 00 f6 ff ff 	movq   $0x7,-0xa00(%rbp)
  404ecb:	07 00 00 00 
  404ecf:	b8 07 00 00 00       	mov    $0x7,%eax
  404ed4:	b9 01 00 00 00       	mov    $0x1,%ecx
  404ed9:	48 be 2d 7f 95 4c 2d 	movabs $0x5851f42d4c957f2d,%rsi
  404ee0:	f4 51 58 
  404ee3:	48 89 c2             	mov    %rax,%rdx
  404ee6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  404eed:	00 00 00 
  404ef0:	48 89 d0             	mov    %rdx,%rax
  404ef3:	48 c1 e8 3e          	shr    $0x3e,%rax
  404ef7:	48 31 d0             	xor    %rdx,%rax
  404efa:	48 0f af c6          	imul   %rsi,%rax
  404efe:	48 8d 14 08          	lea    (%rax,%rcx,1),%rdx
  404f02:	48 89 94 cd 00 f6 ff 	mov    %rdx,-0xa00(%rbp,%rcx,8)
  404f09:	ff 
  404f0a:	48 ff c1             	inc    %rcx
  404f0d:	48 81 f9 38 01 00 00 	cmp    $0x138,%rcx
  404f14:	75 da                	jne    404ef0 <main+0xea0>
  404f16:	48 89 fe             	mov    %rdi,%rsi
  404f19:	48 8d 95 00 f6 ff ff 	lea    -0xa00(%rbp),%rdx
  404f20:	4c 89 c7             	mov    %r8,%rdi
  404f23:	4c 89 85 e8 f2 ff ff 	mov    %r8,-0xd18(%rbp)
  404f2a:	48 c7 45 c0 38 01 00 	movq   $0x138,-0x40(%rbp)
  404f31:	00 
  404f32:	e8 89 a4 00 00       	callq  40f3c0 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_>
  404f37:	48 8b b5 28 f3 ff ff 	mov    -0xcd8(%rbp),%rsi
  404f3e:	4c 8b 85 e8 f2 ff ff 	mov    -0xd18(%rbp),%r8
  404f45:	4c 8b 8d a0 f2 ff ff 	mov    -0xd60(%rbp),%r9
  404f4c:	31 c9                	xor    %ecx,%ecx
  404f4e:	eb 26                	jmp    404f76 <main+0xf26>
  404f50:	48 ff c1             	inc    %rcx
  404f53:	b8 06 00 00 00       	mov    $0x6,%eax
  404f58:	c4 c2 f9 f7 7c c8 f8 	shlx   %rax,-0x8(%r8,%rcx,8),%rdi
  404f5f:	31 d2                	xor    %edx,%edx
  404f61:	48 89 c8             	mov    %rcx,%rax
  404f64:	48 f7 f6             	div    %rsi
  404f67:	49 8b 04 d0          	mov    (%r8,%rdx,8),%rax
  404f6b:	48 c1 e0 06          	shl    $0x6,%rax
  404f6f:	4c 01 c8             	add    %r9,%rax
  404f72:	49 89 04 39          	mov    %rax,(%r9,%rdi,1)
  404f76:	48 39 ce             	cmp    %rcx,%rsi
  404f79:	75 d5                	jne    404f50 <main+0xf00>
  404f7b:	48 8b 85 a0 f2 ff ff 	mov    -0xd60(%rbp),%rax
  404f82:	48 89 85 48 f3 ff ff 	mov    %rax,-0xcb8(%rbp)
  404f89:	4d 85 c0             	test   %r8,%r8
  404f8c:	74 19                	je     404fa7 <main+0xf57>
  404f8e:	48 8b b5 f0 f2 ff ff 	mov    -0xd10(%rbp),%rsi
  404f95:	4c 89 c7             	mov    %r8,%rdi
  404f98:	4c 29 c6             	sub    %r8,%rsi
  404f9b:	e8 30 e3 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  404fa0:	48 8b b5 28 f3 ff ff 	mov    -0xcd8(%rbp),%rsi
  404fa7:	31 c0                	xor    %eax,%eax
  404fa9:	eb 0d                	jmp    404fb8 <main+0xf68>
  404fab:	48 8b 12             	mov    (%rdx),%rdx
  404fae:	48 ff c0             	inc    %rax
  404fb1:	48 89 95 48 f3 ff ff 	mov    %rdx,-0xcb8(%rbp)
  404fb8:	48 8b 95 48 f3 ff ff 	mov    -0xcb8(%rbp),%rdx
  404fbf:	48 39 c6             	cmp    %rax,%rsi
  404fc2:	75 e7                	jne    404fab <main+0xf5b>
  404fc4:	48 39 95 a0 f2 ff ff 	cmp    %rdx,-0xd60(%rbp)
  404fcb:	0f 94 c0             	sete   %al
  404fce:	20 85 12 f3 ff ff    	and    %al,-0xcee(%rbp)
  404fd4:	48 8d 85 0c f3 ff ff 	lea    -0xcf4(%rbp),%rax
  404fdb:	0f b6 8d 0b f3 ff ff 	movzbl -0xcf5(%rbp),%ecx
  404fe2:	c4 e1 f9 6e f8       	vmovq  %rax,%xmm7
  404fe7:	48 8d 85 58 f3 ff ff 	lea    -0xca8(%rbp),%rax
  404fee:	48 c7 85 58 f3 ff ff 	movq   $0x0,-0xca8(%rbp)
  404ff5:	00 00 00 00 
  404ff9:	c4 e3 c1 22 f8 01    	vpinsrq $0x1,%rax,%xmm7,%xmm7
  404fff:	84 c9                	test   %cl,%cl
  405001:	75 09                	jne    40500c <main+0xfbc>
  405003:	80 bd 0c f3 ff ff 00 	cmpb   $0x0,-0xcf4(%rbp)
  40500a:	74 7e                	je     40508a <main+0x103a>
  40500c:	c5 fb 10 1d 44 b7 00 	vmovsd 0xb744(%rip),%xmm3        # 410758 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x138>
  405013:	00 
  405014:	c5 fb 10 35 14 b7 00 	vmovsd 0xb714(%rip),%xmm6        # 410730 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x110>
  40501b:	00 
  40501c:	c5 fa 10 15 4c b8 00 	vmovss 0xb84c(%rip),%xmm2        # 410870 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x250>
  405023:	00 
  405024:	c5 fa 10 0d 48 b8 00 	vmovss 0xb848(%rip),%xmm1        # 410874 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x254>
  40502b:	00 
  40502c:	c5 fa 10 2d 48 b8 00 	vmovss 0xb848(%rip),%xmm5        # 41087c <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x25c>
  405033:	00 
  405034:	c5 d9 57 e4          	vxorpd %xmm4,%xmm4,%xmm4
  405038:	31 d2                	xor    %edx,%edx
  40503a:	ff c2                	inc    %edx
  40503c:	84 c9                	test   %cl,%cl
  40503e:	0f 84 95 0b 00 00    	je     405bd9 <main+0x1b89>
  405044:	c5 f8 57 c0          	vxorps %xmm0,%xmm0,%xmm0
  405048:	c5 fa 2a c2          	vcvtsi2ss %edx,%xmm0,%xmm0
  40504c:	b8 c0 c6 2d 00       	mov    $0x2dc6c0,%eax
  405051:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  405058:	c4 e2 69 b9 c1       	vfmadd231ss %xmm1,%xmm2,%xmm0
  40505d:	ff c8                	dec    %eax
  40505f:	75 f7                	jne    405058 <main+0x1008>
  405061:	c5 fa 59 c5          	vmulss %xmm5,%xmm0,%xmm0
  405065:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  405069:	c5 db 58 e0          	vaddsd %xmm0,%xmm4,%xmm4
  40506d:	83 fa 0c             	cmp    $0xc,%edx
  405070:	75 c8                	jne    40503a <main+0xfea>
  405072:	c5 d1 57 ed          	vxorpd %xmm5,%xmm5,%xmm5
  405076:	c5 d3 2a 85 1c f3 ff 	vcvtsi2sdl -0xce4(%rbp),%xmm5,%xmm0
  40507d:	ff 
  40507e:	c5 fb 59 c4          	vmulsd %xmm4,%xmm0,%xmm0
  405082:	c5 fb 11 85 58 f3 ff 	vmovsd %xmm0,-0xca8(%rbp)
  405089:	ff 
  40508a:	48 8d 85 11 f3 ff ff 	lea    -0xcef(%rbp),%rax
  405091:	48 89 85 00 f6 ff ff 	mov    %rax,-0xa00(%rbp)
  405098:	48 8d 85 07 f3 ff ff 	lea    -0xcf9(%rbp),%rax
  40509f:	48 89 85 08 f6 ff ff 	mov    %rax,-0x9f8(%rbp)
  4050a6:	48 8d 85 48 f3 ff ff 	lea    -0xcb8(%rbp),%rax
  4050ad:	48 89 85 10 f6 ff ff 	mov    %rax,-0x9f0(%rbp)
  4050b4:	48 8d 85 04 f3 ff ff 	lea    -0xcfc(%rbp),%rax
  4050bb:	48 89 85 18 f6 ff ff 	mov    %rax,-0x9e8(%rbp)
  4050c2:	48 8d 85 28 f3 ff ff 	lea    -0xcd8(%rbp),%rax
  4050c9:	48 89 85 20 f6 ff ff 	mov    %rax,-0x9e0(%rbp)
  4050d0:	48 8d 85 30 f3 ff ff 	lea    -0xcd0(%rbp),%rax
  4050d7:	48 89 85 28 f6 ff ff 	mov    %rax,-0x9d8(%rbp)
  4050de:	48 8d 85 38 f3 ff ff 	lea    -0xcc8(%rbp),%rax
  4050e5:	48 89 85 30 f6 ff ff 	mov    %rax,-0x9d0(%rbp)
  4050ec:	48 8d 85 40 f3 ff ff 	lea    -0xcc0(%rbp),%rax
  4050f3:	48 89 85 38 f6 ff ff 	mov    %rax,-0x9c8(%rbp)
  4050fa:	48 8d 85 05 f3 ff ff 	lea    -0xcfb(%rbp),%rax
  405101:	48 89 85 40 f6 ff ff 	mov    %rax,-0x9c0(%rbp)
  405108:	48 8d 85 09 f3 ff ff 	lea    -0xcf7(%rbp),%rax
  40510f:	48 89 85 48 f6 ff ff 	mov    %rax,-0x9b8(%rbp)
  405116:	48 8d 85 0a f3 ff ff 	lea    -0xcf6(%rbp),%rax
  40511d:	48 89 85 50 f6 ff ff 	mov    %rax,-0x9b0(%rbp)
  405124:	48 8d 85 08 f3 ff ff 	lea    -0xcf8(%rbp),%rax
  40512b:	48 89 85 58 f6 ff ff 	mov    %rax,-0x9a8(%rbp)
  405132:	48 8d 85 50 f3 ff ff 	lea    -0xcb0(%rbp),%rax
  405139:	48 89 85 68 f6 ff ff 	mov    %rax,-0x998(%rbp)
  405140:	48 8d 85 20 f3 ff ff 	lea    -0xce0(%rbp),%rax
  405147:	48 89 85 70 f6 ff ff 	mov    %rax,-0x990(%rbp)
  40514e:	48 8d 85 b0 f3 ff ff 	lea    -0xc50(%rbp),%rax
  405155:	48 89 85 78 f6 ff ff 	mov    %rax,-0x988(%rbp)
  40515c:	48 8d 85 60 f3 ff ff 	lea    -0xca0(%rbp),%rax
  405163:	48 89 85 88 f6 ff ff 	mov    %rax,-0x978(%rbp)
  40516a:	48 8d 85 12 f3 ff ff 	lea    -0xcee(%rbp),%rax
  405171:	48 89 85 90 f6 ff ff 	mov    %rax,-0x970(%rbp)
  405178:	48 8d 85 68 f3 ff ff 	lea    -0xc98(%rbp),%rax
  40517f:	48 89 85 98 f6 ff ff 	mov    %rax,-0x968(%rbp)
  405186:	48 8d 85 06 f3 ff ff 	lea    -0xcfa(%rbp),%rax
  40518d:	48 89 85 a0 f6 ff ff 	mov    %rax,-0x960(%rbp)
  405194:	48 8d 85 18 f3 ff ff 	lea    -0xce8(%rbp),%rax
  40519b:	48 89 85 a8 f6 ff ff 	mov    %rax,-0x958(%rbp)
  4051a2:	48 8d 85 14 f3 ff ff 	lea    -0xcec(%rbp),%rax
  4051a9:	48 89 85 b0 f6 ff ff 	mov    %rax,-0x950(%rbp)
  4051b0:	48 8d 85 0d f3 ff ff 	lea    -0xcf3(%rbp),%rax
  4051b7:	48 89 85 b8 f6 ff ff 	mov    %rax,-0x948(%rbp)
  4051be:	48 8d 85 0e f3 ff ff 	lea    -0xcf2(%rbp),%rax
  4051c5:	48 89 85 c0 f6 ff ff 	mov    %rax,-0x940(%rbp)
  4051cc:	48 8d 85 0f f3 ff ff 	lea    -0xcf1(%rbp),%rax
  4051d3:	48 89 85 c8 f6 ff ff 	mov    %rax,-0x938(%rbp)
  4051da:	48 8d 85 10 f3 ff ff 	lea    -0xcf0(%rbp),%rax
  4051e1:	48 89 85 d0 f6 ff ff 	mov    %rax,-0x930(%rbp)
  4051e8:	48 8d bd d0 f3 ff ff 	lea    -0xc30(%rbp),%rdi
  4051ef:	48 8d 85 0b f3 ff ff 	lea    -0xcf5(%rbp),%rax
  4051f6:	48 c7 85 60 f3 ff ff 	movq   $0x0,-0xca0(%rbp)
  4051fd:	00 00 00 00 
  405201:	48 c7 85 68 f3 ff ff 	movq   $0x0,-0xc98(%rbp)
  405208:	00 00 00 00 
  40520c:	4c 89 a5 60 f6 ff ff 	mov    %r12,-0x9a0(%rbp)
  405213:	48 89 9d 80 f6 ff ff 	mov    %rbx,-0x980(%rbp)
  40521a:	48 89 85 d8 f6 ff ff 	mov    %rax,-0x928(%rbp)
  405221:	4c 89 b5 f0 f6 ff ff 	mov    %r14,-0x910(%rbp)
  405228:	c5 f9 7f bd e0 f6 ff 	vmovdqa %xmm7,-0x920(%rbp)
  40522f:	ff 
  405230:	e8 bb 8b 00 00       	callq  40ddf0 <_ZN11PerfControlC1Ev>
  405235:	83 bd d0 f3 ff ff 00 	cmpl   $0x0,-0xc30(%rbp)
  40523c:	0f 89 8f 0e 00 00    	jns    4060d1 <main+0x2081>
  405242:	80 bd 07 f3 ff ff 00 	cmpb   $0x0,-0xcf9(%rbp)
  405249:	0f 84 98 0e 00 00    	je     4060e7 <main+0x2097>
  40524f:	80 bd 11 f3 ff ff 00 	cmpb   $0x0,-0xcef(%rbp)
  405256:	be 9b 00 41 00       	mov    $0x41009b,%esi
  40525b:	0f 85 a9 00 00 00    	jne    40530a <main+0x12ba>
  405261:	80 bd 04 f3 ff ff 00 	cmpb   $0x0,-0xcfc(%rbp)
  405268:	be ac 00 41 00       	mov    $0x4100ac,%esi
  40526d:	0f 85 97 00 00 00    	jne    40530a <main+0x12ba>
  405273:	80 bd 05 f3 ff ff 00 	cmpb   $0x0,-0xcfb(%rbp)
  40527a:	be b9 00 41 00       	mov    $0x4100b9,%esi
  40527f:	0f 85 85 00 00 00    	jne    40530a <main+0x12ba>
  405285:	80 bd 09 f3 ff ff 00 	cmpb   $0x0,-0xcf7(%rbp)
  40528c:	be c9 00 41 00       	mov    $0x4100c9,%esi
  405291:	75 77                	jne    40530a <main+0x12ba>
  405293:	80 bd 0a f3 ff ff 00 	cmpb   $0x0,-0xcf6(%rbp)
  40529a:	be d5 00 41 00       	mov    $0x4100d5,%esi
  40529f:	75 69                	jne    40530a <main+0x12ba>
  4052a1:	80 bd 08 f3 ff ff 00 	cmpb   $0x0,-0xcf8(%rbp)
  4052a8:	be e4 00 41 00       	mov    $0x4100e4,%esi
  4052ad:	75 5b                	jne    40530a <main+0x12ba>
  4052af:	80 bd 06 f3 ff ff 00 	cmpb   $0x0,-0xcfa(%rbp)
  4052b6:	be f0 00 41 00       	mov    $0x4100f0,%esi
  4052bb:	75 4d                	jne    40530a <main+0x12ba>
  4052bd:	80 bd 07 f3 ff ff 00 	cmpb   $0x0,-0xcf9(%rbp)
  4052c4:	be ff 00 41 00       	mov    $0x4100ff,%esi
  4052c9:	75 3f                	jne    40530a <main+0x12ba>
  4052cb:	80 bd 0d f3 ff ff 00 	cmpb   $0x0,-0xcf3(%rbp)
  4052d2:	be 12 01 41 00       	mov    $0x410112,%esi
  4052d7:	75 31                	jne    40530a <main+0x12ba>
  4052d9:	80 bd 0e f3 ff ff 00 	cmpb   $0x0,-0xcf2(%rbp)
  4052e0:	be 0d 01 41 00       	mov    $0x41010d,%esi
  4052e5:	75 23                	jne    40530a <main+0x12ba>
  4052e7:	80 bd 0f f3 ff ff 00 	cmpb   $0x0,-0xcf1(%rbp)
  4052ee:	be 1b 01 41 00       	mov    $0x41011b,%esi
  4052f3:	75 15                	jne    40530a <main+0x12ba>
  4052f5:	80 bd 10 f3 ff ff 00 	cmpb   $0x0,-0xcf0(%rbp)
  4052fc:	be 25 01 41 00       	mov    $0x410125,%esi
  405301:	b8 a0 00 41 00       	mov    $0x4100a0,%eax
  405306:	48 0f 44 f0          	cmove  %rax,%rsi
  40530a:	48 8d bd 10 f4 ff ff 	lea    -0xbf0(%rbp),%rdi
  405311:	e8 2a 5e 00 00       	callq  40b140 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  405316:	44 0a ad c8 f2 ff ff 	or     -0xd38(%rbp),%r13b
  40531d:	44 88 ad b3 f2 ff ff 	mov    %r13b,-0xd4d(%rbp)
  405324:	be 05 02 41 00       	mov    $0x410205,%esi
  405329:	75 5e                	jne    405389 <main+0x1339>
  40532b:	80 bd 07 f3 ff ff 00 	cmpb   $0x0,-0xcf9(%rbp)
  405332:	75 55                	jne    405389 <main+0x1339>
  405334:	80 bd 08 f3 ff ff 00 	cmpb   $0x0,-0xcf8(%rbp)
  40533b:	75 4c                	jne    405389 <main+0x1339>
  40533d:	80 bd 11 f3 ff ff 00 	cmpb   $0x0,-0xcef(%rbp)
  405344:	75 43                	jne    405389 <main+0x1339>
  405346:	80 bd 0d f3 ff ff 00 	cmpb   $0x0,-0xcf3(%rbp)
  40534d:	be f9 01 41 00       	mov    $0x4101f9,%esi
  405352:	75 35                	jne    405389 <main+0x1339>
  405354:	80 bd 10 f3 ff ff 00 	cmpb   $0x0,-0xcf0(%rbp)
  40535b:	75 2c                	jne    405389 <main+0x1339>
  40535d:	80 bd 0e f3 ff ff 00 	cmpb   $0x0,-0xcf2(%rbp)
  405364:	be 40 01 41 00       	mov    $0x410140,%esi
  405369:	75 1e                	jne    405389 <main+0x1339>
  40536b:	80 bd 0f f3 ff ff 00 	cmpb   $0x0,-0xcf1(%rbp)
  405372:	75 15                	jne    405389 <main+0x1339>
  405374:	80 bd 0b f3 ff ff 00 	cmpb   $0x0,-0xcf5(%rbp)
  40537b:	be 36 01 41 00       	mov    $0x410136,%esi
  405380:	b8 3b 01 41 00       	mov    $0x41013b,%eax
  405385:	48 0f 44 f0          	cmove  %rax,%rsi
  405389:	48 8d bd 30 f4 ff ff 	lea    -0xbd0(%rbp),%rdi
  405390:	e8 ab 5d 00 00       	callq  40b140 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  405395:	0f b6 9d 0d f3 ff ff 	movzbl -0xcf3(%rbp),%ebx
  40539c:	84 db                	test   %bl,%bl
  40539e:	0f 85 64 0d 00 00    	jne    406108 <main+0x20b8>
  4053a4:	80 bd 0e f3 ff ff 00 	cmpb   $0x0,-0xcf2(%rbp)
  4053ab:	0f 85 6d 0d 00 00    	jne    40611e <main+0x20ce>
  4053b1:	80 bd 0f f3 ff ff 00 	cmpb   $0x0,-0xcf1(%rbp)
  4053b8:	0f 85 76 0d 00 00    	jne    406134 <main+0x20e4>
  4053be:	0f b6 9d 10 f3 ff ff 	movzbl -0xcf0(%rbp),%ebx
  4053c5:	84 db                	test   %bl,%bl
  4053c7:	0f 85 a8 0d 00 00    	jne    406175 <main+0x2125>
  4053cd:	80 bd 05 f3 ff ff 00 	cmpb   $0x0,-0xcfb(%rbp)
  4053d4:	0f 85 70 0d 00 00    	jne    40614a <main+0x20fa>
  4053da:	80 bd 0a f3 ff ff 00 	cmpb   $0x0,-0xcf6(%rbp)
  4053e1:	0f 85 63 0d 00 00    	jne    40614a <main+0x20fa>
  4053e7:	80 bd 11 f3 ff ff 00 	cmpb   $0x0,-0xcef(%rbp)
  4053ee:	0f 85 a7 0e 00 00    	jne    40629b <main+0x224b>
  4053f4:	0f b6 9d 08 f3 ff ff 	movzbl -0xcf8(%rbp),%ebx
  4053fb:	84 db                	test   %bl,%bl
  4053fd:	0f 84 65 0e 00 00    	je     406268 <main+0x2218>
  405403:	48 83 bd 20 f3 ff ff 	cmpq   $0x0,-0xce0(%rbp)
  40540a:	00 
  40540b:	be b8 04 41 00       	mov    $0x4104b8,%esi
  405410:	b8 e8 04 41 00       	mov    $0x4104e8,%eax
  405415:	48 0f 44 f0          	cmove  %rax,%rsi
  405419:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  405420:	e8 1b 5d 00 00       	callq  40b140 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  405425:	0f b6 9d b3 f2 ff ff 	movzbl -0xd4d(%rbp),%ebx
  40542c:	84 db                	test   %bl,%bl
  40542e:	75 1d                	jne    40544d <main+0x13fd>
  405430:	0f b6 9d 06 f3 ff ff 	movzbl -0xcfa(%rbp),%ebx
  405437:	84 db                	test   %bl,%bl
  405439:	75 12                	jne    40544d <main+0x13fd>
  40543b:	0f b6 9d 07 f3 ff ff 	movzbl -0xcf9(%rbp),%ebx
  405442:	84 db                	test   %bl,%bl
  405444:	75 07                	jne    40544d <main+0x13fd>
  405446:	0f b6 9d 08 f3 ff ff 	movzbl -0xcf8(%rbp),%ebx
  40544d:	48 8b 05 2c de 00 00 	mov    0xde2c(%rip),%rax        # 413280 <_ZSt4cout@@GLIBCXX_3.4>
  405454:	ba 0e 00 00 00       	mov    $0xe,%edx
  405459:	48 8b 40 e8          	mov    -0x18(%rax),%rax
  40545d:	be 93 02 41 00       	mov    $0x410293,%esi
  405462:	bf 80 32 41 00       	mov    $0x413280,%edi
  405467:	48 c7 80 88 32 41 00 	movq   $0xf,0x413288(%rax)
  40546e:	0f 00 00 00 
  405472:	e8 89 de ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405477:	48 8b 95 18 f4 ff ff 	mov    -0xbe8(%rbp),%rdx
  40547e:	48 8b b5 10 f4 ff ff 	mov    -0xbf0(%rbp),%rsi
  405485:	bf 80 32 41 00       	mov    $0x413280,%edi
  40548a:	e8 71 de ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  40548f:	ba 0c 00 00 00       	mov    $0xc,%edx
  405494:	be a2 02 41 00       	mov    $0x4102a2,%esi
  405499:	48 89 c7             	mov    %rax,%rdi
  40549c:	49 89 c4             	mov    %rax,%r12
  40549f:	e8 5c de ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4054a4:	48 8b 95 f8 f3 ff ff 	mov    -0xc08(%rbp),%rdx
  4054ab:	48 8b b5 f0 f3 ff ff 	mov    -0xc10(%rbp),%rsi
  4054b2:	4c 89 e7             	mov    %r12,%rdi
  4054b5:	e8 46 de ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4054ba:	ba 0b 00 00 00       	mov    $0xb,%edx
  4054bf:	be af 02 41 00       	mov    $0x4102af,%esi
  4054c4:	48 89 c7             	mov    %rax,%rdi
  4054c7:	49 89 c4             	mov    %rax,%r12
  4054ca:	e8 31 de ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4054cf:	48 8b 95 38 f4 ff ff 	mov    -0xbc8(%rbp),%rdx
  4054d6:	48 8b b5 30 f4 ff ff 	mov    -0xbd0(%rbp),%rsi
  4054dd:	4c 89 e7             	mov    %r12,%rdi
  4054e0:	e8 1b de ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4054e5:	ba 14 00 00 00       	mov    $0x14,%edx
  4054ea:	be bb 02 41 00       	mov    $0x4102bb,%esi
  4054ef:	48 89 c7             	mov    %rax,%rdi
  4054f2:	49 89 c4             	mov    %rax,%r12
  4054f5:	e8 06 de ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4054fa:	48 8b 95 58 f4 ff ff 	mov    -0xba8(%rbp),%rdx
  405501:	48 8b b5 50 f4 ff ff 	mov    -0xbb0(%rbp),%rsi
  405508:	4c 89 e7             	mov    %r12,%rdi
  40550b:	e8 f0 dd ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405510:	ba 0c 00 00 00       	mov    $0xc,%edx
  405515:	be d0 02 41 00       	mov    $0x4102d0,%esi
  40551a:	48 89 c7             	mov    %rax,%rdi
  40551d:	49 89 c4             	mov    %rax,%r12
  405520:	e8 db dd ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405525:	8b b5 1c f3 ff ff    	mov    -0xce4(%rbp),%esi
  40552b:	4c 89 e7             	mov    %r12,%rdi
  40552e:	e8 2d df ff ff       	callq  403460 <_ZNSolsEi@plt>
  405533:	ba 15 00 00 00       	mov    $0x15,%edx
  405538:	be dd 02 41 00       	mov    $0x4102dd,%esi
  40553d:	48 89 c7             	mov    %rax,%rdi
  405540:	49 89 c4             	mov    %rax,%r12
  405543:	e8 b8 dd ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405548:	31 f6                	xor    %esi,%esi
  40554a:	84 db                	test   %bl,%bl
  40554c:	48 0f 45 b5 c0 f2 ff 	cmovne -0xd40(%rbp),%rsi
  405553:	ff 
  405554:	4c 89 e7             	mov    %r12,%rdi
  405557:	e8 94 dc ff ff       	callq  4031f0 <_ZNSo9_M_insertImEERSoT_@plt>
  40555c:	ba 14 00 00 00       	mov    $0x14,%edx
  405561:	be f3 02 41 00       	mov    $0x4102f3,%esi
  405566:	48 89 c7             	mov    %rax,%rdi
  405569:	49 89 c4             	mov    %rax,%r12
  40556c:	e8 8f dd ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405571:	48 8b b5 50 f3 ff ff 	mov    -0xcb0(%rbp),%rsi
  405578:	4c 89 e7             	mov    %r12,%rdi
  40557b:	e8 70 dc ff ff       	callq  4031f0 <_ZNSo9_M_insertImEERSoT_@plt>
  405580:	ba 14 00 00 00       	mov    $0x14,%edx
  405585:	be 08 03 41 00       	mov    $0x410308,%esi
  40558a:	48 89 c7             	mov    %rax,%rdi
  40558d:	49 89 c4             	mov    %rax,%r12
  405590:	e8 6b dd ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405595:	48 8b b5 20 f3 ff ff 	mov    -0xce0(%rbp),%rsi
  40559c:	4c 89 e7             	mov    %r12,%rdi
  40559f:	e8 4c dc ff ff       	callq  4031f0 <_ZNSo9_M_insertImEERSoT_@plt>
  4055a4:	ba 0d 00 00 00       	mov    $0xd,%edx
  4055a9:	be 1d 03 41 00       	mov    $0x41031d,%esi
  4055ae:	48 89 c7             	mov    %rax,%rdi
  4055b1:	49 89 c4             	mov    %rax,%r12
  4055b4:	e8 47 dd ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4055b9:	0f b6 b5 cf f2 ff ff 	movzbl -0xd31(%rbp),%esi
  4055c0:	4c 89 e7             	mov    %r12,%rdi
  4055c3:	e8 98 de ff ff       	callq  403460 <_ZNSolsEi@plt>
  4055c8:	ba 05 00 00 00       	mov    $0x5,%edx
  4055cd:	be 2b 03 41 00       	mov    $0x41032b,%esi
  4055d2:	48 89 c7             	mov    %rax,%rdi
  4055d5:	49 89 c4             	mov    %rax,%r12
  4055d8:	e8 23 dd ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4055dd:	8b b5 14 f3 ff ff    	mov    -0xcec(%rbp),%esi
  4055e3:	4c 89 e7             	mov    %r12,%rdi
  4055e6:	e8 75 de ff ff       	callq  403460 <_ZNSolsEi@plt>
  4055eb:	ba 0a 00 00 00       	mov    $0xa,%edx
  4055f0:	be 31 03 41 00       	mov    $0x410331,%esi
  4055f5:	48 89 c7             	mov    %rax,%rdi
  4055f8:	49 89 c4             	mov    %rax,%r12
  4055fb:	e8 00 dd ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405600:	80 bd 06 f3 ff ff 00 	cmpb   $0x0,-0xcfa(%rbp)
  405607:	75 0b                	jne    405614 <main+0x15c4>
  405609:	31 f6                	xor    %esi,%esi
  40560b:	80 bd 10 f3 ff ff 00 	cmpb   $0x0,-0xcf0(%rbp)
  405612:	74 06                	je     40561a <main+0x15ca>
  405614:	8b b5 18 f3 ff ff    	mov    -0xce8(%rbp),%esi
  40561a:	4c 89 e7             	mov    %r12,%rdi
  40561d:	e8 3e de ff ff       	callq  403460 <_ZNSolsEi@plt>
  405622:	ba 0c 00 00 00       	mov    $0xc,%edx
  405627:	be 3c 03 41 00       	mov    $0x41033c,%esi
  40562c:	48 89 c7             	mov    %rax,%rdi
  40562f:	49 89 c4             	mov    %rax,%r12
  405632:	e8 c9 dc ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405637:	48 8d 85 00 f5 ff ff 	lea    -0xb00(%rbp),%rax
  40563e:	4c 89 fe             	mov    %r15,%rsi
  405641:	48 89 c7             	mov    %rax,%rdi
  405644:	48 89 85 e0 f2 ff ff 	mov    %rax,-0xd20(%rbp)
  40564b:	e8 b0 8b 00 00       	callq  40e200 <_ZNK8Counters4readEv>
  405650:	80 bd 00 f5 ff ff 00 	cmpb   $0x0,-0xb00(%rbp)
  405657:	be 6f 01 41 00       	mov    $0x41016f,%esi
  40565c:	b8 74 01 41 00       	mov    $0x410174,%eax
  405661:	48 0f 44 f0          	cmove  %rax,%rsi
  405665:	4c 89 e7             	mov    %r12,%rdi
  405668:	e8 43 dc ff ff       	callq  4032b0 <_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@plt>
  40566d:	48 89 c7             	mov    %rax,%rdi
  405670:	be 49 03 41 00       	mov    $0x410349,%esi
  405675:	e8 36 dc ff ff       	callq  4032b0 <_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@plt>
  40567a:	c7 85 e8 f2 ff ff 00 	movl   $0x0,-0xd18(%rbp)
  405681:	00 00 00 
  405684:	c5 fb 10 85 b8 f2 ff 	vmovsd -0xd48(%rbp),%xmm0
  40568b:	ff 
  40568c:	8b bd e8 f2 ff ff    	mov    -0xd18(%rbp),%edi
  405692:	e8 49 5d 00 00       	callq  40b3e0 <_Z6windowid>
  405697:	c5 fb 10 2d 21 b1 00 	vmovsd 0xb121(%rip),%xmm5        # 4107c0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1a0>
  40569e:	00 
  40569f:	48 89 85 d0 f2 ff ff 	mov    %rax,-0xd30(%rbp)
  4056a6:	c5 d3 59 85 b8 f2 ff 	vmulsd -0xd48(%rbp),%xmm5,%xmm0
  4056ad:	ff 
  4056ae:	4c 89 fe             	mov    %r15,%rsi
  4056b1:	62 f1 ff 08 78 d8    	vcvttsd2usi %xmm0,%rbx
  4056b7:	48 01 c3             	add    %rax,%rbx
  4056ba:	48 8d 85 b0 f4 ff ff 	lea    -0xb50(%rbp),%rax
  4056c1:	48 89 c7             	mov    %rax,%rdi
  4056c4:	48 89 85 a8 f2 ff ff 	mov    %rax,-0xd58(%rbp)
  4056cb:	e8 30 8b 00 00       	callq  40e200 <_ZNK8Counters4readEv>
  4056d0:	48 8b b5 e0 f2 ff ff 	mov    -0xd20(%rbp),%rsi
  4056d7:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  4056db:	bf 01 00 00 00       	mov    $0x1,%edi
  4056e0:	c5 f9 7f 85 00 f5 ff 	vmovdqa %xmm0,-0xb00(%rbp)
  4056e7:	ff 
  4056e8:	e8 b3 db ff ff       	callq  4032a0 <clock_gettime@plt>
  4056ed:	48 69 85 00 f5 ff ff 	imul   $0x3b9aca00,-0xb00(%rbp),%rax
  4056f4:	00 ca 9a 3b 
  4056f8:	48 c7 85 f0 f2 ff ff 	movq   $0x0,-0xd10(%rbp)
  4056ff:	00 00 00 00 
  405703:	45 31 ed             	xor    %r13d,%r13d
  405706:	48 03 85 08 f5 ff ff 	add    -0xaf8(%rbp),%rax
  40570d:	48 89 85 d8 f2 ff ff 	mov    %rax,-0xd28(%rbp)
  405714:	45 31 e4             	xor    %r12d,%r12d
  405717:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40571e:	00 00 
  405720:	48 89 de             	mov    %rbx,%rsi
  405723:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  40572a:	e8 b1 4e 00 00       	callq  40a5e0 <_ZZ4mainENKUlmE_clEm>
  40572f:	48 8b b5 e0 f2 ff ff 	mov    -0xd20(%rbp),%rsi
  405736:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40573a:	bf 01 00 00 00       	mov    $0x1,%edi
  40573f:	48 ff 85 f0 f2 ff ff 	incq   -0xd10(%rbp)
  405746:	49 01 c4             	add    %rax,%r12
  405749:	4c 03 ad 68 f3 ff ff 	add    -0xc98(%rbp),%r13
  405750:	c5 f9 7f 85 00 f5 ff 	vmovdqa %xmm0,-0xb00(%rbp)
  405757:	ff 
  405758:	e8 43 db ff ff       	callq  4032a0 <clock_gettime@plt>
  40575d:	48 69 85 00 f5 ff ff 	imul   $0x3b9aca00,-0xb00(%rbp),%rax
  405764:	00 ca 9a 3b 
  405768:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40576c:	48 03 85 08 f5 ff ff 	add    -0xaf8(%rbp),%rax
  405773:	48 39 c3             	cmp    %rax,%rbx
  405776:	77 a8                	ja     405720 <main+0x16d0>
  405778:	4c 8b b5 e0 f2 ff ff 	mov    -0xd20(%rbp),%r14
  40577f:	bf 01 00 00 00       	mov    $0x1,%edi
  405784:	4c 89 f6             	mov    %r14,%rsi
  405787:	c5 f9 7f 85 00 f5 ff 	vmovdqa %xmm0,-0xb00(%rbp)
  40578e:	ff 
  40578f:	e8 0c db ff ff       	callq  4032a0 <clock_gettime@plt>
  405794:	48 69 9d 00 f5 ff ff 	imul   $0x3b9aca00,-0xb00(%rbp),%rbx
  40579b:	00 ca 9a 3b 
  40579f:	4c 89 fe             	mov    %r15,%rsi
  4057a2:	4c 89 f7             	mov    %r14,%rdi
  4057a5:	48 03 9d 08 f5 ff ff 	add    -0xaf8(%rbp),%rbx
  4057ac:	e8 4f 8a 00 00       	callq  40e200 <_ZNK8Counters4readEv>
  4057b1:	0f b6 85 00 f5 ff ff 	movzbl -0xb00(%rbp),%eax
  4057b8:	c5 d1 57 ed          	vxorpd %xmm5,%xmm5,%xmm5
  4057bc:	88 85 cf f2 ff ff    	mov    %al,-0xd31(%rbp)
  4057c2:	48 89 d8             	mov    %rbx,%rax
  4057c5:	48 2b 85 d8 f2 ff ff 	sub    -0xd28(%rbp),%rax
  4057cc:	62 f1 d7 08 7b c0    	vcvtusi2sd %rax,%xmm5,%xmm0
  4057d2:	83 bd e8 f2 ff ff 00 	cmpl   $0x0,-0xd18(%rbp)
  4057d9:	c5 fb 59 2d 97 af 00 	vmulsd 0xaf97(%rip),%xmm0,%xmm5        # 410778 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x158>
  4057e0:	00 
  4057e1:	c4 c1 f9 7e ee       	vmovq  %xmm5,%r14
  4057e6:	74 1d                	je     405805 <main+0x17b5>
  4057e8:	ba 01 00 00 00       	mov    $0x1,%edx
  4057ed:	48 8d b5 13 f3 ff ff 	lea    -0xced(%rbp),%rsi
  4057f4:	bf 80 32 41 00       	mov    $0x413280,%edi
  4057f9:	c6 85 13 f3 ff ff 2c 	movb   $0x2c,-0xced(%rbp)
  405800:	e8 fb da ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405805:	ba 13 00 00 00       	mov    $0x13,%edx
  40580a:	be 5f 03 41 00       	mov    $0x41035f,%esi
  40580f:	bf 80 32 41 00       	mov    $0x413280,%edi
  405814:	e8 e7 da ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405819:	c4 c1 f9 6e c6       	vmovq  %r14,%xmm0
  40581e:	bf 80 32 41 00       	mov    $0x413280,%edi
  405823:	e8 e8 db ff ff       	callq  403410 <_ZNSo9_M_insertIdEERSoT_@plt>
  405828:	ba 0c 00 00 00       	mov    $0xc,%edx
  40582d:	be 73 03 41 00       	mov    $0x410373,%esi
  405832:	48 89 c7             	mov    %rax,%rdi
  405835:	49 89 c6             	mov    %rax,%r14
  405838:	e8 c3 da ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  40583d:	48 8b b5 d8 f2 ff ff 	mov    -0xd28(%rbp),%rsi
  405844:	4c 89 f7             	mov    %r14,%rdi
  405847:	e8 a4 d9 ff ff       	callq  4031f0 <_ZNSo9_M_insertImEERSoT_@plt>
  40584c:	ba 0a 00 00 00       	mov    $0xa,%edx
  405851:	be 80 03 41 00       	mov    $0x410380,%esi
  405856:	48 89 c7             	mov    %rax,%rdi
  405859:	49 89 c6             	mov    %rax,%r14
  40585c:	e8 9f da ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405861:	48 89 de             	mov    %rbx,%rsi
  405864:	4c 89 f7             	mov    %r14,%rdi
  405867:	e8 84 d9 ff ff       	callq  4031f0 <_ZNSo9_M_insertImEERSoT_@plt>
  40586c:	ba 14 00 00 00       	mov    $0x14,%edx
  405871:	be 8b 03 41 00       	mov    $0x41038b,%esi
  405876:	48 89 c7             	mov    %rax,%rdi
  405879:	49 89 c6             	mov    %rax,%r14
  40587c:	e8 7f da ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405881:	48 8b b5 d0 f2 ff ff 	mov    -0xd30(%rbp),%rsi
  405888:	4c 89 f7             	mov    %r14,%rdi
  40588b:	e8 60 d9 ff ff       	callq  4031f0 <_ZNSo9_M_insertImEERSoT_@plt>
  405890:	ba 0e 00 00 00       	mov    $0xe,%edx
  405895:	be a0 03 41 00       	mov    $0x4103a0,%esi
  40589a:	48 89 c7             	mov    %rax,%rdi
  40589d:	49 89 c6             	mov    %rax,%r14
  4058a0:	e8 5b da ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4058a5:	31 f6                	xor    %esi,%esi
  4058a7:	80 bd 07 f3 ff ff 00 	cmpb   $0x0,-0xcf9(%rbp)
  4058ae:	75 0b                	jne    4058bb <main+0x186b>
  4058b0:	80 bd 08 f3 ff ff 00 	cmpb   $0x0,-0xcf8(%rbp)
  4058b7:	49 0f 44 f4          	cmove  %r12,%rsi
  4058bb:	4c 89 f7             	mov    %r14,%rdi
  4058be:	e8 2d d9 ff ff       	callq  4031f0 <_ZNSo9_M_insertImEERSoT_@plt>
  4058c3:	ba 11 00 00 00       	mov    $0x11,%edx
  4058c8:	be af 03 41 00       	mov    $0x4103af,%esi
  4058cd:	48 89 c7             	mov    %rax,%rdi
  4058d0:	49 89 c6             	mov    %rax,%r14
  4058d3:	e8 28 da ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  4058d8:	80 bd 08 f3 ff ff 00 	cmpb   $0x0,-0xcf8(%rbp)
  4058df:	75 24                	jne    405905 <main+0x18b5>
  4058e1:	80 bd b3 f2 ff ff 00 	cmpb   $0x0,-0xd4d(%rbp)
  4058e8:	75 0c                	jne    4058f6 <main+0x18a6>
  4058ea:	45 31 ed             	xor    %r13d,%r13d
  4058ed:	80 bd 06 f3 ff ff 00 	cmpb   $0x0,-0xcfa(%rbp)
  4058f4:	74 0f                	je     405905 <main+0x18b5>
  4058f6:	4c 8b ad f0 f2 ff ff 	mov    -0xd10(%rbp),%r13
  4058fd:	4c 0f af ad c0 f2 ff 	imul   -0xd40(%rbp),%r13
  405904:	ff 
  405905:	4c 89 ee             	mov    %r13,%rsi
  405908:	4c 89 f7             	mov    %r14,%rdi
  40590b:	e8 e0 d8 ff ff       	callq  4031f0 <_ZNSo9_M_insertImEERSoT_@plt>
  405910:	ba 09 00 00 00       	mov    $0x9,%edx
  405915:	be c1 03 41 00       	mov    $0x4103c1,%esi
  40591a:	48 89 c7             	mov    %rax,%rdi
  40591d:	49 89 c5             	mov    %rax,%r13
  405920:	e8 db d9 ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405925:	31 c0                	xor    %eax,%eax
  405927:	80 bd 07 f3 ff ff 00 	cmpb   $0x0,-0xcf9(%rbp)
  40592e:	4c 0f 44 e0          	cmove  %rax,%r12
  405932:	4c 89 ef             	mov    %r13,%rdi
  405935:	4c 89 e6             	mov    %r12,%rsi
  405938:	e8 b3 d8 ff ff       	callq  4031f0 <_ZNSo9_M_insertImEERSoT_@plt>
  40593d:	80 bd b0 f4 ff ff 00 	cmpb   $0x0,-0xb50(%rbp)
  405944:	74 0d                	je     405953 <main+0x1903>
  405946:	80 bd cf f2 ff ff 00 	cmpb   $0x0,-0xd31(%rbp)
  40594d:	0f 85 b4 02 00 00    	jne    405c07 <main+0x1bb7>
  405953:	ba 01 00 00 00       	mov    $0x1,%edx
  405958:	48 8d b5 70 f4 ff ff 	lea    -0xb90(%rbp),%rsi
  40595f:	bf 80 32 41 00       	mov    $0x413280,%edi
  405964:	c6 85 70 f4 ff ff 7d 	movb   $0x7d,-0xb90(%rbp)
  40596b:	e8 90 d9 ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405970:	ff 85 e8 f2 ff ff    	incl   -0xd18(%rbp)
  405976:	8b 85 e8 f2 ff ff    	mov    -0xd18(%rbp),%eax
  40597c:	3b 85 b4 f2 ff ff    	cmp    -0xd4c(%rbp),%eax
  405982:	0f 8c fc fc ff ff    	jl     405684 <main+0x1634>
  405988:	83 bd d0 f3 ff ff 00 	cmpl   $0x0,-0xc30(%rbp)
  40598f:	78 7c                	js     405a0d <main+0x19bd>
  405991:	48 8b 9d e0 f2 ff ff 	mov    -0xd20(%rbp),%rbx
  405998:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40599c:	48 89 de             	mov    %rbx,%rsi
  40599f:	bf 01 00 00 00       	mov    $0x1,%edi
  4059a4:	c5 f9 7f 85 00 f5 ff 	vmovdqa %xmm0,-0xb00(%rbp)
  4059ab:	ff 
  4059ac:	e8 ef d8 ff ff       	callq  4032a0 <clock_gettime@plt>
  4059b1:	48 69 85 00 f5 ff ff 	imul   $0x3b9aca00,-0xb00(%rbp),%rax
  4059b8:	00 ca 9a 3b 
  4059bc:	be 49 04 41 00       	mov    $0x410449,%esi
  4059c1:	48 8d bd d0 f3 ff ff 	lea    -0xc30(%rbp),%rdi
  4059c8:	48 03 85 08 f5 ff ff 	add    -0xaf8(%rbp),%rax
  4059cf:	48 89 85 d8 f3 ff ff 	mov    %rax,-0xc28(%rbp)
  4059d6:	e8 55 83 00 00       	callq  40dd30 <_ZN11PerfControl4sendEPKc>
  4059db:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  4059df:	48 89 de             	mov    %rbx,%rsi
  4059e2:	bf 01 00 00 00       	mov    $0x1,%edi
  4059e7:	c5 f9 7f 85 00 f5 ff 	vmovdqa %xmm0,-0xb00(%rbp)
  4059ee:	ff 
  4059ef:	e8 ac d8 ff ff       	callq  4032a0 <clock_gettime@plt>
  4059f4:	48 69 85 00 f5 ff ff 	imul   $0x3b9aca00,-0xb00(%rbp),%rax
  4059fb:	00 ca 9a 3b 
  4059ff:	48 03 85 08 f5 ff ff 	add    -0xaf8(%rbp),%rax
  405a06:	48 89 85 e0 f3 ff ff 	mov    %rax,-0xc20(%rbp)
  405a0d:	80 bd c8 f2 ff ff 00 	cmpb   $0x0,-0xd38(%rbp)
  405a14:	0f b6 9d 06 f3 ff ff 	movzbl -0xcfa(%rbp),%ebx
  405a1b:	75 11                	jne    405a2e <main+0x19de>
  405a1d:	80 bd b3 f2 ff ff 00 	cmpb   $0x0,-0xd4d(%rbp)
  405a24:	75 08                	jne    405a2e <main+0x19de>
  405a26:	84 db                	test   %bl,%bl
  405a28:	0f 84 86 03 00 00    	je     405db4 <main+0x1d64>
  405a2e:	48 8b 8d 28 f3 ff ff 	mov    -0xcd8(%rbp),%rcx
  405a35:	b8 01 00 00 00       	mov    $0x1,%eax
  405a3a:	48 89 ca             	mov    %rcx,%rdx
  405a3d:	48 c1 ea 0a          	shr    $0xa,%rdx
  405a41:	48 0f 44 d0          	cmove  %rax,%rdx
  405a45:	4c 8b 85 38 f3 ff ff 	mov    -0xcc8(%rbp),%r8
  405a4c:	8b b5 14 f3 ff ff    	mov    -0xcec(%rbp),%esi
  405a52:	4c 8b 8d 40 f3 ff ff 	mov    -0xcc0(%rbp),%r9
  405a59:	48 8b bd 30 f3 ff ff 	mov    -0xcd0(%rbp),%rdi
  405a60:	44 0f b6 9d 12 f3 ff 	movzbl -0xcee(%rbp),%r11d
  405a67:	ff 
  405a68:	c5 fb 10 2d f0 ac 00 	vmovsd 0xacf0(%rip),%xmm5        # 410760 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x140>
  405a6f:	00 
  405a70:	c5 fb 10 25 e0 ac 00 	vmovsd 0xace0(%rip),%xmm4        # 410758 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x138>
  405a77:	00 
  405a78:	c5 7b 10 05 80 ac 00 	vmovsd 0xac80(%rip),%xmm8        # 410700 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  405a7f:	00 
  405a80:	c5 fa 7e 1d f8 ad 00 	vmovq  0xadf8(%rip),%xmm3        # 410880 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x260>
  405a87:	00 
  405a88:	c5 fb 10 35 e0 ac 00 	vmovsd 0xace0(%rip),%xmm6        # 410770 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x150>
  405a8f:	00 
  405a90:	c5 fb 10 3d 30 ad 00 	vmovsd 0xad30(%rip),%xmm7        # 4107c8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1a8>
  405a97:	00 
  405a98:	44 0f b6 a5 c8 f2 ff 	movzbl -0xd38(%rbp),%r12d
  405a9f:	ff 
  405aa0:	45 31 d2             	xor    %r10d,%r10d
  405aa3:	31 c0                	xor    %eax,%eax
  405aa5:	eb 44                	jmp    405aeb <main+0x1a9b>
  405aa7:	c4 c2 b9 b9 04 c1    	vfmadd231sd (%r9,%rax,8),%xmm8,%xmm0
  405aad:	c5 fb 10 0c c7       	vmovsd (%rdi,%rax,8),%xmm1
  405ab2:	45 31 d2             	xor    %r10d,%r10d
  405ab5:	c5 f1 54 d3          	vandpd %xmm3,%xmm1,%xmm2
  405ab9:	c5 f9 2e f2          	vucomisd %xmm2,%xmm6
  405abd:	72 10                	jb     405acf <main+0x1a7f>
  405abf:	c5 f3 5c c0          	vsubsd %xmm0,%xmm1,%xmm0
  405ac3:	c5 f9 54 c3          	vandpd %xmm3,%xmm0,%xmm0
  405ac7:	c5 f9 2f f8          	vcomisd %xmm0,%xmm7
  405acb:	41 0f 97 c2          	seta   %r10b
  405acf:	c5 f3 58 8d 60 f3 ff 	vaddsd -0xca0(%rbp),%xmm1,%xmm1
  405ad6:	ff 
  405ad7:	45 21 d3             	and    %r10d,%r11d
  405ada:	48 01 d0             	add    %rdx,%rax
  405add:	c5 fb 11 8d 60 f3 ff 	vmovsd %xmm1,-0xca0(%rbp)
  405ae4:	ff 
  405ae5:	41 ba 01 00 00 00    	mov    $0x1,%r10d
  405aeb:	48 39 c1             	cmp    %rax,%rcx
  405aee:	0f 86 b4 02 00 00    	jbe    405da8 <main+0x1d58>
  405af4:	c4 c1 7b 10 04 c0    	vmovsd (%r8,%rax,8),%xmm0
  405afa:	45 84 e4             	test   %r12b,%r12b
  405afd:	75 a8                	jne    405aa7 <main+0x1a57>
  405aff:	84 db                	test   %bl,%bl
  405b01:	74 aa                	je     405aad <main+0x1a5d>
  405b03:	45 31 d2             	xor    %r10d,%r10d
  405b06:	eb 08                	jmp    405b10 <main+0x1ac0>
  405b08:	c4 e2 d9 99 c5       	vfmadd132sd %xmm5,%xmm4,%xmm0
  405b0d:	41 ff c2             	inc    %r10d
  405b10:	44 39 d6             	cmp    %r10d,%esi
  405b13:	7f f3                	jg     405b08 <main+0x1ab8>
  405b15:	eb 96                	jmp    405aad <main+0x1a5d>
  405b17:	be dd 01 41 00       	mov    $0x4101dd,%esi
  405b1c:	4c 89 ff             	mov    %r15,%rdi
  405b1f:	e8 9c d5 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  405b24:	85 c0                	test   %eax,%eax
  405b26:	0f 85 62 eb ff ff    	jne    40468e <main+0x63e>
  405b2c:	48 8b 85 e8 f2 ff ff 	mov    -0xd18(%rbp),%rax
  405b33:	48 8b 8d e0 f2 ff ff 	mov    -0xd20(%rbp),%rcx
  405b3a:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  405b41:	48 8b 74 08 08       	mov    0x8(%rax,%rcx,1),%rsi
  405b46:	e8 f5 55 00 00       	callq  40b140 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  405b4b:	48 8b 95 00 f6 ff ff 	mov    -0xa00(%rbp),%rdx
  405b52:	41 b8 0a 00 00 00    	mov    $0xa,%r8d
  405b58:	31 c9                	xor    %ecx,%ecx
  405b5a:	be 36 00 41 00       	mov    $0x410036,%esi
  405b5f:	bf 70 33 40 00       	mov    $0x403370,%edi
  405b64:	e8 d7 8b 00 00       	callq  40e740 <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_>
  405b69:	89 85 a8 f2 ff ff    	mov    %eax,-0xd58(%rbp)
  405b6f:	e9 34 e8 ff ff       	jmpq   4043a8 <main+0x358>
  405b74:	8b 85 a8 f2 ff ff    	mov    -0xd58(%rbp),%eax
  405b7a:	80 bd 10 f3 ff ff 00 	cmpb   $0x0,-0xcf0(%rbp)
  405b81:	89 85 18 f3 ff ff    	mov    %eax,-0xce8(%rbp)
  405b87:	75 2f                	jne    405bb8 <main+0x1b68>
  405b89:	80 bd 06 f3 ff ff 00 	cmpb   $0x0,-0xcfa(%rbp)
  405b90:	0f 84 c4 e9 ff ff    	je     40455a <main+0x50a>
  405b96:	8b 9d a8 f2 ff ff    	mov    -0xd58(%rbp),%ebx
  405b9c:	89 d8                	mov    %ebx,%eax
  405b9e:	83 e0 fb             	and    $0xfffffffb,%eax
  405ba1:	83 f8 08             	cmp    $0x8,%eax
  405ba4:	0f 84 4a ee ff ff    	je     4049f4 <main+0x9a4>
  405baa:	83 fb 10             	cmp    $0x10,%ebx
  405bad:	0f 84 41 ee ff ff    	je     4049f4 <main+0x9a4>
  405bb3:	e9 a2 e9 ff ff       	jmpq   40455a <main+0x50a>
  405bb8:	8b 9d a8 f2 ff ff    	mov    -0xd58(%rbp),%ebx
  405bbe:	83 fb 18             	cmp    $0x18,%ebx
  405bc1:	77 c6                	ja     405b89 <main+0x1b39>
  405bc3:	48 c7 c0 bf ef ff fe 	mov    $0xfffffffffeffefbf,%rax
  405bca:	c4 e2 e2 f7 c0       	sarx   %rbx,%rax,%rax
  405bcf:	a8 01                	test   $0x1,%al
  405bd1:	0f 84 1d ee ff ff    	je     4049f4 <main+0x9a4>
  405bd7:	eb b0                	jmp    405b89 <main+0x1b39>
  405bd9:	c5 f9 57 c0          	vxorpd %xmm0,%xmm0,%xmm0
  405bdd:	c5 fb 2a c2          	vcvtsi2sd %edx,%xmm0,%xmm0
  405be1:	b8 c0 c6 2d 00       	mov    $0x2dc6c0,%eax
  405be6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  405bed:	00 00 00 
  405bf0:	c4 e2 e1 b9 85 d8 f2 	vfmadd231sd -0xd28(%rbp),%xmm3,%xmm0
  405bf7:	ff ff 
  405bf9:	ff c8                	dec    %eax
  405bfb:	75 f3                	jne    405bf0 <main+0x1ba0>
  405bfd:	c4 e2 f9 b9 e6       	vfmadd231sd %xmm6,%xmm0,%xmm4
  405c02:	e9 66 f4 ff ff       	jmpq   40506d <main+0x101d>
  405c07:	ba 0a 00 00 00       	mov    $0xa,%edx
  405c0c:	be cb 03 41 00       	mov    $0x4103cb,%esi
  405c11:	bf 80 32 41 00       	mov    $0x413280,%edi
  405c16:	e8 e5 d6 ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405c1b:	c5 fb 10 85 08 f5 ff 	vmovsd -0xaf8(%rbp),%xmm0
  405c22:	ff 
  405c23:	bf 80 32 41 00       	mov    $0x413280,%edi
  405c28:	c5 fb 5c 85 b8 f4 ff 	vsubsd -0xb48(%rbp),%xmm0,%xmm0
  405c2f:	ff 
  405c30:	e8 db d7 ff ff       	callq  403410 <_ZNSo9_M_insertIdEERSoT_@plt>
  405c35:	ba 13 00 00 00       	mov    $0x13,%edx
  405c3a:	be d6 03 41 00       	mov    $0x4103d6,%esi
  405c3f:	48 89 c7             	mov    %rax,%rdi
  405c42:	49 89 c4             	mov    %rax,%r12
  405c45:	e8 b6 d6 ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405c4a:	c5 fb 10 8d 10 f5 ff 	vmovsd -0xaf0(%rbp),%xmm1
  405c51:	ff 
  405c52:	c5 d9 57 e4          	vxorpd %xmm4,%xmm4,%xmm4
  405c56:	c5 f9 2f e1          	vcomisd %xmm1,%xmm4
  405c5a:	c5 fb 10 05 d6 ab 00 	vmovsd 0xabd6(%rip),%xmm0        # 410838 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x218>
  405c61:	00 
  405c62:	77 08                	ja     405c6c <main+0x1c1c>
  405c64:	c5 f3 5c 85 c0 f4 ff 	vsubsd -0xb40(%rbp),%xmm1,%xmm0
  405c6b:	ff 
  405c6c:	4c 89 e7             	mov    %r12,%rdi
  405c6f:	e8 9c d7 ff ff       	callq  403410 <_ZNSo9_M_insertIdEERSoT_@plt>
  405c74:	ba 11 00 00 00       	mov    $0x11,%edx
  405c79:	be ea 03 41 00       	mov    $0x4103ea,%esi
  405c7e:	48 89 c7             	mov    %rax,%rdi
  405c81:	49 89 c4             	mov    %rax,%r12
  405c84:	e8 77 d6 ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405c89:	c5 fb 10 85 18 f5 ff 	vmovsd -0xae8(%rbp),%xmm0
  405c90:	ff 
  405c91:	4c 89 e7             	mov    %r12,%rdi
  405c94:	c5 fb 5d 85 c8 f4 ff 	vminsd -0xb38(%rbp),%xmm0,%xmm0
  405c9b:	ff 
  405c9c:	e8 6f d7 ff ff       	callq  403410 <_ZNSo9_M_insertIdEERSoT_@plt>
  405ca1:	ba 13 00 00 00       	mov    $0x13,%edx
  405ca6:	be fc 03 41 00       	mov    $0x4103fc,%esi
  405cab:	48 89 c7             	mov    %rax,%rdi
  405cae:	49 89 c4             	mov    %rax,%r12
  405cb1:	e8 4a d6 ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405cb6:	8b b5 40 f5 ff ff    	mov    -0xac0(%rbp),%esi
  405cbc:	4c 89 e7             	mov    %r12,%rdi
  405cbf:	e8 9c d7 ff ff       	callq  403460 <_ZNSolsEi@plt>
  405cc4:	c5 fb 10 85 d0 f4 ff 	vmovsd -0xb30(%rbp),%xmm0
  405ccb:	ff 
  405ccc:	c5 d1 57 ed          	vxorpd %xmm5,%xmm5,%xmm5
  405cd0:	c5 f9 2f c5          	vcomisd %xmm5,%xmm0
  405cd4:	c5 fb 10 8d 20 f5 ff 	vmovsd -0xae0(%rbp),%xmm1
  405cdb:	ff 
  405cdc:	72 0a                	jb     405ce8 <main+0x1c98>
  405cde:	c5 f9 2f cd          	vcomisd %xmm5,%xmm1
  405ce2:	0f 83 7c 03 00 00    	jae    406064 <main+0x2014>
  405ce8:	c5 fb 10 85 d8 f4 ff 	vmovsd -0xb28(%rbp),%xmm0
  405cef:	ff 
  405cf0:	c5 c1 57 ff          	vxorpd %xmm7,%xmm7,%xmm7
  405cf4:	c5 f9 2f c7          	vcomisd %xmm7,%xmm0
  405cf8:	c5 fb 10 8d 28 f5 ff 	vmovsd -0xad8(%rbp),%xmm1
  405cff:	ff 
  405d00:	72 0a                	jb     405d0c <main+0x1cbc>
  405d02:	c5 f9 2f cf          	vcomisd %xmm7,%xmm1
  405d06:	0f 83 67 03 00 00    	jae    406073 <main+0x2023>
  405d0c:	c5 fb 10 85 e0 f4 ff 	vmovsd -0xb20(%rbp),%xmm0
  405d13:	ff 
  405d14:	c5 d1 57 ed          	vxorpd %xmm5,%xmm5,%xmm5
  405d18:	c5 f9 2f c5          	vcomisd %xmm5,%xmm0
  405d1c:	c5 fb 10 8d 30 f5 ff 	vmovsd -0xad0(%rbp),%xmm1
  405d23:	ff 
  405d24:	72 0a                	jb     405d30 <main+0x1ce0>
  405d26:	c5 f9 2f cd          	vcomisd %xmm5,%xmm1
  405d2a:	0f 83 52 03 00 00    	jae    406082 <main+0x2032>
  405d30:	c5 fb 10 85 e8 f4 ff 	vmovsd -0xb18(%rbp),%xmm0
  405d37:	ff 
  405d38:	c5 c1 57 ff          	vxorpd %xmm7,%xmm7,%xmm7
  405d3c:	c5 f9 2f c7          	vcomisd %xmm7,%xmm0
  405d40:	c5 fb 10 8d 38 f5 ff 	vmovsd -0xac8(%rbp),%xmm1
  405d47:	ff 
  405d48:	0f 82 05 fc ff ff    	jb     405953 <main+0x1903>
  405d4e:	c5 f9 2f cf          	vcomisd %xmm7,%xmm1
  405d52:	0f 82 fb fb ff ff    	jb     405953 <main+0x1903>
  405d58:	bf 38 04 41 00       	mov    $0x410438,%edi
  405d5d:	e8 6e 53 00 00       	callq  40b0d0 <_ZZ4mainENKUlPKcddE0_clES0_dd.part.0>
  405d62:	e9 ec fb ff ff       	jmpq   405953 <main+0x1903>
  405d67:	b9 40 00 00 00       	mov    $0x40,%ecx
  405d6c:	84 c0                	test   %al,%al
  405d6e:	0f 85 d7 ed ff ff    	jne    404b4b <main+0xafb>
  405d74:	48 8b 85 c0 f2 ff ff 	mov    -0xd40(%rbp),%rax
  405d7b:	be 18 00 00 00       	mov    $0x18,%esi
  405d80:	31 d2                	xor    %edx,%edx
  405d82:	48 f7 f6             	div    %rsi
  405d85:	31 d2                	xor    %edx,%edx
  405d87:	48 f7 f1             	div    %rcx
  405d8a:	48 0f af c1          	imul   %rcx,%rax
  405d8e:	48 89 85 28 f3 ff ff 	mov    %rax,-0xcd8(%rbp)
  405d95:	48 85 c0             	test   %rax,%rax
  405d98:	0f 84 b3 02 00 00    	je     406051 <main+0x2001>
  405d9e:	ba 03 00 00 00       	mov    $0x3,%edx
  405da3:	e9 3b ee ff ff       	jmpq   404be3 <main+0xb93>
  405da8:	45 84 d2             	test   %r10b,%r10b
  405dab:	74 07                	je     405db4 <main+0x1d64>
  405dad:	44 88 9d 12 f3 ff ff 	mov    %r11b,-0xcee(%rbp)
  405db4:	80 bd 07 f3 ff ff 00 	cmpb   $0x0,-0xcf9(%rbp)
  405dbb:	74 57                	je     405e14 <main+0x1dc4>
  405dbd:	48 8b 85 48 f3 ff ff 	mov    -0xcb8(%rbp),%rax
  405dc4:	48 8b 9d a0 f2 ff ff 	mov    -0xd60(%rbp),%rbx
  405dcb:	0f b6 8d 12 f3 ff ff 	movzbl -0xcee(%rbp),%ecx
  405dd2:	31 d2                	xor    %edx,%edx
  405dd4:	48 39 d8             	cmp    %rbx,%rax
  405dd7:	72 17                	jb     405df0 <main+0x1da0>
  405dd9:	ba 06 00 00 00       	mov    $0x6,%edx
  405dde:	c4 e2 e9 f7 95 28 f3 	shlx   %rdx,-0xcd8(%rbp),%rdx
  405de5:	ff ff 
  405de7:	48 01 da             	add    %rbx,%rdx
  405dea:	48 39 d0             	cmp    %rdx,%rax
  405ded:	0f 92 c2             	setb   %dl
  405df0:	48 2b 85 a0 f2 ff ff 	sub    -0xd60(%rbp),%rax
  405df7:	48 c1 f8 06          	sar    $0x6,%rax
  405dfb:	c5 d1 57 ed          	vxorpd %xmm5,%xmm5,%xmm5
  405dff:	c4 e1 d3 2a c0       	vcvtsi2sd %rax,%xmm5,%xmm0
  405e04:	21 ca                	and    %ecx,%edx
  405e06:	88 95 12 f3 ff ff    	mov    %dl,-0xcee(%rbp)
  405e0c:	c5 fb 11 85 60 f3 ff 	vmovsd %xmm0,-0xca0(%rbp)
  405e13:	ff 
  405e14:	ba 01 00 00 00       	mov    $0x1,%edx
  405e19:	48 8d b5 90 f4 ff ff 	lea    -0xb70(%rbp),%rsi
  405e20:	bf 80 32 41 00       	mov    $0x413280,%edi
  405e25:	c6 85 90 f4 ff ff 5d 	movb   $0x5d,-0xb70(%rbp)
  405e2c:	e8 cf d4 ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405e31:	83 bd d0 f3 ff ff 00 	cmpl   $0x0,-0xc30(%rbp)
  405e38:	78 6a                	js     405ea4 <main+0x1e54>
  405e3a:	ba 16 00 00 00       	mov    $0x16,%edx
  405e3f:	be 52 04 41 00       	mov    $0x410452,%esi
  405e44:	bf 80 32 41 00       	mov    $0x413280,%edi
  405e49:	e8 b2 d4 ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405e4e:	48 8b b5 d8 f3 ff ff 	mov    -0xc28(%rbp),%rsi
  405e55:	bf 80 32 41 00       	mov    $0x413280,%edi
  405e5a:	e8 91 d3 ff ff       	callq  4031f0 <_ZNSo9_M_insertImEERSoT_@plt>
  405e5f:	48 8b b5 a8 f2 ff ff 	mov    -0xd58(%rbp),%rsi
  405e66:	48 89 c7             	mov    %rax,%rdi
  405e69:	ba 01 00 00 00       	mov    $0x1,%edx
  405e6e:	c6 85 b0 f4 ff ff 2c 	movb   $0x2c,-0xb50(%rbp)
  405e75:	e8 86 d4 ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405e7a:	48 8b b5 e0 f3 ff ff 	mov    -0xc20(%rbp),%rsi
  405e81:	48 89 c7             	mov    %rax,%rdi
  405e84:	e8 67 d3 ff ff       	callq  4031f0 <_ZNSo9_M_insertImEERSoT_@plt>
  405e89:	48 8b b5 e0 f2 ff ff 	mov    -0xd20(%rbp),%rsi
  405e90:	48 89 c7             	mov    %rax,%rdi
  405e93:	ba 01 00 00 00       	mov    $0x1,%edx
  405e98:	c6 85 00 f5 ff ff 5d 	movb   $0x5d,-0xb00(%rbp)
  405e9f:	e8 5c d4 ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405ea4:	ba 0c 00 00 00       	mov    $0xc,%edx
  405ea9:	be 69 04 41 00       	mov    $0x410469,%esi
  405eae:	bf 80 32 41 00       	mov    $0x413280,%edi
  405eb3:	e8 48 d4 ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405eb8:	c5 fb 10 85 60 f3 ff 	vmovsd -0xca0(%rbp),%xmm0
  405ebf:	ff 
  405ec0:	bf 80 32 41 00       	mov    $0x413280,%edi
  405ec5:	e8 46 d5 ff ff       	callq  403410 <_ZNSo9_M_insertIdEERSoT_@plt>
  405eca:	ba 09 00 00 00       	mov    $0x9,%edx
  405ecf:	be 76 04 41 00       	mov    $0x410476,%esi
  405ed4:	48 89 c7             	mov    %rax,%rdi
  405ed7:	49 89 c4             	mov    %rax,%r12
  405eda:	e8 21 d4 ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  405edf:	80 bd 12 f3 ff ff 00 	cmpb   $0x0,-0xcee(%rbp)
  405ee6:	be 6f 01 41 00       	mov    $0x41016f,%esi
  405eeb:	b8 74 01 41 00       	mov    $0x410174,%eax
  405ef0:	48 0f 44 f0          	cmove  %rax,%rsi
  405ef4:	4c 89 e7             	mov    %r12,%rdi
  405ef7:	e8 b4 d3 ff ff       	callq  4032b0 <_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@plt>
  405efc:	48 89 c7             	mov    %rax,%rdi
  405eff:	be 80 04 41 00       	mov    $0x410480,%esi
  405f04:	e8 a7 d3 ff ff       	callq  4032b0 <_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@plt>
  405f09:	48 8b bd 30 f3 ff ff 	mov    -0xcd0(%rbp),%rdi
  405f10:	e8 0b d4 ff ff       	callq  403320 <free@plt>
  405f15:	48 8b bd 38 f3 ff ff 	mov    -0xcc8(%rbp),%rdi
  405f1c:	e8 ff d3 ff ff       	callq  403320 <free@plt>
  405f21:	48 8b bd 40 f3 ff ff 	mov    -0xcc0(%rbp),%rdi
  405f28:	e8 f3 d3 ff ff       	callq  403320 <free@plt>
  405f2d:	48 8b bd a0 f2 ff ff 	mov    -0xd60(%rbp),%rdi
  405f34:	e8 e7 d3 ff ff       	callq  403320 <free@plt>
  405f39:	48 8b 9d 70 f3 ff ff 	mov    -0xc90(%rbp),%rbx
  405f40:	4c 8b a5 78 f3 ff ff 	mov    -0xc88(%rbp),%r12
  405f47:	eb 0c                	jmp    405f55 <main+0x1f05>
  405f49:	48 8b 3b             	mov    (%rbx),%rdi
  405f4c:	48 83 c3 08          	add    $0x8,%rbx
  405f50:	e8 cb d3 ff ff       	callq  403320 <free@plt>
  405f55:	49 39 dc             	cmp    %rbx,%r12
  405f58:	75 ef                	jne    405f49 <main+0x1ef9>
  405f5a:	44 0f b6 a5 12 f3 ff 	movzbl -0xcee(%rbp),%r12d
  405f61:	ff 
  405f62:	48 8b bd 50 f4 ff ff 	mov    -0xbb0(%rbp),%rdi
  405f69:	41 83 f4 01          	xor    $0x1,%r12d
  405f6d:	48 8d 85 60 f4 ff ff 	lea    -0xba0(%rbp),%rax
  405f74:	45 0f b6 e4          	movzbl %r12b,%r12d
  405f78:	48 39 c7             	cmp    %rax,%rdi
  405f7b:	74 10                	je     405f8d <main+0x1f3d>
  405f7d:	48 8b 85 60 f4 ff ff 	mov    -0xba0(%rbp),%rax
  405f84:	48 8d 70 01          	lea    0x1(%rax),%rsi
  405f88:	e8 43 d3 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  405f8d:	48 8b bd 30 f4 ff ff 	mov    -0xbd0(%rbp),%rdi
  405f94:	48 8d 85 40 f4 ff ff 	lea    -0xbc0(%rbp),%rax
  405f9b:	48 39 c7             	cmp    %rax,%rdi
  405f9e:	74 10                	je     405fb0 <main+0x1f60>
  405fa0:	48 8b 85 40 f4 ff ff 	mov    -0xbc0(%rbp),%rax
  405fa7:	48 8d 70 01          	lea    0x1(%rax),%rsi
  405fab:	e8 20 d3 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  405fb0:	48 8b bd 10 f4 ff ff 	mov    -0xbf0(%rbp),%rdi
  405fb7:	48 8d 85 20 f4 ff ff 	lea    -0xbe0(%rbp),%rax
  405fbe:	48 39 c7             	cmp    %rax,%rdi
  405fc1:	74 10                	je     405fd3 <main+0x1f83>
  405fc3:	48 8b 85 20 f4 ff ff 	mov    -0xbe0(%rbp),%rax
  405fca:	48 8d 70 01          	lea    0x1(%rax),%rsi
  405fce:	e8 fd d2 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  405fd3:	48 8d bd d0 f3 ff ff 	lea    -0xc30(%rbp),%rdi
  405fda:	e8 c1 7f 00 00       	callq  40dfa0 <_ZN11PerfControlD1Ev>
  405fdf:	48 8b bd b0 f3 ff ff 	mov    -0xc50(%rbp),%rdi
  405fe6:	48 8b b5 c0 f3 ff ff 	mov    -0xc40(%rbp),%rsi
  405fed:	48 29 fe             	sub    %rdi,%rsi
  405ff0:	48 85 ff             	test   %rdi,%rdi
  405ff3:	74 05                	je     405ffa <main+0x1faa>
  405ff5:	e8 d6 d2 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  405ffa:	48 8b bd 90 f3 ff ff 	mov    -0xc70(%rbp),%rdi
  406001:	48 85 ff             	test   %rdi,%rdi
  406004:	74 0f                	je     406015 <main+0x1fc5>
  406006:	48 8b b5 a0 f3 ff ff 	mov    -0xc60(%rbp),%rsi
  40600d:	48 29 fe             	sub    %rdi,%rsi
  406010:	e8 bb d2 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  406015:	48 8b bd 70 f3 ff ff 	mov    -0xc90(%rbp),%rdi
  40601c:	48 85 ff             	test   %rdi,%rdi
  40601f:	74 0f                	je     406030 <main+0x1fe0>
  406021:	48 8b b5 80 f3 ff ff 	mov    -0xc80(%rbp),%rsi
  406028:	48 29 fe             	sub    %rdi,%rsi
  40602b:	e8 a0 d2 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  406030:	4c 89 ff             	mov    %r15,%rdi
  406033:	e8 e8 85 00 00       	callq  40e620 <_ZN8CountersD1Ev>
  406038:	e9 23 e5 ff ff       	jmpq   404560 <main+0x510>
  40603d:	48 85 f6             	test   %rsi,%rsi
  406040:	0f 85 1a eb ff ff    	jne    404b60 <main+0xb10>
  406046:	48 c7 85 28 f3 ff ff 	movq   $0x0,-0xcd8(%rbp)
  40604d:	00 00 00 00 
  406051:	41 bc 02 00 00 00    	mov    $0x2,%r12d
  406057:	eb a1                	jmp    405ffa <main+0x1faa>
  406059:	41 bc 02 00 00 00    	mov    $0x2,%r12d
  40605f:	e9 7b ff ff ff       	jmpq   405fdf <main+0x1f8f>
  406064:	bf 10 04 41 00       	mov    $0x410410,%edi
  406069:	e8 62 50 00 00       	callq  40b0d0 <_ZZ4mainENKUlPKcddE0_clES0_dd.part.0>
  40606e:	e9 75 fc ff ff       	jmpq   405ce8 <main+0x1c98>
  406073:	bf 1d 04 41 00       	mov    $0x41041d,%edi
  406078:	e8 53 50 00 00       	callq  40b0d0 <_ZZ4mainENKUlPKcddE0_clES0_dd.part.0>
  40607d:	e9 8a fc ff ff       	jmpq   405d0c <main+0x1cbc>
  406082:	bf 28 04 41 00       	mov    $0x410428,%edi
  406087:	e8 44 50 00 00       	callq  40b0d0 <_ZZ4mainENKUlPKcddE0_clES0_dd.part.0>
  40608c:	e9 9f fc ff ff       	jmpq   405d30 <main+0x1ce0>
  406091:	48 c7 85 a0 f2 ff ff 	movq   $0x0,-0xd60(%rbp)
  406098:	00 00 00 00 
  40609c:	e9 33 ef ff ff       	jmpq   404fd4 <main+0xf84>
  4060a1:	84 c0                	test   %al,%al
  4060a3:	0f 85 a2 ea ff ff    	jne    404b4b <main+0xafb>
  4060a9:	b9 40 00 00 00       	mov    $0x40,%ecx
  4060ae:	e9 07 eb ff ff       	jmpq   404bba <main+0xb6a>
  4060b3:	48 63 8d 1c f3 ff ff 	movslq -0xce4(%rbp),%rcx
  4060ba:	48 8b 85 c0 f2 ff ff 	mov    -0xd40(%rbp),%rax
  4060c1:	31 d2                	xor    %edx,%edx
  4060c3:	48 f7 f1             	div    %rcx
  4060c6:	48 25 00 fe ff ff    	and    $0xfffffffffffffe00,%rax
  4060cc:	e9 28 ec ff ff       	jmpq   404cf9 <main+0xca9>
  4060d1:	be fe 01 41 00       	mov    $0x4101fe,%esi
  4060d6:	48 8d bd d0 f3 ff ff 	lea    -0xc30(%rbp),%rdi
  4060dd:	e8 4e 7c 00 00       	callq  40dd30 <_ZN11PerfControl4sendEPKc>
  4060e2:	e9 5b f1 ff ff       	jmpq   405242 <main+0x11f2>
  4060e7:	31 f6                	xor    %esi,%esi
  4060e9:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  4060f0:	e8 eb 44 00 00       	callq  40a5e0 <_ZZ4mainENKUlmE_clEm>
  4060f5:	31 f6                	xor    %esi,%esi
  4060f7:	48 8d bd 00 f6 ff ff 	lea    -0xa00(%rbp),%rdi
  4060fe:	e8 dd 44 00 00       	callq  40a5e0 <_ZZ4mainENKUlmE_clEm>
  406103:	e9 47 f1 ff ff       	jmpq   40524f <main+0x11ff>
  406108:	be 06 02 41 00       	mov    $0x410206,%esi
  40610d:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  406114:	e8 27 50 00 00       	callq  40b140 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  406119:	e9 07 f3 ff ff       	jmpq   405425 <main+0x13d5>
  40611e:	be 19 02 41 00       	mov    $0x410219,%esi
  406123:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  40612a:	e8 11 50 00 00       	callq  40b140 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  40612f:	e9 f1 f2 ff ff       	jmpq   405425 <main+0x13d5>
  406134:	be 31 02 41 00       	mov    $0x410231,%esi
  406139:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  406140:	e8 fb 4f 00 00       	callq  40b140 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  406145:	e9 db f2 ff ff       	jmpq   405425 <main+0x13d5>
  40614a:	be 54 02 41 00       	mov    $0x410254,%esi
  40614f:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  406156:	e8 e5 4f 00 00       	callq  40b140 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  40615b:	e9 c5 f2 ff ff       	jmpq   405425 <main+0x13d5>
  406160:	48 c7 85 f0 f2 ff ff 	movq   $0x0,-0xd10(%rbp)
  406167:	00 00 00 00 
  40616b:	45 31 c0             	xor    %r8d,%r8d
  40616e:	31 ff                	xor    %edi,%edi
  406170:	e9 35 ed ff ff       	jmpq   404eaa <main+0xe5a>
  406175:	8b b5 18 f3 ff ff    	mov    -0xce8(%rbp),%esi
  40617b:	48 8d bd 70 f4 ff ff 	lea    -0xb90(%rbp),%rdi
  406182:	e8 69 79 00 00       	callq  40daf0 <_ZNSt7__cxx119to_stringEi>
  406187:	48 8d 95 70 f4 ff ff 	lea    -0xb90(%rbp),%rdx
  40618e:	be 47 02 41 00       	mov    $0x410247,%esi
  406193:	48 8d bd 90 f4 ff ff 	lea    -0xb70(%rbp),%rdi
  40619a:	e8 51 86 00 00       	callq  40e7f0 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_OS8_>
  40619f:	ba 3f 02 41 00       	mov    $0x41023f,%edx
  4061a4:	48 8d b5 90 f4 ff ff 	lea    -0xb70(%rbp),%rsi
  4061ab:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  4061b2:	e8 b9 86 00 00       	callq  40e870 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_PKS5_>
  4061b7:	48 8b bd 90 f4 ff ff 	mov    -0xb70(%rbp),%rdi
  4061be:	48 8d 85 a0 f4 ff ff 	lea    -0xb60(%rbp),%rax
  4061c5:	48 39 c7             	cmp    %rax,%rdi
  4061c8:	74 10                	je     4061da <main+0x218a>
  4061ca:	48 8b 85 a0 f4 ff ff 	mov    -0xb60(%rbp),%rax
  4061d1:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4061d5:	e8 f6 d0 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  4061da:	48 8b bd 70 f4 ff ff 	mov    -0xb90(%rbp),%rdi
  4061e1:	48 8d 85 80 f4 ff ff 	lea    -0xb80(%rbp),%rax
  4061e8:	48 39 c7             	cmp    %rax,%rdi
  4061eb:	0f 84 34 f2 ff ff    	je     405425 <main+0x13d5>
  4061f1:	48 8b 85 80 f4 ff ff 	mov    -0xb80(%rbp),%rax
  4061f8:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4061fc:	e8 cf d0 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  406201:	e9 1f f2 ff ff       	jmpq   405425 <main+0x13d5>
  406206:	bf 88 04 41 00       	mov    $0x410488,%edi
  40620b:	e8 f0 cf ff ff       	callq  403200 <_ZSt19__throw_logic_errorPKc@plt>
  406210:	bf c8 05 41 00       	mov    $0x4105c8,%edi
  406215:	e8 56 cf ff ff       	callq  403170 <_ZSt20__throw_length_errorPKc@plt>
  40621a:	bf a2 01 41 00       	mov    $0x4101a2,%edi
  40621f:	e8 7c d1 ff ff       	callq  4033a0 <_ZSt20__throw_out_of_rangePKc@plt>
  406224:	bf a2 01 41 00       	mov    $0x4101a2,%edi
  406229:	e8 82 cf ff ff       	callq  4031b0 <_ZSt24__throw_invalid_argumentPKc@plt>
  40622e:	bf c6 01 41 00       	mov    $0x4101c6,%edi
  406233:	e8 78 cf ff ff       	callq  4031b0 <_ZSt24__throw_invalid_argumentPKc@plt>
  406238:	bf c6 01 41 00       	mov    $0x4101c6,%edi
  40623d:	e8 5e d1 ff ff       	callq  4033a0 <_ZSt20__throw_out_of_rangePKc@plt>
  406242:	bf 88 04 41 00       	mov    $0x410488,%edi
  406247:	e8 b4 cf ff ff       	callq  403200 <_ZSt19__throw_logic_errorPKc@plt>
  40624c:	bf a2 01 41 00       	mov    $0x4101a2,%edi
  406251:	e8 4a d1 ff ff       	callq  4033a0 <_ZSt20__throw_out_of_rangePKc@plt>
  406256:	bf a2 01 41 00       	mov    $0x4101a2,%edi
  40625b:	e8 50 cf ff ff       	callq  4031b0 <_ZSt24__throw_invalid_argumentPKc@plt>
  406260:	4c 89 ef             	mov    %r13,%rdi
  406263:	e9 11 e0 ff ff       	jmpq   404279 <main+0x229>
  406268:	44 0f b6 a5 06 f3 ff 	movzbl -0xcfa(%rbp),%r12d
  40626f:	ff 
  406270:	45 84 e4             	test   %r12b,%r12b
  406273:	75 3c                	jne    4062b1 <main+0x2261>
  406275:	80 bd 07 f3 ff ff 00 	cmpb   $0x0,-0xcf9(%rbp)
  40627c:	be 45 01 41 00       	mov    $0x410145,%esi
  406281:	b8 61 01 41 00       	mov    $0x410161,%eax
  406286:	48 0f 44 f0          	cmove  %rax,%rsi
  40628a:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  406291:	e8 aa 4e 00 00       	callq  40b140 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  406296:	e9 8a f1 ff ff       	jmpq   405425 <main+0x13d5>
  40629b:	be 6c 02 41 00       	mov    $0x41026c,%esi
  4062a0:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  4062a7:	e8 94 4e 00 00       	callq  40b140 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>
  4062ac:	e9 74 f1 ff ff       	jmpq   405425 <main+0x13d5>
  4062b1:	48 8d 85 b0 f4 ff ff 	lea    -0xb50(%rbp),%rax
  4062b8:	8b b5 18 f3 ff ff    	mov    -0xce8(%rbp),%esi
  4062be:	48 89 c7             	mov    %rax,%rdi
  4062c1:	48 89 85 a8 f2 ff ff 	mov    %rax,-0xd58(%rbp)
  4062c8:	e8 23 78 00 00       	callq  40daf0 <_ZNSt7__cxx119to_stringEi>
  4062cd:	48 8d 85 00 f5 ff ff 	lea    -0xb00(%rbp),%rax
  4062d4:	48 8b 95 a8 f2 ff ff 	mov    -0xd58(%rbp),%rdx
  4062db:	be 77 02 41 00       	mov    $0x410277,%esi
  4062e0:	48 89 c7             	mov    %rax,%rdi
  4062e3:	48 89 85 e0 f2 ff ff 	mov    %rax,-0xd20(%rbp)
  4062ea:	e8 01 85 00 00       	callq  40e7f0 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_OS8_>
  4062ef:	48 8b b5 e0 f2 ff ff 	mov    -0xd20(%rbp),%rsi
  4062f6:	ba 7f 02 41 00       	mov    $0x41027f,%edx
  4062fb:	48 8d bd 50 f4 ff ff 	lea    -0xbb0(%rbp),%rdi
  406302:	e8 69 85 00 00       	callq  40e870 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_PKS5_>
  406307:	48 8b bd 00 f5 ff ff 	mov    -0xb00(%rbp),%rdi
  40630e:	48 8d 85 10 f5 ff ff 	lea    -0xaf0(%rbp),%rax
  406315:	48 39 c7             	cmp    %rax,%rdi
  406318:	74 10                	je     40632a <main+0x22da>
  40631a:	48 8b 85 10 f5 ff ff 	mov    -0xaf0(%rbp),%rax
  406321:	48 8d 70 01          	lea    0x1(%rax),%rsi
  406325:	e8 a6 cf ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40632a:	48 8b bd b0 f4 ff ff 	mov    -0xb50(%rbp),%rdi
  406331:	48 8d 85 c0 f4 ff ff 	lea    -0xb40(%rbp),%rax
  406338:	48 39 c7             	cmp    %rax,%rdi
  40633b:	0f 84 e4 f0 ff ff    	je     405425 <main+0x13d5>
  406341:	48 8b 85 c0 f4 ff ff 	mov    -0xb40(%rbp),%rax
  406348:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40634c:	e8 7f cf ff ff       	callq  4032d0 <_ZdlPvm@plt>
  406351:	e9 cf f0 ff ff       	jmpq   405425 <main+0x13d5>
  406356:	49 89 c5             	mov    %rax,%r13
  406359:	49 89 d6             	mov    %rdx,%r14
  40635c:	e9 bb d9 ff ff       	jmpq   403d1c <main.cold>
  406361:	49 89 c5             	mov    %rax,%r13
  406364:	49 89 d6             	mov    %rdx,%r14
  406367:	c5 f8 77             	vzeroupper 
  40636a:	e9 d7 d9 ff ff       	jmpq   403d46 <main.cold+0x2a>
  40636f:	49 89 c5             	mov    %rax,%r13
  406372:	49 89 d6             	mov    %rdx,%r14
  406375:	c5 f8 77             	vzeroupper 
  406378:	e9 f1 d9 ff ff       	jmpq   403d6e <main.cold+0x52>
  40637d:	49 89 c5             	mov    %rax,%r13
  406380:	49 89 d6             	mov    %rdx,%r14
  406383:	e9 32 db ff ff       	jmpq   403eba <main.cold+0x19e>
  406388:	48 89 c3             	mov    %rax,%rbx
  40638b:	49 89 d6             	mov    %rdx,%r14
  40638e:	e9 46 db ff ff       	jmpq   403ed9 <main.cold+0x1bd>
  406393:	48 89 c3             	mov    %rax,%rbx
  406396:	49 89 d6             	mov    %rdx,%r14
  406399:	e9 97 db ff ff       	jmpq   403f35 <main.cold+0x219>
  40639e:	eb cf                	jmp    40636f <main+0x231f>
  4063a0:	e9 a8 db ff ff       	jmpq   403f4d <main.cold+0x231>
  4063a5:	48 89 c3             	mov    %rax,%rbx
  4063a8:	49 89 d4             	mov    %rdx,%r12
  4063ab:	e9 ab db ff ff       	jmpq   403f5b <main.cold+0x23f>
  4063b0:	48 89 c7             	mov    %rax,%rdi
  4063b3:	49 89 d6             	mov    %rdx,%r14
  4063b6:	c5 f8 77             	vzeroupper 
  4063b9:	e9 a5 da ff ff       	jmpq   403e63 <main.cold+0x147>
  4063be:	48 89 c3             	mov    %rax,%rbx
  4063c1:	49 89 d6             	mov    %rdx,%r14
  4063c4:	c5 f8 77             	vzeroupper 
  4063c7:	e9 71 da ff ff       	jmpq   403e3d <main.cold+0x121>
  4063cc:	48 89 c3             	mov    %rax,%rbx
  4063cf:	49 89 d6             	mov    %rdx,%r14
  4063d2:	c5 f8 77             	vzeroupper 
  4063d5:	e9 36 db ff ff       	jmpq   403f10 <main.cold+0x1f4>
  4063da:	eb 93                	jmp    40636f <main+0x231f>
  4063dc:	49 89 c5             	mov    %rax,%r13
  4063df:	49 89 d6             	mov    %rdx,%r14
  4063e2:	e9 d3 da ff ff       	jmpq   403eba <main.cold+0x19e>
  4063e7:	49 89 c5             	mov    %rax,%r13
  4063ea:	49 89 d6             	mov    %rdx,%r14
  4063ed:	e9 c8 da ff ff       	jmpq   403eba <main.cold+0x19e>
  4063f2:	e9 78 ff ff ff       	jmpq   40636f <main+0x231f>
  4063f7:	48 89 c3             	mov    %rax,%rbx
  4063fa:	49 89 d6             	mov    %rdx,%r14
  4063fd:	e9 e8 da ff ff       	jmpq   403eea <main.cold+0x1ce>
  406402:	48 89 c3             	mov    %rax,%rbx
  406405:	49 89 d6             	mov    %rdx,%r14
  406408:	e9 dd da ff ff       	jmpq   403eea <main.cold+0x1ce>
  40640d:	48 89 c3             	mov    %rax,%rbx
  406410:	49 89 d4             	mov    %rdx,%r12
  406413:	c5 f8 77             	vzeroupper 
  406416:	e9 a3 d9 ff ff       	jmpq   403dbe <main.cold+0xa2>
  40641b:	48 89 c3             	mov    %rax,%rbx
  40641e:	49 89 d4             	mov    %rdx,%r12
  406421:	c5 f8 77             	vzeroupper 
  406424:	e9 ac d9 ff ff       	jmpq   403dd5 <main.cold+0xb9>
  406429:	49 89 c5             	mov    %rax,%r13
  40642c:	49 89 d6             	mov    %rdx,%r14
  40642f:	e9 9e db ff ff       	jmpq   403fd2 <main.cold+0x2b6>
  406434:	48 89 c3             	mov    %rax,%rbx
  406437:	49 89 d6             	mov    %rdx,%r14
  40643a:	e9 d8 db ff ff       	jmpq   404017 <main.cold+0x2fb>
  40643f:	49 89 c5             	mov    %rax,%r13
  406442:	49 89 d6             	mov    %rdx,%r14
  406445:	e9 70 da ff ff       	jmpq   403eba <main.cold+0x19e>
  40644a:	49 89 c5             	mov    %rax,%r13
  40644d:	49 89 d6             	mov    %rdx,%r14
  406450:	e9 65 da ff ff       	jmpq   403eba <main.cold+0x19e>
  406455:	49 89 c5             	mov    %rax,%r13
  406458:	49 89 d6             	mov    %rdx,%r14
  40645b:	e9 5a da ff ff       	jmpq   403eba <main.cold+0x19e>
  406460:	48 89 c3             	mov    %rax,%rbx
  406463:	49 89 d6             	mov    %rdx,%r14
  406466:	c5 f8 77             	vzeroupper 
  406469:	e9 c7 d9 ff ff       	jmpq   403e35 <main.cold+0x119>
  40646e:	48 89 c3             	mov    %rax,%rbx
  406471:	49 89 d6             	mov    %rdx,%r14
  406474:	e9 71 da ff ff       	jmpq   403eea <main.cold+0x1ce>
  406479:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

0000000000406480 <_GLOBAL__sub_I__Z8clock_nsv>:
  406480:	48 83 ec 08          	sub    $0x8,%rsp
  406484:	bf b1 34 41 00       	mov    $0x4134b1,%edi
  406489:	e8 42 cf ff ff       	callq  4033d0 <_ZNSt8ios_base4InitC1Ev@plt>
  40648e:	ba 08 00 41 00       	mov    $0x410008,%edx
  406493:	be b1 34 41 00       	mov    $0x4134b1,%esi
  406498:	bf e0 34 40 00       	mov    $0x4034e0,%edi
  40649d:	48 83 c4 08          	add    $0x8,%rsp
  4064a1:	e9 da cd ff ff       	jmpq   403280 <__cxa_atexit@plt>
  4064a6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  4064ad:	00 00 00 

00000000004064b0 <_start>:
  4064b0:	f3 0f 1e fa          	endbr64 
  4064b4:	31 ed                	xor    %ebp,%ebp
  4064b6:	49 89 d1             	mov    %rdx,%r9
  4064b9:	5e                   	pop    %rsi
  4064ba:	48 89 e2             	mov    %rsp,%rdx
  4064bd:	48 83 e4 f0          	and    $0xfffffffffffffff0,%rsp
  4064c1:	50                   	push   %rax
  4064c2:	54                   	push   %rsp
  4064c3:	45 31 c0             	xor    %r8d,%r8d
  4064c6:	31 c9                	xor    %ecx,%ecx
  4064c8:	48 c7 c7 50 40 40 00 	mov    $0x404050,%rdi
  4064cf:	ff 15 f3 ca 00 00    	callq  *0xcaf3(%rip)        # 412fc8 <__libc_start_main@GLIBC_2.34>
  4064d5:	f4                   	hlt    
  4064d6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  4064dd:	00 00 00 

00000000004064e0 <_dl_relocate_static_pie>:
  4064e0:	f3 0f 1e fa          	endbr64 
  4064e4:	c3                   	retq   
  4064e5:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  4064ec:	00 00 00 
  4064ef:	90                   	nop

00000000004064f0 <deregister_tm_clones>:
  4064f0:	48 8d 3d 89 cd 00 00 	lea    0xcd89(%rip),%rdi        # 413280 <_ZSt4cout@@GLIBCXX_3.4>
  4064f7:	48 8d 05 82 cd 00 00 	lea    0xcd82(%rip),%rax        # 413280 <_ZSt4cout@@GLIBCXX_3.4>
  4064fe:	48 39 f8             	cmp    %rdi,%rax
  406501:	74 15                	je     406518 <deregister_tm_clones+0x28>
  406503:	48 8b 05 c6 ca 00 00 	mov    0xcac6(%rip),%rax        # 412fd0 <_ITM_deregisterTMCloneTable>
  40650a:	48 85 c0             	test   %rax,%rax
  40650d:	74 09                	je     406518 <deregister_tm_clones+0x28>
  40650f:	ff e0                	jmpq   *%rax
  406511:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  406518:	c3                   	retq   
  406519:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

0000000000406520 <register_tm_clones>:
  406520:	48 8d 3d 59 cd 00 00 	lea    0xcd59(%rip),%rdi        # 413280 <_ZSt4cout@@GLIBCXX_3.4>
  406527:	48 8d 35 52 cd 00 00 	lea    0xcd52(%rip),%rsi        # 413280 <_ZSt4cout@@GLIBCXX_3.4>
  40652e:	48 29 fe             	sub    %rdi,%rsi
  406531:	48 89 f0             	mov    %rsi,%rax
  406534:	48 c1 ee 3f          	shr    $0x3f,%rsi
  406538:	48 c1 f8 03          	sar    $0x3,%rax
  40653c:	48 01 c6             	add    %rax,%rsi
  40653f:	48 d1 fe             	sar    %rsi
  406542:	74 14                	je     406558 <register_tm_clones+0x38>
  406544:	48 8b 05 95 ca 00 00 	mov    0xca95(%rip),%rax        # 412fe0 <_ITM_registerTMCloneTable>
  40654b:	48 85 c0             	test   %rax,%rax
  40654e:	74 08                	je     406558 <register_tm_clones+0x38>
  406550:	ff e0                	jmpq   *%rax
  406552:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  406558:	c3                   	retq   
  406559:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

0000000000406560 <__do_global_dtors_aux>:
  406560:	f3 0f 1e fa          	endbr64 
  406564:	80 3d 45 cf 00 00 00 	cmpb   $0x0,0xcf45(%rip)        # 4134b0 <completed.0>
  40656b:	75 13                	jne    406580 <__do_global_dtors_aux+0x20>
  40656d:	55                   	push   %rbp
  40656e:	48 89 e5             	mov    %rsp,%rbp
  406571:	e8 7a ff ff ff       	callq  4064f0 <deregister_tm_clones>
  406576:	c6 05 33 cf 00 00 01 	movb   $0x1,0xcf33(%rip)        # 4134b0 <completed.0>
  40657d:	5d                   	pop    %rbp
  40657e:	c3                   	retq   
  40657f:	90                   	nop
  406580:	c3                   	retq   
  406581:	66 66 2e 0f 1f 84 00 	data16 nopw %cs:0x0(%rax,%rax,1)
  406588:	00 00 00 00 
  40658c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000406590 <frame_dummy>:
  406590:	f3 0f 1e fa          	endbr64 
  406594:	eb 8a                	jmp    406520 <register_tm_clones>
  406596:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40659d:	00 00 00 

00000000004065a0 <main._omp_fn.1>:
  4065a0:	41 54                	push   %r12
  4065a2:	55                   	push   %rbp
  4065a3:	53                   	push   %rbx
  4065a4:	48 8b 07             	mov    (%rdi),%rax
  4065a7:	48 8b 18             	mov    (%rax),%rbx
  4065aa:	48 85 db             	test   %rbx,%rbx
  4065ad:	0f 84 ef 00 00 00    	je     4066a2 <main._omp_fn.1+0x102>
  4065b3:	49 89 fc             	mov    %rdi,%r12
  4065b6:	e8 f5 ce ff ff       	callq  4034b0 <omp_get_num_threads@plt>
  4065bb:	89 c5                	mov    %eax,%ebp
  4065bd:	e8 3e ce ff ff       	callq  403400 <omp_get_thread_num@plt>
  4065c2:	48 63 c8             	movslq %eax,%rcx
  4065c5:	48 63 f5             	movslq %ebp,%rsi
  4065c8:	48 89 d8             	mov    %rbx,%rax
  4065cb:	31 d2                	xor    %edx,%edx
  4065cd:	48 f7 f6             	div    %rsi
  4065d0:	48 39 d1             	cmp    %rdx,%rcx
  4065d3:	0f 82 d7 00 00 00    	jb     4066b0 <main._omp_fn.1+0x110>
  4065d9:	48 0f af c8          	imul   %rax,%rcx
  4065dd:	48 01 d1             	add    %rdx,%rcx
  4065e0:	48 8d 34 08          	lea    (%rax,%rcx,1),%rsi
  4065e4:	48 39 f1             	cmp    %rsi,%rcx
  4065e7:	0f 83 b5 00 00 00    	jae    4066a2 <main._omp_fn.1+0x102>
  4065ed:	49 8b 44 24 08       	mov    0x8(%r12),%rax
  4065f2:	c5 fb 10 0d f6 a0 00 	vmovsd 0xa0f6(%rip),%xmm1        # 4106f0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xd0>
  4065f9:	00 
  4065fa:	48 8b 38             	mov    (%rax),%rdi
  4065fd:	49 8b 44 24 10       	mov    0x10(%r12),%rax
  406602:	c5 fb 10 1d 26 a2 00 	vmovsd 0xa226(%rip),%xmm3        # 410830 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x210>
  406609:	00 
  40660a:	4c 8b 00             	mov    (%rax),%r8
  40660d:	49 8b 44 24 18       	mov    0x18(%r12),%rax
  406612:	c5 e8 57 d2          	vxorps %xmm2,%xmm2,%xmm2
  406616:	4c 8b 08             	mov    (%rax),%r9
  406619:	4d 85 c9             	test   %r9,%r9
  40661c:	0f 84 9e 00 00 00    	je     4066c0 <main._omp_fn.1+0x120>
  406622:	c5 fb 10 25 ce a0 00 	vmovsd 0xa0ce(%rip),%xmm4        # 4106f8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xd8>
  406629:	00 
  40662a:	49 bb f1 f0 f0 f0 f0 	movabs $0xf0f0f0f0f0f0f0f1,%r11
  406631:	f0 f0 f0 
  406634:	49 ba c5 4e ec c4 4e 	movabs $0x4ec4ec4ec4ec4ec5,%r10
  40663b:	ec c4 4e 
  40663e:	66 90                	xchg   %ax,%ax
  406640:	48 89 c8             	mov    %rcx,%rax
  406643:	49 f7 e3             	mul    %r11
  406646:	48 c7 04 cf 00 00 00 	movq   $0x0,(%rdi,%rcx,8)
  40664d:	00 
  40664e:	48 89 d0             	mov    %rdx,%rax
  406651:	48 c1 e8 04          	shr    $0x4,%rax
  406655:	48 83 e2 f0          	and    $0xfffffffffffffff0,%rdx
  406659:	48 01 c2             	add    %rax,%rdx
  40665c:	48 89 c8             	mov    %rcx,%rax
  40665f:	48 29 d0             	sub    %rdx,%rax
  406662:	c4 e1 eb 2a c0       	vcvtsi2sd %rax,%xmm2,%xmm0
  406667:	48 89 c8             	mov    %rcx,%rax
  40666a:	49 f7 e2             	mul    %r10
  40666d:	c4 e2 e1 99 c1       	vfmadd132sd %xmm1,%xmm3,%xmm0
  406672:	48 c1 ea 02          	shr    $0x2,%rdx
  406676:	48 8d 04 52          	lea    (%rdx,%rdx,2),%rax
  40667a:	48 8d 14 82          	lea    (%rdx,%rax,4),%rdx
  40667e:	48 89 c8             	mov    %rcx,%rax
  406681:	48 29 d0             	sub    %rdx,%rax
  406684:	c4 c1 7b 11 04 c8    	vmovsd %xmm0,(%r8,%rcx,8)
  40668a:	c4 e1 eb 2a c0       	vcvtsi2sd %rax,%xmm2,%xmm0
  40668f:	c4 e2 d9 9d c1       	vfnmadd132sd %xmm1,%xmm4,%xmm0
  406694:	c4 c1 7b 11 04 c9    	vmovsd %xmm0,(%r9,%rcx,8)
  40669a:	48 ff c1             	inc    %rcx
  40669d:	48 39 ce             	cmp    %rcx,%rsi
  4066a0:	75 9e                	jne    406640 <main._omp_fn.1+0xa0>
  4066a2:	5b                   	pop    %rbx
  4066a3:	5d                   	pop    %rbp
  4066a4:	41 5c                	pop    %r12
  4066a6:	c3                   	retq   
  4066a7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  4066ae:	00 00 
  4066b0:	48 ff c0             	inc    %rax
  4066b3:	31 d2                	xor    %edx,%edx
  4066b5:	e9 1f ff ff ff       	jmpq   4065d9 <main._omp_fn.1+0x39>
  4066ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4066c0:	49 b9 f1 f0 f0 f0 f0 	movabs $0xf0f0f0f0f0f0f0f1,%r9
  4066c7:	f0 f0 f0 
  4066ca:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4066d0:	48 89 c8             	mov    %rcx,%rax
  4066d3:	49 f7 e1             	mul    %r9
  4066d6:	48 c7 04 cf 00 00 00 	movq   $0x0,(%rdi,%rcx,8)
  4066dd:	00 
  4066de:	48 89 d0             	mov    %rdx,%rax
  4066e1:	48 c1 e8 04          	shr    $0x4,%rax
  4066e5:	48 83 e2 f0          	and    $0xfffffffffffffff0,%rdx
  4066e9:	48 01 c2             	add    %rax,%rdx
  4066ec:	48 89 c8             	mov    %rcx,%rax
  4066ef:	48 29 d0             	sub    %rdx,%rax
  4066f2:	c4 e1 eb 2a c0       	vcvtsi2sd %rax,%xmm2,%xmm0
  4066f7:	c4 e2 e1 99 c1       	vfmadd132sd %xmm1,%xmm3,%xmm0
  4066fc:	c4 c1 7b 11 04 c8    	vmovsd %xmm0,(%r8,%rcx,8)
  406702:	48 ff c1             	inc    %rcx
  406705:	48 39 ce             	cmp    %rcx,%rsi
  406708:	75 c6                	jne    4066d0 <main._omp_fn.1+0x130>
  40670a:	5b                   	pop    %rbx
  40670b:	5d                   	pop    %rbp
  40670c:	41 5c                	pop    %r12
  40670e:	c3                   	retq   
  40670f:	90                   	nop

0000000000406710 <main._omp_fn.0>:
  406710:	53                   	push   %rbx
  406711:	48 89 fb             	mov    %rdi,%rbx
  406714:	e8 47 c9 ff ff       	callq  403060 <GOMP_single_start@plt>
  406719:	84 c0                	test   %al,%al
  40671b:	74 0e                	je     40672b <main._omp_fn.0+0x1b>
  40671d:	e8 8e cd ff ff       	callq  4034b0 <omp_get_num_threads@plt>
  406722:	41 89 c0             	mov    %eax,%r8d
  406725:	48 8b 03             	mov    (%rbx),%rax
  406728:	44 89 00             	mov    %r8d,(%rax)
  40672b:	5b                   	pop    %rbx
  40672c:	e9 5f cd ff ff       	jmpq   403490 <GOMP_barrier@plt>
  406731:	66 66 2e 0f 1f 84 00 	data16 nopw %cs:0x0(%rax,%rax,1)
  406738:	00 00 00 00 
  40673c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000406740 <_ZZ4mainENKUlmE_clEm._omp_fn.0>:
  406740:	55                   	push   %rbp
  406741:	48 89 e5             	mov    %rsp,%rbp
  406744:	41 55                	push   %r13
  406746:	41 54                	push   %r12
  406748:	53                   	push   %rbx
  406749:	4c 8b 27             	mov    (%rdi),%r12
  40674c:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  406750:	49 8b 44 24 20       	mov    0x20(%r12),%rax
  406755:	4c 8b 28             	mov    (%rax),%r13
  406758:	4d 85 ed             	test   %r13,%r13
  40675b:	0f 84 42 01 00 00    	je     4068a3 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x163>
  406761:	e8 4a cd ff ff       	callq  4034b0 <omp_get_num_threads@plt>
  406766:	89 c3                	mov    %eax,%ebx
  406768:	e8 93 cc ff ff       	callq  403400 <omp_get_thread_num@plt>
  40676d:	48 63 c8             	movslq %eax,%rcx
  406770:	48 63 f3             	movslq %ebx,%rsi
  406773:	4c 89 e8             	mov    %r13,%rax
  406776:	31 d2                	xor    %edx,%edx
  406778:	48 f7 f6             	div    %rsi
  40677b:	48 39 d1             	cmp    %rdx,%rcx
  40677e:	0f 82 2c 01 00 00    	jb     4068b0 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x170>
  406784:	48 0f af c8          	imul   %rax,%rcx
  406788:	48 01 ca             	add    %rcx,%rdx
  40678b:	48 8d 0c 10          	lea    (%rax,%rdx,1),%rcx
  40678f:	48 39 ca             	cmp    %rcx,%rdx
  406792:	0f 83 0b 01 00 00    	jae    4068a3 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x163>
  406798:	4d 8b 44 24 28       	mov    0x28(%r12),%r8
  40679d:	49 8b 7c 24 38       	mov    0x38(%r12),%rdi
  4067a2:	4d 8b 08             	mov    (%r8),%r9
  4067a5:	48 8b 3f             	mov    (%rdi),%rdi
  4067a8:	4c 8d 04 d5 00 00 00 	lea    0x0(,%rdx,8),%r8
  4067af:	00 
  4067b0:	49 8b 74 24 30       	mov    0x30(%r12),%rsi
  4067b5:	4f 8d 14 01          	lea    (%r9,%r8,1),%r10
  4067b9:	4d 8d 58 08          	lea    0x8(%r8),%r11
  4067bd:	4e 8d 24 1f          	lea    (%rdi,%r11,1),%r12
  4067c1:	4c 89 d3             	mov    %r10,%rbx
  4067c4:	4c 29 e3             	sub    %r12,%rbx
  4067c7:	48 8b 36             	mov    (%rsi),%rsi
  4067ca:	48 83 fb 10          	cmp    $0x10,%rbx
  4067ce:	0f 97 c3             	seta   %bl
  4067d1:	4d 89 d4             	mov    %r10,%r12
  4067d4:	49 01 f3             	add    %rsi,%r11
  4067d7:	4d 29 dc             	sub    %r11,%r12
  4067da:	49 83 fc 10          	cmp    $0x10,%r12
  4067de:	41 0f 97 c3          	seta   %r11b
  4067e2:	44 84 db             	test   %r11b,%bl
  4067e5:	0f 84 d5 00 00 00    	je     4068c0 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x180>
  4067eb:	48 83 f8 01          	cmp    $0x1,%rax
  4067ef:	0f 84 cb 00 00 00    	je     4068c0 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x180>
  4067f5:	48 8d 48 ff          	lea    -0x1(%rax),%rcx
  4067f9:	48 83 f9 02          	cmp    $0x2,%rcx
  4067fd:	0f 86 f2 00 00 00    	jbe    4068f5 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x1b5>
  406803:	49 89 c3             	mov    %rax,%r11
  406806:	49 c1 eb 02          	shr    $0x2,%r11
  40680a:	c4 e2 7d 19 0d ed 9e 	vbroadcastsd 0x9eed(%rip),%ymm1        # 410700 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  406811:	00 00 
  406813:	4a 8d 1c 06          	lea    (%rsi,%r8,1),%rbx
  406817:	49 c1 e3 05          	shl    $0x5,%r11
  40681b:	49 01 f8             	add    %rdi,%r8
  40681e:	31 c9                	xor    %ecx,%ecx
  406820:	c4 c1 7d 10 04 08    	vmovupd (%r8,%rcx,1),%ymm0
  406826:	c4 e2 f5 a8 04 0b    	vfmadd213pd (%rbx,%rcx,1),%ymm1,%ymm0
  40682c:	c4 c1 7d 11 04 0a    	vmovupd %ymm0,(%r10,%rcx,1)
  406832:	48 83 c1 20          	add    $0x20,%rcx
  406836:	49 39 cb             	cmp    %rcx,%r11
  406839:	75 e5                	jne    406820 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0xe0>
  40683b:	49 89 c0             	mov    %rax,%r8
  40683e:	49 83 e0 fc          	and    $0xfffffffffffffffc,%r8
  406842:	4c 01 c2             	add    %r8,%rdx
  406845:	48 89 d1             	mov    %rdx,%rcx
  406848:	4c 39 c0             	cmp    %r8,%rax
  40684b:	0f 84 9f 00 00 00    	je     4068f0 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x1b0>
  406851:	4c 29 c0             	sub    %r8,%rax
  406854:	48 83 f8 01          	cmp    $0x1,%rax
  406858:	0f 84 9f 00 00 00    	je     4068fd <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x1bd>
  40685e:	c5 f8 77             	vzeroupper 
  406861:	c5 f9 10 04 d7       	vmovupd (%rdi,%rdx,8),%xmm0
  406866:	c5 f9 10 1c d6       	vmovupd (%rsi,%rdx,8),%xmm3
  40686b:	62 f2 e5 18 98 05 8b 	vfmadd132pd 0x9e8b(%rip){1to2},%xmm3,%xmm0        # 410700 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  406872:	9e 00 00 
  406875:	c4 c1 79 11 04 d1    	vmovupd %xmm0,(%r9,%rdx,8)
  40687b:	48 89 c2             	mov    %rax,%rdx
  40687e:	48 83 e2 fe          	and    $0xfffffffffffffffe,%rdx
  406882:	48 01 d1             	add    %rdx,%rcx
  406885:	48 39 d0             	cmp    %rdx,%rax
  406888:	74 19                	je     4068a3 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x163>
  40688a:	c5 fb 10 04 cf       	vmovsd (%rdi,%rcx,8),%xmm0
  40688f:	c5 fb 10 14 ce       	vmovsd (%rsi,%rcx,8),%xmm2
  406894:	c4 e2 e9 99 05 63 9e 	vfmadd132sd 0x9e63(%rip),%xmm2,%xmm0        # 410700 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  40689b:	00 00 
  40689d:	c4 c1 7b 11 04 c9    	vmovsd %xmm0,(%r9,%rcx,8)
  4068a3:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  4068a7:	5b                   	pop    %rbx
  4068a8:	41 5c                	pop    %r12
  4068aa:	41 5d                	pop    %r13
  4068ac:	5d                   	pop    %rbp
  4068ad:	c3                   	retq   
  4068ae:	66 90                	xchg   %ax,%ax
  4068b0:	48 ff c0             	inc    %rax
  4068b3:	31 d2                	xor    %edx,%edx
  4068b5:	e9 ca fe ff ff       	jmpq   406784 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x44>
  4068ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4068c0:	c5 fb 10 0d 38 9e 00 	vmovsd 0x9e38(%rip),%xmm1        # 410700 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  4068c7:	00 
  4068c8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  4068cf:	00 
  4068d0:	c5 fb 10 04 d7       	vmovsd (%rdi,%rdx,8),%xmm0
  4068d5:	c4 e2 f1 a9 04 d6    	vfmadd213sd (%rsi,%rdx,8),%xmm1,%xmm0
  4068db:	c4 c1 7b 11 04 d1    	vmovsd %xmm0,(%r9,%rdx,8)
  4068e1:	48 ff c2             	inc    %rdx
  4068e4:	48 39 d1             	cmp    %rdx,%rcx
  4068e7:	75 e7                	jne    4068d0 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x190>
  4068e9:	eb b8                	jmp    4068a3 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x163>
  4068eb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  4068f0:	c5 f8 77             	vzeroupper 
  4068f3:	eb ae                	jmp    4068a3 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x163>
  4068f5:	48 89 d1             	mov    %rdx,%rcx
  4068f8:	e9 64 ff ff ff       	jmpq   406861 <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x121>
  4068fd:	c5 f8 77             	vzeroupper 
  406900:	eb 88                	jmp    40688a <_ZZ4mainENKUlmE_clEm._omp_fn.0+0x14a>
  406902:	66 66 2e 0f 1f 84 00 	data16 nopw %cs:0x0(%rax,%rax,1)
  406909:	00 00 00 00 
  40690d:	0f 1f 00             	nopl   (%rax)

0000000000406910 <_ZZ4mainENKUlmE_clEm._omp_fn.2>:
  406910:	55                   	push   %rbp
  406911:	48 89 e5             	mov    %rsp,%rbp
  406914:	41 55                	push   %r13
  406916:	41 54                	push   %r12
  406918:	53                   	push   %rbx
  406919:	4c 8b 2f             	mov    (%rdi),%r13
  40691c:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  406920:	49 8b 45 20          	mov    0x20(%r13),%rax
  406924:	4c 8b 20             	mov    (%rax),%r12
  406927:	4d 85 e4             	test   %r12,%r12
  40692a:	0f 84 e6 00 00 00    	je     406a16 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x106>
  406930:	e8 7b cb ff ff       	callq  4034b0 <omp_get_num_threads@plt>
  406935:	89 c3                	mov    %eax,%ebx
  406937:	e8 c4 ca ff ff       	callq  403400 <omp_get_thread_num@plt>
  40693c:	48 63 c8             	movslq %eax,%rcx
  40693f:	48 63 f3             	movslq %ebx,%rsi
  406942:	4c 89 e0             	mov    %r12,%rax
  406945:	31 d2                	xor    %edx,%edx
  406947:	48 f7 f6             	div    %rsi
  40694a:	48 39 d1             	cmp    %rdx,%rcx
  40694d:	0f 82 ed 00 00 00    	jb     406a40 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x130>
  406953:	48 0f af c8          	imul   %rax,%rcx
  406957:	48 01 ca             	add    %rcx,%rdx
  40695a:	48 8d 0c 10          	lea    (%rax,%rdx,1),%rcx
  40695e:	48 39 ca             	cmp    %rcx,%rdx
  406961:	0f 83 af 00 00 00    	jae    406a16 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x106>
  406967:	49 8b 7d 28          	mov    0x28(%r13),%rdi
  40696b:	49 8b 75 30          	mov    0x30(%r13),%rsi
  40696f:	48 8b 3f             	mov    (%rdi),%rdi
  406972:	4c 8d 04 d5 00 00 00 	lea    0x0(,%rdx,8),%r8
  406979:	00 
  40697a:	48 8b 36             	mov    (%rsi),%rsi
  40697d:	4e 8d 14 07          	lea    (%rdi,%r8,1),%r10
  406981:	4e 8d 5c 06 08       	lea    0x8(%rsi,%r8,1),%r11
  406986:	4d 89 d1             	mov    %r10,%r9
  406989:	4d 29 d9             	sub    %r11,%r9
  40698c:	49 83 f9 10          	cmp    $0x10,%r9
  406990:	0f 86 92 00 00 00    	jbe    406a28 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x118>
  406996:	48 83 f8 01          	cmp    $0x1,%rax
  40699a:	0f 84 88 00 00 00    	je     406a28 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x118>
  4069a0:	48 8d 48 ff          	lea    -0x1(%rax),%rcx
  4069a4:	48 83 f9 02          	cmp    $0x2,%rcx
  4069a8:	0f 86 a7 00 00 00    	jbe    406a55 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x145>
  4069ae:	49 89 c1             	mov    %rax,%r9
  4069b1:	49 c1 e9 02          	shr    $0x2,%r9
  4069b5:	49 01 f0             	add    %rsi,%r8
  4069b8:	49 c1 e1 05          	shl    $0x5,%r9
  4069bc:	31 c9                	xor    %ecx,%ecx
  4069be:	66 90                	xchg   %ax,%ax
  4069c0:	c4 c1 7d 10 0c 08    	vmovupd (%r8,%rcx,1),%ymm1
  4069c6:	c4 c1 7d 11 0c 0a    	vmovupd %ymm1,(%r10,%rcx,1)
  4069cc:	48 83 c1 20          	add    $0x20,%rcx
  4069d0:	49 39 c9             	cmp    %rcx,%r9
  4069d3:	75 eb                	jne    4069c0 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0xb0>
  4069d5:	49 89 c0             	mov    %rax,%r8
  4069d8:	49 83 e0 fc          	and    $0xfffffffffffffffc,%r8
  4069dc:	4c 01 c2             	add    %r8,%rdx
  4069df:	48 89 d1             	mov    %rdx,%rcx
  4069e2:	4c 39 c0             	cmp    %r8,%rax
  4069e5:	74 69                	je     406a50 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x140>
  4069e7:	4c 29 c0             	sub    %r8,%rax
  4069ea:	48 83 f8 01          	cmp    $0x1,%rax
  4069ee:	74 6a                	je     406a5a <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x14a>
  4069f0:	c5 f8 77             	vzeroupper 
  4069f3:	c5 f9 10 14 d6       	vmovupd (%rsi,%rdx,8),%xmm2
  4069f8:	c5 f9 11 14 d7       	vmovupd %xmm2,(%rdi,%rdx,8)
  4069fd:	48 89 c2             	mov    %rax,%rdx
  406a00:	48 83 e2 fe          	and    $0xfffffffffffffffe,%rdx
  406a04:	48 01 d1             	add    %rdx,%rcx
  406a07:	48 39 d0             	cmp    %rdx,%rax
  406a0a:	74 0a                	je     406a16 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x106>
  406a0c:	c5 fb 10 04 ce       	vmovsd (%rsi,%rcx,8),%xmm0
  406a11:	c5 fb 11 04 cf       	vmovsd %xmm0,(%rdi,%rcx,8)
  406a16:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  406a1a:	5b                   	pop    %rbx
  406a1b:	41 5c                	pop    %r12
  406a1d:	41 5d                	pop    %r13
  406a1f:	5d                   	pop    %rbp
  406a20:	c3                   	retq   
  406a21:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  406a28:	c5 fb 10 04 d6       	vmovsd (%rsi,%rdx,8),%xmm0
  406a2d:	c5 fb 11 04 d7       	vmovsd %xmm0,(%rdi,%rdx,8)
  406a32:	48 ff c2             	inc    %rdx
  406a35:	48 39 d1             	cmp    %rdx,%rcx
  406a38:	75 ee                	jne    406a28 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x118>
  406a3a:	eb da                	jmp    406a16 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x106>
  406a3c:	0f 1f 40 00          	nopl   0x0(%rax)
  406a40:	48 ff c0             	inc    %rax
  406a43:	31 d2                	xor    %edx,%edx
  406a45:	e9 09 ff ff ff       	jmpq   406953 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x43>
  406a4a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  406a50:	c5 f8 77             	vzeroupper 
  406a53:	eb c1                	jmp    406a16 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0x106>
  406a55:	48 89 d1             	mov    %rdx,%rcx
  406a58:	eb 99                	jmp    4069f3 <_ZZ4mainENKUlmE_clEm._omp_fn.2+0xe3>
  406a5a:	c5 f8 77             	vzeroupper 
  406a5d:	eb ad                	jmp    406a0c <_ZZ4mainENKUlmE_clEm._omp_fn.2+0xfc>
  406a5f:	90                   	nop

0000000000406a60 <_ZZ4mainENKUlmE_clEm._omp_fn.5>:
  406a60:	55                   	push   %rbp
  406a61:	48 89 e5             	mov    %rsp,%rbp
  406a64:	41 55                	push   %r13
  406a66:	41 54                	push   %r12
  406a68:	49 89 fc             	mov    %rdi,%r12
  406a6b:	53                   	push   %rbx
  406a6c:	48 83 e4 c0          	and    $0xffffffffffffffc0,%rsp
  406a70:	48 81 ec 80 19 00 00 	sub    $0x1980,%rsp
  406a77:	48 8b 1f             	mov    (%rdi),%rbx
  406a7a:	48 8b 83 b8 00 00 00 	mov    0xb8(%rbx),%rax
  406a81:	80 38 00             	cmpb   $0x0,(%rax)
  406a84:	75 10                	jne    406a96 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x36>
  406a86:	48 8b 83 c0 00 00 00 	mov    0xc0(%rbx),%rax
  406a8d:	80 38 00             	cmpb   $0x0,(%rax)
  406a90:	0f 84 7a 10 00 00    	je     407b10 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x10b0>
  406a96:	64 80 3c 25 f0 ff ff 	cmpb   $0x0,%fs:0xfffffffffffffff0
  406a9d:	ff 00 
  406a9f:	0f 84 b6 13 00 00    	je     407e5b <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x13fb>
  406aa5:	64 0f b6 04 25 f8 ff 	movzbl %fs:0xfffffffffffffff8,%eax
  406aac:	ff ff 
  406aae:	84 c0                	test   %al,%al
  406ab0:	75 39                	jne    406aeb <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x8b>
  406ab2:	48 8b 1d 67 9d 00 00 	mov    0x9d67(%rip),%rbx        # 410820 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x200>
  406ab9:	41 bd 01 00 00 00    	mov    $0x1,%r13d
  406abf:	e8 dc c6 ff ff       	callq  4031a0 <GOMP_atomic_start@plt>
  406ac4:	c4 e1 f9 6e f3       	vmovq  %rbx,%xmm6
  406ac9:	c4 c1 4b 58 44 24 38 	vaddsd 0x38(%r12),%xmm6,%xmm0
  406ad0:	45 09 6c 24 40       	or     %r13d,0x40(%r12)
  406ad5:	c4 c1 7b 11 44 24 38 	vmovsd %xmm0,0x38(%r12)
  406adc:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  406ae0:	5b                   	pop    %rbx
  406ae1:	41 5c                	pop    %r12
  406ae3:	41 5d                	pop    %r13
  406ae5:	5d                   	pop    %rbp
  406ae6:	e9 55 c7 ff ff       	jmpq   403240 <GOMP_atomic_end@plt>
  406aeb:	48 8b 05 16 9c 00 00 	mov    0x9c16(%rip),%rax        # 410708 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe8>
  406af2:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  406af6:	c5 f9 7f 84 24 50 01 	vmovdqa %xmm0,0x150(%rsp)
  406afd:	00 00 
  406aff:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  406b06:	00 
  406b07:	b8 10 10 00 00       	mov    $0x1010,%eax
  406b0c:	c5 f9 7f 84 24 70 01 	vmovdqa %xmm0,0x170(%rsp)
  406b13:	00 00 
  406b15:	c5 f9 7f 84 24 40 01 	vmovdqa %xmm0,0x140(%rsp)
  406b1c:	00 00 
  406b1e:	c7 84 24 58 01 00 00 	movl   $0x400040,0x158(%rsp)
  406b25:	40 00 40 00 
  406b29:	c6 84 24 40 01 00 00 	movb   $0x1,0x140(%rsp)
  406b30:	01 
  406b31:	c7 84 24 70 01 00 00 	movl   $0x10101010,0x170(%rsp)
  406b38:	10 10 10 10 
  406b3c:	66 89 84 24 74 01 00 	mov    %ax,0x174(%rsp)
  406b43:	00 
  406b44:	c5 f9 7f 84 24 60 01 	vmovdqa %xmm0,0x160(%rsp)
  406b4b:	00 00 
  406b4d:	c4 e2 78 49 84 24 40 	ldtilecfg 0x140(%rsp)
  406b54:	01 00 00 
  406b57:	48 8b 83 b8 00 00 00 	mov    0xb8(%rbx),%rax
  406b5e:	80 38 00             	cmpb   $0x0,(%rax)
  406b61:	0f 84 26 13 00 00    	je     407e8d <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x142d>
  406b67:	c4 e2 7d 79 05 02 9d 	vpbroadcastw 0x9d02(%rip),%ymm0        # 410872 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x252>
  406b6e:	00 00 
  406b70:	48 8d 94 24 80 01 00 	lea    0x180(%rsp),%rdx
  406b77:	00 
  406b78:	c5 fd 7f 84 24 80 01 	vmovdqa %ymm0,0x180(%rsp)
  406b7f:	00 00 
  406b81:	c5 fd 7f 84 24 a0 01 	vmovdqa %ymm0,0x1a0(%rsp)
  406b88:	00 00 
  406b8a:	c5 fd 7f 84 24 c0 01 	vmovdqa %ymm0,0x1c0(%rsp)
  406b91:	00 00 
  406b93:	c5 fd 7f 84 24 e0 01 	vmovdqa %ymm0,0x1e0(%rsp)
  406b9a:	00 00 
  406b9c:	c5 fd 7f 84 24 00 02 	vmovdqa %ymm0,0x200(%rsp)
  406ba3:	00 00 
  406ba5:	c5 fd 7f 84 24 20 02 	vmovdqa %ymm0,0x220(%rsp)
  406bac:	00 00 
  406bae:	c5 fd 7f 84 24 40 02 	vmovdqa %ymm0,0x240(%rsp)
  406bb5:	00 00 
  406bb7:	c5 fd 7f 84 24 60 02 	vmovdqa %ymm0,0x260(%rsp)
  406bbe:	00 00 
  406bc0:	c5 fd 7f 84 24 80 02 	vmovdqa %ymm0,0x280(%rsp)
  406bc7:	00 00 
  406bc9:	c5 fd 7f 84 24 a0 02 	vmovdqa %ymm0,0x2a0(%rsp)
  406bd0:	00 00 
  406bd2:	c5 fd 7f 84 24 c0 02 	vmovdqa %ymm0,0x2c0(%rsp)
  406bd9:	00 00 
  406bdb:	c5 fd 7f 84 24 e0 02 	vmovdqa %ymm0,0x2e0(%rsp)
  406be2:	00 00 
  406be4:	c5 fd 7f 84 24 00 03 	vmovdqa %ymm0,0x300(%rsp)
  406beb:	00 00 
  406bed:	c5 fd 7f 84 24 20 03 	vmovdqa %ymm0,0x320(%rsp)
  406bf4:	00 00 
  406bf6:	c5 fd 7f 84 24 40 03 	vmovdqa %ymm0,0x340(%rsp)
  406bfd:	00 00 
  406bff:	c5 fd 7f 84 24 60 03 	vmovdqa %ymm0,0x360(%rsp)
  406c06:	00 00 
  406c08:	c5 fd 7f 84 24 80 03 	vmovdqa %ymm0,0x380(%rsp)
  406c0f:	00 00 
  406c11:	c5 fd 7f 84 24 a0 03 	vmovdqa %ymm0,0x3a0(%rsp)
  406c18:	00 00 
  406c1a:	c5 fd 7f 84 24 c0 03 	vmovdqa %ymm0,0x3c0(%rsp)
  406c21:	00 00 
  406c23:	c5 fd 7f 84 24 e0 03 	vmovdqa %ymm0,0x3e0(%rsp)
  406c2a:	00 00 
  406c2c:	c5 fd 7f 84 24 00 04 	vmovdqa %ymm0,0x400(%rsp)
  406c33:	00 00 
  406c35:	c5 fd 7f 84 24 20 04 	vmovdqa %ymm0,0x420(%rsp)
  406c3c:	00 00 
  406c3e:	c5 fd 7f 84 24 40 04 	vmovdqa %ymm0,0x440(%rsp)
  406c45:	00 00 
  406c47:	c5 fd 7f 84 24 60 04 	vmovdqa %ymm0,0x460(%rsp)
  406c4e:	00 00 
  406c50:	c5 fd 7f 84 24 80 04 	vmovdqa %ymm0,0x480(%rsp)
  406c57:	00 00 
  406c59:	c5 fd 7f 84 24 a0 04 	vmovdqa %ymm0,0x4a0(%rsp)
  406c60:	00 00 
  406c62:	c5 fd 7f 84 24 c0 04 	vmovdqa %ymm0,0x4c0(%rsp)
  406c69:	00 00 
  406c6b:	c5 fd 7f 84 24 e0 04 	vmovdqa %ymm0,0x4e0(%rsp)
  406c72:	00 00 
  406c74:	c5 fd 7f 84 24 00 05 	vmovdqa %ymm0,0x500(%rsp)
  406c7b:	00 00 
  406c7d:	c5 fd 7f 84 24 20 05 	vmovdqa %ymm0,0x520(%rsp)
  406c84:	00 00 
  406c86:	c5 fd 7f 84 24 40 05 	vmovdqa %ymm0,0x540(%rsp)
  406c8d:	00 00 
  406c8f:	b8 40 00 00 00       	mov    $0x40,%eax
  406c94:	c5 fd 7f 84 24 60 05 	vmovdqa %ymm0,0x560(%rsp)
  406c9b:	00 00 
  406c9d:	c5 fd 7f 84 24 80 05 	vmovdqa %ymm0,0x580(%rsp)
  406ca4:	00 00 
  406ca6:	c5 fd 7f 84 24 a0 05 	vmovdqa %ymm0,0x5a0(%rsp)
  406cad:	00 00 
  406caf:	c5 fd 7f 84 24 c0 05 	vmovdqa %ymm0,0x5c0(%rsp)
  406cb6:	00 00 
  406cb8:	c5 fd 7f 84 24 e0 05 	vmovdqa %ymm0,0x5e0(%rsp)
  406cbf:	00 00 
  406cc1:	c5 fd 7f 84 24 00 06 	vmovdqa %ymm0,0x600(%rsp)
  406cc8:	00 00 
  406cca:	c5 fd 7f 84 24 20 06 	vmovdqa %ymm0,0x620(%rsp)
  406cd1:	00 00 
  406cd3:	c5 fd 7f 84 24 40 06 	vmovdqa %ymm0,0x640(%rsp)
  406cda:	00 00 
  406cdc:	c5 fd 7f 84 24 60 06 	vmovdqa %ymm0,0x660(%rsp)
  406ce3:	00 00 
  406ce5:	c5 fd 7f 84 24 80 06 	vmovdqa %ymm0,0x680(%rsp)
  406cec:	00 00 
  406cee:	c5 fd 7f 84 24 a0 06 	vmovdqa %ymm0,0x6a0(%rsp)
  406cf5:	00 00 
  406cf7:	c5 fd 7f 84 24 c0 06 	vmovdqa %ymm0,0x6c0(%rsp)
  406cfe:	00 00 
  406d00:	c5 fd 7f 84 24 e0 06 	vmovdqa %ymm0,0x6e0(%rsp)
  406d07:	00 00 
  406d09:	c5 fd 7f 84 24 00 07 	vmovdqa %ymm0,0x700(%rsp)
  406d10:	00 00 
  406d12:	c5 fd 7f 84 24 20 07 	vmovdqa %ymm0,0x720(%rsp)
  406d19:	00 00 
  406d1b:	c5 fd 7f 84 24 40 07 	vmovdqa %ymm0,0x740(%rsp)
  406d22:	00 00 
  406d24:	c5 fd 7f 84 24 60 07 	vmovdqa %ymm0,0x760(%rsp)
  406d2b:	00 00 
  406d2d:	c5 fd 7f 84 24 80 07 	vmovdqa %ymm0,0x780(%rsp)
  406d34:	00 00 
  406d36:	c5 fd 7f 84 24 a0 07 	vmovdqa %ymm0,0x7a0(%rsp)
  406d3d:	00 00 
  406d3f:	c5 fd 7f 84 24 c0 07 	vmovdqa %ymm0,0x7c0(%rsp)
  406d46:	00 00 
  406d48:	c5 fd 7f 84 24 e0 07 	vmovdqa %ymm0,0x7e0(%rsp)
  406d4f:	00 00 
  406d51:	c5 fd 7f 84 24 00 08 	vmovdqa %ymm0,0x800(%rsp)
  406d58:	00 00 
  406d5a:	c5 fd 7f 84 24 20 08 	vmovdqa %ymm0,0x820(%rsp)
  406d61:	00 00 
  406d63:	c5 fd 7f 84 24 40 08 	vmovdqa %ymm0,0x840(%rsp)
  406d6a:	00 00 
  406d6c:	c5 fd 7f 84 24 60 08 	vmovdqa %ymm0,0x860(%rsp)
  406d73:	00 00 
  406d75:	c5 fd 7f 84 24 80 08 	vmovdqa %ymm0,0x880(%rsp)
  406d7c:	00 00 
  406d7e:	c5 fd 7f 84 24 a0 08 	vmovdqa %ymm0,0x8a0(%rsp)
  406d85:	00 00 
  406d87:	c5 fd 7f 84 24 c0 08 	vmovdqa %ymm0,0x8c0(%rsp)
  406d8e:	00 00 
  406d90:	c5 fd 7f 84 24 e0 08 	vmovdqa %ymm0,0x8e0(%rsp)
  406d97:	00 00 
  406d99:	c5 fd 7f 84 24 00 09 	vmovdqa %ymm0,0x900(%rsp)
  406da0:	00 00 
  406da2:	c5 fd 7f 84 24 20 09 	vmovdqa %ymm0,0x920(%rsp)
  406da9:	00 00 
  406dab:	c5 fd 7f 84 24 40 09 	vmovdqa %ymm0,0x940(%rsp)
  406db2:	00 00 
  406db4:	c5 fd 7f 84 24 60 09 	vmovdqa %ymm0,0x960(%rsp)
  406dbb:	00 00 
  406dbd:	c4 e2 7b 4b 24 02    	tileloadd (%rdx,%rax,1),%tmm4
  406dc3:	48 8d 94 24 80 05 00 	lea    0x580(%rsp),%rdx
  406dca:	00 
  406dcb:	c4 e2 7b 4b 2c 02    	tileloadd (%rdx,%rax,1),%tmm5
  406dd1:	ba 00 04 00 00       	mov    $0x400,%edx
  406dd6:	c4 e2 7b 49 c0       	tilezero %tmm0
  406ddb:	c4 e2 7b 49 c8       	tilezero %tmm1
  406de0:	c4 e2 7b 49 d0       	tilezero %tmm2
  406de5:	c4 e2 7b 49 d8       	tilezero %tmm3
  406dea:	b8 00 01 00 00       	mov    $0x100,%eax
  406def:	90                   	nop
  406df0:	c4 e2 52 5c c4       	tdpbf16ps %tmm5,%tmm4,%tmm0
  406df5:	c4 e2 52 5c cc       	tdpbf16ps %tmm5,%tmm4,%tmm1
  406dfa:	c4 e2 52 5c d4       	tdpbf16ps %tmm5,%tmm4,%tmm2
  406dff:	c4 e2 52 5c dc       	tdpbf16ps %tmm5,%tmm4,%tmm3
  406e04:	ff c8                	dec    %eax
  406e06:	75 e8                	jne    406df0 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x390>
  406e08:	ff ca                	dec    %edx
  406e0a:	75 ca                	jne    406dd6 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x376>
  406e0c:	48 8d 8c 24 80 09 00 	lea    0x980(%rsp),%rcx
  406e13:	00 
  406e14:	b8 40 00 00 00       	mov    $0x40,%eax
  406e19:	c4 e2 7a 4b 04 01    	tilestored %tmm0,(%rcx,%rax,1)
  406e1f:	48 8d 94 24 80 0d 00 	lea    0xd80(%rsp),%rdx
  406e26:	00 
  406e27:	c4 e2 7a 4b 0c 02    	tilestored %tmm1,(%rdx,%rax,1)
  406e2d:	48 8d 94 24 80 11 00 	lea    0x1180(%rsp),%rdx
  406e34:	00 
  406e35:	c4 e2 7a 4b 14 02    	tilestored %tmm2,(%rdx,%rax,1)
  406e3b:	48 8d 94 24 80 15 00 	lea    0x1580(%rsp),%rdx
  406e42:	00 
  406e43:	c4 e2 7a 4b 1c 02    	tilestored %tmm3,(%rdx,%rax,1)
  406e49:	62 61 7d 28 6f 05 ad 	vmovdqa32 0x99ad(%rip),%ymm24        # 410800 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1e0>
  406e50:	99 00 00 
  406e53:	62 61 7d 28 6f 0d 83 	vmovdqa32 0x9983(%rip),%ymm25        # 4107e0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1c0>
  406e5a:	99 00 00 
  406e5d:	c4 e2 7d 58 3d 9a 99 	vpbroadcastd 0x999a(%rip),%ymm7        # 410800 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1e0>
  406e64:	00 00 
  406e66:	48 8b 1d b3 99 00 00 	mov    0x99b3(%rip),%rbx        # 410820 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x200>
  406e6d:	62 e2 7d 28 18 3d cd 	vbroadcastss 0x99cd(%rip),%ymm23        # 410844 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x224>
  406e74:	99 00 00 
  406e77:	62 01 7d 28 6f d0    	vmovdqa32 %ymm24,%ymm26
  406e7d:	45 31 ed             	xor    %r13d,%r13d
  406e80:	c5 fd 7f bc 24 20 01 	vmovdqa %ymm7,0x120(%rsp)
  406e87:	00 00 
  406e89:	62 01 7d 28 6f c1    	vmovdqa32 %ymm25,%ymm24
  406e8f:	48 81 c1 00 04 00 00 	add    $0x400,%rcx
  406e96:	48 8d 91 00 fc ff ff 	lea    -0x400(%rcx),%rdx
  406e9d:	62 01 25 00 ef db    	vpxord %xmm27,%xmm27,%xmm27
  406ea3:	c5 fc 28 72 20       	vmovaps 0x20(%rdx),%ymm6
  406ea8:	c5 fc 28 1a          	vmovaps (%rdx),%ymm3
  406eac:	62 b3 7d 28 19 f4 01 	vextractf32x4 $0x1,%ymm6,%xmm20
  406eb3:	c5 fc 28 72 40       	vmovaps 0x40(%rdx),%ymm6
  406eb8:	62 b3 7d 28 19 dd 01 	vextractf32x4 $0x1,%ymm3,%xmm21
  406ebf:	c4 e3 7d 19 f1 01    	vextractf128 $0x1,%ymm6,%xmm1
  406ec5:	c5 fc 28 72 60       	vmovaps 0x60(%rdx),%ymm6
  406eca:	c5 fc 28 9a 20 01 00 	vmovaps 0x120(%rdx),%ymm3
  406ed1:	00 
  406ed2:	c4 e3 7d 19 f0 01    	vextractf128 $0x1,%ymm6,%xmm0
  406ed8:	c5 fc 28 b2 80 00 00 	vmovaps 0x80(%rdx),%ymm6
  406edf:	00 
  406ee0:	c5 fc 5a c0          	vcvtps2pd %xmm0,%ymm0
  406ee4:	c4 c3 7d 19 f5 01    	vextractf128 $0x1,%ymm6,%xmm13
  406eea:	c5 fc 28 b2 a0 00 00 	vmovaps 0xa0(%rdx),%ymm6
  406ef1:	00 
  406ef2:	c5 fd 29 84 24 00 01 	vmovapd %ymm0,0x100(%rsp)
  406ef9:	00 00 
  406efb:	c4 c3 7d 19 f4 01    	vextractf128 $0x1,%ymm6,%xmm12
  406f01:	c5 fc 28 b2 c0 00 00 	vmovaps 0xc0(%rdx),%ymm6
  406f08:	00 
  406f09:	c5 fc 28 82 a0 01 00 	vmovaps 0x1a0(%rdx),%ymm0
  406f10:	00 
  406f11:	c4 c3 7d 19 f1 01    	vextractf128 $0x1,%ymm6,%xmm9
  406f17:	c4 e3 7d 19 dd 01    	vextractf128 $0x1,%ymm3,%xmm5
  406f1d:	c5 fc 28 b2 e0 00 00 	vmovaps 0xe0(%rdx),%ymm6
  406f24:	00 
  406f25:	c5 fc 28 9a 40 01 00 	vmovaps 0x140(%rdx),%ymm3
  406f2c:	00 
  406f2d:	62 93 7d 28 19 c7 01 	vextractf32x4 $0x1,%ymm0,%xmm31
  406f34:	62 61 7c 28 5a 72 02 	vcvtps2pd 0x20(%rdx),%ymm30
  406f3b:	62 61 7c 28 5a 6a 04 	vcvtps2pd 0x40(%rdx),%ymm29
  406f42:	c5 7c 5a b2 40 01 00 	vcvtps2pd 0x140(%rdx),%ymm14
  406f49:	00 
  406f4a:	62 e1 7c 28 5a 32    	vcvtps2pd (%rdx),%ymm22
  406f50:	62 e1 7c 28 5a 5a 06 	vcvtps2pd 0x60(%rdx),%ymm19
  406f57:	62 e1 7c 28 5a 52 08 	vcvtps2pd 0x80(%rdx),%ymm18
  406f5e:	62 e1 7c 28 5a 4a 0a 	vcvtps2pd 0xa0(%rdx),%ymm17
  406f65:	62 e1 7c 28 5a 42 0c 	vcvtps2pd 0xc0(%rdx),%ymm16
  406f6c:	c5 7c 5a ba e0 00 00 	vcvtps2pd 0xe0(%rdx),%ymm15
  406f73:	00 
  406f74:	62 61 7c 28 5a 62 10 	vcvtps2pd 0x100(%rdx),%ymm28
  406f7b:	62 61 7c 28 5a 4a 12 	vcvtps2pd 0x120(%rdx),%ymm25
  406f82:	c5 7c 5a 9a 60 01 00 	vcvtps2pd 0x160(%rdx),%ymm11
  406f89:	00 
  406f8a:	c5 7c 5a 92 80 01 00 	vcvtps2pd 0x180(%rdx),%ymm10
  406f91:	00 
  406f92:	c5 7c 5a 82 a0 01 00 	vcvtps2pd 0x1a0(%rdx),%ymm8
  406f99:	00 
  406f9a:	c5 fc 28 92 80 01 00 	vmovaps 0x180(%rdx),%ymm2
  406fa1:	00 
  406fa2:	62 91 7c 28 5a c7    	vcvtps2pd %xmm31,%ymm0
  406fa8:	c4 e3 7d 19 f7 01    	vextractf128 $0x1,%ymm6,%xmm7
  406fae:	62 61 7c 28 5a 7a 1c 	vcvtps2pd 0x1c0(%rdx),%ymm31
  406fb5:	c5 fc 28 b2 00 01 00 	vmovaps 0x100(%rdx),%ymm6
  406fbc:	00 
  406fbd:	c4 e3 7d 19 dc 01    	vextractf128 $0x1,%ymm3,%xmm4
  406fc3:	c5 fd 29 44 24 40    	vmovapd %ymm0,0x40(%rsp)
  406fc9:	c5 fc 28 9a 60 01 00 	vmovaps 0x160(%rdx),%ymm3
  406fd0:	00 
  406fd1:	c5 fc 5a c9          	vcvtps2pd %xmm1,%ymm1
  406fd5:	c5 fd 29 8c 24 e0 00 	vmovapd %ymm1,0xe0(%rsp)
  406fdc:	00 00 
  406fde:	62 61 fd 28 29 7c 24 	vmovapd %ymm31,0x60(%rsp)
  406fe5:	03 
  406fe6:	c5 fc 28 82 c0 01 00 	vmovaps 0x1c0(%rdx),%ymm0
  406fed:	00 
  406fee:	62 e1 fd 08 13 74 24 	vmovlpd %xmm22,0x38(%rsp)
  406ff5:	07 
  406ff6:	62 93 7d 28 19 c7 01 	vextractf32x4 $0x1,%ymm0,%xmm31
  406ffd:	62 91 7c 28 5a c7    	vcvtps2pd %xmm31,%ymm0
  407003:	c5 fd 29 84 24 80 00 	vmovapd %ymm0,0x80(%rsp)
  40700a:	00 00 
  40700c:	c5 fc 28 82 e0 01 00 	vmovaps 0x1e0(%rdx),%ymm0
  407013:	00 
  407014:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
  407019:	62 61 7c 28 5a 7a 1e 	vcvtps2pd 0x1e0(%rdx),%ymm31
  407020:	62 61 fd 28 29 7c 24 	vmovapd %ymm31,0xa0(%rsp)
  407027:	05 
  407028:	62 93 7d 28 19 c7 01 	vextractf32x4 $0x1,%ymm0,%xmm31
  40702f:	c4 e1 f9 6e c8       	vmovq  %rax,%xmm1
  407034:	62 91 7c 28 5a c7    	vcvtps2pd %xmm31,%ymm0
  40703a:	c5 fd 29 84 24 c0 00 	vmovapd %ymm0,0xc0(%rsp)
  407041:	00 00 
  407043:	c4 e1 f9 6e c3       	vmovq  %rbx,%xmm0
  407048:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  40704c:	62 b1 cd 00 15 ce    	vunpckhpd %xmm22,%xmm22,%xmm1
  407052:	62 a3 fd 28 19 f6 01 	vextractf64x2 $0x1,%ymm22,%xmm22
  407059:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  40705d:	62 e1 fd 08 13 74 24 	vmovlpd %xmm22,0x38(%rsp)
  407064:	07 
  407065:	48 8b 74 24 38       	mov    0x38(%rsp),%rsi
  40706a:	c4 e1 f9 7e c8       	vmovq  %xmm1,%rax
  40706f:	62 61 fd 08 6e f8    	vmovq  %rax,%xmm31
  407075:	c4 e1 f9 6e ce       	vmovq  %rsi,%xmm1
  40707a:	62 91 f7 08 58 cf    	vaddsd %xmm31,%xmm1,%xmm1
  407080:	62 21 cd 00 15 fe    	vunpckhpd %xmm22,%xmm22,%xmm31
  407086:	62 a1 7c 28 5a ed    	vcvtps2pd %xmm21,%ymm21
  40708c:	62 f1 87 00 58 c9    	vaddsd %xmm1,%xmm31,%xmm1
  407092:	62 e1 fd 08 13 6c 24 	vmovlpd %xmm21,0x38(%rsp)
  407099:	07 
  40709a:	48 8b 74 24 38       	mov    0x38(%rsp),%rsi
  40709f:	c4 e1 f9 7e c8       	vmovq  %xmm1,%rax
  4070a4:	62 e1 fd 08 6e f0    	vmovq  %rax,%xmm22
  4070aa:	c4 e1 f9 6e ce       	vmovq  %rsi,%xmm1
  4070af:	62 b1 f7 08 58 ce    	vaddsd %xmm22,%xmm1,%xmm1
  4070b5:	62 21 d5 00 15 fd    	vunpckhpd %xmm21,%xmm21,%xmm31
  4070bb:	62 a3 fd 28 19 ed 01 	vextractf64x2 $0x1,%ymm21,%xmm21
  4070c2:	62 e1 fd 08 13 6c 24 	vmovlpd %xmm21,0x38(%rsp)
  4070c9:	07 
  4070ca:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
  4070cf:	62 61 87 00 58 f9    	vaddsd %xmm1,%xmm31,%xmm31
  4070d5:	c4 e1 f9 6e c8       	vmovq  %rax,%xmm1
  4070da:	62 61 fd 08 13 74 24 	vmovlpd %xmm30,0x38(%rsp)
  4070e1:	07 
  4070e2:	62 01 f7 08 58 ff    	vaddsd %xmm31,%xmm1,%xmm31
  4070e8:	62 a1 d5 00 15 f5    	vunpckhpd %xmm21,%xmm21,%xmm22
  4070ee:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
  4070f3:	62 81 cf 00 58 f7    	vaddsd %xmm31,%xmm22,%xmm22
  4070f9:	c4 e1 f9 6e c8       	vmovq  %rax,%xmm1
  4070fe:	62 01 8d 00 15 fe    	vunpckhpd %xmm30,%xmm30,%xmm31
  407104:	62 a1 f7 08 58 f6    	vaddsd %xmm22,%xmm1,%xmm22
  40710a:	62 a1 7c 28 5a e4    	vcvtps2pd %xmm20,%ymm20
  407110:	c5 fd 28 8c 24 e0 00 	vmovapd 0xe0(%rsp),%ymm1
  407117:	00 00 
  407119:	62 21 87 00 58 fe    	vaddsd %xmm22,%xmm31,%xmm31
  40711f:	62 23 fd 28 19 f6 01 	vextractf64x2 $0x1,%ymm30,%xmm22
  407126:	62 e1 fd 08 13 74 24 	vmovlpd %xmm22,0x38(%rsp)
  40712d:	07 
  40712e:	62 61 ff 08 10 74 24 	vmovsd 0x38(%rsp),%xmm30
  407135:	07 
  407136:	62 a1 cd 00 15 f6    	vunpckhpd %xmm22,%xmm22,%xmm22
  40713c:	62 01 8f 00 58 f7    	vaddsd %xmm31,%xmm30,%xmm30
  407142:	62 e1 fd 08 13 64 24 	vmovlpd %xmm20,0x38(%rsp)
  407149:	07 
  40714a:	62 61 ff 08 10 7c 24 	vmovsd 0x38(%rsp),%xmm31
  407151:	07 
  407152:	62 81 cf 00 58 f6    	vaddsd %xmm30,%xmm22,%xmm22
  407158:	62 21 dd 00 15 f4    	vunpckhpd %xmm20,%xmm20,%xmm30
  40715e:	62 a3 fd 28 19 e4 01 	vextractf64x2 $0x1,%ymm20,%xmm20
  407165:	62 a1 87 00 58 f6    	vaddsd %xmm22,%xmm31,%xmm22
  40716b:	62 e1 fd 08 13 64 24 	vmovlpd %xmm20,0x38(%rsp)
  407172:	07 
  407173:	62 a1 dd 00 15 ec    	vunpckhpd %xmm20,%xmm20,%xmm21
  407179:	62 21 8f 00 58 f6    	vaddsd %xmm22,%xmm30,%xmm30
  40717f:	62 e1 ff 08 10 74 24 	vmovsd 0x38(%rsp),%xmm22
  407186:	07 
  407187:	62 61 fd 08 13 6c 24 	vmovlpd %xmm29,0x38(%rsp)
  40718e:	07 
  40718f:	62 81 cf 00 58 f6    	vaddsd %xmm30,%xmm22,%xmm22
  407195:	62 61 ff 08 10 74 24 	vmovsd 0x38(%rsp),%xmm30
  40719c:	07 
  40719d:	c5 f9 13 8c 24 e0 00 	vmovlpd %xmm1,0xe0(%rsp)
  4071a4:	00 00 
  4071a6:	62 a1 d7 00 58 ee    	vaddsd %xmm22,%xmm21,%xmm21
  4071ac:	62 81 95 00 15 f5    	vunpckhpd %xmm29,%xmm29,%xmm22
  4071b2:	c4 41 7c 5a ed       	vcvtps2pd %xmm13,%ymm13
  4071b7:	62 a1 8f 00 58 ed    	vaddsd %xmm21,%xmm30,%xmm21
  4071bd:	c4 41 7c 5a e4       	vcvtps2pd %xmm12,%ymm12
  4071c2:	c4 41 7c 5a c9       	vcvtps2pd %xmm9,%ymm9
  4071c7:	62 a1 cf 00 58 f5    	vaddsd %xmm21,%xmm22,%xmm22
  4071cd:	62 23 fd 28 19 ed 01 	vextractf64x2 $0x1,%ymm29,%xmm21
  4071d4:	62 e1 fd 08 13 6c 24 	vmovlpd %xmm21,0x38(%rsp)
  4071db:	07 
  4071dc:	62 61 ff 08 10 6c 24 	vmovsd 0x38(%rsp),%xmm29
  4071e3:	07 
  4071e4:	62 a1 d5 00 15 ed    	vunpckhpd %xmm21,%xmm21,%xmm21
  4071ea:	62 a1 97 00 58 f6    	vaddsd %xmm22,%xmm29,%xmm22
  4071f0:	62 61 ff 08 10 6c 24 	vmovsd 0xe0(%rsp),%xmm29
  4071f7:	1c 
  4071f8:	62 e1 fd 08 13 5c 24 	vmovlpd %xmm19,0xe0(%rsp)
  4071ff:	1c 
  407200:	62 a1 d7 00 58 ee    	vaddsd %xmm22,%xmm21,%xmm21
  407206:	62 e1 f5 08 15 f1    	vunpckhpd %xmm1,%xmm1,%xmm22
  40720c:	62 f3 fd 28 19 c9 01 	vextractf64x2 $0x1,%ymm1,%xmm1
  407213:	62 a1 97 00 58 ed    	vaddsd %xmm21,%xmm29,%xmm21
  407219:	62 e1 f5 08 15 e1    	vunpckhpd %xmm1,%xmm1,%xmm20
  40721f:	c5 fc 5a ff          	vcvtps2pd %xmm7,%ymm7
  407223:	62 a1 cf 00 58 f5    	vaddsd %xmm21,%xmm22,%xmm22
  407229:	c4 e3 7d 19 f6 01    	vextractf128 $0x1,%ymm6,%xmm6
  40722f:	c5 fc 5a f6          	vcvtps2pd %xmm6,%ymm6
  407233:	62 a1 f7 08 58 ee    	vaddsd %xmm22,%xmm1,%xmm21
  407239:	62 e1 ff 08 10 74 24 	vmovsd 0xe0(%rsp),%xmm22
  407240:	1c 
  407241:	c5 fc 5a ed          	vcvtps2pd %xmm5,%ymm5
  407245:	62 a1 df 00 58 e5    	vaddsd %xmm21,%xmm20,%xmm20
  40724b:	62 a1 e5 00 15 eb    	vunpckhpd %xmm19,%xmm19,%xmm21
  407251:	62 a3 fd 28 19 db 01 	vextractf64x2 $0x1,%ymm19,%xmm19
  407258:	62 a1 cf 00 58 e4    	vaddsd %xmm20,%xmm22,%xmm20
  40725e:	62 e1 fd 08 13 5c 24 	vmovlpd %xmm19,0xe0(%rsp)
  407265:	1c 
  407266:	62 e1 ff 08 10 74 24 	vmovsd 0xe0(%rsp),%xmm22
  40726d:	1c 
  40726e:	62 a1 d7 00 58 ec    	vaddsd %xmm20,%xmm21,%xmm21
  407274:	c5 fd 28 84 24 00 01 	vmovapd 0x100(%rsp),%ymm0
  40727b:	00 00 
  40727d:	62 a1 e5 00 15 e3    	vunpckhpd %xmm19,%xmm19,%xmm20
  407283:	62 a1 cf 00 58 ed    	vaddsd %xmm21,%xmm22,%xmm21
  407289:	c5 f9 13 84 24 00 01 	vmovlpd %xmm0,0x100(%rsp)
  407290:	00 00 
  407292:	62 e1 ff 08 10 74 24 	vmovsd 0x100(%rsp),%xmm22
  407299:	20 
  40729a:	62 a1 df 00 58 e5    	vaddsd %xmm21,%xmm20,%xmm20
  4072a0:	62 e1 fd 08 15 e8    	vunpckhpd %xmm0,%xmm0,%xmm21
  4072a6:	62 f3 fd 28 19 c0 01 	vextractf64x2 $0x1,%ymm0,%xmm0
  4072ad:	62 a1 cf 00 58 e4    	vaddsd %xmm20,%xmm22,%xmm20
  4072b3:	62 e1 fd 08 15 d8    	vunpckhpd %xmm0,%xmm0,%xmm19
  4072b9:	62 e1 fd 08 13 54 24 	vmovlpd %xmm18,0x100(%rsp)
  4072c0:	20 
  4072c1:	62 a1 d7 00 58 ec    	vaddsd %xmm20,%xmm21,%xmm21
  4072c7:	c5 fc 5a e4          	vcvtps2pd %xmm4,%ymm4
  4072cb:	c4 e3 7d 19 db 01    	vextractf128 $0x1,%ymm3,%xmm3
  4072d1:	62 a1 ff 08 58 e5    	vaddsd %xmm21,%xmm0,%xmm20
  4072d7:	62 e1 ff 08 10 6c 24 	vmovsd 0x100(%rsp),%xmm21
  4072de:	20 
  4072df:	c5 fc 5a db          	vcvtps2pd %xmm3,%ymm3
  4072e3:	62 a1 e7 00 58 dc    	vaddsd %xmm20,%xmm19,%xmm19
  4072e9:	62 a1 ed 00 15 e2    	vunpckhpd %xmm18,%xmm18,%xmm20
  4072ef:	62 a3 fd 28 19 d2 01 	vextractf64x2 $0x1,%ymm18,%xmm18
  4072f6:	62 a1 d7 00 58 db    	vaddsd %xmm19,%xmm21,%xmm19
  4072fc:	62 e1 fd 08 13 54 24 	vmovlpd %xmm18,0x100(%rsp)
  407303:	20 
  407304:	62 e1 ff 08 10 6c 24 	vmovsd 0x100(%rsp),%xmm21
  40730b:	20 
  40730c:	62 a1 df 00 58 e3    	vaddsd %xmm19,%xmm20,%xmm20
  407312:	62 a1 ed 00 15 da    	vunpckhpd %xmm18,%xmm18,%xmm19
  407318:	c5 79 13 ac 24 00 01 	vmovlpd %xmm13,0x100(%rsp)
  40731f:	00 00 
  407321:	62 a1 d7 00 58 e4    	vaddsd %xmm20,%xmm21,%xmm20
  407327:	62 e1 ff 08 10 6c 24 	vmovsd 0x100(%rsp),%xmm21
  40732e:	20 
  40732f:	62 e1 fd 08 13 4c 24 	vmovlpd %xmm17,0x100(%rsp)
  407336:	20 
  407337:	62 a1 e7 00 58 dc    	vaddsd %xmm20,%xmm19,%xmm19
  40733d:	62 c1 95 08 15 e5    	vunpckhpd %xmm13,%xmm13,%xmm20
  407343:	62 53 fd 28 19 ed 01 	vextractf64x2 $0x1,%ymm13,%xmm13
  40734a:	62 a1 d7 00 58 db    	vaddsd %xmm19,%xmm21,%xmm19
  407350:	62 c1 95 08 15 d5    	vunpckhpd %xmm13,%xmm13,%xmm18
  407356:	c4 e3 7d 19 d2 01    	vextractf128 $0x1,%ymm2,%xmm2
  40735c:	62 a1 df 00 58 e3    	vaddsd %xmm19,%xmm20,%xmm20
  407362:	c5 fc 5a d2          	vcvtps2pd %xmm2,%ymm2
  407366:	48 81 c2 00 02 00 00 	add    $0x200,%rdx
  40736d:	62 a1 97 08 58 dc    	vaddsd %xmm20,%xmm13,%xmm19
  407373:	62 e1 ff 08 10 64 24 	vmovsd 0x100(%rsp),%xmm20
  40737a:	20 
  40737b:	62 43 fd 28 19 cd 01 	vextractf64x2 $0x1,%ymm25,%xmm13
  407382:	62 a1 ef 00 58 d3    	vaddsd %xmm19,%xmm18,%xmm18
  407388:	62 a1 f5 00 15 d9    	vunpckhpd %xmm17,%xmm17,%xmm19
  40738e:	62 a3 fd 28 19 c9 01 	vextractf64x2 $0x1,%ymm17,%xmm17
  407395:	62 a1 df 00 58 d2    	vaddsd %xmm18,%xmm20,%xmm18
  40739b:	62 e1 fd 08 13 4c 24 	vmovlpd %xmm17,0x100(%rsp)
  4073a2:	20 
  4073a3:	62 e1 ff 08 10 64 24 	vmovsd 0x100(%rsp),%xmm20
  4073aa:	20 
  4073ab:	62 a1 e7 00 58 da    	vaddsd %xmm18,%xmm19,%xmm19
  4073b1:	62 a1 f5 00 15 d1    	vunpckhpd %xmm17,%xmm17,%xmm18
  4073b7:	c5 79 13 a4 24 00 01 	vmovlpd %xmm12,0x100(%rsp)
  4073be:	00 00 
  4073c0:	62 a1 df 00 58 db    	vaddsd %xmm19,%xmm20,%xmm19
  4073c6:	62 e1 ff 08 10 64 24 	vmovsd 0x100(%rsp),%xmm20
  4073cd:	20 
  4073ce:	62 e1 fd 08 13 44 24 	vmovlpd %xmm16,0x100(%rsp)
  4073d5:	20 
  4073d6:	62 a1 ef 00 58 d3    	vaddsd %xmm19,%xmm18,%xmm18
  4073dc:	62 c1 9d 08 15 dc    	vunpckhpd %xmm12,%xmm12,%xmm19
  4073e2:	62 53 fd 28 19 e4 01 	vextractf64x2 $0x1,%ymm12,%xmm12
  4073e9:	62 a1 df 00 58 d2    	vaddsd %xmm18,%xmm20,%xmm18
  4073ef:	62 c1 9d 08 15 cc    	vunpckhpd %xmm12,%xmm12,%xmm17
  4073f5:	62 a1 e7 00 58 da    	vaddsd %xmm18,%xmm19,%xmm19
  4073fb:	62 a1 9f 08 58 d3    	vaddsd %xmm19,%xmm12,%xmm18
  407401:	62 e1 ff 08 10 5c 24 	vmovsd 0x100(%rsp),%xmm19
  407408:	20 
  407409:	62 53 fd 28 19 f4 01 	vextractf64x2 $0x1,%ymm14,%xmm12
  407410:	62 a1 f7 00 58 ca    	vaddsd %xmm18,%xmm17,%xmm17
  407416:	62 a1 fd 00 15 d0    	vunpckhpd %xmm16,%xmm16,%xmm18
  40741c:	62 a3 fd 28 19 c0 01 	vextractf64x2 $0x1,%ymm16,%xmm16
  407423:	62 a1 e7 00 58 c9    	vaddsd %xmm17,%xmm19,%xmm17
  407429:	62 e1 fd 08 13 44 24 	vmovlpd %xmm16,0x100(%rsp)
  407430:	20 
  407431:	62 e1 ff 08 10 5c 24 	vmovsd 0x100(%rsp),%xmm19
  407438:	20 
  407439:	62 a1 ef 00 58 d1    	vaddsd %xmm17,%xmm18,%xmm18
  40743f:	62 a1 fd 00 15 c8    	vunpckhpd %xmm16,%xmm16,%xmm17
  407445:	c5 79 13 8c 24 00 01 	vmovlpd %xmm9,0x100(%rsp)
  40744c:	00 00 
  40744e:	62 a1 e7 00 58 d2    	vaddsd %xmm18,%xmm19,%xmm18
  407454:	62 e1 ff 08 10 5c 24 	vmovsd 0x100(%rsp),%xmm19
  40745b:	20 
  40745c:	c5 79 13 bc 24 00 01 	vmovlpd %xmm15,0x100(%rsp)
  407463:	00 00 
  407465:	62 a1 f7 00 58 ca    	vaddsd %xmm18,%xmm17,%xmm17
  40746b:	62 c1 b5 08 15 d1    	vunpckhpd %xmm9,%xmm9,%xmm18
  407471:	62 53 fd 28 19 c9 01 	vextractf64x2 $0x1,%ymm9,%xmm9
  407478:	62 a1 e7 00 58 c9    	vaddsd %xmm17,%xmm19,%xmm17
  40747e:	62 c1 b5 08 15 c1    	vunpckhpd %xmm9,%xmm9,%xmm16
  407484:	62 a1 ef 00 58 d1    	vaddsd %xmm17,%xmm18,%xmm18
  40748a:	62 a1 b7 08 58 ca    	vaddsd %xmm18,%xmm9,%xmm17
  407490:	62 e1 ff 08 10 54 24 	vmovsd 0x100(%rsp),%xmm18
  407497:	20 
  407498:	c5 f9 13 bc 24 00 01 	vmovlpd %xmm7,0x100(%rsp)
  40749f:	00 00 
  4074a1:	62 a1 ff 00 58 c1    	vaddsd %xmm17,%xmm16,%xmm16
  4074a7:	62 c1 85 08 15 cf    	vunpckhpd %xmm15,%xmm15,%xmm17
  4074ad:	62 53 fd 28 19 ff 01 	vextractf64x2 $0x1,%ymm15,%xmm15
  4074b4:	62 a1 ef 00 58 c0    	vaddsd %xmm16,%xmm18,%xmm16
  4074ba:	62 e1 ff 08 10 54 24 	vmovsd 0x100(%rsp),%xmm18
  4074c1:	20 
  4074c2:	62 61 fd 08 13 64 24 	vmovlpd %xmm28,0x100(%rsp)
  4074c9:	20 
  4074ca:	62 a1 f7 00 58 c8    	vaddsd %xmm16,%xmm17,%xmm17
  4074d0:	62 c1 85 08 15 c7    	vunpckhpd %xmm15,%xmm15,%xmm16
  4074d6:	62 a1 87 08 58 c9    	vaddsd %xmm17,%xmm15,%xmm17
  4074dc:	62 a1 ff 00 58 c1    	vaddsd %xmm17,%xmm16,%xmm16
  4074e2:	62 e1 c5 08 15 cf    	vunpckhpd %xmm7,%xmm7,%xmm17
  4074e8:	62 f3 fd 28 19 ff 01 	vextractf64x2 $0x1,%ymm7,%xmm7
  4074ef:	62 a1 ef 00 58 c0    	vaddsd %xmm16,%xmm18,%xmm16
  4074f5:	c5 41 15 ff          	vunpckhpd %xmm7,%xmm7,%xmm15
  4074f9:	62 a1 f7 00 58 c8    	vaddsd %xmm16,%xmm17,%xmm17
  4074ff:	62 a1 c7 08 58 c1    	vaddsd %xmm17,%xmm7,%xmm16
  407505:	62 e1 ff 08 10 4c 24 	vmovsd 0x100(%rsp),%xmm17
  40750c:	20 
  40750d:	c5 f9 13 b4 24 00 01 	vmovlpd %xmm6,0x100(%rsp)
  407514:	00 00 
  407516:	62 31 87 08 58 f8    	vaddsd %xmm16,%xmm15,%xmm15
  40751c:	62 81 9d 00 15 c4    	vunpckhpd %xmm28,%xmm28,%xmm16
  407522:	62 51 f7 00 58 ff    	vaddsd %xmm15,%xmm17,%xmm15
  407528:	62 e1 ff 08 10 4c 24 	vmovsd 0x100(%rsp),%xmm17
  40752f:	20 
  407530:	62 c1 ff 00 58 c7    	vaddsd %xmm15,%xmm16,%xmm16
  407536:	62 43 fd 28 19 e7 01 	vextractf64x2 $0x1,%ymm28,%xmm15
  40753d:	62 a1 87 08 58 c0    	vaddsd %xmm16,%xmm15,%xmm16
  407543:	c4 41 01 15 ff       	vunpckhpd %xmm15,%xmm15,%xmm15
  407548:	62 31 87 08 58 f8    	vaddsd %xmm16,%xmm15,%xmm15
  40754e:	62 e1 cd 08 15 c6    	vunpckhpd %xmm6,%xmm6,%xmm16
  407554:	62 f3 fd 28 19 f6 01 	vextractf64x2 $0x1,%ymm6,%xmm6
  40755b:	62 51 f7 00 58 ff    	vaddsd %xmm15,%xmm17,%xmm15
  407561:	62 c1 ff 00 58 c7    	vaddsd %xmm15,%xmm16,%xmm16
  407567:	62 31 cf 08 58 f8    	vaddsd %xmm16,%xmm6,%xmm15
  40756d:	c5 c9 15 f6          	vunpckhpd %xmm6,%xmm6,%xmm6
  407571:	c4 c1 4b 58 f7       	vaddsd %xmm15,%xmm6,%xmm6
  407576:	62 11 b5 00 15 f9    	vunpckhpd %xmm25,%xmm25,%xmm15
  40757c:	62 f1 b7 00 58 f6    	vaddsd %xmm6,%xmm25,%xmm6
  407582:	c5 03 58 fe          	vaddsd %xmm6,%xmm15,%xmm15
  407586:	c4 c1 13 58 f7       	vaddsd %xmm15,%xmm13,%xmm6
  40758b:	c4 41 11 15 ed       	vunpckhpd %xmm13,%xmm13,%xmm13
  407590:	c5 13 58 ee          	vaddsd %xmm6,%xmm13,%xmm13
  407594:	c5 d1 15 f5          	vunpckhpd %xmm5,%xmm5,%xmm6
  407598:	c4 41 53 58 ed       	vaddsd %xmm13,%xmm5,%xmm13
  40759d:	62 f3 fd 28 19 ed 01 	vextractf64x2 $0x1,%ymm5,%xmm5
  4075a4:	c4 c1 4b 58 f5       	vaddsd %xmm13,%xmm6,%xmm6
  4075a9:	c5 d3 58 f6          	vaddsd %xmm6,%xmm5,%xmm6
  4075ad:	c5 d1 15 ed          	vunpckhpd %xmm5,%xmm5,%xmm5
  4075b1:	c5 d3 58 ee          	vaddsd %xmm6,%xmm5,%xmm5
  4075b5:	c4 c1 09 15 f6       	vunpckhpd %xmm14,%xmm14,%xmm6
  4075ba:	c5 8b 58 ed          	vaddsd %xmm5,%xmm14,%xmm5
  4075be:	c5 cb 58 f5          	vaddsd %xmm5,%xmm6,%xmm6
  4075c2:	c5 9b 58 ee          	vaddsd %xmm6,%xmm12,%xmm5
  4075c6:	c4 41 19 15 e4       	vunpckhpd %xmm12,%xmm12,%xmm12
  4075cb:	c5 1b 58 e5          	vaddsd %xmm5,%xmm12,%xmm12
  4075cf:	c5 d9 15 ec          	vunpckhpd %xmm4,%xmm4,%xmm5
  4075d3:	c4 c1 5b 58 f4       	vaddsd %xmm12,%xmm4,%xmm6
  4075d8:	62 f3 fd 28 19 e4 01 	vextractf64x2 $0x1,%ymm4,%xmm4
  4075df:	c5 d3 58 ee          	vaddsd %xmm6,%xmm5,%xmm5
  4075e3:	c5 fd 28 74 24 40    	vmovapd 0x40(%rsp),%ymm6
  4075e9:	c5 db 58 ed          	vaddsd %xmm5,%xmm4,%xmm5
  4075ed:	c5 d9 15 e4          	vunpckhpd %xmm4,%xmm4,%xmm4
  4075f1:	62 f3 fd 28 19 f1 01 	vextractf64x2 $0x1,%ymm6,%xmm1
  4075f8:	c5 db 58 ed          	vaddsd %xmm5,%xmm4,%xmm5
  4075fc:	c4 c1 21 15 e3       	vunpckhpd %xmm11,%xmm11,%xmm4
  407601:	c5 a3 58 ed          	vaddsd %xmm5,%xmm11,%xmm5
  407605:	62 53 fd 28 19 db 01 	vextractf64x2 $0x1,%ymm11,%xmm11
  40760c:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  407610:	c5 a3 58 ec          	vaddsd %xmm4,%xmm11,%xmm5
  407614:	c4 c1 21 15 e3       	vunpckhpd %xmm11,%xmm11,%xmm4
  407619:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  40761d:	c5 e1 15 eb          	vunpckhpd %xmm3,%xmm3,%xmm5
  407621:	c5 e3 58 e4          	vaddsd %xmm4,%xmm3,%xmm4
  407625:	c5 d3 58 ec          	vaddsd %xmm4,%xmm5,%xmm5
  407629:	62 f3 fd 28 19 dc 01 	vextractf64x2 $0x1,%ymm3,%xmm4
  407630:	c5 db 58 dd          	vaddsd %xmm5,%xmm4,%xmm3
  407634:	c5 d9 15 e4          	vunpckhpd %xmm4,%xmm4,%xmm4
  407638:	c5 db 58 e3          	vaddsd %xmm3,%xmm4,%xmm4
  40763c:	c4 c1 29 15 da       	vunpckhpd %xmm10,%xmm10,%xmm3
  407641:	c5 ab 58 e4          	vaddsd %xmm4,%xmm10,%xmm4
  407645:	62 53 fd 28 19 d2 01 	vextractf64x2 $0x1,%ymm10,%xmm10
  40764c:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  407650:	c5 ab 58 db          	vaddsd %xmm3,%xmm10,%xmm3
  407654:	c4 41 29 15 d2       	vunpckhpd %xmm10,%xmm10,%xmm10
  407659:	c5 2b 58 d3          	vaddsd %xmm3,%xmm10,%xmm10
  40765d:	c5 e9 15 da          	vunpckhpd %xmm2,%xmm2,%xmm3
  407661:	c4 c1 6b 58 e2       	vaddsd %xmm10,%xmm2,%xmm4
  407666:	62 f3 fd 28 19 d2 01 	vextractf64x2 $0x1,%ymm2,%xmm2
  40766d:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  407671:	c5 eb 58 db          	vaddsd %xmm3,%xmm2,%xmm3
  407675:	c5 e9 15 d2          	vunpckhpd %xmm2,%xmm2,%xmm2
  407679:	c5 eb 58 d3          	vaddsd %xmm3,%xmm2,%xmm2
  40767d:	c4 c1 39 15 d8       	vunpckhpd %xmm8,%xmm8,%xmm3
  407682:	c5 bb 58 d2          	vaddsd %xmm2,%xmm8,%xmm2
  407686:	62 53 fd 28 19 c0 01 	vextractf64x2 $0x1,%ymm8,%xmm8
  40768d:	c4 41 39 15 c8       	vunpckhpd %xmm8,%xmm8,%xmm9
  407692:	c5 e3 58 da          	vaddsd %xmm2,%xmm3,%xmm3
  407696:	c5 bb 58 d3          	vaddsd %xmm3,%xmm8,%xmm2
  40769a:	c5 33 58 ca          	vaddsd %xmm2,%xmm9,%xmm9
  40769e:	c5 c9 15 d6          	vunpckhpd %xmm6,%xmm6,%xmm2
  4076a2:	c4 c1 4b 58 d9       	vaddsd %xmm9,%xmm6,%xmm3
  4076a7:	c5 fd 28 74 24 60    	vmovapd 0x60(%rsp),%ymm6
  4076ad:	c5 eb 58 d3          	vaddsd %xmm3,%xmm2,%xmm2
  4076b1:	62 d3 fd 28 19 f0 01 	vextractf64x2 $0x1,%ymm6,%xmm8
  4076b8:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  4076bc:	c5 f1 15 c9          	vunpckhpd %xmm1,%xmm1,%xmm1
  4076c0:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  4076c4:	c5 c9 15 d6          	vunpckhpd %xmm6,%xmm6,%xmm2
  4076c8:	c5 cb 58 c9          	vaddsd %xmm1,%xmm6,%xmm1
  4076cc:	c5 fd 28 b4 24 80 00 	vmovapd 0x80(%rsp),%ymm6
  4076d3:	00 00 
  4076d5:	c5 fc 28 a2 00 fe ff 	vmovaps -0x200(%rdx),%ymm4
  4076dc:	ff 
  4076dd:	c5 eb 58 d1          	vaddsd %xmm1,%xmm2,%xmm2
  4076e1:	62 f3 fd 28 19 f0 01 	vextractf64x2 $0x1,%ymm6,%xmm0
  4076e8:	62 e1 7c 28 28 52 f2 	vmovaps -0x1c0(%rdx),%ymm18
  4076ef:	c5 bb 58 ca          	vaddsd %xmm2,%xmm8,%xmm1
  4076f3:	c4 41 39 15 c0       	vunpckhpd %xmm8,%xmm8,%xmm8
  4076f8:	c5 fc 28 aa 80 fe ff 	vmovaps -0x180(%rdx),%ymm5
  4076ff:	ff 
  407700:	c5 3b 58 c1          	vaddsd %xmm1,%xmm8,%xmm8
  407704:	c5 c9 15 ce          	vunpckhpd %xmm6,%xmm6,%xmm1
  407708:	62 f2 3d 20 7f 62 f1 	vpermt2ps -0x1e0(%rdx),%ymm24,%ymm4
  40770f:	c4 c1 4b 58 d0       	vaddsd %xmm8,%xmm6,%xmm2
  407714:	c5 fd 28 b4 24 a0 00 	vmovapd 0xa0(%rsp),%ymm6
  40771b:	00 00 
  40771d:	c5 7c 28 ba c0 fe ff 	vmovaps -0x140(%rdx),%ymm15
  407724:	ff 
  407725:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  407729:	62 f3 fd 28 19 f7 01 	vextractf64x2 $0x1,%ymm6,%xmm7
  407730:	62 e2 3d 20 7f 52 f3 	vpermt2ps -0x1a0(%rdx),%ymm24,%ymm18
  407737:	c5 fb 58 c9          	vaddsd %xmm1,%xmm0,%xmm1
  40773b:	c5 f9 15 c0          	vunpckhpd %xmm0,%xmm0,%xmm0
  40773f:	62 f2 3d 20 7f 6a f5 	vpermt2ps -0x160(%rdx),%ymm24,%ymm5
  407746:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  40774a:	c5 c9 15 ce          	vunpckhpd %xmm6,%xmm6,%xmm1
  40774e:	62 e1 7c 28 28 4a fa 	vmovaps -0xc0(%rdx),%ymm17
  407755:	c5 cb 58 c0          	vaddsd %xmm0,%xmm6,%xmm0
  407759:	c5 fd 28 b4 24 c0 00 	vmovapd 0xc0(%rsp),%ymm6
  407760:	00 00 
  407762:	c5 fc 28 52 80       	vmovaps -0x80(%rdx),%ymm2
  407767:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  40776b:	c5 7c 28 ec          	vmovaps %ymm4,%ymm13
  40776f:	62 72 3d 20 7f 7a f7 	vpermt2ps -0x120(%rdx),%ymm24,%ymm15
  407776:	c5 c3 58 c1          	vaddsd %xmm1,%xmm7,%xmm0
  40777a:	c5 c1 15 ff          	vunpckhpd %xmm7,%xmm7,%xmm7
  40777e:	62 32 3d 20 7f ea    	vpermt2ps %ymm18,%ymm24,%ymm13
  407784:	c5 c3 58 f8          	vaddsd %xmm0,%xmm7,%xmm7
  407788:	c5 c9 15 c6          	vunpckhpd %xmm6,%xmm6,%xmm0
  40778c:	62 b2 2d 20 7f e2    	vpermt2ps %ymm18,%ymm26,%ymm4
  407792:	c5 cb 58 cf          	vaddsd %xmm7,%xmm6,%xmm1
  407796:	c5 7c 28 8a 40 fe ff 	vmovaps -0x1c0(%rdx),%ymm9
  40779d:	ff 
  40779e:	c5 fc 28 ba 80 fe ff 	vmovaps -0x180(%rdx),%ymm7
  4077a5:	ff 
  4077a6:	c5 fb 58 c9          	vaddsd %xmm1,%xmm0,%xmm1
  4077aa:	62 f3 fd 28 19 f0 01 	vextractf64x2 $0x1,%ymm6,%xmm0
  4077b1:	c5 7c 28 b2 c0 fe ff 	vmovaps -0x140(%rdx),%ymm14
  4077b8:	ff 
  4077b9:	c5 fb 58 d9          	vaddsd %xmm1,%xmm0,%xmm3
  4077bd:	c5 fc 28 8a 00 ff ff 	vmovaps -0x100(%rdx),%ymm1
  4077c4:	ff 
  4077c5:	c5 fc 28 b2 00 fe ff 	vmovaps -0x200(%rdx),%ymm6
  4077cc:	ff 
  4077cd:	62 f2 3d 20 7f 4a f9 	vpermt2ps -0xe0(%rdx),%ymm24,%ymm1
  4077d4:	c5 7c 28 9a 00 ff ff 	vmovaps -0x100(%rdx),%ymm11
  4077db:	ff 
  4077dc:	c5 7c 28 82 40 ff ff 	vmovaps -0xc0(%rdx),%ymm8
  4077e3:	ff 
  4077e4:	62 e1 7c 28 28 42 fc 	vmovaps -0x80(%rdx),%ymm16
  4077eb:	62 e1 7c 28 28 d5    	vmovaps %ymm5,%ymm18
  4077f1:	c5 7c 28 62 c0       	vmovaps -0x40(%rdx),%ymm12
  4077f6:	62 e2 3d 20 7f 4a fb 	vpermt2ps -0xa0(%rdx),%ymm24,%ymm17
  4077fd:	62 c2 3d 20 7f d7    	vpermt2ps %ymm15,%ymm24,%ymm18
  407803:	62 d2 2d 20 7f ef    	vpermt2ps %ymm15,%ymm26,%ymm5
  407809:	62 f2 3d 20 7f 52 fd 	vpermt2ps -0x60(%rdx),%ymm24,%ymm2
  407810:	c5 7c 28 f9          	vmovaps %ymm1,%ymm15
  407814:	62 72 2d 20 7f 4a f3 	vpermt2ps -0x1a0(%rdx),%ymm26,%ymm9
  40781b:	62 72 2d 20 7f 72 f7 	vpermt2ps -0x120(%rdx),%ymm26,%ymm14
  407822:	62 72 2d 20 7f 42 fb 	vpermt2ps -0xa0(%rdx),%ymm26,%ymm8
  407829:	62 f2 2d 20 7f 72 f1 	vpermt2ps -0x1e0(%rdx),%ymm26,%ymm6
  407830:	62 f2 2d 20 7f 7a f5 	vpermt2ps -0x160(%rdx),%ymm26,%ymm7
  407837:	62 72 2d 20 7f 5a f9 	vpermt2ps -0xe0(%rdx),%ymm26,%ymm11
  40783e:	62 e2 2d 20 7f 42 fd 	vpermt2ps -0x60(%rdx),%ymm26,%ymm16
  407845:	62 32 3d 20 7f f9    	vpermt2ps %ymm17,%ymm24,%ymm15
  40784b:	62 72 3d 20 7f 62 ff 	vpermt2ps -0x20(%rdx),%ymm24,%ymm12
  407852:	62 b2 2d 20 7f c9    	vpermt2ps %ymm17,%ymm26,%ymm1
  407858:	62 e1 7c 28 28 ca    	vmovaps %ymm2,%ymm17
  40785e:	62 c2 3d 20 7f cc    	vpermt2ps %ymm12,%ymm24,%ymm17
  407864:	62 d2 2d 20 7f d4    	vpermt2ps %ymm12,%ymm26,%ymm2
  40786a:	c5 7c 28 e6          	vmovaps %ymm6,%ymm12
  40786e:	62 52 3d 20 7f e1    	vpermt2ps %ymm9,%ymm24,%ymm12
  407874:	62 d2 2d 20 7f f1    	vpermt2ps %ymm9,%ymm26,%ymm6
  40787a:	c5 7c 28 52 c0       	vmovaps -0x40(%rdx),%ymm10
  40787f:	c5 7c 28 cf          	vmovaps %ymm7,%ymm9
  407883:	62 52 3d 20 7f ce    	vpermt2ps %ymm14,%ymm24,%ymm9
  407889:	62 d2 2d 20 7f fe    	vpermt2ps %ymm14,%ymm26,%ymm7
  40788f:	c4 41 7c 28 f3       	vmovaps %ymm11,%ymm14
  407894:	62 72 2d 20 7f 52 ff 	vpermt2ps -0x20(%rdx),%ymm26,%ymm10
  40789b:	62 52 3d 20 7f f0    	vpermt2ps %ymm8,%ymm24,%ymm14
  4078a1:	62 52 2d 20 7f d8    	vpermt2ps %ymm8,%ymm26,%ymm11
  4078a7:	62 c1 7c 28 28 e7    	vmovaps %ymm15,%ymm20
  4078ad:	62 31 7c 28 28 c0    	vmovaps %ymm16,%ymm8
  4078b3:	62 52 3d 20 7f c2    	vpermt2ps %ymm10,%ymm24,%ymm8
  4078b9:	62 c2 2d 20 7f c2    	vpermt2ps %ymm10,%ymm26,%ymm16
  4078bf:	62 a2 3d 20 7f e1    	vpermt2ps %ymm17,%ymm24,%ymm20
  4078c5:	62 32 2d 20 7f f9    	vpermt2ps %ymm17,%ymm26,%ymm15
  4078cb:	c4 41 7c 28 d5       	vmovaps %ymm13,%ymm10
  4078d0:	62 c1 7c 28 28 cc    	vmovaps %ymm12,%ymm17
  4078d6:	62 c1 7c 28 28 de    	vmovaps %ymm14,%ymm19
  4078dc:	62 32 3d 20 7f d2    	vpermt2ps %ymm18,%ymm24,%ymm10
  4078e2:	62 32 2d 20 7f ea    	vpermt2ps %ymm18,%ymm26,%ymm13
  4078e8:	62 c2 3d 20 7f c9    	vpermt2ps %ymm9,%ymm24,%ymm17
  4078ee:	62 c2 3d 20 7f d8    	vpermt2ps %ymm8,%ymm24,%ymm19
  4078f4:	62 52 2d 20 7f f0    	vpermt2ps %ymm8,%ymm26,%ymm14
  4078fa:	62 e1 7c 28 28 d1    	vmovaps %ymm1,%ymm18
  407900:	c5 7c 28 c6          	vmovaps %ymm6,%ymm8
  407904:	62 f2 2d 20 7f f7    	vpermt2ps %ymm7,%ymm26,%ymm6
  40790a:	62 f2 2d 20 7f ca    	vpermt2ps %ymm2,%ymm26,%ymm1
  407910:	62 e2 3d 20 7f d2    	vpermt2ps %ymm2,%ymm24,%ymm18
  407916:	c5 fc 28 d6          	vmovaps %ymm6,%ymm2
  40791a:	62 b1 7c 28 28 f1    	vmovaps %ymm17,%ymm6
  407920:	62 b2 3d 20 7f f3    	vpermt2ps %ymm19,%ymm24,%ymm6
  407926:	62 52 2d 20 7f e1    	vpermt2ps %ymm9,%ymm26,%ymm12
  40792c:	62 b1 4c 28 c2 cf 04 	vcmpneqps %ymm23,%ymm6,%k1
  407933:	c5 7c 28 cc          	vmovaps %ymm4,%ymm9
  407937:	c5 7c 29 d6          	vmovaps %ymm10,%ymm6
  40793b:	62 72 3d 20 7f cd    	vpermt2ps %ymm5,%ymm24,%ymm9
  407941:	62 b2 3d 20 7f f4    	vpermt2ps %ymm20,%ymm24,%ymm6
  407947:	62 b1 4c 28 c2 c7 04 	vcmpneqps %ymm23,%ymm6,%k0
  40794e:	c5 7c 29 ce          	vmovaps %ymm9,%ymm6
  407952:	62 f2 2d 20 7f e5    	vpermt2ps %ymm5,%ymm26,%ymm4
  407958:	62 72 3d 20 7f c7    	vpermt2ps %ymm7,%ymm24,%ymm8
  40795e:	c5 7c 29 dd          	vmovaps %ymm11,%ymm5
  407962:	62 b2 3d 20 7f f2    	vpermt2ps %ymm18,%ymm24,%ymm6
  407968:	62 b1 4c 28 c2 df 04 	vcmpneqps %ymm23,%ymm6,%k3
  40796f:	62 b2 3d 20 7f e8    	vpermt2ps %ymm16,%ymm24,%ymm5
  407975:	c5 7c 29 c6          	vmovaps %ymm8,%ymm6
  407979:	62 f2 3d 20 7f f5    	vpermt2ps %ymm5,%ymm24,%ymm6
  40797f:	62 b1 4c 28 c2 e7 04 	vcmpneqps %ymm23,%ymm6,%k4
  407986:	c5 7c 29 ee          	vmovaps %ymm13,%ymm6
  40798a:	62 d2 3d 20 7f f7    	vpermt2ps %ymm15,%ymm24,%ymm6
  407990:	62 b1 4c 28 c2 ef 04 	vcmpneqps %ymm23,%ymm6,%k5
  407997:	c5 7c 29 e6          	vmovaps %ymm12,%ymm6
  40799b:	62 d2 3d 20 7f f6    	vpermt2ps %ymm14,%ymm24,%ymm6
  4079a1:	62 b1 4c 28 c2 f7 04 	vcmpneqps %ymm23,%ymm6,%k6
  4079a8:	c5 fc 28 f4          	vmovaps %ymm4,%ymm6
  4079ac:	62 f2 3d 20 7f f1    	vpermt2ps %ymm1,%ymm24,%ymm6
  4079b2:	62 b1 4c 28 c2 ff 04 	vcmpneqps %ymm23,%ymm6,%k7
  4079b9:	c5 f5 45 c8          	korb   %k0,%k1,%k1
  4079bd:	c5 f9 93 c3          	kmovb  %k3,%eax
  4079c1:	62 32 2d 20 7f d8    	vpermt2ps %ymm16,%ymm26,%ymm11
  4079c7:	c5 fc 28 f2          	vmovaps %ymm2,%ymm6
  4079cb:	c5 f9 93 f1          	kmovb  %k1,%esi
  4079cf:	09 c6                	or     %eax,%esi
  4079d1:	62 d2 3d 20 7f f3    	vpermt2ps %ymm11,%ymm24,%ymm6
  4079d7:	c5 f9 93 c4          	kmovb  %k4,%eax
  4079db:	09 c6                	or     %eax,%esi
  4079dd:	62 b1 4c 28 c2 d7 04 	vcmpneqps %ymm23,%ymm6,%k2
  4079e4:	c5 f9 93 c5          	kmovb  %k5,%eax
  4079e8:	62 32 2d 20 7f d4    	vpermt2ps %ymm20,%ymm26,%ymm10
  4079ee:	09 c6                	or     %eax,%esi
  4079f0:	62 b1 7c 28 28 f9    	vmovaps %ymm17,%ymm7
  4079f6:	c5 f9 93 c6          	kmovb  %k6,%eax
  4079fa:	62 b1 2c 28 c2 df 04 	vcmpneqps %ymm23,%ymm10,%k3
  407a01:	09 c6                	or     %eax,%esi
  407a03:	62 b2 2d 20 7f fb    	vpermt2ps %ymm19,%ymm26,%ymm7
  407a09:	c5 f9 93 c7          	kmovb  %k7,%eax
  407a0d:	62 b1 44 28 c2 e7 04 	vcmpneqps %ymm23,%ymm7,%k4
  407a14:	09 c6                	or     %eax,%esi
  407a16:	62 32 2d 20 7f ca    	vpermt2ps %ymm18,%ymm26,%ymm9
  407a1c:	c5 f9 93 c2          	kmovb  %k2,%eax
  407a20:	62 72 2d 20 7f c5    	vpermt2ps %ymm5,%ymm26,%ymm8
  407a26:	09 c6                	or     %eax,%esi
  407a28:	62 b1 34 28 c2 ef 04 	vcmpneqps %ymm23,%ymm9,%k5
  407a2f:	c5 7c 29 ee          	vmovaps %ymm13,%ymm6
  407a33:	c5 7c 29 e5          	vmovaps %ymm12,%ymm5
  407a37:	c5 f9 93 c3          	kmovb  %k3,%eax
  407a3b:	62 b1 3c 28 c2 f7 04 	vcmpneqps %ymm23,%ymm8,%k6
  407a42:	09 c6                	or     %eax,%esi
  407a44:	62 d2 2d 20 7f f7    	vpermt2ps %ymm15,%ymm26,%ymm6
  407a4a:	62 d2 2d 20 7f ee    	vpermt2ps %ymm14,%ymm26,%ymm5
  407a50:	62 b1 54 28 c2 c7 04 	vcmpneqps %ymm23,%ymm5,%k0
  407a57:	c5 f9 93 c4          	kmovb  %k4,%eax
  407a5b:	62 b1 4c 28 c2 ff 04 	vcmpneqps %ymm23,%ymm6,%k7
  407a62:	09 c6                	or     %eax,%esi
  407a64:	62 f2 2d 20 7f e1    	vpermt2ps %ymm1,%ymm26,%ymm4
  407a6a:	c5 f9 93 c5          	kmovb  %k5,%eax
  407a6e:	09 c6                	or     %eax,%esi
  407a70:	62 b1 5c 28 c2 d7 04 	vcmpneqps %ymm23,%ymm4,%k2
  407a77:	c5 f9 93 c6          	kmovb  %k6,%eax
  407a7b:	62 d2 2d 20 7f d3    	vpermt2ps %ymm11,%ymm26,%ymm2
  407a81:	09 c6                	or     %eax,%esi
  407a83:	c5 f9 15 c0          	vunpckhpd %xmm0,%xmm0,%xmm0
  407a87:	c5 f9 93 c7          	kmovb  %k7,%eax
  407a8b:	09 c6                	or     %eax,%esi
  407a8d:	c5 f9 93 c0          	kmovb  %k0,%eax
  407a91:	62 b1 6c 28 c2 c7 04 	vcmpneqps %ymm23,%ymm2,%k0
  407a98:	09 c6                	or     %eax,%esi
  407a9a:	c5 fb 58 db          	vaddsd %xmm3,%xmm0,%xmm3
  407a9e:	c5 f9 93 c2          	kmovb  %k2,%eax
  407aa2:	09 c6                	or     %eax,%esi
  407aa4:	c5 f9 92 ce          	kmovb  %esi,%k1
  407aa8:	c5 f5 45 c8          	korb   %k0,%k1,%k1
  407aac:	62 f1 7d a9 6f 4c 24 	vmovdqa32 0x120(%rsp),%ymm1{%k1}{z}
  407ab3:	09 
  407ab4:	62 61 25 20 eb d9    	vpord  %ymm1,%ymm27,%ymm27
  407aba:	c4 e1 f9 7e db       	vmovq  %xmm3,%rbx
  407abf:	48 39 d1             	cmp    %rdx,%rcx
  407ac2:	0f 85 db f3 ff ff    	jne    406ea3 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x443>
  407ac8:	62 91 7d 08 6f cb    	vmovdqa32 %xmm27,%xmm1
  407ace:	62 63 7d 28 39 d8 01 	vextracti32x4 $0x1,%ymm27,%xmm0
  407ad5:	c5 f9 eb c1          	vpor   %xmm1,%xmm0,%xmm0
  407ad9:	c5 f1 73 d8 08       	vpsrldq $0x8,%xmm0,%xmm1
  407ade:	c5 f9 eb c1          	vpor   %xmm1,%xmm0,%xmm0
  407ae2:	c5 f1 73 d8 04       	vpsrldq $0x4,%xmm0,%xmm1
  407ae7:	c5 f9 eb c1          	vpor   %xmm1,%xmm0,%xmm0
  407aeb:	c5 f9 7e c0          	vmovd  %xmm0,%eax
  407aef:	41 09 c5             	or     %eax,%r13d
  407af2:	48 8d 84 24 80 19 00 	lea    0x1980(%rsp),%rax
  407af9:	00 
  407afa:	48 39 c1             	cmp    %rax,%rcx
  407afd:	0f 85 8c f3 ff ff    	jne    406e8f <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x42f>
  407b03:	c4 e2 78 49 c0       	tilerelease 
  407b08:	c5 f8 77             	vzeroupper 
  407b0b:	e9 af ef ff ff       	jmpq   406abf <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x5f>
  407b10:	48 8b 83 c8 00 00 00 	mov    0xc8(%rbx),%rax
  407b17:	80 38 00             	cmpb   $0x0,(%rax)
  407b1a:	0f 84 d5 10 00 00    	je     408bf5 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x2195>
  407b20:	c5 e1 ef db          	vpxor  %xmm3,%xmm3,%xmm3
  407b24:	62 f2 7d 48 58 05 4a 	vpbroadcastd 0x8d4a(%rip),%zmm0        # 410878 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x258>
  407b2b:	8d 00 00 
  407b2e:	b8 c0 c6 2d 00       	mov    $0x2dc6c0,%eax
  407b33:	62 f1 fd 48 6f e3    	vmovdqa64 %zmm3,%zmm4
  407b39:	62 f1 fd 48 6f eb    	vmovdqa64 %zmm3,%zmm5
  407b3f:	62 f1 fd 48 6f f3    	vmovdqa64 %zmm3,%zmm6
  407b45:	62 f1 fd 48 6f cb    	vmovdqa64 %zmm3,%zmm1
  407b4b:	62 f1 fd 48 6f fb    	vmovdqa64 %zmm3,%zmm7
  407b51:	62 f1 fd 48 6f d3    	vmovdqa64 %zmm3,%zmm2
  407b57:	62 71 fd 48 6f c3    	vmovdqa64 %zmm3,%zmm8
  407b5d:	62 71 fd 48 6f cb    	vmovdqa64 %zmm3,%zmm9
  407b63:	62 71 fd 48 6f d3    	vmovdqa64 %zmm3,%zmm10
  407b69:	62 71 fd 48 6f db    	vmovdqa64 %zmm3,%zmm11
  407b6f:	62 71 fd 48 6f e3    	vmovdqa64 %zmm3,%zmm12
  407b75:	62 72 7d 48 50 e0    	vpdpbusd %zmm0,%zmm0,%zmm12
  407b7b:	62 72 7d 48 50 d8    	vpdpbusd %zmm0,%zmm0,%zmm11
  407b81:	62 72 7d 48 50 d0    	vpdpbusd %zmm0,%zmm0,%zmm10
  407b87:	62 72 7d 48 50 c8    	vpdpbusd %zmm0,%zmm0,%zmm9
  407b8d:	62 72 7d 48 50 c0    	vpdpbusd %zmm0,%zmm0,%zmm8
  407b93:	62 f2 7d 48 50 d0    	vpdpbusd %zmm0,%zmm0,%zmm2
  407b99:	62 f2 7d 48 50 f8    	vpdpbusd %zmm0,%zmm0,%zmm7
  407b9f:	62 f2 7d 48 50 c8    	vpdpbusd %zmm0,%zmm0,%zmm1
  407ba5:	62 f2 7d 48 50 f0    	vpdpbusd %zmm0,%zmm0,%zmm6
  407bab:	62 f2 7d 48 50 e8    	vpdpbusd %zmm0,%zmm0,%zmm5
  407bb1:	62 f2 7d 48 50 e0    	vpdpbusd %zmm0,%zmm0,%zmm4
  407bb7:	62 f2 7d 48 50 d8    	vpdpbusd %zmm0,%zmm0,%zmm3
  407bbd:	ff c8                	dec    %eax
  407bbf:	75 b4                	jne    407b75 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x1115>
  407bc1:	62 53 fd 48 3b e5 01 	vextracti64x4 $0x1,%zmm12,%ymm13
  407bc8:	c4 41 15 fe e4       	vpaddd %ymm12,%ymm13,%ymm12
  407bcd:	62 53 fd 28 39 e5 01 	vextracti64x2 $0x1,%ymm12,%xmm13
  407bd4:	c4 41 19 fe e5       	vpaddd %xmm13,%xmm12,%xmm12
  407bd9:	c4 41 79 70 ec 4e    	vpshufd $0x4e,%xmm12,%xmm13
  407bdf:	c4 41 11 fe e4       	vpaddd %xmm12,%xmm13,%xmm12
  407be4:	c4 63 79 16 e2 01    	vpextrd $0x1,%xmm12,%edx
  407bea:	c5 79 7e e0          	vmovd  %xmm12,%eax
  407bee:	c5 f8 57 c0          	vxorps %xmm0,%xmm0,%xmm0
  407bf2:	01 d0                	add    %edx,%eax
  407bf4:	c5 7b 2a e0          	vcvtsi2sd %eax,%xmm0,%xmm12
  407bf8:	45 31 ed             	xor    %r13d,%r13d
  407bfb:	c5 1b 58 2d 1d 8c 00 	vaddsd 0x8c1d(%rip),%xmm12,%xmm13        # 410820 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x200>
  407c02:	00 
  407c03:	62 53 fd 48 3b dc 01 	vextracti64x4 $0x1,%zmm11,%ymm12
  407c0a:	c4 41 1d fe db       	vpaddd %ymm11,%ymm12,%ymm11
  407c0f:	62 53 fd 28 39 dc 01 	vextracti64x2 $0x1,%ymm11,%xmm12
  407c16:	c4 41 19 fe e3       	vpaddd %xmm11,%xmm12,%xmm12
  407c1b:	c4 41 79 70 dc 4e    	vpshufd $0x4e,%xmm12,%xmm11
  407c21:	c4 41 21 fe dc       	vpaddd %xmm12,%xmm11,%xmm11
  407c26:	c5 79 7e da          	vmovd  %xmm11,%edx
  407c2a:	c4 63 79 16 d8 01    	vpextrd $0x1,%xmm11,%eax
  407c30:	01 d0                	add    %edx,%eax
  407c32:	c5 7b 2a d8          	vcvtsi2sd %eax,%xmm0,%xmm11
  407c36:	c4 41 23 58 ed       	vaddsd %xmm13,%xmm11,%xmm13
  407c3b:	62 53 fd 48 3b d3 01 	vextracti64x4 $0x1,%zmm10,%ymm11
  407c42:	c4 41 25 fe d2       	vpaddd %ymm10,%ymm11,%ymm10
  407c47:	62 53 fd 28 39 d3 01 	vextracti64x2 $0x1,%ymm10,%xmm11
  407c4e:	c4 41 21 fe da       	vpaddd %xmm10,%xmm11,%xmm11
  407c53:	c4 41 79 70 d3 4e    	vpshufd $0x4e,%xmm11,%xmm10
  407c59:	c4 41 29 fe d3       	vpaddd %xmm11,%xmm10,%xmm10
  407c5e:	c4 63 79 16 d2 01    	vpextrd $0x1,%xmm10,%edx
  407c64:	c5 79 7e d0          	vmovd  %xmm10,%eax
  407c68:	01 d0                	add    %edx,%eax
  407c6a:	c5 7b 2a d0          	vcvtsi2sd %eax,%xmm0,%xmm10
  407c6e:	c4 41 2b 58 dd       	vaddsd %xmm13,%xmm10,%xmm11
  407c73:	62 53 fd 48 3b ca 01 	vextracti64x4 $0x1,%zmm9,%ymm10
  407c7a:	c4 41 2d fe c9       	vpaddd %ymm9,%ymm10,%ymm9
  407c7f:	62 53 fd 28 39 ca 01 	vextracti64x2 $0x1,%ymm9,%xmm10
  407c86:	c4 41 29 fe d1       	vpaddd %xmm9,%xmm10,%xmm10
  407c8b:	c4 41 79 70 ca 4e    	vpshufd $0x4e,%xmm10,%xmm9
  407c91:	c4 41 31 fe ca       	vpaddd %xmm10,%xmm9,%xmm9
  407c96:	c5 79 7e ca          	vmovd  %xmm9,%edx
  407c9a:	c4 63 79 16 c8 01    	vpextrd $0x1,%xmm9,%eax
  407ca0:	01 d0                	add    %edx,%eax
  407ca2:	c5 7b 2a c8          	vcvtsi2sd %eax,%xmm0,%xmm9
  407ca6:	c4 41 33 58 db       	vaddsd %xmm11,%xmm9,%xmm11
  407cab:	62 53 fd 48 3b c1 01 	vextracti64x4 $0x1,%zmm8,%ymm9
  407cb2:	c4 41 35 fe c0       	vpaddd %ymm8,%ymm9,%ymm8
  407cb7:	62 53 fd 28 39 c1 01 	vextracti64x2 $0x1,%ymm8,%xmm9
  407cbe:	c4 41 31 fe c8       	vpaddd %xmm8,%xmm9,%xmm9
  407cc3:	c4 41 79 70 c1 4e    	vpshufd $0x4e,%xmm9,%xmm8
  407cc9:	c4 41 39 fe c1       	vpaddd %xmm9,%xmm8,%xmm8
  407cce:	62 d3 fd 48 3b d1 01 	vextracti64x4 $0x1,%zmm2,%ymm9
  407cd5:	c4 c1 6d fe d1       	vpaddd %ymm9,%ymm2,%ymm2
  407cda:	62 d3 fd 28 39 d1 01 	vextracti64x2 $0x1,%ymm2,%xmm9
  407ce1:	c5 79 7e c2          	vmovd  %xmm8,%edx
  407ce5:	c5 31 fe ca          	vpaddd %xmm2,%xmm9,%xmm9
  407ce9:	c4 63 79 16 c0 01    	vpextrd $0x1,%xmm8,%eax
  407cef:	01 d0                	add    %edx,%eax
  407cf1:	c4 c1 79 70 d1 4e    	vpshufd $0x4e,%xmm9,%xmm2
  407cf7:	c4 c1 69 fe d1       	vpaddd %xmm9,%xmm2,%xmm2
  407cfc:	c5 7b 2a c0          	vcvtsi2sd %eax,%xmm0,%xmm8
  407d00:	c5 f9 7e d2          	vmovd  %xmm2,%edx
  407d04:	c4 e3 79 16 d0 01    	vpextrd $0x1,%xmm2,%eax
  407d0a:	01 d0                	add    %edx,%eax
  407d0c:	c5 fb 2a d0          	vcvtsi2sd %eax,%xmm0,%xmm2
  407d10:	c4 41 3b 58 c3       	vaddsd %xmm11,%xmm8,%xmm8
  407d15:	c4 41 6b 58 c0       	vaddsd %xmm8,%xmm2,%xmm8
  407d1a:	62 f3 fd 48 3b fa 01 	vextracti64x4 $0x1,%zmm7,%ymm2
  407d21:	c5 ed fe d7          	vpaddd %ymm7,%ymm2,%ymm2
  407d25:	62 f3 fd 28 39 d7 01 	vextracti64x2 $0x1,%ymm2,%xmm7
  407d2c:	c5 e9 fe d7          	vpaddd %xmm7,%xmm2,%xmm2
  407d30:	c5 f9 70 fa 4e       	vpshufd $0x4e,%xmm2,%xmm7
  407d35:	c5 c1 fe d2          	vpaddd %xmm2,%xmm7,%xmm2
  407d39:	c5 f9 7e d2          	vmovd  %xmm2,%edx
  407d3d:	c4 e3 79 16 d0 01    	vpextrd $0x1,%xmm2,%eax
  407d43:	01 d0                	add    %edx,%eax
  407d45:	c5 fb 2a d0          	vcvtsi2sd %eax,%xmm0,%xmm2
  407d49:	c4 41 6b 58 c0       	vaddsd %xmm8,%xmm2,%xmm8
  407d4e:	62 f3 fd 48 3b ca 01 	vextracti64x4 $0x1,%zmm1,%ymm2
  407d55:	c5 f5 fe ca          	vpaddd %ymm2,%ymm1,%ymm1
  407d59:	62 f3 fd 28 39 ca 01 	vextracti64x2 $0x1,%ymm1,%xmm2
  407d60:	c5 f1 fe ca          	vpaddd %xmm2,%xmm1,%xmm1
  407d64:	c5 f9 70 d1 4e       	vpshufd $0x4e,%xmm1,%xmm2
  407d69:	c5 e9 fe c9          	vpaddd %xmm1,%xmm2,%xmm1
  407d6d:	c5 f9 7e ca          	vmovd  %xmm1,%edx
  407d71:	c4 e3 79 16 c8 01    	vpextrd $0x1,%xmm1,%eax
  407d77:	01 d0                	add    %edx,%eax
  407d79:	c5 fb 2a c8          	vcvtsi2sd %eax,%xmm0,%xmm1
  407d7d:	c4 c1 73 58 d0       	vaddsd %xmm8,%xmm1,%xmm2
  407d82:	62 f3 fd 48 3b f1 01 	vextracti64x4 $0x1,%zmm6,%ymm1
  407d89:	c5 f5 fe ce          	vpaddd %ymm6,%ymm1,%ymm1
  407d8d:	62 f3 fd 28 39 ce 01 	vextracti64x2 $0x1,%ymm1,%xmm6
  407d94:	c5 c9 fe f1          	vpaddd %xmm1,%xmm6,%xmm6
  407d98:	c5 f9 70 ce 4e       	vpshufd $0x4e,%xmm6,%xmm1
  407d9d:	c5 f1 fe ce          	vpaddd %xmm6,%xmm1,%xmm1
  407da1:	c5 f9 7e ca          	vmovd  %xmm1,%edx
  407da5:	c4 e3 79 16 c8 01    	vpextrd $0x1,%xmm1,%eax
  407dab:	01 d0                	add    %edx,%eax
  407dad:	c5 fb 2a c8          	vcvtsi2sd %eax,%xmm0,%xmm1
  407db1:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  407db5:	62 f3 fd 48 3b e9 01 	vextracti64x4 $0x1,%zmm5,%ymm1
  407dbc:	c5 f5 fe cd          	vpaddd %ymm5,%ymm1,%ymm1
  407dc0:	62 f3 fd 28 39 cd 01 	vextracti64x2 $0x1,%ymm1,%xmm5
  407dc7:	c5 d1 fe e9          	vpaddd %xmm1,%xmm5,%xmm5
  407dcb:	c5 f9 70 cd 4e       	vpshufd $0x4e,%xmm5,%xmm1
  407dd0:	c5 f1 fe cd          	vpaddd %xmm5,%xmm1,%xmm1
  407dd4:	c5 f9 7e ca          	vmovd  %xmm1,%edx
  407dd8:	c4 e3 79 16 c8 01    	vpextrd $0x1,%xmm1,%eax
  407dde:	01 d0                	add    %edx,%eax
  407de0:	c5 fb 2a c8          	vcvtsi2sd %eax,%xmm0,%xmm1
  407de4:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  407de8:	62 f3 fd 48 3b e1 01 	vextracti64x4 $0x1,%zmm4,%ymm1
  407def:	c5 f5 fe cc          	vpaddd %ymm4,%ymm1,%ymm1
  407df3:	62 f3 fd 28 39 cc 01 	vextracti64x2 $0x1,%ymm1,%xmm4
  407dfa:	c5 d9 fe e1          	vpaddd %xmm1,%xmm4,%xmm4
  407dfe:	c5 f9 70 cc 4e       	vpshufd $0x4e,%xmm4,%xmm1
  407e03:	c5 f1 fe cc          	vpaddd %xmm4,%xmm1,%xmm1
  407e07:	c5 f9 7e ca          	vmovd  %xmm1,%edx
  407e0b:	c4 e3 79 16 c8 01    	vpextrd $0x1,%xmm1,%eax
  407e11:	01 d0                	add    %edx,%eax
  407e13:	c5 fb 2a c8          	vcvtsi2sd %eax,%xmm0,%xmm1
  407e17:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  407e1b:	62 f3 fd 48 3b d9 01 	vextracti64x4 $0x1,%zmm3,%ymm1
  407e22:	c5 f5 fe cb          	vpaddd %ymm3,%ymm1,%ymm1
  407e26:	62 f3 fd 28 39 cb 01 	vextracti64x2 $0x1,%ymm1,%xmm3
  407e2d:	c5 e1 fe d9          	vpaddd %xmm1,%xmm3,%xmm3
  407e31:	c5 f9 70 cb 4e       	vpshufd $0x4e,%xmm3,%xmm1
  407e36:	c5 f1 fe cb          	vpaddd %xmm3,%xmm1,%xmm1
  407e3a:	c5 f9 7e ca          	vmovd  %xmm1,%edx
  407e3e:	c4 e3 79 16 c8 01    	vpextrd $0x1,%xmm1,%eax
  407e44:	01 d0                	add    %edx,%eax
  407e46:	c5 fb 2a c0          	vcvtsi2sd %eax,%xmm0,%xmm0
  407e4a:	c5 fb 58 f2          	vaddsd %xmm2,%xmm0,%xmm6
  407e4e:	c4 e1 f9 7e f3       	vmovq  %xmm6,%rbx
  407e53:	c5 f8 77             	vzeroupper 
  407e56:	e9 64 ec ff ff       	jmpq   406abf <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x5f>
  407e5b:	31 c0                	xor    %eax,%eax
  407e5d:	ba 12 00 00 00       	mov    $0x12,%edx
  407e62:	be 23 10 00 00       	mov    $0x1023,%esi
  407e67:	bf 9e 00 00 00       	mov    $0x9e,%edi
  407e6c:	e8 df b1 ff ff       	callq  403050 <syscall@plt>
  407e71:	48 85 c0             	test   %rax,%rax
  407e74:	0f 94 c0             	sete   %al
  407e77:	64 88 04 25 f8 ff ff 	mov    %al,%fs:0xfffffffffffffff8
  407e7e:	ff 
  407e7f:	64 c6 04 25 f0 ff ff 	movb   $0x1,%fs:0xfffffffffffffff0
  407e86:	ff 01 
  407e88:	e9 21 ec ff ff       	jmpq   406aae <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x4e>
  407e8d:	48 8d 9c 24 80 01 00 	lea    0x180(%rsp),%rbx
  407e94:	00 
  407e95:	48 89 df             	mov    %rbx,%rdi
  407e98:	ba 00 04 00 00       	mov    $0x400,%edx
  407e9d:	be 01 00 00 00       	mov    $0x1,%esi
  407ea2:	e8 e9 b2 ff ff       	callq  403190 <memset@plt>
  407ea7:	48 8d 8c 24 80 05 00 	lea    0x580(%rsp),%rcx
  407eae:	00 
  407eaf:	48 89 cf             	mov    %rcx,%rdi
  407eb2:	ba 00 04 00 00       	mov    $0x400,%edx
  407eb7:	be 01 00 00 00       	mov    $0x1,%esi
  407ebc:	e8 cf b2 ff ff       	callq  403190 <memset@plt>
  407ec1:	48 89 c1             	mov    %rax,%rcx
  407ec4:	b8 40 00 00 00       	mov    $0x40,%eax
  407ec9:	c4 e2 7b 4b 24 03    	tileloadd (%rbx,%rax,1),%tmm4
  407ecf:	c4 e2 7b 4b 2c 01    	tileloadd (%rcx,%rax,1),%tmm5
  407ed5:	ba 00 04 00 00       	mov    $0x400,%edx
  407eda:	c4 e2 7b 49 c0       	tilezero %tmm0
  407edf:	c4 e2 7b 49 c8       	tilezero %tmm1
  407ee4:	c4 e2 7b 49 d0       	tilezero %tmm2
  407ee9:	c4 e2 7b 49 d8       	tilezero %tmm3
  407eee:	b8 00 01 00 00       	mov    $0x100,%eax
  407ef3:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  407ef8:	c4 e2 53 5e c4       	tdpbssd %tmm5,%tmm4,%tmm0
  407efd:	c4 e2 53 5e cc       	tdpbssd %tmm5,%tmm4,%tmm1
  407f02:	c4 e2 53 5e d4       	tdpbssd %tmm5,%tmm4,%tmm2
  407f07:	c4 e2 53 5e dc       	tdpbssd %tmm5,%tmm4,%tmm3
  407f0c:	ff c8                	dec    %eax
  407f0e:	75 e8                	jne    407ef8 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x1498>
  407f10:	ff ca                	dec    %edx
  407f12:	75 c6                	jne    407eda <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x147a>
  407f14:	48 8d 8c 24 80 09 00 	lea    0x980(%rsp),%rcx
  407f1b:	00 
  407f1c:	b8 40 00 00 00       	mov    $0x40,%eax
  407f21:	c4 e2 7a 4b 04 01    	tilestored %tmm0,(%rcx,%rax,1)
  407f27:	48 8d 94 24 80 0d 00 	lea    0xd80(%rsp),%rdx
  407f2e:	00 
  407f2f:	c4 e2 7a 4b 0c 02    	tilestored %tmm1,(%rdx,%rax,1)
  407f35:	48 8d 94 24 80 11 00 	lea    0x1180(%rsp),%rdx
  407f3c:	00 
  407f3d:	c4 e2 7a 4b 14 02    	tilestored %tmm2,(%rdx,%rax,1)
  407f43:	48 8d 94 24 80 15 00 	lea    0x1580(%rsp),%rdx
  407f4a:	00 
  407f4b:	c4 e2 7a 4b 1c 02    	tilestored %tmm3,(%rdx,%rax,1)
  407f51:	62 61 7d 28 6f 05 a5 	vmovdqa32 0x88a5(%rip),%ymm24        # 410800 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1e0>
  407f58:	88 00 00 
  407f5b:	62 61 7d 28 6f 0d 7b 	vmovdqa32 0x887b(%rip),%ymm25        # 4107e0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1c0>
  407f62:	88 00 00 
  407f65:	c4 e2 7d 58 1d 92 88 	vpbroadcastd 0x8892(%rip),%ymm3        # 410800 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x1e0>
  407f6c:	00 00 
  407f6e:	48 8b 1d ab 88 00 00 	mov    0x88ab(%rip),%rbx        # 410820 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x200>
  407f75:	62 e2 7d 28 58 3d c1 	vpbroadcastd 0x88c1(%rip),%ymm23        # 410840 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x220>
  407f7c:	88 00 00 
  407f7f:	62 01 7d 28 6f d0    	vmovdqa32 %ymm24,%ymm26
  407f85:	45 31 ed             	xor    %r13d,%r13d
  407f88:	c5 fd 7f 9c 24 20 01 	vmovdqa %ymm3,0x120(%rsp)
  407f8f:	00 00 
  407f91:	62 01 7d 28 6f c1    	vmovdqa32 %ymm25,%ymm24
  407f97:	48 81 c1 00 04 00 00 	add    $0x400,%rcx
  407f9e:	48 8d 91 00 fc ff ff 	lea    -0x400(%rcx),%rdx
  407fa5:	62 01 25 00 ef db    	vpxord %xmm27,%xmm27,%xmm27
  407fab:	c5 fd 6f 32          	vmovdqa (%rdx),%ymm6
  407faf:	c5 fd 6f 9a 20 01 00 	vmovdqa 0x120(%rdx),%ymm3
  407fb6:	00 
  407fb7:	62 b3 7d 28 39 f5 01 	vextracti32x4 $0x1,%ymm6,%xmm21
  407fbe:	c5 fd 6f 72 40       	vmovdqa 0x40(%rdx),%ymm6
  407fc3:	c5 fd 6f 7a 20       	vmovdqa 0x20(%rdx),%ymm7
  407fc8:	c4 e3 7d 39 f1 01    	vextracti128 $0x1,%ymm6,%xmm1
  407fce:	c5 fd 6f 72 60       	vmovdqa 0x60(%rdx),%ymm6
  407fd3:	c4 e3 7d 39 dd 01    	vextracti128 $0x1,%ymm3,%xmm5
  407fd9:	c4 e3 7d 39 f0 01    	vextracti128 $0x1,%ymm6,%xmm0
  407fdf:	c5 fd 6f b2 80 00 00 	vmovdqa 0x80(%rdx),%ymm6
  407fe6:	00 
  407fe7:	c5 fe e6 c0          	vcvtdq2pd %xmm0,%ymm0
  407feb:	c4 c3 7d 39 f5 01    	vextracti128 $0x1,%ymm6,%xmm13
  407ff1:	c5 fd 6f b2 a0 00 00 	vmovdqa 0xa0(%rdx),%ymm6
  407ff8:	00 
  407ff9:	c5 fd 29 44 24 60    	vmovapd %ymm0,0x60(%rsp)
  407fff:	c4 c3 7d 39 f4 01    	vextracti128 $0x1,%ymm6,%xmm12
  408005:	c5 fd 6f b2 c0 00 00 	vmovdqa 0xc0(%rdx),%ymm6
  40800c:	00 
  40800d:	c5 fd 6f 82 a0 01 00 	vmovdqa 0x1a0(%rdx),%ymm0
  408014:	00 
  408015:	c5 fd 6f 9a 40 01 00 	vmovdqa 0x140(%rdx),%ymm3
  40801c:	00 
  40801d:	c4 c3 7d 39 f1 01    	vextracti128 $0x1,%ymm6,%xmm9
  408023:	c5 fd 6f b2 e0 00 00 	vmovdqa 0xe0(%rdx),%ymm6
  40802a:	00 
  40802b:	62 93 7d 28 39 c7 01 	vextracti32x4 $0x1,%ymm0,%xmm31
  408032:	62 61 7e 28 e6 72 02 	vcvtdq2pd 0x20(%rdx),%ymm30
  408039:	62 61 7e 28 e6 6a 04 	vcvtdq2pd 0x40(%rdx),%ymm29
  408040:	c5 7e e6 b2 40 01 00 	vcvtdq2pd 0x140(%rdx),%ymm14
  408047:	00 
  408048:	62 e1 7e 28 e6 32    	vcvtdq2pd (%rdx),%ymm22
  40804e:	62 e1 7e 28 e6 5a 06 	vcvtdq2pd 0x60(%rdx),%ymm19
  408055:	62 e1 7e 28 e6 52 08 	vcvtdq2pd 0x80(%rdx),%ymm18
  40805c:	62 e1 7e 28 e6 4a 0a 	vcvtdq2pd 0xa0(%rdx),%ymm17
  408063:	62 e1 7e 28 e6 42 0c 	vcvtdq2pd 0xc0(%rdx),%ymm16
  40806a:	c5 7e e6 ba e0 00 00 	vcvtdq2pd 0xe0(%rdx),%ymm15
  408071:	00 
  408072:	62 61 7e 28 e6 62 10 	vcvtdq2pd 0x100(%rdx),%ymm28
  408079:	62 61 7e 28 e6 4a 12 	vcvtdq2pd 0x120(%rdx),%ymm25
  408080:	c5 7e e6 9a 60 01 00 	vcvtdq2pd 0x160(%rdx),%ymm11
  408087:	00 
  408088:	c5 7e e6 92 80 01 00 	vcvtdq2pd 0x180(%rdx),%ymm10
  40808f:	00 
  408090:	c5 7e e6 82 a0 01 00 	vcvtdq2pd 0x1a0(%rdx),%ymm8
  408097:	00 
  408098:	c5 fd 6f 92 80 01 00 	vmovdqa 0x180(%rdx),%ymm2
  40809f:	00 
  4080a0:	62 91 7e 28 e6 c7    	vcvtdq2pd %xmm31,%ymm0
  4080a6:	62 b3 7d 28 39 fc 01 	vextracti32x4 $0x1,%ymm7,%xmm20
  4080ad:	62 61 7e 28 e6 7a 1c 	vcvtdq2pd 0x1c0(%rdx),%ymm31
  4080b4:	c4 e3 7d 39 f7 01    	vextracti128 $0x1,%ymm6,%xmm7
  4080ba:	c4 e3 7d 39 dc 01    	vextracti128 $0x1,%ymm3,%xmm4
  4080c0:	c5 fd 6f b2 00 01 00 	vmovdqa 0x100(%rdx),%ymm6
  4080c7:	00 
  4080c8:	c5 fd 6f 9a 60 01 00 	vmovdqa 0x160(%rdx),%ymm3
  4080cf:	00 
  4080d0:	c5 fd 29 84 24 80 00 	vmovapd %ymm0,0x80(%rsp)
  4080d7:	00 00 
  4080d9:	c5 fe e6 c9          	vcvtdq2pd %xmm1,%ymm1
  4080dd:	c5 fd 29 4c 24 40    	vmovapd %ymm1,0x40(%rsp)
  4080e3:	62 61 fd 28 29 7c 24 	vmovapd %ymm31,0xa0(%rsp)
  4080ea:	05 
  4080eb:	c5 fd 6f 82 c0 01 00 	vmovdqa 0x1c0(%rdx),%ymm0
  4080f2:	00 
  4080f3:	62 e1 fd 08 13 74 24 	vmovlpd %xmm22,0x38(%rsp)
  4080fa:	07 
  4080fb:	62 93 7d 28 39 c7 01 	vextracti32x4 $0x1,%ymm0,%xmm31
  408102:	62 91 7e 28 e6 c7    	vcvtdq2pd %xmm31,%ymm0
  408108:	c5 fd 29 84 24 c0 00 	vmovapd %ymm0,0xc0(%rsp)
  40810f:	00 00 
  408111:	c5 fd 6f 82 e0 01 00 	vmovdqa 0x1e0(%rdx),%ymm0
  408118:	00 
  408119:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
  40811e:	62 61 7e 28 e6 7a 1e 	vcvtdq2pd 0x1e0(%rdx),%ymm31
  408125:	62 61 fd 28 29 7c 24 	vmovapd %ymm31,0xe0(%rsp)
  40812c:	07 
  40812d:	62 93 7d 28 39 c7 01 	vextracti32x4 $0x1,%ymm0,%xmm31
  408134:	c4 e1 f9 6e c8       	vmovq  %rax,%xmm1
  408139:	62 91 7e 28 e6 c7    	vcvtdq2pd %xmm31,%ymm0
  40813f:	c5 fd 29 84 24 00 01 	vmovapd %ymm0,0x100(%rsp)
  408146:	00 00 
  408148:	c4 e1 f9 6e c3       	vmovq  %rbx,%xmm0
  40814d:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  408151:	62 b1 cd 00 15 ce    	vunpckhpd %xmm22,%xmm22,%xmm1
  408157:	62 a3 fd 28 19 f6 01 	vextractf64x2 $0x1,%ymm22,%xmm22
  40815e:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  408162:	62 e1 fd 08 13 74 24 	vmovlpd %xmm22,0x38(%rsp)
  408169:	07 
  40816a:	48 8b 74 24 38       	mov    0x38(%rsp),%rsi
  40816f:	c4 e1 f9 7e c8       	vmovq  %xmm1,%rax
  408174:	62 61 fd 08 6e f8    	vmovq  %rax,%xmm31
  40817a:	c4 e1 f9 6e ce       	vmovq  %rsi,%xmm1
  40817f:	62 91 f7 08 58 cf    	vaddsd %xmm31,%xmm1,%xmm1
  408185:	62 21 cd 00 15 fe    	vunpckhpd %xmm22,%xmm22,%xmm31
  40818b:	62 a1 7e 28 e6 ed    	vcvtdq2pd %xmm21,%ymm21
  408191:	62 f1 87 00 58 c9    	vaddsd %xmm1,%xmm31,%xmm1
  408197:	62 e1 fd 08 13 6c 24 	vmovlpd %xmm21,0x38(%rsp)
  40819e:	07 
  40819f:	48 8b 74 24 38       	mov    0x38(%rsp),%rsi
  4081a4:	c4 e1 f9 7e c8       	vmovq  %xmm1,%rax
  4081a9:	62 e1 fd 08 6e f0    	vmovq  %rax,%xmm22
  4081af:	c4 e1 f9 6e ce       	vmovq  %rsi,%xmm1
  4081b4:	62 b1 f7 08 58 ce    	vaddsd %xmm22,%xmm1,%xmm1
  4081ba:	62 21 d5 00 15 fd    	vunpckhpd %xmm21,%xmm21,%xmm31
  4081c0:	62 a3 fd 28 19 ed 01 	vextractf64x2 $0x1,%ymm21,%xmm21
  4081c7:	62 e1 fd 08 13 6c 24 	vmovlpd %xmm21,0x38(%rsp)
  4081ce:	07 
  4081cf:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
  4081d4:	62 61 87 00 58 f9    	vaddsd %xmm1,%xmm31,%xmm31
  4081da:	c4 e1 f9 6e c8       	vmovq  %rax,%xmm1
  4081df:	62 61 fd 08 13 74 24 	vmovlpd %xmm30,0x38(%rsp)
  4081e6:	07 
  4081e7:	62 01 f7 08 58 ff    	vaddsd %xmm31,%xmm1,%xmm31
  4081ed:	62 a1 d5 00 15 f5    	vunpckhpd %xmm21,%xmm21,%xmm22
  4081f3:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
  4081f8:	62 81 cf 00 58 f7    	vaddsd %xmm31,%xmm22,%xmm22
  4081fe:	c4 e1 f9 6e c8       	vmovq  %rax,%xmm1
  408203:	62 01 8d 00 15 fe    	vunpckhpd %xmm30,%xmm30,%xmm31
  408209:	62 a1 f7 08 58 f6    	vaddsd %xmm22,%xmm1,%xmm22
  40820f:	62 a1 7e 28 e6 e4    	vcvtdq2pd %xmm20,%ymm20
  408215:	c5 fd 28 4c 24 40    	vmovapd 0x40(%rsp),%ymm1
  40821b:	62 21 87 00 58 fe    	vaddsd %xmm22,%xmm31,%xmm31
  408221:	62 23 fd 28 19 f6 01 	vextractf64x2 $0x1,%ymm30,%xmm22
  408228:	62 e1 fd 08 13 74 24 	vmovlpd %xmm22,0x38(%rsp)
  40822f:	07 
  408230:	62 61 ff 08 10 74 24 	vmovsd 0x38(%rsp),%xmm30
  408237:	07 
  408238:	62 a1 cd 00 15 f6    	vunpckhpd %xmm22,%xmm22,%xmm22
  40823e:	62 01 8f 00 58 f7    	vaddsd %xmm31,%xmm30,%xmm30
  408244:	62 e1 fd 08 13 64 24 	vmovlpd %xmm20,0x38(%rsp)
  40824b:	07 
  40824c:	62 61 ff 08 10 7c 24 	vmovsd 0x38(%rsp),%xmm31
  408253:	07 
  408254:	62 81 cf 00 58 f6    	vaddsd %xmm30,%xmm22,%xmm22
  40825a:	62 21 dd 00 15 f4    	vunpckhpd %xmm20,%xmm20,%xmm30
  408260:	62 a3 fd 28 19 e4 01 	vextractf64x2 $0x1,%ymm20,%xmm20
  408267:	62 a1 87 00 58 f6    	vaddsd %xmm22,%xmm31,%xmm22
  40826d:	62 e1 fd 08 13 64 24 	vmovlpd %xmm20,0x38(%rsp)
  408274:	07 
  408275:	62 a1 dd 00 15 ec    	vunpckhpd %xmm20,%xmm20,%xmm21
  40827b:	62 21 8f 00 58 f6    	vaddsd %xmm22,%xmm30,%xmm30
  408281:	62 e1 ff 08 10 74 24 	vmovsd 0x38(%rsp),%xmm22
  408288:	07 
  408289:	62 61 fd 08 13 6c 24 	vmovlpd %xmm29,0x38(%rsp)
  408290:	07 
  408291:	62 81 cf 00 58 f6    	vaddsd %xmm30,%xmm22,%xmm22
  408297:	62 61 ff 08 10 74 24 	vmovsd 0x38(%rsp),%xmm30
  40829e:	07 
  40829f:	c5 f9 13 4c 24 40    	vmovlpd %xmm1,0x40(%rsp)
  4082a5:	62 a1 d7 00 58 ee    	vaddsd %xmm22,%xmm21,%xmm21
  4082ab:	62 81 95 00 15 f5    	vunpckhpd %xmm29,%xmm29,%xmm22
  4082b1:	c4 41 7e e6 ed       	vcvtdq2pd %xmm13,%ymm13
  4082b6:	62 a1 8f 00 58 ed    	vaddsd %xmm21,%xmm30,%xmm21
  4082bc:	c4 41 7e e6 e4       	vcvtdq2pd %xmm12,%ymm12
  4082c1:	c4 41 7e e6 c9       	vcvtdq2pd %xmm9,%ymm9
  4082c6:	62 a1 cf 00 58 f5    	vaddsd %xmm21,%xmm22,%xmm22
  4082cc:	62 23 fd 28 19 ed 01 	vextractf64x2 $0x1,%ymm29,%xmm21
  4082d3:	62 e1 fd 08 13 6c 24 	vmovlpd %xmm21,0x38(%rsp)
  4082da:	07 
  4082db:	62 61 ff 08 10 6c 24 	vmovsd 0x38(%rsp),%xmm29
  4082e2:	07 
  4082e3:	62 a1 d5 00 15 ed    	vunpckhpd %xmm21,%xmm21,%xmm21
  4082e9:	62 a1 97 00 58 f6    	vaddsd %xmm22,%xmm29,%xmm22
  4082ef:	62 61 ff 08 10 6c 24 	vmovsd 0x40(%rsp),%xmm29
  4082f6:	08 
  4082f7:	62 e1 fd 08 13 5c 24 	vmovlpd %xmm19,0x40(%rsp)
  4082fe:	08 
  4082ff:	62 a1 d7 00 58 ee    	vaddsd %xmm22,%xmm21,%xmm21
  408305:	62 e1 f5 08 15 f1    	vunpckhpd %xmm1,%xmm1,%xmm22
  40830b:	62 f3 fd 28 19 c9 01 	vextractf64x2 $0x1,%ymm1,%xmm1
  408312:	62 a1 97 00 58 ed    	vaddsd %xmm21,%xmm29,%xmm21
  408318:	62 e1 f5 08 15 e1    	vunpckhpd %xmm1,%xmm1,%xmm20
  40831e:	c5 fe e6 ff          	vcvtdq2pd %xmm7,%ymm7
  408322:	62 a1 cf 00 58 f5    	vaddsd %xmm21,%xmm22,%xmm22
  408328:	c4 e3 7d 39 f6 01    	vextracti128 $0x1,%ymm6,%xmm6
  40832e:	c5 fe e6 f6          	vcvtdq2pd %xmm6,%ymm6
  408332:	62 a1 f7 08 58 ee    	vaddsd %xmm22,%xmm1,%xmm21
  408338:	62 e1 ff 08 10 74 24 	vmovsd 0x40(%rsp),%xmm22
  40833f:	08 
  408340:	c5 fe e6 ed          	vcvtdq2pd %xmm5,%ymm5
  408344:	62 a1 df 00 58 e5    	vaddsd %xmm21,%xmm20,%xmm20
  40834a:	62 a1 e5 00 15 eb    	vunpckhpd %xmm19,%xmm19,%xmm21
  408350:	62 a3 fd 28 19 db 01 	vextractf64x2 $0x1,%ymm19,%xmm19
  408357:	62 a1 cf 00 58 e4    	vaddsd %xmm20,%xmm22,%xmm20
  40835d:	62 e1 fd 08 13 5c 24 	vmovlpd %xmm19,0x40(%rsp)
  408364:	08 
  408365:	62 e1 ff 08 10 74 24 	vmovsd 0x40(%rsp),%xmm22
  40836c:	08 
  40836d:	62 a1 d7 00 58 ec    	vaddsd %xmm20,%xmm21,%xmm21
  408373:	c5 fd 28 44 24 60    	vmovapd 0x60(%rsp),%ymm0
  408379:	62 a1 e5 00 15 e3    	vunpckhpd %xmm19,%xmm19,%xmm20
  40837f:	62 a1 cf 00 58 ed    	vaddsd %xmm21,%xmm22,%xmm21
  408385:	c5 f9 13 44 24 60    	vmovlpd %xmm0,0x60(%rsp)
  40838b:	62 e1 ff 08 10 74 24 	vmovsd 0x60(%rsp),%xmm22
  408392:	0c 
  408393:	62 a1 df 00 58 e5    	vaddsd %xmm21,%xmm20,%xmm20
  408399:	62 e1 fd 08 15 e8    	vunpckhpd %xmm0,%xmm0,%xmm21
  40839f:	62 f3 fd 28 19 c0 01 	vextractf64x2 $0x1,%ymm0,%xmm0
  4083a6:	62 a1 cf 00 58 e4    	vaddsd %xmm20,%xmm22,%xmm20
  4083ac:	62 e1 fd 08 15 d8    	vunpckhpd %xmm0,%xmm0,%xmm19
  4083b2:	62 e1 fd 08 13 54 24 	vmovlpd %xmm18,0x60(%rsp)
  4083b9:	0c 
  4083ba:	62 a1 d7 00 58 ec    	vaddsd %xmm20,%xmm21,%xmm21
  4083c0:	c5 fe e6 e4          	vcvtdq2pd %xmm4,%ymm4
  4083c4:	c4 e3 7d 39 db 01    	vextracti128 $0x1,%ymm3,%xmm3
  4083ca:	62 a1 ff 08 58 e5    	vaddsd %xmm21,%xmm0,%xmm20
  4083d0:	62 e1 ff 08 10 6c 24 	vmovsd 0x60(%rsp),%xmm21
  4083d7:	0c 
  4083d8:	c5 fe e6 db          	vcvtdq2pd %xmm3,%ymm3
  4083dc:	62 a1 e7 00 58 dc    	vaddsd %xmm20,%xmm19,%xmm19
  4083e2:	62 a1 ed 00 15 e2    	vunpckhpd %xmm18,%xmm18,%xmm20
  4083e8:	62 a3 fd 28 19 d2 01 	vextractf64x2 $0x1,%ymm18,%xmm18
  4083ef:	62 a1 d7 00 58 db    	vaddsd %xmm19,%xmm21,%xmm19
  4083f5:	62 e1 fd 08 13 54 24 	vmovlpd %xmm18,0x60(%rsp)
  4083fc:	0c 
  4083fd:	62 e1 ff 08 10 6c 24 	vmovsd 0x60(%rsp),%xmm21
  408404:	0c 
  408405:	62 a1 df 00 58 e3    	vaddsd %xmm19,%xmm20,%xmm20
  40840b:	62 a1 ed 00 15 da    	vunpckhpd %xmm18,%xmm18,%xmm19
  408411:	c5 79 13 6c 24 60    	vmovlpd %xmm13,0x60(%rsp)
  408417:	62 a1 d7 00 58 e4    	vaddsd %xmm20,%xmm21,%xmm20
  40841d:	62 e1 ff 08 10 6c 24 	vmovsd 0x60(%rsp),%xmm21
  408424:	0c 
  408425:	62 e1 fd 08 13 4c 24 	vmovlpd %xmm17,0x60(%rsp)
  40842c:	0c 
  40842d:	62 a1 e7 00 58 dc    	vaddsd %xmm20,%xmm19,%xmm19
  408433:	62 c1 95 08 15 e5    	vunpckhpd %xmm13,%xmm13,%xmm20
  408439:	62 53 fd 28 19 ed 01 	vextractf64x2 $0x1,%ymm13,%xmm13
  408440:	62 a1 d7 00 58 db    	vaddsd %xmm19,%xmm21,%xmm19
  408446:	62 c1 95 08 15 d5    	vunpckhpd %xmm13,%xmm13,%xmm18
  40844c:	c4 e3 7d 39 d2 01    	vextracti128 $0x1,%ymm2,%xmm2
  408452:	62 a1 df 00 58 e3    	vaddsd %xmm19,%xmm20,%xmm20
  408458:	c5 fe e6 d2          	vcvtdq2pd %xmm2,%ymm2
  40845c:	48 81 c2 00 02 00 00 	add    $0x200,%rdx
  408463:	62 a1 97 08 58 dc    	vaddsd %xmm20,%xmm13,%xmm19
  408469:	62 e1 ff 08 10 64 24 	vmovsd 0x60(%rsp),%xmm20
  408470:	0c 
  408471:	62 43 fd 28 19 cd 01 	vextractf64x2 $0x1,%ymm25,%xmm13
  408478:	62 a1 ef 00 58 d3    	vaddsd %xmm19,%xmm18,%xmm18
  40847e:	62 a1 f5 00 15 d9    	vunpckhpd %xmm17,%xmm17,%xmm19
  408484:	62 a3 fd 28 19 c9 01 	vextractf64x2 $0x1,%ymm17,%xmm17
  40848b:	62 a1 df 00 58 d2    	vaddsd %xmm18,%xmm20,%xmm18
  408491:	62 e1 fd 08 13 4c 24 	vmovlpd %xmm17,0x60(%rsp)
  408498:	0c 
  408499:	62 e1 ff 08 10 64 24 	vmovsd 0x60(%rsp),%xmm20
  4084a0:	0c 
  4084a1:	62 a1 e7 00 58 da    	vaddsd %xmm18,%xmm19,%xmm19
  4084a7:	62 a1 f5 00 15 d1    	vunpckhpd %xmm17,%xmm17,%xmm18
  4084ad:	c5 79 13 64 24 60    	vmovlpd %xmm12,0x60(%rsp)
  4084b3:	62 a1 df 00 58 db    	vaddsd %xmm19,%xmm20,%xmm19
  4084b9:	62 e1 ff 08 10 64 24 	vmovsd 0x60(%rsp),%xmm20
  4084c0:	0c 
  4084c1:	62 e1 fd 08 13 44 24 	vmovlpd %xmm16,0x60(%rsp)
  4084c8:	0c 
  4084c9:	62 a1 ef 00 58 d3    	vaddsd %xmm19,%xmm18,%xmm18
  4084cf:	62 c1 9d 08 15 dc    	vunpckhpd %xmm12,%xmm12,%xmm19
  4084d5:	62 53 fd 28 19 e4 01 	vextractf64x2 $0x1,%ymm12,%xmm12
  4084dc:	62 a1 df 00 58 d2    	vaddsd %xmm18,%xmm20,%xmm18
  4084e2:	62 c1 9d 08 15 cc    	vunpckhpd %xmm12,%xmm12,%xmm17
  4084e8:	62 a1 e7 00 58 da    	vaddsd %xmm18,%xmm19,%xmm19
  4084ee:	62 a1 9f 08 58 d3    	vaddsd %xmm19,%xmm12,%xmm18
  4084f4:	62 e1 ff 08 10 5c 24 	vmovsd 0x60(%rsp),%xmm19
  4084fb:	0c 
  4084fc:	62 53 fd 28 19 f4 01 	vextractf64x2 $0x1,%ymm14,%xmm12
  408503:	62 a1 f7 00 58 ca    	vaddsd %xmm18,%xmm17,%xmm17
  408509:	62 a1 fd 00 15 d0    	vunpckhpd %xmm16,%xmm16,%xmm18
  40850f:	62 a3 fd 28 19 c0 01 	vextractf64x2 $0x1,%ymm16,%xmm16
  408516:	62 a1 e7 00 58 c9    	vaddsd %xmm17,%xmm19,%xmm17
  40851c:	62 e1 fd 08 13 44 24 	vmovlpd %xmm16,0x60(%rsp)
  408523:	0c 
  408524:	62 e1 ff 08 10 5c 24 	vmovsd 0x60(%rsp),%xmm19
  40852b:	0c 
  40852c:	62 a1 ef 00 58 d1    	vaddsd %xmm17,%xmm18,%xmm18
  408532:	62 a1 fd 00 15 c8    	vunpckhpd %xmm16,%xmm16,%xmm17
  408538:	c5 79 13 4c 24 60    	vmovlpd %xmm9,0x60(%rsp)
  40853e:	62 a1 e7 00 58 d2    	vaddsd %xmm18,%xmm19,%xmm18
  408544:	62 e1 ff 08 10 5c 24 	vmovsd 0x60(%rsp),%xmm19
  40854b:	0c 
  40854c:	c5 79 13 7c 24 60    	vmovlpd %xmm15,0x60(%rsp)
  408552:	62 a1 f7 00 58 ca    	vaddsd %xmm18,%xmm17,%xmm17
  408558:	62 c1 b5 08 15 d1    	vunpckhpd %xmm9,%xmm9,%xmm18
  40855e:	62 53 fd 28 19 c9 01 	vextractf64x2 $0x1,%ymm9,%xmm9
  408565:	62 a1 e7 00 58 c9    	vaddsd %xmm17,%xmm19,%xmm17
  40856b:	62 c1 b5 08 15 c1    	vunpckhpd %xmm9,%xmm9,%xmm16
  408571:	62 a1 ef 00 58 d1    	vaddsd %xmm17,%xmm18,%xmm18
  408577:	62 a1 b7 08 58 ca    	vaddsd %xmm18,%xmm9,%xmm17
  40857d:	62 e1 ff 08 10 54 24 	vmovsd 0x60(%rsp),%xmm18
  408584:	0c 
  408585:	c5 f9 13 7c 24 60    	vmovlpd %xmm7,0x60(%rsp)
  40858b:	62 a1 ff 00 58 c1    	vaddsd %xmm17,%xmm16,%xmm16
  408591:	62 c1 85 08 15 cf    	vunpckhpd %xmm15,%xmm15,%xmm17
  408597:	62 53 fd 28 19 ff 01 	vextractf64x2 $0x1,%ymm15,%xmm15
  40859e:	62 a1 ef 00 58 c0    	vaddsd %xmm16,%xmm18,%xmm16
  4085a4:	62 e1 ff 08 10 54 24 	vmovsd 0x60(%rsp),%xmm18
  4085ab:	0c 
  4085ac:	62 61 fd 08 13 64 24 	vmovlpd %xmm28,0x60(%rsp)
  4085b3:	0c 
  4085b4:	62 a1 f7 00 58 c8    	vaddsd %xmm16,%xmm17,%xmm17
  4085ba:	62 c1 85 08 15 c7    	vunpckhpd %xmm15,%xmm15,%xmm16
  4085c0:	62 a1 87 08 58 c9    	vaddsd %xmm17,%xmm15,%xmm17
  4085c6:	62 a1 ff 00 58 c1    	vaddsd %xmm17,%xmm16,%xmm16
  4085cc:	62 e1 c5 08 15 cf    	vunpckhpd %xmm7,%xmm7,%xmm17
  4085d2:	62 f3 fd 28 19 ff 01 	vextractf64x2 $0x1,%ymm7,%xmm7
  4085d9:	62 a1 ef 00 58 c0    	vaddsd %xmm16,%xmm18,%xmm16
  4085df:	c5 41 15 ff          	vunpckhpd %xmm7,%xmm7,%xmm15
  4085e3:	62 a1 f7 00 58 c8    	vaddsd %xmm16,%xmm17,%xmm17
  4085e9:	62 a1 c7 08 58 c1    	vaddsd %xmm17,%xmm7,%xmm16
  4085ef:	62 e1 ff 08 10 4c 24 	vmovsd 0x60(%rsp),%xmm17
  4085f6:	0c 
  4085f7:	c5 f9 13 74 24 60    	vmovlpd %xmm6,0x60(%rsp)
  4085fd:	62 31 87 08 58 f8    	vaddsd %xmm16,%xmm15,%xmm15
  408603:	62 81 9d 00 15 c4    	vunpckhpd %xmm28,%xmm28,%xmm16
  408609:	62 51 f7 00 58 ff    	vaddsd %xmm15,%xmm17,%xmm15
  40860f:	62 e1 ff 08 10 4c 24 	vmovsd 0x60(%rsp),%xmm17
  408616:	0c 
  408617:	62 c1 ff 00 58 c7    	vaddsd %xmm15,%xmm16,%xmm16
  40861d:	62 43 fd 28 19 e7 01 	vextractf64x2 $0x1,%ymm28,%xmm15
  408624:	62 a1 87 08 58 c0    	vaddsd %xmm16,%xmm15,%xmm16
  40862a:	c4 41 01 15 ff       	vunpckhpd %xmm15,%xmm15,%xmm15
  40862f:	62 31 87 08 58 f8    	vaddsd %xmm16,%xmm15,%xmm15
  408635:	62 e1 cd 08 15 c6    	vunpckhpd %xmm6,%xmm6,%xmm16
  40863b:	62 f3 fd 28 19 f6 01 	vextractf64x2 $0x1,%ymm6,%xmm6
  408642:	62 51 f7 00 58 ff    	vaddsd %xmm15,%xmm17,%xmm15
  408648:	62 c1 ff 00 58 c7    	vaddsd %xmm15,%xmm16,%xmm16
  40864e:	62 31 cf 08 58 f8    	vaddsd %xmm16,%xmm6,%xmm15
  408654:	c5 c9 15 f6          	vunpckhpd %xmm6,%xmm6,%xmm6
  408658:	c4 c1 4b 58 f7       	vaddsd %xmm15,%xmm6,%xmm6
  40865d:	62 11 b5 00 15 f9    	vunpckhpd %xmm25,%xmm25,%xmm15
  408663:	62 f1 b7 00 58 f6    	vaddsd %xmm6,%xmm25,%xmm6
  408669:	c5 03 58 fe          	vaddsd %xmm6,%xmm15,%xmm15
  40866d:	c4 c1 13 58 f7       	vaddsd %xmm15,%xmm13,%xmm6
  408672:	c4 41 11 15 ed       	vunpckhpd %xmm13,%xmm13,%xmm13
  408677:	c5 13 58 ee          	vaddsd %xmm6,%xmm13,%xmm13
  40867b:	c5 d1 15 f5          	vunpckhpd %xmm5,%xmm5,%xmm6
  40867f:	c4 41 53 58 ed       	vaddsd %xmm13,%xmm5,%xmm13
  408684:	62 f3 fd 28 19 ed 01 	vextractf64x2 $0x1,%ymm5,%xmm5
  40868b:	c4 c1 4b 58 f5       	vaddsd %xmm13,%xmm6,%xmm6
  408690:	c5 d3 58 f6          	vaddsd %xmm6,%xmm5,%xmm6
  408694:	c5 d1 15 ed          	vunpckhpd %xmm5,%xmm5,%xmm5
  408698:	c5 d3 58 ee          	vaddsd %xmm6,%xmm5,%xmm5
  40869c:	c4 c1 09 15 f6       	vunpckhpd %xmm14,%xmm14,%xmm6
  4086a1:	c5 8b 58 ed          	vaddsd %xmm5,%xmm14,%xmm5
  4086a5:	c5 cb 58 f5          	vaddsd %xmm5,%xmm6,%xmm6
  4086a9:	c5 9b 58 ee          	vaddsd %xmm6,%xmm12,%xmm5
  4086ad:	c4 41 19 15 e4       	vunpckhpd %xmm12,%xmm12,%xmm12
  4086b2:	c5 1b 58 e5          	vaddsd %xmm5,%xmm12,%xmm12
  4086b6:	c5 d9 15 ec          	vunpckhpd %xmm4,%xmm4,%xmm5
  4086ba:	c4 c1 5b 58 f4       	vaddsd %xmm12,%xmm4,%xmm6
  4086bf:	62 f3 fd 28 19 e4 01 	vextractf64x2 $0x1,%ymm4,%xmm4
  4086c6:	c5 d3 58 ee          	vaddsd %xmm6,%xmm5,%xmm5
  4086ca:	c5 fd 28 b4 24 80 00 	vmovapd 0x80(%rsp),%ymm6
  4086d1:	00 00 
  4086d3:	c5 db 58 ed          	vaddsd %xmm5,%xmm4,%xmm5
  4086d7:	c5 d9 15 e4          	vunpckhpd %xmm4,%xmm4,%xmm4
  4086db:	62 f3 fd 28 19 f1 01 	vextractf64x2 $0x1,%ymm6,%xmm1
  4086e2:	c5 db 58 ed          	vaddsd %xmm5,%xmm4,%xmm5
  4086e6:	c4 c1 21 15 e3       	vunpckhpd %xmm11,%xmm11,%xmm4
  4086eb:	c5 a3 58 ed          	vaddsd %xmm5,%xmm11,%xmm5
  4086ef:	62 53 fd 28 19 db 01 	vextractf64x2 $0x1,%ymm11,%xmm11
  4086f6:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  4086fa:	c5 a3 58 ec          	vaddsd %xmm4,%xmm11,%xmm5
  4086fe:	c4 c1 21 15 e3       	vunpckhpd %xmm11,%xmm11,%xmm4
  408703:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  408707:	c5 e1 15 eb          	vunpckhpd %xmm3,%xmm3,%xmm5
  40870b:	c5 e3 58 e4          	vaddsd %xmm4,%xmm3,%xmm4
  40870f:	c5 d3 58 ec          	vaddsd %xmm4,%xmm5,%xmm5
  408713:	62 f3 fd 28 19 dc 01 	vextractf64x2 $0x1,%ymm3,%xmm4
  40871a:	c5 db 58 dd          	vaddsd %xmm5,%xmm4,%xmm3
  40871e:	c5 d9 15 e4          	vunpckhpd %xmm4,%xmm4,%xmm4
  408722:	c5 db 58 e3          	vaddsd %xmm3,%xmm4,%xmm4
  408726:	c4 c1 29 15 da       	vunpckhpd %xmm10,%xmm10,%xmm3
  40872b:	c5 ab 58 e4          	vaddsd %xmm4,%xmm10,%xmm4
  40872f:	62 53 fd 28 19 d2 01 	vextractf64x2 $0x1,%ymm10,%xmm10
  408736:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  40873a:	c5 ab 58 db          	vaddsd %xmm3,%xmm10,%xmm3
  40873e:	c4 41 29 15 d2       	vunpckhpd %xmm10,%xmm10,%xmm10
  408743:	c5 2b 58 d3          	vaddsd %xmm3,%xmm10,%xmm10
  408747:	c5 e9 15 da          	vunpckhpd %xmm2,%xmm2,%xmm3
  40874b:	c4 c1 6b 58 e2       	vaddsd %xmm10,%xmm2,%xmm4
  408750:	62 f3 fd 28 19 d2 01 	vextractf64x2 $0x1,%ymm2,%xmm2
  408757:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  40875b:	c5 eb 58 db          	vaddsd %xmm3,%xmm2,%xmm3
  40875f:	c5 e9 15 d2          	vunpckhpd %xmm2,%xmm2,%xmm2
  408763:	c5 eb 58 d3          	vaddsd %xmm3,%xmm2,%xmm2
  408767:	c4 c1 39 15 d8       	vunpckhpd %xmm8,%xmm8,%xmm3
  40876c:	c5 bb 58 d2          	vaddsd %xmm2,%xmm8,%xmm2
  408770:	62 53 fd 28 19 c0 01 	vextractf64x2 $0x1,%ymm8,%xmm8
  408777:	c4 41 39 15 c8       	vunpckhpd %xmm8,%xmm8,%xmm9
  40877c:	c5 e3 58 da          	vaddsd %xmm2,%xmm3,%xmm3
  408780:	c5 bb 58 d3          	vaddsd %xmm3,%xmm8,%xmm2
  408784:	c5 33 58 ca          	vaddsd %xmm2,%xmm9,%xmm9
  408788:	c5 c9 15 d6          	vunpckhpd %xmm6,%xmm6,%xmm2
  40878c:	c4 c1 4b 58 d9       	vaddsd %xmm9,%xmm6,%xmm3
  408791:	c5 fd 28 b4 24 a0 00 	vmovapd 0xa0(%rsp),%ymm6
  408798:	00 00 
  40879a:	c5 eb 58 d3          	vaddsd %xmm3,%xmm2,%xmm2
  40879e:	62 d3 fd 28 19 f0 01 	vextractf64x2 $0x1,%ymm6,%xmm8
  4087a5:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  4087a9:	c5 f1 15 c9          	vunpckhpd %xmm1,%xmm1,%xmm1
  4087ad:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  4087b1:	c5 c9 15 d6          	vunpckhpd %xmm6,%xmm6,%xmm2
  4087b5:	c5 cb 58 c9          	vaddsd %xmm1,%xmm6,%xmm1
  4087b9:	c5 fd 28 b4 24 c0 00 	vmovapd 0xc0(%rsp),%ymm6
  4087c0:	00 00 
  4087c2:	c5 fd 6f a2 00 fe ff 	vmovdqa -0x200(%rdx),%ymm4
  4087c9:	ff 
  4087ca:	c5 eb 58 d1          	vaddsd %xmm1,%xmm2,%xmm2
  4087ce:	62 f3 fd 28 19 f0 01 	vextractf64x2 $0x1,%ymm6,%xmm0
  4087d5:	62 e1 7d 28 6f 52 f2 	vmovdqa32 -0x1c0(%rdx),%ymm18
  4087dc:	c5 bb 58 ca          	vaddsd %xmm2,%xmm8,%xmm1
  4087e0:	c4 41 39 15 c0       	vunpckhpd %xmm8,%xmm8,%xmm8
  4087e5:	c5 fd 6f aa 80 fe ff 	vmovdqa -0x180(%rdx),%ymm5
  4087ec:	ff 
  4087ed:	c5 3b 58 c1          	vaddsd %xmm1,%xmm8,%xmm8
  4087f1:	c5 c9 15 ce          	vunpckhpd %xmm6,%xmm6,%xmm1
  4087f5:	62 f2 3d 20 7e 62 f1 	vpermt2d -0x1e0(%rdx),%ymm24,%ymm4
  4087fc:	c4 c1 4b 58 d0       	vaddsd %xmm8,%xmm6,%xmm2
  408801:	c5 fd 28 b4 24 e0 00 	vmovapd 0xe0(%rsp),%ymm6
  408808:	00 00 
  40880a:	c5 7d 6f ba c0 fe ff 	vmovdqa -0x140(%rdx),%ymm15
  408811:	ff 
  408812:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  408816:	62 f3 fd 28 19 f7 01 	vextractf64x2 $0x1,%ymm6,%xmm7
  40881d:	62 e2 3d 20 7e 52 f3 	vpermt2d -0x1a0(%rdx),%ymm24,%ymm18
  408824:	c5 fb 58 c9          	vaddsd %xmm1,%xmm0,%xmm1
  408828:	c5 f9 15 c0          	vunpckhpd %xmm0,%xmm0,%xmm0
  40882c:	62 f2 3d 20 7e 6a f5 	vpermt2d -0x160(%rdx),%ymm24,%ymm5
  408833:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  408837:	c5 c9 15 ce          	vunpckhpd %xmm6,%xmm6,%xmm1
  40883b:	62 e1 7d 28 6f 4a fa 	vmovdqa32 -0xc0(%rdx),%ymm17
  408842:	c5 cb 58 c0          	vaddsd %xmm0,%xmm6,%xmm0
  408846:	c5 fd 28 b4 24 00 01 	vmovapd 0x100(%rsp),%ymm6
  40884d:	00 00 
  40884f:	c5 fd 6f 52 80       	vmovdqa -0x80(%rdx),%ymm2
  408854:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  408858:	c5 7d 6f ec          	vmovdqa %ymm4,%ymm13
  40885c:	62 72 3d 20 7e 7a f7 	vpermt2d -0x120(%rdx),%ymm24,%ymm15
  408863:	c5 c3 58 c1          	vaddsd %xmm1,%xmm7,%xmm0
  408867:	c5 c1 15 ff          	vunpckhpd %xmm7,%xmm7,%xmm7
  40886b:	62 32 3d 20 7e ea    	vpermt2d %ymm18,%ymm24,%ymm13
  408871:	c5 c3 58 f8          	vaddsd %xmm0,%xmm7,%xmm7
  408875:	c5 c9 15 c6          	vunpckhpd %xmm6,%xmm6,%xmm0
  408879:	62 b2 2d 20 7e e2    	vpermt2d %ymm18,%ymm26,%ymm4
  40887f:	c5 cb 58 cf          	vaddsd %xmm7,%xmm6,%xmm1
  408883:	c5 7d 6f 8a 40 fe ff 	vmovdqa -0x1c0(%rdx),%ymm9
  40888a:	ff 
  40888b:	c5 fd 6f ba 80 fe ff 	vmovdqa -0x180(%rdx),%ymm7
  408892:	ff 
  408893:	c5 fb 58 c9          	vaddsd %xmm1,%xmm0,%xmm1
  408897:	62 f3 fd 28 19 f0 01 	vextractf64x2 $0x1,%ymm6,%xmm0
  40889e:	c5 7d 6f b2 c0 fe ff 	vmovdqa -0x140(%rdx),%ymm14
  4088a5:	ff 
  4088a6:	c5 fb 58 d9          	vaddsd %xmm1,%xmm0,%xmm3
  4088aa:	c5 fd 6f 8a 00 ff ff 	vmovdqa -0x100(%rdx),%ymm1
  4088b1:	ff 
  4088b2:	c5 fd 6f b2 00 fe ff 	vmovdqa -0x200(%rdx),%ymm6
  4088b9:	ff 
  4088ba:	62 f2 3d 20 7e 4a f9 	vpermt2d -0xe0(%rdx),%ymm24,%ymm1
  4088c1:	c5 7d 6f 9a 00 ff ff 	vmovdqa -0x100(%rdx),%ymm11
  4088c8:	ff 
  4088c9:	c5 7d 6f 82 40 ff ff 	vmovdqa -0xc0(%rdx),%ymm8
  4088d0:	ff 
  4088d1:	62 e1 7d 28 6f 42 fc 	vmovdqa32 -0x80(%rdx),%ymm16
  4088d8:	62 e1 7d 28 6f d5    	vmovdqa32 %ymm5,%ymm18
  4088de:	c5 7d 6f 62 c0       	vmovdqa -0x40(%rdx),%ymm12
  4088e3:	62 e2 3d 20 7e 4a fb 	vpermt2d -0xa0(%rdx),%ymm24,%ymm17
  4088ea:	62 c2 3d 20 7e d7    	vpermt2d %ymm15,%ymm24,%ymm18
  4088f0:	62 d2 2d 20 7e ef    	vpermt2d %ymm15,%ymm26,%ymm5
  4088f6:	62 f2 3d 20 7e 52 fd 	vpermt2d -0x60(%rdx),%ymm24,%ymm2
  4088fd:	c5 7d 6f f9          	vmovdqa %ymm1,%ymm15
  408901:	62 72 2d 20 7e 4a f3 	vpermt2d -0x1a0(%rdx),%ymm26,%ymm9
  408908:	62 72 2d 20 7e 72 f7 	vpermt2d -0x120(%rdx),%ymm26,%ymm14
  40890f:	62 72 2d 20 7e 42 fb 	vpermt2d -0xa0(%rdx),%ymm26,%ymm8
  408916:	62 f2 2d 20 7e 72 f1 	vpermt2d -0x1e0(%rdx),%ymm26,%ymm6
  40891d:	62 f2 2d 20 7e 7a f5 	vpermt2d -0x160(%rdx),%ymm26,%ymm7
  408924:	62 72 2d 20 7e 5a f9 	vpermt2d -0xe0(%rdx),%ymm26,%ymm11
  40892b:	62 e2 2d 20 7e 42 fd 	vpermt2d -0x60(%rdx),%ymm26,%ymm16
  408932:	62 32 3d 20 7e f9    	vpermt2d %ymm17,%ymm24,%ymm15
  408938:	62 72 3d 20 7e 62 ff 	vpermt2d -0x20(%rdx),%ymm24,%ymm12
  40893f:	62 b2 2d 20 7e c9    	vpermt2d %ymm17,%ymm26,%ymm1
  408945:	62 e1 7d 28 6f ca    	vmovdqa32 %ymm2,%ymm17
  40894b:	62 c2 3d 20 7e cc    	vpermt2d %ymm12,%ymm24,%ymm17
  408951:	62 d2 2d 20 7e d4    	vpermt2d %ymm12,%ymm26,%ymm2
  408957:	c5 7d 6f e6          	vmovdqa %ymm6,%ymm12
  40895b:	62 52 3d 20 7e e1    	vpermt2d %ymm9,%ymm24,%ymm12
  408961:	62 d2 2d 20 7e f1    	vpermt2d %ymm9,%ymm26,%ymm6
  408967:	c5 7d 6f 52 c0       	vmovdqa -0x40(%rdx),%ymm10
  40896c:	c5 7d 6f cf          	vmovdqa %ymm7,%ymm9
  408970:	62 52 3d 20 7e ce    	vpermt2d %ymm14,%ymm24,%ymm9
  408976:	62 d2 2d 20 7e fe    	vpermt2d %ymm14,%ymm26,%ymm7
  40897c:	c4 41 7d 6f f3       	vmovdqa %ymm11,%ymm14
  408981:	62 72 2d 20 7e 52 ff 	vpermt2d -0x20(%rdx),%ymm26,%ymm10
  408988:	62 52 3d 20 7e f0    	vpermt2d %ymm8,%ymm24,%ymm14
  40898e:	62 52 2d 20 7e d8    	vpermt2d %ymm8,%ymm26,%ymm11
  408994:	62 31 7d 28 6f c0    	vmovdqa32 %ymm16,%ymm8
  40899a:	62 52 3d 20 7e c2    	vpermt2d %ymm10,%ymm24,%ymm8
  4089a0:	62 c2 2d 20 7e c2    	vpermt2d %ymm10,%ymm26,%ymm16
  4089a6:	62 c1 7d 28 6f de    	vmovdqa32 %ymm14,%ymm19
  4089ac:	c4 41 7d 6f d5       	vmovdqa %ymm13,%ymm10
  4089b1:	62 32 3d 20 7e d2    	vpermt2d %ymm18,%ymm24,%ymm10
  4089b7:	62 32 2d 20 7e ea    	vpermt2d %ymm18,%ymm26,%ymm13
  4089bd:	62 c2 3d 20 7e d8    	vpermt2d %ymm8,%ymm24,%ymm19
  4089c3:	62 52 2d 20 7e f0    	vpermt2d %ymm8,%ymm26,%ymm14
  4089c9:	62 c1 7d 28 6f e7    	vmovdqa32 %ymm15,%ymm20
  4089cf:	62 e1 7d 28 6f d1    	vmovdqa32 %ymm1,%ymm18
  4089d5:	c5 7d 6f c6          	vmovdqa %ymm6,%ymm8
  4089d9:	62 f2 2d 20 7e f7    	vpermt2d %ymm7,%ymm26,%ymm6
  4089df:	62 f2 2d 20 7e ca    	vpermt2d %ymm2,%ymm26,%ymm1
  4089e5:	62 a2 3d 20 7e e1    	vpermt2d %ymm17,%ymm24,%ymm20
  4089eb:	62 32 2d 20 7e f9    	vpermt2d %ymm17,%ymm26,%ymm15
  4089f1:	62 e2 3d 20 7e d2    	vpermt2d %ymm2,%ymm24,%ymm18
  4089f7:	62 c1 7d 28 6f cc    	vmovdqa32 %ymm12,%ymm17
  4089fd:	c5 fd 6f d6          	vmovdqa %ymm6,%ymm2
  408a01:	c5 7d 7f d6          	vmovdqa %ymm10,%ymm6
  408a05:	62 c2 3d 20 7e c9    	vpermt2d %ymm9,%ymm24,%ymm17
  408a0b:	62 b2 3d 20 7e f4    	vpermt2d %ymm20,%ymm24,%ymm6
  408a11:	62 52 2d 20 7e e1    	vpermt2d %ymm9,%ymm26,%ymm12
  408a17:	62 b3 4d 28 1f cf 04 	vpcmpneqd %ymm23,%ymm6,%k1
  408a1e:	c5 7d 6f cc          	vmovdqa %ymm4,%ymm9
  408a22:	62 b1 7d 28 6f f1    	vmovdqa32 %ymm17,%ymm6
  408a28:	62 72 3d 20 7e cd    	vpermt2d %ymm5,%ymm24,%ymm9
  408a2e:	62 b2 3d 20 7e f3    	vpermt2d %ymm19,%ymm24,%ymm6
  408a34:	62 b3 4d 28 1f c7 04 	vpcmpneqd %ymm23,%ymm6,%k0
  408a3b:	c5 7d 7f ce          	vmovdqa %ymm9,%ymm6
  408a3f:	62 f2 2d 20 7e e5    	vpermt2d %ymm5,%ymm26,%ymm4
  408a45:	62 72 3d 20 7e c7    	vpermt2d %ymm7,%ymm24,%ymm8
  408a4b:	c5 7d 7f dd          	vmovdqa %ymm11,%ymm5
  408a4f:	62 b2 3d 20 7e f2    	vpermt2d %ymm18,%ymm24,%ymm6
  408a55:	62 b3 4d 28 1f d7 04 	vpcmpneqd %ymm23,%ymm6,%k2
  408a5c:	62 b2 3d 20 7e e8    	vpermt2d %ymm16,%ymm24,%ymm5
  408a62:	c5 7d 7f c6          	vmovdqa %ymm8,%ymm6
  408a66:	62 f2 3d 20 7e f5    	vpermt2d %ymm5,%ymm24,%ymm6
  408a6c:	62 b3 4d 28 1f df 04 	vpcmpneqd %ymm23,%ymm6,%k3
  408a73:	c5 7d 7f ee          	vmovdqa %ymm13,%ymm6
  408a77:	62 d2 3d 20 7e f7    	vpermt2d %ymm15,%ymm24,%ymm6
  408a7d:	62 b3 4d 28 1f e7 04 	vpcmpneqd %ymm23,%ymm6,%k4
  408a84:	c5 7d 7f e6          	vmovdqa %ymm12,%ymm6
  408a88:	62 d2 3d 20 7e f6    	vpermt2d %ymm14,%ymm24,%ymm6
  408a8e:	62 b3 4d 28 1f ef 04 	vpcmpneqd %ymm23,%ymm6,%k5
  408a95:	c5 fd 6f f4          	vmovdqa %ymm4,%ymm6
  408a99:	62 f2 3d 20 7e f1    	vpermt2d %ymm1,%ymm24,%ymm6
  408a9f:	62 b3 4d 28 1f f7 04 	vpcmpneqd %ymm23,%ymm6,%k6
  408aa6:	c5 f5 45 c8          	korb   %k0,%k1,%k1
  408aaa:	c5 f9 93 c2          	kmovb  %k2,%eax
  408aae:	62 32 2d 20 7e d8    	vpermt2d %ymm16,%ymm26,%ymm11
  408ab4:	c5 fd 6f f2          	vmovdqa %ymm2,%ymm6
  408ab8:	c5 f9 93 f1          	kmovb  %k1,%esi
  408abc:	09 c6                	or     %eax,%esi
  408abe:	62 d2 3d 20 7e f3    	vpermt2d %ymm11,%ymm24,%ymm6
  408ac4:	c5 f9 93 c3          	kmovb  %k3,%eax
  408ac8:	09 c6                	or     %eax,%esi
  408aca:	62 b3 4d 28 1f ff 04 	vpcmpneqd %ymm23,%ymm6,%k7
  408ad1:	c5 f9 93 c4          	kmovb  %k4,%eax
  408ad5:	62 32 2d 20 7e d4    	vpermt2d %ymm20,%ymm26,%ymm10
  408adb:	09 c6                	or     %eax,%esi
  408add:	62 b1 7d 28 6f f9    	vmovdqa32 %ymm17,%ymm7
  408ae3:	c5 f9 93 c5          	kmovb  %k5,%eax
  408ae7:	62 b3 2d 28 1f d7 04 	vpcmpneqd %ymm23,%ymm10,%k2
  408aee:	09 c6                	or     %eax,%esi
  408af0:	62 b2 2d 20 7e fb    	vpermt2d %ymm19,%ymm26,%ymm7
  408af6:	c5 f9 93 c6          	kmovb  %k6,%eax
  408afa:	62 b3 45 28 1f df 04 	vpcmpneqd %ymm23,%ymm7,%k3
  408b01:	09 c6                	or     %eax,%esi
  408b03:	62 32 2d 20 7e ca    	vpermt2d %ymm18,%ymm26,%ymm9
  408b09:	c5 f9 93 c7          	kmovb  %k7,%eax
  408b0d:	62 72 2d 20 7e c5    	vpermt2d %ymm5,%ymm26,%ymm8
  408b13:	09 c6                	or     %eax,%esi
  408b15:	62 b3 35 28 1f e7 04 	vpcmpneqd %ymm23,%ymm9,%k4
  408b1c:	c5 7d 7f ee          	vmovdqa %ymm13,%ymm6
  408b20:	c5 f9 93 c2          	kmovb  %k2,%eax
  408b24:	62 b3 3d 28 1f ef 04 	vpcmpneqd %ymm23,%ymm8,%k5
  408b2b:	09 c6                	or     %eax,%esi
  408b2d:	62 d2 2d 20 7e f7    	vpermt2d %ymm15,%ymm26,%ymm6
  408b33:	c5 7d 7f e5          	vmovdqa %ymm12,%ymm5
  408b37:	c5 f9 93 c3          	kmovb  %k3,%eax
  408b3b:	62 b3 4d 28 1f f7 04 	vpcmpneqd %ymm23,%ymm6,%k6
  408b42:	09 c6                	or     %eax,%esi
  408b44:	62 d2 2d 20 7e ee    	vpermt2d %ymm14,%ymm26,%ymm5
  408b4a:	62 f2 2d 20 7e e1    	vpermt2d %ymm1,%ymm26,%ymm4
  408b50:	c5 f9 93 c4          	kmovb  %k4,%eax
  408b54:	62 b3 55 28 1f ff 04 	vpcmpneqd %ymm23,%ymm5,%k7
  408b5b:	09 c6                	or     %eax,%esi
  408b5d:	62 b3 5d 28 1f d7 04 	vpcmpneqd %ymm23,%ymm4,%k2
  408b64:	c5 f9 93 c5          	kmovb  %k5,%eax
  408b68:	62 d2 2d 20 7e d3    	vpermt2d %ymm11,%ymm26,%ymm2
  408b6e:	09 c6                	or     %eax,%esi
  408b70:	62 b3 6d 28 1f c7 04 	vpcmpneqd %ymm23,%ymm2,%k0
  408b77:	c5 f9 93 c6          	kmovb  %k6,%eax
  408b7b:	c5 f9 15 c0          	vunpckhpd %xmm0,%xmm0,%xmm0
  408b7f:	09 c6                	or     %eax,%esi
  408b81:	c5 fb 58 db          	vaddsd %xmm3,%xmm0,%xmm3
  408b85:	c5 f9 93 c7          	kmovb  %k7,%eax
  408b89:	09 c6                	or     %eax,%esi
  408b8b:	c5 f9 93 c2          	kmovb  %k2,%eax
  408b8f:	09 c6                	or     %eax,%esi
  408b91:	c5 f9 92 ce          	kmovb  %esi,%k1
  408b95:	c5 f5 45 c8          	korb   %k0,%k1,%k1
  408b99:	62 f1 7d a9 6f 4c 24 	vmovdqa32 0x120(%rsp),%ymm1{%k1}{z}
  408ba0:	09 
  408ba1:	62 61 25 20 eb d9    	vpord  %ymm1,%ymm27,%ymm27
  408ba7:	c4 e1 f9 7e db       	vmovq  %xmm3,%rbx
  408bac:	48 39 d1             	cmp    %rdx,%rcx
  408baf:	0f 85 f6 f3 ff ff    	jne    407fab <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x154b>
  408bb5:	62 91 7d 08 6f cb    	vmovdqa32 %xmm27,%xmm1
  408bbb:	62 63 7d 28 39 d8 01 	vextracti32x4 $0x1,%ymm27,%xmm0
  408bc2:	c5 f9 eb c1          	vpor   %xmm1,%xmm0,%xmm0
  408bc6:	c5 f1 73 d8 08       	vpsrldq $0x8,%xmm0,%xmm1
  408bcb:	c5 f9 eb c1          	vpor   %xmm1,%xmm0,%xmm0
  408bcf:	c5 f1 73 d8 04       	vpsrldq $0x4,%xmm0,%xmm1
  408bd4:	c5 f9 eb c1          	vpor   %xmm1,%xmm0,%xmm0
  408bd8:	c5 f9 7e c0          	vmovd  %xmm0,%eax
  408bdc:	41 09 c5             	or     %eax,%r13d
  408bdf:	48 8d 84 24 80 19 00 	lea    0x1980(%rsp),%rax
  408be6:	00 
  408be7:	48 39 c1             	cmp    %rax,%rcx
  408bea:	0f 85 a7 f3 ff ff    	jne    407f97 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x1537>
  408bf0:	e9 0e ef ff ff       	jmpq   407b03 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x10a3>
  408bf5:	48 8b 83 d0 00 00 00 	mov    0xd0(%rbx),%rax
  408bfc:	80 38 00             	cmpb   $0x0,(%rax)
  408bff:	0f 85 7d 03 00 00    	jne    408f82 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x2522>
  408c05:	48 8b 83 d8 00 00 00 	mov    0xd8(%rbx),%rax
  408c0c:	80 38 00             	cmpb   $0x0,(%rax)
  408c0f:	b8 c0 c6 2d 00       	mov    $0x2dc6c0,%eax
  408c14:	0f 84 be 10 00 00    	je     409cd8 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x3278>
  408c1a:	62 f2 7d 48 18 05 4c 	vbroadcastss 0x7c4c(%rip),%zmm0        # 410870 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x250>
  408c21:	7c 00 00 
  408c24:	62 f2 7d 48 18 15 1a 	vbroadcastss 0x7c1a(%rip),%zmm2        # 410848 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x228>
  408c2b:	7c 00 00 
  408c2e:	62 f2 7d 48 18 1d 14 	vbroadcastss 0x7c14(%rip),%zmm3        # 41084c <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x22c>
  408c35:	7c 00 00 
  408c38:	62 f2 7d 48 18 25 0e 	vbroadcastss 0x7c0e(%rip),%zmm4        # 410850 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x230>
  408c3f:	7c 00 00 
  408c42:	62 f2 7d 48 18 2d 08 	vbroadcastss 0x7c08(%rip),%zmm5        # 410854 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x234>
  408c49:	7c 00 00 
  408c4c:	62 f2 7d 48 18 35 02 	vbroadcastss 0x7c02(%rip),%zmm6        # 410858 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x238>
  408c53:	7c 00 00 
  408c56:	62 f2 7d 48 18 3d fc 	vbroadcastss 0x7bfc(%rip),%zmm7        # 41085c <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x23c>
  408c5d:	7b 00 00 
  408c60:	62 72 7d 48 18 05 f6 	vbroadcastss 0x7bf6(%rip),%zmm8        # 410860 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x240>
  408c67:	7b 00 00 
  408c6a:	62 72 7d 48 18 0d f0 	vbroadcastss 0x7bf0(%rip),%zmm9        # 410864 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x244>
  408c71:	7b 00 00 
  408c74:	62 72 7d 48 18 15 ea 	vbroadcastss 0x7bea(%rip),%zmm10        # 410868 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x248>
  408c7b:	7b 00 00 
  408c7e:	62 72 7d 48 18 1d e4 	vbroadcastss 0x7be4(%rip),%zmm11        # 41086c <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x24c>
  408c85:	7b 00 00 
  408c88:	62 72 7d 48 18 25 6a 	vbroadcastss 0x7a6a(%rip),%zmm12        # 4106fc <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xdc>
  408c8f:	7a 00 00 
  408c92:	62 f2 7d 48 18 0d d8 	vbroadcastss 0x7bd8(%rip),%zmm1        # 410874 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x254>
  408c99:	7b 00 00 
  408c9c:	62 71 7c 48 28 e8    	vmovaps %zmm0,%zmm13
  408ca2:	62 72 75 48 98 e8    	vfmadd132ps %zmm0,%zmm1,%zmm13
  408ca8:	62 72 75 48 98 e0    	vfmadd132ps %zmm0,%zmm1,%zmm12
  408cae:	62 72 75 48 98 d8    	vfmadd132ps %zmm0,%zmm1,%zmm11
  408cb4:	62 72 75 48 98 d0    	vfmadd132ps %zmm0,%zmm1,%zmm10
  408cba:	62 72 75 48 98 c8    	vfmadd132ps %zmm0,%zmm1,%zmm9
  408cc0:	62 72 75 48 98 c0    	vfmadd132ps %zmm0,%zmm1,%zmm8
  408cc6:	62 f2 75 48 98 f8    	vfmadd132ps %zmm0,%zmm1,%zmm7
  408ccc:	62 f2 75 48 98 f0    	vfmadd132ps %zmm0,%zmm1,%zmm6
  408cd2:	62 f2 75 48 98 e8    	vfmadd132ps %zmm0,%zmm1,%zmm5
  408cd8:	62 f2 75 48 98 e0    	vfmadd132ps %zmm0,%zmm1,%zmm4
  408cde:	62 f2 75 48 98 d8    	vfmadd132ps %zmm0,%zmm1,%zmm3
  408ce4:	62 f2 75 48 98 d0    	vfmadd132ps %zmm0,%zmm1,%zmm2
  408cea:	ff c8                	dec    %eax
  408cec:	75 b4                	jne    408ca2 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x2242>
  408cee:	62 73 fd 48 1b e8 01 	vextractf64x4 $0x1,%zmm13,%ymm0
  408cf5:	c4 c1 7c 58 c5       	vaddps %ymm13,%ymm0,%ymm0
  408cfa:	45 31 ed             	xor    %r13d,%r13d
  408cfd:	c4 e3 7d 19 c1 01    	vextractf128 $0x1,%ymm0,%xmm1
  408d03:	c5 f0 58 c0          	vaddps %xmm0,%xmm1,%xmm0
  408d07:	c4 e3 79 04 c8 4e    	vpermilps $0x4e,%xmm0,%xmm1
  408d0d:	c5 f0 58 c8          	vaddps %xmm0,%xmm1,%xmm1
  408d11:	c5 f8 28 c1          	vmovaps %xmm1,%xmm0
  408d15:	c5 f0 c6 c9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm1
  408d1a:	c5 fa 58 c1          	vaddss %xmm1,%xmm0,%xmm0
  408d1e:	62 73 fd 48 1b e1 01 	vextractf64x4 $0x1,%zmm12,%ymm1
  408d25:	c4 c1 74 58 cc       	vaddps %ymm12,%ymm1,%ymm1
  408d2a:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  408d2e:	c5 fb 58 05 ea 7a 00 	vaddsd 0x7aea(%rip),%xmm0,%xmm0        # 410820 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x200>
  408d35:	00 
  408d36:	c4 c3 7d 19 cc 01    	vextractf128 $0x1,%ymm1,%xmm12
  408d3c:	c5 98 58 c9          	vaddps %xmm1,%xmm12,%xmm1
  408d40:	c4 63 79 04 e1 4e    	vpermilps $0x4e,%xmm1,%xmm12
  408d46:	c5 18 58 e1          	vaddps %xmm1,%xmm12,%xmm12
  408d4a:	c5 78 29 e1          	vmovaps %xmm12,%xmm1
  408d4e:	c4 41 18 c6 e4 55    	vshufps $0x55,%xmm12,%xmm12,%xmm12
  408d54:	c4 c1 72 58 cc       	vaddss %xmm12,%xmm1,%xmm1
  408d59:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  408d5d:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  408d61:	62 73 fd 48 1b d8 01 	vextractf64x4 $0x1,%zmm11,%ymm0
  408d68:	c4 c1 7c 58 c3       	vaddps %ymm11,%ymm0,%ymm0
  408d6d:	c4 c3 7d 19 c3 01    	vextractf128 $0x1,%ymm0,%xmm11
  408d73:	c5 a0 58 c0          	vaddps %xmm0,%xmm11,%xmm0
  408d77:	c4 63 79 04 d8 4e    	vpermilps $0x4e,%xmm0,%xmm11
  408d7d:	c5 20 58 d8          	vaddps %xmm0,%xmm11,%xmm11
  408d81:	c5 78 29 d8          	vmovaps %xmm11,%xmm0
  408d85:	c4 41 20 c6 db 55    	vshufps $0x55,%xmm11,%xmm11,%xmm11
  408d8b:	c4 c1 7a 58 c3       	vaddss %xmm11,%xmm0,%xmm0
  408d90:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  408d94:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  408d98:	62 73 fd 48 1b d1 01 	vextractf64x4 $0x1,%zmm10,%ymm1
  408d9f:	c4 c1 74 58 ca       	vaddps %ymm10,%ymm1,%ymm1
  408da4:	c4 c3 7d 19 ca 01    	vextractf128 $0x1,%ymm1,%xmm10
  408daa:	c5 a8 58 c9          	vaddps %xmm1,%xmm10,%xmm1
  408dae:	c4 63 79 04 d1 4e    	vpermilps $0x4e,%xmm1,%xmm10
  408db4:	c5 28 58 d1          	vaddps %xmm1,%xmm10,%xmm10
  408db8:	c5 78 29 d1          	vmovaps %xmm10,%xmm1
  408dbc:	c4 41 28 c6 d2 55    	vshufps $0x55,%xmm10,%xmm10,%xmm10
  408dc2:	c4 c1 72 58 ca       	vaddss %xmm10,%xmm1,%xmm1
  408dc7:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  408dcb:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  408dcf:	62 73 fd 48 1b c8 01 	vextractf64x4 $0x1,%zmm9,%ymm0
  408dd6:	c4 c1 7c 58 c1       	vaddps %ymm9,%ymm0,%ymm0
  408ddb:	c4 c3 7d 19 c1 01    	vextractf128 $0x1,%ymm0,%xmm9
  408de1:	c5 b0 58 c0          	vaddps %xmm0,%xmm9,%xmm0
  408de5:	c4 63 79 04 c8 4e    	vpermilps $0x4e,%xmm0,%xmm9
  408deb:	c5 30 58 c8          	vaddps %xmm0,%xmm9,%xmm9
  408def:	c5 78 29 c8          	vmovaps %xmm9,%xmm0
  408df3:	c4 41 30 c6 c9 55    	vshufps $0x55,%xmm9,%xmm9,%xmm9
  408df9:	c4 c1 7a 58 c1       	vaddss %xmm9,%xmm0,%xmm0
  408dfe:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  408e02:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  408e06:	62 73 fd 48 1b c1 01 	vextractf64x4 $0x1,%zmm8,%ymm1
  408e0d:	c4 c1 74 58 c8       	vaddps %ymm8,%ymm1,%ymm1
  408e12:	c4 c3 7d 19 c8 01    	vextractf128 $0x1,%ymm1,%xmm8
  408e18:	c5 b8 58 c9          	vaddps %xmm1,%xmm8,%xmm1
  408e1c:	c4 63 79 04 c1 4e    	vpermilps $0x4e,%xmm1,%xmm8
  408e22:	c5 38 58 c1          	vaddps %xmm1,%xmm8,%xmm8
  408e26:	c5 78 29 c1          	vmovaps %xmm8,%xmm1
  408e2a:	c4 41 38 c6 c0 55    	vshufps $0x55,%xmm8,%xmm8,%xmm8
  408e30:	c4 c1 72 58 c8       	vaddss %xmm8,%xmm1,%xmm1
  408e35:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  408e39:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  408e3d:	62 f3 fd 48 1b f8 01 	vextractf64x4 $0x1,%zmm7,%ymm0
  408e44:	c5 fc 58 c7          	vaddps %ymm7,%ymm0,%ymm0
  408e48:	c4 e3 7d 19 c7 01    	vextractf128 $0x1,%ymm0,%xmm7
  408e4e:	c5 c0 58 c0          	vaddps %xmm0,%xmm7,%xmm0
  408e52:	c4 e3 79 04 f8 4e    	vpermilps $0x4e,%xmm0,%xmm7
  408e58:	c5 c0 58 f8          	vaddps %xmm0,%xmm7,%xmm7
  408e5c:	c5 f8 28 c7          	vmovaps %xmm7,%xmm0
  408e60:	c5 c0 c6 ff 55       	vshufps $0x55,%xmm7,%xmm7,%xmm7
  408e65:	c5 fa 58 c7          	vaddss %xmm7,%xmm0,%xmm0
  408e69:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  408e6d:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  408e71:	62 f3 fd 48 1b f1 01 	vextractf64x4 $0x1,%zmm6,%ymm1
  408e78:	c5 f4 58 ce          	vaddps %ymm6,%ymm1,%ymm1
  408e7c:	c4 e3 7d 19 ce 01    	vextractf128 $0x1,%ymm1,%xmm6
  408e82:	c5 c8 58 c9          	vaddps %xmm1,%xmm6,%xmm1
  408e86:	c4 e3 79 04 f1 4e    	vpermilps $0x4e,%xmm1,%xmm6
  408e8c:	c5 c8 58 f1          	vaddps %xmm1,%xmm6,%xmm6
  408e90:	c5 f8 28 ce          	vmovaps %xmm6,%xmm1
  408e94:	c5 c8 c6 f6 55       	vshufps $0x55,%xmm6,%xmm6,%xmm6
  408e99:	c5 f2 58 ce          	vaddss %xmm6,%xmm1,%xmm1
  408e9d:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  408ea1:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  408ea5:	62 f3 fd 48 1b e8 01 	vextractf64x4 $0x1,%zmm5,%ymm0
  408eac:	c5 fc 58 c5          	vaddps %ymm5,%ymm0,%ymm0
  408eb0:	c4 e3 7d 19 c5 01    	vextractf128 $0x1,%ymm0,%xmm5
  408eb6:	c5 d0 58 c0          	vaddps %xmm0,%xmm5,%xmm0
  408eba:	c4 e3 79 04 e8 4e    	vpermilps $0x4e,%xmm0,%xmm5
  408ec0:	c5 d0 58 e8          	vaddps %xmm0,%xmm5,%xmm5
  408ec4:	c5 f8 28 c5          	vmovaps %xmm5,%xmm0
  408ec8:	c5 d0 c6 ed 55       	vshufps $0x55,%xmm5,%xmm5,%xmm5
  408ecd:	c5 fa 58 c5          	vaddss %xmm5,%xmm0,%xmm0
  408ed1:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  408ed5:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  408ed9:	62 f3 fd 48 1b e1 01 	vextractf64x4 $0x1,%zmm4,%ymm1
  408ee0:	c5 f4 58 cc          	vaddps %ymm4,%ymm1,%ymm1
  408ee4:	c4 e3 7d 19 cc 01    	vextractf128 $0x1,%ymm1,%xmm4
  408eea:	c5 d8 58 c9          	vaddps %xmm1,%xmm4,%xmm1
  408eee:	c4 e3 79 04 e1 4e    	vpermilps $0x4e,%xmm1,%xmm4
  408ef4:	c5 d8 58 e1          	vaddps %xmm1,%xmm4,%xmm4
  408ef8:	c5 f8 28 cc          	vmovaps %xmm4,%xmm1
  408efc:	c5 d8 c6 e4 55       	vshufps $0x55,%xmm4,%xmm4,%xmm4
  408f01:	c5 f2 58 cc          	vaddss %xmm4,%xmm1,%xmm1
  408f05:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  408f09:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  408f0d:	62 f3 fd 48 1b d8 01 	vextractf64x4 $0x1,%zmm3,%ymm0
  408f14:	c5 fc 58 c3          	vaddps %ymm3,%ymm0,%ymm0
  408f18:	c4 e3 7d 19 c3 01    	vextractf128 $0x1,%ymm0,%xmm3
  408f1e:	c5 e0 58 c0          	vaddps %xmm0,%xmm3,%xmm0
  408f22:	c4 e3 79 04 d8 4e    	vpermilps $0x4e,%xmm0,%xmm3
  408f28:	c5 e0 58 d8          	vaddps %xmm0,%xmm3,%xmm3
  408f2c:	c5 f8 28 c3          	vmovaps %xmm3,%xmm0
  408f30:	c5 e0 c6 db 55       	vshufps $0x55,%xmm3,%xmm3,%xmm3
  408f35:	c5 fa 58 c3          	vaddss %xmm3,%xmm0,%xmm0
  408f39:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  408f3d:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  408f41:	62 f3 fd 48 1b d1 01 	vextractf64x4 $0x1,%zmm2,%ymm1
  408f48:	c5 f4 58 ca          	vaddps %ymm2,%ymm1,%ymm1
  408f4c:	c4 e3 7d 19 ca 01    	vextractf128 $0x1,%ymm1,%xmm2
  408f52:	c5 e8 58 d1          	vaddps %xmm1,%xmm2,%xmm2
  408f56:	c4 e3 79 04 ca 4e    	vpermilps $0x4e,%xmm2,%xmm1
  408f5c:	c5 f0 58 ca          	vaddps %xmm2,%xmm1,%xmm1
  408f60:	c5 f8 28 d1          	vmovaps %xmm1,%xmm2
  408f64:	c5 f0 c6 c9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm1
  408f69:	c5 ea 58 c9          	vaddss %xmm1,%xmm2,%xmm1
  408f6d:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  408f71:	c5 f3 58 f8          	vaddsd %xmm0,%xmm1,%xmm7
  408f75:	c4 e1 f9 7e fb       	vmovq  %xmm7,%rbx
  408f7a:	c5 f8 77             	vzeroupper 
  408f7d:	e9 3d db ff ff       	jmpq   406abf <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x5f>
  408f82:	48 8b 83 a8 00 00 00 	mov    0xa8(%rbx),%rax
  408f89:	8b 00                	mov    (%rax),%eax
  408f8b:	83 f8 06             	cmp    $0x6,%eax
  408f8e:	0f 84 a1 01 00 00    	je     409135 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x26d5>
  408f94:	83 f8 18             	cmp    $0x18,%eax
  408f97:	0f 85 38 02 00 00    	jne    4091d5 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x2775>
  408f9d:	31 f6                	xor    %esi,%esi
  408f9f:	ba 00 06 00 00       	mov    $0x600,%edx
  408fa4:	48 8d bc 24 80 09 00 	lea    0x980(%rsp),%rdi
  408fab:	00 
  408fac:	e8 df a1 ff ff       	callq  403190 <memset@plt>
  408fb1:	62 f2 7d 48 79 0d b7 	vpbroadcastw 0x78b7(%rip),%zmm1        # 410872 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x252>
  408fb8:	78 00 00 
  408fbb:	31 f6                	xor    %esi,%esi
  408fbd:	48 8d 8c 24 80 0f 00 	lea    0xf80(%rsp),%rcx
  408fc4:	00 
  408fc5:	48 8d 94 24 80 09 00 	lea    0x980(%rsp),%rdx
  408fcc:	00 
  408fcd:	48 89 d0             	mov    %rdx,%rax
  408fd0:	62 f1 7c 48 28 00    	vmovaps (%rax),%zmm0
  408fd6:	48 83 c0 40          	add    $0x40,%rax
  408fda:	62 f2 76 48 52 c1    	vdpbf16ps %zmm1,%zmm1,%zmm0
  408fe0:	62 f2 76 48 52 c1    	vdpbf16ps %zmm1,%zmm1,%zmm0
  408fe6:	62 f1 7c 48 29 40 ff 	vmovaps %zmm0,-0x40(%rax)
  408fed:	48 39 c1             	cmp    %rax,%rcx
  408ff0:	75 de                	jne    408fd0 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x2570>
  408ff2:	83 c6 02             	add    $0x2,%esi
  408ff5:	81 fe be c6 2d 00    	cmp    $0x2dc6be,%esi
  408ffb:	75 c8                	jne    408fc5 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x2565>
  408ffd:	48 8d b4 24 80 09 00 	lea    0x980(%rsp),%rsi
  409004:	00 
  409005:	62 f1 7c 48 28 06    	vmovaps (%rsi),%zmm0
  40900b:	b8 02 00 00 00       	mov    $0x2,%eax
  409010:	eb 0b                	jmp    40901d <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x25bd>
  409012:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  409018:	b8 01 00 00 00       	mov    $0x1,%eax
  40901d:	62 f2 76 48 52 c1    	vdpbf16ps %zmm1,%zmm1,%zmm0
  409023:	83 f8 01             	cmp    $0x1,%eax
  409026:	75 f0                	jne    409018 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x25b8>
  409028:	62 f1 7c 48 29 06    	vmovaps %zmm0,(%rsi)
  40902e:	48 83 c6 40          	add    $0x40,%rsi
  409032:	48 39 f1             	cmp    %rsi,%rcx
  409035:	75 ce                	jne    409005 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x25a5>
  409037:	c5 d9 57 e4          	vxorpd %xmm4,%xmm4,%xmm4
  40903b:	c5 db 10 c4          	vmovsd %xmm4,%xmm4,%xmm0
  40903f:	c5 fc 28 12          	vmovaps (%rdx),%ymm2
  409043:	62 f1 7c 48 28 32    	vmovaps (%rdx),%zmm6
  409049:	c5 ea 5a ca          	vcvtss2sd %xmm2,%xmm2,%xmm1
  40904d:	c5 f3 58 c0          	vaddsd %xmm0,%xmm1,%xmm0
  409051:	c5 e8 c6 ca 55       	vshufps $0x55,%xmm2,%xmm2,%xmm1
  409056:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40905a:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  40905e:	c5 e8 15 c2          	vunpckhps %xmm2,%xmm2,%xmm0
  409062:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  409066:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  40906a:	c5 e8 c6 ca ff       	vshufps $0xff,%xmm2,%xmm2,%xmm1
  40906f:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409073:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  409077:	c4 e3 7d 19 d0 01    	vextractf128 $0x1,%ymm2,%xmm0
  40907d:	c5 fa 5a d0          	vcvtss2sd %xmm0,%xmm0,%xmm2
  409081:	c5 eb 58 c9          	vaddsd %xmm1,%xmm2,%xmm1
  409085:	c5 f8 c6 d0 55       	vshufps $0x55,%xmm0,%xmm0,%xmm2
  40908a:	c5 ea 5a d2          	vcvtss2sd %xmm2,%xmm2,%xmm2
  40908e:	c5 eb 58 d1          	vaddsd %xmm1,%xmm2,%xmm2
  409092:	c5 f8 15 c8          	vunpckhps %xmm0,%xmm0,%xmm1
  409096:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40909a:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  40909e:	c5 f8 c6 c0 ff       	vshufps $0xff,%xmm0,%xmm0,%xmm0
  4090a3:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  4090a7:	c5 fb 58 c1          	vaddsd %xmm1,%xmm0,%xmm0
  4090ab:	62 f3 7d 48 1b f1 01 	vextractf32x8 $0x1,%zmm6,%ymm1
  4090b2:	c5 f2 5a d9          	vcvtss2sd %xmm1,%xmm1,%xmm3
  4090b6:	c5 e3 58 d8          	vaddsd %xmm0,%xmm3,%xmm3
  4090ba:	c5 f0 c6 c1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm0
  4090bf:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  4090c3:	c5 fb 58 c3          	vaddsd %xmm3,%xmm0,%xmm0
  4090c7:	c5 f0 15 d9          	vunpckhps %xmm1,%xmm1,%xmm3
  4090cb:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  4090cf:	c5 e3 58 d8          	vaddsd %xmm0,%xmm3,%xmm3
  4090d3:	c5 f0 c6 c1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm0
  4090d8:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  4090dc:	c5 fb 58 c3          	vaddsd %xmm3,%xmm0,%xmm0
  4090e0:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  4090e6:	c5 f2 5a d1          	vcvtss2sd %xmm1,%xmm1,%xmm2
  4090ea:	c5 eb 58 c0          	vaddsd %xmm0,%xmm2,%xmm0
  4090ee:	c5 f0 c6 d1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm2
  4090f3:	c5 ea 5a d2          	vcvtss2sd %xmm2,%xmm2,%xmm2
  4090f7:	c5 eb 58 d0          	vaddsd %xmm0,%xmm2,%xmm2
  4090fb:	c5 f0 15 c1          	vunpckhps %xmm1,%xmm1,%xmm0
  4090ff:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  409103:	c5 fb 58 c2          	vaddsd %xmm2,%xmm0,%xmm0
  409107:	48 83 c2 40          	add    $0x40,%rdx
  40910b:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  409110:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409114:	c5 f3 58 c0          	vaddsd %xmm0,%xmm1,%xmm0
  409118:	48 39 d1             	cmp    %rdx,%rcx
  40911b:	0f 85 1e ff ff ff    	jne    40903f <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x25df>
  409121:	c5 fb 58 fc          	vaddsd %xmm4,%xmm0,%xmm7
  409125:	45 31 ed             	xor    %r13d,%r13d
  409128:	c4 e1 f9 7e fb       	vmovq  %xmm7,%rbx
  40912d:	c5 f8 77             	vzeroupper 
  409130:	e9 8a d9 ff ff       	jmpq   406abf <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x5f>
  409135:	c5 f8 57 c0          	vxorps %xmm0,%xmm0,%xmm0
  409139:	62 f2 7d 48 79 0d 2f 	vpbroadcastw 0x772f(%rip),%zmm1        # 410872 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x252>
  409140:	77 00 00 
  409143:	b8 c0 c6 2d 00       	mov    $0x2dc6c0,%eax
  409148:	62 f1 7c 48 28 d0    	vmovaps %zmm0,%zmm2
  40914e:	62 f1 7c 48 28 d8    	vmovaps %zmm0,%zmm3
  409154:	62 f1 7c 48 28 e0    	vmovaps %zmm0,%zmm4
  40915a:	62 f1 7c 48 28 e8    	vmovaps %zmm0,%zmm5
  409160:	62 f1 7c 48 28 f8    	vmovaps %zmm0,%zmm7
  409166:	62 f2 76 48 52 f9    	vdpbf16ps %zmm1,%zmm1,%zmm7
  40916c:	62 f2 76 48 52 e9    	vdpbf16ps %zmm1,%zmm1,%zmm5
  409172:	62 f2 76 48 52 e1    	vdpbf16ps %zmm1,%zmm1,%zmm4
  409178:	62 f2 76 48 52 d9    	vdpbf16ps %zmm1,%zmm1,%zmm3
  40917e:	62 f2 76 48 52 d1    	vdpbf16ps %zmm1,%zmm1,%zmm2
  409184:	62 f2 76 48 52 c1    	vdpbf16ps %zmm1,%zmm1,%zmm0
  40918a:	ff c8                	dec    %eax
  40918c:	75 d8                	jne    409166 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x2706>
  40918e:	c5 c9 57 f6          	vxorpd %xmm6,%xmm6,%xmm6
  409192:	c5 42 5a cf          	vcvtss2sd %xmm7,%xmm7,%xmm9
  409196:	c5 33 58 ce          	vaddsd %xmm6,%xmm9,%xmm9
  40919a:	c5 40 c6 d7 55       	vshufps $0x55,%xmm7,%xmm7,%xmm10
  40919f:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  4091a4:	c4 41 2b 58 d1       	vaddsd %xmm9,%xmm10,%xmm10
  4091a9:	c5 40 15 cf          	vunpckhps %xmm7,%xmm7,%xmm9
  4091ad:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  4091b2:	c4 41 33 58 ca       	vaddsd %xmm10,%xmm9,%xmm9
  4091b7:	c4 e3 7d 19 f9 01    	vextractf128 $0x1,%ymm7,%xmm1
  4091bd:	c5 40 c6 c7 ff       	vshufps $0xff,%xmm7,%xmm7,%xmm8
  4091c2:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  4091c7:	c4 41 3b 58 c1       	vaddsd %xmm9,%xmm8,%xmm8
  4091cc:	c5 72 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm9
  4091d0:	e9 4b 06 00 00       	jmpq   409820 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x2dc0>
  4091d5:	c5 f8 57 c0          	vxorps %xmm0,%xmm0,%xmm0
  4091d9:	62 f2 7d 48 79 0d 8f 	vpbroadcastw 0x768f(%rip),%zmm1        # 410872 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x252>
  4091e0:	76 00 00 
  4091e3:	b8 c0 c6 2d 00       	mov    $0x2dc6c0,%eax
  4091e8:	62 f1 7c 48 28 d0    	vmovaps %zmm0,%zmm2
  4091ee:	62 f1 7c 48 28 d8    	vmovaps %zmm0,%zmm3
  4091f4:	62 f1 7c 48 28 e0    	vmovaps %zmm0,%zmm4
  4091fa:	62 f1 7c 48 28 e8    	vmovaps %zmm0,%zmm5
  409200:	62 f1 7c 48 28 f8    	vmovaps %zmm0,%zmm7
  409206:	62 71 7c 48 28 c0    	vmovaps %zmm0,%zmm8
  40920c:	62 71 7c 48 28 c8    	vmovaps %zmm0,%zmm9
  409212:	62 71 7c 48 28 d0    	vmovaps %zmm0,%zmm10
  409218:	62 71 7c 48 28 d8    	vmovaps %zmm0,%zmm11
  40921e:	62 71 7c 48 28 e0    	vmovaps %zmm0,%zmm12
  409224:	62 71 7c 48 28 e8    	vmovaps %zmm0,%zmm13
  40922a:	62 72 76 48 52 e9    	vdpbf16ps %zmm1,%zmm1,%zmm13
  409230:	62 72 76 48 52 e1    	vdpbf16ps %zmm1,%zmm1,%zmm12
  409236:	62 72 76 48 52 d9    	vdpbf16ps %zmm1,%zmm1,%zmm11
  40923c:	62 72 76 48 52 d1    	vdpbf16ps %zmm1,%zmm1,%zmm10
  409242:	62 72 76 48 52 c9    	vdpbf16ps %zmm1,%zmm1,%zmm9
  409248:	62 72 76 48 52 c1    	vdpbf16ps %zmm1,%zmm1,%zmm8
  40924e:	62 f2 76 48 52 f9    	vdpbf16ps %zmm1,%zmm1,%zmm7
  409254:	62 f2 76 48 52 e9    	vdpbf16ps %zmm1,%zmm1,%zmm5
  40925a:	62 f2 76 48 52 e1    	vdpbf16ps %zmm1,%zmm1,%zmm4
  409260:	62 f2 76 48 52 d9    	vdpbf16ps %zmm1,%zmm1,%zmm3
  409266:	62 f2 76 48 52 d1    	vdpbf16ps %zmm1,%zmm1,%zmm2
  40926c:	62 f2 76 48 52 c1    	vdpbf16ps %zmm1,%zmm1,%zmm0
  409272:	ff c8                	dec    %eax
  409274:	75 b4                	jne    40922a <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x27ca>
  409276:	c5 c9 57 f6          	vxorpd %xmm6,%xmm6,%xmm6
  40927a:	c4 41 12 5a fd       	vcvtss2sd %xmm13,%xmm13,%xmm15
  40927f:	c5 03 58 fe          	vaddsd %xmm6,%xmm15,%xmm15
  409283:	62 c1 14 08 c6 c5 55 	vshufps $0x55,%xmm13,%xmm13,%xmm16
  40928a:	62 a1 7e 00 5a c0    	vcvtss2sd %xmm16,%xmm16,%xmm16
  409290:	62 c1 ff 00 58 c7    	vaddsd %xmm15,%xmm16,%xmm16
  409296:	c4 41 10 15 fd       	vunpckhps %xmm13,%xmm13,%xmm15
  40929b:	c4 41 02 5a ff       	vcvtss2sd %xmm15,%xmm15,%xmm15
  4092a0:	62 31 87 08 58 f8    	vaddsd %xmm16,%xmm15,%xmm15
  4092a6:	c4 41 10 c6 f5 ff    	vshufps $0xff,%xmm13,%xmm13,%xmm14
  4092ac:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  4092b1:	c4 41 0b 58 f7       	vaddsd %xmm15,%xmm14,%xmm14
  4092b6:	c4 63 7d 19 e9 01    	vextractf128 $0x1,%ymm13,%xmm1
  4092bc:	c5 72 5a f9          	vcvtss2sd %xmm1,%xmm1,%xmm15
  4092c0:	c4 41 03 58 fe       	vaddsd %xmm14,%xmm15,%xmm15
  4092c5:	c5 70 c6 f1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm14
  4092ca:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  4092cf:	c4 41 0b 58 f7       	vaddsd %xmm15,%xmm14,%xmm14
  4092d4:	c5 70 15 f9          	vunpckhps %xmm1,%xmm1,%xmm15
  4092d8:	c4 41 02 5a ff       	vcvtss2sd %xmm15,%xmm15,%xmm15
  4092dd:	c4 41 03 58 fe       	vaddsd %xmm14,%xmm15,%xmm15
  4092e2:	c5 70 c6 f1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm14
  4092e7:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  4092ec:	c4 41 0b 58 f7       	vaddsd %xmm15,%xmm14,%xmm14
  4092f1:	62 73 7d 48 1b e9 01 	vextractf32x8 $0x1,%zmm13,%ymm1
  4092f8:	c5 72 5a f9          	vcvtss2sd %xmm1,%xmm1,%xmm15
  4092fc:	c4 41 03 58 f6       	vaddsd %xmm14,%xmm15,%xmm14
  409301:	c5 70 c6 f9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm15
  409306:	c4 41 02 5a ff       	vcvtss2sd %xmm15,%xmm15,%xmm15
  40930b:	c4 41 03 58 fe       	vaddsd %xmm14,%xmm15,%xmm15
  409310:	c5 70 15 f1          	vunpckhps %xmm1,%xmm1,%xmm14
  409314:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  409319:	c4 41 0b 58 f7       	vaddsd %xmm15,%xmm14,%xmm14
  40931e:	c5 70 c6 e9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm13
  409323:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  409328:	c4 41 13 58 ee       	vaddsd %xmm14,%xmm13,%xmm13
  40932d:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  409333:	c5 72 5a f1          	vcvtss2sd %xmm1,%xmm1,%xmm14
  409337:	c4 41 0b 58 ed       	vaddsd %xmm13,%xmm14,%xmm13
  40933c:	c5 70 c6 f1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm14
  409341:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  409346:	c4 41 0b 58 f5       	vaddsd %xmm13,%xmm14,%xmm14
  40934b:	c5 70 15 e9          	vunpckhps %xmm1,%xmm1,%xmm13
  40934f:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  409354:	c4 41 13 58 ee       	vaddsd %xmm14,%xmm13,%xmm13
  409359:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  40935e:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409362:	c4 c1 73 58 cd       	vaddsd %xmm13,%xmm1,%xmm1
  409367:	c4 41 1a 5a fc       	vcvtss2sd %xmm12,%xmm12,%xmm15
  40936c:	c4 41 18 c6 f4 ff    	vshufps $0xff,%xmm12,%xmm12,%xmm14
  409372:	c5 83 58 c9          	vaddsd %xmm1,%xmm15,%xmm1
  409376:	c4 41 18 c6 fc 55    	vshufps $0x55,%xmm12,%xmm12,%xmm15
  40937c:	c4 41 02 5a ff       	vcvtss2sd %xmm15,%xmm15,%xmm15
  409381:	c5 03 58 f9          	vaddsd %xmm1,%xmm15,%xmm15
  409385:	c4 c1 18 15 cc       	vunpckhps %xmm12,%xmm12,%xmm1
  40938a:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40938e:	c4 c1 73 58 cf       	vaddsd %xmm15,%xmm1,%xmm1
  409393:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  409398:	c5 0b 58 f1          	vaddsd %xmm1,%xmm14,%xmm14
  40939c:	c4 63 7d 19 e1 01    	vextractf128 $0x1,%ymm12,%xmm1
  4093a2:	c5 72 5a e9          	vcvtss2sd %xmm1,%xmm1,%xmm13
  4093a6:	c4 41 13 58 f6       	vaddsd %xmm14,%xmm13,%xmm14
  4093ab:	c5 70 c6 e9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm13
  4093b0:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  4093b5:	c4 41 13 58 ee       	vaddsd %xmm14,%xmm13,%xmm13
  4093ba:	c5 70 15 f1          	vunpckhps %xmm1,%xmm1,%xmm14
  4093be:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  4093c3:	c4 41 0b 58 f5       	vaddsd %xmm13,%xmm14,%xmm14
  4093c8:	c5 70 c6 e9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm13
  4093cd:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  4093d2:	c4 41 13 58 ee       	vaddsd %xmm14,%xmm13,%xmm13
  4093d7:	62 73 7d 48 1b e1 01 	vextractf32x8 $0x1,%zmm12,%ymm1
  4093de:	c5 72 5a f1          	vcvtss2sd %xmm1,%xmm1,%xmm14
  4093e2:	c4 41 0b 58 ed       	vaddsd %xmm13,%xmm14,%xmm13
  4093e7:	c5 70 c6 f1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm14
  4093ec:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  4093f1:	c4 41 0b 58 f5       	vaddsd %xmm13,%xmm14,%xmm14
  4093f6:	c5 70 15 e9          	vunpckhps %xmm1,%xmm1,%xmm13
  4093fa:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  4093ff:	c4 41 13 58 ee       	vaddsd %xmm14,%xmm13,%xmm13
  409404:	c5 70 c6 e1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm12
  409409:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  40940e:	c4 41 1b 58 e5       	vaddsd %xmm13,%xmm12,%xmm12
  409413:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  409419:	c5 72 5a e9          	vcvtss2sd %xmm1,%xmm1,%xmm13
  40941d:	c4 41 13 58 e4       	vaddsd %xmm12,%xmm13,%xmm12
  409422:	c5 70 c6 e9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm13
  409427:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  40942c:	c4 41 13 58 ec       	vaddsd %xmm12,%xmm13,%xmm13
  409431:	c5 70 15 e1          	vunpckhps %xmm1,%xmm1,%xmm12
  409435:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  40943a:	c4 41 1b 58 e5       	vaddsd %xmm13,%xmm12,%xmm12
  40943f:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  409444:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409448:	c4 c1 73 58 cc       	vaddsd %xmm12,%xmm1,%xmm1
  40944d:	c4 41 22 5a f3       	vcvtss2sd %xmm11,%xmm11,%xmm14
  409452:	c4 41 20 c6 eb ff    	vshufps $0xff,%xmm11,%xmm11,%xmm13
  409458:	c5 8b 58 c9          	vaddsd %xmm1,%xmm14,%xmm1
  40945c:	c4 41 20 c6 f3 55    	vshufps $0x55,%xmm11,%xmm11,%xmm14
  409462:	c4 41 0a 5a f6       	vcvtss2sd %xmm14,%xmm14,%xmm14
  409467:	c5 0b 58 f1          	vaddsd %xmm1,%xmm14,%xmm14
  40946b:	c4 c1 20 15 cb       	vunpckhps %xmm11,%xmm11,%xmm1
  409470:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409474:	c4 c1 73 58 ce       	vaddsd %xmm14,%xmm1,%xmm1
  409479:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  40947e:	c5 13 58 e9          	vaddsd %xmm1,%xmm13,%xmm13
  409482:	c4 63 7d 19 d9 01    	vextractf128 $0x1,%ymm11,%xmm1
  409488:	c5 72 5a e1          	vcvtss2sd %xmm1,%xmm1,%xmm12
  40948c:	c4 41 1b 58 ed       	vaddsd %xmm13,%xmm12,%xmm13
  409491:	c5 70 c6 e1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm12
  409496:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  40949b:	c4 41 1b 58 e5       	vaddsd %xmm13,%xmm12,%xmm12
  4094a0:	c5 70 15 e9          	vunpckhps %xmm1,%xmm1,%xmm13
  4094a4:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  4094a9:	c4 41 13 58 ec       	vaddsd %xmm12,%xmm13,%xmm13
  4094ae:	c5 70 c6 e1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm12
  4094b3:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  4094b8:	c4 41 1b 58 e5       	vaddsd %xmm13,%xmm12,%xmm12
  4094bd:	62 73 7d 48 1b d9 01 	vextractf32x8 $0x1,%zmm11,%ymm1
  4094c4:	c5 72 5a e9          	vcvtss2sd %xmm1,%xmm1,%xmm13
  4094c8:	c4 41 13 58 e4       	vaddsd %xmm12,%xmm13,%xmm12
  4094cd:	c5 70 c6 e9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm13
  4094d2:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  4094d7:	c4 41 13 58 ec       	vaddsd %xmm12,%xmm13,%xmm13
  4094dc:	c5 70 15 e1          	vunpckhps %xmm1,%xmm1,%xmm12
  4094e0:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  4094e5:	c4 41 1b 58 e5       	vaddsd %xmm13,%xmm12,%xmm12
  4094ea:	c5 70 c6 d9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm11
  4094ef:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  4094f4:	c4 41 23 58 dc       	vaddsd %xmm12,%xmm11,%xmm11
  4094f9:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  4094ff:	c5 72 5a e1          	vcvtss2sd %xmm1,%xmm1,%xmm12
  409503:	c4 41 1b 58 db       	vaddsd %xmm11,%xmm12,%xmm11
  409508:	c5 70 c6 e1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm12
  40950d:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  409512:	c4 41 1b 58 e3       	vaddsd %xmm11,%xmm12,%xmm12
  409517:	c5 70 15 d9          	vunpckhps %xmm1,%xmm1,%xmm11
  40951b:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  409520:	c4 41 23 58 dc       	vaddsd %xmm12,%xmm11,%xmm11
  409525:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  40952a:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40952e:	c4 c1 73 58 cb       	vaddsd %xmm11,%xmm1,%xmm1
  409533:	c4 41 2a 5a ea       	vcvtss2sd %xmm10,%xmm10,%xmm13
  409538:	c4 41 28 c6 e2 ff    	vshufps $0xff,%xmm10,%xmm10,%xmm12
  40953e:	c5 93 58 c9          	vaddsd %xmm1,%xmm13,%xmm1
  409542:	c4 41 28 c6 ea 55    	vshufps $0x55,%xmm10,%xmm10,%xmm13
  409548:	c4 41 12 5a ed       	vcvtss2sd %xmm13,%xmm13,%xmm13
  40954d:	c5 13 58 e9          	vaddsd %xmm1,%xmm13,%xmm13
  409551:	c4 c1 28 15 ca       	vunpckhps %xmm10,%xmm10,%xmm1
  409556:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  40955a:	c4 c1 73 58 cd       	vaddsd %xmm13,%xmm1,%xmm1
  40955f:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  409564:	c5 1b 58 e1          	vaddsd %xmm1,%xmm12,%xmm12
  409568:	c4 63 7d 19 d1 01    	vextractf128 $0x1,%ymm10,%xmm1
  40956e:	c5 72 5a d9          	vcvtss2sd %xmm1,%xmm1,%xmm11
  409572:	c4 41 23 58 e4       	vaddsd %xmm12,%xmm11,%xmm12
  409577:	c5 70 c6 d9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm11
  40957c:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  409581:	c4 41 23 58 dc       	vaddsd %xmm12,%xmm11,%xmm11
  409586:	c5 70 15 e1          	vunpckhps %xmm1,%xmm1,%xmm12
  40958a:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  40958f:	c4 41 1b 58 e3       	vaddsd %xmm11,%xmm12,%xmm12
  409594:	c5 70 c6 d9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm11
  409599:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  40959e:	c4 41 23 58 dc       	vaddsd %xmm12,%xmm11,%xmm11
  4095a3:	62 73 7d 48 1b d1 01 	vextractf32x8 $0x1,%zmm10,%ymm1
  4095aa:	c5 72 5a e1          	vcvtss2sd %xmm1,%xmm1,%xmm12
  4095ae:	c4 41 1b 58 db       	vaddsd %xmm11,%xmm12,%xmm11
  4095b3:	c5 70 c6 e1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm12
  4095b8:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  4095bd:	c4 41 1b 58 e3       	vaddsd %xmm11,%xmm12,%xmm12
  4095c2:	c5 70 15 d9          	vunpckhps %xmm1,%xmm1,%xmm11
  4095c6:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  4095cb:	c4 41 23 58 dc       	vaddsd %xmm12,%xmm11,%xmm11
  4095d0:	c5 70 c6 d1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm10
  4095d5:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  4095da:	c4 41 2b 58 d3       	vaddsd %xmm11,%xmm10,%xmm10
  4095df:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  4095e5:	c5 72 5a d9          	vcvtss2sd %xmm1,%xmm1,%xmm11
  4095e9:	c4 41 23 58 d2       	vaddsd %xmm10,%xmm11,%xmm10
  4095ee:	c5 70 c6 d9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm11
  4095f3:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  4095f8:	c4 41 23 58 da       	vaddsd %xmm10,%xmm11,%xmm11
  4095fd:	c5 70 15 d1          	vunpckhps %xmm1,%xmm1,%xmm10
  409601:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  409606:	c4 41 2b 58 d3       	vaddsd %xmm11,%xmm10,%xmm10
  40960b:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  409610:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409614:	c4 c1 73 58 ca       	vaddsd %xmm10,%xmm1,%xmm1
  409619:	c4 41 32 5a e1       	vcvtss2sd %xmm9,%xmm9,%xmm12
  40961e:	c4 41 30 c6 d9 ff    	vshufps $0xff,%xmm9,%xmm9,%xmm11
  409624:	c5 9b 58 c9          	vaddsd %xmm1,%xmm12,%xmm1
  409628:	c4 41 30 c6 e1 55    	vshufps $0x55,%xmm9,%xmm9,%xmm12
  40962e:	c4 41 1a 5a e4       	vcvtss2sd %xmm12,%xmm12,%xmm12
  409633:	c5 1b 58 e1          	vaddsd %xmm1,%xmm12,%xmm12
  409637:	c4 c1 30 15 c9       	vunpckhps %xmm9,%xmm9,%xmm1
  40963c:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409640:	c4 c1 73 58 cc       	vaddsd %xmm12,%xmm1,%xmm1
  409645:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  40964a:	c5 23 58 d9          	vaddsd %xmm1,%xmm11,%xmm11
  40964e:	c4 63 7d 19 c9 01    	vextractf128 $0x1,%ymm9,%xmm1
  409654:	c5 72 5a d1          	vcvtss2sd %xmm1,%xmm1,%xmm10
  409658:	c4 41 2b 58 db       	vaddsd %xmm11,%xmm10,%xmm11
  40965d:	c5 70 c6 d1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm10
  409662:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  409667:	c4 41 2b 58 d3       	vaddsd %xmm11,%xmm10,%xmm10
  40966c:	c5 70 15 d9          	vunpckhps %xmm1,%xmm1,%xmm11
  409670:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  409675:	c4 41 23 58 da       	vaddsd %xmm10,%xmm11,%xmm11
  40967a:	c5 70 c6 d1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm10
  40967f:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  409684:	c4 41 2b 58 d3       	vaddsd %xmm11,%xmm10,%xmm10
  409689:	62 73 7d 48 1b c9 01 	vextractf32x8 $0x1,%zmm9,%ymm1
  409690:	c5 72 5a d9          	vcvtss2sd %xmm1,%xmm1,%xmm11
  409694:	c4 41 23 58 d2       	vaddsd %xmm10,%xmm11,%xmm10
  409699:	c5 70 c6 d9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm11
  40969e:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  4096a3:	c4 41 23 58 da       	vaddsd %xmm10,%xmm11,%xmm11
  4096a8:	c5 70 15 d1          	vunpckhps %xmm1,%xmm1,%xmm10
  4096ac:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  4096b1:	c4 41 2b 58 d3       	vaddsd %xmm11,%xmm10,%xmm10
  4096b6:	c5 70 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm9
  4096bb:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  4096c0:	c4 41 33 58 ca       	vaddsd %xmm10,%xmm9,%xmm9
  4096c5:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  4096cb:	c5 72 5a d1          	vcvtss2sd %xmm1,%xmm1,%xmm10
  4096cf:	c4 41 2b 58 c9       	vaddsd %xmm9,%xmm10,%xmm9
  4096d4:	c5 70 c6 d1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm10
  4096d9:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  4096de:	c4 41 2b 58 d1       	vaddsd %xmm9,%xmm10,%xmm10
  4096e3:	c5 70 15 c9          	vunpckhps %xmm1,%xmm1,%xmm9
  4096e7:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  4096ec:	c4 41 33 58 ca       	vaddsd %xmm10,%xmm9,%xmm9
  4096f1:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  4096f6:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  4096fa:	c4 c1 73 58 c9       	vaddsd %xmm9,%xmm1,%xmm1
  4096ff:	c4 41 3a 5a d8       	vcvtss2sd %xmm8,%xmm8,%xmm11
  409704:	c4 41 38 c6 d0 ff    	vshufps $0xff,%xmm8,%xmm8,%xmm10
  40970a:	c5 a3 58 c9          	vaddsd %xmm1,%xmm11,%xmm1
  40970e:	c4 41 38 c6 d8 55    	vshufps $0x55,%xmm8,%xmm8,%xmm11
  409714:	c4 41 22 5a db       	vcvtss2sd %xmm11,%xmm11,%xmm11
  409719:	c5 23 58 d9          	vaddsd %xmm1,%xmm11,%xmm11
  40971d:	c4 c1 38 15 c8       	vunpckhps %xmm8,%xmm8,%xmm1
  409722:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409726:	c4 c1 73 58 cb       	vaddsd %xmm11,%xmm1,%xmm1
  40972b:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  409730:	c5 2b 58 d1          	vaddsd %xmm1,%xmm10,%xmm10
  409734:	c4 63 7d 19 c1 01    	vextractf128 $0x1,%ymm8,%xmm1
  40973a:	c5 72 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm9
  40973e:	c4 41 33 58 d2       	vaddsd %xmm10,%xmm9,%xmm10
  409743:	c5 70 c6 c9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm9
  409748:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  40974d:	c4 41 33 58 ca       	vaddsd %xmm10,%xmm9,%xmm9
  409752:	c5 70 15 d1          	vunpckhps %xmm1,%xmm1,%xmm10
  409756:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  40975b:	c4 41 2b 58 d1       	vaddsd %xmm9,%xmm10,%xmm10
  409760:	c5 70 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm9
  409765:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  40976a:	c4 41 33 58 ca       	vaddsd %xmm10,%xmm9,%xmm9
  40976f:	62 73 7d 48 1b c1 01 	vextractf32x8 $0x1,%zmm8,%ymm1
  409776:	c5 72 5a d1          	vcvtss2sd %xmm1,%xmm1,%xmm10
  40977a:	c4 41 2b 58 c9       	vaddsd %xmm9,%xmm10,%xmm9
  40977f:	c5 70 c6 d1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm10
  409784:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  409789:	c4 41 2b 58 d1       	vaddsd %xmm9,%xmm10,%xmm10
  40978e:	c5 70 15 c9          	vunpckhps %xmm1,%xmm1,%xmm9
  409792:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  409797:	c4 41 33 58 ca       	vaddsd %xmm10,%xmm9,%xmm9
  40979c:	c5 70 c6 c1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm8
  4097a1:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  4097a6:	c4 41 3b 58 c1       	vaddsd %xmm9,%xmm8,%xmm8
  4097ab:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  4097b1:	c5 72 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm9
  4097b5:	c4 41 33 58 c0       	vaddsd %xmm8,%xmm9,%xmm8
  4097ba:	c5 70 c6 c9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm9
  4097bf:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  4097c4:	c4 41 33 58 c8       	vaddsd %xmm8,%xmm9,%xmm9
  4097c9:	c5 70 15 c1          	vunpckhps %xmm1,%xmm1,%xmm8
  4097cd:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  4097d2:	c4 41 3b 58 c1       	vaddsd %xmm9,%xmm8,%xmm8
  4097d7:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  4097dc:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  4097e0:	c4 c1 73 58 c8       	vaddsd %xmm8,%xmm1,%xmm1
  4097e5:	c5 42 5a d7          	vcvtss2sd %xmm7,%xmm7,%xmm10
  4097e9:	c5 40 c6 cf ff       	vshufps $0xff,%xmm7,%xmm7,%xmm9
  4097ee:	c5 ab 58 c9          	vaddsd %xmm1,%xmm10,%xmm1
  4097f2:	c5 40 c6 d7 55       	vshufps $0x55,%xmm7,%xmm7,%xmm10
  4097f7:	c4 41 2a 5a d2       	vcvtss2sd %xmm10,%xmm10,%xmm10
  4097fc:	c5 2b 58 d1          	vaddsd %xmm1,%xmm10,%xmm10
  409800:	c5 c0 15 cf          	vunpckhps %xmm7,%xmm7,%xmm1
  409804:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409808:	c4 c1 73 58 ca       	vaddsd %xmm10,%xmm1,%xmm1
  40980d:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  409812:	c5 33 58 c9          	vaddsd %xmm1,%xmm9,%xmm9
  409816:	c4 e3 7d 19 f9 01    	vextractf128 $0x1,%ymm7,%xmm1
  40981c:	c5 72 5a c1          	vcvtss2sd %xmm1,%xmm1,%xmm8
  409820:	c4 41 33 58 c8       	vaddsd %xmm8,%xmm9,%xmm9
  409825:	c5 70 c6 c1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm8
  40982a:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  40982f:	c4 41 3b 58 c1       	vaddsd %xmm9,%xmm8,%xmm8
  409834:	c5 70 15 c9          	vunpckhps %xmm1,%xmm1,%xmm9
  409838:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  40983d:	c4 41 33 58 c8       	vaddsd %xmm8,%xmm9,%xmm9
  409842:	c5 70 c6 c1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm8
  409847:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  40984c:	c4 41 3b 58 c1       	vaddsd %xmm9,%xmm8,%xmm8
  409851:	62 f3 7d 48 1b f9 01 	vextractf32x8 $0x1,%zmm7,%ymm1
  409858:	c5 72 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm9
  40985c:	c4 41 33 58 c0       	vaddsd %xmm8,%xmm9,%xmm8
  409861:	c5 70 c6 c9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm9
  409866:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  40986b:	c4 41 33 58 c8       	vaddsd %xmm8,%xmm9,%xmm9
  409870:	c5 70 15 c1          	vunpckhps %xmm1,%xmm1,%xmm8
  409874:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  409879:	c4 41 3b 58 c1       	vaddsd %xmm9,%xmm8,%xmm8
  40987e:	c5 f0 c6 f9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm7
  409883:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  409887:	c4 c1 43 58 f8       	vaddsd %xmm8,%xmm7,%xmm7
  40988c:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  409892:	c5 72 5a c1          	vcvtss2sd %xmm1,%xmm1,%xmm8
  409896:	c5 bb 58 ff          	vaddsd %xmm7,%xmm8,%xmm7
  40989a:	c5 70 c6 c1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm8
  40989f:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  4098a4:	c5 3b 58 c7          	vaddsd %xmm7,%xmm8,%xmm8
  4098a8:	c5 f0 15 f9          	vunpckhps %xmm1,%xmm1,%xmm7
  4098ac:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  4098b0:	c4 c1 43 58 f8       	vaddsd %xmm8,%xmm7,%xmm7
  4098b5:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  4098ba:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  4098be:	c5 f3 58 cf          	vaddsd %xmm7,%xmm1,%xmm1
  4098c2:	c5 52 5a cd          	vcvtss2sd %xmm5,%xmm5,%xmm9
  4098c6:	c5 50 c6 c5 ff       	vshufps $0xff,%xmm5,%xmm5,%xmm8
  4098cb:	c5 b3 58 c9          	vaddsd %xmm1,%xmm9,%xmm1
  4098cf:	c5 50 c6 cd 55       	vshufps $0x55,%xmm5,%xmm5,%xmm9
  4098d4:	c4 41 32 5a c9       	vcvtss2sd %xmm9,%xmm9,%xmm9
  4098d9:	c5 33 58 c9          	vaddsd %xmm1,%xmm9,%xmm9
  4098dd:	c5 d0 15 cd          	vunpckhps %xmm5,%xmm5,%xmm1
  4098e1:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  4098e5:	c4 c1 73 58 c9       	vaddsd %xmm9,%xmm1,%xmm1
  4098ea:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  4098ef:	45 31 ed             	xor    %r13d,%r13d
  4098f2:	c5 3b 58 c1          	vaddsd %xmm1,%xmm8,%xmm8
  4098f6:	c4 e3 7d 19 e9 01    	vextractf128 $0x1,%ymm5,%xmm1
  4098fc:	c5 f2 5a f9          	vcvtss2sd %xmm1,%xmm1,%xmm7
  409900:	c4 41 43 58 c0       	vaddsd %xmm8,%xmm7,%xmm8
  409905:	c5 f0 c6 f9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm7
  40990a:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  40990e:	c4 c1 43 58 f8       	vaddsd %xmm8,%xmm7,%xmm7
  409913:	c5 70 15 c1          	vunpckhps %xmm1,%xmm1,%xmm8
  409917:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  40991c:	c5 3b 58 c7          	vaddsd %xmm7,%xmm8,%xmm8
  409920:	c5 f0 c6 f9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm7
  409925:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  409929:	c4 c1 43 58 f8       	vaddsd %xmm8,%xmm7,%xmm7
  40992e:	62 f3 7d 48 1b e9 01 	vextractf32x8 $0x1,%zmm5,%ymm1
  409935:	c5 72 5a c1          	vcvtss2sd %xmm1,%xmm1,%xmm8
  409939:	c5 bb 58 ff          	vaddsd %xmm7,%xmm8,%xmm7
  40993d:	c5 70 c6 c1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm8
  409942:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  409947:	c5 3b 58 c7          	vaddsd %xmm7,%xmm8,%xmm8
  40994b:	c5 f0 15 f9          	vunpckhps %xmm1,%xmm1,%xmm7
  40994f:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  409953:	c4 c1 43 58 f8       	vaddsd %xmm8,%xmm7,%xmm7
  409958:	c5 f0 c6 e9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm5
  40995d:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  409961:	c5 d3 58 ef          	vaddsd %xmm7,%xmm5,%xmm5
  409965:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  40996b:	c5 f2 5a f9          	vcvtss2sd %xmm1,%xmm1,%xmm7
  40996f:	c5 c3 58 ed          	vaddsd %xmm5,%xmm7,%xmm5
  409973:	c5 f0 c6 f9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm7
  409978:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  40997c:	c5 c3 58 fd          	vaddsd %xmm5,%xmm7,%xmm7
  409980:	c5 f0 15 e9          	vunpckhps %xmm1,%xmm1,%xmm5
  409984:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  409988:	c5 d3 58 ef          	vaddsd %xmm7,%xmm5,%xmm5
  40998c:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  409991:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409995:	c5 f3 58 cd          	vaddsd %xmm5,%xmm1,%xmm1
  409999:	c5 5a 5a c4          	vcvtss2sd %xmm4,%xmm4,%xmm8
  40999d:	c5 d8 c6 fc ff       	vshufps $0xff,%xmm4,%xmm4,%xmm7
  4099a2:	c5 bb 58 c9          	vaddsd %xmm1,%xmm8,%xmm1
  4099a6:	c5 58 c6 c4 55       	vshufps $0x55,%xmm4,%xmm4,%xmm8
  4099ab:	c4 41 3a 5a c0       	vcvtss2sd %xmm8,%xmm8,%xmm8
  4099b0:	c5 3b 58 c1          	vaddsd %xmm1,%xmm8,%xmm8
  4099b4:	c5 d8 15 cc          	vunpckhps %xmm4,%xmm4,%xmm1
  4099b8:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  4099bc:	c4 c1 73 58 c8       	vaddsd %xmm8,%xmm1,%xmm1
  4099c1:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  4099c5:	c5 c3 58 f9          	vaddsd %xmm1,%xmm7,%xmm7
  4099c9:	c4 e3 7d 19 e1 01    	vextractf128 $0x1,%ymm4,%xmm1
  4099cf:	c5 f2 5a e9          	vcvtss2sd %xmm1,%xmm1,%xmm5
  4099d3:	c5 d3 58 ff          	vaddsd %xmm7,%xmm5,%xmm7
  4099d7:	c5 f0 c6 e9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm5
  4099dc:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  4099e0:	c5 d3 58 ef          	vaddsd %xmm7,%xmm5,%xmm5
  4099e4:	c5 f0 15 f9          	vunpckhps %xmm1,%xmm1,%xmm7
  4099e8:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  4099ec:	c5 c3 58 fd          	vaddsd %xmm5,%xmm7,%xmm7
  4099f0:	c5 f0 c6 e9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm5
  4099f5:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  4099f9:	c5 d3 58 ef          	vaddsd %xmm7,%xmm5,%xmm5
  4099fd:	62 f3 7d 48 1b e1 01 	vextractf32x8 $0x1,%zmm4,%ymm1
  409a04:	c5 f2 5a f9          	vcvtss2sd %xmm1,%xmm1,%xmm7
  409a08:	c5 c3 58 ed          	vaddsd %xmm5,%xmm7,%xmm5
  409a0c:	c5 f0 c6 f9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm7
  409a11:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  409a15:	c5 c3 58 fd          	vaddsd %xmm5,%xmm7,%xmm7
  409a19:	c5 f0 15 e9          	vunpckhps %xmm1,%xmm1,%xmm5
  409a1d:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  409a21:	c5 d3 58 ef          	vaddsd %xmm7,%xmm5,%xmm5
  409a25:	c5 f0 c6 e1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm4
  409a2a:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  409a2e:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  409a32:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  409a38:	c5 f2 5a e9          	vcvtss2sd %xmm1,%xmm1,%xmm5
  409a3c:	c5 d3 58 e4          	vaddsd %xmm4,%xmm5,%xmm4
  409a40:	c5 f0 c6 e9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm5
  409a45:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  409a49:	c5 d3 58 ec          	vaddsd %xmm4,%xmm5,%xmm5
  409a4d:	c5 f0 15 e1          	vunpckhps %xmm1,%xmm1,%xmm4
  409a51:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  409a55:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  409a59:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  409a5e:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409a62:	c5 f3 58 cc          	vaddsd %xmm4,%xmm1,%xmm1
  409a66:	c5 e2 5a fb          	vcvtss2sd %xmm3,%xmm3,%xmm7
  409a6a:	c5 e0 c6 eb ff       	vshufps $0xff,%xmm3,%xmm3,%xmm5
  409a6f:	c5 c3 58 c9          	vaddsd %xmm1,%xmm7,%xmm1
  409a73:	c5 e0 c6 fb 55       	vshufps $0x55,%xmm3,%xmm3,%xmm7
  409a78:	c5 c2 5a ff          	vcvtss2sd %xmm7,%xmm7,%xmm7
  409a7c:	c5 c3 58 f9          	vaddsd %xmm1,%xmm7,%xmm7
  409a80:	c5 e0 15 cb          	vunpckhps %xmm3,%xmm3,%xmm1
  409a84:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409a88:	c5 f3 58 cf          	vaddsd %xmm7,%xmm1,%xmm1
  409a8c:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  409a90:	c5 d3 58 e9          	vaddsd %xmm1,%xmm5,%xmm5
  409a94:	c4 e3 7d 19 d9 01    	vextractf128 $0x1,%ymm3,%xmm1
  409a9a:	c5 f2 5a e1          	vcvtss2sd %xmm1,%xmm1,%xmm4
  409a9e:	c5 db 58 ed          	vaddsd %xmm5,%xmm4,%xmm5
  409aa2:	c5 f0 c6 e1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm4
  409aa7:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  409aab:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  409aaf:	c5 f0 15 e9          	vunpckhps %xmm1,%xmm1,%xmm5
  409ab3:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  409ab7:	c5 d3 58 ec          	vaddsd %xmm4,%xmm5,%xmm5
  409abb:	c5 f0 c6 e1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm4
  409ac0:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  409ac4:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  409ac8:	62 f3 7d 48 1b d9 01 	vextractf32x8 $0x1,%zmm3,%ymm1
  409acf:	c5 f2 5a e9          	vcvtss2sd %xmm1,%xmm1,%xmm5
  409ad3:	c5 d3 58 e4          	vaddsd %xmm4,%xmm5,%xmm4
  409ad7:	c5 f0 c6 e9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm5
  409adc:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  409ae0:	c5 d3 58 ec          	vaddsd %xmm4,%xmm5,%xmm5
  409ae4:	c5 f0 15 e1          	vunpckhps %xmm1,%xmm1,%xmm4
  409ae8:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  409aec:	c5 db 58 e5          	vaddsd %xmm5,%xmm4,%xmm4
  409af0:	c5 f0 c6 d9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm3
  409af5:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  409af9:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  409afd:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  409b03:	c5 f2 5a e1          	vcvtss2sd %xmm1,%xmm1,%xmm4
  409b07:	c5 db 58 db          	vaddsd %xmm3,%xmm4,%xmm3
  409b0b:	c5 f0 c6 e1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm4
  409b10:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  409b14:	c5 db 58 e3          	vaddsd %xmm3,%xmm4,%xmm4
  409b18:	c5 f0 15 d9          	vunpckhps %xmm1,%xmm1,%xmm3
  409b1c:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  409b20:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  409b24:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  409b29:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409b2d:	c5 f3 58 cb          	vaddsd %xmm3,%xmm1,%xmm1
  409b31:	c5 ea 5a ea          	vcvtss2sd %xmm2,%xmm2,%xmm5
  409b35:	c5 e8 c6 e2 ff       	vshufps $0xff,%xmm2,%xmm2,%xmm4
  409b3a:	c5 d3 58 c9          	vaddsd %xmm1,%xmm5,%xmm1
  409b3e:	c5 e8 c6 ea 55       	vshufps $0x55,%xmm2,%xmm2,%xmm5
  409b43:	c5 d2 5a ed          	vcvtss2sd %xmm5,%xmm5,%xmm5
  409b47:	c5 d3 58 e9          	vaddsd %xmm1,%xmm5,%xmm5
  409b4b:	c5 e8 15 ca          	vunpckhps %xmm2,%xmm2,%xmm1
  409b4f:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409b53:	c5 f3 58 cd          	vaddsd %xmm5,%xmm1,%xmm1
  409b57:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  409b5b:	c5 db 58 e1          	vaddsd %xmm1,%xmm4,%xmm4
  409b5f:	c4 e3 7d 19 d1 01    	vextractf128 $0x1,%ymm2,%xmm1
  409b65:	c5 f2 5a d9          	vcvtss2sd %xmm1,%xmm1,%xmm3
  409b69:	c5 e3 58 e4          	vaddsd %xmm4,%xmm3,%xmm4
  409b6d:	c5 f0 c6 d9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm3
  409b72:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  409b76:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  409b7a:	c5 f0 15 e1          	vunpckhps %xmm1,%xmm1,%xmm4
  409b7e:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  409b82:	c5 db 58 e3          	vaddsd %xmm3,%xmm4,%xmm4
  409b86:	c5 f0 c6 d9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm3
  409b8b:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  409b8f:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  409b93:	62 f3 7d 48 1b d1 01 	vextractf32x8 $0x1,%zmm2,%ymm1
  409b9a:	c5 f2 5a e1          	vcvtss2sd %xmm1,%xmm1,%xmm4
  409b9e:	c5 db 58 db          	vaddsd %xmm3,%xmm4,%xmm3
  409ba2:	c5 f0 c6 e1 55       	vshufps $0x55,%xmm1,%xmm1,%xmm4
  409ba7:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  409bab:	c5 db 58 e3          	vaddsd %xmm3,%xmm4,%xmm4
  409baf:	c5 f0 15 d9          	vunpckhps %xmm1,%xmm1,%xmm3
  409bb3:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  409bb7:	c5 e3 58 dc          	vaddsd %xmm4,%xmm3,%xmm3
  409bbb:	c5 f0 c6 d1 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm2
  409bc0:	c5 ea 5a d2          	vcvtss2sd %xmm2,%xmm2,%xmm2
  409bc4:	c5 eb 58 d3          	vaddsd %xmm3,%xmm2,%xmm2
  409bc8:	c4 e3 7d 19 c9 01    	vextractf128 $0x1,%ymm1,%xmm1
  409bce:	c5 f2 5a d9          	vcvtss2sd %xmm1,%xmm1,%xmm3
  409bd2:	c5 e3 58 d2          	vaddsd %xmm2,%xmm3,%xmm2
  409bd6:	c5 f0 c6 d9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm3
  409bdb:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  409bdf:	c5 e3 58 da          	vaddsd %xmm2,%xmm3,%xmm3
  409be3:	c5 f0 15 d1          	vunpckhps %xmm1,%xmm1,%xmm2
  409be7:	c5 ea 5a d2          	vcvtss2sd %xmm2,%xmm2,%xmm2
  409beb:	c5 eb 58 d3          	vaddsd %xmm3,%xmm2,%xmm2
  409bef:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  409bf4:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409bf8:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  409bfc:	c5 fa 5a e0          	vcvtss2sd %xmm0,%xmm0,%xmm4
  409c00:	c5 f8 c6 d8 ff       	vshufps $0xff,%xmm0,%xmm0,%xmm3
  409c05:	c5 db 58 c9          	vaddsd %xmm1,%xmm4,%xmm1
  409c09:	c5 f8 c6 e0 55       	vshufps $0x55,%xmm0,%xmm0,%xmm4
  409c0e:	c5 da 5a e4          	vcvtss2sd %xmm4,%xmm4,%xmm4
  409c12:	c5 db 58 e1          	vaddsd %xmm1,%xmm4,%xmm4
  409c16:	c5 f8 15 c8          	vunpckhps %xmm0,%xmm0,%xmm1
  409c1a:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409c1e:	c5 f3 58 cc          	vaddsd %xmm4,%xmm1,%xmm1
  409c22:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  409c26:	c5 e3 58 d9          	vaddsd %xmm1,%xmm3,%xmm3
  409c2a:	c4 e3 7d 19 c1 01    	vextractf128 $0x1,%ymm0,%xmm1
  409c30:	c5 f2 5a d1          	vcvtss2sd %xmm1,%xmm1,%xmm2
  409c34:	c5 eb 58 d3          	vaddsd %xmm3,%xmm2,%xmm2
  409c38:	c5 f0 c6 d9 55       	vshufps $0x55,%xmm1,%xmm1,%xmm3
  409c3d:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  409c41:	c5 e3 58 da          	vaddsd %xmm2,%xmm3,%xmm3
  409c45:	c5 f0 15 d1          	vunpckhps %xmm1,%xmm1,%xmm2
  409c49:	c5 ea 5a d2          	vcvtss2sd %xmm2,%xmm2,%xmm2
  409c4d:	c5 eb 58 d3          	vaddsd %xmm3,%xmm2,%xmm2
  409c51:	c5 f0 c6 c9 ff       	vshufps $0xff,%xmm1,%xmm1,%xmm1
  409c56:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409c5a:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  409c5e:	62 f3 7d 48 1b c0 01 	vextractf32x8 $0x1,%zmm0,%ymm0
  409c65:	c5 fa 5a d8          	vcvtss2sd %xmm0,%xmm0,%xmm3
  409c69:	c5 e3 58 d9          	vaddsd %xmm1,%xmm3,%xmm3
  409c6d:	c5 f8 c6 c8 55       	vshufps $0x55,%xmm0,%xmm0,%xmm1
  409c72:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409c76:	c5 f3 58 cb          	vaddsd %xmm3,%xmm1,%xmm1
  409c7a:	c5 f8 15 d8          	vunpckhps %xmm0,%xmm0,%xmm3
  409c7e:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
  409c82:	c5 e3 58 d9          	vaddsd %xmm1,%xmm3,%xmm3
  409c86:	c5 f8 c6 c8 ff       	vshufps $0xff,%xmm0,%xmm0,%xmm1
  409c8b:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409c8f:	c5 f3 58 cb          	vaddsd %xmm3,%xmm1,%xmm1
  409c93:	c4 e3 7d 19 c0 01    	vextractf128 $0x1,%ymm0,%xmm0
  409c99:	c5 fa 5a d0          	vcvtss2sd %xmm0,%xmm0,%xmm2
  409c9d:	c5 eb 58 c9          	vaddsd %xmm1,%xmm2,%xmm1
  409ca1:	c5 f8 c6 d0 55       	vshufps $0x55,%xmm0,%xmm0,%xmm2
  409ca6:	c5 ea 5a d2          	vcvtss2sd %xmm2,%xmm2,%xmm2
  409caa:	c5 eb 58 d1          	vaddsd %xmm1,%xmm2,%xmm2
  409cae:	c5 f8 15 c8          	vunpckhps %xmm0,%xmm0,%xmm1
  409cb2:	c5 f2 5a c9          	vcvtss2sd %xmm1,%xmm1,%xmm1
  409cb6:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  409cba:	c5 f8 c6 c0 ff       	vshufps $0xff,%xmm0,%xmm0,%xmm0
  409cbf:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
  409cc3:	c5 fb 58 c9          	vaddsd %xmm1,%xmm0,%xmm1
  409cc7:	c5 f3 58 de          	vaddsd %xmm6,%xmm1,%xmm3
  409ccb:	c4 e1 f9 7e db       	vmovq  %xmm3,%rbx
  409cd0:	c5 f8 77             	vzeroupper 
  409cd3:	e9 e7 cd ff ff       	jmpq   406abf <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x5f>
  409cd8:	62 f2 fd 48 19 0d 4e 	vbroadcastsd 0x6b4e(%rip),%zmm1        # 410830 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x210>
  409cdf:	6b 00 00 
  409ce2:	62 f2 fd 48 19 05 24 	vbroadcastsd 0x6a24(%rip),%zmm0        # 410710 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xf0>
  409ce9:	6a 00 00 
  409cec:	62 f2 fd 48 19 1d 22 	vbroadcastsd 0x6a22(%rip),%zmm3        # 410718 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xf8>
  409cf3:	6a 00 00 
  409cf6:	62 f2 fd 48 19 25 20 	vbroadcastsd 0x6a20(%rip),%zmm4        # 410720 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x100>
  409cfd:	6a 00 00 
  409d00:	62 f2 fd 48 19 2d 1e 	vbroadcastsd 0x6a1e(%rip),%zmm5        # 410728 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x108>
  409d07:	6a 00 00 
  409d0a:	62 f2 fd 48 19 35 1c 	vbroadcastsd 0x6a1c(%rip),%zmm6        # 410730 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x110>
  409d11:	6a 00 00 
  409d14:	62 72 fd 48 19 05 1a 	vbroadcastsd 0x6a1a(%rip),%zmm8        # 410738 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x118>
  409d1b:	6a 00 00 
  409d1e:	62 72 fd 48 19 0d 18 	vbroadcastsd 0x6a18(%rip),%zmm9        # 410740 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x120>
  409d25:	6a 00 00 
  409d28:	62 72 fd 48 19 15 16 	vbroadcastsd 0x6a16(%rip),%zmm10        # 410748 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x128>
  409d2f:	6a 00 00 
  409d32:	62 72 fd 48 19 1d 14 	vbroadcastsd 0x6a14(%rip),%zmm11        # 410750 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x130>
  409d39:	6a 00 00 
  409d3c:	62 72 fd 48 19 25 ba 	vbroadcastsd 0x69ba(%rip),%zmm12        # 410700 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  409d43:	69 00 00 
  409d46:	62 72 fd 48 19 2d a8 	vbroadcastsd 0x69a8(%rip),%zmm13        # 4106f8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xd8>
  409d4d:	69 00 00 
  409d50:	62 f2 fd 48 19 15 fe 	vbroadcastsd 0x69fe(%rip),%zmm2        # 410758 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x138>
  409d57:	69 00 00 
  409d5a:	62 f1 fd 48 28 f9    	vmovapd %zmm1,%zmm7
  409d60:	62 f2 ed 48 98 f9    	vfmadd132pd %zmm1,%zmm2,%zmm7
  409d66:	62 72 ed 48 98 e9    	vfmadd132pd %zmm1,%zmm2,%zmm13
  409d6c:	62 72 ed 48 98 e1    	vfmadd132pd %zmm1,%zmm2,%zmm12
  409d72:	62 72 ed 48 98 d9    	vfmadd132pd %zmm1,%zmm2,%zmm11
  409d78:	62 72 ed 48 98 d1    	vfmadd132pd %zmm1,%zmm2,%zmm10
  409d7e:	62 72 ed 48 98 c9    	vfmadd132pd %zmm1,%zmm2,%zmm9
  409d84:	62 72 ed 48 98 c1    	vfmadd132pd %zmm1,%zmm2,%zmm8
  409d8a:	62 f2 ed 48 98 f1    	vfmadd132pd %zmm1,%zmm2,%zmm6
  409d90:	62 f2 ed 48 98 e9    	vfmadd132pd %zmm1,%zmm2,%zmm5
  409d96:	62 f2 ed 48 98 e1    	vfmadd132pd %zmm1,%zmm2,%zmm4
  409d9c:	62 f2 ed 48 98 d9    	vfmadd132pd %zmm1,%zmm2,%zmm3
  409da2:	62 f2 ed 48 98 c1    	vfmadd132pd %zmm1,%zmm2,%zmm0
  409da8:	ff c8                	dec    %eax
  409daa:	75 b4                	jne    409d60 <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x3300>
  409dac:	62 f3 fd 48 1b fa 01 	vextractf64x4 $0x1,%zmm7,%ymm2
  409db3:	c5 ed 58 d7          	vaddpd %ymm7,%ymm2,%ymm2
  409db7:	62 73 fd 48 1b ef 01 	vextractf64x4 $0x1,%zmm13,%ymm7
  409dbe:	c4 c1 45 58 fd       	vaddpd %ymm13,%ymm7,%ymm7
  409dc3:	62 f3 fd 28 19 d1 01 	vextractf64x2 $0x1,%ymm2,%xmm1
  409dca:	c5 f1 58 ca          	vaddpd %xmm2,%xmm1,%xmm1
  409dce:	45 31 ed             	xor    %r13d,%r13d
  409dd1:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  409dd5:	c5 f3 58 15 43 6a 00 	vaddsd 0x6a43(%rip),%xmm1,%xmm2        # 410820 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x200>
  409ddc:	00 
  409ddd:	62 f3 fd 28 19 f9 01 	vextractf64x2 $0x1,%ymm7,%xmm1
  409de4:	c5 f1 58 cf          	vaddpd %xmm7,%xmm1,%xmm1
  409de8:	62 73 fd 48 1b e7 01 	vextractf64x4 $0x1,%zmm12,%ymm7
  409def:	c4 c1 45 58 fc       	vaddpd %ymm12,%ymm7,%ymm7
  409df4:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  409df8:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  409dfc:	62 f3 fd 28 19 f9 01 	vextractf64x2 $0x1,%ymm7,%xmm1
  409e03:	c5 f1 58 cf          	vaddpd %xmm7,%xmm1,%xmm1
  409e07:	62 73 fd 48 1b df 01 	vextractf64x4 $0x1,%zmm11,%ymm7
  409e0e:	c4 c1 45 58 fb       	vaddpd %ymm11,%ymm7,%ymm7
  409e13:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  409e17:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  409e1b:	62 f3 fd 28 19 f9 01 	vextractf64x2 $0x1,%ymm7,%xmm1
  409e22:	c5 f1 58 cf          	vaddpd %xmm7,%xmm1,%xmm1
  409e26:	62 73 fd 48 1b d7 01 	vextractf64x4 $0x1,%zmm10,%ymm7
  409e2d:	c4 c1 45 58 fa       	vaddpd %ymm10,%ymm7,%ymm7
  409e32:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  409e36:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  409e3a:	62 f3 fd 28 19 f9 01 	vextractf64x2 $0x1,%ymm7,%xmm1
  409e41:	c5 f1 58 cf          	vaddpd %xmm7,%xmm1,%xmm1
  409e45:	62 73 fd 48 1b cf 01 	vextractf64x4 $0x1,%zmm9,%ymm7
  409e4c:	c4 c1 45 58 f9       	vaddpd %ymm9,%ymm7,%ymm7
  409e51:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  409e55:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  409e59:	62 f3 fd 28 19 f9 01 	vextractf64x2 $0x1,%ymm7,%xmm1
  409e60:	c5 f1 58 cf          	vaddpd %xmm7,%xmm1,%xmm1
  409e64:	62 73 fd 48 1b c7 01 	vextractf64x4 $0x1,%zmm8,%ymm7
  409e6b:	c4 c1 45 58 f8       	vaddpd %ymm8,%ymm7,%ymm7
  409e70:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  409e74:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  409e78:	62 f3 fd 28 19 f9 01 	vextractf64x2 $0x1,%ymm7,%xmm1
  409e7f:	c5 f1 58 cf          	vaddpd %xmm7,%xmm1,%xmm1
  409e83:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  409e87:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  409e8b:	62 f3 fd 48 1b f1 01 	vextractf64x4 $0x1,%zmm6,%ymm1
  409e92:	c5 f5 58 f6          	vaddpd %ymm6,%ymm1,%ymm6
  409e96:	62 f3 fd 28 19 f1 01 	vextractf64x2 $0x1,%ymm6,%xmm1
  409e9d:	c5 f1 58 ce          	vaddpd %xmm6,%xmm1,%xmm1
  409ea1:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  409ea5:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  409ea9:	62 f3 fd 48 1b e9 01 	vextractf64x4 $0x1,%zmm5,%ymm1
  409eb0:	c5 f5 58 ed          	vaddpd %ymm5,%ymm1,%ymm5
  409eb4:	62 f3 fd 28 19 e9 01 	vextractf64x2 $0x1,%ymm5,%xmm1
  409ebb:	c5 f1 58 cd          	vaddpd %xmm5,%xmm1,%xmm1
  409ebf:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  409ec3:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  409ec7:	62 f3 fd 48 1b e1 01 	vextractf64x4 $0x1,%zmm4,%ymm1
  409ece:	c5 f5 58 e4          	vaddpd %ymm4,%ymm1,%ymm4
  409ed2:	62 f3 fd 28 19 e1 01 	vextractf64x2 $0x1,%ymm4,%xmm1
  409ed9:	c5 f1 58 cc          	vaddpd %xmm4,%xmm1,%xmm1
  409edd:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  409ee1:	c5 f3 58 d2          	vaddsd %xmm2,%xmm1,%xmm2
  409ee5:	62 f3 fd 48 1b d9 01 	vextractf64x4 $0x1,%zmm3,%ymm1
  409eec:	c5 f5 58 db          	vaddpd %ymm3,%ymm1,%ymm3
  409ef0:	62 f3 fd 28 19 d9 01 	vextractf64x2 $0x1,%ymm3,%xmm1
  409ef7:	c5 f1 58 cb          	vaddpd %xmm3,%xmm1,%xmm1
  409efb:	c5 f1 7c c9          	vhaddpd %xmm1,%xmm1,%xmm1
  409eff:	c5 f3 58 ca          	vaddsd %xmm2,%xmm1,%xmm1
  409f03:	62 f3 fd 48 1b c2 01 	vextractf64x4 $0x1,%zmm0,%ymm2
  409f0a:	c5 fd 58 c2          	vaddpd %ymm2,%ymm0,%ymm0
  409f0e:	62 f3 fd 28 19 c2 01 	vextractf64x2 $0x1,%ymm0,%xmm2
  409f15:	c5 f9 58 c2          	vaddpd %xmm2,%xmm0,%xmm0
  409f19:	c5 f9 7c c0          	vhaddpd %xmm0,%xmm0,%xmm0
  409f1d:	c5 fb 58 f1          	vaddsd %xmm1,%xmm0,%xmm6
  409f21:	c4 e1 f9 7e f3       	vmovq  %xmm6,%rbx
  409f26:	c5 f8 77             	vzeroupper 
  409f29:	e9 91 cb ff ff       	jmpq   406abf <_ZZ4mainENKUlmE_clEm._omp_fn.5+0x5f>
  409f2e:	66 90                	xchg   %ax,%ax

0000000000409f30 <_ZZ4mainENKUlmE_clEm._omp_fn.1>:
  409f30:	55                   	push   %rbp
  409f31:	48 89 e5             	mov    %rsp,%rbp
  409f34:	41 55                	push   %r13
  409f36:	4c 8b 2f             	mov    (%rdi),%r13
  409f39:	41 54                	push   %r12
  409f3b:	53                   	push   %rbx
  409f3c:	49 8b 45 20          	mov    0x20(%r13),%rax
  409f40:	48 83 e4 c0          	and    $0xffffffffffffffc0,%rsp
  409f44:	48 8b 18             	mov    (%rax),%rbx
  409f47:	48 85 db             	test   %rbx,%rbx
  409f4a:	74 7a                	je     409fc6 <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x96>
  409f4c:	e8 5f 95 ff ff       	callq  4034b0 <omp_get_num_threads@plt>
  409f51:	4c 63 e0             	movslq %eax,%r12
  409f54:	e8 a7 94 ff ff       	callq  403400 <omp_get_thread_num@plt>
  409f59:	48 63 c8             	movslq %eax,%rcx
  409f5c:	48 8d 43 07          	lea    0x7(%rbx),%rax
  409f60:	48 c1 e8 03          	shr    $0x3,%rax
  409f64:	31 d2                	xor    %edx,%edx
  409f66:	49 f7 f4             	div    %r12
  409f69:	48 39 d1             	cmp    %rdx,%rcx
  409f6c:	72 6a                	jb     409fd8 <_ZZ4mainENKUlmE_clEm._omp_fn.1+0xa8>
  409f6e:	48 0f af c8          	imul   %rax,%rcx
  409f72:	48 01 ca             	add    %rcx,%rdx
  409f75:	48 01 d0             	add    %rdx,%rax
  409f78:	48 39 c2             	cmp    %rax,%rdx
  409f7b:	73 49                	jae    409fc6 <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x96>
  409f7d:	62 f2 fd 48 19 0d 79 	vbroadcastsd 0x6779(%rip),%zmm1        # 410700 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xe0>
  409f84:	67 00 00 
  409f87:	48 c1 e2 03          	shl    $0x3,%rdx
  409f8b:	48 c1 e0 03          	shl    $0x3,%rax
  409f8f:	90                   	nop
  409f90:	49 8b 4d 38          	mov    0x38(%r13),%rcx
  409f94:	48 8b 31             	mov    (%rcx),%rsi
  409f97:	49 8b 4d 30          	mov    0x30(%r13),%rcx
  409f9b:	62 f1 fd 48 28 04 d6 	vmovapd (%rsi,%rdx,8),%zmm0
  409fa2:	48 8b 09             	mov    (%rcx),%rcx
  409fa5:	62 f2 f5 48 a8 04 d1 	vfmadd213pd (%rcx,%rdx,8),%zmm1,%zmm0
  409fac:	49 8b 4d 28          	mov    0x28(%r13),%rcx
  409fb0:	48 8b 09             	mov    (%rcx),%rcx
  409fb3:	62 f1 fd 48 2b 04 d1 	vmovntpd %zmm0,(%rcx,%rdx,8)
  409fba:	48 83 c2 08          	add    $0x8,%rdx
  409fbe:	48 39 d0             	cmp    %rdx,%rax
  409fc1:	77 cd                	ja     409f90 <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x60>
  409fc3:	c5 f8 77             	vzeroupper 
  409fc6:	0f ae f8             	sfence 
  409fc9:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  409fcd:	5b                   	pop    %rbx
  409fce:	41 5c                	pop    %r12
  409fd0:	41 5d                	pop    %r13
  409fd2:	5d                   	pop    %rbp
  409fd3:	c3                   	retq   
  409fd4:	0f 1f 40 00          	nopl   0x0(%rax)
  409fd8:	48 ff c0             	inc    %rax
  409fdb:	31 d2                	xor    %edx,%edx
  409fdd:	eb 8f                	jmp    409f6e <_ZZ4mainENKUlmE_clEm._omp_fn.1+0x3e>
  409fdf:	90                   	nop

0000000000409fe0 <_ZZ4mainENKUlmE_clEm._omp_fn.3>:
  409fe0:	55                   	push   %rbp
  409fe1:	48 89 e5             	mov    %rsp,%rbp
  409fe4:	41 55                	push   %r13
  409fe6:	4c 8b 2f             	mov    (%rdi),%r13
  409fe9:	41 54                	push   %r12
  409feb:	53                   	push   %rbx
  409fec:	49 8b 45 20          	mov    0x20(%r13),%rax
  409ff0:	48 83 e4 c0          	and    $0xffffffffffffffc0,%rsp
  409ff4:	48 8b 18             	mov    (%rax),%rbx
  409ff7:	48 85 db             	test   %rbx,%rbx
  409ffa:	74 64                	je     40a060 <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x80>
  409ffc:	e8 af 94 ff ff       	callq  4034b0 <omp_get_num_threads@plt>
  40a001:	4c 63 e0             	movslq %eax,%r12
  40a004:	e8 f7 93 ff ff       	callq  403400 <omp_get_thread_num@plt>
  40a009:	48 63 c8             	movslq %eax,%rcx
  40a00c:	48 8d 43 07          	lea    0x7(%rbx),%rax
  40a010:	48 c1 e8 03          	shr    $0x3,%rax
  40a014:	31 d2                	xor    %edx,%edx
  40a016:	49 f7 f4             	div    %r12
  40a019:	48 39 d1             	cmp    %rdx,%rcx
  40a01c:	72 52                	jb     40a070 <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x90>
  40a01e:	48 0f af c8          	imul   %rax,%rcx
  40a022:	48 01 ca             	add    %rcx,%rdx
  40a025:	48 01 d0             	add    %rdx,%rax
  40a028:	48 39 c2             	cmp    %rax,%rdx
  40a02b:	73 33                	jae    40a060 <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x80>
  40a02d:	48 c1 e2 03          	shl    $0x3,%rdx
  40a031:	48 c1 e0 03          	shl    $0x3,%rax
  40a035:	0f 1f 00             	nopl   (%rax)
  40a038:	49 8b 75 30          	mov    0x30(%r13),%rsi
  40a03c:	49 8b 4d 28          	mov    0x28(%r13),%rcx
  40a040:	48 8b 36             	mov    (%rsi),%rsi
  40a043:	48 8b 09             	mov    (%rcx),%rcx
  40a046:	62 f1 fd 48 28 04 d6 	vmovapd (%rsi,%rdx,8),%zmm0
  40a04d:	62 f1 fd 48 2b 04 d1 	vmovntpd %zmm0,(%rcx,%rdx,8)
  40a054:	48 83 c2 08          	add    $0x8,%rdx
  40a058:	48 39 d0             	cmp    %rdx,%rax
  40a05b:	77 db                	ja     40a038 <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x58>
  40a05d:	c5 f8 77             	vzeroupper 
  40a060:	0f ae f8             	sfence 
  40a063:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40a067:	5b                   	pop    %rbx
  40a068:	41 5c                	pop    %r12
  40a06a:	41 5d                	pop    %r13
  40a06c:	5d                   	pop    %rbp
  40a06d:	c3                   	retq   
  40a06e:	66 90                	xchg   %ax,%ax
  40a070:	48 ff c0             	inc    %rax
  40a073:	31 d2                	xor    %edx,%edx
  40a075:	eb a7                	jmp    40a01e <_ZZ4mainENKUlmE_clEm._omp_fn.3+0x3e>
  40a077:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40a07e:	00 00 

000000000040a080 <_Z11sweep_blockILi12EEvPKdPdmi._omp_fn.0>:
  40a080:	55                   	push   %rbp
  40a081:	48 89 e5             	mov    %rsp,%rbp
  40a084:	41 55                	push   %r13
  40a086:	41 54                	push   %r12
  40a088:	53                   	push   %rbx
  40a089:	48 8b 5f 10          	mov    0x10(%rdi),%rbx
  40a08d:	48 83 e4 c0          	and    $0xffffffffffffffc0,%rsp
  40a091:	48 85 db             	test   %rbx,%rbx
  40a094:	0f 84 a5 01 00 00    	je     40a23f <_Z11sweep_blockILi12EEvPKdPdmi._omp_fn.0+0x1bf>
  40a09a:	49 89 fd             	mov    %rdi,%r13
  40a09d:	e8 0e 94 ff ff       	callq  4034b0 <omp_get_num_threads@plt>
  40a0a2:	4c 63 e0             	movslq %eax,%r12
  40a0a5:	e8 56 93 ff ff       	callq  403400 <omp_get_thread_num@plt>
  40a0aa:	48 63 c8             	movslq %eax,%rcx
  40a0ad:	48 ba ab aa aa aa aa 	movabs $0xaaaaaaaaaaaaaaab,%rdx
  40a0b4:	aa aa aa 
  40a0b7:	48 8d 43 5f          	lea    0x5f(%rbx),%rax
  40a0bb:	48 f7 e2             	mul    %rdx
  40a0be:	48 89 d0             	mov    %rdx,%rax
  40a0c1:	48 c1 e8 06          	shr    $0x6,%rax
  40a0c5:	31 d2                	xor    %edx,%edx
  40a0c7:	49 f7 f4             	div    %r12
  40a0ca:	48 39 d1             	cmp    %rdx,%rcx
  40a0cd:	0f 82 77 01 00 00    	jb     40a24a <_Z11sweep_blockILi12EEvPKdPdmi._omp_fn.0+0x1ca>
  40a0d3:	48 0f af c8          	imul   %rax,%rcx
  40a0d7:	48 01 ca             	add    %rcx,%rdx
  40a0da:	48 01 d0             	add    %rdx,%rax
  40a0dd:	48 39 c2             	cmp    %rax,%rdx
  40a0e0:	0f 83 59 01 00 00    	jae    40a23f <_Z11sweep_blockILi12EEvPKdPdmi._omp_fn.0+0x1bf>
  40a0e6:	48 8d 14 52          	lea    (%rdx,%rdx,2),%rdx
  40a0ea:	49 8b 4d 00          	mov    0x0(%r13),%rcx
  40a0ee:	48 89 d7             	mov    %rdx,%rdi
  40a0f1:	4c 8d 04 40          	lea    (%rax,%rax,2),%r8
  40a0f5:	48 c1 e2 08          	shl    $0x8,%rdx
  40a0f9:	41 8b 75 18          	mov    0x18(%r13),%esi
  40a0fd:	62 f2 fd 48 19 0d 59 	vbroadcastsd 0x6659(%rip),%zmm1        # 410760 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x140>
  40a104:	66 00 00 
  40a107:	62 f2 fd 48 19 05 47 	vbroadcastsd 0x6647(%rip),%zmm0        # 410758 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x138>
  40a10e:	66 00 00 
  40a111:	48 01 d1             	add    %rdx,%rcx
  40a114:	48 c1 e7 05          	shl    $0x5,%rdi
  40a118:	49 c1 e0 05          	shl    $0x5,%r8
  40a11c:	49 03 55 08          	add    0x8(%r13),%rdx
  40a120:	62 71 fd 48 28 29    	vmovapd (%rcx),%zmm13
  40a126:	62 71 fd 48 28 61 01 	vmovapd 0x40(%rcx),%zmm12
  40a12d:	62 71 fd 48 28 59 02 	vmovapd 0x80(%rcx),%zmm11
  40a134:	62 71 fd 48 28 51 03 	vmovapd 0xc0(%rcx),%zmm10
  40a13b:	62 71 fd 48 28 49 04 	vmovapd 0x100(%rcx),%zmm9
  40a142:	62 71 fd 48 28 41 05 	vmovapd 0x140(%rcx),%zmm8
  40a149:	62 f1 fd 48 28 79 06 	vmovapd 0x180(%rcx),%zmm7
  40a150:	62 f1 fd 48 28 71 07 	vmovapd 0x1c0(%rcx),%zmm6
  40a157:	62 f1 fd 48 28 69 08 	vmovapd 0x200(%rcx),%zmm5
  40a15e:	62 f1 fd 48 28 61 09 	vmovapd 0x240(%rcx),%zmm4
  40a165:	62 f1 fd 48 28 59 0a 	vmovapd 0x280(%rcx),%zmm3
  40a16c:	62 f1 fd 48 28 51 0b 	vmovapd 0x2c0(%rcx),%zmm2
  40a173:	85 f6                	test   %esi,%esi
  40a175:	7e 57                	jle    40a1ce <_Z11sweep_blockILi12EEvPKdPdmi._omp_fn.0+0x14e>
  40a177:	31 c0                	xor    %eax,%eax
  40a179:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40a180:	ff c0                	inc    %eax
  40a182:	62 72 fd 48 98 e9    	vfmadd132pd %zmm1,%zmm0,%zmm13
  40a188:	62 72 fd 48 98 e1    	vfmadd132pd %zmm1,%zmm0,%zmm12
  40a18e:	62 72 fd 48 98 d9    	vfmadd132pd %zmm1,%zmm0,%zmm11
  40a194:	62 72 fd 48 98 d1    	vfmadd132pd %zmm1,%zmm0,%zmm10
  40a19a:	62 72 fd 48 98 c9    	vfmadd132pd %zmm1,%zmm0,%zmm9
  40a1a0:	62 72 fd 48 98 c1    	vfmadd132pd %zmm1,%zmm0,%zmm8
  40a1a6:	62 f2 fd 48 98 f9    	vfmadd132pd %zmm1,%zmm0,%zmm7
  40a1ac:	62 f2 fd 48 98 f1    	vfmadd132pd %zmm1,%zmm0,%zmm6
  40a1b2:	62 f2 fd 48 98 e9    	vfmadd132pd %zmm1,%zmm0,%zmm5
  40a1b8:	62 f2 fd 48 98 e1    	vfmadd132pd %zmm1,%zmm0,%zmm4
  40a1be:	62 f2 fd 48 98 d9    	vfmadd132pd %zmm1,%zmm0,%zmm3
  40a1c4:	62 f2 fd 48 98 d1    	vfmadd132pd %zmm1,%zmm0,%zmm2
  40a1ca:	39 c6                	cmp    %eax,%esi
  40a1cc:	75 b2                	jne    40a180 <_Z11sweep_blockILi12EEvPKdPdmi._omp_fn.0+0x100>
  40a1ce:	48 83 c7 60          	add    $0x60,%rdi
  40a1d2:	62 71 fd 48 29 2a    	vmovapd %zmm13,(%rdx)
  40a1d8:	62 71 fd 48 29 62 01 	vmovapd %zmm12,0x40(%rdx)
  40a1df:	62 71 fd 48 29 5a 02 	vmovapd %zmm11,0x80(%rdx)
  40a1e6:	62 71 fd 48 29 52 03 	vmovapd %zmm10,0xc0(%rdx)
  40a1ed:	62 71 fd 48 29 4a 04 	vmovapd %zmm9,0x100(%rdx)
  40a1f4:	62 71 fd 48 29 42 05 	vmovapd %zmm8,0x140(%rdx)
  40a1fb:	62 f1 fd 48 29 7a 06 	vmovapd %zmm7,0x180(%rdx)
  40a202:	62 f1 fd 48 29 72 07 	vmovapd %zmm6,0x1c0(%rdx)
  40a209:	62 f1 fd 48 29 6a 08 	vmovapd %zmm5,0x200(%rdx)
  40a210:	62 f1 fd 48 29 62 09 	vmovapd %zmm4,0x240(%rdx)
  40a217:	62 f1 fd 48 29 5a 0a 	vmovapd %zmm3,0x280(%rdx)
  40a21e:	62 f1 fd 48 29 52 0b 	vmovapd %zmm2,0x2c0(%rdx)
  40a225:	48 81 c1 00 03 00 00 	add    $0x300,%rcx
  40a22c:	48 81 c2 00 03 00 00 	add    $0x300,%rdx
  40a233:	49 39 f8             	cmp    %rdi,%r8
  40a236:	0f 87 e4 fe ff ff    	ja     40a120 <_Z11sweep_blockILi12EEvPKdPdmi._omp_fn.0+0xa0>
  40a23c:	c5 f8 77             	vzeroupper 
  40a23f:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40a243:	5b                   	pop    %rbx
  40a244:	41 5c                	pop    %r12
  40a246:	41 5d                	pop    %r13
  40a248:	5d                   	pop    %rbp
  40a249:	c3                   	retq   
  40a24a:	48 ff c0             	inc    %rax
  40a24d:	31 d2                	xor    %edx,%edx
  40a24f:	e9 7f fe ff ff       	jmpq   40a0d3 <_Z11sweep_blockILi12EEvPKdPdmi._omp_fn.0+0x53>
  40a254:	66 66 2e 0f 1f 84 00 	data16 nopw %cs:0x0(%rax,%rax,1)
  40a25b:	00 00 00 00 
  40a25f:	90                   	nop

000000000040a260 <_Z11sweep_blockILi16EEvPKdPdmi._omp_fn.0>:
  40a260:	55                   	push   %rbp
  40a261:	48 89 e5             	mov    %rsp,%rbp
  40a264:	41 55                	push   %r13
  40a266:	41 54                	push   %r12
  40a268:	53                   	push   %rbx
  40a269:	48 8b 5f 10          	mov    0x10(%rdi),%rbx
  40a26d:	48 83 e4 c0          	and    $0xffffffffffffffc0,%rsp
  40a271:	48 85 db             	test   %rbx,%rbx
  40a274:	0f 84 e1 01 00 00    	je     40a45b <_Z11sweep_blockILi16EEvPKdPdmi._omp_fn.0+0x1fb>
  40a27a:	49 89 fc             	mov    %rdi,%r12
  40a27d:	e8 2e 92 ff ff       	callq  4034b0 <omp_get_num_threads@plt>
  40a282:	41 89 c5             	mov    %eax,%r13d
  40a285:	e8 76 91 ff ff       	callq  403400 <omp_get_thread_num@plt>
  40a28a:	48 63 c8             	movslq %eax,%rcx
  40a28d:	48 8d 43 7f          	lea    0x7f(%rbx),%rax
  40a291:	48 c1 e8 07          	shr    $0x7,%rax
  40a295:	49 63 f5             	movslq %r13d,%rsi
  40a298:	31 d2                	xor    %edx,%edx
  40a29a:	48 f7 f6             	div    %rsi
  40a29d:	48 39 d1             	cmp    %rdx,%rcx
  40a2a0:	0f 82 c0 01 00 00    	jb     40a466 <_Z11sweep_blockILi16EEvPKdPdmi._omp_fn.0+0x206>
  40a2a6:	48 0f af c8          	imul   %rax,%rcx
  40a2aa:	48 01 ca             	add    %rcx,%rdx
  40a2ad:	48 01 d0             	add    %rdx,%rax
  40a2b0:	48 39 c2             	cmp    %rax,%rdx
  40a2b3:	0f 83 a2 01 00 00    	jae    40a45b <_Z11sweep_blockILi16EEvPKdPdmi._omp_fn.0+0x1fb>
  40a2b9:	49 8b 0c 24          	mov    (%r12),%rcx
  40a2bd:	49 89 d0             	mov    %rdx,%r8
  40a2c0:	48 c1 e0 07          	shl    $0x7,%rax
  40a2c4:	48 c1 e2 0a          	shl    $0xa,%rdx
  40a2c8:	41 8b 74 24 18       	mov    0x18(%r12),%esi
  40a2cd:	62 f2 fd 48 19 0d 89 	vbroadcastsd 0x6489(%rip),%zmm1        # 410760 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x140>
  40a2d4:	64 00 00 
  40a2d7:	62 f2 fd 48 19 05 77 	vbroadcastsd 0x6477(%rip),%zmm0        # 410758 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x138>
  40a2de:	64 00 00 
  40a2e1:	48 01 d1             	add    %rdx,%rcx
  40a2e4:	49 c1 e0 07          	shl    $0x7,%r8
  40a2e8:	48 89 c7             	mov    %rax,%rdi
  40a2eb:	49 03 54 24 08       	add    0x8(%r12),%rdx
  40a2f0:	62 e1 fd 48 28 09    	vmovapd (%rcx),%zmm17
  40a2f6:	62 e1 fd 48 28 41 01 	vmovapd 0x40(%rcx),%zmm16
  40a2fd:	62 71 fd 48 28 79 02 	vmovapd 0x80(%rcx),%zmm15
  40a304:	62 71 fd 48 28 71 03 	vmovapd 0xc0(%rcx),%zmm14
  40a30b:	62 71 fd 48 28 69 04 	vmovapd 0x100(%rcx),%zmm13
  40a312:	62 71 fd 48 28 61 05 	vmovapd 0x140(%rcx),%zmm12
  40a319:	62 71 fd 48 28 59 06 	vmovapd 0x180(%rcx),%zmm11
  40a320:	62 71 fd 48 28 51 07 	vmovapd 0x1c0(%rcx),%zmm10
  40a327:	62 71 fd 48 28 49 08 	vmovapd 0x200(%rcx),%zmm9
  40a32e:	62 71 fd 48 28 41 09 	vmovapd 0x240(%rcx),%zmm8
  40a335:	62 f1 fd 48 28 79 0a 	vmovapd 0x280(%rcx),%zmm7
  40a33c:	62 f1 fd 48 28 71 0b 	vmovapd 0x2c0(%rcx),%zmm6
  40a343:	62 f1 fd 48 28 69 0c 	vmovapd 0x300(%rcx),%zmm5
  40a34a:	62 f1 fd 48 28 61 0d 	vmovapd 0x340(%rcx),%zmm4
  40a351:	62 f1 fd 48 28 59 0e 	vmovapd 0x380(%rcx),%zmm3
  40a358:	62 f1 fd 48 28 51 0f 	vmovapd 0x3c0(%rcx),%zmm2
  40a35f:	85 f6                	test   %esi,%esi
  40a361:	7e 6b                	jle    40a3ce <_Z11sweep_blockILi16EEvPKdPdmi._omp_fn.0+0x16e>
  40a363:	31 c0                	xor    %eax,%eax
  40a365:	0f 1f 00             	nopl   (%rax)
  40a368:	ff c0                	inc    %eax
  40a36a:	62 e2 fd 48 98 c9    	vfmadd132pd %zmm1,%zmm0,%zmm17
  40a370:	62 e2 fd 48 98 c1    	vfmadd132pd %zmm1,%zmm0,%zmm16
  40a376:	62 72 fd 48 98 f9    	vfmadd132pd %zmm1,%zmm0,%zmm15
  40a37c:	62 72 fd 48 98 f1    	vfmadd132pd %zmm1,%zmm0,%zmm14
  40a382:	62 72 fd 48 98 e9    	vfmadd132pd %zmm1,%zmm0,%zmm13
  40a388:	62 72 fd 48 98 e1    	vfmadd132pd %zmm1,%zmm0,%zmm12
  40a38e:	62 72 fd 48 98 d9    	vfmadd132pd %zmm1,%zmm0,%zmm11
  40a394:	62 72 fd 48 98 d1    	vfmadd132pd %zmm1,%zmm0,%zmm10
  40a39a:	62 72 fd 48 98 c9    	vfmadd132pd %zmm1,%zmm0,%zmm9
  40a3a0:	62 72 fd 48 98 c1    	vfmadd132pd %zmm1,%zmm0,%zmm8
  40a3a6:	62 f2 fd 48 98 f9    	vfmadd132pd %zmm1,%zmm0,%zmm7
  40a3ac:	62 f2 fd 48 98 f1    	vfmadd132pd %zmm1,%zmm0,%zmm6
  40a3b2:	62 f2 fd 48 98 e9    	vfmadd132pd %zmm1,%zmm0,%zmm5
  40a3b8:	62 f2 fd 48 98 e1    	vfmadd132pd %zmm1,%zmm0,%zmm4
  40a3be:	62 f2 fd 48 98 d9    	vfmadd132pd %zmm1,%zmm0,%zmm3
  40a3c4:	62 f2 fd 48 98 d1    	vfmadd132pd %zmm1,%zmm0,%zmm2
  40a3ca:	39 c6                	cmp    %eax,%esi
  40a3cc:	75 9a                	jne    40a368 <_Z11sweep_blockILi16EEvPKdPdmi._omp_fn.0+0x108>
  40a3ce:	49 83 e8 80          	sub    $0xffffffffffffff80,%r8
  40a3d2:	62 e1 fd 48 29 0a    	vmovapd %zmm17,(%rdx)
  40a3d8:	62 e1 fd 48 29 42 01 	vmovapd %zmm16,0x40(%rdx)
  40a3df:	62 71 fd 48 29 7a 02 	vmovapd %zmm15,0x80(%rdx)
  40a3e6:	62 71 fd 48 29 72 03 	vmovapd %zmm14,0xc0(%rdx)
  40a3ed:	62 71 fd 48 29 6a 04 	vmovapd %zmm13,0x100(%rdx)
  40a3f4:	62 71 fd 48 29 62 05 	vmovapd %zmm12,0x140(%rdx)
  40a3fb:	62 71 fd 48 29 5a 06 	vmovapd %zmm11,0x180(%rdx)
  40a402:	62 71 fd 48 29 52 07 	vmovapd %zmm10,0x1c0(%rdx)
  40a409:	62 71 fd 48 29 4a 08 	vmovapd %zmm9,0x200(%rdx)
  40a410:	62 71 fd 48 29 42 09 	vmovapd %zmm8,0x240(%rdx)
  40a417:	62 f1 fd 48 29 7a 0a 	vmovapd %zmm7,0x280(%rdx)
  40a41e:	62 f1 fd 48 29 72 0b 	vmovapd %zmm6,0x2c0(%rdx)
  40a425:	62 f1 fd 48 29 6a 0c 	vmovapd %zmm5,0x300(%rdx)
  40a42c:	62 f1 fd 48 29 62 0d 	vmovapd %zmm4,0x340(%rdx)
  40a433:	62 f1 fd 48 29 5a 0e 	vmovapd %zmm3,0x380(%rdx)
  40a43a:	62 f1 fd 48 29 52 0f 	vmovapd %zmm2,0x3c0(%rdx)
  40a441:	48 81 c1 00 04 00 00 	add    $0x400,%rcx
  40a448:	48 81 c2 00 04 00 00 	add    $0x400,%rdx
  40a44f:	4c 39 c7             	cmp    %r8,%rdi
  40a452:	0f 87 98 fe ff ff    	ja     40a2f0 <_Z11sweep_blockILi16EEvPKdPdmi._omp_fn.0+0x90>
  40a458:	c5 f8 77             	vzeroupper 
  40a45b:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40a45f:	5b                   	pop    %rbx
  40a460:	41 5c                	pop    %r12
  40a462:	41 5d                	pop    %r13
  40a464:	5d                   	pop    %rbp
  40a465:	c3                   	retq   
  40a466:	48 ff c0             	inc    %rax
  40a469:	31 d2                	xor    %edx,%edx
  40a46b:	e9 36 fe ff ff       	jmpq   40a2a6 <_Z11sweep_blockILi16EEvPKdPdmi._omp_fn.0+0x46>

000000000040a470 <_Z11sweep_blockILi8EEvPKdPdmi._omp_fn.0>:
  40a470:	55                   	push   %rbp
  40a471:	48 89 e5             	mov    %rsp,%rbp
  40a474:	41 55                	push   %r13
  40a476:	41 54                	push   %r12
  40a478:	53                   	push   %rbx
  40a479:	48 8b 5f 10          	mov    0x10(%rdi),%rbx
  40a47d:	48 83 e4 c0          	and    $0xffffffffffffffc0,%rsp
  40a481:	48 85 db             	test   %rbx,%rbx
  40a484:	0f 84 41 01 00 00    	je     40a5cb <_Z11sweep_blockILi8EEvPKdPdmi._omp_fn.0+0x15b>
  40a48a:	49 89 fd             	mov    %rdi,%r13
  40a48d:	e8 1e 90 ff ff       	callq  4034b0 <omp_get_num_threads@plt>
  40a492:	4c 63 e0             	movslq %eax,%r12
  40a495:	e8 66 8f ff ff       	callq  403400 <omp_get_thread_num@plt>
  40a49a:	48 63 c8             	movslq %eax,%rcx
  40a49d:	48 8d 43 3f          	lea    0x3f(%rbx),%rax
  40a4a1:	48 c1 e8 06          	shr    $0x6,%rax
  40a4a5:	31 d2                	xor    %edx,%edx
  40a4a7:	49 f7 f4             	div    %r12
  40a4aa:	48 39 d1             	cmp    %rdx,%rcx
  40a4ad:	0f 82 23 01 00 00    	jb     40a5d6 <_Z11sweep_blockILi8EEvPKdPdmi._omp_fn.0+0x166>
  40a4b3:	48 0f af c8          	imul   %rax,%rcx
  40a4b7:	48 01 ca             	add    %rcx,%rdx
  40a4ba:	48 01 d0             	add    %rdx,%rax
  40a4bd:	48 39 c2             	cmp    %rax,%rdx
  40a4c0:	0f 83 05 01 00 00    	jae    40a5cb <_Z11sweep_blockILi8EEvPKdPdmi._omp_fn.0+0x15b>
  40a4c6:	49 8b 4d 00          	mov    0x0(%r13),%rcx
  40a4ca:	49 89 d0             	mov    %rdx,%r8
  40a4cd:	48 c1 e0 06          	shl    $0x6,%rax
  40a4d1:	48 c1 e2 09          	shl    $0x9,%rdx
  40a4d5:	41 8b 75 18          	mov    0x18(%r13),%esi
  40a4d9:	62 f2 fd 48 19 0d 7d 	vbroadcastsd 0x627d(%rip),%zmm1        # 410760 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x140>
  40a4e0:	62 00 00 
  40a4e3:	62 f2 fd 48 19 05 6b 	vbroadcastsd 0x626b(%rip),%zmm0        # 410758 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x138>
  40a4ea:	62 00 00 
  40a4ed:	48 01 d1             	add    %rdx,%rcx
  40a4f0:	49 c1 e0 06          	shl    $0x6,%r8
  40a4f4:	48 89 c7             	mov    %rax,%rdi
  40a4f7:	49 03 55 08          	add    0x8(%r13),%rdx
  40a4fb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40a500:	62 71 fd 48 28 09    	vmovapd (%rcx),%zmm9
  40a506:	62 71 fd 48 28 41 01 	vmovapd 0x40(%rcx),%zmm8
  40a50d:	62 f1 fd 48 28 79 02 	vmovapd 0x80(%rcx),%zmm7
  40a514:	62 f1 fd 48 28 71 03 	vmovapd 0xc0(%rcx),%zmm6
  40a51b:	62 f1 fd 48 28 69 04 	vmovapd 0x100(%rcx),%zmm5
  40a522:	62 f1 fd 48 28 61 05 	vmovapd 0x140(%rcx),%zmm4
  40a529:	62 f1 fd 48 28 59 06 	vmovapd 0x180(%rcx),%zmm3
  40a530:	62 f1 fd 48 28 51 07 	vmovapd 0x1c0(%rcx),%zmm2
  40a537:	85 f6                	test   %esi,%esi
  40a539:	7e 3b                	jle    40a576 <_Z11sweep_blockILi8EEvPKdPdmi._omp_fn.0+0x106>
  40a53b:	31 c0                	xor    %eax,%eax
  40a53d:	0f 1f 00             	nopl   (%rax)
  40a540:	ff c0                	inc    %eax
  40a542:	62 72 fd 48 98 c9    	vfmadd132pd %zmm1,%zmm0,%zmm9
  40a548:	62 72 fd 48 98 c1    	vfmadd132pd %zmm1,%zmm0,%zmm8
  40a54e:	62 f2 fd 48 98 f9    	vfmadd132pd %zmm1,%zmm0,%zmm7
  40a554:	62 f2 fd 48 98 f1    	vfmadd132pd %zmm1,%zmm0,%zmm6
  40a55a:	62 f2 fd 48 98 e9    	vfmadd132pd %zmm1,%zmm0,%zmm5
  40a560:	62 f2 fd 48 98 e1    	vfmadd132pd %zmm1,%zmm0,%zmm4
  40a566:	62 f2 fd 48 98 d9    	vfmadd132pd %zmm1,%zmm0,%zmm3
  40a56c:	62 f2 fd 48 98 d1    	vfmadd132pd %zmm1,%zmm0,%zmm2
  40a572:	39 c6                	cmp    %eax,%esi
  40a574:	75 ca                	jne    40a540 <_Z11sweep_blockILi8EEvPKdPdmi._omp_fn.0+0xd0>
  40a576:	49 83 c0 40          	add    $0x40,%r8
  40a57a:	62 71 fd 48 29 0a    	vmovapd %zmm9,(%rdx)
  40a580:	62 71 fd 48 29 42 01 	vmovapd %zmm8,0x40(%rdx)
  40a587:	62 f1 fd 48 29 7a 02 	vmovapd %zmm7,0x80(%rdx)
  40a58e:	62 f1 fd 48 29 72 03 	vmovapd %zmm6,0xc0(%rdx)
  40a595:	62 f1 fd 48 29 6a 04 	vmovapd %zmm5,0x100(%rdx)
  40a59c:	62 f1 fd 48 29 62 05 	vmovapd %zmm4,0x140(%rdx)
  40a5a3:	62 f1 fd 48 29 5a 06 	vmovapd %zmm3,0x180(%rdx)
  40a5aa:	62 f1 fd 48 29 52 07 	vmovapd %zmm2,0x1c0(%rdx)
  40a5b1:	48 81 c1 00 02 00 00 	add    $0x200,%rcx
  40a5b8:	48 81 c2 00 02 00 00 	add    $0x200,%rdx
  40a5bf:	4c 39 c7             	cmp    %r8,%rdi
  40a5c2:	0f 87 38 ff ff ff    	ja     40a500 <_Z11sweep_blockILi8EEvPKdPdmi._omp_fn.0+0x90>
  40a5c8:	c5 f8 77             	vzeroupper 
  40a5cb:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40a5cf:	5b                   	pop    %rbx
  40a5d0:	41 5c                	pop    %r12
  40a5d2:	41 5d                	pop    %r13
  40a5d4:	5d                   	pop    %rbp
  40a5d5:	c3                   	retq   
  40a5d6:	48 ff c0             	inc    %rax
  40a5d9:	31 d2                	xor    %edx,%edx
  40a5db:	e9 d3 fe ff ff       	jmpq   40a4b3 <_Z11sweep_blockILi8EEvPKdPdmi._omp_fn.0+0x43>

000000000040a5e0 <_ZZ4mainENKUlmE_clEm>:
  40a5e0:	55                   	push   %rbp
  40a5e1:	48 89 e5             	mov    %rsp,%rbp
  40a5e4:	41 55                	push   %r13
  40a5e6:	41 54                	push   %r12
  40a5e8:	53                   	push   %rbx
  40a5e9:	48 89 f3             	mov    %rsi,%rbx
  40a5ec:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  40a5f0:	48 83 ec 60          	sub    $0x60,%rsp
  40a5f4:	48 8b 07             	mov    (%rdi),%rax
  40a5f7:	80 38 00             	cmpb   $0x0,(%rax)
  40a5fa:	0f 85 f0 00 00 00    	jne    40a6f0 <_ZZ4mainENKUlmE_clEm+0x110>
  40a600:	48 8b 47 08          	mov    0x8(%rdi),%rax
  40a604:	49 89 fc             	mov    %rdi,%r12
  40a607:	80 38 00             	cmpb   $0x0,(%rax)
  40a60a:	0f 85 7c 02 00 00    	jne    40a88c <_ZZ4mainENKUlmE_clEm+0x2ac>
  40a610:	48 8b 47 18          	mov    0x18(%rdi),%rax
  40a614:	80 38 00             	cmpb   $0x0,(%rax)
  40a617:	0f 85 20 02 00 00    	jne    40a83d <_ZZ4mainENKUlmE_clEm+0x25d>
  40a61d:	48 8b 47 40          	mov    0x40(%rdi),%rax
  40a621:	80 38 00             	cmpb   $0x0,(%rax)
  40a624:	0f 85 90 02 00 00    	jne    40a8ba <_ZZ4mainENKUlmE_clEm+0x2da>
  40a62a:	48 8b 47 48          	mov    0x48(%rdi),%rax
  40a62e:	80 38 00             	cmpb   $0x0,(%rax)
  40a631:	0f 85 d9 04 00 00    	jne    40ab10 <_ZZ4mainENKUlmE_clEm+0x530>
  40a637:	48 8b 47 50          	mov    0x50(%rdi),%rax
  40a63b:	44 0f b6 28          	movzbl (%rax),%r13d
  40a63f:	45 84 ed             	test   %r13b,%r13b
  40a642:	0f 85 ff 04 00 00    	jne    40ab47 <_ZZ4mainENKUlmE_clEm+0x567>
  40a648:	48 8b 47 58          	mov    0x58(%rdi),%rax
  40a64c:	80 38 00             	cmpb   $0x0,(%rax)
  40a64f:	0f 85 f7 00 00 00    	jne    40a74c <_ZZ4mainENKUlmE_clEm+0x16c>
  40a655:	48 8b 87 a0 00 00 00 	mov    0xa0(%rdi),%rax
  40a65c:	0f b6 18             	movzbl (%rax),%ebx
  40a65f:	84 db                	test   %bl,%bl
  40a661:	0f 84 9c 02 00 00    	je     40a903 <_ZZ4mainENKUlmE_clEm+0x323>
  40a667:	48 8b 97 b0 00 00 00 	mov    0xb0(%rdi),%rdx
  40a66e:	48 8b 87 a8 00 00 00 	mov    0xa8(%rdi),%rax
  40a675:	8b 3a                	mov    (%rdx),%edi
  40a677:	49 8b 54 24 20       	mov    0x20(%r12),%rdx
  40a67c:	8b 00                	mov    (%rax),%eax
  40a67e:	48 8b 32             	mov    (%rdx),%rsi
  40a681:	49 8b 54 24 28       	mov    0x28(%r12),%rdx
  40a686:	48 8b 0a             	mov    (%rdx),%rcx
  40a689:	49 8b 54 24 30       	mov    0x30(%r12),%rdx
  40a68e:	48 8b 12             	mov    (%rdx),%rdx
  40a691:	c4 e1 f9 6e ea       	vmovq  %rdx,%xmm5
  40a696:	c4 e3 d1 22 c1 01    	vpinsrq $0x1,%rcx,%xmm5,%xmm0
  40a69c:	83 f8 0c             	cmp    $0xc,%eax
  40a69f:	0f 84 17 05 00 00    	je     40abbc <_ZZ4mainENKUlmE_clEm+0x5dc>
  40a6a5:	83 f8 10             	cmp    $0x10,%eax
  40a6a8:	0f 85 d0 04 00 00    	jne    40ab7e <_ZZ4mainENKUlmE_clEm+0x59e>
  40a6ae:	89 7c 24 18          	mov    %edi,0x18(%rsp)
  40a6b2:	48 89 74 24 10       	mov    %rsi,0x10(%rsp)
  40a6b7:	31 c9                	xor    %ecx,%ecx
  40a6b9:	31 d2                	xor    %edx,%edx
  40a6bb:	48 89 e6             	mov    %rsp,%rsi
  40a6be:	bf 60 a2 40 00       	mov    $0x40a260,%edi
  40a6c3:	c5 f9 7f 04 24       	vmovdqa %xmm0,(%rsp)
  40a6c8:	e8 f3 8c ff ff       	callq  4033c0 <GOMP_parallel@plt>
  40a6cd:	49 8b 84 24 b0 00 00 	mov    0xb0(%r12),%rax
  40a6d4:	00 
  40a6d5:	49 8b 54 24 20       	mov    0x20(%r12),%rdx
  40a6da:	48 63 00             	movslq (%rax),%rax
  40a6dd:	48 0f af 02          	imul   (%rdx),%rax
  40a6e1:	48 01 c0             	add    %rax,%rax
  40a6e4:	e9 49 01 00 00       	jmpq   40a832 <_ZZ4mainENKUlmE_clEm+0x252>
  40a6e9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40a6f0:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40a6f4:	48 89 e6             	mov    %rsp,%rsi
  40a6f7:	bf 01 00 00 00       	mov    $0x1,%edi
  40a6fc:	c5 f9 7f 04 24       	vmovdqa %xmm0,(%rsp)
  40a701:	e8 9a 8b ff ff       	callq  4032a0 <clock_gettime@plt>
  40a706:	48 69 04 24 00 ca 9a 	imul   $0x3b9aca00,(%rsp),%rax
  40a70d:	3b 
  40a70e:	48 03 44 24 08       	add    0x8(%rsp),%rax
  40a713:	48 39 c3             	cmp    %rax,%rbx
  40a716:	0f 86 14 01 00 00    	jbe    40a830 <_ZZ4mainENKUlmE_clEm+0x250>
  40a71c:	48 c7 04 24 00 00 00 	movq   $0x0,(%rsp)
  40a723:	00 
  40a724:	48 c7 44 24 08 40 4b 	movq   $0x4c4b40,0x8(%rsp)
  40a72b:	4c 00 
  40a72d:	0f 1f 00             	nopl   (%rax)
  40a730:	48 89 e6             	mov    %rsp,%rsi
  40a733:	48 89 e7             	mov    %rsp,%rdi
  40a736:	e8 a5 89 ff ff       	callq  4030e0 <nanosleep@plt>
  40a73b:	83 f8 ff             	cmp    $0xffffffff,%eax
  40a73e:	75 b0                	jne    40a6f0 <_ZZ4mainENKUlmE_clEm+0x110>
  40a740:	e8 fb 88 ff ff       	callq  403040 <__errno_location@plt>
  40a745:	83 38 04             	cmpl   $0x4,(%rax)
  40a748:	74 e6                	je     40a730 <_ZZ4mainENKUlmE_clEm+0x150>
  40a74a:	eb a4                	jmp    40a6f0 <_ZZ4mainENKUlmE_clEm+0x110>
  40a74c:	48 8d 5f 68          	lea    0x68(%rdi),%rbx
  40a750:	48 8d 47 60          	lea    0x60(%rdi),%rax
  40a754:	48 8d 57 70          	lea    0x70(%rdi),%rdx
  40a758:	c4 e1 f9 6e f7       	vmovq  %rdi,%xmm6
  40a75d:	c5 f9 57 c0          	vxorpd %xmm0,%xmm0,%xmm0
  40a761:	c4 e1 f9 6e cb       	vmovq  %rbx,%xmm1
  40a766:	c4 e3 f1 22 ca 01    	vpinsrq $0x1,%rdx,%xmm1,%xmm1
  40a76c:	c5 f9 29 44 24 40    	vmovapd %xmm0,0x40(%rsp)
  40a772:	c4 e3 c9 22 c0 01    	vpinsrq $0x1,%rax,%xmm6,%xmm0
  40a778:	c4 e3 7d 38 c1 01    	vinserti128 $0x1,%xmm1,%ymm0,%ymm0
  40a77e:	48 8d 47 78          	lea    0x78(%rdi),%rax
  40a782:	c5 fe 7f 44 24 08    	vmovdqu %ymm0,0x8(%rsp)
  40a788:	c4 e1 f9 6e c0       	vmovq  %rax,%xmm0
  40a78d:	48 8d 87 80 00 00 00 	lea    0x80(%rdi),%rax
  40a794:	48 89 34 24          	mov    %rsi,(%rsp)
  40a798:	c4 e3 f9 22 c0 01    	vpinsrq $0x1,%rax,%xmm0,%xmm0
  40a79e:	31 c9                	xor    %ecx,%ecx
  40a7a0:	31 d2                	xor    %edx,%edx
  40a7a2:	48 89 e6             	mov    %rsp,%rsi
  40a7a5:	bf 00 ac 40 00       	mov    $0x40ac00,%edi
  40a7aa:	48 c7 44 24 38 00 00 	movq   $0x0,0x38(%rsp)
  40a7b1:	00 00 
  40a7b3:	c5 fa 7f 44 24 28    	vmovdqu %xmm0,0x28(%rsp)
  40a7b9:	c5 f8 77             	vzeroupper 
  40a7bc:	e8 ff 8b ff ff       	callq  4033c0 <GOMP_parallel@plt>
  40a7c1:	c5 fb 10 44 24 40    	vmovsd 0x40(%rsp),%xmm0
  40a7c7:	c5 fa 7e 0d b1 60 00 	vmovq  0x60b1(%rip),%xmm1        # 410880 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x260>
  40a7ce:	00 
  40a7cf:	c5 fb 10 25 99 5f 00 	vmovsd 0x5f99(%rip),%xmm4        # 410770 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x150>
  40a7d6:	00 
  40a7d7:	c5 f9 54 d1          	vandpd %xmm1,%xmm0,%xmm2
  40a7db:	c5 f9 2e e2          	vucomisd %xmm2,%xmm4
  40a7df:	49 8b 84 24 88 00 00 	mov    0x88(%r12),%rax
  40a7e6:	00 
  40a7e7:	c5 fb 10 5c 24 48    	vmovsd 0x48(%rsp),%xmm3
  40a7ed:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
  40a7f2:	c5 fb 11 00          	vmovsd %xmm0,(%rax)
  40a7f6:	72 1c                	jb     40a814 <_ZZ4mainENKUlmE_clEm+0x234>
  40a7f8:	c5 e1 54 d1          	vandpd %xmm1,%xmm3,%xmm2
  40a7fc:	c5 eb 59 15 74 5f 00 	vmulsd 0x5f74(%rip),%xmm2,%xmm2        # 410778 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x158>
  40a803:	00 
  40a804:	c5 fb 5c c3          	vsubsd %xmm3,%xmm0,%xmm0
  40a808:	c5 f9 54 c1          	vandpd %xmm1,%xmm0,%xmm0
  40a80c:	c5 f9 2f d0          	vcomisd %xmm0,%xmm2
  40a810:	41 0f 93 c5          	setae  %r13b
  40a814:	49 8b 84 24 90 00 00 	mov    0x90(%r12),%rax
  40a81b:	00 
  40a81c:	44 20 28             	and    %r13b,(%rax)
  40a81f:	49 8b 84 24 98 00 00 	mov    0x98(%r12),%rax
  40a826:	00 
  40a827:	48 89 10             	mov    %rdx,(%rax)
  40a82a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40a830:	31 c0                	xor    %eax,%eax
  40a832:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40a836:	5b                   	pop    %rbx
  40a837:	41 5c                	pop    %r12
  40a839:	41 5d                	pop    %r13
  40a83b:	5d                   	pop    %rbp
  40a83c:	c3                   	retq   
  40a83d:	48 8d 47 20          	lea    0x20(%rdi),%rax
  40a841:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  40a846:	48 8d 47 28          	lea    0x28(%rdi),%rax
  40a84a:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
  40a84f:	48 8d 47 30          	lea    0x30(%rdi),%rax
  40a853:	48 89 3c 24          	mov    %rdi,(%rsp)
  40a857:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  40a85c:	48 89 e6             	mov    %rsp,%rsi
  40a85f:	48 8d 47 38          	lea    0x38(%rdi),%rax
  40a863:	31 c9                	xor    %ecx,%ecx
  40a865:	31 d2                	xor    %edx,%edx
  40a867:	bf 40 67 40 00       	mov    $0x406740,%edi
  40a86c:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
  40a871:	e8 4a 8b ff ff       	callq  4033c0 <GOMP_parallel@plt>
  40a876:	49 8b 44 24 20       	mov    0x20(%r12),%rax
  40a87b:	48 8b 00             	mov    (%rax),%rax
  40a87e:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40a882:	5b                   	pop    %rbx
  40a883:	41 5c                	pop    %r12
  40a885:	41 5d                	pop    %r13
  40a887:	48 01 c0             	add    %rax,%rax
  40a88a:	5d                   	pop    %rbp
  40a88b:	c3                   	retq   
  40a88c:	48 8b 4f 10          	mov    0x10(%rdi),%rcx
  40a890:	b8 00 00 01 00       	mov    $0x10000,%eax
  40a895:	48 8b 11             	mov    (%rcx),%rdx
  40a898:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40a89f:	00 
  40a8a0:	48 8b 12             	mov    (%rdx),%rdx
  40a8a3:	48 89 11             	mov    %rdx,(%rcx)
  40a8a6:	ff c8                	dec    %eax
  40a8a8:	75 f6                	jne    40a8a0 <_ZZ4mainENKUlmE_clEm+0x2c0>
  40a8aa:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40a8ae:	5b                   	pop    %rbx
  40a8af:	41 5c                	pop    %r12
  40a8b1:	41 5d                	pop    %r13
  40a8b3:	b8 00 00 01 00       	mov    $0x10000,%eax
  40a8b8:	5d                   	pop    %rbp
  40a8b9:	c3                   	retq   
  40a8ba:	48 8d 47 20          	lea    0x20(%rdi),%rax
  40a8be:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  40a8c3:	48 8d 47 28          	lea    0x28(%rdi),%rax
  40a8c7:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
  40a8cc:	48 8d 47 30          	lea    0x30(%rdi),%rax
  40a8d0:	48 89 3c 24          	mov    %rdi,(%rsp)
  40a8d4:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  40a8d9:	31 c9                	xor    %ecx,%ecx
  40a8db:	48 8d 47 38          	lea    0x38(%rdi),%rax
  40a8df:	31 d2                	xor    %edx,%edx
  40a8e1:	48 89 e6             	mov    %rsp,%rsi
  40a8e4:	bf 30 9f 40 00       	mov    $0x409f30,%edi
  40a8e9:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
  40a8ee:	e8 cd 8a ff ff       	callq  4033c0 <GOMP_parallel@plt>
  40a8f3:	49 8b 44 24 20       	mov    0x20(%r12),%rax
  40a8f8:	48 8b 00             	mov    (%rax),%rax
  40a8fb:	48 01 c0             	add    %rax,%rax
  40a8fe:	e9 2f ff ff ff       	jmpq   40a832 <_ZZ4mainENKUlmE_clEm+0x252>
  40a903:	48 8d 87 a8 00 00 00 	lea    0xa8(%rdi),%rax
  40a90a:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  40a90f:	48 8d 87 b8 00 00 00 	lea    0xb8(%rdi),%rax
  40a916:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
  40a91b:	48 8d 87 c0 00 00 00 	lea    0xc0(%rdi),%rax
  40a922:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  40a927:	48 8d 87 c8 00 00 00 	lea    0xc8(%rdi),%rax
  40a92e:	c4 e1 f9 6e c0       	vmovq  %rax,%xmm0
  40a933:	48 8d 87 d0 00 00 00 	lea    0xd0(%rdi),%rax
  40a93a:	c4 e3 f9 22 c0 01    	vpinsrq $0x1,%rax,%xmm0,%xmm0
  40a940:	48 89 3c 24          	mov    %rdi,(%rsp)
  40a944:	48 8d 87 d8 00 00 00 	lea    0xd8(%rdi),%rax
  40a94b:	31 d2                	xor    %edx,%edx
  40a94d:	31 c9                	xor    %ecx,%ecx
  40a94f:	48 89 e6             	mov    %rsp,%rsi
  40a952:	bf 60 6a 40 00       	mov    $0x406a60,%edi
  40a957:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
  40a95c:	c7 44 24 40 00 00 00 	movl   $0x0,0x40(%rsp)
  40a963:	00 
  40a964:	48 c7 44 24 38 00 00 	movq   $0x0,0x38(%rsp)
  40a96b:	00 00 
  40a96d:	c5 f9 7f 44 24 20    	vmovdqa %xmm0,0x20(%rsp)
  40a973:	e8 48 8a ff ff       	callq  4033c0 <GOMP_parallel@plt>
  40a978:	8b 44 24 40          	mov    0x40(%rsp),%eax
  40a97c:	c5 fb 10 4c 24 38    	vmovsd 0x38(%rsp),%xmm1
  40a982:	49 8b 94 24 88 00 00 	mov    0x88(%r12),%rdx
  40a989:	00 
  40a98a:	c5 fb 11 0a          	vmovsd %xmm1,(%rdx)
  40a98e:	85 c0                	test   %eax,%eax
  40a990:	75 21                	jne    40a9b3 <_ZZ4mainENKUlmE_clEm+0x3d3>
  40a992:	c5 f1 54 05 e6 5e 00 	vandpd 0x5ee6(%rip),%xmm1,%xmm0        # 410880 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x260>
  40a999:	00 
  40a99a:	c5 fb 10 15 ce 5d 00 	vmovsd 0x5dce(%rip),%xmm2        # 410770 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x150>
  40a9a1:	00 
  40a9a2:	c5 f9 2e d0          	vucomisd %xmm0,%xmm2
  40a9a6:	72 0b                	jb     40a9b3 <_ZZ4mainENKUlmE_clEm+0x3d3>
  40a9a8:	c5 f9 2f 0d 70 5e 00 	vcomisd 0x5e70(%rip),%xmm1        # 410820 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x200>
  40a9af:	00 
  40a9b0:	0f 97 c3             	seta   %bl
  40a9b3:	49 8b b4 24 90 00 00 	mov    0x90(%r12),%rsi
  40a9ba:	00 
  40a9bb:	49 8b 8c 24 d8 00 00 	mov    0xd8(%r12),%rcx
  40a9c2:	00 
  40a9c3:	22 1e                	and    (%rsi),%bl
  40a9c5:	88 1e                	mov    %bl,(%rsi)
  40a9c7:	80 39 00             	cmpb   $0x0,(%rcx)
  40a9ca:	0f 84 d6 01 00 00    	je     40aba6 <_ZZ4mainENKUlmE_clEm+0x5c6>
  40a9d0:	49 8b 84 24 e8 00 00 	mov    0xe8(%r12),%rax
  40a9d7:	00 
  40a9d8:	c5 fa 7e 1d a0 5e 00 	vmovq  0x5ea0(%rip),%xmm3        # 410880 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x260>
  40a9df:	00 
  40a9e0:	c5 fb 10 00          	vmovsd (%rax),%xmm0
  40a9e4:	c5 f3 5c d0          	vsubsd %xmm0,%xmm1,%xmm2
  40a9e8:	c5 f9 54 c3          	vandpd %xmm3,%xmm0,%xmm0
  40a9ec:	c5 e9 54 d3          	vandpd %xmm3,%xmm2,%xmm2
  40a9f0:	c5 fb 10 1d 70 5d 00 	vmovsd 0x5d70(%rip),%xmm3        # 410768 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x148>
  40a9f7:	00 
  40a9f8:	c5 fb 59 c3          	vmulsd %xmm3,%xmm0,%xmm0
  40a9fc:	c5 fb 5f c3          	vmaxsd %xmm3,%xmm0,%xmm0
  40aa00:	c5 f9 2f c2          	vcomisd %xmm2,%xmm0
  40aa04:	0f 97 c0             	seta   %al
  40aa07:	21 c3                	and    %eax,%ebx
  40aa09:	88 1e                	mov    %bl,(%rsi)
  40aa0b:	49 8b bc 24 c8 00 00 	mov    0xc8(%r12),%rdi
  40aa12:	00 
  40aa13:	49 8b 84 24 f0 00 00 	mov    0xf0(%r12),%rax
  40aa1a:	00 
  40aa1b:	80 3f 00             	cmpb   $0x0,(%rdi)
  40aa1e:	48 63 00             	movslq (%rax),%rax
  40aa21:	c5 e8 57 d2          	vxorps %xmm2,%xmm2,%xmm2
  40aa25:	74 3b                	je     40aa62 <_ZZ4mainENKUlmE_clEm+0x482>
  40aa27:	c5 eb 2a c0          	vcvtsi2sd %eax,%xmm2,%xmm0
  40aa2b:	41 b9 00 00 00 00    	mov    $0x0,%r9d
  40aa31:	c5 fb 59 05 d7 5c 00 	vmulsd 0x5cd7(%rip),%xmm0,%xmm0        # 410710 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xf0>
  40aa38:	00 
  40aa39:	c5 fb 59 05 3f 5d 00 	vmulsd 0x5d3f(%rip),%xmm0,%xmm0        # 410780 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x160>
  40aa40:	00 
  40aa41:	c5 fb 59 05 07 5d 00 	vmulsd 0x5d07(%rip),%xmm0,%xmm0        # 410750 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x130>
  40aa48:	00 
  40aa49:	c5 fb 59 05 37 5d 00 	vmulsd 0x5d37(%rip),%xmm0,%xmm0        # 410788 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x168>
  40aa50:	00 
  40aa51:	c5 f9 2e c1          	vucomisd %xmm1,%xmm0
  40aa55:	41 0f 9b c0          	setnp  %r8b
  40aa59:	45 0f 45 c1          	cmovne %r9d,%r8d
  40aa5d:	44 21 c3             	and    %r8d,%ebx
  40aa60:	88 1e                	mov    %bl,(%rsi)
  40aa62:	4d 8b 84 24 d0 00 00 	mov    0xd0(%r12),%r8
  40aa69:	00 
  40aa6a:	41 80 38 00          	cmpb   $0x0,(%r8)
  40aa6e:	74 3e                	je     40aaae <_ZZ4mainENKUlmE_clEm+0x4ce>
  40aa70:	4d 8b 8c 24 a8 00 00 	mov    0xa8(%r12),%r9
  40aa77:	00 
  40aa78:	ba 00 00 00 00       	mov    $0x0,%edx
  40aa7d:	c4 c1 6b 2a 01       	vcvtsi2sdl (%r9),%xmm2,%xmm0
  40aa82:	c5 eb 2a d0          	vcvtsi2sd %eax,%xmm2,%xmm2
  40aa86:	c5 fb 59 c2          	vmulsd %xmm2,%xmm0,%xmm0
  40aa8a:	c5 fb 59 05 ee 5c 00 	vmulsd 0x5cee(%rip),%xmm0,%xmm0        # 410780 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x160>
  40aa91:	00 
  40aa92:	c5 fb 58 c0          	vaddsd %xmm0,%xmm0,%xmm0
  40aa96:	c5 fb 59 05 ea 5c 00 	vmulsd 0x5cea(%rip),%xmm0,%xmm0        # 410788 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x168>
  40aa9d:	00 
  40aa9e:	c5 f9 2e c1          	vucomisd %xmm1,%xmm0
  40aaa2:	41 0f 9b c1          	setnp  %r9b
  40aaa6:	41 0f 44 d1          	cmove  %r9d,%edx
  40aaaa:	21 da                	and    %ebx,%edx
  40aaac:	88 16                	mov    %dl,(%rsi)
  40aaae:	49 8b b4 24 b8 00 00 	mov    0xb8(%r12),%rsi
  40aab5:	00 
  40aab6:	48 ba 00 00 00 00 04 	movabs $0x400000000,%rdx
  40aabd:	00 00 00 
  40aac0:	80 3e 00             	cmpb   $0x0,(%rsi)
  40aac3:	75 42                	jne    40ab07 <_ZZ4mainENKUlmE_clEm+0x527>
  40aac5:	49 8b b4 24 c0 00 00 	mov    0xc0(%r12),%rsi
  40aacc:	00 
  40aacd:	48 ba 00 00 00 00 08 	movabs $0x800000000,%rdx
  40aad4:	00 00 00 
  40aad7:	80 3e 00             	cmpb   $0x0,(%rsi)
  40aada:	75 2b                	jne    40ab07 <_ZZ4mainENKUlmE_clEm+0x527>
  40aadc:	80 3f 00             	cmpb   $0x0,(%rdi)
  40aadf:	48 ba 00 80 a8 12 01 	movabs $0x112a88000,%rdx
  40aae6:	00 00 00 
  40aae9:	75 1c                	jne    40ab07 <_ZZ4mainENKUlmE_clEm+0x527>
  40aaeb:	41 80 38 00          	cmpb   $0x0,(%r8)
  40aaef:	0f 84 ef 00 00 00    	je     40abe4 <_ZZ4mainENKUlmE_clEm+0x604>
  40aaf5:	49 8b 94 24 a8 00 00 	mov    0xa8(%r12),%rdx
  40aafc:	00 
  40aafd:	48 63 12             	movslq (%rdx),%rdx
  40ab00:	48 69 d2 00 b0 71 0b 	imul   $0xb71b000,%rdx,%rdx
  40ab07:	48 0f af c2          	imul   %rdx,%rax
  40ab0b:	e9 22 fd ff ff       	jmpq   40a832 <_ZZ4mainENKUlmE_clEm+0x252>
  40ab10:	48 8d 47 20          	lea    0x20(%rdi),%rax
  40ab14:	48 89 3c 24          	mov    %rdi,(%rsp)
  40ab18:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  40ab1d:	49 83 c4 30          	add    $0x30,%r12
  40ab21:	48 8d 47 28          	lea    0x28(%rdi),%rax
  40ab25:	31 c9                	xor    %ecx,%ecx
  40ab27:	31 d2                	xor    %edx,%edx
  40ab29:	48 89 e6             	mov    %rsp,%rsi
  40ab2c:	bf 10 69 40 00       	mov    $0x406910,%edi
  40ab31:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
  40ab36:	4c 89 64 24 18       	mov    %r12,0x18(%rsp)
  40ab3b:	e8 80 88 ff ff       	callq  4033c0 <GOMP_parallel@plt>
  40ab40:	31 c0                	xor    %eax,%eax
  40ab42:	e9 eb fc ff ff       	jmpq   40a832 <_ZZ4mainENKUlmE_clEm+0x252>
  40ab47:	48 8d 47 20          	lea    0x20(%rdi),%rax
  40ab4b:	48 89 3c 24          	mov    %rdi,(%rsp)
  40ab4f:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  40ab54:	49 83 c4 30          	add    $0x30,%r12
  40ab58:	48 8d 47 28          	lea    0x28(%rdi),%rax
  40ab5c:	31 c9                	xor    %ecx,%ecx
  40ab5e:	31 d2                	xor    %edx,%edx
  40ab60:	48 89 e6             	mov    %rsp,%rsi
  40ab63:	bf e0 9f 40 00       	mov    $0x409fe0,%edi
  40ab68:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
  40ab6d:	4c 89 64 24 18       	mov    %r12,0x18(%rsp)
  40ab72:	e8 49 88 ff ff       	callq  4033c0 <GOMP_parallel@plt>
  40ab77:	31 c0                	xor    %eax,%eax
  40ab79:	e9 b4 fc ff ff       	jmpq   40a832 <_ZZ4mainENKUlmE_clEm+0x252>
  40ab7e:	89 7c 24 18          	mov    %edi,0x18(%rsp)
  40ab82:	48 89 74 24 10       	mov    %rsi,0x10(%rsp)
  40ab87:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
  40ab8c:	48 89 14 24          	mov    %rdx,(%rsp)
  40ab90:	31 c9                	xor    %ecx,%ecx
  40ab92:	31 d2                	xor    %edx,%edx
  40ab94:	48 89 e6             	mov    %rsp,%rsi
  40ab97:	bf 70 a4 40 00       	mov    $0x40a470,%edi
  40ab9c:	e8 1f 88 ff ff       	callq  4033c0 <GOMP_parallel@plt>
  40aba1:	e9 27 fb ff ff       	jmpq   40a6cd <_ZZ4mainENKUlmE_clEm+0xed>
  40aba6:	49 8b 84 24 e0 00 00 	mov    0xe0(%r12),%rax
  40abad:	00 
  40abae:	80 38 00             	cmpb   $0x0,(%rax)
  40abb1:	0f 84 54 fe ff ff    	je     40aa0b <_ZZ4mainENKUlmE_clEm+0x42b>
  40abb7:	e9 14 fe ff ff       	jmpq   40a9d0 <_ZZ4mainENKUlmE_clEm+0x3f0>
  40abbc:	89 7c 24 18          	mov    %edi,0x18(%rsp)
  40abc0:	48 89 74 24 10       	mov    %rsi,0x10(%rsp)
  40abc5:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
  40abca:	48 89 14 24          	mov    %rdx,(%rsp)
  40abce:	31 c9                	xor    %ecx,%ecx
  40abd0:	31 d2                	xor    %edx,%edx
  40abd2:	48 89 e6             	mov    %rsp,%rsi
  40abd5:	bf 80 a0 40 00       	mov    $0x40a080,%edi
  40abda:	e8 e1 87 ff ff       	callq  4033c0 <GOMP_parallel@plt>
  40abdf:	e9 e9 fa ff ff       	jmpq   40a6cd <_ZZ4mainENKUlmE_clEm+0xed>
  40abe4:	80 39 01             	cmpb   $0x1,(%rcx)
  40abe7:	48 19 d2             	sbb    %rdx,%rdx
  40abea:	48 81 e2 00 f0 aa dd 	and    $0xffffffffddaaf000,%rdx
  40abf1:	48 81 c2 00 20 aa 44 	add    $0x44aa2000,%rdx
  40abf8:	e9 0a ff ff ff       	jmpq   40ab07 <_ZZ4mainENKUlmE_clEm+0x527>
  40abfd:	0f 1f 00             	nopl   (%rax)

000000000040ac00 <_ZZ4mainENKUlmE_clEm._omp_fn.4>:
  40ac00:	55                   	push   %rbp
  40ac01:	48 89 e5             	mov    %rsp,%rbp
  40ac04:	41 57                	push   %r15
  40ac06:	41 56                	push   %r14
  40ac08:	41 55                	push   %r13
  40ac0a:	41 54                	push   %r12
  40ac0c:	53                   	push   %rbx
  40ac0d:	48 83 e4 c0          	and    $0xffffffffffffffc0,%rsp
  40ac11:	48 83 c4 80          	add    $0xffffffffffffff80,%rsp
  40ac15:	48 8b 5f 08          	mov    0x8(%rdi),%rbx
  40ac19:	48 8b 07             	mov    (%rdi),%rax
  40ac1c:	48 89 7c 24 28       	mov    %rdi,0x28(%rsp)
  40ac21:	48 89 5c 24 30       	mov    %rbx,0x30(%rsp)
  40ac26:	48 89 44 24 60       	mov    %rax,0x60(%rsp)
  40ac2b:	e8 d0 87 ff ff       	callq  403400 <omp_get_thread_num@plt>
  40ac30:	48 63 c8             	movslq %eax,%rcx
  40ac33:	48 8b 43 60          	mov    0x60(%rbx),%rax
  40ac37:	48 89 4c 24 20       	mov    %rcx,0x20(%rsp)
  40ac3c:	48 8b 00             	mov    (%rax),%rax
  40ac3f:	4c 8b 34 c8          	mov    (%rax,%rcx,8),%r14
  40ac43:	48 8b 43 68          	mov    0x68(%rbx),%rax
  40ac47:	48 8b 08             	mov    (%rax),%rcx
  40ac4a:	48 8b 43 70          	mov    0x70(%rbx),%rax
  40ac4e:	49 89 cd             	mov    %rcx,%r13
  40ac51:	48 8b 30             	mov    (%rax),%rsi
  40ac54:	49 c1 ed 03          	shr    $0x3,%r13
  40ac58:	48 85 f6             	test   %rsi,%rsi
  40ac5b:	0f 84 6b 02 00 00    	je     40aecc <_ZZ4mainENKUlmE_clEm._omp_fn.4+0x2cc>
  40ac61:	48 8b 43 78          	mov    0x78(%rbx),%rax
  40ac65:	48 8b 7c 24 20       	mov    0x20(%rsp),%rdi
  40ac6a:	48 8b 00             	mov    (%rax),%rax
  40ac6d:	48 89 d9             	mov    %rbx,%rcx
  40ac70:	4c 8b 24 f8          	mov    (%rax,%rdi,8),%r12
  40ac74:	48 8d 44 24 70       	lea    0x70(%rsp),%rax
  40ac79:	48 89 44 24 58       	mov    %rax,0x58(%rsp)
  40ac7e:	4c 89 74 24 38       	mov    %r14,0x38(%rsp)
  40ac83:	c4 41 38 57 c0       	vxorps %xmm8,%xmm8,%xmm8
  40ac88:	4d 89 e6             	mov    %r12,%r14
  40ac8b:	c4 41 31 57 c9       	vxorpd %xmm9,%xmm9,%xmm9
  40ac90:	31 db                	xor    %ebx,%ebx
  40ac92:	49 bf f1 f0 f0 f0 f0 	movabs $0xf0f0f0f0f0f0f0f1,%r15
  40ac99:	f0 f0 f0 
  40ac9c:	49 89 cc             	mov    %rcx,%r12
  40ac9f:	90                   	nop
  40aca0:	4c 89 e8             	mov    %r13,%rax
  40aca3:	4c 29 f0             	sub    %r14,%rax
  40aca6:	48 c1 ee 03          	shr    $0x3,%rsi
  40acaa:	48 39 c6             	cmp    %rax,%rsi
  40acad:	48 0f 47 f0          	cmova  %rax,%rsi
  40acb1:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
  40acb6:	4a 8d 04 f0          	lea    (%rax,%r14,8),%rax
  40acba:	48 85 f6             	test   %rsi,%rsi
  40acbd:	0f 84 04 04 00 00    	je     40b0c7 <_ZZ4mainENKUlmE_clEm._omp_fn.4+0x4c7>
  40acc3:	48 8d 14 f5 f8 ff ff 	lea    -0x8(,%rsi,8),%rdx
  40acca:	ff 
  40accb:	c5 c1 57 ff          	vxorpd %xmm7,%xmm7,%xmm7
  40accf:	48 81 e2 00 fe ff ff 	and    $0xfffffffffffffe00,%rdx
  40acd6:	48 8d 94 10 00 02 00 	lea    0x200(%rax,%rdx,1),%rdx
  40acdd:	00 
  40acde:	62 f1 fd 48 28 c7    	vmovapd %zmm7,%zmm0
  40ace4:	62 f1 fd 48 28 f7    	vmovapd %zmm7,%zmm6
  40acea:	62 f1 fd 48 28 df    	vmovapd %zmm7,%zmm3
  40acf0:	62 f1 fd 48 28 ef    	vmovapd %zmm7,%zmm5
  40acf6:	62 f1 fd 48 28 cf    	vmovapd %zmm7,%zmm1
  40acfc:	62 f1 fd 48 28 e7    	vmovapd %zmm7,%zmm4
  40ad02:	62 f1 fd 48 28 d7    	vmovapd %zmm7,%zmm2
  40ad08:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40ad0f:	00 
  40ad10:	62 f1 ed 48 58 10    	vaddpd (%rax),%zmm2,%zmm2
  40ad16:	62 f1 dd 48 58 60 01 	vaddpd 0x40(%rax),%zmm4,%zmm4
  40ad1d:	62 f1 f5 48 58 48 02 	vaddpd 0x80(%rax),%zmm1,%zmm1
  40ad24:	62 f1 d5 48 58 68 03 	vaddpd 0xc0(%rax),%zmm5,%zmm5
  40ad2b:	62 f1 e5 48 58 58 04 	vaddpd 0x100(%rax),%zmm3,%zmm3
  40ad32:	62 f1 cd 48 58 70 05 	vaddpd 0x140(%rax),%zmm6,%zmm6
  40ad39:	62 f1 fd 48 58 40 06 	vaddpd 0x180(%rax),%zmm0,%zmm0
  40ad40:	62 f1 c5 48 58 78 07 	vaddpd 0x1c0(%rax),%zmm7,%zmm7
  40ad47:	48 05 00 02 00 00    	add    $0x200,%rax
  40ad4d:	48 39 c2             	cmp    %rax,%rdx
  40ad50:	75 be                	jne    40ad10 <_ZZ4mainENKUlmE_clEm._omp_fn.4+0x110>
  40ad52:	62 f1 fd 48 58 c7    	vaddpd %zmm7,%zmm0,%zmm0
  40ad58:	62 f1 e5 48 58 de    	vaddpd %zmm6,%zmm3,%zmm3
  40ad5e:	62 f1 f5 48 58 cd    	vaddpd %zmm5,%zmm1,%zmm1
  40ad64:	62 f1 ed 48 58 d4    	vaddpd %zmm4,%zmm2,%zmm2
  40ad6a:	62 f1 fd 48 58 c3    	vaddpd %zmm3,%zmm0,%zmm0
  40ad70:	62 f1 f5 48 58 ca    	vaddpd %zmm2,%zmm1,%zmm1
  40ad76:	62 f1 fd 48 58 c1    	vaddpd %zmm1,%zmm0,%zmm0
  40ad7c:	49 8d 3c 36          	lea    (%r14,%rsi,1),%rdi
  40ad80:	48 89 f8             	mov    %rdi,%rax
  40ad83:	49 f7 e7             	mul    %r15
  40ad86:	c5 e9 57 d2          	vxorpd %xmm2,%xmm2,%xmm2
  40ad8a:	48 89 d0             	mov    %rdx,%rax
  40ad8d:	48 c1 e8 04          	shr    $0x4,%rax
  40ad91:	48 83 e2 f0          	and    $0xfffffffffffffff0,%rdx
  40ad95:	48 01 c2             	add    %rax,%rdx
  40ad98:	48 89 f8             	mov    %rdi,%rax
  40ad9b:	48 29 d0             	sub    %rdx,%rax
  40ad9e:	74 10                	je     40adb0 <_ZZ4mainENKUlmE_clEm._omp_fn.4+0x1b0>
  40ada0:	48 8d 50 ff          	lea    -0x1(%rax),%rdx
  40ada4:	c4 e1 bb 2a d2       	vcvtsi2sd %rdx,%xmm8,%xmm2
  40ada9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40adb0:	c4 e1 bb 2a c8       	vcvtsi2sd %rax,%xmm8,%xmm1
  40adb5:	48 89 f8             	mov    %rdi,%rax
  40adb8:	49 f7 e7             	mul    %r15
  40adbb:	4c 89 f0             	mov    %r14,%rax
  40adbe:	c5 f3 59 ca          	vmulsd %xmm2,%xmm1,%xmm1
  40adc2:	48 c1 ea 04          	shr    $0x4,%rdx
  40adc6:	c4 e1 bb 2a d2       	vcvtsi2sd %rdx,%xmm8,%xmm2
  40adcb:	49 f7 e7             	mul    %r15
  40adce:	c5 d9 57 e4          	vxorpd %xmm4,%xmm4,%xmm4
  40add2:	c5 eb 59 15 b6 59 00 	vmulsd 0x59b6(%rip),%xmm2,%xmm2        # 410790 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x170>
  40add9:	00 
  40adda:	48 89 d0             	mov    %rdx,%rax
  40addd:	49 89 d0             	mov    %rdx,%r8
  40ade0:	48 c1 ea 04          	shr    $0x4,%rdx
  40ade4:	48 c1 e8 04          	shr    $0x4,%rax
  40ade8:	c4 e2 e9 99 0d a7 59 	vfmadd132sd 0x59a7(%rip),%xmm2,%xmm1        # 410798 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x178>
  40adef:	00 00 
  40adf1:	c4 e1 bb 2a d2       	vcvtsi2sd %rdx,%xmm8,%xmm2
  40adf6:	49 83 e0 f0          	and    $0xfffffffffffffff0,%r8
  40adfa:	49 01 c0             	add    %rax,%r8
  40adfd:	4c 89 f0             	mov    %r14,%rax
  40ae00:	4c 29 c0             	sub    %r8,%rax
  40ae03:	c5 eb 59 1d 85 59 00 	vmulsd 0x5985(%rip),%xmm2,%xmm3        # 410790 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x170>
  40ae0a:	00 
  40ae0b:	c4 e1 bb 2a d0       	vcvtsi2sd %rax,%xmm8,%xmm2
  40ae10:	48 85 c0             	test   %rax,%rax
  40ae13:	74 08                	je     40ae1d <_ZZ4mainENKUlmE_clEm._omp_fn.4+0x21d>
  40ae15:	48 ff c8             	dec    %rax
  40ae18:	c4 e1 bb 2a e0       	vcvtsi2sd %rax,%xmm8,%xmm4
  40ae1d:	48 89 f8             	mov    %rdi,%rax
  40ae20:	31 d2                	xor    %edx,%edx
  40ae22:	49 f7 f5             	div    %r13
  40ae25:	c5 eb 59 d4          	vmulsd %xmm4,%xmm2,%xmm2
  40ae29:	c5 fd 28 e8          	vmovapd %ymm0,%ymm5
  40ae2d:	62 f3 fd 48 1b c0 01 	vextractf64x4 $0x1,%zmm0,%ymm0
  40ae34:	c5 fd 58 c5          	vaddpd %ymm5,%ymm0,%ymm0
  40ae38:	48 01 f3             	add    %rsi,%rbx
  40ae3b:	c4 e2 e1 99 15 54 59 	vfmadd132sd 0x5954(%rip),%xmm3,%xmm2        # 410798 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x178>
  40ae42:	00 00 
  40ae44:	c5 f9 28 e8          	vmovapd %xmm0,%xmm5
  40ae48:	62 f3 fd 28 19 c0 01 	vextractf64x2 $0x1,%ymm0,%xmm0
  40ae4f:	c5 f9 58 c5          	vaddpd %xmm5,%xmm0,%xmm0
  40ae53:	bf 01 00 00 00       	mov    $0x1,%edi
  40ae58:	c5 f3 5c ca          	vsubsd %xmm2,%xmm1,%xmm1
  40ae5c:	c4 e1 bb 2a d6       	vcvtsi2sd %rsi,%xmm8,%xmm2
  40ae61:	c5 f9 7c c0          	vhaddpd %xmm0,%xmm0,%xmm0
  40ae65:	48 8b 74 24 58       	mov    0x58(%rsp),%rsi
  40ae6a:	49 89 d6             	mov    %rdx,%r14
  40ae6d:	c4 e2 e9 99 0d 7a 58 	vfmadd132sd 0x587a(%rip),%xmm2,%xmm1        # 4106f0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xd0>
  40ae74:	00 00 
  40ae76:	48 89 54 24 50       	mov    %rdx,0x50(%rsp)
  40ae7b:	c5 f9 14 c1          	vunpcklpd %xmm1,%xmm0,%xmm0
  40ae7f:	c5 31 58 c8          	vaddpd %xmm0,%xmm9,%xmm9
  40ae83:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40ae87:	c5 f9 7f 44 24 70    	vmovdqa %xmm0,0x70(%rsp)
  40ae8d:	c5 79 29 4c 24 40    	vmovapd %xmm9,0x40(%rsp)
  40ae93:	c5 f8 77             	vzeroupper 
  40ae96:	e8 05 84 ff ff       	callq  4032a0 <clock_gettime@plt>
  40ae9b:	48 69 44 24 70 00 ca 	imul   $0x3b9aca00,0x70(%rsp),%rax
  40aea2:	9a 3b 
  40aea4:	c5 79 28 4c 24 40    	vmovapd 0x40(%rsp),%xmm9
  40aeaa:	48 03 44 24 78       	add    0x78(%rsp),%rax
  40aeaf:	48 39 44 24 60       	cmp    %rax,0x60(%rsp)
  40aeb4:	0f 86 df 01 00 00    	jbe    40b099 <_ZZ4mainENKUlmE_clEm._omp_fn.4+0x499>
  40aeba:	49 8b 44 24 70       	mov    0x70(%r12),%rax
  40aebf:	c4 41 38 57 c0       	vxorps %xmm8,%xmm8,%xmm8
  40aec4:	48 8b 30             	mov    (%rax),%rsi
  40aec7:	e9 d4 fd ff ff       	jmpq   40aca0 <_ZZ4mainENKUlmE_clEm._omp_fn.4+0xa0>
  40aecc:	31 d2                	xor    %edx,%edx
  40aece:	b8 00 00 40 00       	mov    $0x400000,%eax
  40aed3:	48 f7 f1             	div    %rcx
  40aed6:	49 8d 5d ff          	lea    -0x1(%r13),%rbx
  40aeda:	ba 01 00 00 00       	mov    $0x1,%edx
  40aedf:	4d 89 ec             	mov    %r13,%r12
  40aee2:	c4 41 31 57 c9       	vxorpd %xmm9,%xmm9,%xmm9
  40aee7:	48 85 c0             	test   %rax,%rax
  40aeea:	48 0f 45 d0          	cmovne %rax,%rdx
  40aeee:	48 c1 eb 06          	shr    $0x6,%rbx
  40aef2:	48 8d 44 24 70       	lea    0x70(%rsp),%rax
  40aef7:	48 ff c3             	inc    %rbx
  40aefa:	48 89 44 24 58       	mov    %rax,0x58(%rsp)
  40aeff:	48 c1 e3 09          	shl    $0x9,%rbx
  40af03:	4c 01 f3             	add    %r14,%rbx
  40af06:	45 31 ff             	xor    %r15d,%r15d
  40af09:	49 89 d5             	mov    %rdx,%r13
  40af0c:	0f 1f 40 00          	nopl   0x0(%rax)
  40af10:	c5 f9 57 c0          	vxorpd %xmm0,%xmm0,%xmm0
  40af14:	31 d2                	xor    %edx,%edx
  40af16:	62 f1 fd 48 28 f8    	vmovapd %zmm0,%zmm7
  40af1c:	62 f1 fd 48 28 d8    	vmovapd %zmm0,%zmm3
  40af22:	62 f1 fd 48 28 f0    	vmovapd %zmm0,%zmm6
  40af28:	62 f1 fd 48 28 c8    	vmovapd %zmm0,%zmm1
  40af2e:	62 f1 fd 48 28 e8    	vmovapd %zmm0,%zmm5
  40af34:	62 f1 fd 48 28 d0    	vmovapd %zmm0,%zmm2
  40af3a:	62 f1 fd 48 28 e0    	vmovapd %zmm0,%zmm4
  40af40:	4c 89 f0             	mov    %r14,%rax
  40af43:	4d 85 e4             	test   %r12,%r12
  40af46:	74 4a                	je     40af92 <_ZZ4mainENKUlmE_clEm._omp_fn.4+0x392>
  40af48:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40af4f:	00 
  40af50:	62 f1 dd 48 58 20    	vaddpd (%rax),%zmm4,%zmm4
  40af56:	62 f1 ed 48 58 50 01 	vaddpd 0x40(%rax),%zmm2,%zmm2
  40af5d:	62 f1 d5 48 58 68 02 	vaddpd 0x80(%rax),%zmm5,%zmm5
  40af64:	62 f1 f5 48 58 48 03 	vaddpd 0xc0(%rax),%zmm1,%zmm1
  40af6b:	62 f1 cd 48 58 70 04 	vaddpd 0x100(%rax),%zmm6,%zmm6
  40af72:	62 f1 e5 48 58 58 05 	vaddpd 0x140(%rax),%zmm3,%zmm3
  40af79:	62 f1 c5 48 58 78 06 	vaddpd 0x180(%rax),%zmm7,%zmm7
  40af80:	62 f1 fd 48 58 40 07 	vaddpd 0x1c0(%rax),%zmm0,%zmm0
  40af87:	48 05 00 02 00 00    	add    $0x200,%rax
  40af8d:	48 39 c3             	cmp    %rax,%rbx
  40af90:	75 be                	jne    40af50 <_ZZ4mainENKUlmE_clEm._omp_fn.4+0x350>
  40af92:	48 ff c2             	inc    %rdx
  40af95:	4c 39 ea             	cmp    %r13,%rdx
  40af98:	75 a6                	jne    40af40 <_ZZ4mainENKUlmE_clEm._omp_fn.4+0x340>
  40af9a:	62 f1 fd 48 58 c7    	vaddpd %zmm7,%zmm0,%zmm0
  40afa0:	62 f1 e5 48 58 de    	vaddpd %zmm6,%zmm3,%zmm3
  40afa6:	62 f1 f5 48 58 cd    	vaddpd %zmm5,%zmm1,%zmm1
  40afac:	62 f1 ed 48 58 d4    	vaddpd %zmm4,%zmm2,%zmm2
  40afb2:	62 f1 fd 48 58 c3    	vaddpd %zmm3,%zmm0,%zmm0
  40afb8:	48 8b 74 24 58       	mov    0x58(%rsp),%rsi
  40afbd:	62 f1 f5 48 58 ca    	vaddpd %zmm2,%zmm1,%zmm1
  40afc3:	49 01 d7             	add    %rdx,%r15
  40afc6:	bf 01 00 00 00       	mov    $0x1,%edi
  40afcb:	62 f1 fd 48 58 c1    	vaddpd %zmm1,%zmm0,%zmm0
  40afd1:	62 f3 fd 48 1b c1 01 	vextractf64x4 $0x1,%zmm0,%ymm1
  40afd8:	c5 f5 58 c8          	vaddpd %ymm0,%ymm1,%ymm1
  40afdc:	62 f3 fd 28 19 c8 01 	vextractf64x2 $0x1,%ymm1,%xmm0
  40afe3:	c5 f9 58 c1          	vaddpd %xmm1,%xmm0,%xmm0
  40afe7:	c5 f9 7c c0          	vhaddpd %xmm0,%xmm0,%xmm0
  40afeb:	c5 33 58 c8          	vaddsd %xmm0,%xmm9,%xmm9
  40afef:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40aff3:	c5 f9 7f 44 24 70    	vmovdqa %xmm0,0x70(%rsp)
  40aff9:	c5 7b 11 4c 24 40    	vmovsd %xmm9,0x40(%rsp)
  40afff:	c5 f8 77             	vzeroupper 
  40b002:	e8 99 82 ff ff       	callq  4032a0 <clock_gettime@plt>
  40b007:	48 69 44 24 70 00 ca 	imul   $0x3b9aca00,0x70(%rsp),%rax
  40b00e:	9a 3b 
  40b010:	c5 7b 10 4c 24 40    	vmovsd 0x40(%rsp),%xmm9
  40b016:	c4 41 38 57 c0       	vxorps %xmm8,%xmm8,%xmm8
  40b01b:	48 03 44 24 78       	add    0x78(%rsp),%rax
  40b020:	48 39 44 24 60       	cmp    %rax,0x60(%rsp)
  40b025:	0f 87 e5 fe ff ff    	ja     40af10 <_ZZ4mainENKUlmE_clEm._omp_fn.4+0x310>
  40b02b:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
  40b030:	62 51 bf 08 7b c7    	vcvtusi2sd %r15,%xmm8,%xmm8
  40b036:	48 8b 41 68          	mov    0x68(%rcx),%rax
  40b03a:	c5 f9 57 c0          	vxorpd %xmm0,%xmm0,%xmm0
  40b03e:	48 8b 18             	mov    (%rax),%rbx
  40b041:	48 8b 81 80 00 00 00 	mov    0x80(%rcx),%rax
  40b048:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
  40b04d:	48 8b 00             	mov    (%rax),%rax
  40b050:	49 0f af df          	imul   %r15,%rbx
  40b054:	c5 3b 59 04 c8       	vmulsd (%rax,%rcx,8),%xmm8,%xmm8
  40b059:	c4 41 31 14 c8       	vunpcklpd %xmm8,%xmm9,%xmm9
  40b05e:	c5 b1 58 f8          	vaddpd %xmm0,%xmm9,%xmm7
  40b062:	c5 f9 29 7c 24 60    	vmovapd %xmm7,0x60(%rsp)
  40b068:	e8 33 81 ff ff       	callq  4031a0 <GOMP_atomic_start@plt>
  40b06d:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
  40b072:	c5 f9 28 74 24 60    	vmovapd 0x60(%rsp),%xmm6
  40b078:	48 01 58 38          	add    %rbx,0x38(%rax)
  40b07c:	c5 c9 58 40 40       	vaddpd 0x40(%rax),%xmm6,%xmm0
  40b081:	c5 f9 11 40 40       	vmovupd %xmm0,0x40(%rax)
  40b086:	48 8d 65 d8          	lea    -0x28(%rbp),%rsp
  40b08a:	5b                   	pop    %rbx
  40b08b:	41 5c                	pop    %r12
  40b08d:	41 5d                	pop    %r13
  40b08f:	41 5e                	pop    %r14
  40b091:	41 5f                	pop    %r15
  40b093:	5d                   	pop    %rbp
  40b094:	e9 a7 81 ff ff       	jmpq   403240 <GOMP_atomic_end@plt>
  40b099:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
  40b09e:	c5 f9 57 c0          	vxorpd %xmm0,%xmm0,%xmm0
  40b0a2:	48 8b 40 78          	mov    0x78(%rax),%rax
  40b0a6:	c5 b1 58 f8          	vaddpd %xmm0,%xmm9,%xmm7
  40b0aa:	48 8b 00             	mov    (%rax),%rax
  40b0ad:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
  40b0b2:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40b0b7:	c5 f9 29 7c 24 60    	vmovapd %xmm7,0x60(%rsp)
  40b0bd:	48 89 3c c8          	mov    %rdi,(%rax,%rcx,8)
  40b0c1:	48 c1 e3 03          	shl    $0x3,%rbx
  40b0c5:	eb a1                	jmp    40b068 <_ZZ4mainENKUlmE_clEm._omp_fn.4+0x468>
  40b0c7:	c5 f9 57 c0          	vxorpd %xmm0,%xmm0,%xmm0
  40b0cb:	e9 ac fc ff ff       	jmpq   40ad7c <_ZZ4mainENKUlmE_clEm._omp_fn.4+0x17c>

000000000040b0d0 <_ZZ4mainENKUlPKcddE0_clES0_dd.part.0>:
  40b0d0:	41 56                	push   %r14
  40b0d2:	ba 02 00 00 00       	mov    $0x2,%edx
  40b0d7:	be 10 00 41 00       	mov    $0x410010,%esi
  40b0dc:	55                   	push   %rbp
  40b0dd:	48 89 fd             	mov    %rdi,%rbp
  40b0e0:	bf 80 32 41 00       	mov    $0x413280,%edi
  40b0e5:	53                   	push   %rbx
  40b0e6:	c4 c1 f9 7e c6       	vmovq  %xmm0,%r14
  40b0eb:	c4 e1 f9 7e cb       	vmovq  %xmm1,%rbx
  40b0f0:	e8 0b 82 ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  40b0f5:	48 89 ef             	mov    %rbp,%rdi
  40b0f8:	e8 53 80 ff ff       	callq  403150 <strlen@plt>
  40b0fd:	48 89 c2             	mov    %rax,%rdx
  40b100:	48 89 ee             	mov    %rbp,%rsi
  40b103:	bf 80 32 41 00       	mov    $0x413280,%edi
  40b108:	e8 f3 81 ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  40b10d:	bf 80 32 41 00       	mov    $0x413280,%edi
  40b112:	ba 02 00 00 00       	mov    $0x2,%edx
  40b117:	be 7d 04 41 00       	mov    $0x41047d,%esi
  40b11c:	e8 df 81 ff ff       	callq  403300 <_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt>
  40b121:	c4 e1 f9 6e d3       	vmovq  %rbx,%xmm2
  40b126:	c4 c1 f9 6e de       	vmovq  %r14,%xmm3
  40b12b:	5b                   	pop    %rbx
  40b12c:	c5 eb 5c c3          	vsubsd %xmm3,%xmm2,%xmm0
  40b130:	5d                   	pop    %rbp
  40b131:	bf 80 32 41 00       	mov    $0x413280,%edi
  40b136:	41 5e                	pop    %r14
  40b138:	e9 d3 82 ff ff       	jmpq   403410 <_ZNSo9_M_insertIdEERSoT_@plt>
  40b13d:	90                   	nop
  40b13e:	66 90                	xchg   %ax,%ax

000000000040b140 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0>:
  40b140:	41 55                	push   %r13
  40b142:	41 54                	push   %r12
  40b144:	4c 8d 67 10          	lea    0x10(%rdi),%r12
  40b148:	55                   	push   %rbp
  40b149:	53                   	push   %rbx
  40b14a:	48 83 ec 18          	sub    $0x18,%rsp
  40b14e:	4c 89 27             	mov    %r12,(%rdi)
  40b151:	48 85 f6             	test   %rsi,%rsi
  40b154:	0f 84 8c 00 00 00    	je     40b1e6 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0+0xa6>
  40b15a:	48 89 fb             	mov    %rdi,%rbx
  40b15d:	48 89 f7             	mov    %rsi,%rdi
  40b160:	48 89 f5             	mov    %rsi,%rbp
  40b163:	e8 e8 7f ff ff       	callq  403150 <strlen@plt>
  40b168:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  40b16d:	49 89 c5             	mov    %rax,%r13
  40b170:	48 83 f8 0f          	cmp    $0xf,%rax
  40b174:	77 3a                	ja     40b1b0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0+0x70>
  40b176:	48 83 f8 01          	cmp    $0x1,%rax
  40b17a:	75 24                	jne    40b1a0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0+0x60>
  40b17c:	0f b6 55 00          	movzbl 0x0(%rbp),%edx
  40b180:	88 53 10             	mov    %dl,0x10(%rbx)
  40b183:	48 89 43 08          	mov    %rax,0x8(%rbx)
  40b187:	41 c6 04 04 00       	movb   $0x0,(%r12,%rax,1)
  40b18c:	48 83 c4 18          	add    $0x18,%rsp
  40b190:	5b                   	pop    %rbx
  40b191:	5d                   	pop    %rbp
  40b192:	41 5c                	pop    %r12
  40b194:	41 5d                	pop    %r13
  40b196:	c3                   	retq   
  40b197:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40b19e:	00 00 
  40b1a0:	48 85 c0             	test   %rax,%rax
  40b1a3:	74 de                	je     40b183 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0+0x43>
  40b1a5:	eb 27                	jmp    40b1ce <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0+0x8e>
  40b1a7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40b1ae:	00 00 
  40b1b0:	31 d2                	xor    %edx,%edx
  40b1b2:	48 8d 74 24 08       	lea    0x8(%rsp),%rsi
  40b1b7:	48 89 df             	mov    %rbx,%rdi
  40b1ba:	e8 c1 82 ff ff       	callq  403480 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40b1bf:	48 89 03             	mov    %rax,(%rbx)
  40b1c2:	49 89 c4             	mov    %rax,%r12
  40b1c5:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
  40b1ca:	48 89 43 10          	mov    %rax,0x10(%rbx)
  40b1ce:	4c 89 e7             	mov    %r12,%rdi
  40b1d1:	4c 89 ea             	mov    %r13,%rdx
  40b1d4:	48 89 ee             	mov    %rbp,%rsi
  40b1d7:	e8 94 80 ff ff       	callq  403270 <memcpy@plt>
  40b1dc:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
  40b1e1:	4c 8b 23             	mov    (%rbx),%r12
  40b1e4:	eb 9d                	jmp    40b183 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.constprop.0+0x43>
  40b1e6:	bf 88 04 41 00       	mov    $0x410488,%edi
  40b1eb:	e8 10 80 ff ff       	callq  403200 <_ZSt19__throw_logic_errorPKc@plt>

000000000040b1f0 <_Z8clock_nsv>:
  40b1f0:	48 83 ec 18          	sub    $0x18,%rsp
  40b1f4:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40b1f8:	48 89 e6             	mov    %rsp,%rsi
  40b1fb:	bf 01 00 00 00       	mov    $0x1,%edi
  40b200:	c5 f9 7f 04 24       	vmovdqa %xmm0,(%rsp)
  40b205:	e8 96 80 ff ff       	callq  4032a0 <clock_gettime@plt>
  40b20a:	48 69 04 24 00 ca 9a 	imul   $0x3b9aca00,(%rsp),%rax
  40b211:	3b 
  40b212:	48 03 44 24 08       	add    0x8(%rsp),%rax
  40b217:	48 83 c4 18          	add    $0x18,%rsp
  40b21b:	c3                   	retq   
  40b21c:	0f 1f 40 00          	nopl   0x0(%rax)

000000000040b220 <_Z9perf_openjmm>:
  40b220:	48 83 ec 58          	sub    $0x58,%rsp
  40b224:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40b228:	89 3c 24             	mov    %edi,(%rsp)
  40b22b:	48 89 74 24 08       	mov    %rsi,0x8(%rsp)
  40b230:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40b236:	48 89 e6             	mov    %rsp,%rsi
  40b239:	48 89 54 24 38       	mov    %rdx,0x38(%rsp)
  40b23e:	45 31 c9             	xor    %r9d,%r9d
  40b241:	41 b8 ff ff ff ff    	mov    $0xffffffff,%r8d
  40b247:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
  40b24c:	31 d2                	xor    %edx,%edx
  40b24e:	bf 2a 01 00 00       	mov    $0x12a,%edi
  40b253:	31 c0                	xor    %eax,%eax
  40b255:	48 c7 44 24 40 00 00 	movq   $0x0,0x40(%rsp)
  40b25c:	00 00 
  40b25e:	c7 44 24 04 48 00 00 	movl   $0x48,0x4(%rsp)
  40b265:	00 
  40b266:	48 c7 44 24 20 03 00 	movq   $0x3,0x20(%rsp)
  40b26d:	00 00 
  40b26f:	48 c7 44 24 28 60 00 	movq   $0x60,0x28(%rsp)
  40b276:	00 00 
  40b278:	c5 f9 7f 44 24 10    	vmovdqa %xmm0,0x10(%rsp)
  40b27e:	e8 cd 7d ff ff       	callq  403050 <syscall@plt>
  40b283:	48 83 c4 58          	add    $0x58,%rsp
  40b287:	c3                   	retq   
  40b288:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40b28f:	00 

000000000040b290 <_Z11alloc_bytesmb>:
  40b290:	41 54                	push   %r12
  40b292:	55                   	push   %rbp
  40b293:	48 83 ec 08          	sub    $0x8,%rsp
  40b297:	48 81 ff ff ff 1f 00 	cmp    $0x1fffff,%rdi
  40b29e:	76 48                	jbe    40b2e8 <_Z11alloc_bytesmb+0x58>
  40b2a0:	40 84 f6             	test   %sil,%sil
  40b2a3:	74 43                	je     40b2e8 <_Z11alloc_bytesmb+0x58>
  40b2a5:	48 8d af ff ff 1f 00 	lea    0x1fffff(%rdi),%rbp
  40b2ac:	48 81 e5 00 00 e0 ff 	and    $0xffffffffffe00000,%rbp
  40b2b3:	48 89 ee             	mov    %rbp,%rsi
  40b2b6:	bf 00 00 20 00       	mov    $0x200000,%edi
  40b2bb:	e8 70 7f ff ff       	callq  403230 <aligned_alloc@plt>
  40b2c0:	49 89 c4             	mov    %rax,%r12
  40b2c3:	48 85 c0             	test   %rax,%rax
  40b2c6:	74 49                	je     40b311 <_Z11alloc_bytesmb+0x81>
  40b2c8:	48 89 ee             	mov    %rbp,%rsi
  40b2cb:	4c 89 e7             	mov    %r12,%rdi
  40b2ce:	ba 0e 00 00 00       	mov    $0xe,%edx
  40b2d3:	e8 58 80 ff ff       	callq  403330 <madvise@plt>
  40b2d8:	48 83 c4 08          	add    $0x8,%rsp
  40b2dc:	5d                   	pop    %rbp
  40b2dd:	4c 89 e0             	mov    %r12,%rax
  40b2e0:	41 5c                	pop    %r12
  40b2e2:	c3                   	retq   
  40b2e3:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40b2e8:	48 8d 77 3f          	lea    0x3f(%rdi),%rsi
  40b2ec:	48 83 e6 c0          	and    $0xffffffffffffffc0,%rsi
  40b2f0:	bf 40 00 00 00       	mov    $0x40,%edi
  40b2f5:	e8 36 7f ff ff       	callq  403230 <aligned_alloc@plt>
  40b2fa:	49 89 c4             	mov    %rax,%r12
  40b2fd:	48 85 c0             	test   %rax,%rax
  40b300:	0f 84 ea 81 ff ff    	je     4034f0 <_Z11alloc_bytesmb.cold>
  40b306:	48 83 c4 08          	add    $0x8,%rsp
  40b30a:	5d                   	pop    %rbp
  40b30b:	4c 89 e0             	mov    %r12,%rax
  40b30e:	41 5c                	pop    %r12
  40b310:	c3                   	retq   
  40b311:	e9 da 81 ff ff       	jmpq   4034f0 <_Z11alloc_bytesmb.cold>
  40b316:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40b31d:	00 00 00 

000000000040b320 <main._omp_fn.2>:
  40b320:	55                   	push   %rbp
  40b321:	48 89 fd             	mov    %rdi,%rbp
  40b324:	53                   	push   %rbx
  40b325:	48 83 ec 08          	sub    $0x8,%rsp
  40b329:	e8 d2 80 ff ff       	callq  403400 <omp_get_thread_num@plt>
  40b32e:	48 63 d8             	movslq %eax,%rbx
  40b331:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40b335:	0f b6 75 18          	movzbl 0x18(%rbp),%esi
  40b339:	48 8b 38             	mov    (%rax),%rdi
  40b33c:	e8 4f ff ff ff       	callq  40b290 <_Z11alloc_bytesmb>
  40b341:	48 89 c6             	mov    %rax,%rsi
  40b344:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40b348:	48 8b 38             	mov    (%rax),%rdi
  40b34b:	48 c1 ef 03          	shr    $0x3,%rdi
  40b34f:	74 7f                	je     40b3d0 <main._omp_fn.2+0xb0>
  40b351:	c5 fb 10 1d 97 53 00 	vmovsd 0x5397(%rip),%xmm3        # 4106f0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0xd0>
  40b358:	00 
  40b359:	c5 fb 10 15 cf 54 00 	vmovsd 0x54cf(%rip),%xmm2        # 410830 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x210>
  40b360:	00 
  40b361:	c5 d8 57 e4          	vxorps %xmm4,%xmm4,%xmm4
  40b365:	31 c9                	xor    %ecx,%ecx
  40b367:	c5 f1 57 c9          	vxorpd %xmm1,%xmm1,%xmm1
  40b36b:	49 b8 f1 f0 f0 f0 f0 	movabs $0xf0f0f0f0f0f0f0f1,%r8
  40b372:	f0 f0 f0 
  40b375:	0f 1f 00             	nopl   (%rax)
  40b378:	48 89 c8             	mov    %rcx,%rax
  40b37b:	49 f7 e0             	mul    %r8
  40b37e:	48 89 d0             	mov    %rdx,%rax
  40b381:	48 c1 e8 04          	shr    $0x4,%rax
  40b385:	48 83 e2 f0          	and    $0xfffffffffffffff0,%rdx
  40b389:	48 01 c2             	add    %rax,%rdx
  40b38c:	48 89 c8             	mov    %rcx,%rax
  40b38f:	48 29 d0             	sub    %rdx,%rax
  40b392:	c4 e1 db 2a c0       	vcvtsi2sd %rax,%xmm4,%xmm0
  40b397:	c4 e2 e9 99 c3       	vfmadd132sd %xmm3,%xmm2,%xmm0
  40b39c:	c5 fb 11 04 ce       	vmovsd %xmm0,(%rsi,%rcx,8)
  40b3a1:	48 ff c1             	inc    %rcx
  40b3a4:	c5 f3 58 c8          	vaddsd %xmm0,%xmm1,%xmm1
  40b3a8:	48 39 cf             	cmp    %rcx,%rdi
  40b3ab:	75 cb                	jne    40b378 <main._omp_fn.2+0x58>
  40b3ad:	48 8b 45 00          	mov    0x0(%rbp),%rax
  40b3b1:	48 8b 00             	mov    (%rax),%rax
  40b3b4:	48 89 34 d8          	mov    %rsi,(%rax,%rbx,8)
  40b3b8:	48 8b 45 08          	mov    0x8(%rbp),%rax
  40b3bc:	48 8b 00             	mov    (%rax),%rax
  40b3bf:	c5 fb 11 0c d8       	vmovsd %xmm1,(%rax,%rbx,8)
  40b3c4:	48 83 c4 08          	add    $0x8,%rsp
  40b3c8:	5b                   	pop    %rbx
  40b3c9:	5d                   	pop    %rbp
  40b3ca:	c3                   	retq   
  40b3cb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40b3d0:	c5 f1 57 c9          	vxorpd %xmm1,%xmm1,%xmm1
  40b3d4:	eb d7                	jmp    40b3ad <main._omp_fn.2+0x8d>
  40b3d6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40b3dd:	00 00 00 

000000000040b3e0 <_Z6windowid>:
  40b3e0:	55                   	push   %rbp
  40b3e1:	48 89 e5             	mov    %rsp,%rbp
  40b3e4:	41 57                	push   %r15
  40b3e6:	41 56                	push   %r14
  40b3e8:	41 55                	push   %r13
  40b3ea:	41 54                	push   %r12
  40b3ec:	41 89 fc             	mov    %edi,%r12d
  40b3ef:	bf 25 00 41 00       	mov    $0x410025,%edi
  40b3f4:	53                   	push   %rbx
  40b3f5:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  40b3f9:	48 81 ec a0 03 00 00 	sub    $0x3a0,%rsp
  40b400:	e8 3b 7f ff ff       	callq  403340 <getenv@plt>
  40b405:	48 85 c0             	test   %rax,%rax
  40b408:	0f 84 0f 1c 00 00    	je     40d01d <_Z6windowid+0x1c3d>
  40b40e:	48 89 c7             	mov    %rax,%rdi
  40b411:	49 89 c5             	mov    %rax,%r13
  40b414:	e8 37 7d ff ff       	callq  403150 <strlen@plt>
  40b419:	48 8d 8c 24 00 01 00 	lea    0x100(%rsp),%rcx
  40b420:	00 
  40b421:	48 89 8c 24 f0 00 00 	mov    %rcx,0xf0(%rsp)
  40b428:	00 
  40b429:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40b430:	00 
  40b431:	49 89 c6             	mov    %rax,%r14
  40b434:	48 83 f8 0f          	cmp    $0xf,%rax
  40b438:	0f 87 92 01 00 00    	ja     40b5d0 <_Z6windowid+0x1f0>
  40b43e:	48 83 f8 01          	cmp    $0x1,%rax
  40b442:	0f 85 6a 1d 00 00    	jne    40d1b2 <_Z6windowid+0x1dd2>
  40b448:	41 0f b6 55 00       	movzbl 0x0(%r13),%edx
  40b44d:	88 94 24 00 01 00 00 	mov    %dl,0x100(%rsp)
  40b454:	48 8d 94 24 00 01 00 	lea    0x100(%rsp),%rdx
  40b45b:	00 
  40b45c:	48 89 84 24 f8 00 00 	mov    %rax,0xf8(%rsp)
  40b463:	00 
  40b464:	c6 04 02 00          	movb   $0x0,(%rdx,%rax,1)
  40b468:	48 8d bc 24 10 01 00 	lea    0x110(%rsp),%rdi
  40b46f:	00 
  40b470:	e8 3b 7c ff ff       	callq  4030b0 <_ZNSt10filesystem7__cxx114path5_ListC1Ev@plt>
  40b475:	48 8d bc 24 f0 00 00 	lea    0xf0(%rsp),%rdi
  40b47c:	00 
  40b47d:	e8 de 7d ff ff       	callq  403260 <_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@plt>
  40b482:	48 8d bc 24 f0 00 00 	lea    0xf0(%rsp),%rdi
  40b489:	00 
  40b48a:	e8 41 7d ff ff       	callq  4031d0 <_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathE@plt>
  40b48f:	bf 88 05 41 00       	mov    $0x410588,%edi
  40b494:	e8 a7 7e ff ff       	callq  403340 <getenv@plt>
  40b499:	49 89 c5             	mov    %rax,%r13
  40b49c:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40b4a3:	00 
  40b4a4:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40b4ab:	00 
  40b4ac:	4d 85 ed             	test   %r13,%r13
  40b4af:	0f 84 61 20 00 00    	je     40d516 <_Z6windowid+0x2136>
  40b4b5:	4c 89 ef             	mov    %r13,%rdi
  40b4b8:	e8 93 7c ff ff       	callq  403150 <strlen@plt>
  40b4bd:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40b4c4:	00 
  40b4c5:	49 89 c6             	mov    %rax,%r14
  40b4c8:	48 83 f8 0f          	cmp    $0xf,%rax
  40b4cc:	0f 87 86 1c 00 00    	ja     40d158 <_Z6windowid+0x1d78>
  40b4d2:	48 83 f8 01          	cmp    $0x1,%rax
  40b4d6:	0f 85 59 1c 00 00    	jne    40d135 <_Z6windowid+0x1d55>
  40b4dc:	48 8d 8c 24 50 01 00 	lea    0x150(%rsp),%rcx
  40b4e3:	00 
  40b4e4:	41 0f b6 55 00       	movzbl 0x0(%r13),%edx
  40b4e9:	48 89 4c 24 50       	mov    %rcx,0x50(%rsp)
  40b4ee:	88 94 24 90 01 00 00 	mov    %dl,0x190(%rsp)
  40b4f5:	48 8d 94 24 90 01 00 	lea    0x190(%rsp),%rdx
  40b4fc:	00 
  40b4fd:	48 89 84 24 88 01 00 	mov    %rax,0x188(%rsp)
  40b504:	00 
  40b505:	c6 04 02 00          	movb   $0x0,(%rdx,%rax,1)
  40b509:	e8 32 7b ff ff       	callq  403040 <__errno_location@plt>
  40b50e:	48 8b 9c 24 80 01 00 	mov    0x180(%rsp),%rbx
  40b515:	00 
  40b516:	44 8b 28             	mov    (%rax),%r13d
  40b519:	c7 00 00 00 00 00    	movl   $0x0,(%rax)
  40b51f:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
  40b524:	ba 0a 00 00 00       	mov    $0xa,%edx
  40b529:	48 89 df             	mov    %rbx,%rdi
  40b52c:	48 89 44 24 58       	mov    %rax,0x58(%rsp)
  40b531:	e8 3a 7e ff ff       	callq  403370 <strtol@plt>
  40b536:	48 89 44 24 48       	mov    %rax,0x48(%rsp)
  40b53b:	48 3b 9c 24 50 01 00 	cmp    0x150(%rsp),%rbx
  40b542:	00 
  40b543:	0f 84 d7 1f 00 00    	je     40d520 <_Z6windowid+0x2140>
  40b549:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40b54e:	8b 10                	mov    (%rax),%edx
  40b550:	83 fa 22             	cmp    $0x22,%edx
  40b553:	0f 84 d1 1f 00 00    	je     40d52a <_Z6windowid+0x214a>
  40b559:	b8 00 00 00 80       	mov    $0x80000000,%eax
  40b55e:	48 03 44 24 48       	add    0x48(%rsp),%rax
  40b563:	48 c1 e8 20          	shr    $0x20,%rax
  40b567:	0f 85 bd 1f 00 00    	jne    40d52a <_Z6windowid+0x214a>
  40b56d:	85 d2                	test   %edx,%edx
  40b56f:	75 08                	jne    40b579 <_Z6windowid+0x199>
  40b571:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40b576:	44 89 28             	mov    %r13d,(%rax)
  40b579:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  40b580:	00 
  40b581:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40b588:	00 
  40b589:	48 39 c7             	cmp    %rax,%rdi
  40b58c:	74 11                	je     40b59f <_Z6windowid+0x1bf>
  40b58e:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  40b595:	00 
  40b596:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40b59a:	e8 31 7d ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40b59f:	bf 86 00 41 00       	mov    $0x410086,%edi
  40b5a4:	e8 97 7d ff ff       	callq  403340 <getenv@plt>
  40b5a9:	49 89 c5             	mov    %rax,%r13
  40b5ac:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40b5b3:	00 
  40b5b4:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40b5bb:	00 
  40b5bc:	4d 85 ed             	test   %r13,%r13
  40b5bf:	75 61                	jne    40b622 <_Z6windowid+0x242>
  40b5c1:	bf 88 04 41 00       	mov    $0x410488,%edi
  40b5c6:	e8 35 7c ff ff       	callq  403200 <_ZSt19__throw_logic_errorPKc@plt>
  40b5cb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40b5d0:	48 8d bc 24 f0 00 00 	lea    0xf0(%rsp),%rdi
  40b5d7:	00 
  40b5d8:	31 d2                	xor    %edx,%edx
  40b5da:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40b5e1:	00 
  40b5e2:	e8 99 7e ff ff       	callq  403480 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40b5e7:	48 89 84 24 f0 00 00 	mov    %rax,0xf0(%rsp)
  40b5ee:	00 
  40b5ef:	48 89 c7             	mov    %rax,%rdi
  40b5f2:	48 8b 84 24 80 01 00 	mov    0x180(%rsp),%rax
  40b5f9:	00 
  40b5fa:	48 89 84 24 00 01 00 	mov    %rax,0x100(%rsp)
  40b601:	00 
  40b602:	4c 89 f2             	mov    %r14,%rdx
  40b605:	4c 89 ee             	mov    %r13,%rsi
  40b608:	e8 63 7c ff ff       	callq  403270 <memcpy@plt>
  40b60d:	48 8b 84 24 80 01 00 	mov    0x180(%rsp),%rax
  40b614:	00 
  40b615:	48 8b 94 24 f0 00 00 	mov    0xf0(%rsp),%rdx
  40b61c:	00 
  40b61d:	e9 3a fe ff ff       	jmpq   40b45c <_Z6windowid+0x7c>
  40b622:	4c 89 ef             	mov    %r13,%rdi
  40b625:	e8 26 7b ff ff       	callq  403150 <strlen@plt>
  40b62a:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40b631:	00 
  40b632:	49 89 c6             	mov    %rax,%r14
  40b635:	48 83 f8 0f          	cmp    $0xf,%rax
  40b639:	0f 87 91 1a 00 00    	ja     40d0d0 <_Z6windowid+0x1cf0>
  40b63f:	48 83 f8 01          	cmp    $0x1,%rax
  40b643:	0f 85 d6 1a 00 00    	jne    40d11f <_Z6windowid+0x1d3f>
  40b649:	41 0f b6 55 00       	movzbl 0x0(%r13),%edx
  40b64e:	88 94 24 90 01 00 00 	mov    %dl,0x190(%rsp)
  40b655:	48 8d 94 24 90 01 00 	lea    0x190(%rsp),%rdx
  40b65c:	00 
  40b65d:	48 89 84 24 88 01 00 	mov    %rax,0x188(%rsp)
  40b664:	00 
  40b665:	c6 04 02 00          	movb   $0x0,(%rdx,%rax,1)
  40b669:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40b66e:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
  40b673:	4c 8b ac 24 80 01 00 	mov    0x180(%rsp),%r13
  40b67a:	00 
  40b67b:	8b 18                	mov    (%rax),%ebx
  40b67d:	c7 00 00 00 00 00    	movl   $0x0,(%rax)
  40b683:	ba 0a 00 00 00       	mov    $0xa,%edx
  40b688:	4c 89 ef             	mov    %r13,%rdi
  40b68b:	e8 e0 7c ff ff       	callq  403370 <strtol@plt>
  40b690:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
  40b695:	4c 3b ac 24 50 01 00 	cmp    0x150(%rsp),%r13
  40b69c:	00 
  40b69d:	0f 84 7d 1f 00 00    	je     40d620 <_Z6windowid+0x2240>
  40b6a3:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40b6a8:	8b 10                	mov    (%rax),%edx
  40b6aa:	83 fa 22             	cmp    $0x22,%edx
  40b6ad:	0f 84 30 1e 00 00    	je     40d4e3 <_Z6windowid+0x2103>
  40b6b3:	b8 00 00 00 80       	mov    $0x80000000,%eax
  40b6b8:	48 03 44 24 28       	add    0x28(%rsp),%rax
  40b6bd:	48 c1 e8 20          	shr    $0x20,%rax
  40b6c1:	0f 85 1c 1e 00 00    	jne    40d4e3 <_Z6windowid+0x2103>
  40b6c7:	85 d2                	test   %edx,%edx
  40b6c9:	75 07                	jne    40b6d2 <_Z6windowid+0x2f2>
  40b6cb:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40b6d0:	89 18                	mov    %ebx,(%rax)
  40b6d2:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  40b6d9:	00 
  40b6da:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40b6e1:	00 
  40b6e2:	48 39 c7             	cmp    %rax,%rdi
  40b6e5:	74 11                	je     40b6f8 <_Z6windowid+0x318>
  40b6e7:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  40b6ee:	00 
  40b6ef:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40b6f3:	e8 d8 7b ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40b6f8:	44 89 e0             	mov    %r12d,%eax
  40b6fb:	c1 f8 1f             	sar    $0x1f,%eax
  40b6fe:	45 89 e5             	mov    %r12d,%r13d
  40b701:	41 31 c4             	xor    %eax,%r12d
  40b704:	41 29 c4             	sub    %eax,%r12d
  40b707:	41 c1 ed 1f          	shr    $0x1f,%r13d
  40b70b:	41 83 fc 09          	cmp    $0x9,%r12d
  40b70f:	0f 86 88 1d 00 00    	jbe    40d49d <_Z6windowid+0x20bd>
  40b715:	41 83 fc 63          	cmp    $0x63,%r12d
  40b719:	0f 86 88 1d 00 00    	jbe    40d4a7 <_Z6windowid+0x20c7>
  40b71f:	41 81 fc e7 03 00 00 	cmp    $0x3e7,%r12d
  40b726:	0f 86 85 1d 00 00    	jbe    40d4b1 <_Z6windowid+0x20d1>
  40b72c:	44 89 e2             	mov    %r12d,%edx
  40b72f:	41 81 fc 0f 27 00 00 	cmp    $0x270f,%r12d
  40b736:	0f 86 7f 1d 00 00    	jbe    40d4bb <_Z6windowid+0x20db>
  40b73c:	bb 01 00 00 00       	mov    $0x1,%ebx
  40b741:	48 be 4b 59 86 38 d6 	movabs $0x346dc5d63886594b,%rsi
  40b748:	c5 6d 34 
  40b74b:	eb 24                	jmp    40b771 <_Z6windowid+0x391>
  40b74d:	0f 1f 00             	nopl   (%rax)
  40b750:	83 fa 63             	cmp    $0x63,%edx
  40b753:	0f 86 44 1c 00 00    	jbe    40d39d <_Z6windowid+0x1fbd>
  40b759:	81 fa e7 03 00 00    	cmp    $0x3e7,%edx
  40b75f:	0f 86 30 1c 00 00    	jbe    40d395 <_Z6windowid+0x1fb5>
  40b765:	81 fa 0f 27 00 00    	cmp    $0x270f,%edx
  40b76b:	0f 86 34 1c 00 00    	jbe    40d3a5 <_Z6windowid+0x1fc5>
  40b771:	48 89 d0             	mov    %rdx,%rax
  40b774:	48 89 d1             	mov    %rdx,%rcx
  40b777:	48 f7 e6             	mul    %rsi
  40b77a:	89 d8                	mov    %ebx,%eax
  40b77c:	83 c3 04             	add    $0x4,%ebx
  40b77f:	48 c1 ea 0b          	shr    $0xb,%rdx
  40b783:	48 81 f9 9f 86 01 00 	cmp    $0x1869f,%rcx
  40b78a:	77 c4                	ja     40b750 <_Z6windowid+0x370>
  40b78c:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40b793:	00 
  40b794:	41 8d 74 1d 00       	lea    0x0(%r13,%rbx,1),%esi
  40b799:	ba 2d 00 00 00       	mov    $0x2d,%edx
  40b79e:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40b7a5:	00 
  40b7a6:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40b7ad:	00 
  40b7ae:	e8 5d 7b ff ff       	callq  403310 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@plt>
  40b7b3:	45 0f b6 ed          	movzbl %r13b,%r13d
  40b7b7:	4c 03 ac 24 80 01 00 	add    0x180(%rsp),%r13
  40b7be:	00 
  40b7bf:	ff cb                	dec    %ebx
  40b7c1:	41 83 fc 63          	cmp    $0x63,%r12d
  40b7c5:	76 52                	jbe    40b819 <_Z6windowid+0x439>
  40b7c7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40b7ce:	00 00 
  40b7d0:	44 89 e2             	mov    %r12d,%edx
  40b7d3:	48 69 d2 1f 85 eb 51 	imul   $0x51eb851f,%rdx,%rdx
  40b7da:	44 89 e0             	mov    %r12d,%eax
  40b7dd:	48 c1 ea 25          	shr    $0x25,%rdx
  40b7e1:	6b ca 64             	imul   $0x64,%edx,%ecx
  40b7e4:	29 c8                	sub    %ecx,%eax
  40b7e6:	01 c0                	add    %eax,%eax
  40b7e8:	8d 70 01             	lea    0x1(%rax),%esi
  40b7eb:	0f b6 b6 20 06 41 00 	movzbl 0x410620(%rsi),%esi
  40b7f2:	0f b6 80 20 06 41 00 	movzbl 0x410620(%rax),%eax
  40b7f9:	44 89 e1             	mov    %r12d,%ecx
  40b7fc:	41 89 d4             	mov    %edx,%r12d
  40b7ff:	89 da                	mov    %ebx,%edx
  40b801:	41 88 74 15 00       	mov    %sil,0x0(%r13,%rdx,1)
  40b806:	8d 53 ff             	lea    -0x1(%rbx),%edx
  40b809:	41 88 44 15 00       	mov    %al,0x0(%r13,%rdx,1)
  40b80e:	83 eb 02             	sub    $0x2,%ebx
  40b811:	81 f9 0f 27 00 00    	cmp    $0x270f,%ecx
  40b817:	77 b7                	ja     40b7d0 <_Z6windowid+0x3f0>
  40b819:	41 8d 44 24 30       	lea    0x30(%r12),%eax
  40b81e:	41 83 fc 09          	cmp    $0x9,%r12d
  40b822:	76 1c                	jbe    40b840 <_Z6windowid+0x460>
  40b824:	45 01 e4             	add    %r12d,%r12d
  40b827:	41 8d 44 24 01       	lea    0x1(%r12),%eax
  40b82c:	0f b6 80 20 06 41 00 	movzbl 0x410620(%rax),%eax
  40b833:	41 88 45 01          	mov    %al,0x1(%r13)
  40b837:	41 0f b6 84 24 20 06 	movzbl 0x410620(%r12),%eax
  40b83e:	41 00 
  40b840:	41 88 45 00          	mov    %al,0x0(%r13)
  40b844:	41 b8 03 00 00 00    	mov    $0x3,%r8d
  40b84a:	b9 3b 00 41 00       	mov    $0x41003b,%ecx
  40b84f:	31 d2                	xor    %edx,%edx
  40b851:	31 f6                	xor    %esi,%esi
  40b853:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40b85a:	00 
  40b85b:	e8 80 7b ff ff       	callq  4033e0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@plt>
  40b860:	48 8d 8c 24 80 00 00 	lea    0x80(%rsp),%rcx
  40b867:	00 
  40b868:	48 89 4c 24 70       	mov    %rcx,0x70(%rsp)
  40b86d:	48 8d 50 10          	lea    0x10(%rax),%rdx
  40b871:	48 8b 08             	mov    (%rax),%rcx
  40b874:	48 39 d1             	cmp    %rdx,%rcx
  40b877:	0f 84 a1 1a 00 00    	je     40d31e <_Z6windowid+0x1f3e>
  40b87d:	48 89 4c 24 70       	mov    %rcx,0x70(%rsp)
  40b882:	48 8b 48 10          	mov    0x10(%rax),%rcx
  40b886:	48 89 8c 24 80 00 00 	mov    %rcx,0x80(%rsp)
  40b88d:	00 
  40b88e:	48 8b 48 08          	mov    0x8(%rax),%rcx
  40b892:	c6 40 10 00          	movb   $0x0,0x10(%rax)
  40b896:	48 89 4c 24 78       	mov    %rcx,0x78(%rsp)
  40b89b:	48 89 10             	mov    %rdx,(%rax)
  40b89e:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
  40b8a5:	00 
  40b8a6:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40b8ad:	00 
  40b8ae:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  40b8b5:	00 
  40b8b6:	48 39 c7             	cmp    %rax,%rdi
  40b8b9:	74 11                	je     40b8cc <_Z6windowid+0x4ec>
  40b8bb:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  40b8c2:	00 
  40b8c3:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40b8c7:	e8 04 7a ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40b8cc:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
  40b8d1:	41 89 c5             	mov    %eax,%r13d
  40b8d4:	41 89 c4             	mov    %eax,%r12d
  40b8d7:	41 f7 dc             	neg    %r12d
  40b8da:	41 c1 ed 1f          	shr    $0x1f,%r13d
  40b8de:	48 85 c0             	test   %rax,%rax
  40b8e1:	44 0f 49 e0          	cmovns %eax,%r12d
  40b8e5:	41 83 fc 09          	cmp    $0x9,%r12d
  40b8e9:	0f 86 ea 1b 00 00    	jbe    40d4d9 <_Z6windowid+0x20f9>
  40b8ef:	41 83 fc 63          	cmp    $0x63,%r12d
  40b8f3:	0f 86 9a 1b 00 00    	jbe    40d493 <_Z6windowid+0x20b3>
  40b8f9:	41 81 fc e7 03 00 00 	cmp    $0x3e7,%r12d
  40b900:	0f 86 bf 1b 00 00    	jbe    40d4c5 <_Z6windowid+0x20e5>
  40b906:	44 89 e2             	mov    %r12d,%edx
  40b909:	41 81 fc 0f 27 00 00 	cmp    $0x270f,%r12d
  40b910:	0f 86 b9 1b 00 00    	jbe    40d4cf <_Z6windowid+0x20ef>
  40b916:	bb 01 00 00 00       	mov    $0x1,%ebx
  40b91b:	48 be 4b 59 86 38 d6 	movabs $0x346dc5d63886594b,%rsi
  40b922:	c5 6d 34 
  40b925:	eb 2a                	jmp    40b951 <_Z6windowid+0x571>
  40b927:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40b92e:	00 00 
  40b930:	83 fa 63             	cmp    $0x63,%edx
  40b933:	0f 86 54 1a 00 00    	jbe    40d38d <_Z6windowid+0x1fad>
  40b939:	81 fa e7 03 00 00    	cmp    $0x3e7,%edx
  40b93f:	0f 86 40 1a 00 00    	jbe    40d385 <_Z6windowid+0x1fa5>
  40b945:	81 fa 0f 27 00 00    	cmp    $0x270f,%edx
  40b94b:	0f 86 5c 1a 00 00    	jbe    40d3ad <_Z6windowid+0x1fcd>
  40b951:	48 89 d0             	mov    %rdx,%rax
  40b954:	48 89 d1             	mov    %rdx,%rcx
  40b957:	48 f7 e6             	mul    %rsi
  40b95a:	89 d8                	mov    %ebx,%eax
  40b95c:	83 c3 04             	add    $0x4,%ebx
  40b95f:	48 c1 ea 0b          	shr    $0xb,%rdx
  40b963:	48 81 f9 9f 86 01 00 	cmp    $0x1869f,%rcx
  40b96a:	77 c4                	ja     40b930 <_Z6windowid+0x550>
  40b96c:	48 8d 84 24 c0 00 00 	lea    0xc0(%rsp),%rax
  40b973:	00 
  40b974:	41 8d 74 1d 00       	lea    0x0(%r13,%rbx,1),%esi
  40b979:	ba 2d 00 00 00       	mov    $0x2d,%edx
  40b97e:	48 8d bc 24 b0 00 00 	lea    0xb0(%rsp),%rdi
  40b985:	00 
  40b986:	48 89 84 24 b0 00 00 	mov    %rax,0xb0(%rsp)
  40b98d:	00 
  40b98e:	e8 7d 79 ff ff       	callq  403310 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@plt>
  40b993:	45 0f b6 ed          	movzbl %r13b,%r13d
  40b997:	4c 03 ac 24 b0 00 00 	add    0xb0(%rsp),%r13
  40b99e:	00 
  40b99f:	ff cb                	dec    %ebx
  40b9a1:	41 83 fc 63          	cmp    $0x63,%r12d
  40b9a5:	76 52                	jbe    40b9f9 <_Z6windowid+0x619>
  40b9a7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40b9ae:	00 00 
  40b9b0:	44 89 e2             	mov    %r12d,%edx
  40b9b3:	48 69 d2 1f 85 eb 51 	imul   $0x51eb851f,%rdx,%rdx
  40b9ba:	44 89 e0             	mov    %r12d,%eax
  40b9bd:	48 c1 ea 25          	shr    $0x25,%rdx
  40b9c1:	6b ca 64             	imul   $0x64,%edx,%ecx
  40b9c4:	29 c8                	sub    %ecx,%eax
  40b9c6:	01 c0                	add    %eax,%eax
  40b9c8:	8d 70 01             	lea    0x1(%rax),%esi
  40b9cb:	0f b6 b6 20 06 41 00 	movzbl 0x410620(%rsi),%esi
  40b9d2:	0f b6 80 20 06 41 00 	movzbl 0x410620(%rax),%eax
  40b9d9:	44 89 e1             	mov    %r12d,%ecx
  40b9dc:	41 89 d4             	mov    %edx,%r12d
  40b9df:	89 da                	mov    %ebx,%edx
  40b9e1:	41 88 74 15 00       	mov    %sil,0x0(%r13,%rdx,1)
  40b9e6:	8d 53 ff             	lea    -0x1(%rbx),%edx
  40b9e9:	41 88 44 15 00       	mov    %al,0x0(%r13,%rdx,1)
  40b9ee:	83 eb 02             	sub    $0x2,%ebx
  40b9f1:	81 f9 0f 27 00 00    	cmp    $0x270f,%ecx
  40b9f7:	77 b7                	ja     40b9b0 <_Z6windowid+0x5d0>
  40b9f9:	41 8d 44 24 30       	lea    0x30(%r12),%eax
  40b9fe:	41 83 fc 09          	cmp    $0x9,%r12d
  40ba02:	76 1c                	jbe    40ba20 <_Z6windowid+0x640>
  40ba04:	45 01 e4             	add    %r12d,%r12d
  40ba07:	41 8d 44 24 01       	lea    0x1(%r12),%eax
  40ba0c:	0f b6 80 20 06 41 00 	movzbl 0x410620(%rax),%eax
  40ba13:	41 88 45 01          	mov    %al,0x1(%r13)
  40ba17:	41 0f b6 84 24 20 06 	movzbl 0x410620(%r12),%eax
  40ba1e:	41 00 
  40ba20:	41 88 45 00          	mov    %al,0x0(%r13)
  40ba24:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40ba2b:	00 
  40ba2c:	48 89 84 24 90 00 00 	mov    %rax,0x90(%rsp)
  40ba33:	00 
  40ba34:	4c 8b 6c 24 70       	mov    0x70(%rsp),%r13
  40ba39:	4c 8b 64 24 78       	mov    0x78(%rsp),%r12
  40ba3e:	4c 89 e8             	mov    %r13,%rax
  40ba41:	4c 01 e0             	add    %r12,%rax
  40ba44:	74 09                	je     40ba4f <_Z6windowid+0x66f>
  40ba46:	4d 85 ed             	test   %r13,%r13
  40ba49:	0f 84 db 1b 00 00    	je     40d62a <_Z6windowid+0x224a>
  40ba4f:	4c 89 a4 24 80 01 00 	mov    %r12,0x180(%rsp)
  40ba56:	00 
  40ba57:	49 83 fc 0f          	cmp    $0xf,%r12
  40ba5b:	0f 87 31 18 00 00    	ja     40d292 <_Z6windowid+0x1eb2>
  40ba61:	49 83 fc 01          	cmp    $0x1,%r12
  40ba65:	0f 85 11 18 00 00    	jne    40d27c <_Z6windowid+0x1e9c>
  40ba6b:	41 0f b6 45 00       	movzbl 0x0(%r13),%eax
  40ba70:	88 84 24 a0 00 00 00 	mov    %al,0xa0(%rsp)
  40ba77:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40ba7e:	00 
  40ba7f:	4c 89 a4 24 98 00 00 	mov    %r12,0x98(%rsp)
  40ba86:	00 
  40ba87:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40ba8c:	48 b8 ff ff ff ff ff 	movabs $0x3fffffffffffffff,%rax
  40ba93:	ff ff 3f 
  40ba96:	48 2b 84 24 98 00 00 	sub    0x98(%rsp),%rax
  40ba9d:	00 
  40ba9e:	48 83 f8 05          	cmp    $0x5,%rax
  40baa2:	0f 86 5a 1b 00 00    	jbe    40d602 <_Z6windowid+0x2222>
  40baa8:	ba 06 00 00 00       	mov    $0x6,%edx
  40baad:	be 3f 00 41 00       	mov    $0x41003f,%esi
  40bab2:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
  40bab9:	00 
  40baba:	e8 31 76 ff ff       	callq  4030f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@plt>
  40babf:	4c 8b 8c 24 90 00 00 	mov    0x90(%rsp),%r9
  40bac6:	00 
  40bac7:	b8 0f 00 00 00       	mov    $0xf,%eax
  40bacc:	48 8d 9c 24 a0 00 00 	lea    0xa0(%rsp),%rbx
  40bad3:	00 
  40bad4:	4c 8b 84 24 98 00 00 	mov    0x98(%rsp),%r8
  40badb:	00 
  40badc:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
  40bae3:	00 
  40bae4:	49 39 d9             	cmp    %rbx,%r9
  40bae7:	48 89 c7             	mov    %rax,%rdi
  40baea:	48 0f 45 bc 24 a0 00 	cmovne 0xa0(%rsp),%rdi
  40baf1:	00 00 
  40baf3:	49 8d 0c 10          	lea    (%r8,%rdx,1),%rcx
  40baf7:	48 8b b4 24 b0 00 00 	mov    0xb0(%rsp),%rsi
  40bafe:	00 
  40baff:	48 39 f9             	cmp    %rdi,%rcx
  40bb02:	76 1d                	jbe    40bb21 <_Z6windowid+0x741>
  40bb04:	48 8d 9c 24 c0 00 00 	lea    0xc0(%rsp),%rbx
  40bb0b:	00 
  40bb0c:	48 39 de             	cmp    %rbx,%rsi
  40bb0f:	48 0f 45 84 24 c0 00 	cmovne 0xc0(%rsp),%rax
  40bb16:	00 00 
  40bb18:	48 39 c1             	cmp    %rax,%rcx
  40bb1b:	0f 86 4b 18 00 00    	jbe    40d36c <_Z6windowid+0x1f8c>
  40bb21:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
  40bb28:	00 
  40bb29:	e8 c2 75 ff ff       	callq  4030f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@plt>
  40bb2e:	4c 8d bc 24 e0 00 00 	lea    0xe0(%rsp),%r15
  40bb35:	00 
  40bb36:	4c 89 bc 24 d0 00 00 	mov    %r15,0xd0(%rsp)
  40bb3d:	00 
  40bb3e:	48 8d 50 10          	lea    0x10(%rax),%rdx
  40bb42:	48 8b 08             	mov    (%rax),%rcx
  40bb45:	48 39 d1             	cmp    %rdx,%rcx
  40bb48:	0f 84 bd 17 00 00    	je     40d30b <_Z6windowid+0x1f2b>
  40bb4e:	48 89 8c 24 d0 00 00 	mov    %rcx,0xd0(%rsp)
  40bb55:	00 
  40bb56:	48 8b 48 10          	mov    0x10(%rax),%rcx
  40bb5a:	48 89 8c 24 e0 00 00 	mov    %rcx,0xe0(%rsp)
  40bb61:	00 
  40bb62:	48 8b 48 08          	mov    0x8(%rax),%rcx
  40bb66:	48 89 8c 24 d8 00 00 	mov    %rcx,0xd8(%rsp)
  40bb6d:	00 
  40bb6e:	48 89 10             	mov    %rdx,(%rax)
  40bb71:	c6 40 10 00          	movb   $0x0,0x10(%rax)
  40bb75:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
  40bb7c:	00 
  40bb7d:	48 8d 84 24 30 01 00 	lea    0x130(%rsp),%rax
  40bb84:	00 
  40bb85:	48 89 84 24 20 01 00 	mov    %rax,0x120(%rsp)
  40bb8c:	00 
  40bb8d:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
  40bb94:	00 
  40bb95:	4c 39 f8             	cmp    %r15,%rax
  40bb98:	0f 84 56 17 00 00    	je     40d2f4 <_Z6windowid+0x1f14>
  40bb9e:	48 89 84 24 20 01 00 	mov    %rax,0x120(%rsp)
  40bba5:	00 
  40bba6:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  40bbad:	00 
  40bbae:	48 89 84 24 30 01 00 	mov    %rax,0x130(%rsp)
  40bbb5:	00 
  40bbb6:	48 8b 84 24 d8 00 00 	mov    0xd8(%rsp),%rax
  40bbbd:	00 
  40bbbe:	48 8d bc 24 40 01 00 	lea    0x140(%rsp),%rdi
  40bbc5:	00 
  40bbc6:	48 89 84 24 28 01 00 	mov    %rax,0x128(%rsp)
  40bbcd:	00 
  40bbce:	4c 89 bc 24 d0 00 00 	mov    %r15,0xd0(%rsp)
  40bbd5:	00 
  40bbd6:	48 c7 84 24 d8 00 00 	movq   $0x0,0xd8(%rsp)
  40bbdd:	00 00 00 00 00 
  40bbe2:	c6 84 24 e0 00 00 00 	movb   $0x0,0xe0(%rsp)
  40bbe9:	00 
  40bbea:	e8 c1 74 ff ff       	callq  4030b0 <_ZNSt10filesystem7__cxx114path5_ListC1Ev@plt>
  40bbef:	48 8d bc 24 20 01 00 	lea    0x120(%rsp),%rdi
  40bbf6:	00 
  40bbf7:	e8 64 76 ff ff       	callq  403260 <_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@plt>
  40bbfc:	4c 8b ac 24 f0 00 00 	mov    0xf0(%rsp),%r13
  40bc03:	00 
  40bc04:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40bc0b:	00 
  40bc0c:	4c 8b a4 24 f8 00 00 	mov    0xf8(%rsp),%r12
  40bc13:	00 
  40bc14:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40bc1b:	00 
  40bc1c:	4c 89 e8             	mov    %r13,%rax
  40bc1f:	4c 01 e0             	add    %r12,%rax
  40bc22:	74 09                	je     40bc2d <_Z6windowid+0x84d>
  40bc24:	4d 85 ed             	test   %r13,%r13
  40bc27:	0f 84 e9 19 00 00    	je     40d616 <_Z6windowid+0x2236>
  40bc2d:	4c 89 a4 24 80 01 00 	mov    %r12,0x180(%rsp)
  40bc34:	00 
  40bc35:	49 83 fc 0f          	cmp    $0xf,%r12
  40bc39:	0f 87 ee 15 00 00    	ja     40d22d <_Z6windowid+0x1e4d>
  40bc3f:	49 83 fc 01          	cmp    $0x1,%r12
  40bc43:	0f 85 ce 15 00 00    	jne    40d217 <_Z6windowid+0x1e37>
  40bc49:	41 0f b6 45 00       	movzbl 0x0(%r13),%eax
  40bc4e:	88 84 24 60 01 00 00 	mov    %al,0x160(%rsp)
  40bc55:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40bc5c:	00 
  40bc5d:	4c 89 a4 24 58 01 00 	mov    %r12,0x158(%rsp)
  40bc64:	00 
  40bc65:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40bc6a:	48 8d b4 24 10 01 00 	lea    0x110(%rsp),%rsi
  40bc71:	00 
  40bc72:	48 8d bc 24 70 01 00 	lea    0x170(%rsp),%rdi
  40bc79:	00 
  40bc7a:	e8 41 78 ff ff       	callq  4034c0 <_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_@plt>
  40bc7f:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40bc84:	48 8d b4 24 20 01 00 	lea    0x120(%rsp),%rsi
  40bc8b:	00 
  40bc8c:	e8 ef 73 ff ff       	callq  403080 <_ZNSt10filesystem7__cxx114pathdVERKS1_@plt>
  40bc91:	48 8d bc 24 78 02 00 	lea    0x278(%rsp),%rdi
  40bc98:	00 
  40bc99:	4c 8b a4 24 50 01 00 	mov    0x150(%rsp),%r12
  40bca0:	00 
  40bca1:	e8 2a 74 ff ff       	callq  4030d0 <_ZNSt8ios_baseC2Ev@plt>
  40bca6:	31 c9                	xor    %ecx,%ecx
  40bca8:	66 89 8c 24 58 03 00 	mov    %cx,0x358(%rsp)
  40bcaf:	00 
  40bcb0:	48 8b 05 71 6f 00 00 	mov    0x6f71(%rip),%rax        # 412c28 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x8>
  40bcb7:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40bcbb:	c5 fd 7f 84 24 60 03 	vmovdqa %ymm0,0x360(%rsp)
  40bcc2:	00 00 
  40bcc4:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40bccb:	00 
  40bccc:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40bcd3:	00 
  40bcd4:	48 03 78 e8          	add    -0x18(%rax),%rdi
  40bcd8:	48 8b 05 51 6f 00 00 	mov    0x6f51(%rip),%rax        # 412c30 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  40bcdf:	31 f6                	xor    %esi,%esi
  40bce1:	48 c7 84 24 78 02 00 	movq   $0x412b90,0x278(%rsp)
  40bce8:	00 90 2b 41 00 
  40bced:	48 c7 84 24 50 03 00 	movq   $0x0,0x350(%rsp)
  40bcf4:	00 00 00 00 00 
  40bcf9:	48 89 07             	mov    %rax,(%rdi)
  40bcfc:	c5 f8 77             	vzeroupper 
  40bcff:	e8 5c 76 ff ff       	callq  403360 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@plt>
  40bd04:	48 8d bc 24 88 01 00 	lea    0x188(%rsp),%rdi
  40bd0b:	00 
  40bd0c:	48 c7 84 24 80 01 00 	movq   $0x412d28,0x180(%rsp)
  40bd13:	00 28 2d 41 00 
  40bd18:	48 c7 84 24 78 02 00 	movq   $0x412d50,0x278(%rsp)
  40bd1f:	00 50 2d 41 00 
  40bd24:	e8 c7 75 ff ff       	callq  4032f0 <_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev@plt>
  40bd29:	48 8d b4 24 88 01 00 	lea    0x188(%rsp),%rsi
  40bd30:	00 
  40bd31:	48 8d bc 24 78 02 00 	lea    0x278(%rsp),%rdi
  40bd38:	00 
  40bd39:	e8 22 76 ff ff       	callq  403360 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@plt>
  40bd3e:	ba 10 00 00 00       	mov    $0x10,%edx
  40bd43:	4c 89 e6             	mov    %r12,%rsi
  40bd46:	48 8d bc 24 88 01 00 	lea    0x188(%rsp),%rdi
  40bd4d:	00 
  40bd4e:	e8 3d 75 ff ff       	callq  403290 <_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode@plt>
  40bd53:	48 8b 94 24 80 01 00 	mov    0x180(%rsp),%rdx
  40bd5a:	00 
  40bd5b:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40bd62:	00 
  40bd63:	48 03 7a e8          	add    -0x18(%rdx),%rdi
  40bd67:	48 85 c0             	test   %rax,%rax
  40bd6a:	0f 84 74 15 00 00    	je     40d2e4 <_Z6windowid+0x1f04>
  40bd70:	31 f6                	xor    %esi,%esi
  40bd72:	e8 c9 76 ff ff       	callq  403440 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt>
  40bd77:	ba 28 2d 41 00       	mov    $0x412d28,%edx
  40bd7c:	b8 a0 2c 41 00       	mov    $0x412ca0,%eax
  40bd81:	c4 e1 f9 6e d2       	vmovq  %rdx,%xmm2
  40bd86:	c4 e3 e9 22 c8 01    	vpinsrq $0x1,%rax,%xmm2,%xmm1
  40bd8c:	be 31 00 00 00       	mov    $0x31,%esi
  40bd91:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40bd98:	00 
  40bd99:	c5 f9 7f 4c 24 10    	vmovdqa %xmm1,0x10(%rsp)
  40bd9f:	e8 8c 72 ff ff       	callq  403030 <_ZNSo3putEc@plt>
  40bda4:	c5 f9 6f 74 24 10    	vmovdqa 0x10(%rsp),%xmm6
  40bdaa:	48 8d bc 24 88 01 00 	lea    0x188(%rsp),%rdi
  40bdb1:	00 
  40bdb2:	48 c7 84 24 78 02 00 	movq   $0x412d50,0x278(%rsp)
  40bdb9:	00 50 2d 41 00 
  40bdbe:	c5 f9 7f b4 24 80 01 	vmovdqa %xmm6,0x180(%rsp)
  40bdc5:	00 00 
  40bdc7:	e8 a4 72 ff ff       	callq  403070 <_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv@plt>
  40bdcc:	48 8d bc 24 f0 01 00 	lea    0x1f0(%rsp),%rdi
  40bdd3:	00 
  40bdd4:	e8 c7 76 ff ff       	callq  4034a0 <_ZNSt12__basic_fileIcED1Ev@plt>
  40bdd9:	48 8d bc 24 c0 01 00 	lea    0x1c0(%rsp),%rdi
  40bde0:	00 
  40bde1:	48 c7 84 24 88 01 00 	movq   $0x412bb0,0x188(%rsp)
  40bde8:	00 b0 2b 41 00 
  40bded:	e8 8e 75 ff ff       	callq  403380 <_ZNSt6localeD1Ev@plt>
  40bdf2:	48 8b 05 2f 6e 00 00 	mov    0x6e2f(%rip),%rax        # 412c28 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x8>
  40bdf9:	48 8b 0d 30 6e 00 00 	mov    0x6e30(%rip),%rcx        # 412c30 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  40be00:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40be07:	00 
  40be08:	48 8b 40 e8          	mov    -0x18(%rax),%rax
  40be0c:	48 8d bc 24 78 02 00 	lea    0x278(%rsp),%rdi
  40be13:	00 
  40be14:	48 89 8c 04 80 01 00 	mov    %rcx,0x180(%rsp,%rax,1)
  40be1b:	00 
  40be1c:	48 c7 84 24 78 02 00 	movq   $0x412b90,0x278(%rsp)
  40be23:	00 90 2b 41 00 
  40be28:	e8 d3 72 ff ff       	callq  403100 <_ZNSt8ios_baseD2Ev@plt>
  40be2d:	48 8b b4 24 70 01 00 	mov    0x170(%rsp),%rsi
  40be34:	00 
  40be35:	48 85 f6             	test   %rsi,%rsi
  40be38:	74 0d                	je     40be47 <_Z6windowid+0xa67>
  40be3a:	48 8d bc 24 70 01 00 	lea    0x170(%rsp),%rdi
  40be41:	00 
  40be42:	e8 59 72 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40be47:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  40be4e:	00 
  40be4f:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40be56:	00 
  40be57:	48 39 c7             	cmp    %rax,%rdi
  40be5a:	74 11                	je     40be6d <_Z6windowid+0xa8d>
  40be5c:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  40be63:	00 
  40be64:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40be68:	e8 63 74 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40be6d:	48 8b b4 24 40 01 00 	mov    0x140(%rsp),%rsi
  40be74:	00 
  40be75:	48 85 f6             	test   %rsi,%rsi
  40be78:	74 0d                	je     40be87 <_Z6windowid+0xaa7>
  40be7a:	48 8d bc 24 40 01 00 	lea    0x140(%rsp),%rdi
  40be81:	00 
  40be82:	e8 19 72 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40be87:	48 8b bc 24 20 01 00 	mov    0x120(%rsp),%rdi
  40be8e:	00 
  40be8f:	48 8d 84 24 30 01 00 	lea    0x130(%rsp),%rax
  40be96:	00 
  40be97:	48 39 c7             	cmp    %rax,%rdi
  40be9a:	74 11                	je     40bead <_Z6windowid+0xacd>
  40be9c:	48 8b 84 24 30 01 00 	mov    0x130(%rsp),%rax
  40bea3:	00 
  40bea4:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40bea8:	e8 23 74 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40bead:	48 8b bc 24 d0 00 00 	mov    0xd0(%rsp),%rdi
  40beb4:	00 
  40beb5:	4c 39 ff             	cmp    %r15,%rdi
  40beb8:	74 11                	je     40becb <_Z6windowid+0xaeb>
  40beba:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  40bec1:	00 
  40bec2:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40bec6:	e8 05 74 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40becb:	48 8b bc 24 90 00 00 	mov    0x90(%rsp),%rdi
  40bed2:	00 
  40bed3:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40beda:	00 
  40bedb:	48 39 c7             	cmp    %rax,%rdi
  40bede:	74 11                	je     40bef1 <_Z6windowid+0xb11>
  40bee0:	48 8b 84 24 a0 00 00 	mov    0xa0(%rsp),%rax
  40bee7:	00 
  40bee8:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40beec:	e8 df 73 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40bef1:	48 8b bc 24 b0 00 00 	mov    0xb0(%rsp),%rdi
  40bef8:	00 
  40bef9:	48 8d 84 24 c0 00 00 	lea    0xc0(%rsp),%rax
  40bf00:	00 
  40bf01:	48 39 c7             	cmp    %rax,%rdi
  40bf04:	74 11                	je     40bf17 <_Z6windowid+0xb37>
  40bf06:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
  40bf0d:	00 
  40bf0e:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40bf12:	e8 b9 73 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40bf17:	4c 8b 6c 24 70       	mov    0x70(%rsp),%r13
  40bf1c:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40bf23:	00 
  40bf24:	4c 8b 64 24 78       	mov    0x78(%rsp),%r12
  40bf29:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40bf30:	00 
  40bf31:	4c 89 e8             	mov    %r13,%rax
  40bf34:	4c 01 e0             	add    %r12,%rax
  40bf37:	74 09                	je     40bf42 <_Z6windowid+0xb62>
  40bf39:	4d 85 ed             	test   %r13,%r13
  40bf3c:	0f 84 f2 15 00 00    	je     40d534 <_Z6windowid+0x2154>
  40bf42:	4c 89 a4 24 80 01 00 	mov    %r12,0x180(%rsp)
  40bf49:	00 
  40bf4a:	49 83 fc 0f          	cmp    $0xf,%r12
  40bf4e:	0f 87 74 12 00 00    	ja     40d1c8 <_Z6windowid+0x1de8>
  40bf54:	49 83 fc 01          	cmp    $0x1,%r12
  40bf58:	0f 85 5c 11 00 00    	jne    40d0ba <_Z6windowid+0x1cda>
  40bf5e:	41 0f b6 45 00       	movzbl 0x0(%r13),%eax
  40bf63:	88 84 24 60 01 00 00 	mov    %al,0x160(%rsp)
  40bf6a:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40bf71:	00 
  40bf72:	4c 89 a4 24 58 01 00 	mov    %r12,0x158(%rsp)
  40bf79:	00 
  40bf7a:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40bf7f:	48 b8 ff ff ff ff ff 	movabs $0x3fffffffffffffff,%rax
  40bf86:	ff ff 3f 
  40bf89:	48 2b 84 24 58 01 00 	sub    0x158(%rsp),%rax
  40bf90:	00 
  40bf91:	48 83 f8 05          	cmp    $0x5,%rax
  40bf95:	0f 86 a3 15 00 00    	jbe    40d53e <_Z6windowid+0x215e>
  40bf9b:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40bfa0:	ba 06 00 00 00       	mov    $0x6,%edx
  40bfa5:	be 46 00 41 00       	mov    $0x410046,%esi
  40bfaa:	e8 41 71 ff ff       	callq  4030f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@plt>
  40bfaf:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40bfb6:	00 
  40bfb7:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40bfbe:	00 
  40bfbf:	48 8b 84 24 50 01 00 	mov    0x150(%rsp),%rax
  40bfc6:	00 
  40bfc7:	48 8d 8c 24 60 01 00 	lea    0x160(%rsp),%rcx
  40bfce:	00 
  40bfcf:	48 39 c8             	cmp    %rcx,%rax
  40bfd2:	0f 84 59 13 00 00    	je     40d331 <_Z6windowid+0x1f51>
  40bfd8:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40bfdf:	00 
  40bfe0:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  40bfe7:	00 
  40bfe8:	48 89 84 24 90 01 00 	mov    %rax,0x190(%rsp)
  40bfef:	00 
  40bff0:	48 8b 84 24 58 01 00 	mov    0x158(%rsp),%rax
  40bff7:	00 
  40bff8:	48 8d bc 24 a0 01 00 	lea    0x1a0(%rsp),%rdi
  40bfff:	00 
  40c000:	48 89 84 24 88 01 00 	mov    %rax,0x188(%rsp)
  40c007:	00 
  40c008:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40c00f:	00 
  40c010:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40c017:	00 
  40c018:	48 c7 84 24 58 01 00 	movq   $0x0,0x158(%rsp)
  40c01f:	00 00 00 00 00 
  40c024:	c6 84 24 60 01 00 00 	movb   $0x0,0x160(%rsp)
  40c02b:	00 
  40c02c:	e8 7f 70 ff ff       	callq  4030b0 <_ZNSt10filesystem7__cxx114path5_ListC1Ev@plt>
  40c031:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40c038:	00 
  40c039:	e8 22 72 ff ff       	callq  403260 <_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@plt>
  40c03e:	4c 8b ac 24 f0 00 00 	mov    0xf0(%rsp),%r13
  40c045:	00 
  40c046:	48 8d 84 24 30 01 00 	lea    0x130(%rsp),%rax
  40c04d:	00 
  40c04e:	4c 8b a4 24 f8 00 00 	mov    0xf8(%rsp),%r12
  40c055:	00 
  40c056:	48 89 84 24 20 01 00 	mov    %rax,0x120(%rsp)
  40c05d:	00 
  40c05e:	4c 89 e8             	mov    %r13,%rax
  40c061:	4c 01 e0             	add    %r12,%rax
  40c064:	74 09                	je     40c06f <_Z6windowid+0xc8f>
  40c066:	4d 85 ed             	test   %r13,%r13
  40c069:	0f 84 d9 14 00 00    	je     40d548 <_Z6windowid+0x2168>
  40c06f:	4c 89 a4 24 d0 00 00 	mov    %r12,0xd0(%rsp)
  40c076:	00 
  40c077:	49 83 fc 0f          	cmp    $0xf,%r12
  40c07b:	0f 87 e7 0f 00 00    	ja     40d068 <_Z6windowid+0x1c88>
  40c081:	49 83 fc 01          	cmp    $0x1,%r12
  40c085:	0f 85 c7 0f 00 00    	jne    40d052 <_Z6windowid+0x1c72>
  40c08b:	41 0f b6 45 00       	movzbl 0x0(%r13),%eax
  40c090:	88 84 24 30 01 00 00 	mov    %al,0x130(%rsp)
  40c097:	48 8d 84 24 30 01 00 	lea    0x130(%rsp),%rax
  40c09e:	00 
  40c09f:	4c 89 a4 24 28 01 00 	mov    %r12,0x128(%rsp)
  40c0a6:	00 
  40c0a7:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40c0ac:	48 8d b4 24 10 01 00 	lea    0x110(%rsp),%rsi
  40c0b3:	00 
  40c0b4:	48 8d bc 24 40 01 00 	lea    0x140(%rsp),%rdi
  40c0bb:	00 
  40c0bc:	e8 ff 73 ff ff       	callq  4034c0 <_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_@plt>
  40c0c1:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40c0c8:	00 
  40c0c9:	48 8d bc 24 20 01 00 	lea    0x120(%rsp),%rdi
  40c0d0:	00 
  40c0d1:	e8 aa 6f ff ff       	callq  403080 <_ZNSt10filesystem7__cxx114pathdVERKS1_@plt>
  40c0d6:	48 8b b4 24 a0 01 00 	mov    0x1a0(%rsp),%rsi
  40c0dd:	00 
  40c0de:	48 85 f6             	test   %rsi,%rsi
  40c0e1:	74 0d                	je     40c0f0 <_Z6windowid+0xd10>
  40c0e3:	48 8d bc 24 a0 01 00 	lea    0x1a0(%rsp),%rdi
  40c0ea:	00 
  40c0eb:	e8 b0 6f ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40c0f0:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  40c0f7:	00 
  40c0f8:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40c0ff:	00 
  40c100:	48 39 c7             	cmp    %rax,%rdi
  40c103:	74 11                	je     40c116 <_Z6windowid+0xd36>
  40c105:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  40c10c:	00 
  40c10d:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40c111:	e8 ba 71 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40c116:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  40c11d:	00 
  40c11e:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40c125:	00 
  40c126:	48 39 c7             	cmp    %rax,%rdi
  40c129:	74 11                	je     40c13c <_Z6windowid+0xd5c>
  40c12b:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  40c132:	00 
  40c133:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40c137:	e8 94 71 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40c13c:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40c140:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40c147:	00 
  40c148:	bf 01 00 00 00       	mov    $0x1,%edi
  40c14d:	c5 f9 7f 84 24 80 01 	vmovdqa %xmm0,0x180(%rsp)
  40c154:	00 00 
  40c156:	e8 45 71 ff ff       	callq  4032a0 <clock_gettime@plt>
  40c15b:	48 69 94 24 80 01 00 	imul   $0x3b9aca00,0x180(%rsp),%rdx
  40c162:	00 00 ca 9a 3b 
  40c167:	48 b8 00 b0 8e f0 1b 	movabs $0x1bf08eb000,%rax
  40c16e:	00 00 00 
  40c171:	48 03 84 24 88 01 00 	add    0x188(%rsp),%rax
  40c178:	00 
  40c179:	48 01 d0             	add    %rdx,%rax
  40c17c:	48 83 7c 24 48 00    	cmpq   $0x0,0x48(%rsp)
  40c182:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
  40c187:	0f 85 dd 08 00 00    	jne    40ca6a <_Z6windowid+0x168a>
  40c18d:	8b 44 24 28          	mov    0x28(%rsp),%eax
  40c191:	49 bd 4b 59 86 38 d6 	movabs $0x346dc5d63886594b,%r13
  40c198:	c5 6d 34 
  40c19b:	ff c8                	dec    %eax
  40c19d:	89 44 24 40          	mov    %eax,0x40(%rsp)
  40c1a1:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40c1a8:	48 83 7c 24 28 00    	cmpq   $0x0,0x28(%rsp)
  40c1ae:	0f 8e b0 04 00 00    	jle    40c664 <_Z6windowid+0x1284>
  40c1b4:	8b 44 24 40          	mov    0x40(%rsp),%eax
  40c1b8:	c6 44 24 47 01       	movb   $0x1,0x47(%rsp)
  40c1bd:	48 ff c0             	inc    %rax
  40c1c0:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
  40c1c5:	41 be 01 00 00 00    	mov    $0x1,%r14d
  40c1cb:	bb 01 00 00 00       	mov    $0x1,%ebx
  40c1d0:	48 8d 84 24 c0 00 00 	lea    0xc0(%rsp),%rax
  40c1d7:	00 
  40c1d8:	89 de                	mov    %ebx,%esi
  40c1da:	ba 2d 00 00 00       	mov    $0x2d,%edx
  40c1df:	48 8d bc 24 b0 00 00 	lea    0xb0(%rsp),%rdi
  40c1e6:	00 
  40c1e7:	44 89 74 24 48       	mov    %r14d,0x48(%rsp)
  40c1ec:	48 89 84 24 b0 00 00 	mov    %rax,0xb0(%rsp)
  40c1f3:	00 
  40c1f4:	45 8d 66 ff          	lea    -0x1(%r14),%r12d
  40c1f8:	e8 13 71 ff ff       	callq  403310 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@plt>
  40c1fd:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
  40c204:	00 
  40c205:	ff cb                	dec    %ebx
  40c207:	41 83 fc 63          	cmp    $0x63,%r12d
  40c20b:	76 49                	jbe    40c256 <_Z6windowid+0xe76>
  40c20d:	0f 1f 00             	nopl   (%rax)
  40c210:	44 89 e2             	mov    %r12d,%edx
  40c213:	48 69 d2 1f 85 eb 51 	imul   $0x51eb851f,%rdx,%rdx
  40c21a:	44 89 e0             	mov    %r12d,%eax
  40c21d:	48 c1 ea 25          	shr    $0x25,%rdx
  40c221:	6b f2 64             	imul   $0x64,%edx,%esi
  40c224:	29 f0                	sub    %esi,%eax
  40c226:	01 c0                	add    %eax,%eax
  40c228:	8d 78 01             	lea    0x1(%rax),%edi
  40c22b:	0f b6 bf 20 06 41 00 	movzbl 0x410620(%rdi),%edi
  40c232:	0f b6 80 20 06 41 00 	movzbl 0x410620(%rax),%eax
  40c239:	44 89 e6             	mov    %r12d,%esi
  40c23c:	41 89 d4             	mov    %edx,%r12d
  40c23f:	89 da                	mov    %ebx,%edx
  40c241:	40 88 3c 11          	mov    %dil,(%rcx,%rdx,1)
  40c245:	8d 53 ff             	lea    -0x1(%rbx),%edx
  40c248:	88 04 11             	mov    %al,(%rcx,%rdx,1)
  40c24b:	83 eb 02             	sub    $0x2,%ebx
  40c24e:	81 fe 0f 27 00 00    	cmp    $0x270f,%esi
  40c254:	77 ba                	ja     40c210 <_Z6windowid+0xe30>
  40c256:	41 8d 44 24 30       	lea    0x30(%r12),%eax
  40c25b:	41 83 fc 09          	cmp    $0x9,%r12d
  40c25f:	76 1b                	jbe    40c27c <_Z6windowid+0xe9c>
  40c261:	45 01 e4             	add    %r12d,%r12d
  40c264:	41 8d 44 24 01       	lea    0x1(%r12),%eax
  40c269:	0f b6 80 20 06 41 00 	movzbl 0x410620(%rax),%eax
  40c270:	88 41 01             	mov    %al,0x1(%rcx)
  40c273:	41 0f b6 84 24 20 06 	movzbl 0x410620(%r12),%eax
  40c27a:	41 00 
  40c27c:	88 01                	mov    %al,(%rcx)
  40c27e:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40c285:	00 
  40c286:	48 89 84 24 90 00 00 	mov    %rax,0x90(%rsp)
  40c28d:	00 
  40c28e:	48 8b 5c 24 70       	mov    0x70(%rsp),%rbx
  40c293:	4c 8b 64 24 78       	mov    0x78(%rsp),%r12
  40c298:	48 89 d8             	mov    %rbx,%rax
  40c29b:	4c 01 e0             	add    %r12,%rax
  40c29e:	74 09                	je     40c2a9 <_Z6windowid+0xec9>
  40c2a0:	48 85 db             	test   %rbx,%rbx
  40c2a3:	0f 84 af 12 00 00    	je     40d558 <_Z6windowid+0x2178>
  40c2a9:	4c 89 a4 24 80 01 00 	mov    %r12,0x180(%rsp)
  40c2b0:	00 
  40c2b1:	49 83 fc 0f          	cmp    $0xf,%r12
  40c2b5:	0f 87 95 08 00 00    	ja     40cb50 <_Z6windowid+0x1770>
  40c2bb:	49 83 fc 01          	cmp    $0x1,%r12
  40c2bf:	0f 85 4b 08 00 00    	jne    40cb10 <_Z6windowid+0x1730>
  40c2c5:	0f b6 03             	movzbl (%rbx),%eax
  40c2c8:	88 84 24 a0 00 00 00 	mov    %al,0xa0(%rsp)
  40c2cf:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40c2d6:	00 
  40c2d7:	4c 89 a4 24 98 00 00 	mov    %r12,0x98(%rsp)
  40c2de:	00 
  40c2df:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40c2e4:	48 b8 ff ff ff ff ff 	movabs $0x3fffffffffffffff,%rax
  40c2eb:	ff ff 3f 
  40c2ee:	48 2b 84 24 98 00 00 	sub    0x98(%rsp),%rax
  40c2f5:	00 
  40c2f6:	48 83 f8 05          	cmp    $0x5,%rax
  40c2fa:	0f 86 62 12 00 00    	jbe    40d562 <_Z6windowid+0x2182>
  40c300:	ba 06 00 00 00       	mov    $0x6,%edx
  40c305:	be 3f 00 41 00       	mov    $0x41003f,%esi
  40c30a:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
  40c311:	00 
  40c312:	e8 d9 6d ff ff       	callq  4030f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@plt>
  40c317:	48 8b 8c 24 90 00 00 	mov    0x90(%rsp),%rcx
  40c31e:	00 
  40c31f:	48 8d 9c 24 a0 00 00 	lea    0xa0(%rsp),%rbx
  40c326:	00 
  40c327:	4c 8b 84 24 98 00 00 	mov    0x98(%rsp),%r8
  40c32e:	00 
  40c32f:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
  40c336:	00 
  40c337:	48 39 d9             	cmp    %rbx,%rcx
  40c33a:	bf 0f 00 00 00       	mov    $0xf,%edi
  40c33f:	48 0f 45 bc 24 a0 00 	cmovne 0xa0(%rsp),%rdi
  40c346:	00 00 
  40c348:	49 8d 04 10          	lea    (%r8,%rdx,1),%rax
  40c34c:	48 8b b4 24 b0 00 00 	mov    0xb0(%rsp),%rsi
  40c353:	00 
  40c354:	48 39 f8             	cmp    %rdi,%rax
  40c357:	76 22                	jbe    40c37b <_Z6windowid+0xf9b>
  40c359:	48 8d 9c 24 c0 00 00 	lea    0xc0(%rsp),%rbx
  40c360:	00 
  40c361:	48 39 de             	cmp    %rbx,%rsi
  40c364:	bf 0f 00 00 00       	mov    $0xf,%edi
  40c369:	48 0f 45 bc 24 c0 00 	cmovne 0xc0(%rsp),%rdi
  40c370:	00 00 
  40c372:	48 39 f8             	cmp    %rdi,%rax
  40c375:	0f 86 cd 08 00 00    	jbe    40cc48 <_Z6windowid+0x1868>
  40c37b:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
  40c382:	00 
  40c383:	e8 68 6d ff ff       	callq  4030f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@plt>
  40c388:	4c 89 bc 24 d0 00 00 	mov    %r15,0xd0(%rsp)
  40c38f:	00 
  40c390:	48 8d 50 10          	lea    0x10(%rax),%rdx
  40c394:	48 8b 08             	mov    (%rax),%rcx
  40c397:	48 39 d1             	cmp    %rdx,%rcx
  40c39a:	0f 84 70 08 00 00    	je     40cc10 <_Z6windowid+0x1830>
  40c3a0:	48 89 8c 24 d0 00 00 	mov    %rcx,0xd0(%rsp)
  40c3a7:	00 
  40c3a8:	48 8b 48 10          	mov    0x10(%rax),%rcx
  40c3ac:	48 89 8c 24 e0 00 00 	mov    %rcx,0xe0(%rsp)
  40c3b3:	00 
  40c3b4:	48 8b 48 08          	mov    0x8(%rax),%rcx
  40c3b8:	48 89 8c 24 d8 00 00 	mov    %rcx,0xd8(%rsp)
  40c3bf:	00 
  40c3c0:	48 89 10             	mov    %rdx,(%rax)
  40c3c3:	c6 40 10 00          	movb   $0x0,0x10(%rax)
  40c3c7:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
  40c3ce:	00 
  40c3cf:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40c3d6:	00 
  40c3d7:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40c3de:	00 
  40c3df:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
  40c3e6:	00 
  40c3e7:	4c 39 f8             	cmp    %r15,%rax
  40c3ea:	0f 84 08 08 00 00    	je     40cbf8 <_Z6windowid+0x1818>
  40c3f0:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40c3f7:	00 
  40c3f8:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  40c3ff:	00 
  40c400:	48 89 84 24 60 01 00 	mov    %rax,0x160(%rsp)
  40c407:	00 
  40c408:	48 8b 84 24 d8 00 00 	mov    0xd8(%rsp),%rax
  40c40f:	00 
  40c410:	48 8d bc 24 70 01 00 	lea    0x170(%rsp),%rdi
  40c417:	00 
  40c418:	48 89 84 24 58 01 00 	mov    %rax,0x158(%rsp)
  40c41f:	00 
  40c420:	4c 89 bc 24 d0 00 00 	mov    %r15,0xd0(%rsp)
  40c427:	00 
  40c428:	48 c7 84 24 d8 00 00 	movq   $0x0,0xd8(%rsp)
  40c42f:	00 00 00 00 00 
  40c434:	c6 84 24 e0 00 00 00 	movb   $0x0,0xe0(%rsp)
  40c43b:	00 
  40c43c:	e8 6f 6c ff ff       	callq  4030b0 <_ZNSt10filesystem7__cxx114path5_ListC1Ev@plt>
  40c441:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40c446:	e8 15 6e ff ff       	callq  403260 <_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@plt>
  40c44b:	48 8b 9c 24 f0 00 00 	mov    0xf0(%rsp),%rbx
  40c452:	00 
  40c453:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40c45a:	00 
  40c45b:	4c 8b a4 24 f8 00 00 	mov    0xf8(%rsp),%r12
  40c462:	00 
  40c463:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40c46a:	00 
  40c46b:	48 89 d8             	mov    %rbx,%rax
  40c46e:	4c 01 e0             	add    %r12,%rax
  40c471:	74 09                	je     40c47c <_Z6windowid+0x109c>
  40c473:	48 85 db             	test   %rbx,%rbx
  40c476:	0f 84 f0 10 00 00    	je     40d56c <_Z6windowid+0x218c>
  40c47c:	4c 89 64 24 68       	mov    %r12,0x68(%rsp)
  40c481:	49 83 fc 0f          	cmp    $0xf,%r12
  40c485:	0f 87 1d 07 00 00    	ja     40cba8 <_Z6windowid+0x17c8>
  40c48b:	49 83 fc 01          	cmp    $0x1,%r12
  40c48f:	0f 85 9b 06 00 00    	jne    40cb30 <_Z6windowid+0x1750>
  40c495:	0f b6 03             	movzbl (%rbx),%eax
  40c498:	88 84 24 90 01 00 00 	mov    %al,0x190(%rsp)
  40c49f:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40c4a6:	00 
  40c4a7:	4c 89 a4 24 88 01 00 	mov    %r12,0x188(%rsp)
  40c4ae:	00 
  40c4af:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40c4b4:	48 8d b4 24 10 01 00 	lea    0x110(%rsp),%rsi
  40c4bb:	00 
  40c4bc:	48 8d bc 24 a0 01 00 	lea    0x1a0(%rsp),%rdi
  40c4c3:	00 
  40c4c4:	e8 f7 6f ff ff       	callq  4034c0 <_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_@plt>
  40c4c9:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
  40c4ce:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40c4d5:	00 
  40c4d6:	e8 a5 6b ff ff       	callq  403080 <_ZNSt10filesystem7__cxx114pathdVERKS1_@plt>
  40c4db:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40c4e2:	00 
  40c4e3:	e8 38 6c ff ff       	callq  403120 <_ZNSt10filesystem6statusERKNS_7__cxx114pathE@plt>
  40c4e8:	ff c0                	inc    %eax
  40c4ea:	3c 01                	cmp    $0x1,%al
  40c4ec:	48 8b b4 24 a0 01 00 	mov    0x1a0(%rsp),%rsi
  40c4f3:	00 
  40c4f4:	0f 97 c0             	seta   %al
  40c4f7:	20 44 24 47          	and    %al,0x47(%rsp)
  40c4fb:	48 85 f6             	test   %rsi,%rsi
  40c4fe:	74 0d                	je     40c50d <_Z6windowid+0x112d>
  40c500:	48 8d bc 24 a0 01 00 	lea    0x1a0(%rsp),%rdi
  40c507:	00 
  40c508:	e8 93 6b ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40c50d:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  40c514:	00 
  40c515:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40c51c:	00 
  40c51d:	48 39 c7             	cmp    %rax,%rdi
  40c520:	74 11                	je     40c533 <_Z6windowid+0x1153>
  40c522:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  40c529:	00 
  40c52a:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40c52e:	e8 9d 6d ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40c533:	48 8b b4 24 70 01 00 	mov    0x170(%rsp),%rsi
  40c53a:	00 
  40c53b:	48 85 f6             	test   %rsi,%rsi
  40c53e:	74 0d                	je     40c54d <_Z6windowid+0x116d>
  40c540:	48 8d bc 24 70 01 00 	lea    0x170(%rsp),%rdi
  40c547:	00 
  40c548:	e8 53 6b ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40c54d:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  40c554:	00 
  40c555:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40c55c:	00 
  40c55d:	48 39 c7             	cmp    %rax,%rdi
  40c560:	74 11                	je     40c573 <_Z6windowid+0x1193>
  40c562:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  40c569:	00 
  40c56a:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40c56e:	e8 5d 6d ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40c573:	48 8b bc 24 d0 00 00 	mov    0xd0(%rsp),%rdi
  40c57a:	00 
  40c57b:	4c 39 ff             	cmp    %r15,%rdi
  40c57e:	74 11                	je     40c591 <_Z6windowid+0x11b1>
  40c580:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  40c587:	00 
  40c588:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40c58c:	e8 3f 6d ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40c591:	48 8b bc 24 90 00 00 	mov    0x90(%rsp),%rdi
  40c598:	00 
  40c599:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40c5a0:	00 
  40c5a1:	48 39 c7             	cmp    %rax,%rdi
  40c5a4:	74 11                	je     40c5b7 <_Z6windowid+0x11d7>
  40c5a6:	48 8b 84 24 a0 00 00 	mov    0xa0(%rsp),%rax
  40c5ad:	00 
  40c5ae:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40c5b2:	e8 19 6d ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40c5b7:	48 8b bc 24 b0 00 00 	mov    0xb0(%rsp),%rdi
  40c5be:	00 
  40c5bf:	48 8d 84 24 c0 00 00 	lea    0xc0(%rsp),%rax
  40c5c6:	00 
  40c5c7:	48 39 c7             	cmp    %rax,%rdi
  40c5ca:	74 11                	je     40c5dd <_Z6windowid+0x11fd>
  40c5cc:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
  40c5d3:	00 
  40c5d4:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40c5d8:	e8 f3 6c ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40c5dd:	4c 39 74 24 38       	cmp    %r14,0x38(%rsp)
  40c5e2:	0f 84 b0 06 00 00    	je     40cc98 <_Z6windowid+0x18b8>
  40c5e8:	49 83 fe 09          	cmp    $0x9,%r14
  40c5ec:	0f 86 84 0f 00 00    	jbe    40d576 <_Z6windowid+0x2196>
  40c5f2:	8b 44 24 48          	mov    0x48(%rsp),%eax
  40c5f6:	83 f8 63             	cmp    $0x63,%eax
  40c5f9:	0f 86 f7 09 00 00    	jbe    40cff6 <_Z6windowid+0x1c16>
  40c5ff:	3d e7 03 00 00       	cmp    $0x3e7,%eax
  40c604:	0f 86 06 0a 00 00    	jbe    40d010 <_Z6windowid+0x1c30>
  40c60a:	3d 0f 27 00 00       	cmp    $0x270f,%eax
  40c60f:	0f 86 ee 09 00 00    	jbe    40d003 <_Z6windowid+0x1c23>
  40c615:	4c 89 f2             	mov    %r14,%rdx
  40c618:	bb 01 00 00 00       	mov    $0x1,%ebx
  40c61d:	eb 22                	jmp    40c641 <_Z6windowid+0x1261>
  40c61f:	90                   	nop
  40c620:	83 fa 63             	cmp    $0x63,%edx
  40c623:	0f 86 ff 05 00 00    	jbe    40cc28 <_Z6windowid+0x1848>
  40c629:	81 fa e7 03 00 00    	cmp    $0x3e7,%edx
  40c62f:	0f 86 03 06 00 00    	jbe    40cc38 <_Z6windowid+0x1858>
  40c635:	81 fa 0f 27 00 00    	cmp    $0x270f,%edx
  40c63b:	0f 86 47 06 00 00    	jbe    40cc88 <_Z6windowid+0x18a8>
  40c641:	48 89 d0             	mov    %rdx,%rax
  40c644:	48 89 d1             	mov    %rdx,%rcx
  40c647:	49 f7 e5             	mul    %r13
  40c64a:	89 d8                	mov    %ebx,%eax
  40c64c:	83 c3 04             	add    $0x4,%ebx
  40c64f:	48 c1 ea 0b          	shr    $0xb,%rdx
  40c653:	48 81 f9 9f 86 01 00 	cmp    $0x1869f,%rcx
  40c65a:	77 c4                	ja     40c620 <_Z6windowid+0x1240>
  40c65c:	49 ff c6             	inc    %r14
  40c65f:	e9 6c fb ff ff       	jmpq   40c1d0 <_Z6windowid+0xdf0>
  40c664:	4c 8b 6c 24 70       	mov    0x70(%rsp),%r13
  40c669:	4c 8b 64 24 78       	mov    0x78(%rsp),%r12
  40c66e:	4c 89 e8             	mov    %r13,%rax
  40c671:	4c 01 e0             	add    %r12,%rax
  40c674:	4c 89 bc 24 d0 00 00 	mov    %r15,0xd0(%rsp)
  40c67b:	00 
  40c67c:	74 09                	je     40c687 <_Z6windowid+0x12a7>
  40c67e:	4d 85 ed             	test   %r13,%r13
  40c681:	0f 84 85 0f 00 00    	je     40d60c <_Z6windowid+0x222c>
  40c687:	4c 89 a4 24 80 01 00 	mov    %r12,0x180(%rsp)
  40c68e:	00 
  40c68f:	49 83 fc 0f          	cmp    $0xf,%r12
  40c693:	0f 87 81 0d 00 00    	ja     40d41a <_Z6windowid+0x203a>
  40c699:	49 83 fc 01          	cmp    $0x1,%r12
  40c69d:	0f 84 b5 0c 00 00    	je     40d358 <_Z6windowid+0x1f78>
  40c6a3:	4d 85 e4             	test   %r12,%r12
  40c6a6:	0f 85 55 0e 00 00    	jne    40d501 <_Z6windowid+0x2121>
  40c6ac:	4c 89 f8             	mov    %r15,%rax
  40c6af:	4c 89 a4 24 d8 00 00 	mov    %r12,0xd8(%rsp)
  40c6b6:	00 
  40c6b7:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40c6bc:	48 b8 ff ff ff ff ff 	movabs $0x3fffffffffffffff,%rax
  40c6c3:	ff ff 3f 
  40c6c6:	48 2b 84 24 d8 00 00 	sub    0xd8(%rsp),%rax
  40c6cd:	00 
  40c6ce:	48 83 f8 03          	cmp    $0x3,%rax
  40c6d2:	0f 86 1f 0e 00 00    	jbe    40d4f7 <_Z6windowid+0x2117>
  40c6d8:	ba 04 00 00 00       	mov    $0x4,%edx
  40c6dd:	be 6b 00 41 00       	mov    $0x41006b,%esi
  40c6e2:	48 8d bc 24 d0 00 00 	lea    0xd0(%rsp),%rdi
  40c6e9:	00 
  40c6ea:	e8 01 6a ff ff       	callq  4030f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@plt>
  40c6ef:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40c6f6:	00 
  40c6f7:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40c6fe:	00 
  40c6ff:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
  40c706:	00 
  40c707:	4c 39 f8             	cmp    %r15,%rax
  40c70a:	0f 84 6c 0d 00 00    	je     40d47c <_Z6windowid+0x209c>
  40c710:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40c717:	00 
  40c718:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  40c71f:	00 
  40c720:	48 89 84 24 90 01 00 	mov    %rax,0x190(%rsp)
  40c727:	00 
  40c728:	48 8b 84 24 d8 00 00 	mov    0xd8(%rsp),%rax
  40c72f:	00 
  40c730:	48 8d bc 24 a0 01 00 	lea    0x1a0(%rsp),%rdi
  40c737:	00 
  40c738:	48 89 84 24 88 01 00 	mov    %rax,0x188(%rsp)
  40c73f:	00 
  40c740:	4c 89 bc 24 d0 00 00 	mov    %r15,0xd0(%rsp)
  40c747:	00 
  40c748:	48 c7 84 24 d8 00 00 	movq   $0x0,0xd8(%rsp)
  40c74f:	00 00 00 00 00 
  40c754:	c6 84 24 e0 00 00 00 	movb   $0x0,0xe0(%rsp)
  40c75b:	00 
  40c75c:	e8 4f 69 ff ff       	callq  4030b0 <_ZNSt10filesystem7__cxx114path5_ListC1Ev@plt>
  40c761:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40c768:	00 
  40c769:	e8 f2 6a ff ff       	callq  403260 <_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@plt>
  40c76e:	4c 8b ac 24 f0 00 00 	mov    0xf0(%rsp),%r13
  40c775:	00 
  40c776:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40c77d:	00 
  40c77e:	4c 8b a4 24 f8 00 00 	mov    0xf8(%rsp),%r12
  40c785:	00 
  40c786:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40c78d:	00 
  40c78e:	4c 89 e8             	mov    %r13,%rax
  40c791:	4c 01 e0             	add    %r12,%rax
  40c794:	74 09                	je     40c79f <_Z6windowid+0x13bf>
  40c796:	4d 85 ed             	test   %r13,%r13
  40c799:	0f 84 4e 0d 00 00    	je     40d4ed <_Z6windowid+0x210d>
  40c79f:	4c 89 a4 24 b0 00 00 	mov    %r12,0xb0(%rsp)
  40c7a6:	00 
  40c7a7:	49 83 fc 0f          	cmp    $0xf,%r12
  40c7ab:	0f 87 1a 0c 00 00    	ja     40d3cb <_Z6windowid+0x1feb>
  40c7b1:	49 83 fc 01          	cmp    $0x1,%r12
  40c7b5:	0f 85 fa 0b 00 00    	jne    40d3b5 <_Z6windowid+0x1fd5>
  40c7bb:	41 0f b6 45 00       	movzbl 0x0(%r13),%eax
  40c7c0:	88 84 24 60 01 00 00 	mov    %al,0x160(%rsp)
  40c7c7:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40c7ce:	00 
  40c7cf:	4c 89 a4 24 58 01 00 	mov    %r12,0x158(%rsp)
  40c7d6:	00 
  40c7d7:	42 c6 04 20 00       	movb   $0x0,(%rax,%r12,1)
  40c7dc:	48 8d b4 24 10 01 00 	lea    0x110(%rsp),%rsi
  40c7e3:	00 
  40c7e4:	48 8d bc 24 70 01 00 	lea    0x170(%rsp),%rdi
  40c7eb:	00 
  40c7ec:	e8 cf 6c ff ff       	callq  4034c0 <_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_@plt>
  40c7f1:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40c7f6:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40c7fd:	00 
  40c7fe:	e8 7d 68 ff ff       	callq  403080 <_ZNSt10filesystem7__cxx114pathdVERKS1_@plt>
  40c803:	48 8b b4 24 a0 01 00 	mov    0x1a0(%rsp),%rsi
  40c80a:	00 
  40c80b:	48 85 f6             	test   %rsi,%rsi
  40c80e:	74 0d                	je     40c81d <_Z6windowid+0x143d>
  40c810:	48 8d bc 24 a0 01 00 	lea    0x1a0(%rsp),%rdi
  40c817:	00 
  40c818:	e8 83 68 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40c81d:	48 8b bc 24 80 01 00 	mov    0x180(%rsp),%rdi
  40c824:	00 
  40c825:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40c82c:	00 
  40c82d:	48 39 c7             	cmp    %rax,%rdi
  40c830:	74 11                	je     40c843 <_Z6windowid+0x1463>
  40c832:	48 8b 84 24 90 01 00 	mov    0x190(%rsp),%rax
  40c839:	00 
  40c83a:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40c83e:	e8 8d 6a ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40c843:	48 8b bc 24 d0 00 00 	mov    0xd0(%rsp),%rdi
  40c84a:	00 
  40c84b:	4c 39 ff             	cmp    %r15,%rdi
  40c84e:	74 11                	je     40c861 <_Z6windowid+0x1481>
  40c850:	48 8b 84 24 e0 00 00 	mov    0xe0(%rsp),%rax
  40c857:	00 
  40c858:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40c85c:	e8 6f 6a ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40c861:	48 8d bc 24 78 02 00 	lea    0x278(%rsp),%rdi
  40c868:	00 
  40c869:	4c 8b a4 24 50 01 00 	mov    0x150(%rsp),%r12
  40c870:	00 
  40c871:	e8 5a 68 ff ff       	callq  4030d0 <_ZNSt8ios_baseC2Ev@plt>
  40c876:	31 d2                	xor    %edx,%edx
  40c878:	66 89 94 24 58 03 00 	mov    %dx,0x358(%rsp)
  40c87f:	00 
  40c880:	48 8b 05 a1 63 00 00 	mov    0x63a1(%rip),%rax        # 412c28 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x8>
  40c887:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40c88b:	c5 fd 7f 84 24 60 03 	vmovdqa %ymm0,0x360(%rsp)
  40c892:	00 00 
  40c894:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40c89b:	00 
  40c89c:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40c8a3:	00 
  40c8a4:	48 03 78 e8          	add    -0x18(%rax),%rdi
  40c8a8:	48 8b 05 81 63 00 00 	mov    0x6381(%rip),%rax        # 412c30 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  40c8af:	31 f6                	xor    %esi,%esi
  40c8b1:	48 c7 84 24 78 02 00 	movq   $0x412b90,0x278(%rsp)
  40c8b8:	00 90 2b 41 00 
  40c8bd:	48 c7 84 24 50 03 00 	movq   $0x0,0x350(%rsp)
  40c8c4:	00 00 00 00 00 
  40c8c9:	48 89 07             	mov    %rax,(%rdi)
  40c8cc:	c5 f8 77             	vzeroupper 
  40c8cf:	e8 8c 6a ff ff       	callq  403360 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@plt>
  40c8d4:	48 8d bc 24 88 01 00 	lea    0x188(%rsp),%rdi
  40c8db:	00 
  40c8dc:	48 c7 84 24 80 01 00 	movq   $0x412d28,0x180(%rsp)
  40c8e3:	00 28 2d 41 00 
  40c8e8:	48 c7 84 24 78 02 00 	movq   $0x412d50,0x278(%rsp)
  40c8ef:	00 50 2d 41 00 
  40c8f4:	e8 f7 69 ff ff       	callq  4032f0 <_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev@plt>
  40c8f9:	48 8d b4 24 88 01 00 	lea    0x188(%rsp),%rsi
  40c900:	00 
  40c901:	48 8d bc 24 78 02 00 	lea    0x278(%rsp),%rdi
  40c908:	00 
  40c909:	e8 52 6a ff ff       	callq  403360 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@plt>
  40c90e:	ba 10 00 00 00       	mov    $0x10,%edx
  40c913:	4c 89 e6             	mov    %r12,%rsi
  40c916:	48 8d bc 24 88 01 00 	lea    0x188(%rsp),%rdi
  40c91d:	00 
  40c91e:	e8 6d 69 ff ff       	callq  403290 <_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode@plt>
  40c923:	48 8b 94 24 80 01 00 	mov    0x180(%rsp),%rdx
  40c92a:	00 
  40c92b:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40c932:	00 
  40c933:	48 03 7a e8          	add    -0x18(%rdx),%rdi
  40c937:	48 85 c0             	test   %rax,%rax
  40c93a:	0f 84 2c 0b 00 00    	je     40d46c <_Z6windowid+0x208c>
  40c940:	31 f6                	xor    %esi,%esi
  40c942:	e8 f9 6a ff ff       	callq  403440 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt>
  40c947:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40c94b:	48 8d b4 24 d0 00 00 	lea    0xd0(%rsp),%rsi
  40c952:	00 
  40c953:	bf 01 00 00 00       	mov    $0x1,%edi
  40c958:	c5 f9 7f 84 24 d0 00 	vmovdqa %xmm0,0xd0(%rsp)
  40c95f:	00 00 
  40c961:	e8 3a 69 ff ff       	callq  4032a0 <clock_gettime@plt>
  40c966:	48 69 94 24 d0 00 00 	imul   $0x3b9aca00,0xd0(%rsp),%rdx
  40c96d:	00 00 ca 9a 3b 
  40c972:	48 8b 84 24 d8 00 00 	mov    0xd8(%rsp),%rax
  40c979:	00 
  40c97a:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40c981:	00 
  40c982:	48 8d b4 02 80 b2 e6 	lea    0xee6b280(%rdx,%rax,1),%rsi
  40c989:	0e 
  40c98a:	e8 51 68 ff ff       	callq  4031e0 <_ZNSo9_M_insertIyEERSoT_@plt>
  40c98f:	c5 f9 6f 7c 24 10    	vmovdqa 0x10(%rsp),%xmm7
  40c995:	48 8d bc 24 88 01 00 	lea    0x188(%rsp),%rdi
  40c99c:	00 
  40c99d:	48 c7 84 24 78 02 00 	movq   $0x412d50,0x278(%rsp)
  40c9a4:	00 50 2d 41 00 
  40c9a9:	c5 f9 7f bc 24 80 01 	vmovdqa %xmm7,0x180(%rsp)
  40c9b0:	00 00 
  40c9b2:	e8 b9 66 ff ff       	callq  403070 <_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv@plt>
  40c9b7:	48 8d bc 24 f0 01 00 	lea    0x1f0(%rsp),%rdi
  40c9be:	00 
  40c9bf:	e8 dc 6a ff ff       	callq  4034a0 <_ZNSt12__basic_fileIcED1Ev@plt>
  40c9c4:	48 8d bc 24 c0 01 00 	lea    0x1c0(%rsp),%rdi
  40c9cb:	00 
  40c9cc:	48 c7 84 24 88 01 00 	movq   $0x412bb0,0x188(%rsp)
  40c9d3:	00 b0 2b 41 00 
  40c9d8:	e8 a3 69 ff ff       	callq  403380 <_ZNSt6localeD1Ev@plt>
  40c9dd:	48 8b 05 44 62 00 00 	mov    0x6244(%rip),%rax        # 412c28 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x8>
  40c9e4:	48 8b 0d 45 62 00 00 	mov    0x6245(%rip),%rcx        # 412c30 <_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  40c9eb:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40c9f2:	00 
  40c9f3:	48 8b 40 e8          	mov    -0x18(%rax),%rax
  40c9f7:	48 8d bc 24 78 02 00 	lea    0x278(%rsp),%rdi
  40c9fe:	00 
  40c9ff:	48 89 8c 04 80 01 00 	mov    %rcx,0x180(%rsp,%rax,1)
  40ca06:	00 
  40ca07:	48 c7 84 24 78 02 00 	movq   $0x412b90,0x278(%rsp)
  40ca0e:	00 90 2b 41 00 
  40ca13:	e8 e8 66 ff ff       	callq  403100 <_ZNSt8ios_baseD2Ev@plt>
  40ca18:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40ca1d:	48 8d b4 24 20 01 00 	lea    0x120(%rsp),%rsi
  40ca24:	00 
  40ca25:	e8 96 67 ff ff       	callq  4031c0 <_ZNSt10filesystem6renameERKNS_7__cxx114pathES3_@plt>
  40ca2a:	48 8b b4 24 70 01 00 	mov    0x170(%rsp),%rsi
  40ca31:	00 
  40ca32:	48 85 f6             	test   %rsi,%rsi
  40ca35:	74 0d                	je     40ca44 <_Z6windowid+0x1664>
  40ca37:	48 8d bc 24 70 01 00 	lea    0x170(%rsp),%rdi
  40ca3e:	00 
  40ca3f:	e8 5c 66 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40ca44:	48 8b bc 24 50 01 00 	mov    0x150(%rsp),%rdi
  40ca4b:	00 
  40ca4c:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40ca53:	00 
  40ca54:	48 39 c7             	cmp    %rax,%rdi
  40ca57:	74 11                	je     40ca6a <_Z6windowid+0x168a>
  40ca59:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
  40ca60:	00 
  40ca61:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40ca65:	e8 66 68 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40ca6a:	48 8d bc 24 20 01 00 	lea    0x120(%rsp),%rdi
  40ca71:	00 
  40ca72:	e8 a9 66 ff ff       	callq  403120 <_ZNSt10filesystem6statusERKNS_7__cxx114pathE@plt>
  40ca77:	ff c0                	inc    %eax
  40ca79:	3c 01                	cmp    $0x1,%al
  40ca7b:	0f 87 a7 02 00 00    	ja     40cd28 <_Z6windowid+0x1948>
  40ca81:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40ca85:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40ca8c:	00 
  40ca8d:	bf 01 00 00 00       	mov    $0x1,%edi
  40ca92:	c5 f9 7f 84 24 80 01 	vmovdqa %xmm0,0x180(%rsp)
  40ca99:	00 00 
  40ca9b:	e8 00 68 ff ff       	callq  4032a0 <clock_gettime@plt>
  40caa0:	48 69 84 24 80 01 00 	imul   $0x3b9aca00,0x180(%rsp),%rax
  40caa7:	00 00 ca 9a 3b 
  40caac:	48 03 84 24 88 01 00 	add    0x188(%rsp),%rax
  40cab3:	00 
  40cab4:	48 39 44 24 30       	cmp    %rax,0x30(%rsp)
  40cab9:	0f 82 d1 71 ff ff    	jb     403c90 <_Z6windowid.cold+0x75e>
  40cabf:	48 c7 84 24 80 01 00 	movq   $0x0,0x180(%rsp)
  40cac6:	00 00 00 00 00 
  40cacb:	48 c7 84 24 88 01 00 	movq   $0x1e8480,0x188(%rsp)
  40cad2:	00 80 84 1e 00 
  40cad7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40cade:	00 00 
  40cae0:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40cae7:	00 
  40cae8:	48 89 f7             	mov    %rsi,%rdi
  40caeb:	e8 f0 65 ff ff       	callq  4030e0 <nanosleep@plt>
  40caf0:	83 f8 ff             	cmp    $0xffffffff,%eax
  40caf3:	0f 85 71 ff ff ff    	jne    40ca6a <_Z6windowid+0x168a>
  40caf9:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40cafe:	83 38 04             	cmpl   $0x4,(%rax)
  40cb01:	74 dd                	je     40cae0 <_Z6windowid+0x1700>
  40cb03:	e9 62 ff ff ff       	jmpq   40ca6a <_Z6windowid+0x168a>
  40cb08:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40cb0f:	00 
  40cb10:	4d 85 e4             	test   %r12,%r12
  40cb13:	0f 85 67 0a 00 00    	jne    40d580 <_Z6windowid+0x21a0>
  40cb19:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40cb20:	00 
  40cb21:	e9 b1 f7 ff ff       	jmpq   40c2d7 <_Z6windowid+0xef7>
  40cb26:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40cb2d:	00 00 00 
  40cb30:	4d 85 e4             	test   %r12,%r12
  40cb33:	0f 85 54 0a 00 00    	jne    40d58d <_Z6windowid+0x21ad>
  40cb39:	48 8d 84 24 90 01 00 	lea    0x190(%rsp),%rax
  40cb40:	00 
  40cb41:	e9 61 f9 ff ff       	jmpq   40c4a7 <_Z6windowid+0x10c7>
  40cb46:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40cb4d:	00 00 00 
  40cb50:	31 d2                	xor    %edx,%edx
  40cb52:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40cb59:	00 
  40cb5a:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
  40cb61:	00 
  40cb62:	e8 19 69 ff ff       	callq  403480 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40cb67:	48 89 84 24 90 00 00 	mov    %rax,0x90(%rsp)
  40cb6e:	00 
  40cb6f:	48 89 c7             	mov    %rax,%rdi
  40cb72:	48 8b 84 24 80 01 00 	mov    0x180(%rsp),%rax
  40cb79:	00 
  40cb7a:	48 89 84 24 a0 00 00 	mov    %rax,0xa0(%rsp)
  40cb81:	00 
  40cb82:	4c 89 e2             	mov    %r12,%rdx
  40cb85:	48 89 de             	mov    %rbx,%rsi
  40cb88:	e8 e3 66 ff ff       	callq  403270 <memcpy@plt>
  40cb8d:	4c 8b a4 24 80 01 00 	mov    0x180(%rsp),%r12
  40cb94:	00 
  40cb95:	48 8b 84 24 90 00 00 	mov    0x90(%rsp),%rax
  40cb9c:	00 
  40cb9d:	e9 35 f7 ff ff       	jmpq   40c2d7 <_Z6windowid+0xef7>
  40cba2:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40cba8:	31 d2                	xor    %edx,%edx
  40cbaa:	48 8d 74 24 68       	lea    0x68(%rsp),%rsi
  40cbaf:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40cbb6:	00 
  40cbb7:	e8 c4 68 ff ff       	callq  403480 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40cbbc:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40cbc3:	00 
  40cbc4:	48 89 c7             	mov    %rax,%rdi
  40cbc7:	48 8b 44 24 68       	mov    0x68(%rsp),%rax
  40cbcc:	48 89 84 24 90 01 00 	mov    %rax,0x190(%rsp)
  40cbd3:	00 
  40cbd4:	4c 89 e2             	mov    %r12,%rdx
  40cbd7:	48 89 de             	mov    %rbx,%rsi
  40cbda:	e8 91 66 ff ff       	callq  403270 <memcpy@plt>
  40cbdf:	4c 8b 64 24 68       	mov    0x68(%rsp),%r12
  40cbe4:	48 8b 84 24 80 01 00 	mov    0x180(%rsp),%rax
  40cbeb:	00 
  40cbec:	e9 b6 f8 ff ff       	jmpq   40c4a7 <_Z6windowid+0x10c7>
  40cbf1:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40cbf8:	c5 f9 6f 9c 24 e0 00 	vmovdqa 0xe0(%rsp),%xmm3
  40cbff:	00 00 
  40cc01:	c5 f9 7f 9c 24 60 01 	vmovdqa %xmm3,0x160(%rsp)
  40cc08:	00 00 
  40cc0a:	e9 f9 f7 ff ff       	jmpq   40c408 <_Z6windowid+0x1028>
  40cc0f:	90                   	nop
  40cc10:	c5 fa 6f 60 10       	vmovdqu 0x10(%rax),%xmm4
  40cc15:	c5 f9 7f a4 24 e0 00 	vmovdqa %xmm4,0xe0(%rsp)
  40cc1c:	00 00 
  40cc1e:	e9 91 f7 ff ff       	jmpq   40c3b4 <_Z6windowid+0xfd4>
  40cc23:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40cc28:	8d 58 05             	lea    0x5(%rax),%ebx
  40cc2b:	49 ff c6             	inc    %r14
  40cc2e:	e9 9d f5 ff ff       	jmpq   40c1d0 <_Z6windowid+0xdf0>
  40cc33:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40cc38:	8d 58 06             	lea    0x6(%rax),%ebx
  40cc3b:	49 ff c6             	inc    %r14
  40cc3e:	e9 8d f5 ff ff       	jmpq   40c1d0 <_Z6windowid+0xdf0>
  40cc43:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40cc48:	31 d2                	xor    %edx,%edx
  40cc4a:	31 f6                	xor    %esi,%esi
  40cc4c:	48 8d bc 24 b0 00 00 	lea    0xb0(%rsp),%rdi
  40cc53:	00 
  40cc54:	e8 87 67 ff ff       	callq  4033e0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@plt>
  40cc59:	4c 89 bc 24 d0 00 00 	mov    %r15,0xd0(%rsp)
  40cc60:	00 
  40cc61:	48 8d 50 10          	lea    0x10(%rax),%rdx
  40cc65:	48 8b 08             	mov    (%rax),%rcx
  40cc68:	48 39 d1             	cmp    %rdx,%rcx
  40cc6b:	0f 85 2f f7 ff ff    	jne    40c3a0 <_Z6windowid+0xfc0>
  40cc71:	c5 fa 6f 68 10       	vmovdqu 0x10(%rax),%xmm5
  40cc76:	c5 f9 7f ac 24 e0 00 	vmovdqa %xmm5,0xe0(%rsp)
  40cc7d:	00 00 
  40cc7f:	e9 30 f7 ff ff       	jmpq   40c3b4 <_Z6windowid+0xfd4>
  40cc84:	0f 1f 40 00          	nopl   0x0(%rax)
  40cc88:	8d 58 07             	lea    0x7(%rax),%ebx
  40cc8b:	49 ff c6             	inc    %r14
  40cc8e:	e9 3d f5 ff ff       	jmpq   40c1d0 <_Z6windowid+0xdf0>
  40cc93:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40cc98:	80 7c 24 47 00       	cmpb   $0x0,0x47(%rsp)
  40cc9d:	0f 85 c1 f9 ff ff    	jne    40c664 <_Z6windowid+0x1284>
  40cca3:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40cca7:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40ccae:	00 
  40ccaf:	bf 01 00 00 00       	mov    $0x1,%edi
  40ccb4:	c5 f9 7f 84 24 80 01 	vmovdqa %xmm0,0x180(%rsp)
  40ccbb:	00 00 
  40ccbd:	e8 de 65 ff ff       	callq  4032a0 <clock_gettime@plt>
  40ccc2:	48 69 84 24 80 01 00 	imul   $0x3b9aca00,0x180(%rsp),%rax
  40ccc9:	00 00 ca 9a 3b 
  40ccce:	48 03 84 24 88 01 00 	add    0x188(%rsp),%rax
  40ccd5:	00 
  40ccd6:	48 39 44 24 30       	cmp    %rax,0x30(%rsp)
  40ccdb:	0f 82 5d 6e ff ff    	jb     403b3e <_Z6windowid.cold+0x60c>
  40cce1:	48 c7 84 24 80 01 00 	movq   $0x0,0x180(%rsp)
  40cce8:	00 00 00 00 00 
  40cced:	48 c7 84 24 88 01 00 	movq   $0x1e8480,0x188(%rsp)
  40ccf4:	00 80 84 1e 00 
  40ccf9:	eb 13                	jmp    40cd0e <_Z6windowid+0x192e>
  40ccfb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40cd00:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40cd05:	83 38 04             	cmpl   $0x4,(%rax)
  40cd08:	0f 85 9a f4 ff ff    	jne    40c1a8 <_Z6windowid+0xdc8>
  40cd0e:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40cd15:	00 
  40cd16:	48 89 f7             	mov    %rsi,%rdi
  40cd19:	e8 c2 63 ff ff       	callq  4030e0 <nanosleep@plt>
  40cd1e:	83 f8 ff             	cmp    $0xffffffff,%eax
  40cd21:	74 dd                	je     40cd00 <_Z6windowid+0x1920>
  40cd23:	e9 80 f4 ff ff       	jmpq   40c1a8 <_Z6windowid+0xdc8>
  40cd28:	48 8d bc 24 80 02 00 	lea    0x280(%rsp),%rdi
  40cd2f:	00 
  40cd30:	4c 8b ac 24 20 01 00 	mov    0x120(%rsp),%r13
  40cd37:	00 
  40cd38:	e8 93 63 ff ff       	callq  4030d0 <_ZNSt8ios_baseC2Ev@plt>
  40cd3d:	31 c0                	xor    %eax,%eax
  40cd3f:	66 89 84 24 60 03 00 	mov    %ax,0x360(%rsp)
  40cd46:	00 
  40cd47:	48 8b 1d 2a 60 00 00 	mov    0x602a(%rip),%rbx        # 412d78 <_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x8>
  40cd4e:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40cd52:	c5 fe 7f 84 24 68 03 	vmovdqu %ymm0,0x368(%rsp)
  40cd59:	00 00 
  40cd5b:	48 8b 43 e8          	mov    -0x18(%rbx),%rax
  40cd5f:	4c 8b 25 1a 60 00 00 	mov    0x601a(%rip),%r12        # 412d80 <_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE@GLIBCXX_3.4+0x10>
  40cd66:	48 c7 84 24 80 02 00 	movq   $0x412b90,0x280(%rsp)
  40cd6d:	00 90 2b 41 00 
  40cd72:	48 c7 84 24 58 03 00 	movq   $0x0,0x358(%rsp)
  40cd79:	00 00 00 00 00 
  40cd7e:	48 89 9c 24 80 01 00 	mov    %rbx,0x180(%rsp)
  40cd85:	00 
  40cd86:	4c 89 a4 04 80 01 00 	mov    %r12,0x180(%rsp,%rax,1)
  40cd8d:	00 
  40cd8e:	48 c7 84 24 88 01 00 	movq   $0x0,0x188(%rsp)
  40cd95:	00 00 00 00 00 
  40cd9a:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40cda1:	00 
  40cda2:	31 f6                	xor    %esi,%esi
  40cda4:	48 03 7b e8          	add    -0x18(%rbx),%rdi
  40cda8:	c5 f8 77             	vzeroupper 
  40cdab:	e8 b0 65 ff ff       	callq  403360 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@plt>
  40cdb0:	48 8d bc 24 90 01 00 	lea    0x190(%rsp),%rdi
  40cdb7:	00 
  40cdb8:	48 c7 84 24 80 01 00 	movq   $0x412c58,0x180(%rsp)
  40cdbf:	00 58 2c 41 00 
  40cdc4:	48 c7 84 24 80 02 00 	movq   $0x412c80,0x280(%rsp)
  40cdcb:	00 80 2c 41 00 
  40cdd0:	e8 1b 65 ff ff       	callq  4032f0 <_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev@plt>
  40cdd5:	48 8d b4 24 90 01 00 	lea    0x190(%rsp),%rsi
  40cddc:	00 
  40cddd:	48 8d bc 24 80 02 00 	lea    0x280(%rsp),%rdi
  40cde4:	00 
  40cde5:	e8 76 65 ff ff       	callq  403360 <_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@plt>
  40cdea:	ba 08 00 00 00       	mov    $0x8,%edx
  40cdef:	4c 89 ee             	mov    %r13,%rsi
  40cdf2:	48 8d bc 24 90 01 00 	lea    0x190(%rsp),%rdi
  40cdf9:	00 
  40cdfa:	e8 91 64 ff ff       	callq  403290 <_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode@plt>
  40cdff:	48 8b 94 24 80 01 00 	mov    0x180(%rsp),%rdx
  40ce06:	00 
  40ce07:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40ce0e:	00 
  40ce0f:	48 03 7a e8          	add    -0x18(%rdx),%rdi
  40ce13:	48 85 c0             	test   %rax,%rax
  40ce16:	0f 84 2c 05 00 00    	je     40d348 <_Z6windowid+0x1f68>
  40ce1c:	31 f6                	xor    %esi,%esi
  40ce1e:	e8 1d 66 ff ff       	callq  403440 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt>
  40ce23:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
  40ce28:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40ce2f:	00 
  40ce30:	e8 4b 63 ff ff       	callq  403180 <_ZNSi10_M_extractImEERSiRT_@plt>
  40ce35:	48 8d bc 24 90 01 00 	lea    0x190(%rsp),%rdi
  40ce3c:	00 
  40ce3d:	48 c7 84 24 80 01 00 	movq   $0x412c58,0x180(%rsp)
  40ce44:	00 58 2c 41 00 
  40ce49:	48 c7 84 24 80 02 00 	movq   $0x412c80,0x280(%rsp)
  40ce50:	00 80 2c 41 00 
  40ce55:	48 c7 84 24 90 01 00 	movq   $0x412ca0,0x190(%rsp)
  40ce5c:	00 a0 2c 41 00 
  40ce61:	e8 0a 62 ff ff       	callq  403070 <_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv@plt>
  40ce66:	48 8d bc 24 f8 01 00 	lea    0x1f8(%rsp),%rdi
  40ce6d:	00 
  40ce6e:	e8 2d 66 ff ff       	callq  4034a0 <_ZNSt12__basic_fileIcED1Ev@plt>
  40ce73:	48 8d bc 24 c8 01 00 	lea    0x1c8(%rsp),%rdi
  40ce7a:	00 
  40ce7b:	48 c7 84 24 90 01 00 	movq   $0x412bb0,0x190(%rsp)
  40ce82:	00 b0 2b 41 00 
  40ce87:	e8 f4 64 ff ff       	callq  403380 <_ZNSt6localeD1Ev@plt>
  40ce8c:	48 8b 43 e8          	mov    -0x18(%rbx),%rax
  40ce90:	48 8d bc 24 80 02 00 	lea    0x280(%rsp),%rdi
  40ce97:	00 
  40ce98:	48 89 9c 24 80 01 00 	mov    %rbx,0x180(%rsp)
  40ce9f:	00 
  40cea0:	4c 89 a4 04 80 01 00 	mov    %r12,0x180(%rsp,%rax,1)
  40cea7:	00 
  40cea8:	48 c7 84 24 88 01 00 	movq   $0x0,0x188(%rsp)
  40ceaf:	00 00 00 00 00 
  40ceb4:	48 c7 84 24 80 02 00 	movq   $0x412b90,0x280(%rsp)
  40cebb:	00 90 2b 41 00 
  40cec0:	e8 3b 62 ff ff       	callq  403100 <_ZNSt8ios_baseD2Ev@plt>
  40cec5:	0f 1f 00             	nopl   (%rax)
  40cec8:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40cecc:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40ced3:	00 
  40ced4:	bf 01 00 00 00       	mov    $0x1,%edi
  40ced9:	c5 f9 7f 84 24 80 01 	vmovdqa %xmm0,0x180(%rsp)
  40cee0:	00 00 
  40cee2:	e8 b9 63 ff ff       	callq  4032a0 <clock_gettime@plt>
  40cee7:	48 69 84 24 80 01 00 	imul   $0x3b9aca00,0x180(%rsp),%rax
  40ceee:	00 00 ca 9a 3b 
  40cef3:	4c 8b a4 24 50 01 00 	mov    0x150(%rsp),%r12
  40cefa:	00 
  40cefb:	48 03 84 24 88 01 00 	add    0x188(%rsp),%rax
  40cf02:	00 
  40cf03:	49 39 c4             	cmp    %rax,%r12
  40cf06:	76 39                	jbe    40cf41 <_Z6windowid+0x1b61>
  40cf08:	48 c7 84 24 80 01 00 	movq   $0x0,0x180(%rsp)
  40cf0f:	00 00 00 00 00 
  40cf14:	48 c7 84 24 88 01 00 	movq   $0x4e20,0x188(%rsp)
  40cf1b:	00 20 4e 00 00 
  40cf20:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40cf27:	00 
  40cf28:	48 89 f7             	mov    %rsi,%rdi
  40cf2b:	e8 b0 61 ff ff       	callq  4030e0 <nanosleep@plt>
  40cf30:	83 f8 ff             	cmp    $0xffffffff,%eax
  40cf33:	75 93                	jne    40cec8 <_Z6windowid+0x1ae8>
  40cf35:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
  40cf3a:	83 38 04             	cmpl   $0x4,(%rax)
  40cf3d:	74 e1                	je     40cf20 <_Z6windowid+0x1b40>
  40cf3f:	eb 87                	jmp    40cec8 <_Z6windowid+0x1ae8>
  40cf41:	48 8b b4 24 40 01 00 	mov    0x140(%rsp),%rsi
  40cf48:	00 
  40cf49:	48 85 f6             	test   %rsi,%rsi
  40cf4c:	74 0d                	je     40cf5b <_Z6windowid+0x1b7b>
  40cf4e:	48 8d bc 24 40 01 00 	lea    0x140(%rsp),%rdi
  40cf55:	00 
  40cf56:	e8 45 61 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40cf5b:	48 8b bc 24 20 01 00 	mov    0x120(%rsp),%rdi
  40cf62:	00 
  40cf63:	48 8d 84 24 30 01 00 	lea    0x130(%rsp),%rax
  40cf6a:	00 
  40cf6b:	48 39 c7             	cmp    %rax,%rdi
  40cf6e:	74 11                	je     40cf81 <_Z6windowid+0x1ba1>
  40cf70:	48 8b 84 24 30 01 00 	mov    0x130(%rsp),%rax
  40cf77:	00 
  40cf78:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40cf7c:	e8 4f 63 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40cf81:	48 8b 7c 24 70       	mov    0x70(%rsp),%rdi
  40cf86:	48 8d 84 24 80 00 00 	lea    0x80(%rsp),%rax
  40cf8d:	00 
  40cf8e:	48 39 c7             	cmp    %rax,%rdi
  40cf91:	74 11                	je     40cfa4 <_Z6windowid+0x1bc4>
  40cf93:	48 8b 84 24 80 00 00 	mov    0x80(%rsp),%rax
  40cf9a:	00 
  40cf9b:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40cf9f:	e8 2c 63 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40cfa4:	48 8b b4 24 10 01 00 	mov    0x110(%rsp),%rsi
  40cfab:	00 
  40cfac:	48 85 f6             	test   %rsi,%rsi
  40cfaf:	74 0d                	je     40cfbe <_Z6windowid+0x1bde>
  40cfb1:	48 8d bc 24 10 01 00 	lea    0x110(%rsp),%rdi
  40cfb8:	00 
  40cfb9:	e8 e2 60 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40cfbe:	48 8b bc 24 f0 00 00 	mov    0xf0(%rsp),%rdi
  40cfc5:	00 
  40cfc6:	48 8d 84 24 00 01 00 	lea    0x100(%rsp),%rax
  40cfcd:	00 
  40cfce:	48 39 c7             	cmp    %rax,%rdi
  40cfd1:	74 11                	je     40cfe4 <_Z6windowid+0x1c04>
  40cfd3:	48 8b 84 24 00 01 00 	mov    0x100(%rsp),%rax
  40cfda:	00 
  40cfdb:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40cfdf:	e8 ec 62 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40cfe4:	48 8d 65 d8          	lea    -0x28(%rbp),%rsp
  40cfe8:	5b                   	pop    %rbx
  40cfe9:	4c 89 e0             	mov    %r12,%rax
  40cfec:	41 5c                	pop    %r12
  40cfee:	41 5d                	pop    %r13
  40cff0:	41 5e                	pop    %r14
  40cff2:	41 5f                	pop    %r15
  40cff4:	5d                   	pop    %rbp
  40cff5:	c3                   	retq   
  40cff6:	bb 02 00 00 00       	mov    $0x2,%ebx
  40cffb:	49 ff c6             	inc    %r14
  40cffe:	e9 cd f1 ff ff       	jmpq   40c1d0 <_Z6windowid+0xdf0>
  40d003:	bb 04 00 00 00       	mov    $0x4,%ebx
  40d008:	49 ff c6             	inc    %r14
  40d00b:	e9 c0 f1 ff ff       	jmpq   40c1d0 <_Z6windowid+0xdf0>
  40d010:	bb 03 00 00 00       	mov    $0x3,%ebx
  40d015:	49 ff c6             	inc    %r14
  40d018:	e9 b3 f1 ff ff       	jmpq   40c1d0 <_Z6windowid+0xdf0>
  40d01d:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40d021:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40d028:	00 
  40d029:	bf 01 00 00 00       	mov    $0x1,%edi
  40d02e:	c5 f9 7f 84 24 80 01 	vmovdqa %xmm0,0x180(%rsp)
  40d035:	00 00 
  40d037:	e8 64 62 ff ff       	callq  4032a0 <clock_gettime@plt>
  40d03c:	4c 69 a4 24 80 01 00 	imul   $0x3b9aca00,0x180(%rsp),%r12
  40d043:	00 00 ca 9a 3b 
  40d048:	4c 03 a4 24 88 01 00 	add    0x188(%rsp),%r12
  40d04f:	00 
  40d050:	eb 92                	jmp    40cfe4 <_Z6windowid+0x1c04>
  40d052:	4d 85 e4             	test   %r12,%r12
  40d055:	0f 85 3f 05 00 00    	jne    40d59a <_Z6windowid+0x21ba>
  40d05b:	48 8d 84 24 30 01 00 	lea    0x130(%rsp),%rax
  40d062:	00 
  40d063:	e9 37 f0 ff ff       	jmpq   40c09f <_Z6windowid+0xcbf>
  40d068:	31 d2                	xor    %edx,%edx
  40d06a:	48 8d b4 24 d0 00 00 	lea    0xd0(%rsp),%rsi
  40d071:	00 
  40d072:	48 8d bc 24 20 01 00 	lea    0x120(%rsp),%rdi
  40d079:	00 
  40d07a:	e8 01 64 ff ff       	callq  403480 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40d07f:	48 89 84 24 20 01 00 	mov    %rax,0x120(%rsp)
  40d086:	00 
  40d087:	48 89 c7             	mov    %rax,%rdi
  40d08a:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
  40d091:	00 
  40d092:	48 89 84 24 30 01 00 	mov    %rax,0x130(%rsp)
  40d099:	00 
  40d09a:	4c 89 e2             	mov    %r12,%rdx
  40d09d:	4c 89 ee             	mov    %r13,%rsi
  40d0a0:	e8 cb 61 ff ff       	callq  403270 <memcpy@plt>
  40d0a5:	4c 8b a4 24 d0 00 00 	mov    0xd0(%rsp),%r12
  40d0ac:	00 
  40d0ad:	48 8b 84 24 20 01 00 	mov    0x120(%rsp),%rax
  40d0b4:	00 
  40d0b5:	e9 e5 ef ff ff       	jmpq   40c09f <_Z6windowid+0xcbf>
  40d0ba:	4d 85 e4             	test   %r12,%r12
  40d0bd:	0f 85 e4 04 00 00    	jne    40d5a7 <_Z6windowid+0x21c7>
  40d0c3:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40d0ca:	00 
  40d0cb:	e9 a2 ee ff ff       	jmpq   40bf72 <_Z6windowid+0xb92>
  40d0d0:	48 8b 74 24 50       	mov    0x50(%rsp),%rsi
  40d0d5:	31 d2                	xor    %edx,%edx
  40d0d7:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40d0de:	00 
  40d0df:	e8 9c 63 ff ff       	callq  403480 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40d0e4:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40d0eb:	00 
  40d0ec:	48 89 c7             	mov    %rax,%rdi
  40d0ef:	48 8b 84 24 50 01 00 	mov    0x150(%rsp),%rax
  40d0f6:	00 
  40d0f7:	48 89 84 24 90 01 00 	mov    %rax,0x190(%rsp)
  40d0fe:	00 
  40d0ff:	4c 89 f2             	mov    %r14,%rdx
  40d102:	4c 89 ee             	mov    %r13,%rsi
  40d105:	e8 66 61 ff ff       	callq  403270 <memcpy@plt>
  40d10a:	48 8b 84 24 50 01 00 	mov    0x150(%rsp),%rax
  40d111:	00 
  40d112:	48 8b 94 24 80 01 00 	mov    0x180(%rsp),%rdx
  40d119:	00 
  40d11a:	e9 3e e5 ff ff       	jmpq   40b65d <_Z6windowid+0x27d>
  40d11f:	4d 85 f6             	test   %r14,%r14
  40d122:	0f 85 8c 04 00 00    	jne    40d5b4 <_Z6windowid+0x21d4>
  40d128:	48 8d 94 24 90 01 00 	lea    0x190(%rsp),%rdx
  40d12f:	00 
  40d130:	e9 28 e5 ff ff       	jmpq   40b65d <_Z6windowid+0x27d>
  40d135:	48 85 c0             	test   %rax,%rax
  40d138:	0f 85 83 04 00 00    	jne    40d5c1 <_Z6windowid+0x21e1>
  40d13e:	48 8d 8c 24 50 01 00 	lea    0x150(%rsp),%rcx
  40d145:	00 
  40d146:	48 89 4c 24 50       	mov    %rcx,0x50(%rsp)
  40d14b:	48 8d 94 24 90 01 00 	lea    0x190(%rsp),%rdx
  40d152:	00 
  40d153:	e9 a5 e3 ff ff       	jmpq   40b4fd <_Z6windowid+0x11d>
  40d158:	48 8d 84 24 50 01 00 	lea    0x150(%rsp),%rax
  40d15f:	00 
  40d160:	31 d2                	xor    %edx,%edx
  40d162:	48 89 c6             	mov    %rax,%rsi
  40d165:	48 8d bc 24 80 01 00 	lea    0x180(%rsp),%rdi
  40d16c:	00 
  40d16d:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
  40d172:	e8 09 63 ff ff       	callq  403480 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40d177:	48 89 84 24 80 01 00 	mov    %rax,0x180(%rsp)
  40d17e:	00 
  40d17f:	48 89 c7             	mov    %rax,%rdi
  40d182:	48 8b 84 24 50 01 00 	mov    0x150(%rsp),%rax
  40d189:	00 
  40d18a:	48 89 84 24 90 01 00 	mov    %rax,0x190(%rsp)
  40d191:	00 
  40d192:	4c 89 f2             	mov    %r14,%rdx
  40d195:	4c 89 ee             	mov    %r13,%rsi
  40d198:	e8 d3 60 ff ff       	callq  403270 <memcpy@plt>
  40d19d:	48 8b 84 24 50 01 00 	mov    0x150(%rsp),%rax
  40d1a4:	00 
  40d1a5:	48 8b 94 24 80 01 00 	mov    0x180(%rsp),%rdx
  40d1ac:	00 
  40d1ad:	e9 4b e3 ff ff       	jmpq   40b4fd <_Z6windowid+0x11d>
  40d1b2:	48 85 c0             	test   %rax,%rax
  40d1b5:	0f 85 20 04 00 00    	jne    40d5db <_Z6windowid+0x21fb>
  40d1bb:	48 8d 94 24 00 01 00 	lea    0x100(%rsp),%rdx
  40d1c2:	00 
  40d1c3:	e9 94 e2 ff ff       	jmpq   40b45c <_Z6windowid+0x7c>
  40d1c8:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40d1cd:	31 d2                	xor    %edx,%edx
  40d1cf:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40d1d6:	00 
  40d1d7:	e8 a4 62 ff ff       	callq  403480 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40d1dc:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40d1e3:	00 
  40d1e4:	48 89 c7             	mov    %rax,%rdi
  40d1e7:	48 8b 84 24 80 01 00 	mov    0x180(%rsp),%rax
  40d1ee:	00 
  40d1ef:	48 89 84 24 60 01 00 	mov    %rax,0x160(%rsp)
  40d1f6:	00 
  40d1f7:	4c 89 e2             	mov    %r12,%rdx
  40d1fa:	4c 89 ee             	mov    %r13,%rsi
  40d1fd:	e8 6e 60 ff ff       	callq  403270 <memcpy@plt>
  40d202:	4c 8b a4 24 80 01 00 	mov    0x180(%rsp),%r12
  40d209:	00 
  40d20a:	48 8b 84 24 50 01 00 	mov    0x150(%rsp),%rax
  40d211:	00 
  40d212:	e9 5b ed ff ff       	jmpq   40bf72 <_Z6windowid+0xb92>
  40d217:	4d 85 e4             	test   %r12,%r12
  40d21a:	0f 85 c8 03 00 00    	jne    40d5e8 <_Z6windowid+0x2208>
  40d220:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40d227:	00 
  40d228:	e9 30 ea ff ff       	jmpq   40bc5d <_Z6windowid+0x87d>
  40d22d:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40d232:	31 d2                	xor    %edx,%edx
  40d234:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40d23b:	00 
  40d23c:	e8 3f 62 ff ff       	callq  403480 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40d241:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40d248:	00 
  40d249:	48 89 c7             	mov    %rax,%rdi
  40d24c:	48 8b 84 24 80 01 00 	mov    0x180(%rsp),%rax
  40d253:	00 
  40d254:	48 89 84 24 60 01 00 	mov    %rax,0x160(%rsp)
  40d25b:	00 
  40d25c:	4c 89 e2             	mov    %r12,%rdx
  40d25f:	4c 89 ee             	mov    %r13,%rsi
  40d262:	e8 09 60 ff ff       	callq  403270 <memcpy@plt>
  40d267:	4c 8b a4 24 80 01 00 	mov    0x180(%rsp),%r12
  40d26e:	00 
  40d26f:	48 8b 84 24 50 01 00 	mov    0x150(%rsp),%rax
  40d276:	00 
  40d277:	e9 e1 e9 ff ff       	jmpq   40bc5d <_Z6windowid+0x87d>
  40d27c:	4d 85 e4             	test   %r12,%r12
  40d27f:	0f 85 70 03 00 00    	jne    40d5f5 <_Z6windowid+0x2215>
  40d285:	48 8d 84 24 a0 00 00 	lea    0xa0(%rsp),%rax
  40d28c:	00 
  40d28d:	e9 ed e7 ff ff       	jmpq   40ba7f <_Z6windowid+0x69f>
  40d292:	31 d2                	xor    %edx,%edx
  40d294:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40d29b:	00 
  40d29c:	48 8d bc 24 90 00 00 	lea    0x90(%rsp),%rdi
  40d2a3:	00 
  40d2a4:	e8 d7 61 ff ff       	callq  403480 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40d2a9:	48 89 84 24 90 00 00 	mov    %rax,0x90(%rsp)
  40d2b0:	00 
  40d2b1:	48 89 c7             	mov    %rax,%rdi
  40d2b4:	48 8b 84 24 80 01 00 	mov    0x180(%rsp),%rax
  40d2bb:	00 
  40d2bc:	48 89 84 24 a0 00 00 	mov    %rax,0xa0(%rsp)
  40d2c3:	00 
  40d2c4:	4c 89 e2             	mov    %r12,%rdx
  40d2c7:	4c 89 ee             	mov    %r13,%rsi
  40d2ca:	e8 a1 5f ff ff       	callq  403270 <memcpy@plt>
  40d2cf:	4c 8b a4 24 80 01 00 	mov    0x180(%rsp),%r12
  40d2d6:	00 
  40d2d7:	48 8b 84 24 90 00 00 	mov    0x90(%rsp),%rax
  40d2de:	00 
  40d2df:	e9 9b e7 ff ff       	jmpq   40ba7f <_Z6windowid+0x69f>
  40d2e4:	8b 77 20             	mov    0x20(%rdi),%esi
  40d2e7:	83 ce 04             	or     $0x4,%esi
  40d2ea:	e8 51 61 ff ff       	callq  403440 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt>
  40d2ef:	e9 83 ea ff ff       	jmpq   40bd77 <_Z6windowid+0x997>
  40d2f4:	c5 f9 6f 8c 24 e0 00 	vmovdqa 0xe0(%rsp),%xmm1
  40d2fb:	00 00 
  40d2fd:	c5 f9 7f 8c 24 30 01 	vmovdqa %xmm1,0x130(%rsp)
  40d304:	00 00 
  40d306:	e9 ab e8 ff ff       	jmpq   40bbb6 <_Z6windowid+0x7d6>
  40d30b:	c5 fa 6f 78 10       	vmovdqu 0x10(%rax),%xmm7
  40d310:	c5 f9 7f bc 24 e0 00 	vmovdqa %xmm7,0xe0(%rsp)
  40d317:	00 00 
  40d319:	e9 44 e8 ff ff       	jmpq   40bb62 <_Z6windowid+0x782>
  40d31e:	c5 fa 6f 78 10       	vmovdqu 0x10(%rax),%xmm7
  40d323:	c5 f9 7f bc 24 80 00 	vmovdqa %xmm7,0x80(%rsp)
  40d32a:	00 00 
  40d32c:	e9 5d e5 ff ff       	jmpq   40b88e <_Z6windowid+0x4ae>
  40d331:	c5 f9 6f 94 24 60 01 	vmovdqa 0x160(%rsp),%xmm2
  40d338:	00 00 
  40d33a:	c5 f9 7f 94 24 90 01 	vmovdqa %xmm2,0x190(%rsp)
  40d341:	00 00 
  40d343:	e9 a8 ec ff ff       	jmpq   40bff0 <_Z6windowid+0xc10>
  40d348:	8b 77 20             	mov    0x20(%rdi),%esi
  40d34b:	83 ce 04             	or     $0x4,%esi
  40d34e:	e8 ed 60 ff ff       	callq  403440 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt>
  40d353:	e9 cb fa ff ff       	jmpq   40ce23 <_Z6windowid+0x1a43>
  40d358:	41 0f b6 45 00       	movzbl 0x0(%r13),%eax
  40d35d:	88 84 24 e0 00 00 00 	mov    %al,0xe0(%rsp)
  40d364:	4c 89 f8             	mov    %r15,%rax
  40d367:	e9 43 f3 ff ff       	jmpq   40c6af <_Z6windowid+0x12cf>
  40d36c:	4c 89 c9             	mov    %r9,%rcx
  40d36f:	31 d2                	xor    %edx,%edx
  40d371:	31 f6                	xor    %esi,%esi
  40d373:	48 8d bc 24 b0 00 00 	lea    0xb0(%rsp),%rdi
  40d37a:	00 
  40d37b:	e8 60 60 ff ff       	callq  4033e0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@plt>
  40d380:	e9 a9 e7 ff ff       	jmpq   40bb2e <_Z6windowid+0x74e>
  40d385:	8d 58 06             	lea    0x6(%rax),%ebx
  40d388:	e9 df e5 ff ff       	jmpq   40b96c <_Z6windowid+0x58c>
  40d38d:	8d 58 05             	lea    0x5(%rax),%ebx
  40d390:	e9 d7 e5 ff ff       	jmpq   40b96c <_Z6windowid+0x58c>
  40d395:	8d 58 06             	lea    0x6(%rax),%ebx
  40d398:	e9 ef e3 ff ff       	jmpq   40b78c <_Z6windowid+0x3ac>
  40d39d:	8d 58 05             	lea    0x5(%rax),%ebx
  40d3a0:	e9 e7 e3 ff ff       	jmpq   40b78c <_Z6windowid+0x3ac>
  40d3a5:	8d 58 07             	lea    0x7(%rax),%ebx
  40d3a8:	e9 df e3 ff ff       	jmpq   40b78c <_Z6windowid+0x3ac>
  40d3ad:	8d 58 07             	lea    0x7(%rax),%ebx
  40d3b0:	e9 b7 e5 ff ff       	jmpq   40b96c <_Z6windowid+0x58c>
  40d3b5:	4d 85 e4             	test   %r12,%r12
  40d3b8:	0f 85 4b 01 00 00    	jne    40d509 <_Z6windowid+0x2129>
  40d3be:	48 8d 84 24 60 01 00 	lea    0x160(%rsp),%rax
  40d3c5:	00 
  40d3c6:	e9 04 f4 ff ff       	jmpq   40c7cf <_Z6windowid+0x13ef>
  40d3cb:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
  40d3d0:	31 d2                	xor    %edx,%edx
  40d3d2:	48 8d b4 24 b0 00 00 	lea    0xb0(%rsp),%rsi
  40d3d9:	00 
  40d3da:	e8 a1 60 ff ff       	callq  403480 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40d3df:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
  40d3e6:	00 
  40d3e7:	48 89 c7             	mov    %rax,%rdi
  40d3ea:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
  40d3f1:	00 
  40d3f2:	48 89 84 24 60 01 00 	mov    %rax,0x160(%rsp)
  40d3f9:	00 
  40d3fa:	4c 89 e2             	mov    %r12,%rdx
  40d3fd:	4c 89 ee             	mov    %r13,%rsi
  40d400:	e8 6b 5e ff ff       	callq  403270 <memcpy@plt>
  40d405:	4c 8b a4 24 b0 00 00 	mov    0xb0(%rsp),%r12
  40d40c:	00 
  40d40d:	48 8b 84 24 50 01 00 	mov    0x150(%rsp),%rax
  40d414:	00 
  40d415:	e9 b5 f3 ff ff       	jmpq   40c7cf <_Z6windowid+0x13ef>
  40d41a:	31 d2                	xor    %edx,%edx
  40d41c:	48 8d b4 24 80 01 00 	lea    0x180(%rsp),%rsi
  40d423:	00 
  40d424:	48 8d bc 24 d0 00 00 	lea    0xd0(%rsp),%rdi
  40d42b:	00 
  40d42c:	e8 4f 60 ff ff       	callq  403480 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40d431:	48 89 84 24 d0 00 00 	mov    %rax,0xd0(%rsp)
  40d438:	00 
  40d439:	48 89 c7             	mov    %rax,%rdi
  40d43c:	48 8b 84 24 80 01 00 	mov    0x180(%rsp),%rax
  40d443:	00 
  40d444:	48 89 84 24 e0 00 00 	mov    %rax,0xe0(%rsp)
  40d44b:	00 
  40d44c:	4c 89 e2             	mov    %r12,%rdx
  40d44f:	4c 89 ee             	mov    %r13,%rsi
  40d452:	e8 19 5e ff ff       	callq  403270 <memcpy@plt>
  40d457:	4c 8b a4 24 80 01 00 	mov    0x180(%rsp),%r12
  40d45e:	00 
  40d45f:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
  40d466:	00 
  40d467:	e9 43 f2 ff ff       	jmpq   40c6af <_Z6windowid+0x12cf>
  40d46c:	8b 77 20             	mov    0x20(%rdi),%esi
  40d46f:	83 ce 04             	or     $0x4,%esi
  40d472:	e8 c9 5f ff ff       	callq  403440 <_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt>
  40d477:	e9 cb f4 ff ff       	jmpq   40c947 <_Z6windowid+0x1567>
  40d47c:	c5 f9 6f b4 24 e0 00 	vmovdqa 0xe0(%rsp),%xmm6
  40d483:	00 00 
  40d485:	c5 f9 7f b4 24 90 01 	vmovdqa %xmm6,0x190(%rsp)
  40d48c:	00 00 
  40d48e:	e9 95 f2 ff ff       	jmpq   40c728 <_Z6windowid+0x1348>
  40d493:	bb 02 00 00 00       	mov    $0x2,%ebx
  40d498:	e9 cf e4 ff ff       	jmpq   40b96c <_Z6windowid+0x58c>
  40d49d:	bb 01 00 00 00       	mov    $0x1,%ebx
  40d4a2:	e9 e5 e2 ff ff       	jmpq   40b78c <_Z6windowid+0x3ac>
  40d4a7:	bb 02 00 00 00       	mov    $0x2,%ebx
  40d4ac:	e9 db e2 ff ff       	jmpq   40b78c <_Z6windowid+0x3ac>
  40d4b1:	bb 03 00 00 00       	mov    $0x3,%ebx
  40d4b6:	e9 d1 e2 ff ff       	jmpq   40b78c <_Z6windowid+0x3ac>
  40d4bb:	bb 04 00 00 00       	mov    $0x4,%ebx
  40d4c0:	e9 c7 e2 ff ff       	jmpq   40b78c <_Z6windowid+0x3ac>
  40d4c5:	bb 03 00 00 00       	mov    $0x3,%ebx
  40d4ca:	e9 9d e4 ff ff       	jmpq   40b96c <_Z6windowid+0x58c>
  40d4cf:	bb 04 00 00 00       	mov    $0x4,%ebx
  40d4d4:	e9 93 e4 ff ff       	jmpq   40b96c <_Z6windowid+0x58c>
  40d4d9:	bb 01 00 00 00       	mov    $0x1,%ebx
  40d4de:	e9 89 e4 ff ff       	jmpq   40b96c <_Z6windowid+0x58c>
  40d4e3:	bf 36 00 41 00       	mov    $0x410036,%edi
  40d4e8:	e8 b3 5e ff ff       	callq  4033a0 <_ZSt20__throw_out_of_rangePKc@plt>
  40d4ed:	bf 88 04 41 00       	mov    $0x410488,%edi
  40d4f2:	e8 09 5d ff ff       	callq  403200 <_ZSt19__throw_logic_errorPKc@plt>
  40d4f7:	bf f9 05 41 00       	mov    $0x4105f9,%edi
  40d4fc:	e8 6f 5c ff ff       	callq  403170 <_ZSt20__throw_length_errorPKc@plt>
  40d501:	4c 89 ff             	mov    %r15,%rdi
  40d504:	e9 43 ff ff ff       	jmpq   40d44c <_Z6windowid+0x206c>
  40d509:	48 8d bc 24 60 01 00 	lea    0x160(%rsp),%rdi
  40d510:	00 
  40d511:	e9 e4 fe ff ff       	jmpq   40d3fa <_Z6windowid+0x201a>
  40d516:	bf 88 04 41 00       	mov    $0x410488,%edi
  40d51b:	e8 e0 5c ff ff       	callq  403200 <_ZSt19__throw_logic_errorPKc@plt>
  40d520:	bf 36 00 41 00       	mov    $0x410036,%edi
  40d525:	e8 86 5c ff ff       	callq  4031b0 <_ZSt24__throw_invalid_argumentPKc@plt>
  40d52a:	bf 36 00 41 00       	mov    $0x410036,%edi
  40d52f:	e8 6c 5e ff ff       	callq  4033a0 <_ZSt20__throw_out_of_rangePKc@plt>
  40d534:	bf 88 04 41 00       	mov    $0x410488,%edi
  40d539:	e8 c2 5c ff ff       	callq  403200 <_ZSt19__throw_logic_errorPKc@plt>
  40d53e:	bf f9 05 41 00       	mov    $0x4105f9,%edi
  40d543:	e8 28 5c ff ff       	callq  403170 <_ZSt20__throw_length_errorPKc@plt>
  40d548:	bf 88 04 41 00       	mov    $0x410488,%edi
  40d54d:	e8 ae 5c ff ff       	callq  403200 <_ZSt19__throw_logic_errorPKc@plt>
  40d552:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40d558:	bf 88 04 41 00       	mov    $0x410488,%edi
  40d55d:	e8 9e 5c ff ff       	callq  403200 <_ZSt19__throw_logic_errorPKc@plt>
  40d562:	bf f9 05 41 00       	mov    $0x4105f9,%edi
  40d567:	e8 04 5c ff ff       	callq  403170 <_ZSt20__throw_length_errorPKc@plt>
  40d56c:	bf 88 04 41 00       	mov    $0x410488,%edi
  40d571:	e8 8a 5c ff ff       	callq  403200 <_ZSt19__throw_logic_errorPKc@plt>
  40d576:	bb 01 00 00 00       	mov    $0x1,%ebx
  40d57b:	e9 dc f0 ff ff       	jmpq   40c65c <_Z6windowid+0x127c>
  40d580:	48 8d bc 24 a0 00 00 	lea    0xa0(%rsp),%rdi
  40d587:	00 
  40d588:	e9 f5 f5 ff ff       	jmpq   40cb82 <_Z6windowid+0x17a2>
  40d58d:	48 8d bc 24 90 01 00 	lea    0x190(%rsp),%rdi
  40d594:	00 
  40d595:	e9 3a f6 ff ff       	jmpq   40cbd4 <_Z6windowid+0x17f4>
  40d59a:	48 8d bc 24 30 01 00 	lea    0x130(%rsp),%rdi
  40d5a1:	00 
  40d5a2:	e9 f3 fa ff ff       	jmpq   40d09a <_Z6windowid+0x1cba>
  40d5a7:	48 8d bc 24 60 01 00 	lea    0x160(%rsp),%rdi
  40d5ae:	00 
  40d5af:	e9 43 fc ff ff       	jmpq   40d1f7 <_Z6windowid+0x1e17>
  40d5b4:	48 8d bc 24 90 01 00 	lea    0x190(%rsp),%rdi
  40d5bb:	00 
  40d5bc:	e9 3e fb ff ff       	jmpq   40d0ff <_Z6windowid+0x1d1f>
  40d5c1:	48 8d 84 24 50 01 00 	lea    0x150(%rsp),%rax
  40d5c8:	00 
  40d5c9:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
  40d5ce:	48 8d bc 24 90 01 00 	lea    0x190(%rsp),%rdi
  40d5d5:	00 
  40d5d6:	e9 b7 fb ff ff       	jmpq   40d192 <_Z6windowid+0x1db2>
  40d5db:	48 8d bc 24 00 01 00 	lea    0x100(%rsp),%rdi
  40d5e2:	00 
  40d5e3:	e9 1a e0 ff ff       	jmpq   40b602 <_Z6windowid+0x222>
  40d5e8:	48 8d bc 24 60 01 00 	lea    0x160(%rsp),%rdi
  40d5ef:	00 
  40d5f0:	e9 67 fc ff ff       	jmpq   40d25c <_Z6windowid+0x1e7c>
  40d5f5:	48 8d bc 24 a0 00 00 	lea    0xa0(%rsp),%rdi
  40d5fc:	00 
  40d5fd:	e9 c2 fc ff ff       	jmpq   40d2c4 <_Z6windowid+0x1ee4>
  40d602:	bf f9 05 41 00       	mov    $0x4105f9,%edi
  40d607:	e8 64 5b ff ff       	callq  403170 <_ZSt20__throw_length_errorPKc@plt>
  40d60c:	bf 88 04 41 00       	mov    $0x410488,%edi
  40d611:	e8 ea 5b ff ff       	callq  403200 <_ZSt19__throw_logic_errorPKc@plt>
  40d616:	bf 88 04 41 00       	mov    $0x410488,%edi
  40d61b:	e8 e0 5b ff ff       	callq  403200 <_ZSt19__throw_logic_errorPKc@plt>
  40d620:	bf 36 00 41 00       	mov    $0x410036,%edi
  40d625:	e8 86 5b ff ff       	callq  4031b0 <_ZSt24__throw_invalid_argumentPKc@plt>
  40d62a:	bf 88 04 41 00       	mov    $0x410488,%edi
  40d62f:	e8 cc 5b ff ff       	callq  403200 <_ZSt19__throw_logic_errorPKc@plt>
  40d634:	48 89 c3             	mov    %rax,%rbx
  40d637:	e9 f6 5e ff ff       	jmpq   403532 <_Z6windowid.cold>
  40d63c:	48 89 c3             	mov    %rax,%rbx
  40d63f:	c5 f8 77             	vzeroupper 
  40d642:	e9 67 5f ff ff       	jmpq   4035ae <_Z6windowid.cold+0x7c>
  40d647:	48 89 c3             	mov    %rax,%rbx
  40d64a:	e9 ae 5f ff ff       	jmpq   4035fd <_Z6windowid.cold+0xcb>
  40d64f:	48 89 c3             	mov    %rax,%rbx
  40d652:	e9 e0 5f ff ff       	jmpq   403637 <_Z6windowid.cold+0x105>
  40d657:	48 89 c3             	mov    %rax,%rbx
  40d65a:	c5 f8 77             	vzeroupper 
  40d65d:	e9 f2 5f ff ff       	jmpq   403654 <_Z6windowid.cold+0x122>
  40d662:	48 89 c3             	mov    %rax,%rbx
  40d665:	e9 17 5f ff ff       	jmpq   403581 <_Z6windowid.cold+0x4f>
  40d66a:	49 89 c4             	mov    %rax,%r12
  40d66d:	e9 26 60 ff ff       	jmpq   403698 <_Z6windowid.cold+0x166>
  40d672:	48 89 c3             	mov    %rax,%rbx
  40d675:	c5 f8 77             	vzeroupper 
  40d678:	e9 75 60 ff ff       	jmpq   4036f2 <_Z6windowid.cold+0x1c0>
  40d67d:	48 89 c3             	mov    %rax,%rbx
  40d680:	e9 5d 60 ff ff       	jmpq   4036e2 <_Z6windowid.cold+0x1b0>
  40d685:	48 89 c3             	mov    %rax,%rbx
  40d688:	e9 2a 61 ff ff       	jmpq   4037b7 <_Z6windowid.cold+0x285>
  40d68d:	49 89 c4             	mov    %rax,%r12
  40d690:	e9 37 61 ff ff       	jmpq   4037cc <_Z6windowid.cold+0x29a>
  40d695:	48 89 c3             	mov    %rax,%rbx
  40d698:	c5 f8 77             	vzeroupper 
  40d69b:	e9 cc 5e ff ff       	jmpq   40356c <_Z6windowid.cold+0x3a>
  40d6a0:	48 89 c3             	mov    %rax,%rbx
  40d6a3:	c5 f8 77             	vzeroupper 
  40d6a6:	e9 dd 60 ff ff       	jmpq   403788 <_Z6windowid.cold+0x256>
  40d6ab:	49 89 c4             	mov    %rax,%r12
  40d6ae:	c5 f8 77             	vzeroupper 
  40d6b1:	e9 33 61 ff ff       	jmpq   4037e9 <_Z6windowid.cold+0x2b7>
  40d6b6:	48 89 c3             	mov    %rax,%rbx
  40d6b9:	e9 5e 61 ff ff       	jmpq   40381c <_Z6windowid.cold+0x2ea>
  40d6be:	48 89 c3             	mov    %rax,%rbx
  40d6c1:	c5 f8 77             	vzeroupper 
  40d6c4:	e9 4b 60 ff ff       	jmpq   403714 <_Z6windowid.cold+0x1e2>
  40d6c9:	48 89 c3             	mov    %rax,%rbx
  40d6cc:	c5 f8 77             	vzeroupper 
  40d6cf:	e9 c9 61 ff ff       	jmpq   40389d <_Z6windowid.cold+0x36b>
  40d6d4:	48 89 c3             	mov    %rax,%rbx
  40d6d7:	e9 76 61 ff ff       	jmpq   403852 <_Z6windowid.cold+0x320>
  40d6dc:	48 89 c7             	mov    %rax,%rdi
  40d6df:	e9 c8 61 ff ff       	jmpq   4038ac <_Z6windowid.cold+0x37a>
  40d6e4:	48 89 c3             	mov    %rax,%rbx
  40d6e7:	c5 f8 77             	vzeroupper 
  40d6ea:	e9 95 61 ff ff       	jmpq   403884 <_Z6windowid.cold+0x352>
  40d6ef:	48 89 c3             	mov    %rax,%rbx
  40d6f2:	c5 f8 77             	vzeroupper 
  40d6f5:	e9 68 61 ff ff       	jmpq   403862 <_Z6windowid.cold+0x330>
  40d6fa:	48 89 c3             	mov    %rax,%rbx
  40d6fd:	e9 bc 61 ff ff       	jmpq   4038be <_Z6windowid.cold+0x38c>
  40d702:	48 89 c3             	mov    %rax,%rbx
  40d705:	e9 c6 61 ff ff       	jmpq   4038d0 <_Z6windowid.cold+0x39e>
  40d70a:	48 89 c3             	mov    %rax,%rbx
  40d70d:	e9 d0 61 ff ff       	jmpq   4038e2 <_Z6windowid.cold+0x3b0>
  40d712:	48 89 c3             	mov    %rax,%rbx
  40d715:	c5 f8 77             	vzeroupper 
  40d718:	e9 b8 5e ff ff       	jmpq   4035d5 <_Z6windowid.cold+0xa3>
  40d71d:	48 89 c3             	mov    %rax,%rbx
  40d720:	e9 eb 61 ff ff       	jmpq   403910 <_Z6windowid.cold+0x3de>
  40d725:	48 89 c3             	mov    %rax,%rbx
  40d728:	c5 f8 77             	vzeroupper 
  40d72b:	e9 32 60 ff ff       	jmpq   403762 <_Z6windowid.cold+0x230>
  40d730:	48 89 c3             	mov    %rax,%rbx
  40d733:	c5 f8 77             	vzeroupper 
  40d736:	e9 f2 61 ff ff       	jmpq   40392d <_Z6windowid.cold+0x3fb>
  40d73b:	48 89 c3             	mov    %rax,%rbx
  40d73e:	e9 26 62 ff ff       	jmpq   403969 <_Z6windowid.cold+0x437>
  40d743:	48 89 c3             	mov    %rax,%rbx
  40d746:	e9 30 62 ff ff       	jmpq   40397b <_Z6windowid.cold+0x449>
  40d74b:	48 89 c3             	mov    %rax,%rbx
  40d74e:	e9 80 62 ff ff       	jmpq   4039d3 <_Z6windowid.cold+0x4a1>
  40d753:	48 89 c3             	mov    %rax,%rbx
  40d756:	c5 f8 77             	vzeroupper 
  40d759:	e9 05 63 ff ff       	jmpq   403a63 <_Z6windowid.cold+0x531>
  40d75e:	48 89 c3             	mov    %rax,%rbx
  40d761:	c5 f8 77             	vzeroupper 
  40d764:	e9 4a 63 ff ff       	jmpq   403ab3 <_Z6windowid.cold+0x581>
  40d769:	48 89 c3             	mov    %rax,%rbx
  40d76c:	e9 21 63 ff ff       	jmpq   403a92 <_Z6windowid.cold+0x560>
  40d771:	48 89 c3             	mov    %rax,%rbx
  40d774:	e9 69 63 ff ff       	jmpq   403ae2 <_Z6windowid.cold+0x5b0>
  40d779:	e9 b5 63 ff ff       	jmpq   403b33 <_Z6windowid.cold+0x601>
  40d77e:	48 89 c3             	mov    %rax,%rbx
  40d781:	c5 f8 77             	vzeroupper 
  40d784:	e9 69 63 ff ff       	jmpq   403af2 <_Z6windowid.cold+0x5c0>
  40d789:	48 89 c3             	mov    %rax,%rbx
  40d78c:	c5 f8 77             	vzeroupper 
  40d78f:	e9 a3 5f ff ff       	jmpq   403737 <_Z6windowid.cold+0x205>
  40d794:	48 89 c3             	mov    %rax,%rbx
  40d797:	e9 53 65 ff ff       	jmpq   403cef <_Z6windowid.cold+0x7bd>
  40d79c:	48 89 c3             	mov    %rax,%rbx
  40d79f:	e9 4b 65 ff ff       	jmpq   403cef <_Z6windowid.cold+0x7bd>
  40d7a4:	48 89 c3             	mov    %rax,%rbx
  40d7a7:	c5 f8 77             	vzeroupper 
  40d7aa:	e9 8c 62 ff ff       	jmpq   403a3b <_Z6windowid.cold+0x509>
  40d7af:	48 89 c3             	mov    %rax,%rbx
  40d7b2:	c5 f8 77             	vzeroupper 
  40d7b5:	e9 f9 63 ff ff       	jmpq   403bb3 <_Z6windowid.cold+0x681>
  40d7ba:	c5 f8 77             	vzeroupper 
  40d7bd:	e9 ce 63 ff ff       	jmpq   403b90 <_Z6windowid.cold+0x65e>
  40d7c2:	49 89 c5             	mov    %rax,%r13
  40d7c5:	e9 b3 63 ff ff       	jmpq   403b7d <_Z6windowid.cold+0x64b>
  40d7ca:	48 89 c3             	mov    %rax,%rbx
  40d7cd:	e9 ff 63 ff ff       	jmpq   403bd1 <_Z6windowid.cold+0x69f>
  40d7d2:	48 89 c7             	mov    %rax,%rdi
  40d7d5:	e9 0c 64 ff ff       	jmpq   403be6 <_Z6windowid.cold+0x6b4>
  40d7da:	48 89 c7             	mov    %rax,%rdi
  40d7dd:	e9 16 64 ff ff       	jmpq   403bf8 <_Z6windowid.cold+0x6c6>
  40d7e2:	48 89 c3             	mov    %rax,%rbx
  40d7e5:	e9 20 64 ff ff       	jmpq   403c0a <_Z6windowid.cold+0x6d8>
  40d7ea:	48 89 c3             	mov    %rax,%rbx
  40d7ed:	c5 f8 77             	vzeroupper 
  40d7f0:	e9 64 64 ff ff       	jmpq   403c59 <_Z6windowid.cold+0x727>
  40d7f5:	48 89 c3             	mov    %rax,%rbx
  40d7f8:	e9 c4 64 ff ff       	jmpq   403cc1 <_Z6windowid.cold+0x78f>
  40d7fd:	48 89 c3             	mov    %rax,%rbx
  40d800:	e9 09 62 ff ff       	jmpq   403a0e <_Z6windowid.cold+0x4dc>
  40d805:	48 89 c3             	mov    %rax,%rbx
  40d808:	e9 2b 64 ff ff       	jmpq   403c38 <_Z6windowid.cold+0x706>
  40d80d:	48 89 c3             	mov    %rax,%rbx
  40d810:	c5 f8 77             	vzeroupper 
  40d813:	e9 8c 61 ff ff       	jmpq   4039a4 <_Z6windowid.cold+0x472>
  40d818:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40d81f:	00 

000000000040d820 <_ZN8Counters4openEi._omp_fn.0>:
  40d820:	55                   	push   %rbp
  40d821:	48 89 fd             	mov    %rdi,%rbp
  40d824:	53                   	push   %rbx
  40d825:	48 83 ec 58          	sub    $0x58,%rsp
  40d829:	e8 d2 5b ff ff       	callq  403400 <omp_get_thread_num@plt>
  40d82e:	48 63 d8             	movslq %eax,%rbx
  40d831:	39 5d 08             	cmp    %ebx,0x8(%rbp)
  40d834:	7f 0a                	jg     40d840 <_ZN8Counters4openEi._omp_fn.0+0x20>
  40d836:	48 83 c4 58          	add    $0x58,%rsp
  40d83a:	5b                   	pop    %rbx
  40d83b:	5d                   	pop    %rbp
  40d83c:	c3                   	retq   
  40d83d:	0f 1f 00             	nopl   (%rax)
  40d840:	48 8b 6d 00          	mov    0x0(%rbp),%rbp
  40d844:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40d848:	48 89 e6             	mov    %rsp,%rsi
  40d84b:	45 31 c9             	xor    %r9d,%r9d
  40d84e:	41 b8 ff ff ff ff    	mov    $0xffffffff,%r8d
  40d854:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
  40d859:	31 d2                	xor    %edx,%edx
  40d85b:	bf 2a 01 00 00       	mov    $0x12a,%edi
  40d860:	31 c0                	xor    %eax,%eax
  40d862:	c5 f9 7f 44 24 10    	vmovdqa %xmm0,0x10(%rsp)
  40d868:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40d86e:	48 c7 44 24 40 00 00 	movq   $0x0,0x40(%rsp)
  40d875:	00 00 
  40d877:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
  40d87e:	c7 44 24 04 48 00 00 	movl   $0x48,0x4(%rsp)
  40d885:	00 
  40d886:	48 c7 44 24 08 00 00 	movq   $0x0,0x8(%rsp)
  40d88d:	00 00 
  40d88f:	48 c7 44 24 20 03 00 	movq   $0x3,0x20(%rsp)
  40d896:	00 00 
  40d898:	48 c7 44 24 28 60 00 	movq   $0x60,0x28(%rsp)
  40d89f:	00 00 
  40d8a1:	e8 aa 57 ff ff       	callq  403050 <syscall@plt>
  40d8a6:	48 8b 55 00          	mov    0x0(%rbp),%rdx
  40d8aa:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40d8ae:	89 04 9a             	mov    %eax,(%rdx,%rbx,4)
  40d8b1:	48 89 e6             	mov    %rsp,%rsi
  40d8b4:	45 31 c9             	xor    %r9d,%r9d
  40d8b7:	41 b8 ff ff ff ff    	mov    $0xffffffff,%r8d
  40d8bd:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
  40d8c2:	31 d2                	xor    %edx,%edx
  40d8c4:	bf 2a 01 00 00       	mov    $0x12a,%edi
  40d8c9:	31 c0                	xor    %eax,%eax
  40d8cb:	c5 f9 7f 44 24 10    	vmovdqa %xmm0,0x10(%rsp)
  40d8d1:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40d8d7:	48 c7 44 24 40 00 00 	movq   $0x0,0x40(%rsp)
  40d8de:	00 00 
  40d8e0:	c7 04 24 04 00 00 00 	movl   $0x4,(%rsp)
  40d8e7:	c7 44 24 04 48 00 00 	movl   $0x48,0x4(%rsp)
  40d8ee:	00 
  40d8ef:	48 c7 44 24 08 b7 02 	movq   $0x2b7,0x8(%rsp)
  40d8f6:	00 00 
  40d8f8:	48 c7 44 24 20 03 00 	movq   $0x3,0x20(%rsp)
  40d8ff:	00 00 
  40d901:	48 c7 44 24 28 60 00 	movq   $0x60,0x28(%rsp)
  40d908:	00 00 
  40d90a:	e8 41 57 ff ff       	callq  403050 <syscall@plt>
  40d90f:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  40d913:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40d917:	89 04 9a             	mov    %eax,(%rdx,%rbx,4)
  40d91a:	48 89 e6             	mov    %rsp,%rsi
  40d91d:	45 31 c9             	xor    %r9d,%r9d
  40d920:	41 b8 ff ff ff ff    	mov    $0xffffffff,%r8d
  40d926:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
  40d92b:	31 d2                	xor    %edx,%edx
  40d92d:	bf 2a 01 00 00       	mov    $0x12a,%edi
  40d932:	31 c0                	xor    %eax,%eax
  40d934:	c5 f9 7f 44 24 10    	vmovdqa %xmm0,0x10(%rsp)
  40d93a:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40d940:	48 c7 44 24 40 00 00 	movq   $0x0,0x40(%rsp)
  40d947:	00 00 
  40d949:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
  40d950:	c7 44 24 04 48 00 00 	movl   $0x48,0x4(%rsp)
  40d957:	00 
  40d958:	48 c7 44 24 08 01 00 	movq   $0x1,0x8(%rsp)
  40d95f:	00 00 
  40d961:	48 c7 44 24 20 03 00 	movq   $0x3,0x20(%rsp)
  40d968:	00 00 
  40d96a:	48 c7 44 24 28 60 00 	movq   $0x60,0x28(%rsp)
  40d971:	00 00 
  40d973:	e8 d8 56 ff ff       	callq  403050 <syscall@plt>
  40d978:	48 8b 55 30          	mov    0x30(%rbp),%rdx
  40d97c:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40d980:	89 04 9a             	mov    %eax,(%rdx,%rbx,4)
  40d983:	48 89 e6             	mov    %rsp,%rsi
  40d986:	45 31 c9             	xor    %r9d,%r9d
  40d989:	41 b8 ff ff ff ff    	mov    $0xffffffff,%r8d
  40d98f:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
  40d994:	31 d2                	xor    %edx,%edx
  40d996:	bf 2a 01 00 00       	mov    $0x12a,%edi
  40d99b:	31 c0                	xor    %eax,%eax
  40d99d:	c5 f9 7f 44 24 10    	vmovdqa %xmm0,0x10(%rsp)
  40d9a3:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40d9a9:	48 c7 44 24 40 00 00 	movq   $0x0,0x40(%rsp)
  40d9b0:	00 00 
  40d9b2:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
  40d9b9:	c7 44 24 04 48 00 00 	movl   $0x48,0x4(%rsp)
  40d9c0:	00 
  40d9c1:	48 c7 44 24 08 09 00 	movq   $0x9,0x8(%rsp)
  40d9c8:	00 00 
  40d9ca:	48 c7 44 24 20 03 00 	movq   $0x3,0x20(%rsp)
  40d9d1:	00 00 
  40d9d3:	48 c7 44 24 28 60 00 	movq   $0x60,0x28(%rsp)
  40d9da:	00 00 
  40d9dc:	e8 6f 56 ff ff       	callq  403050 <syscall@plt>
  40d9e1:	48 8b 55 48          	mov    0x48(%rbp),%rdx
  40d9e5:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40d9e9:	89 04 9a             	mov    %eax,(%rdx,%rbx,4)
  40d9ec:	48 b8 77 04 00 3c 07 	movabs $0x73c000477,%rax
  40d9f3:	00 00 00 
  40d9f6:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40d9fc:	48 89 e6             	mov    %rsp,%rsi
  40d9ff:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
  40da04:	45 31 c9             	xor    %r9d,%r9d
  40da07:	41 b8 ff ff ff ff    	mov    $0xffffffff,%r8d
  40da0d:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
  40da12:	31 d2                	xor    %edx,%edx
  40da14:	bf 2a 01 00 00       	mov    $0x12a,%edi
  40da19:	31 c0                	xor    %eax,%eax
  40da1b:	c5 f9 7f 44 24 10    	vmovdqa %xmm0,0x10(%rsp)
  40da21:	48 c7 44 24 40 00 00 	movq   $0x0,0x40(%rsp)
  40da28:	00 00 
  40da2a:	c7 04 24 04 00 00 00 	movl   $0x4,(%rsp)
  40da31:	c7 44 24 04 48 00 00 	movl   $0x48,0x4(%rsp)
  40da38:	00 
  40da39:	48 c7 44 24 08 2a 01 	movq   $0x12a,0x8(%rsp)
  40da40:	00 00 
  40da42:	48 c7 44 24 20 03 00 	movq   $0x3,0x20(%rsp)
  40da49:	00 00 
  40da4b:	48 c7 44 24 28 60 00 	movq   $0x60,0x28(%rsp)
  40da52:	00 00 
  40da54:	e8 f7 55 ff ff       	callq  403050 <syscall@plt>
  40da59:	48 8b 55 60          	mov    0x60(%rbp),%rdx
  40da5d:	c5 f9 ef c0          	vpxor  %xmm0,%xmm0,%xmm0
  40da61:	89 04 9a             	mov    %eax,(%rdx,%rbx,4)
  40da64:	48 b8 22 08 f8 bf 0f 	movabs $0xfbff80822,%rax
  40da6b:	00 00 00 
  40da6e:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40da74:	41 b8 ff ff ff ff    	mov    $0xffffffff,%r8d
  40da7a:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
  40da7f:	48 89 e6             	mov    %rsp,%rsi
  40da82:	45 31 c9             	xor    %r9d,%r9d
  40da85:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
  40da8a:	31 d2                	xor    %edx,%edx
  40da8c:	bf 2a 01 00 00       	mov    $0x12a,%edi
  40da91:	31 c0                	xor    %eax,%eax
  40da93:	48 c7 44 24 40 00 00 	movq   $0x0,0x40(%rsp)
  40da9a:	00 00 
  40da9c:	c7 04 24 04 00 00 00 	movl   $0x4,(%rsp)
  40daa3:	c7 44 24 04 48 00 00 	movl   $0x48,0x4(%rsp)
  40daaa:	00 
  40daab:	48 c7 44 24 08 2b 01 	movq   $0x12b,0x8(%rsp)
  40dab2:	00 00 
  40dab4:	48 c7 44 24 20 03 00 	movq   $0x3,0x20(%rsp)
  40dabb:	00 00 
  40dabd:	48 c7 44 24 28 60 00 	movq   $0x60,0x28(%rsp)
  40dac4:	00 00 
  40dac6:	c5 f9 7f 44 24 10    	vmovdqa %xmm0,0x10(%rsp)
  40dacc:	e8 7f 55 ff ff       	callq  403050 <syscall@plt>
  40dad1:	49 89 c0             	mov    %rax,%r8
  40dad4:	48 8b 45 78          	mov    0x78(%rbp),%rax
  40dad8:	44 89 04 98          	mov    %r8d,(%rax,%rbx,4)
  40dadc:	48 83 c4 58          	add    $0x58,%rsp
  40dae0:	5b                   	pop    %rbx
  40dae1:	5d                   	pop    %rbp
  40dae2:	c3                   	retq   
  40dae3:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40daea:	00 00 00 
  40daed:	0f 1f 00             	nopl   (%rax)

000000000040daf0 <_ZNSt7__cxx119to_stringEi>:
  40daf0:	41 56                	push   %r14
  40daf2:	89 f0                	mov    %esi,%eax
  40daf4:	c1 f8 1f             	sar    $0x1f,%eax
  40daf7:	41 55                	push   %r13
  40daf9:	41 89 f6             	mov    %esi,%r14d
  40dafc:	49 89 fd             	mov    %rdi,%r13
  40daff:	41 54                	push   %r12
  40db01:	41 c1 ee 1f          	shr    $0x1f,%r14d
  40db05:	55                   	push   %rbp
  40db06:	89 f5                	mov    %esi,%ebp
  40db08:	31 c5                	xor    %eax,%ebp
  40db0a:	29 c5                	sub    %eax,%ebp
  40db0c:	53                   	push   %rbx
  40db0d:	83 fd 09             	cmp    $0x9,%ebp
  40db10:	0f 86 86 01 00 00    	jbe    40dc9c <_ZNSt7__cxx119to_stringEi+0x1ac>
  40db16:	83 fd 63             	cmp    $0x63,%ebp
  40db19:	0f 86 9f 01 00 00    	jbe    40dcbe <_ZNSt7__cxx119to_stringEi+0x1ce>
  40db1f:	81 fd e7 03 00 00    	cmp    $0x3e7,%ebp
  40db25:	0f 86 b3 01 00 00    	jbe    40dcde <_ZNSt7__cxx119to_stringEi+0x1ee>
  40db2b:	89 eb                	mov    %ebp,%ebx
  40db2d:	48 89 da             	mov    %rbx,%rdx
  40db30:	81 fd 0f 27 00 00    	cmp    $0x270f,%ebp
  40db36:	0f 86 92 01 00 00    	jbe    40dcce <_ZNSt7__cxx119to_stringEi+0x1de>
  40db3c:	b9 01 00 00 00       	mov    $0x1,%ecx
  40db41:	48 bf 4b 59 86 38 d6 	movabs $0x346dc5d63886594b,%rdi
  40db48:	c5 6d 34 
  40db4b:	eb 24                	jmp    40db71 <_ZNSt7__cxx119to_stringEi+0x81>
  40db4d:	0f 1f 00             	nopl   (%rax)
  40db50:	83 fa 63             	cmp    $0x63,%edx
  40db53:	0f 86 c7 00 00 00    	jbe    40dc20 <_ZNSt7__cxx119to_stringEi+0x130>
  40db59:	81 fa e7 03 00 00    	cmp    $0x3e7,%edx
  40db5f:	0f 86 1b 01 00 00    	jbe    40dc80 <_ZNSt7__cxx119to_stringEi+0x190>
  40db65:	81 fa 0f 27 00 00    	cmp    $0x270f,%edx
  40db6b:	0f 86 1f 01 00 00    	jbe    40dc90 <_ZNSt7__cxx119to_stringEi+0x1a0>
  40db71:	48 89 d0             	mov    %rdx,%rax
  40db74:	48 89 d6             	mov    %rdx,%rsi
  40db77:	48 f7 e7             	mul    %rdi
  40db7a:	89 c8                	mov    %ecx,%eax
  40db7c:	83 c1 04             	add    $0x4,%ecx
  40db7f:	48 c1 ea 0b          	shr    $0xb,%rdx
  40db83:	48 81 fe 9f 86 01 00 	cmp    $0x1869f,%rsi
  40db8a:	77 c4                	ja     40db50 <_ZNSt7__cxx119to_stringEi+0x60>
  40db8c:	44 8d 60 03          	lea    0x3(%rax),%r12d
  40db90:	49 8d 45 10          	lea    0x10(%r13),%rax
  40db94:	49 89 45 00          	mov    %rax,0x0(%r13)
  40db98:	41 8d 34 0e          	lea    (%r14,%rcx,1),%esi
  40db9c:	ba 2d 00 00 00       	mov    $0x2d,%edx
  40dba1:	4c 89 ef             	mov    %r13,%rdi
  40dba4:	e8 67 57 ff ff       	callq  403310 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@plt>
  40dba9:	41 0f b6 ce          	movzbl %r14b,%ecx
  40dbad:	49 03 4d 00          	add    0x0(%r13),%rcx
  40dbb1:	eb 07                	jmp    40dbba <_ZNSt7__cxx119to_stringEi+0xca>
  40dbb3:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40dbb8:	89 eb                	mov    %ebp,%ebx
  40dbba:	48 69 d3 1f 85 eb 51 	imul   $0x51eb851f,%rbx,%rdx
  40dbc1:	89 e8                	mov    %ebp,%eax
  40dbc3:	48 c1 ea 25          	shr    $0x25,%rdx
  40dbc7:	6b f2 64             	imul   $0x64,%edx,%esi
  40dbca:	29 f0                	sub    %esi,%eax
  40dbcc:	01 c0                	add    %eax,%eax
  40dbce:	8d 78 01             	lea    0x1(%rax),%edi
  40dbd1:	0f b6 bf 20 06 41 00 	movzbl 0x410620(%rdi),%edi
  40dbd8:	0f b6 80 20 06 41 00 	movzbl 0x410620(%rax),%eax
  40dbdf:	89 ee                	mov    %ebp,%esi
  40dbe1:	89 d5                	mov    %edx,%ebp
  40dbe3:	44 89 e2             	mov    %r12d,%edx
  40dbe6:	40 88 3c 11          	mov    %dil,(%rcx,%rdx,1)
  40dbea:	41 8d 54 24 ff       	lea    -0x1(%r12),%edx
  40dbef:	88 04 11             	mov    %al,(%rcx,%rdx,1)
  40dbf2:	41 83 ec 02          	sub    $0x2,%r12d
  40dbf6:	81 fe 0f 27 00 00    	cmp    $0x270f,%esi
  40dbfc:	77 ba                	ja     40dbb8 <_ZNSt7__cxx119to_stringEi+0xc8>
  40dbfe:	81 fe e7 03 00 00    	cmp    $0x3e7,%esi
  40dc04:	77 4c                	ja     40dc52 <_ZNSt7__cxx119to_stringEi+0x162>
  40dc06:	83 c5 30             	add    $0x30,%ebp
  40dc09:	40 88 29             	mov    %bpl,(%rcx)
  40dc0c:	4c 89 e8             	mov    %r13,%rax
  40dc0f:	5b                   	pop    %rbx
  40dc10:	5d                   	pop    %rbp
  40dc11:	41 5c                	pop    %r12
  40dc13:	41 5d                	pop    %r13
  40dc15:	41 5e                	pop    %r14
  40dc17:	c3                   	retq   
  40dc18:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40dc1f:	00 
  40dc20:	83 c0 05             	add    $0x5,%eax
  40dc23:	41 89 cc             	mov    %ecx,%r12d
  40dc26:	49 8d 55 10          	lea    0x10(%r13),%rdx
  40dc2a:	49 89 55 00          	mov    %rdx,0x0(%r13)
  40dc2e:	41 8d 34 06          	lea    (%r14,%rax,1),%esi
  40dc32:	ba 2d 00 00 00       	mov    $0x2d,%edx
  40dc37:	4c 89 ef             	mov    %r13,%rdi
  40dc3a:	e8 d1 56 ff ff       	callq  403310 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@plt>
  40dc3f:	41 0f b6 ce          	movzbl %r14b,%ecx
  40dc43:	49 03 4d 00          	add    0x0(%r13),%rcx
  40dc47:	89 eb                	mov    %ebp,%ebx
  40dc49:	83 fd 63             	cmp    $0x63,%ebp
  40dc4c:	0f 87 68 ff ff ff    	ja     40dbba <_ZNSt7__cxx119to_stringEi+0xca>
  40dc52:	01 ed                	add    %ebp,%ebp
  40dc54:	8d 45 01             	lea    0x1(%rbp),%eax
  40dc57:	0f b6 80 20 06 41 00 	movzbl 0x410620(%rax),%eax
  40dc5e:	0f b6 ad 20 06 41 00 	movzbl 0x410620(%rbp),%ebp
  40dc65:	88 41 01             	mov    %al,0x1(%rcx)
  40dc68:	40 88 29             	mov    %bpl,(%rcx)
  40dc6b:	4c 89 e8             	mov    %r13,%rax
  40dc6e:	5b                   	pop    %rbx
  40dc6f:	5d                   	pop    %rbp
  40dc70:	41 5c                	pop    %r12
  40dc72:	41 5d                	pop    %r13
  40dc74:	41 5e                	pop    %r14
  40dc76:	c3                   	retq   
  40dc77:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40dc7e:	00 00 
  40dc80:	8d 48 06             	lea    0x6(%rax),%ecx
  40dc83:	44 8d 60 05          	lea    0x5(%rax),%r12d
  40dc87:	e9 04 ff ff ff       	jmpq   40db90 <_ZNSt7__cxx119to_stringEi+0xa0>
  40dc8c:	0f 1f 40 00          	nopl   0x0(%rax)
  40dc90:	8d 48 07             	lea    0x7(%rax),%ecx
  40dc93:	44 8d 60 06          	lea    0x6(%rax),%r12d
  40dc97:	e9 f4 fe ff ff       	jmpq   40db90 <_ZNSt7__cxx119to_stringEi+0xa0>
  40dc9c:	48 8d 47 10          	lea    0x10(%rdi),%rax
  40dca0:	48 89 07             	mov    %rax,(%rdi)
  40dca3:	41 8d 76 01          	lea    0x1(%r14),%esi
  40dca7:	ba 2d 00 00 00       	mov    $0x2d,%edx
  40dcac:	e8 5f 56 ff ff       	callq  403310 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@plt>
  40dcb1:	41 0f b6 ce          	movzbl %r14b,%ecx
  40dcb5:	49 03 4d 00          	add    0x0(%r13),%rcx
  40dcb9:	e9 48 ff ff ff       	jmpq   40dc06 <_ZNSt7__cxx119to_stringEi+0x116>
  40dcbe:	b8 02 00 00 00       	mov    $0x2,%eax
  40dcc3:	41 bc 01 00 00 00    	mov    $0x1,%r12d
  40dcc9:	e9 58 ff ff ff       	jmpq   40dc26 <_ZNSt7__cxx119to_stringEi+0x136>
  40dcce:	41 bc 03 00 00 00    	mov    $0x3,%r12d
  40dcd4:	b9 04 00 00 00       	mov    $0x4,%ecx
  40dcd9:	e9 b2 fe ff ff       	jmpq   40db90 <_ZNSt7__cxx119to_stringEi+0xa0>
  40dcde:	41 bc 02 00 00 00    	mov    $0x2,%r12d
  40dce4:	b9 03 00 00 00       	mov    $0x3,%ecx
  40dce9:	89 eb                	mov    %ebp,%ebx
  40dceb:	e9 a0 fe ff ff       	jmpq   40db90 <_ZNSt7__cxx119to_stringEi+0xa0>

000000000040dcf0 <_ZNSt10filesystem7__cxx114pathD1Ev>:
  40dcf0:	53                   	push   %rbx
  40dcf1:	48 89 fb             	mov    %rdi,%rbx
  40dcf4:	48 8b 77 20          	mov    0x20(%rdi),%rsi
  40dcf8:	48 85 f6             	test   %rsi,%rsi
  40dcfb:	74 09                	je     40dd06 <_ZNSt10filesystem7__cxx114pathD1Ev+0x16>
  40dcfd:	48 8d 7f 20          	lea    0x20(%rdi),%rdi
  40dd01:	e8 9a 53 ff ff       	callq  4030a0 <_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@plt>
  40dd06:	48 8b 3b             	mov    (%rbx),%rdi
  40dd09:	48 8d 43 10          	lea    0x10(%rbx),%rax
  40dd0d:	48 39 c7             	cmp    %rax,%rdi
  40dd10:	74 0e                	je     40dd20 <_ZNSt10filesystem7__cxx114pathD1Ev+0x30>
  40dd12:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  40dd16:	5b                   	pop    %rbx
  40dd17:	48 ff c6             	inc    %rsi
  40dd1a:	e9 b1 55 ff ff       	jmpq   4032d0 <_ZdlPvm@plt>
  40dd1f:	90                   	nop
  40dd20:	5b                   	pop    %rbx
  40dd21:	c3                   	retq   
  40dd22:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40dd29:	00 00 00 
  40dd2c:	0f 1f 40 00          	nopl   0x0(%rax)

000000000040dd30 <_ZN11PerfControl4sendEPKc>:
  40dd30:	55                   	push   %rbp
  40dd31:	48 89 f5             	mov    %rsi,%rbp
  40dd34:	53                   	push   %rbx
  40dd35:	48 89 fb             	mov    %rdi,%rbx
  40dd38:	48 89 f7             	mov    %rsi,%rdi
  40dd3b:	48 83 ec 18          	sub    $0x18,%rsp
  40dd3f:	e8 0c 54 ff ff       	callq  403150 <strlen@plt>
  40dd44:	8b 3b                	mov    (%rbx),%edi
  40dd46:	48 89 c2             	mov    %rax,%rdx
  40dd49:	48 89 ee             	mov    %rbp,%rsi
  40dd4c:	e8 bf 53 ff ff       	callq  403110 <write@plt>
  40dd51:	48 85 c0             	test   %rax,%rax
  40dd54:	78 30                	js     40dd86 <_ZN11PerfControl4sendEPKc+0x56>
  40dd56:	c6 44 24 0f 00       	movb   $0x0,0xf(%rsp)
  40dd5b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40dd60:	8b 7b 04             	mov    0x4(%rbx),%edi
  40dd63:	ba 01 00 00 00       	mov    $0x1,%edx
  40dd68:	48 8d 74 24 0f       	lea    0xf(%rsp),%rsi
  40dd6d:	e8 1e 56 ff ff       	callq  403390 <read@plt>
  40dd72:	48 83 f8 01          	cmp    $0x1,%rax
  40dd76:	75 3a                	jne    40ddb2 <_ZN11PerfControl4sendEPKc+0x82>
  40dd78:	80 7c 24 0f 0a       	cmpb   $0xa,0xf(%rsp)
  40dd7d:	75 e1                	jne    40dd60 <_ZN11PerfControl4sendEPKc+0x30>
  40dd7f:	48 83 c4 18          	add    $0x18,%rsp
  40dd83:	5b                   	pop    %rbx
  40dd84:	5d                   	pop    %rbp
  40dd85:	c3                   	retq   
  40dd86:	bf 10 00 00 00       	mov    $0x10,%edi
  40dd8b:	e8 d0 53 ff ff       	callq  403160 <__cxa_allocate_exception@plt>
  40dd90:	48 89 c7             	mov    %rax,%rdi
  40dd93:	be 34 05 41 00       	mov    $0x410534,%esi
  40dd98:	48 89 c5             	mov    %rax,%rbp
  40dd9b:	e8 90 53 ff ff       	callq  403130 <_ZNSt13runtime_errorC1EPKc@plt>
  40dda0:	ba e0 32 40 00       	mov    $0x4032e0,%edx
  40dda5:	be a0 2d 41 00       	mov    $0x412da0,%esi
  40ddaa:	48 89 ef             	mov    %rbp,%rdi
  40ddad:	e8 9e 56 ff ff       	callq  403450 <__cxa_throw@plt>
  40ddb2:	bf 10 00 00 00       	mov    $0x10,%edi
  40ddb7:	e8 a4 53 ff ff       	callq  403160 <__cxa_allocate_exception@plt>
  40ddbc:	48 89 c7             	mov    %rax,%rdi
  40ddbf:	be 4e 05 41 00       	mov    $0x41054e,%esi
  40ddc4:	48 89 c5             	mov    %rax,%rbp
  40ddc7:	e8 64 53 ff ff       	callq  403130 <_ZNSt13runtime_errorC1EPKc@plt>
  40ddcc:	eb d2                	jmp    40dda0 <_ZN11PerfControl4sendEPKc+0x70>
  40ddce:	48 89 c3             	mov    %rax,%rbx
  40ddd1:	eb 02                	jmp    40ddd5 <_ZN11PerfControl4sendEPKc+0xa5>
  40ddd3:	eb f9                	jmp    40ddce <_ZN11PerfControl4sendEPKc+0x9e>
  40ddd5:	48 89 ef             	mov    %rbp,%rdi
  40ddd8:	c5 f8 77             	vzeroupper 
  40dddb:	e8 30 54 ff ff       	callq  403210 <__cxa_free_exception@plt>
  40dde0:	48 89 df             	mov    %rbx,%rdi
  40dde3:	e8 88 56 ff ff       	callq  403470 <_Unwind_Resume@plt>
  40dde8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40ddef:	00 

000000000040ddf0 <_ZN11PerfControlC1Ev>:
  40ddf0:	41 57                	push   %r15
  40ddf2:	41 56                	push   %r14
  40ddf4:	41 55                	push   %r13
  40ddf6:	41 54                	push   %r12
  40ddf8:	55                   	push   %rbp
  40ddf9:	53                   	push   %rbx
  40ddfa:	48 89 fb             	mov    %rdi,%rbx
  40ddfd:	48 83 ec 38          	sub    $0x38,%rsp
  40de01:	48 c7 07 ff ff ff ff 	movq   $0xffffffffffffffff,(%rdi)
  40de08:	48 c7 47 08 00 00 00 	movq   $0x0,0x8(%rdi)
  40de0f:	00 
  40de10:	48 c7 47 10 00 00 00 	movq   $0x0,0x10(%rdi)
  40de17:	00 
  40de18:	bf 66 05 41 00       	mov    $0x410566,%edi
  40de1d:	e8 1e 55 ff ff       	callq  403340 <getenv@plt>
  40de22:	bf 77 05 41 00       	mov    $0x410577,%edi
  40de27:	48 89 c5             	mov    %rax,%rbp
  40de2a:	e8 11 55 ff ff       	callq  403340 <getenv@plt>
  40de2f:	bf 88 05 41 00       	mov    $0x410588,%edi
  40de34:	49 89 c4             	mov    %rax,%r12
  40de37:	e8 04 55 ff ff       	callq  403340 <getenv@plt>
  40de3c:	48 85 ed             	test   %rbp,%rbp
  40de3f:	74 0b                	je     40de4c <_ZN11PerfControlC1Ev+0x5c>
  40de41:	4d 85 e4             	test   %r12,%r12
  40de44:	74 06                	je     40de4c <_ZN11PerfControlC1Ev+0x5c>
  40de46:	80 7d 00 00          	cmpb   $0x0,0x0(%rbp)
  40de4a:	75 14                	jne    40de60 <_ZN11PerfControlC1Ev+0x70>
  40de4c:	48 83 c4 38          	add    $0x38,%rsp
  40de50:	5b                   	pop    %rbx
  40de51:	5d                   	pop    %rbp
  40de52:	41 5c                	pop    %r12
  40de54:	41 5d                	pop    %r13
  40de56:	41 5e                	pop    %r14
  40de58:	41 5f                	pop    %r15
  40de5a:	c3                   	retq   
  40de5b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40de60:	49 89 c5             	mov    %rax,%r13
  40de63:	48 85 c0             	test   %rax,%rax
  40de66:	74 76                	je     40dede <_ZN11PerfControlC1Ev+0xee>
  40de68:	4c 8d 74 24 20       	lea    0x20(%rsp),%r14
  40de6d:	48 89 c7             	mov    %rax,%rdi
  40de70:	4c 89 74 24 10       	mov    %r14,0x10(%rsp)
  40de75:	e8 d6 52 ff ff       	callq  403150 <strlen@plt>
  40de7a:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  40de7f:	49 89 c7             	mov    %rax,%r15
  40de82:	48 83 f8 0f          	cmp    $0xf,%rax
  40de86:	0f 87 bc 00 00 00    	ja     40df48 <_ZN11PerfControlC1Ev+0x158>
  40de8c:	48 83 f8 01          	cmp    $0x1,%rax
  40de90:	0f 85 a2 00 00 00    	jne    40df38 <_ZN11PerfControlC1Ev+0x148>
  40de96:	41 0f b6 55 00       	movzbl 0x0(%r13),%edx
  40de9b:	88 54 24 20          	mov    %dl,0x20(%rsp)
  40de9f:	4c 89 f2             	mov    %r14,%rdx
  40dea2:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  40dea7:	c6 04 02 00          	movb   $0x0,(%rdx,%rax,1)
  40deab:	48 8d 7c 24 10       	lea    0x10(%rsp),%rdi
  40deb0:	be 9c 05 41 00       	mov    $0x41059c,%esi
  40deb5:	e8 06 52 ff ff       	callq  4030c0 <_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc@plt>
  40deba:	48 8b 7c 24 10       	mov    0x10(%rsp),%rdi
  40debf:	41 89 c5             	mov    %eax,%r13d
  40dec2:	4c 39 f7             	cmp    %r14,%rdi
  40dec5:	74 0e                	je     40ded5 <_ZN11PerfControlC1Ev+0xe5>
  40dec7:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
  40decc:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40ded0:	e8 fb 53 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40ded5:	45 85 ed             	test   %r13d,%r13d
  40ded8:	0f 85 6e ff ff ff    	jne    40de4c <_ZN11PerfControlC1Ev+0x5c>
  40dede:	be 01 00 00 00       	mov    $0x1,%esi
  40dee3:	48 89 ef             	mov    %rbp,%rdi
  40dee6:	31 c0                	xor    %eax,%eax
  40dee8:	e8 33 53 ff ff       	callq  403220 <open@plt>
  40deed:	89 03                	mov    %eax,(%rbx)
  40deef:	31 f6                	xor    %esi,%esi
  40def1:	31 c0                	xor    %eax,%eax
  40def3:	4c 89 e7             	mov    %r12,%rdi
  40def6:	e8 25 53 ff ff       	callq  403220 <open@plt>
  40defb:	89 43 04             	mov    %eax,0x4(%rbx)
  40defe:	0b 03                	or     (%rbx),%eax
  40df00:	0f 89 46 ff ff ff    	jns    40de4c <_ZN11PerfControlC1Ev+0x5c>
  40df06:	bf 10 00 00 00       	mov    $0x10,%edi
  40df0b:	e8 50 52 ff ff       	callq  403160 <__cxa_allocate_exception@plt>
  40df10:	48 89 c7             	mov    %rax,%rdi
  40df13:	be a0 05 41 00       	mov    $0x4105a0,%esi
  40df18:	48 89 c5             	mov    %rax,%rbp
  40df1b:	e8 10 52 ff ff       	callq  403130 <_ZNSt13runtime_errorC1EPKc@plt>
  40df20:	ba e0 32 40 00       	mov    $0x4032e0,%edx
  40df25:	be a0 2d 41 00       	mov    $0x412da0,%esi
  40df2a:	48 89 ef             	mov    %rbp,%rdi
  40df2d:	e8 1e 55 ff ff       	callq  403450 <__cxa_throw@plt>
  40df32:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40df38:	48 85 c0             	test   %rax,%rax
  40df3b:	75 48                	jne    40df85 <_ZN11PerfControlC1Ev+0x195>
  40df3d:	4c 89 f2             	mov    %r14,%rdx
  40df40:	e9 5d ff ff ff       	jmpq   40dea2 <_ZN11PerfControlC1Ev+0xb2>
  40df45:	0f 1f 00             	nopl   (%rax)
  40df48:	48 8d 7c 24 10       	lea    0x10(%rsp),%rdi
  40df4d:	31 d2                	xor    %edx,%edx
  40df4f:	48 8d 74 24 08       	lea    0x8(%rsp),%rsi
  40df54:	e8 27 55 ff ff       	callq  403480 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@plt>
  40df59:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
  40df5e:	48 89 c7             	mov    %rax,%rdi
  40df61:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
  40df66:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
  40df6b:	4c 89 fa             	mov    %r15,%rdx
  40df6e:	4c 89 ee             	mov    %r13,%rsi
  40df71:	e8 fa 52 ff ff       	callq  403270 <memcpy@plt>
  40df76:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
  40df7b:	48 8b 54 24 10       	mov    0x10(%rsp),%rdx
  40df80:	e9 1d ff ff ff       	jmpq   40dea2 <_ZN11PerfControlC1Ev+0xb2>
  40df85:	4c 89 f7             	mov    %r14,%rdi
  40df88:	eb e1                	jmp    40df6b <_ZN11PerfControlC1Ev+0x17b>
  40df8a:	49 89 c4             	mov    %rax,%r12
  40df8d:	48 89 ef             	mov    %rbp,%rdi
  40df90:	c5 f8 77             	vzeroupper 
  40df93:	e8 78 52 ff ff       	callq  403210 <__cxa_free_exception@plt>
  40df98:	4c 89 e7             	mov    %r12,%rdi
  40df9b:	e8 d0 54 ff ff       	callq  403470 <_Unwind_Resume@plt>

000000000040dfa0 <_ZN11PerfControlD1Ev>:
  40dfa0:	53                   	push   %rbx
  40dfa1:	48 89 fb             	mov    %rdi,%rbx
  40dfa4:	8b 3f                	mov    (%rdi),%edi
  40dfa6:	85 ff                	test   %edi,%edi
  40dfa8:	78 05                	js     40dfaf <_ZN11PerfControlD1Ev+0xf>
  40dfaa:	e8 21 55 ff ff       	callq  4034d0 <close@plt>
  40dfaf:	8b 7b 04             	mov    0x4(%rbx),%edi
  40dfb2:	85 ff                	test   %edi,%edi
  40dfb4:	79 0a                	jns    40dfc0 <_ZN11PerfControlD1Ev+0x20>
  40dfb6:	5b                   	pop    %rbx
  40dfb7:	c3                   	retq   
  40dfb8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40dfbf:	00 
  40dfc0:	e8 0b 55 ff ff       	callq  4034d0 <close@plt>
  40dfc5:	5b                   	pop    %rbx
  40dfc6:	c3                   	retq   
  40dfc7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40dfce:	00 00 

000000000040dfd0 <_ZN8Counters4openEi>:
  40dfd0:	41 57                	push   %r15
  40dfd2:	48 8d 47 18          	lea    0x18(%rdi),%rax
  40dfd6:	41 56                	push   %r14
  40dfd8:	49 89 fe             	mov    %rdi,%r14
  40dfdb:	41 55                	push   %r13
  40dfdd:	41 54                	push   %r12
  40dfdf:	55                   	push   %rbp
  40dfe0:	48 89 fd             	mov    %rdi,%rbp
  40dfe3:	53                   	push   %rbx
  40dfe4:	48 63 de             	movslq %esi,%rbx
  40dfe7:	4c 8d 24 9d 00 00 00 	lea    0x0(,%rbx,4),%r12
  40dfee:	00 
  40dfef:	48 83 ec 48          	sub    $0x48,%rsp
  40dff3:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  40dff8:	48 8d 47 30          	lea    0x30(%rdi),%rax
  40dffc:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
  40e001:	48 8d 47 48          	lea    0x48(%rdi),%rax
  40e005:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
  40e00a:	48 8d 47 60          	lea    0x60(%rdi),%rax
  40e00e:	c4 e1 f9 6e c0       	vmovq  %rax,%xmm0
  40e013:	48 8d 47 78          	lea    0x78(%rdi),%rax
  40e017:	c4 e3 f9 22 c0 01    	vpinsrq $0x1,%rax,%xmm0,%xmm0
  40e01d:	89 74 24 0c          	mov    %esi,0xc(%rsp)
  40e021:	48 89 7c 24 10       	mov    %rdi,0x10(%rsp)
  40e026:	c5 f9 7f 44 24 30    	vmovdqa %xmm0,0x30(%rsp)
  40e02c:	4c 8d 7c 24 18       	lea    0x18(%rsp),%r15
  40e031:	eb 5a                	jmp    40e08d <_ZN8Counters4openEi+0xbd>
  40e033:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40e038:	4c 39 ef             	cmp    %r13,%rdi
  40e03b:	74 12                	je     40e04f <_ZN8Counters4openEi+0x7f>
  40e03d:	be ff 00 00 00       	mov    $0xff,%esi
  40e042:	4c 89 14 24          	mov    %r10,(%rsp)
  40e046:	e8 45 51 ff ff       	callq  403190 <memset@plt>
  40e04b:	4c 8b 14 24          	mov    (%rsp),%r10
  40e04f:	48 89 da             	mov    %rbx,%rdx
  40e052:	4c 29 d2             	sub    %r10,%rdx
  40e055:	48 c1 e2 02          	shl    $0x2,%rdx
  40e059:	4d 8d 54 15 00       	lea    0x0(%r13,%rdx,1),%r10
  40e05e:	4d 39 d5             	cmp    %r10,%r13
  40e061:	74 15                	je     40e078 <_ZN8Counters4openEi+0xa8>
  40e063:	be ff 00 00 00       	mov    $0xff,%esi
  40e068:	4c 89 ef             	mov    %r13,%rdi
  40e06b:	4c 89 14 24          	mov    %r10,(%rsp)
  40e06f:	e8 1c 51 ff ff       	callq  403190 <memset@plt>
  40e074:	4c 8b 14 24          	mov    (%rsp),%r10
  40e078:	4d 89 56 08          	mov    %r10,0x8(%r14)
  40e07c:	48 8d 44 24 40       	lea    0x40(%rsp),%rax
  40e081:	4c 39 f8             	cmp    %r15,%rax
  40e084:	74 72                	je     40e0f8 <_ZN8Counters4openEi+0x128>
  40e086:	4d 8b 37             	mov    (%r15),%r14
  40e089:	49 83 c7 08          	add    $0x8,%r15
  40e08d:	49 8b 3e             	mov    (%r14),%rdi
  40e090:	49 8b 76 10          	mov    0x10(%r14),%rsi
  40e094:	48 29 fe             	sub    %rdi,%rsi
  40e097:	48 89 f0             	mov    %rsi,%rax
  40e09a:	48 c1 f8 02          	sar    $0x2,%rax
  40e09e:	48 39 c3             	cmp    %rax,%rbx
  40e0a1:	0f 87 b9 00 00 00    	ja     40e160 <_ZN8Counters4openEi+0x190>
  40e0a7:	4d 8b 6e 08          	mov    0x8(%r14),%r13
  40e0ab:	4c 89 ea             	mov    %r13,%rdx
  40e0ae:	48 29 fa             	sub    %rdi,%rdx
  40e0b1:	49 89 d2             	mov    %rdx,%r10
  40e0b4:	49 c1 fa 02          	sar    $0x2,%r10
  40e0b8:	4c 39 d3             	cmp    %r10,%rbx
  40e0bb:	0f 87 77 ff ff ff    	ja     40e038 <_ZN8Counters4openEi+0x68>
  40e0c1:	49 89 fa             	mov    %rdi,%r10
  40e0c4:	48 85 db             	test   %rbx,%rbx
  40e0c7:	74 1d                	je     40e0e6 <_ZN8Counters4openEi+0x116>
  40e0c9:	4d 01 e2             	add    %r12,%r10
  40e0cc:	4c 39 d7             	cmp    %r10,%rdi
  40e0cf:	74 15                	je     40e0e6 <_ZN8Counters4openEi+0x116>
  40e0d1:	4c 89 e2             	mov    %r12,%rdx
  40e0d4:	be ff 00 00 00       	mov    $0xff,%esi
  40e0d9:	4c 89 14 24          	mov    %r10,(%rsp)
  40e0dd:	e8 ae 50 ff ff       	callq  403190 <memset@plt>
  40e0e2:	4c 8b 14 24          	mov    (%rsp),%r10
  40e0e6:	4d 39 d5             	cmp    %r10,%r13
  40e0e9:	75 8d                	jne    40e078 <_ZN8Counters4openEi+0xa8>
  40e0eb:	48 8d 44 24 40       	lea    0x40(%rsp),%rax
  40e0f0:	4c 39 f8             	cmp    %r15,%rax
  40e0f3:	75 91                	jne    40e086 <_ZN8Counters4openEi+0xb6>
  40e0f5:	0f 1f 00             	nopl   (%rax)
  40e0f8:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  40e0fc:	48 8d 74 24 10       	lea    0x10(%rsp),%rsi
  40e101:	89 c2                	mov    %eax,%edx
  40e103:	31 c9                	xor    %ecx,%ecx
  40e105:	bf 20 d8 40 00       	mov    $0x40d820,%edi
  40e10a:	48 89 6c 24 10       	mov    %rbp,0x10(%rsp)
  40e10f:	89 44 24 18          	mov    %eax,0x18(%rsp)
  40e113:	e8 a8 52 ff ff       	callq  4033c0 <GOMP_parallel@plt>
  40e118:	48 8b 55 00          	mov    0x0(%rbp),%rdx
  40e11c:	48 8b 75 08          	mov    0x8(%rbp),%rsi
  40e120:	c6 85 90 00 00 00 01 	movb   $0x1,0x90(%rbp)
  40e127:	48 39 d6             	cmp    %rdx,%rsi
  40e12a:	74 24                	je     40e150 <_ZN8Counters4openEi+0x180>
  40e12c:	b9 01 00 00 00       	mov    $0x1,%ecx
  40e131:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40e138:	8b 02                	mov    (%rdx),%eax
  40e13a:	48 83 c2 04          	add    $0x4,%rdx
  40e13e:	f7 d0                	not    %eax
  40e140:	c1 e8 1f             	shr    $0x1f,%eax
  40e143:	21 c1                	and    %eax,%ecx
  40e145:	48 39 f2             	cmp    %rsi,%rdx
  40e148:	75 ee                	jne    40e138 <_ZN8Counters4openEi+0x168>
  40e14a:	88 8d 90 00 00 00    	mov    %cl,0x90(%rbp)
  40e150:	48 83 c4 48          	add    $0x48,%rsp
  40e154:	5b                   	pop    %rbx
  40e155:	5d                   	pop    %rbp
  40e156:	41 5c                	pop    %r12
  40e158:	41 5d                	pop    %r13
  40e15a:	41 5e                	pop    %r14
  40e15c:	41 5f                	pop    %r15
  40e15e:	c3                   	retq   
  40e15f:	90                   	nop
  40e160:	48 b8 ff ff ff ff ff 	movabs $0x1fffffffffffffff,%rax
  40e167:	ff ff 1f 
  40e16a:	48 39 c3             	cmp    %rax,%rbx
  40e16d:	77 7b                	ja     40e1ea <_ZN8Counters4openEi+0x21a>
  40e16f:	48 85 db             	test   %rbx,%rbx
  40e172:	74 5c                	je     40e1d0 <_ZN8Counters4openEi+0x200>
  40e174:	4c 89 e7             	mov    %r12,%rdi
  40e177:	e8 44 51 ff ff       	callq  4032c0 <_Znwm@plt>
  40e17c:	4e 8d 2c 20          	lea    (%rax,%r12,1),%r13
  40e180:	49 89 c2             	mov    %rax,%r10
  40e183:	49 39 c5             	cmp    %rax,%r13
  40e186:	74 53                	je     40e1db <_ZN8Counters4openEi+0x20b>
  40e188:	be ff 00 00 00       	mov    $0xff,%esi
  40e18d:	48 89 c7             	mov    %rax,%rdi
  40e190:	4c 89 e2             	mov    %r12,%rdx
  40e193:	e8 f8 4f ff ff       	callq  403190 <memset@plt>
  40e198:	49 8b 3e             	mov    (%r14),%rdi
  40e19b:	49 8b 76 10          	mov    0x10(%r14),%rsi
  40e19f:	49 89 c2             	mov    %rax,%r10
  40e1a2:	48 29 fe             	sub    %rdi,%rsi
  40e1a5:	4c 89 e8             	mov    %r13,%rax
  40e1a8:	c4 c1 f9 6e ca       	vmovq  %r10,%xmm1
  40e1ad:	c4 c3 f1 22 c5 01    	vpinsrq $0x1,%r13,%xmm1,%xmm0
  40e1b3:	49 89 46 10          	mov    %rax,0x10(%r14)
  40e1b7:	c4 c1 7a 7f 06       	vmovdqu %xmm0,(%r14)
  40e1bc:	48 85 ff             	test   %rdi,%rdi
  40e1bf:	0f 84 b7 fe ff ff    	je     40e07c <_ZN8Counters4openEi+0xac>
  40e1c5:	e8 06 51 ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40e1ca:	e9 ad fe ff ff       	jmpq   40e07c <_ZN8Counters4openEi+0xac>
  40e1cf:	90                   	nop
  40e1d0:	4c 89 e0             	mov    %r12,%rax
  40e1d3:	45 31 d2             	xor    %r10d,%r10d
  40e1d6:	45 31 ed             	xor    %r13d,%r13d
  40e1d9:	eb cd                	jmp    40e1a8 <_ZN8Counters4openEi+0x1d8>
  40e1db:	49 8b 3e             	mov    (%r14),%rdi
  40e1de:	49 8b 76 10          	mov    0x10(%r14),%rsi
  40e1e2:	4c 89 e8             	mov    %r13,%rax
  40e1e5:	48 29 fe             	sub    %rdi,%rsi
  40e1e8:	eb be                	jmp    40e1a8 <_ZN8Counters4openEi+0x1d8>
  40e1ea:	bf c8 05 41 00       	mov    $0x4105c8,%edi
  40e1ef:	e8 7c 4f ff ff       	callq  403170 <_ZSt20__throw_length_errorPKc@plt>
  40e1f4:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40e1fb:	00 00 00 
  40e1fe:	66 90                	xchg   %ax,%ax

000000000040e200 <_ZNK8Counters4readEv>:
  40e200:	55                   	push   %rbp
  40e201:	48 89 e5             	mov    %rsp,%rbp
  40e204:	41 57                	push   %r15
  40e206:	41 56                	push   %r14
  40e208:	41 55                	push   %r13
  40e20a:	41 54                	push   %r12
  40e20c:	49 89 fc             	mov    %rdi,%r12
  40e20f:	53                   	push   %rbx
  40e210:	48 83 ec 38          	sub    $0x38,%rsp
  40e214:	c5 fd 28 05 04 26 00 	vmovapd 0x2604(%rip),%ymm0        # 410820 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x200>
  40e21b:	00 
  40e21c:	48 8b 05 15 26 00 00 	mov    0x2615(%rip),%rax        # 410838 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x218>
  40e223:	44 0f b6 b6 90 00 00 	movzbl 0x90(%rsi),%r14d
  40e22a:	00 
  40e22b:	c5 fd 11 47 08       	vmovupd %ymm0,0x8(%rdi)
  40e230:	c6 07 00             	movb   $0x0,(%rdi)
  40e233:	c5 fb 12 05 fd 25 00 	vmovddup 0x25fd(%rip),%xmm0        # 410838 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x218>
  40e23a:	00 
  40e23b:	48 89 47 38          	mov    %rax,0x38(%rdi)
  40e23f:	c7 47 40 00 00 00 00 	movl   $0x0,0x40(%rdi)
  40e246:	c5 f9 11 47 28       	vmovupd %xmm0,0x28(%rdi)
  40e24b:	45 84 f6             	test   %r14b,%r14b
  40e24e:	0f 84 44 01 00 00    	je     40e398 <_ZNK8Counters4readEv+0x198>
  40e254:	48 8b 4e 08          	mov    0x8(%rsi),%rcx
  40e258:	48 8b 16             	mov    (%rsi),%rdx
  40e25b:	48 89 c8             	mov    %rcx,%rax
  40e25e:	48 29 d0             	sub    %rdx,%rax
  40e261:	48 c1 f8 02          	sar    $0x2,%rax
  40e265:	c6 07 01             	movb   $0x1,(%rdi)
  40e268:	89 47 40             	mov    %eax,0x40(%rdi)
  40e26b:	48 89 f3             	mov    %rsi,%rbx
  40e26e:	48 39 d1             	cmp    %rdx,%rcx
  40e271:	0f 84 8c 03 00 00    	je     40e603 <_ZNK8Counters4readEv+0x403>
  40e277:	45 31 ff             	xor    %r15d,%r15d
  40e27a:	c5 f8 77             	vzeroupper 
  40e27d:	eb 1e                	jmp    40e29d <_ZNK8Counters4readEv+0x9d>
  40e27f:	90                   	nop
  40e280:	45 31 f6             	xor    %r14d,%r14d
  40e283:	48 8b 13             	mov    (%rbx),%rdx
  40e286:	48 8b 43 08          	mov    0x8(%rbx),%rax
  40e28a:	49 ff c7             	inc    %r15
  40e28d:	48 29 d0             	sub    %rdx,%rax
  40e290:	48 c1 f8 02          	sar    $0x2,%rax
  40e294:	49 39 c7             	cmp    %rax,%r15
  40e297:	0f 83 23 01 00 00    	jae    40e3c0 <_ZNK8Counters4readEv+0x1c0>
  40e29d:	42 8b 3c ba          	mov    (%rdx,%r15,4),%edi
  40e2a1:	48 8d 74 24 10       	lea    0x10(%rsp),%rsi
  40e2a6:	ba 18 00 00 00       	mov    $0x18,%edx
  40e2ab:	4e 8d 2c bd 00 00 00 	lea    0x0(,%r15,4),%r13
  40e2b2:	00 
  40e2b3:	e8 d8 50 ff ff       	callq  403390 <read@plt>
  40e2b8:	48 83 f8 18          	cmp    $0x18,%rax
  40e2bc:	0f 85 ee 00 00 00    	jne    40e3b0 <_ZNK8Counters4readEv+0x1b0>
  40e2c2:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
  40e2c7:	48 85 c0             	test   %rax,%rax
  40e2ca:	0f 84 e0 00 00 00    	je     40e3b0 <_ZNK8Counters4readEv+0x1b0>
  40e2d0:	c5 f0 57 c9          	vxorps %xmm1,%xmm1,%xmm1
  40e2d4:	62 f1 f7 08 7b d0    	vcvtusi2sd %rax,%xmm1,%xmm2
  40e2da:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
  40e2df:	ba 01 00 00 00       	mov    $0x1,%edx
  40e2e4:	48 85 c0             	test   %rax,%rax
  40e2e7:	48 0f 45 d0          	cmovne %rax,%rdx
  40e2eb:	62 f1 f7 08 7b d8    	vcvtusi2sd %rax,%xmm1,%xmm3
  40e2f1:	62 f1 f7 08 7b c2    	vcvtusi2sd %rdx,%xmm1,%xmm0
  40e2f7:	48 8b 43 18          	mov    0x18(%rbx),%rax
  40e2fb:	42 8b 3c 28          	mov    (%rax,%r13,1),%edi
  40e2ff:	c5 eb 5e c0          	vdivsd %xmm0,%xmm2,%xmm0
  40e303:	c4 c1 7b 5d 44 24 18 	vminsd 0x18(%r12),%xmm0,%xmm0
  40e30a:	c4 c1 7b 11 44 24 18 	vmovsd %xmm0,0x18(%r12)
  40e311:	62 f1 f7 08 7b 44 24 	vcvtusi2sdq 0x10(%rsp),%xmm1,%xmm0
  40e318:	02 
  40e319:	c5 fb 59 c3          	vmulsd %xmm3,%xmm0,%xmm0
  40e31d:	c5 fb 5e c2          	vdivsd %xmm2,%xmm0,%xmm0
  40e321:	c4 c1 7b 58 44 24 08 	vaddsd 0x8(%r12),%xmm0,%xmm0
  40e328:	c4 c1 7b 11 44 24 08 	vmovsd %xmm0,0x8(%r12)
  40e32f:	85 ff                	test   %edi,%edi
  40e331:	0f 88 49 ff ff ff    	js     40e280 <_ZNK8Counters4readEv+0x80>
  40e337:	ba 18 00 00 00       	mov    $0x18,%edx
  40e33c:	48 8d 74 24 10       	lea    0x10(%rsp),%rsi
  40e341:	e8 4a 50 ff ff       	callq  403390 <read@plt>
  40e346:	48 83 f8 18          	cmp    $0x18,%rax
  40e34a:	c5 f0 57 c9          	vxorps %xmm1,%xmm1,%xmm1
  40e34e:	0f 85 2c ff ff ff    	jne    40e280 <_ZNK8Counters4readEv+0x80>
  40e354:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
  40e359:	48 85 c0             	test   %rax,%rax
  40e35c:	0f 84 1e ff ff ff    	je     40e280 <_ZNK8Counters4readEv+0x80>
  40e362:	62 f1 f7 08 7b 54 24 	vcvtusi2sdq 0x18(%rsp),%xmm1,%xmm2
  40e369:	03 
  40e36a:	62 f1 f7 08 7b 44 24 	vcvtusi2sdq 0x10(%rsp),%xmm1,%xmm0
  40e371:	02 
  40e372:	c5 fb 59 c2          	vmulsd %xmm2,%xmm0,%xmm0
  40e376:	62 f1 f7 08 7b d0    	vcvtusi2sd %rax,%xmm1,%xmm2
  40e37c:	c5 fb 5e c2          	vdivsd %xmm2,%xmm0,%xmm0
  40e380:	c4 c1 7b 58 44 24 10 	vaddsd 0x10(%r12),%xmm0,%xmm0
  40e387:	c4 c1 7b 11 44 24 10 	vmovsd %xmm0,0x10(%r12)
  40e38e:	e9 f0 fe ff ff       	jmpq   40e283 <_ZNK8Counters4readEv+0x83>
  40e393:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40e398:	c5 f8 77             	vzeroupper 
  40e39b:	48 83 c4 38          	add    $0x38,%rsp
  40e39f:	5b                   	pop    %rbx
  40e3a0:	4c 89 e0             	mov    %r12,%rax
  40e3a3:	41 5c                	pop    %r12
  40e3a5:	41 5d                	pop    %r13
  40e3a7:	41 5e                	pop    %r14
  40e3a9:	41 5f                	pop    %r15
  40e3ab:	5d                   	pop    %rbp
  40e3ac:	c3                   	retq   
  40e3ad:	0f 1f 00             	nopl   (%rax)
  40e3b0:	41 c6 04 24 00       	movb   $0x0,(%r12)
  40e3b5:	eb e4                	jmp    40e39b <_ZNK8Counters4readEv+0x19b>
  40e3b7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40e3be:	00 00 
  40e3c0:	45 84 f6             	test   %r14b,%r14b
  40e3c3:	75 0c                	jne    40e3d1 <_ZNK8Counters4readEv+0x1d1>
  40e3c5:	48 8b 05 6c 24 00 00 	mov    0x246c(%rip),%rax        # 410838 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x218>
  40e3cc:	49 89 44 24 10       	mov    %rax,0x10(%r12)
  40e3d1:	4c 8b 7b 30          	mov    0x30(%rbx),%r15
  40e3d5:	4c 8b 73 38          	mov    0x38(%rbx),%r14
  40e3d9:	4d 39 f7             	cmp    %r14,%r15
  40e3dc:	0f 84 29 02 00 00    	je     40e60b <_ZNK8Counters4readEv+0x40b>
  40e3e2:	c5 d9 57 e4          	vxorpd %xmm4,%xmm4,%xmm4
  40e3e6:	c5 fb 11 64 24 08    	vmovsd %xmm4,0x8(%rsp)
  40e3ec:	c4 c1 f9 7e e5       	vmovq  %xmm4,%r13
  40e3f1:	eb 5d                	jmp    40e450 <_ZNK8Counters4readEv+0x250>
  40e3f3:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40e3f8:	ba 18 00 00 00       	mov    $0x18,%edx
  40e3fd:	48 8d 74 24 10       	lea    0x10(%rsp),%rsi
  40e402:	e8 89 4f ff ff       	callq  403390 <read@plt>
  40e407:	48 83 f8 18          	cmp    $0x18,%rax
  40e40b:	c5 f0 57 c9          	vxorps %xmm1,%xmm1,%xmm1
  40e40f:	75 46                	jne    40e457 <_ZNK8Counters4readEv+0x257>
  40e411:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
  40e416:	48 85 c0             	test   %rax,%rax
  40e419:	74 3c                	je     40e457 <_ZNK8Counters4readEv+0x257>
  40e41b:	62 f1 f7 08 7b 54 24 	vcvtusi2sdq 0x18(%rsp),%xmm1,%xmm2
  40e422:	03 
  40e423:	62 f1 f7 08 7b 44 24 	vcvtusi2sdq 0x10(%rsp),%xmm1,%xmm0
  40e42a:	02 
  40e42b:	c4 c1 f9 6e ed       	vmovq  %r13,%xmm5
  40e430:	49 83 c7 04          	add    $0x4,%r15
  40e434:	c5 fb 59 c2          	vmulsd %xmm2,%xmm0,%xmm0
  40e438:	62 f1 f7 08 7b d0    	vcvtusi2sd %rax,%xmm1,%xmm2
  40e43e:	c5 fb 5e c2          	vdivsd %xmm2,%xmm0,%xmm0
  40e442:	c5 d3 58 e0          	vaddsd %xmm0,%xmm5,%xmm4
  40e446:	c4 c1 f9 7e e5       	vmovq  %xmm4,%r13
  40e44b:	4d 39 fe             	cmp    %r15,%r14
  40e44e:	74 11                	je     40e461 <_ZNK8Counters4readEv+0x261>
  40e450:	41 8b 3f             	mov    (%r15),%edi
  40e453:	85 ff                	test   %edi,%edi
  40e455:	79 a1                	jns    40e3f8 <_ZNK8Counters4readEv+0x1f8>
  40e457:	49 bd 00 00 00 00 00 	movabs $0xbff0000000000000,%r13
  40e45e:	00 f0 bf 
  40e461:	4c 8b 7b 48          	mov    0x48(%rbx),%r15
  40e465:	4c 8b 73 50          	mov    0x50(%rbx),%r14
  40e469:	4d 89 6c 24 20       	mov    %r13,0x20(%r12)
  40e46e:	4c 8b 6c 24 08       	mov    0x8(%rsp),%r13
  40e473:	4d 39 f7             	cmp    %r14,%r15
  40e476:	75 60                	jne    40e4d8 <_ZNK8Counters4readEv+0x2d8>
  40e478:	eb 6f                	jmp    40e4e9 <_ZNK8Counters4readEv+0x2e9>
  40e47a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40e480:	ba 18 00 00 00       	mov    $0x18,%edx
  40e485:	48 8d 74 24 10       	lea    0x10(%rsp),%rsi
  40e48a:	e8 01 4f ff ff       	callq  403390 <read@plt>
  40e48f:	48 83 f8 18          	cmp    $0x18,%rax
  40e493:	c5 f0 57 c9          	vxorps %xmm1,%xmm1,%xmm1
  40e497:	75 46                	jne    40e4df <_ZNK8Counters4readEv+0x2df>
  40e499:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
  40e49e:	48 85 c0             	test   %rax,%rax
  40e4a1:	74 3c                	je     40e4df <_ZNK8Counters4readEv+0x2df>
  40e4a3:	62 f1 f7 08 7b 54 24 	vcvtusi2sdq 0x18(%rsp),%xmm1,%xmm2
  40e4aa:	03 
  40e4ab:	62 f1 f7 08 7b 44 24 	vcvtusi2sdq 0x10(%rsp),%xmm1,%xmm0
  40e4b2:	02 
  40e4b3:	c4 c1 f9 6e fd       	vmovq  %r13,%xmm7
  40e4b8:	49 83 c7 04          	add    $0x4,%r15
  40e4bc:	c5 fb 59 c2          	vmulsd %xmm2,%xmm0,%xmm0
  40e4c0:	62 f1 f7 08 7b d0    	vcvtusi2sd %rax,%xmm1,%xmm2
  40e4c6:	c5 fb 5e c2          	vdivsd %xmm2,%xmm0,%xmm0
  40e4ca:	c5 c3 58 f0          	vaddsd %xmm0,%xmm7,%xmm6
  40e4ce:	c4 c1 f9 7e f5       	vmovq  %xmm6,%r13
  40e4d3:	4d 39 fe             	cmp    %r15,%r14
  40e4d6:	74 11                	je     40e4e9 <_ZNK8Counters4readEv+0x2e9>
  40e4d8:	41 8b 3f             	mov    (%r15),%edi
  40e4db:	85 ff                	test   %edi,%edi
  40e4dd:	79 a1                	jns    40e480 <_ZNK8Counters4readEv+0x280>
  40e4df:	49 bd 00 00 00 00 00 	movabs $0xbff0000000000000,%r13
  40e4e6:	00 f0 bf 
  40e4e9:	4c 8b 7b 60          	mov    0x60(%rbx),%r15
  40e4ed:	4c 8b 73 68          	mov    0x68(%rbx),%r14
  40e4f1:	4d 89 6c 24 28       	mov    %r13,0x28(%r12)
  40e4f6:	4c 8b 6c 24 08       	mov    0x8(%rsp),%r13
  40e4fb:	4d 39 f7             	cmp    %r14,%r15
  40e4fe:	75 60                	jne    40e560 <_ZNK8Counters4readEv+0x360>
  40e500:	eb 6f                	jmp    40e571 <_ZNK8Counters4readEv+0x371>
  40e502:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40e508:	ba 18 00 00 00       	mov    $0x18,%edx
  40e50d:	48 8d 74 24 10       	lea    0x10(%rsp),%rsi
  40e512:	e8 79 4e ff ff       	callq  403390 <read@plt>
  40e517:	48 83 f8 18          	cmp    $0x18,%rax
  40e51b:	c5 f0 57 c9          	vxorps %xmm1,%xmm1,%xmm1
  40e51f:	75 46                	jne    40e567 <_ZNK8Counters4readEv+0x367>
  40e521:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
  40e526:	48 85 c0             	test   %rax,%rax
  40e529:	74 3c                	je     40e567 <_ZNK8Counters4readEv+0x367>
  40e52b:	62 f1 f7 08 7b 54 24 	vcvtusi2sdq 0x18(%rsp),%xmm1,%xmm2
  40e532:	03 
  40e533:	62 f1 f7 08 7b 44 24 	vcvtusi2sdq 0x10(%rsp),%xmm1,%xmm0
  40e53a:	02 
  40e53b:	c4 c1 f9 6e ed       	vmovq  %r13,%xmm5
  40e540:	49 83 c7 04          	add    $0x4,%r15
  40e544:	c5 fb 59 c2          	vmulsd %xmm2,%xmm0,%xmm0
  40e548:	62 f1 f7 08 7b d0    	vcvtusi2sd %rax,%xmm1,%xmm2
  40e54e:	c5 fb 5e c2          	vdivsd %xmm2,%xmm0,%xmm0
  40e552:	c5 d3 58 e0          	vaddsd %xmm0,%xmm5,%xmm4
  40e556:	c4 c1 f9 7e e5       	vmovq  %xmm4,%r13
  40e55b:	4d 39 fe             	cmp    %r15,%r14
  40e55e:	74 11                	je     40e571 <_ZNK8Counters4readEv+0x371>
  40e560:	41 8b 3f             	mov    (%r15),%edi
  40e563:	85 ff                	test   %edi,%edi
  40e565:	79 a1                	jns    40e508 <_ZNK8Counters4readEv+0x308>
  40e567:	49 bd 00 00 00 00 00 	movabs $0xbff0000000000000,%r13
  40e56e:	00 f0 bf 
  40e571:	4c 8b 73 78          	mov    0x78(%rbx),%r14
  40e575:	48 8b 9b 80 00 00 00 	mov    0x80(%rbx),%rbx
  40e57c:	4d 89 6c 24 30       	mov    %r13,0x30(%r12)
  40e581:	4c 8b 6c 24 08       	mov    0x8(%rsp),%r13
  40e586:	49 39 de             	cmp    %rbx,%r14
  40e589:	75 5d                	jne    40e5e8 <_ZNK8Counters4readEv+0x3e8>
  40e58b:	eb 6c                	jmp    40e5f9 <_ZNK8Counters4readEv+0x3f9>
  40e58d:	0f 1f 00             	nopl   (%rax)
  40e590:	ba 18 00 00 00       	mov    $0x18,%edx
  40e595:	48 8d 74 24 10       	lea    0x10(%rsp),%rsi
  40e59a:	e8 f1 4d ff ff       	callq  403390 <read@plt>
  40e59f:	48 83 f8 18          	cmp    $0x18,%rax
  40e5a3:	75 4a                	jne    40e5ef <_ZNK8Counters4readEv+0x3ef>
  40e5a5:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
  40e5aa:	48 85 c0             	test   %rax,%rax
  40e5ad:	74 40                	je     40e5ef <_ZNK8Counters4readEv+0x3ef>
  40e5af:	c5 f0 57 c9          	vxorps %xmm1,%xmm1,%xmm1
  40e5b3:	62 f1 f7 08 7b 54 24 	vcvtusi2sdq 0x18(%rsp),%xmm1,%xmm2
  40e5ba:	03 
  40e5bb:	62 f1 f7 08 7b 44 24 	vcvtusi2sdq 0x10(%rsp),%xmm1,%xmm0
  40e5c2:	02 
  40e5c3:	c4 c1 f9 6e fd       	vmovq  %r13,%xmm7
  40e5c8:	49 83 c6 04          	add    $0x4,%r14
  40e5cc:	c5 fb 59 c2          	vmulsd %xmm2,%xmm0,%xmm0
  40e5d0:	62 f1 f7 08 7b d0    	vcvtusi2sd %rax,%xmm1,%xmm2
  40e5d6:	c5 fb 5e c2          	vdivsd %xmm2,%xmm0,%xmm0
  40e5da:	c5 c3 58 f0          	vaddsd %xmm0,%xmm7,%xmm6
  40e5de:	c4 c1 f9 7e f5       	vmovq  %xmm6,%r13
  40e5e3:	4c 39 f3             	cmp    %r14,%rbx
  40e5e6:	74 11                	je     40e5f9 <_ZNK8Counters4readEv+0x3f9>
  40e5e8:	41 8b 3e             	mov    (%r14),%edi
  40e5eb:	85 ff                	test   %edi,%edi
  40e5ed:	79 a1                	jns    40e590 <_ZNK8Counters4readEv+0x390>
  40e5ef:	49 bd 00 00 00 00 00 	movabs $0xbff0000000000000,%r13
  40e5f6:	00 f0 bf 
  40e5f9:	4d 89 6c 24 38       	mov    %r13,0x38(%r12)
  40e5fe:	e9 98 fd ff ff       	jmpq   40e39b <_ZNK8Counters4readEv+0x19b>
  40e603:	c5 f8 77             	vzeroupper 
  40e606:	e9 c6 fd ff ff       	jmpq   40e3d1 <_ZNK8Counters4readEv+0x1d1>
  40e60b:	c5 d1 57 ed          	vxorpd %xmm5,%xmm5,%xmm5
  40e60f:	c5 fb 11 6c 24 08    	vmovsd %xmm5,0x8(%rsp)
  40e615:	c4 c1 f9 7e ed       	vmovq  %xmm5,%r13
  40e61a:	e9 42 fe ff ff       	jmpq   40e461 <_ZNK8Counters4readEv+0x261>
  40e61f:	90                   	nop

000000000040e620 <_ZN8CountersD1Ev>:
  40e620:	41 56                	push   %r14
  40e622:	48 8d 47 18          	lea    0x18(%rdi),%rax
  40e626:	41 55                	push   %r13
  40e628:	49 89 fd             	mov    %rdi,%r13
  40e62b:	41 54                	push   %r12
  40e62d:	55                   	push   %rbp
  40e62e:	53                   	push   %rbx
  40e62f:	48 83 ec 30          	sub    $0x30,%rsp
  40e633:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  40e638:	48 8d 47 30          	lea    0x30(%rdi),%rax
  40e63c:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
  40e641:	48 8d 47 48          	lea    0x48(%rdi),%rax
  40e645:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  40e64a:	48 8d 47 60          	lea    0x60(%rdi),%rax
  40e64e:	c4 e1 f9 6e c0       	vmovq  %rax,%xmm0
  40e653:	48 89 3c 24          	mov    %rdi,(%rsp)
  40e657:	48 8d 47 78          	lea    0x78(%rdi),%rax
  40e65b:	c4 e3 f9 22 c0 01    	vpinsrq $0x1,%rax,%xmm0,%xmm0
  40e661:	c5 f9 7f 44 24 20    	vmovdqa %xmm0,0x20(%rsp)
  40e667:	49 89 e4             	mov    %rsp,%r12
  40e66a:	4c 8d 74 24 30       	lea    0x30(%rsp),%r14
  40e66f:	90                   	nop
  40e670:	49 8b 04 24          	mov    (%r12),%rax
  40e674:	48 8b 18             	mov    (%rax),%rbx
  40e677:	48 8b 68 08          	mov    0x8(%rax),%rbp
  40e67b:	48 39 dd             	cmp    %rbx,%rbp
  40e67e:	74 14                	je     40e694 <_ZN8CountersD1Ev+0x74>
  40e680:	8b 3b                	mov    (%rbx),%edi
  40e682:	85 ff                	test   %edi,%edi
  40e684:	78 05                	js     40e68b <_ZN8CountersD1Ev+0x6b>
  40e686:	e8 45 4e ff ff       	callq  4034d0 <close@plt>
  40e68b:	48 83 c3 04          	add    $0x4,%rbx
  40e68f:	48 39 dd             	cmp    %rbx,%rbp
  40e692:	75 ec                	jne    40e680 <_ZN8CountersD1Ev+0x60>
  40e694:	49 83 c4 08          	add    $0x8,%r12
  40e698:	4d 39 e6             	cmp    %r12,%r14
  40e69b:	75 d3                	jne    40e670 <_ZN8CountersD1Ev+0x50>
  40e69d:	49 8b 7d 78          	mov    0x78(%r13),%rdi
  40e6a1:	48 85 ff             	test   %rdi,%rdi
  40e6a4:	74 0f                	je     40e6b5 <_ZN8CountersD1Ev+0x95>
  40e6a6:	49 8b b5 88 00 00 00 	mov    0x88(%r13),%rsi
  40e6ad:	48 29 fe             	sub    %rdi,%rsi
  40e6b0:	e8 1b 4c ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40e6b5:	49 8b 7d 60          	mov    0x60(%r13),%rdi
  40e6b9:	48 85 ff             	test   %rdi,%rdi
  40e6bc:	74 0c                	je     40e6ca <_ZN8CountersD1Ev+0xaa>
  40e6be:	49 8b 75 70          	mov    0x70(%r13),%rsi
  40e6c2:	48 29 fe             	sub    %rdi,%rsi
  40e6c5:	e8 06 4c ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40e6ca:	49 8b 7d 48          	mov    0x48(%r13),%rdi
  40e6ce:	48 85 ff             	test   %rdi,%rdi
  40e6d1:	74 0c                	je     40e6df <_ZN8CountersD1Ev+0xbf>
  40e6d3:	49 8b 75 58          	mov    0x58(%r13),%rsi
  40e6d7:	48 29 fe             	sub    %rdi,%rsi
  40e6da:	e8 f1 4b ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40e6df:	49 8b 7d 30          	mov    0x30(%r13),%rdi
  40e6e3:	48 85 ff             	test   %rdi,%rdi
  40e6e6:	74 0c                	je     40e6f4 <_ZN8CountersD1Ev+0xd4>
  40e6e8:	49 8b 75 40          	mov    0x40(%r13),%rsi
  40e6ec:	48 29 fe             	sub    %rdi,%rsi
  40e6ef:	e8 dc 4b ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40e6f4:	49 8b 7d 18          	mov    0x18(%r13),%rdi
  40e6f8:	48 85 ff             	test   %rdi,%rdi
  40e6fb:	74 0c                	je     40e709 <_ZN8CountersD1Ev+0xe9>
  40e6fd:	49 8b 75 28          	mov    0x28(%r13),%rsi
  40e701:	48 29 fe             	sub    %rdi,%rsi
  40e704:	e8 c7 4b ff ff       	callq  4032d0 <_ZdlPvm@plt>
  40e709:	49 8b 7d 00          	mov    0x0(%r13),%rdi
  40e70d:	48 85 ff             	test   %rdi,%rdi
  40e710:	74 18                	je     40e72a <_ZN8CountersD1Ev+0x10a>
  40e712:	49 8b 75 10          	mov    0x10(%r13),%rsi
  40e716:	48 83 c4 30          	add    $0x30,%rsp
  40e71a:	5b                   	pop    %rbx
  40e71b:	5d                   	pop    %rbp
  40e71c:	41 5c                	pop    %r12
  40e71e:	41 5d                	pop    %r13
  40e720:	48 29 fe             	sub    %rdi,%rsi
  40e723:	41 5e                	pop    %r14
  40e725:	e9 a6 4b ff ff       	jmpq   4032d0 <_ZdlPvm@plt>
  40e72a:	48 83 c4 30          	add    $0x30,%rsp
  40e72e:	5b                   	pop    %rbx
  40e72f:	5d                   	pop    %rbp
  40e730:	41 5c                	pop    %r12
  40e732:	41 5d                	pop    %r13
  40e734:	41 5e                	pop    %r14
  40e736:	c3                   	retq   
  40e737:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40e73e:	00 00 

000000000040e740 <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_>:
  40e740:	41 57                	push   %r15
  40e742:	49 89 ff             	mov    %rdi,%r15
  40e745:	41 56                	push   %r14
  40e747:	41 55                	push   %r13
  40e749:	49 89 f5             	mov    %rsi,%r13
  40e74c:	41 54                	push   %r12
  40e74e:	49 89 cc             	mov    %rcx,%r12
  40e751:	55                   	push   %rbp
  40e752:	48 89 d5             	mov    %rdx,%rbp
  40e755:	53                   	push   %rbx
  40e756:	48 83 ec 28          	sub    $0x28,%rsp
  40e75a:	44 89 44 24 0c       	mov    %r8d,0xc(%rsp)
  40e75f:	e8 dc 48 ff ff       	callq  403040 <__errno_location@plt>
  40e764:	44 8b 30             	mov    (%rax),%r14d
  40e767:	c7 00 00 00 00 00    	movl   $0x0,(%rax)
  40e76d:	8b 54 24 0c          	mov    0xc(%rsp),%edx
  40e771:	48 8d 74 24 18       	lea    0x18(%rsp),%rsi
  40e776:	48 89 ef             	mov    %rbp,%rdi
  40e779:	48 89 c3             	mov    %rax,%rbx
  40e77c:	41 ff d7             	callq  *%r15
  40e77f:	48 8b 4c 24 18       	mov    0x18(%rsp),%rcx
  40e784:	48 39 e9             	cmp    %rbp,%rcx
  40e787:	74 3f                	je     40e7c8 <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x88>
  40e789:	8b 33                	mov    (%rbx),%esi
  40e78b:	83 fe 22             	cmp    $0x22,%esi
  40e78e:	74 30                	je     40e7c0 <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x80>
  40e790:	ba 00 00 00 80       	mov    $0x80000000,%edx
  40e795:	48 01 c2             	add    %rax,%rdx
  40e798:	48 c1 ea 20          	shr    $0x20,%rdx
  40e79c:	75 22                	jne    40e7c0 <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x80>
  40e79e:	4d 85 e4             	test   %r12,%r12
  40e7a1:	74 07                	je     40e7aa <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x6a>
  40e7a3:	48 29 e9             	sub    %rbp,%rcx
  40e7a6:	49 89 0c 24          	mov    %rcx,(%r12)
  40e7aa:	85 f6                	test   %esi,%esi
  40e7ac:	75 03                	jne    40e7b1 <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x71>
  40e7ae:	44 89 33             	mov    %r14d,(%rbx)
  40e7b1:	48 83 c4 28          	add    $0x28,%rsp
  40e7b5:	5b                   	pop    %rbx
  40e7b6:	5d                   	pop    %rbp
  40e7b7:	41 5c                	pop    %r12
  40e7b9:	41 5d                	pop    %r13
  40e7bb:	41 5e                	pop    %r14
  40e7bd:	41 5f                	pop    %r15
  40e7bf:	c3                   	retq   
  40e7c0:	4c 89 ef             	mov    %r13,%rdi
  40e7c3:	e8 d8 4b ff ff       	callq  4033a0 <_ZSt20__throw_out_of_rangePKc@plt>
  40e7c8:	4c 89 ef             	mov    %r13,%rdi
  40e7cb:	e8 e0 49 ff ff       	callq  4031b0 <_ZSt24__throw_invalid_argumentPKc@plt>
  40e7d0:	48 89 c7             	mov    %rax,%rdi
  40e7d3:	83 3b 00             	cmpl   $0x0,(%rbx)
  40e7d6:	75 03                	jne    40e7db <_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_+0x9b>
  40e7d8:	44 89 33             	mov    %r14d,(%rbx)
  40e7db:	c5 f8 77             	vzeroupper 
  40e7de:	e8 8d 4c ff ff       	callq  403470 <_Unwind_Resume@plt>
  40e7e3:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40e7ea:	00 00 00 
  40e7ed:	0f 1f 00             	nopl   (%rax)

000000000040e7f0 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_OS8_>:
  40e7f0:	41 55                	push   %r13
  40e7f2:	49 89 f5             	mov    %rsi,%r13
  40e7f5:	41 54                	push   %r12
  40e7f7:	49 89 fc             	mov    %rdi,%r12
  40e7fa:	48 89 f7             	mov    %rsi,%rdi
  40e7fd:	55                   	push   %rbp
  40e7fe:	48 89 d5             	mov    %rdx,%rbp
  40e801:	e8 4a 49 ff ff       	callq  403150 <strlen@plt>
  40e806:	49 89 c0             	mov    %rax,%r8
  40e809:	4c 89 e9             	mov    %r13,%rcx
  40e80c:	31 d2                	xor    %edx,%edx
  40e80e:	31 f6                	xor    %esi,%esi
  40e810:	48 89 ef             	mov    %rbp,%rdi
  40e813:	e8 c8 4b ff ff       	callq  4033e0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@plt>
  40e818:	49 8d 54 24 10       	lea    0x10(%r12),%rdx
  40e81d:	49 89 14 24          	mov    %rdx,(%r12)
  40e821:	48 8d 50 10          	lea    0x10(%rax),%rdx
  40e825:	48 8b 08             	mov    (%rax),%rcx
  40e828:	48 39 d1             	cmp    %rdx,%rcx
  40e82b:	74 33                	je     40e860 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_OS8_+0x70>
  40e82d:	49 89 0c 24          	mov    %rcx,(%r12)
  40e831:	48 8b 48 10          	mov    0x10(%rax),%rcx
  40e835:	49 89 4c 24 10       	mov    %rcx,0x10(%r12)
  40e83a:	48 8b 48 08          	mov    0x8(%rax),%rcx
  40e83e:	48 89 10             	mov    %rdx,(%rax)
  40e841:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
  40e848:	00 
  40e849:	49 89 4c 24 08       	mov    %rcx,0x8(%r12)
  40e84e:	c6 40 10 00          	movb   $0x0,0x10(%rax)
  40e852:	4c 89 e0             	mov    %r12,%rax
  40e855:	5d                   	pop    %rbp
  40e856:	41 5c                	pop    %r12
  40e858:	41 5d                	pop    %r13
  40e85a:	c3                   	retq   
  40e85b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40e860:	c5 fa 6f 40 10       	vmovdqu 0x10(%rax),%xmm0
  40e865:	c4 c1 7a 7f 44 24 10 	vmovdqu %xmm0,0x10(%r12)
  40e86c:	eb cc                	jmp    40e83a <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEPKS5_OS8_+0x4a>
  40e86e:	66 90                	xchg   %ax,%ax

000000000040e870 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_PKS5_>:
  40e870:	41 55                	push   %r13
  40e872:	49 89 d5             	mov    %rdx,%r13
  40e875:	41 54                	push   %r12
  40e877:	49 89 fc             	mov    %rdi,%r12
  40e87a:	48 89 d7             	mov    %rdx,%rdi
  40e87d:	55                   	push   %rbp
  40e87e:	48 89 f5             	mov    %rsi,%rbp
  40e881:	e8 ca 48 ff ff       	callq  403150 <strlen@plt>
  40e886:	48 89 c2             	mov    %rax,%rdx
  40e889:	48 b8 ff ff ff ff ff 	movabs $0x3fffffffffffffff,%rax
  40e890:	ff ff 3f 
  40e893:	48 2b 45 08          	sub    0x8(%rbp),%rax
  40e897:	48 39 c2             	cmp    %rax,%rdx
  40e89a:	77 62                	ja     40e8fe <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_PKS5_+0x8e>
  40e89c:	4c 89 ee             	mov    %r13,%rsi
  40e89f:	48 89 ef             	mov    %rbp,%rdi
  40e8a2:	e8 49 48 ff ff       	callq  4030f0 <_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@plt>
  40e8a7:	49 8d 54 24 10       	lea    0x10(%r12),%rdx
  40e8ac:	49 89 14 24          	mov    %rdx,(%r12)
  40e8b0:	48 8d 50 10          	lea    0x10(%rax),%rdx
  40e8b4:	48 8b 08             	mov    (%rax),%rcx
  40e8b7:	48 39 d1             	cmp    %rdx,%rcx
  40e8ba:	74 34                	je     40e8f0 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_PKS5_+0x80>
  40e8bc:	49 89 0c 24          	mov    %rcx,(%r12)
  40e8c0:	48 8b 48 10          	mov    0x10(%rax),%rcx
  40e8c4:	49 89 4c 24 10       	mov    %rcx,0x10(%r12)
  40e8c9:	48 8b 48 08          	mov    0x8(%rax),%rcx
  40e8cd:	48 89 10             	mov    %rdx,(%rax)
  40e8d0:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
  40e8d7:	00 
  40e8d8:	49 89 4c 24 08       	mov    %rcx,0x8(%r12)
  40e8dd:	c6 40 10 00          	movb   $0x0,0x10(%rax)
  40e8e1:	4c 89 e0             	mov    %r12,%rax
  40e8e4:	5d                   	pop    %rbp
  40e8e5:	41 5c                	pop    %r12
  40e8e7:	41 5d                	pop    %r13
  40e8e9:	c3                   	retq   
  40e8ea:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40e8f0:	c5 fa 6f 40 10       	vmovdqu 0x10(%rax),%xmm0
  40e8f5:	c4 c1 7a 7f 44 24 10 	vmovdqu %xmm0,0x10(%r12)
  40e8fc:	eb cb                	jmp    40e8c9 <_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_PKS5_+0x59>
  40e8fe:	bf f9 05 41 00       	mov    $0x4105f9,%edi
  40e903:	e8 68 48 ff ff       	callq  403170 <_ZSt20__throw_length_errorPKc@plt>
  40e908:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40e90f:	00 

000000000040e910 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_>:
  40e910:	55                   	push   %rbp
  40e911:	48 89 f0             	mov    %rsi,%rax
  40e914:	48 89 e5             	mov    %rsp,%rbp
  40e917:	41 55                	push   %r13
  40e919:	41 54                	push   %r12
  40e91b:	49 89 d4             	mov    %rdx,%r12
  40e91e:	53                   	push   %rbx
  40e91f:	48 89 fb             	mov    %rdi,%rbx
  40e922:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  40e926:	48 8b 3f             	mov    (%rdi),%rdi
  40e929:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  40e92d:	48 29 fe             	sub    %rdi,%rsi
  40e930:	48 89 f2             	mov    %rsi,%rdx
  40e933:	48 c1 fa 03          	sar    $0x3,%rdx
  40e937:	48 39 c2             	cmp    %rax,%rdx
  40e93a:	0f 82 c8 01 00 00    	jb     40eb08 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1f8>
  40e940:	48 8b 4b 08          	mov    0x8(%rbx),%rcx
  40e944:	48 89 ce             	mov    %rcx,%rsi
  40e947:	48 29 fe             	sub    %rdi,%rsi
  40e94a:	48 c1 fe 03          	sar    $0x3,%rsi
  40e94e:	48 39 f0             	cmp    %rsi,%rax
  40e951:	0f 86 09 01 00 00    	jbe    40ea60 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x150>
  40e957:	4d 8b 0c 24          	mov    (%r12),%r9
  40e95b:	48 39 cf             	cmp    %rcx,%rdi
  40e95e:	74 6e                	je     40e9ce <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0xbe>
  40e960:	4c 8d 41 f8          	lea    -0x8(%rcx),%r8
  40e964:	49 29 f8             	sub    %rdi,%r8
  40e967:	4d 89 c2             	mov    %r8,%r10
  40e96a:	49 c1 ea 03          	shr    $0x3,%r10
  40e96e:	48 89 fa             	mov    %rdi,%rdx
  40e971:	49 ff c2             	inc    %r10
  40e974:	49 83 f8 10          	cmp    $0x10,%r8
  40e978:	76 33                	jbe    40e9ad <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x9d>
  40e97a:	4d 89 d0             	mov    %r10,%r8
  40e97d:	49 c1 e8 02          	shr    $0x2,%r8
  40e981:	49 c1 e0 05          	shl    $0x5,%r8
  40e985:	62 d2 fd 28 7c c1    	vpbroadcastq %r9,%ymm0
  40e98b:	49 01 f8             	add    %rdi,%r8
  40e98e:	66 90                	xchg   %ax,%ax
  40e990:	c5 fe 7f 02          	vmovdqu %ymm0,(%rdx)
  40e994:	48 83 c2 20          	add    $0x20,%rdx
  40e998:	49 39 d0             	cmp    %rdx,%r8
  40e99b:	75 f3                	jne    40e990 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x80>
  40e99d:	4c 89 d2             	mov    %r10,%rdx
  40e9a0:	48 83 e2 fc          	and    $0xfffffffffffffffc,%rdx
  40e9a4:	48 8d 3c d7          	lea    (%rdi,%rdx,8),%rdi
  40e9a8:	49 39 d2             	cmp    %rdx,%r10
  40e9ab:	74 1d                	je     40e9ca <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0xba>
  40e9ad:	48 8d 57 08          	lea    0x8(%rdi),%rdx
  40e9b1:	4c 89 0f             	mov    %r9,(%rdi)
  40e9b4:	48 39 d1             	cmp    %rdx,%rcx
  40e9b7:	74 11                	je     40e9ca <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0xba>
  40e9b9:	48 8d 57 10          	lea    0x10(%rdi),%rdx
  40e9bd:	4c 89 4f 08          	mov    %r9,0x8(%rdi)
  40e9c1:	48 39 d1             	cmp    %rdx,%rcx
  40e9c4:	74 04                	je     40e9ca <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0xba>
  40e9c6:	4c 89 4f 10          	mov    %r9,0x10(%rdi)
  40e9ca:	4d 8b 0c 24          	mov    (%r12),%r9
  40e9ce:	48 29 f0             	sub    %rsi,%rax
  40e9d1:	48 c1 e0 03          	shl    $0x3,%rax
  40e9d5:	48 8d 3c 01          	lea    (%rcx,%rax,1),%rdi
  40e9d9:	48 39 f9             	cmp    %rdi,%rcx
  40e9dc:	74 6c                	je     40ea4a <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x13a>
  40e9de:	48 83 e8 08          	sub    $0x8,%rax
  40e9e2:	48 89 c6             	mov    %rax,%rsi
  40e9e5:	48 c1 ee 03          	shr    $0x3,%rsi
  40e9e9:	48 89 ca             	mov    %rcx,%rdx
  40e9ec:	48 ff c6             	inc    %rsi
  40e9ef:	48 83 f8 10          	cmp    $0x10,%rax
  40e9f3:	76 38                	jbe    40ea2d <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x11d>
  40e9f5:	48 89 f0             	mov    %rsi,%rax
  40e9f8:	48 c1 e8 02          	shr    $0x2,%rax
  40e9fc:	48 c1 e0 05          	shl    $0x5,%rax
  40ea00:	62 d2 fd 28 7c c1    	vpbroadcastq %r9,%ymm0
  40ea06:	48 01 c8             	add    %rcx,%rax
  40ea09:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40ea10:	c5 fe 7f 02          	vmovdqu %ymm0,(%rdx)
  40ea14:	48 83 c2 20          	add    $0x20,%rdx
  40ea18:	48 39 d0             	cmp    %rdx,%rax
  40ea1b:	75 f3                	jne    40ea10 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x100>
  40ea1d:	48 89 f0             	mov    %rsi,%rax
  40ea20:	48 83 e0 fc          	and    $0xfffffffffffffffc,%rax
  40ea24:	48 8d 0c c1          	lea    (%rcx,%rax,8),%rcx
  40ea28:	48 39 c6             	cmp    %rax,%rsi
  40ea2b:	74 1d                	je     40ea4a <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x13a>
  40ea2d:	48 8d 41 08          	lea    0x8(%rcx),%rax
  40ea31:	4c 89 09             	mov    %r9,(%rcx)
  40ea34:	48 39 c7             	cmp    %rax,%rdi
  40ea37:	74 11                	je     40ea4a <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x13a>
  40ea39:	48 8d 41 10          	lea    0x10(%rcx),%rax
  40ea3d:	4c 89 49 08          	mov    %r9,0x8(%rcx)
  40ea41:	48 39 c7             	cmp    %rax,%rdi
  40ea44:	74 04                	je     40ea4a <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x13a>
  40ea46:	4c 89 49 10          	mov    %r9,0x10(%rcx)
  40ea4a:	48 89 7b 08          	mov    %rdi,0x8(%rbx)
  40ea4e:	c5 f8 77             	vzeroupper 
  40ea51:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40ea55:	5b                   	pop    %rbx
  40ea56:	41 5c                	pop    %r12
  40ea58:	41 5d                	pop    %r13
  40ea5a:	5d                   	pop    %rbp
  40ea5b:	c3                   	retq   
  40ea5c:	0f 1f 40 00          	nopl   0x0(%rax)
  40ea60:	48 89 fe             	mov    %rdi,%rsi
  40ea63:	48 85 c0             	test   %rax,%rax
  40ea66:	0f 84 85 00 00 00    	je     40eaf1 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1e1>
  40ea6c:	48 c1 e0 03          	shl    $0x3,%rax
  40ea70:	48 8d 34 07          	lea    (%rdi,%rax,1),%rsi
  40ea74:	4d 8b 0c 24          	mov    (%r12),%r9
  40ea78:	48 39 f7             	cmp    %rsi,%rdi
  40ea7b:	74 74                	je     40eaf1 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1e1>
  40ea7d:	48 83 e8 08          	sub    $0x8,%rax
  40ea81:	49 89 c0             	mov    %rax,%r8
  40ea84:	49 c1 e8 03          	shr    $0x3,%r8
  40ea88:	48 89 fa             	mov    %rdi,%rdx
  40ea8b:	49 ff c0             	inc    %r8
  40ea8e:	48 83 f8 10          	cmp    $0x10,%rax
  40ea92:	76 40                	jbe    40ead4 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1c4>
  40ea94:	4c 89 c0             	mov    %r8,%rax
  40ea97:	48 c1 e8 02          	shr    $0x2,%rax
  40ea9b:	48 c1 e0 05          	shl    $0x5,%rax
  40ea9f:	62 d2 fd 28 7c c1    	vpbroadcastq %r9,%ymm0
  40eaa5:	48 01 f8             	add    %rdi,%rax
  40eaa8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40eaaf:	00 
  40eab0:	c5 fe 7f 02          	vmovdqu %ymm0,(%rdx)
  40eab4:	48 83 c2 20          	add    $0x20,%rdx
  40eab8:	48 39 d0             	cmp    %rdx,%rax
  40eabb:	75 f3                	jne    40eab0 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1a0>
  40eabd:	4c 89 c0             	mov    %r8,%rax
  40eac0:	48 83 e0 fc          	and    $0xfffffffffffffffc,%rax
  40eac4:	48 8d 3c c7          	lea    (%rdi,%rax,8),%rdi
  40eac8:	49 39 c0             	cmp    %rax,%r8
  40eacb:	0f 84 1f 01 00 00    	je     40ebf0 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x2e0>
  40ead1:	c5 f8 77             	vzeroupper 
  40ead4:	48 8d 47 08          	lea    0x8(%rdi),%rax
  40ead8:	4c 89 0f             	mov    %r9,(%rdi)
  40eadb:	48 39 c6             	cmp    %rax,%rsi
  40eade:	74 11                	je     40eaf1 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1e1>
  40eae0:	48 8d 47 10          	lea    0x10(%rdi),%rax
  40eae4:	4c 89 4f 08          	mov    %r9,0x8(%rdi)
  40eae8:	48 39 c6             	cmp    %rax,%rsi
  40eaeb:	74 04                	je     40eaf1 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1e1>
  40eaed:	4c 89 4f 10          	mov    %r9,0x10(%rdi)
  40eaf1:	48 39 f1             	cmp    %rsi,%rcx
  40eaf4:	74 04                	je     40eafa <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1ea>
  40eaf6:	48 89 73 08          	mov    %rsi,0x8(%rbx)
  40eafa:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40eafe:	5b                   	pop    %rbx
  40eaff:	41 5c                	pop    %r12
  40eb01:	41 5d                	pop    %r13
  40eb03:	5d                   	pop    %rbp
  40eb04:	c3                   	retq   
  40eb05:	0f 1f 00             	nopl   (%rax)
  40eb08:	48 89 c1             	mov    %rax,%rcx
  40eb0b:	48 c1 e9 3c          	shr    $0x3c,%rcx
  40eb0f:	0f 85 f0 00 00 00    	jne    40ec05 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x2f5>
  40eb15:	4c 8d 2c c5 00 00 00 	lea    0x0(,%rax,8),%r13
  40eb1c:	00 
  40eb1d:	48 85 c0             	test   %rax,%rax
  40eb20:	0f 84 c2 00 00 00    	je     40ebe8 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x2d8>
  40eb26:	4c 89 ef             	mov    %r13,%rdi
  40eb29:	e8 92 47 ff ff       	callq  4032c0 <_Znwm@plt>
  40eb2e:	4e 8d 04 28          	lea    (%rax,%r13,1),%r8
  40eb32:	49 8b 3c 24          	mov    (%r12),%rdi
  40eb36:	48 89 c2             	mov    %rax,%rdx
  40eb39:	49 39 c0             	cmp    %rax,%r8
  40eb3c:	74 6f                	je     40ebad <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x29d>
  40eb3e:	49 83 ed 08          	sub    $0x8,%r13
  40eb42:	4c 89 ee             	mov    %r13,%rsi
  40eb45:	48 c1 ee 03          	shr    $0x3,%rsi
  40eb49:	48 ff c6             	inc    %rsi
  40eb4c:	49 83 fd 10          	cmp    $0x10,%r13
  40eb50:	76 3e                	jbe    40eb90 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x280>
  40eb52:	48 89 f1             	mov    %rsi,%rcx
  40eb55:	48 c1 e9 02          	shr    $0x2,%rcx
  40eb59:	48 c1 e1 05          	shl    $0x5,%rcx
  40eb5d:	62 f2 fd 28 7c c7    	vpbroadcastq %rdi,%ymm0
  40eb63:	48 01 c1             	add    %rax,%rcx
  40eb66:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40eb6d:	00 00 00 
  40eb70:	c5 fe 7f 00          	vmovdqu %ymm0,(%rax)
  40eb74:	48 83 c0 20          	add    $0x20,%rax
  40eb78:	48 39 c1             	cmp    %rax,%rcx
  40eb7b:	75 f3                	jne    40eb70 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x260>
  40eb7d:	48 89 f1             	mov    %rsi,%rcx
  40eb80:	48 83 e1 fc          	and    $0xfffffffffffffffc,%rcx
  40eb84:	48 8d 04 ca          	lea    (%rdx,%rcx,8),%rax
  40eb88:	48 39 f1             	cmp    %rsi,%rcx
  40eb8b:	74 73                	je     40ec00 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x2f0>
  40eb8d:	c5 f8 77             	vzeroupper 
  40eb90:	48 8d 48 08          	lea    0x8(%rax),%rcx
  40eb94:	48 89 38             	mov    %rdi,(%rax)
  40eb97:	49 39 c8             	cmp    %rcx,%r8
  40eb9a:	74 11                	je     40ebad <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x29d>
  40eb9c:	48 8d 48 10          	lea    0x10(%rax),%rcx
  40eba0:	48 89 78 08          	mov    %rdi,0x8(%rax)
  40eba4:	49 39 c8             	cmp    %rcx,%r8
  40eba7:	74 04                	je     40ebad <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x29d>
  40eba9:	48 89 78 10          	mov    %rdi,0x10(%rax)
  40ebad:	48 8b 3b             	mov    (%rbx),%rdi
  40ebb0:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  40ebb4:	48 29 fe             	sub    %rdi,%rsi
  40ebb7:	c4 e1 f9 6e ca       	vmovq  %rdx,%xmm1
  40ebbc:	c4 c3 f1 22 c0 01    	vpinsrq $0x1,%r8,%xmm1,%xmm0
  40ebc2:	4c 89 43 10          	mov    %r8,0x10(%rbx)
  40ebc6:	c5 fa 7f 03          	vmovdqu %xmm0,(%rbx)
  40ebca:	48 85 ff             	test   %rdi,%rdi
  40ebcd:	0f 84 27 ff ff ff    	je     40eafa <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1ea>
  40ebd3:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40ebd7:	5b                   	pop    %rbx
  40ebd8:	41 5c                	pop    %r12
  40ebda:	41 5d                	pop    %r13
  40ebdc:	5d                   	pop    %rbp
  40ebdd:	e9 ee 46 ff ff       	jmpq   4032d0 <_ZdlPvm@plt>
  40ebe2:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40ebe8:	31 d2                	xor    %edx,%edx
  40ebea:	45 31 c0             	xor    %r8d,%r8d
  40ebed:	eb c8                	jmp    40ebb7 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x2a7>
  40ebef:	90                   	nop
  40ebf0:	c5 f8 77             	vzeroupper 
  40ebf3:	e9 f9 fe ff ff       	jmpq   40eaf1 <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x1e1>
  40ebf8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40ebff:	00 
  40ec00:	c5 f8 77             	vzeroupper 
  40ec03:	eb a8                	jmp    40ebad <_ZNSt6vectorIPdSaIS0_EE14_M_fill_assignEmRKS0_+0x29d>
  40ec05:	bf c8 05 41 00       	mov    $0x4105c8,%edi
  40ec0a:	e8 61 45 ff ff       	callq  403170 <_ZSt20__throw_length_errorPKc@plt>
  40ec0f:	90                   	nop

000000000040ec10 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd>:
  40ec10:	55                   	push   %rbp
  40ec11:	48 89 f0             	mov    %rsi,%rax
  40ec14:	48 89 e5             	mov    %rsp,%rbp
  40ec17:	41 55                	push   %r13
  40ec19:	41 54                	push   %r12
  40ec1b:	49 89 d4             	mov    %rdx,%r12
  40ec1e:	53                   	push   %rbx
  40ec1f:	48 89 fb             	mov    %rdi,%rbx
  40ec22:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  40ec26:	48 8b 3f             	mov    (%rdi),%rdi
  40ec29:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  40ec2d:	48 29 fe             	sub    %rdi,%rsi
  40ec30:	48 89 f2             	mov    %rsi,%rdx
  40ec33:	48 c1 fa 03          	sar    $0x3,%rdx
  40ec37:	48 39 c2             	cmp    %rax,%rdx
  40ec3a:	0f 82 d0 01 00 00    	jb     40ee10 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x200>
  40ec40:	48 8b 4b 08          	mov    0x8(%rbx),%rcx
  40ec44:	48 89 ce             	mov    %rcx,%rsi
  40ec47:	48 29 fe             	sub    %rdi,%rsi
  40ec4a:	48 c1 fe 03          	sar    $0x3,%rsi
  40ec4e:	48 39 f0             	cmp    %rsi,%rax
  40ec51:	0f 86 09 01 00 00    	jbe    40ed60 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x150>
  40ec57:	c4 c1 7b 10 04 24    	vmovsd (%r12),%xmm0
  40ec5d:	48 39 cf             	cmp    %rcx,%rdi
  40ec60:	74 71                	je     40ecd3 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0xc3>
  40ec62:	4c 8d 41 f8          	lea    -0x8(%rcx),%r8
  40ec66:	49 29 f8             	sub    %rdi,%r8
  40ec69:	4d 89 c1             	mov    %r8,%r9
  40ec6c:	49 c1 e9 03          	shr    $0x3,%r9
  40ec70:	48 89 fa             	mov    %rdi,%rdx
  40ec73:	49 ff c1             	inc    %r9
  40ec76:	49 83 f8 10          	cmp    $0x10,%r8
  40ec7a:	76 31                	jbe    40ecad <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x9d>
  40ec7c:	4d 89 c8             	mov    %r9,%r8
  40ec7f:	49 c1 e8 02          	shr    $0x2,%r8
  40ec83:	49 c1 e0 05          	shl    $0x5,%r8
  40ec87:	c4 e2 7d 19 c8       	vbroadcastsd %xmm0,%ymm1
  40ec8c:	49 01 f8             	add    %rdi,%r8
  40ec8f:	90                   	nop
  40ec90:	c5 fd 11 0a          	vmovupd %ymm1,(%rdx)
  40ec94:	48 83 c2 20          	add    $0x20,%rdx
  40ec98:	49 39 d0             	cmp    %rdx,%r8
  40ec9b:	75 f3                	jne    40ec90 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x80>
  40ec9d:	4c 89 ca             	mov    %r9,%rdx
  40eca0:	48 83 e2 fc          	and    $0xfffffffffffffffc,%rdx
  40eca4:	48 8d 3c d7          	lea    (%rdi,%rdx,8),%rdi
  40eca8:	49 39 d1             	cmp    %rdx,%r9
  40ecab:	74 20                	je     40eccd <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0xbd>
  40ecad:	48 8d 57 08          	lea    0x8(%rdi),%rdx
  40ecb1:	c5 fb 11 07          	vmovsd %xmm0,(%rdi)
  40ecb5:	48 39 d1             	cmp    %rdx,%rcx
  40ecb8:	74 13                	je     40eccd <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0xbd>
  40ecba:	48 8d 57 10          	lea    0x10(%rdi),%rdx
  40ecbe:	c5 fb 11 47 08       	vmovsd %xmm0,0x8(%rdi)
  40ecc3:	48 39 d1             	cmp    %rdx,%rcx
  40ecc6:	74 05                	je     40eccd <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0xbd>
  40ecc8:	c5 fb 11 47 10       	vmovsd %xmm0,0x10(%rdi)
  40eccd:	c4 c1 7b 10 04 24    	vmovsd (%r12),%xmm0
  40ecd3:	48 29 f0             	sub    %rsi,%rax
  40ecd6:	48 c1 e0 03          	shl    $0x3,%rax
  40ecda:	48 8d 3c 01          	lea    (%rcx,%rax,1),%rdi
  40ecde:	48 39 f9             	cmp    %rdi,%rcx
  40ece1:	74 6a                	je     40ed4d <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x13d>
  40ece3:	48 83 e8 08          	sub    $0x8,%rax
  40ece7:	48 89 c6             	mov    %rax,%rsi
  40ecea:	48 c1 ee 03          	shr    $0x3,%rsi
  40ecee:	48 89 ca             	mov    %rcx,%rdx
  40ecf1:	48 ff c6             	inc    %rsi
  40ecf4:	48 83 f8 10          	cmp    $0x10,%rax
  40ecf8:	76 33                	jbe    40ed2d <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x11d>
  40ecfa:	48 89 f0             	mov    %rsi,%rax
  40ecfd:	48 c1 e8 02          	shr    $0x2,%rax
  40ed01:	48 c1 e0 05          	shl    $0x5,%rax
  40ed05:	c4 e2 7d 19 c8       	vbroadcastsd %xmm0,%ymm1
  40ed0a:	48 01 c8             	add    %rcx,%rax
  40ed0d:	0f 1f 00             	nopl   (%rax)
  40ed10:	c5 fd 11 0a          	vmovupd %ymm1,(%rdx)
  40ed14:	48 83 c2 20          	add    $0x20,%rdx
  40ed18:	48 39 d0             	cmp    %rdx,%rax
  40ed1b:	75 f3                	jne    40ed10 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x100>
  40ed1d:	48 89 f0             	mov    %rsi,%rax
  40ed20:	48 83 e0 fc          	and    $0xfffffffffffffffc,%rax
  40ed24:	48 8d 0c c1          	lea    (%rcx,%rax,8),%rcx
  40ed28:	48 39 c6             	cmp    %rax,%rsi
  40ed2b:	74 20                	je     40ed4d <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x13d>
  40ed2d:	48 8d 41 08          	lea    0x8(%rcx),%rax
  40ed31:	c5 fb 11 01          	vmovsd %xmm0,(%rcx)
  40ed35:	48 39 c7             	cmp    %rax,%rdi
  40ed38:	74 13                	je     40ed4d <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x13d>
  40ed3a:	48 8d 41 10          	lea    0x10(%rcx),%rax
  40ed3e:	c5 fb 11 41 08       	vmovsd %xmm0,0x8(%rcx)
  40ed43:	48 39 c7             	cmp    %rax,%rdi
  40ed46:	74 05                	je     40ed4d <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x13d>
  40ed48:	c5 fb 11 41 10       	vmovsd %xmm0,0x10(%rcx)
  40ed4d:	48 89 7b 08          	mov    %rdi,0x8(%rbx)
  40ed51:	c5 f8 77             	vzeroupper 
  40ed54:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40ed58:	5b                   	pop    %rbx
  40ed59:	41 5c                	pop    %r12
  40ed5b:	41 5d                	pop    %r13
  40ed5d:	5d                   	pop    %rbp
  40ed5e:	c3                   	retq   
  40ed5f:	90                   	nop
  40ed60:	48 89 fe             	mov    %rdi,%rsi
  40ed63:	48 85 c0             	test   %rax,%rax
  40ed66:	0f 84 88 00 00 00    	je     40edf4 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1e4>
  40ed6c:	48 c1 e0 03          	shl    $0x3,%rax
  40ed70:	48 8d 34 07          	lea    (%rdi,%rax,1),%rsi
  40ed74:	c4 c1 7b 10 0c 24    	vmovsd (%r12),%xmm1
  40ed7a:	48 39 f7             	cmp    %rsi,%rdi
  40ed7d:	74 75                	je     40edf4 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1e4>
  40ed7f:	48 83 e8 08          	sub    $0x8,%rax
  40ed83:	49 89 c0             	mov    %rax,%r8
  40ed86:	49 c1 e8 03          	shr    $0x3,%r8
  40ed8a:	48 89 fa             	mov    %rdi,%rdx
  40ed8d:	49 ff c0             	inc    %r8
  40ed90:	48 83 f8 10          	cmp    $0x10,%rax
  40ed94:	76 3e                	jbe    40edd4 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1c4>
  40ed96:	4c 89 c0             	mov    %r8,%rax
  40ed99:	48 c1 e8 02          	shr    $0x2,%rax
  40ed9d:	48 c1 e0 05          	shl    $0x5,%rax
  40eda1:	c4 e2 7d 19 c1       	vbroadcastsd %xmm1,%ymm0
  40eda6:	48 01 f8             	add    %rdi,%rax
  40eda9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40edb0:	c5 fd 11 02          	vmovupd %ymm0,(%rdx)
  40edb4:	48 83 c2 20          	add    $0x20,%rdx
  40edb8:	48 39 d0             	cmp    %rdx,%rax
  40edbb:	75 f3                	jne    40edb0 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1a0>
  40edbd:	4c 89 c0             	mov    %r8,%rax
  40edc0:	48 83 e0 fc          	and    $0xfffffffffffffffc,%rax
  40edc4:	48 8d 3c c7          	lea    (%rdi,%rax,8),%rdi
  40edc8:	49 39 c0             	cmp    %rax,%r8
  40edcb:	0f 84 1f 01 00 00    	je     40eef0 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2e0>
  40edd1:	c5 f8 77             	vzeroupper 
  40edd4:	48 8d 47 08          	lea    0x8(%rdi),%rax
  40edd8:	c5 fb 11 0f          	vmovsd %xmm1,(%rdi)
  40eddc:	48 39 c6             	cmp    %rax,%rsi
  40eddf:	74 13                	je     40edf4 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1e4>
  40ede1:	48 8d 47 10          	lea    0x10(%rdi),%rax
  40ede5:	c5 fb 11 4f 08       	vmovsd %xmm1,0x8(%rdi)
  40edea:	48 39 c6             	cmp    %rax,%rsi
  40eded:	74 05                	je     40edf4 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1e4>
  40edef:	c5 fb 11 4f 10       	vmovsd %xmm1,0x10(%rdi)
  40edf4:	48 39 f1             	cmp    %rsi,%rcx
  40edf7:	74 04                	je     40edfd <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1ed>
  40edf9:	48 89 73 08          	mov    %rsi,0x8(%rbx)
  40edfd:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40ee01:	5b                   	pop    %rbx
  40ee02:	41 5c                	pop    %r12
  40ee04:	41 5d                	pop    %r13
  40ee06:	5d                   	pop    %rbp
  40ee07:	c3                   	retq   
  40ee08:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40ee0f:	00 
  40ee10:	48 89 c1             	mov    %rax,%rcx
  40ee13:	48 c1 e9 3c          	shr    $0x3c,%rcx
  40ee17:	0f 85 e8 00 00 00    	jne    40ef05 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2f5>
  40ee1d:	4c 8d 2c c5 00 00 00 	lea    0x0(,%rax,8),%r13
  40ee24:	00 
  40ee25:	48 85 c0             	test   %rax,%rax
  40ee28:	0f 84 ba 00 00 00    	je     40eee8 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2d8>
  40ee2e:	4c 89 ef             	mov    %r13,%rdi
  40ee31:	e8 8a 44 ff ff       	callq  4032c0 <_Znwm@plt>
  40ee36:	4e 8d 04 28          	lea    (%rax,%r13,1),%r8
  40ee3a:	c4 c1 7b 10 0c 24    	vmovsd (%r12),%xmm1
  40ee40:	48 89 c2             	mov    %rax,%rdx
  40ee43:	49 39 c0             	cmp    %rax,%r8
  40ee46:	74 68                	je     40eeb0 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2a0>
  40ee48:	49 83 ed 08          	sub    $0x8,%r13
  40ee4c:	4c 89 ee             	mov    %r13,%rsi
  40ee4f:	48 c1 ee 03          	shr    $0x3,%rsi
  40ee53:	48 ff c6             	inc    %rsi
  40ee56:	49 83 fd 10          	cmp    $0x10,%r13
  40ee5a:	76 34                	jbe    40ee90 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x280>
  40ee5c:	48 89 f1             	mov    %rsi,%rcx
  40ee5f:	48 c1 e9 02          	shr    $0x2,%rcx
  40ee63:	48 c1 e1 05          	shl    $0x5,%rcx
  40ee67:	c4 e2 7d 19 c1       	vbroadcastsd %xmm1,%ymm0
  40ee6c:	48 01 c1             	add    %rax,%rcx
  40ee6f:	90                   	nop
  40ee70:	c5 fd 11 00          	vmovupd %ymm0,(%rax)
  40ee74:	48 83 c0 20          	add    $0x20,%rax
  40ee78:	48 39 c1             	cmp    %rax,%rcx
  40ee7b:	75 f3                	jne    40ee70 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x260>
  40ee7d:	48 89 f1             	mov    %rsi,%rcx
  40ee80:	48 83 e1 fc          	and    $0xfffffffffffffffc,%rcx
  40ee84:	48 8d 04 ca          	lea    (%rdx,%rcx,8),%rax
  40ee88:	48 39 f1             	cmp    %rsi,%rcx
  40ee8b:	74 73                	je     40ef00 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2f0>
  40ee8d:	c5 f8 77             	vzeroupper 
  40ee90:	48 8d 48 08          	lea    0x8(%rax),%rcx
  40ee94:	c5 fb 11 08          	vmovsd %xmm1,(%rax)
  40ee98:	49 39 c8             	cmp    %rcx,%r8
  40ee9b:	74 13                	je     40eeb0 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2a0>
  40ee9d:	48 8d 48 10          	lea    0x10(%rax),%rcx
  40eea1:	c5 fb 11 48 08       	vmovsd %xmm1,0x8(%rax)
  40eea6:	49 39 c8             	cmp    %rcx,%r8
  40eea9:	74 05                	je     40eeb0 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2a0>
  40eeab:	c5 fb 11 48 10       	vmovsd %xmm1,0x10(%rax)
  40eeb0:	48 8b 3b             	mov    (%rbx),%rdi
  40eeb3:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  40eeb7:	48 29 fe             	sub    %rdi,%rsi
  40eeba:	c4 e1 f9 6e d2       	vmovq  %rdx,%xmm2
  40eebf:	c4 c3 e9 22 c0 01    	vpinsrq $0x1,%r8,%xmm2,%xmm0
  40eec5:	4c 89 43 10          	mov    %r8,0x10(%rbx)
  40eec9:	c5 fa 7f 03          	vmovdqu %xmm0,(%rbx)
  40eecd:	48 85 ff             	test   %rdi,%rdi
  40eed0:	0f 84 27 ff ff ff    	je     40edfd <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1ed>
  40eed6:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40eeda:	5b                   	pop    %rbx
  40eedb:	41 5c                	pop    %r12
  40eedd:	41 5d                	pop    %r13
  40eedf:	5d                   	pop    %rbp
  40eee0:	e9 eb 43 ff ff       	jmpq   4032d0 <_ZdlPvm@plt>
  40eee5:	0f 1f 00             	nopl   (%rax)
  40eee8:	31 d2                	xor    %edx,%edx
  40eeea:	45 31 c0             	xor    %r8d,%r8d
  40eeed:	eb cb                	jmp    40eeba <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2aa>
  40eeef:	90                   	nop
  40eef0:	c5 f8 77             	vzeroupper 
  40eef3:	e9 fc fe ff ff       	jmpq   40edf4 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x1e4>
  40eef8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40eeff:	00 
  40ef00:	c5 f8 77             	vzeroupper 
  40ef03:	eb ab                	jmp    40eeb0 <_ZNSt6vectorIdSaIdEE14_M_fill_assignEmRKd+0x2a0>
  40ef05:	bf c8 05 41 00       	mov    $0x4105c8,%edi
  40ef0a:	e8 61 42 ff ff       	callq  403170 <_ZSt20__throw_length_errorPKc@plt>
  40ef0f:	90                   	nop

000000000040ef10 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm>:
  40ef10:	55                   	push   %rbp
  40ef11:	48 89 f0             	mov    %rsi,%rax
  40ef14:	48 89 e5             	mov    %rsp,%rbp
  40ef17:	41 55                	push   %r13
  40ef19:	41 54                	push   %r12
  40ef1b:	49 89 d4             	mov    %rdx,%r12
  40ef1e:	53                   	push   %rbx
  40ef1f:	48 89 fb             	mov    %rdi,%rbx
  40ef22:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  40ef26:	48 8b 3f             	mov    (%rdi),%rdi
  40ef29:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
  40ef2d:	48 29 fe             	sub    %rdi,%rsi
  40ef30:	48 89 f2             	mov    %rsi,%rdx
  40ef33:	48 c1 fa 03          	sar    $0x3,%rdx
  40ef37:	48 39 c2             	cmp    %rax,%rdx
  40ef3a:	0f 82 c8 01 00 00    	jb     40f108 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1f8>
  40ef40:	48 8b 4b 08          	mov    0x8(%rbx),%rcx
  40ef44:	48 89 ce             	mov    %rcx,%rsi
  40ef47:	48 29 fe             	sub    %rdi,%rsi
  40ef4a:	48 c1 fe 03          	sar    $0x3,%rsi
  40ef4e:	48 39 f0             	cmp    %rsi,%rax
  40ef51:	0f 86 09 01 00 00    	jbe    40f060 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x150>
  40ef57:	4d 8b 0c 24          	mov    (%r12),%r9
  40ef5b:	48 39 cf             	cmp    %rcx,%rdi
  40ef5e:	74 6e                	je     40efce <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0xbe>
  40ef60:	4c 8d 41 f8          	lea    -0x8(%rcx),%r8
  40ef64:	49 29 f8             	sub    %rdi,%r8
  40ef67:	4d 89 c2             	mov    %r8,%r10
  40ef6a:	49 c1 ea 03          	shr    $0x3,%r10
  40ef6e:	48 89 fa             	mov    %rdi,%rdx
  40ef71:	49 ff c2             	inc    %r10
  40ef74:	49 83 f8 10          	cmp    $0x10,%r8
  40ef78:	76 33                	jbe    40efad <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x9d>
  40ef7a:	4d 89 d0             	mov    %r10,%r8
  40ef7d:	49 c1 e8 02          	shr    $0x2,%r8
  40ef81:	49 c1 e0 05          	shl    $0x5,%r8
  40ef85:	62 d2 fd 28 7c c1    	vpbroadcastq %r9,%ymm0
  40ef8b:	49 01 f8             	add    %rdi,%r8
  40ef8e:	66 90                	xchg   %ax,%ax
  40ef90:	c5 fe 7f 02          	vmovdqu %ymm0,(%rdx)
  40ef94:	48 83 c2 20          	add    $0x20,%rdx
  40ef98:	49 39 d0             	cmp    %rdx,%r8
  40ef9b:	75 f3                	jne    40ef90 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x80>
  40ef9d:	4c 89 d2             	mov    %r10,%rdx
  40efa0:	48 83 e2 fc          	and    $0xfffffffffffffffc,%rdx
  40efa4:	48 8d 3c d7          	lea    (%rdi,%rdx,8),%rdi
  40efa8:	49 39 d2             	cmp    %rdx,%r10
  40efab:	74 1d                	je     40efca <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0xba>
  40efad:	48 8d 57 08          	lea    0x8(%rdi),%rdx
  40efb1:	4c 89 0f             	mov    %r9,(%rdi)
  40efb4:	48 39 d1             	cmp    %rdx,%rcx
  40efb7:	74 11                	je     40efca <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0xba>
  40efb9:	48 8d 57 10          	lea    0x10(%rdi),%rdx
  40efbd:	4c 89 4f 08          	mov    %r9,0x8(%rdi)
  40efc1:	48 39 d1             	cmp    %rdx,%rcx
  40efc4:	74 04                	je     40efca <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0xba>
  40efc6:	4c 89 4f 10          	mov    %r9,0x10(%rdi)
  40efca:	4d 8b 0c 24          	mov    (%r12),%r9
  40efce:	48 29 f0             	sub    %rsi,%rax
  40efd1:	48 c1 e0 03          	shl    $0x3,%rax
  40efd5:	48 8d 3c 01          	lea    (%rcx,%rax,1),%rdi
  40efd9:	48 39 f9             	cmp    %rdi,%rcx
  40efdc:	74 6c                	je     40f04a <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x13a>
  40efde:	48 83 e8 08          	sub    $0x8,%rax
  40efe2:	48 89 c6             	mov    %rax,%rsi
  40efe5:	48 c1 ee 03          	shr    $0x3,%rsi
  40efe9:	48 89 ca             	mov    %rcx,%rdx
  40efec:	48 ff c6             	inc    %rsi
  40efef:	48 83 f8 10          	cmp    $0x10,%rax
  40eff3:	76 38                	jbe    40f02d <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x11d>
  40eff5:	48 89 f0             	mov    %rsi,%rax
  40eff8:	48 c1 e8 02          	shr    $0x2,%rax
  40effc:	48 c1 e0 05          	shl    $0x5,%rax
  40f000:	62 d2 fd 28 7c c1    	vpbroadcastq %r9,%ymm0
  40f006:	48 01 c8             	add    %rcx,%rax
  40f009:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40f010:	c5 fe 7f 02          	vmovdqu %ymm0,(%rdx)
  40f014:	48 83 c2 20          	add    $0x20,%rdx
  40f018:	48 39 d0             	cmp    %rdx,%rax
  40f01b:	75 f3                	jne    40f010 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x100>
  40f01d:	48 89 f0             	mov    %rsi,%rax
  40f020:	48 83 e0 fc          	and    $0xfffffffffffffffc,%rax
  40f024:	48 8d 0c c1          	lea    (%rcx,%rax,8),%rcx
  40f028:	48 39 c6             	cmp    %rax,%rsi
  40f02b:	74 1d                	je     40f04a <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x13a>
  40f02d:	48 8d 41 08          	lea    0x8(%rcx),%rax
  40f031:	4c 89 09             	mov    %r9,(%rcx)
  40f034:	48 39 c7             	cmp    %rax,%rdi
  40f037:	74 11                	je     40f04a <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x13a>
  40f039:	48 8d 41 10          	lea    0x10(%rcx),%rax
  40f03d:	4c 89 49 08          	mov    %r9,0x8(%rcx)
  40f041:	48 39 c7             	cmp    %rax,%rdi
  40f044:	74 04                	je     40f04a <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x13a>
  40f046:	4c 89 49 10          	mov    %r9,0x10(%rcx)
  40f04a:	48 89 7b 08          	mov    %rdi,0x8(%rbx)
  40f04e:	c5 f8 77             	vzeroupper 
  40f051:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40f055:	5b                   	pop    %rbx
  40f056:	41 5c                	pop    %r12
  40f058:	41 5d                	pop    %r13
  40f05a:	5d                   	pop    %rbp
  40f05b:	c3                   	retq   
  40f05c:	0f 1f 40 00          	nopl   0x0(%rax)
  40f060:	48 89 fe             	mov    %rdi,%rsi
  40f063:	48 85 c0             	test   %rax,%rax
  40f066:	0f 84 85 00 00 00    	je     40f0f1 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1e1>
  40f06c:	48 c1 e0 03          	shl    $0x3,%rax
  40f070:	48 8d 34 07          	lea    (%rdi,%rax,1),%rsi
  40f074:	4d 8b 0c 24          	mov    (%r12),%r9
  40f078:	48 39 f7             	cmp    %rsi,%rdi
  40f07b:	74 74                	je     40f0f1 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1e1>
  40f07d:	48 83 e8 08          	sub    $0x8,%rax
  40f081:	49 89 c0             	mov    %rax,%r8
  40f084:	49 c1 e8 03          	shr    $0x3,%r8
  40f088:	48 89 fa             	mov    %rdi,%rdx
  40f08b:	49 ff c0             	inc    %r8
  40f08e:	48 83 f8 10          	cmp    $0x10,%rax
  40f092:	76 40                	jbe    40f0d4 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1c4>
  40f094:	4c 89 c0             	mov    %r8,%rax
  40f097:	48 c1 e8 02          	shr    $0x2,%rax
  40f09b:	48 c1 e0 05          	shl    $0x5,%rax
  40f09f:	62 d2 fd 28 7c c1    	vpbroadcastq %r9,%ymm0
  40f0a5:	48 01 f8             	add    %rdi,%rax
  40f0a8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40f0af:	00 
  40f0b0:	c5 fe 7f 02          	vmovdqu %ymm0,(%rdx)
  40f0b4:	48 83 c2 20          	add    $0x20,%rdx
  40f0b8:	48 39 d0             	cmp    %rdx,%rax
  40f0bb:	75 f3                	jne    40f0b0 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1a0>
  40f0bd:	4c 89 c0             	mov    %r8,%rax
  40f0c0:	48 83 e0 fc          	and    $0xfffffffffffffffc,%rax
  40f0c4:	48 8d 3c c7          	lea    (%rdi,%rax,8),%rdi
  40f0c8:	49 39 c0             	cmp    %rax,%r8
  40f0cb:	0f 84 1f 01 00 00    	je     40f1f0 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x2e0>
  40f0d1:	c5 f8 77             	vzeroupper 
  40f0d4:	48 8d 47 08          	lea    0x8(%rdi),%rax
  40f0d8:	4c 89 0f             	mov    %r9,(%rdi)
  40f0db:	48 39 c6             	cmp    %rax,%rsi
  40f0de:	74 11                	je     40f0f1 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1e1>
  40f0e0:	48 8d 47 10          	lea    0x10(%rdi),%rax
  40f0e4:	4c 89 4f 08          	mov    %r9,0x8(%rdi)
  40f0e8:	48 39 c6             	cmp    %rax,%rsi
  40f0eb:	74 04                	je     40f0f1 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1e1>
  40f0ed:	4c 89 4f 10          	mov    %r9,0x10(%rdi)
  40f0f1:	48 39 f1             	cmp    %rsi,%rcx
  40f0f4:	74 04                	je     40f0fa <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1ea>
  40f0f6:	48 89 73 08          	mov    %rsi,0x8(%rbx)
  40f0fa:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40f0fe:	5b                   	pop    %rbx
  40f0ff:	41 5c                	pop    %r12
  40f101:	41 5d                	pop    %r13
  40f103:	5d                   	pop    %rbp
  40f104:	c3                   	retq   
  40f105:	0f 1f 00             	nopl   (%rax)
  40f108:	48 89 c1             	mov    %rax,%rcx
  40f10b:	48 c1 e9 3c          	shr    $0x3c,%rcx
  40f10f:	0f 85 f0 00 00 00    	jne    40f205 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x2f5>
  40f115:	4c 8d 2c c5 00 00 00 	lea    0x0(,%rax,8),%r13
  40f11c:	00 
  40f11d:	48 85 c0             	test   %rax,%rax
  40f120:	0f 84 c2 00 00 00    	je     40f1e8 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x2d8>
  40f126:	4c 89 ef             	mov    %r13,%rdi
  40f129:	e8 92 41 ff ff       	callq  4032c0 <_Znwm@plt>
  40f12e:	4e 8d 04 28          	lea    (%rax,%r13,1),%r8
  40f132:	49 8b 3c 24          	mov    (%r12),%rdi
  40f136:	48 89 c2             	mov    %rax,%rdx
  40f139:	49 39 c0             	cmp    %rax,%r8
  40f13c:	74 6f                	je     40f1ad <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x29d>
  40f13e:	49 83 ed 08          	sub    $0x8,%r13
  40f142:	4c 89 ee             	mov    %r13,%rsi
  40f145:	48 c1 ee 03          	shr    $0x3,%rsi
  40f149:	48 ff c6             	inc    %rsi
  40f14c:	49 83 fd 10          	cmp    $0x10,%r13
  40f150:	76 3e                	jbe    40f190 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x280>
  40f152:	48 89 f1             	mov    %rsi,%rcx
  40f155:	48 c1 e9 02          	shr    $0x2,%rcx
  40f159:	48 c1 e1 05          	shl    $0x5,%rcx
  40f15d:	62 f2 fd 28 7c c7    	vpbroadcastq %rdi,%ymm0
  40f163:	48 01 c1             	add    %rax,%rcx
  40f166:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40f16d:	00 00 00 
  40f170:	c5 fe 7f 00          	vmovdqu %ymm0,(%rax)
  40f174:	48 83 c0 20          	add    $0x20,%rax
  40f178:	48 39 c1             	cmp    %rax,%rcx
  40f17b:	75 f3                	jne    40f170 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x260>
  40f17d:	48 89 f1             	mov    %rsi,%rcx
  40f180:	48 83 e1 fc          	and    $0xfffffffffffffffc,%rcx
  40f184:	48 8d 04 ca          	lea    (%rdx,%rcx,8),%rax
  40f188:	48 39 f1             	cmp    %rsi,%rcx
  40f18b:	74 73                	je     40f200 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x2f0>
  40f18d:	c5 f8 77             	vzeroupper 
  40f190:	48 8d 48 08          	lea    0x8(%rax),%rcx
  40f194:	48 89 38             	mov    %rdi,(%rax)
  40f197:	49 39 c8             	cmp    %rcx,%r8
  40f19a:	74 11                	je     40f1ad <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x29d>
  40f19c:	48 8d 48 10          	lea    0x10(%rax),%rcx
  40f1a0:	48 89 78 08          	mov    %rdi,0x8(%rax)
  40f1a4:	49 39 c8             	cmp    %rcx,%r8
  40f1a7:	74 04                	je     40f1ad <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x29d>
  40f1a9:	48 89 78 10          	mov    %rdi,0x10(%rax)
  40f1ad:	48 8b 3b             	mov    (%rbx),%rdi
  40f1b0:	48 8b 73 10          	mov    0x10(%rbx),%rsi
  40f1b4:	48 29 fe             	sub    %rdi,%rsi
  40f1b7:	c4 e1 f9 6e ca       	vmovq  %rdx,%xmm1
  40f1bc:	c4 c3 f1 22 c0 01    	vpinsrq $0x1,%r8,%xmm1,%xmm0
  40f1c2:	4c 89 43 10          	mov    %r8,0x10(%rbx)
  40f1c6:	c5 fa 7f 03          	vmovdqu %xmm0,(%rbx)
  40f1ca:	48 85 ff             	test   %rdi,%rdi
  40f1cd:	0f 84 27 ff ff ff    	je     40f0fa <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1ea>
  40f1d3:	48 8d 65 e8          	lea    -0x18(%rbp),%rsp
  40f1d7:	5b                   	pop    %rbx
  40f1d8:	41 5c                	pop    %r12
  40f1da:	41 5d                	pop    %r13
  40f1dc:	5d                   	pop    %rbp
  40f1dd:	e9 ee 40 ff ff       	jmpq   4032d0 <_ZdlPvm@plt>
  40f1e2:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40f1e8:	31 d2                	xor    %edx,%edx
  40f1ea:	45 31 c0             	xor    %r8d,%r8d
  40f1ed:	eb c8                	jmp    40f1b7 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x2a7>
  40f1ef:	90                   	nop
  40f1f0:	c5 f8 77             	vzeroupper 
  40f1f3:	e9 f9 fe ff ff       	jmpq   40f0f1 <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x1e1>
  40f1f8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40f1ff:	00 
  40f200:	c5 f8 77             	vzeroupper 
  40f203:	eb a8                	jmp    40f1ad <_ZNSt6vectorImSaImEE14_M_fill_assignEmRKm+0x29d>
  40f205:	bf c8 05 41 00       	mov    $0x4105c8,%edi
  40f20a:	e8 61 3f ff ff       	callq  403170 <_ZSt20__throw_length_errorPKc@plt>
  40f20f:	90                   	nop

000000000040f210 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv>:
  40f210:	c4 e2 7d 59 2d 87 15 	vpbroadcastq 0x1587(%rip),%ymm5        # 4107a0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x180>
  40f217:	00 00 
  40f219:	c4 e2 7d 59 35 86 15 	vpbroadcastq 0x1586(%rip),%ymm6        # 4107a8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x188>
  40f220:	00 00 
  40f222:	c4 e2 7d 59 1d 85 15 	vpbroadcastq 0x1585(%rip),%ymm3        # 4107b0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x190>
  40f229:	00 00 
  40f22b:	c4 e2 7d 59 25 84 15 	vpbroadcastq 0x1584(%rip),%ymm4        # 4107b8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x198>
  40f232:	00 00 
  40f234:	48 89 f8             	mov    %rdi,%rax
  40f237:	48 8d 8f e0 04 00 00 	lea    0x4e0(%rdi),%rcx
  40f23e:	48 89 fa             	mov    %rdi,%rdx
  40f241:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  40f248:	c5 cd db 4a 08       	vpand  0x8(%rdx),%ymm6,%ymm1
  40f24d:	c5 d5 db 02          	vpand  (%rdx),%ymm5,%ymm0
  40f251:	48 83 c2 20          	add    $0x20,%rdx
  40f255:	c5 fd eb c1          	vpor   %ymm1,%ymm0,%ymm0
  40f259:	c5 f5 73 d0 01       	vpsrlq $0x1,%ymm0,%ymm1
  40f25e:	c5 fd db c3          	vpand  %ymm3,%ymm0,%ymm0
  40f262:	c5 f5 ef 8a c0 04 00 	vpxor  0x4c0(%rdx),%ymm1,%ymm1
  40f269:	00 
  40f26a:	62 f2 fe 28 27 c8    	vptestnmq %ymm0,%ymm0,%k1
  40f270:	c5 f5 ef d4          	vpxor  %ymm4,%ymm1,%ymm2
  40f274:	62 f2 ed 29 64 c1    	vpblendmq %ymm1,%ymm2,%ymm0{%k1}
  40f27a:	c5 fe 7f 42 e0       	vmovdqu %ymm0,-0x20(%rdx)
  40f27f:	48 39 ca             	cmp    %rcx,%rdx
  40f282:	75 c4                	jne    40f248 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv+0x38>
  40f284:	48 8d 88 a0 09 00 00 	lea    0x9a0(%rax),%rcx
  40f28b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40f290:	c5 cd db 4a 08       	vpand  0x8(%rdx),%ymm6,%ymm1
  40f295:	c5 d5 db 02          	vpand  (%rdx),%ymm5,%ymm0
  40f299:	48 83 c2 20          	add    $0x20,%rdx
  40f29d:	c5 fd eb c1          	vpor   %ymm1,%ymm0,%ymm0
  40f2a1:	c5 f5 73 d0 01       	vpsrlq $0x1,%ymm0,%ymm1
  40f2a6:	c5 fd db c3          	vpand  %ymm3,%ymm0,%ymm0
  40f2aa:	c5 f5 ef 8a 00 fb ff 	vpxor  -0x500(%rdx),%ymm1,%ymm1
  40f2b1:	ff 
  40f2b2:	62 f2 fe 28 27 c8    	vptestnmq %ymm0,%ymm0,%k1
  40f2b8:	c5 f5 ef d4          	vpxor  %ymm4,%ymm1,%ymm2
  40f2bc:	62 f2 ed 29 64 c1    	vpblendmq %ymm1,%ymm2,%ymm0{%k1}
  40f2c2:	c5 fe 7f 42 e0       	vmovdqu %ymm0,-0x20(%rdx)
  40f2c7:	48 39 d1             	cmp    %rdx,%rcx
  40f2ca:	75 c4                	jne    40f290 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv+0x80>
  40f2cc:	c4 e2 79 59 05 cb 14 	vpbroadcastq 0x14cb(%rip),%xmm0        # 4107a0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x180>
  40f2d3:	00 00 
  40f2d5:	c4 e2 79 59 0d ca 14 	vpbroadcastq 0x14ca(%rip),%xmm1        # 4107a8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x188>
  40f2dc:	00 00 
  40f2de:	c5 f9 db 80 a0 09 00 	vpand  0x9a0(%rax),%xmm0,%xmm0
  40f2e5:	00 
  40f2e6:	c5 f1 db 88 a8 09 00 	vpand  0x9a8(%rax),%xmm1,%xmm1
  40f2ed:	00 
  40f2ee:	48 8b b0 b8 09 00 00 	mov    0x9b8(%rax),%rsi
  40f2f5:	48 8b 90 b0 09 00 00 	mov    0x9b0(%rax),%rdx
  40f2fc:	c5 f9 eb c1          	vpor   %xmm1,%xmm0,%xmm0
  40f300:	48 89 f1             	mov    %rsi,%rcx
  40f303:	81 e1 ff ff ff 7f    	and    $0x7fffffff,%ecx
  40f309:	c5 f1 73 d0 01       	vpsrlq $0x1,%xmm0,%xmm1
  40f30e:	48 81 e2 00 00 00 80 	and    $0xffffffff80000000,%rdx
  40f315:	62 f1 fd 18 db 05 91 	vpandq 0x1491(%rip){1to2},%xmm0,%xmm0        # 4107b0 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x190>
  40f31c:	14 00 00 
  40f31f:	c5 f1 ef 88 c0 04 00 	vpxor  0x4c0(%rax),%xmm1,%xmm1
  40f326:	00 
  40f327:	48 09 ca             	or     %rcx,%rdx
  40f32a:	62 f2 fe 08 27 c8    	vptestnmq %xmm0,%xmm0,%k1
  40f330:	48 89 d1             	mov    %rdx,%rcx
  40f333:	48 d1 e9             	shr    %rcx
  40f336:	62 f1 f5 18 ef 15 78 	vpxorq 0x1478(%rip){1to2},%xmm1,%xmm2        # 4107b8 <_ZZNSt8__detail18__to_chars_10_implIjEEvPcjT_E8__digits+0x198>
  40f33d:	14 00 00 
  40f340:	62 f2 ed 09 64 c1    	vpblendmq %xmm1,%xmm2,%xmm0{%k1}
  40f346:	48 33 88 d0 04 00 00 	xor    0x4d0(%rax),%rcx
  40f34d:	83 e2 01             	and    $0x1,%edx
  40f350:	c5 fa 7f 80 a0 09 00 	vmovdqu %xmm0,0x9a0(%rax)
  40f357:	00 
  40f358:	74 0d                	je     40f367 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv+0x157>
  40f35a:	48 ba e9 19 66 a9 5a 	movabs $0xb5026f5aa96619e9,%rdx
  40f361:	6f 02 b5 
  40f364:	48 31 d1             	xor    %rdx,%rcx
  40f367:	48 8b 10             	mov    (%rax),%rdx
  40f36a:	48 81 e6 00 00 00 80 	and    $0xffffffff80000000,%rsi
  40f371:	81 e2 ff ff ff 7f    	and    $0x7fffffff,%edx
  40f377:	48 09 f2             	or     %rsi,%rdx
  40f37a:	48 89 88 b0 09 00 00 	mov    %rcx,0x9b0(%rax)
  40f381:	48 89 d1             	mov    %rdx,%rcx
  40f384:	48 d1 e9             	shr    %rcx
  40f387:	48 33 88 d8 04 00 00 	xor    0x4d8(%rax),%rcx
  40f38e:	83 e2 01             	and    $0x1,%edx
  40f391:	74 0d                	je     40f3a0 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv+0x190>
  40f393:	48 ba e9 19 66 a9 5a 	movabs $0xb5026f5aa96619e9,%rdx
  40f39a:	6f 02 b5 
  40f39d:	48 31 d1             	xor    %rdx,%rcx
  40f3a0:	48 89 88 b8 09 00 00 	mov    %rcx,0x9b8(%rax)
  40f3a7:	48 c7 80 c0 09 00 00 	movq   $0x0,0x9c0(%rax)
  40f3ae:	00 00 00 00 
  40f3b2:	c5 f8 77             	vzeroupper 
  40f3b5:	c3                   	retq   
  40f3b6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40f3bd:	00 00 00 

000000000040f3c0 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_>:
  40f3c0:	41 57                	push   %r15
  40f3c2:	41 56                	push   %r14
  40f3c4:	41 55                	push   %r13
  40f3c6:	41 54                	push   %r12
  40f3c8:	55                   	push   %rbp
  40f3c9:	53                   	push   %rbx
  40f3ca:	48 83 ec 28          	sub    $0x28,%rsp
  40f3ce:	48 89 74 24 08       	mov    %rsi,0x8(%rsp)
  40f3d3:	48 39 fe             	cmp    %rdi,%rsi
  40f3d6:	0f 84 99 01 00 00    	je     40f575 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x1b5>
  40f3dc:	48 89 f1             	mov    %rsi,%rcx
  40f3df:	48 29 f9             	sub    %rdi,%rcx
  40f3e2:	48 c1 f9 03          	sar    $0x3,%rcx
  40f3e6:	48 89 c8             	mov    %rcx,%rax
  40f3e9:	48 89 d3             	mov    %rdx,%rbx
  40f3ec:	48 f7 e1             	mul    %rcx
  40f3ef:	48 89 fd             	mov    %rdi,%rbp
  40f3f2:	4c 8d 6f 08          	lea    0x8(%rdi),%r13
  40f3f6:	0f 90 c0             	seto   %al
  40f3f9:	0f b6 c0             	movzbl %al,%eax
  40f3fc:	48 85 c0             	test   %rax,%rax
  40f3ff:	0f 84 1b 02 00 00    	je     40f620 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x260>
  40f405:	4c 3b 6c 24 08       	cmp    0x8(%rsp),%r13
  40f40a:	0f 84 65 01 00 00    	je     40f575 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x1b5>
  40f410:	49 b9 55 55 55 55 55 	movabs $0x5555555555555555,%r9
  40f417:	55 55 55 
  40f41a:	49 bc 00 00 a6 ed ff 	movabs $0x71d67fffeda60000,%r12
  40f421:	7f d6 71 
  40f424:	49 bf 00 00 00 00 e0 	movabs $0xfff7eee000000000,%r15
  40f42b:	ee f7 ff 
  40f42e:	66 90                	xchg   %ax,%ax
  40f430:	4c 89 e8             	mov    %r13,%rax
  40f433:	48 8b 93 c0 09 00 00 	mov    0x9c0(%rbx),%rdx
  40f43a:	48 29 e8             	sub    %rbp,%rax
  40f43d:	48 c1 f8 03          	sar    $0x3,%rax
  40f441:	48 89 d1             	mov    %rdx,%rcx
  40f444:	48 83 f8 ff          	cmp    $0xffffffffffffffff,%rax
  40f448:	0f 84 3a 01 00 00    	je     40f588 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x1c8>
  40f44e:	4c 8d 70 01          	lea    0x1(%rax),%r14
  40f452:	48 81 fa 37 01 00 00 	cmp    $0x137,%rdx
  40f459:	0f 87 79 01 00 00    	ja     40f5d8 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x218>
  40f45f:	48 8b 34 d3          	mov    (%rbx,%rdx,8),%rsi
  40f463:	48 8d 4a 01          	lea    0x1(%rdx),%rcx
  40f467:	48 89 f2             	mov    %rsi,%rdx
  40f46a:	48 c1 ea 1d          	shr    $0x1d,%rdx
  40f46e:	4c 21 ca             	and    %r9,%rdx
  40f471:	48 31 d6             	xor    %rdx,%rsi
  40f474:	48 89 f2             	mov    %rsi,%rdx
  40f477:	48 c1 e2 11          	shl    $0x11,%rdx
  40f47b:	4c 21 e2             	and    %r12,%rdx
  40f47e:	48 31 d6             	xor    %rdx,%rsi
  40f481:	48 89 f2             	mov    %rsi,%rdx
  40f484:	48 c1 e2 25          	shl    $0x25,%rdx
  40f488:	4c 21 fa             	and    %r15,%rdx
  40f48b:	48 31 d6             	xor    %rdx,%rsi
  40f48e:	48 89 f2             	mov    %rsi,%rdx
  40f491:	48 c1 ea 2b          	shr    $0x2b,%rdx
  40f495:	48 31 d6             	xor    %rdx,%rsi
  40f498:	48 89 f2             	mov    %rsi,%rdx
  40f49b:	c4 c2 cb f6 fe       	mulx   %r14,%rsi,%rdi
  40f4a0:	48 89 8b c0 09 00 00 	mov    %rcx,0x9c0(%rbx)
  40f4a7:	49 39 f6             	cmp    %rsi,%r14
  40f4aa:	0f 86 a0 00 00 00    	jbe    40f550 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x190>
  40f4b0:	48 f7 d0             	not    %rax
  40f4b3:	31 d2                	xor    %edx,%edx
  40f4b5:	49 f7 f6             	div    %r14
  40f4b8:	49 89 d0             	mov    %rdx,%r8
  40f4bb:	48 39 d6             	cmp    %rdx,%rsi
  40f4be:	72 55                	jb     40f515 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x155>
  40f4c0:	e9 8b 00 00 00       	jmpq   40f550 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x190>
  40f4c5:	0f 1f 00             	nopl   (%rax)
  40f4c8:	48 8b 34 c3          	mov    (%rbx,%rax,8),%rsi
  40f4cc:	48 8d 48 01          	lea    0x1(%rax),%rcx
  40f4d0:	48 89 f0             	mov    %rsi,%rax
  40f4d3:	48 c1 e8 1d          	shr    $0x1d,%rax
  40f4d7:	4c 21 c8             	and    %r9,%rax
  40f4da:	48 31 c6             	xor    %rax,%rsi
  40f4dd:	48 89 f0             	mov    %rsi,%rax
  40f4e0:	48 c1 e0 11          	shl    $0x11,%rax
  40f4e4:	4c 21 e0             	and    %r12,%rax
  40f4e7:	48 31 c6             	xor    %rax,%rsi
  40f4ea:	48 89 f0             	mov    %rsi,%rax
  40f4ed:	48 c1 e0 25          	shl    $0x25,%rax
  40f4f1:	4c 21 f8             	and    %r15,%rax
  40f4f4:	48 31 c6             	xor    %rax,%rsi
  40f4f7:	48 89 f0             	mov    %rsi,%rax
  40f4fa:	48 c1 e8 2b          	shr    $0x2b,%rax
  40f4fe:	48 31 c6             	xor    %rax,%rsi
  40f501:	48 89 f2             	mov    %rsi,%rdx
  40f504:	c4 c2 cb f6 fe       	mulx   %r14,%rsi,%rdi
  40f509:	48 89 8b c0 09 00 00 	mov    %rcx,0x9c0(%rbx)
  40f510:	49 39 f0             	cmp    %rsi,%r8
  40f513:	76 3b                	jbe    40f550 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x190>
  40f515:	48 89 c8             	mov    %rcx,%rax
  40f518:	48 81 f9 37 01 00 00 	cmp    $0x137,%rcx
  40f51f:	76 a7                	jbe    40f4c8 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x108>
  40f521:	48 89 df             	mov    %rbx,%rdi
  40f524:	4c 89 44 24 10       	mov    %r8,0x10(%rsp)
  40f529:	e8 e2 fc ff ff       	callq  40f210 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv>
  40f52e:	48 8b 83 c0 09 00 00 	mov    0x9c0(%rbx),%rax
  40f535:	4c 8b 44 24 10       	mov    0x10(%rsp),%r8
  40f53a:	49 b9 55 55 55 55 55 	movabs $0x5555555555555555,%r9
  40f541:	55 55 55 
  40f544:	eb 82                	jmp    40f4c8 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x108>
  40f546:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40f54d:	00 00 00 
  40f550:	48 89 f8             	mov    %rdi,%rax
  40f553:	48 8d 44 c5 00       	lea    0x0(%rbp,%rax,8),%rax
  40f558:	48 8b 08             	mov    (%rax),%rcx
  40f55b:	49 8b 55 00          	mov    0x0(%r13),%rdx
  40f55f:	49 89 4d 00          	mov    %rcx,0x0(%r13)
  40f563:	49 83 c5 08          	add    $0x8,%r13
  40f567:	48 89 10             	mov    %rdx,(%rax)
  40f56a:	4c 39 6c 24 08       	cmp    %r13,0x8(%rsp)
  40f56f:	0f 85 bb fe ff ff    	jne    40f430 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x70>
  40f575:	48 83 c4 28          	add    $0x28,%rsp
  40f579:	5b                   	pop    %rbx
  40f57a:	5d                   	pop    %rbp
  40f57b:	41 5c                	pop    %r12
  40f57d:	41 5d                	pop    %r13
  40f57f:	41 5e                	pop    %r14
  40f581:	41 5f                	pop    %r15
  40f583:	c3                   	retq   
  40f584:	0f 1f 40 00          	nopl   0x0(%rax)
  40f588:	48 81 fa 37 01 00 00 	cmp    $0x137,%rdx
  40f58f:	77 6f                	ja     40f600 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x240>
  40f591:	48 8d 41 01          	lea    0x1(%rcx),%rax
  40f595:	48 89 83 c0 09 00 00 	mov    %rax,0x9c0(%rbx)
  40f59c:	48 8b 04 cb          	mov    (%rbx,%rcx,8),%rax
  40f5a0:	48 89 c2             	mov    %rax,%rdx
  40f5a3:	48 c1 ea 1d          	shr    $0x1d,%rdx
  40f5a7:	4c 21 ca             	and    %r9,%rdx
  40f5aa:	48 31 d0             	xor    %rdx,%rax
  40f5ad:	48 89 c2             	mov    %rax,%rdx
  40f5b0:	48 c1 e2 11          	shl    $0x11,%rdx
  40f5b4:	4c 21 e2             	and    %r12,%rdx
  40f5b7:	48 31 d0             	xor    %rdx,%rax
  40f5ba:	48 89 c2             	mov    %rax,%rdx
  40f5bd:	48 c1 e2 25          	shl    $0x25,%rdx
  40f5c1:	4c 21 fa             	and    %r15,%rdx
  40f5c4:	48 31 d0             	xor    %rdx,%rax
  40f5c7:	48 89 c2             	mov    %rax,%rdx
  40f5ca:	48 c1 ea 2b          	shr    $0x2b,%rdx
  40f5ce:	48 31 d0             	xor    %rdx,%rax
  40f5d1:	eb 80                	jmp    40f553 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x193>
  40f5d3:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  40f5d8:	48 89 df             	mov    %rbx,%rdi
  40f5db:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
  40f5e0:	e8 2b fc ff ff       	callq  40f210 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv>
  40f5e5:	48 8b 93 c0 09 00 00 	mov    0x9c0(%rbx),%rdx
  40f5ec:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
  40f5f1:	49 b9 55 55 55 55 55 	movabs $0x5555555555555555,%r9
  40f5f8:	55 55 55 
  40f5fb:	e9 5f fe ff ff       	jmpq   40f45f <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x9f>
  40f600:	48 89 df             	mov    %rbx,%rdi
  40f603:	e8 08 fc ff ff       	callq  40f210 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv>
  40f608:	48 8b 8b c0 09 00 00 	mov    0x9c0(%rbx),%rcx
  40f60f:	49 b9 55 55 55 55 55 	movabs $0x5555555555555555,%r9
  40f616:	55 55 55 
  40f619:	e9 73 ff ff ff       	jmpq   40f591 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x1d1>
  40f61e:	66 90                	xchg   %ax,%ax
  40f620:	83 e1 01             	and    $0x1,%ecx
  40f623:	0f 84 35 02 00 00    	je     40f85e <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x49e>
  40f629:	4c 39 6c 24 08       	cmp    %r13,0x8(%rsp)
  40f62e:	0f 84 41 ff ff ff    	je     40f575 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x1b5>
  40f634:	49 ba 55 55 55 55 55 	movabs $0x5555555555555555,%r10
  40f63b:	55 55 55 
  40f63e:	49 be 00 00 a6 ed ff 	movabs $0x71d67fffeda60000,%r14
  40f645:	7f d6 71 
  40f648:	49 bc 00 00 00 00 e0 	movabs $0xfff7eee000000000,%r12
  40f64f:	ee f7 ff 
  40f652:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  40f658:	4d 89 ef             	mov    %r13,%r15
  40f65b:	49 29 ef             	sub    %rbp,%r15
  40f65e:	49 c1 ff 03          	sar    $0x3,%r15
  40f662:	49 8d 47 02          	lea    0x2(%r15),%rax
  40f666:	49 ff c7             	inc    %r15
  40f669:	4c 0f af f8          	imul   %rax,%r15
  40f66d:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
  40f672:	48 8b 83 c0 09 00 00 	mov    0x9c0(%rbx),%rax
  40f679:	4d 85 ff             	test   %r15,%r15
  40f67c:	0f 84 46 01 00 00    	je     40f7c8 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x408>
  40f682:	48 3d 37 01 00 00    	cmp    $0x137,%rax
  40f688:	0f 87 8a 01 00 00    	ja     40f818 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x458>
  40f68e:	48 8b 34 c3          	mov    (%rbx,%rax,8),%rsi
  40f692:	48 8d 48 01          	lea    0x1(%rax),%rcx
  40f696:	48 89 f0             	mov    %rsi,%rax
  40f699:	48 c1 e8 1d          	shr    $0x1d,%rax
  40f69d:	4c 21 d0             	and    %r10,%rax
  40f6a0:	48 31 c6             	xor    %rax,%rsi
  40f6a3:	48 89 f0             	mov    %rsi,%rax
  40f6a6:	48 c1 e0 11          	shl    $0x11,%rax
  40f6aa:	4c 21 f0             	and    %r14,%rax
  40f6ad:	48 31 c6             	xor    %rax,%rsi
  40f6b0:	48 89 f0             	mov    %rsi,%rax
  40f6b3:	48 c1 e0 25          	shl    $0x25,%rax
  40f6b7:	4c 21 e0             	and    %r12,%rax
  40f6ba:	48 31 c6             	xor    %rax,%rsi
  40f6bd:	48 89 f0             	mov    %rsi,%rax
  40f6c0:	48 c1 e8 2b          	shr    $0x2b,%rax
  40f6c4:	48 31 c6             	xor    %rax,%rsi
  40f6c7:	48 89 f2             	mov    %rsi,%rdx
  40f6ca:	c4 c2 cb f6 ff       	mulx   %r15,%rsi,%rdi
  40f6cf:	48 89 8b c0 09 00 00 	mov    %rcx,0x9c0(%rbx)
  40f6d6:	49 39 f7             	cmp    %rsi,%r15
  40f6d9:	0f 86 a1 00 00 00    	jbe    40f780 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x3c0>
  40f6df:	4c 89 f8             	mov    %r15,%rax
  40f6e2:	48 f7 d8             	neg    %rax
  40f6e5:	31 d2                	xor    %edx,%edx
  40f6e7:	49 f7 f7             	div    %r15
  40f6ea:	49 89 d0             	mov    %rdx,%r8
  40f6ed:	48 39 d6             	cmp    %rdx,%rsi
  40f6f0:	72 5b                	jb     40f74d <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x38d>
  40f6f2:	e9 89 00 00 00       	jmpq   40f780 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x3c0>
  40f6f7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40f6fe:	00 00 
  40f700:	48 8b 34 c3          	mov    (%rbx,%rax,8),%rsi
  40f704:	48 8d 48 01          	lea    0x1(%rax),%rcx
  40f708:	48 89 f0             	mov    %rsi,%rax
  40f70b:	48 c1 e8 1d          	shr    $0x1d,%rax
  40f70f:	4c 21 d0             	and    %r10,%rax
  40f712:	48 31 c6             	xor    %rax,%rsi
  40f715:	48 89 f0             	mov    %rsi,%rax
  40f718:	48 c1 e0 11          	shl    $0x11,%rax
  40f71c:	4c 21 f0             	and    %r14,%rax
  40f71f:	48 31 c6             	xor    %rax,%rsi
  40f722:	48 89 f0             	mov    %rsi,%rax
  40f725:	48 c1 e0 25          	shl    $0x25,%rax
  40f729:	4c 21 e0             	and    %r12,%rax
  40f72c:	48 31 c6             	xor    %rax,%rsi
  40f72f:	48 89 f0             	mov    %rsi,%rax
  40f732:	48 c1 e8 2b          	shr    $0x2b,%rax
  40f736:	48 31 c6             	xor    %rax,%rsi
  40f739:	48 89 f2             	mov    %rsi,%rdx
  40f73c:	c4 c2 cb f6 ff       	mulx   %r15,%rsi,%rdi
  40f741:	48 89 8b c0 09 00 00 	mov    %rcx,0x9c0(%rbx)
  40f748:	49 39 f0             	cmp    %rsi,%r8
  40f74b:	76 33                	jbe    40f780 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x3c0>
  40f74d:	48 89 c8             	mov    %rcx,%rax
  40f750:	48 81 f9 37 01 00 00 	cmp    $0x137,%rcx
  40f757:	76 a7                	jbe    40f700 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x340>
  40f759:	48 89 df             	mov    %rbx,%rdi
  40f75c:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
  40f761:	e8 aa fa ff ff       	callq  40f210 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv>
  40f766:	48 8b 83 c0 09 00 00 	mov    0x9c0(%rbx),%rax
  40f76d:	4c 8b 44 24 18       	mov    0x18(%rsp),%r8
  40f772:	49 ba 55 55 55 55 55 	movabs $0x5555555555555555,%r10
  40f779:	55 55 55 
  40f77c:	eb 82                	jmp    40f700 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x340>
  40f77e:	66 90                	xchg   %ax,%ax
  40f780:	48 89 f8             	mov    %rdi,%rax
  40f783:	31 d2                	xor    %edx,%edx
  40f785:	48 f7 74 24 10       	divq   0x10(%rsp)
  40f78a:	49 8b 4d 00          	mov    0x0(%r13),%rcx
  40f78e:	49 83 c5 10          	add    $0x10,%r13
  40f792:	48 8d 44 c5 00       	lea    0x0(%rbp,%rax,8),%rax
  40f797:	48 8b 30             	mov    (%rax),%rsi
  40f79a:	49 89 75 f0          	mov    %rsi,-0x10(%r13)
  40f79e:	48 89 08             	mov    %rcx,(%rax)
  40f7a1:	48 8d 44 d5 00       	lea    0x0(%rbp,%rdx,8),%rax
  40f7a6:	48 8b 08             	mov    (%rax),%rcx
  40f7a9:	49 8b 55 f8          	mov    -0x8(%r13),%rdx
  40f7ad:	49 89 4d f8          	mov    %rcx,-0x8(%r13)
  40f7b1:	48 89 10             	mov    %rdx,(%rax)
  40f7b4:	4c 39 6c 24 08       	cmp    %r13,0x8(%rsp)
  40f7b9:	0f 85 99 fe ff ff    	jne    40f658 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x298>
  40f7bf:	e9 b1 fd ff ff       	jmpq   40f575 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x1b5>
  40f7c4:	0f 1f 40 00          	nopl   0x0(%rax)
  40f7c8:	48 3d 37 01 00 00    	cmp    $0x137,%rax
  40f7ce:	77 70                	ja     40f840 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x480>
  40f7d0:	48 8d 50 01          	lea    0x1(%rax),%rdx
  40f7d4:	48 8b 04 c3          	mov    (%rbx,%rax,8),%rax
  40f7d8:	48 89 93 c0 09 00 00 	mov    %rdx,0x9c0(%rbx)
  40f7df:	48 89 c2             	mov    %rax,%rdx
  40f7e2:	48 c1 ea 1d          	shr    $0x1d,%rdx
  40f7e6:	4c 21 d2             	and    %r10,%rdx
  40f7e9:	48 31 d0             	xor    %rdx,%rax
  40f7ec:	48 89 c2             	mov    %rax,%rdx
  40f7ef:	48 c1 e2 11          	shl    $0x11,%rdx
  40f7f3:	4c 21 f2             	and    %r14,%rdx
  40f7f6:	48 31 d0             	xor    %rdx,%rax
  40f7f9:	48 89 c2             	mov    %rax,%rdx
  40f7fc:	48 c1 e2 25          	shl    $0x25,%rdx
  40f800:	4c 21 e2             	and    %r12,%rdx
  40f803:	48 31 d0             	xor    %rdx,%rax
  40f806:	48 89 c2             	mov    %rax,%rdx
  40f809:	48 c1 ea 2b          	shr    $0x2b,%rdx
  40f80d:	48 31 d0             	xor    %rdx,%rax
  40f810:	e9 6e ff ff ff       	jmpq   40f783 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x3c3>
  40f815:	0f 1f 00             	nopl   (%rax)
  40f818:	48 89 df             	mov    %rbx,%rdi
  40f81b:	e8 f0 f9 ff ff       	callq  40f210 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv>
  40f820:	48 8b 83 c0 09 00 00 	mov    0x9c0(%rbx),%rax
  40f827:	49 ba 55 55 55 55 55 	movabs $0x5555555555555555,%r10
  40f82e:	55 55 55 
  40f831:	e9 58 fe ff ff       	jmpq   40f68e <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x2ce>
  40f836:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40f83d:	00 00 00 
  40f840:	48 89 df             	mov    %rbx,%rdi
  40f843:	e8 c8 f9 ff ff       	callq  40f210 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv>
  40f848:	48 8b 83 c0 09 00 00 	mov    0x9c0(%rbx),%rax
  40f84f:	49 ba 55 55 55 55 55 	movabs $0x5555555555555555,%r10
  40f856:	55 55 55 
  40f859:	e9 72 ff ff ff       	jmpq   40f7d0 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x410>
  40f85e:	48 8b 83 c0 09 00 00 	mov    0x9c0(%rbx),%rax
  40f865:	48 3d 37 01 00 00    	cmp    $0x137,%rax
  40f86b:	0f 87 81 00 00 00    	ja     40f8f2 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x532>
  40f871:	48 8d 50 01          	lea    0x1(%rax),%rdx
  40f875:	48 8b 04 c3          	mov    (%rbx,%rax,8),%rax
  40f879:	48 89 93 c0 09 00 00 	mov    %rdx,0x9c0(%rbx)
  40f880:	48 89 c2             	mov    %rax,%rdx
  40f883:	48 b9 55 55 55 55 55 	movabs $0x5555555555555555,%rcx
  40f88a:	55 55 55 
  40f88d:	48 c1 ea 1d          	shr    $0x1d,%rdx
  40f891:	48 21 ca             	and    %rcx,%rdx
  40f894:	48 31 d0             	xor    %rdx,%rax
  40f897:	48 89 c2             	mov    %rax,%rdx
  40f89a:	48 b9 00 00 a6 ed ff 	movabs $0x71d67fffeda60000,%rcx
  40f8a1:	7f d6 71 
  40f8a4:	48 c1 e2 11          	shl    $0x11,%rdx
  40f8a8:	48 21 ca             	and    %rcx,%rdx
  40f8ab:	48 31 d0             	xor    %rdx,%rax
  40f8ae:	48 89 c2             	mov    %rax,%rdx
  40f8b1:	48 b9 00 00 00 00 e0 	movabs $0xfff7eee000000000,%rcx
  40f8b8:	ee f7 ff 
  40f8bb:	48 c1 e2 25          	shl    $0x25,%rdx
  40f8bf:	48 21 ca             	and    %rcx,%rdx
  40f8c2:	48 31 d0             	xor    %rdx,%rax
  40f8c5:	48 89 c2             	mov    %rax,%rdx
  40f8c8:	48 c1 ea 2b          	shr    $0x2b,%rdx
  40f8cc:	48 31 d0             	xor    %rdx,%rax
  40f8cf:	31 ff                	xor    %edi,%edi
  40f8d1:	48 0f a4 c7 01       	shld   $0x1,%rax,%rdi
  40f8d6:	48 8d 44 fd 00       	lea    0x0(%rbp,%rdi,8),%rax
  40f8db:	48 8b 55 08          	mov    0x8(%rbp),%rdx
  40f8df:	48 8b 08             	mov    (%rax),%rcx
  40f8e2:	4c 8d 6d 10          	lea    0x10(%rbp),%r13
  40f8e6:	48 89 4d 08          	mov    %rcx,0x8(%rbp)
  40f8ea:	48 89 10             	mov    %rdx,(%rax)
  40f8ed:	e9 37 fd ff ff       	jmpq   40f629 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x269>
  40f8f2:	48 89 df             	mov    %rbx,%rdi
  40f8f5:	e8 16 f9 ff ff       	callq  40f210 <_ZNSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EE11_M_gen_randEv>
  40f8fa:	48 8b 83 c0 09 00 00 	mov    0x9c0(%rbx),%rax
  40f901:	e9 6b ff ff ff       	jmpq   40f871 <_ZSt7shuffleIN9__gnu_cxx17__normal_iteratorIPmSt6vectorImSaImEEEERSt23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEvT_SA_OT0_+0x4b1>

Disassembly of section .fini:

000000000040f908 <_fini>:
  40f908:	f3 0f 1e fa          	endbr64 
  40f90c:	48 83 ec 08          	sub    $0x8,%rsp
  40f910:	48 83 c4 08          	add    $0x8,%rsp
  40f914:	c3                   	retq   
