Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74EBE606A33B
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdBKuTcR
Received: by kanga.kvack.org (Postfix)
	id 3073C6B00EF; Sat,  5 Dec 2026 12:25:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 290AC6B05B9; Sat,  5 Dec 2026 12:25:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1326C6B05BA; Sat,  5 Dec 2026 12:25:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E09066B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:25:24 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7C951A831F
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:25:24 +0000 (UTC)
X-FDA: 85510605768.21.C541B14
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id BCE48C0008
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:25:22 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AdBKuTcR;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796491522;
	b=zjDqtDsA5eaFmByyO579hklZ82+6PZmfsV9vUNG3LMbryzz705Iiq00HALw3wzvuPfHMJt
	E1RRU0gRGg4Ntd9mmk3UJYdl5iRVkZlLOMRRMhg3x7BvAGBlgUx9el3hPVAHIqVDk+KebH
	jFWpTUqRyvHtqm0/RCVGR+rk689BVfw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796491522;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tfe/thwl1lSqvfgixbYh4BNWL5dK+NOXCyTCDSrRmCY=;
	b=8jOaZmNgEIfCOfZ0R76yAIfO3h/wk8Osz930BtTEJusaL2oYqduQ5Aa2n3qMFDkk4QF8xO
	s8teZX2urANMsJXngQyjmuyJJcfTXAxketCJMBXBYQrNpxSDdQS+ILG/2cJ0PwAnn3lGYO
	zWhmjwnpEbnab2PZUaa4KdWI8ZiiJQY=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AdBKuTcR;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7EC7E615E8;
	Sat,  5 Dec 2026 17:25:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E6F71F0092B;
	Sat,  5 Dec 2026 17:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491521;
	bh=tfe/thwl1lSqvfgixbYh4BNWL5dK+NOXCyTCDSrRmCY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AdBKuTcRze+kgoFFl3Qbk6LmUhv3ov1VwXikw/+DxkXIVsgPQbgPqDpxYHrBlAOMJ
	 imMtGPif/jgNIUiMIFah1fP7FbztG91Stw/9f6C8szp8pRD3cYSHfKF+xSo9KVRlRH
	 /pR5VdCMjHlrqaGV+jQjQdfLan/61Mebx28gVW9d6JM3rHHQHkhs2e+dwvtLFRpUmF
	 VJGYejhrhLjE8j7K42uSHwZuRy3kwhWZtVXtoBN0hCzrKJ4GBzEj9fYRrkWPMAZNQP
	 O7CJXNjnwhdyXPQIl2OcLHc4cyry/gEDPdJOf8yE6XcUwNGqBi37oIltcCyraB1GRQ
	 GFUPO7uHYqgJw==
Message-ID: <713addb2-d53c-4528-bcdb-b1f46e78d6a1@kernel.org>
Date: Sat, 5 Dec 2026 18:24:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 28/31] mm/ksm: use a migration counter to detect KSM
 folio migration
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
 <20261204-fixes_core_3-v2-28-9aad65727632@kernel.org>
 <sashiko-outbox-251541@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-251541@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: BCE48C0008
