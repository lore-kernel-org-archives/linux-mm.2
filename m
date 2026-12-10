Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1B65606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=n5KOahNT
Received: by kanga.kvack.org (Postfix)
	id E23996B0604; Wed,  9 Dec 2026 20:54:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DAD2A6B0605; Wed,  9 Dec 2026 20:54:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C75516B0606; Wed,  9 Dec 2026 20:54:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 61E506B0604
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:54:17 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E36C01405CA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:54:16 +0000 (UTC)
X-FDA: 85526403312.12.AF1BC12
Received: from mta1.migadu.com (out-117.mta1.migadu.com [95.215.58.117])
	by imf15.hostedemail.com (Postfix) with ESMTP id 4DBC5A0012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:54:13 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=n5KOahNT;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of luiz.capitulino@linux.dev designates 95.215.58.117 as permitted sender) smtp.mailfrom=luiz.capitulino@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796867655;
	b=lnSqVENhoUDQ5WPs70LBbeRpwfc6sJlAGfGxKYwpbSgxH2ieFKkR/92BWwGiQMNmhFwJHM
	/1d4jmW55Hw24ICyyV0kZtH1r6qys6ku/p6ifyXgvbcjwetT1HLYi+2vGMh5j57EJieGfy
	Jy+gFRmw8mvWgUwB4LbiGmZTn4ItAYg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796867655;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=du7YyW/vSsgE2zL/eLa9s+MfsazbQW2ZEJOMrEXxFK4=;
	b=KrwJHn9vxby0SVE0J1dCFUMwmz9Io4rxBr9nVlClxObpFgvMemyP4Uas5KncxCKp+Q6ckn
	+5Cz/im1Ab1FLsm9Umrzv6XZcUvJb1Fw5uitsuzNhTivj8rHsgKaVBN1I0Sa789AQfz6/w
	6rWUreZBADMIuz/2AD/ReqkmHr5aav8=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=n5KOahNT;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of luiz.capitulino@linux.dev designates 95.215.58.117 as permitted sender) smtp.mailfrom=luiz.capitulino@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=d9lIAJX9Ba+dUtRmnM8qmhOplRl2eMOzmC/wDPQDDTM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796867650; v=1; x=1797472450;
 b=n5KOahNTxCrAkOloTy7htxHQDuO7s5bubJgpvLGc3IfJw6JWShMCTU5TR2cU5yM1+HymCYbB
 2Bn+unEbAdaeFh9yhn7RJGdfKQSSiCZbLz3NvnaRrp+ZEEVRQ0TjoFzYgCQJDDzf6dqHtfpyjIF
 ccVHzHs4kx0ai/+L3Nhs+KBY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 518f99f27b20d5ad;
	Thu, 10 Dec 2026 01:54:09 +0000
X-Mizu-Trace-ID: 518f99f27b20d5ad
X-Migadu-Flow: FLOW_OUT
Message-ID: <0dcbc890-80d7-4bc0-9755-97edb0b5d0f4@linux.dev>
Date: Wed, 9 Dec 2026 20:54:06 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] mm/hugetlb_vmemmap: page table replacement hooks /
 re-enable HVO on s390
