Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9434606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 22:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtXcs5Yk
Received: by kanga.kvack.org (Postfix)
	id 7B0716B05B2; Sat, 19 Dec 2026 17:09:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 761676B05B3; Sat, 19 Dec 2026 17:09:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69E286B05B5; Sat, 19 Dec 2026 17:09:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E58226B05B2
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 17:09:28 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5CE3C12046E
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 22:09:28 +0000 (UTC)
X-FDA: 85562124816.30.C8DDAF4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 8CA9C100018
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 22:09:26 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BtXcs5Yk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797718166;
	b=X/ZIPIkQyoGP3RQ386DWnF3foJftlILD6zI49juK2LQVn1jh6jsbGIysMbxnL/ojC/ZqL2
	AKbpPrpyVQP72texOmttviizFeyz8QMrZN46CQeJ5X4mF+CYHaTFCo9Pst5YMICT0l0GVP
	rD+W52T6kk3QJE8rwpF2/1IYjCppp3Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797718166;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+GgH9bohUfQCMKT0tmI6LqJpmdPONaVtMftayjX0igg=;
	b=oPvVHN9+7TMJ0ckB6+t7IOn7T2LPjGhuuE6EV2esS9cCXt5pr0IFU47G3uQ9Cn98KM5Yf6
	IZ98JfnD6EQDF2Zx7nCmmocJb6PEubTw1JO+Cb8/ua+ai5JSelhkgtTl7whCrdELBwd9So
	W+Op8xmVxJ59vZM1sOW/TX0tMWj1NIc=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BtXcs5Yk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4AE8143FE2;
	Sat, 19 Dec 2026 22:09:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84D2A1F000D9;
	Sat, 19 Dec 2026 22:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797718165;
	bh=+GgH9bohUfQCMKT0tmI6LqJpmdPONaVtMftayjX0igg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BtXcs5YkOlso7q+cpXH9e1j8O5pLsuPV7GzBWIlF11II6OCBPVvZORB592PZCBeoT
	 6KamtngffzJZIsUEwT0NXxJnEET4H2weYI7uC5KK9Jwd4umr1p7JdeWtkKtcFhkExX
	 G5QYRAE9+wEldlwbI6u5qphaeHS8lQFUfsD1jgpmP09CjtM2xZdjIHHlWOizn1R9Xx
	 bXyJdG9iUi1QBIknVZbx6qTU68FotnnLHyHT8ITcoJVGdMsEnrYniiFAqGHgb91Xro
	 fmhB/vqYPTyhPBB+kFbwwDX528AcdlCrG0+Nlyg9VhydMskJ//qnzmhejQn5C/M2xR
	 aY69FNfXpmY2w==
Message-ID: <sashiko-outbox-279855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/page-writeback: flush memcg stats before throttling
 on them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Viacheslav Dubeyko" <vdubeyko@coreweave.com>
