Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ECB63606A685
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 11:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g54OHDaN
Received: by kanga.kvack.org (Postfix)
	id CD50E6B05B0; Thu, 31 Dec 2026 06:49:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C85846B05B1; Thu, 31 Dec 2026 06:49:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC2B06B05B2; Thu, 31 Dec 2026 06:49:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 960456B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 06:49:29 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8EA941C3B40
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 11:49:27 +0000 (UTC)
X-FDA: 85604107974.27.0E2036A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id D6C06100008
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 11:49:25 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g54OHDaN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798717766;
	b=DapEwPqGlJD7XamGA0de2pNZdpJiJDZGATfnxLkjE/Kz2Bl0HBL4KJsJCom9dKE8vq2Fxo
	wBY7NS1maUa0fQS9xdXU4uhNVy1AUTGRBzwftBi8vZK4IsTQwTv0d35fXhVO+Bpqxpf3h9
	JmQPuOXOjYw8fFsVPO/PHHe2ixBDaPU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798717766;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ej9wzW+gp3O7ii4ZXAjmE1zaZXGXDmAxaD5SryIHD40=;
	b=Lh7LEAMaO2HuNVs66fX+tl6oPezaZBTwZWQMX6nOYDu8QtYfONkpsVeGk9NrQ0NErXcoEG
	nH1qlM6u3u0nK8W+MrhJRzFtEGzM7TcT7ZNbUFnwRdfIvumeg+3L2wEoazehLlS2RK+tGH
	gosXtatL7IxguH3LVufcsbYIkF7n3Dg=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g54OHDaN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C21E43B51;
	Thu, 31 Dec 2026 11:49:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81F871F000DB;
	Thu, 31 Dec 2026 11:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798717764;
	bh=Ej9wzW+gp3O7ii4ZXAjmE1zaZXGXDmAxaD5SryIHD40=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g54OHDaN2S2TqYKXBNHes7CmgmbBWmaQgO95stAAYvW5wAbIZ+ZtGFTrZI91sODCq
	 uo0UpV/6qFr+UF40jk+hlaBQGoBPhEhredi7Hh4uDrPvXG5Ggc4bgYpg0T0SYZnE4r
	 JESp4AiiCbrhPeYc/gyK918E1garRBtfJ67ixWNquvcCjfGmxG78j9tyqOt6XEEv6i
	 ek+I/wfUVVyKKvgo0UzPfvRMvjFpJ9DJdopl372XnxX1gSwQ38OUYIFOmeP67xDU7i
	 wrpbRKPJRhHe9YeagRT9MIkkoHJJVJRsKOANANWExgWzjw+om19FwJ3cJ5htarwiME
	 O7yLHhRgQyPIA==
Date: Thu, 31 Dec 2026 11:49:22 +0000
From: Harry Yoo <harry@kernel.org>
To: kernel test robot <yi1.lai@intel.com>
Cc: Marco Elver <elver@google.com>, oe-lkp@lists.linux.dev, lkp@intel.com, 
	linux-kernel@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>, 
	GONG Ruiqi <gongruiqi1@huawei.com>, linux-kbuild@vger.kernel.org, linux-mm@kvack.org, 
	linux-hardening@vger.kernel.org, kasan-dev@googlegroups.com
Subject: Re: [linus:master] [slab]  feb662d916:
 vmalloc_error:size#,vm_struct_allocation_failed,mode:#(GFP_KERNEL|__GFP_ZERO),nodemask=
