Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7B71606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 08:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6gS3GvM
Received: by kanga.kvack.org (Postfix)
	id 2449F6B05B2; Mon,  7 Dec 2026 03:49:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1CCC96B05B5; Mon,  7 Dec 2026 03:49:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BCFF6B05B7; Mon,  7 Dec 2026 03:49:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D1CFD6B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:49:42 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 506E01C3988
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:49:42 +0000 (UTC)
X-FDA: 85516563804.30.BE1A3AC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 9626920012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:49:40 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I6gS3GvM;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796633380;
	b=30GbYE5z9JJAW0jkCpNi/ka1diDICQ2qSPCDmFa34l0+NuNqtl85Sfric6LrplTZC0cvgr
	p3TR+/+5I6DNbsTChVyly+/SfP/pNePppceQZDuKkxbh0mgGPjHL6Z4ifJZKvfiLpwv4C5
	6bMkgH/eL3coqAkbmOiK2y3wCoq11Xs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796633380;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zRb6VY8lDYXLCy/IPqv5nA+hnE05IjMGZJavdDD9A+M=;
	b=AkmMrQnPgPK3a7WmWM5575d5ctS09PzLjyD13aIpnE8wsCwtS3As9eefUJQCirrBikDW7C
	NFyuH+5AxNPIbYuxHNYXScKa+lZZQy4FdzJ9QMKtmlhnTJyI7KotkPdU6CVk3KqPBzj/H9
	NM+BoCDspSy7n8LHuvaiymgXxQ5MPYo=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I6gS3GvM;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 97FE14245B;
	Mon,  7 Dec 2026 08:49:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0940F1F00936;
	Mon,  7 Dec 2026 08:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633379;
	bh=zRb6VY8lDYXLCy/IPqv5nA+hnE05IjMGZJavdDD9A+M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I6gS3GvM/CnJI6pGwEbySUQo19JdpxbLIUXHtEYrW8oN1inrTpAJ0adLKqbEbHaWw
	 M3ojcRg/1q4J92LEXyXKjkEgLRNvwLRrRiIxwEij77AI5Yi7T47tqyi3zymDiRM+kW
	 8wtdIOUxfJKSwoM/0VuK19cesuf0V5dF0CfceJuAxNQ23mYNtaHFVSphyr9IilsRBx
	 DB9XWGbcICJz0ZjbvCicUsVry54qPrVDigQARrMmanWyJCjM09OBUn3WPWV09XW0YR
	 oRuzve9nq1/dzjUglwKVugQCPqrSGuamLXqwKDRdV+cjMWRfqfaJkYXRWsJ4gsIDc9
	 YhL8RjnxSeTyg==
Message-ID: <sashiko-outbox-253627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Barry Song" <baohua@kernel.org>
Cc: "Brian Geffon" <bgeffon@google.com>, "Minchan Kim" <minchan@kernel.org>, "Richard
 Chang" <richardycc@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Xueyuan Chen" <xueyuan.chen21@gmail.com>, "Xueyuan
 Chen" <xueyuan.chen@vivo.com>, "Nanzhe Zhao" <nzzhao@126.com>, linux-mm@kvack.org
In-Reply-To: <20261206084905.2849666-6-senozhatsky@chromium.org>
References: <20261206084905.2849666-1-senozhatsky@chromium.org>
 <20261206084905.2849666-6-senozhatsky@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:49:38 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 9626920012
