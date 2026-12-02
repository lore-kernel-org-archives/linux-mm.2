Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AC67606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Knl7ipyJ
Received: by kanga.kvack.org (Postfix)
	id 6629C6B05BC; Wed,  2 Dec 2026 15:37:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 613376B0604; Wed,  2 Dec 2026 15:37:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4DACA6B060E; Wed,  2 Dec 2026 15:37:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 231F36B05BC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:37:13 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A9BCC1404BA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:37:12 +0000 (UTC)
X-FDA: 85500202704.20.ED556FF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id D4CEA40004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:37:10 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Knl7ipyJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796243831;
	b=QYy6FPnKNIhdYWYe/L30Ih8kxxUJCEo+PzCiASfV1n00lPHlyU9DBvduUk27KrR/5iRtzB
	zKRi4NUlvlTsCn+Me2QLct6kmWAUYWyFUoeshaA/DRsPGBdwJsYRrODLuw5iu6cfF9SkuB
	GTgA7kGSdfKASE8Ifu7wiC5U8CLcml0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796243831;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8JX2E08+Gx116c+rD8lZvuKq8jiH6a6H0oTYImBEukI=;
	b=WLzEuoMzBfZZyAgDy0L/3nYxhBXVZE2UACBTCMiJyux59cM4ZoFPD6Uf10N1RpXSi9oI8X
	eaJZEaAwgGK9VIsaQzndHP6aBBZHr4Tu7JD8rlgExMLdDgOF3TfEbcnmQr8NRZTpkyv5cq
	eZX7Eg4Oq3NRSGdbDMh+cF1v0LzhIXc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Knl7ipyJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 483F643F39;
	Wed,  2 Dec 2026 20:37:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9841F00893;
	Wed,  2 Dec 2026 20:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796243829;
	bh=8JX2E08+Gx116c+rD8lZvuKq8jiH6a6H0oTYImBEukI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Knl7ipyJFoIBZFCCgW+AClXl1p74//H51RYwvHdWRVtFCQYZD7zK++XWi2S8m23TC
	 Wbk6NzViEzxYeoX2M4sStu7ctxBUlMiavxlnizaIr71/xuJDsBIbFkwcwo07rFBpOr
	 oL+l52fxOU8cnzwzhkrq86Icf85HGmj1LKCy3bKl1aXVXoPIQJNM2JaU8UFQgSXY4W
	 kwqV1YYfRbfZ603MgYpCbqcxKvswsW4ml2k9xnSMHWo3O2hGIydI61VoRh5C0xfDWJ
	 Kwy0z8TsomqurFvsqclaq87ZBRfeVOernyUuEDChs0kI07zm0Vs+oLoic7Bcd1/ZC8
	 vsAXvrWudLkCg==
Message-ID: <5169e528-41fc-4c15-b34a-4ea037f47909@kernel.org>
Date: Wed, 2 Dec 2026 21:36:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] mm/rmap: don't defer TLB flushes when unmapping
 lazyfree folios
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, "Borislav Petkov (AMD)" <bp@alien8.de>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
 Zhang Peng <zippermonkey@icloud.com>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
 Youngjun Park <youngjun.park@lge.com>, Mel Gorman <mgorman@suse.de>,
 Sasha Levin <sasha.levin@oracle.com>, Ingo Molnar <mingo@kernel.org>,
 Peter Xu <peterx@redhat.com>, Hugh Dickins <hughd@google.com>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Thomas Gleixner <tglx@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org>
 <20261201-file_folio_flush-v2-1-994d587aec8e@kernel.org>
 <axBw6dh91lciMtgG@gremlin>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axBw6dh91lciMtgG@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: r3mz6k95zqjtpzcm33t5osgg4c6gp57s
