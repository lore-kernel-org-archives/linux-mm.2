Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16DE3606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 18:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w3Vr5Nq9
Received: by kanga.kvack.org (Postfix)
	id 1480E6B05B0; Tue, 29 Dec 2026 13:01:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 11F646B05B2; Tue, 29 Dec 2026 13:01:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00E5C6B05B3; Tue, 29 Dec 2026 13:01:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CE2206B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:01:22 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 06A9F1409ED
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:01:22 +0000 (UTC)
X-FDA: 85597787604.03.B76603E
Received: from out-150.mta1.migadu.com (out-150.mta1.migadu.com [95.215.58.150])
	by imf08.hostedemail.com (Postfix) with ESMTP id C1F9A16001F
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:01:16 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=w3Vr5Nq9;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.150 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798567280;
	b=rJX50zjWEzIo1XtAg77yjw/6YtttO13PH4k44eG+xpMJB3o6R4rnoe7PZ6IFnJFgLLFcFR
	380eFTYNWCjE1YtUYEZHIHHeQHvWQMg9TmXScn/k5t4KAQPOBZ6BYGFLaWtbITcAPR+2A4
	mUbWgdxLGU7x//yMEcYvSFYOQXwc1uo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798567280;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eIZFvLK458PpW+EWTQxQJhsrlGWnUJwe5rd+3H29ptg=;
	b=EL8JIy/kGyBC2kq/UUxvA1D0eUCBV+aJLue5GME5ZATpWsOnm6JFXrBLE20yr22JtocBbW
	IhJAEhhuZ9mqXqY0ptSz7SyCj24X9q8l+F70Osn6JJOUyhr5pdtxM6UtHSNZ8xVia995dU
	WbS8inn6KdJ5DY82iBLvUcGJhhZ+W/A=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=w3Vr5Nq9;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.150 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=4E17x7O6XqKPZKGUcGI5fHOxncDlk5vrqsKTxVyjkLo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798567275; v=1; x=1799172075;
 b=w3Vr5Nq9V5rvmeq0TSB0iGHG7eVE9r1TG4Zt2xVnFHGMhpbF+CtEFYJYW53NYidWar6QCgg1
 HSqTN6xL3TTaEOVl0Bnw/coCP8IJgBkKLPAjoVZ3z31h0VsmQxkligRWkBBVY/0HaVfsDVUCkx4
 iY9mPfJAOjN9mf9ss/xCdYrQ=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 7caa1a5e61bea27a;
	Tue, 29 Dec 2026 18:01:14 +0000
X-Mizu-Trace-ID: 7caa1a5e61bea27a
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Zi Yan <ziy@nvidia.com>
Cc: Usama Arif <usama.arif@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Hugh Dickins <hughd@google.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Barry Song <baohua@kernel.org>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Byungchul Park <byungchul@sk.com>,
	Dev Jain <dev.jain@arm.com>,
	Gregory Price <gourry@gourry.net>,
	Harry Yoo <harry@kernel.org>,
	Jann Horn <jannh@google.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Matthew Brost <matthew.brost@intel.com>,
	Nico Pache <nico.pache@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	Rakie Kim <rakie.kim@sk.com>,
	Rik van Riel <riel@surriel.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-btrfs@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	amd-gfx@lists.freedesktop.org,
	linux-cxl@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	nvdimm@lists.linux.dev,
	linux-mips@vger.kernel.org,
	linux-sh@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH for 7.6 13/26] mm: add PG_folio for rmappable folios except hugetlb