Cc: linux-mm@kvack.org, slava@dubeyko.com, sdimitropoulos@coreweave.com, bly@coreweave.com, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261218220842.97513-1-vdubeyko@coreweave.com>
References: <20261218220842.97513-1-vdubeyko@coreweave.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 22:09:24 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: yb5dnyob18ft7tnqbumjqye1ehye4s4h
X-Rspamd-Queue-Id: 8CA9C100018
X-HE-Tag: 1797718166-591840
X-HE-Meta: U2FsdGVkX18EeG56BwJThwt6tS1bd9VtpMLYaTUvR7mvZkN+hpOG5kMjV9I7YczK5YJJUn6MFoZ/Z1MCSD1JIPIr8NpFvEjJeyGSiNN1D/+ru0Fo7f4njopSySZl/Y5XPxXrz5IhoGoH+ViU8Be8cAC3kI37mK+BAbh2fim994iFAhYOuoAIxY2TCj33fzJzp62wE+S6UyCqzOPp72hVfOEjHetXpAt+GoEH84DUXAPNF8mDF6A4TfupEf7WuC4/7Nx+Y0jdOgKkhmnUky3D404qaZYqWUgysamYhWFpAU1EEF7u82dnIgWyUcdkkhYhXz4pioKW/2TPkzvdmkRtwHwNks42o539wuzNobb1wxa3COeToImK0VCLruRy+sIpQrEEhDtOddwkMff7RjXmnL+sETQCG4w2bet5s+P6RoIqLunbbYwv+8V4GKu/p6XeJYEUoHFQ4cryZdtNVpHJ7YmpYYLYiF4rPtqHHdvt+nd1BPdqwZXnEAu6IscAQbRK5IBF0lzBxInRg4QZvspr6Vs+XQJgBqFr4K6P/CCF2McHCvj/0s7vf61699eyIoNAlZ0ZF4Mc3VOnxnYftKjdySbcJ+KK2I+2eADdb3OmX/PyMn6TaTx/cRZbd8ETVyvxS6RSWvGN0L7g5TY60U88aYEdb7BOU1hoAmWNwcQw8Xs/kPoikenD86DOlVI0xlhXC08xIDI7OCm/oJo7e+J+oOA/H+AMGfG4CAl5dO4AeKAUUxAXrsveBCTZFKKC0puDP/DbuYducvl9aOVQKEhJcW6q1FTOSwD+qaAqmzzPzm0Nx3GaqNF+DgxqVU8tM9I2+4zLhit9F7NzepkuBvXikufFCbK3UQMIRKYyBxWF6r56m22cNCo2UFlhrnY9ymdheAHyy4BkUBLJdeqOSidMaYJnpEXs4CcMnkxC2EQx0wpDiPshHflT0hIjjBJpECkQ08Hfp8eI4hKKabfOeAH
 xPhByUVw
 FJs0D96u3Js/FXnzAC+Db59W/K7nFjkqD01d/OgaUZr/Gfx1w3HUDu7GEaabK7iVkJRRuirGzLNYsTmodcABdk9H3ZE+cNnE4O/8Hd4z2zmyJG9SSBtCN/yVhLTZ7u7Xac8xGp0IaZniqdB7kpxx/mqVmGh80XL3UCguXfiaXUgSkYlzWty4zUS53QheNp8LHSyhVhwx+BY81Re2YJIou1MZe8t9x9FBUQ2M912E5fwh8GMg+uglYhgepCaINsx5tuoVf3oFfoLELaL6gamuFS2CY9UiaW2pa9fw/YLEiK+Ongyvx54LRf7LKSJRdPVWb03IGe3Cx6QAsbnYXM4nPTZBGPm+8x+Bgv/N68fvCcS7U6p0atEZAVAabyb3wXFFnUxtCGXacypOGjdiMbAxuXDce7ae3jvi68bK3szVlBu5Jf9TIHE0j+tw6gp8VLSn6z/NDUwCPYFfeTXGXJQOYoTS+uGGITzGsdY6YRNbtHe2SapsOmq6en/QoGbGNjoS+037r9Mi3Xx6XuhF5NudEnYVHX/90hs2wmIK87W81bl8vrry5C56Xicsv9Ha7vLSa4SqRVN+MCywOwo3jeNMMtwn13S/z18I2TTQgIYX5fpctpH+edyCx+xrfLMC0B7VtVPdmFc51cMmCdCmSdTXmVrNnYfMtfc9ctKyNlKmdEjewq2btjtIbrZLr4GyePx3Qe3eHSItGJHy5H+r7v2+CSKvqK1ec9vFeqDEgQllAdVF6ToGkDlA7FE7ZsqlzOX/0mNfWjh124iqFiMO1lmQP+Mbt4AKapt88u7yE5IHTDs0FXDKRPc9sK0EbDku1TD5Gz0UsqcQkfSlqdccOEUtyMeNipA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] mm: balance_dirty_pages() never resets memcg_flushed after
  sleeping
- [Medium] mm: balance_dirty_pages() blocks BDP_ASYNC callers in memcg
  stat flush
- [Medium] mm: mem_cgroup_wb_flush_stats() skips flushes below
  CPU-scaled threshold
- [Medium] mm/page-writeback: balance_dirty_pages() mutates wb state
  before memcg flush
