Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AAFD9606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UzxtHtVb
Received: by kanga.kvack.org (Postfix)
	id 870D26B05B2; Wed,  2 Dec 2026 04:09:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 81F6D6B05B6; Wed,  2 Dec 2026 04:09:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 70E616B05E0; Wed,  2 Dec 2026 04:09:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4C4596B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:09:30 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CFAFAC023F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:09:28 +0000 (UTC)
X-FDA: 85498469616.23.0C7611B
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf17.hostedemail.com (Postfix) with ESMTP id CF70C40008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:09:26 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=UzxtHtVb;
	spf=pass (imf17.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796202567;
	b=e6qBxYQ1ViQFo7/XIe5J43VCDa5cyB0/mC6sXCltf8PnOD4HSseljRQUB3QSTUd7bHz6yh
	NyLiPc7ivxH1PL7G3LEJJLVcy5l0lRD0TF3YjYMWI5O065ig0TfCvrmtbCRw0UjvU0ehwL
	oRAakSbJ+XsGEP/yZ1oDZKLiNRk+vy0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796202567;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QGGc7jXfEe5XLcjJXhm/Km2GKaoPLt69hMF2C9EIE1E=;
	b=0vrAQ0NeGnDLaTeXJUwPO0KHTbJFIlslr2wold1L9RzsW1zntKGpxA6hKNuwJeozVLvvej
	GnBD6vYEwWJweceNdNitKJ/ByWXq4l969i+QCYy95s0USjz00GmsDJjGGC9hrdgFYP+zdE
	IMomioBqeF32vfiuhkYucSFFMk3hpDQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=UzxtHtVb;
	spf=pass (imf17.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0C1851570;
	Wed,  2 Dec 2026 01:09:23 -0800 (PST)
Received: from [10.164.19.62] (unknown [10.164.19.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 830DF3F7D8;
	Wed,  2 Dec 2026 01:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796202565; bh=6vMrvFisjyE+sGWK/Z+DTIJQvcweoGfJvghkzQ4NCXI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=UzxtHtVbnDJ5pFXv2p9CVB8xFxvU/K7YzD20yEJMxVu7yoqLmI6D0140mBsCC4Y55
	 wjJw9isyL5PzKrrFiBCZlCygXjGcOZjBIB274TM5BEp8nENK/iuq5BgHUJSNGwRdIf
	 qwWfusBP/QPGxeKcZV7QQhDGHF4c7oQjmeftVZSA=
Message-ID: <4dcbcc50-44f2-41fb-9a1f-bd6ea8101091@arm.com>
Date: Wed, 2 Dec 2026 14:39:16 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/8] mm/rmap: Add batched version of
 folio_try_share_anon_rmap_pte
To: "David Hildenbrand (Arm)" <david@kernel.org>, ljs@kernel.org,
 akpm@linux-foundation.org, hughd@google.com, chrisl@kernel.org,
 kasong@tencent.com
Cc: riel@surriel.com, liam@infradead.org, vbabka@kernel.org,
 harry@kernel.org, jannh@google.com, lance.yang@linux.dev,
 baolin.wang@linux.alibaba.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 linux-mm@kvack.org, rppt@kernel.org, surenb@google.com, mhocko@suse.com,
 pfalcato@suse.de, ryan.roberts@arm.com, anshuman.khandual@arm.com
References: <20261123053543.295467-1-dev.jain@arm.com>
 <20261123053543.295467-5-dev.jain@arm.com>
 <bb5c7dd1-7348-411e-9bcb-cacdc1ac0097@kernel.org>
 <6a433872-f869-41b1-9e9b-73d5828e1802@arm.com>
 <bcf42ef4-aedf-490c-ad99-a963fa649cad@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <bcf42ef4-aedf-490c-ad99-a963fa649cad@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: CF70C40008
X-Rspam-User:
X-Stat-Signature: n4sskemcx8je3wbidmsia8zzz48jpy6y
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796202566-473906
X-HE-Meta: U2FsdGVkX18YyQq9JRn/zmzk58AMvx5cB7HjQ9H45O9UH2VaPMAd1lf4JnK05bvmOMFktQ3hfmgnRYNF9KosGhxO8bWiCcqhtzRzSJ8dE23zSgaDIsA/gDWu3/kDM9fo8GOpZy4MnYP5aRrl22R4fryDa86Am6/Js34bKHcRzguaGOxq6j8Ojp9h4VlU5ADzuIdCapGULgv7awXd14klZmA0vTSmgr67EQ0EuX84zciYuTZqzY0U3SctdjriqVEUJd/fxc5gFxLlz/CJ1UrNbc+TzovElfKVEpgZugkECK+RKh0L6Mh5bW4wphORk2RI9+7HF3bWaqAjYHOd3Ijf7dX5INEnNqU4QFB3OwwDfMebipAe0jRuTjQLluPcwqSxBkHGM7yQdclhJUmbvlkEPN0ldz9uu2B/iwEx478v+2wINmqyZ2Iyivsod/iWGaAHQ1kCldkKjU7jE+ly0/jaTbqH31AQQuDX7zqhbvQ5WQX0t436TbVZlXTUBbuAbAJTV2vtapvmbGsZt+qrDWsdenIbYF3/A6Z1mGcvDTahPSg/s9w9V5a7ElQKMkY9gjbAbNWG0aXH99mzo977BPNaSgOLOLgwkXNd4KGAcI6Q4ty31K779cW1O+JxMhKU1PN3+LNqowSsLbLBq3FMs28bZCeM2nTSVnP4mXwIxst53UTduGoRMXFiWfZm/kWfbX1mSNgq0pH80x1csdZpTqj1YcIB8MZBgF24F1TNSUgh15jlkFZgF+dfG7ntr8nwb8W0006kFQCHJjZPK9f521vg8imOKJLaJPqn6JevIdAcW23z+HVF/CHujdrbrSPXYmJkKsGsz4mF40LDW/HJSqWgidNUgSArFB7grkXc/cg6cyY6uNW7Tvikb5XW/qP4RpRrcc8qSOpIXSJ7e7ykHypCMRh6y/RJRww9CNMuKakxCzSj7L/iouqPErVvoxMjzUppCkwVvlcnUVvB/1g4GV2
 mo4Qfh46
 KmadCfJm2wEvT5av8BesizshrhCTSpZYQ9e7bDGZmYfCWmr/NWQD19OVcdOtdROm4NzySEVK2MMo/WwQCZzdl19Q1uVaLRo7+5c2ikKKAqOsvq3+wPI0tNsYrjd/7o+OoeNObcxkge+LHIj4n6pCKnYPTTFOax5kDr54+GRCpYdJUqqRGgW3g6A1TsMrp3EemSW0bAxFqPTa+UH2OPD+rx/smhdOnbcVzPlIC4NHAYv22oIvLyh8NhcUXWqMrDB/+AX11X1ENHIZXpAhmZj96RSz2N7KuBdQOvSOfpDxMBXW9d0ba1492traMswWpSr325HezPI3k1ELD2C9ROBW+JW3RWIJATf/+1oaAj+zLqwT3z742ZNxxt5m1i+zGHZPcf69bbaY7l8/JpTrqxWteMQHCKZVPE0wOSD3apzlJuuYaiy5qxk/o9ZGvkfoJxmKE5LTn2ishU2xZy6ZIc91M1CtvJvjU3iThmElr8trpY8EiyWHdRqgBOGj6UAhfG54oQe3mWOCgn/7kOczOBB4Jgu9I1uTrV2R326ihUjS8qmf5oPadC3SzwD2Il1rqhxG+sDnCinfX/MBtaFwM0PJ34UcldQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 02/12/26 2:36 pm, David Hildenbrand (Arm) wrote:
> On 12/2/26 09:56, Dev Jain wrote:
>>
>>
>> On 26/11/26 5:24 pm, David Hildenbrand (Arm) wrote:
>>> On 11/23/26 06:35, Dev Jain wrote:
>>>> To enable batched unmapping of anonymous folios, we need to handle the
>>>> sharing of exclusive pages. Hence, a batched version of
>>>> folio_try_share_anon_rmap_pte is required.
>>>>
>>>> Currently, the sole purpose of nr_pages in __folio_try_share_anon_rmap is
>>>> to do some rmap sanity checks. Now, clear the PageAnonExclusive bit on a
>>>> batch of nr_pages. Refactor the function such that the clearing of the bit
>>>> can be done at one place without duplication.
>>>>
>>>> Note that __folio_try_share_anon_rmap can receive nr_pages == HPAGE_PMD_NR
>>>> from the PMD path, but currently we only clear the bit on the head page.
>>>> Retain this behaviour by setting nr_pages = 1 in case the caller is
>>>> folio_try_share_anon_rmap_pmd.
>>>>
>>>> While at it, convert nr_pages to unsigned long to future-proof from
>>>> overflow in case P4D-huge mappings etc get supported down the road.
>>>> I haven't made such a change in each function receiving nr_pages in
>>>> try_to_unmap_one - perhaps this can be done incrementally.
>>>>
>>>> Add two WARN's: check that the batch is entirely exclusive (for PMD
>>>> callers, need to check only head page), and that there are only
>>>> PTE/PMD paths converging into __folio_try_share_anon_rmap.
>>>>
>>>> Reviewed-by: Barry Song <baohua@kernel.org>
>>>> Signed-off-by: Dev Jain <dev.jain@arm.com>
>>>> ---
>>>>  include/linux/rmap.h | 58 +++++++++++++++++++++++++++++++-------------
>>>>  1 file changed, 41 insertions(+), 17 deletions(-)
>>>>
>>>> diff --git a/include/linux/rmap.h b/include/linux/rmap.h
>>>> index ec1e85855be1..d65de8184ecb 100644
>>>> --- a/include/linux/rmap.h
>>>> +++ b/include/linux/rmap.h
>>>> @@ -746,17 +746,25 @@ static inline int folio_try_dup_anon_rmap_pmd(struct folio *folio,
>>>>  }
>>>>  
>>>>  static __always_inline int __folio_try_share_anon_rmap(struct folio *folio,
>>>> -		struct page *page, int nr_pages, enum pgtable_level level)
>>>> +		struct page *page, unsigned long nr_pages, enum pgtable_level level)
>>>>  {
>>>> +	/* device private folios cannot get pinned via GUP. */
>>>> +	const bool pinnable = !folio_is_device_private(folio);
>>>> +	bool exclusive __maybe_unused;
>>>> +
>>>>  	VM_WARN_ON_FOLIO(!folio_test_anon(folio), folio);
>>>>  	VM_WARN_ON_FOLIO(!PageAnonExclusive(page), folio);
>>>> +
>>>>  	__folio_rmap_sanity_checks(folio, page, nr_pages, level);
>>>>  
>>>> -	/* device private folios cannot get pinned via GUP. */
>>>> -	if (unlikely(folio_is_device_private(folio))) {
>>>> -		ClearPageAnonExclusive(page);
>>>> -		return 0;
>>>> -	}
>>>> +	VM_WARN_ON_ONCE(level != PGTABLE_LEVEL_PTE && level != PGTABLE_LEVEL_PMD);
>>>> +
>>>> +	/* We only clear anon-exclusive from head page of PMD folio. */
>>>> +	if (level == PGTABLE_LEVEL_PMD)
>>>> +		nr_pages = 1;
>>>> +
>>>> +	VM_WARN_ON_FOLIO(page_anon_exclusive_batch(0, nr_pages, page,
>>>> +					       &exclusive) != nr_pages, folio);
>>>
>>> That's a bit nasty. Better embed that in a #ifdef CONFIG_DEBUG_VM block and make
>>> it readable + throw in a comment.
>>
>> I can add a comment for sure but how does duplicating #ifdef CONFIG_DEBUG_VM make
>> it more readable? I can write it in a single line too.
> 
> I'd have done something like
> 
> unsigned long nr_debug __maybe_unused;
> 
> #ifdef CONFIG_DEBUG_VM
> 	nr_debug = page_anon_exclusive_batch(0, nr_pages, page, &exclusive);
> 
> 	/* We require all PAE bits in the given batch to match. */
> 	WM_WARN_ON_ONCE(nr_debug != nr);
> #endif

Hmm okay.


> 
> 
> Maybe you could drop the CONFIG_DEBUG_VM and the kernel would just optimize
> page_anon_exclusive_batch() out entirely, but I suspect it can't.

Yeah wouldn't risk that.


> 