X-Rspamd-Server: rspam03
X-Stat-Signature: mukgsrke9hmiakapwu59a17ti6u3oae9
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796633380-936400
X-HE-Meta: U2FsdGVkX18DhToX+0T7HDZ5mMK0v3ib5GrA1RFKB+1oTMVL5jBT70dITX7pv3/DVoQsPRyYvZfAHNZ480zT6aYQQe/FzRcY1op6ox0RS+LY84/hDoNJslC9WE7APy9fuVdss0KHWAJGHdwUFEdBRV+l6Gl9eaFSafaDqYsEnnYEKRw5g70R1bhgR0Osmw12176d30g6cLuwV38jcBKYXb3CZWwcVK9QoBGpPl2e2QXCILpkbLVKr64o7rC5wCsboBiYxBSGDOqlbE8g26hrSSbnEU1nYpGYZIGa9QUQbrHXrhnlNKb/hY19Gwdi5JhVmTqiHUjqwNkbA5dM09q0YkwzqZVzIYMeoD48x4IoUYT7L3EGpbKkoevecJkcH133u6oQSkSUwG/iLWRH7Lu+gZR1mC1U2gUKMZ3I6KdTmshkfEb+O8K9aL0/lfeGQbdjvY37K3VKVYQHHU1tV+Zhi33Ui3wHTy4aRUBT1sy/YSTQhZGxF+f+eGd+SpOForf43ZO9ThKvA5FL0xkBuCPz8wqW3gY5qT+nQkj1AxW1X2BcovTy1NqcgcAHuVRy+dIHVui7JEUrbnwOyuxZ97oUJR5Wrx/9+P4alj0zXA+Op7zX5Xavnay5/EFGTCMHeenfcuXFgDKpMHqhdqWQiUXHxbIU02SrCeYq0E720TgUMUknP+ON5UH//0179mYqFFaUwVMa3qwzFwgHsPxByUcQ6toSc6wL5TdHKw1w72da9IVENjH+L4S0MW8zXyEJxj17PNstwr/emahH1Ig+XM+94RINu9Nx+dItfF4pk+MZHppqaZ3Jjv6CaMl7vj0FQR3EtBZul24G8+NGAAbuENwqeDopHvpo247+48DtjGy3ze9WOVb4Spo95YtSW1eIsYOQym9HUlO50+0zdUFsNHqt3zYbSmKd2puVXh22+h7MYIXlQ3jhEcCuhyNBym57MUwJSUMuoGcURyU4qVVQcCs
 xviV6VRq
 RRbqiibNrM7BrtdwFJrnP4J7nuoKWx8QBP7CYVy35zZB3D0u/yglAWIOaFJ+eYKOhH8CzipeCgNEIC1cYW2ERc3DSYpUz9v/USny96kR8sCrVtF7hxbcgN6EyQ59CnE6+/dVo8IPi6BUSLRj8CNTXfzzXN7L8h6EM8ki+EN5GDkj7Zk2ClxWszro2l1nIzHXQEWSVmd26jpL/0ingqy2aY7NT0tN6cGqqs0DG5+xt+o7OdWE291px9RJYbmZz12IqfxYBufEecVTINl+ZNxywuPBxjbFm70NnwGgSLxpfuuDkYDHFasXgfnmnrG3peRYQ6cm7LEpZVuHM3QZJoua86rKeufnQmUeNlOW0TyCa0qajvGK60Sr2NCRIPeahVi5j0OlTHZLY8WmVozOSel41ToiVenzTPvKEMGHnYa59owia2zT+8l5LEHtgmEJJKK1OtG3T0e4MPEYyHnk5vFFMdtTC7WGcghaKTPxDoMivQbyPoOcaxZdGlc5lYOYa/+FnRqaCMHM65BfAmaSDYlLjnQeQvlYNbCB9Cvb8SFvgqaDp/ibywu96CCSnnx8jiuNy0YXhdoAwIt/34LS8ExnrrwhUKa5rj6bHLwU65LDnJWiHCZax4G6zG9LPh+I971DgIEDPRUIVdNQwcQlukRNNKg4VmNxHF3Z8dgCaJAUBQdlXQGrgoIlOt5O03R8I4RCOyO9rnYSEX52yjvsQx5WN4lhv3kMnZp8UogLrQ+VPgpnv+UnFyiZR+ovD4V95Res4ZNKDkEuOdwvjnZmhfwYnHyO0zpERquW+pNv9GE1wnQCQmKq8NarZMELDCO6Qi+V6Tdn7oDNunyLPx7a9lgFVf135Az/dptqM3yye25ZxfEV3ZfFkBq80vqW1dS5kJB9XF3JEf77Gp9+FuCo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] zsmalloc: zs_free() during async_compact_pool() queues stale
  defer shift
- [Medium] zsmalloc: zs_set_compact_threshold() leaves long compact_work
  timer armed
- [Medium] zsmalloc: async_compact_pool() backoff clobbers
  compact_defer_shift reset
- [Low] zsmalloc: TOCTOU race queues compact_work after
  cancel_delayed_work_sync()
--

commit d175cc7853ff2adc9bcbb26891f6676f09920b5a
Author: Sergey Senozhatsky <senozhatsky@chromium.org>

zsmalloc: back off deferred compaction on no-op runs

This commit adds exponential backoff to deferred compaction in zsmalloc,
doubling the delay from 5s up to 80s on no-op or contended runs and
resetting it to 5s when compaction frees pages or the threshold is
changed.

> diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> index 3de59cbfa7628..4b9a1a96214ec 100644
> --- a/mm/zsmalloc.c
> +++ b/mm/zsmalloc.c

[ ... ]

> @@ -2162,26 +2164,41 @@ static void async_compact_pool(struct work_struct=
 *work)
>  	struct zs_pool *pool =3D container_of(work, struct zs_pool,
>  					    compact_work.work);
>  	unsigned int threshold =3D READ_ONCE(pool->compact_threshold);
> +	unsigned int shift =3D READ_ONCE(pool->compact_defer_shift);
>  	unsigned long total_pages;
>  	unsigned long pages_to_free;
> =20
> -	if (!threshold || atomic_read(&pool->compaction_in_progress))
> +	if (!threshold)
>  		return;
> =20
> +	if (atomic_read(&pool->compaction_in_progress))
> +		goto backoff;
> +
>  	total_pages =3D zs_get_total_pages(pool);
> -	if (!total_pages)
> +	if (!total_pages) {
> +		WRITE_ONCE(pool->compact_defer_shift, 0);
>  		return;
> +	}
> =20
>  	pages_to_free =3D zs_pool_can_compact(pool);
>  	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
> +		goto backoff;
> +
> +	if (zs_compact(pool)) {
> +		WRITE_ONCE(pool->compact_defer_shift, 0);
>  		return;
> +	}

