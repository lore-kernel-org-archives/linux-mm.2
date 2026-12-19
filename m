Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA045606A681
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 04:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWXADtH+
Received: by kanga.kvack.org (Postfix)
	id A34836B05BF; Fri, 18 Dec 2026 23:34:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BD686B05C0; Fri, 18 Dec 2026 23:34:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 885476B05C2; Fri, 18 Dec 2026 23:34:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F2F806B05BF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 23:34:36 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5819A80AA9
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 04:34:36 +0000 (UTC)
X-FDA: 85559466552.22.B912CB3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 8FE5E2000A
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 04:34:34 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bWXADtH+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797654874;
	b=eawPhbTAS8x2U48+uLvXaL3AbwolB68oThkr2Odt664Bee11QVxZkZv7BZbkChH4zqPzsy
	lX/ksAQtze0NWvrFq7cLAFJFE5nJKEPALovTJSwadaxcjGpIIJFjIrQNiHDZj54Ibt9zex
	nqqW7V73mvbhWmKdNWSHfU2AQUQO2WU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797654874;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p8xRHa8WJYbhet+GYDASVDBsa5N8QIhaxooVy8liYgY=;
	b=XLXcWjantf5Y5NlgJiJ1fwjx8ynLsx5amj+zzxqsr6kdXY2FvUTzWgIzsFO3w1McArIUoj
	eTUhG6X2OjGWNVHlEKtU26Jq4eXMHtI7zt+mizIYCudBOkYZBsS+O4nPw5wXVsZGTYyMv/
	kbP/6ErwTmyhvPeYZVRWAP/k2X3dlqs=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bWXADtH+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0F3CF416F8;
	Sat, 19 Dec 2026 04:34:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0CB31F000D9;
	Sat, 19 Dec 2026 04:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654872;
	bh=p8xRHa8WJYbhet+GYDASVDBsa5N8QIhaxooVy8liYgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bWXADtH+T2dZZxA87+447FuhxUcIcqP/JE+HR82MQpvuJVBd3d284L6gE6qh3MGjS
	 eMSc5LDQ+pZg8KTP9INc1bdAftKBgrrCx/SxNO1QwROG+lqFhzxPxCS+mz7PAArCoP
	 ba7hVryJcvPiBscwWniKr4HvYJ4ZJDK7YzixLEWD5dEYL/gn5iq4apfDM9bZaBNnS0
	 TDHypObIzauh/h/3eMI4lneN9qgmNtyMRYv6Ez6KutqxE/v53+zZ9STJdtHFWwV8Xv
	 iPwIXuvvm1GDuiW0JfECA1TCSA+96YxKFvf4xygyZM9HAnEXRFNyZT/8YprW2ouMg8
	 RGrGX3iU7IUIg==
Message-ID: <sashiko-outbox-278991@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/2] mm/mglru: count repeated pageout swap-ins in
 memory PSI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arijit Desai" <arijit.desai@crusoe.ai>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Baoquan
 He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Pedro Falcato" <pfalcato@suse.de>
Cc: "Aveline Noir" <jm5905938@gmail.com>, "Kairui Song" <kasong@tencent.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Yu Zhao" <yuzhao@google.com>, "SeongJae Park" <sj@kernel.org>, "Yuanchu
 Xie" <yuanchu@google.com>, "Axel Rasmussen" <axelrasmussen@google.com>, "Barry
 Song" <baohua@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261219-psi6-2p-v1-2-4b87777e7d23@crusoe.ai>
References: <20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai>
 <20261219-psi6-2p-v1-2-4b87777e7d23@crusoe.ai>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 04:34:31 +0000
