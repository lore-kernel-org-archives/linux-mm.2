Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32E80606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 16:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvfQpeaO
Received: by kanga.kvack.org (Postfix)
	id 3783C6B05B2; Sat,  5 Dec 2026 11:31:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 328B86B05B3; Sat,  5 Dec 2026 11:31:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F02B6B05B4; Sat,  5 Dec 2026 11:31:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D826E6B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 11:31:29 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C4C85805A1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:31:28 +0000 (UTC)
X-FDA: 85510469856.05.F233531
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 08D07C0009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:31:26 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PvfQpeaO;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796488287;
	b=EysmRVJLuCsXTAiB5V6IMUGlCoqvq4/cIXjaLbpCSwfh/T0IjrpEHrtMDOVmzpmGfJiBiS
	a1zsTZcZugw0X6nuoLRWW5i+20+0TjKWrUCs2N6pl0fe/4XI3fd1Z078oJuiO5JItpbYyH
	KWGUCEN51BMKZi7Dt5cC/8japTB8pQk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796488287;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FgM5kJz/KfoERuQmtyCR3W+iHAEPLNAPXnrN2U9ZNX4=;
	b=6xpTm25xE3bu+cT0VM4fQPagq2KM2yE0rMuoNJ7iuGPRVSJDsKsu0A5IlhE5L1bMfIvwBw
	RGDhlWtwu3p+0J/irJaHkDfwYzdFT8ksEHqRchr0KUEGuD2sHkUWqY2RwobhvZ4L2ywYVJ
	hfj+rtzx7bODFNZpamgvqK8He3pLv6k=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PvfQpeaO;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EA067601E4;
	Sat,  5 Dec 2026 16:31:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52EC81F0092B;
	Sat,  5 Dec 2026 16:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796488285;
	bh=FgM5kJz/KfoERuQmtyCR3W+iHAEPLNAPXnrN2U9ZNX4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=PvfQpeaOCC2Rxd7UM/qhJcG7LxTbeOeCrNYx66oo1iAx2BAuVjRaXZjT0FfmrISwJ
	 Zu4zu034AA7sZU6swCTXC1RtFInY6FOuoVKE3hnEcn2J6Vs2hUkHW6qoAHUel8KoE8
	 jdBWWBbcYgzLyGpQLdyUwrguenQGhl7tqdiVw8rsE9H88/JEaoybRu8IgjFIX6lKMW
	 UXFkXvjgC6OYiwvZTgFafxMEWELBJlBmVkfIdueU7s6kh2EOBz0uzmgzUNaV4nmJbB
	 TIMWdiLsXES5ZCiQj2bQWaXVyhOqAof8Yr/Q2w+I+7qcbj9h3xDlMXyl0ntUkR6+AU
	 yTX2wTqRZj4jQ==
Message-ID: <d1ccc122-7d6b-478d-95be-2e26ff339d66@kernel.org>
Date: Sat, 5 Dec 2026 17:31:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 25/31] mm/ksm: look up the folio again in
 cmp_and_merge_page()
To: sashiko-reviews@lists.linux.dev, Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>,
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-25-9aad65727632@kernel.org>
 <sashiko-outbox-251538@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-251538@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 08D07C0009
