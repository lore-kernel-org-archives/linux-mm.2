Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 698C3606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 21:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Apy98OV/
Received: by kanga.kvack.org (Postfix)
	id 6AC876B05BE; Tue,  1 Dec 2026 16:59:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 636446B0647; Tue,  1 Dec 2026 16:59:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 54BE56B05EC; Tue,  1 Dec 2026 16:59:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D64856B0647
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:59:26 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 628DB81098
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:59:26 +0000 (UTC)
X-FDA: 85496781132.07.243EBA3
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf05.hostedemail.com (Postfix) with ESMTP id 4F23A100006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:59:24 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="Apy98OV/";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf05.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796162364;
	b=d1bLcqHZXxwfdl3aGB7XUwWyROEcisJS2wRA4ODwrdPAY4c58I+Gu1FlVkpFLkwZR7d+xk
	8Et30yeO3lcCJd1J/cjuELTk3Wq66NcucwyO7WnWbucnwM9jsFm/h9jEAx62ivImbrYl8G
	tnFOjS6B+/+jDWKDw4InQzlT5ib1u7k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796162364;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=panrMafn8Cdg8SFonq9CP0iEUKfmuidHV3kDI73UxNU=;
	b=BvW8mxEScVN285eU8IM2WORZDiDHE4Vz2v+k+IHaI0gnykzfrPGsw5dkqGFUhkEARY3fV1
	ZC16+QufUJ3v6hsNvsWfA7eyMUW/B4cuqWrWaPNyCf1cGn3azgJgADBVBNjfudhsAfI1AJ
	aftrNrl+yBMM6/7skhufekpVyWG3ca4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="Apy98OV/";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf05.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3FF6A152B;
	Tue,  1 Dec 2026 13:59:20 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 727C23F632;
	Tue,  1 Dec 2026 13:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796162363; bh=fyoT/5IBRGQI5VKcqvjQ83Snu+IC6epu+eSswu8SPSI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Apy98OV/awz34IEqqtTvRnavbEKAb8UCSDvx1JUcZvAnGF8Zkhq6RNchtD6IrOnvF
	 isBkwVpwf5wSHjHtSrmvNSJa8IiyRIc/Ncq5K2ZQ9E0mzQiaUQqOz+n66FdJTiwn6C
	 oaCQ9HHUCKs4//Y6IxXs+X9K7F49o6DjxgbCi+lU=
Date: Tue, 1 Dec 2026 21:59:13 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, Yeoreum Yun <yeoreum.yun@arm.com>,
	Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>, linux-mm@kvack.org,
	kvm@vger.kernel.org, Sohil Mehta <sohil.mehta@intel.com>
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct
 map 1G page support
Message-ID: <aw9DMRzXjaJmTGQQ@e129823.arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
 <20261201-dummy_ptxp3-v4-12-9dec1da6a49a@arm.com>
 <sashiko-outbox-243896@kernel.org>
 <a47b228b-f908-4dc6-b658-c1c7864d5e3e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a47b228b-f908-4dc6-b658-c1c7864d5e3e@kernel.org>
