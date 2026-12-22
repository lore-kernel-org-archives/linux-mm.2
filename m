Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1CCA606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 22:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBWDWOjL
Received: by kanga.kvack.org (Postfix)
	id 905946B00EF; Tue, 22 Dec 2026 17:08:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B6046B05B0; Tue, 22 Dec 2026 17:08:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 77CD06B05B2; Tue, 22 Dec 2026 17:08:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4446C6B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:08:50 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B34EFA9A92
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:08:49 +0000 (UTC)
X-FDA: 85573009578.02.3513F60
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id B80E14000F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:08:47 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XBWDWOjL;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797977327;
	b=igNW7WiQHbCOaLvsTU4mDu/Mu+JESMcA0aUCYFjEsXMHKm4+xSk6j8606w2hnlrHIgkekj
	N+Pk0wISejJ7Lvmz8cIDIoJ9D/BE5Seh+hTCMqrKCJ3ucrDBD48QWKWUhh1YlUW+mjOivz
	Mk1ebjokc7YmEHTNnyjfUjfSWKDipeI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797977327;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cZgjjtHKM3iOKfIWqhxfjwh+3ezUdQoxSR6bCdnR6GM=;
	b=XaXnPvkhUr327cSusy9Kk417B8ZM5Z0fGHk2u0rxfXrXLG78bGfXpakWI8DVqsWHfuZ0UX
	ZxoxsbVysncSgX6dr4gHPDHk/GbAHVXQHEn5w3v4O9T5D6DaVoTXrxzwyWTiJ+wwx6wAu5
	l1GcmVl3KnWnL9A+0JnqUXsxulw+xS8=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XBWDWOjL;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F39CD4517E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:08:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8C9D1F000E4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797977326;
	bh=cZgjjtHKM3iOKfIWqhxfjwh+3ezUdQoxSR6bCdnR6GM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XBWDWOjLGxY2xue3b8EbBUdiLKBXtoQxHaUJsWogw9udG+MTsdoGX2djsQH98I/Vn
	 MFJ3nmJuDXMEAlKknD62p29EVwte1RpJ7burNbgEKJ2OOwR9i1zYZ6Tr8jQXD2+pV9
	 bGcWduu5X0ojOGeQtJFS/wK8gUEzf7Cl8C2EEUoPobWa96weSubEI5Xyi/ktV8foe2
	 9dDKxgYYR2AOQ14QnvwfddUHfnrTkVnKNbPTaOt58fI7NyaxPV+TltG4kKJpq+7E07
	 cnHHHDiY8lZN8E5s1g7IMHAjlSkIG2gZ0XPGuhn4VOQiiT3JO0VQ/0PpilvMue+F4q
	 s5bqdbgGVrcjw==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-95157d59e0cso130699785a.2
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:08:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHM2lXKNA03bkNwOcSWFGZbdIUV59ogBOEwO66tIerNBDA0tHNWqx6lS9ZI8brEwEz7+9SoEY9g8A==@kvack.org
X-Gm-Message-State: AB4q+uFQSkt30gH8HGmMHTYYPaOX6FhIdN+ylkH7FYqgLLAVwPO8bv6b
	HmfiN80hiSL6ZxDOisArmqoMCC6/saBuzroufZy5ZT2fgbH1zfmAtxWJvWOWfCCDvWllyF25flP
	TIEX53sg0oki67aKfLVnU+43tulqoI4Y=
X-Received: by 2002:a05:620a:1721:b0:94a:2be2:3d44 with SMTP id
 af79cd13be357-9562b83dc8fmr675626285a.35.1797977326129; Tue, 22 Dec 2026
 14:08:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222204612.2401034-1-shakeel.butt@linux.dev>
In-Reply-To: <20261222204612.2401034-1-shakeel.butt@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Wed, 23 Dec 2026 06:08:34 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xppTVmxUo-0CsAO+1CsP_drhsNWCS9CA+AiaFcwBDA8g@mail.gmail.com>
X-Gm-Features: Aa3M54p3D5px8Oro_tdps2mvlF8BpWdClP5Gk8Nl1OePQPKH7JI3IlQPu3CVp8g
Message-ID: <CAGsJ_4xppTVmxUo-0CsAO+1CsP_drhsNWCS9CA+AiaFcwBDA8g@mail.gmail.com>
Subject: Re: [PATCH] mm/vmscan: skip buffer_heads highmem promotion for
 DMA/DMA32 requests
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Mel Gorman <mgorman@suse.de>, Jan Kara <jack@suse.cz>, 
	Pedro Falcato <pfalcato@suse.de>, Meta kernel team <kernel-team@meta.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+ec89757901b5d5e98965@syzkaller.appspotmail.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B80E14000F
