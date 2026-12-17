Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FCF7606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gsNinZNA
Received: by kanga.kvack.org (Postfix)
	id 40EB06B061E; Thu, 17 Dec 2026 15:27:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3BFFE6B061F; Thu, 17 Dec 2026 15:27:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2892D6B0620; Thu, 17 Dec 2026 15:27:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A97766B061E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:27:18 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2DA3B8036C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:27:18 +0000 (UTC)
X-FDA: 85554609756.11.1D53EB2
Received: from mta0.migadu.com (out-130.mta0.migadu.com [91.218.175.130])
	by imf10.hostedemail.com (Postfix) with ESMTP id B8A22C0015
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:27:15 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gsNinZNA;
	spf=pass (imf10.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.130 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797539236;
	b=LSwLT/V9tS0z3YyVXHUYJyn7dlAP+nYKilrjgIET7asyAPFz6mbm0BDM5uujQXFY0lUzoX
	UoAwAurRmH51MOZtNSoBZE7FChdBWk+IL6KIrGgwWCV+ezHnGxcX4xk81HlYdqYbUtxgDJ
	KfVI9BBVp1Wj+j5kz4yuxhLqrb7x5KA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797539236;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z2G920nmuBvb8R4i25ZF0FyqLhAAVq5vojYKQaoH2wg=;
	b=jqF171zsz++5GvwilxmVWrm0L6Qo30BkB7TN7kNdpuyybZcf+SK5srcT+QsHH+j2jZ3nyA
	Kf+Z+uwpiWn49E+WhaQqONp3lhy7oxw7TruidRFN8YPmhrfM4kefpGPFx8vqw57+n48bWh
	ed+ORPn49gnjBn8brvO+RjM6fWll8EA=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gsNinZNA;
	spf=pass (imf10.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.130 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=H1RFVmsMbz0oR1Zv0LC2VNnb7u5LLoaK408iKrl0DQM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797539234; v=1; x=1798144034;
 b=gsNinZNADhuj290LvuKM4o8K+UVrMpH8TbhWASc6U20wNayW4/TrgwHBFPaCCP6SZi7piieA
 MMvS5KDBRwhKbOjPPnUH4m0DaSR/nXJyd6ofFamYFlzO2XnyDN4c3sl+xUQPbkUSAbOJCrecS3K
 Vd6Spnr0xE6JV2XPsg/gvZRM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 52b5d3eacf65a38d;
	Thu, 17 Dec 2026 20:27:13 +0000
X-Mizu-Trace-ID: 52b5d3eacf65a38d
X-Migadu-Flow: FLOW_OUT
Message-ID: <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev>
Date: Thu, 17 Dec 2026 20:27:13 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is
 enabled
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org,
 kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 alex@ghiti.fr, hannes@cmpxchg.org, chengming.zhou@linux.dev,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: knhhorfo3axuar5piim88zj79gprkks4
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: B8A22C0015
X-Rspamd-Server: rspam01
X-HE-Tag: 1797539235-351029
X-HE-Meta: U2FsdGVkX1+QRGyarqx/ry8ZL6siyqsxRrfvs3Tvg+hgM/TWgSVdUrYSSlZA6x0SF5nwCO03nuBoImxRtqz+rIWrPFdXpG1mgFKC/fbRwJfkSaYrLIBQdra75CKOekE8ck7cJ0F95cORX0FIOhoKYRW3QnAGaTePtuwV7Zf7DoZhoHw1lZJsBTtgygAcQ41YqYkmmLLX4WoYgvrX4Nl+NOvLUDklVEyucXB5ayiOx434ozimlSrUuEjyP5x81fauSWzB+YGhHtrlj/5vXP02IM10WMeeHRHi6w+4LYxuTrdCVyAySzDNltecZ5i9zyUdzZYD3WDSblg5mm3xhPA0h1XcuZ+dp5rs+/Q1ogNyt6uQu/5Lpw+JEbumVEV9uFGrP9T6aL29rUx76qZnDUs0NDlB+PyPYdG/apiKiOKcDRk9mc7+Y9DnWNG0L83xj0RuwFGXvxEDvvZw65QSEAADFiWNpn7aGPrXETwT/8YGQq9XCyh2MQYrAPHyP4uPt1qz1ar5G6QdeHpfekEPrbF/hTOGnsOtMZGAn/f24WfCn04I0qUpMhfM6b9tFOW3Cpnd1X/Z+0Vh5DpquChrzB5uWfoAT5vremGWF/Tq+8S31POtm8LGFwdcadjP89KGz08INqD1BpjETVtCXTBMD/ocEe1kdNyNlb2y26OetZQXUTDCWTwsjcBNebPzDPWyFtABkwnPLEmslaOKAAgbo7MwSWUHSkaoarqEqGU4mYehaWBTCpLpkX73M8ULaAulqr/2hqSXVr1S7aYMlpdqs74bhEio5/tGwV9P14TNi/ipxq70Fh87LpQdMULvox4si8hJg1KFfCVmfFtKCdD0eM2y2dx0rDSpGo3AKImgO9Wz8HtUzjHm44am8Jtxv4eG+JsDkqZEhlAY9X6l0noDk/FLy6GgtrkO3MxbH4U4sYQsmDVasA613WMMD+Oom7x01eJmY0vZngdPOWZuUMCmF39
 keY0Dzl1
 tz6JNd4qQI7f/L0BB1t33y1KbJKdAvXIELiq49SCtoAuOYgR+Wk2Kw57OXS1wQHkDhSmBjdajrwL0vZhrofH+GsSas2odopTEhZr9bbf8SA/jQ4fhfVML37tyhZoSlVSiZxPccjgoMUQe2I5DiFsnySxTRHHaQMfxbdauhZ/BRjqihYg0RZt38nc2pF/7XxuuBe/PRecfGl6NgwV5rZ6+0VCAminDOv0lLidGVm/U9CP4uwXL4zW55jt8t9VSj52UP3/zqbGbixdue9iht+9oZIVg940OIAIg4tlZuOEJlz8izL9B6t0I5UJeOO0dzCjGeu210G5RhkPGG0LZRMt2qYWGTr/59OPfTlg1NmHhqkMDYgB1S7UoTeYxzaruUV0+i4gV1oBBhSRllX2J9Mx4eVfnbuf6/FeIG7P8jJOyqGyQwMrB2wQdLJrJpsx/hvMWlZKDsQJnP9xnJs4V2V+NaCm8sqMCSxcbBldsNy1aemAxpeUXkgVvQfKQYHea6vhnPf6HeD+4hF7OyAURTyUp1vXI5gzObjft58FoCE53rO7L/OcwilhbGq+FRg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 17/12/2026 07:50, Yosry Ahmed wrote:
> On Thu, Dec 17, 2026 at 6:15 AM Usama Arif <usama.arif@linux.dev> wrote:
>>
>> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
>> synchronous devices") made the allocator take free clusters before
>> nonfull ones on non-synchronous devices, so that the slots of a reclaim
>> batch are contiguous and their writes can be merged.
>>
>> With zswap, swapout normally doesn't write to the device, so there is
>> nothing to merge. But slots still pin metadata: a cluster keeps its
>> swap and memcg tables until all of its slots are free, and the zswap
>> xarray needs a node for every 64-slot range with an entry. Preferring
>> free clusters spreads long-lived entries across the device, so the
>> metadata grows with the device size rather than with the amount of
>> swapped memory.
>>
>> On a Meta production host with a 256G swapfile behind zswap, replaying
>> two hours of swap slot allocations and frees with free-first populates
>> more than twice as many clusters as nonfull-first, ~180M of extra
>> metadata, and it is still taking fresh clusters at the end. Left
>> running, it would populate the whole swapfile, for 640M of swap and
>> memcg tables alone.
>>
>> Let's fill nonfull clusters first for folios that swapout is unlikely
>> to write to the device: zswap is enabled and either writeback is
>> disabled for the folio's cgroup, or the zswap pool isn't full, the zswap
>> shrinker is off, and memory.zswap.max isn't 0 for the cgroup or an
>> ancestor. Checking writeback alone would miss the host above, whose
>> workload has writeback enabled but writes nothing to the device. With
>> the shrinker on, most stored pages can end up written back to the slots
>> allocated at swapout, so keep free-first there. Everything else keeps
>> free-first too, including cgroups that swap to the device with
>> memory.zswap.max=0, and hibernation, which has no folio. Discard
>> devices keep spreading their writes. Pages that zswap rejects, or
>> writes back when a cgroup hits its memory.zswap.max limit, may merge
>> less well.
>>
>> This is best effort: the current cluster is shared by all folios
>> swapped out on that CPU, or on the device for rotational disks, so the
>> check only decides where the next cluster comes from.
>>
>> zswap's state and the cgroup settings can change at runtime, so
>> evaluate the policy once per allocation attempt. Otherwise, a change
>> between the two checks in cluster_alloc_swap_entry() could skip the
>> free list entirely.
>>
>> Suggested-by: Nhat Pham <nphamcs@gmail.com>
>> Signed-off-by: Usama Arif <usama.arif@linux.dev>
>> ---
>> v2 -> v3: https://lore.kernel.org/all/20261208214248.2212252-1-usama.arif@linux.dev/
>> - Rename mem_cgroup_zswap_max_is_zero() to mem_cgroup_zswap_enabled()
>>   and zswap_folio_skips_device() to folio_swap_to_device_likely(),
>>   inverting both (Yosry)
>> - Keep free-first while the zswap shrinker is enabled, since most stored
>>   pages may then be written back to the device (Alexandre)
>>
>> v1 -> v2: https://lore.kernel.org/all/20261207210723.703678-1-usama.arif@linux.dev/
>> - Keep free-first for folios that will likely be written to the device:
>>   cgroups with memory.zswap.max=0 and swapout while the zswap pool is
>>   full, unless the cgroup has writeback disabled (Nhat)
>> - Restore free-first for hibernation, which has no folio
>> - Drop Nhat's Reviewed-by, since the patch changed significantly
>> ---
>>  include/linux/memcontrol.h |  5 +++++
>>  include/linux/zswap.h      |  6 ++++++
>>  mm/memcontrol.c            | 21 +++++++++++++++++++++
>>  mm/swapfile.c              | 20 ++++++++++++++------
>>  mm/zswap.c                 | 30 ++++++++++++++++++++++++++++++
>>  5 files changed, 76 insertions(+), 6 deletions(-)
>>
>> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
>> index c683b1a15ae5a2..72b049473e7d70 100644
>> --- a/include/linux/memcontrol.h
>> +++ b/include/linux/memcontrol.h
>> @@ -1971,6 +1971,7 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
>>  void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
>>  void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
>>  bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
>> +bool mem_cgroup_zswap_enabled(const struct mem_cgroup *memcg);
>>  #else
>>  static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
>>  {
>> @@ -1989,6 +1990,10 @@ static inline bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *m
>>         /* if zswap is disabled, do not block pages going to the swapping device */
>>         return true;
>>  }
>> +static inline bool mem_cgroup_zswap_enabled(const struct mem_cgroup *memcg)
>> +{
>> +       return true;
>> +}
>>  #endif
>>
>>
>> diff --git a/include/linux/zswap.h b/include/linux/zswap.h
>> index 94746fb71bb65c..24a8c68946f64c 100644
>> --- a/include/linux/zswap.h
>> +++ b/include/linux/zswap.h
>> @@ -34,6 +34,7 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg);
>>  void zswap_lruvec_state_init(struct lruvec *lruvec);
>>  void zswap_folio_swapin(struct folio *folio);
>>  bool zswap_is_enabled(void);
>> +bool folio_swap_to_device_likely(const struct folio *folio);
>>  bool zswap_never_enabled(void);
>>  bool zswap_is_present(swp_entry_t entry, unsigned int nr);
>>  #else
>> @@ -69,6 +70,11 @@ static inline bool zswap_is_enabled(void)
>>         return false;
>>  }
>>
>> +static inline bool folio_swap_to_device_likely(const struct folio *folio)
>> +{
>> +       return true;
>> +}
>> +
>>  static inline bool zswap_never_enabled(void)
>>  {
>>         return true;
>> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
>> index b75a61ddeded58..63ed5ea7eb4c03 100644
>> --- a/mm/memcontrol.c
>> +++ b/mm/memcontrol.c
>> @@ -6462,6 +6462,27 @@ bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg)
>>         return true;
>>  }
>>
>> +/**
>> + * mem_cgroup_zswap_enabled - check whether memory.zswap.max allows zswap
>> + * @memcg: memcg to check, or NULL
>> + *
>> + * Unlike obj_cgroup_may_zswap(), this ignores current usage. It also doesn't
>> + * check whether zswap itself is enabled.
>> + *
>> + * Context: RCU or a reference must keep @memcg alive.
>> + * Return: false if memory.zswap.max is 0 for @memcg or one of its ancestors,
>> + * true otherwise.
>> + */
>> +bool mem_cgroup_zswap_enabled(const struct mem_cgroup *memcg)
>> +{
>> +       for (; memcg && !mem_cgroup_is_root(memcg);
>> +            memcg = parent_mem_cgroup(memcg))
>> +               if (!READ_ONCE(memcg->zswap_max))
>> +                       return false;
>> +
>> +       return true;
>> +}
>> +
>>  static u64 zswap_current_read(struct cgroup_subsys_state *css,
>>                               struct cftype *cft)
>>  {
>> diff --git a/mm/swapfile.c b/mm/swapfile.c
>> index d59fa82208620a..37a05fc58c7bfb 100644
>> --- a/mm/swapfile.c
>> +++ b/mm/swapfile.c
>> @@ -1025,12 +1025,18 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
>>  /*
>>   * Prefer a new cluster over a nonfull one if the device needs discard, to
>>   * spread out the writes, or if it is not synchronous, to keep the slots
>> - * of a swapout batch contiguous so that its writes can be merged.
>> + * of a swapout batch contiguous so that its writes can be merged. Folios
>> + * that zswap keeps off the device don't need that, so fill nonfull
>> + * clusters first for them to keep the swap metadata compact.
>>   */
>> -static bool swap_prefer_free_cluster(struct swap_info_struct *si)
>> +static bool swap_prefer_free_cluster(struct swap_info_struct *si,
>> +                                    struct folio *folio)
>>  {
>> -       return (si->flags & SWP_PAGE_DISCARD) ||
>> -              !(si->flags & SWP_SYNCHRONOUS_IO);
>> +       if (si->flags & SWP_PAGE_DISCARD)
>> +               return true;
>> +       if (si->flags & SWP_SYNCHRONOUS_IO)
>> +               return false;
>> +       return !folio || folio_swap_to_device_likely(folio);
>>  }
>>
>>  /* Try use a new cluster for current CPU and allocate from it. */
>> @@ -1174,6 +1180,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
>>         struct swap_cluster_info *ci;
>>         unsigned int order = likely(folio) ? folio_order(folio) : 0;
>>         unsigned int offset = SWAP_ENTRY_INVALID, found = SWAP_ENTRY_INVALID;
>> +       bool prefer_free;
>>
>>         /*
>>          * Swapfile is not block device so unable
>> @@ -1203,7 +1210,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
>>         }
>>
>>  new_cluster:
>> -       if (swap_prefer_free_cluster(si)) {
>> +       prefer_free = swap_prefer_free_cluster(si, folio);
>> +       if (prefer_free) {
>>                 found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
>>                 if (found)
>>                         goto done;
>> @@ -1215,7 +1223,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
>>                         goto done;
>>         }
>>
>> -       if (!swap_prefer_free_cluster(si)) {
>> +       if (!prefer_free) {
>>                 found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
>>                 if (found)
>>                         goto done;
>> diff --git a/mm/zswap.c b/mm/zswap.c
>> index 6a66b898ab4706..1159f364887506 100644
>> --- a/mm/zswap.c
>> +++ b/mm/zswap.c
>> @@ -129,6 +129,36 @@ bool zswap_is_enabled(void)
>>         return zswap_enabled;
>>  }
>>
>> +/**
>> + * folio_swap_to_device_likely - check if a folio likely goes to the swap device
>> + * @folio: folio about to be swapped out
>> + *
>> + * This is a hint: zswap_store() can still store or reject the folio for
>> + * other reasons.
>> + *
>> + * Context: @folio must be locked. Does not sleep.
>> + * Return: true if zswap is disabled, or if writeback is enabled for the
>> + * folio's cgroup and the zswap pool is full, the zswap shrinker is enabled,
>> + * or memory.zswap.max is 0 for the cgroup or an ancestor.
>> + */
>> +bool folio_swap_to_device_likely(const struct folio *folio)
>> +{
>> +       struct mem_cgroup *memcg;
>> +       bool ret;
>> +
>> +       if (!zswap_enabled)
>> +               return true;
>> +
>> +       rcu_read_lock();
>> +       memcg = folio_memcg(folio);
>> +       ret = (READ_ONCE(zswap_pool_reached_full) ||
>> +              READ_ONCE(zswap_shrinker_enabled) ||
> 
> Both of these can be checked before holding the RCU lock, and we can
> use guard(rcu)() to avoid the temp variable.

Thanks! will do in next revision, the two flags will go in a local variable
so they are read before the lock.

> 
> But why are we checking zswap_shrinker_enabled? The zswap shrinker
> won't writeback folios in a memcg with writeback enabled, so why not
> just mem_cgroup_zswap_writeback_enabled()?
> 
> If the idea is that writeback being enabled on its own is not enough
> to make writeback likely, then we would want to check
> zswap_shrinker_enabled && mem_cgroup_zswap_writeback_enabled(), but I
> am not sure what's the intention here.


It's the second. memory.zswap.writeback defaults to 1, so checking it
alone would keep free-first almost everywhere, including on the host
in the commit message, whose workload has writeback enabled but runs
with the zswap shrinker disabled, and writes nothing to the device.

The expression already is mem_cgroup_zswap_writeback_enabled() && (a
way for the folio to reach the device): the shrinker writes it back,
or zswap_store() rejects it because the pool is full or
memory.zswap.max is 0. The shrinker part comes from Alexandre's
numbers [1]: with the shrinker writing back most stored pages,
nonfull-first cost his mysql test 3% of throughput under iocost.

The way I wrote it hides that, so I'll check writeback first:

        shrinker_or_full = READ_ONCE(zswap_shrinker_enabled) ||
                           READ_ONCE(zswap_pool_reached_full);

        guard(rcu)();
        memcg = folio_memcg(folio);
        if (!mem_cgroup_zswap_writeback_enabled(memcg))
                return false;

        return shrinker_or_full || !mem_cgroup_zswap_enabled(memcg);

> 
> zswap_pool_reached_full is transient, unlike the rest of the items we
> check here. It could be a sign that zswap is heavily used, and even if
> it goes below the limit it may hit it again soon, but it's all very
> hand wavy tbh.
> 

It's transient, but while it's set zswap_store() rejects every folio
until usage drops to the accept threshold, so those folios go to the
device at swapout, and shrink_worker writes back stored entries at the
same time. The flag can stay set after usage drops, but only until the
next store rechecks it. In a VM with the pool always full, a cgroup
writing 192M to swap needed 244 write requests with free-first and
19,623 without this check. With a small pool that fills and drains,
the check removed a third to a half of the extra requests.

> I am generally not a big fan of this heuristic, but IIUC this is just
> temporary until vswap lands, so it's probably fine, as long as we come
> up with something reasonable and not too tailed for a specific
> situation.

Yes, it's meant to hold until vswap. Once that lands, we won't need
this. 

Until then, hosts that only use zswap regress memory usage as soon as
they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result in
increased memory usage of ~180M without this patch within 2 hours
of running one of Meta's big workloads.

[1] https://lore.kernel.org/all/CAEmasaXtmnpxcP8aWRfrYQ-L1oX=ubD=AbVDtKYCWRXCek-Y6A@mail.gmail.com/


> 
>> +              !mem_cgroup_zswap_enabled(memcg)) &&
>> +             mem_cgroup_zswap_writeback_enabled(memcg);
>> +       rcu_read_unlock();
>> +       return ret;
>> +}
>> +
>>  bool zswap_never_enabled(void)
>>  {
>>         return !static_branch_maybe(CONFIG_ZSWAP_DEFAULT_ON, &zswap_ever_enabled);
>> --
>> 2.53.1-Meta
>>


