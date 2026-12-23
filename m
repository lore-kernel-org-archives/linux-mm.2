Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7D4A606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 08:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=evsBWytF
Received: by kanga.kvack.org (Postfix)
	id C5CE56B05B2; Wed, 23 Dec 2026 03:36:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C0F196B05B3; Wed, 23 Dec 2026 03:36:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AFCD16B05B4; Wed, 23 Dec 2026 03:36:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8A6F76B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:36:40 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 585C9818DA
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:36:39 +0000 (UTC)
X-FDA: 85574591718.13.F2F09AE
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	by imf27.hostedemail.com (Postfix) with ESMTP id 4A41140007
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:36:36 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=evsBWytF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798014997;
	b=IHu/wgb3402Newty7c8kji7i9vj9wJHfqcEh78zSNsO1sgZuONSk23WsyJ+kMUY1cpsNvR
	yIIYxwLvKlE3ZERnl4KHNDcsG2MeFgtKpt3/7PQIGvRq0/+WN6Y4+IKWY6XnnxCNamxX+x
	yPRgNvks2BFIrUZ6Xz7vX3jTvlV/Ocg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798014997;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9PHGWB/kgwXQ/23ogCDwujfhto3oqqpzBYcpp3wnuH8=;
	b=jivOdrjM5f/bdmvs2At6lfbMfKd0y0346vwwqnDTacxxcByaHDAy3E7Mebi8ZaBobA4mSy
	9TnuZnxfAAV9RXnYe7BP7ZW0BLzWCUDKIuQ+U0cUSItz8qqKuyAbDPcP9ielZLGHxemvsS
	iF920SZsrUVwGcd2RKD2jUrlvCKNHVw=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=evsBWytF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso1165679f8f.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 00:36:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798014995; cv=none;
        d=google.com; s=arc-20260327;
        b=q1Rc6pHuFn6GYXYFX9zlOBG2iwjhfGYbFdcEVYnAovfr1W6BZRF54YDosQZtIHV8D3
         o9S37OLrK27HQaLXQy+j7Hw8jAHE9aaYwFzDWPJ6jgoMppv4RgGAYcdeq8rGkhrQ7Sa1
         aI5ZLrWdxSS874AMLeIqaomWNYkKHenWiTuBXYbkC9CpqQbf19A4N+yi+u5EWC0hAdPK
         U4X7zt4iK4Bvbifh82GuAHzWZlYxvY878LRn4dTVvtR96ISElg9cuZbuFrnMvTtZPwE2
         rEoOYePH2FS3/mfMFi0vSU9Ko+eva1CVusphynR7dZcLzndT6nHVArP6+XbwgDiGzcg8
         +zpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9PHGWB/kgwXQ/23ogCDwujfhto3oqqpzBYcpp3wnuH8=;
        fh=d4xZY3Hplq511EmOTXQXB5hya75BUKTXo42mNE4p8qI=;
        b=OenAjufwU1um0dWMECTVnVHetrObtH6GAAFKesQ8JUzPYlV7KfoUxNYvLZOYc5hSx4
         S12K7DZDqX3aQgdfB/0uR1p2MAO+iQsTSxWesyq/hN50x4Q2F6KErcjd/d4NA9zfXRL+
         gkyGFYyjY6OB1xSlb/NJcKScbnkq1unR1JRjU54GH2ZExBVPFEhBafi9KzeuYBRU0Y2j
         4SNGmTtbbl60t2xMIfBfS390oxLki2uzOcmn7NeaDm9RjgsSMzhJTluekOfz976PArkc
         3M3mIo+b7024hy59UbRale/2YBkTYTqVs6+HbOrSDm8JCKXG5ols7GAW29pksBRPgWC5
         yKVg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014995; x=1798619795; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9PHGWB/kgwXQ/23ogCDwujfhto3oqqpzBYcpp3wnuH8=;
        b=evsBWytFQIv9fA/keCJaducWRP3gLxZs1SmYIzGa9VGcFwHpLtGyjaY7eDxXQzb9x8
         /fITdBHCBztYh+G6enQpM+g1ZkzlDCrqGhrmc8v6zRo79zoIjWpY893b2cNZCEo0Rpq1
         BNWaW0hIkbbWX+Z7fc50fjRv7O1CGGK+aqCtMDRzAjAvB2Sa2zXr0UtQAn8JPL1LR4Ts
         5UvMiiFo2HXtoc6hXTmJeaicCb8UBed14dPAFmKJYMc3/InvQKbzG98SfqLmaJocwKax
         k74n8JUauYWOemOwqlhbxbmvI/Gto0O6zym6CQzaVangq3rwgpgFD3rw9ODRUy1WrtR9
         s6oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014995; x=1798619795;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PHGWB/kgwXQ/23ogCDwujfhto3oqqpzBYcpp3wnuH8=;
        b=pGiGBBHk4c6+zFj+Pn4dKU6YjzuUS5NuRrwjyxNhbgGTHRMZJ85JQ6DZwLmUyPCvUp
         sm+M7gfLhgDCwpYFtGl9CZkezjLKeXHuzPSejAiwCHz+D8oPeQRH2Phu3bWupjdY5UiU
         35qJktXB09nrFKMnSfgcNBeWB7r6iQ9OQxflsixOpJv6kLyjAglZHx8ZmBrPSOXtXP4a
         nmaRVxHrqGgOa7bjnU9U33eAlTi8a5DNpdAkbjlyO1zM5XLE06OulhBejxABZ2Q/pwDn
         61wWiPeZCf+4N4TYdBlRfMvt+P38Hybw80p4HlKzUxHWTUH2RI3W24Qw0c5v7fo8FDGP
         a3zQ==
