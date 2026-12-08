Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B86C2606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axap/2x/
Received: by kanga.kvack.org (Postfix)
	id CB0706B05B2; Tue,  8 Dec 2026 16:39:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C39796B05B7; Tue,  8 Dec 2026 16:39:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B28576B05BE; Tue,  8 Dec 2026 16:39:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7FF196B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:39:49 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0F1D14021F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:39:43 +0000 (UTC)
X-FDA: 85522133046.24.FEF1186
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 5638420007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:39:41 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="axap/2x/";
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796765981;
	b=GlSNzdpT72O202sDFGJBMuwiya0bYvh6N+hfPXnshG7PivpwKANv3lJ8Fx6ypY9X7+T+k/
	yBgIUkFLYIr4q6pNtmciqED8PPaOK5xpyZi699nfzWQWrV3k8WE+9oemaZd0YGm/GoLlxI
	emFEtQ2fYxVKXjms+QorHn8NN7dFQBg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796765981;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L38MJzE86zw8NXWl01YynycfOTOmDkuIEirueb5VOpE=;
	b=x+hwyHIwPYDU/hwoLh5ZZAw7kzZmJeOnLLp4j6xU7sX2NPi2wQf0HrI08dxZC92M9Soq/Y
	z8ps9modVlXjk8KO/mTxU1zuVs24Nefoj5B1iVa5bKI91dUwjrcw4TdH6IBS+sdHZeb5rf
	Bn3C2SPAcAdpxEp4qFIgLfaGtdhWeqk=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="axap/2x/";
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AFA14401C1;
	Tue,  8 Dec 2026 21:39:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAAD81F0092B;
	Tue,  8 Dec 2026 21:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765980;
	bh=L38MJzE86zw8NXWl01YynycfOTOmDkuIEirueb5VOpE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=axap/2x/zCPT3WvalBZ6HEwMeEZJZ9p9eqP+dmcxMBrCga6dnoHnW7CQTnSHBarEn
	 CG9B8GK8dGwpyBOonCy0HzcrbfWBrIUerGC5q/enWfhta2psflNTli5OGgKT0ok6kr
	 2v6zPNfR6g6BjoqrobEmah7RFZVqGjtVCnHxw6mtxQe/tn47kdrJrTmW/8oUjiP7Z0
	 LZjwoKPTgGm1mThdZaYUU3sDBq5QGSeHhTkZwyvRf5rpErA524Bh5wgt6MoLedAq2R
	 TTcCUqgRgDCbHo+oQF4rrUR61qn4TkQgLjFT+qqDcCLpSjbTSHCWh/KjXWdAwNLKLT
	 W4c6BWZr7GIGw==
Message-ID: <sashiko-outbox-257536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/10] mm/huge_memory: add a helper to invalidate a
 PMD and sync with GUP-fast
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zi Yan" <ziy@nvidia.com>, "David Hildenbrand" <david@kernel.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Rik van Riel" <riel@surriel.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Jann Horn" <jannh@google.com>, "Kyle
 Zeng" <kylebot@openai.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-10-1f2bc85c5583@nvidia.com>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
 <20261207-anon_vma_uaf_fix-v3-10-1f2bc85c5583@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:39:39 +0000
