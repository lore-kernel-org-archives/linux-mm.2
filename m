Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6643C606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gjK3SqUj
Received: by kanga.kvack.org (Postfix)
	id 520986B05B0; Thu, 10 Dec 2026 22:58:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D0D96B05B1; Thu, 10 Dec 2026 22:58:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BFDC6B05B2; Thu, 10 Dec 2026 22:58:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0AE866B05B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:58:29 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8DBB0408F8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:58:28 +0000 (UTC)
X-FDA: 85530345096.27.4CB9DF4
Received: from mta0.migadu.com (out-126.mta0.migadu.com [91.218.175.126])
	by imf08.hostedemail.com (Postfix) with ESMTP id 4266C16000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:58:26 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gjK3SqUj;
	spf=pass (imf08.hostedemail.com: domain of luiz.capitulino@linux.dev designates 91.218.175.126 as permitted sender) smtp.mailfrom=luiz.capitulino@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796961506;
	b=bEMdy/EO2E5uaSF+IwBus+yGR9D58eWdpPKa2LGP4JFcsdlaQA0Wjnw8wdpQEwL4Q2VEdc
	HqGcmUqdEhFbhpYC/hNKfNHJnBSTu7ywVsYt/YlXtAlXwv96mI6d0g8IE4SZQNL0gaDk/b
	AAfEyOoBRGKNOtrPtku2ml1CWD4KySU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796961506;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z2Zbdkas/2l3fdnf82Ny7te6qyLQ2i3VQzXWCwnLbWY=;
	b=IjB2GB4BRSAga4lbzIn/f+vkidQmizg9Sh86gA0Svdq8oi9nF+EOKzYu9L8oWcb7RaH0Qb
	PjqQeZNf2lXZAv2mLRqIJ/lIlX1Qv5t9uZ6eUaMvZ6ju2mU4EIQNfGz4fGKW9NgmhndZCC
	dDZkSv5k+4WIPBM/d+PLGwJKYo+wiCU=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gjK3SqUj;
	spf=pass (imf08.hostedemail.com: domain of luiz.capitulino@linux.dev designates 91.218.175.126 as permitted sender) smtp.mailfrom=luiz.capitulino@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=SJWcW1dOOwuB/Yncr0j8onok9xd1o5n+TNKbza4/bMk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796961504; v=1; x=1797566304;
 b=gjK3SqUjyoU4rk5ZZgKTHgNf8MrSCqYBI1ngHNIFDX9iKr0HXyDF2iXuWF7QNm0mrF0SxYi1
 eV0YhYFKk7JOKjfKBpMnX8yrghhyjsMNv1w/OW8K2jP1u6wpGS2yrdDyZNcCfbcm1coTRGXCfoJ
 GIXdcT1xV2cik+sEK2/zb8cU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id def871e1a970b64a;
	Fri, 11 Dec 2026 03:58:24 +0000
X-Mizu-Trace-ID: def871e1a970b64a
X-Migadu-Flow: FLOW_OUT
Message-ID: <51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
Date: Thu, 10 Dec 2026 22:58:20 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/7] mm/hugetlb_vmemmap: Add page table update hooks
 and re-enable HVO on s390
To: Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
 kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261210115613.2684136-1-hca@linux.ibm.com>
