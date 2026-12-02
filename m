Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F3F5606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G5XknuTA
Received: by kanga.kvack.org (Postfix)
	id 9721E6B0660; Wed,  2 Dec 2026 11:18:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 949796B0662; Wed,  2 Dec 2026 11:18:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 838E06B0663; Wed,  2 Dec 2026 11:18:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0F9D46B0660
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:18:02 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 723FDA03EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:17:56 +0000 (UTC)
X-FDA: 85499549352.17.EFE6506
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	by imf06.hostedemail.com (Postfix) with ESMTP id 753AB180019
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:17:54 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=G5XknuTA;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf06.hostedemail.com: domain of chriswiseman@google.com designates 209.85.208.180 as permitted sender) smtp.mailfrom=chriswiseman@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796228274;
	b=Rv7TZiQgsDNlwATnlpoJDUv5V5YjNiJI2XNMChJxFHULRn8NJFOjNZgBKPdxgfJR9Rg83R
	3UQdRZpmCMEFmmRvkX/ngq1LkYDYnZvWINg+QK48fTYBX4hmlfTtwOPsGt6e96e8VOTSLs
	kwngkvh7dPISlDRy3H+30Z2zI5iAT5I=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796228274;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SUznDsd95xivKZtrM6kSJeRu4SE6LOieoEeTXk9w5zM=;
	b=K1SBwGuX7JnPSN6f9phBwWB/7a8tti/BTBbVL6J4BMdv3huS9xyjTP5LwV1xI0hTAZBEIu
	F0iInfH/yC4HinCM6G2VetzOAR1qmgOzqWOA+2ypKxmjHkF3bE8hMoYAz28eGuOj7Q3TML
	Mjov5M2V2B/l9pGn4dZNfpuOErKG2bw=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=G5XknuTA;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf06.hostedemail.com: domain of chriswiseman@google.com designates 209.85.208.180 as permitted sender) smtp.mailfrom=chriswiseman@google.com
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ae25c846edso89284891fa.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 08:17:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796228273; cv=none;
        d=google.com; s=arc-20260327;
        b=G0xEBeIaScjClxqPjGPSSxlgigHCUeE2BA+ukf924XAz9fag42wCuNNuKpAEy3kTlV
         gEmTn2w7ubkCSqK2sswUp0KQzkb1sX5amBy+ywuw8dDNLFgeNiznmLWQam4QoA2awcMl
         i2MfD6xkqtcybOVKMUWbRMmJRT/mncYPfzDQnn22FMQrHTzCXAlyjW9J3+BrOieNlawQ
         JhZoBVRF8XOSp3d3cQdL2WWvydMuPA5vZpdqHjxsskpO/NYLuxZVE8gB5j24YjU+IbrN
         //aROkW2oRxzAB8/meGTDM4f/lzuUCWnh6B5X3qHNU2eZ9g+YtfkaH4jJc/d4fhqcTUS
         IIFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=SUznDsd95xivKZtrM6kSJeRu4SE6LOieoEeTXk9w5zM=;
        fh=ori61dL7yH1BHI73Re9NOJR91uZNaO9CbLxO9LdAGu4=;
        b=h+ca+lR/uy42iYbRh/QQddFBmzv7OGlfEnhbNOL1c4c1nda24zutvQXdOyGYGV0umK
         PfC7bQXuYYReoKae1RKBkzCF95pmqRmx5zMOhdhlixfOKY8z1kJxx8g2ZtBUX7LSbmFP
         VPcbKuXm2sWaI5rraCNBJVgqmz4rcAHbjuJyuEPQnGtjKrcLRWPUZRX7dNZyW1ntdhbz
         3TDarhk4fsdsqY4ueMFGWbG1M3/kwW7qIxgDEy1/9oyEFgk8vwnOV5qgaFUHa1d8ED3M
         oxkq9WgAQsdQmKTOP+HOYct7F+3D0Si6GNXvBhc844+lusNaGfl4QU/0H7F68Kah/T+T
         CeLw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796228273; x=1796833073; darn=kvack.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SUznDsd95xivKZtrM6kSJeRu4SE6LOieoEeTXk9w5zM=;
        b=G5XknuTANXHfXGPpBUaAzPvh2vEwVE1nk43fx4JHLmCx4KHWA6imsjVJmHaYUBRWSh
         KZ7SDFvP3kd+OxmJHxgGcRWh1czp1p/KjkQ5gHZqB1sQ1gIaq+JQ3syyDSonvJfTNmrL
         oHjh9O7AkOdronwSbYJX3KePxjW0uzRWSB/i71CDjYuW+yrnMiFIsJYKacFfChZZHQuJ
         jxePKfkVk7eAsZs+nisWc/70382OvVyYhWPI2xDypSQD0FAXk/A4BW0JRpAs+22Ia8SQ
         Le7vutJVNSIX8ErvmbS4z2v9qLcRDsFbdXhR4bRQRsiWWZ5JDSN2YjHsJVAyyp89PWN6
         yoaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228273; x=1796833073;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SUznDsd95xivKZtrM6kSJeRu4SE6LOieoEeTXk9w5zM=;
        b=NIwW+ZlH8jXSnj4znRbGc69R9MtfyLi0OeSjy5nrK7tPlt7VTFZ5f1JlJUJYYEVRA5
         B5wmjJ8HnsAdufIdqkTWOEoku85EKtVSqv7g2Z5jhAIs1rmmdF4AAoc5tn+fRX7ZbKh2
         uBR12ih4iH9gUroUvsyvckFg14rfg8yPZmMtRONBvImqIYkkn1LqcU3Q7k0SPPfFjWHq
         XjOiHKDqghFecmC+wYYYs7QpgEvwT/EyWZpbYvwvrVBK0qIkvWwd/n5LV4pIewve9/aH
         P1cli+eZFF0ub1iFJMeM8+k1JhlKy2O4KAAWWeslZI52Cf4OhyCK7+eagO6zKYG6hdFm
         02kw==