Date: Tue, 29 Dec 2026 10:01:06 -0800
Message-ID: <20261229180107.906818-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261216-add_pg_folio-v1-13-ee31b3b253a3@nvidia.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qdjmtc9o88hig39konxzn7csf1z4majw
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C1F9A16001F
X-HE-Tag: 1798567276-92459
X-HE-Meta: U2FsdGVkX1/pOCNdGmQHToJLBJOgaLB8F+Fox2HeqcNRNw4PsSnaaKCu2jKl86auKgUqiJ5D8n7enmuOTlhAzuogYUvGrxIZlexY4tKCYKQCfVWNTbdG4UMjmqeD97cwFFipTASQsGisswNBpXj+poTtz+iAXpGfPUJ45y7TEP6384piIncN02KNnvoRWkvlI1Owrmt/Ie2PAXYKzqwG/X6Oi2kNJw52K3BNIba+NzXSfS/HGNx0PHJG4iDgc24fOhQm8WMykvkGUpk3sA7Z5+oNxUZd4uZUmGK41/CiagpIV7zpJP8ywSUYGWWlS3rALgoRQV4uBtEn1lAPwx74/THtMCEphSKN83oLP8cgq3jPEcuQ856d3U7/XgE+GmLHdPAqInDAlgP/puhOkkhhO1n/kjfy3Ho/KqBIkgDGdamUIKd4tW0i1FsERx6GVE96jBcgbs7WqNqWqPyvgK8TRe3/QpGwccoaZeD/P0OML97O7HUudYIo0hzj4aOUwfTDo+vayn2et+/4oSi/4vJ7Fwx/vh1J8WVKmvqvJJZzChKx5vt2wsqPwYbc9nUbNArAbNzfpXexV3QmDHmg4BBwERzHzL1UlcNwlsTItYGn6eg12Fop0hzts4hABmClY754mqKQXKcim0lb59L3Z8q/rzQTX0qhTEJzged/464Z3MdzDHL1rUsAGTxHX9pNZ5QFnhkaOWXHgTxGI2Big5cLEcuwGdR8NKe7HmuGn6C1siLzS6VhC213OJe2GyQGVNzwM9sYP6yWPTaJEhVrnpVgHm+6rOjqzGlZ/v/p7Jmeo/EYnI8lOm6x5SdCmnpliKnoDfgVNzQ963zvHS/w2zeDwef8Vh4Nw9FKEzf3SgdB6oCv9G3NWBuOU1yGsmt73H7nIl5BQfUv7kufgDJMYNyUIZI1PXTQrNS2CMbskjTmmOsOU0M0DyYD2gW98yINJYPxy4F/SRc6EIiA4cKeDC4
 5WYAe7dt
 XcWD6b3Hya/QGf+3hnZLYwq+NPAPmwXDyXk+pX8zNV963UHLd3I17VIUBblPlBwgu3XDcLDOOOHk57JUzElLFRXz4/t539jb6G4ENAF9BS2I6fY2HVgc0WKlqR2opDXhbSIrRzAWtwdCKgLk/eDV6z3aig1YHmZcPqsnMHJNLW3f1JQsqohAQxlmaK08H2ZUHNcJWAHryRQDr1/LXLCPj2UdQONU7M1f5TXKCeYocM7Lv9rhp4MDSJodUL9YUt2xKUk7HHROZ4e2DuMOoAuDzWayw3X9/aAVyHiR1mnbTAfuJLHYX4/Fz79cWVaJgSkBXsVr0ygdEDS85MPPeQcKGWvT2slXDVo9F06yxA83LnQgGkAfaxgxNo0VFh/iu+o94o7gSO8PYUcrBCaTAW/8Vy7pOiyAImE7PIuICztLctcz2yZXlAqKWTbGZWs0/alFU2XDKFDoFCBmSRjLr9kTlKHrbzH+rGe5JBtUTBMjfAFzKw+b1fWiNrjk4eUmWJojFeaV7OT1+ksHjb/ATZ7DGOL96rWxEFWcUzD/5Pluitam8x7YNsOPGqoRTSSCsDcoe1tnaeOmTpQeveEtvvozbqTifugUIK8tnGchOrCYUzoDIfWx8aQl2CJh+NQhJFgdvD8Dq6M6PBbif7RqUsJZZzyCXJuCy4RsCNhVsaqnvXf3YTs2YfV6pnT9DwAWslfnu+BHgLkyGnBum0cneDfBOsg2sdi7UmSnEgug2lApeQim4vuCUHy9S+U9zXO+AEDqq34tabTYcK1hax8n2rWZ4sj2HBfwm/Zjye3iF+sM8wKZaQMJ0XQxYOWAKu1ofQ9HMr0GXNDA8l4BgCaNZPeBI9ntwg4CK1bZ5Lc8aezo7jWiNAYj2CTZh3vGQZllEnHlT4RBB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 15:03:04 -0500 Zi Yan <ziy@nvidia.com> wrote:

