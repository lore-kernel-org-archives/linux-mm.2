Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44583606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oVTWjF2e
Received: by kanga.kvack.org (Postfix)
	id 2CBDA6B05BE; Wed,  9 Dec 2026 06:35:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A4296B05BF; Wed,  9 Dec 2026 06:35:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1BAA56B05C0; Wed,  9 Dec 2026 06:35:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DE8C96B05BE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:35:46 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 443D3C03AF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:35:46 +0000 (UTC)
X-FDA: 85524239892.17.04D04E7
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	by imf19.hostedemail.com (Postfix) with ESMTP id 0DAAA1A0014
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:35:42 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=oVTWjF2e;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf19.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796816144;
	b=rntF2ad7hjQi5NiHToawVMW/VFxIImF90H5gBPGGgyvKKfXWZx1dYTZVZLbMOXBFqXTtS+
	A0Cm/q0HKt/3Qr/CYxJoWoRoBLd8ZIvqTtbtnMIZcfiQj7dUbJnSuwUhtFXLQk6mt+gU/8
	OipXoDLQqO6tck+bUlYkqh95FT3IKO8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796816144;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aF69w6kqk4RozJRAi/HE/WcDtmPrq2N18w3PdxWI8ek=;
	b=XDc/+5LlkOMcjQPHIj6qMlcsPTQCwfhxK/r19DhNjbVvjhIvz4WSumKW6AOhxGjf/XRiXN
	MG94UgYp0iO8qyfptcKjDtKWo1K3D83fYa8JMKS/jZcJmlBJOnm6FDJQzVsy6AvN88lRbD
	0yVzCSm6EC/wSSwEdw1FR5rEsAIJqCM=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=oVTWjF2e;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf19.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796816137; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=aF69w6kqk4RozJRAi/HE/WcDtmPrq2N18w3PdxWI8ek=;
	b=oVTWjF2e+Km6vYcVE/2OpwiGn8fTpqM+BHpGAgHYEQw5/+BUu7ptzjx5zBLXmZWSkZBLybG+QW9ASCR+gkGnHc6vVa0f2eSKBxZJG8dh/kkMy2B2pzMbqBDhIKXrMoj+pvucga/dH/HScIzCqCRr8CHwQ5gvQeH8aZ8MG7LZ1zM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=ying.huang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XGtavAE_1796816135;