X-Stat-Signature: sdtduj1buwwjiekybkuhcguowtzqrpex
X-Rspamd-Queue-Id: 4F23A100006
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796162364-572348
X-HE-Meta: U2FsdGVkX18lWsi2IcXOio35scEFeaORAx+/Lr/C8i+iGWfxJms2bLdUq91HQ0b9r+H7/iRc00fjlkpPRVvXfWT0DVjzM7y97S+2Una5CTzfrjrKwcBb4mGvgFO61PXjgqXX/pBWTYNLzkUL7nMmhjemdZQm/h7eE74coZHXybf0ZlF8ZLtK2FKWfyItI+autKcDNtM+qRNaKDkB9VBwLQRoC7ZUCmWovNk4BMRjn3P9cDY8mj8edN+KELTXJ8VqxQQUwF5XimukqYBtVJyeGhcnh88tHyPs0IJNUJEVFORR1mJC2tgEQCC3ZGuQi5NMp1v9fnonce8FjhcekIpjlTy0KisH5eLByhzRJKUcprUQ7ZZFbqHRQfae6/fM75RnLHYgiwIOUbyjrOLM5IlasLH5KPTRoNKqnOmYBHr2JMjXcLfxxqvurcOR4RjCUZKUsj2obLYcwjqIeovQKovZJAky1YadugBTMTF+TnVqm1BtWEaDYAwfS5S0e3R00rWsQRivbM4hszV8Ty7aeAtvITFqmlHK4YIzXd1oEJqL/8SpJQrSupPgoXcW8760TRX26VYos8a5uJvnZyktpB8wQgL3JcIx1ixvt2Eu23Iv0PADqSQQA0Cecm6pJ47PzgKgfLN4sLk1OyzqYK2BGRfZwPxLNI9l6auNDtyAwCSYtPeRI1jWAlZiGBcxJKFU1mMXCGw9X0+pj0wq9V5xXd+c9spWIlTY0MzZHgVNvfzeGB/u2LLzSHe6k4ZjvpKx0OeLC7ssBQtOFbxqgmpHxYKIZw5RWcCWaPhNNTXACVWaFTfzyg5yE7kNkxfbYpOecDujjjYsBQz/Pna4cnU3G6sC/CkL3e5nXMgW/QTDWkQdg2PUNmrpZKQGdhzBzlAw1TLmcTOBHt3or/jzTCKvl8LBXg24/YBpWEWZwwlxcY3DuTQLJ9VILXHe4XG0aQ0yqXHidtyLXtSIp0c/b8VbxLX
 g84S6H9m
 aad5hoCSuQG2bQlHXJSPDqT8i1L7nmk9Li4I6fWMcRohGiQcrAsCn65kgsBgu7/mfxfB71xgBcph2BbCdeKNSLeNKrB8o2pw2DjKwBcjhTOhGm3sIjs+H9e54nUAfGB9mcpJCzeoFxJD4G+d5vwuAEQTUnpcSvPlcZ0ni2gFn7aYA9FxrUFjMPFZd6qifGrSK94chlB+/7peYLLhUU6bmZZQVux1wEcsTWxeLaOx5BSZ4sMCf6LF8YrUCiYGlzlGnyF4kXw7BfAPvDQp8LVhZscVGUrf7yrIAYRly3wOYIZNNhNfUzDxt8BInIKh3OJCSEv2Efwwv9n+V/PyggbigZ32kfUpXSpjDEhd3lTnN+hCY2uZXV+U+mgmKgKfS5zIL7UArIj7xZ33IsRCnY6ewPmKAHp0rZ6VZROg3AmpynrpHVgimky2qb7TNf+KvmypUB6Pi6uduVWKZGaJfOU9SQ+SSRQH4Im1GJJuIDFH6dUzo7OHNd0TdbmZw9gypAY3VbMG1LaFv4a5eG6WQ0Hw3kcs5n6UkL3DZXpnq7jjwbOrZ+i9XtD8/v1tu6A0gjBfaRyKI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:52:08PM +0100, David Hildenbrand (Arm) wrote:
