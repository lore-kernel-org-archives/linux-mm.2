Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40D9B606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6QPwDd7
Received: by kanga.kvack.org (Postfix)
	id 5AAAC6B05B2; Wed,  9 Dec 2026 16:23:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5821A6B05B3; Wed,  9 Dec 2026 16:23:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4979C6B05BB; Wed,  9 Dec 2026 16:23:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2D2DD6B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:23:35 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A3E7740569
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:23:34 +0000 (UTC)
X-FDA: 85525721148.26.A4882F9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id AACDF40003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:23:32 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m6QPwDd7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796851412;
	b=F9dh3HGnozsa/ruyDwwLhlgtMXQSRzIHtn5HtHfQagcx0QYDO3/uWnO5amD0oJcVcXlCUR
	61nRKiwSh079rrpcVzSMwoQ9Z3NveEATZPckGXlzfd4SS2uYYQaEU1RFy82FxUKxyZOv/g
	AX4LGmOJ0I9OtY5Exrgkxmef1ybeBRQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796851412;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9eCpG+uhZVlh/MNwV2RgT7MRs05o9jQBaDUU8EYN9Vs=;
	b=cgIXJqunl1su/USDijOVTHIB3GchnWMuNth5IWxrmNOVEFCSa5xsxY0FGslyo8X/IjVIUu
	auBPWwlCAhtv6ygyPJ+nA12BnZJCSaXyIf4mzV/eyg5td5aa5YuJldjyaGdxUXLw8khvUC
	WszZ9bHT50BSnWd6FRZk4en/MKb9Zl0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m6QPwDd7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CE597412BD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:23:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B11021F00A11
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851411;
	bh=9eCpG+uhZVlh/MNwV2RgT7MRs05o9jQBaDUU8EYN9Vs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=m6QPwDd7T3jgaWjuOAIc1yWkzT3A+zft/eKbADrVgBijr+uJ/BZOyYRYJkknedqte
	 spb3gjO4tSYbEVXbjzwIvqxwnU7RTHbPx/vRppZybd8xr/N7nHV73SkttfJPcgzF5g
	 LX1QMyu98YpZFIzWNhFAWiwdPzjeavIZrxbpOg01JBdainAAYETiPHjgZGM+GtWCga
	 OLka5VKScS1pwbM7GMoqD8CsC4b5OffGBkFuNlQ1wKjGEEEhLBoNPYl+tyyo/VfWqq
	 ox8uJuAq+RE2MF1WOv767d56dczjrY8nQE0j0yeSL6KXJqdzT02dzIh3Jdm8DnVoZ4
	 Asmsb0wk9ynBA==
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94999a08973so137292885a.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 13:23:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHeVhFKhkRaul8ASQ3uA+PZBcb8KcIFG5JXnWToyLpJJDrftfPSfPKDH5CK+aLLDB41nLXGL5C34w==@kvack.org
X-Gm-Message-State: APuU4Z/Vjhu+21A2C4csr+fWudFXy3KishOG3xYLW1kqFwgDdBtl3jeW
	ATqIcpcq0mScyVFJ1hraBStHdNrHCapR3/x3HocqgmJhOK7kxD7vXO0WueYQBbk1lwpZmiPQw7r
	50zvYClJp+rH/lnvCBifA+N6KFQvGzpA=
X-Received: by 2002:a05:620a:4153:b0:93f:1936:b229 with SMTP id
 af79cd13be357-94ac2eb6aa3mr749074685a.77.1796851411106; Wed, 09 Dec 2026
 13:23:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com>
 <20261209-mthp_orders_below_swapfile_cluster-v1-2-09af9127b2fd@igalia.com>
