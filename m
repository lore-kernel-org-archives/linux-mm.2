Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC3D5606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnEVR6UV
Received: by kanga.kvack.org (Postfix)
	id 9BB926B05BC; Thu, 10 Dec 2026 22:26:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 91F456B05BF; Thu, 10 Dec 2026 22:26:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 797326B05BD; Thu, 10 Dec 2026 22:26:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3C1B26B05BC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:26:34 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8B962A6D5F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:33 +0000 (UTC)
X-FDA: 85530264666.02.3DCB4CA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id DB1CB8000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:31 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gnEVR6UV;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796959592;
	b=y5vyfMInRG9S17udK1I96X64IQZh+IPxvxBr2Aq9bz6HeAnxM6wERQ7t2v+GeeoTO3C6E6
	cbvAOe2AtENvv2A2GOkkdoRSwprUrNkWzvUepaQiNNj0jkxpJtck75FY/krzFnOelDqQVH
	KqlRFkdKxPaWXwRafCvQB/ev4BrQgDI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796959592;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cdMCUAkzk9al/qIpqQjixh70QdCxNeTqdjOmDP6mY1c=;
	b=Bk/s4l1Ik+Fhlaicqjn3mkAtgpON6YMSB4KSvhI/XyfMZXRNZrht48myKttZc2Z0DbWEEx
	K7027gMjePBti3k6+eSm64kZ21ZS32FYh+sXGGCP+myOBXJvbs8qwGl/mt9+aSLT+F6gke
	xPU9GgozgowDjS9HheJ712Gq8TbKkEY=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gnEVR6UV;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AFA746202B;
	Fri, 11 Dec 2026 03:26:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC0021F0092B;
	Fri, 11 Dec 2026 03:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959591;
	bh=cdMCUAkzk9al/qIpqQjixh70QdCxNeTqdjOmDP6mY1c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gnEVR6UV1KqaHtgRYY+a50i29/BQJwuaFvnxjAPY2owivQMXjf5SauJ4jXZLwdj9f
	 WjHWguLlPuB+x7Z0G36MusaTf3UjrH5z4D2N2lVSEpFxqRNxZhOTIG3TPtzoMtM8VH
	 c9HyBqBLWmrY3427Lnhbgp1AlG0ygSH/Q0ylSFrqEJ1qr2Jr/m5kfubCoxMViCCidP
	 8PkijArG60HYDO+Hc4XZvnDTDP2OxNtUIcV5XlKDggprSVqR/ed2WFfB5woQJND6kd
	 hWLqL6YU/0QaLjjHIOwnwn0Yu9L7O/aFUnKwhyXPftnQoy+H2AMmvVdgHlcvjQio7h
	 8ShDW1aE+TPKg==
Message-ID: <sashiko-outbox-262499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 15/18] arm64: Implement vmemmap_update_pmd using
 AF trick
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Will Deacon" <will@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Nikos Nikoleris" <nikos.nikoleris@arm.com>, "Linu
 Cherian" <linu.cherian@arm.com>, "Mark Rutland" <mark.rutland@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Ryan Roberts" <ryan.roberts@arm.com>, "Nanyong
 Sun" <sunnanyong@huawei.com>, "Yu Zhao" <yuzhao@google.com>, "Frank van der
 Linden" <fvdl@google.com>, "David Rientjes" <rientjes@google.com>, linux-mm@kvack.org
In-Reply-To: <20261210032427.1373164-16-jthoughton@google.com>
References: <20261210032427.1373164-1-jthoughton@google.com>
 <20261210032427.1373164-16-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:26:30 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: DB1CB8000C
