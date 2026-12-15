Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C21C4606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 07:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGNRozeO
Received: by kanga.kvack.org (Postfix)
	id CE3796B05B2; Tue, 15 Dec 2026 02:05:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CB8C26B05B6; Tue, 15 Dec 2026 02:05:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B59E46B05B7; Tue, 15 Dec 2026 02:05:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5877D6B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:05:35 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7309916048B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:05:33 +0000 (UTC)
X-FDA: 85545331746.13.64F8520
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id C436114000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:05:31 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cGNRozeO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797318331;
	b=OjJ8QNW1yEitn3bm+BtVUrSojynAsWjRFuYme42CmR49ck/+uFjZcwZLVWjEcc+gG3BtNe
	1uUjeIA5C9cS9mjR97UjcL65AGo8yLAzlJXuZAB9XQ19vWN7JEtHPsmCGfKF4B8oLYsOD5
	75By2+Sh7LHyPVrJFjW91i+BOpNwExg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797318331;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=esAyE3oN774Jl/5tBH2HNxCSZeXEW+CtJW5OY8+6y88=;
	b=mdKzMYSTovvy94AEVjQfXoh2CpSLX2XOMWdCGxidI1tnb93JyOMUP0zFt35UeMaBo/Ity4
	JkNq3AjEJrqnYarRL9o7ybhscOjLmvJB/2xNb6Y4YS9PA3bvuK11aHNXAlg0+yYXXDqZes
	sJ8VEdDM0E7d8PLwJHPkjKNIQuUav0o=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cGNRozeO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2885D61B61;
	Tue, 15 Dec 2026 07:05:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2427B1F01564;
	Tue, 15 Dec 2026 07:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318330;
	bh=esAyE3oN774Jl/5tBH2HNxCSZeXEW+CtJW5OY8+6y88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cGNRozeO5ma7RKSWzxb5mBsUsCxWtHbJ3579qnAqlAPw7cYe0ujwACynvpQku2RC/
	 F3Rn3riB421C2041QSaD538JcatR2LON9Yn1IQl+RAGx3QFQ7gfXh7YuY+7cOyROQI
	 U49wuAIqj8ts1x5J77DLcpjNEBvsiFOL6z8PI4NodXSTeYzQ1G091OhZfe9E0JAyjC
	 KwnaRZF5a/gTa0fpE57kZr70gWlJIAQ47IfQaVMn41ioHldEQaCzzUfffU5zfAJ7nr
	 kHyMu1nl1wbcCfr5XN/I8+jd4XeQXD8B9GKGeEXKsWreoarQD23syYW1gyZp9OYkJ4
	 NEDQjW86P6xZg==
