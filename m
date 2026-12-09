Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD58D606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1DbXYnW
Received: by kanga.kvack.org (Postfix)
	id DDDD46B05B9; Wed,  9 Dec 2026 16:19:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB5426B05BA; Wed,  9 Dec 2026 16:19:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF48F6B05BB; Wed,  9 Dec 2026 16:19:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A734B6B05B9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:19:07 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1E921C0592
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:19:07 +0000 (UTC)
X-FDA: 85525709934.30.D6849F2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 1412A180005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:19:04 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D1DbXYnW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796851145;
	b=01TYHrUCczQZ2Ih+r2+JkrMtFlvt2U6zmu19ewj6/9Q499qZ0nghFkPZD3+uf/N5nZKJ6X
	50LPJOww1WzhaGhFZ9v0086sMO51hcohPpaLWtGiciPfzpE6HbTfL3/GOjePvM3OooJSVj
	pr0xjA4rT3F8G21WUAfoL8n70KiqC4E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796851145;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/ZESmOJOII0Dsietqo+IT271AAH+6NHoe5XXtOVPYOo=;
	b=uwOyiuPx70Rt9tPpxJDTF0kXDL+cEK6th8JgMjnzBaTvYSJOxZcb0xqG92hb/EkeJBLzza
	wteEulOzV0WnGunlEujy4cpyl0tS95WhNWuDSNMjWPS25cyNkLxCktD2pY+5FvH+lWaMXQ
	L24fdF0ioyAG8gUNQJxhQFb9w8Bs3e0=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D1DbXYnW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E35F944E6E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:19:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7B4D1F00A10
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851143;
	bh=/ZESmOJOII0Dsietqo+IT271AAH+6NHoe5XXtOVPYOo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=D1DbXYnWjJPWUvUYsnZWZhQ53wrLvc2Dl0WdpnC+iu/YVxGdYzkUm0JVuP1T7EeVg
	 jkr8CTNK3B8tTpFjKjKjvxmWL6PqcfAdx3SVvniIoxcnRyOUJY6vXzrrchRadPs8DP
	 wf1rwtQAjZ5vala8sTlOdpIzodgZ+Zy38Y3uBVGEypw849d/p0F2Hxb5EIGNyVz0UX
	 /3uYH+1puUa9rlwvvWUDQFYBSoKrErrleSyMpLjGvh74d6GZ+KTasLZgMLJeYVsmPE
	 xZ5z8oPnY1U3DwprkdC1PVhQ2xDnbDOV+556C0B1YKSX9W4whFLNa8KBihWI6JQpB7
	 /io4JVrjn9FGQ==
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921df7e7f36so17663716d6.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 13:19:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGsM3NnjtZ0FG/FJOq2MH9scm0Rq3VF8NU9pLZLnEnZRqM80OAVuBDRlvVuIxGAGdzHZ39ILDJINg==@kvack.org
X-Gm-Message-State: AB4q+uENed5ItHiIlClyFkSqUYj27SDjqTXdqhZktQIwno0ypvvLhmSu
	dZnbR37d2umu9OLic6yo8d0XTHA8uyJKH6Q1FJFD6GbebWVU0pgKpBRw2Zf3Yge4b6Ac9KCpLO8
	A+HhCNlnQ9CYSm+x4n3iJ0dY59Tq6Els=
X-Received: by 2002:a05:6214:ccc:b0:921:dca4:f91c with SMTP id
 6a1803df08f44-923c36b7e5amr65287466d6.31.1796851143184; Wed, 09 Dec 2026
 13:19:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com>
 <20261209-mthp_orders_below_swapfile_cluster-v1-1-09af9127b2fd@igalia.com>
In-Reply-To: <20261209-mthp_orders_below_swapfile_cluster-v1-1-09af9127b2fd@igalia.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 10 Dec 2026 05:18:51 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xv1aWG9ziafkzq3GonvjCPrydnVJei-L00C7wAL6tuag@mail.gmail.com>
X-Gm-Features: Aa3M54qpw-Z4bjPPLPafiaGB2X5bRwu2R3GiqmillfEqhBLAZRf15CKLVQxFhyk
Message-ID: <CAGsJ_4xv1aWG9ziafkzq3GonvjCPrydnVJei-L00C7wAL6tuag@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm: swap: do not try to swapin folios larger than SWAPFILE_CLUSTER
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Chuanhua Han <hanchuanhua@oppo.com>, linux-mm@kvack.org, 
	kernel-dev@igalia.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1412A180005
