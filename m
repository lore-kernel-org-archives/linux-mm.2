Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5559D606A33D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLBey7DY
Received: by kanga.kvack.org (Postfix)
	id C887C6B05B6; Fri,  4 Dec 2026 05:51:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C5FC46B05B9; Fri,  4 Dec 2026 05:51:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B75D86B05BB; Fri,  4 Dec 2026 05:51:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4A8A56B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:51:18 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 90B421C3893
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:51:17 +0000 (UTC)
X-FDA: 85505983794.04.E20CFD3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id A642320005
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:51:15 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CLBey7DY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796381475;
	b=d4adlGXUo2/60BS6tGoWJ2VFeunlUG7y7sBAUZ9pUDoX0v4Gpedifnpc6y90sLOG/0vjki
	NuCgSZ1+IjJ4/7SO/WI5FXCnwtdF9aTpwd3pDmt6YQPLv4WlBzKfOyJQ0cCgF6PcfDTczg
	aIa/YW/FRr1jRIk7ig9gmnusjuY6kzo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796381475;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aqB49w6OgbB9ohNThOJ6TNpmut4EZEpyPYo0CkIgksU=;
	b=P+9KJ1gFiCixkrvjSuQ/v7QlkbpqF3IWqLAKi1uooEbYcVn+g8ZJbxp8C8QHesitxNqxSA
	Pbz3e7XZ5mznvRoMVEgrjNPPdeqARph/Liha2o2oshzoO82ssB59V/ziSU1iPacl/GEewG
	wOydXLGprXkjLzZOReQxBfSsx5dbu9U=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CLBey7DY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 92D1E45D1F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:51:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F5521F00A07
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796381474;
	bh=aqB49w6OgbB9ohNThOJ6TNpmut4EZEpyPYo0CkIgksU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CLBey7DYq2B8evK1YBB4ZilMdVa58HVKrFZWzSILTMuAHHP9BfF54euYSnNUpEX39
	 Q6OQdk1dnGCgfkfbPEgAI/0KoxF28enP3HJnxksu7EbxBvllWSs+eI34dVfhl3GzV/
	 ln3bSAWhXxjpr8YKCE+Fpo6YDY8tt37ydO3aQV22uVSqAh17AtpSs8qep898WrxUU/
	 qu6fpJiTz6AosywZ6XSj4t+svNOBLjogUSM59715TzYRhH50lEbrqSJqzbZ5GIemGt
	 SKaX/BQ8k/gnShzNTEd9xjVHBoruJH6qxxIXWMTtTEbHtRmENh/j10nGNIPOsF+rVg
	 ft6n30QzjG+7A==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94961d90b79so72209685a.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 02:51:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFi8aw68OEtX8TxOvtMDTyOXe7u8qpg3raNznIkiYiTOteSSAP9OD4nBR+GkBgNUyWm1A/2ic/STQ==@kvack.org
X-Gm-Message-State: APuU4Z/QO64T/2j3oEliTdReEvbLVcISbPrBK5tsFkuvT5k4Gf8kfvAT
	mvlS/Vd6CFuRsC4zdvSPFkST7Qy9qBFlT38yr13PtI4xGoyOimulkLyPqwysPU/vwRXtnzj+tpG
	XOY/CVRsvH8TyufUyew5vN4q24RWKn9M=
X-Received: by 2002:a05:620a:460d:b0:944:192:85ef with SMTP id
 af79cd13be357-94a827e168fmr237257385a.22.1796381473682; Fri, 04 Dec 2026
 02:51:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127060315.1119672-1-ridong.chen@linux.dev>
 <awnYv_mxag0b6Dny@KASONG-MC4> <42195463-c50b-4f80-ad2c-ecc106e4c2ae@linux.dev>
 <CAMgjq7BPMcW=F6KtMZe05Nq4kBqQp2Pv991YOt2qv_OLhkbsCw@mail.gmail.com> <ac71b91d-22ed-4209-abcf-1476dd0837d6@linux.dev>
In-Reply-To: <ac71b91d-22ed-4209-abcf-1476dd0837d6@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Fri, 4 Dec 2026 18:51:02 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zOQQn=Gjxnam+A5w9ufNHEBxoB+KKLvcEP9a_378DCuw@mail.gmail.com>
X-Gm-Features: Aa3M54q5PDkrulId2q54CqjSV9kCz62sTx5Hshhk67fbL0fvOuUdfOG96nVxvC0
Message-ID: <CAGsJ_4zOQQn=Gjxnam+A5w9ufNHEBxoB+KKLvcEP9a_378DCuw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm/mglru: shorten the lru_lock hold time in scan_folios()
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Kairui Song <ryncsn@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, 
	"open list:MEMORY MANAGEMENT - MGLRU (MULTI-GEN LRU)" <linux-mm@kvack.org>, Ridong Chen <chenridong@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: A642320005