Date: Tue, 15 Dec 2026 09:05:23 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH v2] mm/vmalloc: Acquire init_mm read lock in vread_iter()
Message-ID: <ayDmswwwNKO5UW0a@kernel.org>
References: <20261214183458.976462-1-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214183458.976462-1-hca@linux.ibm.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: nkbden6yh96zywar9kcst9ubdko69yb5
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C436114000C
X-HE-Tag: 1797318331-334943
X-HE-Meta: U2FsdGVkX1/1Z0F8xwYOH4jOLNRBPdNEocqZYiyXCIIYrkl81ObVjhS2Q3FjRvOFdz9wHeNUhABRmwQZSVOaXjH7ikSrZseoq9EYsHbJxPOq+cqp7CiGgOMzo22uybyFzFo2Q79sV14emzW15nIdh6eqq4WOK2pMkygRT+PWHmfW5F2apEjUxflIlS0TDomTvoTth8DNtGxIJxGkMm5WNEaV4j/w/59ai53kV426WEhGiQF856RhhtGGazzuRHV1Wjt96znd/62f+xoL7OaXbkP0Gx1bMcQAnxC7YGbHtygPzMjgaSBXnRNP4CHes/RhrFopO+B1Z3xOkSQbJkmQfSU61Aq8fBPWYIaQpyYMDrpTeCYEVm8RSggQUagTNqWy9SIfelpAU6CWXwRK2MltWYukUCBWfHJSa4BCMK3rj3G4dBgELwtb8BOMYs0KKW42VnhXW6UqASp93Tc9Yr/g7ZZFzpv34Ubg9i1rfHkkNeT/CYa70QTpFXcQwx3GOiEKECpEv5vn2F02Qo9fyYXbmM6wk7vj8e1eUp+xXs8pxd1XXLXv34i7NsZyHvTE167qf4aZknQ4rLLQ2/RkiALxCjCB4WV5J6DDqlpJdbADWh7Hp0madKsWhHItkVef5NSXpxHWFz1gvNOpm72M6YhTC66df8xrXYR2mOy54lygdm76n2SeuQgUei1D/pZS9RA1nxBwX+CloT6PqWFgujLApHJz2HALpv9khL4/Yb1NlWsFEJGlJQpZ7Iz5H/qQWWJgEZw3Hc9+c6/dSDFh08mylcQ71MurzR3z9so0bBqQin8wo4XcE+TIbtPUwP9zEDkS76juhZNu7NOssPJK2hieF/zgrlZD/kr28OdVv4TUb47WTJZmxwGZ3Yugk7HeIEpI9Hudk5QvSY0QxQNOiAx1milf10tyWV7Rdh4Sec4PMOcozvsFpXf39piD3E1fzTvVGuqr/XWYwQRW+u9Uqnh
 7+aAHvzH
 GU0y6lMIgVdvWM6Cwjws4y9bMJkaQtZApNnb6tTG7hpL4S4rXcCI+QSAD4v+TZuQ4xsesIy/UuWHvMYZ2etbtTfsFwg53jAhM4mBl3nIj/bjKg7gAVzc/4MKYJLRXFrVRNtSXodA8mZk0zv/T0VtsdsAvnN5jAGx5/7UZjop7mUBQ48anSEb2q/Ms0HlokkxkSeWvJBZShwzJ+Ot7iDNR/6EbadGJhiA77jg7prlDEe2zHpKt/wguMtuGEN2LoCQgKaE/76WyEyTRIb9KIGR0XEOOWA5T+I/k96yq4okqL5Ly5HrdG+PGQECQB99z0FWyi5LjlKPI5tWTZcse5ArPDqv0MjvF3zpwWuJ/RZfxY7TuEmpFWjOb3pytGjSKG9/3Sn1sYoUM3Vtuktv7nZKCrB+xBQsUJXul7w3zx+bLNdCwzoP2jMSkGaA1K867k2d7tKjLK8IErYI0eZRAws1bVbcyn1fLD6Dyjfjkus7FaLt8q8sbZgWY17cMlGGtvSv4oUgHFanX8favEBy84tlqienbzqQHiGxQDLYJsmpUpXvEjFxW9wvday9Upr04gFq7Uhaf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 07:34:58PM +0100, Heiko Carstens wrote:
> Reading /proc/kcore calls vread_iter(), which walks kernel page tables
> via vmalloc_to_page() -> __vmalloc_to_page() without holding any lock.
> 
> Concurrent page table modifications, e.g. via set_memory(), can lead to
> use-after-free races when page tables are collapsed / freed.
> 
> This was reported by Sashiko [1] on a patch series which enables large
> vmalloc mappings for s390:
> 
> "
> __set_memory() holds only init_mm.mmap_lock, while /proc/kcore reads
> live vmalloc and module areas through read_kcore_iter() -> vread_iter()
> -> aligned_vread_iter() -> vmalloc_to_page() without taking
> init_mm.mmap_lock.  Live initialized areas such as BPF program packs
> (alloc_new_pack()) call set_memory_rox() while visible to vread_iter().
> 
> CPU0 (set_memory_rox)              CPU1 (/proc/kcore)
> __set_memory()                     read_kcore_iter() -> vread_iter()
>   mmap_write_lock(&init_mm)          aligned_vread_iter()
>   ...                                  __vmalloc_to_page()
>   collapse_pmd_page()                    pmd = pmd_offset(pud, addr)
>                                          ptep = pte_offset_kernel(pmd, addr)
>     pmdp_replace_kernel(pmdp, ...)
>     vmem_pte_free(pmd_deref(old))
>                                          pte = ptep_get(ptep)
>                                            <-- use-after-free
> "
> 
> Address this by acquiring the mmap read lock of init_mm in vread_iter().
> This pairs with the write lock held in the page table collapse paths (e.g.
> cpa_collapse_large_pages()), similar to what x86 __text_poke() does via
> poke_vmalloc_pages() when walking vmalloc pages.
> 
> [1] https://lore.kernel.org/all/sashiko-outbox-252751@kernel.org/
> 
> Fixes: 41d88484c71c ("x86/mm/pat: restore large ROX pages after fragmentation")
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>

Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> ---
> 
>  mm/vmalloc.c | 5 +++++
>  1 file changed, 5 insertions(+)

-- 
Sincerely yours,
Mike.

