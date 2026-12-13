Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 716AC606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 02:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPH5X7D6
Received: by kanga.kvack.org (Postfix)
	id A99996B05B9; Sat, 12 Dec 2026 21:25:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A4A516B05BA; Sat, 12 Dec 2026 21:25:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 93C506B05BB; Sat, 12 Dec 2026 21:25:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 264006B05B9
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 21:25:40 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 913D2120B3E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:25:34 +0000 (UTC)
X-FDA: 85537368588.21.E293B05
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	by imf03.hostedemail.com (Postfix) with ESMTP id D3E9E2000C
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:25:32 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lPH5X7D6;
	spf=pass (imf03.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.44 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797128732;
	b=YPQKgm89FNupRdzV+MCqpPWQObV2dOFkaq6tmanGXReJFEwUDU4i4qV3v2xG/k8a7VqA8o
	w+lSU1nzNhChLHoxwutKaVcG8sQKXWjMTSy9NsnW5p4ltyjHemrSR6TZws/lYqJebBcLGD
	zewy12X5FMb185fX8awwkan9o11XRHI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797128732;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=R5aBJbrsL1l26H25xveeP8pAbvDRtjFNpgNEBlEYQmA=;
	b=kjp9sA/7EvqfaZmGvRl6cmB/7GuHjrIGyqtVF5eN4GnuhidjQUF8IAB3jDS1u4ZZzLBXNN
	h0+aN4Oi/yUIdX+0aKxj7u8Gx6D2JP6RZcBXWqSXGZJIVwHcbSaKdHjBNJu9j+1HMCVL3j
	sbmvq2UmTHtdsYJXMv0lGyIZWwtvJcU=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lPH5X7D6;
	spf=pass (imf03.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.44 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4709657c88.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128732; x=1797733532; darn=kvack.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=R5aBJbrsL1l26H25xveeP8pAbvDRtjFNpgNEBlEYQmA=;
        b=lPH5X7D6/NHpZOP4K4cy14X04GJ1rUDzqaqy7TI7cHZBDGSAu5nk7nAgSFAswdfU6F
         bY8ST2JlLE1N9B5Yre2p5yrKzUXN5NERMS0gRrVcagOKoaWnCrnW0vO8K0MoPBGxwUd9
         7QqoVnzYXnxghxe/iOQJmP5mDuj70M/gydQCvTMuDzGMS4bPyozb7AdnE/GOOytB+Nyn
         CXJHNHfXQG0cu+LmOqdSXZtYsyiSujk83iaLBfUzUkbenfuH5N8YNvFJKFKvegM0tm1R
         aODvGhcW0ZRCjs0izhXxa9ZZY18gawHDFuSrduVd+Ea6SCL7Q47gANpQh4471kXtBf0G
         kHOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128732; x=1797733532;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R5aBJbrsL1l26H25xveeP8pAbvDRtjFNpgNEBlEYQmA=;
        b=FTTObPdADSBeA+lJTOobb6TxIbjTwLx4WxQpQQHLMOozoHlhjVgsNphM6OUmF33GKJ
         kELtkdEIPxFdhYfWsMksshvEERL0UcKt+qvpQQQN+N4i6kEdH50j1rgxeVZAjK0EOhUV
         LHdVIKfWKFXIw6UPlVNBUP2pV3MumCRz9JvvVJfEImmG1hKJEAdgTbbs6TDWfrmF8UgA
         sOLLng2ZRvMOJZCrs3kUpn/GTpoTl3Vg9uHzktvHaPNx8AzXwKZrJyTdUo4ZQwCQfql6
         z/Vxk37q+47pPqRDIpIy2K6XGxsF/G/sG9BYbBE53qPBSMBHthM+pLxjJ5BxyWAtwk96
         g5BQ==
X-Forwarded-Encrypted: i=1; AL+hErHTK+rFun2kZHje0UeL1XVl4Hl4zQf3m6tGngs08tJSvbjZwoJrU2LylM8ZLAd1BiBcKEXoInZV4A==@kvack.org
X-Gm-Message-State: APuU4Z8G1dA4elkc+BVd6d0wGJvtNpkyPq+sruHy1SHR2nLh1pZoYlUm
	ko47TeS3KrrwYVZweKB2dcOfB9Uqp035uyWWUS8MXzW13Vj4fPWzKAUR
X-Gm-Gg: AZFdTZe7BtTx/gy3UixS4/EDydwSdsj/3vtPNQXaO/kP4yKmajFAgKh7DS3fTbD+3hT
	px1S4a+A3/sS8udwZnJsDf2HgH1u4obw5/FnNkYlLSk4a/+7IhnDKz4Pn+sZ0FejDsoUZCC5MbV
	lRmc+57FSSOGnUGY95qF9eZwYBYyMukl/VHIEROatr3V9Y2c8BCkUVOcb3xBIx1BJGTTfFnmyis
	tg5du0e4NdwhYsb6UWU0VOiemJiKl6BppDUSCXdyeQl0OpnzoryLdj2Htz6k89LjRUCa2ybnwaE
	/Z2DJP3g7/1EO3hotM/N7ygpT6X3cEARLCI7th1kOaGrqo02CG7X92Z3LON4GCKDB2vKIu3Ajfj
	7sbHo0LfQXKKJMP8javfk7ne203QVHDYCnFmReGO9BPVMfLbtCfq+Q2D0NnHbeER8+CLcvHECja
	bSpTF619/w5r0iz6ZjVaQsPdAaEtf4SdipWnwy3cw5ycMGQiFrf4e9RPtHvLXYnpaBSGAwy+Zhb
	jhRzqm7ue0JWd1f7PaK7u3YZ8Weml4z6GLA7OeFiPtINRs9tSY2v4GVxaAJ67ROPu5O7yvj43qt
	OHuJMeFAam+FU7ob+ISwu5HBHnw=
X-Received: by 2002:a05:701a:cc41:20b0:1b5:ff72:bf58 with SMTP id a92af1059eb24-1b621bdb00bmr2190995c88.28.1797128731600;
        Sat, 12 Dec 2026 18:25:31 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b621faf433sm10199722c88.0.2026.12.12.18.25.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:25:30 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <songmuchun@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Muchun Song <songmuchun@bytedance.com>, Chris Down <chris@chrisdown.name>, stable@vger.kernel.org
Subject: Re: [PATCH v2 6/7] powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
In-Reply-To: <20261205032627.4745-7-songmuchun@bytedance.com>
Date: Sun, 13 Dec 2026 07:54:20 +0530
Message-ID: <v74xudd7.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261205032627.4745-7-songmuchun@bytedance.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D3E9E2000C
X-Rspam-User:
X-Stat-Signature: emnah1im975jd7njyx3ceb91jjhibgd9
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797128732-888051
X-HE-Meta: U2FsdGVkX1+v33swH4F2Wl85QCgToZs2ABXJNnKobD4jk6DqguO13ER4pw/qjzUx9aNUTVsBKb/JoVgVcmn/l//FqPNxBjW7ip6H941um5Rvl6qHmLHELvA6OWdKR0fR7McRorq5OYs6dc2aCEaVE+RBG6AY48J20Y8r8yeIRr+NYlIfgUpV2ltosZDT7rXTnD0dbAhMiLEKePFRB6ybt1r6rRZ+Be+J0q9GKliH7TM5xUZccRukXqAgfviAde6uJbVKKKeujqCQY74JHo5byjy7cAVw8ZkxiBA1XwG4W0UM8izD17uqRNTkJ6Q7ibFDPoZsuDISUT6tLxCBx2E2DA4CeVDlKn8LMQgJIqZSfyooHTiF3KF/SKaQ04S17Hxu2yGHqLH4ag/XSZ+trDYnMHgNl7UdzfhcIKucQakRAvF4YGLqIyw04u9rocmmvuzsjf9YPEWrtfT2dLX5SxhC7VTgL97sU7mv5UBYYlpQeDSpYn9Hhkyng0cW4bOyLYQxLiE+qMrSHFUh4Vgm2XfzzAGtb75dSM530KCm+OnuNmY5lPKx5+1VrFCwClpkwBoSrhZxw9VyKfrtj0GEZXJwcNGVbdTLjydc+HjXmO4soJCq25gkftYrzz/V9Ww5uu2SkNBuVWPbLMhfxsk/mgxBqIhNLkYmxyrchl1OJNu4DZFLz5uqdvqjKRjCJInKNHzAQ9tcciZqLEkiz09OCm5HIbCWO6TPO+WK5IR/lalWWWkOjhwT7LJoYU5qXcDFe5fzj5QCA2D9r7Z+bQ+Lc7GsYRuDgtGd+kQJ2SIyjzH+pELGZ3Ibj4Vw+T4Licoiy29x9kq6hYOpD5OY1C84Xb0bKImthwTOMYFniqc2+SPZykehEd7Fa5aaXspb/KDjGdB/uT96IESumEvt394CJXzJEnajaDuVYEBBo+xw0BVQowyjd/YIgAh0Q+mQsCuOaO+I/jMee4fMuL3WnU4UeRZ
 uZSSg9yp
 CFZZ7Q86C4smbIkfAi5NVbKcrINbiOfkotjprHOTB7Df6cfFqCsRG9ndy3TtZ4bMgvU8FOhaM2vMgm9SXfdEyu/Gejx65T5uNkMeNfpVuB1a9Gh6X9Li4jViEDnKY2xhwBXc1ummUP/GGD6LOa5HpseC8aO+3c+/bwwW+ryiUGUNTdf5Tm0uBJru9F71uszzvxZbvmedfPCl26xJe5CebfK+Yadg6Yn72fyPnr2SO47bLjCoZlUbmH4asq3nV3rDRKHw8MDtL9yUrJcrvS+c9v7W2FlD3wkMVhJRCxRmMurS9K683rJN9h/52Njq900U2IN/woHbGzf5cAdJiFHxmrFvnTcgJfXJVBO1NRUuqQMnuyk93kJJoPu2KJ6W1LGvVdkGAv+xQ4EdU3BLeenwUT9M+wlyHfDXFv1nd/VcL7GbMC1zvBr78w0wXNOLFBs+a8vk4VLvNCdgCiX52RKPAV5Dyk7cETjrPbiC377i3KJUexzue53SN6OYopE7rxIy+v1PM7kSXNxkiH+wCHYCOy+sk2IqM+8KPU3eY23m0Y7elcq72XlrMc/E/onEU+/QoboM3+DAkPPGlLQp5+v5vdOFijuIqcs8/X8k5LiEdlCJPAZh+AqQhHDcRiBSvxZGEadWZXU02jI8NZJ1ALhYXOEg9GB1flH+4g56MDpwxr5NGPXvSQ9qDeM5auwB7FrVp80xGE2FeS/OTf++nsu8Jdc/imijAvyOqS/GIW0GZJC3OOlXgDsh79Xt5mgIrkoGxrTLNyUk58mZ5f1vllpGz5TIJp+5UP2qrahUl55cy10N6C52tG2SIA9SGhb4OtxUQ1aDk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Muchun Song <songmuchun@bytedance.com> writes:

> PowerPC radix vmemmap population can reuse an existing PMD mapping for
> a device DAX range marked HVO-enabled. The reused mapping is ordinary:
> its tail struct pages are not remapped to the shared tail page.
>
> Leaving the section marked HVO-enabled makes memmap_init_zone_device()
> treat the range as optimized and skip initializing real tail struct pages
> that remain in use. This first triggers a zone mismatch warning, then
> faults while initializing the pageblock flags:
>
>   WARNING: mm/mm_init.c:600 at __init_single_page+0xd0/0xf4
>   Call Trace:
>     memmap_init_zone_device+0x164/0x430
>     memremap_pages+0x43c/0x93c
>     devm_memremap_pages+0x3c/0xa4
>     dev_dax_probe+0x264/0x3d0
>     dax_bus_probe+0x140/0x1c8
>
>   BUG: Kernel NULL pointer dereference on read at 0x00001400
>     __set_pfnblock_flags_mask.constprop.0+0x34/0x160
>     memmap_init_zone_device+0x358/0x430
>
> Without these diagnostics, the uninitialized metadata remains latent until
> userspace accesses the device DAX range and triggers a later panic.
>
> Mark the section non-HVO when reusing a PMD mapping so its state matches
> the actual vmemmap layout and core ZONE_DEVICE code initializes all real
> struct pages.
>
> The Fixes target predates the section-based vmemmap optimization
> infrastructure, so this patch cannot be applied directly to some older
> kernels. Older kernels instead need to pass the vmemmap bounds to a
> range-aware vmemmap_can_optimize() and reject optimization on PowerPC if
> a PMD leaf overlaps the range. This reuses the existing mapping normally
> and makes core ZONE_DEVICE code initialize all real tail entries.
>
> Fixes: f2b79c0d7968 ("powerpc/book3s64/radix: add support for vmemmap optimization for radix")
> Cc: <stable@vger.kernel.org> # see patch description, needs a different fix for <= 7.3
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reported-by: Pavithra <pavrampu@linux.ibm.com>
> Closes: https://lore.kernel.org/r/97f85592bb78a273be8519e6897e7f9b9bd31469.1793070429.git.ritesh.list@gmail.com
> Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> Tested-by: Pavithra Prakash <pavrampu@linux.ibm.com>
> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
> v2:
> - Collect Reviewed-by from Chris Down and Lance Yang
> ---
>  arch/powerpc/mm/book3s64/radix_pgtable.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)

Right. I was under the assumption that this fix was already taken.