- [Medium] mm/page-writeback: unconditional rstat flush and retry on
  every memcg pause
- [Low] mm: TOCTOU race in mem_cgroup_wb_flush_stats() skips mid-flush
  rstat sync
- [Low] mm/page-writeback: sdtc =3D=3D mdtc flush check misses freerunning
  gdtc case
--

commit 7eeceefe49745ca03307fcc194bbfb323df0f3b4
Author: Viacheslav Dubeyko <vdubeyko@coreweave.com>

mm/page-writeback: flush memcg stats before throttling on them

This commit adds mem_cgroup_wb_flush_stats() and calls it once before
the first memcg-domain sleep in balance_dirty_pages() so dirty
throttling does not stall on stale ratelimited memcg stats.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index f077e59a339fb..9c5c7a8b3be4e 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -3940,6 +3940,19 @@ void mem_cgroup_wb_stats(struct bdi_writeback *wb,=
 unsigned long *pfilepages,
>  	}
>  }
> =20
> +/**
> + * mem_cgroup_wb_flush_stats - bring @wb's memcg stats up to date
> + * @wb: bdi_writeback in question
> + *
> + * mem_cgroup_wb_stats() reads stats that only the periodic flusher keeps
> + * fresh, so they may lag by up to two flush periods. Flush them before a
> + * decision that should not rest on stale numbers.
> + */
> +void mem_cgroup_wb_flush_stats(struct bdi_writeback *wb)
> +{
> +	mem_cgroup_flush_stats(mem_cgroup_from_css(wb->memcg_css));
> +}

[Severity: Medium]
Can mem_cgroup_flush_stats() silently skip the flush for small memcgs on
systems with many CPUs?

__mem_cgroup_flush_stats() with force=3Dfalse returns without flushing
unless vmstats->stats_updates exceeds MEMCG_CHARGE_BATCH *
num_online_cpus().  On a 128-CPU or 256-CPU host that threshold is 32 to
64 MiB of updates, so cleaning a smaller overshoot leaves
mem_cgroup_wb_flush_stats() as a no-op while balance_dirty_pages() sets
memcg_flushed and still stalls for up to two seconds on frozen stats.

Calling mem_cgroup_flush_stats_force() would ensure the stats are
actually flushed before sleeping.

[Severity: Low]
Could mem_cgroup_wb_flush_stats() also race with an in-progress
css_rstat_flush() and return before the remaining CPUs are flushed?

CPU0                              CPU1
css_rstat_flush()
  __css_rstat_lock(css, 0)
  mem_cgroup_css_rstat_flush()
    stats_updates =3D 0
  __css_rstat_unlock(css, 0)
  cond_resched()
                                  balance_dirty_pages()
                                    mem_cgroup_wb_flush_stats()
                                      memcg_vmstats_needs_flush() =3D=3D fa=
lse
                                      return  <-- skips rstat_ss_lock
                                    memcg_flushed =3D true
                                    continue  <-- retries on partial stats

Because mem_cgroup_css_rstat_flush() zeroes stats_updates on the first
updated CPU while css_rstat_flush() drops rstat_ss_lock between CPUs,
CPU1 can bail out early and sleep on partially flushed dirty counts while
writeback completions on later CPUs are still pending.  Using
mem_cgroup_flush_stats_force() serializes on rstat_ss_lock per CPU.

