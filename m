Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35717606A695
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gove5K0k
Received: by kanga.kvack.org (Postfix)
	id A42BB6B05B4; Fri,  4 Dec 2026 23:01:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1B5B6B05B8; Fri,  4 Dec 2026 23:01:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 958C96B05B4; Fri,  4 Dec 2026 23:01:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 71D3B6B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:01:15 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E3FFF405C3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:01:14 +0000 (UTC)
X-FDA: 85508579268.05.0C2E230
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 45C8E4000A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:01:13 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gove5K0k;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796443273;
	b=C/m4Mzrhd3MglUPyBUQ2SoEaB0trBlFb84fILc2ztI6tiL+28r7L28IN7MB0AH1gy1/3zw
	a9yENB3qJzLbohZOp7elMt7rysYhaQAJLYQBVU9aaTTnt8e17eijRrM4tih3js9TYF74H1
	Hnofc9uTcaB9dEwy5H+75mer15YoI2w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796443273;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oqTpoxt2/fbdbISxcfRJFl0PM14mewKHrCpPVqZUEb8=;
	b=YJCCGKUg8R0wiSWBRCmF2PayKLHl18Vg4v6bXBC+h8c02Qu3Zl0j/tjodaIw1+EGB/qu5v
	x0zw2BjDnaNXWI+i75LNhyHUaDVxzAJ8bRbIHAll4b47mFsbI5qBxt4JCga02uvh6l1x8K
	gn0QXoK1MaqvKvA9nKzRriCQMqQjfFA=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gove5K0k;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 98EBD45FA4;
	Sat,  5 Dec 2026 04:01:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6CEE1F00936;
	Sat,  5 Dec 2026 04:01:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443272;
	bh=oqTpoxt2/fbdbISxcfRJFl0PM14mewKHrCpPVqZUEb8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gove5K0kOaTfLDq6/T1CHUqCTZpyomurn8jHBH4SmDpMZEdrFnnUqSLxy+CFgJ728
	 9LJju/1rNxzEOupqlEQ7P9MncwTli3AEzsy3EpR2XECC8OHFaPLou2JwElYGAohzBq
	 tGo5x79A2FF47wOFiqxG1VNxEAh55AYaRXrNvZIlL/lv0hD0DnuUBRvwDivXZlNtfp
	 2fBN02tOqXFnT6zGcemeoBr0wJ7Jphh+dou8TnWhIvBNWfahhD40F3ZreQnwuRacYy
	 zDzxEdtMc3guimdW0Z2DgStGwIbDqfSXuPBdbT9xGk+618YPShoc+88xuXptHWmhyU
	 rilG6Nojr6VrA==
Message-ID: <sashiko-outbox-251034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/7] powerpc/mm: remove radix-specific vmemmap PMD
 overrides
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muchun Song" <songmuchun@bytedance.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Madhavan Srinivasan" <maddy@linux.ibm.com>
Cc: "Muchun Song" <muchun.song@linux.dev>, "David Hildenbrand" <david@kernel.org>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Ritesh Harjani" <ritesh.list@gmail.com>, "Aneesh
 Kumar K . V" <aneesh.kumar@linux.ibm.com>, "Pavithra Prakash" <pavrampu@linux.ibm.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, linux-mm@kvack.org, "Chris
 Down" <chris@chrisdown.name>
