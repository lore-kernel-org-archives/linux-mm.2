Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50D47606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 19:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmCJ8FZl
Received: by kanga.kvack.org (Postfix)
	id E87036B00EF; Mon, 14 Dec 2026 14:27:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E5FB26B05B1; Mon, 14 Dec 2026 14:27:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D75666B05B2; Mon, 14 Dec 2026 14:27:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B37376B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:27:15 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 305121204D6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:27:15 +0000 (UTC)
X-FDA: 85543572030.29.7EE9349
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	by imf06.hostedemail.com (Postfix) with ESMTP id 11022180009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:27:12 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZmCJ8FZl;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf06.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.178 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797276433;
	b=izhPHQxVUp+jAmZ5IhBmo2EbpGwoDwaJJNfov73h+csXoUaotHsuN9JA4X4KE4Jrx9m7gB
	FGCEAewc5gRmXu7XRfJcvlf5mxFTA3dAPGI+8YkcKB29hZ25wIrC7NhBM6Hmllli1EbUkL
	psCmCMyAE+346vTVoCgAlKRHF4A0qDE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797276433;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0HqdthiUc/cSRnawrugcBzeDZdMsMYnjEG9+wqjiwQ8=;
	b=0Rmn+1Cxd1+fEv/pn5OSjFsFO1oQ/m2sMD+JV0y7OOR0uoy3SfVRDUrriyLRmiIkOa0q6a
	x3OLEO6GFLFPtTubZBQAJ3pqhL90eYgSMHXMucuFl65yj8e4DQUG1j75ET7Ch0xd1E5WLo
	USnwrAvukuUru36JLev5VpCiBEvhFoE=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZmCJ8FZl;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf06.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.178 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1526969b3a.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:27:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276432; cv=none;
        d=google.com; s=arc-20260327;
        b=ZxbdKrAL4QfP/WPncFjw5yvo4jVV6EjDg7ejwV9dXeAQqO6nUa2eTGPgOo72Au9XJ0
         6ELEKFEjOgE7Wchki7VOg7P1jd2K84cb8BFSzN943G9wBgTKMlRz8o3Y+ZDK46P+P1DF
         Vd/5YUP6cJSlSjKa+5x03wnQEm7VuFY9BXewXFI+5RNkaFCjKQnw6rBqYwE0e9ojYaxp
         uMoIJjc6X40P7cY19rXtPr5ecqfLEmfhEw0ok6q2j05BrLG48nujtJBVjLuP2V7LE+oY
         g3V9I+3RdclS1WERzS9x7whZFbP7SK7IBPT7cBDMR/cUenkh6UuZbLo5AoouIPZhTyI+
         q94Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0HqdthiUc/cSRnawrugcBzeDZdMsMYnjEG9+wqjiwQ8=;
        fh=0KYg5TarU0tB2SAa0kJeuhSPPbqXcWewyV4Nb4cLWRE=;
        b=nBgzEXuc85Tut7sxJz21/2gfLxrNFms3kXOdCUbHnOXQcJc1B2RupdDyzJAosE9co2
         EDTU2Dl4pXpLgqqt4u2b76cPA2c2+O6G/XSJ6JotaQP7e2K9kBZRM8R275XaeLA9i5gn
         Vv9zWGRseCmfOiiej3i+c/khHkwajiS7CIZkAIol5uoIKUep6YYLoPWKcpuKM0Ogi8FX
         78ZT5At0nLA24Dc1zRlib+RHjBQhWpJslnmXiDCPYYWFuZ9wNa7wj4upNatb+xt/Qh78
         gBfkWAuT7J82J4V4zADV1FduBYWkit+GPocV+XhMuxLa1xwSNQGy6VBZZI1fB7rtsCNI
         ycww==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276432; x=1797881232; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0HqdthiUc/cSRnawrugcBzeDZdMsMYnjEG9+wqjiwQ8=;
        b=ZmCJ8FZlt3jacnVF7I76gn301/UDDT3zPVO70pLUXuQ0Ivnb6rQp7Sf2EStJ0m6M+1
         zBaM7EFZYyiWBhGNFXDpl4iMlTaZtmMXUgMhjjrcAKNVOAwbYWdpDrcj0fiqd3GIYmmw
         YPN5UlXbkDCzE604WBXf+hiQaeDXLFcrbezQvdZgoxii5MSKdWxDfLCJ5nJEyrvUMA8q
         VAzUwR0d5TvR2P0Wjen61sCyq/u2KzQ+siPYwSDNpo1xzJOXkq9KQt/6SQiOh69bq/Dj
         PEtIV8tyGrNvQDe1Pfo+T8CvNfK4izA8idRso4yL1L7vXuthiusF4oSkNhBFIC83woum
         5DPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276432; x=1797881232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HqdthiUc/cSRnawrugcBzeDZdMsMYnjEG9+wqjiwQ8=;
        b=uYrDyc3elfBmk62GHN+6LoOPbVf4UWKoV1OwGqlty7yW+FnPGg7GAP9zYlYoFHVNJV
         mBRzK3lck0XwfoK5A80V1xBjpAIdxnAt9Fc1fDuzHSUsosCTbJKz6fMD6Y11W8eGWPtC
         suDKDvar+9fivMEx5uHFnc/3cU6Bz/m2bkDqjhmWwirS0NmBFUeYzmpHS6aRQoMEyjee
         toTr/bZnJ98h8KQ7FkXgJYxn+OpSF1oLIbkVMXE4m8gBkeSyPyUdHcUxK5QAhIMYPRr1
         9+6WTGFsRNYqBxVYk88fRbKlHXvWzzcYn7gAxUDWSX14QE0EHallBSPNQk1epIXiOjK+
         7QVQ==
