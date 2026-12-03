Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C9CC606A336
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 23:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MX9Zn0ag
Received: by kanga.kvack.org (Postfix)
	id 3E7B86B05B3; Thu,  3 Dec 2026 18:05:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3713B6B05B4; Thu,  3 Dec 2026 18:05:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 239176B05B5; Thu,  3 Dec 2026 18:05:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E3E5D6B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:05:40 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6F0001401D5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:05:40 +0000 (UTC)
X-FDA: 85504205640.07.7F0F08B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 8FEF6A000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:05:38 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MX9Zn0ag;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796339138;
	b=m7BV3fVEYksufILITEdWNcNE3MOQE6Ou4YMMOIQHVpuVOzt928yubOjkQqzWdunOmLs+j+
	udOt1atObkpOvMzW73uXh8rzjwx5BMj44kLtr2jzLq/sph4EWby7cEgeW2oRss6AIUrR5m
	DxcxvdpdR42ygMf/wZ4gQP1lDtquEFk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796339138;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yiI7zPPbukPOmCB9N1I82tFX8U8K3MLTVCp5BmO1dh4=;
	b=F+C4lN93Y0PYLUCDbxk7asXUe9zkyGsUhIXXDhYTaP+RrpaihVPAHz7uZSI5/OaDWU3G1Z
	MKWOTtfVnXHXdh710O8j1Eo73IZ4NNGfiMFsVjEtRUdcpeI0fgwld4cMHovplQWVPxBd8/
	LXvnZIMHEWzrHvSKT7tsXSBCDKN+uNE=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MX9Zn0ag;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 784D9456B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:05:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CF3E1F00A05
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796339137;
	bh=yiI7zPPbukPOmCB9N1I82tFX8U8K3MLTVCp5BmO1dh4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MX9Zn0ag3IsjpgSFPJmuATygtf6PrPn4XsFo4/p+q4izlBENYpLRZp1o7DISQeANp
	 FH1c3Lh+LKFgdw2c7rfWWErNLKB+4KJ7KPUZcA9DZHBiLpB2yZs7UpZouvkv3LZESa
	 V0f6ypynb93JsNGbmax8peWUpI34KyDOtYkYYmYkZdZHHw4tcF7GwizTb2aRbASc57
	 P4a2n+OOK/nNlmwaGqit0NYm7FKvGnjjUdoZQ/tGNFU40A7vzcf0QEvhuyUgmEcsxc
	 tlT+FLm/w5C0rPMMhgPS1299Na9MCYG/LK3MUfZT+gdp685Gm67Mke0LGC8SyEuo1Q
	 DVF+PrXZFdQ+g==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c525ca2b7b5so41959866b.2
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 15:05:37 -0800 (PST)
X-Gm-Message-State: APuU4Z8mKqR4yVxL+a3sD8AIjMpgDCBsWDDowp8bEEn6ml+YH40ru/Ww
	/FoVY3/yftJuIxUDn/NBxHGOthCoa+R4abjCA3x/0Yn29OjUV6xNzoEEcXwO3MN8QpezHPXdNn9
	lX7BbtrR+yoBQIwY+6eAAr0plT/uaRDA=
X-Received: by 2002:a17:906:4fce:b0:c51:1e51:6e5a with SMTP id
 a640c23a62f3a-c5262187aa8mr7670666b.15.1796339136185; Thu, 03 Dec 2026
 15:05:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203220010.1302207-1-nphamcs@gmail.com> <CAO9r8zOsyFWcB3omX4aHu8Snfrc-bsv50EMygK0b_wARPwVWMg@mail.gmail.com>
 <CAKEwX=MtY-ivj4xGiajVV1ePy4XH_kJ93kFQirehUHqmcveD8Q@mail.gmail.com>
