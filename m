Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43962606A334
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 10:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuiSKyv0
Received: by kanga.kvack.org (Postfix)
	id 4830E6B05B9; Fri, 18 Dec 2026 05:16:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 459D06B05BF; Fri, 18 Dec 2026 05:16:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 370D96B05C2; Fri, 18 Dec 2026 05:16:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B5DC16B05B9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:16:49 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 46E53160664
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:16:49 +0000 (UTC)
X-FDA: 85556700138.30.B5F0A50
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 7DE32A000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:16:47 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fuiSKyv0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797589007;
	b=nQ82VDK3FwoaKZRza42GZyExuzmf+YXKjlmu5Ago7RyesM+IXQi44RVRxQFQGR/SFLZpVo
	b71CfqsAo8Q3DkgfYFkw4QhIZV5Dhjh2ieJZF2fOuAFi0ZOJOcqWRBIpZuY9oXaCW4oyE9
	SbRk6uk0C/4BAt4iYxSKnuCHb4tP8T0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797589007;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+eEBjkXp5RACKiCCOMnJzV1lHQmb33L80gHKZteDxaQ=;
	b=jDgLhTioNwfMtg2IntK3QSmt3e1T2ph3VRlOOHN/ccsee1d4DAv0cTNNJpilIHRW/c4+A6
	WRrcFgSqQHHWhESPuWo6U2ufA0FaEAMkHhouDjzjg/D+861NHjIIHFfphI4b+5au4LEH5Q
	wJiiU6I2+FtRjMYc5sZPrQNfDxcpTCE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fuiSKyv0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 307C962526;
	Fri, 18 Dec 2026 10:16:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F01EB1F000E4;
	Fri, 18 Dec 2026 10:16:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589005;
	bh=+eEBjkXp5RACKiCCOMnJzV1lHQmb33L80gHKZteDxaQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fuiSKyv09izSfe/ix1hoVytGVerl3eefKcrGL+iTvKPVDlVQ+OI6RIz77PIkqqUTW
	 vus4MsNItVGCGRLcbED4zr17BBrV+2jVejoLlG69wPItWlp9cdpb4gwI4PDc7+2bHP
	 Cysxxe3/CkLkWcPzWwfnszEVyPoBnPA7SYo/PF8jkwtMXxmIW0kRoHRD6YAaZo6BUP
	 b4dWCBpXLgSP9z++EvM7hEyAOry/6jNLpWxdMmjA5dtsYGTyYyCjhPBweHCU8AGzhi
	 phSN5r2hjxlsaRYQDP9CS6a6Ooj+EulrmOXrXTTcsgnHzOiCck+syxLrDpQBjdyKYR
	 bmbkdcIj3k6ig==
Message-ID: <b2074084-45d1-470f-97c3-57782004988a@kernel.org>
Date: Fri, 18 Dec 2026 11:16:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [linux-next:master] [mm, slab] 191d6b1051:
 BUG:KASAN:global-out-of-bounds_in_tipc_link_bc_create
To: kernel test robot <yi1.lai@intel.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, Harry Yoo <harry@kernel.org>,
 kasan-dev@googlegroups.com, linux-mm@kvack.org, jmaloy@redhat.com,
 tung.quang.nguyen@est.tech, netdev@vger.kernel.org,
 david.laight.linux@gmail.com