In-Reply-To: <20261209-mthp_orders_below_swapfile_cluster-v1-2-09af9127b2fd@igalia.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 10 Dec 2026 05:23:20 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zZhqgy8wWsGaXRmVKiMEO+SZJDvSo5uNVdvgsN8ZUfSw@mail.gmail.com>
X-Gm-Features: Aa3M54py-uWpxpuXUVFLMz4gTEfjl5bpHCAeEYXohq985-4p-6EnmBZBOLJ466c
Message-ID: <CAGsJ_4zZhqgy8wWsGaXRmVKiMEO+SZJDvSo5uNVdvgsN8ZUfSw@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm: swap: try lower orders at __swap_cache_alloc_folio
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
X-Stat-Signature: a79ocruzz8snztc8pojfrn1pzqxqtqib
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: AACDF40003
X-Rspamd-Server: rspam07
X-HE-Tag: 1796851412-829109
X-HE-Meta: U2FsdGVkX18uijJgvOYn1B1/j+ACQiHcBGuvuUKDhwZai0Yz9Ek0sQYkchC5V+pu+SOBpomfJnBU9OgefnZ4kKU24UThjWitCR9b1kmeCMmb6N6e1TvmN/wfExcs/hpGiJmuqHkno1yjyT+QhO8k3zD6O1wiDRqy6VlxwYV4EQ0lHjw3kasEMLjjSC+J+Uck/Z+HSJjbMHMPyliIyaS7WiE15ekfXCqQm8PvUt5Cop18gj8Bi+llB8l+u4zQhEMxO2lXWB/MSqxuv1dHRsVPZglhMdeWHSBdsN6eumsRuu2NE15OYzp5FQpZiCq4ofNg9OBE+6KWvrsCfwxe31V4I6buqJbgSkYsHlPRG1EVC3t2azRi6XM+dOPN6u8UXX1D/drvzXFNaS4IimfQj5oJjnCYHtYEoCt+8sCokBzXiGKBhG1kyYQYE2IDj46zpF2JRlo+iSdONkHy1u+4iBdTgt+SJ+Fw+AwAMLywynOrRzvubxovmULHGkROm5XOh/FFNrGV5ITPh81oxQdRcfIkNWK3HLmg8FENAvijPVgFDCFEUCneNRM8+zx9jd1yaGctVbe4yxauo/UKfD5z9mvDa+V3V5VpcDkLg2KgTk/vb+khokNSmFjDeYcG0prdMp1qIaTZ4eY3zPUzTixFxJpnpiOM+M/iLRk+NwCzgL5pwfz3xj7GgdVfhjGMA+pxke7Gs8jPG6y8tPdr/Qu3uBUa0RIEZIg8xQbsTID5XJRpZbCP5ZhMJHVwUzQxW2AYvP46KbpSFk8d6lf1ZBsV4REIdm+eQoy3hB4O8kD+dc6DqJDNKWhyqf2ivVE1NUaEtduHFr5fAB/eD7NvvYfGoztc3yycHtZqHVCGY63gDCZzdjFoLLfOih7jI9JUIvvNx9ZkRJYNbrWs0lT4glNFM6NdrJs6THsnUmDFycgQ3iuLHKsNyfeh7d9lH7G27pyCb1kBgoz8jSpFProEJvU6VKA
 LuVJBuTI
 U7KtzlJBx/dOoOmIdK/zHmgLuXLrDgDpfGP1QuB5s402VUqmhT7L3/WusuJKY1gTrQ9Le110JB3NKWxjz6j8lYCUWflwAjGzuKz5HtWUnfCwmf6m5WrRlBUeRCkKKAAJ4hm73DQqJoE6D9DbocgZqTloH+Tbyzt+m/EERCVCnrZzFjlimYtYb9R8KpagkaMj1Ts8/OBBNGoDAc7AKCX57YXLUhxGTqR6ruYiuMIDOtFiyRysGUq2KdD78F+QTcOZxw84075o/kjuNhxHghA7QihPb+QCb9eORfhuHiE0BWDbb5BVXJ2+3dTe9uy80ZWt4o51NiB4IOo670b0HFSOFEbAHKLxc9FFIpMeyI0lOWHn+TH8BMWb6HNKPgUJxODRXy8eFjDRcyxXuRwGvEVmVgNrLrQrw+1iIn/cv1JRfQdgeftZFNDxB3nyTe7fGWErNwpKFqaODR/rIQ2YXz23g93bS7A7qePf2TDihsTeriHgCQ6FKMDpZQtE56DRvbinXaKrhPxkiRumzk9g3WWfiZXXRm/tu2Sp0OmkzSw8Hbj8l9UBWPDlLghr75XcFYC6Ig9BAhzRd47/F1sKp4Fnj2t4aPb2rCXvjhALUN5eldjoKlpE=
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
> If a folio allocation on swap_cache with order higher than
> SWAPFILE_CLUSTER is attempted, it will WARN and return EINVAL, which
> might lead to potential other issues.
>
> Keep the warning to catch any such requests, but attempt lower orders
> before returning EINVAL. With that, we still see the WARNING, but the
> folio allocation might succeed.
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
>
> Fixes: e1e6750df3b4 ("mm, swap: add support for stable large allocation i=
n swap cache directly")
> Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> ---
>  mm/swap_state.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/mm/swap_state.c b/mm/swap_state.c
> index 886b58bea86b..af87707d3cc4 100644
> --- a/mm/swap_state.c
> +++ b/mm/swap_state.c
> @@ -548,8 +548,12 @@ struct folio *__swap_cache_alloc_folio(swp_entry_t t=
arg_entry, gfp_t gfp,
>         order =3D highest_order(orders);
>
>         /* orders must be non-zero, and must not exceed cluster size. */
> -       if (WARN_ON_ONCE(!orders || (1UL << order) > SWAPFILE_CLUSTER))
> -               return ERR_PTR(-EINVAL);
> +       if (WARN_ON_ONCE(!orders || (1UL << order) > SWAPFILE_CLUSTER)) {
> +               orders =3D orders & SWAPFILE_CLUSTER_ORDERS_MASK;

No, we should prevent the warning from being triggered in the first
place. I mean, we should never call __swap_cache_alloc_folio() with
an order greater than SWAPFILE_CLUSTER_ORDERS.

Is THP_SWAP enabled or disabled in this case?

> +               if (!orders)
> +                       return ERR_PTR(-EINVAL);
> +               order =3D highest_order(orders);
> +       }
>
>         do {
>                 ret =3D __swap_cache_alloc(ci, targ_entry, gfp, order,
>

Thanks,
Barry

