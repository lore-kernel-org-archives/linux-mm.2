Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 391C7606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 11:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAwSMqU8
Received: by kanga.kvack.org (Postfix)
	id 612C86B05B0; Tue,  8 Dec 2026 06:59:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C2356B05B2; Tue,  8 Dec 2026 06:59:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B8336B05B4; Tue,  8 Dec 2026 06:59:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C3D026B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:59:34 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 452DC160BE5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:59:34 +0000 (UTC)
X-FDA: 85520671068.08.1D45691
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 903B7A000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:59:32 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IAwSMqU8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796731172;
	b=InV6W+1o0F9Zzp6R3xitcGwwNZTHwmH0tLFNbS6fH1x+c/eirL7m7oBXiL3z8o9Avmains
	RauGuMGsGmFZ294BJEZKjDJZTmou+hLQ1sPOYf08P2JUexi82OxupvxSXQ42uqwYosYi+y
	puG2pUOrpfMAKfzKZP7QCYENUjbDGzE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796731172;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LruD/SPEk3ucgCrczmQv+m8UuEaUKjGgEKn2gvh21UI=;
	b=C7ttHbOR1UhEv6/r3Y7YHIGSQGJIBcy0BbcvSq/4LoRGsovXHpMi2TtcIUafC3VJMLyx8H
	gcT8qdvjkBdcDT+WnFLD2RYfnDMlXKxLVkbLVBbZVIy74HHmCRjd8TCKzsl7Shme8OcZgG
	tut0dLn/HNzECjwe0ApqRO3nBmTyDq0=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IAwSMqU8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 23E8D62552;
	Tue,  8 Dec 2026 11:59:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47C211F0092B;
	Tue,  8 Dec 2026 11:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731171;
	bh=LruD/SPEk3ucgCrczmQv+m8UuEaUKjGgEKn2gvh21UI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IAwSMqU85iiDDrXdOsn+t6Hd/ipS3jASBGHnwKYjwi4+7npC4CvRC4q6O8j12ruOI
	 XZN+IxP1A5XidyA2yCDbiN7llbRJXdQlAyy3lNQuK47A214S6rEvUW9sSzQLQnturI
	 7RKL6tZLo8wm4wMWDnO+LW3X8ZNknBFV+gH1CPu51RMaBHuljuGtzd8y/ER16tBrqE
	 A2Rcq7Ttb3BR5KIK6F3hQZ6OakEvGkLZka7PLKIFgzqrVc/tLnpaErPPkKigxqtZcc
	 u9RX7SZDfEA83RR7kxnTcCDn4FT1S4xOEwJKoz4cQqJSau6WEcbWoMXFZiXQyXXyF8
	 WFfQm8qIWw9bw==
Message-ID: <sashiko-outbox-256376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Barry Song" <baohua@kernel.org>
Cc: "Brian Geffon" <bgeffon@google.com>, "Minchan Kim" <minchan@kernel.org>, "Richard
 Chang" <richardycc@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Xueyuan Chen" <xueyuan.chen21@gmail.com>, "Xueyuan
 Chen" <xueyuan.chen@vivo.com>, "Nanzhe Zhao" <nzzhao@126.com>, linux-mm@kvack.org
