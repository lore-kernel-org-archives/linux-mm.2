Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C771606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 05:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FBcrh8wV
Received: by kanga.kvack.org (Postfix)
	id 5D4406B05BD; Fri, 11 Dec 2026 00:31:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5AAC26B05BF; Fri, 11 Dec 2026 00:31:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E8986B05C0; Fri, 11 Dec 2026 00:31:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C45AF6B05BD
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:31:45 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 51E96A09BC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:31:45 +0000 (UTC)
X-FDA: 85530580170.25.796BD88
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	by imf26.hostedemail.com (Postfix) with ESMTP id 1DB51140003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:31:39 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=FBcrh8wV;
	spf=pass (imf26.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.113 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796967103;
	b=lhxU3xCHNxVKSt6G5rmz1tziCG6XphshDf89dIF8VO0laaQ/WZ2q0MkcCcT1FNqHUhTDfD
	owcP1WRj23VVN23/EPJdLRAXutCXFXc0y1Cn2MwmSBKaIwGDTC9gKx6+6B2RME2SUwkR3A
	rAzBz8aN1QaH+TWV6K1Q0oOJ4DdjEvs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796967103;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+XJKBHhffkAfMqZpOB3s/wokSkTG7UhoQwEpLZ3wEhI=;
	b=fsYsYF6/8zeKakXat6zfXCS/nNrl83CdTueTv3a41uzvIYhwJHiXsfbkc4xsoFi3x7noIH
	gfVy9mrkccs+SuqbqN48Y3eVo8KWgVPiNe82CtieKSJFC4MQyHjDCcXtQNW12bfjr/xPk3
	SlvdRfBryylbawy9U/0SKtOMRz8frII=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=FBcrh8wV;
	spf=pass (imf26.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.113 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796967095; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=+XJKBHhffkAfMqZpOB3s/wokSkTG7UhoQwEpLZ3wEhI=;
	b=FBcrh8wV4KFHrt7+wNZSf0zTl6rX735ONBya0zQE8RCkoDthSmqokTAnHEkyq6cYsKEiWqhxxIKzhzYpWDnYgLd3bh5H6fuXK9Y2ab362iA+usor1MIwOZLJaoQjtErQtf03r+IYlpl2oDHOhHhIzeCTv2qW53TRrZsX2lv7yYY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=ying.huang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XGyW83._1796967092;
Received: from DESKTOP-5N7EMDA(mailfrom:ying.huang@linux.alibaba.com fp:SMTPD_---0XGyW83._1796967092 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 13:31:33 +0800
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
In-Reply-To: <20261210133942.3155944-14-joshua.hahnjy@gmail.com> (Joshua
	Hahn's message of "Thu, 10 Dec 2026 06:32:48 -0800")
References: <20261207085435.4189472-1-joshua.hahnjy@gmail.com>
	<sashiko-outbox-256026@kernel.org>
	<20261208111848.3155944-3-joshua.hahnjy@gmail.com>
	<87se067kl4.fsf@DESKTOP-5N7EMDA>
	<20261210133942.3155944-14-joshua.hahnjy@gmail.com>
Date: Fri, 11 Dec 2026 13:31:32 +0800
Message-ID: <87bj6s5qob.fsf@DESKTOP-5N7EMDA>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ascii
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 1DB51140003
X-Rspam-User:
X-Stat-Signature: c3wjoxr19q9qbngxiw6fd6cm8ihwknst
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796967099-135911
X-HE-Meta: U2FsdGVkX1/rbvZLakVHbJIZyKkdMP2tZ5eGYFp74uH9jLMudTfEgTmYw8AW1XcTi3p9wLxrR/qNXlJuaOLTiSxmEr6GpoX1lsJozwz4L8Fo6n/J/tJHT8NIGogEMA8633My+fAVvabkzE4cEKDmc3+5CxfYRu0IGQHUzZ1zEBM7NXzCmOPSWtA/alwZIpfryFHZW6mxKNjvRXhMUrXBATdaHw3cFazL3TpV17lmlL9SZiGMJ2KzbG4rIRlrEZ1M0qp6ucJ8BD/piWJXbxeYk+4PwCW86VdCmaTnvbBm0JHxfn9URci5bdGkVbaPuIigLUddHcpexb6rFmLeJTCKUahjbGqBIP0g1m0VVeSFGfroMsCo8vAZk6f9TTJtAAJ17IuWYSTo+epWHg9RxMb+VNC6DsX9yuSPvDr+MJ4I8tBEFvJpxhGgKUQtJyQ9W4PL6ViQKZg0Znv7lW5KMXqCiziUqyprma9pwIiew1a43A9koU6YPDX1M7O1rMEQKovxmumo2Hc4hx+4Qy0atSal6+zcPZLvhG5c12gqYrBLEpwcHzQEtkAmvBtEMzuSF/r7jSgX+ZqM1I96scb2ZbilgFyRipcZWkfUf9vmo5M3bQJ05SC11wvkj8QPQT28hOuaTO+DS06aPZSBs2YEGQjM8QcnDQs8lNR+/9MJ7Zvxxm+cRvYdKULhb+DWDYVxBu3AikOR0V+Dj8QSlIhDyYN2YOHjSKgNlv62CCi7CNZk4NWoHjyPwK0ASR6GcY1hNBtNUvZPLTGax2V7vgf5NavIcNWOosX/8MXRijVjzQNJVg0l/FE4vN4TLq/0+pRGii93qWXFtyaz1EHR7kDQlxEznC1t0VFOzv0xaUKwsu9aKeOx9r49alrKrabBggYJVfqV+sN1ZuPjsIzFy23syMq6bn9s0NmJKFegXw6ZaynDcDfQlyikPGAsABhrm5wHoh2O3X1kC25Ju44t8sDthaI
 dVpOzoEU
 4IFvaaIPnNjy8HDRuaFGuXu9/ST0VYfH11QQFh/sWzNMlC0+oJfO+OGuHe+9thCw/AJOwJ4pF8FY007qbm30R4RfrSc0NLvyPFW7VSWNmILgOSXrqBPi1ujw8fPQ5HCe0HEYMo+CrOShZiu+UnXBVJwzBb6FZLiJK9W6lfRSnxrN2w8/JY2cXg6n53xRpIT4wcgIF8zNha4ZQjscI+yV2srzDz5KTNr0RxxOcPw9ghaj2ywT3kTYxBXl8kxeDavZPs9q3pMK9tTbv+57rIdP5n+Y8pd3lZ0b1QpbHP46PCN/F/2XpaHadcLTzjuMtkX1mEMQNUtoncgW2tB3FxKatqlzP+wmHoXNdZS/KagrwZ5QGeKjwO/pzWWeKwv59zyFkEycvn+B+cOyt5Cmmkr+Xnib8ZL4rdfVXzQTjA7vWI6pL4h1CeCpEfcRqvbdwonOLOAhkaUMIO+Ox45MJnnRMLctKysis3eBKcgaEqoEw57Pjx343aZP8Hcylq+/jn7TJocXoS/O/hBQDXvpTXDmFrBXgWRJIH10Nmv95
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Joshua Hahn <joshua.hahnjy@gmail.com> writes:

> On Wed, Dec 09, 2026 at 07:35:35PM +0800, Huang, Ying wrote:
>> Joshua Hahn <joshua.hahnjy@gmail.com> writes:
>> 
>> > On Tue, Dec 08, 2026 at 08:54:48AM +0000, sashiko-bot@kernel.org wrote:
>> >> > v2 --> v1:
>> >> > ==========
>> >> > - Use a new iterator to check the limit against WMARK_PROMO + step,
>> >> >   rather than using pgdat_free_space_enough directly. Thank you
>> >> >   Ying for the suggestion!
>> >> > - Factored out the check into "prefer_swap_to_demotion()" to make it
>> >> >   easier to read.
>> >> 
>> >> [Severity: Low]
>> >> This isn't a bug, but the patch revision changelog ("v2 --> v1:") is in
>> >> the commit message body rather than below the "---" separator, so git am
>> >> will keep it (and the reference to the non-existent
>> >> pgdat_free_space_enough) in the permanent commit history.
>> >
>> > :p That's a mistake on my part. Forgot this wasn't a cover letter.
>> >
>> >> > +				    struct mem_cgroup *memcg)
>> >> > +{
>> >> > +	struct zone *zone;
>> >> > +	int z;
>> >> > +
>> >> > +	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
>> >> > +		return false;
>> >> > +	if (mem_cgroup_get_nr_swap_pages(memcg) <= 0)
>> >> > +		return false;
>> >> > +
>> >> > +	for_each_managed_zone_pgdat(zone, pgdat, z, ZONE_MOVABLE) {
>> >> > +		unsigned long promo = promo_wmark_pages(zone);
>> >> > +		unsigned long mark = promo + (promo - high_wmark_pages(zone));
>> >> > +
>> >> > +		if (zone_watermark_ok(zone, 0, mark, ZONE_MOVABLE, 0))
>> >> > +			return true;
>> >> > +	}
>> >> 
>> >> [Severity: Low]
>> >> Can the lockless watermark subtraction underflow here?
>> >> 
>> >> promo_wmark_pages() and high_wmark_pages() read zone->_watermark[] and
>> >> zone->watermark_boost without zone->lock or READ_ONCE(), while
>> >> __setup_per_zone_wmarks() updates WMARK_HIGH before WMARK_PROMO:
>> >> 
>> >> CPU0                                CPU1
>> >> prefer_swap_to_demotion()           __setup_per_zone_wmarks()
>> >>   promo = promo_wmark_pages(zone)
>> >>                                       zone->_watermark[WMARK_HIGH] = ...
>> >>                                       zone->_watermark[WMARK_PROMO] = ...
>> >>   high = high_wmark_pages(zone)
>> >>   mark = promo + (promo - high)       <-- unsigned underflow
>> >>   zone_watermark_ok(..., mark, ...)   <-- negative min, returns true
>> >> 
>> >> If watermarks are raised (e.g. via vm.watermark_scale_factor) so the new
>> >> WMARK_HIGH exceeds twice the old WMARK_PROMO, mark wraps past LONG_MAX.
>> >> __zone_watermark_ok() assigns mark to a signed long min, so the check
>> >> passes even with zero free pages and forces swap on an exhausted zone.
>> >> 
>> >> Separately, if balance_pgdat() decrements zone->watermark_boost between
>> >> the two helper calls, the boost is double-counted in mark.  Reading
>> >> _watermark[WMARK_PROMO], _watermark[WMARK_HIGH], and watermark_boost once
>> >> with READ_ONCE() and clamping the step at zero avoids both races.
>> >
>> > Ah yeah, I guess that can happen. Shouldn't be too hard to fix:
>> > unsigned long promo = promo_wmark_pages(zone);
>> > unsigned long high = high_wmark_pages(zone);
>> > unsigned long mark = promo + (promo > high ? promo - high : 0);
>> >
>> >> > @@ -250,6 +279,9 @@ static bool can_demote(int nid, struct scan_control *sc,
>> >> >  	if (nodes_empty(allowed_mask))
>> >> >  		return false;
>> >> >  
>> >> > +	if (prefer_swap_to_demotion(pgdat, sc, memcg))
>> >> > +		return false;
>> >> 
>> >> [Severity: Medium]
>> >> Can disabling demotion here reintroduce cross-tier LRU aging inversion
>> >> when the memcg already holds colder pages on lower-tier nodes?
>> >> 
>> >> prefer_swap_to_demotion() checks only the top-tier node's free watermarks
>> >> and the memcg's swap availability, without checking whether the memcg has
>> >> reclaimable pages on lower-tier nodes in allowed_mask.
>> >
>> > Yeah, this is on purpose. I mean, say there are reclaimable pages on
>> > the lower tier. This still doesn't change the fact that pages that
>> > should just get swapped out are spending extra time in the lower tier
>> > before getting swapped out. Also, for the case that I'm describing in
>> > this patch, the pages in the lower tier are only there because we are
>> > trying to manage a cross-node LRU when the entirety of the in-use memory
>> > fits in toptier.
>> >
>> >> When proactive reclaim or earlier kswapd pressure has already demoted
>> >> cold pages and top-tier DRAM later rises above WMARK_PROMO plus one step,
>> >> try_to_free_mem_cgroup_pages() still scans the local top-tier node first
>> >> and directly swaps out or evicts warmer top-tier folios.
>> >
>> > Yes, I think scanning toptier first is indeed a gap for this scenario.
>> > I do think that work to improve that (i.e. reverse that) is a good
>> > orthogonal effort.
>> 
>> Yes.  I think reversing node scanning order in shrink_zones() can help
>> when memory usage > DRAM and < DRAM + CXL, or right at the margin.  I
>> thought about it while reviewing your V1.  It surprised me that Sashiko
>> suggested that too!
>
> Hi Ying!
>
> Yeah, Gregory and Johannes were discussing this and I think we all
> looked into it independently as well.
>
> From what I found, one thing that I found was that memcg reclaim does
> its best to pressure each node equally when the memcg needs to free up
> space. This makes sense if each node should be treated equally, but once
> we introduce tiers, I think maybe we need to revisit this.
>
> The reason this matters for reversing the node scanning order in
> shrink_zones() is because I think that alone doesn't really do much.
> As I understand it, what we want is:
> 1. Try to reclaim all the requested nodes from the lowest tier
> 2. Reclaim remaining pages from the next highest tier
> 3. Until we reach the toptier, and then we try again from the lowest
>    tier again
>
> But instead what happens is when we get a request to free nr_pages,
> we try to free the same number of pages from each node since we
> ping-pong back and forth between the nodes up to 12 times.
>
> 1. Reclaim N pages from node 0, and N pages from node 1
> 2. Increase the value of N
> 3. Go back to 1, up to 12 times.
>
> If we simply just change the node scanning order, we would just switch
> the order in step 1:
> 1. Reclaim N pages from node 1, and then N pages from node 0
>
> But it doesn't fundamentally change the fact that we're still trying to
> free the same number of pages from both nodes.

IIUC, **reclaim** N pages from node 1, and then **demote** N pages from
node 0.

We need to consider direct reclaim too, IIUC, which needs free space in
node 0.

> I think what we need is kind of a rehaul of the semantics for memcg
> reclaim, that we should apply equal pressure to every node within a
> tier, but we should be iterating across tiers first.
>
> With that said I think that work could be orthogonal, it doesn't address
> the problem that we're seeing here in this patch, which is that we're
> wasting cycles demoting when all the memory fits within DRAM.
>
> After writing all of this I'm realizing that I'm speaking only for the
> classic LRU case. I'm not entirely sure about MGyiLRU, I think the
> behavior is actually quite different there...

---
Best Regards,
Huang, Ying