X-Stat-Signature: 7x3ryg5au6htos7uax6bkwueauya19ds
X-Rspam-User:
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796381475-453475
X-HE-Meta: U2FsdGVkX19LuD5xTT4S0S70hy0IR+W334fzuKz56vMmnT13Wtg06OKzWxFLqBtQ21b8numTaR6PrH/2SJCdDjFHz9PZGHnC2Ybk2xtdVEJrKIG95IFTRAg8ODEiCQ3E6HZRuF8A+qp4m0r+4HQ1Kz6VswlHdvzHrfm17CkU3A4FUNdxQIbmWHRAt7tw+c7gsDUa9JIEMyw+fsU+1+KR3LpXR5PmhDGrS3XkuSwh6C6e5t0wOfpuNupenHVhpGADXeXfH/0+FqTmrX2NJ8FvaHSCW/Zh62mG1UJQhI6bogq/FOSb9yUukAoEXADGP/kO3OtwWxHmlpK4/vqkgkLKF2sVjW5V0CKp5DV31mTSmgolhlFaJXL92HogCBcSU3KmZ8ayCxgP94TTdhBkUSWR/ojg/0UgHSbwDtEa0lvsZnhiyw1JZ5/kD+8J0IXeM05NG+RLz3Y+1Ye29fmeJTJkld00KnZPaYJ3tY0d7Wb9DHBJfCuN+D39Gn6NQEW0bs4jeirgBcTrKiCLXdkMJKSMO1FLYZ9YG3zf24qO1VLQtAvVdGMvQlmANrdtTHPM4c9XDQN/Pv+EMxSAr4A3MPfp+T/oOzh+PmQzoxmGV4l8oc4jR1dlZ/cuQzcKIdUBK/l1jm6p3Q5AvZ1MufNFpf7vWEvdCPrfP7KIcaUdRNbJmIwWLaOjCmTVOmpHDTRNWO6RXQOUh9qLQ8oBE8cm55DlAB/HfiQ5kPdBFBZa2UYb7MH8CiOTrd02m0m5rFaEkInuvgLcYBBDzYVJ9jZzs5ExyvaBai+HqXA/u+B4tmFgm5rx749Yn/Ma61q5f01rLskJo9jpgJX4QAd8jLLJ41vwdnxxr9Hki1lMUWYlNlGFTcpgxtju3wtfuXkDzkoaYxXb2ZrXII17iweUMp89zZeaRAUFX2GkcvzSdQPhOcNhMmIDX5rzbMf9G26tEA/ogDRDPE6ZL41wov+74029OEx
 4cGKtrnG
 5lwvduexdOW1m18O6c1lPtMEgLXZYGt+mczHm5HfHchpiXJ5Jwf8Wi/s2+JAY2C6oX3DHI8LeMxCLGGlgtb5uvl+1a+/Bl6BGBxU6h57Y37bju6Pgk50kjM+vlvjD0h5L5HiGdXu2FY5iNlgf/8ilPKuVunXoIE6AGcI2YvgPqsE6+A/odTAaKP0N9A729KdYtqHzvWeUrK0/7CI3uBED7EDycJStcHkGMj/IJu+Y2+KdcZgiScsNhHIPRS6XZlUJH4CmuAbh8tGtW2u4WXMgu/J6Jqg2pGK4oFrRF7O2mU7EW5/EmOCwRVQ94duIioVwmsdcXZPuaVnkn0UUapskEUMu6J2SmFFiUpR8/pifcM1QyMfOcTRX+4wGNydhDtdxTcptDXndrO7i0PlLKFB+Jp5ln7I5684bMDByz3RkNqUNHdDLPvxt36k3KW9EzeORE2F2WPOghh5PD0tDepdSjh7z8WplJI9oxr2YKR+1drSWSi/3Yb0Y285p6M/fSLe3yk/UPvR+LfapJPawsNfsF8mqy0+4hWQHb4lbLeIHN4QhbBlmZP1q0d91iW/hiOX43zJgsGOkUSFb6js=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 6:36=E2=80=AFPM Ridong Chen <ridong.chen@linux.dev> =
wrote:
[...]
> >
>
> Hi Kairui,
>
> Sorry for the late reply.
>
> I've been looking at MGLRU direct reclaim tail latency on Android.
> When many tasks enter direct reclaim at the same time they pile up on
> the same memcgs and slow each other down [1], so the time spent under
> lru_lock matters there.
>
> To check the prefetch on arm64, I ran the same kind of microbenchmark
> on an 8-CPU tablet: random 4K pread() on files 3x the memcg limit,
> one thread per CPU, all threads in one memcg, base and patched
> interleaved in one boot, 5 rounds each. Reads per second per thread:
>
> threads    base     prefetch
>     1     180688      +1.5%
>     2     189663      +2.0%
>     4     181787      +3.2%
>     6     168018      +3.8%
>     8     146523      +6.1%
>
>  From 4 threads on, every round was faster, and there was no regression
> with 1 thread.

I think this one-line change is fine if the data supports it.
Usually, though, this kind of optimization warrants an explanation
at the microarchitectural level, for example, using the top-down
analysis model to identify where the CPU stalls.

I assume prefetching reduces memory-bound stalls, but what I don't
quite understand is why it provides a greater benefit in
multithreaded workloads. Could this be due to increased cache
contention and more frequent cache evictions?

Would it be possible to perform a top-down analysis [1], at least
on x86 if that's easier, to gain a deeper understanding of the
performance improvement?

[1] https://github.com/andikleen/pmu-tools

Thanks,
Barry