X-Forwarded-Encrypted: i=1; AL+hErHHr2BUMzOR5xQdfQz+1nGg09jr941MV2hklpZDuPEWt3Xcri9XOHoI1KYdZ0lR4qg/pKWuO4qsxQ==@kvack.org
X-Gm-Message-State: AB4q+uH3i1TNO6E+szxhHCLAWvHnAf94Fur4O1fE4cxvOC4cQQvvngKp
	RJZACHCtmfGADfgkVLKEz+hlOhao2VxqZkYQnVthn6UbFV57Wf/7QMsWKdgjy+P0sZG0zdxz+9N
	p9OgM39pHKxaLFIN+2EgdYmdOPUYInJM=
X-Gm-Gg: AZFdTZcfMRmp9/AQExvUZUIY7oAFlgs8abpyEl2XN8JCoVMHa5TDOV13eo79tfINSkD
	njsfLPNqOdPl8tzgvMZN/fgt92ttmLtvIJCFpm2kSosF667JH41VSo/UshJhfCwwgGeNfloOO/o
	LNiG6eNF8VH07V90ijF1j6U+FbFg4v0agvKO4qvafGDct41R1fM865Ez03S0+FvNLBG8hTB9goJ
	sN/NFL/DGHjAF1O9kdYkZ/rqbiKCByNS7mJpz2NwKeSYWcaxSAj4YJgejeieAmsmeEtcI0TSp17
	TqMIRC9ya89Ikn5ENdgPbOxaFUBato5eGHy5WUPLpKxdXSvfB+BnN2VE6/avTKLOfQOvsMu6JzU
	HGywJPpfAokPizHQAMxtvDdNXV/qRmYmc6eHfg2PnhH9N/2lropNXfXQJtMLmUVlhBUkz3w==
X-Received: by 2002:a05:6a00:b43:b0:8e2:9858:6e88 with SMTP id
 d2e1a72fcca58-8e9ea9bb277mr5334440b3a.43.1797276431720; Mon, 14 Dec 2026
 11:27:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAMgjq7DztGp0Byvm_Ri8U5OkE6VaRxyx_V3A1agjQt30NzBj-A@mail.gmail.com>
 <20261214095956.75498-1-baohua@kernel.org>
In-Reply-To: <20261214095956.75498-1-baohua@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Tue, 15 Dec 2026 03:26:33 +0800
X-Gm-Features: Aa3M54pAIdGUFgOKPLXHKUvj_sIqlb32x1H9P5YpyV4YznXRgRbwg3OB79gZzao
Message-ID: <CAMgjq7AyLEiq6AZZzA0WUG6ypEupBcgVjnrrSAQNQ3FFK0OafA@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to
 avoid a memory leak
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, axelrasmussen@google.com, 
	baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, david@kernel.org, 
	hannes@cmpxchg.org, kaleshsingh@google.com, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, mason@kernel.org, mhocko@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, stable@vger.kernel.org, weixugc@google.com, 
	yuanchu@google.com, yuzhao@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 11022180009
