Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A159C606A684
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 05:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xZtgvWp4
Received: by kanga.kvack.org (Postfix)
	id BB3C76B05BF; Fri, 11 Dec 2026 00:39:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B640B6B05C1; Fri, 11 Dec 2026 00:39:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A52B86B05C2; Fri, 11 Dec 2026 00:39:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7182C6B05BF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:39:52 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 06EED404BB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:39:52 +0000 (UTC)
X-FDA: 85530600624.12.D4F055F
Received: from mta1.migadu.com (out-236.mta1.migadu.com [95.215.58.236])
	by imf27.hostedemail.com (Postfix) with ESMTP id BCCA340006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:39:49 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xZtgvWp4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.236 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796967590;
	b=Ct7XZC106gTn9j1u5iUeN8eWF3FF3Nn0/LR//s/lvbKLyEDeIiptQM5Z+vDaAWN/FmT4X8
	7dvpzV4s+cCLOcNUfoOvO9Yzc7GorjhKA6BhBwCNwHGsC5RLhxqwMAaPpqx5ujWxtlANH4
	nWAKU1EJerjhG5U0eyiy3eoFw/6EGc8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796967590;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TbMmXJQvnhEWLwmwKJ7WUsIhrhCbZzATOH1eQK8w32Y=;
	b=tOHGhr8EsTuhUm8FwvvI9WmwrAP02s7gbxP90pTwvcUro1/K4qLy2bePhYrXloVo9qc8om
	3snGq/CWVun2MSaTlhpLjFmTPcK4EAO8Pa79zVYVozGhPQ+U8s6h3CIS/R+/dP2OQp4P/D
	tmsb6DxnQpk+hJsIF8HWpYoIZaye8Mk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xZtgvWp4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.236 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=+P8FxdJEn6ub8HCVfl69jVSylkj9xA1Deo8yxEWFTGs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796967588; v=1; x=1797572388;
 b=xZtgvWp41Ot+zhSKoBoBQEkdW3Bk9qOWhlR4ZW+LyiKODgvoGojEElZarab2AcycQlQILFiX
 ZwJz3JpWVEMSOmyMLgERrQt15vkkDKCTy1NJZab1lOY6131kbvCtJT4J57tk5VgI0Tx9q83bRWy
 5NFnrYy71ZZawJoPdxQLHsoQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 905ccdef0d86ba9b;
	Fri, 11 Dec 2026 05:39:48 +0000
X-Mizu-Trace-ID: 905ccdef0d86ba9b
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 0/7] mm/hugetlb_vmemmap: Add page table update hooks
 and re-enable HVO on s390
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
Date: Fri, 11 Dec 2026 13:39:32 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>,
 kasan-dev@googlegroups.com,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
To: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: gdfp8i1wf9emh7m6g61dct8qqz7e1ei3
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: BCCA340006
X-HE-Tag: 1796967589-197916
X-HE-Meta: U2FsdGVkX191ftUqV41W91d1G7zdh9SWE4xp9yFhOR5V5M9jDM4fmEe4X9DpH89OMucFcpaBft+Q5Cxhh7mA1/pkW0mEAlD9Xdf4rXJmFDVQ1DJrdeS1EGI9ZtBN4z/EtAP5aRGiU953Zq9BxcV+PizDHzDNb5dg8kFFMQJe1z+QXkM4JFxan5ZToM1vHnIKMf8s1/bWwXeUF/wt3RaGUHnH7DOBQoBc0tUAPhZnSguUdyM1BDmgYpT3HPJakOAfh3s4K/Plb2muViP8jtWxVaEhLImaFrlxL/Hi+Sfd0CnaehiqYgp0/4bR4tBPxZVb5i9rbuBtzBW4RXEsTznJlxXbRWsHU34+i+H0+5HSD3wPuSZc3WtBou+FaQIlXPaNo6556aM0uDUh1Im2F7JCKb/13MSwHwBZQY6vZ0Bgo6ogyYLgDnMhA43L60TrY+3CSuMDrbgt8u79mxZi15+IvZv2mNwqgADjOaLK2GVk1MZfVmadAe0eLjwk+zazdGF7IGEgO7CGmfnBGv9TmurK67kn74NHiiowhJSYy+yXx1v+rAUrdwCabNLdA8fxLdJeXKAxdXDz4THE4xQKqJp+ozBtuWVfRY6lOT+K10j1F//Hk1BJXa2xMwd/V81W3Ar3VYmj1a72LKbUd9gPA/gwDDwT2tTpncy6HmHjdyZiVAzXAhoV1ZKUsAuFXKKXun13ZcXx/KA2a6XNEo1gW9iYi4hO4YX9EfEaLCbHbxq0rJFabAzFE6Sk0JV34cpxu47qI4yo5mgl2Nv7YNMG9qpAJkHa9IKe29vSZfy4Sq4ydJC1RRys/HiSuoG0Dolol58T/hd2xEWMFDO4n4ixscebz0CUNU5+IIO07aM17oX3KA0JLRedBvnxwCK1nlWP827AMgGGFnXIcXGQr1AE9Mtm4Chd9d5PqfEibIZiktX49PygLK/DdJ8CglzlWm2nReiGdrAPqfqC0MDJmgUeEke
 v/TVWp6R
 wI8OC1dtA06pk69DXE37pyHTQNliRYrZvteBcDYEHpY6uF4k9LyONhoW0u3tJqDEOoqc/adNWgvhSo14j6ZQi/HugYiMEg7fMAESw3O4mt45uKgvWMD1uiWXuaLpvvMERMNU/+JIWL6E50tUP8ZTYK4jtGsom4y2tMEKyl7XDTdfbuwo71XsHMtF6w1QSW36RXLK4KQ2aBup72fONm2qBItTs8wxYlNMbZbEosisnZsJzwQycXGcrN5HtvMm6ZGw43LfX3DWj79a1QjUUnHNhPRbpgXr3BiqYeM1m7K7CY3CeuHFAiBVhzytgJC2UEk7BoFeLFxMg1WfUmq6pQQbb/jCw8ApOtgUUdpFuyNkvvgNJ4+48eoSawMdBKMxs+6Wak6vqqFAODzjDrHrUY6fbEEXhdv+FC6Z4Jz48rZseoFkGJGLX95WTExWzcAruiTXb/TDQqt23IzKZRRDQKtidJiwTWytDmiM8/CF4/b2cphl9MmYLScEfW6jl+VZNGflAFOshXbcjOpP+o2g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 11, 2026, at 11:58, Luiz Capitulino (Red Hat) =
