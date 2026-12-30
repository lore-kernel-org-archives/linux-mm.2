Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EECE606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 15:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hf3E7C2T
Received: by kanga.kvack.org (Postfix)
	id 0BB696B05B4; Wed, 30 Dec 2026 10:50:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 06D476B05B5; Wed, 30 Dec 2026 10:50:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E79DE6B05B6; Wed, 30 Dec 2026 10:50:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 401776B05B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:50:56 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CF50F1C457D
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:50:54 +0000 (UTC)
X-FDA: 85601087628.17.069118C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id D8EBF1C0006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:50:52 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hf3E7C2T;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798645853;
	b=2pm7mNJRB137bIPMaVOWpEv0EGnzj7PJEUyQTi5Pxj7VOCrbX+a0NXi1MeLLCjjqMa0dgX
	/3ZGa9MtbiC7fiBZ/LT0/AQ6BLAMDZ6qisGIdMVpNPKq95uEYWichyzvxoourG+QH9dzuf
	ou+jVlSePLRE0nLFdKNlqBMqenyZi6I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798645853;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R4Gdf3/drkUpOW0ErtGpBUMxi8XruYk84iKXpIuZeJg=;
	b=Jp49C1Kb+vj1O8dyXgbfLlHTSY7Ut3Muv5rCJ6h+QSgecDbmaaFx4jG+4DPLlOP6muzX7H
	vwQ0+bT8XBQdfF5VjxQl/6G5FQVGJ4N9631OdIrZY14XCudg6sme08N6824tE3tKKrbUsh
	oTqDlwwZ7Ax49/d7YYGwmWRWJ6z61ok=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hf3E7C2T;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C7C804463A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:50:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE4271F000DC
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645851;
	bh=R4Gdf3/drkUpOW0ErtGpBUMxi8XruYk84iKXpIuZeJg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Hf3E7C2Tz/egOG0n/gEfrzIk6yEp+ff1CDc6XTDbRw+nVP1Mwkm6zi8ETRe4kNBtQ
	 t1F995PCC96qYj14owC2K5bm1klGIfhs1f1MHR5ZXHxFJ75kPX7/29zQtwvZlnlFdQ
	 wYM4GJLu4Sk9FEorbEh2tw1QyN6Gz0HNT34lHI+7lC1XzG7tm6CUbeY/TN5/56Y8vn
	 xO8y+6W7HC3H2dKTCA7C5fq1lfm1ooeG0iYtrFRFrFgU3wP6BToqsy+atJd1KQPsWp
	 +gC6u4TQjjD/XEv2nP+mSdnSd51gvvdXR5FEf+JqGYHqUU+RTCvsXARpZTpPdOAQpi
	 XbufCZ8lW7ciQ==
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso11858573a12.1
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:50:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHCHa2LzMQrBzIN+2Xpg1tzl2SewaJRUsgzf4hFUwDrxvdcfmLvuXUx19kdfP0gQsQkAtg8pACO1g==@kvack.org
X-Gm-Message-State: AB4q+uHxR8UcJucRzYCgia4n3AmMqbBv+nfpGe/P7Vo5sbOQDJboyYQz
	Ctu7x6V4R8Ry3lgRKY58Hyn2CyV3eacOroHjFxzDkj8hdpkScOr5HrupShM4ydl0LvS0H0uNZwT
	ogpmjTSXpIs/wLMe5O9VPdLdZIUtuf/Q=
X-Received: by 2002:a17:907:a287:b0:c51:3b7a:f0b6 with SMTP id
 a640c23a62f3a-c59ea5d5928mr1698387366b.3.1798645850514; Wed, 30 Dec 2026
 07:50:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230-zswap-max-recheck-v2-1-de8b4ce86f06@samsung.com> <CAEmasaVHoVMJHtO2dp2Q4HJ3b+YbB+AF_+5x535z5WgvAuhVJg@mail.gmail.com>
