Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DD80606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2avK2LF
Received: by kanga.kvack.org (Postfix)
	id BDCD76B05B2; Tue,  8 Dec 2026 06:59:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B8DCF6B05B3; Tue,  8 Dec 2026 06:59:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A7CC76B05B4; Tue,  8 Dec 2026 06:59:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 484C76B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:59:35 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5F36AA8AA7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:59:33 +0000 (UTC)
X-FDA: 85520671026.08.684221C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id B06B5140006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:59:31 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a2avK2LF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796731171;
	b=hshpHMh9W9qX/URBXg3ArmrvGNpbtwaS1OSglQ/C4TWOy9edtHNArZMLtjBD8/jWF0GLwO
	0gbAhP4p5vygZ5GMbLNPjCFB2IipUrhub1ZW2UaeU/9jEKCBQWcrDonM2VBAwghYbNy7Sn
	eDMpzSAF/c/kIqqhZDbgOUzZHXpIvvE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796731171;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5C9di0mot75blEEOGmKaNB5MrYejfrgUbmLFPdHaFjg=;
	b=AGZqV+vBKWnd2kqTi/GPwzh0X+3tOV4ux9XlM6PzArSxpuNfRtUSKhEntYMGVW+Yc2yS/a
	ix4S7k38uZ80G3aTx8jJgjLwbZ89FQu2kEB7/Oqf4vY4rtLuPEOAHE1jyPNkr1cvwz8GGk
	MYoHW9KCkm4sRQ3DkBOSKI8LPrZgu9k=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a2avK2LF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1DD376250E;
	Tue,  8 Dec 2026 11:59:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43D1F1F0092B;
	Tue,  8 Dec 2026 11:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731170;
	bh=5C9di0mot75blEEOGmKaNB5MrYejfrgUbmLFPdHaFjg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a2avK2LFkIPkC2fymNjro79ySalBtCtvfxwVPslXv/F34OVWpni4+ZoLKIOVZDgtG
	 cn3cbQvwNOu49jYAy4lWpJhh/Cy5h1ncJFocWDcZfKZ9DZMu3cceBDRmZqSoF6Yn8a
	 UWsjPE7c35QaQHM8QC1ApnJwUsJ6HlE7+EdNYDfE+gC+BnVxze+xq4fZGvrZOBupne
	 sSHk3103WjRQ+6YWCpiU9rqQ9wnbrKbSv+hxfda+3o9qDRIwuvahnCkVneTa/XVHW8
	 RkjO/SgquyE85koJCtel02wwmSxuFHFNeAzrn3ZKvKVDE2bHVaaMmNeviHMdSqNSWN
	 M+Hz2Cx1PM2Sg==
Message-ID: <sashiko-outbox-256374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 3/5] zsmalloc: add deferred threshold compaction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Barry Song" <baohua@kernel.org>
Cc: "Brian Geffon" <bgeffon@google.com>, "Minchan Kim" <minchan@kernel.org>, "Richard
 Chang" <richardycc@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Xueyuan Chen" <xueyuan.chen21@gmail.com>, "Xueyuan
 Chen" <xueyuan.chen@vivo.com>, "Nanzhe Zhao" <nzzhao@126.com>, linux-mm@kvack.org
