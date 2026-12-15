Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3AA4606A686
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1Xc55o1
Received: by kanga.kvack.org (Postfix)
	id E64C26B05B1; Tue, 15 Dec 2026 05:00:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E16536B05B2; Tue, 15 Dec 2026 05:00:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2C8D6B05B3; Tue, 15 Dec 2026 05:00:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AC7DF6B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:00:21 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4230FA0EA6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:00:21 +0000 (UTC)
X-FDA: 85545772242.27.53C1E65
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 933A520012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:00:19 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C1Xc55o1;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797328819;
	b=O4/Og/k7kAGWHPRq3D2z686DmDKY/UzPGQkl5kqqNoSSThuUW1bOtvat+WXk+MzsV//vaL
	g8i2Ldhx5j5FKY8TxFxGlLOZyogAEfIkeEWiVNJQRT33gURlP+RmgeKjWJaymBmwMd2QWm
	kJuMVZvRqvyVSPd38GsFNWvgnJfbRZk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797328819;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jgo0tK4irSv95w5tIieymHeIbVvA88kfINYqKgWlaTc=;
	b=IMB7crrVnjqVhUyX8LqUg2cPdZ+cbzoTdxsfZZLdOnhk5Wb6Cd4kuxFuH6APo9kk/D6Lbv
	wDcoGHaZY712CBb+X5BBYoS3KU1sb5+vIwz4etVechNcbByX/DGdqmJAx8xEECl7r+N8gx
	+jmIMcrP2/b3VJBRrJaqpyEvGFajxs8=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C1Xc55o1;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AB81F622BF;
	Tue, 15 Dec 2026 10:00:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0F591F01564;
	Tue, 15 Dec 2026 10:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797328818;
	bh=jgo0tK4irSv95w5tIieymHeIbVvA88kfINYqKgWlaTc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C1Xc55o11sr4a9vwj4rOPMe6ybX4s/kvYJvZUF/jFnwNIqMXD58U1k2wuf0oJUsHM
	 HJJ9W5QCbgf2zxmsnhYPCD+GlHA9QDWAW2wWBspspGFKG0Sy35FESwopxh4HFVLMno
	 sxvj4CRHipPumVgUFy+3jjmCuQCK/N38DO1VJIAM6uQXNgnk8VXfaYLWkHW9aVkKU7
	 GJVUyvwsBjWs+idvIP7KonNwR5VM52nHhjgK33rH4tnlNS2zPZ0VmRPkdgKn0+hRRV
	 zmTqs6B5B6ZkpgQZ+C86xKCfENTtjQECLp7L01AdBPuhnuYo7brAgq2NUIT23lEGjI
	 FIGZYGmNyzZlQ==
Message-ID: <sashiko-outbox-270343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to
 avoid a memory leak
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmFycnkgU29uZyAoWGlhb21pKQ==?= <baohua@kernel.org>, ryncsn@gmail.com
Cc: akpm@linux-foundation.org, axelrasmussen@google.com, baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, david@kernel.org, hannes@cmpxchg.org, kaleshsingh@google.com, linux-mm@kvack.org, mason@kernel.org, mhocko@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, weixugc@google.com, yuanchu@google.com, yuzhao@google.com
In-Reply-To: <20261214095956.75498-1-baohua@kernel.org>
References: <CAMgjq7DztGp0Byvm_Ri8U5OkE6VaRxyx_V3A1agjQt30NzBj-A@mail.gmail.com>
 <20261214095956.75498-1-baohua@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:00:17 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 933A520012