Content-Language: en-US
From: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4266C16000E
X-Rspam-User:
X-Stat-Signature: fcs4d9esrraohbozbidwm1nr6iicgpkm
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796961506-500169
X-HE-Meta: U2FsdGVkX1+RyQ6jRMtl4w1gAS/Quk1nDKM3FExHgh0bDpOqm/PTRh8ZdpCaMMWHHoJCihEgMIVCLh3AeecgJHlsyP7bQo7s/oN4vEfahp7LgRJ4c6GDYLOmgB8ZEzNwUZhOtiDUXMmDZZwzjezBlA2xW9RsrWO0Xeg3ILjh+F0L/0ixC0WD8YRNGlbNiwVUvrzv8lVm33POdG2L/aMKGksI4LJK4yQr/+CmqUa8rHxiaPg4sb2D+xBnKVxpbO06J2oyKtVHopaibWHl3b9DAoohv38v9Uy0U/xWbqRI/i2lodSPRGnXdtUf1XjlQ8jV9oMxkTFr0k6eyfbIDtHVm0YGDmMQUojKDkUL/TN+2mUGZFFuhSCiooWURQLCwTBv4xvPJiMQkRz4SuZJgB6sscDyaANCqA8NejfqtZIE3nKO0DHnxZfGxsQazG9eYlBeascQu+izbzirLA9DQGq+rtlFSlNIEwXL5CEWrwgLaMbfol3zKBmhyN5s2Ncbqcla3Dd6XId9tL1IhXYWkaNlf5ys7DMHoVoG2KAv7ngnPv47gcJRVYl733GgXItXYnWvIqcI+6ZDt/CoPHxndhnAEmwg+IrrudA03rFByfnRRtdHF+kIU6wyrR5fwdbtLnKHifmSsCSRtibEaEyhpQCkV0EjQ4CZdPwSTmxnOU5ZTCBBYP5ymn5C67QlWyVXVCQlPq3uGcPHn5Fdpv+ZpNkt6nvMIvT65T9b3C9Bbc2xBmO48SeWr25hU1Pw23t/6osq+8MBMH0hPLGs1ub/j8quRsscIYNO0JSY2IwmUGtQMG70bdP/XJh3T3Gi3KKX5/epPP78l+g++cS4xsGRTh1+cgYAoU6sqF15SBwK9uLPcAhQPgiYtn3oXTItCMKLtp6foUifOjCycMeuybJFjJcjAfAC0tT45QpW9cK1Q4OgaM353FW4SY1FwVxsGwUlcSjDNXceMdIJBWMXwuz95S3
 F9nJVTGm
 JuqNqHhUPHnjRls1GuK09HmU2frqdiXJtTfqIt0dgzUZT1tau6UUiCQvTg0IqPOU9Xb6isOH4Lr+32lBogMzO12r81xh7R/aQZc30zbNoXv74hbj9ue9HEkZMepR0SlWnxs71Odiy1yN528+7EMGEEB//koR8q1CMexhNViVBkUnaYpD2S3oRW5smKMLU6t+Y68AK+rpixOKgelgByMD55j8+9ATHn3F3jDaN2rqZKpDU04AhdbgVN1z/llHBk3cnXw0VB08EzIVjM8GixqWXXUFLTiebP5W5M1JEI9aBB7ZYhyarEioYXmCs3rNwvzQdT30ef3t9lykufpv8WyECEtzTDDEZPGBTeyKJcgonkRX7jd1PxFFwjl7zmUBxpICTKV88vF8WS/tccOmyd7gtlia9y8t33jBRb3JMUNQNpzlHis2KyGDbPCF1pKkaPDj+KNTNe7/gy9qlkAYZfZnmIMsrpkvo0w7KbTJma2Lu0RFyrYmwGySQGjiPVzsoHKsazpIBUwqxucdci4UHSbyy2Yuvf2RloUbvUmEX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 6:56 AM, Heiko Carstens wrote:
> Commit 64e2f60f355e ("s390: Disable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP")
> disabled HugeTLB Vmemmap Optimization (HVO) on s390 because the generic
> HVO code performs live valid-to-valid kernel page table entry replacements
> using plain stores via pmd_populate_kernel() and set_pte_at().
> 
> On s390, modifying a live valid translation entry directly into another
> valid entry via plain stores violates architecture rules and leads to
> stale TLB entries, translation errors, and crashes.
> 
> This series introduces overridable hooks for live page table replacements
> in the generic HVO code, reuses the existing set_memory() primitives for
> s390 kernel page table updates, and re-enables HVO.
> 
> Patches 1-4 are from Muchun Song [2] (many thanks!). They make the
> generic early page-table paths honor architecture-specific allocation
> orders and initialization, and convert s390 to the generic vmemmap
> population path. They are a prerequisite for HVO on s390.
> 
> Patch 5 adds the vmemmap_update_pte() and vmemmap_update_pmd() hooks
> to mm/hugetlb_vmemmap.c, patch 6 adds s390 helpers, and patch 7
> re-enables HVO.
> 
> Side note: patch 6 is identical (except for context diff) to [1], since
> it is also required for other page table updates in kernel address
> space.
> 
> Tested with 1M and 2G hugetlb pages, including boot-time cases, using
> mm selftests. Everything seems to work as expected.
> /sys/kernel/debug/kernel_page_tables also shows the expected 4k vmemmap
> mappings.

