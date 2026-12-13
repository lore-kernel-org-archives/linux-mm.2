Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D34AC606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 09:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yo7zHwZS
Received: by kanga.kvack.org (Postfix)
	id 9D6886B00EF; Sun, 13 Dec 2026 04:46:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 987486B05B6; Sun, 13 Dec 2026 04:46:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8766E6B05BA; Sun, 13 Dec 2026 04:46:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5485F6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:46:17 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C19DC120759
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:46:16 +0000 (UTC)
X-FDA: 85538479152.27.0A8C8B3
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	by imf02.hostedemail.com (Postfix) with ESMTP id 13BD28000F
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:46:14 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yo7zHwZS;
	spf=pass (imf02.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.179 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797155175;
	b=xMH6hHQYzI24DWl87YEtGWUtk/jXOchwgWYaa+OAUbxf5aQ8b7Rwwxvy2PT1MNldh2oMOS
	SBRqAtNfTbY1rKZhcdO6xQahIBXw28HPweAd9QZEV+RuwddWaZccDNNMAj5QJ0Qr6I5pY1
	rvlkzEgJFiT1e1pRsR/ll6gppGltSZA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797155175;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=7v0QbBTY8aKDAyVd87XX1D5lPtIYbhLv5EerlbDBkCU=;
	b=f1uufBd9WtxTHVGMXeqwACkPWYCf714FK6kapUnfyxVlyhHzHknTxYPdgbyAHkcIcVWitA
	7ShOBKQ9quwJ28IriFapIm205b0HoPFPyGIYZuK7waU+DnEz29GT3UcG3+c+B91WiwYpNS
	q714wQfPPR9+VR4VjLBxATFrPJddedA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yo7zHwZS;
	spf=pass (imf02.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.179 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso2495441eec.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 01:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797155174; x=1797759974; darn=kvack.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7v0QbBTY8aKDAyVd87XX1D5lPtIYbhLv5EerlbDBkCU=;
        b=yo7zHwZSutY1yiCLnDT2TXrIP9fPujKlofl2GfvJHWagPRhUSgwdYG33b6+pNXzOqC
         +7ls/kGmTWOXPGpQgrQ/ppMHBUrXlJ4HR7HQpqYIylhV+9H/DQaAT30oZheper+jO/Z0
         R52DScWmIcfsLQIsen1cgDMtvJF9lVy0dD4TaYg7uqxeMnPw0da0DWWu6LbcYLmLmkW+
         IKRCiIUaiYl1yQ6khLB3LjXHqislpyyJD3ZUc7lcxTvvUvQidzUklncXJMIU1PqpMDGU
         DRPdf7UUKLyYOt6jyNob0zVcz44Uun3o3hs7MSjjOg6npVHzLvPRgnJvM82o7iuKAUIm
         aIPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155174; x=1797759974;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7v0QbBTY8aKDAyVd87XX1D5lPtIYbhLv5EerlbDBkCU=;
        b=tBLbR0HdpAfB1/6UiV4Rq7eB1lK7ONEixO/D60wUrcmeAx+YQBnFDXZIefFLdwLQ14
         xToY1agn6vC/OjXsIt1ZKVn06VMK6YawtqLMFz9XScDOOokVhrvrTcnM8DIH4fCgnqFo
         b3nW2EAdgJW+LtXjx+ELC0QszgwPNy5fPflhOdw5y+8oP+oHS1hQBlVKUvSotdS+8Bhp
         XXtn02xIdlz08eXRATZl6RdOKOhMFHRfIU0P4KZiVGBkPUMQfSjMstXZEg80ZBlV8bJF
         wKL26Ymevwsz46oWykVjAz7csAs2sMyDMxMcJFxAST6dsP0g78M1oiSKwYCcqlEtBf/Z
         4KyQ==
X-Forwarded-Encrypted: i=1; AL+hErHGD3G9scIDt8blpUJsnPlFh7cJxsCPV5R+Jsc7cGpEsinwWgHdHY8l4GWkzyQrgj+ebrhKjXxiWA==@kvack.org
X-Gm-Message-State: APuU4Z8lElKIkUFlvZL2LFpQKP6cVFwiD4kCYS61yiwP0ugU8KMTpCnp
	UXITDd/igyY0k65aVPrgkD9eV/6LHHpcKsHWmp/2XdvrshFEEOI89XW4
X-Gm-Gg: AZFdTZexYagV+hF+9a51W5fvADune55GPbeoTlNCXARe9pFESN7PV0cvEbdV3/yIM/8
	tba9xtuSJrMSLE1MCaKzHpjgwvkq9EZTHMhWTHPOhysXn9tnGZ+fkp9UaC7rXRx1yIjwr5mgvxV
	DORhajl4B/RxGS03nwF5NjRjy6HvZYOqKuNZ5p79EtMxFWHenfaslTjvEFA6zKrG5cZ5O+HRG4/
	x6izA1nwy56EdwOPZsfkDhgnAR+2YJMq5ID9wA2HbAfwOM0Rw2yAecIjhU9hUnqu5MRqjL+dm+B
	qeSmS22BB2d9PiajSp3F/TDbbsq88Lcbt0+8SdQLCKeLAhixPC5usbXKgvgZhvAOAl30xkwrHvd
	eAjqloRIYFPcyt5ACcSxzeFeFDj8dN268gmGN2iw0NdJFVR528DtIBCXfb3Zn4n5B44XfS1ihI+
	Fz1A7lgjV0usvlMNjk8GQ99B8pK7HbIUwY+zbzkG9AP3oOvv3W0XXYMK+BwFnDtkUlEo7XP8WtU
	Lwnt3CIneO38d4QQ8A6J625J144Z0zcshqBaKlLboAvwxkXh+9zaTN4g5+AVBA2Ix8fhkL4zCP1
	kVxZx+XZNN34Hk8kRe4Z/28SByo=
X-Received: by 2002:a05:7300:6da0:b0:389:abd8:9f74 with SMTP id 5a478bee46e88-389fc946b20mr4197185eec.21.1797155173575;
        Sun, 13 Dec 2026 01:46:13 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm18322095eec.26.2026.12.13.01.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:46:12 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <muchun.song@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Chris Down <chris@chrisdown.name>, Alison Schofield <alison.schofield@intel.com>
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
In-Reply-To: <qzfluc4f.ritesh.list@gmail.com>
Date: Sun, 13 Dec 2026 13:54:21 +0530
Message-ID: <pkv5twp6.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org> <5wx1v9aj.ritesh.list@gmail.com> <1E705344-0E1D-41C5-8A95-6D7A658C1959@linux.dev> <qzfluc4f.ritesh.list@gmail.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 13BD28000F
X-Rspam-User:
X-Stat-Signature: 4psxt7zj99kiq1oz1gzmaacdd5di5rwa
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797155174-934819
X-HE-Meta: U2FsdGVkX18aJ+CsbEcuJyLy4lBxLLDg0WatU/cPGE3e9KPqJoJEkHAVKo2ixbSo0Bc3t2Kv8KfqMehEdUvFw0mRpn7nkIUwpESq2BxerSdruboO2Ep7OoUCGHPvotzhdiY3M4Zd+Mz2KlmbCOQQp3JxpatOL1YJQbjmDEcHpbZHJRQ1oQJkHdgdxOoteYRe/jLG3bYlRV/0M97kTk5dTF1S2NoPjVOACP9X80Lsz+XO/fzTtsh7RcD2Dlip2cwp2D2YGbMmiisehzyckE877DZ3aN8EAhRpXt6TpUB+J4sISgfNnd9Lflsgq9cy0xsRxQFhbtENQuy81mWjkF0IXEv9p4NIa0+3XDPY4d2N/2MpcT+6AtFOgV3TnjKWM+pihMy8v0Hv67vlRw9icJZ5NfB2NMpEFUoV+suDOQuJWvpje66zZSloMq90WdQ71CGZrJFXYOviP2773CTiRckhDj9eoY6pk5h4mHrVVIRpwMD4b3I9sDD/P0RKEBr+D0TjtNf1FYEUG6Rp8EMZCO+/C5L3JXVj3GTxQIcW/x6wZu/H3DTf5Z42rIIpVjR2QH1o5liyapTkq61FSGW3vDgtVSi4Q6WCOsqYkxgq9I2qyqBKAstxjyjrxCbV7HkjMRIr6WEEOHVuW4gJqwJE23ZZIPz/3FfGDWQLJvCpy8gHxC0+4VSXMmrR1Gjk9+X7I0+qqqV2gJt0dSmSI6KTaUnCzo+AFhOTFY+2wywaYyywkNm9jgxv4DN1sUbMzEPuuOKja732BQgiPpzDqBzcaK1QWOsPlpQEQsPJMJWfuJswaq4kICuRVgp7mQkU8FXHWldk696TbVJwNErbcQqSO85huqjfSJ+JGFDezE4NpxtVZuauPv7TG5ntBbAgvg9QR+VGjBvZJR0DXbxlp1RBrYyWWNAHiO6Lln1WqFPvarg2IxPT/80BWixITXFpm69jy/qDOUSjJwdLVzLgRbiK6PS
 VcPe3slf
 n03v6JNJ6JdLWE0ffhQvSdp1ZOEWbNAjtuul/45s879Bpff9bxa20TqlRiGT5PIzhi6j9b64MHvB+8TzM8Y0E0ya2WAMmla3FdfIjzQLRfTAWmX3jrzmWYFjPYxmUIae4SdIL6iPdjW9+lrMZHAGvQ3dbO+4Kej6/jNe0es8vTlrT6VfsNyXp5VpY6WwJFVZKSRElg4dcd1IuVjFWt/wuzmUMeUm3GJ8I6tqPpWznjxo6/AvUvLG15MfOJKZ151u1g84PwU+tb9SOkxKJTXGDOrr8zhNT48q2+NPNUiobUSjfZsZlFh5CDbmzGbWh3UeqFIrfNHnGcxT2T8sNQCE+0maUHazn2ieFMvuWbuKJ2GHIevSvmQc9SBIWpHtE7dqmBuXA9sPkVX1zre4Mqu7L30gaTRch3Y3WJz6MyMx0Mm60b4t8lBL8guq4qi/bOyoJuuQ148GZtMtK2STCHrJQ9jxftasW1zvt0bpBHNvBXyOaE5gBg419FS8MUnBTHoDJ9WmOssmv7GdEE7rF3Mmc7ohj2It+BO53InC7m6NBwRgW8FtGD3Q1MjACYV8p5J9iAcE5WdJvYqxrsu4giXMh9OH7cHfWtBhsH/07AGFQ4ZLenAZm2GjyNvdCiQ+t/44LPr6J30NhnNG1hBsC/IfgFJ5GJRFsTdvyIUf0t7z4m7K6N2TOy8TH4aVoDIHn3/rYbRaurO2mWenlaXw3gfXnfFrgFNNvDg52Gh466DT5/qXj7EitNRtx4D9sdQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Ritesh Harjani (IBM) <ritesh.list@gmail.com> writes:

>
> BTW, the only remaining part as I see of this series on powerpc is, to
> find an appropriate backport fix for patch-6 for <=7.3 kernels.
>
> I am working on that backportable fix as we discussed.

Hi Muchun,

If this looks to you - I will share an official patch for the same for
only stable kernels to pick this up. Could you please take a look?



[PATCH 7.3] powerpc/64s/radix: don't optimise vmemmap that is already mapped by a PMD leaf

This is a stable-only fix. The same problem is fixed in upstream by

  commit e8845fa4230f ("powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs")

which cannot be backported because it clears the per-section compound
order and that only exists since the section based vmemmap optimisation
rework in 7.4. This patch gets the same result without that state.

On radix one vmemmap PMD leaf holds the struct pages for 2G of memory
with 64K base pagesize i.e.

vmemmap entry  vmemmap size  struct pages  memory described  sections
-------------  ------------  ------------  ----------------  --------
1 PTE          64 KiB        1024          64 MiB            4
1 PMD leaf     2 MiB         32768         2 GiB             128

This means say for a RAM of size 0-3G, a pmd leaf would cover memory
range for 2G-4G, even though there is nothing yet in the region from
3G-4G. So, when when a 1G aligned device DAX namespace is added in such
a range, the populate step and the later struct page initialisation step
both assume its vmemmap is optimised, because that decision only looks
at the altmap and the compound page size. Populate finds the leaf, skips
it and reports success, so the head/tail layout is never built. The
initialisation step then sets up only the first few struct pages of each
compound page and leaves the rest of the tail struct pages untouched.

With CONFIG_DEBUG_VM those struct pages still hold the poison pattern
and the namespace probe crashes in the pageblock initialisation. For
e.g. this is reproducible even on v7.3 kernels with -m 3G:

[   14.180930][    T1] radix-mmu: Mapped 0x00000000c0000000-0x00000001c0000000 with 2.00 MiB pages
[   14.203965][    T1] BUG: Kernel NULL pointer dereference on read at 0x00001580
[   14.204530][    T1] Faulting instruction address: 0xc00000000069266c
cpu 0x3: Vector: 300 (Data Access) at [c0000000077b6ae0]
    pc: c00000000069266c: __set_pfnblock_flags_mask.constprop.0+0x34/0x180
    lr: c00000000060f44c: pageblock_migratetype_init_range.constprop.0+0xc8/0x128
    sp: c0000000077b6d80
   msr: 8000000002009033
   dar: 1580
 dsisr: 80000
  current = 0xc00000000777cc00
  paca    = 0xc0000000bfffcb00   irqmask: 0x03   irq_happened: 0x09
    pid   = 1, comm = swapper/0
Linux version 7.3.0 (powerpc64le-linux-gnu-gcc (Debian 12.2.0-14) 12.2.0, GNU ld (GNU Binutils for Debian) 2.40) #144 SMP PREEMPT Sun Dec 13 11:41:12 IST 2026
enter ? for help
 pageblock_migratetype_init_range.constprop.0+0xc8/0x128
 pageblock_migratetype_init_range.constprop.0+0xec/0x128 (unreliable)
 memmap_init_zone_device+0x220/0x31c
 memremap_pages+0x434/0x9f4
 devm_memremap_pages+0x3c/0xa4
 dev_dax_probe+0x264/0x3d0
 dax_bus_probe+0xcc/0x13c
<...>

Upstream fixes this by clearing a per-section compound order when a leaf
is reused and the initialization step read this later. Older kernels
have no such per-section state, so the upstream fix cannot be backported
as is.

Since both steps (populate and page initialization) already ask the same
"can this be optimised?" question by calling vmemmap_can_optimize(), so
make that helper take the pfn range and let powerpc answer it from the
page table i.e. if a PMD leaf already maps the vmemmap of the compound
pages in the range, do not optimise.
With that, both steps get the same answer for the same range. Under
a leaf, populate takes the ordinary path and reuses the leaf as for any
other section and for page initialisation, seeing the range as not
optimised, it also initialises every struct page of the compound page.

Fixes: f2b79c0d7968 ("powerpc/book3s64/radix: add support for vmemmap optimization for radix")
Cc: stable@vger.kernel.org # 6.6+
Reported-by: Pavithra <pavrampu@linux.ibm.com>
Closes: https://lore.kernel.org/r/97f85592bb78a273be8519e6897e7f9b9bd31469.1793070429.git.ritesh.list@gmail.com
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

diff --git a/arch/powerpc/include/asm/book3s/64/radix.h b/arch/powerpc/include/asm/book3s/64/radix.h
index da954e779744..669e88bc4f67 100644
--- a/arch/powerpc/include/asm/book3s/64/radix.h
+++ b/arch/powerpc/include/asm/book3s/64/radix.h
@@ -354,7 +354,8 @@ int radix__remove_section_mapping(unsigned long start, unsigned long end);
 
 #ifdef CONFIG_ARCH_WANT_OPTIMIZE_DAX_VMEMMAP
 #define vmemmap_can_optimize vmemmap_can_optimize
-bool vmemmap_can_optimize(struct vmem_altmap *altmap, struct dev_pagemap *pgmap);
+bool vmemmap_can_optimize(struct vmem_altmap *altmap, struct dev_pagemap *pgmap,
+			  unsigned long pfn, unsigned long nr_pages);
 #endif
 
 #define vmemmap_populate_compound_pages vmemmap_populate_compound_pages
diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
index bea62546a8c7..84d99825cd2d 100644
--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -978,13 +978,51 @@ int __meminit radix__vmemmap_create_mapping(unsigned long start,
 }
 
 #ifdef CONFIG_ARCH_WANT_OPTIMIZE_DAX_VMEMMAP
-bool vmemmap_can_optimize(struct vmem_altmap *altmap, struct dev_pagemap *pgmap)
+/*
+ * Without an altmap, radix__vmemmap_populate() backs the vmemmap with PMD
+ * leaves. A leaf holds the struct pages of many sections and stays until the
+ * last of them is removed. Return true if one maps any part of [start, end).
+ */
+static bool vmemmap_has_pmd_leaf(unsigned long start, unsigned long end)
 {
-	if (radix_enabled())
-		return __vmemmap_can_optimize(altmap, pgmap);
+	unsigned long addr, next;
+	p4d_t *p4d;
+	pud_t *pud;
 
+	for (addr = start; addr < end; addr = next) {
+		next = pmd_addr_end(addr, end);
+
+		p4d = p4d_offset(pgd_offset_k(addr), addr);
+		if (p4d_none(READ_ONCE(*p4d)))
+			continue;
+		pud = pud_offset(p4d, addr);
+		if (pud_none(READ_ONCE(*pud)))
+			continue;
+		if (pmd_leaf(READ_ONCE(*pmd_offset(pud, addr))))
+			return true;
+	}
 	return false;
 }
+
+bool vmemmap_can_optimize(struct vmem_altmap *altmap, struct dev_pagemap *pgmap,
+			  unsigned long pfn, unsigned long nr_pages)
+{
+	unsigned long nr, start, end;
+
+	if (!radix_enabled() || !__vmemmap_can_optimize(altmap, pgmap))
+		return false;
+
+	/*
+	 * check whole compoung pages so that populate
+	 * (__populate_section_memmap) and memmap init (compound_nr_pages())
+	 * agrees.
+	 */
+	nr = pgmap_vmemmap_nr(pgmap);
+	start = (unsigned long)pfn_to_page(ALIGN_DOWN(pfn, nr));
+	end = (unsigned long)pfn_to_page(ALIGN(pfn + nr_pages, nr));
+
+	return !vmemmap_has_pmd_leaf(start, end);
+}
 #endif
 
 int __meminit vmemmap_check_pmd(pmd_t *pmdp, int node,
@@ -1341,11 +1379,9 @@ int __meminit vmemmap_populate_compound_pages(unsigned long start_pfn,
 		if (!pmd)
 			return -ENOMEM;
 
-		if (pmd_leaf(READ_ONCE(*pmd))) {
-			/* existing huge mapping. Skip the range */
-			next = pmd_addr_end(addr, end);
-			continue;
-		}
+		/* vmemmap_can_optimize() refuses a range mapped by a leaf */
+		if (WARN_ON_ONCE(pmd_leaf(READ_ONCE(*pmd))))
+			return -EEXIST;
 		pte = vmemmap_pte_alloc(pmd, node, addr);
 		if (!pte)
 			return -ENOMEM;
diff --git a/include/linux/mm.h b/include/linux/mm.h
index dd09c438fa23..e8ef568cb078 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -5216,15 +5216,25 @@ static inline bool __vmemmap_can_optimize(struct vmem_altmap *altmap,
 	return !altmap && (nr_vmemmap_pages > VMEMMAP_RESERVE_NR);
 }
 /*
- * If we don't have an architecture override, use the generic rule
+ * If we don't have an architecture override, use the generic rule. An
+ * architecture can also refuse the optimization for the struct pages of
+ * [pfn, pfn + nr_pages), e.g. when their vmemmap is already mapped.
  */
 #ifndef vmemmap_can_optimize
-#define vmemmap_can_optimize __vmemmap_can_optimize
+static inline bool vmemmap_can_optimize(struct vmem_altmap *altmap,
+					struct dev_pagemap *pgmap,
+					unsigned long pfn,
+					unsigned long nr_pages)
+{
+	return __vmemmap_can_optimize(altmap, pgmap);
+}
 #endif
 
 #else
 static inline bool vmemmap_can_optimize(struct vmem_altmap *altmap,
-					   struct dev_pagemap *pgmap)
+					struct dev_pagemap *pgmap,
+					unsigned long pfn,
+					unsigned long nr_pages)
 {
 	return false;
 }
diff --git a/mm/mm_init.c b/mm/mm_init.c
index 1533aebafb68..5f5f97a39df0 100644
--- a/mm/mm_init.c
+++ b/mm/mm_init.c
@@ -1039,7 +1039,7 @@ static inline unsigned long compound_nr_pages(unsigned long pfn,
 	 * See section_activate().
 	 */
 	if (early_section(__pfn_to_section(pfn)) ||
-	    !vmemmap_can_optimize(altmap, pgmap))
+	    !vmemmap_can_optimize(altmap, pgmap, pfn, pgmap_vmemmap_nr(pgmap)))
 		return pgmap_vmemmap_nr(pgmap);
 
 	return VMEMMAP_RESERVE_NR * (PAGE_SIZE / sizeof(struct page));
diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 5a2469fb1838..c234600b4179 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -558,7 +558,7 @@ struct page * __meminit __populate_section_memmap(unsigned long pfn,
 		!IS_ALIGNED(nr_pages, PAGES_PER_SUBSECTION)))
 		return NULL;
 
-	if (vmemmap_can_optimize(altmap, pgmap))
+	if (vmemmap_can_optimize(altmap, pgmap, pfn, nr_pages))
 		r = vmemmap_populate_compound_pages(pfn, start, end, nid, pgmap);
 	else
 		r = vmemmap_populate(start, end, nid, altmap);
@@ -663,7 +663,7 @@ static int __meminit section_nr_vmemmap_pages(unsigned long pfn, unsigned long n
 	VM_WARN_ON_ONCE(!IS_ALIGNED(pfn | nr_pages, PAGES_PER_SUBSECTION));
 	VM_WARN_ON_ONCE(nr_pages > PAGES_PER_SECTION);
 
-	if (!vmemmap_can_optimize(altmap, pgmap))
+	if (!vmemmap_can_optimize(altmap, pgmap, pfn, nr_pages))
 		return DIV_ROUND_UP(nr_pages * sizeof(struct page), PAGE_SIZE);
 
 	if (order < PFN_SECTION_SHIFT) {

