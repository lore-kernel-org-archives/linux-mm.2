Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99074606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 01:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OONIjNr+
Received: by kanga.kvack.org (Postfix)
	id AE2776B05B8; Mon,  7 Dec 2026 20:49:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A92836B05B9; Mon,  7 Dec 2026 20:49:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 981536B05BA; Mon,  7 Dec 2026 20:49:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 657406B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:49:10 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 460F0120A77
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:49:09 +0000 (UTC)
X-FDA: 85519132818.24.E586A1C
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	by imf07.hostedemail.com (Postfix) with ESMTP id 170ED40007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:49:05 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=OONIjNr+;
	spf=pass (imf07.hostedemail.com: domain of fengwei_yin@linux.alibaba.com designates 115.124.30.119 as permitted sender) smtp.mailfrom=fengwei_yin@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796694547;
	b=e9AZRq288xielQT4MIxZ2j79N/cTwaJ0f3NgSmt3N+CAspnamBVZTaVCp4lgrKGGYE6hHT
	lmkAJm+UJ4+a9yYpW8FGoW7+eKXLyq1plHjHGD6A9VHDGbPeXdDobwhqCEt6wNpWxM4g5H
	l0pIJJZzigQdsoda4Ea7H7xUqWa2Ssg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796694547;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FUrvd67B70NFP8/+7Qb1CIO2G2YfFIq5W8HqUprb1+Y=;
	b=T16iFXcAoKfUbGI5RpWFnjeKBjrI2/MVII7h107fc0xtTM0K+RXuFcrH9Fwg/gZDIxSI7/
	FJamiqFfmtnIOm2r2ehlWfS7IVqkzZRVoh20XB91xYU+pfchWZaAA4shYq03TGHfDOdv4i
	GftypYkoHvcsXuEDef2873so9Qj5miM=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=OONIjNr+;
	spf=pass (imf07.hostedemail.com: domain of fengwei_yin@linux.alibaba.com designates 115.124.30.119 as permitted sender) smtp.mailfrom=fengwei_yin@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796694542; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=FUrvd67B70NFP8/+7Qb1CIO2G2YfFIq5W8HqUprb1+Y=;
	b=OONIjNr+f2z7UR7MM+lQ+7sRtr/eJDO63tk8wUKg1YNseSZHo+xjdEUFZy/qsw/TePIZnKlQG6wKBV6RNsIj/8w1xa9qBREGUY1dvSTK/X9xzj/H2UgsFhKbFKWiH7sp9CvjeFIEFWQF6gBd2Ly7KepOEC3kp0fA/XRWDPavsiw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=fengwei_yin@linux.alibaba.com;NM=1;PH=DS;RN=42;SR=0;TI=SMTPD_---0XGe-0Kn_1796694535;
