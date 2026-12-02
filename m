Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DFF59606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4M+XinS
Received: by kanga.kvack.org (Postfix)
	id B845A6B05B3; Wed,  2 Dec 2026 10:18:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B34676B0646; Wed,  2 Dec 2026 10:18:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D5276B065B; Wed,  2 Dec 2026 10:18:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 744986B05B3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:18:25 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0185CC0397
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:18:24 +0000 (UTC)
X-FDA: 85499399370.07.6C8CDAB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 1F02D140009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:18:22 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M4M+XinS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796224703;
	b=pE8AJGb2pN8KddgTO5g9Wq61dfdFzrtt4jlMl6/JcZfjuIdMN4uUx2rvhJebZ9Lq8d9Z7H
	1Ej4coVdNNWE4LXyOWKPMiEuOywAhjMHpho0HiLd8Nh/15+apRurwoqnTZhoEIMb4t1yIA
	BXJ3aZqXahrmdWwR4YOm+74E4plD5oU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796224703;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f6n2XJARP1V33zzCHQVZxUrjkW48fZCQAyWzTtRPS2w=;
	b=j8o8Zk5Bfx+kjEfVM5mfNzMP24EaKk6MV5TVoGIBmajf+AWBX/a8OCtFcB38/dhm+pxN84
	1BuX/ab4cT5j+K6AbIuYb5WEi2j3DhHdqwtI3Uj7Qw4HxC8uQZotEVchctXyegFEW7cgZQ
	hwktDE6VEfP8c60OT7wfjkZXreXRfwE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M4M+XinS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4FD0F433E3;
	Wed,  2 Dec 2026 15:18:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB9E1F00893;
	Wed,  2 Dec 2026 15:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224701;
	bh=f6n2XJARP1V33zzCHQVZxUrjkW48fZCQAyWzTtRPS2w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=M4M+XinSNjGPJPMOUr3QnzSkPj8u0uvW8ZOO0UC3OkMvFwwB9rdvULFspUznEuxSH
	 GOaJ1chxf4ladlmIkuzwBXnjNuaVdCw2DxxJdXiTvcirG1q3Y1/oqLdcKBh7728Ee8
	 Gflw7VHI8hvxs4IcAqqPw3iDeOAekgcxIfxCrRcrScyBE0VoxnTff3exHc2zAGj0ym
	 DLTVwvkqcZgkGnxgoMQ8t8/yCV8BMA/vEggPyJdkmsH0JEeb2vu/tFQzDysi0oTsBX
	 JVLA5lWYiqPSvWy06VzDY0bqBxDRvusuIGDkIevjsw8wzmaiw5pENHhRdtPiy12270
	 TxcVZs30Lovew==
Message-ID: <db48abaa-b48f-4e9c-8b88-3b6fd64dd9ab@kernel.org>
Date: Wed, 2 Dec 2026 16:18:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] mm/rmap: split try_to_migrate_hugetlb_one() out of
 try_to_migrate_one()
To: "Garg, Shivank" <shivankg@amd.com>, "rppt@kernel.org" <rppt@kernel.org>,
 "byungchul@sk.com" <byungchul@sk.com>, "rakie.kim@sk.com"
 <rakie.kim@sk.com>, "vbabka@kernel.org" <vbabka@kernel.org>,
 "harry@kernel.org" <harry@kernel.org>,
 "ying.huang@linux.alibaba.com" <ying.huang@linux.alibaba.com>,
 "riel@surriel.com" <riel@surriel.com>,
 "akpm@linux-foundation.org" <akpm@linux-foundation.org>,
 "matthew.brost@intel.com" <matthew.brost@intel.com>,
 "surenb@google.com" <surenb@google.com>,
 "gourry@gourry.net" <gourry@gourry.net>, "ziy@nvidia.com" <ziy@nvidia.com>,
 "jannh@google.com" <jannh@google.com>,
 "liam@infradead.org" <liam@infradead.org>,
 "joannelkoong@gmail.com" <joannelkoong@gmail.com>,
 "mhocko@suse.com" <mhocko@suse.com>, "ljs@kernel.org" <ljs@kernel.org>,
 "lance.yang@linux.dev" <lance.yang@linux.dev>,
 "joshua.hahnjy@gmail.com" <joshua.hahnjy@gmail.com>,
 "apopple@nvidia.com" <apopple@nvidia.com>
