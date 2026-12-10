Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2EAD8606A32F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=S2d3fgz7
Received: by kanga.kvack.org (Postfix)
	id 482D06B0796; Thu, 10 Dec 2026 06:43:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 433E16B07A1; Thu, 10 Dec 2026 06:43:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 323476B07A3; Thu, 10 Dec 2026 06:43:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D45286B0796
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:43:14 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2B733A0703
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:43:14 +0000 (UTC)
X-FDA: 85527887508.19.CD498AC
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	by imf01.hostedemail.com (Postfix) with ESMTP id D25AC40003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:43:09 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=S2d3fgz7;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf01.hostedemail.com: domain of linmiaohe@huawei.com designates 113.46.200.222 as permitted sender) smtp.mailfrom=linmiaohe@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796902992;
	b=6PGEdDfmJ8briuZtzu/OhOeMT/oEgIDGuVxasnMW3gy8GkGQ+BsvW4+L8qO1GGcUnhiQRA
	HZs8q3jTa++hG9FmW6kWyTcgLXDdMnbJzJMvKvmhDqmU6QzXJqfp8uxjPpHAETbKE1mKwW
	s1h0tU0Tbm0DldNlruwSbCCdmxzodAo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796902992;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GugcHLhYSQbN3c4NoLaYGxwuZp/rWqPohu4p95HI8GI=;
	b=8Gb7PYcjE0yIT7gjuoZVcn8pz0l4DY2RpDkrxyk2U2MAaEypPkdOJKoFKfDzIzHKSiDSbz
	IbJI+LYJlnPnuSDuYVGNpX4x4gHbx5Bitph+bHJD3fSy8ggvVU+fT+xmvnfaAFlSnTJg4S
	3nDCGep9AhwiDNZvuhtzxArEWcPmlvM=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=S2d3fgz7;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf01.hostedemail.com: domain of linmiaohe@huawei.com designates 113.46.200.222 as permitted sender) smtp.mailfrom=linmiaohe@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=GugcHLhYSQbN3c4NoLaYGxwuZp/rWqPohu4p95HI8GI=;
	b=S2d3fgz7+5P8teDv8wOPAjgm9mAsWzpAHFt495tFfYHgjr3A4e+jDeDBRIXZGGoJNPsoQkl6M
	UjPMTXp3kENM0tNMSwRllGfcRDOqYz3H22GwOgox80tfkNFzYgvr0NK8VplxcslHOmqKh3wTECJ
	qnrOT1A0Vg/TZpwinbEtQEY=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jlW4n17V9zLlV4;
	Thu, 10 Dec 2026 19:41:29 +0800 (CST)