Received: from U-V2QX163P-2032.local(mailfrom:fengwei_yin@linux.alibaba.com fp:SMTPD_---0XGe-0Kn_1796694535 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 09:48:57 +0800
Date: Tue, 8 Dec 2026 09:48:55 +0800
From: YinFengwei <fengwei_yin@linux.alibaba.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Cenk Yilmaz <cenk@deepfinresearch.com>,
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
Message-ID: <axdiBzPmIHfhV2bb@U-V2QX163P-2032.local>
References: <20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org>
 <20261201-file_folio_flush-v2-1-994d587aec8e@kernel.org>
 <axYoKCwjbuCTFRfP@U-V2QX163P-2032.local>
 <9a405012-8bd5-40b8-9c89-db0d2decaf5f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9a405012-8bd5-40b8-9c89-db0d2decaf5f@kernel.org>
X-Stat-Signature: s6a7xjr5pehj8jt96jeo7asu7xnbxxix
X-Rspam-User:
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 170ED40007
X-Rspamd-Server: rspam01
X-HE-Tag: 1796694545-113950
X-HE-Meta: U2FsdGVkX1/NtOm1fv2zD0tZmRYZz0MaiYBfFQCmCcW5E4+ykzk5CzldAwke12VMYHd144Bwy0E/JFas1XnZF27qjpEbsm9aEV+10UeJKhOT1pUwBZlZYxKyX1soMK0nYy1boxmkQPaZ6ZFaJlLWsdBOPWR8Dlv/kXa/1mhqsO21NK/2lr10qXrm23i9ZCTvj14oroNbvGs7Jspg2uxWnOyfDjiLZYpDdwwJ0p8SSCTNhjPMxEjwZuNascBm0vtMry5Ane3qn1YjKh9iJWtD/500+DHqmvS7AW3ClgmNt1Inwj/k+8DBkW4HoJellhYYf+g3Iymss5ngVwraNR1YaabSQtLByCyF1Z0iqeP/mmII4guWGhzlPhOohMozWAmJogWU8yBKXO5bl5erhuFWntiN3CLopHqyTRjC3eJrVDcPD93o0+j75qmlW4nmEXwE9mdxDldF9XrmPIag3hb26NTlsiqZsKKJ9zzqNXNKQS4b46pYy7K5Ke6ZosYT4cSwK0ayQQj1a8ENSrkxd0MGi6ZG2bYo4RljW8ekhiChDKsnZb6r8q2T2tjAqhwjc2UCTf5TBnlPFeMykyLYsHTSHnN0dimtilB9tH+AAZvHIAOqf/DHZqmlMBi0ZmIR0HbYxkX0a+eYG0/aFre7qzZlb8ymXfZeErey11z21o2igF+ppjudwRqfPj2wf4QJpl5PPC0tTCA64SLHVIao24yOM8O7d9k7sQl0BZnbwxSP/8hdrxrcMv+k40jiVdu19G+sBZWIoE/EO7qaygYdAOUAXbQSD1KgOvi/mttnFJ7nA6WLwLpVPasS39/U/kpZ8iQGK+O1h959r8nPdz57KvmPn/Ii0iB2YfoJrX1Xzd81DArTS0aD0K/WQzTid+QqVWyBoTv4ecWaZS1aWrx68YWdUzdQlKsSqZP99nXNno8hCBnWmnCKm62+qL8ZJH38xI2rRuJuA+FxMZ6e5A42H6V
 4eMh1B+V
 jrZI0oxlYmWhqIUg7xvBHI0KUH/uXme49IBAf7jQheyySiOfDg0CtANnvkE0hRdcgtiwR8U4ebkLZgzSyJaMJPvSGJAzc+N20kbUYH1amA0Y4NOLH381E3FFoXCOTnCSQs7+LH66LJvOyAVGJG/ijO/bslbyTGVKNJJg2QydYGMvpqurcP+a0j92wV1qNIPcLbE/EdW4jllMpZDrQedMOiNiu8JMbowvvVNeCSb+XxYKK7FCXisoBR9nWL6kvjiAq6TWZzZ8QclfF1jST94sUaGnpmpauee9EZHHd7JEipYFMCh02pnXbIp5zxDcrW1UjHD4HXjxWGd5496yHjSC5GtVraVGZhH54Qbl1cPip5+ITZbGuROaRAr3ifjToSPtWjfK8IM0nSsdiI8yy0Qc8nABYjCj9eglGgSKGaPR8J9wzoxIX/ur3m+CDeoUjhjRs/6wv5CgjClUBDGNQOOjt2q4x4vjKdF4bsuS+nLqzGVBeE3MdFQvx05ewPMuXxmh2K/LhkQpA1pWX9lGJH/SHfWv7zf598LxkrnZAYNZk3lVPY0eEb+EnD1M3NsXH6zCIxJvxdabfg8r6FLU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:11:45AM +0100, David Hildenbrand (Arm) wrote:
> On 12/7/26 04:29, YinFengwei wrote:
> > On Tue, Dec 01, 2026 at 05:25:05PM +0100, David Hildenbrand (Arm) wrote:
> >> When reclaim discards a lazyfree folio, it clears the PTE but delays the
> >> TLB flush. Until flushed, mapping a new folio into the now-none PTE
> >> can leave some CPUs still reading from the old folio while others
> >> already write to the new folio.
> >>
> >> This is hard to trigger in practice and would mostly look like a weird
> >> use-after-free bug in an allocator that uses MADV_FREE, but it can be
> >> reproduced reliably with three threads pinned to different CPUs:
> >>
> >> (1) Thread A populates the pages, MADV_FREE's them and then
> >>     MADV_PAGEOUT's them.
> >> (2) Thread B reads all pages to keep TLB entries cached and verifies the
> >>     content of pages published by thread C.
> >> (3) Thread C waits until mincore() indicates that a page is no longer
> >>     present, writes a new value to it, and publishes it to thread B.
> >>
> >> Thread B can then read the old value after the new folio was mapped and
> >> the content updated.
> >>
> >> One way to handle it would be adding conditional flushes to
> >> do_anonymous_page(), migrate_vma_insert_page(), UFFDIO_COPY and
> >> UFFDIO_MOVE ... essentially anywhere we install new anonymous folios,
> >> which would mean that these places flush quite frequently on concurrent
> >> reclaim.
> >>
> >> To perform targeted flushes, we'd have to keep some PTE markers behind,
> >> which is also rather nasty and not an easy fix.
> >>
> >> So let's not defer the TLB flush for lazyfree folios, which includes
> >> folios in VM_DROPPABLE mappings.
> >>
> >> To avoid flushing if the folio was redirtied or has additional
> >> references, perform all non-deferred TLB flushes only once we know that
> >> we won't restore the PTEs, right before removing the rmap.
> >>
> >> The downside is that we no longer batch TLB flushes when discarding
> >> lazyfree folios, which harms performance, but is the right thing to do
> >> for now.
> >>
> >> Fixes: 854e9ed09ded ("mm: support madvise(MADV_FREE)")
> >> Cc: stable@vger.kernel.org
> >> Acked-by: Zi Yan <ziy@nvidia.com>
> >> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> >> ---
> >>  mm/rmap.c | 14 ++++++++++++--
> >>  1 file changed, 12 insertions(+), 2 deletions(-)
> >>
> >> diff --git a/mm/rmap.c b/mm/rmap.c
> >> index 038435994b99a..7459722d22d9f 100644
> >> --- a/mm/rmap.c
> >> +++ b/mm/rmap.c
> >> @@ -2218,6 +2218,7 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
> >>  	struct mmu_notifier_range range;
> >>  	enum ttu_flags flags = (enum ttu_flags)(long)arg;
> >>  	unsigned long nr_pages = 1, end_addr;
> >> +	bool flush;
> >>  	unsigned long pfn;
> >>  	int ptes = 0;
> >>  
> >> @@ -2243,6 +2244,7 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
> >>  
> >>  	while (page_vma_mapped_walk(&pvmw)) {
> >>  		nr_pages = 1;
> >> +		flush = false;
> >>  
> >>  		/*
> >>  		 * If the folio is in an mlock()d vma, we must not swap it out.
> >> @@ -2329,11 +2331,17 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
> >>  			 * architecture must guarantee that a clear->dirty
> >>  			 * transition on a cached TLB entry is written through
> >>  			 * and traps if the PTE is unmapped.
> >> +			 *
> >> +			 * If we don't defer the flush, we flush only once we
> >> +			 * know that we won't restore the PTEs below. We never
> >> +			 * defer the flush for lazyfree folios: if we discard
> >> +			 * them, the PTE will be none, and a page fault could
> >> +			 * map a new folio while stale TLB entries still exist.
> >>  			 */
> >> -			if (should_defer_flush(mm, flags))
> >> +			if (!folio_test_lazyfree(folio) && should_defer_flush(mm, flags))
> >>  				set_tlb_ubc_flush_pending(mm, pteval, address, end_addr);
> >>  			else
> >> -				flush_tlb_range(vma, address, end_addr);
> >> +				flush = true;
> >>  			if (pte_dirty(pteval))
> >>  				folio_mark_dirty(folio);
> > Dumb question:
> > For the arch which doesn't support ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH, coud
> > we delay tlb flush after the pte_dirty() check?
> > 
> > My understanding is that the ditry state of folio could be lost if other CPU
> > ditry the clean folio through stale TLB entry after the pte_ditry() check but
> > before the TLB flush.
> 
> Note that pte_dirty() operates on the pteval we already obtained through
> get_and_clear_ptes().
> 
> So the order doesn't matter.
> 
> The important part is that get_and_clear_ptes() makes sure that that dirty bit
> cannot get lost and that we flush before folio_remove_rmap_ptes() while holding
> the PTL.
Yes. Before folio_remove_rmap_ptes with PTL is key. Thanks a lot for
detail explaination.

Regards
Yin, Fengwei

> 
> As long as we flush before the folio_remove_rmap_ptes() under page table lock,
> writeback code will spot the folio is mapped and try walking the page tables to
> rw-protect.
> 
> -- 
> Cheers,
> 
> David

