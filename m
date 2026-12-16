Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C28D606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 08:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFswlznQ
Received: by kanga.kvack.org (Postfix)
	id 815FB6B05B4; Wed, 16 Dec 2026 03:43:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79F666B05B5; Wed, 16 Dec 2026 03:43:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B6726B05B6; Wed, 16 Dec 2026 03:43:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3A8216B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:43:41 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8EF8F160935
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:43:39 +0000 (UTC)
X-FDA: 85549207758.04.FCD795A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id C34434000B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:43:37 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aFswlznQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797410618;
	b=FNDVteq60Bjhw+Ja4chrWORQjxGBfHfe37ki3i1jABhnPNMbI4yq2KDl1agpASovsdrOci
	lMhWCKzZnS0lYb526la7LNBJmoTl5LWW+6mwYMYj2SYpTYKwZ487c7JJA/WtobV0IHLI1b
	wk/zvCT6I/Q/3u35y3GfTpdyv5eVEWc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797410618;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C5KbccuQDqO+Cfq70OQpNYcjigdQfxGfOlN8NoqFXjg=;
	b=xhGeKqMiJYXgE9GbSfKpGFx9oa2Z63WwKWUQYpKsliAPXrcsVp27HE7dl8CY4Rx4SdU4Fz
	y0HoEZyr0TKuA3kpPDZNlXkg59DKm0MfVOiaK+wuHVFzAhGZqBkk379sp1VJBGDd2xKCEH
	c3Hy3kdJ+KqprcCSYW21dhWXoPm+4iA=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aFswlznQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F17B9405E6;
	Wed, 16 Dec 2026 08:43:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47AA01F00936;
	Wed, 16 Dec 2026 08:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410616;
	bh=C5KbccuQDqO+Cfq70OQpNYcjigdQfxGfOlN8NoqFXjg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aFswlznQ51n9HLkBjPy+ldE1Wpyh7JIB70ZBRm1pmbELzmrHG3FTF2FdN2sFclfDW
	 /rm8hAzTozoN2dig3bf7wG/BmQjZ1odFP7lEhfoVYAhixWcAzy2zUvqeAHWS9fC7Dk
	 qwjiyDAYHuDRYYCeHqjamOyOhfYEkaThrGWQPDJXna1/xH+Zj6XU1KqcT9+vI8r40g
	 PDDRfZ9ktJ6FylZ6cKC6rGuOHXTF0ltDebu7t6h/gXKb7aGn2+dfjDehaJRnOUKFyH
	 oHKTpPTqOFE1u667TiK7/9XiNnGhKqZWD3UciUbX/bdwsp6jmKfn8F5fZRUB/LlY1s
	 FciolCwsFmrMQ==
