Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE2FC606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 03:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=mxqcZCwh
Received: by kanga.kvack.org (Postfix)
	id 630B46B05B0; Sun,  6 Dec 2026 22:29:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6085E6B05B1; Sun,  6 Dec 2026 22:29:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 51F266B05B2; Sun,  6 Dec 2026 22:29:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 259C56B05B0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:29:57 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A16C81C430F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:29:56 +0000 (UTC)
X-FDA: 85515757992.13.39A6F77
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	by imf06.hostedemail.com (Postfix) with ESMTP id 7C079180005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:29:52 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=mxqcZCwh;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf06.hostedemail.com: domain of fengwei_yin@linux.alibaba.com designates 115.124.30.119 as permitted sender) smtp.mailfrom=fengwei_yin@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796614194;
	b=UF1x6MdQL05J9lxdmhKbgzZZLECkw65mRHRa9uMGqclQTTOwV38Xu9sUX3zlrNM4sJuG3D
	cr379enFltnEjDnvglmXRtlpNB6cyIPnGOvThj60pb8rwCzCOIgWIGMR7VlTrylHi5Jb5e
	4wNtR9zycT72d3m32fvTaqGzxtW/U0M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796614194;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8C3e3v60Wr8BgLi7AkRHtLIUwvPAEmtZtW9wlzaFyMI=;
	b=sJjSgCQYRQa88gFzPmrsqD72k9QybVjDcj244hHPBhL+8NNXGdCmf7IbVC7uY9/5J0i0Ec
	UXvjY6MUqcQR808ZxeB0XqcGlUQUjB5XJFYrqZrECjTk+c15KJqo6RSp3iY0i96vX+ybcE
	3ERvoCJSHkHpLERFCTrK9To1AMNQfq4=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=mxqcZCwh;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf06.hostedemail.com: domain of fengwei_yin@linux.alibaba.com designates 115.124.30.119 as permitted sender) smtp.mailfrom=fengwei_yin@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796614189; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=8C3e3v60Wr8BgLi7AkRHtLIUwvPAEmtZtW9wlzaFyMI=;
	b=mxqcZCwhM3Mf3dUY5/p0VA1ECJ65xMz3EKPZR5CiFsl5Iyugk8b45NJ00zgGH/su2SeSxeiaYWgF27KNlW8zeJQoV79/MM8+4w4hSjDALKFKiRtJ3DtP52JrnTdw0ErTVYoC7+Z5F5tTeoSbX4qFdlt/a9ZniG4loqz9t7mAnZw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R971e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=fengwei_yin@linux.alibaba.com;NM=1;PH=DS;RN=42;SR=0;TI=SMTPD_---0XGN2wXS_1796614185;
