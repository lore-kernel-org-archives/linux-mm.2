Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C1BA606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 02:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JrTDS/Gn
Received: by kanga.kvack.org (Postfix)
	id B4C296B0768; Thu, 17 Dec 2026 21:21:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B23A26B076A; Thu, 17 Dec 2026 21:21:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5FF86B076B; Thu, 17 Dec 2026 21:21:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 260836B0768
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:21:37 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8DAF91A057C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:21:36 +0000 (UTC)
X-FDA: 85555502592.28.4607264
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	by imf10.hostedemail.com (Postfix) with ESMTP id 31B65C0002
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:21:30 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="JrTDS/Gn";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf10.hostedemail.com: domain of yi1.lai@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=yi1.lai@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797560494;
	b=nawmN5eXY+CQMPnTO3secMWGNq0r/yJxYH173q6P3oyuMdZv+kK84DA2A1xO1zG6Ph7yaK
	Kmatv815jxcWB6iOIYpRN157po1ooDP0TyjLMssb3sholD9JCdQEwqXFzy8aaynd34TnS/
	ZqRqEKQTCJSspCZJwN3JqAWZP7dCv48=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797560494;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=eRgRZLyhZIu6V5kc4VHXd6nfAvQkcsP7PkznGqZjgeI=;
	b=ZJdLcDohn9ZnQ6ju4ExN2fsmsQrZ0o9KxZ7xmYR9acrVxNmvsh6Sb4d0FuIuikuco4XeCL
	L6g2UXyYdv5mcCLape2O+jITMvEfACEm/A7vOye6J+oo4SC107tT3IqbMXlKjkSNPQtxHF
	IzVmSjvYDAUGxzRFAekJFi838Z6aP1w=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="JrTDS/Gn";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf10.hostedemail.com: domain of yi1.lai@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=yi1.lai@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797560494; x=1829096494;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=eRgRZLyhZIu6V5kc4VHXd6nfAvQkcsP7PkznGqZjgeI=;
  b=JrTDS/GnZHUhVVqMm38KnZ5IGQSWFUh8AfIW15qWcPf0BVoUrfMlz96T
   tONp2vuFP9uatvRMpB3q0HS8vhQJlQ4EQyzay2G8gLD6neZMbma6FpPlh
   Cg/B6X30jj7z1/tXVbtnLfG/WBJ9t4JRi5XMM4l/+kAA8Zygodm8gk3P/
   90ishvjp94upWxGLwCtRebe0S8baIDUsEyf9FfDbo03OVoTLHUL+wXaIV
   ZSNz3e28memOjYuVBFIXB8JczqMFC5ZaymPUUhzOjmCh7Epf2AJ1NkGDe
   u0cX64ZlDEMK2P2e4XyrbnxjGGdsE4gZHqFChJSrkZH3euoT9popQmNRn
   Q==;
X-CSE-ConnectionGUID: IEMtYPE5R0OQ0j9jLRan/Q==
X-CSE-MsgGUID: rXZRDQ2LTEic1b+IxLnlQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6712721"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6712721"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 18:21:30 -0800
X-CSE-ConnectionGUID: YslTT6xpSkGXxGO4zPqqCg==
X-CSE-MsgGUID: C5F0KG8FSGONVeMKxPhOSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17957775"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 18:21:27 -0800
Date: Fri, 18 Dec 2026 10:21:23 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Vlastimil Babka <vbabka@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, Harry Yoo <harry@kernel.org>,
	kasan-dev@googlegroups.com, linux-mm@kvack.org, jmaloy@redhat.com,
	tung.quang.nguyen@est.tech, netdev@vger.kernel.org,
	david.laight.linux@gmail.com, yi1.lai@intel.com
Subject: [linux-next:master] [mm, slab]  191d6b1051:
 BUG:KASAN:global-out-of-bounds_in_tipc_link_bc_create