> On 12/1/26 18:49, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [High] x86/mm: broken >1G fallback in populate_pud() with
> >   direct_gbpages_enabled()
> > --
> > 
> > commit e848aa5278a55a110f7b37832d4d11e02e068633
> > Author: Dave Hansen <dave.hansen@linux.intel.com>
> > 
> > x86/mm: Introduce helper for checking direct map 1G page support
> > 
> > This commit introduces direct_gbpages_enabled() to check
> > CONFIG_X86_DIRECT_GBPAGES, X86_FEATURE_GBPAGES, and direct_gbpages, and
> > replaces existing direct_gbpages and feature checks with the new helper.
> > 
> > Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
> > Link: [2] https://lore.kernel.org/all/20260902-dummy_ptxp3-v3-15-5d8f5b17c25c@arm.com/
> > 
> >> diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
> >> index b1d5c5a0ffb41..f27811e6e00bd 100644
> >> --- a/arch/x86/mm/pat/set_memory.c
> >> +++ b/arch/x86/mm/pat/set_memory.c
> > 
> > [ ... ]
> > 
> >> @@ -1737,7 +1737,7 @@ static int populate_pud(struct cpa_data *cpa, unsigned long start, p4d_t *p4d,
> >>  	/*
> >>  	 * Map everything starting from the Gb boundary, possibly with 1G pages
> >>  	 */
> >> -	while (boot_cpu_has(X86_FEATURE_GBPAGES) && end - start >= PUD_SIZE) {
> >> +	while (direct_gbpages_enabled() && end - start >= PUD_SIZE) {
> >>  		set_pud(pud, pud_mkhuge(pfn_pud(cpa->pfn,
> >>  				   canon_pgprot(pud_pgprot))));
> >>  
> > 
> > [Severity: High]
> > Can this corrupt page tables in populate_pud() when direct_gbpages is 0
> > (for example with nogbpages or debug_pagealloc=on) and a mapping spans
> > more than PUD_SIZE past a 1G boundary, such as when
> > kernel_map_pages_in_pgd() populates efi_mm.pgd?
> > 
> > When direct_gbpages_enabled() returns false, the 1G loop is skipped while
> > end - start >= PUD_SIZE.  The trailing leftover block then resolves only a
> > single pud_t entry and passes the entire remaining range to
> > populate_pmd():
> > 
> > arch/x86/mm/pat/set_memory.c:populate_pud() {
> > 	...
> > 	/* Map trailing leftover */
> > 	if (start < end) {
> > 		long tmp;
> > 
> > 		pud = pud_offset(p4d, start);
> > 		if (pud_none(*pud))
> > 			if (alloc_pmd_page(pud))
> > 				return -1;
> > 
> > 		tmp = populate_pmd(cpa, start, end, cpa->numpages - cur_pages,
> > 				   pud, pgprot);
> > 	...
> > }
> > 
> > Because populate_pmd() never advances pud across PUD_SIZE boundaries,
> > pmd_offset(pud, start) wraps pmd_index(start) modulo PTRS_PER_PMD within
> > the first PUD's PMD page, overwriting earlier PMD entries and leaving
> > subsequent PUD entries unmapped.  If the wrapped range also has a sub-2M
> > tail, pmd_none(*pmd) sees the 2M leaf PMD installed earlier in that same
> > PMD table and populate_pte() writes 4K PTEs directly into the mapped
> > physical data page.
> > 
> 
> @Dave is that safe our do we need some changes?

With direct_gbpages_enabled(), specifying nogbpages can seem to expose an
issue in populate_pud().

However, this appears to be a pre-existing issue dating back to commit
d367cef0a7f0 ("x86/mm/pat: Fix boot crash when 1GB pages are not supported
by the CPU"). it seem to be able to occur on CPUs without X86_FEATURE_GBPAGES.

Might below fix above issue?

@@ -1750,14 +1750,19 @@ static int populate_pud(struct cpa_data *cpa, unsigned long start, p4d_t *p4d,
        /* Map trailing leftover */
        if (start < end) {
                long tmp;
+               unsigned long tail_end;
+               unsigned long nr_pages;

                pud = pud_offset(p4d, start);
                if (pud_none(*pud))
                        if (alloc_pmd_page(pud))
                                return -1;

-               tmp = populate_pmd(cpa, start, end, cpa->numpages - cur_pages,
-                                  pud, pgprot);
+               tail_end = min_t(unsigned long, end, start + PUD_SIZE);
+               nr_pages = min_t(unsigned long, PUD_SIZE >> PAGE_SHIFT,
+                                  cpa->numpages - cur_pages);
+
+               tmp = populate_pmd(cpa, start, tail_end, nr_pages, pud, pgprot);
                if (tmp < 0)
                        return cur_pages;

@Dave, am i missing something?
-- 
Sincerely,
Yeoreum Yun

