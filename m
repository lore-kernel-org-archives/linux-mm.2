Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17564606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V46KmYqJ
Received: by kanga.kvack.org (Postfix)
	id 9BC926B00EF; Mon, 14 Dec 2026 22:28:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 96CC66B05B1; Mon, 14 Dec 2026 22:28:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 85B9C6B05B2; Mon, 14 Dec 2026 22:28:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4FDE26B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:28:15 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C4BE01605F1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:28:14 +0000 (UTC)
X-FDA: 85544784108.11.61D0A85
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id CC1CD40009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:28:12 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V46KmYqJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797305293;
	b=P8t3haVYO55XVixXxZnti1ZbxLZlaIfL+nhS46wu+loynkFSqnjXfC+xMFie3P95yGo/gI
	F2AzdPGVl/fuxS9bcsM8foHXDArGCId0SH72e/F6UT4hdRQFCeFlq+oWgVEm7w1ectRTnC
	x8BuwZwcfZuYKcJ+vVXVtZTBVWOCO/s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797305293;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F+t9lYOgUo/pZpTOUPjT8THCza6ZGiAcd2Ez92o6CYQ=;
	b=ZaUVrYf81GV3e6GS7MtYB106Dhv1VlT7Y+fT872WuAAryaVQvVKidasyc32HDiSix5PnK8
	X0kEkZo9jGd98isqw1RhPx3jVVZud/hy5lkscrR3itU3z7QFHNCVcLaZVWxouG+n8qnypc
	s1U6y+qZLPCDj1JTTUXYXyfAwqDSSf4=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V46KmYqJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0BEF943C0B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:28:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D93311F0156D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797305291;
	bh=F+t9lYOgUo/pZpTOUPjT8THCza6ZGiAcd2Ez92o6CYQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=V46KmYqJ64+M4MPv5NDVqD0JOZq976qIQe7Wq1eVsxmVIiZBctFia0Ym+2z2Q7+cx
	 yNwaANKqRiMUS/DYdm+AxTr2QEaMnkxop0kgjceTG2hIh/upf8gPo6g368+TErm0xP
	 cGVXLSp1w0pRnmY3h9uI7EiQFmnF6lm7k9761tTAdwtqFv7r+afgPPgkU5IYKRkkFf
	 VH3NszRvQTH7ioI9GQkvV4dSggZCwM3Iq4D/YQthyoBdrhFPvNKkoES3cx576Z8ouY
	 +Cuymhu+IKptSRazG+uR+8NKDFKE/pZ6MINV8DFYG7+HRIZc2Y1oKomxQvAQwzimbk
	 PpUGadWnJyxTA==
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93a40a9a01aso88904885a.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:28:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEZnkRAvBIS2oZOSYGMYeB8GMLtN7EofJKO5NIn8AX+Yxo0XwQMzkwDh5GXRBUKVU7Ac5k+GAPLZw==@kvack.org
X-Gm-Message-State: APuU4Z9uahmQlm5BbijroMLT8VM+LX4xUYtqaW8DZsJ2dxxvEeVCrdOs
	UD/AbOKjClUwVmdDYkuORLOJ606yoQHUUZ5hp47N7mi23nxQKNS7YEgj9o9AnkI5BIlxW7puctq
	Nk3pYo9wuxJGBYixTuJzmHJB2oNGw7BE=
X-Received: by 2002:a05:620a:440b:b0:94a:9a16:e3e6 with SMTP id
 af79cd13be357-94ca9355a82mr385719485a.26.1797305291230; Mon, 14 Dec 2026
 19:28:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
 <20261211072047.1868714-4-chenhongfeng0212@gmail.com> <sashiko-outbox-265159@kernel.org>