X-Stat-Signature: 4e1ppc8z9hjhnuumiyxdpyyx1f6di93p
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8FE5E2000A
X-HE-Tag: 1797654874-567463
X-HE-Meta: U2FsdGVkX1+rs/IZLrKteOLwVAXgJEUCSDSZIcp1JheZMZ6CkxvJ5SmKA0fC1Ic96kTddBNESw/H5KnUV4m64btIhLM8e7uss1W3B8GTs1qMKxp/e3un4RGIKbMm+//mr8qFOOTuME25UQXnFCb75qiYcwLnvK4GpV2E4d9k8/uvcgSxJjPmxU5ZsT3K5QXWSxw8IOPpkhfdpPXgQ6PRdltoBQarL/agQ+xhBEYn1IoTfIw4aTcqi9LXyimO5wxSHPLCeWAE5/BsCFsl2RZX89RYgCzNyUIiQvGJEt2DgjXjHf5n8rZglJ18gmHJef1iiqrXNxpyvxNNS81hpypn20mUigPraA7AUzV4Pa8iMiV7FIbJfsQ1vJOvZJaIBWK+xvkN3Vn2UyMD1y9dagWiWFHYcxkCL3KPxjA5Ype8yGOBWqpy0fxkcr/Qp9w5lZOutlHI4YZ5qKXOGjMU7BqjcE8QLSGVYp4Jj4wZpeqA1RjQfpe6CDReKrEcpD3y43Ccjsygy9lATQdP0o1xsFcanNJ2kyGLLLspjfmXkqSs/FRoS5xVqQV5UJJUSeBJBkf4DPHvDTQ4NbpK4v4p1zZoaqwbQr44RY91oYsm+xwemtxbtoo1zzhD8ZtrqQpWQ+HpkAOmxjnljjET1wQDqo1ngOi90kPv38/SbomwYKYWiI4sjPDYuD4jbn7tZYLbf8q7BjztSULPyvPoYtqhRdkUDsegrHNqzHmFJhdAJot999EXY+aYdciP43Ah4icj3QwB1BwEmVCQ0vHNsonEAawSIDfS8ybP45tZG4vMRxnclQaR/oYF/+DcmaogIfcwHGC5NVN0kCgRTw04AL3JPy1YPvgG6hJy8updAgMqeX48d9wXvyIMoyy/hHE1W14Pu73w4t/ixYyF05Oxn8i32Iw8gpF63aDbYswbNrpiESrEKIej3Lrhy6XAhSWgaxLkwPKIC/UM7ea1ewXF/7TLSQz
 p0RkJt6O
 cSQ83vrviGb7rOFKNr96WDpAvmfr03SR/iHYfqI4W/dJd+wN+mcdQNvbk0wri3Mi8LS+b2N/TA1JtErFgJ5uy11hEEbAOL1EHTTSQr9TaPdlCnSqze1B7MNozKUA7I7R1xM8A4Xosr0xURnr0QaXAVQVthuZKuOgxEz941ENsWV9KYOJA7yPpH807nNECCoPg2fcEsrw9fbzA3ft9u+/m0HPi2iu0rAB2jdGiZEBYPTJY8OVOTYdQaUJpNFFKH+kAWtpfn7BjnUOqBQhJYNvvjU//WXcYloFRGAkdnwQenIcgSB1TGp6q1VfhAqfBBhAEXeNBl2hoU6RcW6cUxaYXk9tlc+EvCBmN+N5zsrmpgJh+2jWntB8ZRL1jxnojRreX3/Az4zofkXARvwDLyNOgZlwTGzbEIZw/GAg8fkBfVaHy+CVz8EfZ7/x/d2GlEMTAepMrTThddE3J9M7EYLzuMPywooNNsD3hxlHjBKpwXiVm1nlMfDoP0+GWyy+4Cy19mArEDZMyG5nIPtTXP5agStRh506a1Zjz0jDm/gD6ru6hq0audD4bDu3mirTDxCMKpkKvwUFTlExm9fpsPeWy8AVr8zpZEChAjCDrL0jg7gu9g+pP/PiMIQK0GWU2MGCMjBChrcYidbhIMn1K7d3vsFQxwV1W5d3CBy15RwPIzrXma6Crq2nZ+MJx3m52KZyf0amJbiThgjs4s460F4jAGkRlciyBeU+TOWujVC22LQXVfGPRdq/Uyg9UhA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] mm: build failure with CONFIG_LRU_GEN=3Dn in
  folio_pageout_cap_refs()
- [Medium] mm: folio_pageout_cap_refs() wrongly promotes single-ref
  anon/shmem folios
- [Medium] mm/mglru: lru_gen_refault() sets refs on non-fault and
  readahead swap-ins
- [Medium] mm/mglru: lru_gen_refault() double-counts shmem FD refaults
  as workingset
- [Low] mm: folio_pageout_cap_refs() kernel-doc and comment contradict
  code
--

commit 7a5da10afb37af929a201db5e9eb46931af4c742
Author: Arijit Desai <arijit.desai@crusoe.ai>

mm/mglru: count repeated pageout swap-ins in memory PSI

This commit sets LRU_REFS_REFERENCED on recent cold swap-backed refaults in
lru_gen_refault() and retains LRU_REFS_WORKINGSET in folio_pageout_cap_refs=
()
for swap-backed folios with any reference, so repeated pageout swap-ins are
counted in memory PSI under MGLRU.

> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index ee00883455483..e47ff44a3b1b3 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h
> @@ -358,8 +358,16 @@ static inline void folio_pageout_cap_refs(struct fol=
io *folio)
>  		return;
> =20
>  	refs =3D folio_lru_refs(folio);
> -	__folio_set_lru_refs(folio, lru_refs_is_workingset(refs) ?
> -			     LRU_REFS_WORKINGSET : 0);
> +	/*
> +	 * Keep the workingset classification for an anon folio used since
> +	 * its last pageout.  No generation test: a read fault keeps the
> +	 * swap slot, so the folio is added to the oldest generation.
> +	 */
> +	if (lru_refs_is_workingset(refs) ||
> +	    (!folio_is_file_lru(folio) && refs >=3D LRU_REFS_REFERENCED))
> +		__folio_set_lru_refs(folio, LRU_REFS_WORKINGSET);
> +	else
> +		__folio_set_lru_refs(folio, 0);

