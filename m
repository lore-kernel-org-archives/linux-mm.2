Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88AA3606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ihai4xMf
Received: by kanga.kvack.org (Postfix)
	id AC3A66B05C0; Mon, 30 Nov 2026 11:09:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A74026B05C1; Mon, 30 Nov 2026 11:09:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 962796B05C2; Mon, 30 Nov 2026 11:09:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2C56E6B05C0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:09:47 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 92EBF40AFB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:09:47 +0000 (UTC)
X-FDA: 85492271214.24.6B4299B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 8EE9D140009
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:09:45 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ihai4xMf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796054985;
	b=YSbNn9GZJDyzLLx1oXYDfj4Kp2qj7DEKIAs0abzorR/030qp8kPT+XpnAl9W+yV+7bi1cv
	n4yrv7xGVyNOn90sMujtwI2wdvprHzYlyI5eLsyz6nHrgLl89vWvCBGEtidNEE+5SbvBsm
	USmaXNGB1olOLJ7top7fA64hXgbDCSQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796054985;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8MO4qtXkR0JX57RA3ECj1zOCJBsZx4iwtUYk83f0ynA=;
	b=ynC2V398YWvVIl6C4nAn7vnrg9XQnZHPSFvAU1hADsy3VNu96qPmnXY1gErnWdz6lR9aww
	PYfIJMoO97wJ3YQ2yOFBFJiEusA8pscNp1Ao5A03THFPaaFrieN02PEBDvMBhvrUa1CJsE
	0I8dqdF/CyE+4S8o0jrZWxLHAew7Fyg=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ihai4xMf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AB1D74476A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:09:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F5031F00897
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:09:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054984;
	bh=8MO4qtXkR0JX57RA3ECj1zOCJBsZx4iwtUYk83f0ynA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Ihai4xMfCoXRrJZhF6DAjbNWUS67jgncQgR3PsQ07LZd9osKXdRiZRWsjr4ynDCi6
	 2VCxnu4To3RE7YjbLLu7I7Sh9OqllEiW1p3CqOq0vxqu+MXRg7pmjW42lch9ChkYxS
	 UH463eHS8bIE/G+k3BNVkIdNFgviZyn/JQ6WfATluo617SNtfR3XrpZE2wPgbX0brt
	 HqR9rlwWmuojzYI0zxhq5rsHY6QjLP/I/a03wmabrchNdgK4GMohT6bpiKxkZmSE0b
	 UMqLbuulBRLmSO++wczH67iblUNSbdy3BAIML/E2M9j7JBcQ3eEVIhR6YliLIARktX
	 2pnq3DS4pALJQ==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5188e17487so765848066b.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:09:44 -0800 (PST)
X-Gm-Message-State: APuU4Z+C/J9fVFfbwH6Wtu2XIJUTceSET1fO7xFIT7++qKDEU2q7XVrA
	JM2u7zHQAWoubnzupK0FcWY20/8s0S6cAxpwAHCZ6Bd62SR0AMvEqu9itOn67SkfXyaTQgQJ9fC
	04j1GD177ZJCFO4R5IBDG+13hNLAOOar2KceBrlWZjg==
X-Received: by 2002:a17:907:3d10:b0:c2e:3a72:ffbd with SMTP id
 a640c23a62f3a-c513ac8d785mr2798393466b.41.1796054982974; Mon, 30 Nov 2026
 08:09:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795439990.git.lianux.mm@gmail.com> <31eee155bb6d4100e78a071cc101b6afd48feb17.1795439990.git.lianux.mm@gmail.com>