[Severity: Medium]
Can concurrent zs_free() calls arm compact_work with a stale backed-off
delay while async_compact_pool() is running?

process_one_work() clears WORK_STRUCT_PENDING_BIT before invoking
async_compact_pool(), so delayed_work_pending(&pool->compact_work) is
false for the entire run.  On 64-bit systems zs_free() does not take
pool->lock, so it can reach maybe_schedule_compact() during zs_compact():

CPU0 (kworker)                    CPU1
async_compact_pool()
  zs_compact(pool)
                                  zs_free()
                                    maybe_schedule_compact()
                                      delayed_work_pending() -> false
                                      shift =3D compact_defer_shift (4)
                                      queue_delayed_work(..., 80s)
  compact_defer_shift =3D 0         <-- 80s timer already armed

Once that 80s timer is pending, later maybe_schedule_compact() calls
return early at delayed_work_pending(), stalling compaction for up to
80s instead of resetting to 5s.

On shift =3D=3D 0 runs, a concurrent zs_free() on a size class not yet
reached by zs_compact() can also queue a follow-up wakeup for 5s later
that sees a freshly compacted pool and needlessly backs off to 10s.
Similarly, a zs_free() during zs_pool_can_compact() on a no-op run can
re-queue with the pre-increment shift before backoff takes effect.

> -	zs_compact(pool);
> +backoff:
> +	if (shift < ZS_COMPACT_MAX_DEFER_SHIFT)
> +		WRITE_ONCE(pool->compact_defer_shift, shift + 1);
>  }

[Severity: Medium]
Can this backoff write clobber a concurrent compact_defer_shift reset
from zs_set_compact_threshold()?

async_compact_pool() snapshots compact_threshold and compact_defer_shift
at entry, before zs_pool_can_compact() and zs_compact() run.  If
zs_set_compact_threshold() updates the threshold while the worker is in
flight, the finishing worker still branches on its stale values:

CPU0 (kworker)                    CPU1
async_compact_pool()
  threshold =3D 50, shift =3D 3
  zs_pool_can_compact()
                                  zs_set_compact_threshold(pool, 5)
                                    compact_threshold =3D 5
                                    compact_defer_shift =3D 0
  <below stale threshold 50>
  compact_defer_shift =3D 4         <-- overwrites reset with 80s delay

Even when disabling with threshold =3D=3D 0, zs_set_compact_threshold()
writes compact_defer_shift =3D 0 before cancel_delayed_work_sync(), so an
already-running worker can still leave compact_defer_shift non-zero
after cancellation returns.

> =20
>  static void maybe_schedule_compact(struct zs_pool *pool,
>  				   struct size_class *class)
>  {
> +	unsigned long delay;
> +
>  	if (!READ_ONCE(pool->compact_threshold))
>  		return;
>  	if (delayed_work_pending(&pool->compact_work))
> @@ -2189,8 +2206,8 @@ static void maybe_schedule_compact(struct zs_pool *=
pool,
>  	if (!zs_class_can_compact(class))
>  		return;
> =20
> -	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
> -			   ZS_COMPACT_DELAY);
> +	delay =3D ZS_COMPACT_DELAY << READ_ONCE(pool->compact_defer_shift);
> +	queue_delayed_work(system_dfl_long_wq, &pool->compact_work, delay);
>  }

[Severity: Low]
Can a race between the threshold check and queue_delayed_work() leave
pool->compact_work armed after zs_set_compact_threshold(pool, 0)
returns?

maybe_schedule_compact() runs from zs_free() without synchronizing
against zs_set_compact_threshold(), so it can pass the threshold check
and compute a backed-off delay just before cancellation:

CPU0                              CPU1
maybe_schedule_compact()
  compact_threshold !=3D 0
  delay =3D 5s << shift (80s)
                                  zs_set_compact_threshold(pool, 0)
                                    compact_threshold =3D 0
                                    compact_defer_shift =3D 0
                                    cancel_delayed_work_sync()
  queue_delayed_work(..., 80s)    <-- armed after cancel returned

If compaction is re-enabled within that window, the stale 80s timer
blocks maybe_schedule_compact() from scheduling at the reset 5s delay.

[ ... ]

> @@ -2218,6 +2235,7 @@ int zs_set_compact_threshold(struct zs_pool *pool, =
unsigned int threshold)
>  		return -EINVAL;
> =20
>  	WRITE_ONCE(pool->compact_threshold, threshold);
> +	WRITE_ONCE(pool->compact_defer_shift, 0);
>  	if (!threshold)
>  		cancel_delayed_work_sync(&pool->compact_work);
>  	return 0;

[Severity: Medium]
Should zs_set_compact_threshold() also shorten an already-pending
pool->compact_work timer on non-zero threshold changes?

When compact_work is already queued with an 80s delay, resetting
compact_defer_shift to 0 leaves that timer untouched.  Later zs_free()
calls return early at delayed_work_pending() in maybe_schedule_compact(),
stalling compaction for up to 80s instead of resetting to 5s.

Using mod_delayed_work() when changing to a non-zero threshold would
apply the reset immediately.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206084905.2849=
666-1-senozhatsky@chromium.org?part=3D5

