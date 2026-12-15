Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 780EF606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWe/WQet
Received: by kanga.kvack.org (Postfix)
	id 5F9096B05BC; Tue, 15 Dec 2026 05:51:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D1416B05C1; Tue, 15 Dec 2026 05:51:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4BFE06B05C2; Tue, 15 Dec 2026 05:51:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 150306B05BC
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:51:05 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 781571A0E07
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:51:04 +0000 (UTC)
X-FDA: 85545900048.13.C106A10
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id BD02110000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:51:02 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JWe/WQet";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797331862;
	b=kWgZ46UOpDmi0JlVcenPL4OF4PFks/+7zl12o0JvP/3jEpV6lHw55sKn/bDqX5CftP2YFd
	VB/QlcMxe5OE8SBimAYwtkLAmq99DQndc2kXy1w4SQ0P//5syqYMRIMKhgLdShrbQiBUZI
	zgAqugCMyNCABSWi/5IdbR7s8VygxRs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797331862;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g9m7jnkqQa82RNED32B8JFtHJuJoTpVOmQ7UJd2/WD4=;
	b=QhGyBLOgjTRYw8i6oHF1uVVyVWB3jVNiR0s0POvYN/l9C4j8IrC0gz/wnMGemW1v1+kOzk
	2qYGnbIGK8dxNW4jzq+iqqovz0lxw/ZiHwspPV+xdMLdkk9MgMxOSWEvXu9G0B/QiSx+1a
	wWAcGQynHDxrRRXiPjrrf5ik+jUoUGs=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JWe/WQet";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 02F6F623AC;
	Tue, 15 Dec 2026 10:51:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25221F01564;
	Tue, 15 Dec 2026 10:50:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331861;
	bh=g9m7jnkqQa82RNED32B8JFtHJuJoTpVOmQ7UJd2/WD4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=JWe/WQetj/EtFuY7ugWE0+Xx/5cQAoD/ScZi5VbgJfFz8DSXhLba7g6HeOvvLw2Nr
	 1A5w50QdhcSZ96Kr5mdJQd8g8oamB8nvFcPmWZK09LuVy8Ixavh+21d9h/ozccgYVd
	 r7cqihJ65qbC9/m25Ql0GtkmXnZTk1BRjmUZdahPlegJ9A+vVDdwMg7X3GrGYi41fV
	 scVuvkLD6WDHxZWiM/1fJ4v9HuI8tSnksyS5qUXqYHgOZhpyRNgBqbzEM9akGbTGyd
	 rfkuoPM7On62tsJ9QBUpMgV5CAXKEhyQSxhIcmj7HmFNgiP7+AoZls3GEBxc/hdTAH
	 lMbAdmZDboeAg==
Message-ID: <65bed7e9-01f2-461b-b60d-ae5588216cb1@kernel.org>
Date: Tue, 15 Dec 2026 11:50:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC net-next 4/8] mm: add split_page_compound()
To: Zi Yan <ziy@nvidia.com>, Naman Gulati <namangulati@google.com>,
 netdev@vger.kernel.org
Cc: linux-mm@kvack.org, Jesper Dangaard Brouer <hawk@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mina Almasry <almasrymina@google.com>, Willem de Bruijn
 <willemb@google.com>, Luigi Rizzo <lrizzo@google.com>
References: <20261212010810.3436586-1-namangulati@google.com>
 <20261212010810.3436586-5-namangulati@google.com>
 <DNIZ4DCVGJ33.3KHOBRO12NLOD@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <DNIZ4DCVGJ33.3KHOBRO12NLOD@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: iez7fqnuub5hsbinp3b8711f31mc7gbb
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: BD02110000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1797331862-823579
X-HE-Meta: U2FsdGVkX19SgfKMlwvxlu9ok/JA2UKwckKwfM79ftnChf1kCGzxxHjhJeQBClMAqXswYdy/DM5fvkd73hyVokkxCyusj7K9VNB98ugUdM28358yGjgeZP15FbZg1DcUjbmiUUX3NT9s/aTw49NnpGOAK1PERDbgPRLuX6lT0aapAb/d1+6sLyn8qHp932jYRD2qgkAxjvNZ4iEGuQClnQA5R8eXWz95F1zzi/Zhp9Y4ya7o09czuhNOfU8uoo/c1aAL2GJpENtb/WDEyiWPMKEh7ZY9mXF4mGC/yUD3aofZLvRVin3Cyi3uMUFyT2mKTe3SkLZ5KvZRZ4eBkVoclSIgbLdSiMt9VyeKWEiMek+Ru1qRbr9ze8n070LsADZIUUuyHy+DITtbgBFK/cy03kU49ZlKKqwWVvXEmotnozpEqzuZ/gsYk2Wg2yL/TQZULo/uZfHcR46FhaBlOsizkDuwy8/v1h1WVG7Mn0PBk5e/mRZiCF/lI9t9i1Ejk/LRblMgY50ZcDsoQNpmbJFxfnv4qz2rElXMaCy4vHzIGzv93vczV4NQOWyFIw8n/wZ3XH2oEqXYt3zB7XiM9HVbZ9kFkzCc8J0XyKkUq42LVqsXr1w33YBaLNYKeuhnJSNZNGfpuKZ9bFaWBEmLjhDxd+uCLGrVhMUdtp+2zkEYnAky7WH9KiXiadill1ClRy4OKEEGvJ1gMSN9G+GA4wjatIWqYWQINNSgozVgSXR8MVCIJYR6Yw6rYBzojMmqIBP3S7VPTaPAQV9FEP9UTijSvnHiS4FtsgJjIZ6WICoFYcLyrIVeVGqdqHU1Wh5U/sxGPifgiLTiJl+gENUy2uVsY+h6i5t6kEMkSSAvRlhfNhQUZnJwzIAg/oPnkDkioatYMy9znCmz5u1/wjyhnKgkx3Qzg2ZpeWXTMK6PhC0EXA2chYL4VKlZNAlAKk9NaWdDmOYi77LUxdINTgGSCGE
 SvkJABZJ
 nrVAgqIAp5c8fIXUCFTL+PcjFyY0n5jsn+wqWVCdBCIzhdg1covaWCYMG9P9Ssmsfa8PQss3oIOYImwG95dKiVUTkGALrDPAmgecs9XNI3t+v5tH3qKXU2i8yBlnJFBbJnukNsLcFD2SlxKO7VjWT7TH0Ho4iBRZpV70yBDZVufY1vtG/7ZHqDJt7JMqtLkDYd+hH43cXHjukp0cfc0sN1V3bVCEYP5upOa1/FXQcVZfOp/xJtRysMvietUIyQFTBeIh6inkj+maBdf7aB2/1UUd53LTcVzLijBDJc7EgpeXFaovQvzpq5RQxdTADQ1ZdEY/YIqxOYXt2C4QbAq1BoHryz6xei5DqZxOABYnaFjW+vwaV3hbM8Q+rNWizQ6L9d+vhpxE0tX3aB5K22hEcFdIxYEpI76VqE/lw5tkmewY15QCz7HTjGJFeG03YwwvXLFrID3+2QGzWWnxBH2E2KHIKKe7ovbPNOkJAd/GNQ6ZctwT4m+MG5AptPwaQgyrWldG9YfYerBotZnq85NAQW0MCpD6Zg84iXjteuerI0Nno48g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 19:42, Zi Yan wrote:
