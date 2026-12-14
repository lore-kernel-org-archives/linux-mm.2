Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C84C9606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHrFvHcT
Received: by kanga.kvack.org (Postfix)
	id E7A1E6B00EF; Mon, 14 Dec 2026 17:51:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E2D4F6B05B5; Mon, 14 Dec 2026 17:51:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D41B06B05B6; Mon, 14 Dec 2026 17:51:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AD3CE6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:51:21 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C09F41404FA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:51:20 +0000 (UTC)
X-FDA: 85544086320.23.58CD9DB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id CAA7820005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:51:18 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BHrFvHcT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797288679;
	b=Vyp21L6iHxyO/lHYW1tMtwVYpOnFzRWVeTk9pvbYwpbyHBsT79CXHedG0a/vgZhilLToi4
	ZV32mNLtwGqrTupUubDLfFHhcsKhHSSZGpad5WUsvKBZ1V3hRnUCoi8HFMz0i0mZfWIoyH
	aH8nXFVk1gDBX5tPnyukutglwMI7cwM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797288679;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kI6Hz0bbvex2mN4X1A0i1BOnbf/DgRwh0LqPNefRxSM=;
	b=UJxEl4p7EIkzFATwEouvCg9NtLLHr93nxI26s2HKwuLwKwyC+5SK1RjA8RrAr44bVLq3PA
	u268uQB6GYJGjLZcnh1A4uSuWFo4thMIn2+TBQCDcJfnisBeoi9NARMp/ZiD5wUAkc9Xjq
	4oV/CqNML+BPvVW3febSzS8+83Ir2GI=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BHrFvHcT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 359D345246
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:51:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15A7A1F0156C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:51:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288677;
	bh=kI6Hz0bbvex2mN4X1A0i1BOnbf/DgRwh0LqPNefRxSM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BHrFvHcTDt6N0xIPwFzfKLNWVNTAigmeM+odny7BEngRu808f/c1MUr6gEA9RyDqM
	 +S5tE8pymUToQ+Qjbh3Eg9Fg6jWFxUk1qpU+PitrCTRvk4+s65Qxn2OEgKPLL+sCl2
	 cz+K6euixgNotpakgaT89qqLEsS3zgjeUQ/1iYOh9ej5eklzx6IoB8ld8zOrse+Rsg
	 bVtDxGLyWFEMgcoXHBxBn5oT50WUwknzcbZsLaThSeznO6d1GV8ThlrlWCrIbm/GeB
	 grXncHs1PD3mU/VqtO6kKSuamzTRW4lrwCjOUSjCPtLDBuwmVqFqvZreMBfwjpfSN4
	 4TWWlsbjC9k5Q==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94c9138f7edso14600385a.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:51:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFIVIHJ3QwTxutS8pOr8kc/3ALTH012fwqiAbQsV3BLwX85SfnyFJzlfiigAxC4W8uh2+/aWFiCkA==@kvack.org
X-Gm-Message-State: APuU4Z8bywRQf1kFrFUu35JDKkBKIh+rmTmJsUutd88tMtOLMCO4Nex8
	XNKtQk3Jnb9CGEyz8i5kZ/bFelSo+dJYPV1GHQi/m1yQDd8xRFYlNSkMYfL01l/HzOdPXVLlEE1
	wzuDMFozmUASevUZkk1eG54rLHTziqJs=
X-Received: by 2002:a05:620a:3912:b0:949:615d:c79e with SMTP id
 af79cd13be357-94b00382c29mr1661533085a.53.1797288676446; Mon, 14 Dec 2026
 14:51:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org>
