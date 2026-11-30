Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DFE3606A32A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOr+QhcH
Received: by kanga.kvack.org (Postfix)
	id 1B41E6B05B2; Mon, 30 Nov 2026 10:09:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 18C936B05B4; Mon, 30 Nov 2026 10:09:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C8E16B05B6; Mon, 30 Nov 2026 10:09:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D04B26B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:09:43 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5AABD160AAF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:09:43 +0000 (UTC)
X-FDA: 85492119846.23.B2EFFDF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 8E27D40016
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:09:41 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XOr+QhcH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796051381;
	b=GaiJT3LkCY0Cv23HSYggVJePTQi4C5aMeDPuhl8heGorapk6/YIUaD8RKd3Pvqi3Q28mVk
	T2UERrP98R25HDWXaTMlej2ydY9o6/EJm7luPQT2r8XblKINM2S20tPzUtrEELqLx5xVsy
	9garity5k196Si/lFOpwrDqCO2Zf62w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796051381;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UDV4HRMLvwJ1r1miq4Qfie5ML6r3VKKvYtqNwyIi4bY=;
	b=qHsC0Nh7Ll8yCg1D9goCfKe0ZgpNy+aRLBX1JXhYOdqI0nssInA4y/4vSt9pMqBLGSdz5Z
	m+IPDcWFUNSB9a4wkDs8LIdRD1viClCe8Elaf0XxnBWABnOWAp/iKDVFxGl8A3kLlZghZs
	JoL7heGGl3hcDd0t6rGNt9JpVMMv28o=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XOr+QhcH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B33D342B1F;
	Mon, 30 Nov 2026 15:09:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EE3C1F0089B;
	Mon, 30 Nov 2026 15:09:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051380;
	bh=UDV4HRMLvwJ1r1miq4Qfie5ML6r3VKKvYtqNwyIi4bY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XOr+QhcHhh7AfWla3om2zHcLtdz5bJiCsyLPBxkhWbco/xIcW8YkffsNUZzM+SBD9
	 w/2bSdrsbgCuc+G6lN+Z310ysEqlFFVcUyycgP6PfPKOPpDsGswhZrcdOWnZCkSpfC
	 Fob22GCo/1cxOf4uDyRe3Qai1UyO4HRv15StpGldeA3bimYcX9vGr/bVF8EHAmuUjm
	 74GtZ1Yiv+08XIjeuonxVXM0kgEM+ppat+6N6NH4pbjFWFWBdNWxjEFJNqxWCpUJm2
	 F5xiJlNGkLi0oU2+T7Y/y92IuLH34QhfkIf8biUT+GsUxPiZ7yffjhc1bgmDrCp9L8
	 wwiMufW19jYJw==
Message-ID: <sashiko-outbox-241460@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 01/14] mm/vmalloc: support vmalloc-backed VM_SPARSE
 areas
Reply-To: sashiko-reviews@lists.linux.dev
To: "Baoquan He" <baoquan.he@linux.dev>, linux-mm@kvack.org
Cc: akpm@linux-foundation.org, david@kernel.org, chrisl@kernel.org, kasong@tencent.com, urezki@gmail.com, hannes@cmpxchg.org, corbet@lwn.net, nphamcs@gmail.com, baohua@kernel.org, youngjun.park@lge.com, shikemeng@huaweicloud.com, yosry@kernel.org, chengming.zhou@linux.dev, kunwu.chan@gmail.com, klarasmodin@gmail.com, "Baoquan
 He" <hebaoquan@kylinos.cn>
In-Reply-To: <20261129150755.191662-2-baoquan.he@linux.dev>
References: <20261129150755.191662-1-baoquan.he@linux.dev>
 <20261129150755.191662-2-baoquan.he@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 15:09:38 +0000
