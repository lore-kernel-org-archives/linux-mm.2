Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B61A5606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSfkbFnN
Received: by kanga.kvack.org (Postfix)
	id CCBA56B07AC; Thu, 10 Dec 2026 06:48:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA2E46B07AD; Thu, 10 Dec 2026 06:48:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB94C6B07AE; Thu, 10 Dec 2026 06:48:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 945936B07AC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:48:05 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2A7CB1606C3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:48:05 +0000 (UTC)
X-FDA: 85527899730.30.306E8E8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 6541140007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:48:03 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gSfkbFnN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903283;
	b=tl5HYpteTzYBPqwssBjiv4/SZnOEsMO5LH9AlMUL/+QmugNMaOlO2Ps87ogDelGPnS6cBu
	0EzXq7Zm8CyHOwbUXSziRkkIDN9VCBmnhSCUNoVpCkyGSFOLJ6U2gRlnc7/FODsLaL/EGu
	IhuvfR8q9Aio+xsKKYU35ooOXLs2Tyk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903283;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LxTIzMqxxRXVSnddRa1yyC5DhC6CNGcKczS0tIi2NaQ=;
	b=C9+7lck4V1KTZFna5rlWYbYAC+lBV4oCG28Ranz7YUR7GGHKFRZ9NkrIuSOng91ESuYFPW
	yQGdua/bkIYgJCVnRWZE7ov0ELic7rF80s9sp9TwiXNNaH32fvICihDtCnZ82pnAs2VJ2a
	0JQGtAWEiiBG1dvJ4JRwVFSoJozG1ao=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gSfkbFnN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 083C862283;
	Thu, 10 Dec 2026 11:48:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CB031F00A11;
	Thu, 10 Dec 2026 11:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903282;
	bh=LxTIzMqxxRXVSnddRa1yyC5DhC6CNGcKczS0tIi2NaQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gSfkbFnNTODoCx2bIB+0+gyNyWHegclUySyUL5pNYgurWTbulwY8FfY2lC6nNookw
	 0ypweZYQeJYLH+GTYneOpLcZrhplZ1hCcxGQ7ZEfVFD3aeCMq0feXhOTyp0PKyKDu/
	 jRwHj7KegwjdbwNRsFVbwdXMIdoRdVP01ceB0OKWmKkqhsGkZPQcnb/7hckwbQfGtx
	 +eFkJP3VhauOQjbplde4xJeU4DFhFTs/oveTkrodjKPGqIXPbpNNkD38uQkcvKy6vq
	 XcJ52zKTTBg/6ZwcJp2SIUt8t1pJm2y7D/RxS+HYL3WbHcYXbBPZ7i/iGpGyVFsYKM
	 qp7uy5gNJ5t1w==
Message-ID: <86ae535a-8930-4327-81c8-959280458a78@kernel.org>
Date: Thu, 10 Dec 2026 12:47:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 2/3] mm/page_alloc: only free healthy pages in
 high-order folio
To: Jiaqi Yan <jiaqiyan@google.com>, Miaohe Lin <linmiaohe@huawei.com>
Cc: osalvador@kernel.org, ljs@kernel.org, ziy@nvidia.com,
 willy@infradead.org, osalvador@suse.de, jackmanb@google.com,
 hannes@cmpxchg.org, nao.horiguchi@gmail.com, william.roche@oracle.com,
 tony.luck@intel.com, wangkefeng.wang@huawei.com, jane.chu@oracle.com,
 akpm@linux-foundation.org, muchun.song@linux.dev, liam@infradead.org,
 rientjes@google.com, duenwen@google.com, jthoughton@google.com,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, vbabka@suse.cz,
 rppt@kernel.org, shuah@kernel.org, surenb@google.com, mhocko@suse.com,
 boudewijn@delta-utec.com, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>
References: <20261110053331.2708996-1-jiaqiyan@google.com>
 <20261110053331.2708996-3-jiaqiyan@google.com>
 <ac843d8d-4415-85f3-6832-e3faf5cfd04f@huawei.com>
 <CACw3F51CU9XQDfUkdiOnb0OOMaQ=c=3vdrOBbAGipHdXmG0SUw@mail.gmail.com>
 <c6350a5e-29ab-602e-95e4-30063198d9ac@huawei.com>
 <CACw3F531bLgkWSDA69jLAd+cM++G+e88Y5MSWYZtC8-yOfvWwA@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CACw3F531bLgkWSDA69jLAd+cM++G+e88Y5MSWYZtC8-yOfvWwA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 5szk8kni4fwc4g6jkk9y6xcdz794bq53