X-Forwarded-Encrypted: i=1; AL+hErG8ZS/SneftVrelGIQ71wbkb9lXoFiduypiaBvGOcfYC1xRfcNQUwR0jKSSzyT1KB8t4yEIuAx31w==@kvack.org
X-Gm-Message-State: APuU4Z+ymCUsk8RBQnnRG8XEOVc3oHW+gAHUq3TT8Re2jreUoN/qpRDj
	x0YNAGmEYyexBGIO7jXQu2EKLJUw70MEcF3Xbgyfm6rLQQL3XYZs0xmY4ui6JqeIVV5UQJwwX3M
	0zePVghvUcEA7dhLTWmR2K/aFsNnfxhJeZYQGXONG
X-Gm-Gg: AZFdTZdHkz0y96pwQ+k5KtugOtN4EpIJz2vKLmmFCAkxLdTwIb1/x49uz3azfi//r2a
	oHVaey91HpIC0Vb5toIwv1dgsCawuGX8JXy7JOen4BOdiAgqvphNDLlOKffUVbv8jckRHqM00NB
	Z3rJ+vF2fy2DAvOS9FmjlvV0uu5GskI0CXUnXCUFr8M9NFv5xelYDyEeraFQVPLGl+VbWplW4zP
	L6JgiSbN6VDQi9D/p04SWBmWz2xTRYaPcxFSyS+18DEvFzHpGzaW9GsLdW/7CD66Wf9VuIzfz6w
	9IJsVv+b87xswv1ZtLdie49bT6RB1y32VpMn9R6kexK8E8tFzEAYfJvLVrtMahTAD+4QdoNH2ef
	jDxQ+62rtHtdGWX4fmfzmmwA83IuVyqQHg6gluGLz5IOvsqbTQOI4Ewfpav5EK9/9nsrB+pc2Md
	vzvuiYBn5re7Av57xiVqzb+/eh7VprowuU7YRLmYcctaPKclETFvD8z2wiVHLsOE9248O4r5+4
X-Received: by 2002:a05:651c:a1a2:b0:3ae:25c8:dc78 with SMTP id
 38308e7fff4ca-3ae7fa65f76mr130655921fa.22.1796228272060; Wed, 02 Dec 2026
 08:17:52 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 08:17:49 -0800
