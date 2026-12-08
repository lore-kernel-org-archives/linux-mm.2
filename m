Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 311B0606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mhYpEmkw
Received: by kanga.kvack.org (Postfix)
	id C26796B05B4; Mon,  7 Dec 2026 21:31:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD71F6B05B5; Mon,  7 Dec 2026 21:31:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AEDC36B05B7; Mon,  7 Dec 2026 21:31:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 83D426B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:31:22 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 157D6A8736
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:31:22 +0000 (UTC)
X-FDA: 85519239204.08.0A63F8D
Received: from mta0.migadu.com (out-244.mta0.migadu.com [91.218.175.244])
	by imf05.hostedemail.com (Postfix) with ESMTP id 1863310000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:31:19 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mhYpEmkw;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.244 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796697080;
	b=XCoNf2a13xYOI90yl6BQpoS71Gti332HJH7FLBWApcxSIIWTm1Lx6VBzlXW8A7QAzR9kTb
	jbsSRglGGPiCRUQok/XBV+SHn/4phhZhT5LEru8PuxvXsfIesZ2phjpktVOD1H6q/jK6/f
	NV0autKaWuY2+GAI4zPXCfsWSOfoZD4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796697080;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fyRXwL3IQf+YeIYarkHHAUm22b09rl+YW0GRObxxuHc=;
	b=JdPanhedk4kiXxfD8/DLFSZ9aWchj7aicGpmi7j1xw7zoCLmV9u5iiahJzZLueiOXIvTcL
	Ln+XUMvuKg6ydCWGxV92kTeqxGI0Oq/EiGhCzHb2wfMvSnck7480o/V0tmE+v3TSI6Kqdb
	hQ7x5Zir1nduQ8JfQaq12cDa+5kUqcU=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mhYpEmkw;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.244 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=JzZ0upLDLFOAVvApkb7nYgk6pAwm0CGIQ29pFcZRmRs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796697078; v=1; x=1797301878;
 b=mhYpEmkwDsPWiz6Bp44/768pGT/ww7SlIml0bYQ7/pdXUYKGIiMqc+wTO34jomwR5e74R7dq
 TEq17Y+qLnLx4LrCf6X2a30l+OClHDK/lHGDLL9jkCPlHDMFGGwpXkJG4cX38yRTiAr3zMezlcw
 uC3U34P1AtZpWHema2nQssB8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7dc21864f9e5f396;
	Tue, 08 Dec 2026 02:31:18 +0000
X-Mizu-Trace-ID: 7dc21864f9e5f396
X-Migadu-Flow: FLOW_OUT
Message-ID: <d7a4c877-5040-4d87-95db-eae9e95746ca@linux.dev>
Date: Tue, 8 Dec 2026 10:31:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
To: Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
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
 stable@vger.kernel.org, Chris Down <chris@chrisdown.name>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <axctWWujs0DKWQF4@thinkstation>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <axctWWujs0DKWQF4@thinkstation>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1863310000A