Received: from DESKTOP-5N7EMDA(mailfrom:ying.huang@linux.alibaba.com fp:SMTPD_---0XGtavAE_1796816135 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 19:35:36 +0800
From: "Huang, Ying" <ying.huang@linux.alibaba.com>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: sashiko-reviews@lists.linux.dev,  Johannes Weiner <hannes@cmpxchg.org>,
  Dave Hansen <dave.hansen@linux.intel.com>,  Andrew Morton
 <akpm@linux-foundation.org>,  Michal Hocko <mhocko@kernel.org>,  Shakeel
 Butt <shakeel.butt@linux.dev>,  Qi Zheng <qi.zheng@linux.dev>,  David
 Hildenbrand <david@kernel.org>,  Gregory Price <gourry@gourry.net>,  Zi
 Yan <ziy@nvidia.com>,  Rakie Kim <rakie.kim@sk.com>,  Kairui Song
 <kasong@tencent.com>,  Barry Song <baohua@kernel.org>,  Axel Rasmussen
 <axelrasmussen@google.com>,  Yuanchu Xie <yuanchu@google.com>,  Wei Xu
 <weixugc@google.com>,  Baoquan He <baoquan.he@linux.dev>,  Baolin Wang
 <baolin.wang@linux.alibaba.com>,  linux-mm@kvack.org,
  kernel-team@meta.com
Subject: Re: [PATCH v2] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
In-Reply-To: <20261208111848.3155944-3-joshua.hahnjy@gmail.com> (Joshua Hahn's
	message of "Tue, 8 Dec 2026 03:47:34 -0800")
References: <20261207085435.4189472-1-joshua.hahnjy@gmail.com>
	<sashiko-outbox-256026@kernel.org>
	<20261208111848.3155944-3-joshua.hahnjy@gmail.com>
Date: Wed, 09 Dec 2026 19:35:35 +0800
Message-ID: <87se067kl4.fsf@DESKTOP-5N7EMDA>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ascii
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 5xne3dw1cezikqou74h5nj88fw7momkj
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 0DAAA1A0014
X-HE-Tag: 1796816142-645765
X-HE-Meta: U2FsdGVkX1/41Zgcj3g8XKzQB8Risgu2qoPd3t2UjatHZsN8exoCC6mGdWT0IxWAG54R0Fqf+Gzp/Nraj/6/aYlEsl91nZG6xZWH9xH59rnie1UBPRPKDqCsTL/404gMlTmHgMyb7yEJaMSCiWGW9N6hE064EH6R9YSFwVyAjYS5QLuY3Lv1jBi/VFG5zQB/WgoR6ugeIwyV9pEp5mLwiFnbmU7gqDjG+6iy52/a1nknvpgZ4kkoqEwCAdkcH/RRrSaPzWgPAtKMsGz7c8QLvwuApTQXClLh6d42ius2hZ7mXQNPpEqkLceZR32uOjPiPoYY0vblzWUHD6q7YLUqclL9fH/kNHSDJo17WGMw85EDf7n22dSg1OXtaVQHwT8O8CE+1zbKItuz8fxydBMGpUPC099HKjtT7WmnwHmonGvPas3Fcz++Yt5Lr2GxhiLIMFfs6CoQ6jYn/YKoSO6X3uLyrzHu026PzlwwplkzPTzYLck/3tCD2pZGSS7jUjgytG1kb5YQyN8hkXRZ1oSkmpWWNiHqS10ovA5NdUWzRttwC4DaRrpa1b8J/JGodObisCWKVTrNdMVqKNI0BDRdNIxSh+DPFi4tqFfBnoexOCIMJOPxtFrT0KI2kQCyNi3c/CeNcljeaDSshAFVqx0G9D2EcVH8HjejMK5RTVXX+w8jd+GVG92C/yICFhtrHfiO2Oqx809DmP5jJooBI3XqB+c6gP0/H1SYrAFNRxyhz7chzRC/kVXNecKBgdW8bZTktcJH3yTV46oHoKkreIVg4kKYZjdxY88jMszMhoTldSSsbeg7yVKA5y9rYV9tnS+G5a4JFsUn1kJCUZ3/Bkjf+7QVfIuxj80ly7GUTedYPNP3Cgf7yujrx38T4BvwHT2gLKOpdo9fBpWD9C6fooULVAaoKO33D57nvrN14Ju7RBHbiBeYoikQPUdIcy2hCbJohal0GzAF9oFUk9KK1dv
 SBvwy4gS
 ShmRCV50BU/bHiOg75M6npsJcMS7NKcNXVGI1hriYtQjv/ScG3FUL+owGJV+R6QVL7I7uFlwMLaH1mHVCDvxxwihf9Q+U2N4BwA5UBxSyR1/wjoe33DJjEUhSANlc7DO4lMfUv3VkfxZgoY5euCXVIybca0zWRfA1d47b+j9tl5tlZZeuTlpyPvKFBVRuU3cWXaVmK9xFfhJFt+JCNHOBKLu58BqJ7sfgywTNUsf6pifJtLIxEwlS5zItdiQY5EGEQ7TTfxgX25DNckccRprHLpPmaMYtG9726D3phDbKhlin0ledK7glkr/FFqckjyAcXJ/9/8SoAJ9CAKn8m+50ZWREBm5mKMrSWwbf7cStbBQO48xVWZhx9C7q+t7hQ3Fz1/A3Eva+do7a2/xSapP/h/kksX/7yTpKWe1c+o/G1FS+NVxIryekSnCXBfvEdJQgdzI1AvuoRlgMh2DVcYqCBravwardpTgVEPaXjNOHFoJg1wNZ+P4QZkfA6Kn/rpICtm/evdPzgIJy08MWcqOn8U1PsnmeKr5K7smx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Joshua Hahn <joshua.hahnjy@gmail.com> writes:

> On Tue, Dec 08, 2026 at 08:54:48AM +0000, sashiko-bot@kernel.org wrote:
>> > v2 --> v1:
>> > ==========
>> > - Use a new iterator to check the limit against WMARK_PROMO + step,
>> >   rather than using pgdat_free_space_enough directly. Thank you
>> >   Ying for the suggestion!
>> > - Factored out the check into "prefer_swap_to_demotion()" to make it
>> >   easier to read.
>> 
>> [Severity: Low]
>> This isn't a bug, but the patch revision changelog ("v2 --> v1:") is in
>> the commit message body rather than below the "---" separator, so git am
>> will keep it (and the reference to the non-existent
>> pgdat_free_space_enough) in the permanent commit history.
>
> :p That's a mistake on my part. Forgot this wasn't a cover letter.
>
>> > +				    struct mem_cgroup *memcg)
>> > +{
>> > +	struct zone *zone;
>> > +	int z;
>> > +
>> > +	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
>> > +		return false;
>> > +	if (mem_cgroup_get_nr_swap_pages(memcg) <= 0)
>> > +		return false;
>> > +
>> > +	for_each_managed_zone_pgdat(zone, pgdat, z, ZONE_MOVABLE) {
>> > +		unsigned long promo = promo_wmark_pages(zone);
>> > +		unsigned long mark = promo + (promo - high_wmark_pages(zone));
>> > +
>> > +		if (zone_watermark_ok(zone, 0, mark, ZONE_MOVABLE, 0))
>> > +			return true;
>> > +	}
>> 
>> [Severity: Low]
>> Can the lockless watermark subtraction underflow here?
>> 
>> promo_wmark_pages() and high_wmark_pages() read zone->_watermark[] and
>> zone->watermark_boost without zone->lock or READ_ONCE(), while
>> __setup_per_zone_wmarks() updates WMARK_HIGH before WMARK_PROMO:
>> 
>> CPU0                                CPU1
>> prefer_swap_to_demotion()           __setup_per_zone_wmarks()
>>   promo = promo_wmark_pages(zone)
>>                                       zone->_watermark[WMARK_HIGH] = ...
>>                                       zone->_watermark[WMARK_PROMO] = ...
>>   high = high_wmark_pages(zone)
>>   mark = promo + (promo - high)       <-- unsigned underflow
>>   zone_watermark_ok(..., mark, ...)   <-- negative min, returns true
>> 
>> If watermarks are raised (e.g. via vm.watermark_scale_factor) so the new
>> WMARK_HIGH exceeds twice the old WMARK_PROMO, mark wraps past LONG_MAX.
>> __zone_watermark_ok() assigns mark to a signed long min, so the check
>> passes even with zero free pages and forces swap on an exhausted zone.
>> 
>> Separately, if balance_pgdat() decrements zone->watermark_boost between
>> the two helper calls, the boost is double-counted in mark.  Reading
>> _watermark[WMARK_PROMO], _watermark[WMARK_HIGH], and watermark_boost once
>> with READ_ONCE() and clamping the step at zero avoids both races.
>
> Ah yeah, I guess that can happen. Shouldn't be too hard to fix:
> unsigned long promo = promo_wmark_pages(zone);
> unsigned long high = high_wmark_pages(zone);
> unsigned long mark = promo + (promo > high ? promo - high : 0);
>
>> > @@ -250,6 +279,9 @@ static bool can_demote(int nid, struct scan_control *sc,
>> >  	if (nodes_empty(allowed_mask))
>> >  		return false;
>> >  
>> > +	if (prefer_swap_to_demotion(pgdat, sc, memcg))
>> > +		return false;
>> 
>> [Severity: Medium]
>> Can disabling demotion here reintroduce cross-tier LRU aging inversion
>> when the memcg already holds colder pages on lower-tier nodes?
>> 
>> prefer_swap_to_demotion() checks only the top-tier node's free watermarks
>> and the memcg's swap availability, without checking whether the memcg has
>> reclaimable pages on lower-tier nodes in allowed_mask.
>
> Yeah, this is on purpose. I mean, say there are reclaimable pages on
> the lower tier. This still doesn't change the fact that pages that
> should just get swapped out are spending extra time in the lower tier
> before getting swapped out. Also, for the case that I'm describing in
> this patch, the pages in the lower tier are only there because we are
> trying to manage a cross-node LRU when the entirety of the in-use memory
> fits in toptier.
>
>> When proactive reclaim or earlier kswapd pressure has already demoted
>> cold pages and top-tier DRAM later rises above WMARK_PROMO plus one step,
>> try_to_free_mem_cgroup_pages() still scans the local top-tier node first
>> and directly swaps out or evicts warmer top-tier folios.
>
> Yes, I think scanning toptier first is indeed a gap for this scenario.
> I do think that work to improve that (i.e. reverse that) is a good
> orthogonal effort.

Yes.  I think reversing node scanning order in shrink_zones() can help
when memory usage > DRAM and < DRAM + CXL, or right at the margin.  I
thought about it while reviewing your V1.  It surprised me that Sashiko
suggested that too!

> As for what matters here, I agree that swapping out from toptier before
> lower tier is generally not good, but I think the tradeoff we're making
> here is OK. When there's no memory pressure on the node and the workload
> fits, there's no need to push memory out and we would prefer to swap out
> from toptier. 
>
> I think it's also important to think about why there would be pages in
> the lower tier in this case. They are there either because of:
> 1. proactive reclaim pushing them out
> 2. previous pressure that left pages there, and they haven't been
>    promoted yet
>
> In either case, if the workload does fit in toptier, the hot ones
> should get promoted over time. The cold ones still get reclaimed when
> the lower tier is scanned, and limit reclaim stops adding new ones, so
> the inversion is limited to a leftover set that shrinks over time.
> Without this patch, demotion keeps going for as long as the memcg sits
> at its limit, and churns against promotion with tiering mode on.
>
>> Once top-tier reclaim reaches sc->nr_reclaimed >= sc->nr_to_reclaim,
>> shrink_node_memcgs() (and try_to_shrink_lruvec() under MGLRU) exits the
>> lower-tier walk early, leaving colder pages on the lower tier while
>> warmer pages are swapped out or evicted.
>
> For classic LRU, shrink_lruvec() counts reclaimed pages per lruvec, so
> the lower tier still ends up getting its share. But yeah, for MGLRU
> it does seem like the lower-tier scan is stopped after one batch. I'll
> add a sentence to the changelog in v3 (this time placed correctly :p)
> so this is more explicit.

---
Best Regards,
Huang, Ying

