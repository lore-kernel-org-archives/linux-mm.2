Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F358606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/Z/rg9y
Received: by kanga.kvack.org (Postfix)
	id 4980D6B05B9; Mon, 30 Nov 2026 11:02:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 449476B05BA; Mon, 30 Nov 2026 11:02:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3381E6B05BB; Mon, 30 Nov 2026 11:02:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7E9A96B05B9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:02:26 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A55D3A0B20
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:02:25 +0000 (UTC)
X-FDA: 85492252650.12.94C88DE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 4604C40011
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:02:23 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="T/Z/rg9y";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796054543;
	b=kjPmHsKkFsNl6rueGivyzfZaMLlTUN73FF/DKUcCAbB2VTktC0ZQ4f7VXBeOTUpo2nCyTc
	alNUJwpMQcSEnhFtG6LcdprwkeXTnc0gLZp/6BKSRjFwMhhkfJzNO2V+XK9sfBrlGnG6Tb
	ZQaKslIgvQHqCmHsezyL9yJrK2cIh5E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796054543;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DD+enpvXwyPsNA0DXB9ool1OLSiimE1+mcINjzAigl4=;
	b=xfW87v1UOijoqV6Nk7DpuxAiFGi1lW83TSskvAgYimcVzsXtGk2YVBs+H+tRBVwRoDZgvD
	6/VdTh7cNbdwZekklmQ15hSV9TTKPJsbtcxBnlvzSUngXEgqoc7ZDBjmdS+fUKXtj6wD9I
	yHtb59/RtLPrtCCAmDD0Qiyr3ySgmZ0=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="T/Z/rg9y";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7B7084445B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:02:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3F5E1F00896
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054542;
	bh=DD+enpvXwyPsNA0DXB9ool1OLSiimE1+mcINjzAigl4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=T/Z/rg9y5HfoRNMbbH86eW1dHlD5O9bsqEH1YZF4j7dobKPEl2UzRSAM/uoqIcflI
	 CTzxCEFBZXL9RBJ3dy2oSBtwKf7KlDSuSY/yfXLKpLKJBuq9vOyRyQuEsezAzZXcZB
	 THUiAxvJhcCZdU2U8U5zG/czwoybG+NDqlpGNrvPsdzxVz//xdlqW0K0hbf0RMdFT4
	 WjTlPGBuX6nBmu57TgL4EAb6pd6/7mba7W2ez41E+JBBku0skbw2KlZdF25GiEkMJ7
	 XZPV0gJfl8eJMO9CqbC8bnVtNAiedKvfzVmqOI8kHVOQsgZLeLplRfSx3oz7VA2LM/
	 OpcMXg3uHhYkg==
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso12540545a12.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:02:21 -0800 (PST)
X-Gm-Message-State: APuU4Z8dqygqzvUZ+y4/u1z8fcwZvpjFChh2B47qQ6aRs6ZAYIfm8tA5
	M23213vWFQ/eNu3KiGmA0Fjq62Uer7spTI9lvaCu/3uQqnJ2jvecxAzugxgKVaAfWZPvh+5/5kw
	6ZE5ayRX7GpF/BgPK9A00hXpFhV1AXbRGTX6uYIFHDg==
X-Received: by 2002:a17:907:5c8:b0:c52:16ce:c353 with SMTP id
 a640c23a62f3a-c5216cec455mr206917666b.18.1796054540636; Mon, 30 Nov 2026
 08:02:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795439990.git.lianux.mm@gmail.com> <ed722bf572f44133ee44f5b2c3d90f53b99f38e2.1795439990.git.lianux.mm@gmail.com>
In-Reply-To: <ed722bf572f44133ee44f5b2c3d90f53b99f38e2.1795439990.git.lianux.mm@gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Mon, 30 Nov 2026 08:02:09 -0800
X-Gmail-Original-Message-ID: <CACePvbWxj51BCy2-JVDQwqsZtBxNzUVkRHOu1NdzR+VXntWUUw@mail.gmail.com>
X-Gm-Features: Aa3M54qTEr34LDQSSJOlLxy8TZWPJOBWS41y4nMil1yODPipmN4Hts4KOxSBvDE
Message-ID: <CACePvbWxj51BCy2-JVDQwqsZtBxNzUVkRHOu1NdzR+VXntWUUw@mail.gmail.com>
Subject: Re: [PATCH v5 13/19] mm/swap: bound synchronous discard outside the
 allocation reader
To: Lian Wang <lianux.mm@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Kairui Song <kasong@tencent.com>, Jihan LIN <linjh22s@gmail.com>, 
	Kunwu Chan <kunwu.chan@linux.dev>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Thomas Gleixner <tglx@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 4604C40011