In-Reply-To: <20261207115852.49249-6-senozhatsky@chromium.org>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <20261207115852.49249-6-senozhatsky@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:59:30 +0000
X-Rspamd-Queue-Id: 903B7A000F
X-Stat-Signature: 3pei14iup7dzay96ipaikuqkexbhjyph
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796731172-136479
X-HE-Meta: U2FsdGVkX1+GXlNrj4GODHC1pJ4k6be7o0h6u9Eq6ku+AmWIL2Kgg2jufh0TXX+Lc5KF9IuRMpj50VTP4wMjMewzoSMwc5qiWp5G0nuomo6MN7izcobQaTdQ/W9ZNRqE5bc/hFbAvxiMZsiygoNZLD5GMNsyhXDnKQaOHuYj6u0OM3nqHLQDc+3jzIT6Nx+3IkDpA0zEtKoktmOXWt9n7/PrqdRf1+nh8oQu2WC4IlYwN8pjo3eDuB4TaKXa6dfEhYzOAFRky9P6wWt4s56sMdKldNjWLtRijfKJK+OieXdVORUoDH7nmC2uokmhiYrh5kz4qGFGf3qafSUcaPWKButayPUJcDhUokeOK06rmjQjQkb9pegfw8aMN7K4k/DORL2Fj0Nhe2esmp7GA2zKp5JZ9ei0i5XCAb/5l6L6R6eDn/Y7EGPWbGCRn+NaxZCn8Ie9MnhqALZljv5LDG67Zjsv/W36yeKK7TmK777syLrnVjQyg3XNBqKNH5reMI2tazOsOrU7VhmzHdQadFnIvsZSi5FeKhi565gjcR7fcVJ5oiJNe0BPQGdbGMfM782t5wyyP5Oh4W9EvC665+2rgCL2/unOUgFgnVVF+jjG5qPHeqAY9xTfmEPuxzfOuUVaXXr7Qfmj8rZr4Bn0xB5cesjB1b8i8JY2FbS/oyvOQmXkk/wB32edqHY9MkHk5YW5n+HPsUW+RNRk+nVCFmdNu+V9+wDbRirELlxCBXgveqfVjomtCtzHtR3fgYtj3koHLpdLI47klf5N0Ntx3g/KUYqQd5RNIQ/x49ayh0TEKgOExaCb8uE62OGPvVInA8HQI6oIRtBOBad51PnElW/di2M2neq5Sm2PyvuOrspTM3ou4y/pRQH5SKYHzMskvW2mIovWeOoXND+6A4Rl+m9h7PrrvNEc/rjNEjcLEip40qtxXx9OrR7/uen6EKRrzgKzmXjxTJCDgMyxdjP+r2V
 3pkFj+j6
 7cF2W+BIllLv7Tb++RQsewwgAmtS5PjO4WGWPpVBEKMYJf337RiX2uScRAzc8vsVLGAFS2kJacNcOmyFXgtzpEY2RgJyRFV+HuRpx+igFntLsT1uQoIzTL5UlXS/FcMlW0dVpDkuPh85bZ4AGzr7sNKxBh1O2ojjYA102DYkqxfagExCdQ6X7Ybf+kMJ0q/rza+ovaePlPSrq/obqfGANVPU8ke/sAny1f7ZZaZ3E59sLLkvlv0yzsY8DVmg/CikTA4DZfUFgEyOPywOcnPb7i2E9U+aQsZTPdCbb14tjNvOhjafIdOed8iFan6UNIHJpmZkxiTDsepaSF8Z0MP6ibZvXVWl49psNhT96MoH+isOK2RqnelOZg4EVqsEorvs4DXBL/FPny2TZGFu0OF5CTnT3XjO0l1hp4kaqoTQTRl5s+5Ef7bTBfhZ//bad9FzwC1WJL/CudxVF0Iup7INSFjeHLGF0d4THsGqt+hriURt+2pXD4OsbYRzR+VgE4hDdgk2fAIUhefeIiulGUqV2hmNU8BhvB26Yq2E+ZH5oga9dSrLHS9CM2iRgKHWK6bAys3fX7Zdq+KQ5iP8/dfgO4fAbS9y9k90ivvGBetVX30LwmjWNIuL2p68yGZ3B+OijI3/eN/mVZZufeFg72zx0CifT/qheTgPilsf88SvMdVnYcyAiU/CwpGcjLZKTWIoBCCzgRkReYFFFMSSV6UBB8yXofNBQAYV8MXWaoQyd1t1Dhyk0RGVNLiUTK0Cq1WLQjSaaw3rFfXiz1nVltrL+OF6rssTqFVkbH0HO0i8i5RA0iJjTOKBnwrRM6CdvPjmsiQGIVihMbU7AGLMudyrDNp/Xjw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: zsmalloc: async_compact_pool() drops concurrent timers on
  no-op runs
- [Low] zsmalloc: TOCTOU in maybe_schedule_compact() arms stale
  compact_work
--

commit 75a39571d7465369345f18dea3abc700ff365552
Author: Sergey Senozhatsky <senozhatsky@chromium.org>

zsmalloc: back off deferred compaction on no-op runs

This commit adds exponential backoff to zsmalloc's deferred compaction
worker when a run does not free any pages, resetting the backoff when
compaction makes progress, the pool empties, or the threshold changes.

> diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> index b093d72d9ef3f..9e020a7518529 100644
> --- a/mm/zsmalloc.c
> +++ b/mm/zsmalloc.c

[ ... ]

> @@ -2162,6 +2164,8 @@ static void async_compact_pool(struct work_struct *=
work)
>  	struct zs_pool *pool =3D container_of(work, struct zs_pool,
>  					    compact_work.work);
>  	unsigned int threshold =3D READ_ONCE(pool->compact_threshold);
> +	unsigned int shift =3D READ_ONCE(pool->compact_defer_shift);
> +	unsigned int next_shift =3D min(shift + 1, ZS_COMPACT_MAX_DEFER_SHIFT);
>  	unsigned long total_pages;
>  	unsigned long pages_to_free;
> =20
> @@ -2169,21 +2173,30 @@ static void async_compact_pool(struct work_struct=
 *work)
