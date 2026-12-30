Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE3C0606A6B2
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 15:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ivv9earj
Received: by kanga.kvack.org (Postfix)
	id BC7E06B05B4; Wed, 30 Dec 2026 10:58:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B78566B05B8; Wed, 30 Dec 2026 10:58:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8E856B05B9; Wed, 30 Dec 2026 10:58:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7B8F86B05B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:58:04 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CDFB9160B85
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:58:03 +0000 (UTC)
X-FDA: 85601105646.03.3535D76
Received: from out-228.mta0.migadu.com (out-228.mta0.migadu.com [91.218.175.228])
	by imf31.hostedemail.com (Postfix) with ESMTP id 6AA8320006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:58:01 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Ivv9earj;
	spf=pass (imf31.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.228 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798646282;
	b=Ujv0ofA43uatvwukAQ9gBmq0BX2rSBDVLVE6RFmBXHj+j5YZphD8snmkUFggDjmqU4su6d
	QxXWs3b0n1S02AKjmYzJFspJEel7J6FOStYr8CL033OPpJnybY3lb0eSDjZSWr51Vb55fX
	1utXm6orEuh95rjwgtQI1qhe+WOFhF4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798646282;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cn0zpjb5QqwGYvg0hmrYpYDtQgxaYP/66Nld+cj8uF0=;
	b=AZFjiwB4TWimQqKxrOK4HbDtkTp5xSZMTPQLHOiVIIeu7zrwLL49YVcYfBP88uISi7q/9L
	efM6vx5aCA27G/EBltppO93YO1jnhXkx48ea0+4wX5n3WGBpSI6ZRJjnG8iQZ0SsnZ9XwI
	8wM3chWsPzfcc1kepQbVWCW/VzHsZjQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Ivv9earj;
	spf=pass (imf31.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.228 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=v06zwdos65lCYHwt7UwipJ4QIduH1fA0IjyVFvCGTyU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798646279; v=1; x=1799251079;
 b=Ivv9earjUaT9cSRBvuqJwIgdE4QKMpCefGEDtntkeLRFylqKd2TZjrotICVmj74TLbt822O0
 DFGX2tbAWQtq49L0RemoQisQFxvqeBv4HrPUaAtsglgOndQf7VP2/h5/WUyM+hUFg4BZQQ4Wd3V
 22+xYkvFzRRcTSnRtomq7WoE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 9ebfe93fe3062277;
	Wed, 30 Dec 2026 15:57:58 +0000
X-Mizu-Trace-ID: 9ebfe93fe3062277
X-Migadu-Flow: FLOW_OUT
Message-ID: <e8f852c8-217e-4f03-98d5-8edcd97ad502@linux.dev>
Date: Wed, 30 Dec 2026 15:57:53 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for 7.6 13/26] mm: add PG_folio for rmappable folios
 except hugetlb
To: Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261229180107.906818-1-usama.arif@linux.dev>
 <EE247620-6B5E-4419-A219-1EEB0A80AD0A@nvidia.com>
 <a2739dcb-4d32-4f48-b7f1-69d807807f8e@linux.dev>
 <88605889-85A1-4F66-B13B-5FBB54CD22F9@nvidia.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <88605889-85A1-4F66-B13B-5FBB54CD22F9@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: zuyd861i8gnuyz7hh3i5ghoa66pbmc3w
X-Rspam-User:
X-Rspamd-Queue-Id: 6AA8320006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798646281-904190
X-HE-Meta: U2FsdGVkX19qSC3+y5VDmUVLYCopbC1STGujmv15Il2JnTQ6eWRWhBNO4V85aIOdzMETf0L4aUIvNJ5bHY/HQhOwU94FBLBJ/AXv7kbLKKJIKtOy6Ox6Ka0jd/N6SljnwuP4pE03aVs4cOjfVIYo08bdP6zqhA54i9URsF0Yi9ABNMnmUPoEpKsOfeLaJj54LTdI0F6S8pKwXN1cqG7cnrlKjVoTmpQDKuYEyX/7XdElcQK+2tPnXgu/9EbtTGooEQuNIAs0lzHmYUueqM5ukmEEe79jKyNAZdd9H/nmDyZF+o2uaHINi0p5EHoeEIYAAyPPX/qi8OYzOC13s9s7+qeu1Z3u6kJbGFHWwR8hXGmF0P9lb7NWJwSLCTno8JRYJRbWiMEiMd4R9Qy8z+9oyI01JzXOlTh+pqORAiLchxDMH0mqZbrH1LcF8Q1K1ve9lATAzCC4sSEydTGiQfkcgRthlL+X/kH/j8C7RgrprCm1Wg6ZnJ8x1fzoab46rn/ETRzr+dd1GL4+R37EAcJkEg0pQ+EX/EU2LDnI/Sx9ISB3lTbzIaG0TwKUUxidCWvoW5cv4O35Qch1O5i+JW0eHKx1St7Ms9gXl4O5M49OsaaCNrXzLHupd76o51kmucT7hx7e7nfXo4fKOd1ikpcqDoQOqCYj0ECHcEbMpELGQFHVwh6mL4kxgSY1KqOPCp0HAZP+GhTmLzPKQlD1FBxmRpdIrgWlt19kYK2DtDvmMMnMnVJSX8BAZfxh9w5A4qV6HeaBut/LkMpXd7tV7iSf0nqOQmezzTyHAR+qLLLVAuM3aMEiNtEe6W2Z7jBE1HmENztr+zeCpY7IPMdPLqNGDvUc/mi/d8rbDZon9hqVr70jsHhgL1vVLAN+YccP0x53LBPGtLbUlSvOWwBni5xlyKXV8Uu3rItnop325XULKyKTiem9wN5Y/MHMNV+zd3tNIXrli2/szw2dCKrH1Wr
 0r93lnoD
 dsBaHz7FeKaOFfpBQagVoxRs2+mzNrNVEklNa4z3xj9Wlk93ikZ8CfYR3aI0wZWk907UU1Hgs34k25WOZ2VeLhu30qEPM4tYaELqa1Sa63uI9kf+otyFS0f++PxCYM2qoaCb55DL4bsirfGUqwx8g6wTKOipUXBDeKDzu/vhUBAAAUnI6Md7aU31cGgRAbQd6QkRqnrzeCW0VYRQ3VDUlBmc111t20+Z2M5zc/IZpMJWn8/uLehexnsu6XHtGevPNxOgJonXRAqhY7W42qhF7/2LhTptoy+/yMNhvcw3npc6d2ZNpdNQe0O9JxOgoLkzbLB5pVbdI8OQAuH5MqVywYnMwU38MLjqjdB8mpV7rknJQJiP5nmtw/QxRcJxCtwHKxfeqstRL2KIqcVzP2xRJpWVs9Kn/pVRbG7kmLiTiIl9QUnVj/hPLO93NMvak9lvWmo2BsbsWvyjn9K14dCKZgEnzvJi2xKSkNhD+f7c8Qbs3rwav+liQQ28IF9dIWZBJvFeSP//hm0dWgk9OGwA9odvsZRGCJOnJhfa81BzUfY4UrBhYcszzvGvNbvg48ax54fakv7woWBe3iyi+VMwU3yPmEzvUK1T+yO2KqjuP2G3vsSpcvkbYFQ1siyKTqvnEsDg/0jx8PqpzI7ezdYCAsS9UWcn03VmlHw+TKy3rB3KD5IlipaIxlKA51364tLkgvc+KgCXAvJ/iT7ABeCKCSZhI55N1vGOoLqdrpljnTT1ElBMjptV1lxN0GoNWsmGUN554VbJOi2FiP5TCcovkD/H0FF/ePSlnN+d34hXqwlcc6zUVD6lmH0ZM1kuBQQ78vvMaBVYGtSsCXGOr4HFE9KhQIISGHP0EMmJMaYgEjAf2OAexX23FvuFo+GDX2wG/egAlJ6Itqzu4JoUBo5peI4WYgN8FWpBpDnpxSPaq2/rJW3yHEXwXI0wIELFeX6QReJzvAGc2WlQpAn6KH9hp4BgCGw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 30/12/2026 07:20, Zi Yan wrote:
> On 30 Dec 2026, at 8:46, Usama Arif wrote:
> 
>> On 29/12/2026 10:19, Zi Yan wrote:
>>> On 29 Dec 2026, at 13:01, Usama Arif wrote:
>>>
>>>> On Wed, 16 Dec 2026 15:03:04 -0500 Zi Yan <ziy@nvidia.com> wrote:
>>>>
>>>>> PG_folio is used to mark every page of a rmappable folio, except hugetlb
>>>>> folios. hugetlb folios have their own rmap handling code, so PG_folio is
>>>>> not set to keep the code separate from normal rmap code.
>>>>>
>>>>> For PG_folio accessors, only PageFolio() and __SetPageFolio() are added,
>>>>> since PG_folio is only set at folio allocation/initialization time and
>>>>> cleared via ->flags.f directly when the folio is freed to buddy. For folio,
>>>>> folio_test_rmappable() is added instead of folio_test_folio() to avoid
>>>>> confusion.
>>>>>
>>>>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>>>>> To: David Hildenbrand <david@kernel.org>
>>>>> To: Zi Yan <ziy@nvidia.com>
>>>>> To: Andrew Morton <akpm@linux-foundation.org>
>>>>> Cc: "Liam R. Howlett" <liam@infradead.org>
>>>>> Cc: Vlastimil Babka <vbabka@kernel.org>
>>>>> Cc: Mike Rapoport <rppt@kernel.org>
>>>>> Cc: Suren Baghdasaryan <surenb@google.com>
>>>>> Cc: Michal Hocko <mhocko@suse.com>
>>>>> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
>>>>> Cc: Nico Pache <nico.pache@linux.dev>
>>>>> Cc: Ryan Roberts <ryan.roberts@arm.com>
>>>>> Cc: Dev Jain <dev.jain@arm.com>
>>>>> Cc: Barry Song <baohua@kernel.org>
>>>>> Cc: Lance Yang <lance.yang@linux.dev>
>>>>> Cc: Usama Arif <usama.arif@linux.dev>
>>>>> Cc: Kiryl Shutsemau <kas@kernel.org>
>>>>> Cc: linux-mm@kvack.org
>>>>> Cc: linux-kernel@vger.kernel.org
>>>>> ---
>>>>>  include/linux/page-flags.h | 22 +++++++++++++++++++++-
>>>>>  mm/huge_memory.c           |  1 +
>>>>>  mm/internal.h              | 11 +++++++++--
>>>>>  3 files changed, 31 insertions(+), 3 deletions(-)
>>>>>
>>>>> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
>>>>> index 0da1f1ec2e230..0abc933fdb45b 100644
>>>>> --- a/include/linux/page-flags.h
>>>>> +++ b/include/linux/page-flags.h
>>>>> @@ -101,7 +101,7 @@ enum pageflags {
>>>>>  	PG_owner_2,		/* Owner use. If pagecache, fs may use */
>>>>>  	PG_arch_1,
>>>>>  	PG_reserved,
>>>>> -	PG_folio,		/* Do not use: reserved for folio identification */
>>>>> +	PG_folio,		/* Page belongs to an rmappable folio */
>>>>>  	PG_private_2,		/* If pagecache, has fs aux data */
>>>>>  	PG_reclaim,		/* To be reclaimed asap */
>>>>>  	PG_swapbacked,		/* Page is backed by RAM/swap */
>>>>> @@ -571,6 +571,26 @@ FOLIO_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>>>>  	__FOLIO_CLEAR_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>>>>  	__FOLIO_SET_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>>>>
>>>>> +/*
>>>>> + * PG_folio is set on every page of a non-hugetlb rmappable folio at folio
>>>>> + * allocation/initialization and cleared when freed to buddy allocator.
>>>>> + * hugetlb folios and zero folios (order-0 or huge) do not have it.
>>>>> + */
>>>>> +static __always_inline bool PageFolio(const struct page *page)
>>>>> +{
>>>>> +	return test_bit(PG_folio, &PF_ANY(page, 0)->flags.f);
>>>>> +}
>>>>> +
>>>>> +static __always_inline void __SetPageFolio(struct page *page)
>>>>> +{
>>>>> +	__set_bit(PG_folio, &PF_ANY(page, 1)->flags.f);
>>>>> +}
>>>>> +
>>>>> +static __always_inline bool folio_test_rmappable(const struct folio *folio)
>>>>> +{
>>>>> +	return test_bit(PG_folio, const_folio_flags(folio, FOLIO_HEAD_PAGE));
>>>>> +}
>>>>> +
>>>>>  /*
>>>>>   * Private page markings that may be used by the filesystem that owns the page
>>>>>   * for its own purposes.
>>>>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>>>>> index 9bb4b7bb37ef8..dfa0ad8f524be 100644
>>>>> --- a/mm/huge_memory.c
>>>>> +++ b/mm/huge_memory.c
>>>>> @@ -3861,6 +3861,7 @@ static void __split_folio_to_order(struct folio *folio, int old_order,
>>>>>  		 */
>>>>>  		new_flags.f |= data_race(folio->flags.f) &
>>>>>  				((1L << PG_referenced) |
>>>>> +				 (1L << PG_folio) |
>>>>>  				 (1L << PG_swapbacked) |
>>>>>  				 (1L << PG_swapcache) |
>>>>>  				 (1L << PG_mlocked) |
>>>>> diff --git a/mm/internal.h b/mm/internal.h
>>>>> index 23c6b6d19b6af..eba5cff203763 100644
>>>>> --- a/mm/internal.h
>>>>> +++ b/mm/internal.h
>>>>> @@ -822,8 +822,15 @@ static inline struct folio *page_rmappable_folio(struct page *page)
>>>>>  {
>>>>>  	struct folio *folio = (struct folio *)page;
>>>>>
>>>>> -	if (folio && folio_test_large(folio))
>>>>> -		folio_set_large_rmappable(folio);
>>>>> +	if (folio) {
>>>>> +		int i;
>>>>> +
>>>>> +		for (i = 0; i < folio_nr_pages(folio); i++)
>>>>> +			__SetPageFolio(folio_page(folio, i));
>>>>
>>>> Hello Zi!
>>>>
>>>> Do we need this on tail pages already? As far as I can see, the functional
>>>
>>> Yes. This paves the road to memdesc where each page’s memdesc will have
>>> the page’s type. For folios, pages within a folio will have a folio page
>>> type (to be precise, willy’s memdesc has file folio and anon folio and
>>> hugetlb might be hugetlb folio).
>>>
>>> After this patchset, the plan is to make page_folio() to return NULL
>>> for non-rmappable pages, so a per-page flag is needed.
>>>
>>>> checks all use folio_test_rmappable(), which only looks at the head page.
>>>> Only the DEBUG_VM checks in patch 24 and dax_folio_init() itself test tail
>>>> pages. Could marking just the head avoid the +47% on unzeroed order-9
>>>> alloc+put, and the second set of vmemmap templates in patch 16?
>>>
>>> This is the performance cost of the folio page identification,
>>> but in reality, I am not sure when a folio will be allocated without zeroing.
>>> So the cost might not be visible.
>>>
>>
>> Page cache readahead, khugepaged and THP migration all do, although the I/O
>> or the copy probably hides most of it (I havent measured).
> 
> Got it.
> 
>>
>>> If you have a better idea on how to reduce the overhead and keep the per-page
>>> identification, I would love to incorporate it into the patchset.
>>
>>
>> The prep_compound_tail() idea from your cover letter works well. I tried it
>> with a new ALLOC_ flag passed from the folio allocators to prep_new_page(),
>> diff below. Allocating an order-9 folio without zeroing (batches of 128, in a
>> VM) takes 578 ns before PG_folio, 1128 ns with this series, and 683 ns with
>> the diff. Order-0 and order-4 don't change. Maybe this could be folded into
>> this series instead of doing it later? (I have added the diff I used at the
>> end to test, generated by claude)
> 
> Great! I will try to incorporate your idea. Instead of adding
> prep_rmappable_page(), I might change page_rmappable_folio() to call
> prep_compound_head() and prep_compound_tail() and move page_rmappable_folio()
> inside prep_new_page(). I can also drop page_rmappable_folio_unfreeze()
> since folio_ref_unfreeze() will be sufficient.
> 

Sounds good! Yeah it was just PoC to see if the regression can go away,
would need to be worked on properly.

> Thank you for your review and code. :)

No worries! I will try and review the rest of the patches next week,
The sashiko feedback on patches 20 and 22 is real, but apart from that most
of them patches looked good to me.

Happy holidays!
Usama

> 
>>
>>>
>>>> The DEBUG_VM checks would then have to test only the head instead of the
>>>> first and last mapped page, and fsdax could mark all pages at memmap init,
>>>> as you already plan.
>>>
>>>
>>>
>>>>> +
>>>>> +		if (folio_test_large(folio))
>>>>> +			folio_set_large_rmappable(folio);
>>>>> +	}
>>>>>  	return folio;
>>>>>  }
>>>>>
>>>>>
>>>>> -- 
>>>>> 2.53.0
>>>>>
>>>>>
>>>
>>>
>>> Best Regards,
>>> Yan, Zi
>>
>>
>> diff --git a/mm/compaction.c b/mm/compaction.c
>> index 571ab64177ba..b413dcac5559 100644
>> --- a/mm/compaction.c
>> +++ b/mm/compaction.c
>> @@ -1888,16 +1888,17 @@ static struct folio *compaction_alloc_noprof(struct folio *src, unsigned long da
>>  	dst = (struct folio *)freepage;
>>
>>  	post_alloc_hook(&dst->page, order, __GFP_MOVABLE, ALLOC_DEFAULT);
>> -	if (order)
>> -		prep_compound_page(&dst->page, order);
>>  	cc->nr_freepages -= 1 << order;
>>  	cc->nr_migratepages -= 1 << order;
>>
>>  	if (page_has_movable_ops(&src->page)) {
>> +		if (order)
>> +			prep_compound_page(&dst->page, order);
> 
> movable_ops has no high order pages, so this can be dropped.
> 
>>  		set_page_refcounted(&dst->page);
>>  		return page_folio(&dst->page);
>>  	}
>>
>> +	prep_rmappable_page(&dst->page, order);
>>  	return page_rmappable_folio_unfreeze(&dst->page);
>>  }
>>
>> diff --git a/mm/internal.h b/mm/internal.h
>> index ea70b01a1d1b..68874dd4fda0 100644
>> --- a/mm/internal.h
>> +++ b/mm/internal.h
>> @@ -840,17 +840,19 @@ static inline struct folio *page_rmappable_folio(struct page *page)
>>  }
>>
>>  /*
>> - * Turn a freshly allocated, fully prepared page that is still frozen
>> - * (refcount 0) into a rmappable folio with a refcount of 1. The folio is
>> - * set up before it is unfrozen: speculative references (e.g., GUP-fast)
>> + * Turn a freshly allocated page that is still frozen (refcount 0) and already
>> + * has PG_folio set into a rmappable folio with a refcount of 1. PG_folio must
>> + * be set before the folio is unfrozen: speculative references (e.g., GUP-fast)
>>   * can succeed as soon as the refcount is 1.
>>   */
>>  static inline struct folio *page_rmappable_folio_unfreeze(struct page *page)
>>  {
>> -	struct folio *folio = page_rmappable_folio(page);
>> +	struct folio *folio = (struct folio *)page;
>>
>> -	if (folio)
>> +	if (folio) {
>> +		VM_WARN_ON_FOLIO(!folio_test_rmappable(folio), folio);
>>  		folio_ref_unfreeze(folio, 1);
>> +	}
>>  	return folio;
>>  }
> 
> this is almost the same as folio_ref_unfreeze(), so can be dropped.
> 
>>
>> @@ -884,6 +886,15 @@ static inline void prep_compound_tail(struct page *tail,
>>  }
>>
>>  void __prep_compound_page(struct page *page, unsigned int order);
>> +void __prep_rmappable_page(struct page *page, unsigned int order);
>> +
>> +/* Prepare a page of any order as a rmappable folio, with PG_folio set. */
>> +static inline void prep_rmappable_page(struct page *page, unsigned int order)
>> +{
>> +	__SetPageFolio(page);
>> +	if (order)
>> +		__prep_rmappable_page(page, order);
>> +}
> 
> Basically, we clearly separate compound page preparation and rmappable folio
> preparation. I think it is an improvement.
> 
> <snip>
> 
>> diff --git a/mm/page_alloc.h b/mm/page_alloc.h
>> index 5a5a90907ec1..d4632e715074 100644
>> --- a/mm/page_alloc.h
>> +++ b/mm/page_alloc.h
>> @@ -57,6 +57,7 @@
>>   * alloc_tag_sub_check().
>>   */
>>  #define ALLOC_NO_CODETAG       0x1000
>> +#define ALLOC_RMAPPABLE	       0x2000 /* set PG_folio, needs __GFP_COMP */
> 
> I think this new ALLOC_ flag clarifies the allocation intention and is a good addition.
> 
>>
>>  /* Flags that allow allocations below the min watermark. */
>>  #define ALLOC_RESERVES (ALLOC_MIN_RESERVE|ALLOC_HIGHATOMIC|ALLOC_OOM)
> 
> 
> Best Regards,
> Yan, Zi


