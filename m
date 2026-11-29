Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BDE55606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 11:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVyXyYbd
Received: by kanga.kvack.org (Postfix)
	id 6A5956B05B0; Sun, 29 Nov 2026 06:30:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6557F6B05B1; Sun, 29 Nov 2026 06:30:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 51C546B05B2; Sun, 29 Nov 2026 06:30:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2C5626B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 06:30:37 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3CA261A0614
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 11:30:35 +0000 (UTC)
X-FDA: 85487938830.27.BC7C4F4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 6109D12000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 11:30:33 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YVyXyYbd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795951833;
	b=BBU2jg+unroR7RAw3tRBntymgqW1dP6fFpPvNpLQEMJlWAvtGtTlL+EBK5OcERkCrJZe9C
	XJeP4t9geCrJ2zJjj1L84c10SUBnTCL1bUWeop5l2LV2frkSVgZd3NZcHH2AoqiPAikb90
	bfyBST20qlqU93UWtZpy1Gtzd1uKdCA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795951833;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fjYqS2p8/z2/UdFkYPqBpKz4x/Hj6vCzw/l1wRLIPPM=;
	b=q+IdeMt+mwI9Vp3WnU/kZFU8yMEZZ/AFE8DJ+0S9gEQlMouW5drbyfcwc7+qajXU6Cx+ko
	Og5PEO7vsvzRUxCgFH4W77tELYOvCJt4fM/mre6yzyUXag4MSxg5s0KM0qndLJamSevW39
	fD9zflT6KsHcRIMlE2vjqMc7CHgKSKQ=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YVyXyYbd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 445294239A;
	Sun, 29 Nov 2026 11:30:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F9FA1F00897;
	Sun, 29 Nov 2026 11:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795951832;
	bh=fjYqS2p8/z2/UdFkYPqBpKz4x/Hj6vCzw/l1wRLIPPM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YVyXyYbdtP+DIgJrjpuUkNjlym/yoyOGXdcEZBcyOGlwjxXoYPG3Pq9RviRunmSqX
	 D3bk1ofONNfuNKvIfzPNNcXpgPBYxPik8j8N1pJiaJZ/XRMWaDLU/RRYZgVC5nb3dQ
	 UAqV8XFcWGXTHMsckQMUyDiocJFtNduv2p4ketud5T5HYoWSZYtH11X00Yf4Ak28tz
	 p7Jm1haCVPK//Kno0/j7tWanpTe/UuTbXA6igRfInLLd6sahV7W9lXChw1rEdOwrwG
	 vch3aifQ0DCB2RiJ8qrZitIsmBVvhXWNvkrOBsUa2lAuzFjK3MkXiMhnf8AkHyi6Vo
	 xgnPcT+tc2keA==
Message-ID: <a4e42a3c-de26-40f1-8899-ae3f551ee3de@kernel.org>
Date: Sun, 29 Nov 2026 12:30:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] RFC: mm/vmscan: unlock unmapped folios only after the
 deferred TLB flush
To: Kairui Song <ryncsn@gmail.com>, Zhang Peng <zippermonkey@icloud.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, "Borislav Petkov (AMD)" <bp@alien8.de>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>,
 Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
 Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>,
 Mel Gorman <mgorman@suse.de>, Sasha Levin <sasha.levin@oracle.com>,
 Rik van Riel <riel@redhat.com>, Ingo Molnar <mingo@kernel.org>,
 Peter Xu <peterx@redhat.com>, Hugh Dickins <hughd@google.com>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrea Arcangeli <aarcange@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261118-file_folio_flush-v1-0-e9e739ed14e0@kernel.org>
 <20261118-file_folio_flush-v1-4-e9e739ed14e0@kernel.org>
 <CAMgjq7DWWCF_iB+GmTciuXr=m=uk7mMmidvY=8yg6MH98X4oPg@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAMgjq7DWWCF_iB+GmTciuXr=m=uk7mMmidvY=8yg6MH98X4oPg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 6109D12000C