Cc: "Rao, Bharata Bhasker" <bharata@amd.com>,
 "kinseyho@google.com" <kinseyho@google.com>,
 "dev.jain@arm.com" <dev.jain@arm.com>,
 "linmiaohe@huawei.com" <linmiaohe@huawei.com>,
 "kmanaouil.dev@gmail.com" <kmanaouil.dev@gmail.com>,
 "fvdl@google.com" <fvdl@google.com>,
 "usama.arif@linux.dev" <usama.arif@linux.dev>,
 "weixugc@google.com" <weixugc@google.com>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>,
 "rientjes@google.com" <rientjes@google.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261126-migrate-rmap-batch-v3-0-4112998fb472@amd.com>
 <20261126-migrate-rmap-batch-v3-2-4112998fb472@amd.com>
 <d9be1276-f380-4413-a27c-076072d2b2f7@kernel.org>
 <594ab821cc50fa7d54010c2c9f8e447b3d9a23a4.camel@amd.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <594ab821cc50fa7d54010c2c9f8e447b3d9a23a4.camel@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 9u4yj8x66rzzp4ynzrh3yaptj7j18rjn
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 1F02D140009
X-HE-Tag: 1796224702-411550
X-HE-Meta: U2FsdGVkX1/a4DNKTcv61d7Qsw+p9BKQLplEn6SqqkQjIgxOVN1FU+1bVYTsR+7TsiO8c4bbL6wYSkhg6y0EtMHHXjdw0f10uxrTo/3KghzcqB40ip42VnaKN/j9gEMBhBpj3R75LkB2W+J6bWoReIO0+50oJsCoSMSjgO8TxZ+LEypJhEaHmDSf7ma+JEs/3JO2b8YFfeSIv727r9u8FMoqKyLu5n+oQgVM2hRxm5V5ore33HxY78pq2qDD1SFAZAz6agJ1Gz/TaOZBGnGsem8sWZQr+Cllx2sxLyqVnwnP35O3vFsT2ydJZtusDGD6CcgtBXbI0tAgFjgQlQ6vOCJWw/FUR33juaRb2iVqqIZLCudCtuXKicpNG1OnZX8sG1C3NbW9+zSGJWQLzSeRI8aTdilZYnRxLCe8n9hESOYiT6CIJf54WXWscOyseNk/JTWtoVg0yttZqOa8NemZnw163x+hr2ZabNCHJ6MOKQXD98Duc4/SOhHpPxsRu35ZrRlQO5piU9aK8D2N8IoQ8V2FOjYsIwPIcS/CFnqMiu/EiOr3+Ol6fwykaw1T7FmFBy8raKUkeiTY5trXlchZZ0aF+KFzawWIanwP/xT848MXcKBBVe0KFCRt+zJEnZ7wyGsWkebrccb9Gc94hxxMkWB2z/HdKMZw73pdvSqliCKFtHznISgrh2ILVPGcFa1TpsJxBWsInS75MaV4e847szhSJEntriY06EohxWOztj6nx5qN8stH+XtyhhcnGXxsiVrT9qdEwKC4M0lUK+TPAR5D9XNswP+dSEdEr+skyFHED5vGzTfUGk4yjnDoaGdeWnjRL5t3poCJPjFe9Xh2IQ8HBgC0Asnrq9tbVp4VbpBnJbd1ndcODlL3w+KM4c4A4JH0TdzGvA95D11jQN0iaSYlSyMT5N6wzT1xPHvqLtNU7EXwg1RdaK3IIx58lEhxiHxtBPVq1XYPTAjm3KM
 Jvto2LDl
 eHJWpTO/bV+O24e1LSRxrJIQGKybxgtyEsdxQ+z9WpPMVKyy8UQul7Q1Y6BG4YXRzZCOYW1MNldKMrGTgt9TGwQRa1fqVdl3PrKtwrPIjcoR330wsrBut1lRokFARkLH89T3JHf4SPc552Nmnv4ahFmt46qtSJSnPAK+rNUdQh1fIo4nEX1gZR3HBHileTTAj2c7vgz/YABka92fwWclIwNPMAL3fv/u6Ni2UGoJxGINevDgwFAl/MP1PN5928q0jY05XP2DFgyEsul4GFbeGrorScVh1YZMvAwUZX7+3Heg+GEX13X/NfXjM5y1fkcoePNYuj4EdfSrwIDNFirN9mdHbXFemONuVnVSmXWpYTA0bKfCu/0fj7Z++lZang7i3DUb+3+bgww1noQn9udPxdDTO2lfUj4jx2NYelehsXkLTTMmA2r9qAhPs4fCpwwHGyrtf4ho2TaFrdkk+i8l8X5saiiQ283blgs0VtixQhxGlshUXhRoayraAxJad2aRYIy7yxqBMXnD0zZrNRwiuGoBFU0VZfoQohoPZIWdkHTxPUwygnpwMn7u2WH1NtjFa283E3oAev6jo5+y0GX/KuQLg37Ya+IJ+1oCUUKOsAikC9J2Ly/6S6kgBU+Lip5WXP7HKp2RZESYx7ImqkfhL43CjhmWPL0GJlDwPa1AuOO5ZAxQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 15:17, Garg, Shivank wrote:
