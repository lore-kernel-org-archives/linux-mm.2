Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B977C606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JietXSmN
Received: by kanga.kvack.org (Postfix)
	id 801F76B05D1; Thu, 17 Dec 2026 15:07:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D8A16B05D2; Thu, 17 Dec 2026 15:07:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C88F6B05D3; Thu, 17 Dec 2026 15:07:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 409996B05D1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:07:46 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B71541A0462
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:07:45 +0000 (UTC)
X-FDA: 85554560490.16.CFFFDAB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 1974B40007
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:07:43 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JietXSmN;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797538064;
	b=nmTZGtYnCx8V4E3fLvZzTRoaSExV4ywAhWbf0O8VhykHhS5kSzz8SBAz0hqVMpFh+8no20
	ycU1kpsk6BqVB3pqGy5bwAeUhqhNxkgS8WwH3FuiXeqva6JHRBF9AoMiqH4WyrsLv0SbGS
	aVUC3dCoHX061GAWTfZCuS6ueiLp8hs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797538064;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x5L9da9SIMI/6/8iEnBX0nKy8hnHMvoZnHr6etu7zsY=;
	b=vOE5gxu8Um42dpjfRbyWLAFQ1bZYV+A6FxWlkSdDWxFXHCzyF0mssslNCgYFjSBo+UKYmZ
	81CTOr14xNd7MIBMWfapq+Q0kzAKlDDwG3uB1I6nkwAJPMdlNUDeZBys0Y4q6FcAclvEJ+
	ok7Wn9mmb1CxglSReikUqVH0KJZQsKA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JietXSmN;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AC3F761CD4;
	Thu, 17 Dec 2026 20:07:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0C631F000E7;
	Thu, 17 Dec 2026 20:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538063;
	bh=x5L9da9SIMI/6/8iEnBX0nKy8hnHMvoZnHr6etu7zsY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JietXSmNKiHyygr9AJUdU5pX8Q0ollrf0B6XVP8+xVwhMKwesQtnoV8CzcEHo1oiC
	 BMbQPVnPSfx2nniN7xDdHW06A6Lz0FQxUfCT82bJW7FETQkE4ZZkwBmXRqB8AQt5PO
	 nooMAKXFxbvTiIaHeRezsRRKmZ6K7hVgLtdhXaXUyCXJ1x+qcq6HZDMoAYSBIaMbTe
	 rWX8FWCqyugl7RQ4EMJKkueyLdzRo/1cm9J5ldOcX95AgvG2vuSc8SZVPym+Qt4rGm
	 zEDjHbcuscK6x2tu7P59phOwwM+sd0xI2V1oYVq5jB7igX8X6UvWohYP3IjfLu+FvA
	 4kY8t+gNpANNg==
Message-ID: <sashiko-outbox-276132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for 7.6 20/26] mips/mm: use folio_maybe_mapped() in
 aliasing D-cache helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zi Yan" <ziy@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Johannes Weiner" <hannes@cmpxchg.org>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Hugh
 Dickins" <hughd@google.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Alistair Popple" <apopple@nvidia.com>, "Balbir
 Singh" <balbirs@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Barry
 Song" <baohua@kernel.org>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Byungchul
 Park" <byungchul@sk.com>, "Dev Jain" <dev.jain@arm.com>, "Gregory Price" <gourry@gourry.net>, "Harry
 Yoo" <harry@kernel.org>, "Jann Horn" <jannh@google.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Matthew
 Brost" <matthew.brost@intel.com>, "Nico Pache" <nico.pache@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "Rakie Kim" <rakie.kim@sk.com>, "Rik van Riel" <riel@surriel.com>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Usama Arif" <usama.arif@linux.dev>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, kexec@lists.infradead.org, dri-devel@lists.freedesktop.org, kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, linux-cxl@vger.kernel.org, nvdimm@lists.linux.dev, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, dsterba@suse.cz