Received: from whupemk100004.china.huawei.com (unknown [7.152.185.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 52B1F40586;
	Thu, 10 Dec 2026 19:43:04 +0800 (CST)
Received: from [10.173.98.82] (10.173.98.82) by whupemk100004.china.huawei.com
 (7.152.185.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 19:43:01 +0800
Message-ID: <f2e6a75e-5e4a-4618-ba50-179c34899ad9@huawei.com>
Date: Thu, 10 Dec 2026 19:43:00 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 2/3] mm/page_alloc: only free healthy pages in
 high-order folio
To: Jiaqi Yan <jiaqiyan@google.com>
CC: <osalvador@kernel.org>, <ljs@kernel.org>, <ziy@nvidia.com>,
	<willy@infradead.org>, <osalvador@suse.de>, <jackmanb@google.com>,
	<hannes@cmpxchg.org>, <nao.horiguchi@gmail.com>, <david@kernel.org>,
	<william.roche@oracle.com>, <tony.luck@intel.com>,
	<wangkefeng.wang@huawei.com>, <jane.chu@oracle.com>,
	<akpm@linux-foundation.org>, <muchun.song@linux.dev>, <liam@infradead.org>,
	<rientjes@google.com>, <duenwen@google.com>, <jthoughton@google.com>,
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, <vbabka@suse.cz>,
	<rppt@kernel.org>, <shuah@kernel.org>, <surenb@google.com>,
	<mhocko@suse.com>, <boudewijn@delta-utec.com>, Vlastimil Babka
	<vbabka@kernel.org>, Harry Yoo <harry@kernel.org>
References: <20261110053331.2708996-1-jiaqiyan@google.com>
 <20261110053331.2708996-3-jiaqiyan@google.com>
 <ac843d8d-4415-85f3-6832-e3faf5cfd04f@huawei.com>
 <CACw3F51CU9XQDfUkdiOnb0OOMaQ=c=3vdrOBbAGipHdXmG0SUw@mail.gmail.com>
 <c6350a5e-29ab-602e-95e4-30063198d9ac@huawei.com>
 <CACw3F531bLgkWSDA69jLAd+cM++G+e88Y5MSWYZtC8-yOfvWwA@mail.gmail.com>
Content-Language: en-US
From: Miaohe Lin <linmiaohe@huawei.com>
In-Reply-To: <CACw3F531bLgkWSDA69jLAd+cM++G+e88Y5MSWYZtC8-yOfvWwA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk100004.china.huawei.com (7.152.185.74)
X-Stat-Signature: 6sr5nicuoawpdqkboh9shnxq8g8tcqf8
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D25AC40003
X-Rspamd-Server: rspam07
X-HE-Tag: 1796902989-383409
X-HE-Meta: U2FsdGVkX18tLX3JFg5Ap4E5A2HRHJqCsc9XmKanazETqb5CcRsC4ruS8KdANtB8Gedcl++cIA3pQDvMk19JsPCRXRK0zSR3IwBQVzhypa+NTkz/bRbTk6JeK+o5ni1IINuW6MVstRyLFDiqWPoHY3hFAhmC1nw8ox9Fb9cpv2bpsr7nUjhUMC8ULa5jr/ysU3uOiccttfKS+mGcQsyk26BGCAoCiJ98XFz9Encb+XGq5MwWXuQPuEPZNwwjlYzG21ASDOmnAQqWuWDDsJcPaLkRgT7JgSINn6wJI0Oxy1DceRZxlG+f4YJhFYWIXWNXeJTPD1ZGrMAI8dsZCKGqeCrXv0s5t8CvZTkNjbcg+zQSc8+ItHiGqaSYzdBSFEaN/XQMLfAION1keIraNCxb5su/RBQr9VzGVjaNky6dfK/6Yiw3A1aRqjfV5LyCR8TOozEBVSWDeQodziurZqfzf8eIOst4Yojz+cGKAHe3fg2uyFnNHGISS6GtMyPZjyt9fP+xw3Q3WCpyY9+ud7qFKiEwPZyDEtz7M90sFqU3p2VaBpb6QZFeGz8iOYRm9VKl49HE6TzAzXCuD089zfzeY5dy0jDaKApdoXGIWASwloAt418vltu0UU09mfuG+I1NrZs1WFaBbKxylSSI+k0JymSPL+dgheToqo/4SHWUQVTtaLddd3ssb+SAHWeGbNf7YuPwpfIh9H29wdqY3emmVDIGeQ4bVNBeOzLxU1zldkTYhwniiZmz1ZCKH7S2yveBXKFCpMbbvqpDmDJqjszGO6kLXT4aB28HA8j4FkCTPY8x/TG1IXZpudLPBiPLZu+u+0cUp8l1GMXbNrq46awtcZJa+orzs+MqAQOsAPuAZPBkO2uUzOe/s900W9Oy9CdBRAcG5QC9ltr7NB3kE4um6Qtu2Ik82BgbmnLMYrUF6+z0t8dflTfcZ9Q/fr0UB5aqZyAtfujr60zln15FaDN
 VkM34UB6
 wiZMo3jfDIrgqEx2SI4hAQ+jwX/8cJhW6uNN/4MMkEesgVrIp+csaEd1WlkoN2sTReEl8yLa6Gnpt45u/+0xAqv0g53inqFggn4RcjcJYe+rTWz8PyTHms+F/FmKc8WFEQOTBb/JsD9ccfMqDXS/JH/D9XOynqV96VJvZ1U5q4N2CdQtLYIqGzYu2W1RbBFIBJqyVczmo4MUVgI7HBNbMUFC/eipQ2fdNvej5dgHjn7kuYqvZ3kUd3jk2O0x1tD71RR24dehRLAJTQwcB+z+ikmo7CZk1+WylQQKEQdV6FwVi33VGolR7lpsbK4w/oSGXyJtjIFg+AIPeexsU9CSqcJe1YNsXCZPJqXyiS5Lsr+YLoWIeKBpcCxPrHKSu47DqCKfQqXQx56sm7r+BPbdVzsdO2iOGvRjjhUqnewR1UnMG7Um54yFBeCnm6AHeiK3Ntketq2Uo0nqJBRRsxuSiVurT9AmiU4IghckECJKj01jCrWiegOHCqaaUusxM9LKCzntClARrpF683Z32sox1vViB+8s3YJuqZ/Y2Tkj4PWaoFFVpK9bcZhfgXb2F15I1san4eVM7zCGQ5nQIE2odpcHnry4lgxMKc4wXz7tyK20JSZAaQPt2bBXfrOWt0fUK9E32RsEkFJPWH6Df9bkl6Pnm5meJeQMn5PdPGHpai/tK4G9tILni206ijCj9ZxFL5i61l73EpbFqNmOGrh/bxWm69ALmAYUR60XMEA6xV03mN7hCd/CBObFyN8ntcr8Dhj3NOU64Pl0PJ4u80yAskc4i/Tn9180jRYqTGyz9etBdp5y0h/9WIbnz1xaUFb4M1o3H
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/2026 9:26 AM, Jiaqi Yan wrote:
> On Wed, Dec 2, 2026 at 1:19 AM Miaohe Lin <linmiaohe@huawei.com> wrote:
>>
>> On 2026/12/1 6:39, Jiaqi Yan wrote:
>>> On Wed, Nov 25, 2026 at 11:16 PM Miaohe Lin <linmiaohe@huawei.com> wrote:
>>>>
>>>> On 2026/11/10 13:33, Jiaqi Yan wrote:
>>>>> At the end of dissolve_free_hugetlb_folio(), a free HugeTLB folio
>>>>> becomes non-HugeTLB, and it is released to buddy allocator as a
>>>>> high-order folio, e.g. a folio that contains 262144 pages if the
>>>>> folio was a 1G HugeTLB hugepage.
>>>>>
>>>>> This is problematic if the HugeTLB hugepage contained HWPoison
>>>>> subpages. In that case, since buddy allocator does not check
>>>>> HWPoison for non-zero-order folio, the raw HWPoison page can be
>>>>> given out with its buddy page and be re-used by either kernel or
>>>>> userspace.
>>>>>
>>>>> Memory failure recovery (MFR) in kernel does attempt to take raw
>>>>> HWPoison page off buddy allocator after
>>>>> dissolve_free_hugetlb_folio(). However, there is always a time
>>>>> window between dissolve_free_hugetlb_folio() frees a HWPoison
>>>>> high-order folio to buddy allocator and MFR takes HWPoison raw page
>>>>> off buddy allocator. Worse, a free HWPoison HugeTLB folio can also
>>>>> be dissolved outside of MFR, e.g. when shrinking the HugeTLB pool,
>>>>> and then nobody takes its HWPoison pages off buddy allocator.
>>>>>
>>>>> Another similar situation is when a transparent huge page (THP)
>>>>> runs into memory failure but splitting failed. Such THP will
>>>>> eventually be released to buddy allocator when owning userspace
>>>>> processes are gone, but with certain subpages having HWPoison.
>>>>>
>>>>> One obvious way to avoid these problems is to always check
>>>>> PageHWPoison() when allocating pages, which check_new_pages() only
>>>>> does if page sanity checks are enabled. However, it is against the
>>>>> past efforts to reduce sanity check overhead [1,2,3].
>>>>>
>>>>> Instead, keep HWPoison pages out of buddy allocator when freeing a
>>>>> high-order folio. __free_pages_prepare() already walks through all
>>>>> tail pages of a high-order folio to check and clear their flags, so
>>>>> counting PageHWPoison() pages in that loop is cheap, as pointed out
>>>>> by David Hildenbrand [4]. Unlike PG_has_hwpoisoned, which is only
>>>>> maintained for THP, this catches HWPoison pages in any high-order
>>>>> folio, including dissolved HugeTLB folios.
>>>>>
>>>>> If any HWPoison page is found, then after all checks and
>>>>> preparations in __free_pages_prepare() succeed, take a shortcut to
>>>>> the newly introduced free_has_hwpoisoned(), which only frees the
>>>>> healthy pages and excludes the HWPoison ones. __free_pages_prepare()
>>>>> then returns false so that its callers don't free the folio again.
>>>>>
>>>>> free_has_hwpoisoned() iterates through the pages of the folio to
>>>>> identify contiguous ranges of healthy pages. It uses
>>>>> free_prepared_contig_range() to decompose each healthy range into
>>>>> the largest possible chunks of different orders, which are then
>>>>> freed via __free_frozen_pages(). Knowing the number of HWPoison
>>>>> pages from __free_pages_prepare(), it stops scanning once all of
>>>>> them are found, and frees the remaining pages without scanning them.
>>>>>
>>>>> Sanitizing pages at free time (e.g. page poisoning and init_on_free)
>>>>> may write to page contents, which must be avoided for HWPoison
>>>>> pages. So factor it out of __free_pages_prepare() into
>>>>> free_pages_sanitize(), and skip it for a folio that has HWPoison
>>>>> pages. Instead, free_has_hwpoisoned() passes the new FPI_SANITIZE
>>>>> flag to free_prepared_contig_range(), which then sanitizes each
>>>>> healthy chunk right before freeing it.
>>>>>
>>>>> Each excluded HWPoison page is treated like a page that
>>>>> memory_failure() takes off buddy allocator: it is marked
>>>>> PageHWPoisonTakenOff and holds a refcount of 1. Its alloc tag
>>>>> reference is also cleared, as is done for an order-0 HWPoison page
>>>>> in __free_pages_prepare(). This allows unpoison_memory() to put it
>>>>> back to buddy allocator via put_page_back_buddy() instead of leaking
>>>>> it.
>>>>>
>>>>> As a result, memory_failure() no longer needs to take HWPoison pages
>>>>> off buddy allocator after dissolving a HugeTLB folio. For a free
>>>>> HugeTLB folio, or an anonymous one that becomes free after being
>>>>> unmapped, try_memory_failure_hugetlb() and me_huge_page() call
>>>>> __page_handle_poison(), which disables pcplists, dissolves the folio
>>>>> and then calls take_page_off_buddy(). Since the raw HWPoison page
>>>>> never reaches buddy allocator now, take_page_off_buddy() would fail,
>>>>> and memory_failure() would report MF_FAILED.
>>>>>
>>>>> So add __hugepage_handle_poison() for these two callers. It dissolves
>>>>> the folio and then checks whether the raw HWPoison page has been
>>>>> isolated, i.e. is HWPoisonTakenOff. It doesn't test any HugeTLB
>>>>> flags, because the folio may have already been freed, e.g. by
>>>>> folio_put() in me_huge_page() if it was a surplus folio, or by a
>>>>> concurrent dissolve. If the folio's raw_hwp_list is unreliable,
>>>>> __update_and_free_hugetlb_folio() leaks the folio and the raw
>>>>> HWPoison page is not isolated, so memory_failure() still reports
>>>>> MF_FAILED. As free_has_hwpoisoned() already holds a refcount on
>>>>> each isolated page, the callers no longer page_ref_inc() it. Soft
>>>>> offline keeps using __page_handle_poison(), because it marks a page
>>>>> HWPoison only after taking it off buddy allocator.
>>>>>
>>>>> free_has_hwpoisoned() has linear time complexity wrt the number of
>>>>> pages in the folio; the worst case is when the last page of the
>>>>> folio is HWPoison. While the power-of-two decomposition keeps the
>>>>> number of calls to buddy allocator small, the linear scan of pages
>>>>> to identify PageHWPoison() defines the overall time complexity. For
>>>>> a 1G hugepage having 8 HWPoison pages and if the last page is HWPoison,
>>>>> free_has_hwpoisoned() takes in worst case 15x the time free_one_page()
>>>>> takes for a healthy 1G hugepage, measured on a system having 56 Intel
>>>>> Skylake physical cores. The cost is nontrivial but far from triggering
>>>>> soft lockup, and fair for handling exceptional hardware memory errors.
>>>>>
>>>>> This commit message text was reworded with an AI assistant, then
>>>>> reviewed and edited by me. The code changes are my own, but they
>>>>> are reviewed by the AI assistant.
>>>>>
>>>>> [1] https://lore.kernel.org/linux-mm/1460711275-1130-15-git-send-email-mgorman@techsingularity.net
>>>>> [2] https://lore.kernel.org/linux-mm/1460711275-1130-16-git-send-email-mgorman@techsingularity.net
>>>>> [3] https://lore.kernel.org/all/20230216095131.17336-1-vbabka@suse.cz
>>>>> [4] https://lore.kernel.org/linux-mm/8e48c288-2183-4d58-b69d-5f78344b5da5@kernel.org
>>>>>
>>>>> Assisted-by: Antigravity:claude-opus-5-5
>>>>> Signed-off-by: Jiaqi Yan <jiaqiyan@google.com>
>>>>
>>>> Thanks for update. Some questions below.
>>>
>>> Thanks for your review, Miaohe!
>>>
>>>>
>>>>> ---
>>>>>  mm/internal.h       |   3 +
>>>>>  mm/memory-failure.c |  52 +++++++++-----
>>>>>  mm/page_alloc.c     | 170 +++++++++++++++++++++++++++++++++++++-------
>>>>>  3 files changed, 183 insertions(+), 42 deletions(-)
>>>>>
>>>>> diff --git a/mm/internal.h b/mm/internal.h
>>>>> index 9b8864a8540a..3ccbf7e4439a 100644
>>>>> --- a/mm/internal.h
>>>>> +++ b/mm/internal.h
>>>>> @@ -1195,6 +1195,9 @@ static inline int unmap_poisoned_folio(struct folio *folio, unsigned long pfn, b
>>>>>  {
>>>>>       return -EBUSY;
>>>>>  }
>>>>> +
>>>>> +static inline void SetPageHWPoisonTakenOff(struct page *page)
>>>>> +{
>>>>> +}
>>>>>  #endif
>>>>>
>>>>>  extern unsigned long  __must_check vm_mmap_pgoff(struct file *, unsigned long,
>>>>> diff --git a/mm/memory-failure.c b/mm/memory-failure.c
>>>>> index b215312f261b..b456e0996ecd 100644
>>>>> --- a/mm/memory-failure.c
>>>>> +++ b/mm/memory-failure.c
>>>>> @@ -214,7 +214,40 @@ static struct rb_root_cached pfn_space_itree = RB_ROOT_CACHED;
>>>>>
>>>>>  static DEFINE_MUTEX(pfn_space_lock);
>>>>>
>>>>> +static inline bool PageHWPoisonTakenOff(struct page *page)
>>>>> +{
>>>>> +     return PageHWPoison(page) && page_private(page) == MAGIC_HWPOISON;
>>>>> +}
>>>>> +
>>>>> +/*
>>>>> + * Only for a HugeTLB page being handled by memory_failure().
>>>>> + * Unlike soft_offline_page(), no HWPoison subpage makes it into
>>>>> + * buddy allocator when the folio is freed, so take_page_off_buddy()
>>>>> + * is unnecessary.
>>>>> + *
>>>>> + * Return values:
>>>>> + *   1:   the folio is dissolved and the page is isolated with
>>>>> + *        HWPoisonTakenOff and refcount=1. Caller must not take
>>>>> + *        another refcount.
>>>>> + *   0:   the folio is dissolved but the page is not isolated,
>>>>> + *        e.g. the folio's raw_hwp_list is unreliable.
>>>>
>>>> If folio's raw_hwp_list is unreliable, I think it cannot be dissolved. So
>>>> above comment confused me.
>>>
>>> Ah I think "dissolve" is ambiguous and confusing here. For
>>> raw_hwp_unreliable folio, dissolve_free_hugetlb_folio() does return 0
>>> and deemed "success"; however, nothing went to buddy due to
>>> raw_hwp_unreliable. How about I say: "the folio has left the HugeTLB
>>> pool but the page is not isolated."
>>
>> Makes sense to me. However, this does not always hold: when hugetlb_vmemmap_restore_folio() fails,
>> the raw_hwp_unreliable hugetlb page is added back to the hugetlb pool.
>>
>>>
>>> BTW, I am working on a change to free_huge_folio(), which can remove
>>> __hugepage_handle_poison() entirely. See
>>> https://lore.kernel.org/linux-mm/CACw3F53Q-h0jHH_JChMqojp6R_Zwx4DuD_Mte3Ve5CWc=01Z8A@mail.gmail.com.
>>
>> Sounds like a good change. Thanks for your work.
>>
>>>
>>>
>>>>
>>>>> + *   < 0: failed to dissolve folio.
>>>>> + */
>>>>> +static int __hugepage_handle_poison(struct page *page)
>>>>
>>>> ...
>>>>
>>>>> +/*
>>>>> + * Returns
>>>>> + * - true: checks and preparations all good, caller can proceed freeing.
>>>>> + * - false: do not proceed freeing for one of the following reasons:
>>>>> + *   1. Some check failed so it is not safe to proceed freeing.
>>>>> + *   2. A compound page has some HWPoison pages. The healthy pages
>>>>> + *      are already safely freed, and the HWPoison ones isolated.
>>>>> + */
>>>>>  static __always_inline bool __free_pages_prepare(struct page *page,
>>>>>               unsigned int order, fpi_t fpi_flags)
>>>>>  {
>>>>>       int bad = 0;
>>>>> -     bool skip_kasan_poison = should_skip_kasan_poison(page);
>>>>> -     bool init = want_init_on_free();
>>>>>       bool compound = PageCompound(page);
>>>>>       struct folio *folio = page_folio(page);
>>>>> +     unsigned int num_hwpoisoned = 0;
>>>>>
>>>>>       if (fpi_flags & FPI_PREPARED)
>>>>>               return true;
>>>>> @@ -1376,6 +1437,7 @@ static __always_inline bool __free_pages_prepare(struct page *page,
>>>>>                       folio->_nr_pages = 0;
>>>>>  #endif
>>>>>               }
>>>>> +             num_hwpoisoned += PageHWPoison(page);
>>>>>               for (i = 1; i < (1 << order); i++) {
>>>>>                       struct page *tail_page = page + i;
>>>>>
>>>>> @@ -1394,6 +1456,7 @@ static __always_inline bool __free_pages_prepare(struct page *page,
>>>>>                               }
>>>>>                       }
>>>>>                       tail_page->flags.f &= ~PAGE_FLAGS_CHECK_AT_PREP;
>>>>> +                     num_hwpoisoned += PageHWPoison(tail_page);
>>>>>               }
>>>>>       }
>>>>>       if (folio_test_anon(folio)) {
>>>>> @@ -1425,34 +1488,20 @@ static __always_inline bool __free_pages_prepare(struct page *page,
>>>>>                                          PAGE_SIZE << order);
>>>>>       }
>>>>>
>>>>> -     kernel_poison_pages(page, 1 << order);
>>>>> -
>>>>>       /*
>>>>> -      * As memory initialization might be integrated into KASAN,
>>>>> -      * KASAN poisoning and memory initialization code must be
>>>>> -      * kept together to avoid discrepancies in behavior.
>>>>> +      * After breaking down compound page and dealing with page metadata
>>>>> +      * (e.g. page owner and page alloc tags), take a shortcut if this
>>>>> +      * was a compound page containing certain HWPoison subpages.
>>>>>        *
>>>>> -      * With hardware tag-based KASAN, memory tags must be set before the
>>>>> -      * page becomes unavailable via debug_pagealloc or arch_free_page.
>>>>> +      * Pass FPI_SANITIZE to only free_pages_sanitize() healthy pages.
>>>>>        */
>>>>> -     if (!skip_kasan_poison) {
>>>>> -             kasan_poison_pages(page, order, init);
>>>>> -
>>>>> -             /* Memory is already initialized if KASAN did it internally. */
>>>>> -             if (kasan_has_integrated_init())
>>>>> -                     init = false;
>>>>> +     if (unlikely(num_hwpoisoned)) {
>>>>> +             free_has_hwpoisoned(page, order, num_hwpoisoned,
>>>>> +                                 fpi_flags | FPI_SANITIZE);
>>>>> +             return false;
>>>>
>>>> There is free_page_is_bad check above this:
>>>>         if (is_check_pages_enabled()) {
>>>>                 if (free_page_is_bad(page))
>>>>                         bad++;
>>>>                 if (bad)
>>>>                         return false;
>>>>         }
>>>>
>>>> It can return early if bad is true. In this case, free_has_hwpoisoned cannot handle
>>>> the hwpoisoned subpages. Is this expected behavior?
>>>
>>> Yes, that is expected and safe: the whole folio is leaked if any bad
>>> check fails; neither healthy nor HWPoison page reaches buddy.
>>
>> For order == 0 folios, HWPoison is checked and delt before free_page_is_bad. But for order > 0 folios,
>> check order reversed. Won't this lead to divergent behavior?
>>
>>>
>>>>
>>>>>       }
>>>>> -     if (init)
>>>>> -             clear_highpages_kasan_tagged(page, 1 << order);
>>>>> -
>>>>> -     /*
>>>>> -      * arch_free_page() can make the page's contents inaccessible.  s390
>>>>> -      * does this.  So nothing which can access the page's contents should
>>>>> -      * happen after this.
>>>>> -      */
>>>>> -     arch_free_page(page, order);
>>>>>
>>>>> -     debug_pagealloc_unmap_pages(page, 1 << order);
>>>>> +     free_pages_sanitize(page, order);
>>>>>
>>>>>       return true;
>>>>>  }
>>>>> @@ -7059,7 +7108,14 @@ static void free_prepared_contig_range(struct page *page,
>>>>>               /*
>>>>>                * Free the chunk as a single block. Our caller has already
>>>>>                * called free_pages_prepare() for each order-0 page.
>>>>> +              *
>>>>> +              * If the original compound page has HWPoison page,
>>>>> +              * free_pages_prepare() has to skip sanitize at that time,
>>>>> +              * but now it is good time to do that.
>>>>>                */
>>>>> +             if (fpi_flags & FPI_SANITIZE)
>>>>> +                     free_pages_sanitize(page, order);
>>>>> +
>>>>>               __free_frozen_pages(page, order, fpi_flags | FPI_PREPARED);
>>>>>
>>>>>               pfn += 1UL << order;
>>>>> @@ -7141,6 +7197,69 @@ void __free_contig_range(unsigned long pfn, unsigned long nr_pages)
>>>>>       __free_contig_range_common(pfn, nr_pages, /* is_frozen= */ false);
>>>>>  }
>>>>>
>>>>> +/*
>>>>> + * Given some contiguous pages that have num_hwpoisoned HWPoison page(s),
>>>>> + * free only the healthy ones.
>>>>> + *
>>>>> + * Used at the end of __free_pages_prepare(). Even if having HWPoison pages,
>>>>> + * breaking down compound page and clearing metadata (e.g. page owner, alloc
>>>>> + * tag) can be done together during __free_pages_prepare(), which simplifies
>>>>> + * the splitting here: unlike __split_unmapped_folio(), there is no need to
>>>>> + * turn split pages into a compound page or to carry metadata.
>>>>> + *
>>>>> + * It scans every raw page of the compound page and causes nontrivial overhead.
>>>>> + * So only use this when the compound page contains HWPoison page(s).
>>>>> + *
>>>>> + * This implementation needs rework in memdesc world.
>>>>> + */
>>>>> +static void free_has_hwpoisoned(struct page *page, unsigned int order,
>>>>> +                             unsigned int num_hwpoisoned,
>>>>> +                             fpi_t fpi_flags)
>>>>
>>>> There are codes for order = 0 in __free_pages_prepare:
>>>>
>>>>         if (unlikely(PageHWPoison(page)) && !order) {
>>>>                 /* Do not let hwpoison pages hit pcplists/buddy */
>>>>                 reset_page_owner(page, order);
>>>>                 page_table_check_free(page, order);
>>>>                 pgalloc_tag_sub(page, 1 << order);
>>>>
>>>>                 /*
>>>>                  * The page is isolated and accounted for.
>>>>                  * Mark the codetag as empty to avoid accounting error
>>>>                  * when the page is freed by unpoison_memory().
>>>>                  */
>>>>                 clear_page_tag_ref(page);
>>>>                 return false;
>>>>         }
>>>>
>>>> Can free_has_hwpoisoned also handle order=0 pages? This way, the hwpoison-related handling code
>>>> can be centralized here.
>>>
>>> Yes, free_has_hwpoisoned() can handle a 0-order page. I can do this in
>>> a separate commit, not folded into this commit, because once we leave
>>> free_has_hwpoisoned() to handle the 0-order page, its end state will
>>> be refcount==1 and HWPoisonTakenOff. This is a behavior change from
>>> today's: refcount==0 and no HWPoisonTakenOff.
>>>
>>> The end state matters to unpoison_memory(). Today unpoison_memory()
>>> only calls folio_test_clear_hwpoison() as the page's refcount is 0. So
>>> after unpoison the page is not freed to buddy. In comparison I think
>>> the new end state is better: after handled by free_has_hwpoisoned(),
>>> __get_unpoison_page() sees PageHWPoisonTakenOff so unpoison_memory()
>>> calls put_page_back_buddy() to free it to buddy.
>>
>> This sounds like a reasonable adjustment. :)
>>
>>>
>>>>
>>>>> +{
>>>>> +     unsigned long curr = page_to_pfn(page);
>>>>> +     unsigned long end_pfn = curr + (1UL << order);
>>>>> +     unsigned long next;
>>>>> +     struct page *hwpoisoned;
>>>>> +
>>>>> +     while (curr < end_pfn) {
>>>>> +             if (!num_hwpoisoned) {
>>>>> +                     /* No more HWPoison page in [curr, end_pfn) */
>>>>> +                     free_prepared_contig_range(pfn_to_page(curr),
>>>>> +                                                end_pfn - curr, fpi_flags);
>>>>> +                     break;
>>>>> +             }
>>>>> +
>>>>> +             next = curr;
>>>>> +             while (next < end_pfn && !PageHWPoison(pfn_to_page(next)))
>>>>> +                     ++next;
>>>>> +
>>>>> +             if (next != end_pfn) {
>>>>
>>>> We reach here with num_hwpoisoned != 0. So next can not be equal to end_pfn?
>>>
>>> Yes, we can take the block out of "if (next != end_pfn)" and remove
>>> "if (next == end_pfn) break" too.
>>>
>>> One thing I want to add: unpoison_memory() on a page whose refcount is
>>> 0 (its ghp == 0 path) does TestClearPageHWPoison() without any lock
>>> the free path holds. If that races with the free, the scan runs to
>>> end_pfn. So I'd like to make it visible by:
>>>
>>>     if (WARN_ON_ONCE(next == end_pfn))
>>>         break;
>>
>> That reminds me of a scenario. Is below race possible?
>>
>> unpoison_memory            free_has_hwpoisoned
>>  get_hwpoison_page          PageHWPoison still holds
>>  if (!ghp)
>>   folio_test_clear_hwpoison
>>                             page_ref_inc(hwpoisoned);
>>                             SetPageHWPoisonTakenOff(hwpoisoned);
>>
>> PageHWPoison would be cleared while folio is still in PageHWPoisonTakenOff state.
>> So the folio is leaked. Or am I miss something?
> 
> Thanks, Miaohe.
> 
> Yeah, I think the race is possible, and the page is leaked: it ends up
> with refcount 1 and MAGIC_HWPOISON in page->private, but without
> PG_hwpoison, so it is not PageHWPoisonTakenOff and a second unpoison
> just says "already unpoisoned".
> 
> Before addressing this and your other comments here, a heads-up on
> the plan: following David's suggestion [1], I am splitting the actual
> fix out of this series, and will send it to you as a new, standalone
> series shortly. It keeps the whole high-order folio out of the buddy
> allocator if any of its pages is HWPoison, without the freeing part.
> The order-0 path in __free_pages_prepare() is left as is.
> 
> The "free healthy pages" part of v7 will come back later as a separate
> series on top of the new one. I will address your v7 comments there,
> when rebasing it.

No problem with this. Thanks.