X-Forwarded-Encrypted: i=1; AL+hErHy5p5eLhiv3GDoiA1/zGfhOZ4P1uUyEKJOeXMtRy4YhlZvi03qLnwTzO7RT/802gDUV707dUAHFQ==@kvack.org
X-Gm-Message-State: AB4q+uGmbe2V97PviuTDd35g3NIE+I/3nQvB6+y+3HZ936kEnN4bIypR
	2k9cxFHyrqvCjAwKC4NOM3TJl2flmhBzu8OqU5/Gi5MZgWQt2hfUOdpZL5eVIvJheBj7fCXqJeS
	R3sSmRMBXDrOh3iczKrFyzEiOc2RgmCo=
X-Gm-Gg: AZFdTZdZyvESPmwQgDMQo7zxJSF5uBVXPszf8PZO/2QXvuU59rbdaK5GwPW1tFQzTNx
	f7+XT6dSEXniIKfoP+weNy3c3m+562WYG8pPserJrhToON3vp4RIjVCiImuCipvYQbw/INXfMyq
	q0WpRtaqEHA5rynHTwc9zdLbLPqOd5Kwt9QCi5u/GUr9EOWJFR3Su1nczk7r+BJwtbHSIQOZ9Vd
	DPeB8Tyn6cawJeOgJ/OnPSwgKhEGffhsHpGk8DmBpmi49eE6TM0ol+xA80J3E4VZjGI74szEeNh
	jHs2bAUulYVXqDOxSUXc4kQOBe95aXRElufh0kQp6OWU6sZNT6JMDsVEV6hl0J60J//wnU7Epk8
	yNS/O4dv71X/4siuBB/z/9D6TlD70jVewMxWdlpxZwwM7C6XvtVqVn5SVmKuEjo8Ohyapu7DNeZ
	6y9RB2cIiDyBRmnpStwNiqV2ND8bNlDshxeW9zHxn1SmEA65ZQvnO4V5uwaUisPx8tKsLrwqC1n
	a3Ae21QXX7mwMh5XO0m7v6kcg==
X-Received: by 2002:a5d:5d0d:0:b0:4f1:3c58:4a6a with SMTP id
 ffacd0b85a97d-4f13c584b0cmr5548189f8f.28.1798014995408; Wed, 23 Dec 2026
 00:36:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217141511.3973653-1-usama.arif@linux.dev>
