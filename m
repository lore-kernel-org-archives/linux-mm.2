Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E04D606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 05:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fv8VHFAd
Received: by kanga.kvack.org (Postfix)
	id 442F36B06EA; Thu, 10 Dec 2026 00:09:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 419BE6B06EB; Thu, 10 Dec 2026 00:09:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 330B76B06EC; Thu, 10 Dec 2026 00:09:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A41856B06EA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:09:37 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EE84112063C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:09:36 +0000 (UTC)
X-FDA: 85526895552.15.4196317
Received: from mta0.migadu.com (out-79.mta0.migadu.com [91.218.175.79])
	by imf26.hostedemail.com (Postfix) with ESMTP id C0797140003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:09:34 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fv8VHFAd;
	spf=pass (imf26.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.79 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796879375;
	b=tHS5BgAW+b7dPRldr1IQ/ajMgkHYFdEpR1UoCELrjiDineMnNuWMNt+TeOECNKGw1Ltnd5
	mvDsoMINStZGVWv80wbUN60AKKVpl80uIeAjpfwd8p5eLYXMHaYGJ4mdlwMNtbWcKQh5HO
	uarQyyzl2eTD5M1CulQfFakoWtkSbVU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796879375;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8b/RFqwgTjYXz+u2HO9qNfIKDDFZT8cmf4R2Vt23hTU=;
	b=54Y1nn/8S8TS0TEA8zVZdHqqnEblyyrtW3jXVaOXdA9/NpSfJoYkiR1sCpVqV+MOzHH5KG
	qUxE7RkYdf+U4YWC57W5t9hbu9sazw+Ub6gfRlAif0ZSukYbMok8fE7R5dXR5m8n5t8TbL
	EfnQ24Uqr2jLO9iFQ9+O7513dIuj4Vo=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fv8VHFAd;
	spf=pass (imf26.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.79 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=fWX6sz+QJWk/pcFDpCGKiwY1dOHHvZ10g8wsIl5PXto=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796879372; v=1; x=1797484172;
 b=fv8VHFAdoFKeMcuUOlXuL2HBzESGhQsK/r9ZLIQ439JzxlkOVNSxJSVrcZQrzbEZT6O01XH0
 H+WfGHCslN7iLBwQ6AnnHkE8seeazB6K3vxsTIcz/KUUDujYQM0ANpeWkWuTdV9xLNfVOOPPKHI
 /dqwi2c8Y4NWfXXrKNVlQRns=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id dc439e731878b074;
	Thu, 10 Dec 2026 05:09:32 +0000
X-Mizu-Trace-ID: dc439e731878b074
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 0/3] mm/hugetlb_vmemmap: page table replacement hooks /
 re-enable HVO on s390
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <deef034e-c3d7-4e61-8c06-61f1d0dae6a4@linux.dev>
Date: Thu, 10 Dec 2026 13:09:15 +0800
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
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <2BF29C19-1EA1-4C90-90AD-7861494F29CA@linux.dev>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <0dcbc890-80d7-4bc0-9755-97edb0b5d0f4@linux.dev>
 <0A19EE45-36B9-49B4-9040-70049C7286C5@linux.dev>
 <deef034e-c3d7-4e61-8c06-61f1d0dae6a4@linux.dev>
To: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C0797140003
X-Stat-Signature: jtn9ithknt3bqur1hg979ou73wrc3mht
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796879374-688416
X-HE-Meta: U2FsdGVkX18CBWHmcKWMTxyPlzYwHhN4Je6EKsUDUOZwRMa84Fbi0jNCwr5ZonxqqIDwGYWoqlfCW/Nbi4CaU0Hw5VS8qJQxC4rh4Q+2s4w0HRrSx1Nz2Kn09HeDI3kIjZuDKiunwG+VLejn/XSMouAqHW9pAmWEk4Ei3n9EwHgVJmrgCfYq7kS1P4T7ThVLWkbqw3/hbNqV8VP+m/SA0PNy0WKXP1OSMuqp9188CR/tFB9qeXqGOtfOF3LpARR61vLGDMrrghZrxlJRD96sOvnA/yRHKlgtSrEZ+ZAhYN2E+v1p41RRus2jZ/XzdA/K7jh/XxLGVos5w2lPC+SwqIWrEgPMyW0IV/24O9BuCpPoW2J1yrzOgaoEnC4lfaANrI9zeUVZcCmPZRTm3H3lVHRbBpv9njqiXvNks9kL196fDLFvrOQcIsyoL3tA3akRvif3jZWuYy8DTiwFpV7j6J9abgovPAj7RTgCvi4QI4G5c4wXSnY+YO52/R+Ditk2J+0CfOuzDkMrgdP24ak3CbiQQxEOgd0tAjI0ZKGW8pnd4atE88EW7LeW6aOynfZZaRhri92YmRruseqK66ufrILS4bgobjiAMZZ8vNBZFUO2xNv9jL/p4/uPX28KmHGiBwg/wDEPEIvEQG5VnjaxcLN2s0OlkeCWKAF9qdhtBdoOkgRMuVQeS34+cvT6PtovikkKxsHlt7IYTfyceW/nZhZDXC3MkJTMZdY8PD/HSRuMtLhwfkl8YZOQguSkpmZfIEuan29c4Tj4gbLda4fMABPZqwPFcAseLUqj83qPr74xGxG9bvLwiqaKpDtPIiX+CLFshr+xhEUmJ6N4xEuGxUXt2w48fvO3WKig3ZSUWlDlaZ17NmwIJp4jH0znOv3Pn3aQ1quDIjmaDhAI1Qg5rOMuyrl8LP76lCZng+KdYM2kay0ZOj1aETZryqBTdmKm0mSC2xo75zdxlvbJJn3
 Wb7jIUdL
 QGOWntV66nQcdSdVnLWfZN1pA8JPcWxrsMZ9C4u8t+Oqp9va5J4RQkA/g/3PdCjGoDJLyx9kJ42WZehhlF1WeB1bdnG/r/KPonF4Uc3H3fOjP2a6Hk8PFupbhtlmDVRcnK0S9WLzXKTvmjaBg2Poz5uXZvQMgjdzNzjKNCN3I3tnfkyMuLi/s5j2iiDSiqtS+gcyawBS3SMXL4Bx7H4rUu8188ZGaFu08xw1OCFmgxwiSSFZGpKDVczdfbqsEUBsdis5NXwIqy1UiD+L6tFtJGOumtzgjFVxgWyPQfPIpObPyFuF/3to2bBDeyuRxQd5hweVIxAp4YG9FKe7HYkaHTp4RiIQaa6M4c66RuhxignrQqDis1IDb6343JaW95TrjzeDX6p0ChnPqHp951zRBkT5oIW0xLlUpXQM8dCaaBN0Jq64z/9q3W7la3PrYozncl1W0Qc2u55quGkyXWHKzbNhK34Bt/n5rRdiA6TTEHl9nGjSuDod0fG9QFHFN3wsTT+KxhdYfvq649dSoyN/esEI0Ag==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 12:00, Luiz Capitulino (Red Hat) =
<luiz.capitulino@linux.dev> wrote:
>=20
>=20
>=20
> On 12/9/26 9:27 PM, Muchun Song wrote:
>>> On Dec 10, 2026, at 09:54, Luiz Capitulino (Red Hat) =
<luiz.capitulino@linux.dev> wrote:
>>>=20
>>>=20
>>>=20
>>> On 12/8/26 8:32 AM, Heiko Carstens wrote:
>>>> Commit 64e2f60f355e ("s390: Disable =
ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP")
>>>> disabled HugeTLB Vmemmap Optimization (HVO) on s390 because the =
generic
>>>> HVO code performs live valid-to-valid kernel page table entry =
replacements
>>>> using plain stores via pmd_populate_kernel() and set_pte_at().
>>>> On s390, modifying a live valid translation entry directly into =
another
>>>> valid entry via plain stores violates architecture rules and leads =
to
>>>> stale TLB entries, translation errors, and crashes.
>>>> This series introduces overridable architecture hooks for live page =
table
>>>> replacements in the generic HVO code, reuses the existing =
set_memory()
>>>> primitives for s390 kernel page table updates, and re-enables HVO.
>>>> Side note: the second patch is identical (except for context diff) =
to
>>>> [1], since it is also required for other page table updates in =
kernel
>>>> address space.
>>>=20
>>> It seems you might need to do changes according to Muchun's review, =
but
>>> I went ahead and did some testing given the work we did for
>>> 64e2f60f355e.
>>>=20
>>> I tested the following on a small s390 KVM guest:
>>>=20
>>> - MM selftests with HVO disabled
>>> - MM selftests with HVO enabled
>>> - Ran hugetlb-mmap against a single 2 GiB and HVO enabled
>>>=20
>>> The original reproducer for 64e2f60f355e was running the hugetlb
>>> selftests with HVO enabled in a similar guest so that's covered.
>>>=20
>>> All tests passed. I'm getting the WARNINGs below while running =
selftests but
>>> this is also reproducible without your patches so:
>>>=20
>>> Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
>> I guess you only test HVO at runtime, right?
>=20
> You're right.
>=20
>> What if you configure
>> hugetlb_free_vmemmap=3Don hugepagesz=3D2G hugepages=3D1
>> in the cmdline? Did you test this scenario?
>=20
> I hadn't test it. I see the Sashiko review now. So, I tried this now =
and
> voila:

I have a few local commits to convert S390 to use the generic vmemmap =
population
path. This might solve the problem. Would you be willing to help test =
it?

Thanks.

>=20
> [    0.272986] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Not tainted =
7.4.0-rc6.hvo+ #4 PREEMPT(full)
> [    0.272989] Hardware name: IBM 3931 LA1 400 (KVM/Linux)
> [    0.272991] Krnl PSW : 0704c00180000000 00000308a2fad132 =
(__hugetlb_vmemmap_optimize_folios+0xd2/0x200)
> [    0.272997]            R:0 T:1 IO:1 EX:1 Key:0 M:1 W:0 P:0 AS:3 =
CC:0 PM:0 RI:0 EA:3
> [    0.273000] Krnl GPRS: 0000000000000001 0000000000000000 =
0000000000000000 00000308a3f4e920
> [    0.273002]            c010fff03e9be350 ffffffffffffff00 =
0000030800000040 0000000000000001
> [    0.273004]            0000027e00000002 00000288a2a03c20 =
00000308a42f4b08 c010fff03e9be348
> [    0.273005]            00000000802a9600 00000308a4022270 =
00000308a2fad114 00000288a2a03a78
> [    0.273010] Krnl Code:
> [    0.273014]            00000308a2fad120: e3b04ff8ff71 lay =
%r11,-8(%r4)
> [    0.273016]            00000308a2fad126: ec9400298064 cgrj =
%r9,%r4,8,00000308a2fad178
> [    0.273018]            00000308a2fad12c: ec78ffd2007c cgij =
%r7,0,8,00000308a2fad0d0
> [    0.273020]   PGM+PSW >00000308a2fad132: 9110b02f     tm =
47(%r11),16
> [    0.273022]            00000308a2fad136: a7e4ffcd     brc =
14,00000308a2fad0d0
> [    0.273024]            00000308a2fad13a: 5810a020     l =
%r1,32(%r10)
> [    0.273026]            00000308a2fad13e: e300b0000004 lg =
%r0,0(%r11)
> [    0.273028]            00000308a2fad144: eb56100000df sllk =
%r5,%r6,0(%r1)
> [    0.273029] Call Trace:
> [    0.273030]  [<00000308a2fad132>] =
__hugetlb_vmemmap_optimize_folios+0xd2/0x200
> [    0.273033] ([<00000308a2fad114>] =
__hugetlb_vmemmap_optimize_folios+0xb4/0x200)
> [    0.273036]  [<00000308a404ceea>] =
prep_and_add_bootmem_folios+0x2a/0x190
> [    0.273041]  [<00000308a404dc90>] =
gather_bootmem_prealloc_node+0x2a0/0x2c8
> [    0.273044]  [<00000308a404dcea>] =
gather_bootmem_prealloc_parallel+0x32/0x50
> [    0.273047]  [<00000308a4043da4>] =
padata_do_multithreaded+0xac/0x490
> [    0.273050]  [<00000308a404e904>] =
hugetlb_bootmem_struct_page_init+0xa4/0xc8
> [    0.273053]  [<00000308a40472ca>] page_alloc_init_late+0x22/0x328
> [    0.273055]  [<00000308a4024cbc>] kernel_init_freeable+0x194/0x228
> [    0.273059]  [<00000308a38208b4>] kernel_init+0x34/0x180
> [    0.273063]  [<00000308a2b784f8>] __ret_from_fork+0x48/0x1c0
> [    0.273068]  [<00000308a382dad2>] ret_from_fork+0xa/0x30
> [    0.273070] Last Breaking-Event-Address:
> [    0.273071]  [<00000308a2facc26>] vmemmap_remap_range+0x96/0x110
> [    0.273075] Kernel panic - not syncing: Fatal exception: =
panic_on_oops