In-Reply-To: <20261216-add_pg_folio-v1-20-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-20-ee31b3b253a3@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 20:07:41 +0000
X-Stat-Signature: hna6xqkrtmxdtx7crge3iuui4tb3byb6
X-Rspam-User:
X-Rspamd-Queue-Id: 1974B40007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797538063-979025
X-HE-Meta: U2FsdGVkX1/ZdjLUTebRTOPFJl3mUrLtwX5mh0HNxAFmOfZYq+JXgoxYQHBMPq9I1Bf9pYeQeTkpIIejAWrpJGil7Xklm46nIXnHETbXIL38ZSLTxCF2towQ2HC6134rp3WzP3L8pI0B7zJnUsN5jKLkU38z5pIsPs5Td6ktvLpsjWuMSETsSHXEV/f8wD6ZHHWqLWHjABHTYX5AXTeArXFcgreS+LvyZu7pMShv20JsBXj9HYS06lgyecmoMKORudZsxjrYixogTvCVzakSaEk9piR/UC2fMBV+3OMx5DdTCelHdxBbSKNW5WjLmeCLRGXdjjp8wTyMSF358ZaEMDfgoOwgy4m1FOt/uIzFcxjVua2RCKmmAme+eRHtoy9ggrY/vdS4MUxEe9acds5BwetYry0l1FseFLhzDyPVg4dUFl/XHz3S+tktwjLZfASkZwpg0PhbmRBs7GRPRxyEnYBF/IyYlnZOE4cxOIVaIbe8YTZufH7w+g2hrLta9QVVXcILs08zEWuFb9UlWVqPYulbS5PRmb7fIMPS2QnMX5V8etuA+WMZlXsmRfl+GUQNlNTiKShElPSyh0AZZoSWWFFykMY4O7rsY6T/BMVFvEZzAnrXl0WbpuOQ2+jQDOBxclVGA65NBnPFuYFe0Jy+yzuVEfrsveCPAsMCyq+db25eSAhrO4tig+GEeeHSjHXzoUz5XDoaw1oTEcQyZthabfp23Iwyb5IE86VPIKXjv+36CIexGcvIiws6xSLd4ajR60sh/77N1Akl5ZcbCBQS6EmpFvVI/IILKBgiTo9WpPopFa+aEPjAQvWXGdriJvRMsvmmaaTTBpVDDJ5YYta8QAzuPF65rkR9l53c4rckJTH7y2PlWn+DE3V2Xp92RbmW1zV3mkpRIsHe3MQqnMofJlX3mtBqjIxmqJaX/1NDX36Var/GP+ZXl62FvGkahFOsiFNMjgiCUPeRhWQiUIw
 73gkSXRd
 faHOH+eUQynGk3pvninLPMzNJBptHUM1twgoJfmZtaqiiWudpLfhGvAgQVGWfGAOx8pjRLFRUTqmqTSsx4jrjXoK1j1kMLkVjdfjNOpC/LspAiHS68q4tzB27QCy8+JW+0dAHojsSEcnsyoRuPCu2Qd1v/v5cVHwn+9dvH8RhzsQ0TsmOXG8UumdIS7rC8rwST+xUCluP5T4kDUYNdwu3ne57yXuQye9gX2MgKhfvlVEbiqW9qdIHwW7zO88NY9nB+P63BVk+t4OQIo2mV4YzhsIcYL23kM6Om2OqtJdAZ/vU5E+NjdlURCSC0UMUheaLIg34eg7v8pfFaiSdpf5tbpodP0AmvEKw0Vsowry1Q9YA+mqlX5MDiEHtqqhCGOEG4yO4iGJQ1tKWV8xRT9d414rF2iB3elK3Th/0/2DrIceutix/3Tc97J+exV65sl4a+DEWQ3FcrSNMugW9ZzzNa0lBkcAm+w9kWDbaRTfeA+k9PnkXkDXVcTWgGe9pWZsl+6I6GISB3tsdsB1uh1mVP3F0HtDS5Gy076phe+H0U+b7d/rxeJYxg4IF04j2wgYWRT2wC/3G+ij5vbplPHk4HOnr+c1OHmgP04TeljRYWnUnA1Z86jKxXrA/iM0YNuNO4r6XSz+85pdMyMDRxd6NZydhUWsxlCmxS2PUl6+gqkHu7zodbHJSa/mplwradfxSQrYSsRcOWQ5Ynm6LloeZnuTquRpt2JKlrlWTyoeMWIQFzxWckxI5TCKlmn/mCzF/hFflypAVSc2sVYwH/7Tw0veBVkE3BPPbIeXewgyirbrMhjN2BbV/OxpD7Xs1ciRJzUkiqJp3Y0She3jZc31ALGKiCdl74QYj0G1Dr3u+uKgmjWNKIqrDeVpBW/Tu0Iabbsym0nPC5yyQE8XdtEO8/xN/KNKcOzPspIRpKls9IkV+T0josgcki7tQYw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mips/mm: unconditional flush_dcache_page() in
  copy_user_highpage()
- [Medium] mips/mm: folio_maybe_mapped() demotes zero pages to wired-TLB
  kmap_coherent()