X-Rspam-User:
X-Stat-Signature: riyjeesi3p9o863xixwyp4mdfng43u6w
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797276432-699575
X-HE-Meta: U2FsdGVkX1+1PtMwdqGKiahz28Wb+86ED0Y9IKld0U6/npTSH3dGzUlI0elE7vMbLi2S/ju2FC9rrBINYP9fO/pGcn2SwZCTK5S6ccxXVsz42tJEDovU1VtsxKbBG12qbzt4+NG0FeBs3HJb1K0ZNOIUrFD72ubZzDcgzF8lggWnwOYCwlAcEr5kkgbhG2S1TW0+3N6HI9CSxvCrcj1hX0/GT5WWtzZUCzfjwmj7leSNwzJ9+g5Jw8Dl0+5OLLJ800rsfPqo0+qLSFDlNAg8iByXjCfLpT9mYzb11Gew3sGBHOaPCJJPPwayrqJVLQx/HumzcaJsBRu5MwQkpsMjLqdCjCvas93qkH4+052xd7VLAdc8fanh8B9rgsoXD7tEywDxPH8WCmmvIN9qT9/ubo/av9vJjFFKgbDjYKOFssKZakV5ID6obkRd23GFe/5Y9ORfyTQZuM0YBl/gkH+z7lmYaHMUfh+3mvOEyoux8aG85bWmGHUhT2d0Xn5Q1zIAiEONncZLC61RCZZSG4fsOHceu+sFcMr9ZYLunbo0cbtGwApsZhMrgq7V5yE6DNRrTgS6+LOeHwEu2GcjVGQsS6xIcyCkaTfSdpelrrwPaKSWfCVMhhNdxqGN3FvMUOfXMduBzpr41zqPqmkl8GZH4xqwVJ2xYcJQXt3TjNTNalPfudFEZ9hOxgbrebf3tW3g8py3ieaPIX/yUE1IpKzIIRdcdmLZc1X+LaQiZL1e5Zl9Dbiyt7gqXREbQYIUhDb7ek7Anf6ddJ7xa0Yh4DDZCc9kK8CBznFjTmLKA2a1AZMd9LXv8fGX8rvtw3vuLuMzikpBv7Arc/exGfLzLsP7tKOJjmmCg5PthSbcICTsgGrEpXTN3Y3j0302Q3r55rH/u5EFYmqFstgDRsLD3qt0kd6He3em6ozneJwBaKzANHttcP0PVhUW8xBYuJqu3vUVtTe1tk2rGSI8E2ICBIo
 iVmvuQz2
 PAzBJWwLHSwciZ5xotSUubKCPMieYMqWVbdQpTBRtlccHi/30Wuo1uBkbSMgwfCDFd7aoXa37Dz4dPNOEfN1FUWYNJV7r+KsO4BhGlKdSsHibjTS/cXjHgggR7cnI6E50M+dgNsu30WEAoPYHyktVF4EBg2silX4zHibZdqMJaVvwygDsdS1hRUWORmu2+ytFKEYvfRLJQuYGJzb3wu0hrFc1KUnvEi+TaWbn1SXDbFFvbwCN4JRPNxwWWImRLNYWouypg2h0m7v9PhMR6l7Y8lG/SB+CinGybwWTUB1mA9d99bLV4UD4K+8K5bu4VtPjYTbdw5LUZiAOs0MvQXTsU8T0nUfKuYuVKNgiF24y3jifAwkqH2O/C0mPFiuEEiSazWQqI3ZkNuSGeV94BwA8NA7J5oavh2KiN5ex+i4+7JdGoa8uwbDM5aREZHIccktZxjkLbYrqcEOtSuF0UvkCkQhmz+QVqQfmaoNbrc2RVvTgU+KJyAYo6W2SoHVFj4fOt/yXD910iscgP0ZKOQ5niEbjp5NnUwVofTCbBW5uyM8sUM+xf4iWiOfg7L4qMfHaISNQsL/YEAvNHbnwZnTaZiRIMkIp0WrYplxyC5sTTIi5QUFqfm/EXNZaQDlnMcLq54mGYUbXxhOzw23pSe0gqZ0sDYiKjRLy6e3ZRzFbi04biAEks0Gt0UbJ5HANA3QfReS7dt+1BxJVkeGRRiA/9Ojxqw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 6:00=E2=80=AFPM Barry Song (Xiaomi) <baohua@kernel.=
org> wrote:
>
> On Mon, Dec 14, 2026 at 4:34=E2=80=AFPM Kairui Song <ryncsn@gmail.com> wr=
ote:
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
>                                           filters[gen] =3D bitmap_zalloc(=
)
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
> ---
>  The patch was originally proposed by Chris and passed on to
>  Kairui and Barry by David.
>
>  v1 -> v2:
>  - Use cmpxchg() and bitmap_free() instead of moving
>    reset_bloom_filter() under mm_list->lock, as suggested by Kairui.
>    This avoids a potential lock ordering inversion on PREEMPT_RT.
>
>  mm/vmscan.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 5f95176f7969..e4847142b566 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3180,7 +3180,7 @@ static void reset_bloom_filter(struct lru_gen_mm_st=
ate *mm_state, unsigned long
>         unsigned long *filter;
>         int gen =3D filter_gen_from_seq(seq);
>
> -       filter =3D mm_state->filters[gen];
> +       filter =3D READ_ONCE(mm_state->filters[gen]);
>         if (filter) {
>                 bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
>                 return;
> @@ -3188,7 +3188,8 @@ static void reset_bloom_filter(struct lru_gen_mm_st=
ate *mm_state, unsigned long
>
>         filter =3D bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
>                                __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWA=
RN);
> -       WRITE_ONCE(mm_state->filters[gen], filter);
> +       if (filter && cmpxchg(&mm_state->filters[gen], NULL, filter))
> +               bitmap_free(filter);
>  }
>
>  /***********************************************************************=
*******
> --
> 2.39.3 (Apple Git-146)

THnaks, this seems good.