In-Reply-To: <CAKEwX=MtY-ivj4xGiajVV1ePy4XH_kJ93kFQirehUHqmcveD8Q@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 15:05:24 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMPfr1M69LjrUiC_s0VL2qEVRck_jicGM5iE9Ws3seLXA@mail.gmail.com>
X-Gm-Features: Aa3M54qYeNvYX7-TyiTMe54BBoSMRcJVeaBu7A-wH4TQUe0wWxDNbss2qvZWxgM
Message-ID: <CAO9r8zMPfr1M69LjrUiC_s0VL2qEVRck_jicGM5iE9Ws3seLXA@mail.gmail.com>
Subject: Re: [PATCH v7 00/20] mm: mandatory virtual swap
To: Nhat Pham <nphamcs@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Michal Hocko <mhocko@kernel.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Hugh Dickins <hughd@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Arnd Bergmann <arnd@arndb.de>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Dapeng Mi <dapeng1.mi@linux.intel.com>, 
	Marco Elver <elver@google.com>, Ethan Nelson-Moore <enelsonmoore@gmail.com>, 
	"Borislav Petkov (AMD)" <bp@alien8.de>, Jeff Layton <jlayton@kernel.org>, linux-doc@vger.kernel.org, 
	cgroups@vger.kernel.org, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 83so4fdiefrrct4nmc6ch6t95ohm9mjq
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8FEF6A000F
X-HE-Tag: 1796339138-114812
X-HE-Meta: U2FsdGVkX1+rjt1lr7x9qLw2X6wZQNc1JoDXNz9wRDErS6vf/yXUP4W247hY49Bx1ZIS3grNw25DgVH9ywC9UjH27M2wxzNhB1Y3LqNuIGjzlEOBNGNJBlob4IK0Gn7DIsTcuOJzixe1iBOFZ0Wr6Eqs0s9Xiql0ozLZZUCdk0El6Z/lzObF/BKVuO2XuXgI/wQEyXlxIWHmwTIW/JDACtD96Ml/mudN4wbdwey2B5VzixMbfWcIyTvvsTFxX86PRMnxbHA7xXAKl4uqlqVkFoqQG35hfDrrrlxi3t4JCKN/NUW0wxilz/VXgt/6CAVZMMmXtxONqhGlOQvc7JgLcdCWgcuVqymHDE+ZjmEn6m03kh42F2Nj8ALJJwObtxeCsG8liCt8STR7HmGirI7qkQ7tViYjWf3EZ6yQoDyieaPQ5r7jjzAPIClPESRT9D0kDbQw384j0qbpknbUEpMrAaFfb5vyLRuNJI0bwZGteGCofH3lVnksYb/71M9sr9Wkot7/FXDnnt7S3IfbDRoJLI7uVXfldPztpQqCnY9l44alIZzidMeIqgdsBUlRsZViedxpZhpsSCzodL28aFsnlClsNIrHDKJ79TrDkvcuWlHkjER6KtMOBH0eNhtV4tbVWb5QKU4O3OjQGR79t6B9uV35vC8ez8QedvOaOJYPGbm+mZT/wba+7tu8R1+aG3XTmp0PCZfsxtccsjPKBd4A+BCobwDbgXtbR9L5JZimNO7R2elejSuIEkicyzHYRzstrndbCXrsO76e+oAJVuP4svQIEbWnF1w20GGSf/6F4FWKLzA2PRDgtA9R47ID+WbfKTLTBf6DOx9qfRxzTvK1bwodavnn7qJuf5EjE8oVcbXzm/ObSWPBV8gmKej1EpDdchh5DaOgGXDR38m8ROjrRZDe0Xw6W05i6ZwSoeJLX82ay+7Zuwpcaci4vmgQjSaI2tR9pAg6FUTZ4aqRulw
 eO8a7pDN
 /sT4/MLeyETF+NGCPGZT2vxaU95pkfVl8XXEUNxPw/9uKbZf/M2fQqXks+DRjMRkRrhr6DpN5L68yt002kju0dLGYs5USm2nHOM4rOfKRl8Pe55Wweydu5Tf8hOYItAxfLyUf0kSuL0iFzyp3Rd1Ju/hdX3urmi5oS7uCZK6XlPeR+1yH6o4hlnnuRFoiu/pmM3LI/yH+wFk7qcTfrSni0IvbwOMknJDVITMAOAnBhLeCXUEMFhhvt+oJ5jidqDfloBopOxO9bEDhDpapP4zyYeKX+O9nWieeB/q7lzmUBI4oc2W6XTel7bKcNkpxssypoGibdwbJqEBw4mo4nx+MPYiMUXmb2RZx4j/7l3Ao867jm8aZ5mw82EKWWBcR/8Mw45ACCGpCrmhyYMYNX1hxs6a1uSXl8QkQxbFoo8LTtu0ATWLXm/OeOWX/X3yK8mWrFMEoIIsLxOP4Z7ncreQddyEq9COA+hTu0kcTdKziHxHhYDWteVar1FVwrJC67N7GFos0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > > II. Design