Message-ID: <azY8zkZDmKAxcYxy@kernel.org>
References: <20261231040651.6009c259-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231040651.6009c259-lkp@intel.com>
X-Stat-Signature: f7rdzooaoehjrkxqoz39sa4q689yiugd
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D6C06100008
X-HE-Tag: 1798717765-326155
X-HE-Meta: U2FsdGVkX18qaKT0gDIoavs1fQAO6hQxU9Uza7qx8tVmY8JRh55Dxa8fbG7vYgAYuZT1imX/a1CciuY6J2vbIEKrD6wZUR9w7ml8pv0SOlQawaRdwRyh1yPjxVzQ4rwjlPL3IkirKpqxIEe7utAwxar+oL+isf9RJD1zFCCMl91/ZkntSQCZ2UTOIDzWWd9cjl8GOvmCEaJ5jX2IrAdZEtOH1R1TF75RJhBeBENlSQqVmZKcNbLP+AvC/NTY/HZHXWxL6FWuv88SmX05yyShnc1O7574vy1qp3kQYT+FsUXNcpeyR3VkvslyQMQErxpXWd5AMY4+Ypp2bGWWWd8KWhc4FU4ZHQrHY/s7u1NqhTFGU6AwUfYQVNDln4KdOdEtqFW1fdBdR2JCRno7lnh4NhXTKdqX35D/zquN8wX8um+2i0Zpc+AEc+UlfzfFFVPBFuH78LNdHKkBg9Jjj3JIieyekqzWzVqNZmrlGdVg20UBZzeWnxW+JdytcCZENY5a8YPmtRA2SEnP57r614mHEjF6HyeG8lpTyLTnSYWVpNQarCTdajEyxHjA+9/wT9F9fBMGYCRrZYg5C8Ko966nhV9uH3pBehhBSYFwzbnFZ/Cq4RxvY7za+Y/NH+gwSZEvR+QJ2EH0tG3NCfTeauwgQ4vlZjh/mK65Okng2+tO+dFPIAfBYTQbScm0QWK12A/OpeJcIjIaa7oT3/3ppuIbsp87T/XeqIlLN2x8hRZtC1kkj4YPOTlU8gV4BYJmphVeP/Y3ypE9cVa3M2tlfJCw8arEtmlDxH1co9iLe1jQJCr+hwAUjy33rRAdr0AdRGTcJdKpwkSRDnI/BPHod6PMfUC21O0lbWJvwHbq2Ju6kGh4k1SyeoUqMOYr86L/uUL+mBp4LoMXjJUT7qEe68JVzQCR1llnDQdm2NT2/g5OX9MD1spg++Rze9Kcsl+CQfTTD6KPKGrAgnWSe2S2oh2
 Nd6lwSCu
 8ke3ZP7J9RPi8D/EgUfRpxCeed7pGltsCLmN6zAyBzs3K/OUCL7gLbuOIhJ+k6RpDvIc3TTgStWEdB/L2I/odBVmEVmF8YUEtT/xDMe3FGEh8+SMa8yr79zbnf6TGyFLSWavHNghaDq0AkFgDae9nyUWTBH8VnUmcfLCeK6ssUa1PgC0qacHd6RibKYet3t5e2b+zbJLc3SEc/X7DGpMKm1tTlXvcBfik4x/Z8Ypx3ijNBeX0sx5+/xA1sqiTGPd5HJM0q6mcFrjaTXCIu9TB9grqcH3H50jZKQUBzlChPCa9+YWQ0hvAlGHkLia0uAjh3UqeXTM8zp9LjGVU4vip5eRiepfCuhYPZ+FYTumNseOjJ1S3xLKDV/W+JYbVMZIQ9oKOKQRfNwqPYuVWdVkhbwwTiZi9JyPy1i//v1c9bMftPj2KQ5ApFcUvUiAAw4JQMZwBfe9RxLEHHtmhJaYcNhDSvRwxXhbZ8lTGJR4Y2TQs+Hiz+DEPceVV8nlJXCD+ccq0yLrGEEIjj4MbpIfaRlgFMc2lTQmcVJKuMbNvdJTA5+DX1XMsCsg0rwr+HplseuYr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 01:13:58PM +0000, kernel test robot wrote:
> 
> Hello,
> 
> kernel test robot noticed "vmalloc_error:size#,vm_struct_allocation_failed,mode:#(GFP_KERNEL|__GFP_ZERO),nodemask=" on:
> 
> commit: feb662d9168b63e1d4c02671ec96005410c6f3ce ("slab: support for compiler-assisted type-based slab cache partitioning") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master
> 
> [test failed on linux-next/master 7fb701e686ca2395cb196a473617499557d0e56c]
> 
> in testcase: trinity
> version: 
> with following parameters:
> 
> 	runtime: 300s
> 	group: group-01
> 	nr_groups: 5
> 
> 
> config: i386-randconfig-2200-20261123
> compiler: gcc-14

typed-based slab cache partitioning is not supported by gcc.
so functional change here would be minimal.

the randconfig has CONFIG_KMALLOC_PARTITION_CACHES=y and
CONFIG_KMALLOC_PARTITION_RANDOM=y.

Which will turn off partitioned kmalloc caches before commit
feb662d9168b63e1.

> test machine: qemu-system-i386 -enable-kvm -cpu Haswell-noTSX,enforce,lm=off -smp 4 -m 4G
> 
> (please refer to attached dmesg/kmsg for entire log/backtrace)
> 
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <yi1.lai@intel.com>
> | Closes: https://lore.kernel.org/oe-lkp/20261231040651.6009c259-lkp@intel.com
> 
> 
> [ 49.343168][ T1] vmalloc_node_range for size 16384 failed: Address range restricted to 0xf7bfe000 - 0xff3fe000
> [ 49.347118][ T1] init: vmalloc error: size 8932, vm_struct allocation failed, mode:0xdc0(GFP_KERNEL|__GFP_ZERO), nodemask=(null)

vmalloc failed while there is plenty of low memory.
perhaps ran out of vmalloc address space on 32bit?

I'm not really sure this is a slab issue.
Is this test flaky?