In-Reply-To: <20261217141511.3973653-1-usama.arif@linux.dev>
From: Nhat Pham <nphamcs@gmail.com>
Date: Wed, 23 Dec 2026 15:36:23 +0700
X-Gm-Features: Aa3M54o-_BFBRN_v5e89gnKY7odoLSRCWUbxPoSDgeYbTsY9Ck_X4YSFWIIPGTw
Message-ID: <CAKEwX=M+czr9p_v9wmfiU8qpEJfTsNFx_N8-K=3e0QE0rPpp3Q@mail.gmail.com>
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, baoquan.he@linux.dev, baohua@kernel.org, 
	youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, yosry@kernel.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 4rgn3h56cruai4t6wpqhxn93dx7s9hep
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4A41140007
X-HE-Tag: 1798014996-140699
X-HE-Meta: U2FsdGVkX1/vcH8kqgfLzH0fthIGjCWjPgtmNhNnI2192Xcmxqbfhx3A0UG5WrQExdYyTw3jy2kYlyRzx0uRTT6tdLj2VfK+93mK/DM7Gcd0H5TnWqL1s1qscV5nU+/YjZyqEjdhXxVu5PBUprzzYexyAMdA8GZKzZfYe8UZI4lc5SqfGpzBa8cyvfa51ih1hJ9la5rIJS0+HyI2z9gfxrwSqGqLbnGRnBsyGTcjN9cjpWHaKkzujywrfcReQkEZH2K+N2ZT1oF06Qxcp/Miao2wMVEnBcNbZLHnoCdENjHx01qxWyGXhRtka5BxUHA1ScwrUXy6jGqKc1iWvKT62+OTzf5jDcoz233kc+5FRHT1ufUtR5XDi6gJuQNN1gXtwvwpXKlN0x6m16Fo8WOv4O1I7k0kLpInrrp6WZKVWK9fsmLZrInttP/rhLwxFoYfSFAGWt3V/Tlf3yeDvcF4/wEZ9HRzJVVrLB2oqEwxw1kOa2h/8IlRiHNCTnw4/sVN7we04/tK1Cu9/pdHheTge5N+0WpM2/r+f6wo48DmwE6ZC5N30/DfQYD6z4M6qdMUMCcV4enWTpX2AIYkiKzNWpgH5yx8zKKXeOGS7LSHKkvykyeF9juq6Q/ulEJrXLvBkUhfZNhXdIodrz33bSV6N/78i0ixZPhenLSk/vbr53y41JaaaJss81qXCTnxfKhxtJYnLNpxnDB8oDQUKtZ3G6txUWS09SlT8WgiuMouFzqFje3NovnMbtJan+4P4TrBy6RA7ti4AVPtCF3YyV1byy10E2LZcFGFRxXe4fmQX8mki+fFtSnw4TmNovT5jjQNwBAuub5h2z1uKeAqUACj7WYhQQ44APPSE5OBH5gGi4j1iLVxdVmT/1i5zddR3ffeVIkmb4ZVN1bGz/HnFlwiOr6bfHFy+9JKw63IDbPpibezxdlsSJQt9rgmcrNRggig48jvohjGMOfiRVV6xn/
 fu459Jk/
 UBQ9ZdUxiu/iLANOlEL11cPD5p9u7dtbtzZbn3K6qCinJF1istJJ0oSBt3jMWj5XHxEt/5obW9i6Bp3UsxIH35DY/wKgqnPOuwOthC/MhW2ULjItMP8iJkQ4A6AS2TfKIkxnwt00UJitaeljwFOFmYlDdW0pAGpbtw3itvzmqm+PeP9okuYDjlKeV50wA0ORbULgtvAOkBxiOkZo5+jdcjFn7YJY5Go0XF0zJk9s0OG2qaaexcs5vTdQY1bGFKDUhkZe/5IGgQlKfzP5u8UZ2exMtGaAuEyJuZDSzxI0Mb36uYleMS63yx+BudB3ZyykVd6f6aSnYEwHSNEDj1DwKQ5q7ofWgBJHLs3z6nhO3Y5RK12UunucxpCCL5jZXHkElvdkacqQNSVtnY6jHnLFdJP2TA28VQoh7rijd+4gLPvJI/zmIKeRloIe11ga9XJgXyn0DwDswjcwXK6vi3W0OE6SY+u/8Lz4mpbz/l05Il2pqQ6HPniI+tMuFQq+YnTGYMAM/tkAu+4vUZuSLzJ8PrZwtPv7uW/w/dQJcAzMJxrolC1dblFjEvmKrdL168IA61HR/vr8bxu4n11f6otHq1XJ6xNoipSmj+95/XEankjpy3I4zBXQvmHXVAKY9oJDinjMLKrtr0iL+vilj6nfYosJAhFxvyUYzdv8jzPWnWkNRXfY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 9:15=E2=80=AFPM Usama Arif <usama.arif@linux.dev> w=