[Severity: Medium]
Can this promote never-paged-out cold anon and shmem folios to
LRU_REFS_WORKINGSET?

Fresh anon folios start with a young PTE in map_anon_folio_pte_nopf() and
reach refs =3D=3D 1 after one MGLRU aging walk, and shmem folios reach refs=
 =3D=3D 1
after a single read or write.

When MADV_PAGEOUT or damon_pa_pageout() evicts them, promoting refs =3D=3D =
1 to
LRU_REFS_WORKINGSET accounts cold evictions in tier 1 in lru_gen_eviction().
That inflates tier-1 totals in get_tier_idx() and disables tier-1 protection
in sort_folio() for genuinely hot anon folios.

Their first-ever swap-in also unpacks refs =3D=3D 2, falsely counting it in
memory PSI and delayacct thrashing and activating the folio.

Finally, madvise_cold_or_pageout_pte_range() and damon_pa_pageout() call
folio_pageout_cap_refs() before folio_test_unevictable() and reclaim_pages(=
),
so unevictable or unreclaimed folios with refs =3D=3D 1 are put back onto t=
he LRU
promoted to workingset and a younger generation.

[Severity: Low]
Do the kernel-doc and inline comment contradict the new behavior here?

The kernel-doc still says to drop refs below LRU_REFS_WORKINGSET, and the
inline comment describes keeping a workingset classification for an anon
folio used since its last pageout.  The code instead promotes any
swap-backed (anon or shmem) folio with refs =3D=3D 1 up to LRU_REFS_WORKING=
SET.

>  }
> =20
>  #ifdef CONFIG_LRU_GEN

[Severity: High]
Does folio_pageout_cap_refs() break the build when CONFIG_LRU_GEN=3Dn?

It calls lru_gen_enabled() above #ifdef CONFIG_LRU_GEN, but the
!CONFIG_LRU_GEN stub for lru_gen_enabled() is defined later in the #else
block with no earlier declaration.  Moving folio_pageout_cap_refs() below
#endif /* CONFIG_LRU_GEN */ should fix the build.

> diff --git a/mm/workingset.c b/mm/workingset.c
> index 79cfaefad772f..0532f07aaa3af 100644
> --- a/mm/workingset.c
> +++ b/mm/workingset.c
> @@ -335,6 +335,13 @@ static void lru_gen_refault(struct folio *folio, voi=
d *shadow)
>  		}
>  		/* Refault is also promotion, cap the refs like folio_inc_lru_refs */
>  		__folio_set_lru_refs(folio, min(refs, LRU_REFS_PROTECTED));
> +	} else if (!refs && !type) {
> +		/*
> +		 * A recent refault is one access, as in the classic LRU,
> +		 * but without activation.  One ref is not workingset, so
> +		 * this swap-in is not counted in PSI; the next one is.
> +		 */
> +		__folio_set_lru_refs(folio, LRU_REFS_REFERENCED);
>  	}
> =20
>  	if (lru_refs_is_workingset(refs))

[Severity: Medium]
Should this branch guard against non-fault, non-recency, and speculative
swap-ins?

zswap_writeback_entry() allocates a swap cache folio outside fault context
and only calls folio_clear_active(), leaving refs =3D=3D 1 intact.  When
swap_writeback_dropbehind_folio() re-evicts it, lru_gen_eviction() saves
refs =3D=3D 1 in the disk-swap shadow, so its first real swap-in activates =
it.

Skipping an lru_gen_in_fault() check also assigns refs =3D=3D 1 to non-rece=
ncy
VMAs (MADV_SEQUENTIAL, MADV_RANDOM) and non-fault swap-ins (MADV_WILLNEED,
swapoff), allowing streaming or prefetched pages to be promoted to
LRU_REFS_WORKINGSET on the next walk or pageout.

Speculative swapin readahead in swap_cache_read_folio() similarly gives
refs =3D=3D 1 to untouched neighbor slots, persisting that access in their
eviction shadow or promoting them on pageout.

[Severity: Medium]
Does this double-count shmem and tmpfs file-descriptor refaults as
workingset?

Shmem folios are swap-backed (type =3D=3D 0), so shmem_swapin_folio() enters
this branch and sets refs =3D=3D 1.  In the same syscall, shmem_file_read_i=
ter()
(or SGP_WRITE / splice) then calls folio_mark_accessed(), which calls
folio_inc_lru_refs() and bumps refs from 1 to 2 (LRU_REFS_WORKINGSET).

That classifies a single-use shmem folio as tier-1 workingset immediately,
skewing tier-1 stats and triggering premature workingset and PSI accounting
on its next swap-in.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-psi6-2p-v1=
-0-4b87777e7d23@crusoe.ai?part=3D2