References: <20261218025554.18de83d6-lkp@intel.com>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Content-Language: en-US
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261218025554.18de83d6-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: bjdont58srezrhgf5i6mm6bh7ufbf5jq
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7DE32A000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1797589007-920633
X-HE-Meta: U2FsdGVkX187Q0foUCcXu7f67hE/J3IdCYNuu9kKociCnLIEr7ESty97x5KOw+cr89P2ZOQO6kx7+TE2taH9QTwZixfVwYNt16kEIQHW45+tgPLqiok2vFtvxxlagpi245/kf4X/wHSVzek7YFN8Q/7TUNC7Y4lQXp8Mlg+93G6z1ZooOON07UJFJAt5KDYnSO3mcWlCS+/+reLlJDhTPxFXXpx2w3nc2/i5/02wIbkD+Gz8AOv5LroJzIBj7EfbW19mYp0WQwN4+rINfKsFCtPUkDQo39zSG+TwucJtLEQHr9aRjsXmZVgm2fl6JvQu8mbK7Z9sXigKZV3hrX06cwQEAjmdFXhw6St8mE+7kZC6jpVRdfqMBcYiANZKPCwacjWAiIvbbBGGdBwVpdXSDtWk5MDxdtx/jb1zv8AHdLqoetAznjqfSodywrBlBazFM/xLcj4VwjjwSclxF9rq6pDk4KtnMMjRkB2EqEE07jC+rUUearnL6/lJ1TnIEcVk/ao4gzitJMI7V995moqnNEBBb5vTUBQImZMbQtxanAB6/F1+nFso3xye/jNMzosweqs5yiFi8GWYNP8uWNmuGj8Gwg/GHjXt5rNmctq9tihqHvpI9VXy2vnoUypUR33I/pGZ8FpmeALS3K6qwedbIFMWm3o1wAWPBt1OoP5FpnvhIpqIUKWAnbsTi2O2F9T+a94WDyP3FBVG+ijgJsjEpCKzaoUzrVFHUQRlWAUuKHH4xMvGstp2+fSFdJj0f67MM6i9IqyknzuSscak06J2xLRmkaOA9Jd2ZAc90XpLiGXcEz0adQCJZ7WB4a1n3uWTr4EW83CXaIcYBFNSSW0Pc8q+nDQH1ei2F7q80agZ008GeaC4YOJ1wPjKnJ7XPJ15HENun4fA7nwe+cwNR6Xx0P8wLl5/63ThsktCcFZSOCfzxTzrRRU/pfJtoGr471EpGgqlgUVSKq+NWyGRPX/
 5/4IVXEd
 DrpPyVYzebLHlF3O5yKdnN7CgaTjQMhx2UcQa3rK8tfUFKNkhMqafK/gN27+PaBPXyunY4AdtNsNXl8JyPWGQ9xJb0dONL8RdJADOTRLtM0uWHuREoaD1vDnUSaqCUNV/9BN2inIOxEqgItDKoxhfftPgJhSrsTywWsuL2V5mGCCKScMxMK5y061iQcWXUPw2cnWIQ83MU5U3B9SNke7tGP2wtttLyxfhC3EwaQGPg667qRqYU3o2iHjlzPwgfOgS0+HC2EZrlNc1AZ4hkV0qQIUQq15EZpbOJAQu3/zqg5JmwiqW/H5yh/vAkpOd4QmcoJ1RYQn4EBmwH1nkx5nV+8LEvvpX6T79VeMnVnaP5FNu1yEtPW1uwRoh01tOhoE3X48lQS0oetkkeP3JyVjtR89SljGt9nmYn1GjiYr6E/qleyoWXLbFi9MqatpyMb/FktNDkxtMaVXs7Ty+pcy1X5ojdKcr2hOCnl0NMUAVkhUvf/V9YXbkeKg4mtxBPniHRgrfPsVIheFm/W3XhI9ZFhPYoH3x94l3LYkibvRqvmTg9D+Bbg3tfiK3BT7/OT/xTyT0gn7/ay3zn5+cteEMpO7dZFqhfyKpyyii8j05gOHy+gIkulnPzH+79U++5hqrPg9elj+4t0cC2r2oW/cFJaYJ3Rhe+IdIfRBDIQclsj6F9ZfiKRhtzH2m0hnY4BrA+tXbQ5TSV0E9bfwEjA7OfUygoGLOIMZCac4L
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 03:21, kernel test robot wrote:
> 
> 
> Hello,
> 
> kernel test robot noticed "BUG:KASAN:global-out-of-bounds_in_tipc_link_bc_create" on:
> 
> commit: 191d6b10514ac985fbb24fd62f588c091c58e121 ("mm, slab: deprecate CONFIG_SLUB_TINY and reduce its Kconfig effects") https://git.kernel.org/cgit/linux/kernel/git/next/linux-next.git master

That commit unblocks CONFIG_KASAN when CONFIG_SLUB_TINY is enabled so that's
why it's flagged, there can be no KASAN report before it. But I doubt the
error below is also caused by CONFIG_SLUB_TINY and not something in tipc itself.