In-Reply-To: <sashiko-outbox-265159@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 11:27:59 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4z9QNCEuR-NUL9dVr7d8CWuR+OfbYJLrUFZymfjYsanow@mail.gmail.com>
X-Gm-Features: Aa3M54pVu5CnzT7PgSCRkvW7bcDUgFcQbYP9gi3thZMaLKfJePiErwFcellKKWQ
Message-ID: <CAGsJ_4z9QNCEuR-NUL9dVr7d8CWuR+OfbYJLrUFZymfjYsanow@mail.gmail.com>
Subject: Re: [RFC PATCH 3/4] zram: batch statistics updates when freeing slots
To: sashiko-reviews@lists.linux.dev
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Jens Axboe <axboe@kernel.dk>, 
	Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Yosry Ahmed <yosry@kernel.org>, 
	Wenchao Hao <haowenchao@xiaomi.com>, Wenchao Hao <haowenchao22@gmail.com>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: uab9aji68h7cb1thoff3kkf7f36toyub
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CC1CD40009
X-HE-Tag: 1797305292-718079
X-HE-Meta: U2FsdGVkX1/QUmhcDdI1Bef0a1DAIbjfZgUx7IlHOsBF/cGLZHHZ55nopgGYcQ1ogNdjU7ypG4e8zkwYZbYA/AufRZZowRUxQ2dTJrQXHl0XIf4dxcX/KUzN09HUm8Q54vBfoqfq+7Nzm+8FuA5ddAfav1VuRCC1wS6xs3wGmFffxnPBcaIFYmpN5JzEzgX4ERhzVwtd9XCw8XhDV0ux4Menoc5HWxswj4ocjhgoRb+yhI5Lsd1RAugcRl3Wyft2LI3V7sh/FrkdWveGCaxld+U6txzUuAFwdNsKu4HH1XrwxN1ciEd4Ex9CY0hnQMXzl+oZu/uZsJYldRgL0fNh58MJh+BfVMzVUrly9h/R3tbnDyQWBFRaQj6EGOrMVGhfZSFIY5tTs6h+sM3171emi9GC/LPjkE6u7ss7CjfbQbcvrYFNVwIItWMjtRqfH4EGbAVmiPMAJ9ellSLI1APk01JKg2ycjApsqH3kYfx33mhxrX7nh/fFVmYYKlZlT4eVENy4dmy995GxLOm3SlMVxRU5WLjho7h9RjexhjOsRG4fGXP6seMdZqV1DAp1sJuGo/hJYC6iWb0YE5Nj55x+5jWwg4NZ45rusfZg35zXck4w6hbpdSjizKZ3pIbxznIMgKdWL3dHbXtnUw4fc+TFqeGJNhhYTxrvRGK7TNLq7EI/lOlo56ya+oLfbLfueggnhpOAVEYv1jy0lGGXyeuqOVllbXIH4V62yBS9tLJo0jPWESt5AWyhPomJZfwAiF1kPKdKTTyfuGCzexEshklwity729fu45x+/qAd8eKm2ola2e2DmyWJsVQQJWBTb5TyqmDksBuTGKdjE2hYzzFETQTw1pPnznsXJ3iIW9LgdLgEXA9JJMK9otdJY7xNzOHJ3W9EcvABKU6a9+t02RNu+EK3UJvCCSMAqCjMOHccsnhfEj3+F5mgvjtccBwEQQ5OykTLZ5/Ay6QXvHDoiAM
 jhkgnIvE
 vlZCR7MAyW8V73hlxQM5r1aXv4N84z9MXt7X8mtrCQNmD5gEYYjaOqRgdpbCv0Q/wi+uIPyJEXPExYWwZzt6qw3B03W2krXPZGvnTNTW2naSXwyAigwCuMprwHyfhAeZtao1BAZqX2DdU1svPrOz2zKBwNM8N3RqN7ruFLLwsl2XHWOAJPXjerqB+tKmnFDevTw9Zl2jMk/m+i4yHlogTqQnHctVvuxGwrTgkCoyyyLWjDjWh6kEzSJLpUts3xEfLrmPOla/IvKwz68FAY+w9quJfuAP1+dvP1gFSzLiNH/+NUuNW7MNavjIk6gK9gdV9aIHuD30keCO6paeVXbNevBBECN/U0paqWIFyMDS82rZhYNfwMt1/BKwOny9mpAeOdcWQCLxZNXeORoSBA5dY5ibcsZdsptKkYnHZeE9Q9bbxNkO98hzuJpnF2Sn9YTWxgZZ6nIFwfCPxvURIu4vb5ZyS9O5Bi1GPqLZDyCNXIVzmveT9rXu7iy3PJKj6KO5KmUgRs6vLtjYC4xq5iSorOebl2eFA1UDwkEqG4AR7gEFDeox5EYyWloZLWY2PwfO0zkh7AoFM6sQqjHjARFiM/YndxaCHyY545KPvVqQwHxPu148Kgl4v7xwwGm94MonBkVqZEiclYUUG0J8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 3:21=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] zram: unlock slot before deferred zs_free_batch() in