X-Stat-Signature: h4i8cxdhq1bk3cqa4qyru33xrrj64g37
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796054543-330542
X-HE-Meta: U2FsdGVkX19P52mEute5QDrlnOTdyH0gyYHQuIT1CB7LXD+Ix8+L8FGDWIu+Zwykb54iBJrlYAXnpKMOfekXTqiBHkBnMxBqQGAeWK/WFgSQLxAux0B5KqUiLiUDqk408et761cxoyRf/0+sxt6HwtFqvNmKQIuZsxhexQ0u3lWhYY6IEAP6iJEYSYQtdWBDHBBsHtS6VeofIbvGGiMq1nRTV8MT1nwQ0ybFWPRYLDFmdCJSnH3FSLAMsCL7pYkktpi0MrjDmM3i9ilJySkO8ChWljhqsMy4uOBtxTlnN/qbsGnBFr6RmGY8Vm4xFmLZqrX1zeTVaqk0qMFKPcEj+s5Bx5L3IWJWvroRcOipk968j2UY9Ta5ZmUCshxKRzt6nH5OMElFyl/4V2cA//hQze5HWEOZbMStlW0blcUPbMUgN16QqGwdPYS5TxbbrQLQ3H6yPHkbkjkyG+gcwYLZPkK+Ef/jOnzUzKgpPlR6iLpJQM3dNeFWWiyU7f+9/mQMd62T8KashlDT5DgDiTZ3JNzFX8n6FqEfDrH7WXjTIu/8zBfPoi/zQPWimK17PwgZmUt3jB/ndbZNfBT8V2RBFGg0dIQutQL5pD840AfV3RgcWW0syFk1DMYCKRD3ymrwdBHdfgLjEUlT6ZHLEV8iB8BDil4mmbc7VHUhlegAKVJazuCqoHUabMzHo9+J6mg3/6naRl69n8gIs4wlEX0mtxjqt3C72MfrNcCLfGfv7JXEwWVjOTmkBlcW4bq70cg4+miLujj9bNEiIsGMpd0B6sfgYmZCcDD0lVeuHPkmg7mihEC2jLeaotn7Lk49d1o/ygSdbUaMyOigZSzbps+do1cXQD22hSnJaMjTWMu07wPOAQD7dKEym4WvS9wkAyYWp+ipkpShiltaZaYrCPD17Tiw2J+NA4+HkNDNtxqzy+YmEKy2KZABM0sQfbrYjAuR14c1PjEaMOrF8afkzBJ
 wd2z/lIa
 iImeUkox4eWp0WK7E2F/+2a5JqWaOWkywkaRm7DyCleCBOHHeZZrdnEHxN9ANcKguGtmXrlE9JE4ofX8g/TpCYZMATl2qavrbqfB+Q03bhBovICEMxZjeDyWpZf3n9/9wfQEyvT0xo0mrK3FF/bkP/NK9GXGgdhAhek6bWABBJf/YCYtX2IKLeDnwk+2ua8wSqGpE7y8x8e9UOvMxKd9GHGXt/wkIexkorFKq198iF9jHcfdVIs9EGohPEHyJIECGRhgLGIV6ZoBPJJFtfl4BMKw4/SXh+zlocxNc9KuYsjLeP5dWeieQN73hmIHpiVMnggaRwAfNLYvT2VKR5Anu5n0YehbaHlzaV8oPm5B7RU/XAb4OCI7AtG6M1/GXG+kPXoYQygkGIoZIQtcKrsUT7Nhnzi4YW70ER6IzSmkFaouqLFuQSAHFfcN29jG6rBj9mtXgONJpH0nZ7NTlq4VXcfl0zyA87ovmiN6t34UHTXIkY21ueeOqZDGNAZadlR1Io8GFWQ2FEWzGkJW+ONLqAS0RtJ6xcczlk/So/DNq1XT6OI8WuDQ8q0+w0M9UfZuTkm+1rO414jqXA0HT/oqv3CXXgauTIAyrGdE0KAi11rFEiMR3cTMy9IIRwuP50L1timl5Qb/54CQS5nWuQAVQLcFQog==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 23, 2026 at 6:19=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wro=