Received: from U-V2QX163P-2032.local(mailfrom:fengwei_yin@linux.alibaba.com fp:SMTPD_---0XGN2wXS_1796614185 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 11:29:47 +0800
Date: Mon, 7 Dec 2026 11:29:44 +0800
From: YinFengwei <fengwei_yin@linux.alibaba.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Cenk =?iso-8859-1?Q?Yilmaz?= <cenk@deepfinresearch.com>,
	Zhang Peng <zippermonkey@icloud.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>, Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>, Mel Gorman <mgorman@suse.de>,
	Sasha Levin <sasha.levin@oracle.com>,
	Ingo Molnar <mingo@kernel.org>, Peter Xu <peterx@redhat.com>,
	Hugh Dickins <hughd@google.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Thomas Gleixner <tglx@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mm/rmap: don't defer TLB flushes when unmapping
 lazyfree folios
Message-ID: <axYoKCwjbuCTFRfP@U-V2QX163P-2032.local>
References: <20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org>
 <20261201-file_folio_flush-v2-1-994d587aec8e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-file_folio_flush-v2-1-994d587aec8e@kernel.org>
X-Rspamd-Queue-Id: 7C079180005
X-Stat-Signature: 1a8gns5ajr9zphxahi8gefit6qpk7ij4
X-Rspam-User:
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796614192-178597
X-HE-Meta: U2FsdGVkX1+D/Jlvp8pZS5d2F8WSwpkavZfiaQGKkzoY4QG3JdRqeZGehRtuUtsoO+Faw1UpP1yk7z5CcUR1c+AX4st+m+GqLrwn5T1eTwFuu35s3G9gOmHvgyoRPIzSE2XEg6GAYCmSJdTV32+L1lj+psCA/m+J2f+xhk8TetAQfgtQGIttaTRXwXEKcs4MiM74LNOdzNPSbQqVt+zNZ4LX63Wwfj5srsGqBDKsxz7+AEMci3QpQIZ2UBzXwmFVi5upPHl9J+lADRWRe9P8x7saw0XucT+AGpGCTm4ESGup00ovlSNfR1ZU3ohH9/s2HQqpAnNeOp4TvLFn6EcC4pCXohr0VeBHEIGa5/CRjXmBJ4TTU2gIbF3KU7j3LeR52EC6IFkDF1hJlVg1gf9+/Ak4sH+twffkVkAQudvDmFE7jje8uI58wVn/RWe+82XEQQR+GuxUNDV+Jdlq4ktZdeZtXBPEFbC4Vq2ty+wHyi+tgrpu3w5Kq8hpplybUPmR/oyZE4C7z/KfujtH6noRRYm3DuaXN846B4n7cuKTz9EfFpzfC1w+9qBznCowGKzSu1HSJZwHG4y+MLhB3UBZVfNy/hAG26SalcGbIFdqQ+tI1hpsMUMGgd8oLeFF2DEv2O2+N1jJCIkVsoQSe8UnBLWvofRX49dzOuGOxtKDwLL0EEIRgjHVqI8NIfOW9H1cFrqjcLvw6XH2x58xBYqwD+xwTmPLY9UTjFjnitPWL87od3AfYUVZivnS4ySF2bRAmgxdy+ZVVzQcyGqzTk2a+RGGNo+G+UG2+cdd4t7tjDGUT/u2bGJEM+CM06JSaol+N5eeV/vmiWCJbVTGl3S3FBfYj8f9h04IrCdBJeSQNrqr746yChzkpX0CwpXu1cUg5fJh7LZ81PXvnE7bw+LNWV4xKPWqPjxR7qpG8HWCCfuCMnEkUuwG7QW0Tx9V77TLWMAE/VR5JAKHoflEDFl
 AzfBvTT8
 JLeO/xrThu/2t55CMUER03TAHK/ZW7fb7/RT7EFoXWYxVr6jSikVyRDlpx2o4J0FhiyP6N9HukaSeFlaM6HBDkw1+B0YwMKHDiJ422oI0K2RUxBrUdKCTw5j1iA/uP+jBhpWd9tTZhMMna7RFzI08w7XFl5uWOuXRV6LK3F9lpAiYA3bRBrDoOk001UNlJonHp/gkyZL5ERDu+lbY6VQN6G11J0TSsglPtVVNOcDLQ47AX9MZrNx0byFm8koRAydp6w6bT3lu4aJuLJUJKmWbN8AC69fv/gqWKMXQec9SEGq5kykiD++sUlEcbRRda/OXyhczDFC6TJx8r0RukMlyxF32O30ZbuHpPyEtgjArg1Cv/Cppd2dn2UtqD+XvV/ccCldazz/eGojGfkP/h3DwhafyCWS4AxZiz9p9y44yh5XD8YAL7gdCDgE0YiSDHOKZS3eAglm3MAhJggLGWGVgdWDUJFQi1vX7UiURmHKj1NTdn//eryzVsokRU8/5EJIfFHA3CAibCwoitWIpk64L7rkWLSBAQBlj9+yeUTT+67ROSq8Pp2wVK8ZfCoh/TkKzovTSPBUyJQ7X989db9jPorsS3BV4jDWT3yeac8aLnoaa2SM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 05:25:05PM +0100, David Hildenbrand (Arm) wrote:
> When reclaim discards a lazyfree folio, it clears the PTE but delays the
> TLB flush. Until flushed, mapping a new folio into the now-none PTE
> can leave some CPUs still reading from the old folio while others
> already write to the new folio.
> 
> This is hard to trigger in practice and would mostly look like a weird
> use-after-free bug in an allocator that uses MADV_FREE, but it can be
> reproduced reliably with three threads pinned to different CPUs:
> 
> (1) Thread A populates the pages, MADV_FREE's them and then
>     MADV_PAGEOUT's them.
> (2) Thread B reads all pages to keep TLB entries cached and verifies the
>     content of pages published by thread C.
> (3) Thread C waits until mincore() indicates that a page is no longer
>     present, writes a new value to it, and publishes it to thread B.
> 
> Thread B can then read the old value after the new folio was mapped and
> the content updated.
> 
> One way to handle it would be adding conditional flushes to
> do_anonymous_page(), migrate_vma_insert_page(), UFFDIO_COPY and
> UFFDIO_MOVE ... essentially anywhere we install new anonymous folios,
> which would mean that these places flush quite frequently on concurrent
> reclaim.
> 
> To perform targeted flushes, we'd have to keep some PTE markers behind,
> which is also rather nasty and not an easy fix.
> 
> So let's not defer the TLB flush for lazyfree folios, which includes
> folios in VM_DROPPABLE mappings.
> 
> To avoid flushing if the folio was redirtied or has additional
> references, perform all non-deferred TLB flushes only once we know that
> we won't restore the PTEs, right before removing the rmap.
> 
> The downside is that we no longer batch TLB flushes when discarding
> lazyfree folios, which harms performance, but is the right thing to do
> for now.
> 
> Fixes: 854e9ed09ded ("mm: support madvise(MADV_FREE)")
> Cc: stable@vger.kernel.org
> Acked-by: Zi Yan <ziy@nvidia.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/rmap.c | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/rmap.c b/mm/rmap.c
> index 038435994b99a..7459722d22d9f 100644
> --- a/mm/rmap.c
> +++ b/mm/rmap.c
> @@ -2218,6 +2218,7 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
>  	struct mmu_notifier_range range;
>  	enum ttu_flags flags = (enum ttu_flags)(long)arg;
>  	unsigned long nr_pages = 1, end_addr;
> +	bool flush;
>  	unsigned long pfn;
>  	int ptes = 0;
>  
> @@ -2243,6 +2244,7 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
>  
>  	while (page_vma_mapped_walk(&pvmw)) {
>  		nr_pages = 1;
> +		flush = false;
>  
>  		/*
>  		 * If the folio is in an mlock()d vma, we must not swap it out.
> @@ -2329,11 +2331,17 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
>  			 * architecture must guarantee that a clear->dirty
>  			 * transition on a cached TLB entry is written through
>  			 * and traps if the PTE is unmapped.
> +			 *
> +			 * If we don't defer the flush, we flush only once we
> +			 * know that we won't restore the PTEs below. We never
> +			 * defer the flush for lazyfree folios: if we discard
> +			 * them, the PTE will be none, and a page fault could
> +			 * map a new folio while stale TLB entries still exist.
>  			 */
> -			if (should_defer_flush(mm, flags))
> +			if (!folio_test_lazyfree(folio) && should_defer_flush(mm, flags))
>  				set_tlb_ubc_flush_pending(mm, pteval, address, end_addr);
>  			else
> -				flush_tlb_range(vma, address, end_addr);
> +				flush = true;
>  			if (pte_dirty(pteval))
>  				folio_mark_dirty(folio);
Dumb question:
For the arch which doesn't support ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH, coud
we delay tlb flush after the pte_dirty() check?

My understanding is that the ditry state of folio could be lost if other CPU
ditry the clean folio through stale TLB entry after the pte_ditry() check but
before the TLB flush.

Regards
Yin, Fengwei