X-Rspamd-Server: rspam03
X-Stat-Signature: g345z3j93wc8cym5df3bup5r16carymb
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796491522-378156
X-HE-Meta: U2FsdGVkX1+DWT7SNIu4KDGI0/K0x0Bkzqbgd/kVpEiH1JnyASz8lL/3xzm1zI4t/nA98njdU94MfaGoONsG29VZDIsZqv2Y4wn18xTmhvpfI+ty6nuj9luWZ3zLW/4pvvZdJN+m1nX68NZKk89oA3dWzc16dsrhNUaFLKwjyeGuBuhttsNM3RmF+YwLFDyJOHEna7O6tNhyKxGU9ijAthbA26B0HxrncJ87ubQZ9m2xRciX5Tw4KNRvuHQqJZmp5c+7xj7KQD5qyaAUZs7No0kvqHePCXc1bvSj+9bLLWhoFMjVE/0zC0eV+oD28fsFJT9zovIGIFWMVPR22NOOWdALGLgO0X+RF63R5vNL7Py1vA25Q++47vjUQjGEAwjEnnxStPhOKdw8zHtt0Nk5lszkuaiN44ANoAjhen5Tc3M5AH1X5TOYCLS9b45/ib3VBUFUa2t+weorUb5TRy7fEGVYgJJdKb4h/4acxh9OYoHsHk8jcQCDGQHfn1avE+xwu0r6pqO7iZ8Nz6MKnPSayqvYEeMb/vDTaTpPF2SiHUuPWkepmvdVN51X1vBUBX9oKBcVEDgKpAwrg0SMNHeKrxJMsDtdwzkj2iy3JH+iPakdvK37r9edl6M+1e+4MI+jz4QSmobrf07vFipxXiUHCBOBTmqPfoRpYsZe7gR5nTQDhKm+OlGqNJyHMBMnyJlOs/sOVEpqef56Na7j8JUdo5/nn21TX6xCOAS56U7bLikjHoEUnV7gKbWO3FJxSbHah3HqhnM9Y98d+acdeBQGm+2Oklv5g4OzZ0crBFXrB5/hrSnIWU4A+Ad9F33awbv7IXhRyLjbyaDV5j314bPmT88HGeTAmxDzd5z2HXBhNSVRJrN83ltAAofKD584mGv2lTX6523XYos6KX2gAhQSeI31b+MSHJqzU1CW+QJTdX+N2fMzuFxtvQ4/4AyrMAHpNMYe0phI+ixyYPaRm9U
 uDmdMXkZ
 UAFeEXIWOcKOg1WANH3IMxJLH0zt9PvVGWEE1UDyPK0gPlQDh2lf6pOJmUYB8wO5nVLZJuqXB2jdLQsUjyzAYpKwKeg+/vLqlJX0z2ZCwzOzXFvXoO83IYIvJezB5QcbGhgN6ccS1VqJbD/UZ0D+ioucvrHQvJvdgeEvcQs/GxZZGvOfpZEHwCtqFVZgQU64zypfO7uD8gDieE7gvYii4rLV+qdBK0kxRCQRw2VmjYK5pll6IHovu05sgeMgROdS0H7ABELFur7616JKcoaN/NNf+nzfu73Ti3qoiM9htxbPOucyKOd0696gR1FHKH8IFN59YxsS4HlDE5ojS73Bi6TfLZSusfepnGlMomMh5VZLPQ9LwGY8GysvkVWVxLfSYITORLwd0F4mYiyJ7H2PofjX6kao8DHuxDRJwwF6VtR2O0oVCob0Qo/2mktz7ve8vVyHWHqgnd26gYmLFSKri6g8JDX6ZYu7PY3ujhNqa8CCcucV1XmQEd+kFKDNey9OP/nk9KkC+jxUmKqkwoJyK0a6vMA37L67Hy6wYQYvtP353xwBXnlOJAi25XwBxI/VHjf/V9vRjKXvPFRA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 14:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/ksm: torn 64-bit kpfn_seq in ksm_get_folio() breaks 32-bit