In-Reply-To: <31eee155bb6d4100e78a071cc101b6afd48feb17.1795439990.git.lianux.mm@gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Mon, 30 Nov 2026 08:09:30 -0800
X-Gmail-Original-Message-ID: <CACePvbV=CFMZ0T47nQr7+c=CNMC2U2ugGEr2KTEQGD_FauejFg@mail.gmail.com>
X-Gm-Features: Aa3M54oi0H-A7nt_gyRNQsUTibk6diTEIjfYgCyNWXoFsHZfnylXhO7Qn-IepdQ
Message-ID: <CACePvbV=CFMZ0T47nQr7+c=CNMC2U2ugGEr2KTEQGD_FauejFg@mail.gmail.com>
Subject: Re: [PATCH v5 14/19] mm/swap: drop swap active plist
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
X-Stat-Signature: 1ucn6zdyatxisfdb4z1khrr786rhji1t
X-Rspamd-Queue-Id: 8EE9D140009
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796054985-986478
X-HE-Meta: U2FsdGVkX1+g/Y2Kzayb2CkQ1re2wiDG72JAkmkcEVvO+VqIeFh+9bUyxZQqC8+T3vhLeFAA2YvOwie6xswVLn9EF+fQTCbiqeYXkMH7VBxbFfFgX2PdD8IGQ8GderAKphy5c2mYIMK3L5zo0aEheDR4+O02TLOL+RIrLJJr9FcnhXIS+Sy6lPFceDwE+qi8ymg1uLKuuozOiQPqSJyQsFg/nKklHGdU+ddQBzaKS9/STUM82yiKcVZ79X9CVERaHVNBYTtF7SUNJ9/d+hibmPR0hvcMHPnY7gdmAqWWhkl9eF2+R70lACXEZPPWdd6HXaVfHiMzgBiny1Xdg0AkSJDPe4kWDCzqKHyGYNvrP1eq9yhWe9Q6W9wBOCxrggQbL2AaTWKDTEFdARULGWnwF8kAoAKw4BT9IumHuQXYRLV9t/Nw2ZGb4JShN6audnGI+oVfP488AQrjIx7mY0prOkeIpGTzTlmlTo9r6aOPGCPHr6lsMGdth0QGtWbC8gQobwM22HNn+Tp1HHvZY6So+XwHlI9xxCa3WmynEaP7BdHesTni+Phy1kN1hpNuLMlY4dJbQSLciYwou2GsxA3Cw7vIBzUcCeaW/FSELfv0UYyjGvZqZ8OPmeMpC0qhhN20BANd+7jjbgjnC6faqPQAHZU6qMgxeFh31+jjKK0iC+Rw09fY9aeQMbdnk4ryUdB0rOPGH96rgGFn4PALCJZP9JcPVcnOHJQuNL8I3R9bzB26IIG/7aXI0xAklR3NLfEdbQMoaT1dp4n9URFS0EWLsrqsPzUPq1W1V+k4BWBOLkWyzD4z6THAenf/PlTuV6gkPbEb61iJ1Zx5wxmREHxisLYjhnuf/0EfhNAic3WnhneWhEvwDcIjwgxDJ6xS2Vxx3gqhPjMzdsM3tl21XggUJVpOnQAuxEBMIDl8ZgulGKx38W2veKmG+1/iC2OnnKPL44eslNCkKed4+sMOox4
 z/4icVcN
 q5WkD4rQ37JdK/M5q4SaOXCtM3nF/0O74yVzrpGdUdCdLZEZpGIE+JGxL8brdqxflFYo2UuvfEboDXwLEzXRQUDka1KcAie1g4cxJWud363c711hCfY4xffXFlmjJpsQe0Jyov3by6P0EPlfZuqaQNR5SCc0TRI943DNQhccEdZlt1H8mcxawGKn9Ppa70wvsrQNqpwQZaPpZjyeELl/ly6vSUyXLpJdvxyqtEOP1D+0Pallhm8/w/Pi4IhvGF8MGQZD3Zx018jaD5FvW/eio1iohSXY8X4xSg8d/0aQj80/I2fS5bC/G37yog/TLDhd/IqZfWj5X+ZEvQaY141Rnt1TOLd1Jka4byIPg5065cyGfo+A85d1F6WUexNFyc5C4DDZEAZcvwR7pdeiqn58hdbq1r/bT5meUeA/HJ1oTcknhxj32DFqUPKsoW0OGJXm5cETvbiZ7R5ucboUSd5NWKNTv0oZ+xxYxLaN8sTnU4aV1R2YSDu9Ezp1vtlNYkxPZysJnxaCbHZvqC9nUS4VlmU3OChK1DrhxGFK/4arLeRt4sLXiJ1JPtzhINKD/ymPJtH+RWX0dB56NPtsuIrP9QNMOMb7dKvN98AA0SPeYHGJLm1RCKiXZGUAn/peCCfr37IDV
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
> Remove swap_active_head and the associated plist_node. Device identity
> lookups can use the writable swap_info iterator without ordering.
>
> Keep priority ordering for the block-cgroup swap throttle target by
> walking the priority queue under the topology reader. Choose the first
> unmasked, writable, non-offlist device with a backing block device.
> Check OFFLIST as well as the pointer tag because full transitions can
> temporarily leave an unmasked entry, and keep the explicit WRITEOK
> check. The disable transition already publishes its mask before
> releasing the topology writer.
>
> This read-only lookup does not consume per-CPU allocation quotas or
> change retry cursors. It avoids making the throttle disk depend on
> swapon's swap-type assignment order when devices have different
> priorities.
>
> Signed-off-by: Kairui Song <kasong@tencent.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
>  include/linux/swap.h |  1 -
>  mm/swapfile.c        | 60 +++++++++++++++++++++++---------------------
>  2 files changed, 32 insertions(+), 29 deletions(-)
>
> diff --git a/include/linux/swap.h b/include/linux/swap.h
> index d31f3f023d36..ce8a800751ca 100644
> --- a/include/linux/swap.h
> +++ b/include/linux/swap.h
> @@ -263,7 +263,6 @@ struct swap_info_struct {
>         struct percpu_ref users;        /* indicate and keep swap device =
valid. */
>         unsigned long   flags;          /* SWP_USED etc: see above */
>         signed short    prio;           /* swap priority of this type */
> -       struct plist_node list;         /* entry in swap_active_head */
>         signed char     type;           /* strange name for an index */
>         unsigned int    max;            /* size of this swap device */
>         struct swap_cluster_info *cluster_info; /* array, one entry per c=
luster */
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index d28dd10c92cc..7d932035c961 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -42,7 +42,6 @@
>  #include <linux/completion.h>
>  #include <linux/suspend.h>
>  #include <linux/zswap.h>
> -#include <linux/plist.h>
>
>  #include <asm/tlbflush.h>
>  #include <linux/leafops.h>
> @@ -91,12 +90,6 @@ bool swap_migration_ad_supported;
>  static const char Bad_file[] =3D "Bad swap file entry ";
>  static const char Bad_offset[] =3D "Bad swap offset entry ";
>
> -/*
> - * all active swap_info_structs
> - * protected with swapon_rwsem, and ordered by priority.
> - */
> -static PLIST_HEAD(swap_active_head);
> -
>  static inline struct swap_info_struct *__swap_iter(int *i, unsigned long=
 flag)
>  {
>         lockdep_assert_held(&swapon_rwsem);
> @@ -3533,7 +3526,6 @@ static void __swap_device_enable(struct swap_info_s=
truct *si)
>         spin_unlock(&si->lock);
>         atomic_long_add(si->pages, &nr_swap_pages);
>         total_swap_pages +=3D si->pages;
> -       plist_add(&si->list, &swap_active_head);
>         add_to_avail_list(si);
>  }
>
> @@ -3553,9 +3545,8 @@ static int swap_device_disable(struct address_space=
 *mapping,
>         int err =3D -EINVAL;
>
>         percpu_down_write(&swapon_rwsem);
> -       plist_for_each_entry(si, &swap_active_head, list) {
> -               if ((si->flags & SWP_WRITEOK) &&
> -                   si->swap_file->f_mapping =3D=3D mapping) {
> +       for_each_avail_swap(si) {
> +               if (si->swap_file->f_mapping =3D=3D mapping) {
>                         err =3D 0;
>                         break;
>                 }
> @@ -3581,8 +3572,6 @@ static int swap_device_disable(struct address_space=
 *mapping,
>         spin_lock(&si->lock);
>         del_from_avail_list(si, true);
>         spin_unlock(&si->lock);
> -
> -       plist_del(&si->list, &swap_active_head);
>         total_swap_pages -=3D si->pages;
>         atomic_long_sub(si->pages, &nr_swap_pages);
>
> @@ -3907,7 +3896,6 @@ static struct swap_info_struct *alloc_swap_info(voi=
d)
>                  */
>         }
>         p->swap_extent_root =3D RB_ROOT;
> -       plist_node_init(&p->list, 0);
>         p->flags =3D SWP_USED;
>         percpu_up_write(&swapon_rwsem);
>         if (defer) {
> @@ -4317,12 +4305,7 @@ SYSCALL_DEFINE2(swapon, const char __user *, speci=
alfile, int, swap_flags)
>         if (swap_flags & SWAP_FLAG_PREFER)
>                 prio =3D swap_flags & SWAP_FLAG_PRIO_MASK;
>
> -       /*
> -        * The plist prio is negated because plist ordering is
> -        * low-to-high, while swap ordering is high-to-low
> -        */
>         si->prio =3D prio;
> -       si->list.prio =3D -si->prio;
>
>         /*
>          * Publish swap_file before making the percpu ref live, then add =
the device
> @@ -4450,7 +4433,33 @@ int swap_dup_entry_direct(swp_entry_t entry)
>  #if defined(CONFIG_MEMCG) && defined(CONFIG_BLK_CGROUP)
>  static bool __has_usable_swap(void)
>  {
> -       return !plist_head_empty(&swap_active_head);
> +       return READ_ONCE(total_swap_pages) > 0;
> +}
> +
> +static struct swap_info_struct *swap_queue_first_usable_bdev(void)
> +{
> +       struct swap_prio_ring *ring;
> +       struct swap_info_struct *si;
> +       unsigned int ring_idx, dev_idx;
> +
> +       lockdep_assert_held(&swapon_rwsem);
> +       for (ring_idx =3D 0; ring_idx < swap_queue_len; ring_idx++) {
> +               ring =3D swap_queue[ring_idx];
> +               for (dev_idx =3D 0; dev_idx < ring->size; dev_idx++) {

It seems this pattern is repeat a lot. Maybe consider create a
for_each macro to does the two level of loop. You will need an
end_for_each macro to terminate the two levels of looping.

> +                       si =3D READ_ONCE(ring->dev[dev_idx]);
> +                       if (swap_device_masked(si))
> +                               continue;
> +                       si =3D swap_device_unmask_ptr(si);
> +                       if (!(READ_ONCE(si->flags) & SWP_WRITEOK))
> +                               continue;
> +                       if (atomic_long_read(&si->inuse_pages) &
> +                           SWAP_USAGE_OFFLIST_BIT)
> +                               continue;
A lot of this test logic should be part of the for each macro as well.

> +                       if (si->bdev)
> +                               return si;
> +               }
> +       }
> +       return NULL;
>  }
>
>  void __folio_throttle_swaprate(struct folio *folio, gfp_t gfp)
> @@ -4474,14 +4483,9 @@ void __folio_throttle_swaprate(struct folio *folio=
, gfp_t gfp)
>                 return;
>
>         percpu_down_read(&swapon_rwsem);
> -       plist_for_each_entry(si, &swap_active_head, list) {
> -               if ((si->flags & SWP_WRITEOK) &&
> -                   !(atomic_long_read(&si->inuse_pages) &
> -                     SWAP_USAGE_OFFLIST_BIT) && si->bdev) {
> -                       blkcg_schedule_throttle(si->bdev->bd_disk, true);
> -                       break;
> -               }
> -       }

I think if you create the new for each loop macro using the swap
queue. That will match to the orighnal plist_for_each_entry pretty
well. The code diff will be smaller and easier to review.

Chris

> +       si =3D swap_queue_first_usable_bdev();
> +       if (si)
> +               blkcg_schedule_throttle(si->bdev->bd_disk, true);
>         percpu_up_read(&swapon_rwsem);
>  }
>  #endif