X-Stat-Signature: 8b8ifshx9ofac96d1xz5ain6ofrgbxye
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5638420007
X-Rspamd-Server: rspam01
X-HE-Tag: 1796765981-368500
X-HE-Meta: U2FsdGVkX1/7XQ5MIoxMjUa50rOpVtZw2g8xUvFjRCc34Sp0XE9rQWkUuAQzMS/AB+uZmUTKDNa6xUcxRpQ196/ZAPpMGiVAYxKQs/L9xcQH4fnYvJXCxNA0pCEDyNOBFTM2nE8c//NTCB2W5WO0wPC9bbKW9azzMmJ98rwYNJ0BHV7eQGFG6wjl7Eax6G9r0Szn/p7jVnT9cXX9F9Gr9LdsowgYurOgjmsV5uoggxMHjylaMBrMEs7mhn+ipjqWi4oQK+NNhGdKCSFEfCwGXIiO0sURF6xfaD03f4pDphGINlhRTMIYBwcgCrn2NxS1++XrwNYmVGrNv6vm1tjZfMtbs2q3AsBijUPEsXdcKXmmnDq8i2Q5jQd8QmeA0hTcD2q2E14BS1jxD2wEX3WxDYDZL+7ke1RGY9zwftHqpPSVGxIehCoiZj48pqsdplQy9+bNQhw5TcvVjKN+aeo2xGX/4Oa1ZjLtKkZ/NV7RguVWi1UUOPJV6f61kYKkCTkRPdt4hXdQXWmm+MM03NZ7jCnfdSpozKTa9uxV49wJaVfC13luGHQOgpctMxDQXmbun1YqWxELgoeVpUd9/PN+t+74dwparFXVGHD9mM2Vcemldy93ypOuBRNX94abt9btT/H2wskI3nIid8ymDMVAYBUokQtpE9wbZ9c7yPdlur1GZ//Cep9IWFxaAcwh0lA1X1wHdIymQ7fnofqPc+3NFJVAnfivMaR22GCBs1QE1OZy28XmgQh3nu3fY/gelwO2TV63ITpBw2BVw8hm4jXDBS7NDjHfkjFjvhGqibHw5Ohh4UtGDH9DGb6uvxBDGt3QkjpNrXPtBohXhU61Kj4nWKs9Pd9zaGvGCfoKTvfJOFYVzm5KCK9V8T0mJTQtTJxB+b9nrpyPMjxdG7XKwrSiaDUB0fCZ9L1raFGsFpzSb5Ml8AqBE72jOFGZl3SxVpUK0q9SeQhTuSh1ZYtPX/X
 4U4dBqvN
 +xuj8ccWETTVZU7Axr/IsA+zzIemHZuYVkHiod36MKZQXvdAvg1buRpu5vdBGah4Yd92G3nsEy+a0aYjfqEM6BMu+DyBxTrMYoyXzqJZkXhyD00btyKF9VnyPZ+l3sD2JGudjVJ4QthaWVSulfpkIHSFLSKb/xWlB+je8dcCmzloV2kL4sNroSZvnjBG0rAjPbLiXyzAH1RkXZmjvgaqUImjBa7WUeMes+XpPOBtl8vc5G3FitqgEpPZyAaAgvUs3qwuni7G/I6QDOeQ0k9JOwjKmCf0FwUs50Skz82gD0D3xPIabbSjmWIwf9TEBoS9Jb2eG6kGekflWrRDaldpFEsP+sI/mu1kWe1t+liuK9aXTwkAQyOuTwvXtavAzGvB2yHl8z2BeY62Dn/r5hDXBRSEdXMlesz9Pi4PMcXBqiyDK4iJHYDNy7Q9LIuU7VHnmpoMfQlDJv8HqEji6lHS1du7hZfFP1x8CBPG3N+O/gWT9BLPqvFMkcz4luazKEJ5XW3M4tAkJc7JMdkle4QPT8giJnhNoJpz84qLAeqFN9k9g19mlouo5nHUvnpC1UsLG8xJxkVjcNL8A/4ww4zOxVAMrbqSElCttpcv342BVNkv1DoxIKT0fPOFkZaSec9dujGDW43i1kPYuogrIa/5o9WS0C0tf/l0qEo41ADOSwbj+bIEkibQxo8c7ZqdZ7SHdhfzjnO+auTLUt8wAjsMjyB3TrvcoyJksYviV2TMAA5JD1uaKD0ObDRDcj5bV4/FL1VdF3+3GmTj5+7aXqt/VC/A/E3ytC9JfkLyPCIK+glhS3hXDdqOGU38b6aAQB/HGZQEf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm/mips: pmdp_invalidate_sync_gup_fast() broken on 32-bit MIPS