>   SMP safety
> --
> 
> commit 121b2ee344a6ed62766dc4e36462c4e689247791
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
> mm/ksm: use a migration counter to detect KSM folio migration
> 
> This commit converts stable_node->kpfn into a u64 kpfn_seq field that
> packs a migration counter into the upper bits so ksm_get_folio() can
> detect a KSM folio that migrated away and back to the same PFN.
> 
>> diff --git a/mm/ksm.c b/mm/ksm.c
>> index fe7b3b60540db..33c270aae3285 100644
>> --- a/mm/ksm.c
>> +++ b/mm/ksm.c
> 
> [ ... ]
> 
>> @@ -969,13 +1009,13 @@ static struct folio *ksm_get_folio(struct ksm_stable_node *stable_node,
>>  {
>>  	struct folio *folio;
>>  	void *expected_mapping;
>> -	unsigned long kpfn;
>> +	u64 kpfn_seq;
>>  
>>  	expected_mapping = (void *)((unsigned long)stable_node |
>>  					FOLIO_MAPPING_KSM);
>>  again:
>> -	kpfn = READ_ONCE(stable_node->kpfn); /* Address dependency. */
>> -	folio = pfn_folio(kpfn);
>> +	kpfn_seq = READ_ONCE(stable_node->kpfn_seq); /* Address dependency. */
>> +	folio = pfn_folio(ksm_kpfn_pfn(kpfn_seq));
>>  	if (READ_ONCE(folio->mapping) != expected_mapping)
>>  		goto stale;
>>  
>> @@ -1031,10 +1071,12 @@ static struct folio *ksm_get_folio(struct ksm_stable_node *stable_node,
>>  	 * We come here from above when folio->mapping or the swapcache flag
>>  	 * suggests that the node is stale; but it might be under migration.
>>  	 * We need smp_rmb(), matching the smp_wmb() in folio_migrate_ksm(),
>> -	 * before checking whether node->kpfn has been changed.
>> +	 * before checking whether node->kpfn_seq has been changed. Due to the
>> +	 * migration counter, a ksm page that migrated back to the same pfn
>> +	 * changes node->kpfn_seq as well.
>>  	 */
>>  	smp_rmb();
>> -	if (READ_ONCE(stable_node->kpfn) != kpfn)
>> +	if (READ_ONCE(stable_node->kpfn_seq) != kpfn_seq)
>>  		goto again;
>>  	remove_node_from_stable_tree(stable_node);
>>  	return NULL;
> 
> [Severity: Medium]
> Can torn 64-bit accesses to stable_node->kpfn_seq on 32-bit SMP still
> cause ksm_get_folio() to free a live stable_node?
> 
> CONFIG_KSM only depends on MMU, so it can be enabled on 32-bit SMP
> kernels where 64-bit READ_ONCE() and WRITE_ONCE() split into two 32-bit
> accesses (lo for the PFN, hi for the migration counter).  With a
> low-word-first access order, two migrations back to the same PFN can
> produce the same torn value on both reads:
> 
> CPU0 (ksm_get_folio)              CPU1 (folio_migrate_ksm)
>                                   /* kpfn_seq = (hi=0, lo=A) */
> READ_ONCE(kpfn_seq): lo = A
>                                   migrate A -> B:
>                                     WRITE_ONCE: lo = B, hi = 1
>                                     smp_wmb()
>                                     folio_set_stable_node(A, NULL)
> READ_ONCE(kpfn_seq): hi = 1
>   /* torn kpfn_seq = (1, A) */
> folio->mapping != expected
> goto stale; smp_rmb()
>                                   migrate B -> A:
>                                     folio(A)->mapping = expected
>                                     WRITE_ONCE: lo = A  /* (1, A) */
> READ_ONCE(kpfn_seq) -> (1, A)
>   /* matches torn kpfn_seq */
> remove_node_from_stable_tree()
>   free_stable_node()
>                                     WRITE_ONCE: hi = 2  <-- write-after-free
> 
> This leaves the live mapped folio at A pointing to the freed stable_node,
> causing a write-after-free when CPU1 finishes the store and a
> use-after-free in callers such as rmap_walk_ksm().
> 
> On weakly-ordered 32-bit SMP, ksm_kpfn_pfn() also discards the upper
> 32-bit word when computing the folio address, so the address dependency
> orders only lo before READ_ONCE(folio->mapping); a delayed load of hi
> can observe hi = 2 from the second migration and match the stale re-read.
> 
> Using atomic64_t (atomic64_read() / atomic64_set()) for kpfn_seq, or
> restricting CONFIG_KSM to depend on 64BIT, would avoid torn 64-bit
> accesses on 32-bit with no overhead on 64-bit.

Oh man, I really really really don't care about 32bit ksm behaving correctly on
some corner case that never really triggers.

I'll simply soften the relevant paragraph to:

Note that on 32-bit, the pfn will always reside in the lower 32 bits, so even if
we read a value torn by a concurrent update (2x32-bit accesses), the pfn will be
valid. In theory, a torn value could still look unchanged after two migrations,
but that is even harder to hit, and we don't care about 32-bit.

-- 
Cheers,

David