X-Stat-Signature: chiouziymwpu93anpoohpy1ece9sdngz
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797977327-56224
X-HE-Meta: U2FsdGVkX18bVtsZuBv4bnNe+f765tdHdwLOBFChYGua7YdEH3+kQhPlb2s1FU0PBE1SGSMpnIpLtJmfLRS5s8LOdJjZ3YT5DBjUkSDdytITv5ioW0DePsVa6s1IeRGLeN17wlHvxgWt1GtvP8yTcBnnWBO25j8xBYduQPusYiqKVXWimGKuqKAGDi0tp1dnjzoIzyYdOJuGAG23Y9bBwKrOu75GquQ4ySD4RCqyNysHzZ/UiwGwbxsFv7GUc0D7KcF1Y22sppn4Pq7Nw/Q6emQ+bK/poTjj4F9huHM7vHFWYXY5gMsvdVytLppmC0HoZ8Da4Ao508cSKvOJVi6tICjyBrY+2lAgLx316ePPBtYz0uR8mAOayDBDWEX77LgqUnH26ifrJF9GvsRlBpTO7lBrDnGApe4s5Jq9/is+vsRZn2ump3xdKzk/7Yr4gImN+j+zl7Ubm33TrK4xExnU10oPvRMs+ujG3bOVeuCclW/8e6Q98dH4QlPNxZXMirWbRhymQgNZDWYypWLaXoRLC0g+tLr1pVt+KjmXSi0rezk1b4JXz1DFknzeAHZ2zNYG3ZjusY6oP7wDoy+U570eAGGrtWEFO4mv+myYzzSTE1KKh5RtsBb3VBOCo4pdDRJn9rIX7y+FBN/3PEyWTSZzSOoAn8qEq96tTvPbUqE/lB0cSOEvIcrwuFeH9RV9akTRZox5vZQe+7zcrTR51EJMI9uKx4wkIPKAuR/kNk2aKuKSdnuMJdgdokqBpaE7mfYvc2ZS1skO4HqYeERmHJRaX3W6lHcAT+CdlXjaoZk17mXCf8yVrbjQuXfsq+Ff270m4Wm2AVR04i/BM5JNINa6WTVsde8XhxawykklG/AOKFCX+jcjbq1+8rhI2+xyxXfRr33LFamulbJRS12ydW5QT1OfxuVzgVqsAxHI5gyD9PKxSjHjFVoaxmm2P9TDcD08b/7EMRMGc3KgwNCoVxn
 KlCZt6xg
 n4eLRnQgnMucjNbK54rANhVoDvT7cwKhLjelCHFMyR6Hak4BHL8bCJaXoR2AOaCp+6dF7UxMT3nU22PE5KRoT3y1oF0Vt73yIlB7tYENIvjr9NM0ON59xMvFvtCKw560zHcX6bcZOBic680l4RiOIIXsavoUHcH0/zIDis4ehSAinTHaZwuMXbsO0yqrowem3vGQWUkcDSRIHWPUg+DXYbczc9tC57rEDe25tnUb1ZKLhZkuldZltg9WpdSnuA1WLL3T8himBcewA00aMZgkP8KBZk+NDpinnZ3gMF3b7hCD8+2vHZHmoqDtL78H4P2IH1RVr+k3Y64QOMjZjN9F2Def2nYZiqQUZiVcJmQupLtqOtyZioqgzlecUTVASXybwiR/Tf2AzRSCjPyFqDMg/V7Wfb1dY03tIKC43CalEt2pxYGsJkigLIDzRFUyVClzLtBrXjc8zUtZPE46vN+yM7O8lajicPUIpDJqTsPg5wrX85d3535g34X5D929KtqCCLLuqH8YG9hmUmQh2Egq5sD/o7JI8rxEp0q5xW2Y+atZ8xQgFJyeFdwdRa4ZwVtSFhfRMimkbYJrbHyc4VPPfybRgjDDJFEP/tY80IRrceIqWU9d4I1B2jPUAe1gV9PxXiJpmn1eD8vOJnqqMK687dZ9D5Uxco0dsG/YEGACsyq2VEOG2Gc4WmqRLu2goWb+i4WT+RKL7O9hIpjrTiJSEJE58hJavlMzDK2s6G+OnaN2tzbTEmzXUpv+8HJR/fUxTrfKXE42Wk/cTkc1pFlYc6XYD7A0Wg7NK+p0qHVJjIMvIk0U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 4:49=E2=80=AFAM Shakeel Butt <shakeel.butt@linux.de=