To: Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208133219.1559914-1-hca@linux.ibm.com>
Content-Language: en-US
From: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
In-Reply-To: <20261208133219.1559914-1-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4DBC5A0012
X-Stat-Signature: 3g3rtk36e1tgiiqyoaa8c58epbfeetty
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796867653-202238
X-HE-Meta: U2FsdGVkX18qCKlXO7uT5A1X6Rg0QLV89qvHxGWqKrTsJMj7DILL9Giiwssq86r39wfe83hbL2/bYqXYSUZrug+uyq7TUbIdrqMa1oURJRYoncjlHpnzMrUjvLVbC+2sQBAhaL71dBa0s9JnF2UatOVfjX2QNe2vycy/Khl9bxC5ESD35e8ko7EZEFpgbKC0VvHlVxL3Ne2XQONWFFI0oVgh+9g9tgJMboSIizhbtoFCJ1prtx7MjPLRoG1pW+solJ9NJxgratOvybS7ctXQOB+JzaMZ9edGXCYNSh88LfDoxxmZuJd01eYJ6AaUvVqy6Z0KTB+DLZfPtwwU1T4fVeTIhv/OdkBqIicS0Pk1IV3nHHuuWVoS+0bxYiKL5WZCK2Z2OdRKe3zQWJr6wr576IrGCdPDaenG1Ge65Sxr+r368NKX4YDU/NNsNUrhrmmDw49H5vC3E4r9F3vy9WTICELs6cSWFD/EtmozunmvwHFzdrwpgucBN1AAnvJACz4bDof/eliragdLzWSaR6au5UmHXGTiHPGvwSU/PIe6rzT55TYOIyI6GyRKjZH8pcq+FQycC/KdAbEFkzzKZvbBJU/Omq/CL+g5DCABjRUySaEkCFf1APjBybp3VpPkykXBi4nYufDdbXdau0JDZEiB5apgrh0pU09aP32tFgI0iPWyKGMEG6nvdOqqeukp5ITJ8RCga+J1FixmIoEeCxqzpCyCVVvFJe/jwieZP8e96yIdg01szAiKmyIQYZdafby9zf9NNyOQJRGN+XabtBw0PaIKfr30KUQ2bZbnaFqHr3nQhW0Xbn2FpZJneIhLPX9i7c3a8rNZgbfnXvTkhq5X6aoP59D37LJwqaUm9Vk1+cccowwx2iuKvJk03H9JjiCX51D7S3eOY7JTHvf1N7umXvRe48Zv7odNoez+za7xVpnE/XRwiWUtY34B0NcJBEEh0jxm6oZUZZ8vRYovVR1
 xSMruQ59
 mPOBijoSSxpSQIp5bW2lu0MCnGMrg+U1BcCvdVzck6a+feTQBroXU8YQYSXQuFs3t6yaMnqVgpIu3DVWcPFcIMb7fFPr1jQhBPvLX47IKZSiOQ+oKr9eH6zKnh6nZaDhvvVNjfg6jfTUyXVuTlizT2uPggFg53TQcJk67fj7YHdGUQ4EGRN1cI0VuADcn1mm7qfcbbAdN8wgA+WgMnOVUygIoZXQC+gK9WAsZlheWlh9nx3WSGhus2mM2Zt2MpefNaW2DACuKgqaDqAV1nsTJJqeweIjp04bJf9DhKM00TIULzxO5QtYO4n10Ms8GmPxNhWbLCw34ulv0c2nl6pFjJHjyLUKks7bnUFpLEPXLbCoWxe21tsL0Fjv5jtlfPsymjMSP30kYUh74HZ28FK9jC1esrt0AtxdXMl0ri5ouQvEDUcPbjEXKlqQHt7kx4xTWaxml6g3NXF7YXiprGMeCjnsANSoOUlOJcwpd5iOAEBlM/5ekyMmle6u9Wml0h41JHe/3qKPcqf30NVvTLFpPHc0atRSGkW+OvQv5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 8:32 AM, Heiko Carstens wrote:
> Commit 64e2f60f355e ("s390: Disable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP")
> disabled HugeTLB Vmemmap Optimization (HVO) on s390 because the generic
> HVO code performs live valid-to-valid kernel page table entry replacements
> using plain stores via pmd_populate_kernel() and set_pte_at().
> 
> On s390, modifying a live valid translation entry directly into another
> valid entry via plain stores violates architecture rules and leads to
> stale TLB entries, translation errors, and crashes.
> 
> This series introduces overridable architecture hooks for live page table
> replacements in the generic HVO code, reuses the existing set_memory()
> primitives for s390 kernel page table updates, and re-enables HVO.
> 
> Side note: the second patch is identical (except for context diff) to
> [1], since it is also required for other page table updates in kernel
> address space.

It seems you might need to do changes according to Muchun's review, but
I went ahead and did some testing given the work we did for
64e2f60f355e.

I tested the following on a small s390 KVM guest:

- MM selftests with HVO disabled
- MM selftests with HVO enabled
- Ran hugetlb-mmap against a single 2 GiB and HVO enabled

The original reproducer for 64e2f60f355e was running the hugetlb
selftests with HVO enabled in a similar guest so that's covered.

All tests passed. I'm getting the WARNINGs below while running selftests but
this is also reproducible without your patches so:

Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>


