Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73CF4606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJ9Dmi0+
Received: by kanga.kvack.org (Postfix)
	id E124F6B00EF; Mon, 14 Dec 2026 22:18:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DEA5C6B05B1; Mon, 14 Dec 2026 22:18:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFF176B05B2; Mon, 14 Dec 2026 22:18:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9BAD06B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:18:29 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B843C120603
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:18:26 +0000 (UTC)
X-FDA: 85544759412.05.1B77B8F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id D3EC8100004
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:18:24 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kJ9Dmi0+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797304705;
	b=l24oplZ131ptSMEEeaV+RkeHDn+KumKT1ee3fFnOhG/eHEu0BzXA5ee2mNEBWZevj0grTU
	jKDgKCtazMpTDGydvE6AxzJT1WfbmpjsRzFIO+ztq/QI8R65rg6ToRRdlJisByeii+p5Co
	4HKERTZbZN/Asp5BVR/aSPBImXmdh34=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797304704;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FfQ4hDfQtGObOhBDFhI3U8TpKHVjopqyZUG/zxuNGfM=;
	b=Jq+GXx2nFSKyh8YCPrOMOaeQpjLHmwhfTMCnjXmx4hEkm4UnATXOJXsybWe/t2nJAIXN2K
	wI4q4LCWrCMIBBHsE8MBzPC0UC4+nVkCu9nhGXwRaF5eRTUKOPQ8jvmjMHUfqV97Dnz2/d
	oO5DKIqK0Buv4lRobYjFe/o5Vu1Sm/Y=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kJ9Dmi0+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D4D336204C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:18:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7E7A1F0156D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304703;
	bh=FfQ4hDfQtGObOhBDFhI3U8TpKHVjopqyZUG/zxuNGfM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kJ9Dmi0+KpYRu6HbHQaqq5JjUeVOnvMunDnQSSLXD3kCd+rl6cZZ8k3EfvLJSebcX
	 8JebGYZ6lJeTDHvEMbF4poE0Y39uQcUEckXV/qFi2t1rerQR0FwzfPf8u4XCx4bueZ
	 hOzbvb1taJ6u4REYcGt4yi3sAIrL7fUY0r7kOPoJMVUBWbafKNABTBNLmtljNNMhtA
	 TA8opJRy3SEJE2EozCk9IigUpaepkBPbh68Qy/Sd4L/yjsybOqZ0eQmsyC9nML46NF
	 K4ytCde20249ZVjvTPqXI/JozW2wH9t+iqoYSt2WyRoewl4szidRIjwZlNQo9p0QJ6
	 rqUduFpNCkrPg==
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f3c616c84so23890485a.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:18:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHhKd7IdsKn88krClmRvB4+tiO/5F+pq30OMt5XxPhbJqBEKtCx2dq0vAyvTorwJxVPgD6QPXuxZQ==@kvack.org
X-Gm-Message-State: APuU4Z9ySJN/yVCk2q3jrCEVartrhmPOzNDAFkRDounKC3GSMgqdcWK7
	AWbWacPbgzRRrTfsQF/3DQbbk1tUrYwjHrI4OGe1lBU3UqzjS4a10N9E1T9mcWUv/u6+JScOEkS
	tcZ5AGCruQTu3XZ+QBXBJCwncx2OLiBQ=
X-Received: by 2002:a05:620a:4552:b0:94a:9c0:c337 with SMTP id
 af79cd13be357-94caea7d0d3mr164322485a.46.1797304702605; Mon, 14 Dec 2026
 19:18:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <20261211072047.1868714-3-chenhongfeng0212@gmail.com>
