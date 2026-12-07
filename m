Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05BE6606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cUGqnFlE
Received: by kanga.kvack.org (Postfix)
	id 765A16B05B3; Sun,  6 Dec 2026 21:53:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 716406B05B4; Sun,  6 Dec 2026 21:53:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 62C0C6B05B7; Sun,  6 Dec 2026 21:53:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 38DD06B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:53:19 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7D3B41407E7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:53:18 +0000 (UTC)
X-FDA: 85515665676.12.B2332A1
Received: from mta1.migadu.com (out-14.mta1.migadu.com [95.215.58.14])
	by imf28.hostedemail.com (Postfix) with ESMTP id 6968EC0002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:53:14 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=cUGqnFlE;
	spf=pass (imf28.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.14 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796611996;
	b=ocpA6yWmu2h5vQzrvMjnwVozkDllk+YfzGUAGV6lLOJYsBq5jKpRSASBhiht6ae/uL2i7Q
	WB5JHvTfkdNH7LXjywsiyFA3TNyGx9lvDZbQY+Ed1FY83bXOioJPhkzFLXcjdD4+wddlbG
	EwrMmPxi9k+M/pSWAf/x21ZqN0HlMx0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796611996;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IMMQpYJQgKL/wyFwkHUE8Y35CJ5wDb9OnWcrhnNxtK4=;
	b=TE1MqiMfXtF844r4g5xjw83NIgZ7akEOyHsqzTqIIDugsrtPqnPX51SQ61+irOyOAwKU1P
	0HepZll12fQKq8TQJcTqqBQmpHl9OIT6Bal3QEH4L0zJxlHHACklLBnszXWQX0ZVizUk4W
	LunjmEPr5Qs/XYciZS0W+/1xx3Q+ecs=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=cUGqnFlE;
	spf=pass (imf28.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.14 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=V5AvP5IJH2YAQbbd3lwe3UndmlXBYIshAXL/oXv8n20=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796611991; v=1; x=1797216791;
 b=cUGqnFlEW7+1ipcUif37qj6CA2z8rH97W1XYzOxmIUOoCT0xldX4wyy630dqefyxysxQ5lCZ
 yM9qQ2yKcufL9ElgyUyj7qIr0gnsnmy/MpYqLjqCo0p+0C9NFalwqb2PlvqMRdqPRJD9BiIPIl5
 KQiSEje6zcAdY9FqEgX0BQkI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 272a7f10e42a433e;
	Mon, 07 Dec 2026 02:53:10 +0000
X-Mizu-Trace-ID: 272a7f10e42a433e
X-Migadu-Flow: FLOW_OUT
Message-ID: <5373ceb5-3a9c-49ca-b738-7fcb13530f27@linux.dev>
Date: Mon, 7 Dec 2026 10:53:05 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
 when MGLRU is turned off
To: "Harry Yoo (Meta)" <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Muchun Song <muchun.song@linux.dev>
Cc: kernel-team@meta.com, linux-mm@kvack.org, cgroups@vger.kernel.org,
 stable@vger.kernel.org
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: mpnntjdwa8opbkdgydy1i86wy61gpqja
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 6968EC0002
X-Rspamd-Server: rspam01
X-HE-Tag: 1796611994-487402
X-HE-Meta: U2FsdGVkX18FWhl1q3G8hNRWvNAgJ+MMDYWEU7uh25ESYFrtjQnOIvvvrb0ND8L2TgxoAY01ln1lsDclIlkUP0eVA/pFTDa/0H7UTz1mnbBFeZUc3vs7IgstUBQQ/Aoob1UZaTz+MEgcuJuOsOYt2MXbL93Z7Kb1yx8dcTecS9xaDUI/w4B82AQITcV8vc/pSdnWqmFPRMGkJcM6LCNvuRDKUGbiuIWAOds+6FrwZhiwUrHscItXrfpfAxM2rBqkR5X7hQ++ZxsaO0kdeUUmLJ86o1I6p+rjoMCBujGeHU/qfxpFkjByAuvmotT/Fa8HC7xZjpflhCnZNF8BJavbcb7gwL8LsUWmmiMXvPwm55ScQYwJiPhCd/HAF6asuIf9ykRNYnhleW07Z3i4as9Or49Nt0Ab5LWNQY4oHdvyontKCEGAIw5xqZd9/Pim9wCOpQjHYBX8RvIvScwDXHaX5+fOI86auN2fzmQ/M980vo+r+9h7hK3jLPr2CYzQxPSzpEW0OvCe0QIcexU4ZqOe612cRn66rxyUp1Dx2nALwDNfAIitxXExDeSig6dyF2vRaFEvKOstpGa21NbMArfLuw/3HVpjabtop6PDW0EROYj2sX+18tKih5go81fmO/gmBxuHaPTD6Z9z+/K17QOiMRtkQf3i0YVEPO05FH6rJ3HIN7v2ms3um055pDbds9LzuqeDtBErZbF5QDshTQk6L33SVQ5mPFajY6afQ0LZP90cMH8jPzxjly/v97KmcmFzUGJg1sL09QqsKgtN4+15gdWtdpuv+xmTwtWWQhiMbD5QkYrtbX4SuHVQQHsWq2hJoiW5zitOEml4RqK7qgy7w7p+FF38nlAQ1ieEIIpb+OGkZk1QK7VaPnmNTOfF5YeYMFD20qeHXqtAkAeF8YhnRjs2h1bVzoHEBV/UgoSgcKOB3kLjVrokriGU4gUGDqY+rEcJXl6Oa8/Jgyn6NGG
 Q2k4k8Ik
 N5ITYUFRaYIR8LiCBJ75zj1REzQgatKHsyxC5TCsH1xjErIjVt8nUxD8wUCwHGl2X394+GY5eO9eJO6uccsAyNTW3o6pX6+PU6BrPVvmGvU+ZGXB2H8HkL/jXE7Bb+0HTVHKk1VcjH8u9W441vulGqqJ/TKx7dVSXQkC6z5zwGHkJ8CE65DhBKbprxG5gO5em3+194EioEjI+ksjT14Mp9Bz1EUkXQ6dqC7WPzl09VlbRej+wvkyVOBj0y+88zWmjjAZMYbGBuIiu5/6V65Nr67TPjbeZGsG8KAkNruD96Yz1z2Mhso4HESCTtynBh4sUh+nqM1n3EyLChjb80waDSflxl6kyQSkTTtZYWdhf6Vqm3gMiQKkWE6vUpv3Jto/aVdBJvBlfQZ4dCMkHSxV1zEY+U6n7Pl0b6Z3K+7qdOX0GLcRU9MN+uTa5TxsubftH2/1NLsrRuSv8l+4ebdNzm5vI8YKkw11+nz9ZJHAM3zCvyE2ZK5V+XHJWWe4eSvG6w5vg2RBKeB+HNGpsZ6cA32ySEpN3BYOpn1WJhjdeMMc1suFxC4iUJlcm1w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Harry,

Thanks for fixing this!

On 12/7/26 10:15 AM, Harry Yoo (Meta) wrote:
> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
> updates after memcg reparenting") made the MGLRU page table walker apply
> its deltas to the first non-dying memcg to make sure they are not lost
> on a child memcg whose memory might have been reparented already.
> 
> This implies that the parent of a dying memcg may have inconsistent
> lrugen->nr_pages[] until the child is reparented. The deltas are applied
> to the parent first, and then the child's folios and nr_pages[] are
> moved to the parent at memcg offlining, so the stats become consistent
> again.
> 
> However, if MGLRU is turned off after the deltas are applied to the
> parent and before offlining the child memcg, nr_pages[] stay
> inconsistent and will never recover. This also leads to inconsistent
> Active/Inactive LRU statistics.
> 
> This shows up as a warning in lru_gen_exit_memcg() when freeing the
> child (it triggers even when MGLRU is off) due to a non-zero value
> in lrugen->nr_pages[]:
> 
>    WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kworker/2:0/32
>    Workqueue: cgroup_free css_free_rwork_fn
>    RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
>    Call Trace:
>     <TASK>
>     mem_cgroup_css_free+0xc0/0x190
>     css_free_rwork_fn+0x121/0xfa0
>     process_one_work+0x98b/0x18b0
>     worker_thread+0x4e6/0xdb0
>     kthread+0x314/0x3f0
>     ret_from_fork+0x5dc/0x770
> 
> Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
> __lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
> the sizes. Call it during reparenting even when MGLRU is turned off at
> runtime.
> 
> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
> Cc: stable@vger.kernel.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
> This was found while testing Kairui's MGLRU-FG v8 series. The series did
> not introduce the problem but patch 7 made it much easier to reproduce
> the problem as it exposes a new path (folio_mark_accessed()) to the race.
> ---
>   include/linux/mmzone.h |  6 +++++
>   mm/memcontrol.c        |  1 +
>   mm/vmscan.c            | 68 +++++++++++++++++++++++++++++++++++---------------
>   3 files changed, 55 insertions(+), 20 deletions(-)
> 
> diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> index 72ffb2959c4f..81d751ce2466 100644
> --- a/include/linux/mmzone.h
> +++ b/include/linux/mmzone.h
> @@ -680,6 +680,7 @@ void lru_gen_release_memcg(struct mem_cgroup *memcg);
>   void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid);
>   bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid);
>   void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
> +void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
>   
>   #else /* !CONFIG_LRU_GEN */
>   
> @@ -731,6 +732,11 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
>   {
>   }
>   
> +static inline
> +void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
> +{
> +}
> +
>   #endif /* CONFIG_LRU_GEN */
>   
>   struct lru_cost {
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index ec5acc3f8303..37cfb0620849 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -313,6 +313,7 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
>   			lru_gen_reparent_memcg(memcg, parent, nid);
>   		} else {
>   			lru_reparent_memcg(memcg, parent, nid);
> +			lru_gen_reparent_size(memcg, parent, nid);
>   		}
>   
>   		objcg = __memcg_reparent_objcgs(memcg, parent, nid);
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index a44cdbb30569..63bdf6900aff 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4725,6 +4725,32 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
>   	}
>   }
>   
> +static void __lru_gen_reparent_size(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
> +				    int zone, int type)
> +{
> +	struct lru_gen_folio *child_lrugen, *parent_lrugen;
> +	enum lru_list lru = type * LRU_INACTIVE_FILE;
> +	int gen;
> +
> +	child_lrugen = &child_lruvec->lrugen;
> +	parent_lrugen = &parent_lruvec->lrugen;
> +
> +	for (gen = 0; gen < MAX_NR_GENS; gen++) {
> +		long nr_pages = child_lrugen->nr_pages[gen][type][zone];

Do we need:

                 if (!nr_pages)
                         continue;

With that, the common "this memcg never had MGLRU pages" case is a pure
read, and the redundant lru_gen_is_active() evaluations in the loop go
away as well.

Thanks,
Qi