In-Reply-To: <20261207115852.49249-4-senozhatsky@chromium.org>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <20261207115852.49249-4-senozhatsky@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:59:29 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: f8xpfh5w14q8k95u56sodk5wo3s8d9qg
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B06B5140006
X-HE-Tag: 1796731171-968009
X-HE-Meta: U2FsdGVkX1+wkTV4sGU0SdNAd58qA3aW8HfWZtjG1OBrn6y7OhEgxLnDELDb+A33IeV4lHhknHNFIvGhIw+/Ioft1fxgQlQIjx+s6pgIP0t6UVn5IoBLUzx18Rs7UWVozoggKFSvix0HuJ/rf7/ax6CRpvV1AqxMxsyw7e1Ff/eKh+VrJSdIhbWd6SpJdxW99QnENM2zisJXMKfPtIUh+tqXbzKFBfEQUeLuZ0JtbirqS8fNfFysndMUVFtpUg4OUX5WA5RhX+7TthqPxw5WdSRrT59x2nSlso/DyMShfA6/vJPhJOSpilwQWROcZ/t1cX2s1+ajG4T6lrJjetk2tc8MJ5fob1i9yV+lFlPtvrf+WrL/582izIwC2OnSF6hY7Gux8FAwWyqq3dLJ08Z1SOUdcQ2M2XTTPfNOzoSMupjWWF5OYXGeDAPudSFM1Kl6mU6QteLpq2+Gmv7y39H8cvp18cGh9hhWJ1OmX9BxpGSqG4nXjn7uGd7lFnfePwS/6AYdyvHJbCu9ca+cckbj8xldXZeLA9oQlwS4LKK7iSsUq/eaG0lft7DSKWGuXoFhWo2wXJ9hKLY84sEZLq7RsneBsNweAcU+QV6h9dQrGsv2BgD2YeIC7rzlj7i42ij+LafjeD3RSHwmInRu4GJKElzXofRmmMiHF/JgQlnIjZyOfQ1TOtgr/mpOepwIxOjxIt2LMa4NF3jkPcLSMtmIzpni0T72ZmdaXbbogGGvfIGTFnTGUofkfN3RzlzQkG1ydXl63Ml84WjY9JKv81TEHbmRBSj0oSOMRSf4WvyYhPfLZSEUU1ZQpZcrVtLvflWJCu5ErJAjR35PwJv76Lg+ZChzQdgsFs006VFDXSYHSWWbnIRZD/o27VKCKqJvHmzXW6fYHsl789SyDlbpaM3s8An6AhNyiaEmCtXOpg4gEnPAycMceuvTsAj0C//jBzQRwGxoOtrRqrVN+/qVZsc
 8sVLASbr
 j8bR5Q8u36N0adq+X13ZVf5LPcOM4S3Sh46duWxb/WRrCapHlyhLz1dQ3WOgtupHz5DS8bucmDacRcoPuJkMt+ZHgindYNx+S1YbnKZbAxABt130EkhTotbSfPj4QV4qQpY86DFOuHFYbvRkcDDgJm3hUB5fTiDxigNF4Gdx0Q/qkxIXtTR43zEHjvPnPYImbc85Y4UuA4OEEnRpITjbtL9saDhkjZxR2gWlBz3VRR+LO4+xfq+DvouJ4v1i39erM3DIE2BwPcKF8x1jOOB8l+dZddN7zv/uhw2Q8yOf13DLwIzmgcjXXnPS+Er3CSqiRZouZUuTiCuOZ0LLypcrkR8xdGdpPCzofMHoC7871Kudgp6tXWEFXfQP8E0+Sv5s/GeSt2Mf5+9/T+rOAq0sx2g6IIl86TmQ0k+tidAS3P2WmnFqujKPPwk2vUrIDdoJfFSHWEBmtFIoOxwFYmGRZEyN0WNCEIQj8ySZDNzIfvDKTmTfQnTv2lcbapme3VByRLz7lbX5Sew7YWBFPDqUGOB2i96wKJYozAnwjxaYPuzre86rT5nuXEr0JhnHtMeh+LygSRrnRBD4AbQgdL4PJuzIDiEtaDBGh5HjB/KXjyFBGGb5K4gA8gE7ABEAmGkEaxf5XJuvxhvc0OIFoYrbS5VxyzIpGow664n7JyJfIXKudBiQj3GcVN91pCbpyXP09uusf1lUwyfVq+ntGz28S/sXQYoLrJ3d5cRCvBksigh6V9teKDX6lOZauVQkvx9tmTRuAOUhcjKT19YiqPpGPYKO0dLLDgSrcwiDwk3/3tGwyhBuV10jaT9SMtTpG4AFNEK55IngixC7qAGkobMWYFvbq44Gz1dGjY8eMLDAP7IKDN2oOMPt+/17H8YWnuYxRHAhiiCIOR6HkYvw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: zsmalloc: async_compact_pool() cancel_delayed_work()
  drops new timers
--

commit 679a37605cea42198933fce1a346e07620c7795f
Author: Sergey Senozhatsky <senozhatsky@chromium.org>

zsmalloc: add deferred threshold compaction

This commit adds per-pool delayed work queued from zs_free() to compact
fragmented zsmalloc pools once reclaimable pages reach a configurable
percentage threshold.

Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6Ok=
fEfsmJHzDHLPS3FCUQg@mail.gmail.com

> diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> index c0bad8214853f..b093d72d9ef3f 100644
> --- a/mm/zsmalloc.c
> +++ b/mm/zsmalloc.c

[ ... ]

> +static void async_compact_pool(struct work_struct *work)
> +{
> +	struct zs_pool *pool =3D container_of(work, struct zs_pool,
> +					    compact_work.work);
> +	unsigned int threshold =3D READ_ONCE(pool->compact_threshold);
> +	unsigned long total_pages;
> +	unsigned long pages_to_free;
> +
> +	if (!threshold)
> +		return;
> +
> +	total_pages =3D zs_get_total_pages(pool);
> +	if (!total_pages)
> +		return;
> +
> +	pages_to_free =3D zs_pool_can_compact(pool);
> +	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
> +		return;
> +
> +	zs_compact(pool);
> +	/* Drop any timer armed by concurrent zs_free() while compacting */
> +	cancel_delayed_work(&pool->compact_work);
> +}

[Severity: Medium]
Can cancel_delayed_work() drop a compaction timer armed for fragmentation
that zs_compact() did not clean up?

process_one_work() clears the pending bit before invoking
async_compact_pool(), so delayed_work_pending(&pool->compact_work) is
false while zs_compact() runs.  zs_compact() makes a single descending
pass over size classes and never revisits classes it already passed:

CPU0 (kworker)                      CPU1
async_compact_pool()
  zs_compact(pool)
    __zs_compact(pool, class_hi)
    ... moves to class_lo ...
                                    zs_free() on class_hi
                                      maybe_schedule_compact()
                                        queue_delayed_work(...)
                                    ... rest of burst coalesces ...
  cancel_delayed_work(...)  <-- drops timer for class_hi

If the workload then goes idle, the pool remains fragmented above
compact_threshold indefinitely until an unrelated partial zs_free() or
manual compaction runs.

The same loss occurs if a concurrent manual zs_compact() already holds
compaction_in_progress, causing async_compact_pool()'s zs_compact() to
return 0 immediately before cancelling the timer.

Removing cancel_delayed_work() avoids dropping the follow-up pass, as the
next async_compact_pool() run already rechecks compact_threshold before
compacting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115852.4924=
9-1-senozhatsky@chromium.org?part=3D3