[  158.209363] WARNING: arch/s390/mm/vmem.c:448 at vmemmap_populate+0xda/0x100, CPU#0: modprobe/24242
[  158.209374] Modules linked in: test_hmm(E+) xfs(E) virtio_blk(E) virtio_net(E) net_failover(E) failover(E) prng(E) aes_s390(E) dm_mirror(E) dm_region_hash(E) dm_log(E) dm_mod(E) paes_s390(E) crypto_engine(E) pkey_cca(E) pkey_ep11(E) zcrypt(E) pkey_pckmo(E) pkey(E)
[  158.209391] Unloaded tainted modules: test_vmalloc(E):1
[  158.209398] CPU: 0 UID: 0 PID: 24242 Comm: modprobe Kdump: loaded Tainted: G            E       7.4.0-rc6+ #1 PREEMPT(full)
[  158.209402] Tainted: [E]=UNSIGNED_MODULE
[  158.209404] Hardware name: IBM 8561 LT1 400 (KVM/Linux)
[  158.209406] Krnl PSW : 0704e00180000000 000002bcf7d3e2fe (vmemmap_populate+0xde/0x100)
[  158.209411]            R:0 T:1 IO:1 EX:1 Key:0 M:1 W:0 P:0 AS:3 CC:2 PM:0 RI:0 EA:3
[  158.209414] Krnl GPRS: ffffffffffffffff 00000333ffe00000 000002bcf943e6a8 0000000083a2c200
[  158.209416]            0000000000000000 0000000000000000 0000000000000000 0000000000000000
[  158.209418]            000002bcf91b2020 0000000000000fff 00000333ffc00000 00000333ffe00000
[  158.209420]            0000000000000000 00000003ffff0000 000002bcf7d3e254 0000023cf9183720
[  158.209426] Krnl Code:
[  158.209430]            000002bcf7d3e2f2: a798ffea     lhi    %r9,-22
[  158.209433]            000002bcf7d3e2f6: a7f4ffcc     brc    15,000002bcf7d3e28e
[  158.209435]       PGM >000002bcf7d3e2fa: af000000     mc     0,0
[  158.209437]       PSW >000002bcf7d3e2fe: a798ffea     lhi    %r9,-22
[  158.209439]            000002bcf7d3e302: af000000     mc     0,0
[  158.209441]            000002bcf7d3e306: a7f4ffc4     brc    15,000002bcf7d3e28e
[  158.209443]            000002bcf7d3e30a: a798fff4     lhi    %r9,-12
[  158.209445]            000002bcf7d3e30e: a7f4fffa     brc    15,000002bcf7d3e302
[  158.209446] Call Trace:
[  158.209448]  [<000002bcf7d3e2fe>] vmemmap_populate+0xde/0x100
[  158.209453]  [<000002bcf8147132>] __populate_section_memmap+0x52/0x90
[  158.209459]  [<000002bcf81473a2>] sparse_add_section+0x152/0x3d0
[  158.209463]  [<000002bcf810d2f8>] __add_pages+0xc8/0x160
[  158.209467]  [<000002bcf81b1d3a>] pagemap_range+0x30a/0x460
[  158.209471]  [<000002bcf81b1f82>] memremap_pages+0xf2/0x240
[  158.209474]  [<000002bc781eac26>] dmirror_allocate_chunk+0xd6/0x3d0 [test_hmm]
[  158.209478]  [<000002bc781f514a>] hmm_dmirror_init+0x14a/0x1000 [test_hmm]
[  158.209481]  [<000002bcf7d09bcc>] do_one_initcall+0x4c/0x2b0
[  158.209486]  [<000002bcf7e40618>] do_init_module+0x78/0x270
[  158.209492]  [<000002bcf7e42290>] init_module_from_file+0xe0/0x150
[  158.209495]  [<000002bcf7e4252a>] __s390x_sys_finit_module+0x1ea/0x430
[  158.209497]  [<000002bcf89b02f2>] __do_syscall+0x1c2/0x4c0
[  158.209501]  [<000002bcf89bf60a>] system_call+0x72/0x90
[  158.209504] Last Breaking-Event-Address:
[  158.209505]  [<000002bcf7d3e26c>] vmemmap_populate+0x4c/0x100

