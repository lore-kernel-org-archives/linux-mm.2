Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23DA1606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uOCN523E
Received: by kanga.kvack.org (Postfix)
	id 40F4D6B05C1; Mon, 14 Dec 2026 05:56:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E62A6B05C2; Mon, 14 Dec 2026 05:56:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2FDB46B05C3; Mon, 14 Dec 2026 05:56:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EBB186B05C1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:55:59 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7E1C91A02C3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:55:59 +0000 (UTC)
X-FDA: 85542283638.08.C7AC3B6
Received: from mta1.migadu.com (out-50.mta1.migadu.com [95.215.58.50])
	by imf09.hostedemail.com (Postfix) with ESMTP id 75B32140006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:55:57 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=uOCN523E;
	spf=pass (imf09.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.50 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797245757;
	b=7oZsCixyJiJBBPNlS2bzhyg+ryUMjy/jPn0Do6DlxDe54UAM7fqRt7Ifvmcz8fUzoBPwTR
	t0Sacl5rWc3gfWmNB28kNRx0g+KhC0/aaFuiQx6mqAQj4nzDC4fpelSrOt1xxhILyfLRLU
	ogRX+Z496a+kckG4pbVbLrJfyRZ3S/0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797245757;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Hq2RR30Ubm7vu0dDwIQaV2o8wuSOrJ54IDVVgrtTx90=;
	b=CZMo3bu1aEGdL+x8WcGaw/KcNBNguoX71as0oTgOtA/0t6W+Xns0Oc1b5j3e7Nt7BR9ydo
	Cii2iRiSbgcllRwlPgWz1ZBX7jTtMqbwfENFRiUQQdF3r+TKiUlMkeKdWNpJ8p30DrRkmC
	WgjnDxUBakVrzYJcY0rj6V/MtpgPrek=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=uOCN523E;
	spf=pass (imf09.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.50 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9UMIRo7poVI7xMN3PIZW+bmQDPOskz307zFIaU2JDvI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797245756; v=1; x=1797850556;
 b=uOCN523E2j5A2oo7W1aFV9WPa73rV9BdVQkpdp1kUZLsBipeOcZXKm4QnwRPcOCC4vY8W90A
 qVlmorqHmB+I+b0c+pwsPxXsLDwSAtvxOdE4uKSY7+zTtyiMwdJWrCdlJ15N1XFr+RngWIkPmN1
 xjIXBAu5NPZ/Pa1YtDEBmt1Y=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 8b312b46e08f1722;
	Mon, 14 Dec 2026 10:55:56 +0000
X-Mizu-Trace-ID: 8b312b46e08f1722
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev,
	david@kernel.org
Cc: chengming.zhou@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	tujinjiang@huawei.com
Subject: Re: [PATCH v3 4/6] ksm: add only_merge_zero_pages to merge only empty anonymous pages
Date: Mon, 14 Dec 2026 18:55:48 +0800
Message-Id: <20261214105548.407350-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214104219.403744-1-xu.xin@linux.dev>
References: <20261214104219.403744-1-xu.xin@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=y
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 75B32140006
X-Rspam-User:
X-Stat-Signature: 3ihpitgmuh6dx339u5cskxagnfzw198n
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797245757-87309
X-HE-Meta: U2FsdGVkX1/yLH2xS2bROSvXBXpbxqQ8R2eNbutxeXSGtePvWWyrXzJXnni3eYsXAIRxLVRrZCe74zP4H0+g3WvOwX/y13J5xf3qiC6LkSjlSAopP1pOomX+3jPkVqr5EvDoCNCexBp59/bmvKbcXwFoaCJqeua9eO4qq37UH9EfMHbFL2SKGZbOKi/+uJnz/066kXp4+WIhok2S8nBWFkXF0gfY14VnQ8QJK8lvsiZozqmkfvKMHo/1TX2vZ4dY59EpFxDkWraDIuIyiiUo1BvPzPetj0L1pEV3QZ5ofYxKeWVbDnM0KyKxUPbVS0xSmhFJoNpr5MknyApOf0Psl1kAuIMTHe/mbPFhUnjr2Ja32pkqmqcq1PCemGPX1uXHesJLge+rrpN2zUBAxp6OnMU4Q4CL2lNZBOqDHdUk8ubYdmgxAWqiyp2OjezdZ5METK4GBzDVrFBBVjRK1Lev6hMO0UoHZSsMgzNjXmqESLmR8kdETSzuRThvW2xv3SyShdx9qGxcl5cZvgy8dmAHw8PCNWiO5dCcl81nFRnS/G/DPGqWGYbybKxgCAXVFTi7r3fDiH8aX3hEWbGLzo8w5AZyph3fxLdRuZFfKfhAuo4/tzSJjhLAImaucpagg698Z54GTzDOoqm/O34v0c9uHztq1754hGpii2yO2neu7hw4qD+oZW7gzFoF62+TeBIjJ7qdpp8HI2sx0nWkBkmG77wZ0XJXqc1WQdX5rQl4gq5r2Ux7Yjoje0CUdX4gHkc5S48EzSQzXfpgWPNrb75TNUE5URJkQo/7NWs4z2fvugVANUOGnBXrFnYGyl1RtFSaAx8zas5PPhaA73xeZaJTDmmKojn+x9QkwjA7aLp7gl3fL/WVqYQV3ypZM9YnDH6tVnPD1nof7X7A2L7/r5t7zksdSt1oUdKRX8MfzQwt13UYiQ5CiIZv56SvfnEnkD3vp+NxRnUAU90WMqpN5lx
 wrUBXw76
 2htzi2OE+Kna325H6gl1QM5uHouFwjaLZlyrGA6ionjBU3gwheMJExCBWxmEdFEc4IK8fYwdCeFZ/96aXGFxBAzCezigDTjBqXy4BsZHug3ojNW97pdzsOOfIx0YCwr5HFikxr39iTmZ/v/VlcVStxAfdLKsmlF8ye9RizvIBI8M9Rc8metfCUXZJ2WmspRux+JCXExM+2p5/PQENX1EZaN7LKgdD/IDYPNyZfIFYICki8/+FKb3AjIrkiijFpxjSCAJA6c9yi/jABKOZMa8KdG+YBSQdsfboiajcMl+yniBd8BTH7xQUdEo8vA4XXNO30QeGbILK4p8XWi4p8atzg+e0EzB3qHg8LBBeVQE8YkQ1ZWAMYw64SZj3p2PrqA3wPIO+4lNUGjmyUVOU1YcFrVwZNz+A1gbx9Ym8+g2zDmisgdJ6B1ZK/MEuFHbMQH0FjZKiaBKQJEsbPwIeBTsKO0o3ooG75c5J5LDi3cshCklCfN3tEb+VMDdTjzMlyrOvU79YjFVe1Rz4A/U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> diff --git a/mm/ksm.c b/mm/ksm.c
> index bf8ef2df1d04..db05db980314 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -297,6 +297,13 @@ static unsigned int zero_checksum __read_mostly;
>  /* Whether to merge empty (zeroed) pages with actual zero pages */
>  static bool ksm_use_zero_pages __read_mostly;
>  
> +/*
> + * When set, ksmd only merges empty (zeroed) anonymous pages with the kernel
> + * zero page and skips the stable/unstable tree entirely for pages that carry
> + * data. This requires ksm_use_zero_pages to be enabled.
> + */
> +static bool ksm_only_merge_zero_pages __read_mostly;
> +
>  /* Skip pages that couldn't be de-duplicated previously */
>  /* Default to true at least temporarily, for testing */
>  static bool ksm_smart_scan = true;
> @@ -1657,6 +1664,23 @@ static int try_to_merge_with_zero_page(struct ksm_rmap_item *rmap_item,
>  	return err;
>  }
>  
> +static void direct_merge_with_zero_page(struct mm_struct *mm,
> +					 unsigned long addr,
> +					 struct page *page)
> +{
> +	struct vm_area_struct *vma;
> +
> +	mmap_read_lock(mm);
> +	vma = find_mergeable_vma(mm, addr);
> +	if (vma) {
> +		int err = try_to_merge_one_page(vma, addr, page,
> +					    ZERO_PAGE(addr));
> +		trace_ksm_merge_one_page(page_to_pfn(ZERO_PAGE(addr)),
> +					 NULL, mm, err);
> +	}
> +	mmap_read_unlock(mm);
> +}
> +
>  /*
>   * try_to_merge_with_ksm_page - like try_to_merge_two_pages,
>   * but no new kernel page is allocated: kpage must already be a ksm page.
> @@ -2941,6 +2965,98 @@ static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
>  	return NULL;
>  }
>  
> +static struct page *scan_get_next_page(struct mm_struct **mm,
> +				       unsigned long *addr)
> +{
> +	struct ksm_mm_slot *mm_slot;
> +	struct mm_slot *slot;
> +	struct vm_area_struct *vma;
> +	struct vma_iterator vmi;
> +
> +	if (list_empty(&ksm_mm_head.slot.mm_node))
> +		return NULL;
> +
> +	mm_slot = ksm_scan.mm_slot;
> +	if (scan_should_start_new_cycle()) {
> +		advisor_start_scan();
> +		trace_ksm_start_scan(ksm_scan.seqnr, ksm_rmap_items);
> +
> +		/*
> +		 * A number of pages can hang around indefinitely in per-cpu
> +		 * LRU cache, raised page count preventing write_protect_page
> +		 * from merging them: drain them here as
> +		 * scan_get_next_rmap_item() does.
> +		 */
> +		lru_add_drain_all();
> +
> +		mm_slot = scan_get_first_mm();
> +		if (!mm_slot)
> +			return NULL;
> +next_mm:
> +		ksm_scan.address = 0;
> +	}
> +
> +	slot = &mm_slot->slot;
> +	*mm = slot->mm;
> +	vma_iter_init(&vmi, *mm, ksm_scan.address);
> +
> +	mmap_read_lock(*mm);
> +	if (ksm_test_exit(*mm))
> +		goto no_vmas;
> +
> +	for_each_vma(vmi, vma) {
> +		if (!vma_test(vma, VMA_MERGEABLE_BIT))
> +			continue;
> +		if (ksm_scan.address < vma->vm_start)
> +			ksm_scan.address = vma->vm_start;
> +		if (!vma_has_anon_rmap(vma))
> +			ksm_scan.address = vma->vm_end;
> +
> +		while (ksm_scan.address < vma->vm_end) {
> +			struct page *tmp_page;
> +			struct folio *folio;
> +
> +			if (ksm_test_exit(*mm))
> +				goto no_vmas;
> +
> +			tmp_page = ksm_scan_vma_next_page(vma, ksm_scan.address,
> +							  &ksm_scan.address,
> +							  &folio);
> +			if (tmp_page) {
> +				flush_anon_page(vma, tmp_page, ksm_scan.address);
> +				flush_dcache_page(tmp_page);
> +
> +				*addr = ksm_scan.address;
> +				ksm_scan.address += PAGE_SIZE;
> +				mmap_read_unlock(*mm);
> +				return tmp_page;
> +			}
> +			ksm_scan.address += PAGE_SIZE;
> +			cond_resched();
> +		}
> +	}
> +
> +	if (ksm_test_exit(*mm)) {
> +no_vmas:
> +		ksm_scan.address = 0;
> +	}
> +
> +	ksm_scan_to_next_mm_slot(mm_slot, *mm, ksm_scan.address == 0);
> +
> +	/* Repeat until we've completed scanning the whole list */
> +	mm_slot = ksm_scan.mm_slot;
> +	if (!scan_should_start_new_cycle())
> +		goto next_mm;
> +
> +	advisor_stop_scan();
> +
> +	trace_ksm_stop_scan(ksm_scan.seqnr, ksm_rmap_items);
> +	ksm_scan.seqnr++;
> +	return NULL;
> +}

