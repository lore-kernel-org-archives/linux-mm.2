Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF7C6606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vua8Qv4I
Received: by kanga.kvack.org (Postfix)
	id 267E76B05BC; Mon, 30 Nov 2026 10:38:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23F5D6B05BD; Mon, 30 Nov 2026 10:38:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17C6E6B05BF; Mon, 30 Nov 2026 10:38:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0022D6B05BC
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:38:40 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 741C0A079C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:38:40 +0000 (UTC)
X-FDA: 85492192800.29.48840DC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 86B8C4000C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:38:38 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vua8Qv4I;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796053118;
	b=DsZ5oUpffFXUrsfgPeC2rgz6AbpOC0e9sxWantTokMEdoFQlkCstQevV6Htz7Dgec4owj9
	r8mbAl0DpL4p4JVKS44KuDkbxqu/ELaBaPodEAnr0+rKtlj7wdw4YIXvhUU0TMDqbnc0Sk
	MNVyRiWImMCylN1XaxSnh/CghvFXhtg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796053118;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3M3dZShW7+JTATXN0QSwpwjgOn+YnCWdPoYPq2ougnI=;
	b=MFefo4cXIwQYJacho+iEZPY8EwJl4FBLip2Zw3ee54dcod7uAl0lvOvHMCS7MwAStgW0Y5
	c1aMK/ibliM8BTNW40qxNWIz1zYQAru7Y4z78peQdlt7aWlwZHOMxjqhaVVAhc4cI5CJhR
	L7r5mkL2UZydqzzTIXZwJNj5toX4IYw=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vua8Qv4I;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 61B7440608
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:38:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3624A1F00897
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053117;
	bh=3M3dZShW7+JTATXN0QSwpwjgOn+YnCWdPoYPq2ougnI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Vua8Qv4IrTHqwypRCuQAQJnEtDslG6ivysuds+3j3hTfNcdzdQiK3cC3M9hLLxBUt
	 UNmW4Udb3H8NO3LejuNv88CcELNHdYKi8Fu3Jv1sz3z57k1AcoFm+ji3TxbRiU/l7v
	 y8DBtdtRFP2sovt8nLBnLRHm+EKE26PVobgtcMrVeocAi04XMSwuMo9DPWnZvCBth1
	 bW1TnNz6AsHJ0KO0eSwJ0hbxRFfVFD+HWOWmptB22l56znb2lkhXSa8Yd1Xwkr4wRj
	 KTyfCipW+JLikZZh/nU3SiXrdC1nLunSnAZqSDrE0nNBQFv9E1NPtiJslTc6BczI1O
	 4Zizg2SPWa/sw==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c40e30c26a4so2040497166b.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:38:37 -0800 (PST)
X-Gm-Message-State: APuU4Z9feJKlUilUIoBCKpgdgtzrFtH5vhyaCFZOU5EQJnlRZVDNc2lx
	QTgloSQVpV+U9GCCRvm5wIAWnpJtfpaCFaSQlAg5NDdH6pm/S05SLTjNlEluxOvm6IYTTUda/g3
	pL2UKzMGW3+sR+zedHAS45X1SfhzsO4HGp20aM+0utw==
X-Received: by 2002:a17:907:9301:b0:c46:78af:6150 with SMTP id
 a640c23a62f3a-c5131585160mr3006855566b.2.1796053116102; Mon, 30 Nov 2026
 07:38:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795439990.git.lianux.mm@gmail.com> <7a2be9c40cc82bf1bc1036ae7879ddfa9ac9a015.1795439990.git.lianux.mm@gmail.com>