In-Reply-To: <20261211072047.1868714-3-chenhongfeng0212@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 11:18:11 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yEz_+6iJx8Y9C2WY-dwk56Djc=g6au1F19wk8DyUu6iw@mail.gmail.com>
X-Gm-Features: Aa3M54opustLunxUvGt4PpI_k8yJlHK3ZrMPspbUzsk3adfiMn2TK-DUzvLUFqs
Message-ID: <CAGsJ_4yEz_+6iJx8Y9C2WY-dwk56Djc=g6au1F19wk8DyUu6iw@mail.gmail.com>
Subject: Re: [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to swap_slot_free_notify()
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Jens Axboe <axboe@kernel.dk>, Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Yosry Ahmed <yosry@kernel.org>, Wenchao Hao <haowenchao@xiaomi.com>, 
	Wenchao Hao <haowenchao22@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: s4q4ctj4meuh4pxooqu9hp7pr7epbpib
X-Rspamd-Queue-Id: D3EC8100004
X-HE-Tag: 1797304704-154676
X-HE-Meta: U2FsdGVkX1/Bbi17Ra7A9VFHV+eiUczbjaKwHBKOZ9yAkgG74IZaZAidLAjL5pLzZIAaQYaj80+0A/I+meAmGDcFnTcFltiAiBSzhCr1J9723xobMApbe2aR6XSpI2qzscYvKq7U3QgiJScuu4WmKhABXgTVFUznL33MFxcOa2iWRCK0ktzQscpWZHqP5NL5S83n0lYONcBd4tXaL20ct2WHQepp2j1BQiEFFlETrBKh0muIXf5aQtYRMOyukakdR4+Gj551MF+BcMeILiIR+8fvg+KnxOHS0oawZnA7dtXhxVX4xp8mFKtwKjHFk0S4SRRQbrRgv67wxCxx2Y9UjnJmiiHP/m2GoeqxCeSBisN5SHhdTzo9znL6kjqI9ABgnCru/diOlRnoJAO2+tF3pHscZF+oFTZvK073o3dKPBljgcCg4/4dXgJ59j/51A3xAU7Pv+EB2y/tuQr/TkQaPS7aUxPAhaW0D3eigosY1lmIvfCwtJFlouqAWw1GO8ORzX0XubKvpLZsV77lBRMSaBCgZkAtW6/MyA+bzArs8t7tOlXQLyvwQsmqA2+fMy2T12yK24p4K8iZB456O9kgDr7iIhPO9BBlZVxZ7bzphjg/0B11yIIcacqnHX2+SKml3J3dOXyoYnKuQoheJ0E/REJGr8lYM5iTfxVqhpMtcx61pZpJReoJZEDG3chmfp//nCXFBRh6ZCeSouGyIVFDJwI8I2qsfzMaVjVqhk4KR2HsV5Z7J0PYoudlNdPNR/04/dmHLYsuCFB101tfddgLhJey4REAeW6qUW661JzoCh7/mW0WrJ4auFhbNcAC9h65hwS7l60xx/TJ82eiKgpYfPbprJxc0myaUtRu/bgP1IUrzObg5C21GyTZm/3MzgDjVb946K+Zs4b9js5KzvZm6g9lPvcMwH0fhci2Eb36cXNLnpQK0AG07mC3D2+BW9jX/mPiKZcvJBsTN+Vf01L
 0dMUoNOz
 s8Sj66X3hY/QsVNPCU2KmlQI0/3Qjczyv92zp9cx007bjxUDOFQNpLCD+IUxh9BotvHTQDK3f3wi4QIkNLLhuzFQLjRwDxZUoduwXzkwmS4yxs6TvcDsAXyjiGPn3iidtGAlbcVFFbwEg52SouIR2bd+HpwMAbi0ocRk3stI14ljNFdoZvJy7k8oM0FaIEqIcVkMb1M9h/WUWk3pFAVzBfuJAuiprzCmoGGPOHIWDWL3RAWH2FBr18LR/9/F3SuJMXxUs7GyPBPm+GsBGHm9uKjOqdXT/Hefhp6/BrUjgVOPACuGluQJScHqDJ1YFR8x8+gM3afCs2Og43L6IzePiuKH/tL5HZ9zCfMbnmXbD2h6Zv/keTDL/WqXHcfw9L4jxYMqDe6Iz71izvgLpYnylSWdkA6eT8wfRXQnJ1tzV8qt54diI4VOEddjqX3cq2NUXGR/dcUGuJiBkEI+9u+4AJbV7BKtffN5FdCCEokh+u/t3YcBbob59KBGK4VsIorD1ZqThJoAKIKXW2kTFo0UcTVkfjheU5+eT5fLuQHkaeXIDTtS6D3kN2aHRWyz9MO3md6DiHAjQGayJTvkKeGz0nLlzmjdJBaHmoRq3WHcANZty5SNtgtAIpBKDMg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 3:21=E2=80=AFPM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> From: Hongfeng Chen <hongfengchen@xiaomi.com>
>
> swap_range_free() already has the freed slots as one contiguous range,
> so pass the whole range to swap_slot_free_notify() instead of calling
> it for each slot.
>
> zram_slot_free_notify() still clears each slot under its slot lock.
> Instead of freeing each handle right away, it collects the handles and
> frees them with zs_free_batch(), up to ZS_FREE_BATCH_MAX at a time.
>
> Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> ---
>  drivers/block/zram/zram_drv.c | 58 ++++++++++++++++++++++++++++++++---
>  include/linux/blkdev.h        |  3 +-
>  mm/swapfile.c                 |  7 +++--
>  3 files changed, 59 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.=
c
> index 6e1d25f51da6..3413ed45fcc4 100644
> --- a/drivers/block/zram/zram_drv.c
> +++ b/drivers/block/zram/zram_drv.c
> @@ -2088,7 +2088,8 @@ static bool zram_meta_alloc(struct zram *zram, u64 =
disksize)
>         return true;
>  }
>
> -static void slot_free(struct zram *zram, unsigned long index)
> +static __always_inline struct zs_handle *
> +__slot_free(struct zram *zram, unsigned long index)
>  {
>         struct zs_handle *handle;
>
> @@ -2129,16 +2130,26 @@ static void slot_free(struct zram *zram, unsigned=
 long index)
>
>         handle =3D &zram->table[index].handle;
>         if (!zs_handle_is_allocated(handle))
> -               return;
> -
> -       zs_free(zram->mem_pool, handle);
> +               return NULL;
>
>         zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE,
>                       get_slot_size(zram, index));
> +       zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
> +       set_slot_size(zram, index, 0);
> +       return handle;
>  out:
>         zram_stat_sub(zram, ZRAM_STAT_PAGES_STORED, 1);
>         zram->table[index].element =3D 0;
>         set_slot_size(zram, index, 0);
> +       return NULL;
> +}
> +
> +static void slot_free(struct zram *zram, unsigned long index)
> +{
> +       struct zs_handle *handle =3D __slot_free(zram, index);
> +
> +       if (handle)
> +               zs_free(zram->mem_pool, handle);
>  }
>
>  static int read_same_filled_page(struct zram *zram, struct page *page,
> @@ -2860,13 +2871,50 @@ static void zram_submit_bio(struct bio *bio)
>         }
>  }
>
> +static noinline void zram_slot_free_range(struct zram *zram,
> +                                         unsigned long offset, unsigned =
int nr)
> +{
> +       struct zs_handle *handles[ZS_FREE_BATCH_MAX] __uninitialized;
> +       unsigned int i, n =3D 0;
> +
> +       zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, nr);
> +       for (i =3D 0; i < nr; i++) {
> +               unsigned long index =3D offset + i;
> +               struct zs_handle *handle;
> +
> +               if (!slot_trylock(zram, index)) {
> +                       atomic64_inc(&zram->stats.miss_free);
> +                       continue;
> +               }
> +
> +               handle =3D __slot_free(zram, index);
> +               slot_unlock(zram, index);
> +               if (!handle)
> +                       continue;
> +               handles[n++] =3D handle;
> +               if (n =3D=3D ZS_FREE_BATCH_MAX) {
> +                       zs_free_batch(zram->mem_pool, handles, n);
> +                       n =3D 0;
> +               }
> +       }
> +       if (n =3D=3D 1)
> +               zs_free(zram->mem_pool, handles[0]);
> +       else if (n)
> +               zs_free_batch(zram->mem_pool, handles, n);
> +}