In-Reply-To: <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com> <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Chris Wiseman <chriswiseman@google.com>
Date: Wed, 2 Dec 2026 08:17:49 -0800
X-Gm-Features: Aa3M54oZdztEZ7opV3_5UcFmYKTzTd4t0giYGIaszcCkC0G08QfxBJHD-N5g7dQ
Message-ID: <CALdCroraufkSrg=gnszRrpODLzrRzKyFEWhGHgpnnm-MCQLz4A@mail.gmail.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
To: Barry Song <baohua@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Chris Wiseman <chriswiseman@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: multipart/alternative; boundary="00000000000019c06c0661a8fca1"
X-Stat-Signature: 9zf9w1cmjsrq4f1cp9eoamjciinyra8j
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 753AB180019
X-HE-Tag: 1796228274-371581
X-HE-Meta: U2FsdGVkX1/VOB3waPAd6Pzyj2uBnqgXC0vmLVPJRWk8Rep8u8HqFrkZxzVvCcM+e6ioyybuAd3W+HkOb/35VUWrcuPrH5KgVwfo6bvlWR8dW8vL9I2Mp+x9K2Ydi3ccWZz3JzdxY0iA4530yleKME37OCPrXelWvHIbJZEG9fpEpT/bmkF9mt44Nqzd/j/nIQg8JxXwT8ETZImv0Lj9D7a09FKdI/6axuNoUTeWhdW+PIvIfXBJRCt/bjGQsqUc+yRxzaPhHkex/i41g9pgzDlanmOrMzP8Qind5KRAx25Egt+UfeWVGz8lYU9PMPjuXwrtGhK3bZx8lezBeZjy3O1+Zw63l3cjrNcjkMuNk68MPZstcjP8+6DepQtKmSTxvNcExJa3cHEGoAOzM5i/MJ7zNuBtQlZHoJvTht9nfei7XOQu/LmwXOw/M0PUsSMBXbuT9DyrZ+N/uskqKA/ZTAhXN+hN5Gw77MdeEYs6K4zna7gTvm8hxwOH/kMAXIEfIbwYdqvXPAqkoBoMYfz7zSNy6dWoUyaobY8Yj89eZ55lI1A+OhdbxhGfH+JoGBdV1UTSBt8VmK8RCxtxNl8ElWuBom6fTAjJyX9fF4M03ClayA7R63nvQcyWn9jr0gb1UBTu5VSAALRRkd5++DA47NZyVAkHWjgL5sO69v4yE6Exu8UDwuagyiVHaJHw8gSUDaxruovNWxBjIITaRiLMFOZQT5b4dZrvHES9NPDsRJ81/JI3oF/PHVz/KnFXCEL+izRHYLz+lkL13OFYk7JuF7nNvw906Uplj1pUW8VToaAJOsJQ6MbFx5GWL+Dnb0DZ64TwTcIAa8UI88wF84m5mA5M9XILsV2pfWBYbmAn9aJXEK3iFUddXgyjBxEkRkDR6wq2s9XOzcXzW117cKMGcXCWEEEB4R3HzCukapQ6p0Rw2LQQS2bS4/h78qq9EuCUKOxBXOS15sLvfcbXPvJ
 mNtRDsRy
 T9mhBYJ5L4n8QJWzHj6iyreZDZ2w0iaZGxI44fAQNnJuJn1b529TdGQPDeCqrxKHt9C6sDuEs80jwIHV9XWdei/SaPkTrDVXVakX2lvXw2w1tr4wDXXzIDW+Lf0EsefnP76MDqIHU6bpPVqvEnEKJyuilnaO6drUJUBr3x7Hrkb1GEoirGKBOeV04JTvN8rjyV56BfQ+Va6eCUpxUVFPaJtXtS5aNFP2S80W1vQTFHfZ01osEHFmL3Z99Lf4bdt+QMgj3qpNpo6SCYLx6c3m46ezbkDlgTLCLDRq7G9Ld2qJKczscL3v3b9JuepySXtGl2IB//nHK8xSrUhn+lEAUBXkjCChaF9CqfCe4mgD1WPZ1iO3C8G1dYDZSh6fxpZude7R7jy5jLyYzwQs7K6jrQKHm7zA8GyfERgNBbPeI/AnGXIWBdwPNvpP8LLsdvryBkd4Uru3e0WEWJOPtVBr7NJC+OvBwYXVIbov+b2nIUbQIX3jDjyEw+Z0FAuAZN8A/0R4J2VrbdKydxtKSVeH3lWIdiKqL/nXKwUglWnit6gnVc7W0LD3eWsKscL/6El/ODz65y8rTd3Ds229rRvmoKLQs21DvP6sKv+TXF1BfqztI9zahx6cfhfJl64pTnRZOEncEO8ZKfBbM7wOu5WkxA0kxNh1CEWUCb8FWnFqWrPt2anQ+NYDYVrQ/iWx/Iku9FP/9YCMSnV4BmNnlVSMvjAt9/vTxoxN93trQywK2xZ5hE4BaTKrJPEcijS8JBgTB2PwmlgcCQkNeOr706me4I/m/KqywuYNWc3ER
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000019c06c0661a8fca1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Barry,

Android's memory daemon (mmd) doesn't trigger /sys/block/zram<id>/compact
today - it only handles idle writeback and recompression. Compaction can
still help during quiet periods after swap-out stops (that's the ~10 MB
zram drop after manual compact in the commit log), it just hurts active
faults when run inside the reclaim shrinker. If field data shows
fragmentation lingering when idle, triggering it from userspace (e.g. mmd)
is the cleaner place to do it.