I performed similar tests:

- 1M run-time all mm selftests (HVO enabled & disabled)
- 2 GiB boot-time (Muchun's command-line) only ran hugetlb-mmap for this

All passed now, with the exception that I'm getting this new WARNING
even when HVO is disabled. It doesn't happen on mm-new w/o this series.

[   99.799302] WARNING: arch/s390/mm/vmem.c:422 at vmemmap_free+0x80/0x90, CPU#1: hmm-tests/25943
[   99.799311] Modules linked in: test_hmm(E) xfs(E) virtio_blk(E) virtio_net(E) net_failover(E) failover(E) prng(E) aes_s390(E) dm_mirror(E) dm_region_hash(E)
dm_log(E) dm_mod(E) paes_s390(E) crypto_engine(E) pkey_cca(E) pkey_ep11(E) zcrypt(E) pkey_pckmo(E) pkey(E)
[   99.799326] Unloaded tainted modules: test_vmalloc(E):1
[   99.799334] CPU: 1 UID: 0 PID: 25943 Comm: hmm-tests Kdump: loaded Tainted: G            E       7.4.0-rc6.hvo+ #2 PREEMPT(full)
[   99.799337] Tainted: [E]=UNSIGNED_MODULE
[   99.799338] Hardware name: IBM 8561 LT1 400 (KVM/Linux)
[   99.799340] Krnl PSW : 0704e00180000000 0000025d2d8d6ac4 (vmemmap_free+0x84/0x90)
[   99.799344]            R:0 T:1 IO:1 EX:1 Key:0 M:1 W:0 P:0 AS:3 CC:2 PM:0 RI:0 EA:3
[   99.799347] Krnl GPRS: 00000000fffffe00 000002d57fe00000 0000025d2ed52020 0000000083552c00
[   99.799349]            0000000000000000 00000001fe673660 0000000000000000 0000000000200000
[   99.799351]            000002d57fc00000 000000ffffc00000 000002d57fc00000 000002d57fe00000
[   99.799352]            0000000000000000 00003fffffffffff 0000025d2d8d6a74 000001dd2deff7a0
[   99.799358] Krnl Code:
[   99.799361]            0000025d2d8d6ab8: af000000     mc     0,0
[   99.799363]            0000025d2d8d6abc: a7f4fff5     brc    15,0000025d2d8d6aa6
[   99.799365]       PGM >0000025d2d8d6ac0: af000000     mc     0,0
[   99.799367]       PSW >0000025d2d8d6ac4: a7f4fff1     brc    15,0000025d2d8d6aa6
[   99.799368]            0000025d2d8d6ac8: 0707         bcr    0,%r7
[   99.799370]            0000025d2d8d6aca: 0707         bcr    0,%r7
[   99.799371]            0000025d2d8d6acc: 0707         bcr    0,%r7
[   99.799372]            0000025d2d8d6ace: 0707         bcr    0,%r7
[   99.799373] Call Trace:
[   99.799375]  [<0000025d2d8d6ac4>] vmemmap_free+0x84/0x90
[   99.799381]  [<0000025d2dce345c>] section_deactivate+0x2ac/0x2c0
[   99.799388]  [<0000025d2dca72de>] __remove_pages+0x6e/0xa0
[   99.799391]  [<0000025d2dd4f5b6>] memunmap_pages+0x246/0x2c0
[   99.799395]  [<0000025cadd61b76>] dmirror_device_remove_chunks+0x146/0x1e0 [test_hmm]
[   99.799400]  [<0000025cadd6275e>] dmirror_fops_unlocked_ioctl+0xfe/0x310 [test_hmm]
[   99.799402]  [<0000025d2dd7aa3a>] __s390x_sys_ioctl+0xfa/0x130
[   99.799407]  [<0000025d2e54e312>] __do_syscall+0x1c2/0x4c0
[   99.799411]  [<0000025d2e55d03a>] system_call+0x72/0x90
[   99.799414] Last Breaking-Event-Address:
[   99.799415]  [<0000025d2d8d6a8c>] vmemmap_free+0x4c/0x90