Message-ID: <sashiko-outbox-272550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 05/10] mm: zswap: Batched entry initialization and
 xarray stores
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261215084216.426-6-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-6-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:43:35 +0000
X-Rspamd-Queue-Id: C34434000B
X-Stat-Signature: 4beo1xyuq365upm6hdwh3t8qkd7c19yy
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797410617-92731
X-HE-Meta: U2FsdGVkX1/t9idvi6UY47haUDDoEIXuFZ+2x4AvflGbNc8JApyvTVHmOLqZZo7khiYZ3g4LdnAK7Iq8OBmt+ax14WIBceCqxNpYthdWhGnV8iCRrwKQqfgw/u0h5SL8lzccIJJL2SCiTY7C+drdmhp7HDbo+Xx2vPYPJN/IQJ5Gzx/MES04Kp+EiCr09MnvH3sdyaD6D0BP76QpE3YnY2wGgm/aVBuA30S3ZyofY92FZbyHpRHYHHAbOp+VEvC9LiaqiyTTKPp/v3dKZN6kGjCNAqGavhPCDfESj1404ftdqvCUSjcKuPOHahi1ohv+DxsJ+kFnn12dhZVkzqprTzfwF6IzXlmPFeqr/smttOhoN3Az7rzsdzq94r1KRG0iHH1Z2hG1W+yh225ARsDtxSn8uq9Ps9q0327JWoxUYvRadaumEn/9WvzUVXtN/6Tip0dYHeY24hkbdTGukMh7MtUYmAlWaBQF6t8P4yp7psm45WFLXdV7ZezLeT6jWUixDqM5WcRIhR2t2cNU5gcO9h+KR0ziGZYb30EDJp5JAUSrPMoxbZTTRCX+I8a/B3VggBXAnf0aL+ReOSYTVbIBAitEHZbsOXizPZyz6JDPgI3qcjwtsHGkOTVayVf0K6GkqynZqEOVJA4OEM4z22D/Klk2AS5Ym+KC8XCs9WzpsGg0MY2AnMzg6xUcc5wjRy8nSmJjK5j+SDxhWXiHAZ5ZbehI9goslrsHEO20dIiZ8YLudtGAE4OJk6cL064nLAysmrHiTM8FpIEq4RcJrUgtYeEDnJfEwyrxFG4VYQ2Qgl/sEeXfioIOqW27TVErRB2bwoJ2ZlcrLr3qM6s9fJXFigzFtMRiRhiMtYRyih1x9xvFx5EHAkvV0pzi9Bz7VLnkxoLKVPeKSvoSOqNHQiOJPMk1hosACX1EewNXcwu690qNJPprrvMULmhjzXLVaTBQ8PPcCgOgZUfgqa137KO
 Qda8mW8E
 EIT8Y0Drtz5XPbLURwyFfiFXosUjBNjqS13OnceZbBPghcx0/MhjbDrweHeDpvIQWBTvtiezRuMFwJhGZSQ08+vGPBPUL/M6lzBlgqs6TSsbQimEnJ34/bOzlO8pBqWoZ3QPPpAygPSgnCAmKDXTSYH35ewPtkfOvujkDsW4s7N9qMb9CFw8yj5uYn4F1aUgUhAm09PV4JceUeySCYuO/drPh1DDuo5RPA4RmoV+RPS6N8TJLdlOvaBpkAfewJ38k2vYfuohcNSuTkUXoosWLrbcI5WGgD4WKWoh4+3NzOuy7X9uY5oeTmBa8jwoPoeyCwTWHHP6Bai2LLtCEMGd/uH3yCTvdYlYSCdvcdTsENS3epGfsklnd3xVIAi3gJIcZsNDW2sfOeqEKX38SIJihPnbLL2SuC2IuQtNh6MNXbKwlXAL9Xfs8jVhxtGxv24GG9AGvlpSo+VKBXin8Er5EwjCW65SeVYqmqxo2YWhsbN8yIO/yNl1d0vpS+M4Bx+KqiihWsAeld+MXo5Ygc8LV41G1o4mgTzBjFJ3h6x4n1R93sjvLAmMRIYaDnIk8gDdaCZTp3uysctLuzy7mFElFbGG+1xNakcJZghUryZEI0VH/cBArjipvGbsWGtxe47ORCYmnMLPjhzNfLNPpffTxinwnCUcJdbeKUj63590SQjbkTaM/VVFxSBXPSWFDvB59Mzj884i1SiNIDgHvwktLtnldjb7YubbVIy4AzxbSNG0C/zAMq5hG1QmxiCJN+F4+7oxTVALKQHk1WVXcZHBZjyZwUQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: zswap: undisclosed xa_store() error-unwinding change in
  commit message
--

commit 4c91bf08e2764d5c340f120fa1dc24735b376d93
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

> mm: zswap: Batched entry initialization and xarray stores
>
> Two other phases of zswap_store_pages() are broken down into
> routines that work on a batch of data when a large folio is being
> processed:
>
>  zswap_init_entries()
>  zswap_tree_stores()
>
> We thereby keep the working set for each of the core store
> functionalities (alloc/initialize zswap entries, pool/objcg reference
> increments, objcg charging) to be focused on a batch, thereby minimizing
> cache evictions and benefiting from cache locality.
>
> The struct zswap_store_context is used to pass constraints and data
> among these batching components. The resulting code is highly simplified
> and maintainable, where each of the batching sub-routines of
> zswap_store() can be optimized modularly.
>
> Performance validation with ZSTD on Intel Sapphire Rapids:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D
> usemem30 with Silesia dataset at 100% over-commit:
>   usemem -w --read-silesia -O -b 5 -s 10 -n 30 6g
>   Cgroup memory.high: 90G
>   zswap max_pool_percent: 50%
>   zswap compressor: ZSTD
>   mTHP enabled: 2048kB
>
>                          before          after
>  ------------------------------------------------
>  Workload metrics (Average across 10 iterations):
>
>  Sys time (sec)      3,731.5372     3,710.4901
>  CoV Sys time             0.63%          0.69%
>  Throughput (KB/s)       63,260         63,705
>  CoV Throughput           0.71%          0.86%
>  ------------------------------------------------
>
>  CoV (Variance):
>    Coefficient of variation (relative standard deviation) measures
>    spread relative to the mean rather than statistical variance.
>
> Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

[Severity: Low]
Should this commit message mention the xa_store() error-unwinding change, or
should that fix be folded into commit "mm: zswap: Batched objcg
charging/referencing and pool referencing"?

The commit message describes this patch only as a refactoring, but
zswap_tree_stores() now rolls back [0, store_fail_idx) from the xarray and
LRU on xa_store() failure, and zswap_store_pages() frees all batch entries
directly instead of leaving them for zswap_entry_free().

This fixes a bug in commit "mm: zswap: Batched objcg charging/referencing a=
nd
pool referencing", where zswap_entry_free() would drop pool/objcg references
and uncharge counters that were never acquired.  Folding the fix into that
earlier patch would also keep the series bisectable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.426-=
1-kanchanapsridhar2026@gmail.com?part=3D5