X-Rspamd-Queue-Id: D4CEA40004
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796243830-38760
X-HE-Meta: U2FsdGVkX1+EQdfNyNjd8SdRWrfMK1NUiSTtUkyS76XTKEjLJtgNj7HDsrRTaQGN+2cHa8PnZHtK5qscRh/4JvD2MJW0b6f0D6Qxtm1auzsgqJoJ0roJLD1qAt3wciQhFXzXcACwB5WgQg4U0XrKFb51862Q+uroGpa7r94cd4FcP8knWbnjAxkvzuGmkblzHngYH3u/EPwPt+9NwAxkGUfg6x8Ox7v42H5mcCSws9283diDxZrmv2sJ7r6CKdDk//IGRmev/X+c0iKYPMcjsw/6b7t/EUCl+6NLZTiSHRnwTZqRt5/HSKL0tgypDtA/wJHDOq0E8RbMpy8+hdgEp/zY4hWe5dqc6illoRWT4MzPlhC1fnqOHZso9beyPveAdSGN9X71al24AJsqQqnbfs1e9qRbXty285y9BQeugQ4G/PZU1L4JE6YJra5xc374aTrGhO3rJ/iJsQa0MkZS928PcnuQ9IqipCHR7P2wh/2kctIbZ8sqeRNSb79IVMgyW5BhCfMZxN7vLZLEUAvFvZlNcZwaA/Sr8wA7V9KbrD8f9xbZPYzXpCexQ93sprTFdbvBLSCD7IW0qi/xbvP1Zk7Q6ssFIloqrOKNEV2I4HNBQqInlwQpz7Z7Gc3ZFt1ck7ITvNgMRadfsjPBHg9uTYH8fQmgGRcjnvUbvpK/OEdWPVedVIFICjSBuxpyv1g4wvK8rOxs4o4jkBZdlwfEicYMIwqal1Vj2mJFLo55BWBJbbQRa5/1Br8SzOEhwdkft2BkjHWzlA6tpyzr9/PgJfwz/UQf2dU0YTNJityg5GikejemRJ4cc1dKOtIirK5T6q4obi1T6bNB1VLcssA79YuhzckcY8pXqVuhxK8uy4uw17XErXpLSJDa7sJbKVbh+82fhUUsZOmoDXv9aLKQ5+ZHPS1R5/MYuRbooOf+gfGF14WTJge/s7F0uQlaxtOiLAaqTpU9pwGS6uwQcGv
 SKdDBa1q
 +eYEZX2qx9bvUYogHVNAigBEhZfK7TMrP4Wq0BQdYE4JhigGFmGqTNzc1DsxUDbEg1FbfmXjMpzXS1zLYehfgnyYJGkvlf1VbXsy2rZ/NkEHcEewdTPqTK0Di39yZ1tyRW6YWeD2AdBavMPF7kWTS8mV6SymWfctMkx4JOupI7IzrZFEXiL9u5SPymDpEFTojXM2OaaQItok4IE0L3lSy9qoxz7HvR1N3fF2tMAY0IhKFc39PeE0vDAEyZOOw4dGBmEzvzTmaJfP018i234Wta87M+XkMFHXzr0DOI7V7p18JxXc9k0U8xLw6JTvEKMJNTHue0fQQplmhkgPCiy9xx/JbF5DPIZs+69YZvDPz4epwpdbA/x3LMmj8IhPXTniTW50WjPhNx+lQlgqQximxxtjwHrkGidivDolDn9SSvb6RI0lbuTGbYBneZTw1ubZLiAW7eVt80q1k7nTuBLlp2Ua8tLKI0FxuRysNZ0Ry4VPJdAw5MBNYZ054hMPQdsfUKupDYEOl3WJBTWPiKLjthqB0pM9V5Za80NOWOkJnmnVCLAD1GMoRT53qrtCwGmdOiqHQ6c2UqRafJ9HZ3DN291cqKgPdESH1Xt/+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 20:49, Lorenzo Stoakes (ARM) wrote:
> On Tue, Dec 01, 2026 at 05:25:05PM +0100, David Hildenbrand (Arm) wrote:
>> When reclaim discards a lazyfree folio, it clears the PTE but delays the
>> TLB flush. Until flushed, mapping a new folio into the now-none PTE
>> can leave some CPUs still reading from the old folio while others
>> already write to the new folio.
>>
>> This is hard to trigger in practice and would mostly look like a weird
>> use-after-free bug in an allocator that uses MADV_FREE, but it can be
>> reproduced reliably with three threads pinned to different CPUs:
>>
>> (1) Thread A populates the pages, MADV_FREE's them and then
>>     MADV_PAGEOUT's them.
>> (2) Thread B reads all pages to keep TLB entries cached and verifies the
>>     content of pages published by thread C.
>> (3) Thread C waits until mincore() indicates that a page is no longer
>>     present, writes a new value to it, and publishes it to thread B.
>>
>> Thread B can then read the old value after the new folio was mapped and
>> the content updated.
>>
>> One way to handle it would be adding conditional flushes to
>> do_anonymous_page(), migrate_vma_insert_page(), UFFDIO_COPY and
>> UFFDIO_MOVE ... essentially anywhere we install new anonymous folios,
>> which would mean that these places flush quite frequently on concurrent
>> reclaim.
>>
>> To perform targeted flushes, we'd have to keep some PTE markers behind,
>> which is also rather nasty and not an easy fix.
>>
>> So let's not defer the TLB flush for lazyfree folios, which includes
>> folios in VM_DROPPABLE mappings.
>>
>> To avoid flushing if the folio was redirtied or has additional
>> references, perform all non-deferred TLB flushes only once we know that
>> we won't restore the PTEs, right before removing the rmap.
>>
>> The downside is that we no longer batch TLB flushes when discarding
>> lazyfree folios, which harms performance, but is the right thing to do
>> for now.
>>
>> Fixes: 854e9ed09ded ("mm: support madvise(MADV_FREE)")
>> Cc: stable@vger.kernel.org
>> Acked-by: Zi Yan <ziy@nvidia.com>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> Lazyfree seems like yet another silly edge case thing we shouldn't have done (or
> maybe should have done better :)
> 
> But anyway, LGTM so:
> 
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Thanks.

> 
> But see below, claude came up with a thing about contpte when restoring PTEs.
> 
>> ---
>>  mm/rmap.c | 14 ++++++++++++--
>>  1 file changed, 12 insertions(+), 2 deletions(-)
>>
>> diff --git a/mm/rmap.c b/mm/rmap.c
>> index 038435994b99a..7459722d22d9f 100644
>> --- a/mm/rmap.c
>> +++ b/mm/rmap.c
>> @@ -2218,6 +2218,7 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
>>  	struct mmu_notifier_range range;
>>  	enum ttu_flags flags = (enum ttu_flags)(long)arg;
>>  	unsigned long nr_pages = 1, end_addr;
>> +	bool flush;
>>  	unsigned long pfn;
>>  	int ptes = 0;
>>
>> @@ -2243,6 +2244,7 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
>>
>>  	while (page_vma_mapped_walk(&pvmw)) {
>>  		nr_pages = 1;
>> +		flush = false;
>>
>>  		/*
>>  		 * If the folio is in an mlock()d vma, we must not swap it out.
>> @@ -2329,11 +2331,17 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
>>  			 * architecture must guarantee that a clear->dirty
>>  			 * transition on a cached TLB entry is written through
>>  			 * and traps if the PTE is unmapped.
>> +			 *
>> +			 * If we don't defer the flush, we flush only once we
>> +			 * know that we won't restore the PTEs below. We never
>> +			 * defer the flush for lazyfree folios: if we discard
>> +			 * them, the PTE will be none, and a page fault could
>> +			 * map a new folio while stale TLB entries still exist.
>>  			 */
>> -			if (should_defer_flush(mm, flags))
>> +			if (!folio_test_lazyfree(folio) && should_defer_flush(mm, flags))
>>  				set_tlb_ubc_flush_pending(mm, pteval, address, end_addr);
>>  			else
>> -				flush_tlb_range(vma, address, end_addr);
>> +				flush = true;
> 
> Hmm it's like 'should defer' or 'should defer a little bit' :)
> 
> But I can't see how the 'slight' delay does any harm and as the commit msg says
> you avoid unnecessary flushes.
> 
> Claude mentioned something though it says this exit case the 'not restore PTEs'
> one can make contpte_set_ptes() restore a previously non-cont block as cont,
> leaving non-cont TLB entries overlapping new cont ones.

That's arch code problems, and would be pre-existing. I'll ping some people to
understand if something in arch code might need fixing.

-- 
Cheers,

David

