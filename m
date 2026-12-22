Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88C38606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 22:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LwQuTkMu
Received: by kanga.kvack.org (Postfix)
	id 86A726B00EF; Tue, 22 Dec 2026 17:45:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 81B1D6B05B0; Tue, 22 Dec 2026 17:45:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 731E66B05B2; Tue, 22 Dec 2026 17:45:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4C15A6B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:45:54 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3FE1F41801
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:45:52 +0000 (UTC)
X-FDA: 85573102944.28.4EDD3FF
Received: from mta0.migadu.com (out-13.mta0.migadu.com [91.218.175.13])
	by imf01.hostedemail.com (Postfix) with ESMTP id E086440008
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:45:49 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LwQuTkMu;
	spf=pass (imf01.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.13 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797979550;
	b=nhTXJP+o3YvVpTFBR4d30AiMsbrhPqQHk6a6/i9LVLaKauvUrp/k5l6NLUPeeQpEMyODzR
	uZVbO9d17FfObSYEslQXEM3tQhjXlKIrirbt4QVFJbr7aDdDW8qFFCKRhu1+i8y/ONht9w
	vqSHc1ujUr1WvDBQboL++HsG5yt4vkY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797979550;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ALMANNXvrrszYoJkFq/ZL1XzfBKzkcGNcicnTTr+eSw=;
	b=r7PkK0lN58Mqy86oNAlUo0HqMexqIkBh7RUiDlxZhZhEwnt/vZkJ8hD/kf8bUD3DhVjwLP
	Xp1ptHHDsyj14s3yuDrBDLZMWYjYk2Kc/eXwfNyiS0lb5mHXsyUMmg+egcFYchR+5gK4Lf
	VGr9lRV+HpQiKezvtZMK7tbsXTPq140=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LwQuTkMu;
	spf=pass (imf01.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.13 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=s9PDJbPF+5vxM6nKmDAR3KCYOyaggprtM6YPxapHtNM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797979548; v=1; x=1798584348;
 b=LwQuTkMu9Ab77mf7Kl99hYwN7Upc0SbJ4ozOZSTzjWXxt6stcZ7V/dExmM7cobsPy0appbeb
 ZdDSvxUdzoMilsUonHpEtCC0nDStsFtSpqjeGnhYcjtk6WgcGaUbv+UKr7vMGN69jyvrzMWgeCC
 plrQ15d0hnSzm/DT+VPjbvrI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 29aa1532de5f653e;
	Tue, 22 Dec 2026 22:45:39 +0000
X-Mizu-Trace-ID: 29aa1532de5f653e
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 14:45:34 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Mel Gorman <mgorman@suse.de>, 
	Jan Kara <jack@suse.cz>, Pedro Falcato <pfalcato@suse.de>, 
	Meta kernel team <kernel-team@meta.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	syzbot+ec89757901b5d5e98965@syzkaller.appspotmail.com, stable@vger.kernel.org
Subject: Re: [PATCH] mm/vmscan: skip buffer_heads highmem promotion for
 DMA/DMA32 requests
Message-ID: <ayr9LwPl7UTWHBwa@linux.dev>
References: <20261222204612.2401034-1-shakeel.butt@linux.dev>
 <CAGsJ_4xppTVmxUo-0CsAO+1CsP_drhsNWCS9CA+AiaFcwBDA8g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4xppTVmxUo-0CsAO+1CsP_drhsNWCS9CA+AiaFcwBDA8g@mail.gmail.com>
X-Stat-Signature: f38exfw8imnmkhag5k5wi7xok9nuax5o
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E086440008
X-Rspamd-Server: rspam01
X-HE-Tag: 1797979549-895747
X-HE-Meta: U2FsdGVkX180vzgzsia2QPiFvOP9G5xMMdFcy2XdrfXr+j7WRLcixRcjU7ZYX5q1P1Vrzhy8ZxwTtEgcM5LNCz96AY3dpPPsMoie15vPh36PT3DMfi77qtVsy7dTYzMeAe0UH6Gk+EypvOhPa1MVxSgAx+WnF/lx0BLmvZ5p3vo6913VWODn7bzvCOiDacE0hqrhWHZ3GPP98qC+R4pWSF7zUDOHdaOkcoVE4T2v0un7PlE+Yd/Neup7HEkYpWT5a/RZQbY6k3ImH7nBAIoUCnlhoYS7Jv0eWXhqdvcwJK0jl0jjjK79pUkIDR2pP2mCJldUfO/0uCmDfNkPSPXBFvZrtCsKaGFOlq3Gi6bwgmg/TFSka6UZYSVoAcN/ive2B7EordSA0wwcOmpMsKte5BOAnVvKBsABO0vy+zbH4FebXHVCu+z8lUzoRMFm7rzGKF42vZ59eFxz6fv8goNn7+RwzU9ClwTb42PsHpoTlUpegsCmVj6S9r3UvoMIb0JrPxMFJ3SPej3OoGyY0LeFziA/xG/6DrGE0uzNayrtRTrqqdvCij6qx6Os+IK8tjt+gbcCX7z4BcIUTUPdkv+jfxlC/AMR4cEhiBN7XXT/m2GIgifDrzQMG93SVausDc9paWcwwZgyiSBazr/DmP+bd5r96ny70P2bs/4YfP8AxAMUOx6hIo8hFa1IEAO4NR9P3+h3XLouN0jNuFIbf1jBRCsWOMl4i1W4Fts709unBA73i6QeqgevYq5hKOfLlJuYzzemxcE8e+cA5PIYoBDU0cACclSwKUM5RL/i7WoXq6rbEgOSS4uxZLTxMN0+DeBow9wHz/hfIUwYYpSLLvgpWqBOVTeJHtelevQIbKWX1Q8qQF7uArlAhKSFQn9Fw0Rj+y1GONEe3T/ebc+mYP//GNfCIxSld4xOcLDxK0hriJN7AH5FkDY2bpEs/LO7L8mx7eXYoXQy+PRHkelGza9
 e9dfsD2Q
 pxdAnkEtE9hW5YtM/p6apnQ7tyfpfamVdeGEGbvU142k9iERUevTaRLIjo9PhvRsf7sHJ/oIKLquE8q908n1GUutQoXZPkTgSGmWsfTpmuKnErWx1z9mu9UXFRcum/RhLigDRzE87yOVbuW5iA+PcMowNa5BhzvxvGtMnI3SBU/ipuE5SstWMKknHmN3nvmMPR5DITS5ZcHskvJO5CGkiaZ5CjWuoNlqItQvcQl7+UbhHbnwLbvbVUh3+BKFzRbX76BOzg13hmptW+Ce6AWXNXMkkgnrg6ADc+Zh6CaVviwtzT+w/qs4asvjMNtFgukacN4L0Z++EekI4p5FMGSGS7UNC+f7gLE2N8hWbbCZKFUX07owSg0iR9rouwCRASxfQX+fZCNqHP1oCoGb6tFrboe/J2F8XdlSx4wgKqvBvwCboYSLgEMhmFCKKlhWPXnbOdRtocL25gr+RFBlRReSDLVr43w8zzy85HkefJdqmT0TbzQiZSTnFUzev1irJRpFUMzOzYZFb5ufXaN6Nm083vnnh/XmwYZ3EZXQeJVoIyt47P3+PFBCj4rtJ7qWXlZ9se97BImBn1GE8RagDqQIHvawd3hyx6XrGFTl8Qkpeki5mevjJL/sDey0OLdKxUuVtu/HwDxJKxyAWamhsRqYdhd7aqzgDwrIfEpReRqiY574EscItRGCUYmvJzW1EvsQvGw9k4aKA34fj8g1BLF9rE83sDfivQmnpDTBxRO5cZ+5SWATCbOIDRLDSkkJ+nvDajmsW4lVYj+tArp2IVTN/IZZQ0EBbqLqt74pRcWSq0CuQ4eQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 06:08:34AM +0800, Barry Song wrote:
> On Wed, Dec 23, 2026 at 4:49 AM Shakeel Butt <shakeel.butt@linux.dev> wrote:
> >
> > syzbot reported a VM_BUG_ON() in gfp_zone(), called from shrink_zones():
> >
> >   kernel BUG at ./include/linux/gfp.h:137!
> >   RIP: 0010:shrink_zones mm/vmscan.c:6665 [inline]
> >   RIP: 0010:do_try_to_free_pages+0xf31/0x1500 mm/vmscan.c:6770
> >   Call Trace:
> >    try_to_free_pages+0x2a0/0x740
> >    __alloc_frozen_pages_noprof+0x1057/0x31e0
> >    alloc_pages_exact_nid_noprof+0x32/0xe0
> >    __dma_direct_alloc_pages.isra.0+0x34e/0x510
> >    dma_alloc_attrs+0x1b9/0x3e0
> >    comedi_isadma_alloc+0x331/0x620
> >    pcl816_attach+0x909/0xb30
> >
> > When buffer_heads_over_limit is set, shrink_zones() adds __GFP_HIGHMEM
> > to sc->gfp_mask and recomputes sc->reclaim_idx with gfp_zone(). This
> > is for 32-bit HIGHMEM systems, where highmem page cache can pin
> > buffer_heads in lowmem. But direct reclaim keeps the zone bits of the
> > allocation, and __GFP_HIGHMEM cannot be combined with __GFP_DMA or
> > __GFP_DMA32. Both combinations are in GFP_ZONE_BAD. So on
> > CONFIG_DEBUG_VM kernels, any GFP_DMA or GFP_DMA32 allocation that
> > enters direct reclaim while the flag is set hits the VM_BUG_ON(). Here
> > the caller is comedi_isadma_alloc(), which sets a 24-bit DMA mask, so
> > dma-direct allocates with GFP_DMA. The mask passed to the page
> > allocator is valid: prepare_alloc_pages() and try_to_free_pages() pass
> > it to gfp_zone() earlier without a problem.
> >
> > Without CONFIG_DEBUG_VM there is no crash, but gfp_zone() returns zone
> > 0 for a bad combination, which is ZONE_DMA on x86_64 and arm64. So
> > while buffer_heads_over_limit is set, direct reclaim for GFP_DMA32
> > requests skips ZONE_DMA32 and only scans ZONE_DMA. The allocator skips
> > the OOM killer for such requests, so they rely on kswapd and may fail.
> >
> > Skip the promotion when the request has __GFP_DMA or __GFP_DMA32. Such
> > requests cannot use highmem anyway. Other lowmem requests are still
> > promoted. kswapd is not affected, because balance_pgdat() raises
> > reclaim_idx directly.
> >
> > The bug dates back to v3.4. Commit 6b4f7799c6a5 ("mm: vmscan: invoke
> > slab shrinkers from shrink_zone()") hid it in v3.19, and
> > commit 7bf52fb891b6 ("mm: vmscan: reclaim highmem zone if buffer_heads
> > is over limit") brought it back in v4.6. All maintained stable trees
> > have it.
> >
> > Tested in a VM on next-20261221 (x86_64, ZONE_DMA and ZONE_DMA32). A
> > test module filled ZONE_DMA (or ZONE_DMA32), set buffer_heads_over_limit
> > to 1, and called dma_alloc_coherent() for 4 pages on a platform device
> > with a 24-bit (or 32-bit) mask:
> >
> >  - CONFIG_DEBUG_VM=y: without this patch both cases hit the same BUG,
> >    with zone index 0x3 (DMA) or 0x6 (DMA32). With it, neither does.
> >
> >  - CONFIG_DEBUG_VM=n, 32-bit mask, 1.3 GB of inactive file cache in
> >    ZONE_DMA32: without this patch direct reclaim ran with
> >    reclaim_idx=0 and scanned no LRU pages. With it, reclaim_idx was 1
> >    and 82 pages were scanned.
> >
> > The module set the flag directly instead of creating buffer_heads, and
> > comedi was not used.
> >
> > Reported-by: syzbot+ec89757901b5d5e98965@syzkaller.appspotmail.com
> > Closes: https://lore.kernel.org/all/6b2aaf04.730ae3bf.1c51ce.0029.GAE@google.com/
> > Fixes: cc715d99e529 ("mm: vmscan: forcibly scan highmem if there are too many buffer_heads pinning highmem")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
> > ---
> >  mm/vmscan.c | 8 ++++++--
> >  1 file changed, 6 insertions(+), 2 deletions(-)
> >
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index bd966d911f04..9db6f2fb93fd 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -7112,10 +7112,14 @@ static void shrink_zones(struct zonelist *zonelist, struct scan_control *sc)
> >         /*
> >          * If the number of buffer_heads in the machine exceeds the maximum
> >          * allowed level, force direct reclaim to scan the highmem zone as
> > -        * highmem pages could be pinning lowmem pages storing buffer_heads
> > +        * highmem pages could be pinning lowmem pages storing buffer_heads.
> > +        * Leave requests for ZONE_DMA or ZONE_DMA32 alone: they cannot use
> > +        * highmem, and __GFP_HIGHMEM combined with __GFP_DMA or __GFP_DMA32
> > +        * is not a valid zone modifier combination for gfp_zone().
> >          */
> >         orig_mask = sc->gfp_mask;
> > -       if (buffer_heads_over_limit) {
> > +       if (buffer_heads_over_limit &&
> > +           !(sc->gfp_mask & (__GFP_DMA | __GFP_DMA32))) {
> >                 sc->gfp_mask |= __GFP_HIGHMEM;
> >                 sc->reclaim_idx = gfp_zone(sc->gfp_mask);
> >         }
> 
> 
> Hi Shakeel,
> 
> The intention of the original commit is to reclaim page cache in
> highmem to free buffer heads in lowmem, right?
> 
> I'm wondering whether we should preserve that behavior, rather
> than skipping the promotion.
> 
> How about the following?
> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 300d822c407f..2edbb304e330 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -6921,6 +6921,7 @@ static void shrink_zones(struct zonelist
> *zonelist, struct scan_control *sc)
>          */
>         orig_mask = sc->gfp_mask;
>         if (buffer_heads_over_limit) {
> +               sc->gfp_mask &= ~(__GFP_DMA32 | __GFP_DMA);
>                 sc->gfp_mask |= __GFP_HIGHMEM;
>                 sc->reclaim_idx = gfp_zone(sc->gfp_mask);
>         }

This is fine too. I know Jan & Pedro were discussing of removing
buffer_heads_over_limit altogether, so I will wait for them. Maybe they already
have something removing it, so then this patch will not be needed at all.