X-Rspam-User:
X-Stat-Signature: w5kuqaxsr4oi3m3oud9e8eu5gfmbt9au
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796488286-222934
X-HE-Meta: U2FsdGVkX19KZQB8BWZdeEmmvD44Nwm3kx910Q5roE0J1IBzPoq2Ho1YjuUT+xStMjzTnq9sY2c9gsvsyEG5rbT2K01NbB04nl0DcBazUbkYEv0suaZ/zzIuMfy9Zd5Cy/XtKtUaQWt/qAifpI4wKWclVznzplkmLFziJbTATMm70Gd0OMbDeAq4MSv32w71DRXaAqJ71oFA5GHtalRAvMl7qZNN1Mdt3/cwa7tWawBuL9zBGS8y88PEZH9knHse5KXrYhMMEtvJz4Pxt0ABJDRI3lVzqbi2GyxSEzhTtIrX7QFkJBOyIhUmVlJAyaE5BR3pE3u4ipRwvo59rw+de+mvtxq/Pg1rOKtqy/rDcsl34DG1a1UxHEYKxa2RWMqVOPmOXKnsr1awmQ7CW2I076suhV3acVObncMVsvTy7l9b429YeToZgPENxigjbaaRDHIQPpZO56CzlpcYaKkzIqIy2KPb89oOZfPP11H8dZV7c7XZcSMgtFOXVTnZPWWih9R99rfyWz7aunTlFvp8oGsqliLBB8iOSSX0QmsfewS05RMBexiEhZc2ncRoeH6SolfXjzZLTlSs5sKBdlhNF1jS4OjoZNQEcjJbAyg63pMiS6rZWmh5AVTTihL1wDSCXektQ0Z173/uQ/sRWovmd55fRvlxkhfkdruK0JOJgx70/WJ7LjC6pwfv2TL66ff+ne/0CTxMfkUaVk0saGxn+K9eKCKakbCpZ7MEHOw4WuHCZQLh9bEse5AV+QCsTGFH0JN4ts8zG0qS9N4il7YGHIZ03mKo5WoXgQ+cL+QvM2gL2HMgROhIQXe0xVlI15ShRtVbAVHXYCvqeP7mx4o8lZ9Aue4Jbo1hxhORDZUnLMzoN4feFslTnOUUBG6cLT5MiRGlxHQb1kKVBjvq9WXrqv9Ra9cx1l8VNt1bO3JCAr1oDnXGzEWYAoIh182BK1khSkTRqGVYa4+Xq88OmLV
 Um3Mr/0J
 y0s4PzEnPiWpSK3fAe6wNg+okJBe6MB2not1FResqCBApw+pPU6/NZArHfYo4kLoCo1evMIDGRjr0QCrJi5/UU5GjlDWihrFGbeNVJ6t/L4egbVn059ikl4qTiAWPGw06u6P3ufJZ0EqwttREL2A9iJHgNxNRRzy+EwuQJ7ApTlkawVD8EnlDHSSihiHv6gBBYwkOEXxPTboHxjVWnM9aOobwvPtHUjtjyDkdJlJRHMWJ5ahz+wY2SGeNai4LiUXTnnhfWoD8MdAjyjqmsldKFjwmOKUZ8v/61u6dVcFeRESmKD3wsyXS8nTjKd5CAQulz/YQAElcB3T8RE2CzVQLJvihNzKWa78srzzJV5/LQyPrJTGW3+Ayn0XDMXd4bv7sQSvbKIVh8pO+sKQM3RSfRkVQkfnghXwOfhQE+cHdgt+0CiSgzGUduB1qDBpM/GbejEtVMH75uBqQ7RiGttYXcqXkJrgNhdb5rDacFsddS7hQcuaSiz/nIlTomxTTdoC0OifSVtrWfopieEzZ+Zby//z729Hkz5wqjNtCeZTh2NXDdkANO4SCMPXS5Sozjt/+PB3mXLNgPoLe3YFYTR4d9jE0hSLGaFjUt75d+3YTjlgYG+EAgUWJRM8Zkg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 13:59, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/ksm: commit message misidentifies split site in
>   cmp_and_merge_page()
> --
> 
> commit ed8f59006b0ed44569cb0213b72846e080677d95
> Author: Chris Mason <mason@kernel.org>
> 
> mm/ksm: look up the folio again in cmp_and_merge_page()
> 
> This commit reloads folio with page_folio(page) after calling
> try_to_merge_two_pages() in cmp_and_merge_page() to avoid comparing a
> stale folio pointer against tree_folio.
> 
>> try_to_merge_two_pages() gets a page (not a folio) passed and can end
>> up splitting a large folio in try_to_merge_one_page().
>>
>> However, cmp_and_merge_page() does not look up the page's folio again
>> after possibly splitting it, but compares the stale folio against
>> tree_folio since commit a35d8872dae7 ("mm: remove PageTransCompound()").
> 
> [Severity: Low]
> Is try_to_merge_two_pages() actually the split site that causes the stale
> folio == tree_folio match?
> 
> If page and tree_page belong to the same large folio, ksmd holds two
> references on it, so split_huge_page(page) inside try_to_merge_two_pages()
> fails with -EAGAIN in __folio_freeze_split_anon() and leaves it unsplit.
> 
> If they belong to different folios, splitting page's folio cannot make
> tree_folio equal the stale folio, so split is false and folio is never
> locked.
> 
> The split that makes folio stale before unstable_tree_search_insert()
> happens in try_to_merge_with_zero_page(), where ksmd holds only one
> reference.  When page 0 of the former large folio is later returned as
> tree_page, tree_folio matches the stale folio.
> 
> Updating the commit message and comment, and reloading folio right after
> try_to_merge_with_zero_page(), would match the actual split site.

God is this Sashiko output hard to understand.

I'll leave it as is, the code is correct.

-- 
Cheers,

David

