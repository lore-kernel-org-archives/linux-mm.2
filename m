Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CBB7606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFpAXU8o
Received: by kanga.kvack.org (Postfix)
	id 2E3DB6B05B9; Mon, 30 Nov 2026 13:34:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 295596B05BA; Mon, 30 Nov 2026 13:34:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1AA686B05BB; Mon, 30 Nov 2026 13:34:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id EE5996B05B9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:34:08 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 79834120C0F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:34:08 +0000 (UTC)
X-FDA: 85492634976.01.4A3150C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id C166C4000D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:34:06 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HFpAXU8o;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796063646;
	b=hAKWLzG3RS3XZGl7fZ7CYgHBHb53/vC5CRyefCGEb1Q/dWJmU/9GIxis4jsrHvnhld4tSo
	k+Tdtvh56POpUxJqG1fN28Xy+iODXHOHdeGodTHHgMMXgAg7yVJH7+iL8QeIAEaWf2/Emx
	6Rw4Ib/Afg0DE2R7c+gScEtOWq+Gt04=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796063646;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VciXt1OBz+Uy0wa5NJsKNDCP6XJEO0jS9ARHRms0SmE=;
	b=LGNZqGlZ934zQSXkkjjv1rSjP6MwiM5eziad45dIdR5WoGK5Lwwkjcxr6aDzFIHgFxtIe4
	iU04rgPeE0LPijOVYHrU8H9ILQppBSTR7MlKhl9keIn1eAfXk70O1ya+iQWka1NcOY28r0
	CoAK9/rdLoa6CpPpTn1SrfPRXH4NcPA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HFpAXU8o;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4634560E53;
	Mon, 30 Nov 2026 18:34:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB1921F000C1;
	Mon, 30 Nov 2026 18:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796063646;
	bh=VciXt1OBz+Uy0wa5NJsKNDCP6XJEO0jS9ARHRms0SmE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HFpAXU8o0wL1JIkGNko2Fv+Jw6R3ocXUaMbf+ILKMu+W6w3ANw0ehoVo5pKufUcbc
	 3Kcngz9jZSi61VA65WBMxXKWK63UR2PmY00eoD1fMBZbD2xZYWKFqhl+z0HXP/JR90
	 wA/0f5Fpl8o/fPDb+3Nn+avauPbhU97ZiPLJsd/c19QbQEEFwAatbi1alqKpBMsVTj
	 fbriPWmuKanfi59KEYJh/HG53ZwZ7Ibf+rzrSiR8yROho0sgL6210G2xB9nEEkD1oe
	 f0TSG2VLgsRZR8Eu+1SwZqT3Oeq9E+rWh+i/G/2rLhcSbWtKoyr71HMjyp0TlfOTSY
	 rGBhkFzCyLDmQ==
Date: Mon, 30 Nov 2026 18:33:56 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe <zokeefe@google.com>, 
	Hugh Dickins <hughd@google.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dev Jain <dev.jain@arm.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Johannes Weiner <hannes@cmpxchg.org>, Rik van Riel <riel@surriel.com>, 
	Song Liu <songliubraving@fb.com>, linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/3] mm/memory: allocate the deposit page table with
 NOFS in do_set_pmd()