[  158.209511] WARNING: arch/s390/mm/vmem.c:448 at vmemmap_populate+0xe2/0x100, CPU#0: modprobe/24242
[  158.209516] Modules linked in: test_hmm(E+) xfs(E) virtio_blk(E) virtio_net(E) net_failover(E) failover(E) prng(E) aes_s390(E) dm_mirror(E) dm_region_hash(E) dm_log(E) dm_mod(E) paes_s390(E) crypto_engine(E) pkey_cca(E) pkey_ep11(E) zcrypt(E) pkey_pckmo(E) pkey(E)
[  158.209527] Unloaded tainted modules: test_vmalloc(E):1
[  158.209531] CPU: 0 UID: 0 PID: 24242 Comm: modprobe Kdump: loaded Tainted: G        W   E       7.4.0-rc6+ #1 PREEMPT(full)
[  158.209535] Tainted: [W]=WARN, [E]=UNSIGNED_MODULE
[  158.209536] Hardware name: IBM 8561 LT1 400 (KVM/Linux)
[  158.209537] Krnl PSW : 0704e00180000000 000002bcf7d3e306 (vmemmap_populate+0xe6/0x100)
[  158.209542]            R:0 T:1 IO:1 EX:1 Key:0 M:1 W:0 P:0 AS:3 CC:2 PM:0 RI:0 EA:3
[  158.209545] Krnl GPRS: ffffffffffffffff 00000333ffe00000 000002bcf943e6a8 0000000083a2c200
[  158.209590]            0000000000000000 0000000000000000 0000000000000000 0000000000000000
[  158.209592]            000002bcf91b2020 00000000ffffffea 00000333ffc00000 00000333ffe00000
[  158.209594]            0000000000000000 00000003ffff0000 000002bcf7d3e254 0000023cf9183720
[  158.209598] Krnl Code:
[  158.209600]            000002bcf7d3e2fa: af000000     mc     0,0
[  158.209602]            000002bcf7d3e2fe: a798ffea     lhi    %r9,-22
[  158.209604]       PGM >000002bcf7d3e302: af000000     mc     0,0
[  158.209606]       PSW >000002bcf7d3e306: a7f4ffc4     brc    15,000002bcf7d3e28e
[  158.209608]            000002bcf7d3e30a: a798fff4     lhi    %r9,-12
[  158.209610]            000002bcf7d3e30e: a7f4fffa     brc    15,000002bcf7d3e302
[  158.209611]            000002bcf7d3e312: 0707         bcr    0,%r7
[  158.209613]            000002bcf7d3e314: 0707         bcr    0,%r7
[  158.209614] Call Trace:
[  158.209616]  [<000002bcf7d3e306>] vmemmap_populate+0xe6/0x100
[  158.209619]  [<000002bcf8147132>] __populate_section_memmap+0x52/0x90
[  158.209622]  [<000002bcf81473a2>] sparse_add_section+0x152/0x3d0
[  158.209625]  [<000002bcf810d2f8>] __add_pages+0xc8/0x160
[  158.209628]  [<000002bcf81b1d3a>] pagemap_range+0x30a/0x460
[  158.209630]  [<000002bcf81b1f82>] memremap_pages+0xf2/0x240
[  158.209633]  [<000002bc781eac26>] dmirror_allocate_chunk+0xd6/0x3d0 [test_hmm]
[  158.209637]  [<000002bc781f514a>] hmm_dmirror_init+0x14a/0x1000 [test_hmm]
[  158.209641]  [<000002bcf7d09bcc>] do_one_initcall+0x4c/0x2b0
[  158.209644]  [<000002bcf7e40618>] do_init_module+0x78/0x270
[  158.209648]  [<000002bcf7e42290>] init_module_from_file+0xe0/0x150
[  158.209651]  [<000002bcf7e4252a>] __s390x_sys_finit_module+0x1ea/0x430
[  158.209653]  [<000002bcf89b02f2>] __do_syscall+0x1c2/0x4c0
[  158.209656]  [<000002bcf89bf60a>] system_call+0x72/0x90
[  158.209659] Last Breaking-Event-Address:
[  158.209660]  [<0000000000000400>] 0x400
[  158.209663] ---[ end trace 0000000000000000 ]---