X-Stat-Signature: gozfdmz4p4bdod37x69t3npzd9t8ybog
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796851144-921138
X-HE-Meta: U2FsdGVkX1+6hXz09uUUJEzwUcYoCPOgCsNQAMiCZes3EZp+UHw3BWigkVfgO9k4/0zIWkDCka5BAQrxgbgfCgvxTm1CaN9x4Uq3T1QtIpe/wEhMChlzoBbsUQeksF5oe9SVtsKdFKXXOt9gPF3LgTr4PSGAA1OI/+7g1pka9P4MyhPzJJRDg7Xw5Oom68ljfCByDDhKW6fP2IYE2wEuIozKmRWPh4MuadD3NL54bep+zhGsPsBAalctZriH8IIPlEywp4o7d1ennBht+S2aBI/qMNiAR6xPojIAdkyiKoQauWXIdGoHKPxthVh3W393beW5/CLqjHVL+B7yh8EkwtN6drIJdJYhMfg7MU7y+7+UX/KccVp2THDyOgmwBAq0GjHzIqv7n4+pAosRH4EN/TJF8o/nUN8Es/Rg7vW/1YEOK3lh5pgcY6AFnzleGjQml1InPxwxFcpaUupcPnc1yxINiTTF8zea4f7p+TVuC71VPmgCW7oxnZHNVeQ0MxbJeEPIsVaFpSf97C2eoJNdb7bxqgO9bnWJl6z1OFsWSO1dycctkYUf0xf1yc5ZRwVvmM6/644qHq3X6rQCn8NPjb/rGj98iDXH3i6p69mdk3PD8izPpW7GCOoQPCdsfD9F5R7+7fCKIUTIb/i7C0m3sTdmzGbAs8ev2H+9L/D8BQ03V86nmGKyrxNA9BrEtGcK5DfT+08ak0LxkRAqdW8cA1Lz+sCYDPzO2dWNY0O4c359x3mqdkn6053vsxpSdyp50MeWFgKuKPs9W38NafaJFbAjBKoZNYbTONhsQ1MMs4Axk5c76SLlpdVBniocI83ejA7AfidqpRTUC8+7oN7r4ja3gfaOUl9XBUFem8yVW9Gu2/Ubxpo4NTYi3vUalH+oeW8BargBb8YUsgNm6qWndREdEstYqQ4e/Ug9phNfL12p3VKIcBoUkll9jXtOwXoRgD4YvZastSS+gbtMJ0D
 9m2Ghqkk
 dWQTGeUnVQyVC0FDRQn3TwlRvbconnNBVb5m4YLPbp6Kee3LH9IpCyspSXvXOuY/sGohw2lxpm1/07FPtT+fTaq20dG4xR6i2S9yc3TvIVoBe7u5FoBFEwvByokVYqWcoZy9EU1+gdsZS10GCWNebiaV9EJx1YiX0TrbHiI1DWSnxX+GSHvWo6U6X0pIbDtNHzr/a1RYVW9z/U29AX4szvB+6StJ+ZmsWYDyQaBuyx4byczAT9Fftxhf1eNxChzgfYzLwJxyetDFmCdVtZMW7P/jCKGzybLFDu2xrGI133ZMdLWkSfDBYnl+GrxvhRxMgtbGMQuKwu6vVJO7Kl9SZSVTlS6dePLTgKMnnE2iTkyhYqkTXNfbnvB/wCjcTBYUURSxcheWG88w8udf/qKwvWp0YiI2R9Qx1d1mUtw5VM5+WEoTT2udJ8/fFCf/CUxMMY7lWKEvjfsMJLqVDtfkcB8Cr+HMZCqGpkFby6H+EyjEiyuqyw6BtWN8fse3rewynmUcT+Z6vtvlMrye+9PShJFv4TvDl3pddkYUVvlnwLJXG9mfqP8PeBUZDJ2JncwbnvE4X6OhGaWyc4J3ZVwN/nJptsPvQZUYkuNCb43z33Lx7qsMw93YIErbPre6BAVshC+ECakrjxGyhja0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 3:37=E2=80=AFAM Thadeu Lima de Souza Cascardo