te:
>
> From: Kairui Song <kasong@tencent.com>
>
> The synchronous discard fallback drains a list that freeing paths can
> keep replenishing. Limit each foreground step to one cluster, retaining
> CLUSTER_FLAG_DISCARD while I/O is in flight and returning the cluster to
> the free list only after completion. The background worker continues to
> process the remaining list.
>
> Keep synchronous discard outside the topology reader. Enter this fallback
> only after a complete normal order-0 allocation walk fails. A higher-
> priority device with only pending discard work does not force synchronous
> I/O if a lower-priority device satisfies that walk.
>
> Find a writable discard-capable device under the reader and take its live
> reference, then release the reader before issuing I/O. Drop the reference
> after completion and restart allocation with a fresh cursor, so a
> concurrent topology change cannot leave stale ring state. This also sees
> discard work produced by the preceding reclaim scans.
>
> Track the swap types already processed during this folio allocation and
> check each candidate at most once per fallback search. An empty check
> does not consume the I/O budget. Each swap type can complete at most one
> synchronous cluster discard, bounding successful retries by MAX_SWAPFILES
> even if membership changes. Do not keep discarding until this task wins
> a free cluster from a peer.
>
> Large folios retain the existing same-priority retry and split boundary;
> their reader-held cluster walk does not issue synchronous discard. The
> budget bounds work count, not device I/O completion latency.
>
> Link: https://lore.kernel.org/all/CAMgjq7CsYhEjvtN85XGkrONYAJxve7gG593TFe=
OGV-oax++kWA@mail.gmail.com/
> Signed-off-by: Kairui Song <kasong@tencent.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Co-developed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
>  mm/swapfile.c | 175 ++++++++++++++++++++++++++++----------------------
>  1 file changed, 100 insertions(+), 75 deletions(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 1f31a3ae75d6..d28dd10c92cc 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -6,6 +6,7 @@
>   *  Swap reorganised 29.12.95, Stephen Tweedie
>   */
>
> +#include <linux/bitmap.h>
>  #include <linux/blkdev.h>
>  #include <linux/mm.h>
>  #include <linux/sched/mm.h>
> @@ -583,6 +584,26 @@ static long swap_usage_in_pages(struct swap_info_str=
uct *si)
>         return atomic_long_read(&si->inuse_pages) & SWAP_USAGE_COUNTER_MA=
SK;
>  }
>
> +/*
> + * Serialize the allocation on single CPU or globally to avoid
> + * fragmentation and make the workflow easier to follow.
> + */
> +static void swap_alloc_lock_device(struct swap_info_struct *si)
> +{
> +       if (si->flags & SWP_SOLIDSTATE)
> +               local_lock(&si->percpu_cluster->lock);
> +       else
> +               spin_lock(&si->global_cluster->lock);
> +}
> +
> +static void swap_alloc_unlock_device(struct swap_info_struct *si)
> +{
> +       if (si->flags & SWP_SOLIDSTATE)
> +               local_unlock(&si->percpu_cluster->lock);
> +       else
> +               spin_unlock(&si->global_cluster->lock);
> +}
> +
>  /* Reclaim the swap entry anyway if possible */
>  #define TTRS_ANYWAY            0x1
>  /*
> @@ -914,12 +935,8 @@ static int swap_cluster_alloc_table(struct swap_info=
_struct *si,
>
>  lock:
>         if (!locked) {
> -               if (si) {
> -                       if (si->flags & SWP_SOLIDSTATE)
> -                               local_lock(&si->percpu_cluster->lock);
> -                       else
> -                               spin_lock(&si->global_cluster->lock);
> -               }
> +               if (si)
> +                       swap_alloc_lock_device(si);
>                 spin_lock(&ci->lock);
>         }
>         lockdep_assert_held(&ci->lock);
> @@ -1022,10 +1039,7 @@ swap_cluster_populate(struct swap_info_struct *si,
>          * which could give allocator hooks and failure cleanup reserve a=
ccess.
>          */
>         spin_unlock(&ci->lock);
> -       if (si->flags & SWP_SOLIDSTATE)
> -               local_unlock(&si->percpu_cluster->lock);
> -       else
> -               spin_unlock(&si->global_cluster->lock);
> +       swap_alloc_unlock_device(si);
>
>         gfp =3D (GFP_KERNEL | __GFP_HIGH | __GFP_NOMEMALLOC) &
>                 ~__GFP_DIRECT_RECLAIM;
> @@ -1132,44 +1146,40 @@ static struct swap_cluster_info *isolate_lock_clu=
ster(
>  }
>
>  /*
> - * Doing discard actually. After a cluster discard is finished, the clus=
ter
> - * will be added to free cluster list. Discard cluster is a bit special =
as
> - * they don't participate in allocation or reclaim, so clusters marked a=
s
> - * CLUSTER_FLAG_DISCARD must remain off-list or on discard list.
> + * Discard one cluster. After the discard is finished, the cluster will =
be
> + * added to the free cluster list. Discard clusters are special because =
they
> + * don't participate in allocation or reclaim, so CLUSTER_FLAG_DISCARD m=
ust
> + * remain set while a cluster is either queued or being discarded.
>   */
> -static bool swap_do_scheduled_discard(struct swap_info_struct *si)
> +static bool swap_discard_one_cluster(struct swap_info_struct *si)
>  {
>         struct swap_cluster_info *ci;
> -       bool ret =3D false;
>         unsigned int idx;
>
>         spin_lock(&si->lock);
> -       while (!list_empty(&si->discard_clusters)) {
> -               ci =3D list_first_entry(&si->discard_clusters, struct swa=
p_cluster_info, list);
> -               /*
> -                * Delete the cluster from list to prepare for discard, b=
ut keep
> -                * the CLUSTER_FLAG_DISCARD flag, there could be percpu_c=
luster
> -                * pointing to it, or ran into by relocate_cluster.
> -                */
> -               list_del(&ci->list);
> -               idx =3D cluster_index(si, ci);
From a review standpoint, moving the while loop body to a separate
function doesn't add much value, as it results in a large diff output
without significant real code change. Is there any technical benefit
to moving the loop body into one function? If there is one, I prefer
to see the move as two steps; step one is just a pure move with no
functional change. That patch is very easy to review. Then the follow
up one is the actual behavior change. Right now this loop body move is
causing a lot of diff output; I need to carefully compare the original
behavior.

Ah, I see the following place using the discard one from the swap
queue. In that case, making two patches helps reduce the review
overhead. Just Nitpicking.

> +       if (list_empty(&si->discard_clusters)) {
>                 spin_unlock(&si->lock);
> -               discard_swap_cluster(si, idx * SWAPFILE_CLUSTER,
> -                               SWAPFILE_CLUSTER);
> -
> -               spin_lock(&ci->lock);
> -               /*
> -                * Discard is done, clear its flags as it's off-list, the=
n
> -                * return the cluster to allocation list.
> -                */
> -               ci->flags =3D CLUSTER_FLAG_NONE;
> -               __free_cluster(si, ci);
> -               spin_unlock(&ci->lock);
> -               ret =3D true;
> -               spin_lock(&si->lock);
> +               return false;
>         }
> +
> +       ci =3D list_first_entry(&si->discard_clusters,
> +                             struct swap_cluster_info, list);
> +       /*
> +        * Delete the cluster from the list, but keep CLUSTER_FLAG_DISCAR=
D
> +        * set while the discard is in flight. A percpu cluster may still
> +        * point to it, or relocate_cluster() may encounter it.
> +        */
> +       list_del(&ci->list);
> +       idx =3D cluster_index(si, ci);
>         spin_unlock(&si->lock);
> -       return ret;
> +
> +       discard_swap_cluster(si, idx * SWAPFILE_CLUSTER, SWAPFILE_CLUSTER=
);
> +
> +       spin_lock(&ci->lock);
> +       ci->flags =3D CLUSTER_FLAG_NONE;
> +       __free_cluster(si, ci);
> +       spin_unlock(&ci->lock);
> +       return true;
>  }
>
>  static void swap_discard_work(struct work_struct *work)
> @@ -1178,7 +1188,8 @@ static void swap_discard_work(struct work_struct *w=
ork)
>
>         si =3D container_of(work, struct swap_info_struct, discard_work);
>
> -       swap_do_scheduled_discard(si);
> +       while (swap_discard_one_cluster(si))
> +               cond_resched();
>  }
>
>  static void swap_users_ref_free(struct percpu_ref *ref)
> @@ -1607,15 +1618,11 @@ static unsigned long cluster_alloc_swap_entry(str=
uct swap_info_struct *si,
>         if (order && !(si->flags & SWP_BLKDEV))
>                 return 0;
>
> -       if (si->flags & SWP_SOLIDSTATE) {
> -               /* Fast path using per CPU cluster */
> -               local_lock(&si->percpu_cluster->lock);
> +       swap_alloc_lock_device(si);
> +       if (si->flags & SWP_SOLIDSTATE)
>                 offset =3D __this_cpu_read(si->percpu_cluster->next[order=
]);
> -       } else {
> -               /* Serialize HDD SWAP allocation for each device. */
> -               spin_lock(&si->global_cluster->lock);
> +       else
>                 offset =3D si->global_cluster->next[order];
> -       }
>
>         if (offset !=3D SWAP_ENTRY_INVALID) {
>                 ci =3D swap_cluster_lock(si, offset);
> @@ -1683,10 +1690,7 @@ static unsigned long cluster_alloc_swap_entry(stru=
ct swap_info_struct *si,
>                         goto done;
>         }
>  done:
> -       if (si->flags & SWP_SOLIDSTATE)
> -               local_unlock(&si->percpu_cluster->lock);
> -       else
> -               spin_unlock(&si->global_cluster->lock);
> +       swap_alloc_unlock_device(si);
>
>         return found;
>  }
> @@ -1881,33 +1885,50 @@ static int swap_alloc_entry(struct folio *folio)
>  }
>
>  /*
> - * Discard pending clusters in a synchronized way when under high pressu=
re.
> - * Return: true if any cluster is discarded.
> + * Discard outside the topology reader, holding only the selected device=
's
> + * live reference across I/O. Each successful retry starts a fresh queue=
 walk.
>   */
> -static bool swap_sync_discard(void)
> +static bool swap_discard_for_alloc(unsigned long *discarded)