In-Reply-To: <20261205032627.4745-6-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261205032627.4745-6-songmuchun@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:01:11 +0000
X-Stat-Signature: dm1xa8iursbn3of7p96opdcztxgx4w5i
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 45C8E4000A
X-HE-Tag: 1796443273-862654
X-HE-Meta: U2FsdGVkX19gibOyKNjbqrbGWnNIlp5bISSi3/tO5O1kW6ZuUH++cCL4GkeEmCb+glFJ2FPvTHQBnl10Yn+K3pBQX3ybB4/dIYMpw9HcAbcleguQkNcAZkF3/sIR6eWV/hhAGf/q/w80+vwjD34nHdzv8uz9gWzmpFwAR9afgt1+bMfh+b6V2cJ+6r90vOuzelFIkFpHO9AbwbCy2AHhH0DLMtp5VkK8zEdp65MSo3l0qRu2NzYbiJwRpgslmxdIBubYYLk58qSttIo7cySmNLHsXXe04dWvUbC0mgE5AobhVBcW+/yvblt2Sgd0aVTEqv5+hmwIwUyoBYTubceds78FCIjd44y14upMTM/ndql6/Flmcyd1SAiRNRru37bxLvaWVDVXEZ6yt4dtVe5cCIZl1ksWlRvPTl/mStFP8yOnB6s3vJXKqGYua40V/4OpzqrcQZLzwqqeH2SgBXQdUyh3dHWxe6uJIKQIAW0j+z+DqRKqMHJrkX0SjwL3MoA05QYFfczFXlTBf03OO+ifsWOEwhfE3k8uWedVOSenmzrOugsfQXZqk3lWZ1BpNWk+6XLF4JSRXukqR51UBo/F7fuhdMGRPtyrsUuNY7vU2jeBuo/goL+qmATfha2RdVNs1QGKrDuF9YC5nVjPyASli1w+kwoF8DdnRQ9tsYJ3qKVXzHTqK1i8jOFRI/wtesccTP3YpKoDwja00fZ/lrQjY/88IdruuV5RhHmI3mpQZk4nBDHPOxtkbxFdZhKL6yZ1f/iKq+SfeaSoW7JbxRG/00/Esf7jQ6ZoqX7Y7ZnxhIBVJyEg2p6f7X+ID45Ddp9RWvuu9AwHcECzA1qeJ5pyBqBgoTszikZNbWig4y/ys1n+TG08Ib8RFbl7qojQUMDz32oTXB0MnYGt6sYE9gmhYU8WtXizGE5JZuRFCnlEIm/3C5XYogwX9pV9XQcieBO3Q4e8O3PLzwmFhhB5cHs
 0AtLVW7Q
 UkPCrgEmpQ0b7IH/l+upPY4HgrHgUyVri10m+7A/o6xKx6W9uzvibs6AH8/rsDZIEbw37p6UUNKdAJAK9AMy7pLuQLGgQO8W3In70fYCl8XPeKZjAod111u9xzxXOyfQQXY/Rbfrsvd7tsLox107zw4TYjzcLm8AVwPKWXmAIxxS6RjKkWgvMqThElgAWk8A6wvB/w2uSr/3af5AgLGIUjGdY9OIL21T72NP6cllVgMWM31969RBKWezFxVk99/Eik1HfOfkEKLWBdWRvZ1MQrGaFO9Yvnf0zBdNz5bvg+S1ZliC5OZFv0AolDs47P55AYEfYkhXJzWmDMtaTZoz9e3ndFzVW4Jp6u8aquyMYB6f7kgzobpXGR0ESagoywbxJhU3vfToA3zGvNRgCOKxtITqx0IaxRBpNnTqDK0MJwwa7RJsgMxKp6XycnwgI6+zsosoEI4MwV38MwtOodFMSm7ke/qwyHPXsbB6LLkgnmH8vl38pHeS7vCQzuzCYpQJotptxLKw9ymJLggz5pouvCWh+UF6MafCMecIJAWbyQacJsjIMY6oi2sCknWMMDn9dBbay392d8Dksgav/ZDbbEod5orwVvJV7/K0zxKBGK4ZdQeGmh8BKLxHDEEy5e72LTQnas9QScLSUduGwua6yvJVKvZNR8ubR/dPX4eL4/UxAw9RcFk67PZwhn9dyQevLzTI3zxmsxH1AOvVW5ssnrXIrwjK/H//cj7SlJT4sews0wvrlS49IAKKEq8Y9nVT0LtVAk+s0nMNij6tMkFUw7f2Xh74D8Yh40lKpUmtkVIqXHw/nfh3NI77OpvSZzfCga/bW/IRm/bFw9PUqeRjQMyYUYjZnWUVOhTLknGK9OLUF9qDV+pbH4TeLwN5lI4h1z7WZvXQJ2+h0FzY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] powerpc/mm: generic vmemmap_set_pmd() triggers DEBUG_VIRTUAL
  WARN_ON
--

commit a9504cd665757ddc46e5e09b6e4346110cc1bfe2
Author: Muchun Song <muchun.song@linux.dev>

powerpc/mm: remove radix-specific vmemmap PMD overrides

This commit removes the PowerPC radix-specific vmemmap_check_pmd() and
vmemmap_set_pmd() overrides in favor of the generic helpers in
mm/sparse-vmemmap.c, and drops the per-PTE ptesync in
radix__vmemmap_pte_populate().

> diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/b=
ook3s64/radix_pgtable.c
> index 63f369d296b47..f8217de00bff3 100644
> --- a/arch/powerpc/mm/book3s64/radix_pgtable.c
> +++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
> @@ -978,31 +978,6 @@ int __meminit radix__vmemmap_create_mapping(unsigned=
 long start,
[ ... ]
> -void __meminit vmemmap_set_pmd(pmd_t *pmdp, void *p, int node,
> -			       unsigned long addr, unsigned long next)
> -{
> -	pte_t entry;
> -	pte_t *ptep =3D pmdp_ptep(pmdp);
> -
> -	VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));
> -	entry =3D pfn_pte(__pa(p) >> PAGE_SHIFT, PAGE_KERNEL);
> -	set_pte_at(&init_mm, addr, ptep, entry);
> -	asm volatile("ptesync": : :"memory");
> -
> -	vmemmap_verify(ptep, node, addr, next);
> -}

[Severity: Medium]
Can removing the PowerPC vmemmap_set_pmd() override trigger a
CONFIG_DEBUG_VIRTUAL warning on every PMD vmemmap mapping during boot?

The removed override converted p with __pa(p), whereas the generic
vmemmap_set_pmd() in mm/sparse-vmemmap.c calls virt_to_phys(p).  On
PowerPC, virt_to_phys() runs WARN_ON(IS_ENABLED(CONFIG_DEBUG_VIRTUAL) &&
!virt_addr_valid(address)), and virt_addr_valid() requires pfn_valid().

During early boot in sparse_init() -> sparse_metadata_init_nid(),
__populate_section_memmap() populates vmemmap before
sparse_init_one_section() sets SECTION_HAS_MEM_MAP, so pfn_valid()
returns 0 for p.

With CONFIG_DEBUG_VIRTUAL enabled, this fires an unthrottled WARN_ON on
every PMD vmemmap mapping and panics on boot when panic_on_warn is set.
Using __pa(p) in the generic vmemmap_set_pmd(), matching
vmemmap_pte_populate(), would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032627.4745=
-1-songmuchun@bytedance.com?part=3D5