X-Stat-Signature: caazjcfara5dtpqzk3nrni7bzjgdggq8
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795951833-71487
X-HE-Meta: U2FsdGVkX1/Y/fQ4Z0yJvRimva/C5cRuOXD6kUtrv5q5abHBPQekvf5OGTmH7reRjDg/3+yduAV5790l67tzE6CY5SSOh0vbSMfOzsWOkRjCVvqdx8p5mOUBEBUN90KuFJU8rOaG1FJHRwz+D1ajE7H9D2UXpRF7MtTeUYXMPFz1QqELc6W80dz48xg46yxZou4ExRXKeMyc7B6ZmcgVdhhicblykiWjiwnbwRm2qtM3UuY+QTxLSsk5Vx3d0eoj2NWBK8Mv2omeekHS2muoGGU2FrmwLzfB9OJK8ZrcZPyvGgMjVjXDri57MxLFHvIpTKhLiNR1UCj+LGStmcZ8Qy7Bn5BQU6pW969wATC0AFyQx4J8kuoAq021DoyB3JoMjNG7mI78KnhC9sk3yY6SXhOTzTLgeIU82/X0Zk4cDaQSXR4NuQivDo0+lXK3E0MUfW9jp1oNpsRiOqxiEduCBPzikobljfCk+WbETKln1gQV2Bg6gCyfiPh3I6UCGJe9rZV0EOlY1pubmtFv9QMQBDVXuHj21546qRgCV29kYOxcHDzWrxgou9EdATT/R+41Y8E9i5Pps60qcHRrPGm6Y2Z8HYQF9KOluzxk5KsrxA3ZkWiPOpWh/briAkpMwDr+J96ZIEkAFiRgCxq/IiCAzpaWnUj6EkawVwjWDFa/rdiGZt3BoUhFKmRZbvFQtm9/PTyUkI7n0kdAMG4K9tUHSHqVJsJS0oi9VCxKLdEU7zjTNqh1vbxDD7x7vKNIXpupNjq5MIw22+sNbgyz4dVb9bS9hCz6nCYHJpCcgFURwcLReS2GHVbG7pNJij108anc0igqAhMFbVRJ4DqxBoJh7Jeh8vXlzGPscElFvC8ID0wzbxtF5J611CturQtyzZ8KvO3kcSPGSqVZXB2zjgsvMGCFnQctHTibZPaWsfSeE5R4f3LHggaWzDl/wSxfyBkrNMAL+juX38od2QL2eUQ
 HTP+Bw0O
 zoD/f4z9GbKig+Q70Odm/mZbq24M5+bC6PjttHMVbUa4hA7X93EdntIpcqatTO6gq80QxMdjrzWozP/wpTZRDjVK2Ag3fVDW7nIcu69iqru/0OsQ2t9qRKNlkLFcrgHPYAn3DhfFON6/QyWLfvmt45W3hWUsO5y2PJQq3hOAfEmmahJRc4EPzXK+JNCCSrR1tLniLpmEq0o/nKHDEBftL2euBrvUmo6GOg7EPJ4fMEYIEamvlEkVqvCpZgNSnqydwTAfkZLromYcgD5YyA9OLDpwXf6cnemEcusnEmxvNoYTVYfIJR/Lk8nVrkhBRi9JD0MgfyBljMb01gnUOndfdCNBnz6wA9Xyrd+jdcWIwak57+POI+PwyOomkHhUiiewIZ5IMgVyGWEFddiOg7FYpeSE0Rm4ZKUt9mACreZ6ImdfXqoMRJNWJo9GBPNa6jRH4luOaWu8rUtyy4CnlgeO9YWGTSeDuNG2pgZpZIH2cUSd2tlPFGcyf/UcWYvpQYbrTEDk9Opl+LqgYt3h713SCGOGwFhmM2RO9lUweQW8iM0WOunwWw6bMuuEAj5H5qZTA2eEwIlE4GtywMXE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 12:20, Kairui Song wrote:
> On Wed, Nov 18, 2026 at 5:22 PM David Hildenbrand (Arm)
> <david@kernel.org> wrote:
>> try_to_unmap() with TTU_BATCH_FLUSH zaps the PTEs, transfers the PTE
>> dirty bit to the folio and defers the TLB flush. Until the TLB is
>> flushed, other CPUs might still access the folio through stale TLB
>> entries.
> 
> Thanks for taking care of this!

Thanks for the review, I'm planning on sending #3 and #4 out soon.

> 
>> Fix it by reclaiming folios in batches of up to 64 folios:
>>
>>  (a) Lock each folio, check whether we want to reclaim it, and unmap it.
>>      Keep the folio locked if any deferred TLB flush is pending after
>>      unmapping it, otherwise unlock it right away.
> 
> I'm not sure locking that many folios at once is safe under pressure.
> Our first TLB batch flush series internally kept every folio locked,
> but we found that unlock them improved performance further for
> some workloads so we switched to the posted version from Peng.

Yeah, I don't see a way around not destorying performance:

I have further below.

"Note that khugepaged and batched (async) folio migration already keep up
to HPAGE_PMD_NR (e.g., 512 with 4 KiB pages) small folios locked after
unmapping them with a deferred TLB flush; migration even allocates new
folios, possibly entering direct reclaim, before flushing the TLB and
unlocking them. Both also call MMU notifiers while keeping other folios
locked, just like we do now."

> But to fix the flush issue we do have to keep them locked though.

Yes, unfortunately.