Message-ID: <20261218025554.18de83d6-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Stat-Signature: 8bdken3er4sgy3hpzxnmosubxey6bsii
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 31B65C0002
X-Rspamd-Server: rspam07
X-HE-Tag: 1797560490-707356
X-HE-Meta: U2FsdGVkX1/ONHXuyJ8Mqbt8m5qqgqPm+hMStbgUIUuh/LHrxYWhJyGhInu9XCxjxZ3oY5HSWh+UWCSPt+fPaaWZhqoloxctQ3PClsgYd6sHvtlKC+hgXMs8+cc7gY2J+mE7mRheUFtvln9/oFzvShFVbJSf/cV9SN+g6bZgHjtkkvBIGRIq9SErBkSE7cLIrm0fpc8cQWvXiebL1rHtcK8Dq+OVpKebPaAF8UoScr1xshh5/MQAaA69JPnnfMriV40Vl8e0l+8kRYGPFMLYLDJ1yvvxrYz7yAr6Nmqwhpgg8+EgzAjO1+GPfMU6KzQnw16MBhqQk8hKNX5JqaWr6ZPFg+VTzWcbD7syyA+R4sPBmR17A/m8hRDPw71bZqJ3wvxgGJk/wh8UQUg1VnFdjA7qKBpeUZ9EF965t70IoneYWtNiuhT5don2uc3VU7i5dDt94qvj+UZQYn9vmmmCnuJ7t4YpKV/zmpfD2npoHABlGPZZOLJIFeLeNNNFplVonU6obise/51YhR8CaN7uvGvy9kID9DABEoicmMA8im+sy2HHAgKgkEEmWq2b66o4d8QNQVWi31jzU3PjRx0DOeDy+3qpKBrdefjY5Vac8z9fO6NxSzNftDlET2455oKnTqBShXxvFXqC/VKPGm2+opijhetB8rMMKWJ5ID2cDvXtE1niTC8WXElo3Nr9RjhpwkXj8qGUlF51jUrUEMdQoZK58/D6hrfT0Ri9xgH9BI07oMecsa5wyO0q1Ento1MV6b1lOurWEdbrg1De8f9vSyrqb04R4rLp6oGouCPVCDof2Z8NK+InyLczscT5BuWKy1jo3dcT5yT9GCx01+RElj/Pp8EF+/PaL0QLqHEo1yBdQBTYAc7tAkd2rWzkN001gc5lGBbfR4oH3OBtwdbS6/Bsbd0nAb3REqODpQZ4CqtZjOOtBiuNEN99oV08lzf9GfsmhienZRwhAxxFRVN
 /XgJKfPd
 IJ++9VlPhwhSH8Lc07qDYLX9IwcfKtwXr14bZ3dwMov/l4CqQXkXlX4NLCqgRBVyCVsjPszWoNYoyUEeOECSvFLCTvhSigYy9lxoWpejNY/AiOv/YT+SmFBSFWsi6GrOej/wNuwUq2t5XfSmL9ImAXFPbxIheC/eW/Mc6YQcV9mKT0vR7e5xT4bb/L3QmIIvlhbMo3oyygA0L+DNwKAt/bFddMl0/N9plq81RC/SvSyTmGSNvlw8D4gHDb2CsIjtdiRvPU+h29YyNIPjClDCJesllb+M7Qg7WYlokCDsSVu1s2V/jXzGL6NGqFswSemBuwj7EZPpMe7clveWgH/kxp2TomvJ5vSAGujO5k6JvijVONeAgtbQUalrXt/Fn0GOIhaLUsekf2WYEgUaDTUfUDuVw9cr+i7aetlscru700cUN1/NaS7Hq5u5DLwvrSp6NjpmcAD4l1fxtyep202bpi5+P7sskcq+9/h9Eif886KGI1x2Csr5d96AHn39La+OnhHUaB8bmWGTyVbm0X2/w+1Y+aakZO6PQFJ2QXiPXjC4UiNUHXFp8w1TMDrwnvjYIQYg2n8PyMWEYiRMX57VGWaOO8SiXD9ZgvRgcNysjj12IwTX5qrMpeh3mg6xM7Unv17iqfX76J8JEw5WIcyae6UIc+6v1mzNUl0xG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Hello,

kernel test robot noticed "BUG:KASAN:global-out-of-bounds_in_tipc_link_bc_create" on:

commit: 191d6b10514ac985fbb24fd62f588c091c58e121 ("mm, slab: deprecate CONFIG_SLUB_TINY and reduce its Kconfig effects") https://git.kernel.org/cgit/linux/kernel/git/next/linux-next.git master

[test failed on linux-next/master 7689e5ba871e9f586cf016f475187f3a31f645bd]

in testcase: boot

config: x86_64-randconfig-2000-20261215
compiler: clang-23
test machine: qemu-system-x86_64 -enable-kvm -cpu Cascadelake-Server-noTSX,enforce -smp 4 -m 16G

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261218025554.18de83d6-lkp@intel.com


[   17.549238][    T1] BUG: KASAN: global-out-of-bounds in tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
[   17.549238][    T1] Read of size 1 at addr ffffffff86c01d9f by task swapper/0/1
[   17.549238][    T1]
[   17.549238][    T1] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Tainted: G                T   7.4.0-rc1-00010-g191d6b10514a #1 PREEMPT
[   17.549238][    T1] Tainted: [T]=RANDSTRUCT
[   17.549238][    T1] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[   17.549238][    T1] Call Trace:
[   17.549238][    T1]  <TASK>
[   17.549238][    T1]  __dump_stack (dump_stack.c:94)
[   17.549238][    T1]  dump_stack_lvl (dump_stack.c:120)
[   17.549238][    T1]  print_address_description (kasan/report.c:378)
[   17.549238][    T1]  print_report (kasan/report.c:482)
[   17.549238][    T1]  kasan_report (kasan/report.c:595)
[   17.549238][    T1]  ? tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
[   17.549238][    T1]  __asan_report_load1_noabort (kasan/report_generic.c:378)
[   17.549238][    T1]  tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
[   17.549238][    T1]  tipc_bcast_init (tipc/bcast.c:707)
[   17.549238][    T1]  tipc_init_net (tipc/core.c:85)
[   17.549238][    T1]  ops_init (core/net_namespace.c:137)
[   17.549238][    T1]  register_pernet_operations (core/net_namespace.c:1363)
[   17.549238][    T1]  register_pernet_device (core/net_namespace.c:1489)
[   17.549238][    T1]  tipc_init (tipc/core.c:160)
[   17.549238][    T1]  __initstub__kmod_tipc__1365_229_tipc_init6 (tipc/core.c:229)
[   17.549238][    T1]  do_one_initcall (main.c:1419)
[   17.549238][    T1]  ? rds_tcp_init_net (tcp.c:?)
[   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
[   17.549238][    T1]  ? __this_cpu_preempt_check (smp_processor_id.c:64)
[   17.549238][    T1]  ? lockdep_hardirqs_on (locking/lockdep.c:4516)
[   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
[   17.549238][    T1]  ? sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1062 (discriminator 5))
[   17.549238][    T1]  ? trace_hardirqs_on (trace/trace_preemptirq.c:79)
[   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
[   17.549238][    T1]  ? trace_hardirqs_off_finish (trace/events/preemptirq.h:36 (discriminator 3))
[   17.549238][    T1]  ? sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1062 (discriminator 5))
[   17.549238][    T1]  ? do_initcall_level (linux/srcutree.h:332 (discriminator 4))
[   17.549238][    T1]  ? next_arg (cmdline.c:294)
[   17.549238][    T1]  ? parameq (linux/fortify-string.h:218 params.c:99)
[   17.549238][    T1]  ? parse_args (params.c:153)
[   17.549238][    T1]  ? kasan_save_alloc_info (kasan/generic.c:570)
[   17.549238][    T1]  do_initcall_level (main.c:1481 (discriminator 1))
[   17.549238][    T1]  do_initcalls (main.c:1497)
[   17.549238][    T1]  do_basic_setup (main.c:1517)
[   17.549238][    T1]  kernel_init_freeable (main.c:1732)
[   17.549238][    T1]  ? rest_init (main.c:?)
[   17.549238][    T1]  kernel_init (main.c:1622)
[   17.549238][    T1]  ret_from_fork (x86/kernel/process.c:158)
[   17.549238][    T1]  ? rest_init (main.c:?)
[   17.549238][    T1]  ret_from_fork_asm (x86/entry/entry_64.S:245)
[   17.549238][    T1]  </TASK>
[   17.549238][    T1]
[   17.549238][    T1] The buggy address belongs to the variable:
[   17.549238][    T1]  tipc_bclink_name+0x1f/0x40
[   17.549238][    T1]
[   17.549238][    T1] The buggy address belongs to the physical page:
[   17.549238][    T1] page: refcount:1 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x6c01
[   17.549238][    T1] flags: 0x4000000000002000(reserved|zone=1)
[   17.549238][    T1] raw: 4000000000002000 ffffea00001b0048 ffffea00001b0048 0000000000000000
[   17.549238][    T1] raw: 0000000000000000 0000000000000000 00000001ffffffff 0000000000000000
[   17.549238][    T1] page dumped because: kasan: bad access detected
[   17.549238][    T1]
[   17.549238][    T1] Memory state around the buggy address:
[   17.549238][    T1]  ffffffff86c01c80: 00 00 00 00 00 00 00 f9 f9 f9 f9 f9 00 00 00 00
[   17.549238][    T1]  ffffffff86c01d00: 00 00 00 00 00 00 00 00 00 f9 f9 f9 f9 f9 f9 f9
[   17.549238][    T1] >ffffffff86c01d80: 00 07 f9 f9 00 00 00 00 00 00 00 f9 f9 f9 f9 f9
[   17.549238][    T1]                             ^
[   17.549238][    T1]  ffffffff86c01e00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 f9
[   17.549238][    T1]  ffffffff86c01e80: f9 f9 f9 f9 00 00 00 00 00 00 01 f9 f9 f9 f9 f9
[   17.549238][    T1] ==================================================================
[   17.904091][    T1] Disabling lock debugging due to kernel taint
[   17.908480][    T1] NET: Registered PF_TIPC protocol family
[   17.912932][    T1] tipc: Started in single node mode
[   17.916802][    T1] 9pnet: Installing 9P2000 support
[   17.923003][    T1] NET: Registered PF_IEEE802154 protocol family
[   17.927872][    T1] Key type dns_resolver registered
[   17.931604][    T1] Key type ceph registered
[   17.935106][    T1] libceph: loaded (mon/osd proto 15/24)
[   17.939876][    T1] batman_adv: B.A.T.M.A.N. advanced 7.4.0-rc1-00010-g191d6b10514a (compatibility version 15) loaded
[   17.947813][    T1] openvswitch: Open vSwitch switching datapath
[   17.953091][    T1] NET: Registered PF_VSOCK protocol family
[   17.957437][    T1] mpls_gso: MPLS GSO support
[   17.962939][    T1] microcode: Current revision: 0x00000001
[   17.967293][    T1] resctrl: No MBM correction factor available
[   17.971838][    T1] ... APIC ID:      00000000 (0)
[   17.972627][    T1] ... APIC VERSION: 00050014
[   17.972627][    T1] 0000000000000000000000000000000000000000000000000000000000000000
[   17.972627][    T1] 0000000000000000000000000000000000000000000000000000000000001000
[   17.972627][    T1]
[   17.996700][    T1] number of MP IRQ sources: 15.
[   18.000160][    T1] number of IO-APIC #0 registers: 24.
[   18.003518][    T1] testing the IO APIC.......................
[   18.007856][    T1] IO APIC #0......
[   18.010421][    T1] .... register #00: 00000000
[   18.013753][    T1] .......    : physical APIC id: 00
[   18.017426][    T1] .......    : Delivery Type: 0
[   18.020869][    T1] .......    : LTS          : 0
[   18.024227][    T1] .... register #01: 00170011
[   18.027169][    T1] .......     : max redirection entries: 17
[   18.031301][    T1] .......     : PRQ implemented: 0
[   18.034624][    T1] .......     : IO APIC version: 11
[   18.038697][    T1] .... register #02: 00000000
[   18.041686][    T1] .......     : arbitration: 00


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261218/20261218025554.18de83d6-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