Please, no. We don't want a separate `zs_free_batch()` API alongside
`zs_free()`. If `nr =3D=3D 1` really needs special handling, just provide
a fast path within `zs_free()` itself. Yosry has already shown a good
example of how to do this:

https://lore.kernel.org/all/20261211163954.2782889-11-yosry@kernel.org/

We can simply do:
zs_free(zram->mem_pool, handles, nr);

And if `nr =3D=3D 1` really needs a fast path, please implement it
within `zs_free()` rather than providing two separate APIs.


For the below Sashiko issue:

- [High] zram: slot unlocked before deferred zs_free_batch() in
  zram_slot_free_range()

Perhaps we could do something like this conceptually:

nr =3D lock_batch(...);
zs_free(zram->mem_pool, handles, nr);
unlock_batch(nr);

Also, you're calling `zs_free()` outside the slot locks, but we
still need to hold those locks while freeing the objects.

Perhaps we could do something like this conceptually:

nr =3D lock_batch(...);
zs_free(zram->mem_pool, handles, nr);
unlock_batch(nr);

In `lock_batch()`, we could use `slot_trylock()` to acquire the
locks one by one. If any attempt fails, simply stop and return
the number of slot locks successfully acquired so far.

We have quite a few similar batching patterns in MM. For example,
take a look at folio_referenced_one(), where we do:

nr =3D folio_pte_batch(folio, pvmw.pte, pteval, max_nr);

> +
>  static void zram_slot_free_notify(struct block_device *bdev,
> -                               unsigned long index)
> +                                 unsigned long index, unsigned int nr)
>  {
>         struct zram *zram;
>
>         zram =3D bdev->bd_disk->private_data;
>
> +       if (nr > 1) {
> +               zram_slot_free_range(zram, index, nr);
> +               return;
> +       }

Again, I'd prefer not to have separate functions for the range
and single-slot cases. Having both feels rather awkward.

If `nr =3D=3D 1` really needs a fast path, please handle it internally
within `zram_slot_free_range(zram, index, nr)`, or whatever we
choose to call the unified function.

> +
>         zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, 1);
>         if (!slot_trylock(zram, index)) {
>                 atomic64_inc(&zram->stats.miss_free);
> diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
> index 215753171cef..6e00ad2f2477 100644
> --- a/include/linux/blkdev.h
> +++ b/include/linux/blkdev.h
> @@ -1589,7 +1589,8 @@ struct block_device_operations {
>         int (*set_read_only)(struct block_device *bdev, bool ro);
>         void (*free_disk)(struct gendisk *disk);
>         /* this callback is with swap_lock and sometimes page table lock =
held */
> -       void (*swap_slot_free_notify) (struct block_device *, unsigned lo=
ng);
> +       void (*swap_slot_free_notify) (struct block_device *, unsigned lo=
ng,
> +                                      unsigned int);

I'd prefer a separate preparatory patch that just adds the `nr`
argument to `swap_slot_free_notify()` and passes 1 at all call sites,
with no functional change.

You can also update the documentation in the same patch to address
Sashiko's comment:

- [Low] docs: stale swap_slot_free_notify() prototype in locking.rst

>         int (*report_zones)(struct gendisk *, sector_t sector,
>                             unsigned int nr_zones,
>                             struct blk_report_zones_args *args);
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index bad1e45878cc..fae4be6da633 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1386,7 +1386,8 @@ static void swap_range_free(struct swap_info_struct=
 *si, unsigned long offset,
>                             unsigned int nr_entries)
>  {
>         unsigned long end =3D offset + nr_entries - 1;
> -       void (*swap_slot_free_notify)(struct block_device *, unsigned lon=
g);
> +       void (*swap_slot_free_notify)(struct block_device *, unsigned lon=
g,
> +                                     unsigned int);
>
>         zswap_invalidate(si->type, offset, nr_entries);
>
> @@ -1395,10 +1396,10 @@ static void swap_range_free(struct swap_info_stru=
ct *si, unsigned long offset,
>                         si->bdev->bd_disk->fops->swap_slot_free_notify;
>         else
>                 swap_slot_free_notify =3D NULL;
> +       if (swap_slot_free_notify)
> +               swap_slot_free_notify(si->bdev, offset, nr_entries);
>         while (offset <=3D end) {
>                 arch_swap_invalidate_page(si->type, offset);
> -               if (swap_slot_free_notify)
> -                       swap_slot_free_notify(si->bdev, offset);
>                 offset++;
>         }
>
> --
> 2.55.0
>

Thanks,
Barry