>  		return;
> =20
>  	total_pages =3D zs_get_total_pages(pool);
> -	if (!total_pages)
> -		return;
> +	if (!total_pages) {
> +		next_shift =3D 0;
> +		goto out;
> +	}
> =20
>  	pages_to_free =3D zs_pool_can_compact(pool);
>  	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
> -		return;
> +		goto out;
> =20
> -	zs_compact(pool);
> -	/* Drop any timer armed by concurrent zs_free() while compacting */
> +	if (zs_compact(pool))
> +		next_shift =3D 0;
> +
> +out:
> +	if (next_shift !=3D shift)
> +		WRITE_ONCE(pool->compact_defer_shift, next_shift);
> +	/* Drop any timer armed by concurrent zs_free() with a stale shift */
>  	cancel_delayed_work(&pool->compact_work);
>  }

[Severity: Medium]
Can routing the non-compacting paths to the out label drop a deferred
compaction wakeup for a concurrent zs_free() burst?

Before invoking async_compact_pool(), process_one_work() clears
WORK_STRUCT_PENDING_BIT, so a concurrent zs_free() can arm
pool->compact_work while async_compact_pool() is scanning size classes:

CPU0                              CPU1
process_one_work()
  clear pending bit
  async_compact_pool()
    zs_pool_can_compact()
      (below threshold)
                                  zs_free() burst
                                    maybe_schedule_compact()
                                      delayed_work_pending() -> false
                                      queue_delayed_work(...)
                                    (further frees see pending)
    cancel_delayed_work(...)  <-- drops wakeup for the whole burst

Because subsequent frees in the burst return early once
delayed_work_pending() is true, cancelling pool->compact_work at out
leaves the newly fragmented pool uncompacted until an unrelated future
zs_free() hits a compactable class.  The same loss occurs on the
!total_pages path and when a contended zs_compact() returns 0.

On non-compacting paths, leaving a concurrently armed timer intact (or
re-arming it with the updated delay when cancel_delayed_work() returns
true and compact_threshold is non-zero) would avoid dropping the wakeup.

> =20
>  static void maybe_schedule_compact(struct zs_pool *pool,
>  				   struct size_class *class)
>  {
> +	unsigned long delay;
> +
>  	if (!READ_ONCE(pool->compact_threshold))
>  		return;
>  	if (delayed_work_pending(&pool->compact_work))
> @@ -2191,8 +2204,8 @@ static void maybe_schedule_compact(struct zs_pool *=
pool,
>  	if (!zs_class_can_compact(class))
>  		return;
> =20
> -	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
> -			   ZS_COMPACT_DELAY);
> +	delay =3D ZS_COMPACT_DELAY << READ_ONCE(pool->compact_defer_shift);
> +	queue_delayed_work(system_dfl_long_wq, &pool->compact_work, delay);
>  }

[ ... ]

> @@ -2218,7 +2231,9 @@ void zs_set_compact_threshold(struct zs_pool *pool,=
 unsigned int threshold)
>  		return;
> =20
>  	WRITE_ONCE(pool->compact_threshold, threshold);
> -	cancel_delayed_work_sync(&pool->compact_work);
> +	disable_delayed_work_sync(&pool->compact_work);
> +	WRITE_ONCE(pool->compact_defer_shift, 0);
> +	enable_delayed_work(&pool->compact_work);
>  }
>  EXPORT_SYMBOL_GPL(zs_set_compact_threshold);

[Severity: Low]
Can maybe_schedule_compact() still arm pool->compact_work with stale
parameters after zs_set_compact_threshold() returns?

zs_free() calls maybe_schedule_compact() locklessly and preemptibly,
while zs_set_compact_threshold() unconditionally calls
enable_delayed_work(&pool->compact_work) even when threshold is 0:

CPU0                              CPU1
zs_free()
  maybe_schedule_compact()
    READ_ONCE(compact_threshold) -> non-zero
    delay =3D 5s << READ_ONCE(compact_defer_shift)
                                  zs_set_compact_threshold(pool, 0)
                                    WRITE_ONCE(compact_threshold, 0)
                                    disable_delayed_work_sync(...)
                                    WRITE_ONCE(compact_defer_shift, 0)
                                    enable_delayed_work(...)
    queue_delayed_work(..., delay)  <-- arms work after disable

This leaves pool->compact_work armed for up to 80 seconds after
zs_set_compact_threshold(pool, 0) returns, violating its documented
guarantee that pending work is cancelled and causing a stray wakeup.

Under the same interleaving with a non-zero threshold update or with
async_compact_pool() resetting compact_defer_shift to 0, CPU0 can queue
pool->compact_work with the stale 80-second delay, blocking rescheduling
at the 5-second delay until the stale timer fires.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115852.4924=
9-1-senozhatsky@chromium.org?part=3D5