> On Fri Dec 11, 2026 at 8:08 PM EST, Naman Gulati wrote:
>> From: Luigi Rizzo <lrizzo@google.com>
>>
>> split_page() turns a non-compound high-order page into independent
>> order-0 pages. There is no counterpart that splits such a page into
>> smaller compound pages, which a caller needs when it allocates one large,
>> naturally aligned block and hands it out in pieces that get_page(),
>> put_page() and friends must treat as independent compound pages.
>>
>> Add split_page_compound(), which splits an order-@old_order page into
>> 1 << (@old_order - @new_order) compound pages of order @new_order, or
>> into order-0 pages when @new_order is 0. All pieces are returned frozen,
>> with a zero refcount, so that the caller can keep them in a pool and
>> publish each piece with page_ref_unfreeze() when it hands it out.
>> Memcg-charged pages are rejected, and a page that someone else holds a
>> reference to fails with -EBUSY.
>>
>> The page_pool memory provider added later in this series uses it to cut
>> a 2 MiB block, which is DMA-mapped once, into compound pages of the
>> order that a page pool asks for.
>>
>> Signed-off-by: Luigi Rizzo <lrizzo@google.com>
>> Signed-off-by: Naman Gulati <namangulati@google.com>
>> ---
>>  include/linux/mm.h |  2 ++
>>  mm/page_alloc.c    | 71 ++++++++++++++++++++++++++++++++++++++++++++++
>>  2 files changed, 73 insertions(+)
>>
>> diff --git a/include/linux/mm.h b/include/linux/mm.h
>> index 040cff64381bf..eef6543c03810 100644
>> --- a/include/linux/mm.h
>> +++ b/include/linux/mm.h
>> @@ -2129,6 +2129,8 @@ static inline struct folio *virt_to_folio(const void *x)
>>  void __folio_put(struct folio *folio);
>>  
>>  void split_page(struct page *page, unsigned int order);
>> +int split_page_compound(struct page *page, unsigned int old_order,
>> +			unsigned int new_order);
>>  void folio_copy(struct folio *dst, struct folio *src);
>>  int folio_mc_copy(struct folio *dst, struct folio *src);
>>  
>> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
>> index 2fef4092c913c..c7cc8501d604e 100644
>> --- a/mm/page_alloc.c
>> +++ b/mm/page_alloc.c
>> @@ -3138,6 +3138,77 @@ void split_page(struct page *page, unsigned int order)
>>  }
>>  EXPORT_SYMBOL_GPL(split_page);
>>  
>> +/**
>> + * split_page_compound() - split a page into compound pages of a lower order
>> + * @page: the page to split
>> + * @old_order: the current order of @page
>> + * @new_order: the order of the resulting pages
>> + *
>> + * Unlike split_page(), which produces order-0 pages, this produces
>> + * 1 << (@old_order - @new_order) compound pages, each with its own head.
>> + * @page must not be compound, and the caller must hold the only reference to
>> + * it: the block is frozen while the new heads are built.
>> + *
>> + * All pieces (including @page at index 0) are returned frozen, with a zero
>> + * refcount. Publish each piece with page_ref_unfreeze(piece, 1) before
>> + * handing it out: its release store orders the compound layout built here
>> + * against anyone who then observes the refcount. A relaxed set_page_count()
>> + * would not, and on a weakly ordered machine a PFN walker could see a live
>> + * refcount on a head whose layout is not visible yet.
>> + *
>> + * Memcg-charged pages are rejected: the accounting helpers assume a split
>> + * produces order-0 pages and would mis-attribute the new compound heads.
>> + *
>> + * Return: 0 on success, -EINVAL if @page cannot be split or if @new_order is
>> + * larger than @old_order, -EBUSY if anyone but the caller holds a reference
>> + * to it.
>> + */
>> +int split_page_compound(struct page *page, unsigned int old_order,
>> +			unsigned int new_order)
>> +{
> 
> This function is a complete hack. It will not work well.

Yeah, let's not go down that path. It's completely confusing how it would
interact with folios, which are really just compound pages right now.

-- 
Cheers,

David