>   zram_slot_free_range()
> --
>
> commit c3e441ee88f0ece5cd0c2b945cef9a1bbd53b909
> Author: Hongfeng Chen <hongfengchen@xiaomi.com>
>
> zram: batch statistics updates when freeing slots
>
> This commit updates __slot_free() to accumulate statistics updates in a
> struct slot_free_acct and defers committing them to
> slot_free_acct_commit() after freeing a slot or range of slots.
>
> > diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_dr=
v.c
> > index 3413ed45fcc46..184eae3486d20 100644
> > --- a/drivers/block/zram/zram_drv.c
> > +++ b/drivers/block/zram/zram_drv.c
>
> [ ... ]
>
> > @@ -2875,6 +2895,7 @@ static noinline void zram_slot_free_range(struct =
zram *zram,
> >                                         unsigned long offset, unsigned =
int nr)
> >  {
> >       struct zs_handle *handles[ZS_FREE_BATCH_MAX] __uninitialized;
> > +     struct slot_free_acct acct =3D {};
> >       unsigned int i, n =3D 0;
> >
> >       zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, nr);
> > @@ -2887,7 +2908,7 @@ static noinline void zram_slot_free_range(struct =
zram *zram,
> >                       continue;
> >               }
> >
> > -             handle =3D __slot_free(zram, index);
> > +             handle =3D __slot_free(zram, index, &acct);
> >               slot_unlock(zram, index);
> >               if (!handle)
> >                       continue;
> > @@ -2901,6 +2922,7 @@ static noinline void zram_slot_free_range(struct =
zram *zram,
> >               zs_free(zram->mem_pool, handles[0]);
> >       else if (n)
> >               zs_free_batch(zram->mem_pool, handles, n);
> > +     slot_free_acct_commit(zram, &acct);
> >  }
>
> [Severity: High]
> Can unlocking the slot before zs_free_batch() race on
> zram->table[index].handle with concurrent I/O?
>
> __slot_free() clears the slot's flags and size, but leaves
> zram->table[index].handle allocated until zs_free_batch() runs.  Calling
> slot_unlock() before zs_free_batch() exposes that half-freed slot to
> concurrent zram_submit_bio() callers, such as a non-exclusive O_RDONLY
> open of /dev/zramN (which swapon's O_EXCL open does not block):
>
> CPU0                                  CPU1
> zram_slot_free_range()
>   slot_trylock(zram, index)
>   __slot_free(zram, index, &acct)
>     clear_slot_attr()
>   slot_unlock(zram, index)
>                                       zram_bio_read()
>                                         slot_lock(zram, index)
>                                         read_from_zspool()
>                                           zs_obj_read_sg_begin(handle)
>   zs_free_batch(..., handles, n)
>     __zs_free_one(pool, handle)
>       record_obj(handle, 0)
>                                           zs_obj_read_sg_end(handle)
>                                             handle_to_obj(handle) =3D=3D =
0
>                                             get_zspage()  <-- crash
>
> In this window, read_from_zspool() sees the flags cleared while
> zs_handle_is_allocated() is still true, and enters read_compressed_page()=
.
> When __zs_free_one() zeroes the handle, zs_obj_read_sg_end() decodes
> obj =3D=3D 0, crashing in get_zspage() and leaking the zspage read lock.
>
> A concurrent write or discard taking slot_lock() in the same window frees
> the handle and double-decrements ZRAM_STAT_PAGES_STORED.  Deferred
> zs_free_batch() then crashes on the zeroed handle, frees a newly written
> handle (use-after-free), or decodes a same-page element as a handle.

This seems to be exactly the same issue as in patch 2/4. Once we
fix the locking in patch 2/4 as suggested in [1], this issue should
be resolved automatically.

- [High] zram: slot unlocked before deferred zs_free_batch() in
  zram_slot_free_range()

[1] https://lore.kernel.org/all/CAGsJ_4yEz_+6iJx8Y9C2WY-dwk56Djc=3Dg6au1F19=
wk8DyUu6iw@mail.gmail.com/

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211072047.18=
68714-1-chenhongfeng0212@gmail.com?part=3D3