--

commit c2973139b4fb6b6a9db3bfb7356b91e582286b3b
Author: Zi Yan <ziy@nvidia.com>

mips/mm: use folio_maybe_mapped() in aliasing D-cache helpers

This commit switches the MIPS aliasing D-cache helpers from
folio_mapped() to folio_maybe_mapped() to handle user-mapped pages
without PG_folio, and adds a flush_dcache_page() call in
copy_user_highpage() for untracked non-zero source pages.

> diff --git a/arch/mips/mm/c-r4k.c b/arch/mips/mm/c-r4k.c
> index d8aadd3dc057e..6eca9260bf4b8 100644
> --- a/arch/mips/mm/c-r4k.c
> +++ b/arch/mips/mm/c-r4k.c
> @@ -574,7 +574,7 @@ static inline void local_r4k_flush_cache_page(void *a=
rgs)
>  		 * another ASID than the current one.
>  		 */
>  		map_coherent =3D (cpu_has_dc_aliases &&
> -				folio_mapped(folio) &&
> +				folio_maybe_mapped(folio) &&
>  				!folio_test_dcache_dirty(folio));
>  		if (map_coherent)
>  			vaddr =3D kmap_coherent(page, addr);

[Severity: Medium]
Does switching to folio_maybe_mapped() force zero pages onto the slow
kmap_coherent() path?

empty_zero_page and huge_zero_folio have neither PG_folio nor PG_hugetlb
and keep PG_dcache_dirty clear, so folio_maybe_mapped() returns true for
them even though they are read-only and never dirtied via a user alias.

On a first write fault to a read-faulted zero page, wp_page_copy() calls
flush_cache_page(), which now runs kmap_coherent() and kunmap_coherent()
on remote CPUs (two IRQ-disable sections and two wired TLB writes)
instead of kmap_atomic().

The same regression affects copy_user_highpage() (which checks
is_zero_pfn() before flush_dcache_page() but not before kmap_coherent())
and copy_from_user_page().  Excluding zero pages before choosing
kmap_coherent() would keep them on the fast path.

[ ... ]

> diff --git a/arch/mips/mm/init.c b/arch/mips/mm/init.c
> index 352718e43f697..6fe5f893cd96c 100644
> --- a/arch/mips/mm/init.c
> +++ b/arch/mips/mm/init.c
> @@ -163,9 +163,19 @@ void copy_user_highpage(struct page *to, struct page=
 *from,
>  	struct folio *src =3D page_folio(from);
>  	void *vfrom, *vto;
> =20
> +	/*
> +	 * Untracked pages may have been written via their kernel alias and
> +	 * never mapped into userspace; flush the kernel alias before reading
> +	 * through kmap_coherent().
> +	 */
> +	if (cpu_has_dc_aliases && !folio_test_rmappable(src) &&
> +	    !folio_test_hugetlb(src) && !folio_test_dcache_dirty(src) &&
> +	    !is_zero_pfn(page_to_pfn(from)))
> +		flush_dcache_page(from);
> +
>  	vto =3D kmap_atomic(to);
>  	if (cpu_has_dc_aliases &&
> -	    folio_mapped(src) && !folio_test_dcache_dirty(src)) {
> +	    folio_maybe_mapped(src) && !folio_test_dcache_dirty(src)) {
>  		vfrom =3D kmap_coherent(from, vaddr);
>  		copy_page(vto, vfrom);
>  		kunmap_coherent();

[Severity: Medium]
Can this unconditional flush_dcache_page() trigger unnecessary full-page
flushes and broadcast SMP IPIs on CoW faults?

Because highmem_init() disables highmem whenever cpu_has_dc_aliases is
true, page_address(from) is always valid here, yet neither
flush_dcache_page(from) nor kmap_coherent(from, vaddr) checks
pages_do_alias((unsigned long)page_address(from), vaddr).

During a preemptible do_cow_fault() on an untracked page,
flush_dcache_page() reaches r4k_flush_data_cache_page() with
!in_atomic().  On non-CM SMP R4K systems this broadcasts synchronous IPIs
via r4k_on_each_cpu() and evicts the page right before copy_page().

Because __flush_dcache_folio_pages() leaves PG_dcache_dirty clear when
folio_flush_mapping() is NULL or mapped, every subsequent CoW fault on
the same shared page repeats the flush and broadcast IPI.  Guarding both
paths with pages_do_alias() would avoid this when the colours match.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_fol=
io-v1-0-ee31b3b253a3@nvidia.com?part=3D20