X-Stat-Signature: ue4t7bbfzqya5557mjqhjawq4sseao4k
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796697079-22084
X-HE-Meta: U2FsdGVkX1+ZIafgefyAeteZEacjvVjSB2lFKgT25co52Nf1MD6CzlrZluErbj/f6IJcCXrJmDznBwqgB9Z/ifCYbJaqJQFJ9LHZu/fhb0JCrGaxK1clPhq8TsXsVhTrKALry2MFEywFwGDukURwR6WMr1QeBkpy/z6HZJ+fiR+1JFQuUEpsDAwqVT7skA68XuR0NEcoqIMz+ZPdt9jiBPwi7lU2ZdPjb3p2QMpnUdwU+HW9WAeR9Ksbj79ArAa+xVuP/xyBaoQ9rFDCdE2njOvXj8kBUtGVCMusIHa34L+OyPxmVWMOctxY1UNKocZmvy4rpHjpEgwoaGZC/ZQEiGpJzz68J+f2FQdm3qreqm3euODPmkfFI+wmfdVRmgFikFakeajo63ToYRGOz4EsJws1/QzL6sLOyG3E4jLWVHbdWza7lm/kUdN3ZQtTRNVo5lT4yYm82Kfo42zapb+Pqfh/LvB8lv7jS0fPpog3cvPjDDZ4m3lYw7AmMgKkzQKwU8ErLmI3c8ubvI1HPy8rB7d6PvNWQIDRlEHp8Usm2Xqc3//6ICM4zcYiDqqzvtTyIcjLlJZmMambToaCSOTmP/zO6bB2Um1ZRlNoh0zC+7FC5Es2q8iEBzXOSGGimN1/SuqXPQ7hUO7tX4AHDbwRbGOlOdkL8QjKCkrD/K3+Go3ufvl65PWpQdyrpPE/hidATAburtsT+eHxX8fwh8lv09VG/EmZ5zc5v9SsKegTi0tb/5P1t6BcxxsuTqsyz7WgMABKbx9qrchQT9tw95votE9g4iMOPOY3nEGlzfKZtjQm1nViJhFSyO84WkSMNMkuk+K0kl+gdMye+Z+xU47LNZC7O772aiDzc+FjaES8WxMmdyjoMP5PClXYt+yLu0jh8kSwjr76Iudxny96taLeBtoZQGwkPPdXuPXUgMJmTU7InN4ZRqMmtAlk7e29nfFfYRU9EsTP7g0U02X01oM
 O6XKq68o
 4sTq4igfibHdhstQ4MSPde3RzbXAlCVawogF+sNuGxt0mhC81mOLkXrmwt5xbk6Ajx28UxvBoJ39cjBgYJ+545Z7Kh7WcZUFJnlMuXf3lFdlsoVHrV343BdT6sT3GC3bQU9D33+s7rq2jHtijXbZPzWpIicT+a3Ank1gK6ZIdJSZ7iGFxoqtKVrUc4Ngy0lubW3ayeG0GO3vfEpjdA/B3L30TmP0+SJe9UMIId9ZFGSOhLWLYA49PfE4i6fcgf1sMoQOiseOJh5gZGy8/dE45HdqpkhHxZzjt5r9lz6oGCtqQyz25ZIGo/GoGp8MvUWzAtC+WvfkaJTJCoNiKfH+JV+hiwkwk8Crt56MUYT+IGvypH/6rTH44erJG66buvT420h959Xq8gUczAs2s6WLCy8FmwmlUJF0K/mpOvOSHl5QWI7EA1HPHfqFqQruCgTWSVHMsDpSWbFUFU59jayf/zmhbBcsHNSynhcUgWfzWoGihqVT43ivzanR0pseN+xlRbJ9LlzsQZwYPj7ovw2MDaHpTbvRkayns0jk7NkF211eKPjK1UNxw/L0bvVQ4yXUka+XZxQNEpaHFxKFtZ5TqQzEj0BieO70Mmm+ApAWW+KhlIN4oiZNT90eB8/h0FkpmKMITbsyu3VULinzRv/UVDpRwpHycstq77uvkoH9Yawtd1QAhRqjG6L7nbtAp5nTtvISS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Harry,