Thanks,
Chris

On Wed, Dec 2, 2026 at 10:21 AM Barry Song <baohua@kernel.org> wrote:

> On Wed, Dec 2, 2026 at 4:14=E2=80=AFPM Sergey Senozhatsky
> <senozhatsky@chromium.org> wrote:
>
>> On (26/12/02 15:04), Barry Song wrote:
>>
>>> zsmalloc registers a shrinker to run automatic pool compaction under
>>>> memory pressure. Because zs_shrinker_scan() calls zs_compact(), it
>>>> ignores sc->nr_to_scan and compacts every size class, taking
>>>> write_lock(&pool->lock) and per-class locks (dropping them only when a
>>>> destination zspage fills or pool->lock is contended). During active
>>>> memory pressure, swap-out allocates concurrently from the same size
>>>> classes, so physical pages freed by mid-swap compaction are immediatel=
y
>>>> reallocated. Incoming swap-out refills free slots on its own, while
>>>> shrinker compaction contends with page faults and swap-out.
>>>>
>>>> In the RFC discussion, Xueyuan Chen reported compaction stalls up to
>>>> 269.68 ms (p95 38.86 ms) on a 12 GB Android device. Testing on ARM64
>>>> QEMU shows that removing the shrinker eliminates mid-swap compaction
>>>> churn without increasing active pool memory usage for either zram or
>>>> zswap, and cuts zswap page-fault latency under active swap-out:
>>>>
>>>> ARM64 QEMU (Linux 7.3.0+, zram0, 16 boots per config, ~240 MB swap-out=
):
>>>>
>>>> Before After
>>>> Pages compacted mid-swap 2,218 0
>>>> zram mem_used_total (mid-swap) 121.0 MB 120.9 MB
>>>> zram mem_used_total (post-compact) 111.2 MB 110.9 MB
>>>>
>>>> ARM64 QEMU (Linux 7.3.0+, 4 vCPUs, zswap lz4):
>>>>
>>>> Before After
>>>> Active swap-out pool size 95.9 MB 95.1 MB
>>>> Active swap-out p50 fault 3,262 us 2,414 us (-26%)
>>>> After swap-out stops (holes held) 44.2 MB 65.1 MB (+20.9 MB)
>>>>
>>>> For zram, userspace can still trigger compaction explicitly via
>>>> /sys/block/zram<id>/compact (zs_compact()), and mm_stat's
>>>> pages_compacted now reflects manual compaction only. For zswap, the
>>>> shrinker only reduced pool size after new swap-outs stopped; as
>>>> discussed on the RFC thread, reclaim-time compaction hurts active faul=
t
>>>> latency without reducing active pool size, and any proactive compactio=
n
>>>> interface for zswap can be evaluated separately.
>>>
>>>
>>> Hi Chris, Xueyuan and all,
>>>
>>> Thanks for the patch and the report. Just curious, do we need
>>> userspace-triggered proactive compaction
>>
>>
>> Wouldn't hurt to keep it around, I guess. But maybe can NOOP it
>> in the future (removing zram device attributes is a bit difficult,
>> we usually give around 3-5 years of deprecation cooldown period
>> before removal.)
>
>
> Hi Sergey,
>
> Thanks for your reply. Sorry, I might not have expressed my question
> clearly. Here is what I meant:
>
> We used to have automatic compaction through the shrinker. Now that
> we have removed it, do we still expect compaction to be triggered,
> either automatically or manually by writing to the zram sysfs
> attribute?
>
> I know the changelog already says:
>
> " Testing on ARM64 QEMU shows that removing the shrinker eliminates
> mid-swap compaction churn without increasing active pool memory
> usage for either zram or zswap."
>
> But what about periods when swap-out is not active? Would compaction
> still be beneficial in those cases?
>
> Thanks,
> Barry

--00000000000019c06c0661a8fca1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Barry,<br><br>Android&#39;s memory daemon (mmd) doesn&#=
39;t trigger /sys/block/zram&lt;id&gt;/compact today - it only handles idle=
 writeback and recompression.  Compaction can still help during quiet perio=