<luiz.capitulino@linux.dev> wrote:
>=20
>=20
>=20
> On 12/10/26 6:56 AM, Heiko Carstens wrote:
>> Commit 64e2f60f355e ("s390: Disable =
ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP")
>> disabled HugeTLB Vmemmap Optimization (HVO) on s390 because the =
generic
>> HVO code performs live valid-to-valid kernel page table entry =
replacements
>> using plain stores via pmd_populate_kernel() and set_pte_at().
>> On s390, modifying a live valid translation entry directly into =
another
>> valid entry via plain stores violates architecture rules and leads to
>> stale TLB entries, translation errors, and crashes.
>> This series introduces overridable hooks for live page table =
replacements
>> in the generic HVO code, reuses the existing set_memory() primitives =
for
>> s390 kernel page table updates, and re-enables HVO.
>> Patches 1-4 are from Muchun Song [2] (many thanks!). They make the
>> generic early page-table paths honor architecture-specific allocation
>> orders and initialization, and convert s390 to the generic vmemmap
>> population path. They are a prerequisite for HVO on s390.
>> Patch 5 adds the vmemmap_update_pte() and vmemmap_update_pmd() hooks
>> to mm/hugetlb_vmemmap.c, patch 6 adds s390 helpers, and patch 7
>> re-enables HVO.
>> Side note: patch 6 is identical (except for context diff) to [1], =
since
>> it is also required for other page table updates in kernel address
>> space.
>> Tested with 1M and 2G hugetlb pages, including boot-time cases, using
>> mm selftests. Everything seems to work as expected.
>> /sys/kernel/debug/kernel_page_tables also shows the expected 4k =
vmemmap
>> mappings.
>=20
> I performed similar tests:
>=20
> - 1M run-time all mm selftests (HVO enabled & disabled)
> - 2 GiB boot-time (Muchun's command-line) only ran hugetlb-mmap for =
this

Thanks for your testing.

>=20
> All passed now, with the exception that I'm getting this new WARNING
> even when HVO is disabled. It doesn't happen on mm-new w/o this =
series.

The warning comes from patch 4 ("s390/vmemmap: Use the generic vmemmap
population").

test_hmm gets its device-private range from request_free_mem_region(),
which allocates from the top of the physical address space
(DIRECT_MAP_PHYSMEM_END), i.e. above ident_map_size.  s390's vmemmap
area only covers ident_map_size and ends below __abs_lowcore, so
pfn_to_page() for those device pfns points above __abs_lowcore.

Before patch 4, vmemmap_populate() went through add_pagetable() ->
modify_pagetable() and rejected such a range with
WARN_ON_ONCE(end > __abs_lowcore), making memremap_pages() fail early.
The generic population path has no such check anymore, so populate
succeeds and the same check only fires later in vmemmap_free(), which
then bails out and leaks the vmemmap page tables/backing pages.

It is unrelated to HVO, which is why it also shows up with HVO
disabled.

Minimal fix is to restore the check in vmemmap_populate():

int __meminit vmemmap_populate(unsigned long start, unsigned long end, =
int node,
                               struct vmem_altmap *altmap)
{
+       /* The vmemmap area ends below the absolute lowcore. */
+       if (WARN_ON_ONCE(end > __abs_lowcore))
+               return -EINVAL;
+

This keeps populate and free in sync and restores the previous
behavior (the out-of-range chunk is rejected at memremap time).

Please note that this will still trigger a warning, now at memremap
time instead of memunmap time.

Thanks,
Muchun

>=20
> [   99.799302] WARNING: arch/s390/mm/vmem.c:422 at =
vmemmap_free+0x80/0x90, CPU#1: hmm-tests/25943
> [   99.799311] Modules linked in: test_hmm(E) xfs(E) virtio_blk(E) =
virtio_net(E) net_failover(E) failover(E) prng(E) aes_s390(E) =
dm_mirror(E) dm_region_hash(E)
> dm_log(E) dm_mod(E) paes_s390(E) crypto_engine(E) pkey_cca(E) =
pkey_ep11(E) zcrypt(E) pkey_pckmo(E) pkey(E)
> [   99.799326] Unloaded tainted modules: test_vmalloc(E):1
> [   99.799334] CPU: 1 UID: 0 PID: 25943 Comm: hmm-tests Kdump: loaded =
Tainted: G            E       7.4.0-rc6.hvo+ #2 PREEMPT(full)
> [   99.799337] Tainted: [E]=3DUNSIGNED_MODULE
> [   99.799338] Hardware name: IBM 8561 LT1 400 (KVM/Linux)
> [   99.799340] Krnl PSW : 0704e00180000000 0000025d2d8d6ac4 =
(vmemmap_free+0x84/0x90)
> [   99.799344]            R:0 T:1 IO:1 EX:1 Key:0 M:1 W:0 P:0 AS:3 =
CC:2 PM:0 RI:0 EA:3
> [   99.799347] Krnl GPRS: 00000000fffffe00 000002d57fe00000 =
0000025d2ed52020 0000000083552c00
> [   99.799349]            0000000000000000 00000001fe673660 =
0000000000000000 0000000000200000
> [   99.799351]            000002d57fc00000 000000ffffc00000 =
000002d57fc00000 000002d57fe00000
> [   99.799352]            0000000000000000 00003fffffffffff =
0000025d2d8d6a74 000001dd2deff7a0
> [   99.799358] Krnl Code:
> [   99.799361]            0000025d2d8d6ab8: af000000     mc     0,0
> [   99.799363]            0000025d2d8d6abc: a7f4fff5     brc    =
15,0000025d2d8d6aa6
> [   99.799365]       PGM >0000025d2d8d6ac0: af000000     mc     0,0
> [   99.799367]       PSW >0000025d2d8d6ac4: a7f4fff1     brc    =
15,0000025d2d8d6aa6
> [   99.799368]            0000025d2d8d6ac8: 0707         bcr    0,%r7
> [   99.799370]            0000025d2d8d6aca: 0707         bcr    0,%r7
> [   99.799371]            0000025d2d8d6acc: 0707         bcr    0,%r7
> [   99.799372]            0000025d2d8d6ace: 0707         bcr    0,%r7
> [   99.799373] Call Trace:
> [   99.799375]  [<0000025d2d8d6ac4>] vmemmap_free+0x84/0x90
> [   99.799381]  [<0000025d2dce345c>] section_deactivate+0x2ac/0x2c0
> [   99.799388]  [<0000025d2dca72de>] __remove_pages+0x6e/0xa0
> [   99.799391]  [<0000025d2dd4f5b6>] memunmap_pages+0x246/0x2c0
> [   99.799395]  [<0000025cadd61b76>] =
dmirror_device_remove_chunks+0x146/0x1e0 [test_hmm]
> [   99.799400]  [<0000025cadd6275e>] =
dmirror_fops_unlocked_ioctl+0xfe/0x310 [test_hmm]
> [   99.799402]  [<0000025d2dd7aa3a>] __s390x_sys_ioctl+0xfa/0x130
> [   99.799407]  [<0000025d2e54e312>] __do_syscall+0x1c2/0x4c0
> [   99.799411]  [<0000025d2e55d03a>] system_call+0x72/0x90
> [   99.799414] Last Breaking-Event-Address:
> [   99.799415]  [<0000025d2d8d6a8c>] vmemmap_free+0x4c/0x90