> [ 49.356781][ T1] CPU: 0 UID: 0 PID: 1 Comm: init Not tainted 7.1.0-rc3-00001-gfeb662d9168b #1 PREEMPT
> [ 49.359324][ T1] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [ 49.362006][ T1] Call Trace:
> [ 49.362836][ T1] dump_stack_lvl+0x32/0x64
> [ 49.364004][ T1] dump_stack+0xd/0x14
> [ 49.365103][ T1] warn_alloc+0x89/0xec
> [ 49.366160][ T1] __vmalloc_node_range_noprof+0x68/0xe0
> [ 49.367617][ T1] __vmalloc_node_noprof+0x45/0x50

[...]

> [ 49.478084][ T80] [main] 566215 iterations. [F:486394 S:79818 HI:143797]
> [ 49.478096][ T80]
> [ 49.509141][ T1] Mem-Info:
> [ 49.511790][ T1] active_anon:2374 inactive_anon:19302 isolated_anon:0
> [ 49.511790][ T1] active_file:0 inactive_file:0 isolated_file:0
> [ 49.511790][ T1] unevictable:89077 dirty:0 writeback:0
> [ 49.511790][ T1] slab_reclaimable:13200 slab_unreclaimable:4886
> [ 49.511790][ T1] mapped:9132 shmem:5057 pagetables:273
> [ 49.511790][ T1] sec_pagetables:0 bounce:0
> [ 49.511790][ T1] kernel_misc_reclaimable:0
> [ 49.511790][ T1] free:603082 free_pcp:0 free_cma:0
> [ 49.511790][ T1] active_anon:2374 inactive_anon:19302 isolated_anon:0
> [ 49.511790][ T1] active_file:0 inactive_file:0 isolated_file:0
> [ 49.511790][ T1] unevictable:89077 dirty:0 writeback:0
> [ 49.511790][ T1] slab_reclaimable:13200 slab_unreclaimable:4886
> [ 49.511790][ T1] mapped:9132 shmem:5057 pagetables:273
> [ 49.511790][ T1] sec_pagetables:0 bounce:0
> [ 49.511790][ T1] kernel_misc_reclaimable:0
> [ 49.511790][ T1] free:603082 free_pcp:0 free_cma:0
> [ 49.511790][ T1] active_anon:2374 inactive_anon:19302 isolated_anon:0
> [ 49.511790][ T1] active_file:0 inactive_file:0 isolated_file:0
> [ 49.511790][ T1] unevictable:89077 dirty:0 writeback:0
> [ 49.511790][ T1] slab_reclaimable:13200 slab_unreclaimable:4886
> [ 49.511790][ T1] mapped:9132 shmem:5057 pagetables:273
> [ 49.511790][ T1] sec_pagetables:0 bounce:0
> [ 49.511790][ T1] kernel_misc_reclaimable:0
> [ 49.511790][ T1] free:603082 free_pcp:0 free_cma:0
> [ 49.540078][ T1] Node 0 active_anon:9496kB inactive_anon:77208kB active_file:0kB inactive_file:0kB unevictable:356308kB isolated(anon):0kB isolated(file):0kB mapped:36528kB dirty:0kB writeback:0kB shmem:20228kB kernel_stack:640kB pagetables:1092kB sec_pagetables:0kB all_unreclaimable? no Balloon:0kB gpu_active:0kB gpu_reclaim:0kB
> [ 49.559797][ T1] Normal free:725372kB boost:0kB min:3456kB low:4320kB high:5184kB reserved_highatomic:0KB free_highatomic:0KB active_anon:0kB inactive_anon:0kB active_file:0kB inactive_file:0kB unevictable:8168kB writepending:0kB zspages:0kB present:904816kB managed:850976kB mlocked:0kB bounce:0kB free_pcp:0kB local_pcp:0kB free_cma:0kB
> [ 49.578804][ T1] lowmem_reserve[]: 0 17503 17503
> [ 49.583423][ T1] Normal: 174kB (UM) 58kB (UM) 516kB (UM) 432kB (M) 564kB (UME) 16128kB (UME) 13256kB (UME) 11512kB (UM) 131024kB (UM) 62048kB (UM) 168*4096kB (M) = 725372kB
> [ 49.610167][ T1] 94107 total pagecache pages
> [ 49.611470][ T1] 786302 pages RAM
> [ 49.612475][ T1] 560098 pages HighMem/MovableOnly
> [ 49.616779][ T1] 13460 pages reserved
> [ 49.617982][ T1] ptm ptm2: ldisc open failed (-12), clearing slot 2
> [ 49.626959][ T1] init: Failed to create pty - disabling logging for job
> [ 49.629022][ T1] init: Temporary process spawn error: Cannot allocate memory
> [ 49.646968][ T1] init: tty2 main process (1383) terminated with status 1
> [ 49.649001][ T1] init: tty2 main process ended, respawning
> [ 49.655606][ T1] init: tty6 main process (1386) terminated with status 1
> [ 49.660402][ T1] init: tty6 main process ended, respawning
> [ 50.484648][ T80] [main] 584268 iterations. [F:501901 S:82364 HI:148089]

-- 
Cheers,
Harry / Hyeonggon