X-Rspamd-Queue-Id: 6541140007
X-HE-Tag: 1796903283-867888
X-HE-Meta: U2FsdGVkX19d/2C2mLxNs3PZvRmzhq8+TOsGH8fvaTxcfLksjZsWIA2kPvUyiE1EmVHQ67mII98jnIPgNr+xX7q+tXrkgsprNl2PSYla6Xpr3n0Xe0h44/DZA37RHxL/dMCNxwUzLfN8tDPZbJkD12LGShcxf6EG8+mEkc+tOd7kDbqTZbeeU0rrLsNz7MdAr1AQ/slNqeIv8KPiZwakX+n03zZrMf9oIlj70OS2rhvND86H7z/ixGaP8t2ehatv4B4h10J5uFlkg6LjfIewNZmcywkjdQsc9lsknM62mvcd4exBxWjU/oHMIrZfk4bdzQ7vQ+R4DqIGUzTyJlY3iymaa3DT4ERMEqPal+6PEXGPUxhJJb8ByQhmhy0EyYnNu/qMu/caL5tc028TCqQNhnhBAqIZOpYB4XcZZsmtmVTS5URyv5bzpNWv2Dxuq2N3W0mZNenps+g3bFkUoRGJO1ck7BIFaYh74mmbY+DFpSprbyRAaCOz0/umyL1xb/7n1RIErkiiSdkdMJw8yUWBP41kCCrPVAH1Rzdp2qKJX2wDHfZ7KRd3NKYB5HHvldcUsy+t1i7VVV1qsY4znCY5Cv0jq5/T61XKD3eL59C6PV0AQhcKSSeLJpZOa1l1lpvlrYb8z2RxxePUgokVZimKZLhVs7O+S+Ro46+3uhszRMZ2+0oDm+b/sO6v7tT+D7DcBmnZvmtqV/iUheF3iFuLjmHPguwcJutPVxxLU9zVp8Am7gSmoicqfeFHgdoH6ga4hKlvdCRPrPl6ew+7K8kor96uLqUBfWGSWl/NWU/Gemyh/tXFf6Ef8qnU3YztbbhgO7bCZbjt0C8MGCGWrKS4eQih2/LlouWZrdYlq5xj9DQmK9ziyoO8SWlsMmGLx8ctTE0GeKVkJsSkc5QfqpC5fYU/sD42O+rMvYcVVJ6hqwRGms446VMLoTJSLyoqLLtdI2oZq9+F1R1tB8o5bj0
 JiK5C/mM
 C5WrtTxLqF6LornmIj0WCeBLV/jYlPhylk27qWjBMo5Zf1qm9INLlZGU0kjpoRkjhJ0evKtbBsX37DsAokg2zDLOyTqQLEQ2LWUscyzYtU0WHXKZct4djIuhajqOLTta2jjOoPPfKFjTlvhAuF7ICCquKRFoaSf+vBI75+i0NP2VJTugdz1UaobpOLIZ+MeW6Kc0A2bYeF6T9d4d6DzdMK69y4RcvvQCEylR5DFuT8NdjKxzHpAIE+VOdo04JQxLdvhIDLZKt3vKpKBWzj1m9gISQlXHEyNIHNU8feSBxmg3HiyhKKrbr2W+YNbBjPmUnzQ8lJ3s/4AB+tzdH4TP3dMupPIbStlbXcDxl+q3ap7yET1fyjkN4cTbdPI1mtprlQUkLEeFFdnQ4Z6triktbg1h7OElftt4jpMh8HXQBQNVEUZ2y2c7R3Z+b1pcHxxLr1YjnyfOePa0gH06F5k9ML9989+ltdf/52zigkae5JLvtu4JSA4DqPr9cW2/TYeFJuwE0HMCmBKMgvPvoktOGC9eZhGP3hPdkDHztY/d/Lh9GnpQfXfAQ2i4vWtbEv6DaGO5mb+OltLHHmAn2ofZpk0sTAn7hO0tWnOzTnICiCnTS7JqgsomV+vIBUCPctkhpi14Wu1EOi48xtcD939sgWAZ7umVZegZxJeuVhEft37KKmOVby5oxtup0CAtYEaabAhr+21MrCR3B1O0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 02:26, Jiaqi Yan wrote:
> On Wed, Dec 2, 2026 at 1:19 AM Miaohe Lin <linmiaohe@huawei.com> wrote:
>>
>> On 2026/12/1 6:39, Jiaqi Yan wrote:
>>>
>>> Thanks for your review, Miaohe!
>>>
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
>>>
>>> Yes, that is expected and safe: the whole folio is leaked if any bad
>>> check fails; neither healthy nor HWPoison page reaches buddy.
>>
>> For order == 0 folios, HWPoison is checked and delt before free_page_is_bad. But for order > 0 folios,
>> check order reversed. Won't this lead to divergent behavior?
>>
>>>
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
> fix out of this series, 
Yes please. As small and simple as possible.

-- 
Cheers,

David