X-Stat-Signature: mff5w7eocyxm9dqhrn6qfpnjfjtp46b9
X-Rspamd-Queue-Id: 8E27D40016
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796051381-877735
X-HE-Meta: U2FsdGVkX18ltAJO+p4ZPBGaLAntzGNBznzh2qic1FuKBZewXJUeX7F5G3tB0RAwsyhkTl43MjEDnCoPF0trCslMIEynP/Iakukbud6MfC2y1HxEYXXOUbdAeIjXS6JfD49lVkR79dcL4K61iKfKjoy+kWcguuW6aLXVFxT1XrF9nLAtngyeqhNkaEalW02rC/4wkEx+t/BsH5TVK/y7QK6UhlWJx2xZbmSvYM9zwEcr6AZiaAeIS6JFnggAlivCpFI3siKTOudPw9RjvalQFTIOcLQbgB4GZlpmDFmfDpGgIUEJOe3nyv4N94bvspwgBamtN3/VfGnFHJeR7LBGaZJcqGSmeH3Vqymyf/tREYFhU/Mkb26IIErFZ1FUZugqg/auYOMLWbpCTOthpIS82dCsIseJu/elnX6cpBNhn5c+87fHXt5JNArHDcTLiJEL1yPw6eW6QT31ooMVM64AxWhYVt1Ox10r+42kIs8liNJQoH4t/bvsVMWEF4jPDNO8Ycwl0yFC5iojuep+dC8EsXXtJq3UjjSFXwoc+aadmWUbhB1z9Y0cFP2fnyg5hHBoGgtqpEycas5GoyokO/81u0Y4waWM5w8B7rivJKVo0CCnRSZZufdStMYa5QJYr9O9eXEayZeLovq54MNS0im5b7nyUsW6VtC8a1eFIOC5j26zlzgIwnAMdeYwD0ghbTRBsNLldr3MyAOBf3ARjzwgIAipLohjA11E+Y++QcqD/FKs6Txwiu6YWYfPhELG1LmJH/DRFSgrDnZoKbmMScbaRECqJvxCclwtcod/s3e9ES8fBHpLyp0YJgvBwSjeEYPD/iY+PqmGAI/pD1hepFx5AozPbcJRUMQN5qXrXOY8y7et4ManthzeFFu/++gbnR0RESqrMBIQyLeMwQTTrWSGQby8by5DmchCyJwMqm+B8kOlRSm2jzBsoVtGGzDiJAREGeYM4nG1u5qRejK7vOI
 mHEpxpNE
 QATMH8bawWWiahcC747N5xIa28yzdB6sh9tsUNyG/XwAwk5Vzo/ZmLKMIejjvgw7pg1lLiURp8MDipulPGt6/NF8U2LukUH4Vt72Hl9eAvA4G26raQKFH4X/ekp0Y4y56mGemvIn0/N9wEIZpuf3/IGBHCTpF7DvA1P/yuBLn7WKwTaE78sjOgkgDRnhkeZok7YLvTd9trbbYW5o5td2D4e9oNf4G8f3+zVQ/RzhrkNYsL7whKoMpmZToCsnEltpEOBRSBHSQA9x45jMjTH54sFjhcTpvH+dBO0edpxcWRlyoovtpW+PaIa4fXozfozR2zv0/DBRjc4XIwiAK1h6EX7XBKiy9eC7g9aJo+8vFywgDQ2YrkcC8NG9SepThVNNeSy7Z7AmDhZbKo62WDj9RcfQKB2DBs6RnVAegDNrD0DAXsGs6j2NJi0nxtJ4hl2ruYmI1FSqgCEEF3xAzb9EEP3/sbiXKLhU+rldxV/uRB/vqlM+cDBIS8PP2+gDTPSlkv8HMUoiQ+RJLhSU88lKcTST+ucPf+WgdkTexxotd0clU/pf38qTWM24u6xIzdkQw9HMDV4YHcozg4xDy5RiD7af1W+cG9e0uCDn3kX2lMfCF/hNlHXvXzEFRsm5p65vFwUVXg78Q1c9bNROlm7F85yD3OLb0mxKl9XAzV6FEoeYPZzKOK8CF0T/J9gWOasMW29LsHIR1MiVZU1+I4xPgv0dFtfZBxlSy8hqJ0mK+eJbccTTbkzg4+bIfAqCY1/RiUzmDKvdhOxQfWr1CmhHtLzPnu2lSnPDHlk/MUl3Ataig89cyeFNk6w6sVTBsdnCpJVDVhiWRrVICDxtoXUDFRf1aD6JrQFCp64pIszYZlVG+doq8+aRXZUtAJNnmbBj9Fjgflan+x6M73VZktqdnOCifUABaZcZh50M0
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
- [Medium] mm/vmalloc: UAF of area->pages in vm_area_grow_pages() under
  /proc/vmallocinfo
--

commit 2e45495fef5d4025d05ff1c330990787ce60eee4
Author: Baoquan He <hebaoquan@kylinos.cn>