Again, please do not name the function from the caller's usage
perspective. Name it after what the function does. Here it is just
using the swap
>  {
> -       bool ret =3D false;
> -       struct swap_info_struct *si, *next;
> +       DECLARE_BITMAP(checked, MAX_SWAPFILES) =3D {};
> +       struct swap_info_struct *si, *candidate;
> +       unsigned int i, j;
> +       bool done;
> +       int type;
>
> -       percpu_down_read(&swapon_rwsem);
> -start_over:
> -       plist_for_each_entry_safe(si, next, &swap_active_head, list) {
> -               percpu_up_read(&swapon_rwsem);
> -               if (get_swap_device_info(si)) {
> -                       if (si->flags & SWP_PAGE_DISCARD)
> -                               ret =3D swap_do_scheduled_discard(si);
> -                       put_swap_device(si);
> +       for (;;) {
> +               candidate =3D NULL;
> +               percpu_down_read(&swapon_rwsem);
> +               for (i =3D 0; i < swap_queue_len && !candidate; i++) {
> +                       struct swap_prio_ring *ring =3D swap_queue[i];
> +
> +                       for (j =3D 0; j < ring->size; j++) {
> +                               si =3D swap_device_unmask_ptr(READ_ONCE(r=
ing->dev[j]));
> +                               type =3D si->type;
> +                               if (test_bit(type, discarded) || test_bit=
(type, checked))
> +                                       continue;
> +                               __set_bit(type, checked);
> +                               if ((READ_ONCE(si->flags) & (SWP_WRITEOK =
| SWP_PAGE_DISCARD)) !=3D
> +                                   (SWP_WRITEOK | SWP_PAGE_DISCARD))
> +                                       continue;
> +                               if (get_swap_device_info(si)) {
> +                                       candidate =3D si;
> +                                       break;
This loop looks for a swap device that has something to discard. I
notice the break here will cause the outer loop to retry and possibly
overwrite the candidate pointer again. Is that the intended behavior?

> +                               }
> +                       }
>                 }
> -               if (ret)
> -                       return true;
> +               percpu_up_read(&swapon_rwsem);
> +               if (!candidate)
> +                       return false;
>
> -               percpu_down_read(&swapon_rwsem);
> -               if (plist_node_empty(&next->list))
> -                       goto start_over;
> +               type =3D candidate->type;
> +               done =3D swap_discard_one_cluster(candidate);

Ah, this is where it calls `swap_discard_one_cluster`.

> +               if (done)
> +                       __set_bit(type, discarded);
> +               put_swap_device(candidate);
> +               if (done)
> +                       return true;
>         }
> -       percpu_up_read(&swapon_rwsem);
> -
> -       return false;
>  }
>
>  static int swap_extend_table_alloc(struct swap_info_struct *si,
> @@ -2211,12 +2232,16 @@ int folio_alloc_swap(struct folio *folio)
>                 }
>         }
>
> -again:
>         swap_alloc_entry(folio);
>
>         if (!order && unlikely(!folio_test_swapcache(folio))) {
> -               if (swap_sync_discard())
> -                       goto again;
> +               DECLARE_BITMAP(discarded, MAX_SWAPFILES) =3D {};
> +
> +               while (swap_discard_for_alloc(discarded)) {
> +                       swap_alloc_entry(folio);
> +                       if (folio_test_swapcache(folio))
> +                               break;
> +               }

Do we need two different ways to discard? It would be  nice if we
could unify the two some how. I haven't tried it myself.

Chris
>         }
>
>         /* Need to call this even if allocation failed, for MEMCG_SWAP_FA=
IL. */