In-Reply-To: <7a2be9c40cc82bf1bc1036ae7879ddfa9ac9a015.1795439990.git.lianux.mm@gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Mon, 30 Nov 2026 07:38:24 -0800
X-Gmail-Original-Message-ID: <CACePvbWdFpAZTFfrNp=SGiBtppZhV+eG-iJ17LaBzv+Sfh2P6g@mail.gmail.com>
X-Gm-Features: Aa3M54ouP6_P1_Er55rWmdS01T7BX3heof3P5ldYn5MK-z7BHxh0ArzIYNYYx-U
Message-ID: <CACePvbWdFpAZTFfrNp=SGiBtppZhV+eG-iJ17LaBzv+Sfh2P6g@mail.gmail.com>
Subject: Re: [PATCH v5 12/19] mm/swap: remove available list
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
X-Stat-Signature: own4for5y3imhrqjwdn3f1i4z4noh7hr
X-Rspamd-Queue-Id: 86B8C4000C
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796053118-62735
X-HE-Meta: U2FsdGVkX1+zaaOqxQjfxNd/KRWCfXt/17O7xQnqlPtyQzZXhGM4jaiVDJsdD7X59YwXkHieqNChoNj6LayXFQ1NPokGJc568OOuzHTQMlXyh2qZ0CYVzbWz24ldlTgWuR8dYphHd/8g8vxPxyyk8dzSpCiqMZXLGKIKN+aYzPxt5QgSPLKvCbStna+GFt+Y2PV7N6ExjQT5ConreqL0nJzkdLPuO7sQz7AS32KpqI02itqDYoCCYJ13qdBjvw+xm9eM6Sk6hJCw3+g3az0J1DLwYLAu2odYvD6WK3GDQmfEw58KmpjDjFkqbYpezpG2s5Y4CF7O8SJUqfrzFkBvmE7IloYFxpa4wDbDci6PrydzawuFqPemGFCYSOcGMscuDk0MtISzxLaVZRQl5OWdcs/U+e4jE6osFdej/pdpj29txfSCqYMu6GnyPALJTDMXr+GQoPNsb8Q4c0dtTDkjhgbB6px1G25d9gf8VcqkHWtAkVvwI+tfjB0xMYJ5AmYqYaWHnzn3b5CODDitvdyXxczEviego5jnToGzRJUAurhMSWq+0FamD9ucQ8NGShVXptZRaSSw0xQJ75ryFUF95bY3j3rpdjjQYne9mjkcMZ4XIrN4dwGayKc6hy/Z7xsasODTZTekf2/Kl8FEC7XYHa4NRYRjOm9ciWaWAKqPkFWgt8CmHu/3DshVYT+7kLVWV/ax6qRe0oCDiHW2jk3+jzpdZXlwvDvNTpD+/lB7RPBoL0dN1msEXg07aLHgpGEX8Ji822wjxQ1IV7CMQ15do6kln2FoeHpYcQSLlrWHQ15fGxQMAPOPvBA37o2XO+Eo4pwgz6dWMaXc83vWi23Twy2W7323rtowC5Fp611v139BZhipPbfaRLAxkssVVvf2sdK/yoWkQ710pD4B2SA2xY1TYqPJC3XsxdMi9R6PrPa32afNzQ813MYlDAjkLtV+/ag8eXKxB+5sqDeqBbA
 rUnQAr5o
 tWatg/7pBaIYUjTG6tC9t/tudGuyMRUF0UwdQvjli+fCkfoK8/zt5nCbDeecYTAi67/YpUcSU5zo40eR7AELIz7RMn2TvRFzzOJtwB6Hvsyfv7PJZrpZtfq1w+9kDfiR1d12xHvZWw2AX4tgQvYr8SW7uIXLCbmnsbF0SEQWMWVINEeJGrw2hV7JQxX5+tJFgORAoBfLyWre+gf8T1aYmuntqcSPjOMWnv3YAyLp100gNvuZNT+jdDtcIheWXYZKAJyelY4uHVAFJZsw5fCV2HRjE9KJmFgjjoqwcMYAQQf+02Qa0pg34kpUPAEai/4efHFEVrHmZhg4OJpLw9611LZwh7YfEpm/hW+o/BgdtByzTIdfnA8homR8R0hneFTH/u7JP2C2Rowlfa+0GTBygAnWmQGJJg2QjGGRJLN8Moq4K2kNp/km4Q8wBuP4tKFaDOxp9yPc+wXmXjnMuWyGHemAkzanDEwyjfTG6SDgzUk4YuDe7v3bvXQDeUWzpPONdQFLM0Rce/f06wyag5s99p3qbxjyRNoIR0S8bdsx1cDZ/6zxAfYz1QowGFbTyOk+FG/ss56Ajs38eHd8zHYxlRLwIP2VQ+yfSamDV00j0J6sksHj4gMbiw/nrre+CFIHkuWMWUdexP7cDK++X1WNdtGEOskmclDe+h41AVMHGKylOuy99gCngypjdh/kaM61HMmYd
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
> The allocator now selects devices from the priority queue. Move the
> remaining block-cgroup throttle traversal from swap_avail_head to
> swap_active_head under swapon_rwsem. Check SWP_WRITEOK, the off-list
> state and the backing block device to retain priority-ordered target
> selection.
>
> Remove swap_avail_head, swap_avail_lock, the per-device avail_list field
> and their maintenance now that no consumer needs the available plist.
> Queue masking and the embedded availability state remain serialized by
> swap_queue_update_lock.

The key message is remove the swap avail list. Use the swap active
list and the off list bit to enumerate the available swap devices.

Acked-by: Chris Li <chrisl@kernmel.org>

