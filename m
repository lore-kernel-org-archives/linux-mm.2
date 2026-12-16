Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3A2D606A337
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 03:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Snfrmas+
Received: by kanga.kvack.org (Postfix)
	id D557E6B05B2; Tue, 15 Dec 2026 22:37:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D06DE6B05B3; Tue, 15 Dec 2026 22:37:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BCE256B05B4; Tue, 15 Dec 2026 22:37:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8A6546B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:37:54 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5FC7612089E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:37:53 +0000 (UTC)
X-FDA: 85548437226.25.34B4C50
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	by imf13.hostedemail.com (Postfix) with ESMTP id 25C9F20004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:37:50 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=Snfrmas+;
	spf=pass (imf13.hostedemail.com: domain of linmiaohe@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=linmiaohe@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797392271;
	b=YOIuGoUvLwo8JYee3YLKvS8/jSCBTfbZgoQbuUNIM7lx9/oGMWtBkZb/T7oJUgGiEhktLv
	4PUHCaIZ5V/aD/ntPploLyTtCCEVl5TyQaOJ83WD7mwlvX63kkKc5WObaACVGHh7uuiUPE
	B7vmTQrSZOUu9ZM9ds1Zxo2FWs6ovC4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797392271;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=egE6NG/zUeyUTofkoPAgMGLn8KjcE+AZ2ZTiY3urXDk=;
	b=vnd9JtZ/2MYsBTo8DorP0OVQHMQ0ZwC4n+OY4hDOkoOJucyHRuDyOO8MKZx8aSnT/KnwOY
	YqoKmkb4EioIUxzJXuBA9M67amoYKYGSU56ADOAiOL50KayLLywymi9ZUy2HQaJUCKgrnz
	CC2Q5FecaKFhI7SjcIyslu1nsPbWLg4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=Snfrmas+;
	spf=pass (imf13.hostedemail.com: domain of linmiaohe@huawei.com designates 113.46.200.216 as permitted sender) smtp.mailfrom=linmiaohe@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=egE6NG/zUeyUTofkoPAgMGLn8KjcE+AZ2ZTiY3urXDk=;
	b=Snfrmas+72DI4LIgG39lssWVDxbNtgeZXcUkuqwf0f1NIEU6myU0BA6MqYjZWYyN3OIV2z4Ww
	c1HXrQOzkeyqv3HsrC43Tnd1lXrAKxuEXF+pmHW20Dq+5rNF3lcVqmvcqoAFBGrZLi4Rzrzc5FR
	PCcaJQCRHxotNRYkc+6ME4I=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jq02C6Zgnz1T4Fr;
	Wed, 16 Dec 2026 11:36:19 +0800 (CST)
Received: from whupemk100004.china.huawei.com (unknown [7.152.185.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 654634057D;
	Wed, 16 Dec 2026 11:37:39 +0800 (CST)
Received: from [10.173.98.82] (10.173.98.82) by whupemk100004.china.huawei.com
 (7.152.185.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 11:37:36 +0800
Message-ID: <6d27c7b7-b9b9-4785-88c0-dcc947ef1c94@huawei.com>
Date: Wed, 16 Dec 2026 11:37:35 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/2] mm/page_alloc: reject whole folio if it contains
 HWPoison page
To: Jiaqi Yan <jiaqiyan@google.com>
CC: Andrew Morton <akpm@linux-foundation.org>, Naoya Horiguchi
	<nao.horiguchi@gmail.com>, Muchun Song <muchun.song@linux.dev>, Oscar
 Salvador <osalvador@suse.de>, Vlastimil Babka <vbabka@kernel.org>, Johannes
 Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal
 Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan
	<ziy@nvidia.com>, Matthew Wilcox <willy@infradead.org>, Lorenzo Stoakes
	<ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, Mike Rapoport
	<rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, Harry Yoo
	<harry@kernel.org>, Tony Luck <tony.luck@intel.com>, David Rientjes
	<rientjes@google.com>, Jane Chu <jane.chu@oracle.com>, William Roche
	<william.roche@oracle.com>, Kefeng Wang <wangkefeng.wang@huawei.com>, James
 Houghton <jthoughton@google.com>, <duenwen@google.com>,
	<boudewijn@delta-utec.com>, <linux-mm@kvack.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>, David
 Hildenbrand <david@kernel.org>
References: <20261212000759.1879770-1-jiaqiyan@google.com>
 <20261212000759.1879770-2-jiaqiyan@google.com>
Content-Language: en-US
From: Miaohe Lin <linmiaohe@huawei.com>
In-Reply-To: <20261212000759.1879770-2-jiaqiyan@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk100004.china.huawei.com (7.152.185.74)
X-Stat-Signature: i1afs91y38wqnubnmhb99bkode8f578o
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 25C9F20004
X-Rspamd-Server: rspam01
X-HE-Tag: 1797392270-983475
X-HE-Meta: U2FsdGVkX184czG87Tr4wulxOIkvYzzS5JllIaTXJtug0z3Swo8a2cni6BRtIz/NlPQNLJGrlMZ1Dh22GkpCGXDUQyGhsCCn8N8v6yk4pux2Pj81qbsDfQf3D9xD8mNwfCmwchbQuBAUOSHx7TnhihypcTw9OuepNEWOCtz1rhEoEw7uHDJcS/bu747i1Yv7mx/xqDYDXYnEGuGfSJlOVBQjPVRJwfYV2yDF22baJGV6nNfD6m05bhsvmiPPJ7ysAzzBPK6injr5Ylya8G8KgnLBSAw+hUS3JYjjXrbP697JZEU6+BYA3fGMK+/UMaXuQL4/s5/WfdQhsc7CLEnz60AWOeTArUYOouw2hZhhnBLIGW3WuhCHcr7nGLv3AGpnG7IftF83rSHTW2f1GAu7M0Ml+fR7aVzhA23uFqsQmR0UvcssNlBZj3+P/oPWOTXrCHn1IO9RYR9lGGYsxTDTD+gQvO9kXOO6+FQmHdPS3Vyq+XJtcAw5lhBtj4GnY5cA+vD65MNHqC0Or5w0IsYiUk1UbYmWMH6AgdMBoKHK6AXMRSqTKjPKk7i3cvdqqznUkglpN+2y6NfE3KhHbZgBn4Slhjm3fRaG32kaZpAy4aShe0OEN49VFkpneCg+GbDRJ44YQLqyK1Lt66K2T3hBj1NXKB8/HfeyJAjNekn4jynPdQAemNWeV0M9XxlIWxqABqu8t4eX01DaQ7VKkG1BslQRijNHAuSFQOlXCRbkD7JoV4kRfoRUW2iOfPfAtsfUXGaZ5PK0FGV6NDuoS7ai26jPM0fsa3S4DUin/iRG5BIbXWo42wbAws2AhvPizaQwesWmqDIoZVPwk0r3U5iUlVJVdIzYrrMmlfIceG7qy0BUnu1hTT2fY5M6fLl+p4mAqorh/FmBNHGWLLjW34V3XAiupHJ5gx5Gk/R3l9kIGpHrjrJ2If4xuaVhPpoR04NxpbABFvQQAR79vVePcvB
 9LKXU2Kk
 Wm2izORQJ+OXMhNAgOmH6bkSV6N6/ScLuSndCXugcia5wB5VYr8IpCXh75r7FzvgIE8cccv+RMSVx3ui90arru9n+cIUUhE2h/5SZx9FgMEe8QLgfsiQNCh2EpCltXS3WbbDjJ3vFO7p3GhtEJsSgbkB+uocsXqmytF58sDp57X3/Za5A7FfemtqBIwrKjMNGPRqLSTr5++GwHLgxp/F2cRJVkae6hD1V+MVNDtA1TPqmA3LPjMGdHwxUluf2A+VEgruL3Gu012Rqe3KkTY3m4+i2wTHiQ5+lFyXAZ32k/K0Ds3gnNAOATNI38/DXQitDm6okva/IH4Jn+F3GdMUdNY9btHHtuO2HwCsmsd3qxl3TbfDmHaQ/jBW0+kmXnYYuRiHs9iuVecSSAnUu1sBUusYhR3SwEWz1aen3M8qU3yMlZqNEwVxOhpDW3xVrj+3r1yq6YRndArkIK5Bn6SolayNjcq1BBUrDiZLOOs3bclVj1PkRENelsmvccL1N/IEXwwkI5sP85pc62GAhupYW6y43f80nkm/EnWHKQsNPhfIVSnHcnmgvixlwErUBgrSxLPdgtSmG7YVm5XlIbexBi+dFo9x/sLHlvm9W4roGXskvgYPz0j7EDvD5c850uf24AQxrRZ7gFL6iSO3tV8iLkGvxDescwigkNT6L1S2YuFle52DE/n54haA0bsrej3Y29LF0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/2026 8:07 AM, Jiaqi Yan wrote:
> At the end of dissolve_free_hugetlb_folio(), a free HugeTLB folio
> becomes non-HugeTLB, and it is released to buddy allocator as a
> high-order folio, e.g. a folio that contains 262144 pages if the
> folio was a 1G HugeTLB hugepage.
> 
> This is problematic if the HugeTLB hugepage contained HWPoison
> pages. __free_pages_prepare() only keeps an order-0 HWPoison page
> out of buddy allocator; for a high-order folio, the raw HWPoison
> page can be given out with its buddy pages and be reused by either
> kernel or userspace.
> 
> Memory failure recovery (MFR) in kernel does attempt to take raw
> HWPoison page off buddy allocator after dissolve_free_hugetlb_folio().
> However, there is always a time window between
> dissolve_free_hugetlb_folio() freeing a HWPoison high-order folio to
> buddy allocator and MFR taking the raw HWPoison page off buddy
> allocator. Worse, a free HWPoison HugeTLB folio can also be dissolved
> outside of MFR, e.g. when shrinking the HugeTLB pool, and then nobody
> takes its HWPoison pages off buddy allocator.
> 
> Another similar situation is when a transparent huge page (THP) runs
> into memory failure but splitting it failed. Such THP is eventually
> released to buddy allocator when its owning userspace processes are
> gone, with some of its pages being HWPoison.
> 
> One obvious way to avoid these problems is to always check
> PageHWPoison() when allocating pages, which check_new_pages() only
> does if page sanity checks are enabled. However, it is against the
> past efforts to reduce sanity check overhead [1,2,3].
> 
> Instead, keep HWPoison pages out of buddy allocator when freeing a
> high-order folio. __free_pages_prepare() already walks through all
> tail pages of a high-order folio to check and clear their flags, so
> checking PageHWPoison() pages in that loop is cheap, as pointed out
> by David Hildenbrand [4]. Unlike PG_has_hwpoisoned, which is only
> maintained for THP, this catches HWPoison pages in any high-order
> folio, including dissolved HugeTLB folios.
> 
> If any page is HWPoison, then after all checks pass and the folio's
> metadata (page owner, page table check, alloc tag) is reset,
> __free_pages_prepare() returns false, so the whole folio is kept out
> of buddy allocator, like what it does to an order-0 HWPoison page.
> Sanitizing (e.g. page poisoning and init_on_free) is skipped too, so
> nothing writes to the HWPoison pages.
> 
> Leaking the whole folio is intended. For a 1G HugeTLB hugepage, one
> memory error now costs 1G of memory instead of a 4K page. HugeTLB
> already leaks a hugepage on purpose when its raw error pages are not
> known reliably (raw_hwp_unreliable). Handing out a page with an
> uncorrectable memory error may crash the kernel or corrupt user data,
> so reliability is preferred over memory efficiency here. To reduce
> the cost of leaking the whole folio, future work can free its healthy
> pages to buddy allocator and isolate only the HWPoison pages, like
> what [5] proposed.
> 
> As a result, memory_failure() can no longer take the raw HWPoison
> page off buddy allocator after dissolving a HugeTLB folio, as it is
> not in buddy allocator. For a free HugeTLB folio, or an anonymous one
> that becomes free after being unmapped, try_memory_failure_hugetlb()
> and me_huge_page() call __page_handle_poison(), which dissolves the
> folio and then calls take_page_off_buddy(). take_page_off_buddy()
> would always fail, and memory_failure() would report MF_FAILED. So
> these two callers now only call dissolve_free_hugetlb_folio(): once
> the folio is dissolved, its HWPoison page can't be reused, and
> MF_RECOVERED is reported. The raw HWPoison page no longer holds a
> refcount, and unpoison_memory() only clears its PG_hwpoison, while
> the folio stays leaked. Soft offline keeps using
> __page_handle_poison(), because it marks a page HWPoison only after
> dissolving the folio and taking the page off buddy allocator.
> 
> This commit message text was reworded with an AI assistant, then
> reviewed and edited by me. The code changes are my own, but they
> are reviewed by the AI assistant.
> 
> [1] https://lore.kernel.org/linux-mm/1460711275-1130-15-git-send-email-mgorman@techsingularity.net
> [2] https://lore.kernel.org/linux-mm/1460711275-1130-16-git-send-email-mgorman@techsingularity.net
> [3] https://lore.kernel.org/all/20230216095131.17336-1-vbabka@suse.cz
> [4] https://lore.kernel.org/linux-mm/8e48c288-2183-4d58-b69d-5f78344b5da5@kernel.org
> [5] https://lore.kernel.org/linux-mm/20261110053331.2708996-3-jiaqiyan@google.com
> 
> Suggested-by: David Hildenbrand <david@kernel.org>
> Assisted-by: Antigravity:claude-opus-5-5
> Signed-off-by: Jiaqi Yan <jiaqiyan@google.com>

Thanks for your patch. Two questions below.

> ---
>  mm/memory-failure.c | 20 ++++++--------------
>  mm/page_alloc.c     | 10 ++++++++++
>  2 files changed, 16 insertions(+), 14 deletions(-)
> 
> diff --git a/mm/memory-failure.c b/mm/memory-failure.c
> index b215312f261b..8ab5204a7c4b 100644
> --- a/mm/memory-failure.c
> +++ b/mm/memory-failure.c
> @@ -1200,16 +1200,12 @@ static int me_huge_page(struct page_state *ps, struct page *p)
>  		folio_unlock(folio);
>  		/*
>  		 * migration entry prevents later access on error hugepage,
> -		 * so we can free and dissolve it into buddy to save healthy
> -		 * subpages.
> +		 * so we can free and dissolve it. The free path keeps the
> +		 * whole folio out of the buddy allocator.
>  		 */
>  		folio_put(folio);
> -		if (__page_handle_poison(p) > 0) {
> -			page_ref_inc(p);
> -			res = MF_RECOVERED;
> -		} else {
> -			res = MF_FAILED;
> -		}
> +		res = dissolve_free_hugetlb_folio(page_folio(p)) == 0 ?
> +			MF_RECOVERED : MF_FAILED;

Can we increase folio refcnt here so unpoison_memory can return back the leaked folio?
But this may not be necessary, subsequent work will change this state.

>  	}
>  
>  	if (has_extra_refcount(ps, p, extra_pins))
> @@ -2150,12 +2146,8 @@ static int try_memory_failure_hugetlb(unsigned long pfn, int flags)
>  	 */
>  	if (res == MF_HUGETLB_FREED) {
>  		folio_unlock(folio);
> -		if (__page_handle_poison(p) > 0) {
> -			page_ref_inc(p);
> -			res = MF_RECOVERED;
> -		} else {
> -			res = MF_FAILED;
> -		}
> +		res = dissolve_free_hugetlb_folio(page_folio(p)) == 0 ?
> +			MF_RECOVERED : MF_FAILED;
>  		return action_result(pfn, MF_MSG_FREE_HUGE, res);
>  	}
>  
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 15ff5c1feef4..031163c1da41 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -1320,6 +1320,7 @@ static __always_inline bool __free_pages_prepare(struct page *page,
>  	bool init = want_init_on_free();
>  	bool compound = PageCompound(page);
>  	struct folio *folio = page_folio(page);
> +	bool has_hwpoisoned = false;
>  
>  	if (fpi_flags & FPI_PREPARED)
>  		return true;
> @@ -1376,6 +1377,7 @@ static __always_inline bool __free_pages_prepare(struct page *page,
>  			folio->_nr_pages = 0;
>  #endif
>  		}
> +		has_hwpoisoned |= PageHWPoison(page);
>  		for (i = 1; i < (1 << order); i++) {
>  			struct page *tail_page = page + i;
>  
> @@ -1394,6 +1396,7 @@ static __always_inline bool __free_pages_prepare(struct page *page,
>  				}
>  			}
>  			tail_page->flags.f &= ~PAGE_FLAGS_CHECK_AT_PREP;
> +			has_hwpoisoned |= PageHWPoison(tail_page);

HWPoison flag can still be set after the PageHWPoison check here. It is a pity that this could
still happen, although the probability is extremely low.

Thanks.
.