On 12/8/26 6:12 AM, Harry Yoo wrote:
> On Mon, Dec 07, 2026 at 09:07:25PM +0000, Harry Yoo (Meta) wrote:
>> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
>> updates after memcg reparenting") made the MGLRU page table walker apply
>> its deltas to the first non-dying memcg to make sure they are not lost
>> on a child memcg whose memory might have been reparented already.
>>
>> This implies that the parent of a dying memcg may have inconsistent
>> lrugen->nr_pages[] until the child is reparented. The deltas are applied
>> to the parent first, and then the child's folios and nr_pages[] are
>> moved to the parent at memcg offlining, so the stats become consistent
>> again.
>>
>> However, if either 1) MGLRU is turned off or 2) all memory of a zone is
>> offlined while the child memcg waits for offlining with its deltas
>> already applied to the parent, nr_pages[] stay inconsistent and will
>> never recover. This also leads to inconsistent Active/Inactive LRU stats.
>>
>> This shows up as a warning in lru_gen_exit_memcg() when freeing the
>> child (it triggers even when MGLRU is off) due to a non-zero value
>> in lrugen->nr_pages[]:
>>
>>    WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kworker/2:0/32
>>    Workqueue: cgroup_free css_free_rwork_fn
>>    RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
>>    Call Trace:
>>     <TASK>
>>     mem_cgroup_css_free+0xc0/0x190
>>     css_free_rwork_fn+0x121/0xfa0
>>     process_one_work+0x98b/0x18b0
>>     worker_thread+0x4e6/0xdb0
>>     kthread+0x314/0x3f0
>>     ret_from_fork+0x5dc/0x770
>>
>> Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
>> __lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
>> the sizes. Move nr_pages[] during reparenting even when MGLRU is turned
>> off at runtime.
>>
>> As pointed out by Sashiko [1], walk all zones (not just managed ones)
>> during reparenting. This means __lru_gen_reparent_folios() will now go
>> through all zones, but the reparenting path should not be frequent
>> enough for that to matter in practice.
>>
>> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
>> Cc: stable@vger.kernel.org
>> Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
>> Reviewed-by: Chris Down <chris@chrisdown.name>
>> Tested-by: Chris Down <chris@chrisdown.name>
>> Acked-by: Kairui Song <kasong@tencent.com>
>> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
>> ---
>> This was found while testing Kairui's MGLRU-FG v8 series. The series did
>> not introduce the problem but patch 7 made it much easier to reproduce
>> the problem as it exposes a new path (folio_mark_accessed()) to the race.
>> ---
>>
>> Changes in v2:
>> - Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi Zheng)
>> - Walk all zones instead of managed ones only when moving nr_pages[] (Sashiko)
>>    - I was able to reproduce the issue (quite artificially by inserting
>>      delays) without disabling MGLRU and confirmed it's fixed by this patch.
>> - Collect tags (Chris Down, Kairui Song)
>> - Link to v1: https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org
> 
> Now Sashiko looks happy, good.
> 
> I'm bit less happy because I feel like I'm overcomplicating the fix to
> optimize things prematurely.
> 
> This should do the job.
> Or did I finally lose my mind?
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index ec5acc3f8303..5f067a8e7e42 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -313,6 +313,8 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
>   			lru_gen_reparent_memcg(memcg, parent, nid);
>   		} else {
>   			lru_reparent_memcg(memcg, parent, nid);
> +			/* MGLRU may have left nr_pages[] behind */
> +			lru_gen_reparent_memcg(memcg, parent, nid);
>   		}
>   
>   		objcg = __memcg_reparent_objcgs(memcg, parent, nid);
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index a44cdbb30569..26f05db685c9 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4772,13 +4772,18 @@ static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec
>   
>   	for (gen = 0; gen < MAX_NR_GENS; gen++) {
>   		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
> -		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
> -		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
> +		int child_lru_active, parent_lru_active;
>   
>   		/* Assuming that child pages are colder than parent pages */
>   		list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
>   				      &parent_lrugen->folios[gen][type][zone]);
>   
> +		if (!nr_pages)
> +			continue;
> +
> +		child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
> +		parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
> +
>   		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
>   		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
>   			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
> @@ -4800,7 +4805,7 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
>   	child_lruvec = get_lruvec(memcg, nid);
>   	parent_lruvec = get_lruvec(parent, nid);
>   
> -	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
> +	for (zid = 0; zid < MAX_NR_ZONES; zid++)
>   		for (type = 0; type < ANON_AND_FILE; type++)
>   			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);

This version works for me, and it's indeed simpler.

The commit message needs a corresponding update — for instance, it would
be good to explain why the !nr_pages check is placed after
list_splice_tail_init()?

With that:

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

> 
> 