v> wrote:
>
> syzbot reported a VM_BUG_ON() in gfp_zone(), called from shrink_zones():
>
>   kernel BUG at ./include/linux/gfp.h:137!
>   RIP: 0010:shrink_zones mm/vmscan.c:6665 [inline]
>   RIP: 0010:do_try_to_free_pages+0xf31/0x1500 mm/vmscan.c:6770
>   Call Trace:
>    try_to_free_pages+0x2a0/0x740
>    __alloc_frozen_pages_noprof+0x1057/0x31e0
>    alloc_pages_exact_nid_noprof+0x32/0xe0
>    __dma_direct_alloc_pages.isra.0+0x34e/0x510
>    dma_alloc_attrs+0x1b9/0x3e0
>    comedi_isadma_alloc+0x331/0x620
>    pcl816_attach+0x909/0xb30
>
> When buffer_heads_over_limit is set, shrink_zones() adds __GFP_HIGHMEM
> to sc->gfp_mask and recomputes sc->reclaim_idx with gfp_zone(). This
> is for 32-bit HIGHMEM systems, where highmem page cache can pin
> buffer_heads in lowmem. But direct reclaim keeps the zone bits of the
> allocation, and __GFP_HIGHMEM cannot be combined with __GFP_DMA or
> __GFP_DMA32. Both combinations are in GFP_ZONE_BAD. So on
> CONFIG_DEBUG_VM kernels, any GFP_DMA or GFP_DMA32 allocation that
> enters direct reclaim while the flag is set hits the VM_BUG_ON(). Here
> the caller is comedi_isadma_alloc(), which sets a 24-bit DMA mask, so
> dma-direct allocates with GFP_DMA. The mask passed to the page
> allocator is valid: prepare_alloc_pages() and try_to_free_pages() pass
> it to gfp_zone() earlier without a problem.
>
> Without CONFIG_DEBUG_VM there is no crash, but gfp_zone() returns zone
> 0 for a bad combination, which is ZONE_DMA on x86_64 and arm64. So
> while buffer_heads_over_limit is set, direct reclaim for GFP_DMA32
> requests skips ZONE_DMA32 and only scans ZONE_DMA. The allocator skips
> the OOM killer for such requests, so they rely on kswapd and may fail.
>
> Skip the promotion when the request has __GFP_DMA or __GFP_DMA32. Such
> requests cannot use highmem anyway. Other lowmem requests are still
> promoted. kswapd is not affected, because balance_pgdat() raises
> reclaim_idx directly.
>
> The bug dates back to v3.4. Commit 6b4f7799c6a5 ("mm: vmscan: invoke
> slab shrinkers from shrink_zone()") hid it in v3.19, and
> commit 7bf52fb891b6 ("mm: vmscan: reclaim highmem zone if buffer_heads
> is over limit") brought it back in v4.6. All maintained stable trees
> have it.
>
> Tested in a VM on next-20261221 (x86_64, ZONE_DMA and ZONE_DMA32). A
> test module filled ZONE_DMA (or ZONE_DMA32), set buffer_heads_over_limit
> to 1, and called dma_alloc_coherent() for 4 pages on a platform device
> with a 24-bit (or 32-bit) mask:
>
>  - CONFIG_DEBUG_VM=3Dy: without this patch both cases hit the same BUG,
>    with zone index 0x3 (DMA) or 0x6 (DMA32). With it, neither does.
>
>  - CONFIG_DEBUG_VM=3Dn, 32-bit mask, 1.3 GB of inactive file cache in
>    ZONE_DMA32: without this patch direct reclaim ran with
>    reclaim_idx=3D0 and scanned no LRU pages. With it, reclaim_idx was 1
>    and 82 pages were scanned.
>
> The module set the flag directly instead of creating buffer_heads, and
> comedi was not used.
>
> Reported-by: syzbot+ec89757901b5d5e98965@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/all/6b2aaf04.730ae3bf.1c51ce.0029.GAE@goo=
gle.com/
> Fixes: cc715d99e529 ("mm: vmscan: forcibly scan highmem if there are too =
many buffer_heads pinning highmem")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
> ---
>  mm/vmscan.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index bd966d911f04..9db6f2fb93fd 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -7112,10 +7112,14 @@ static void shrink_zones(struct zonelist *zonelis=
t, struct scan_control *sc)
>         /*
>          * If the number of buffer_heads in the machine exceeds the maxim=
um
>          * allowed level, force direct reclaim to scan the highmem zone a=
s
> -        * highmem pages could be pinning lowmem pages storing buffer_hea=
ds
> +        * highmem pages could be pinning lowmem pages storing buffer_hea=
ds.
> +        * Leave requests for ZONE_DMA or ZONE_DMA32 alone: they cannot u=
se
> +        * highmem, and __GFP_HIGHMEM combined with __GFP_DMA or __GFP_DM=
A32
> +        * is not a valid zone modifier combination for gfp_zone().
>          */
>         orig_mask =3D sc->gfp_mask;
> -       if (buffer_heads_over_limit) {
> +       if (buffer_heads_over_limit &&
> +           !(sc->gfp_mask & (__GFP_DMA | __GFP_DMA32))) {
>                 sc->gfp_mask |=3D __GFP_HIGHMEM;
>                 sc->reclaim_idx =3D gfp_zone(sc->gfp_mask);
>         }


Hi Shakeel,

The intention of the original commit is to reclaim page cache in
highmem to free buffer heads in lowmem, right?

I'm wondering whether we should preserve that behavior, rather
than skipping the promotion.

How about the following?

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 300d822c407f..2edbb304e330 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -6921,6 +6921,7 @@ static void shrink_zones(struct zonelist
*zonelist, struct scan_control *sc)
         */
        orig_mask =3D sc->gfp_mask;
        if (buffer_heads_over_limit) {
+               sc->gfp_mask &=3D ~(__GFP_DMA32 | __GFP_DMA);
                sc->gfp_mask |=3D __GFP_HIGHMEM;
                sc->reclaim_idx =3D gfp_zone(sc->gfp_mask);
        }

Thanks,
Barry