X-Rspamd-Server: rspam03
X-Stat-Signature: tst1y9ek6azmir8eji94rhzpn63iosqa
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796959591-764409
X-HE-Meta: U2FsdGVkX19Ge+zo5PdnS3ya23VSWmdaC1+zhi7aD13qUoFe1Ov25aIaOpl+iC/NTULQxGBtOArIsubMMV7p/lhLhEhsmMY/TrKbYtXwUA9ydkE/Xlr6/iFsYob9sdmtZq8C3/X7ll1iGwJIPyf41jJxV4J0Cczmfy7fn4xJV5oLPA3oYbQzY4/97dgVL+p11IgCAS0l9uhFd90GFLPtLYAThmJjFS2SbpeL4B8NDRMvhwfeozEwlpfRKiEWpntETF3RxW9C/EudfjhzjyOJeQL5k6znWmawC6yjwmP1sb4NMdSwQQik50RIbl27dgjlkGncC8lwggpjTWTmXnECvsbpOecLUR7a1bKGX6vv/EBN1foHS2Dd9sBfZfeBCfn9BdMKuefoeRrd36VXm/sZNyqTnMo2vYO+OBE8iOiuplv90//+UIDe4bH2JH3W3p9GBxL44TQhuXnSN0doJr+kGSWsYDT7cVUjZTy7AqcA7poeHBBF8ZHjYsM8NP3VS7rj5Uk7aZx+hjmOy4m/kUt2YRZQ7bfqC/JOwX3p1KrHnTfBwRFh9R6gM3sMCGYMAuVLgzOdx/I1RqgJ7lLRnrb42rBwVFSPGvrdF+0v/blCQYlIYPva4PsbfbQx2N9pLTwychqSVq3OIjVR4GaF4AJ3RlD0C1by6q2LcKJbpZK9N94qtHB1Aa8f2qHijQQBYmMgtDysgIfSRpBPffW4TVXldK3s8N4Ww4fR1o64RVLNdHI8vcaiaHyRqvBQlHs2ZNjXWGAZFux2AhyP8hqA3Lvwtz2wSz8rxABBM4B4RYZaNk55UIaTOzmc/NIZPwCzAgoDhCX+0s1WOP7bpD8mDsYUzLr4DKJYfoEmB1i84/pzkfiOC7krhu4VgOmM8Z1fJcs1iAf/3lD/MBaJvHXPRenDyBzhLD5PNMdMgeFWP7fr/y9cItywZNIATjMPk0ivCrz1awqZ9c0KhwxRSDfg6U4
 HZlTiJRJ
 l05YSnpcYAhZS1Y3yUMZGMj1cTjaYD6cdhAld3oOlqY7akfmIjtupyoya7H3H6Lyvhuqm/76QiBoi928Gf3F993O12QvJGf9d7Owq8wfks/9Xvtmp13QhckTjbU0OsuYHARiWcy6IOlES9NpQ72HNLXNQv+GXRdKHWqSqCl8GFZV97aI5Cbcmidw+HdQ1kuTRl26QEV4EnZ3EAqn2aHDMurL8g2hc8QtAKMa7UF1jl4URI+N5CPKL061FMXgyKzTOwNnQtkkcSlMbutfXRpu1x5aGHdF6AKozU//ErChG28azA63mOjnw9LhmLJ1jbNnicwGck2c1a3hNqVyLZ6IaSv/S4VREqwV26B2QnfU4oO68TIfdwwH6Nm/ELoqap0GHMqUJofqRLlTaTOWtt/4oyorgAeZVAVmJSLBUz/6wQttk67XchNM6WjBOswPkJXQG4b/tB/Fwu2iH9cF6oH34JFIEngiG8DFT6uMeIKp/UqQJg3JN2fZl8ABSNpgHx+WC0vKZk7mhYfbBgCqY47CGwhEnVY6j6tj64GxiVZAc1VDd+8w5pDnPDuWhfCZWBmNAa6RX+M+asCmf6kWusRNE6Y892PFMDjXLRUX6wLNKlwOjAZ9FwgAoyn165zpgoVMDZHN94nrqKabCNiDuTa59J8TSeKbwCjIEUmBuBG1tfaDc5sJbdIE6UwvJ71ueXJC7zayg0Iw7H8KIztlbavdsRNMFL5JCy30l06DyrHjrpwRBGljqhktlKnPca2ehXbr0j5TBP6oG3Vkqot9a8B/Hi0usFo5JglyWjp9pQ1UKj3FfouK60FP1Z8LpVCk+ckcMHqKwZEyfm7uJdJeUyDqVeD6TnFSS6Y6BsTLorYs2DYoFjOhySwIO478Xfa23B1YiYoEPiMKEpzF5pxjwc3cfDlgf7g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: direct AF=3D0 block-to-table transition in
  vmemmap_update_pmd()