ds after swap-out stops (that&#39;s the ~10 MB zram drop after manual compa=
ct in the commit log), it just hurts active faults when run inside the recl=
aim shrinker.  If field data shows fragmentation lingering when idle, trigg=
ering it from userspace (e.g. mmd) is the cleaner place to do it.<br><br>Th=
anks,<br>Chris<br></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" cla=
ss=3D"gmail_attr">On Wed, Dec 2, 2026 at 10:21 AM Barry Song &lt;<a href=3D=
"mailto:baohua@kernel.org">baohua@kernel.org</a>&gt; wrote:<br></div><block=
quote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1=
px solid rgb(204,204,204);padding-left:1ex">On Wed, Dec 2, 2026 at 4:14=E2=
=80=AFPM Sergey Senozhatsky<br>&lt;<a href=3D"mailto:senozhatsky@chromium.o=
rg">senozhatsky@chromium.org</a>&gt; wrote:<br><blockquote class=3D"gmail_q=
uote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,2=
04);padding-left:1ex">On (26/12/02 15:04), Barry Song wrote:<br><blockquote=
 class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px so=
lid rgb(204,204,204);padding-left:1ex"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padd=
ing-left:1ex">zsmalloc registers a shrinker to run automatic pool compactio=
n under<br>memory pressure.  Because zs_shrinker_scan() calls zs_compact(),=
 it<br>ignores sc-&gt;nr_to_scan and compacts every size class, taking<br>w=
rite_lock(&amp;pool-&gt;lock) and per-class locks (dropping them only when =
a<br>destination zspage fills or pool-&gt;lock is contended).  During activ=
e<br>memory pressure, swap-out allocates concurrently from the same size<br=
>classes, so physical pages freed by mid-swap compaction are immediately<br=
>reallocated.  Incoming swap-out refills free slots on its own, while<br>sh=
rinker compaction contends with page faults and swap-out.<br><br>In the RFC=
 discussion, Xueyuan Chen reported compaction stalls up to<br>269.68 ms (p9=
5 38.86 ms) on a 12 GB Android device.  Testing on ARM64<br>QEMU shows that=
 removing the shrinker eliminates mid-swap compaction<br>churn without incr=
easing active pool memory usage for either zram or<br>zswap, and cuts zswap=
 page-fault latency under active swap-out:<br><br>ARM64 QEMU (Linux 7.3.0+,=
 zram0, 16 boots per config, ~240 MB swap-out):<br><br>Before      After<br=
>Pages compacted mid-swap              2,218          0<br>zram mem_used_to=
tal (mid-swap)     121.0 MB   120.9 MB<br>zram mem_used_total (post-compact=
) 111.2 MB   110.9 MB<br><br>ARM64 QEMU (Linux 7.3.0+, 4 vCPUs, zswap lz4):=
<br><br>Before      After<br>Active swap-out pool size           95.9 MB   =
 95.1 MB<br>Active swap-out p50 fault          3,262 us   2,414 us (-26%)<b=
r>After swap-out stops (holes held)   44.2 MB    65.1 MB (+20.9 MB)<br><br>=
For zram, userspace can still trigger compaction explicitly via<br>/sys/blo=
ck/zram&lt;id&gt;/compact (zs_compact()), and mm_stat&#39;s<br>pages_compac=
ted now reflects manual compaction only.  For zswap, the<br>shrinker only r=
educed pool size after new swap-outs stopped; as<br>discussed on the RFC th=
read, reclaim-time compaction hurts active fault<br>latency without reducin=
g active pool size, and any proactive compaction<br>interface for zswap can=
 be evaluated separately.</blockquote><br>Hi Chris, Xueyuan and all,<br><br=
>Thanks for the patch and the report. Just curious, do we need<br>userspace=
-triggered proactive compaction</blockquote><br>Wouldn&#39;t hurt to keep i=
t around, I guess.  But maybe can NOOP it<br>in the future (removing zram d=
evice attributes is a bit difficult,<br>we usually give around 3-5 years of=
 deprecation cooldown period<br>before removal.)</blockquote><br>Hi Sergey,=
<br><br>Thanks for your reply. Sorry, I might not have expressed my questio=
n<br>clearly. Here is what I meant:<br><br>We used to have automatic compac=
tion through the shrinker. Now that<br>we have removed it, do we still expe=
ct compaction to be triggered,<br>either automatically or manually by writi=
ng to the zram sysfs<br>attribute?<br><br>I know the changelog already says=
:<br><br>&quot; Testing on ARM64 QEMU shows that removing the shrinker elim=
inates<br> mid-swap compaction churn without increasing active pool memory<=
br> usage for either zram or zswap.&quot;<br><br>But what about periods whe=
n swap-out is not active? Would compaction<br>still be beneficial in those =
cases?<br><br>Thanks,<br>Barry</blockquote></div>

--00000000000019c06c0661a8fca1--