mm/vmalloc: support vmalloc-backed VM_SPARSE areas

This commit introduces vm_area_grow_pages() and vm_area_shrink_pages() to
lazily allocate and release backing pages for VM_SPARSE | VM_ALLOC areas.

> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index ee722162da7c9..4a8c35b958bb9 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
[ ... ]
> @@ -4174,6 +4176,136 @@ static void *__vmalloc_area_node(struct vm_struct=
 *area, gfp_t gfp_mask,
>  	return NULL;
>  }
> =20
> +/**
> + * vm_area_grow_pages - back more of a sparse area with pages
> + * @area: area created with %VM_SPARSE | %VM_ALLOC
> + * @end: end of the range to back, %PAGE_SIZE aligned
> + * @gfp: gfp flags for the page allocation
> + *
> + * Allocate and map pages for [@area->nr_pages << PAGE_SHIFT, @end). The
> + * pages are zeroed when %__GFP_ZERO is set. Pages are always backed from
> + * the start of the area, so a grow only extends that range. An @end that
> + * is already backed is a no-op. On failure nothing is mapped and
> + * @area->nr_pages is unchanged.
> + *
> + * The area must be released with vfree(@area->addr). Callers must
> + * serialize calls to this function.
> + *
> + * Return: 0 on success, -errno on failure.
> + */
> +int vm_area_grow_pages(struct vm_struct *area, unsigned long end, gfp_t =
gfp)
> +{
> +	unsigned long start =3D (unsigned long)area->nr_pages << PAGE_SHIFT;
> +	unsigned long addr =3D (unsigned long)area->addr;
> +	unsigned long nr_pages, nr_allocated, nr_end, cap;
> +	gfp_t nested_gfp =3D (gfp & GFP_RECLAIM_MASK) | __GFP_ZERO;
> +	struct vmap_node *vn;
> +	struct page **pages;
> +	unsigned int flags;
> +	int ret;
> +
> +	might_sleep();
> +
> +	if (WARN_ON_ONCE(!(area->flags & VM_ALLOC) ||
> +			 !(area->flags & VM_SPARSE)))
> +		return -EINVAL;
> +	if (WARN_ON_ONCE(!IS_ALIGNED(end, PAGE_SIZE)))
> +		return -EINVAL;
> +	if (WARN_ON_ONCE(end > get_vm_area_size(area)))
> +		return -EINVAL;
> +	if (end <=3D start)
> +		return 0;
> +	if ((end - start) >> PAGE_SHIFT > totalram_pages())
> +		return -E2BIG;
> +
> +	nr_end =3D end >> PAGE_SHIFT;
> +	cap =3D roundup_pow_of_two(nr_end);
> +	pages =3D kvrealloc(area->pages, cap * sizeof(*area->pages),
> +			  nested_gfp);
> +	if (!pages)
> +		return -ENOMEM;
> +	area->pages =3D pages;

[Severity: Medium]
Can a concurrent /proc/vmallocinfo reader dereference freed memory in
area->pages when a partially backed area grows across a capacity boundary?

Once the first vm_area_grow_pages() sets area->nr_pages, show_busy_info()
and show_numa_info() walk area->pages[0 .. area->nr_pages - 1] under
vn->busy.lock:

mm/vmalloc.c:show_numa_info() {
    ...
	for (i =3D 0; i < v->nr_pages; i +=3D step)
		counters[page_to_nid(v->pages[i])] +=3D step;
    ...
}

On a later grow that reallocates the array, kvrealloc() frees the old
area->pages buffer via kfree() or vfree() before returning, while
area->nr_pages is still non-zero and vn->busy.lock is not held:

CPU0                                  CPU1
vm_area_grow_pages()
  kvrealloc(area->pages, ...)
    /* allocates new buffer */
    /* frees old area->pages */
                                      vmalloc_info_show()
                                        show_busy_info()
                                          spin_lock(&vn->busy.lock)
                                          show_numa_info(m, v)
                                            page_to_nid(v->pages[i])
                                              <-- use-after-free
  area->pages =3D pages;

Allocating the new array separately, copying the existing pointers,
swapping area->pages under vn->busy.lock, and only then freeing the old
array would avoid freeing area->pages under concurrent readers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129150755.1916=
62-1-baoquan.he@linux.dev?part=3D1