rote:
>
> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> synchronous devices") made the allocator take free clusters before
> nonfull ones on non-synchronous devices, so that the slots of a reclaim
> batch are contiguous and their writes can be merged.
>
> With zswap, swapout normally doesn't write to the device, so there is
> nothing to merge. But slots still pin metadata: a cluster keeps its
> swap and memcg tables until all of its slots are free, and the zswap
> xarray needs a node for every 64-slot range with an entry. Preferring
> free clusters spreads long-lived entries across the device, so the
> metadata grows with the device size rather than with the amount of
> swapped memory.
>
> On a Meta production host with a 256G swapfile behind zswap, replaying
> two hours of swap slot allocations and frees with free-first populates
> more than twice as many clusters as nonfull-first, ~180M of extra
> metadata, and it is still taking fresh clusters at the end. Left
> running, it would populate the whole swapfile, for 640M of swap and
> memcg tables alone.
>
> Let's fill nonfull clusters first for folios that swapout is unlikely
> to write to the device: zswap is enabled and either writeback is
> disabled for the folio's cgroup, or the zswap pool isn't full, the zswap
> shrinker is off, and memory.zswap.max isn't 0 for the cgroup or an
> ancestor. Checking writeback alone would miss the host above, whose
> workload has writeback enabled but writes nothing to the device. With
> the shrinker on, most stored pages can end up written back to the slots
> allocated at swapout, so keep free-first there. Everything else keeps
> free-first too, including cgroups that swap to the device with
> memory.zswap.max=3D0, and hibernation, which has no folio. Discard
> devices keep spreading their writes. Pages that zswap rejects, or
> writes back when a cgroup hits its memory.zswap.max limit, may merge
> less well.
>
> This is best effort: the current cluster is shared by all folios
> swapped out on that CPU, or on the device for rotational disks, so the
> check only decides where the next cluster comes from.
>
> zswap's state and the cgroup settings can change at runtime, so
> evaluate the policy once per allocation attempt. Otherwise, a change
> between the two checks in cluster_alloc_swap_entry() could skip the
> free list entirely.
>
> Suggested-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

[...]

>
> +/**
> + * folio_swap_to_device_likely - check if a folio likely goes to the swa=
p device
> + * @folio: folio about to be swapped out
> + *
> + * This is a hint: zswap_store() can still store or reject the folio for
> + * other reasons.
> + *
> + * Context: @folio must be locked. Does not sleep.
> + * Return: true if zswap is disabled, or if writeback is enabled for the
> + * folio's cgroup and the zswap pool is full, the zswap shrinker is enab=
led,
> + * or memory.zswap.max is 0 for the cgroup or an ancestor.
> + */
> +bool folio_swap_to_device_likely(const struct folio *folio)
> +{
> +       struct mem_cgroup *memcg;
> +       bool ret;
> +
> +       if (!zswap_enabled)
> +               return true;

I don't feel too strongly about your proposed rearrangement of these
predicates, as I feel the function's documentation makes the intention
plenty clear. But either way LGTM, so feel free to add this tag in the
next version:

Reviewed-by: Nhat Pham <nphamcs@gmail.com>

> +
> +       rcu_read_lock();
> +       memcg =3D folio_memcg(folio);
> +       ret =3D (READ_ONCE(zswap_pool_reached_full) ||
> +              READ_ONCE(zswap_shrinker_enabled) ||
> +              !mem_cgroup_zswap_enabled(memcg)) &&

The only thing I'm wondering is zswap_shrinker_enabled. Yes, I
understand theoretically we're getting some batching benefits at
writeback time if we do free-first for these zswap pages, but seems
like we're just praying refaults will not punch holes...

Anyway, seems rather minor. Vswap will fix this all :)

> +             mem_cgroup_zswap_writeback_enabled(memcg);
> +       rcu_read_unlock();
> +       return ret;
> +}
> +
>  bool zswap_never_enabled(void)
>  {
>         return !static_branch_maybe(CONFIG_ZSWAP_DEFAULT_ON, &zswap_ever_=
enabled);
> --
> 2.53.1-Meta
>

