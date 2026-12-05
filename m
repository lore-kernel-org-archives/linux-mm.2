Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06CBF606A32D
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nZ+niAtT
Received: by kanga.kvack.org (Postfix)
	id 92E216B05B6; Fri,  4 Dec 2026 23:51:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8DC926B05B7; Fri,  4 Dec 2026 23:51:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F2BB6B05B8; Fri,  4 Dec 2026 23:51:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 43D306B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:51:03 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6344B1401EA
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:51:02 +0000 (UTC)
X-FDA: 85508704764.14.230A067
Received: from mta1.migadu.com (out-121.mta1.migadu.com [95.215.58.121])
	by imf14.hostedemail.com (Postfix) with ESMTP id 29ADE100010
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:50:59 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=nZ+niAtT;
	spf=pass (imf14.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.121 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796446260;
	b=wegi0B73JPYyPRL+jME7CFo0/33iVyPJSArDkYi8wiYL6az4SLuRIdpg6rhxK/5u5qWm2C
	FspY8EPD6uSXgA0z9DCC6wIIumRj6mxTRwJmN1sGLlK1O+jVARrtq2rzKclcM4POjI8rFI
	0qozcmgnmwTIUlMRpaJ3KuLJpS5DwWg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796446260;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ONVZ92S45nLuGTAU0aNQl1xZIOLCjoOeWujHyXIgnxY=;
	b=NcHOEw0Mb1Td4ZSlpi8UqLiGjimZOzoudUh5hmZUaXXSooOFjnLuxSla5hiNmJp2zSY+tB
	zCzHoG0TGBVvGDZIoZuG2tT5IUAIRw0IWev4uMnkDLxzbnDFhJz9Y8jpv6B1bKrfLaKYLA
	ab5ZnH2dEAlp4+3cEtY/RhgTpG3CviQ=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=nZ+niAtT;
	spf=pass (imf14.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.121 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=rbYPSN4C0dxCtfz7JP8Xi5tJhN29Ap9bYg/0LBNC+pg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796446258; v=1; x=1797051058;
 b=nZ+niAtTsunQOYNLETHG453XUHQWQsMRP7qugo08+bUsc5QR6BK0wI6mrb1RZHTjNsR1bSnD
 deKVlNthvpa2jtv97UBmQfixxfPyYmXQTL+t8dRaaLYVi5FKF+VDabFB7+47X/bvE+2vFOuJEiN
 jYoFHZ2G7kgHRFT4pHx3Ea7w=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 866b2e08b93ce4ae;
	Sat, 05 Dec 2026 04:50:58 +0000
X-Mizu-Trace-ID: 866b2e08b93ce4ae
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 5/7] powerpc/mm: remove radix-specific vmemmap PMD
 overrides
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-251034@kernel.org>
Date: Sat, 5 Dec 2026 12:50:37 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org,
 Chris Down <chris@chrisdown.name>
Content-Transfer-Encoding: quoted-printable
Message-Id: <5A9EE026-3EF6-4013-B77A-F5D53E705D5F@linux.dev>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261205032627.4745-6-songmuchun@bytedance.com>
 <sashiko-outbox-251034@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 29ADE100010
X-Rspam-User:
X-Stat-Signature: z41sbjgc95zekjrstjbsdsnj9akimyq3
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796446259-590141
X-HE-Meta: U2FsdGVkX19XEH9XTMLi5eNb1HbwlkOgk1fBUhXzZfPOvmudNWRMn1KrFHWGQoqUeAY6lgqoEYraNPPlXycOInP6lPHnjrdF4OAi12QhtwO2Xgt+isogGglHHKvjjmGFzigjWoZpcZxQXg8FgC3gpkAaqySLBPq/m/KEqdL0Q6kvnEISA0No4t0+4XAqykiR3oIdk3JNn1Tq5y/9LIcuuNCDbzmmI3fDa4l4VgiOIojQKhHbDDXicbtU262ikllchE7smfmprGLjANxvxTbd35cS193PfRSyoCW6ITvGFfLUi1iJJCjt/atAf4NYeb6RsAMoDzGM4F/bqetHyDDtbvI0bWg/ysJROGQcJLk1Tep78nZl40HrcDqS9935WxO37OwW/pMjtqSMUVo6GxNb3sq94owzUc2ZFGItzoqNi5cWDdzIpJdqs4O2mvl+v+YZMVXaWhOB8DUDeIzLRsFw/CLwKWg+FeTRuPfyHdQq5jUtfySGGG93JHU4VbHgl/hhvVXR+rbJZEKl1rtKW7QBsJWNZay3K6x2x2FEYLLW3WolU+RpXto8AfYTe1H5oZr39W2ts5ZBSsp+bL890/ofFD59xA62NysSKWNxm+xIOkc6L8r1wOJwZ4Yrw2jmxl9YVOulKpoBxS/vqq9FIm7cZD3AkKOJA1DiyUAe3Y+hgC6/8rlrJDj36C7cTL6OGw1MTybXs/paoYeVBQnTi703rNfOFciZ9hG76oxQOAW7xHdKN7u1B87Y3DBe7Zws3Ct1x5033ZTvSuVTrzDkPS3eTOw6L6H639QwJAm2SpnmC60DgYwTV9yyn00fs2VIohLMbo+wR260SJvfRaIU+zv0I6rKtugnSf6j2XkDtn74L/KYUnnR+7xpr8n5Ztq5aVs+/6koPPNdfVbp03Ac5M15NtBBuYZBwzFziI7XpvPH6PVyjrjzmA2pUYYBVCal+wjsIzGOBxT06dwKJlw2FzH
 cLArbUOe
 Zj7h5ks1nwyS/Pjlo0ssrA7Flam3jI4dUQSebPGXYjgztEyfHWjFCVgVP5jkXqlgms9kt18hN5yZL5HfYapNoDG8dbS9509x3Y1VcsxIK+vxUxhHqEgW0aU5v5ZpBX69RH64iAeqMKcrCjj21vP0izre+B9sz/+VPKeExtxDSCcjVkiwjMGS4Y6qHvm9IA7hVN2sBxUDGoclksW9I/vYT2LmwC7h4HcBr4WIoOTxC/ddrmwfj+3sDyCCeG0O8nvhb9hX2mC3y4S0XF+uU731YTQhdYk6K/bRe29uV/17AAdT+vyLvHzvM3QQVqP6zl5b1jgzKWibiGu0e/fNhhU/dODXP2zxtylLbzA3pRCHsztjBS8LhawpAMWfrhqsgqxRPdTZzIDcGT85BZKGns/PxLajwu6Ire3PNA2vY+FqZ6weCSq4tzkjNrZDD010jvjVrWuSB/glMlc5MOdzj8M3ZABvkWCwqEN1Tv394htHkdgVgFUnl8cyoWRRWie7D8Cy3owMOcSm5R3KjEuM4xWaotsmCuj0KlTglXweNlveuzruma7zB63f90vuUi1BR71sGv6+h38xS1X1JudfclY7wy7eVy9g1SkFthPt6492fOHu/m7M0Scem0BunHC4NmUdFzoKIfAW3m76bFoD+Qk+BQxMANg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 5, 2026, at 12:01, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] powerpc/mm: generic vmemmap_set_pmd() triggers =
