Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3D8B606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUkYfxh1
Received: by kanga.kvack.org (Postfix)
	id BC29C6B0626; Wed,  2 Dec 2026 04:06:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B9AC96B0628; Wed,  2 Dec 2026 04:06:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB10B6B0630; Wed,  2 Dec 2026 04:06:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7E1A96B0626
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:06:17 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EC8B21201F6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:06:16 +0000 (UTC)
X-FDA: 85498461552.19.23D3345
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2837B2000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:06:15 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kUkYfxh1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796202375;
	b=gT+MGFVHPkBJ32Knm6MPT+QelfiSueFT1YMldKk25nVMBmv8jRGqEr/5RvDd1dKYXe6YtA
	ooqOQz4/yujkvPpnXEwpw7pVMuzw660tLR11pi3wzjOUEcvTUFeseYtAy26ELz3wdcSr6D
	uAIHhHt5NZA7uYR1uuKv4QouoBE2bjU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796202375;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CocmdzhgmSSvpaLNVKvwJ1dycYZL6DA0Ob3cKpnTfuI=;
	b=Utg6rz7MKaE85Gl7rlfkkrLx9H+9vb15my5wopUpJxKe+IHce0ntT9A9tj+YfgQXMhxL37
	WzOBavLq92HolXbn8m0e1JBzJCEtAJQnOwbThhRySIS958DexCA/cxrgTESGDqxeKm5fb5
	Ak/CmDMb0wXkHnZaM1ZKnn3MvAZhMzo=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kUkYfxh1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5946544D46;
	Wed,  2 Dec 2026 09:06:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23C3D1F000C1;
	Wed,  2 Dec 2026 09:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796202374;
	bh=CocmdzhgmSSvpaLNVKvwJ1dycYZL6DA0Ob3cKpnTfuI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kUkYfxh1GJnpeVA1EpUHTw+OdHBXCF+nUkFJ1U8wtg/NKXXhrB4K3ie/P3Fo1Lz1G
	 UJ+3gZHohz7v+LMPufILAVJyJtlj1BrtQs7sd21L0l5oJg/SS2tEE/77niz8xvFswe
	 A62hmwYfQbph0jjFpmd8kpphHmSLJFmW+KhYjBPe6mg42BWEtB5d4dEsqqSFLDMxOd
	 85uj53i71jhN+IiNSdVFvhq6pqt6QNo509qKHMEUlGrRdfEr6HjvaZsuk/iYhRQpH3
	 t3cTzcLGQbAfmEhvuE5aq1r6vR7OLCD8mOVMhcX4fWXB/cFdG2iqZ8wjEn2M5Cgf1h
	 cA1THMvK4wLmA==
Message-ID: <bcf42ef4-aedf-490c-ad99-a963fa649cad@kernel.org>
Date: Wed, 2 Dec 2026 10:06:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/8] mm/rmap: Add batched version of
 folio_try_share_anon_rmap_pte