In-Reply-To: <20261211163954.2782889-10-yosry@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 06:51:05 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4w2AfZzszZ65fnSJbXmt9bCDLnv6zxn2MTa7ug923MMcw@mail.gmail.com>
X-Gm-Features: Aa3M54pzeN1o2sDzgco3GahwOhe5pUoy0GHDhNWCae8wgg61wc4XADNIxNujZOA
Message-ID: <CAGsJ_4w2AfZzszZ65fnSJbXmt9bCDLnv6zxn2MTa7ug923MMcw@mail.gmail.com>
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Hongfeng Chen <chenhongfeng0212@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: f3anemccrntrahru7opohx76ut5hi9cc
X-Rspamd-Queue-Id: CAA7820005
X-HE-Tag: 1797288678-733207
X-HE-Meta: U2FsdGVkX1/iPLI4AYOngBNS+mp6APKAoex1uyxmqnOqMD1ixgcPYSN0YObedSf5EOVBkVGLm9uLuOO0v1htzvHWvfgfgvyGGQCtLLdch3WlVchhwk0GqFxH2Jokh/463Vwx7VfykYGthz5RgJKQM/I/d9oI9b8kSnjdNnYa+a5dwdwcJGO10yDdr7awJ8iand9uRbnciI90PeEsaU//zkQSEZ4glkmrev4c+dqJw5v2AA0EpcY6jz6kPq0zD8MYXJqbtKQoh9Z2FA6/vbpMm/9eh4D9k0NtS3lX/EfDWPykbVFzd93YuZpwnlhjq8DEkyavfD+KVlKlIcEM6emXpKJzSXoEEM+xakOSDezh9SzVth3l5zp6ZMqZOzRBjNrkWR/6eGVDP1nZOM6pJ66osyQWfe+wMTsUZSvz1dMC1yMr8lnUZsWTsqfyiYTT5kkJkj62befboJZKgvSIqVfz2HfKTGXfWmU/u2qZJKWgt6fSCuQysYCh0Ah2ArlVUd89aHRdMsLzsh26caWByimXJsqlk5w5PDpgF8HGyZyT+r4nekFUsWP5MonYZSTF7wqfVaqNfkxsA91wd+hBx3f2MlzNcYmJvQTU0ovIlgZYAEYIL11+XaNumRcu5G5qwGQFFkuai6iEN7m7vpjB22VAxs8GuWgxjkHM1X5dtf6fM6xjaB98pwRPFJpLCbTQMMp5XZ41dOKMZsjPWq48BKUpiV8FaRrZviZytARXlmuhCV1l8IcpfxLQElTaS6Z/629jgQPkCfYWpkMR+v6Xs/4YtUQdWXY6LO7LCCeezpNt5kby5k/3nKyWY7DDJ+8y0RffmSMfRu3cNKO2bxEET0iFGIuUHZV+tMK4VXRExJ5oKbCFB1q8f1KGKYYPVjgcIXEHbulEQ0kPK+s8Lso41fmQ/FLtuBXV875/o/gcwnsGG9gDaHq/imuC4j8mSsgce2fKZXXcQJCcf8QjdQUZf6Q
 5eWq6ZFp
 kq+XZZdAqupj25msXkiQqr+UweIrZqr//Wzzb+JvvqwGjUi0p+5qD5G9YVfHeYIj/wT/lcTRoWP1WIGouHZ5YYUNIwMopAfijiNV+CTjs0s6oRRI+c+wpUxkwKU9a+AyjE8SkNYB7YOVTC4uVHHm9a1yOmDaaggyC5/fZQYznFdMsLqK+yL8zIEzhEor4gPcFq6vOTveC8Wk9iZDmP4fO8qPk+J5CdRfVDoUPtRmZSZGt2xRfYR7Ns/S5SR2iMx2rDxlKlAGp392ccwmAAQZJijZOqzS/TeSETAb2MHsFQ2/jSfBTIM15B4TzZCdQA8aY8EaNbbStwu7i1EHclx91ETRv1TPJ8rNfDlNb6rkbjVZ4js4SFMQYaOj+RfMC8TZ7ZKjQqiNwNcsDpOhMeQzb0r3thTtMpE88oyOfAvb167hd8C0qmBiKF/uVz9kZ00B+LW4xp3b89RZMhYOGgijJAfbXti4fEv+R1evHwFAVydPuVJdNZ4vFkJ0o6EFwaBSMd3GYOPtYHpRfIIkZeQihqQPhu/zSvdi2TUBWyKCmrD3j+hCDRYoVNhfkW0snLS2LPkGWf7Ym2zU6Js4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 12:40=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> Currently, zs_free() acquires and releases class->lock for every handle