> PG_folio is used to mark every page of a rmappable folio, except hugetlb
> folios. hugetlb folios have their own rmap handling code, so PG_folio is
> not set to keep the code separate from normal rmap code.
> 
> For PG_folio accessors, only PageFolio() and __SetPageFolio() are added,
> since PG_folio is only set at folio allocation/initialization time and
> cleared via ->flags.f directly when the folio is freed to buddy. For folio,
> folio_test_rmappable() is added instead of folio_test_folio() to avoid
> confusion.
> 
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> To: David Hildenbrand <david@kernel.org>
> To: Zi Yan <ziy@nvidia.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Mike Rapoport <rppt@kernel.org>
> Cc: Suren Baghdasaryan <surenb@google.com>
> Cc: Michal Hocko <mhocko@suse.com>
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: Nico Pache <nico.pache@linux.dev>
> Cc: Ryan Roberts <ryan.roberts@arm.com>
> Cc: Dev Jain <dev.jain@arm.com>
> Cc: Barry Song <baohua@kernel.org>
> Cc: Lance Yang <lance.yang@linux.dev>
> Cc: Usama Arif <usama.arif@linux.dev>
> Cc: Kiryl Shutsemau <kas@kernel.org>
> Cc: linux-mm@kvack.org
> Cc: linux-kernel@vger.kernel.org
> ---
>  include/linux/page-flags.h | 22 +++++++++++++++++++++-
>  mm/huge_memory.c           |  1 +
>  mm/internal.h              | 11 +++++++++--
>  3 files changed, 31 insertions(+), 3 deletions(-)
> 
> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
> index 0da1f1ec2e230..0abc933fdb45b 100644
> --- a/include/linux/page-flags.h
> +++ b/include/linux/page-flags.h
> @@ -101,7 +101,7 @@ enum pageflags {
>  	PG_owner_2,		/* Owner use. If pagecache, fs may use */
>  	PG_arch_1,
>  	PG_reserved,
> -	PG_folio,		/* Do not use: reserved for folio identification */
> +	PG_folio,		/* Page belongs to an rmappable folio */
>  	PG_private_2,		/* If pagecache, has fs aux data */
>  	PG_reclaim,		/* To be reclaimed asap */
>  	PG_swapbacked,		/* Page is backed by RAM/swap */
> @@ -571,6 +571,26 @@ FOLIO_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>  	__FOLIO_CLEAR_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>  	__FOLIO_SET_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>  
> +/*
> + * PG_folio is set on every page of a non-hugetlb rmappable folio at folio
> + * allocation/initialization and cleared when freed to buddy allocator.
> + * hugetlb folios and zero folios (order-0 or huge) do not have it.
> + */
> +static __always_inline bool PageFolio(const struct page *page)
> +{
> +	return test_bit(PG_folio, &PF_ANY(page, 0)->flags.f);
> +}
> +
> +static __always_inline void __SetPageFolio(struct page *page)
> +{
> +	__set_bit(PG_folio, &PF_ANY(page, 1)->flags.f);
> +}
> +
> +static __always_inline bool folio_test_rmappable(const struct folio *folio)
> +{
> +	return test_bit(PG_folio, const_folio_flags(folio, FOLIO_HEAD_PAGE));
> +}
> +
>  /*
>   * Private page markings that may be used by the filesystem that owns the page
>   * for its own purposes.
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 9bb4b7bb37ef8..dfa0ad8f524be 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -3861,6 +3861,7 @@ static void __split_folio_to_order(struct folio *folio, int old_order,
>  		 */
>  		new_flags.f |= data_race(folio->flags.f) &
>  				((1L << PG_referenced) |
> +				 (1L << PG_folio) |
>  				 (1L << PG_swapbacked) |
>  				 (1L << PG_swapcache) |
>  				 (1L << PG_mlocked) |
> diff --git a/mm/internal.h b/mm/internal.h
> index 23c6b6d19b6af..eba5cff203763 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -822,8 +822,15 @@ static inline struct folio *page_rmappable_folio(struct page *page)
>  {
>  	struct folio *folio = (struct folio *)page;
>  
> -	if (folio && folio_test_large(folio))
> -		folio_set_large_rmappable(folio);
> +	if (folio) {
> +		int i;
> +
> +		for (i = 0; i < folio_nr_pages(folio); i++)
> +			__SetPageFolio(folio_page(folio, i));

Hello Zi!

Do we need this on tail pages already? As far as I can see, the functional
checks all use folio_test_rmappable(), which only looks at the head page.
Only the DEBUG_VM checks in patch 24 and dax_folio_init() itself test tail
pages. Could marking just the head avoid the +47% on unzeroed order-9
alloc+put, and the second set of vmemmap templates in patch 16?
The DEBUG_VM checks would then have to test only the head instead of the
first and last mapped page, and fsdax could mark all pages at memmap init,
as you already plan.

Thanks,
Usama

> +
> +		if (folio_test_large(folio))
> +			folio_set_large_rmappable(folio);
> +	}
>  	return folio;
>  }
>  
> 
> -- 
> 2.53.0
> 
> 