> diff --git a/mm/page-writeback.c b/mm/page-writeback.c
> index 5e3e70f2f560e..39f8c3edd90fd 100644
> --- a/mm/page-writeback.c
> +++ b/mm/page-writeback.c
> @@ -1810,6 +1810,7 @@ static int balance_dirty_pages(struct bdi_writeback=
 *wb,
>  	unsigned long dirty_ratelimit;
>  	struct backing_dev_info *bdi =3D wb->bdi;
>  	bool strictlimit =3D bdi->capabilities & BDI_CAP_STRICTLIMIT;
> +	bool memcg_flushed =3D false;
>  	unsigned long start_time =3D jiffies;
>  	int ret =3D 0;

[Severity: Medium]
Should memcg_flushed be reset after io_schedule_timeout(pause)?

When a memcg is genuinely over its hard dirty limit, the first iteration
flushes and sets memcg_flushed =3D true, and the second iteration sleeps
with task_ratelimit =3D=3D 0.  If pre-sleep sdtc->wb_dirty exceeds
wb_stat_error(), the loop iterates again without resetting
memcg_flushed.

Subsequent iterations then read stale pre-sleep memcg stats via
mem_cgroup_flush_stats_ratelimited(), causing an extra wasted max_pause
sleep even after writeback cleans pages, and up to a two-second stall
whenever wb_dirty stays above wb_stat_error().

[ ... ]

> @@ -1955,6 +1956,20 @@ static int balance_dirty_pages(struct bdi_writebac=
k *wb,
>  		}
> =20
>  pause:
> +		/*
> +		 * The memcg stats come from a ratelimited flush and can be
> +		 * two flush periods old. Pages that writeback cleaned long
> +		 * ago may still count as dirty and pause the task at a zero
> +		 * ratelimit until the next periodic flush. Before the first
> +		 * sleep on the memcg domain, flush and look again; the task is
> +		 * about to sleep anyway.
> +		 */
> +		if (sdtc =3D=3D mdtc && !memcg_flushed) {
> +			mem_cgroup_wb_flush_stats(wb);
> +			memcg_flushed =3D true;
> +			continue;
> +		}
> +
>  		trace_balance_dirty_pages(wb,
>  					  sdtc,
>  					  dirty_ratelimit,

[Severity: Medium]
Does running mem_cgroup_wb_flush_stats() here break the non-blocking
contract for BDP_ASYNC callers?

The check runs before the flags & BDP_ASYNC early return, so an
IOMAP_NOWAIT caller such as iomap_write_iter() enters css_rstat_flush(),
which calls might_sleep() and cond_resched() across all possible CPUs
under the global rstat_ss_lock, and then retries the whole loop before
returning -EAGAIN.

Guarding this block with !(flags & BDP_ASYNC) would avoid blocking async
callers.

[Severity: Medium]
By the time execution reaches pause:, hasn't balance_dirty_pages()
already written stale mdtc state into wb and wb_domain?

Before jumping to pause:, the loop updates wb->dirty_exceeded and calls
__wb_update_bandwidth(gdtc, mdtc, true) from the stale memcg counts.  If
the post-flush retry then exits via free_running:, wb->dirty_exceeded
stays set, which caps balance_dirty_pages_ratelimited_flags() to poll
every 8 pages on 4 KiB kernels.

In addition, __wb_update_bandwidth() steps down wb->dirty_ratelimit using
the stale pos_ratio =3D=3D 0 and advances wb->bw_time_stamp, preventing the
post-flush iteration from recalculating it for 200 ms.

[Severity: Low]
Can gating the flush on sdtc =3D=3D mdtc miss cases where gdtc is freerunni=
ng
and only stale mdtc stats prevented exiting at free_running:?

If stale mdtc->dirty is above the memcg freerun ceiling but below
mdtc->limit, balance_wb_limits() can scale gdtc->pos_ratio down by 1/4
while scaling mdtc->pos_ratio up by up to 8x when wb_dirty is small
relative to mdtc->wb_thresh.  That leaves mdtc->pos_ratio >=3D
gdtc->pos_ratio, so sdtc stays gdtc and the task sleeps without flushing
mdtc.

[Severity: Medium]
Will flushing on every sdtc =3D=3D mdtc pause cause global rstat_ss_lock
contention during steady-state memcg throttling?

This path runs even when task_ratelimit > 0, not only in the
task_ratelimit =3D=3D 0 stall case.  On large multi-CPU systems with multip=
le
throttled memcgs, writers contend on the single global
memory_cgrp_subsys.rstat_ss_lock with interrupts disabled across all
possible CPUs, and even when memcg_vmstats_needs_flush() skips the flush,
balance_dirty_pages() still retries the loop on unchanged stats.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218220842.9751=
3-1-vdubeyko@coreweave.com?part=3D1