Hi David,

Following your feedback on v2, v3 completely isolates the merge-only-zero-pages path
into a dedicated scanner (scan_get_next_page()) and a direct-to-zero-page merge helper
(direct_merge_with_zero_page()), without touching cmp_and_merge_page() or the
stable/unstable trees.

Two implementation details I would appreciate your thoughts on:

1. Cycle-granularity mode latching:

   Since both paths share the ksm_scan cursor, switching modes mid-cycle would
   desynchronize scan_get_next_rmap_item()'s rmap_list bookkeeping from the cursor (e.g.,
   rmap_items allocated earlier in the cycle would leak if the zero-page path later frees
   the mm_slot without cleaning them up). Latching the mode at the start of each scan
   cycle (what the patch series do now) keeps both paths completely independent and safe.

2. Separate scanner (the current patches) vs. unified scanner ?

   scan_get_next_page() still duplicates the mm_slot iteration, VMA walk, and cycle
   handling from scan_get_next_rmap_item(). Do you think this split is acceptable for
   clarity, or would you prefer unifying them into a single scanner? My concern is that a
   unified scanner would reintroduce the same mode branching you disliked in v2, just in
   a different place — though I'm happy to unify them in v4 if you think that's cleaner.

Thanks,
Xu Xin



> +
> +static bool ksm_scan_zero_mode;
> +
>  /**
>   * ksm_do_scan  - the ksm scanner main worker function.
>   * @scan_npages:  number of pages we want to scan before we return.
> @@ -2948,15 +3064,32 @@ static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
>  static void ksm_do_scan(unsigned int scan_npages)
>  {
>  	struct ksm_rmap_item *rmap_item;
> +	struct mm_struct *mm;
> +	unsigned long addr;
>  	struct page *page;
>  
>  	while (scan_npages-- && likely(!freezing(current))) {
>  		cond_resched();
> -		rmap_item = scan_get_next_rmap_item(&page);
> -		if (!rmap_item)
> -			return;
> -		cmp_and_merge_page(page, rmap_item);
> -		put_page(page);
> +
> +		/* It's safe to switch scanning-mode only at the start of cycle */
> +		if (scan_should_start_new_cycle())
> +			ksm_scan_zero_mode = ksm_only_merge_zero_pages;
> +
> +		if (ksm_scan_zero_mode) {
> +			page = scan_get_next_page(&mm, &addr);
> +			if (!page)
> +				return;
> +			if (pages_identical(page, ZERO_PAGE(addr)))
> +				direct_merge_with_zero_page(mm, addr, page);
> +			put_page(page);
> +		} else {
> +			rmap_item = scan_get_next_rmap_item(&page);
> +			if (!rmap_item)
> +				return;
> +			cmp_and_merge_page(page, rmap_item);
> +			put_page(page);
> +		}
> +
>  		ksm_pages_scanned++;
>  	}
>  }
> @@ -3837,12 +3970,53 @@ static ssize_t use_zero_pages_store(struct kobject *kobj,
>  	if (err)
>  		return -EINVAL;
>  
> +	mutex_lock(&ksm_thread_mutex);
> +	if (!value && ksm_only_merge_zero_pages) {
> +		mutex_unlock(&ksm_thread_mutex);
> +		return -EBUSY;
> +	}
>  	ksm_use_zero_pages = value;
> +	mutex_unlock(&ksm_thread_mutex);
>  
>  	return count;
>  }
>  KSM_ATTR(use_zero_pages);