--

commit a8c4bd59aa51ec2dc4b410b23d7104c6121111d4
Author: Zi Yan <ziy@nvidia.com>

mm/huge_memory: add a helper to invalidate a PMD and sync with GUP-fast

This commit extracts the pmdp_invalidate() and smp_mb() sequence used by
move_pages_huge_pmd() and __discard_anon_folio_pmd_locked() into a shared
pmdp_invalidate_sync_gup_fast() helper.

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index da406bc8c40ed..dc82f051473c1 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -2907,6 +2907,26 @@ int change_huge_pud(struct mmu_gather *tlb, struct=
 vm_area_struct *vma,
>  }
>  #endif
> =20
> +/*
> + * Invalidate a PMD before the caller reads the folio refcount or pincou=
nt, so
> + * that either a concurrent GUP-fast sees the invalidated PMD and backs =
off, or
> + * the caller sees the reference GUP-fast took.
> + */
> +static pmd_t pmdp_invalidate_sync_gup_fast(struct vm_area_struct *vma,
> +		unsigned long addr, pmd_t *pmdp)
> +{
> +	pmd_t old_pmd =3D pmdp_invalidate(vma, addr, pmdp);
> +
> +	/*
> +	 * Syncing against concurrent GUP-fast, paired with
> +	 * try_grab_folio_fast():
> +	 * - invalidate PMD; barrier; read refcount/pincount
> +	 * - inc refcount/pincount; barrier; read PMD
> +	 */
> +	smp_mb();
> +	return old_pmd;
> +}

[Severity: High]
Does pmdp_invalidate_sync_gup_fast() make GUP-fast back off on 32-bit SMP
MIPS?

On MIPS, pmd_mkinvalid() clears _PAGE_PRESENT, _PAGE_VALID, and _PAGE_DIRTY
while leaving _PAGE_HUGE and _PAGE_WRITE set.  Unlike 64-bit MIPS, 32-bit
MIPS ignores _PAGE_PRESENT for huge PMDs in pmd_present():

arch/mips/include/asm/pgtable-32.h:pmd_present() {
	return pmd_val(pmd) !=3D (unsigned long) invalid_pte_table;
}

Because MIPS uses the generic pmd_access_permitted(), an invalidated huge
PMD still passes pmd_present(), pmd_leaf(), and pmd_access_permitted() in
gup_fast_pmd_leaf() on 32-bit SMP MIPS configurations without dcache aliases
(where THP and GUP-fast are both active):

CPU0 (UFFDIO_MOVE)                CPU1 (GUP-fast FOLL_PIN)
move_pages_huge_pmd()
  pmdp_invalidate_sync_gup_fast()
    pmdp_invalidate()
    smp_mb()
  folio_maybe_dma_pinned() -> 0
                                  gup_fast_pmd_leaf()
                                    pmd_access_permitted() -> true
                                    try_grab_folio_fast()  <-- pins folio
                                    pmdp_get_lockless() matches
  pmdp_huge_get_and_clear()
  set_pmd_at(dst_pmd, ...)  <-- moves pinned folio

In move_pages_huge_pmd(), a DMA-pinned folio can be moved to dst_vma,
silently decoupling src_addr from ongoing DMA.  In
__discard_anon_folio_pmd_locked(), the PMD is still unmapped after GUP-fast
pins the folio, so later accesses fault a new zero page and lose writes made
to the pinned folio.

Checking _PAGE_PRESENT when _PAGE_HUGE is set in 32-bit MIPS pmd_present(),
matching arch/mips/include/asm/pgtable-64.h from commit 92aa0718c9fa ("MIPS:
Ensure pmd_present() returns false after pmd_mknotpresent()"), would close
this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-anon_vma_u=
af_fix-v3-0-1f2bc85c5583@nvidia.com?part=3D10