<cascardo@igalia.com> wrote:
>
> On certain platforms where CONFIG_THP_SWAP is disabled and PMDs are large=
r
> than 256 pages, as is the case on 32-bit non-PAE x86, an order larger tha=
n
> SWAPFILE_CLUSTER may be requested at swapin_sync during page fault.
>
> This will trigger a WARNING and the fault will not be resolved, leading t=
o
> continuous page faults until the process is killed.
>
> Do not allow any order above SWAPFILE_CLUSTER size. That will stop the
> WARNING and the fault loop.
>
> [   51.828467] ------------[ cut here ]------------
> [   51.828467] !orders || (1UL << order) > SWAPFILE_CLUSTER
> [   51.828467] WARNING: mm/swap_state.c:551 at __swap_cache_alloc_folio+0=
x88/0x5c0, CPU#0: swap/49
> [   51.828467] CPU: 0 UID: 0 PID: 49 Comm: swap Not tainted 7.4.0-rc6 #23=
9 PREEMPTLAZY
> [   51.828467] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIO=
S 1.16.3-debian-1.16.3-2 04/01/2014
> [   51.828467] EIP: __swap_cache_alloc_folio+0x88/0x5c0
> [   51.828467] Code: e8 b8 ff ff ff ff 0f bd cf 0f 44 c8 85 ff 74 1a 83 f=
9 1f 8b 76 2c 0f 87 60 53 de ff b8 01 00 00 00 d3 e0 3d 00 01 00 00 76 50 <=
0f> 0b be 01 00 00 00 bf ff ff ff ff eb 18 2e 8d b4 26 00 00 000
> [   51.832762] EAX: 00000200 EBX: 00001200 ECX: 00000009 EDX: dfad4850
> [   51.832762] ESI: c2744000 EDI: 00000301 EBP: c254de30 ESP: c254ddf8
> [   51.832762] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 0068 EFLAGS: 00010=
206
> [   51.832762] CR0: 80050033 CR2: b7200000 CR3: 02572000 CR4: 00000690
> [   51.832762] Call Trace:
> [   51.832762]  ? swap_cache_get_folio+0x35/0x1f0
> [   51.832762]  swapin_sync+0x5b/0xc0
> [   51.832762]  do_swap_page+0x223/0x12f0
> [   51.832762]  ? madvise_do_behavior+0x190/0x4f0
> [   51.832762]  ? folio_add_lru_vma+0x2d/0x70
> [   51.832762]  handle_mm_fault+0x790/0x16c0
> [   51.832762]  exc_page_fault+0x35d/0x7b0
> [   51.832762]  ? __do_fast_syscall_32+0xa8/0x3c0
> [   51.832762]  ? __common_interrupt+0x44/0xd0
> [   51.832762]  ? doublefault_shim+0x160/0x160
> [   51.832762]  handle_exception+0x12f/0x12f
> [   51.832762] EIP: 0x4f2278
> [   51.832762] Code: 72 a2 90 90 c9 c3 55 89 e5 56 53 83 ec 10 e8 7f fe f=
f ff 81 c3 93 2d 00 00 c7 45 f4 00 00 00 00 eb 5d 8b 55 f4 8b 45 08 01 d0 <=
0f> b6 00 0f be f0 83 7d 10 00 75 33 b9 00 10 00 00 8b 45 f4 997
> [   51.836781] EAX: b7200000 EBX: 004f4ff4 ECX: 000004c2 EDX: 004c3000
> [   51.836781] ESI: 0000004c EDI: b7fa5b80 EBP: bff8d558 ESP: bff8d540
> [   51.836781] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 007b EFLAGS: 00010=
286
> [   51.836781]  ? doublefault_shim+0x160/0x160
> [   51.836781] ---[ end trace 0000000000000000 ]---
> [   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying P=
F
> [   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying P=
F
>
> Fixes: 242d12c98174 ("mm: support large folios swap-in for sync io device=
s")
> Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> ---

I wonder if we should just do the following. With THP_SWAP disabled,
we are unlikely to have opportunities to swap in large folios.
Checking for contiguous swap slots on every swap-in seems like
unnecessary overhead.

diff --git a/mm/memory.c b/mm/memory.c
index 124b816b066c..312d488d8214 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4903,6 +4903,9 @@ static unsigned long
thp_swapin_suitable_orders(struct swap_info_struct *si,
        pte_t *pte;
        int order;

+       if (!IS_ENABLED(CONFIG_THP_SWAP))
+               return 0;
+
        /*
         * If uffd is active for the vma we need per-page fault fidelity to
         * maintain the uffd semantics.

>  mm/memory.c | 2 +-
>  mm/swap.h   | 7 +++++--
>  2 files changed, 6 insertions(+), 3 deletions(-)
>
> diff --git a/mm/memory.c b/mm/memory.c
> index 124b816b066c..174de2a7269a 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -4889,7 +4889,7 @@ static inline unsigned long thp_swap_suitable_order=
s(pgoff_t swp_offset,
>                 order =3D next_order(&orders, order);
>         }
>
> -       return orders;
> +       return (orders & SWAPFILE_CLUSTER_ORDERS_MASK);

As explained above, I don't think we need to try at all. In your
test case, you happen to be able to swap in a large folio, but
this is very unlikely in real-world workloads with THP_SWAP
disabled, where each 4KB page is swapped out individually.

However, does this bug also occur with THP_SWAP enabled?

>  }
>
>  static unsigned long thp_swapin_suitable_orders(struct swap_info_struct =
*si,
> diff --git a/mm/swap.h b/mm/swap.h
> index d488a69c2809..4ae8d6e90428 100644
> --- a/mm/swap.h
> +++ b/mm/swap.h
> @@ -29,13 +29,16 @@ struct swap_io_ctx;
>                                           SWAP_CACHE_PFN_BITS) > SWAP_COU=
NT_MIN_BITS)
>
>  #ifdef CONFIG_THP_SWAP
> -#define SWAPFILE_CLUSTER       HPAGE_PMD_NR
> +#define SWAPFILE_CLUSTER_ORDER HPAGE_PMD_ORDER
>  #define swap_entry_order(order)        (order)
>  #else
> -#define SWAPFILE_CLUSTER       256
> +#define SWAPFILE_CLUSTER_ORDER 8
>  #define swap_entry_order(order)        0
>  #endif
>
> +#define SWAPFILE_CLUSTER (1 << SWAPFILE_CLUSTER_ORDER)
> +#define SWAPFILE_CLUSTER_ORDERS_MASK GENMASK(SWAPFILE_CLUSTER_ORDER, 0)
> +
>  extern struct swap_info_struct *swap_info[];
>

Thanks,
Barry