To: Dev Jain <dev.jain@arm.com>, ljs@kernel.org, akpm@linux-foundation.org,
 hughd@google.com, chrisl@kernel.org, kasong@tencent.com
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
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <6a433872-f869-41b1-9e9b-73d5828e1802@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 2837B2000D
X-Stat-Signature: 1d4g7kmxmhp6xq9gssm6qfmpbakjfroq
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796202375-384973
X-HE-Meta: U2FsdGVkX1/ZTFarSg9OFY8OCOJZRr3wBybYcZ8gM26eF0tyuWlC8lVoJO5dZGrW2EdxagNagOs+k11Mo9PZicljy9HMKfVQpKCZhtq1iTPHGP9lNTfOW9flWt7aDWXD30lhLxEkbF41yH3LqAmyx5kVoLUFDj1qiCCG1IVPiasqMWb01S6eo2QWric0pVszsKdLenqmMt8ZfCY8vRqQWI2rGUbPYkyompAsJUNSbCd/o2WU+IsK3cXXscuEenhRQ2fQxTWx327Esr8mS2aS2Y6gWE3f2fc6Z4d5efMb/UGb4r0OTqoldkS0YtTT6xkj9+czwtGR4TZ9xO4iWVNCWIxb3ZZvBY1vI6FmvWDxzTkhWQJvdH2vPSayHSQSebLT4uweOaeZQL6cLB+qkQQxp6iYMAV6qIGuvTNatN5gmI4yKdSiwOA9PctekDpSPBB9XdoM/t8O+f1d1iVv2m3mOLBkJxQNtHWzQkfr1CLztH0qY0KDh/qXbinGGvX7zOQYhCDqlU4EWkfiC5/9FUlA+b1DY2G6wQGaMOJ5mXco+5N4SolzuK1yj3zibP8K5WrwbJlt+XaTgJCy+Ii+2v994EcAV0Gvca2W+OAQi6q//usJNR5AS+RXLlRntxQWONu0mopzm/dvieb9mt5KD4OV/59jMPzjrhY6eD1YoGbGBIzt+QyFVy2A+zRGrR++aY+LM3aoQ1loRqKLDJ62OegE4vRoqhF3O7z6qjAbtIeCtukPA9hFU40KLAXe1m1uiiyI7G91wmSPwxzQalSX4Iwk4/E73bZdnbVGBtzM2LkwjEW7bNeGDZMVJrmAIk1vY+iPSvZBE9wSgw487zlfu3FlURi7LGfoRXFeoSOoneNEGcVMFowTHCWmdmrWxVfILuwxG/3Z+F1PDD9JfKCzgVnkhkuVDwJHiItyHt6y33CdRS84WvVY4DtzkSQ3zPrt6JXUFPWLWX3sAewIu6RfW7y
 TDGRy3nP
 VkPAlOolNlDYMMWXkHLFB9vArzIlC6vd/6O1SzSKuy5Br+VwbCTDwq1V1nKG81oqDd5dJ7uZalg7DsafYitad087btmmZS58C2AowSL1QjuAbxj7BKXQc3+geK2wNApez1Ijh60r5TFOfAJwdMdKzpGXo/3MdXG0N/XO/xi1T6ov67ktX8je7Bwx9yszcOz7ykgwahZT21c3CiLfOKJHkzvWwEcEHOW/pUsUbZ8ZZzVlDrEpxbArMyChJVy5SIchRHod78NtCK1h7Jlbznxu47Tni8CyV+cX5fdy3j50u5t+eRJojG1MOY5NYQX1nlWWEj5GIDHElfU8jiUJDxKL+6gpVGnRy8rpPYDpipVL9J5Xcf/57ukHlFGtM+AZEHqBgZBPlMBTWJsid3b4c+YnEOm9a1Y1909mukeSUlupwmSo8C1wZROLxvy4ZE0xXoz6gzv/LOKVJz/tpiPGMeYHt0jvOkhrxL1y/uXwdz9Cw6JafQeXspRelBCK7cIN4cddMZmnWqqF9acLF9k+p++1bC2GP0If5nxb/3KNPPsbQCUS1W+5ArfqfplqPaHtdYUVJa/sddBl+Ay1iqWH9T6KYQACHJl6qRGb/gSaBiQn8ukC3G90=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 09:56, Dev Jain wrote:
> 
> 
> On 26/11/26 5:24 pm, David Hildenbrand (Arm) wrote:
>> On 11/23/26 06:35, Dev Jain wrote:
>>> To enable batched unmapping of anonymous folios, we need to handle the
>>> sharing of exclusive pages. Hence, a batched version of
>>> folio_try_share_anon_rmap_pte is required.
>>>
>>> Currently, the sole purpose of nr_pages in __folio_try_share_anon_rmap is
>>> to do some rmap sanity checks. Now, clear the PageAnonExclusive bit on a
>>> batch of nr_pages. Refactor the function such that the clearing of the bit
>>> can be done at one place without duplication.
>>>
>>> Note that __folio_try_share_anon_rmap can receive nr_pages == HPAGE_PMD_NR
>>> from the PMD path, but currently we only clear the bit on the head page.
>>> Retain this behaviour by setting nr_pages = 1 in case the caller is
>>> folio_try_share_anon_rmap_pmd.
>>>
>>> While at it, convert nr_pages to unsigned long to future-proof from
>>> overflow in case P4D-huge mappings etc get supported down the road.
>>> I haven't made such a change in each function receiving nr_pages in
>>> try_to_unmap_one - perhaps this can be done incrementally.
>>>
>>> Add two WARN's: check that the batch is entirely exclusive (for PMD
>>> callers, need to check only head page), and that there are only
>>> PTE/PMD paths converging into __folio_try_share_anon_rmap.
>>>
>>> Reviewed-by: Barry Song <baohua@kernel.org>
>>> Signed-off-by: Dev Jain <dev.jain@arm.com>
>>> ---
>>>  include/linux/rmap.h | 58 +++++++++++++++++++++++++++++++-------------
>>>  1 file changed, 41 insertions(+), 17 deletions(-)
>>>
>>> diff --git a/include/linux/rmap.h b/include/linux/rmap.h
>>> index ec1e85855be1..d65de8184ecb 100644
>>> --- a/include/linux/rmap.h
>>> +++ b/include/linux/rmap.h
>>> @@ -746,17 +746,25 @@ static inline int folio_try_dup_anon_rmap_pmd(struct folio *folio,
>>>  }
>>>  
>>>  static __always_inline int __folio_try_share_anon_rmap(struct folio *folio,
>>> -		struct page *page, int nr_pages, enum pgtable_level level)
>>> +		struct page *page, unsigned long nr_pages, enum pgtable_level level)
>>>  {
>>> +	/* device private folios cannot get pinned via GUP. */
>>> +	const bool pinnable = !folio_is_device_private(folio);
>>> +	bool exclusive __maybe_unused;
>>> +
>>>  	VM_WARN_ON_FOLIO(!folio_test_anon(folio), folio);
>>>  	VM_WARN_ON_FOLIO(!PageAnonExclusive(page), folio);
>>> +
>>>  	__folio_rmap_sanity_checks(folio, page, nr_pages, level);
>>>  
>>> -	/* device private folios cannot get pinned via GUP. */
>>> -	if (unlikely(folio_is_device_private(folio))) {
>>> -		ClearPageAnonExclusive(page);
>>> -		return 0;
>>> -	}
>>> +	VM_WARN_ON_ONCE(level != PGTABLE_LEVEL_PTE && level != PGTABLE_LEVEL_PMD);
>>> +
>>> +	/* We only clear anon-exclusive from head page of PMD folio. */
>>> +	if (level == PGTABLE_LEVEL_PMD)
>>> +		nr_pages = 1;
>>> +
>>> +	VM_WARN_ON_FOLIO(page_anon_exclusive_batch(0, nr_pages, page,
>>> +					       &exclusive) != nr_pages, folio);
>>
>> That's a bit nasty. Better embed that in a #ifdef CONFIG_DEBUG_VM block and make
>> it readable + throw in a comment.
> 
> I can add a comment for sure but how does duplicating #ifdef CONFIG_DEBUG_VM make
> it more readable? I can write it in a single line too.

I'd have done something like

unsigned long nr_debug __maybe_unused;

#ifdef CONFIG_DEBUG_VM
	nr_debug = page_anon_exclusive_batch(0, nr_pages, page, &exclusive);

	/* We require all PAE bits in the given batch to match. */
	WM_WARN_ON_ONCE(nr_debug != nr);
#endif


Maybe you could drop the CONFIG_DEBUG_VM and the kernel would just optimize
page_anon_exclusive_batch() out entirely, but I suspect it can't.

-- 
Cheers,

David