> > > ==========
> > >
> > > Patches 1-15 build the optional vswap implementation, roughly equivalent
> > > to v6 in functionality. Patches 16-20 then make it the common layer for
> > > ordinary swapping.
> >
> > I assume that if we decide to go this route we will fold these patches
> > into the series (i.e. start with always-on vswap to begin with)?
>
>
> Let me try that one first. If it's easier to review then I certainly
> can give it a shot.

I would expect/hope so. Thanks!

> > > III. Mandatory vswap
> > > ====================
> > >
> > > In the v6 version, vswap keeps separate virtual and direct physical swap
> > > paths.
> > >
> > > At the last vswap sync, we discussed making vswap mandatory to simplify
> > > the implementation. Patches 16-20 apply this conversion after the
> > > optional vswap implementation.
> > > Anonymous and shmem swapping use virtual entries throughout, with swap
> > > counts, swapcache and cgroup ownership held at the virtual slot.
> > >
> > > Physical swap supplies disk backing and raw hibernation slots. Its swap
> > > table records reverse mappings to virtual slots, so backing reclaim can
> > > find the owner directly. Compressed zswap entries live in the vtable,
> > > removing per-device zswap trees. Initialize vswap automatically when
> > > CONFIG_SWAP is enabled, and move virtual-only fields out of physical
> > > clusters.
> >
> > This section should call out the extra memory overhead when zswap is
> > not used. More generally, I think the cover letter should call out the
> > memory overhead for zswap and non-zswap cases (I believe the former is
> > 0?).
>
> Yeah the former is 0.
>
> For non-zswap backend, it's 16 bytes per entry! For the forward and
> reverse map. We can get rid of the reverse map, if we can get rid of
> cluster readahead, and implement a different scheme to do
> swap-cache-only freeing. We can do it as a follow-up.

This is per used swapped out entry, not for the entire swapfile size, right?

> > > IV. Benchmarks
> > > ==============
> > >
> > > Highlights
> > > ----------
> > >
> > > The largest gain is with zswap and its shrinker. Host usemem throughput
> > > rises about 47% and wall time falls about 32%; kernel build wall time
> > > falls 3.6%. With zswap, usemem free time falls about 10-11%. MariaDB TPS
> > > rises 11.7% with the shrinker and 6.8% without it. Mean p95 latency
> > > falls 12.0% and 6.2%, respectively.
> > >
> > > Overall wall-time and throughput regressions are mostly a few percent in
> > > tight-memory microbenchmarks. Some separate costs are larger: cgrouped
> > > SSD usemem free time rises 3.8% and host-zram free time rises 7.0%.
> > > These overheads are a tradeoff for simplification: ordinary swapping
> > > shares the virtual layer, removing separate direct physical paths.
> >
> > Do we know what the specific cause of regression is? Is it something
> > that can be optimized later while keeping vswap always-on?
>
> There's a couple more places where I can optimize. For e.g, on the
> free path right now I'm separating the reference dropping and
> uncharging options, but those can be merged to save memcg lookup work.
> I think I might also be clearing the zeromap bits twice - a simple
> check might be able to shave that one off too.
>
> I can perf around a bit to see how much we can reduce it even further,
> but FWIW though it feels like I will just be overindexing on some
> microbenchmarks :)

Yeah I am not saying we need to do this, just wondering what the
options are if it becomes a real problem. Thanks!

