Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 867E5606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 02:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Veg+UXfB
Received: by kanga.kvack.org (Postfix)
	id 7FDA86B063F; Thu, 17 Dec 2026 21:10:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AEF46B0647; Thu, 17 Dec 2026 21:10:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69CED6B0649; Thu, 17 Dec 2026 21:10:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3E21A6B063F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:10:46 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B10444051C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:10:45 +0000 (UTC)
X-FDA: 85555475250.23.D1C6B9B
Received: from mta0.migadu.com (out-200.mta0.migadu.com [91.218.175.200])
	by imf22.hostedemail.com (Postfix) with ESMTP id 88DFDC0006
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:10:43 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Veg+UXfB;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.200 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797559844;
	b=nACFgzR43OCfQzaa0it+0VnelqaJZdhCLfaA2E48Mt5yPRmMlXUUqmOfQ+WUhAzdGm2LDO
	AokdEAOEzSZ75TiX3ClXnH+i9YxAX6Tov9O/XHCdnE7GPsy8XoA3EEXCoMD0XE9sO0PP/Z
	plFZEtwaZyFuCGsIc3qGIeyE0uq67Ro=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797559844;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qx2kPlmRSmjlq0P+vN3x0FkF0lH/EHfkHx60FmiG2ok=;
	b=d4URyu0ufz5exFoxc7AU8hgrylu+aoeyODi6+MdDxVrt3/tPPuokJUMwidEp0qtV5I0ZbO
	8krztVXWt8jROkuupJ/ysOx7Tg9xhhas5Tf7uW0XxCD49swnZY2KEZMc1v0SSTugeqYASC
	+ZQD+xxk4bMMQBLiSsPBiuD4vT3iEls=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Veg+UXfB;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.200 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=nqQhCv3TYY2UWBg+b4Plc44FWVo4PoasnPUk01+KF/4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797559841; v=1; x=1798164641;
 b=Veg+UXfBYsnhcP2elmUYxmWMYmceADXppSS9Y+2a2uA/dJW/5JYrlwAc5+ETpEC2JYRzxfMo
 pvmUMnqxEIAGA9f2FiL+2JQ1JxS6s27hyScdJ4u7dUgCCTRr273wHG269cf9VatPglGpmwXdepX
 4Ae7gW+99geFUIyrkfo+wWKg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id cc8f5ae08e3ca94a;
	Fri, 18 Dec 2026 02:10:33 +0000
X-Mizu-Trace-ID: cc8f5ae08e3ca94a
X-Migadu-Flow: FLOW_OUT
Message-ID: <87bffa2d-b9ac-4aa2-bc76-6909e8e8cb02@linux.dev>
Date: Fri, 18 Dec 2026 10:10:28 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] mm/mglru: fix cases where the memcg LRU stalls
To: David Stevens <stevensd@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 linux-mm@kvack.org, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>
References: <20261208-mglru-aging-fixes-v1-0-7005cc8d3f9f@google.com>
 <20261210115452.2307048-1-ridong.chen@linux.dev>
 <CAOiLmNE5wADu1KcUJKSdz0zy4_Mppo7JD-1gx0Zjs-=4_q6F0A@mail.gmail.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <CAOiLmNE5wADu1KcUJKSdz0zy4_Mppo7JD-1gx0Zjs-=4_q6F0A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: ykxthtcpjcx4mu1qnr68d651dyadqipf