X-Stat-Signature: qfegy3otpnrson1bbor6h683b3t73kpj
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797328819-794554
X-HE-Meta: U2FsdGVkX1/fexJPsNe3kX6DXj4asdH8nWtgxvoNb9VWEs4SZT5J737jgdf6wTV9dwWRp6KErWZjXMA9ho2slSxqqcD80b/1ML7MdCf/gVEA2WLcj+hmdHHsEpAYUfqYLO7XgPxkRkEypvdMKQQqQPahpGeUn1M+gBhfhjdIehVH2KSiaTGYhClLP2EazsANtVj9w1h0Yr1cizq70UvZL6g4mkiPrShrozhC4W3/RiV+cfJG1ApSYuxE+ni1tY1j8R/UlxASdWP8wulFY8VxpGcCjAN8VYhDUdriEPaY7VfUhrpaOXz6B2eWkw7FCTYOhtCkEqojnly0Re2BAbOBCF085ruacWbiICSdBuRlllV6/4y8h2rqHxrF9MIqBh12583kp+WfX6YGH62DB3E4ufnRqlgnMw/JlYFvkI6+xvUyH5ojGjHArMbGJXxO8Dq8Y4aG3sBtmyT2+X6U/e4jH1//0EChn5Cex+ry76oVG4fJpBkn20p0n5XS2oUUe3V6JdhWJ1adMFQpXFowbutYPUueb816j//6+0BFscHP5AFesarnEcUJ5PJLHbRU0JmORnEvsNHDkCPphTkGz5CDl31r3jKn+ntGJQGeKvVuZyTMerEtx3XTmyJRIz49bn/mg3f2eYpSyC7XtrRpKJJFcAUThfRL/vKTgfj6Wf5vc59P1H6xEO4mq2TK/G16t6oJS9Srd7jMP72R2qQsHoIMzsXiWI/v6soY79ZjgecQIg4yhQwhOn5rhCvAqO5zipNls7IgPicfXWTM7fUILp3qF9mkrozNbFxm8SVGxf84GOF8q5M8FyRrEZN+BhNy2/FOsaWwfCmZ99bOMhbTfqbUdvbUyWLSUfHPSwFUK8cph/KDngjyfxkvR5yKqy+J0zZ7jRfJTgSsXBvn/D1jCSlWAFezEw/xjs3HQfmqbGHpNpC1QalHq9VkByi2yvqKfQEXo5kbVNWRD2VSCv5nlu4
 v68J2XpI
 TsY1+4nVpLA3IPQsSNCbdBfNq+z1AiFrDMER8fCTeqvzhRSK83urUenmkpBkVHbNcQxSnpXKv5NPhUZgSDlXAsVynfVjhpLo/TgBn1SRTwRbj6iHlyCc9kb0QJEVi2CHZ3Eic4aV4HeLFsZ/vArDePGtH9ubFBacDbvUas0VZSogghiKyfBM6voN53yGKepz4Nu7JZeienyVghWzoM7OAF2uYhGzMK+hr/DnWTsUtbgJMBzD4jg7kGpUuzkYwGE7fxit3IUUxckQD9JSp3KZyXjtCCaSfOpccmiORHEjLXpdeLRrgQYZEBIj5ZYJtRMXyWnilr+O8sl0LWtyjrITN2Z+w2biU0aQFv5oF7uf4qmGM4AfZUZWXV6mtR6JSA7a/z5rtYWw/3izUElHCaKajLDQkHmN/5V9/jx3Gjpt7c9wrztE8b67jflnBcqL2y4tC13NHRC9HfQOG7b8gXyFj4ZWvv8+2Z/7CO+AQiWkyhg2VxaZKhSgbS73viBTGpvz4hzM41ei23lz9IPVWKo3DG4Jpl+W8FcyunyTVJ2S0f0k/2Y2jtDJShbTbpziiWnyUb9qTHHU+T4p9F6TfFdRHB341xo5C0EQ3gzAx/0IKY7twDEclYP3drSIK0Lq+4/RVrYBhY8CQuDWbgQp/RC/0iSsWtjK7NqlRMj8HS0SGj15pdTrO2qSapOUrQBETIRxg5FhFLs/Rvg3cQw5ZgaXZxZjG7svr03laXaLzur0cdfceXwgv3UD9Haid/fVNW2B2zxdUjdpkQ4Io5W3g2BiVI6Ac1GL6sKWG1vzQj1PTOaPKsvFrLgcx44qgG4RbUkg8HRpDsMUR3XAhAMZSflsr0QUg1lYdZ9rWhj5zuL7muVi+nAiUhAZ4xzEbFjd1HeutQp9y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm/mglru: reset_bloom_filter() still called under mm_list->lock