In-Reply-To: <CAEmasaVHoVMJHtO2dp2Q4HJ3b+YbB+AF_+5x535z5WgvAuhVJg@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 30 Dec 2026 07:50:38 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPqxHz7mrt-WaPZBWc+wwk2ip+aG1oGh_j=5HnjZuot3g@mail.gmail.com>
X-Gm-Features: Aa3M54rzaUq25FtgzuhmqFnB0VBMaUp1zPzY0nSXd8JZgMsmK-rbt56rgpg9980
Message-ID: <CAO9r8zPqxHz7mrt-WaPZBWc+wwk2ip+aG1oGh_j=5HnjZuot3g@mail.gmail.com>
Subject: Re: [PATCH v2] mm: zswap: don't add more entries than were written
 back at the limit
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: daejun7.park@samsung.com, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, Joanne Koong <joannelkoong@gmail.com>, 
	=?UTF-8?Q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>, 
	Hao Jia <jiahao.kernel@gmail.com>, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, Cai Xinchen <caixinchen1@huawei.com>, 
	pdaejun@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: u8ekzqqbz3caatwrkph6aw31k4fe5mzp
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D8EBF1C0006
X-HE-Tag: 1798645852-547093
X-HE-Meta: U2FsdGVkX18DdvavowzTyY3o8gIEbDzTOsz9KLP7aChSBjB/tiCTInWa11+fPLQnNSc0JdCFyDXi9sY6MVwSGcObgAFW/NO5al+uHLtZuYhpfAolXMmzGskOl8Sq9RI2eMi5kNNDZrsXi4KhGKWm9E96gxpuFrQRgcIuz2PojHZnzzIu5h/6q1AIBJ/+VwB5QlnceYz97CH88/rqmZdw1Puq8coAI6j4ZjhiajZpf2y8zNINVRVU24T17nEk0Fe9KBlbsE6THu5kgeA/t/DjRMf0IhmwEvFMIxC43AwkS7So8l1AYvu3MjrtuOKUAG9b4nOSiHvJPawgc/AdALKQWyrujn/1UHDGS+gAzfsIPsG+dK14weeYb8c6rJh45g0o+r1Xvh1mgpGnwjB6tXqTqV46XXnWEafcE0f6Wn2RhHm3+W1mDFR9LHOmvvUPrSNjl3DgMG996rTe+feX6cHJE7beP4h9b/Tjf3u2/m29KcUz1cswHcHnfald1XfDkW/y/cSzaOkOkuBr2h08wt+0/wlh9uh0ss08DK+Unei9nG3MUhOKhn97jgt814p+P0G566nkZWLfwltbC+YqZTB4AYbNSUrjYAeeOyZ5lFu8uxm85zr7sGapQQHoPWCPqWxsRwTHIZqAfcWSAzxyf/PRieG9beTg3YlUZVBmYCxvx13kxv5H4WQTwrH2/X20qWuD93lLcaXf65cczkA36Zl/KbufhsGoSL9Ph6SkC2NycnIU7KP464wMLT5Qd/db4Bwe9RTGXA+EOotXhjDqSENWbsrTio7io9qZsJDQTgxeQFwoI4Jd34mAV0WQ3sVh05TThEEgkSgNVaTBSSB3rFLTX7qOQJXgGulBl9TSDoRVdDf0Dn6TXbrsD8YFvrU3/Ka6/x6ptXzWezxGG3+T8oxQrtA6XbLDGwNwT69fP4f3ygIpe70p85aBxUE93TzlA6mbOXvHrK5hZywaCirExOt
 WPGowsLL
 vnttyX7U8LQQrpcoyEfN45yE3rWtafr+OtwuAxN0c1mN5yanJOVifE9TxGJ7VgRH9k0glMy3nt3+7b8r+rqskkxWRF5MHniP3h7GXYmaKQR1HIlq7Nc04TQzJY23GdMpQd6CygjiQxaCapMLDEnfVI3W/25F2eyu/ulCwKhn7VyVe5x8HQ1jbpwRfZD5P3tQggJmy5In+gUEZbdcqoI7sv4fmBOYWivQWapQaktjRPxWAoGkFYUorkVXqL3hu2Q2jSHWD8K6WHjHKo2TiNpe9fH2Cfs68T8z061+zVA6e6g7cDreSanlgZzCv/Q0R9Yxdw6uNdJl5Apa8Ll3s2IWz1RvbWYNWx1MFGn3pVUAjZVEaofRSagIEmHch5opAvUhjMt8ZXIKRFKr/+68uMSDbvh6mtUok9OjO+HKERlc3+lN2IJO94eIlFEckogJsvVIeTAqUg3OOrI9G4d00LuvUdHK77SjqiEr4w7e5xfZ2tdVEcVSz6YpfJeMHJ1TA6CUWs66SylqqksmEoTukzfXEWV8cTmC802lSNC9h4SS3JKqC66lXjIrNGLkGzxOT3UCfsJtPDhRswkLDOH7E8TmJT3+wQir44NCspvGDk4PMn9SARuY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>   I'm wondering if synchronous writeback in the store path is the
