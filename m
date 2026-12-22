Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F1FF606A33A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 20:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FNAuL0dY
Received: by kanga.kvack.org (Postfix)
	id 16A386B00EF; Tue, 22 Dec 2026 15:46:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 11B3B6B05B0; Tue, 22 Dec 2026 15:46:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00C076B05B2; Tue, 22 Dec 2026 15:46:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C55666B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:46:27 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2BEBF80465
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:46:27 +0000 (UTC)
X-FDA: 85572802014.13.C0FD6CB
Received: from mta1.migadu.com (out-233.mta1.migadu.com [95.215.58.233])
	by imf30.hostedemail.com (Postfix) with ESMTP id 2C83D80011
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:46:24 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FNAuL0dY;
	spf=pass (imf30.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.233 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797972385;
	b=mif8bZNOQDjlZQEvHyj3HnqEza4fg6VJ+0RBkf+IirEdd5WIZ0pat6oHw1Aylr6b5vsUA/
	oVWx07p3iAsrMAzp1wSk4pyj8maxwY6qGPNaTcMQ/sWz9uKe3ehsgdUFd3uq66x+uKqhAa
	VbBO/yU7aUrCLmwzRSR8c99+YMif3LU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797972385;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=sYBd8tASAdZKUp/+8192fo0MAb8Fze9QasH2A4jWIO8=;
	b=2/HPjrk7sG5bDN+RhQEHWnFsqrJX1hq1kRbkf3FLra+MbArCRJbR/owzEtxIvX4ktWgsKH
	lHFBZmCbXY0iK0h3ZWmbgmFX6K5vFpjbRrD67NB/sZFlj8CDjTMRt1vT1TmLu43Bg4+ef0
	51P/PHLoJUIPTomDOpq/ZAS/wrlklpw=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FNAuL0dY;
	spf=pass (imf30.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.233 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=P0Jv63BcJJhf/Cy8srknQwX9epcb1YDwgtFPcG2h2N0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797972383; v=1; x=1798577183;
 b=FNAuL0dYpi8JkNg/RARn9SdfU2WJGxBJCdSndSJ40eImXhSorvzs68ybI4crdgxLL0gidsKc
 LpF1hSlGJHdbJcOTkO1Y7nOut8sRhcFugzRoEPWj+lAeJ8gL6lqufrEYZ3YwNhCgxpmIwpa5gbd
 G4yvtA3BFufmMK7IN4qlNvSw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0102d67b1f525212;
	Tue, 22 Dec 2026 20:46:23 +0000
X-Mizu-Trace-ID: 0102d67b1f525212
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Jan Kara <jack@suse.cz>,
	Pedro Falcato <pfalcato@suse.de>,
	Meta kernel team <kernel-team@meta.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	syzbot+ec89757901b5d5e98965@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH] mm/vmscan: skip buffer_heads highmem promotion for DMA/DMA32 requests
Date: Tue, 22 Dec 2026 12:46:12 -0800
Message-ID: <20261222204612.2401034-1-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: w687dbk3z7me5yzamfkoo3ipkbu8qsou
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2C83D80011
X-Rspamd-Server: rspam01
X-HE-Tag: 1797972384-739301
X-HE-Meta: U2FsdGVkX1+5BenYG1SUR9sCxqo3SKIot2nWWlesneQAfEXfdFc4UlUCR+TWgmb4i47vypB38b8QuO28PHz2YxKN1R30heTRICQzJJQ3z4gB4zYUmn9BkH8O4QuDbKvYuEDpUzczdMLkDUTI/8dw42XiYY0ZOEegHCFlrgyY++vZA91kBiD5eotuGBSxy47m3LCu2ZmAP9hYjo2WleGdO7baNv1dHn4WLc1hTYClGfzQJqo2N+KB0vsBE3W+mRHKjmBm1x4rQZ0rZg0MoFPUHjTpq+PhraJlBM0HI88PKNVyJZR8Kopw9laNscB9M6Yxw+5PyCWClHpKcBRifdZZPwlenAK3bjy93ogRa+ZKz5b5k/3nj4+3ww3y3NDYkzLrp0Y9fpdD8bMPaTIkO39ZyOOaJBkJ2CUYkx3EUkqsrx2tvV3+fi98FmNjvce5Syg7QP1flWJTiQnPij24jJgGPUySkYc1GTI6j6o3DnVqbohgMon6lU42yP3g0xD5+twUuqTwi3bTimPJJe5tXg9cyPXdTqQD6WKBeDS/i4An+3IZ8HJu8MvI+6FSFKbO66teFy7BA6qM20Y5BNyT8TP6MRejahvHYwodbgxDcuV3sk/ZeZfU9oaIYcThhMJ070nI381ZEPd5yqzHU9V9MyIPkprvPrHgWHDtvsBZi2dlfEUq12dCQkP3mxSr8xBGLH9JGtjxW9jI9a4jPl3J34PQz5W307W4kc6rH392FzmpVq1bTmBRK9ZJ3dGdgcCUC+Mt4REg0IFMU1XvVI8YrC3TJjYQPx/xN1VgI+XykJgeItp5sQK2tC8I9ZVyyGeI3o6+88jrSPeORV5fH1DzQB+LDAdDirs887jder3rj1+83c7s2DiAdxo+fsOWm3AHIiLgxmtfYJfAX7AvcwLpHNPvfO5Rucy0tYkyCZ+lRGERXKE6XwUfs2xwAwQYXOFaUcXITXMZ1pkyb60vxO+xJ+1
 WUSPyIeF
 8nX19OEoisJkaRO+rq7bz1C3QjhXDaeaGONRB4hQSj5EIP+ASYsjvsdx3Hos1lmYoXo60j/XW1NiX3rJ8f49mKYntRCYq9/+nDuUEHxF3jAT1q61IhbtB/vX19HWnJ4NA1t9QESgrjtewjOeBGfMKdSYzcYiVyaICbbYWWbNT9qdflDVikinejIYJyQ+JBBlTZVswR+fyGJHtAiFckZVBuVAFdikRE41woRVgDyEa2uC4tbNjjG/MC53ZMfUJZ1iZvpnZQm57qGB332fgTOI9YtmQ0Ov1Q+0M5w4JRJ+82dMHWOPBvzFJM2WEygMin6TNYja0B7beeNbsRpvjnui5Q1Gx3Y6Dp8lNEc9nl9XynJiBVAOLZnnGRxVeL3sCWCjwrxUcF1/648RiYdSyg1cPS71yM3a+Dyz+Fk66w2ujTLDRPhlX8OkslNx1rmS4s6u3yHyfIOYcCna5+K1nfIlbo2VG3/2Ci/RxOBdtSWrBObhNhkF2/BKfiJf3/UzTV7Z/xKd0CCAxIVxFQz8Ye7yPgJ0T3KfpqSkrI/U77koYuVTpIQ/2LB2qIhgd/I51RktuuN8mi4PTRj86BqCMmkKO+OB1Mp9ou6NVYxUzmuYJrEY1W9TCfNGBG3kgcqXkhSvldYGXs9f8b8ZhpWI+US0mP0F3tLcv/234Z8PgbqiPlIAZFXmFvwNAA+9QfHwTWtlXBgBiBSxtv3BCRPhwASZ9M8g+ww==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

syzbot reported a VM_BUG_ON() in gfp_zone(), called from shrink_zones():

  kernel BUG at ./include/linux/gfp.h:137!
  RIP: 0010:shrink_zones mm/vmscan.c:6665 [inline]
  RIP: 0010:do_try_to_free_pages+0xf31/0x1500 mm/vmscan.c:6770
  Call Trace:
   try_to_free_pages+0x2a0/0x740
   __alloc_frozen_pages_noprof+0x1057/0x31e0
   alloc_pages_exact_nid_noprof+0x32/0xe0
   __dma_direct_alloc_pages.isra.0+0x34e/0x510
   dma_alloc_attrs+0x1b9/0x3e0
   comedi_isadma_alloc+0x331/0x620
   pcl816_attach+0x909/0xb30

When buffer_heads_over_limit is set, shrink_zones() adds __GFP_HIGHMEM
to sc->gfp_mask and recomputes sc->reclaim_idx with gfp_zone(). This
is for 32-bit HIGHMEM systems, where highmem page cache can pin
buffer_heads in lowmem. But direct reclaim keeps the zone bits of the
allocation, and __GFP_HIGHMEM cannot be combined with __GFP_DMA or
__GFP_DMA32. Both combinations are in GFP_ZONE_BAD. So on
CONFIG_DEBUG_VM kernels, any GFP_DMA or GFP_DMA32 allocation that
enters direct reclaim while the flag is set hits the VM_BUG_ON(). Here
the caller is comedi_isadma_alloc(), which sets a 24-bit DMA mask, so
dma-direct allocates with GFP_DMA. The mask passed to the page
allocator is valid: prepare_alloc_pages() and try_to_free_pages() pass
it to gfp_zone() earlier without a problem.

Without CONFIG_DEBUG_VM there is no crash, but gfp_zone() returns zone
0 for a bad combination, which is ZONE_DMA on x86_64 and arm64. So
while buffer_heads_over_limit is set, direct reclaim for GFP_DMA32
requests skips ZONE_DMA32 and only scans ZONE_DMA. The allocator skips
the OOM killer for such requests, so they rely on kswapd and may fail.

Skip the promotion when the request has __GFP_DMA or __GFP_DMA32. Such
requests cannot use highmem anyway. Other lowmem requests are still
promoted. kswapd is not affected, because balance_pgdat() raises
reclaim_idx directly.

The bug dates back to v3.4. Commit 6b4f7799c6a5 ("mm: vmscan: invoke
slab shrinkers from shrink_zone()") hid it in v3.19, and
commit 7bf52fb891b6 ("mm: vmscan: reclaim highmem zone if buffer_heads
is over limit") brought it back in v4.6. All maintained stable trees
have it.

Tested in a VM on next-20261221 (x86_64, ZONE_DMA and ZONE_DMA32). A
test module filled ZONE_DMA (or ZONE_DMA32), set buffer_heads_over_limit
to 1, and called dma_alloc_coherent() for 4 pages on a platform device
with a 24-bit (or 32-bit) mask:

 - CONFIG_DEBUG_VM=y: without this patch both cases hit the same BUG,
   with zone index 0x3 (DMA) or 0x6 (DMA32). With it, neither does.

 - CONFIG_DEBUG_VM=n, 32-bit mask, 1.3 GB of inactive file cache in
   ZONE_DMA32: without this patch direct reclaim ran with
   reclaim_idx=0 and scanned no LRU pages. With it, reclaim_idx was 1
   and 82 pages were scanned.

The module set the flag directly instead of creating buffer_heads, and
comedi was not used.

Reported-by: syzbot+ec89757901b5d5e98965@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b2aaf04.730ae3bf.1c51ce.0029.GAE@google.com/
Fixes: cc715d99e529 ("mm: vmscan: forcibly scan highmem if there are too many buffer_heads pinning highmem")
Cc: stable@vger.kernel.org
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 mm/vmscan.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index bd966d911f04..9db6f2fb93fd 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -7112,10 +7112,14 @@ static void shrink_zones(struct zonelist *zonelist, struct scan_control *sc)
 	/*
 	 * If the number of buffer_heads in the machine exceeds the maximum
 	 * allowed level, force direct reclaim to scan the highmem zone as
-	 * highmem pages could be pinning lowmem pages storing buffer_heads
+	 * highmem pages could be pinning lowmem pages storing buffer_heads.
+	 * Leave requests for ZONE_DMA or ZONE_DMA32 alone: they cannot use
+	 * highmem, and __GFP_HIGHMEM combined with __GFP_DMA or __GFP_DMA32
+	 * is not a valid zone modifier combination for gfp_zone().
 	 */
 	orig_mask = sc->gfp_mask;
-	if (buffer_heads_over_limit) {
+	if (buffer_heads_over_limit &&
+	    !(sc->gfp_mask & (__GFP_DMA | __GFP_DMA32))) {
 		sc->gfp_mask |= __GFP_HIGHMEM;
 		sc->reclaim_idx = gfp_zone(sc->gfp_mask);
 	}
-- 
2.53.1-Meta


