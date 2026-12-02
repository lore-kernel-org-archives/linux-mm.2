Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 261E0606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GSvBWVXA
Received: by kanga.kvack.org (Postfix)
	id 2800B6B05B1; Tue,  1 Dec 2026 21:16:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 231136B05F6; Tue,  1 Dec 2026 21:16:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 146DC6B05F7; Tue,  1 Dec 2026 21:16:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DC4346B05B1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:16:17 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 653D88018D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:16:17 +0000 (UTC)
X-FDA: 85497428394.16.C7316F3
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	by imf04.hostedemail.com (Postfix) with ESMTP id AD10C40010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:16:13 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=GSvBWVXA;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf04.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796177775;
	b=t58CM1/4vlEsRlH/HJF57Bxs9J6QHrpHE7iUqa7BAF7uVBgwtYijc0X1tf0dvs23m5pbAr
	ZsfiKqxAPT7/LakuwMbgz8YT/ck8UTQSl110uoVb22u4BKTfIOmYWzz0Y+UaueNQ4cTwi/
	Vl/iMsEnszk1ZM4U2tkWb2AgCQf2o08=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796177775;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qdKGx+z6joJIgZxb/rG8yJpHt3MT3r51za2hmiHxjdU=;
	b=YhiGxOAyENQqBQjjmlvvfxYJp0xYQveb2a5pno44QCMql/f64V3U79LgaguMO45zQw/C0w
	K6BcipC6JDHW1d70GvjptilVGqave4ziCEJssk4gJOIZEsEUrgynpfkaOc86r8/loPhST0
	GPxZ9mETkLNMRONTh55hpA9JWZx2ZbA=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=GSvBWVXA;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf04.hostedemail.com: domain of ying.huang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=ying.huang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796177770; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=qdKGx+z6joJIgZxb/rG8yJpHt3MT3r51za2hmiHxjdU=;
	b=GSvBWVXA75t+d5BlKdVzDLaiGCFQd5ZAPoBFeIz6qdv5OIhJAcoruVUQ1qzhU4HoSnZW3DYj70MBS1y7MV6b4nWSNZdJGHlggx3bz4yCCO5Q8YCn/Hx+QmEgUZc1J0MHrw5Kf+31yZ3fOEWmZHUKRPkyyXI41pGRLYoq/KdzYRA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045133197;MF=ying.huang@linux.alibaba.com;NM=1;PH=DS;RN=20;SR=0;TI=SMTPD_---0XG5dJ60_1796177768;