>
> Signed-off-by: Kairui Song <kasong@tencent.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
>  include/linux/swap.h |  1 -
>  mm/swapfile.c        | 33 ++++++---------------------------
>  2 files changed, 6 insertions(+), 28 deletions(-)
>
> diff --git a/include/linux/swap.h b/include/linux/swap.h
> index 6f32de173fb9..d31f3f023d36 100644
> --- a/include/linux/swap.h
> +++ b/include/linux/swap.h
> @@ -289,7 +289,6 @@ struct swap_info_struct {
>         struct work_struct discard_work; /* discard worker */
>         struct work_struct reclaim_work; /* reclaim worker */
>         struct list_head discard_clusters; /* discard clusters list */
> -       struct plist_node avail_list;   /* entry in swap_avail_head */
>         const struct swap_ops *ops;
>  };
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 1e5f88f516c1..1f31a3ae75d6 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -96,21 +96,6 @@ static const char Bad_offset[] =3D "Bad swap offset en=
try ";
>   */
>  static PLIST_HEAD(swap_active_head);
>
> -/*
> - * all available (active, not full) swap_info_structs
> - * protected with swap_avail_lock, ordered by priority.
> - * This is used by folio_alloc_swap() instead of swap_active_head
> - * because swap_active_head includes all swap_info_structs,
> - * but folio_alloc_swap() doesn't need to look at full ones.
> - * This uses its own lock instead of swapon_rwsem because when a
> - * swap_info_struct changes between not-full/full, it needs to
> - * add/remove itself to/from this list, but the swap_info_struct->lock
> - * is held and the locking order requires swapon_rwsem to be taken
> - * before any swap_info_struct->lock.
> - */
> -static PLIST_HEAD(swap_avail_head);
> -static DEFINE_SPINLOCK(swap_avail_lock);
> -
>  static inline struct swap_info_struct *__swap_iter(int *i, unsigned long=
 flag)
>  {
>         lockdep_assert_held(&swapon_rwsem);
> @@ -1711,7 +1696,6 @@ static void del_from_avail_list(struct swap_info_st=
ruct *si, bool swapoff)
>  {
>         unsigned long pages;
>
> -       spin_lock(&swap_avail_lock);
>         spin_lock(&swap_queue_update_lock);
>
>         /*
> @@ -1734,10 +1718,8 @@ static void del_from_avail_list(struct swap_info_s=
truct *si, bool swapoff)
>         }
>
>         swap_queue_mask(si);
> -       plist_del(&si->avail_list, &swap_avail_head);
>  skip:
>         spin_unlock(&swap_queue_update_lock);
> -       spin_unlock(&swap_avail_lock);
>  }
>
>  /* SWAP_USAGE_OFFLIST_BIT can only be cleared by this helper. */
> @@ -1746,7 +1728,6 @@ static void add_to_avail_list(struct swap_info_stru=
ct *si)
>         long val;
>         unsigned long pages;
>
> -       spin_lock(&swap_avail_lock);
>         spin_lock(&swap_queue_update_lock);
>
>         /*
> @@ -1777,10 +1758,8 @@ static void add_to_avail_list(struct swap_info_str=
uct *si)
>         }
>
>         swap_queue_unmask(si);
> -       plist_add(&si->avail_list, &swap_avail_head);
>  skip:
>         spin_unlock(&swap_queue_update_lock);
> -       spin_unlock(&swap_avail_lock);
>  }
>
>  /*
> @@ -3904,7 +3883,6 @@ static struct swap_info_struct *alloc_swap_info(voi=
d)
>         }
>         p->swap_extent_root =3D RB_ROOT;
>         plist_node_init(&p->list, 0);
> -       plist_node_init(&p->avail_list, 0);
>         p->flags =3D SWP_USED;
>         percpu_up_write(&swapon_rwsem);
>         if (defer) {
> @@ -4320,7 +4298,6 @@ SYSCALL_DEFINE2(swapon, const char __user *, specia=
lfile, int, swap_flags)
>          */
>         si->prio =3D prio;
>         si->list.prio =3D -si->prio;
> -       si->avail_list.prio =3D -si->prio;
>
>         /*
>          * Publish swap_file before making the percpu ref live, then add =
the device
> @@ -4471,14 +4448,16 @@ void __folio_throttle_swaprate(struct folio *foli=
o, gfp_t gfp)
>         if (current->throttle_disk)
>                 return;
>
> -       spin_lock(&swap_avail_lock);
> -       plist_for_each_entry(si, &swap_avail_head, avail_list) {
> -               if (si->bdev) {
> +       percpu_down_read(&swapon_rwsem);
> +       plist_for_each_entry(si, &swap_active_head, list) {
> +               if ((si->flags & SWP_WRITEOK) &&
> +                   !(atomic_long_read(&si->inuse_pages) &
> +                     SWAP_USAGE_OFFLIST_BIT) && si->bdev) {

This is where the enumeration changes to use the off list bits. The
rest of the patch is just deleting the available list.

Chris

>                         blkcg_schedule_throttle(si->bdev->bd_disk, true);
>                         break;
>                 }
>         }
> -       spin_unlock(&swap_avail_lock);
> +       percpu_up_read(&swapon_rwsem);
>  }
>  #endif
>