> right thing to do:
>
>   - it adds latency in the reclaim path
>   - it cannot guarantee the number of entries being written back which
> leads to a lot of rejected stores (LRU inversion)
>   - it only makes room for the current store, so usage stays at the
> limit and every following store pays again
>
>   In addition, global limit handling is not synchronous: it starts a
> worker when the pool is full which writes back until the pool
>   reaches 90% usage.
>
>   I tried a solution that triggers an asynchronous worker in
> zswap_store() either at global limit thresholds (global-like) or at
> 90%
>   usage down to 75% (early start), here are the results on some
> synthetic workload:
>
>   0% THP                     v2     global-like   early start
>     stores at limit         226k         695k           562
>     rejected stores         100k         695k           562
>     time at limit          26.3s           0s            0s
>     alloc mean            10.0ms        5.6ms         5.9ms
>     reads/s                 2956         3550          3474
>     pages bypassing zswap   2.7%          16%            0%
>     zswap peak              128M         128M          119M
>
>   30% THP                    v2     global-like   early start
>     stores at limit         171k         482k             0
>     rejected stores        82.4k         482k             0
>     time at limit          20.6s           0s            0s
>     alloc mean             7.9ms        4.2ms         4.4ms
>     reads/s                 2935         3233          3202
>     pages bypassing zswap   4.0%          17%            0%
>     zswap peak              129M         129M          117M
>
>   100% THP                   v2     global-like   early start
>     stores at limit        30.4k        19.5k           105
>     rejected stores        27.2k        19.5k           105
>     time at limit           1.1s           0s            0s
>     alloc mean             1.5ms        1.6ms         2.1ms
>     reads/s                 4124         4007          4056
>     pages bypassing zswap    79%          53%            1%
>     zswap peak              129M         129M          128M
>
>   Both worker versions have better allocation latency (except with
> 100% THP) and better or similar throughput, but only the early start
> has almost no LRU inversion.
>
>   What do you think?

I thought about unifying writeback due to the limit a few times, but I
wasn't quite sure this is what we want to do, mainly for two reasons:

1. The global limit requires a single global work for writeback, how
do you handle that for the memcg limit? Do you spawn a worker for
every store that hits the limit? or for every memcg? It seems like we
can end up queuing a lot of async work and I am not sure what the
ramifications are. Maybe it's fine, maybe we'll need a dedicated
workqueue, I didn't look into it.

One idea I had is to keep the single global work, and have it handle
both global and memcg limits. It will need to either iterate all
memcgs to find the ones that need writeback, or we'd add a list of
memcgs that hit their limits?

2. Synchronous writeback is the right thing to do for the store that
hits the limit, right? If we fully rely on background writeback, then
any store hitting the limit gets rejected, which also causes an LRU
inversion.

Aside from that, I don't mind the early start part, I actually also
thought about using the same acceptance threshold mechanism for the
memcg limit. But the overlap with what the shrinker does is getting
larger, isn't the shrinker more-or-less doing proactive (or "early
start" writeback)?  Maybe we should improve the shrinker and turn it
on by default instead of relying on handling the limit in the store
path?

(I haven't played around with the shrinker myself, but some numbers I
have seen on the list make me wonder if it always does the right
thing)