Message-ID: <aw2-nfMdne49Mf0l@gremlin>
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-2-azpijr@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127091344.113688-2-azpijr@gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: C166C4000D
X-Stat-Signature: gu4c6ec56bfiyjumyaboq8t6ha769g6y
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796063646-955304
X-HE-Meta: U2FsdGVkX19vrGTzIYCorDrwJWNROCaMd1gyqs47GnUFxanwR16ldXQpbCJeKurqvqreb9PxZvjd5Ng66jSBXx7wjBLMCLde4xuWykCElD8nO8OTcedUBj7j0HOdZnbTc1Y1tYUuWAD83VQcCUrAPZ/8Dbp/fLmlJVeW62UryEf6HtSeD+hMot9FCQo15YM7yDeUFBOsOrCbaZ0w62aSIZYhA2T4wMlSDaL8HeXMIlxeBi5ndKoX4rSn7alcJXqdCb2ivQPhX+4Ia7Xe8ulamM7hfcRwcF547WJJDLpeufBfwy2JEJEMtY0SUtWOBqbVlY/8IL8DMiK4j1Gcaluo01sOgMVwik9R2ZJJZZES29k4xS0cr5p00LNIq5reKGZPIqhfrlPNPRiHyh9ivrI1Vv8vMgDULOjnsp9PRly74fkv4RSy1kaWLze8hphZfalrJ0o/PmlFFQz6HLMQtsmk8d2MfkZaaiJI/FAPaO+pftkYC2PTRGZUeFRN60rremRm0MnhA8ukroNBf2ETAeLiB3wm0ogLUgu8ZVecBqlEvManQ5cDo2gSbXk9Rbs4z2QF6xw5po1HPmcc6JxUA+N096o30RH/BQIJAZnok/48QhD4BU0aocB1a1MHuOCoszzrO2EucRlaQ8Hd59YD5WPB8dr47sscWGEt81+kk6e6sgCzqokMJ0qpGciomvTBhseqMtFWzGyN20EkK24n0q68roCSy9X5A1mrTT9ym44/igPVgDuNHPf4C8nYbk+K0pfmXbGW65gQ8nt9LqkHcHFlePXYun0gA+TVD4mvtsF3/try20DzqKnDUVVJ0wwGzta4xogRrHzfADXavvXJ8eR8UUE3pa8IFnYMkyqyNWObFfqBummdd8auZ9n6YvCYzVZ5c4ygLOfPc85bf41/LvQEHXfbl85evA65jnBYhmQ+MbevfDqU6FivAjF6HigOcl6m86MNKGuZIZhZivMas8n
 /PX5SGwG
 n29MnsiaR6cRASZF/OLXfLhvK1tyN5xykH49GRWK3Zhy8uOJTR+ThTrNQjePrpxqLCRwzfe4o1uuxXzYp8YCOL51Memjl2pHxl3duaP0ydgnAeMVSqdbzR5//Hc8/tHRET6UQaikkFGhyyFYiEp/ZepPR7e83jZNjvW6Ul8X512sTL0yU8brdeJ8oLLCtq97o7XVYUQuQ6/yoKpuSYR4+XK/Ru4f8YoEa7lBF0HNA6PQUl3w9bTFUY7UoBU8d74PvEuxpS3GHWHLVFdUJmp6L6WMKuIVi00s6QSgI9XhQ1mX5Zo/lAasn6YXmE19VRK7yiZjVJr738+8MIUYfHtmuWZZ4in1kAldfc2zmyFz8UJISAYq/PBmvVJvSSJFO0/ICG1CVI6dJtyCrip4NQgK5W6Shx5qeHS3qU95nFXz1C6y+bSPpqd3K+hToOE5roxjTs5JT1yDd88/i/FFRAwbSmtt8VGuhK6Y2/myNfa+PMMItyCt4y+MNHQqJ2bHVz7i9PjYFwuq5YGDhrbL+3Rmrp1pkseCocnt6KvtN/cUO9M0Ux4qGHtVJK1tHrlrcuX6ZF4aw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 10:12:14AM +0100, Jose A. Perez de Azpillaga wrote:
> On ppc64 with the hash MMU, do_set_pmd() allocates the page table to
> deposit when the caller did not preallocate one. Both callers that let
> it allocate hold the folio lock: set_huge_pmd() in khugepaged never
> preallocates, and finish_fault() has no preallocated table when the
> page table was removed after __do_fault() checked the PMD.

Coudl we de-schloppen this a bit?

E.g.:

	ppc64 allocates a page table in do_set_pmd() when it's not preallocated
	while callers of it hold the folio lock, e.g. set_huge_pmd() and
	finish_fault() (under certain circumstances).

>
> Allocating with __GFP_FS while holding a folio lock can deadlock in
> reclaim, for example the memcg reclaim deadlock on cgroup v1 described
> in commit 63f3655f9501 ("mm, memcg: fix reclaim deadlock with
> writeback").
>
> pte_alloc_one() takes no gfp flags, so allocate the table in a NOFS
> scope.
>
> Fixes: 34488399fa08 ("mm/madvise: add file and shmem support to MADV_COLLAPSE")
> Fixes: 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap or vma lock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

Looks reasonable so with changes requested and to commit msg:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
> Changes in v2:
> - new, replaces v1 3/4 "mm/memory: never allocate a page table in
>   do_set_pmd()" (David)
>
> v1: https://lore.kernel.org/20261125100058.15200-4-azpijr@gmail.com
>
>  mm/memory.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/mm/memory.c b/mm/memory.c
> index dfa307a9228c..05d03b32ce52 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -5806,9 +5806,17 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct folio *folio, struct page *pa
>  	 * related to pte entry. Use the preallocated table for that.
>  	 */
>  	if (arch_needs_pgtable_deposit() && !vmf->prealloc_pte) {
> +		unsigned int nofs_flags;

'flags' please. It's a small block-scope var we don't really need to spell it out!

> +
>  		if (!may_alloc)
>  			return VM_FAULT_FALLBACK;
> +		/*
> +		 * The folio is locked, and reclaim or compaction with __GFP_FS

It IS locked? Under all circumstances? Presumably so.

> +		 * could deadlock on it. pte_alloc_one() takes no gfp flags.
> +		 */

This is schloppy and silly. 'pte_alloc_one() takes no flags'. Which one can
observe from literally looking 2 lines below... It's also asking for bitrot.

Just make it something like:

	/* Folio is locked, so avoid deadlock against concurrent reclaim */

Please.

> +		nofs_flags = memalloc_nofs_save();
>  		vmf->prealloc_pte = pte_alloc_one(vma->vm_mm);
> +		memalloc_nofs_restore(nofs_flags);
>  		if (!vmf->prealloc_pte)
>  			return VM_FAULT_OOM;
>  		pgtable_allocated = true;
> --
> 2.56.1
>

--
Cheers, Lorenzo