> in the batch, even when multiple handles belong to the same size class.
>
> Group handles by size class in zs_free() so handles sharing a class are
> freed under a single class->lock acquisition:
>
> 1. Resolve each allocated handle's class index into a local array under
>    a single zs_class_lookup_lock() / zs_class_lookup_unlock() scope.
> 2. Sort the array by class index unless it is already non-decreasing.
> 3. Walk contiguous runs of the same class index, acquiring class->lock
>    once per run and freeing each handle via zs_free_obj_locked().
>
> When freeing a single handle, call __zs_free() directly with a single
> item. Otherwise, process chunks of ZS_FREE_BATCH_MAX (32) via a new
> helper, __zs_free_many(). Mark __zs_free_many() noinline so the 128-byte
> batch buffer is kept off the single-handle stack frame, avoiding
> unnecessary stack usage and regressions from zero-initializing the
> buffer (e.g. under CONFIG_INIT_STACK_ALL_ZERO), and is popped before
> __free_zspage_lockless() calls into the page allocator.
>
> Measured with batched zswap freeing enabled on a 48-vCPU Sapphire Rapids
> VM (2 MiB THP, zstd), comparing against batched zs_free() without
> size-class lock batching:
>
> - 16-class munmap microbenchmark [1] (256 MiB/proc), plus a modified
>   variant placing each process in a separate memcg:
>   - shared memcg:
>     - 1 proc wall time: +8.5% (13.39 -> 14.53 ms)
>     - 16 procs wall time: -10.0% (109.23 -> 98.28 ms)
>     - 16 procs sys time: -15.6% (1441.6 -> 1216.8 ms)
>     - 32 procs wall time: -8.4% (207.34 -> 189.92 ms)
>     - 32 procs sys time: -10.8% (5921.0 -> 5282.3 ms)
>     - 48 procs wall time: -3.8% (301.45 -> 290.00 ms)
>     - 48 procs sys time: -4.2% (13422.4 -> 12859.5 ms)
>   - per-process memcgs:
>     - 1 proc wall time: +8.5% (14.77 -> 16.03 ms)
>     - 16 procs wall time: -19.6% (80.41 -> 64.66 ms)
>     - 16 procs sys time: -31.4% (1116.7 -> 766.0 ms)
>     - 32 procs wall time: -34.9% (152.81 -> 99.51 ms)
>     - 32 procs sys time: -44.9% (4511.9 -> 2487.5 ms)
>     - 48 procs wall time: -37.8% (226.28 -> 140.84 ms)
>     - 48 procs sys time: -44.9% (10178.5 -> 5610.1 ms)
>
> - vm-scalability usemem with the Silesia corpus [2] (shared memcg):
>   - free time: -3.4% (1.33 -> 1.28 s)
>   - sys time: -0.4% (471.3 -> 469.7 s)
>   - wall time: -0.3% (28.63 -> 28.54 s)
>
> - 30-process vm-scalability usemem [3] (10 GiB/proc, shared memcg):
>   - free time: -86.9% (20.34 -> 2.66 s)
>   - sys time: -31.7% (1637.5 -> 1118.0 s)
>   - wall time: -25.8% (68.67 -> 50.98 s)
>
> On an uncontended single process with 16 interleaved size classes,
> sorting adds +8.5% overhead, trading part of the single-process batched
> zspage freeing gain for the multi-process contention wins above. Write
> throughput in both usemem variants is unchanged (usemem only measures
> throughput during the write phase, before munmap).
>
> [1] https://lore.kernel.org/linux-mm/20261016120927.3191690-1-hongfengche=
n@xiaomi.com/
> [2] https://lore.kernel.org/linux-mm/CACpmpofN-JfCgJtW9D0wNu0_pL1pRWGfNph=
UQnE9Bse-P5tHpQ@mail.gmail.com/
> [3] https://git.kernel.org/pub/scm/linux/kernel/git/wfg/vm-scalability.gi=
t
>
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>


Hi Yosry,

Hongfeng and I actually discussed this approach offline quite a few
times, but eventually gave up on it. The benefit could be highly
dependent on the actual distribution of size classes.

In practice, we can have more than 250 size classes, and I'm not sure
how often we would have meaningful opportunities for batching. If
the objects in a batch are spread across many different size classes,
we might end up hurting performance due to the sorting overhead.

Besides the approach you've implemented here, we also discussed a
mechanism similar to the lock batching we do in the LRU code:

/* Don't lock again iff folio's lruvec locked */
static inline void folio_lruvec_relock_irqsave(const struct folio *folio,
struct lruvec **lruvecp, unsigned long *flags)
{
      if (*lruvecp) {
            if (folio_matches_lruvec(folio, *lruvecp))
                 return;

       lruvec_unlock_irqrestore(*lruvecp, *flags);
      }

      *lruvecp =3D folio_lruvec_lock_irqsave(folio, flags);
}

But I wasn't convinced that this would be worthwhile either. For
LRU batching, we tend to have good locality, so consecutive folios
in a batch are likely to belong to the same lruvec. For zsmalloc
objects, however, we don't have much empirical evidence that
consecutive objects tend to belong to the same size class.

That said, I'd be happy to see performance data from real-world
workloads demonstrating the benefits of this optimization.

It would be interesting to see how many distinct size classes we
typically have in a batch of 32 objects in real-world workloads.

> ---
>  mm/zsmalloc.c | 128 +++++++++++++++++++++++++++++++++++++++++---------
>  1 file changed, 105 insertions(+), 23 deletions(-)
>

Thanks,
Barry