DEBUG_VIRTUAL
>  WARN_ON
> --
>=20
> commit a9504cd665757ddc46e5e09b6e4346110cc1bfe2
> Author: Muchun Song <muchun.song@linux.dev>
>=20
> powerpc/mm: remove radix-specific vmemmap PMD overrides
>=20
> This commit removes the PowerPC radix-specific vmemmap_check_pmd() and
> vmemmap_set_pmd() overrides in favor of the generic helpers in
> mm/sparse-vmemmap.c, and drops the per-PTE ptesync in
> radix__vmemmap_pte_populate().
>=20
>> diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c =
b/arch/powerpc/mm/book3s64/radix_pgtable.c
>> index 63f369d296b47..f8217de00bff3 100644
>> --- a/arch/powerpc/mm/book3s64/radix_pgtable.c
>> +++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
>> @@ -978,31 +978,6 @@ int __meminit =
radix__vmemmap_create_mapping(unsigned long start,
> [ ... ]
>> -void __meminit vmemmap_set_pmd(pmd_t *pmdp, void *p, int node,
>> -			       unsigned long addr, unsigned long next)
>> -{
>> -	pte_t entry;
>> -	pte_t *ptep =3D pmdp_ptep(pmdp);
>> -
>> -	VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));
>> -	entry =3D pfn_pte(__pa(p) >> PAGE_SHIFT, PAGE_KERNEL);
>> -	set_pte_at(&init_mm, addr, ptep, entry);
>> -	asm volatile("ptesync": : :"memory");
>> -
>> -	vmemmap_verify(ptep, node, addr, next);
>> -}
>=20
> [Severity: Medium]
> Can removing the PowerPC vmemmap_set_pmd() override trigger a
> CONFIG_DEBUG_VIRTUAL warning on every PMD vmemmap mapping during boot?

You're right. The bellow diff will fix this issue without affecting =
other
architectures.

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 2dc0b3533c3e..eaaebb9746b5 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -434,7 +434,7 @@ int __meminit vmemmap_populate_basepages(unsigned =
long start, unsigned long end,
 void __weak __meminit vmemmap_set_pmd(pmd_t *pmd, void *p, int node,
                                      unsigned long addr, unsigned long =
next)
 {
-       WARN_ON_ONCE(!pmd_set_huge(pmd, virt_to_phys(p), PAGE_KERNEL));
+       WARN_ON_ONCE(!pmd_set_huge(pmd, __pa(p), PAGE_KERNEL));
 }

 int __weak __meminit vmemmap_check_pmd(pmd_t *pmd, int node,

>=20
> The removed override converted p with __pa(p), whereas the generic
> vmemmap_set_pmd() in mm/sparse-vmemmap.c calls virt_to_phys(p).  On
> PowerPC, virt_to_phys() runs WARN_ON(IS_ENABLED(CONFIG_DEBUG_VIRTUAL) =
&&
> !virt_addr_valid(address)), and virt_addr_valid() requires =
pfn_valid().
>=20
> During early boot in sparse_init() -> sparse_metadata_init_nid(),
> __populate_section_memmap() populates vmemmap before
> sparse_init_one_section() sets SECTION_HAS_MEM_MAP, so pfn_valid()
> returns 0 for p.
>=20
> With CONFIG_DEBUG_VIRTUAL enabled, this fires an unthrottled WARN_ON =
on
> every PMD vmemmap mapping and panics on boot when panic_on_warn is =
set.
> Using __pa(p) in the generic vmemmap_set_pmd(), matching
> vmemmap_pte_populate(), would avoid this regression.
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261205032627.4745-1-songmuchun@bytedance.=
com?part=3D5