X-Rspamd-Queue-Id: 88DFDC0006
X-HE-Tag: 1797559843-316584
X-HE-Meta: U2FsdGVkX19n9hVsx0wxEIiqCdnAh6uIMwJ7jyKcGmRiNZWPONrehHA1mW7+dFvjYJ2FQYGH1tTvqBMSRFwNu79RJLWUz5mckMF/Fue+STLmtMd/+S68TS70xOIEPXr5haINmh5XO6AmArqW7mq0kXNHVhG3ir37++T/QQ5Bqh+uXiEHy3shByyWzvk1hzFBTSwxRiD0DwH60xJPYl0GIu6lBepl652H8eaUZXvPdPwMNOi6XV2vPu+1ZM/s3Q19vfNnUQ5kW3totg8bK5BG4mMhVYt4tsS0jnRIL/2kji/Fp3zV+Bx+mxPUM9tyaGFBIT4Fn5a5dns5mfle1+35war+jPVOlK4I6qwrqgOaBAK8+vg6U5ppz6CTRiqg5K61V/uOmzcqB4GYzS7kyZ0jpcojhWT4WTu72mofOdkN6wweBiyESSignPX+wMB/zcv2o9e4yP0VxX3K/DWnqhOjRzG/4fUKKF6RTjwmpLtsOYCfrQlw/WmcQbiYoBSWbjL1xmUUsKoEusCemVjsureSf4v4hntcqgRlJKb42jHlDX3DLZKUWwGTp544PwcP56FuyJ/7viRCqUEtXjmxoTJj/YsBQZPm6iz/11xNaaBBk69AK8orYUFbsdXXz+sPbbtFikZZUAwvrmeVZXW23CBcne2GTeCf34t3p65GeyIzgU8qrWMLVppzeba28ktWeXGewB6w7erWJmu59V2jPSDMnA4X5lnyoexsVRU01kCYA806lQC5wFHMQnPGcVgWVfD7BmUy0RJvGQvH2tzXdiCb+Hl98fHadBm4dn8aHUvYnPI3W77f+gpQbSsG1kR1/O6oSDjyp3zX66V1HhSt4bN2QITDo26rX+1qU55gTWHxVGniVUtCjZG17tb7Ke89CTDKKgtOwJVWRL4maCWjljeoeri21+LJ3YHTLbClART6v4PwcxRDJi9LH/JO/cWBlY4jzgw+RA6aiC+jQbT+s6a
 MbSTZHK3
 poRfn3NTKXrufFcYMW6Ecfvs9VSjU38Hd+3AvTtmOBPnzYPys9Sql+6mZ3KlcCZFrDbeKSc92b5zcpBd6T+ST4WGF5fMi1bWhCuWrYgVxFISSmOZ7wwl6z8xJti++iE0nFplTH+SvYzuAIpIRfIcrjgLGBHi1CdAqk4roexezIH1ajxF5GlK4NhNQ2iE/ZBesKJ4FASUg62mp6m6kRKFXEzbNBXUcYRYbtpifD+fOuCkbBe/HGjkJLo+LoNlXhoScJg10M9wz9uZ8r9XeGfeBsHtGOz1CPSWO1EKMWBGQUA7sZ6nA6o3KXJhGTldk3bpiWMhOU3hdc3nuVgkgVCRqGgFcyBlPFBfIaBv51sjXonbRcW10ETZ8sMlUciwcPAzov8aUqm4vjqWedAgkUZIkTDPl21jFbQ7RLOaumL9/aqp1y//jNLFqILWz4PBCBE0V1rGlHA1dSSvvaXKyeEDo9BFr0bU9jwV+vQAKn8Qe82KPT6Na8XHlF/baU0yVOivM2+2MdEWyHWvaXqg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/2026 12:51 PM, David Stevens wrote:
> On Thu, Dec 10, 2026 at 3:55 AM Ridong Chen <ridong.chen@linux.dev> wrote:
>>
>> On Tue, Dec 08, 2026 at 08:47:09PM -0800, David Stevens wrote:
>>> Since MGLRU only scans memcgs in the old generation of the memcg LRU,
>>> reclaim can stall if the memcgs left in the old generation cannot be
>>> adequately scanned.
>>
>> Hi David,
>>
>> Thanks for the series, this is a nice improvement. I gave it a try on
>> an x86 box (mm-new fb7215802075, 8 P-cores + 8 E-cores, 31G, zram
>> swap).
>>
>> The test creates 64 memcgs of 128MiB each, all hot, and runs 14
>> threads that keep writing 128K to the root memory.reclaim, so every
>> call goes through shrink_many(). Each run lasts 5 minutes, and the
>> numbers below are summed over 3 runs. I count the calls that
>> took >=5ms/10ms/20ms; avg is the mean of the 3 runs.
>>
>>                     avg      >=5ms    >=10ms   >=20ms   activate_anon  steal/scan
>>    base             457.5us  47791    1207     54       12.61M         91.2%
>>    + this series    455.4us  41427    633      53       5.83M          92.5%
>>
>> That is -13% for >=5ms, -48% for >=10ms and -54% for
>> workingset_activate_anon, with throughput unchanged.
>>
>> This is related to an RFC I posted last month [1]. When many
>> reclaimers walk the same memcg generation and only a few of its bins
>> are non-empty, they pile up on the same memcgs. The RFC counts the
>> reclaimers in shrink_many(). When there are more reclaimers than
>> non-empty old bins, it advances memcg_lru.seq and splices the old
>> generation in front of the young one, so the reclaimers spread over
>> more bins.
>>
>> I applied it on top of your series and ran A/B (knob off/on,
>> alternating) in the same boot:
>>
>>                     avg      >=5ms    >=10ms   >=20ms   activate_anon  steal/scan
>>    your series      456.3us  49910    750      45       7.09M          92.7%
>>    + RFC [1]        456.1us  40183    562      55       4.79M          93.8%
>>
>> So it gives another -19% for >=5ms, -25% for >=10ms and -33% for
>> activate_anon on top of yours. The two changes seem to address
>> overlapping causes, since the extra gain is smaller than what the RFC
>> gives on the base alone.
>>
>> The RFC has a downside though. It advances the memcg generation too
>> eagerly: once the reclaimers outnumber the non-empty old bins, the
>> whole old generation is spliced forward, even if its memcgs have not
>> been reclaimed yet. On Android devices this made reclaim spread more
>> evenly across memcgs instead of staying on the colder ones, and we saw
>> refault go up. In the x86 test above all memcgs are equally hot, so it
>> does not show there. I am still looking at how to make the advance
>> less aggressive, e.g. only doing it under higher reclaim pressure.
> 
> I tested the linked patch by itself and on top of my patches and I'm
> seeing direct reclaim latency regressions (p95/p99 from 8.4/20.8 ms to
> 11.8/30.3 ms, and >=10 ms stalls from 3.6% to 6.2%). My test has many
> memcgs that are either very small or protected by memory.min, so the
> first iteration in do_try_to_free_pages() at DEF_PRIORITY will
> frequently reclaim nothing in shrink_one(). Previously, since
> shrink_many() only read pgdat->memcg_lru.seq once on entry, it was
> guaranteed to terminate when the original generation finished
> draining, after which priority could drop. With try_to_inc_memcg_seq()
> advancing the generation and changing the nulls marker to young,
> concurrent reclaimers hit gen != get_nulls_value(pos), jump back to
> restart, and update gen without advancing bin, getting stuck doing
> many DEF_PRIORITY passes. The patch also makes shrink_one() calls that
> reclaim nothing more likely, since by design it avoids piling
> concurrent reclaim onto the relatively small fraction of actually
> useful memcgs. Overall, the percentage of direct reclaim calls that
> visit >=200 memcgs at DEF_PRIORITY goes from ~2% up to ~10%. The
> stale-seq guard in my series actually makes this worse (~13%), since
> dropping stale rotations leaves already-visited memcgs at the head of
> the newly spliced generation after try_to_inc_memcg_seq().
> 
> I think the patch might also cause issues with min_ttl protection.
> Without hard boundaries between memcg LRU generations, a single
> shrink_many() execution can age the same memcg multiple times before
> returning to balance_pgdat(). That means that kswapd_age_node() could
> trigger an OOM kill too late.
> 

Hi David,

Thanks a lot for testing it, and for the detailed analysis.

When I started, I assumed the stalls came from lruvec lock contention
when many reclaimers pile up on the same memcgs. So on top of your v1,
I also tried a version that spreads the reclaimers out in
shrink_many(), skipping a memcg that is already being reclaimed. I
expected it to help, but in the same x86 test the >=10ms calls went up
from 809 to 2514, and the >=20ms ones by 2.4x.

Tracing the slow calls showed that lock contention was not the cause.
Over 99% of the time of the >=10ms calls was spent in shrink_one(),
and less than 5% of it was waiting for locks. Most of these calls ran
aging two or more times, about 3ms each. When several reclaimers work
on the same memcg, they share the mm walk when aging runs. Once they
are spread out, each of them ends up doing the walk on its own, so
shrink_one() calls per reclaim went up by 23% and the latency got
worse. Advancing memcg_lru.seq has a cost as well: with the RFC,
shrink_one() calls per reclaim went up by about 7%, and as you pointed
out, it can keep the reclaimers walking the same generation at
DEF_PRIORITY.

Your series keeps the mm walk shared, so I think it is the better
approach overall. I see Sashiko has left some comments on it, and I'd
be happy to test v2 when you post it.

-- 
Best regards
Ridong


