Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 075C1606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 08:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PGeyrbgp
Received: by kanga.kvack.org (Postfix)
	id 2D19E6B05B0; Wed,  9 Dec 2026 03:11:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2824F6B05B1; Wed,  9 Dec 2026 03:11:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 198706B05B6; Wed,  9 Dec 2026 03:11:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 004126B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:11:34 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7C4BB16030F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:11:34 +0000 (UTC)
X-FDA: 85523725308.03.7E3AC99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	by imf26.hostedemail.com (Postfix) with ESMTP id 86428140010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:11:30 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=PGeyrbgp;
	spf=pass (imf26.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796803893;
	b=b5FlHTSh3Fcv94SuyEZ63CHToouFkZc/mYq1uatyKkj1gs+i0HNO+Gq4UhTibBlXNpMoZT
	3dyWCBtPv70j9gYqehsK/ZuHfcNJjWjO9MlmsQI1bSed4eYqXrMujIrOXVi9oQRdbk9VVX
	lvsZKG8Clw5/RjItdisY4coY7zTkMUc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796803893;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X5AxoDwcI7fbPce8xFU3/2fh9HxjwTTtutxbqaFOJsU=;
	b=Ora2NwGPAmlXbN7GLftCU8ocWa6KRW3H9zTNZRgBUWUjIihtkPKLGe5hOFKFVF4RoPdRrO
	M2D3r333kQyo1MHjYPhNQHtyOc+2vFzwLFH0iOqYpMzDLUDio7VSvPj/G7xVRQNKwwpx31
	cKeoL81Uouq1oJ4OGKjHg798GzOR0eo=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=PGeyrbgp;
	spf=pass (imf26.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.99 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796803887; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=X5AxoDwcI7fbPce8xFU3/2fh9HxjwTTtutxbqaFOJsU=;
	b=PGeyrbgpXbWOCblGjAC2EeHhau5NTAEeVs7Bc4Quo/i6VbKPnnCoiAvybJ4j3kV9Q7gFiyQRQ8mAetjbvWZ0sOW2k0UO4yOJ9nXet1j5oen0Va7ryBo3kX6B+U4nxIX94NdyUjLhubOAafGRwudTnde2G5h9ZW0UpgJ2JkvOB3Q=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XGsilQ2_1796803885;
Received: from 30.246.177.79(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGsilQ2_1796803885 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 16:11:26 +0800
Message-ID: <9a478bbb-5980-47fd-bdef-3341dfecff21@linux.alibaba.com>
Date: Wed, 9 Dec 2026 16:11:25 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mglru: prefetch the previous folio in scan_folios()
To: Ridong Chen <ridong.chen@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>
Cc: David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
References: <20261207071321.3788560-1-ridong.chen@linux.dev>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261207071321.3788560-1-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 86428140010
X-Rspamd-Server: rspam03
X-Stat-Signature: mcmugbdkk5kdczyt6m18hpqbocpf3ny8
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796803890-627526
X-HE-Meta: U2FsdGVkX1+Cu0tJVATX4X3m3oK1jr+nCn3QSRptNLeWHtkTEfkq5lDt4kS/sFxiMWCcCzKHShd2zTGa9Avr/krNve270pxPrm57qPmJsz54k9ZnMF3yc8SeJSy52QhIKni+yZYilmkJtdhKC45Gf9yHEX2tiJ8SF9WkYtyxLglxe5pt28+w7O954QZraI4yZmqcdKFOfXzUuHvPoT+QoJaYacwE5jmvBhyL45VGlB9B2nXf6EQDUMehax8CGnPtbEmmMh05x9PLI4hmp6KDB9JWQH0JSSynQ20eQGmcgYar6zFvXnPksBFoIQA8M0ASXf3mCepzjcwg8O/6c6ybeFHE4bjebIJFLRh4z+TuDTnCSctdGgZgsH54jPFaMuTdEqsDShhY+p3w13FhqmDdq9TSBm5ZPcnecp6hKGM2MC8P5WqLuhpchX7QVLPi7gl+etmeBcYBXjhM7iwx7iQjrVkx4vxySC2RU8hTsxXW7B2jxZw3RWk0qPFM+ywiVSmerhO1Z4LQeDjiaaHFbKZ3bX0eElHP0r2iR+OhPAs6bh8fHuJZYGSukibhdGQn58027q2J4pwaIizjhto2nsLgWIdxWXpJHGXuX9Uh7oDEN0gsoR1bWERli6KIP8WkLnWBkT9XCARbjtbVSwuveCdFvEMZ6PKMxW4b7++QOgQiU6yFMx2gIhF2+e9Sn2EsH+RXku9aZonZ/YmGDVDJG5E9gaEIxwlh4lBBzci2el7mqthcn/XqAa0+nsxcwADbF7UIiU1qcOWe8g7rXguo+Y2N5qFLwnKsp19zba25T50Mj/uCR2/jtmzsasVSCw+U0O7/7VdUUv4ocgRJLHrl589FT8TuQIHxQugvN8ycptht59+oJtIn//NS1P6TI1KNzPHOItg4/NxDTMlSds2Kfu3x9YVu5is2QKfd0/K7jmWkKrw6rPEgUJyXOvmowKK3WufPBZBLbZwhJ6exZtfcBJR
 xef21mDc
 S/AdSJnRfdl1wEfBxgrOWFtvTEpzN8q7jMxIP8TN3tSC/dZAApcNm4rMR/9RNwCvEEwS5Fyn6WiD2Qa3cWLOSK0/Hr3XDT9kwocVUIacGTGFWVEJddLJkwXBEbNVWGNCRJpSrCLVyyJniSxhgH4s0A4vaRHR5uMGfqwxABkIoqgRDgw8F2nZ7XJtOAwJieQOiuQjvjMlQopSf3JZZgm/bj72Q+6y3DNPhojdfjVLLZFAzsClkhJpZtQBWL8N/LBxt5BfEHdmTjSRUH7HK9C9yfFD61mep8zx4ePPYGNNzLGnnzwrgv340PDrCD3oL2c0xmE2zJaxsN7PXCaI7EWK7NtZ0pAcnjkF18Rzk6rldgMcUep2ZXY4xc5pt/fSNaHfBM73Vfw6r7KKHqYzQBZy+LcOwiUgc83niFVaPuXCjjZWwlj/m80aM8iWB4q/AbxiDkBAS+CwsA84blFNpGdb3Zf81xwhMW6M++H9HWgkURMvLTCew1LU2Rn4pC9t25Tcx64Nu7H4crydsUsA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 3:13 PM, Ridong Chen wrote:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> isolate_lru_folios() and inc_min_seq() prefetch the next folio on the
> list while walking it, but scan_folios() does not. scan_folios() runs
> under the lruvec lock, so the cache miss on each folio's flags and lru
> fields is paid while the lock is held.
> 
> Prefetch the next folio, like isolate_lru_folios() does. scan_folios()
> takes folios from the tail, so the next one is the previous entry on
> the list.
> 
> When many tasks reclaim from the same memcg, they serialize on the
> lruvec lock, so shortening the critical section also shortens the wait
> of the other reclaimers. That is why the gain grows with the number of
> threads.
> 
> Test: random 4K pread() on files 3x the memcg limit, one thread per CPU,
> all threads in one memcg, base and patched interleaved in one boot.
> 
> On an arm64 tablet with 8 CPUs, reads per second per thread (5 rounds):
> 
>    threads    base     prefetch
>       1     180688      +1.5%
>       2     189663      +2.0%
>       4     181787      +3.2%
>       6     168018      +3.8%
>       8     146523      +6.1%
> 
> On x86 (i7-13700HX), 3 rounds:
> 
> 1. Single thread, toplev:
> 
>                    base    prefetch
>    Memory_Bound    37.0%   35.8%
>      DRAM_Bound    14.1%   13.6%
> 
> The difference is within noise. perf stat shows the prefetch does cut
> misses, per 1000 reads:
> 
>                        base      prefetch
>    L2 miss loads        9621       9151    -4.9%
>    L3 miss loads        3512       3201    -8.8%
>    stalls_l2_miss    1005849     949796    -5.6%
>    stalls_l3_miss     721517     671991    -6.9%
>    cycles            5171345    5155932    -0.3%
> 
> The saved cycles are only about 1% of the total, so single-thread
> throughput doesn't change.
> 
> 2. Multiple threads, perf lock contention on the lruvec lock:
> 
>    threads   avg wait            max wait
>       8      17.7 -> 15.7us      76 ->  68us
>      16      52.0 -> 39.5us     200 -> 163us
>      24     116.4 -> 87.9us     332 -> 252us
> 
> The number of contentions stays about the same, but each wait gets
> shorter, so the gain comes from the lock being held for less time.
> 
> 3. Throughput:
> 
>    threads     1      8      16      24
>              +0.6%  +1.9%  +8.4%  +15.5%

I'm a bit surprised that 24 threads show such a big gain. I guess this 
could be CPU-related. Anyway, the change looks good to me.

> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---

Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