[  158.209668] WARNING: arch/s390/mm/vmem.c:448 at vmemmap_free+0x80/0x90, CPU#0: modprobe/24242
[  158.209672] Modules linked in: test_hmm(E+) xfs(E) virtio_blk(E) virtio_net(E) net_failover(E) failover(E) prng(E) aes_s390(E) dm_mirror(E) dm_region_hash(E) dm_log(E) dm_mod(E) paes_s390(E) crypto_engine(E) pkey_cca(E) pkey_ep11(E) zcrypt(E) pkey_pckmo(E) pkey(E)
[  158.209685] Unloaded tainted modules: test_vmalloc(E):1
[  158.209689] CPU: 0 UID: 0 PID: 24242 Comm: modprobe Kdump: loaded Tainted: G        W   E       7.4.0-rc6+ #1 PREEMPT(full)
[  158.209693] Tainted: [W]=WARN, [E]=UNSIGNED_MODULE
[  158.209695] Hardware name: IBM 8561 LT1 400 (KVM/Linux)
[  158.209696] Krnl PSW : 0704e00180000000 000002bcf7d3e3a4 (vmemmap_free+0x84/0x90)
[  158.209701]            R:0 T:1 IO:1 EX:1 Key:0 M:1 W:0 P:0 AS:3 CC:2 PM:0 RI:0 EA:3
[  158.209705] Krnl GPRS: 00000000fffffe00 00000333ffe00000 000002bcf91b2020 0000000083a2c200
[  158.209707]            0000000000000000 00000001fe62c660 0000000000000000 0000000000200000
[  158.209710]            00000333ffc00000 000000ffffc00000 00000333ffc00000 00000333ffe00000
[  158.209712]            0000000000000000 00000003ffff0000 000002bcf7d3e354 0000023cf91836f0
[  158.209717] Krnl Code:
[  158.209719]            000002bcf7d3e396: c417af000000 sthrl  %r1,000002bd55d3e396
[  158.209722]            000002bcf7d3e39c: a7f4fff5     brc    15,000002bcf7d3e386
[  158.209724]       PGM >000002bcf7d3e3a0: af000000     mc     0,0
[  158.209726]       PSW >000002bcf7d3e3a4: a7f4fff1     brc    15,000002bcf7d3e386
[  158.209729]            000002bcf7d3e3a8: 0707         bcr    0,%r7
[  158.209731]            000002bcf7d3e3aa: 0707         bcr    0,%r7
[  158.209733]            000002bcf7d3e3ac: 0707         bcr    0,%r7
[  158.209735]            000002bcf7d3e3ae: 0707         bcr    0,%r7
[  158.209747] Call Trace:
[  158.209748]  [<000002bcf7d3e3a4>] vmemmap_free+0x84/0x90
[  158.209752]  [<000002bcf8146b86>] section_deactivate.isra.0+0x2a6/0x2b0
[  158.209756]  [<000002bcf81475da>] sparse_add_section+0x38a/0x3d0
[  158.209759]  [<000002bcf810d2f8>] __add_pages+0xc8/0x160
[  158.209763]  [<000002bcf81b1d3a>] pagemap_range+0x30a/0x460
[  158.209766]  [<000002bcf81b1f82>] memremap_pages+0xf2/0x240
[  158.209769]  [<000002bc781eac26>] dmirror_allocate_chunk+0xd6/0x3d0 [test_hmm]
[  158.209773]  [<000002bc781f514a>] hmm_dmirror_init+0x14a/0x1000 [test_hmm]
[  158.209777]  [<000002bcf7d09bcc>] do_one_initcall+0x4c/0x2b0
[  158.209781]  [<000002bcf7e40618>] do_init_module+0x78/0x270
[  158.209784]  [<000002bcf7e42290>] init_module_from_file+0xe0/0x150
[  158.209787]  [<000002bcf7e4252a>] __s390x_sys_finit_module+0x1ea/0x430
[  158.209790]  [<000002bcf89b02f2>] __do_syscall+0x1c2/0x4c0
[  158.209793]  [<000002bcf89bf60a>] system_call+0x72/0x90
[  158.209796] Last Breaking-Event-Address:
[  158.209797]  [<000002bcf7d3e36c>] vmemmap_free+0x4c/0x90