- [Low] arm64: vmemmap_update_pmd() omits barriers after
  try_cmpxchg_relaxed()
--

commit 835ecc8262110bff51e90492081774093531f7b4
Author: James Houghton <jthoughton@google.com>

arm64: Implement vmemmap_update_pmd using AF trick

This commit implements vmemmap_update_pmd() on arm64 using the hardware
Access Flag trick to replace in-use leaf vmemmap PMDs with table PMDs on
systems without BBML3, while keeping pmd_populate_kernel() when BBML3 is
supported.

> diff --git a/arch/arm64/include/asm/pgalloc.h b/arch/arm64/include/asm/pg=
alloc.h
> index 421e07545cfd0..54a68f7bdb535 100644
> --- a/arch/arm64/include/asm/pgalloc.h
> +++ b/arch/arm64/include/asm/pgalloc.h
> @@ -125,9 +125,61 @@ pmd_populate(struct mm_struct *mm, pmd_t *pmdp, pgta=
ble_t ptep)
>  static inline int vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp,
>  				     pte_t *pgtable)
>  {

[ ... ]

> +	if (system_supports_bbml3()) {
> +		/*
> +		 * BBML3 allows block->table transitions if the PTEs underneath
> +		 * do not conflict with existing, potentially cached
> +		 * translations.
> +		 */
> +		pmd_populate_kernel(&init_mm, pmdp, pgtable);
> +		return 0;
> +	}

[ ... ]

> +		if (pmd_young(old_pmd)) {
> +			/* __ptep_clear_young() returns the overwritten PTE */
> +			old_pmd =3D pte_pmd(pte_mkold(__ptep_clear_young((pte_t *)pmdp)));
> +
> +			/*
> +			 * A non-contiguous block entry is cached as a single
> +			 * TLB entry, and invalidating any address it maps
> +			 * removes it (see unmap_hotplug_pmd_range()). Flushing
> +			 * the whole PMD_SIZE range is unnecessary and may
> +			 * escalate to flush_tlb_all().
> +			 */
> +			flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
> +		}

[Severity: Low]
As reported by Catalin Marinas on v1 [1], this rests on an unconfirmed
arm64 architecture detail: can a CPU walk cache or TLB retain state from
a valid leaf block PMD with AF=3D0, or are TLBI and Break-Before-Make still
required before replacing it with a table descriptor without BBML3?

If so, skipping flush_tlb_kernel_range() when pmd_young(old_pmd) is false,
or directly overwriting the valid AF=3D0 block PMD with new_pmd, leaves
stale walk-cache or TLB state active alongside the new table entry and
can confuse the walk cache or cause a TLB conflict abort.

> +	/*
> +	 * Translations without AF cannot be cached, so we can replace
> +	 * them without BBM.
> +	 */
> +	} while (!try_cmpxchg_relaxed(&pmd_val(*pmdp), &pmd_val(old_pmd),
> +				      pmd_val(new_pmd)) &&
> +		 ++attempts < max_attempts);
> +
> +	return attempts =3D=3D max_attempts ? -EAGAIN : 0;
>  }

[Severity: Low]
This rests on an unconfirmed arm64 architecture detail: without BBML3,
does replacing a valid AF=3D0 leaf block kernel PMD with a valid AF=3D1 tab=
le
PMD via try_cmpxchg_relaxed() require a trailing dsb(ishst) or isb()
before subsequent accesses to the mapped range?

Unlike pmd_populate_kernel() -> set_pmd() -> queue_pte_barriers(), this
branch emits no barriers.  Under hugetlb_vmemmap_optimize_folios() ->
vmemmap_split_pmd() with VMEMMAP_DEFER_TLB_FLUSH and NULL remap_pte, no
dsb(ishst) or isb() runs until the trailing flush_tlb_all().

If a barrier is required, a page-table walker observing the stale AF=3D0
block PMD before flush_tlb_all() could fault or cache a conflicting block
TLB entry.  Calling queue_pte_barriers() after a successful
try_cmpxchg_relaxed() would match set_pmd().

[1] https://lore.kernel.org/r/aoSJcAFMNJ1nPl2H@arm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032427.1373=
164-1-jthoughton@google.com?part=3D15