> On Tue, 2026-12-01 at 12:03 +0100, David Hildenbrand (Arm) wrote:
>> On 11/26/26 10:53, Shivank Garg wrote:
>>> try_to_migrate_one() interleaves hugetlb special handling through the
>>> regular PTE/PMD migration path with folio_test_hugetlb() checks
>>> scattered across the walk. Simplify this by moving hugetlb handling
>>> into its own rmap_one callback, try_to_migrate_hugetlb_one().
>>>
>>> Few minor changes:
>>> - Since hugetlb uses separate counters, update_hiwater_rss() is not
>>> needed for hugetlb path. Also, use huge_pte_dirty instead of pte_dirty
>>> - No PVMW_SYNC flag is needed for hugetlb
>>> - hugetlb folio has single mapping per VMA, so no loop is needed.
>>> - Convert VM_BUG_ON to VM_WARN_ON_ONCE and not use irrelevant WARN check.
>>>
>>> Signed-off-by: Shivank Garg <shivankg@amd.com>
>>> ---
>>>  mm/rmap.c | 251 +++++++++++++++++++++++++++++++++++---------------------------
>>>  1 file changed, 144 insertions(+), 107 deletions(-)
>>>
>>> diff --git a/mm/rmap.c b/mm/rmap.c
>>> index 304581856d67..fe87df06fa06 100644
>>> --- a/mm/rmap.c
>>> +++ b/mm/rmap.c
>>> @@ -2553,6 +2553,138 @@ static pte_t make_migration_pte(struct page *page, pte_t pteval,
>>>  	return swp_pte;
>>>  }
>>>  
>>> +/*
>>> + * Replace the hugetlb page table mapping for folio with migration entries.
>>> + *
>>> + * @arg: enum ttu_flags will be passed to this argument.
>>> + */
>>> +static bool try_to_migrate_hugetlb_one(struct folio *folio,
>>> +		struct vm_area_struct *vma, unsigned long address, void *arg)
>>> +{
>>> +	const unsigned long hsz = huge_page_size(hstate_vma(vma));
>>> +	DEFINE_FOLIO_VMA_WALK(pvmw, folio, vma, address, 0);
>>> +	enum ttu_flags flags = (enum ttu_flags)(long)arg;
>>> +	bool anon_exclusive, writable, ret = true;
>>> +	bool anon = folio_test_anon(folio);
>>> +	struct mm_struct *mm = vma->vm_mm;
>>> +	struct mmu_notifier_range range;
>>> +	unsigned long pfn;
>>> +	struct page *page;
>>> +	pte_t pteval;
>>> +
>>> +	range.end = vma_address_end(&pvmw);
>>> +	mmu_notifier_range_init(&range, MMU_NOTIFY_CLEAR, 0, vma->vm_mm,
>>> +				address, range.end);
>>> +	/* If sharing is possible, start and end will be adjusted accordingly. */
>>> +	adjust_range_if_pmd_sharing_possible(vma, &range.start, &range.end);
>>> +	mmu_notifier_invalidate_range_start(&range);
>>> +
>>> +	/* There is only a single mapping in a VMA. */
>>> +	if (!page_vma_mapped_walk(&pvmw))
>>> +		goto range_end;
>>> +
>>> +	address = pvmw.address;
>>> +	pteval = huge_ptep_get(mm, address, pvmw.pte);
>>> +	if (likely(pte_present(pteval)))
>>> +		pfn = pte_pfn(pteval);
>>> +	else
>>> +		pfn = softleaf_to_pfn(softleaf_from_pte(pteval));
>>
>> Do we have such a case for hugetlb?
>>
>>
>>> +
>>> +	page = folio_page(folio, pfn - folio_pfn(folio));
>>
>> How can we ever not be at the head page.
>>
>>
>> Likely, most of this sould be very similar to what we have in
>> try_to_unmap_poisoned_hugetlb_one().
>>
> 
> Agreed. So I can directly use folio_page(folio, 0) or &folio->page.
> 
> try_to_unmap_poisoned_hugetlb_one() covers both case with this
> 	VM_WARN_ON_ONCE(!pte_present(pteval));
> 	VM_WARN_ON_ONCE(pte_pfn(pteval) != folio_pfn(folio));
>>
>> Which raises the question if we can unify some stuff there instead? It's *a lot*
>> of code duplication.
>>
>> Just need to teach try_to_unmap_poisoned_hugetlb_one() to insert migration
>> entries when asked.
>>
>> Sounds reasonable?
> 
> yes, makes sense. I'll do this in V4.
> Thanks for suggestion.

If there are ways to have two functions but have them reuse more code, that
would also work. But likely there is no easy way to get that done.

-- 
Cheers,

David