Received: from DESKTOP-5N7EMDA(mailfrom:ying.huang@linux.alibaba.com fp:SMTPD_---0XG5dJ60_1796177768 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 10:16:09 +0800
From: "Huang, Ying" <ying.huang@linux.alibaba.com>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,  Andrew Morton
 <akpm@linux-foundation.org>,  Michal Hocko <mhocko@kernel.org>,  Shakeel
 Butt <shakeel.butt@linux.dev>,  Qi Zheng <qi.zheng@linux.dev>,  David
 Hildenbrand <david@kernel.org>,  Gregory Price <gourry@gourry.net>,  Zi
 Yan <ziy@nvidia.com>,  Rakie Kim <rakie.kim@sk.com>,  Kairui Song
 <kasong@tencent.com>,  Barry Song <baohua@kernel.org>,  Axel Rasmussen
 <axelrasmussen@google.com>,  Yuanchu Xie <yuanchu@google.com>,  Wei Xu
 <weixugc@google.com>,  Baoquan He <baoquan.he@linux.dev>,  Baolin Wang
 <baolin.wang@linux.alibaba.com>,  linux-mm@kvack.org,
  linux-kernel@vger.kernel.org,  kernel-team@meta.com
Subject: Re: [RFC PATCH 2/2] mm/vmscan: don't demote in memcg limit reclaim
 while the node has room
In-Reply-To: <20261201155714.294531-1-joshua.hahnjy@gmail.com> (Joshua Hahn's
	message of "Tue, 1 Dec 2026 07:58:52 -0800")
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
	<20261130215258.2202513-3-joshua.hahnjy@gmail.com>
	<87qzg1yv12.fsf@DESKTOP-5N7EMDA>
	<20261201155714.294531-1-joshua.hahnjy@gmail.com>
Date: Wed, 02 Dec 2026 10:16:07 +0800
Message-ID: <87fqwgzau0.fsf@DESKTOP-5N7EMDA>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ascii
X-Stat-Signature: 1sx1u1uqg85gwacog5hxxaubxxwynawy
X-Rspamd-Queue-Id: AD10C40010
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796177773-698966
X-HE-Meta: U2FsdGVkX19phAtjqf+re7BK8YM1jrlbnJ+fEgbqFb8XccwMb2AtC8ys+WXJXbzvwl6khABLsuurLpFw5KWlqxD5SsuhoKNmaWksJWbkPxbzdXhGq1N+AlG6vJVTt8UYxJFqlWDw31l5z8h3WfIyq0Rjdv9MJdpTQEU1aATx8qjJv8W5slh9+9hICF8+iIVIpfeazJ26JvHZuEcaPAP4NWMhc4dWWX2A+0KsMKZxRBFxcvG6Vzt7lu5AeJSwg36S4WLmaE1LL8YabrWEKhwQNwwfUSZthqJkdUolggp7/VRMAWlqiMsjDWJ1mnTSTy4JIikdpIWwAE6PW21Yc/O3sA3azIOlnUFaP9NfavoGHK9BcLxJvoEq+zymsBINfUa5W85WuJWHnvgN5kExW/1ZQmYY/wqJ5HD8iaS5ZFtv035kcDrwcY/5eNPbW0daZsW/Y2io2z96oqXO8YfF5xtTTM6rOvS69R/7Y+GCHAvF0BqLT/ocbuicSClhXePN5ySs3vbr5IZlzI6VngVZ34x1Z+hCeXMVemXHpfpuXdl/ojUtU/YrM1erct82TZaZuUQku8zSLB7ebW0PYFSecOsPRgYWXhbereWSfGQtjI+LR6oMQO7C4fmK3UpPdXucRHMoJf2HdQ15z62opOAOdBMW5MCAkKyNvTzXF2msASBe1yl5hFatWNeC7QOmV/jWI8FZLO15Sko44LzHKdz/7uyyIV34J2TZ5IzRVilii6ZP8SyhTG1fAeYJfLaxjBtDcBELClHAoqjqJwOXW2Bv60pe0kd24cbqQ4rHBcAriBLfUzsHPCUtoZT/gQHUw9jMzy7dthSVHPw7HnytJfbLUjBnrejejPmrvbTIcGU+taFxzNKVvye0zxbFizuGhsWZTjpV8eXSoDA6/x+w5Dx0OWchWjGPatsON6Vn6d9vuLfg1+X5W2UqgNaowblDR5r25gZmyhNBTtpL50toWBVq80t
 pukEVxdl
 jono3HWeFHBadK4f/ULCqt7zACWZv20UvMCw3EpnA8xwYK9CaHJAh483FhYr8EbHDKxUWWs5PQUtHJerwr4c8DJkPgTiMPsjz8YSHEi7VdZ3CuTjOYobQPekKKfWqkC+pnEx5Vs/0UE0bES4cI5hEscuv2GhVGbbtYMmFUyqH3oeNRLDiFbgmNUvj7VChXJd8tNL6aHw2rqh3Hg5/kWc9UeHndpB9JMYVkNSzByvWGPyKEXmUatbIpphiF9pWIUyIug68nqoAgZbYocoFSmRRSmB+0qOZj/zZct8t0ZlO/k8nAcEJXlq1Uzr6VDeWaIGKCkLfm7OcD6lJRfzL+23mvUDvDAQ7JTdc8+m7AMTwp8wYkZn8ICaIHq2LQ9im8a6YQy7Ldb9LnUm9Pa41V5izNqhiVRUTJjvOk7TrbjBXkXq9SDs9C89EjyHmqEJ5kJeOnsGwZeSWaBo/pshhjpnCr1b0sLA2+s+8aLDktdXeIfrhIZSjZg/XoFVqIW6rY4QG9I0lgePdtSVu7Lb+0/BpQ1XRWdBToqaZ1TyQx007wJxog0s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Joshua Hahn <joshua.hahnjy@gmail.com> writes:

> On Tue, Dec 01, 2026 at 09:45:13PM +0800, Huang, Ying wrote:
>> Hi, Joshua,
>> 
>> Joshua Hahn <joshua.hahnjy@gmail.com> writes:
>> 
>> > When a memcg hits a memory limit, reclaim demotes folios from toptier
>> > nodes and only swaps out the ones it fails to demote. Demoted folios
>> > stay charged, so it does not bring the memcg closer to the limit.
>> > It still counts towards reclaim progress though:
>> > - try_to_free_mem_cgroup_pages(): If demotion can satisfy the nr_pages,
>> >   pages are not swapped out.
>> > - try_charge_memcg(): Demoted pages count towards progress, so retries
>> >   are not used up.
>> >
>> > When toptier nodes have room, this is the undercommit case that commit
>> > 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
>> > describes at the end. A memcg at its limit keeps demoting its own memory
>> > to the lower tier with no bound, as long as demotion target nodes have
>> > capacity to take the demotions. This leads to memcg-limit bound
>> > workloads on otherwise empty machines to run mostly out of the lower
>> > tier. If NUMA balancing tiering mode is on, the demotions constantly
>> > churn against promotion that then brings those pages back to DRAM.
>> >
>> > This has been observed in Meta production workloads, where we see
>> > pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwidth
>> > continuously being hammered while DRAM still has 60% of its memory free.
>> >
>> > In can_demote(), for non-proactive cgroup reclaim, don't demote from a
>> > node that pgdat_free_space_enough() considers to have enough room, as
>> > long as memcg can swap. This is the same check that promotion makes
>> > to determine when the toptier is full.
>
> [... snip ...]
>
>> > +	if (sc && cgroup_reclaim(sc) && !sc->proactive && memcg &&
>> > +	    mem_cgroup_get_nr_swap_pages(memcg) > 0 &&
>> > +	    pgdat_free_space_enough(pgdat))
>
> Hi Ying, I hope you have been doing well, thanks a lot for taking a
> look at the patch!
>
>> pgdat_free_space_enough() is much larger than WMARK_PROMO.  Is it better
>> to use a watermark that is closer to it?
>
> Yeah, that's a good point. Thinking about it again, I guess space_enough
> is only the ratelimiting threshold, so it wouldn't make much heuristic
> sense here anyways. Maybe pgdat_balanced() is a better fit here? Then
> this check here will be in agreement with kswapd.

I'm not sure whether it's good to use pgdat_balanced() directly.  Could
we use a simplified version with just some extra free space to deal with
stats drift?

> Hopefully the rest of the commit makes sense to you.

Yes.  I think that it's a real problem we need to deal with.

> Thanks again,
> I hope you have a great day!

You too!

> Joshua
>
>> > +		return false;
>> > +
>> >  	/* Filter out nodes that are not in cgroup's mems_allowed. */
>> >  	mem_cgroup_node_filter_allowed(memcg, &allowed_mask);
>> >  	return !nodes_empty(allowed_mask);
>> 

---
Best Regards,
Huang, Ying