- [Low] mm/mglru: malformed commit message contradicts diff and Fixes
  trailer
--

commit 89cd30278777bf25b78f3b2026735853f17e2b4b
Author: Barry Song (Xiaomi) <baohua@kernel.org>

> mm/mglru: reset the Bloom filter under mm_list->lock to avoid a memory le=
ak
>
> On Mon, Dec 14, 2026 at 4:34 PM Kairui Song <ryncsn@gmail.com> wrote:
> >
> [...]
> > Hmm, the problem is, we will be allocating under mm_list->lock.
> >
> > We will have:
> > mm_list->lock -> bitmap_zalloc() -> kmalloc_array() ->
> > __alloc_pages_slowpath() -> read_mems_allowed_begin() ->
> > __read_seqcount_begin() -> seqprop_sequence()
> >
> > Here mems_allowed_seq is inited as:
> > seqcount_spinlock_init(&p->mems_allowed_seq, &p->alloc_lock)
> >
> > And we have: SEQCOUNT_LOCKNAME(spinlock,     spinlock_t,      __SEQ_RT,=
 spin).
> >
> > So it may grab alloc_lock, on RT I think.
> >
> > However, we have alloc_lock -> mm_list->lock in:
> > mem_cgroup_lru_gen_attach() -> task_lock(task) -> lru_gen_migrate_mm()
> > -> lru_gen_del_mm() -> spin_lock(&mm_list->lock)
> >
> > Or in kernel_clone().
> >
> > So, a deadlock. Maybe keep reset_bloom_filter() outside the lock and
> > use cmpxchg() + bitmap_free() for the race instead?
>
> I actually went back and forth for a while before sending the patch,
> wondering whether to stick with the original code (allocation under
> the lock) or use cmpxchg(). I eventually concluded that `mm && first`
> is rarely true, so the additional spinlock contention should be
> negligible in practice.
>
> However, the PREEMPT_RT case does seem to be a valid concern.
>
> So this?
>
> From 8a03c2d733abc95a8e9dec2f89506c31b9c260af Mon Sep 17 00:00:00 2001
> From: Chris Mason <mason@kernel.org>
> Date: Wed, 9 Dec 2026 12:35:13 +0100
> Subject: [PATCH v2] mm/mglru: Fix a potential memory leak in
>  reset_bloom_filter()
>
> reset_bloom_filter() leaks a Bloom filter if two page table walkers race
> to allocate it for the same lruvec.
>
> iterate_mm_list() picks the first walker of an iteration under
> mm_list->lock, but that walker calls reset_bloom_filter() after dropping
> the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
> in between, which makes the next walker the first one too:
>
>     walker 1                          walker 2
>     =3D=3D=3D=3D=3D=3D=3D=3D                          =3D=3D=3D=3D=3D=3D=
=3D=3D
>     iterate_mm_list()
>       spin_lock(&mm_list->lock)
>       first =3D true
>       spin_unlock(&mm_list->lock)
>       reset_bloom_filter()
>         filters[gen] =3D=3D NULL
>                                       iterate_mm_list()
>                                         first =3D true
>                                         reset_bloom_filter()
>                                           filters[gen] =3D=3D NULL
>                                           filters[gen] =3D bitmap_zalloc()
>         filters[gen] =3D bitmap_zalloc()
>
> Nothing points to walker 2's filter after that, so it is never freed.
>
> Fix the race by using cmpxchg() to install the newly allocated Bloom
> filter and bitmap_free() to free it if another walker has already
> installed one.
>
> Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Suggested-by: Kairui Song <ryncsn@gmail.com>
> [baohua@kernel.org: Changed the title and implemented Kairui's suggested
>  fix using cmpxchg() and bitmap_free()]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>

[Severity: Low]
This commit message appears malformed and contradicts the diff in several
ways:

- The subject still claims the patch moves reset_bloom_filter() under
  mm_list->lock, matching commit eeb21d22a3e1 ("mm/mglru: reset the Bloom
  filter under mm_list->lock to avoid a memory leak"), while the diff only
  switches reset_bloom_filter() to READ_ONCE(), cmpxchg(), and
  bitmap_free().
- The mailing-list reply wrapper and embedded git format-patch header were
  not stripped, leaving the author attributed to Barry Song instead of
  Chris Mason.
- The embedded description states iterate_mm_list() calls
  reset_bloom_filter() after dropping mm_list->lock, which is no longer
  true on top of that commit.  If this remains an incremental fix, Fixes:
  should point to eeb21d22a3e1 ("mm/mglru: reset the Bloom filter under
  mm_list->lock to avoid a memory leak") rather than 7f63cf2d9b9b ("mm:
  Multi-gen LRU: remove wait_event_killable()").

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index d4f7ddce9b7e0..9088e0d1a58a7 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3170,7 +3170,7 @@ static void reset_bloom_filter(struct lru_gen_mm_st=
ate *mm_state, unsigned long
>  	unsigned long *filter;
>  	int gen =3D filter_gen_from_seq(seq);
> =20
> -	filter =3D mm_state->filters[gen];
> +	filter =3D READ_ONCE(mm_state->filters[gen]);
>  	if (filter) {
>  		bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
>  		return;
> @@ -3178,7 +3178,8 @@ static void reset_bloom_filter(struct lru_gen_mm_st=
ate *mm_state, unsigned long
> =20
>  	filter =3D bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
>  			       __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWARN);
> -	WRITE_ONCE(mm_state->filters[gen], filter);
> +	if (filter && cmpxchg(&mm_state->filters[gen], NULL, filter))
> +		bitmap_free(filter);
>  }
> =20
>  /***********************************************************************=
*******

[Severity: High]
As reported by Kairui Song on v1 [1], is iterate_mm_list() still calling
reset_bloom_filter() with mm_list->lock held?

Commit eeb21d22a3e1 ("mm/mglru: reset the Bloom filter under mm_list->lock
to avoid a memory leak") moved the call inside the lock, and this patch
does not move it back out:

mm/vmscan.c:iterate_mm_list() {
    ...
	if (mm && first)
		reset_bloom_filter(mm_state, walk->seq + 1);

	spin_unlock(&mm_list->lock);
    ...
}

With mm_list->lock still held, bitmap_zalloc() can enter the allocator
slowpath and call read_mems_allowed_begin().  On CONFIG_PREEMPT_RT,
mems_allowed_seq is a seqcount_spinlock_t backed by current->alloc_lock,
creating an ABBA deadlock with paths that hold task->alloc_lock across
mm_list->lock:

CPU0                              CPU1
----                              ----
lock(&mm_list->lock)
                                  lock(&task->alloc_lock)
lock(&task->alloc_lock)
                                  lock(&mm_list->lock)

 *** DEADLOCK ***

CPU0: iterate_mm_list() -> reset_bloom_filter() -> bitmap_zalloc()
      -> __alloc_pages_slowpath() -> read_mems_allowed_begin()
CPU1: mem_cgroup_lru_gen_attach() -> task_lock() -> lru_gen_migrate_mm()
      -> lru_gen_del_mm()

Because iterate_mm_list() is the only caller of reset_bloom_filter() and
still serializes it under mm_list->lock, the new cmpxchg() contention
branch and bitmap_free() are also unreachable dead code.

Holding mm_list->lock across the 4 KiB bitmap_clear() and bitmap_zalloc()
also extends per-memcg spinlock hold times across fork, exit, and
concurrent walkers.

Moving reset_bloom_filter() back after spin_unlock(&mm_list->lock) in
iterate_mm_list() (or dropping the earlier commit and replacing it with a
clean v2) would complete the fix.

[1] https://lore.kernel.org/r/CAMgjq7DztGp0Byvm_Ri8U5OkE6VaRxyx_V3A1agjQt30=
NzBj-A@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214095956.7549=
8-1-baohua@kernel.org?part=3D1