> 
> [test failed on linux-next/master 7689e5ba871e9f586cf016f475187f3a31f645bd]
> 
> in testcase: boot
> 
> config: x86_64-randconfig-2000-20261215
> compiler: clang-23
> test machine: qemu-system-x86_64 -enable-kvm -cpu Cascadelake-Server-noTSX,enforce -smp 4 -m 16G
> 
> (please refer to attached dmesg/kmsg for entire log/backtrace)
> 
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <yi1.lai@intel.com>
> | Closes: https://lore.kernel.org/oe-lkp/20261218025554.18de83d6-lkp@intel.com
> 
> 
> [   17.549238][    T1] BUG: KASAN: global-out-of-bounds in tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
> [   17.549238][    T1] Read of size 1 at addr ffffffff86c01d9f by task swapper/0/1
> [   17.549238][    T1]
> [   17.549238][    T1] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Tainted: G                T   7.4.0-rc1-00010-g191d6b10514a #1 PREEMPT
> [   17.549238][    T1] Tainted: [T]=RANDSTRUCT
> [   17.549238][    T1] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [   17.549238][    T1] Call Trace:
> [   17.549238][    T1]  <TASK>
> [   17.549238][    T1]  __dump_stack (dump_stack.c:94)
> [   17.549238][    T1]  dump_stack_lvl (dump_stack.c:120)
> [   17.549238][    T1]  print_address_description (kasan/report.c:378)
> [   17.549238][    T1]  print_report (kasan/report.c:482)
> [   17.549238][    T1]  kasan_report (kasan/report.c:595)
> [   17.549238][    T1]  ? tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
> [   17.549238][    T1]  __asan_report_load1_noabort (kasan/report_generic.c:378)
> [   17.549238][    T1]  tipc_link_bc_create (linux/fortify-string.h:247 (discriminator 514))
> [   17.549238][    T1]  tipc_bcast_init (tipc/bcast.c:707)
> [   17.549238][    T1]  tipc_init_net (tipc/core.c:85)
> [   17.549238][    T1]  ops_init (core/net_namespace.c:137)
> [   17.549238][    T1]  register_pernet_operations (core/net_namespace.c:1363)
> [   17.549238][    T1]  register_pernet_device (core/net_namespace.c:1489)
> [   17.549238][    T1]  tipc_init (tipc/core.c:160)
> [   17.549238][    T1]  __initstub__kmod_tipc__1365_229_tipc_init6 (tipc/core.c:229)
> [   17.549238][    T1]  do_one_initcall (main.c:1419)
> [   17.549238][    T1]  ? rds_tcp_init_net (tcp.c:?)
> [   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
> [   17.549238][    T1]  ? __this_cpu_preempt_check (smp_processor_id.c:64)
> [   17.549238][    T1]  ? lockdep_hardirqs_on (locking/lockdep.c:4516)
> [   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
> [   17.549238][    T1]  ? sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1062 (discriminator 5))
> [   17.549238][    T1]  ? trace_hardirqs_on (trace/trace_preemptirq.c:79)
> [   17.549238][    T1]  ? irqentry_exit (linux/irq-entry-common.h:511)
> [   17.549238][    T1]  ? trace_hardirqs_off_finish (trace/events/preemptirq.h:36 (discriminator 3))
> [   17.549238][    T1]  ? sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1062 (discriminator 5))
> [   17.549238][    T1]  ? do_initcall_level (linux/srcutree.h:332 (discriminator 4))
> [   17.549238][    T1]  ? next_arg (cmdline.c:294)
> [   17.549238][    T1]  ? parameq (linux/fortify-string.h:218 params.c:99)
> [   17.549238][    T1]  ? parse_args (params.c:153)
> [   17.549238][    T1]  ? kasan_save_alloc_info (kasan/generic.c:570)
> [   17.549238][    T1]  do_initcall_level (main.c:1481 (discriminator 1))
> [   17.549238][    T1]  do_initcalls (main.c:1497)
> [   17.549238][    T1]  do_basic_setup (main.c:1517)
> [   17.549238][    T1]  kernel_init_freeable (main.c:1732)
> [   17.549238][    T1]  ? rest_init (main.c:?)
> [   17.549238][    T1]  kernel_init (main.c:1622)
> [   17.549238][    T1]  ret_from_fork (x86/kernel/process.c:158)
> [   17.549238][    T1]  ? rest_init (main.c:?)
> [   17.549238][    T1]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> [   17.549238][    T1]  </TASK>
> [   17.549238][    T1]
> [   17.549238][    T1] The buggy address belongs to the variable:
> [   17.549238][    T1]  tipc_bclink_name+0x1f/0x40
> [   17.549238][    T1]
> [   17.549238][    T1] The buggy address belongs to the physical page:
> [   17.549238][    T1] page: refcount:1 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x6c01
> [   17.549238][    T1] flags: 0x4000000000002000(reserved|zone=1)
> [   17.549238][    T1] raw: 4000000000002000 ffffea00001b0048 ffffea00001b0048 0000000000000000
> [   17.549238][    T1] raw: 0000000000000000 0000000000000000 00000001ffffffff 0000000000000000
> [   17.549238][    T1] page dumped because: kasan: bad access detected
> [   17.549238][    T1]
> [   17.549238][    T1] Memory state around the buggy address:
> [   17.549238][    T1]  ffffffff86c01c80: 00 00 00 00 00 00 00 f9 f9 f9 f9 f9 00 00 00 00
> [   17.549238][    T1]  ffffffff86c01d00: 00 00 00 00 00 00 00 00 00 f9 f9 f9 f9 f9 f9 f9
> [   17.549238][    T1] >ffffffff86c01d80: 00 07 f9 f9 00 00 00 00 00 00 00 f9 f9 f9 f9 f9
> [   17.549238][    T1]                             ^
> [   17.549238][    T1]  ffffffff86c01e00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 f9
> [   17.549238][    T1]  ffffffff86c01e80: f9 f9 f9 f9 00 00 00 00 00 00 01 f9 f9 f9 f9 f9
> [   17.549238][    T1] ==================================================================
> [   17.904091][    T1] Disabling lock debugging due to kernel taint
> [   17.908480][    T1] NET: Registered PF_TIPC protocol family
> [   17.912932][    T1] tipc: Started in single node mode
> [   17.916802][    T1] 9pnet: Installing 9P2000 support
> [   17.923003][    T1] NET: Registered PF_IEEE802154 protocol family
> [   17.927872][    T1] Key type dns_resolver registered
> [   17.931604][    T1] Key type ceph registered
> [   17.935106][    T1] libceph: loaded (mon/osd proto 15/24)
> [   17.939876][    T1] batman_adv: B.A.T.M.A.N. advanced 7.4.0-rc1-00010-g191d6b10514a (compatibility version 15) loaded
> [   17.947813][    T1] openvswitch: Open vSwitch switching datapath
> [   17.953091][    T1] NET: Registered PF_VSOCK protocol family
> [   17.957437][    T1] mpls_gso: MPLS GSO support
> [   17.962939][    T1] microcode: Current revision: 0x00000001
> [   17.967293][    T1] resctrl: No MBM correction factor available
> [   17.971838][    T1] ... APIC ID:      00000000 (0)
> [   17.972627][    T1] ... APIC VERSION: 00050014
> [   17.972627][    T1] 0000000000000000000000000000000000000000000000000000000000000000
> [   17.972627][    T1] 0000000000000000000000000000000000000000000000000000000000001000
> [   17.972627][    T1]
> [   17.996700][    T1] number of MP IRQ sources: 15.
> [   18.000160][    T1] number of IO-APIC #0 registers: 24.
> [   18.003518][    T1] testing the IO APIC.......................
> [   18.007856][    T1] IO APIC #0......
> [   18.010421][    T1] .... register #00: 00000000
> [   18.013753][    T1] .......    : physical APIC id: 00
> [   18.017426][    T1] .......    : Delivery Type: 0
> [   18.020869][    T1] .......    : LTS          : 0
> [   18.024227][    T1] .... register #01: 00170011
> [   18.027169][    T1] .......     : max redirection entries: 17
> [   18.031301][    T1] .......     : PRQ implemented: 0
> [   18.034624][    T1] .......     : IO APIC version: 11
> [   18.038697][    T1] .... register #02: 00000000
> [   18.041686][    T1] .......     : arbitration: 00
> 
> 
> The kernel config and materials to reproduce are available at:
> https://download.01.org/0day-ci/archive/20261218/20261218025554.18de83d6-lkp@intel.com
> 
> 
> --
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki
> 