> 
> There is no deadlock, but seems fragile. e.g. shmem_get_folio_gfp()
> takes a plain folio_lock(), so a thread faulting a parked folio waits for
> the whole batch while holding mmap_lock, and the batch can be
> blocked by any non-trylock part of rmap/splitting. The per-folio hold
> time is much longer too. Maybe we can optimize other parts later
> instead if there is any actual regression.

Yes!

> 
>> Allocating swap space can otherwise only sleep when allocating memory
>> for the swap table, which cannot enter direct reclaim or compaction,
>> as reclaim runs with PF_MEMALLOC.
> 
> I'm trying to make the swap table allocation sleepless, so we no longer
> need to worry about that :-D Lian and Chris are pushing on the swap
> queue series and it should come after that.

That would be nice" :)

> 
>> +               if (!may_sync_discard)
>> +                       return -EBUSY;
>>                 if (swap_sync_discard())
>>                         goto again;
> 
> Hopefully the swap side can get rid of this too. The discard attempt is a
> historical thing to avoid OOM on super slow discarding devices, reclaim
> throttling (which is being unified for MGLRU) can handle that instead.

Ack!

> 
>> +struct staged_folios {
>> +       /* Locked folios, waiting for the TLB flush. */
>> +       struct list_head unflushed;
>> +       /* Unlocked folios, after the TLB flush (if required). */
>> +       struct list_head flushed;
>> +       /* Number of folios in the current batch. */
>> +       unsigned int nr_folios;
>> +};
> 
> Using a list is usually bad for performance IMO, Peng used a folio_batch,
> which I'm also a bit concerned about stack usage-wise.. The overhead
> could be trivial though, I tested this series and it's working

Yeah, if a batch is a better fit (and we can tolerate stack usage) we should
ideally optimize it on top of this here.

> 
> Ultimately I think we want just one or two unified batches for the whole
> reclaim loop: from the very begiing of the call stack,
> SWAP_CLUSTER_MAX is 32 which is the typical starting budget
> under pressure, close to the folio_batch limit 31 already, and
> we have a few of them already too.

Ack.

> 
>> +       /* Collect more folios until we have enough or there are no more. */
>> +       if (staged->nr_folios < MAX_STAGED_FOLIOS && !list_empty(folio_list))
>> +               return NULL;
>> +
>> +       /* Flush the TLB and unlock the folios that waited for the flush. */
>> +       staged_folios_flush(staged);
> 
> folio_list can get repopulated from shmem (pageout() passes it to
> shmem_writeout()), so the loop can leave N already-flushed folios behind and
> get NULL from it. Should be fine, but it blurs the two stages.

Yes, I didn't find a simple way to improve that without reshuffling the code
massively.

> 
>> +       while (!list_empty(folio_list) || !staged_folios_empty(&staged)) {
> ...
>> +               folio = staged_folios_next(&staged, folio_list);
>> +               if (folio) {
>> +                       nr_pages = folio_nr_pages(folio);
>> +                       goto reclaim_staged;
>> +               }
> 
> This looks... really weird; it will be much cleaner with Peng's cleanup I
> guess.

Yes, please do cleanups on top once we have it fixed. This all needs to be
separately cleanly into stages.

> 
>> +reclaim_staged:
>> +               if (!folio_trylock(folio))
>> +                       goto keep;
>> +
>> +               /*
>> +                * We failed to unmap the folio, or it was mapped again while it
>> +                * was unlocked.
>> +                */
>> +               if (folio_mapped(folio))
>> +                       goto activate_locked;
>> +               /*
>> +                * While the folio was unlocked, writeback might have started, or
>> +                * it might have been poisoned.
>> +                */
>> +               if (folio_test_writeback(folio) ||
>> +                   folio_contain_hwpoisoned_page(folio))
>> +                       goto keep_locked;
> 
> The writeback part may better at least have a folio_set_reclaim() so they
> don't miss a rotation? Better if we can reuse the pre-stage checks by
> splitting that part out properly.

Is that something you want me to change in this patch?

> 
> I tested this on x86 under pressure (40 GiB in one process with
> swap, 4 processes concurrently, and 4 memcg-limited cgroups reclaiming
> concurrently): TLB shootdown IPIs dropped by 90%, wall time by 30%.
> Clean page cache seems unchanged, and on arm64 nothing changes
> either. Really nice result!

Thanks for the test! That's what I was expecting in the common case. It took a
while for me to figure out how to have the patch minimal and yet not harm
performance ... and while it even improve performance for the dirty case.

> 
> So it looks good to me, just a few nits and a lot of cleanup to be done.

Thanks! Yes, I hope you guys can figure out cleanups on top of this.

Is there anything specific you want me to tackle in this patch before I resend?


-- 
Cheers,

David

