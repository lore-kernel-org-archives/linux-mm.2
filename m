Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91891606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 06:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=AUO111pF
Received: by kanga.kvack.org (Postfix)
	id 836BC6B0603; Wed,  2 Dec 2026 01:08:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E7DD6B0605; Wed,  2 Dec 2026 01:08:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6FDE36B0606; Wed,  2 Dec 2026 01:08:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3EE5D6B0603
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:08:54 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 85DC0A01DC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:08:52 +0000 (UTC)
X-FDA: 85498014504.30.E761B93
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	by imf10.hostedemail.com (Postfix) with ESMTP id 2E369C0012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:08:47 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=AUO111pF;
	spf=pass (imf10.hostedemail.com: domain of shijing.wuqi@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=shijing.wuqi@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796191730;
	b=F0dlQhs5SCh4BDmp9vv0DhaVaN58LHngAFu9dFVdRnh18MbHzeOx60ATfFtuuI5MSvYi1B
	UOrWqm5wjDEyePP/q90NPTR/TneGFv3q2sGv9VZLzR+lho/D4eXW561JD1vc8dszgDvtAb
	0Y3NxB26LcgDXo9k3NRq2+XLOtXzsDo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796191730;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZZOkEZDKPvUnnQHedX7RsvvkzHIop/AMzSXL0ME7f/0=;
	b=L+5Niuicf6Ytbb3hYc0RLZ3nWmhWYatoBp2TvxcP2qTvs0geO12CN6xWPJ5cfUky0Ll+YC
	7lnigCD5vNEKd8GXFea+ihA/6hi2TPdaaZA2thnNvbeEjk/olxdDXmBlmajHIhWL1m9kNn
	aSMmDKjm01z6XZTlgy25CSLi3P00NZA=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=AUO111pF;
	spf=pass (imf10.hostedemail.com: domain of shijing.wuqi@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=shijing.wuqi@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796191725; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ZZOkEZDKPvUnnQHedX7RsvvkzHIop/AMzSXL0ME7f/0=;
	b=AUO111pFZhYJe0AElAG+Bb2saJ5eu3547VUF4GCFE24mMMnQkLC4zCtfRKq1q/UeYdt0pXZn0+wnQd2m0YpxDjRpt3WqsTTLRvjggejtg91apdQhSukjD137qUwPXgtrmPEOe+rnf6SI7+PrpMrSs/RyFlFeB36kHlMxCJJ9aIs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045133197;MF=shijing.wuqi@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XG7Kxdt_1796191705;
Received: from localhost.localdomain(mailfrom:shijing.wuqi@linux.alibaba.com fp:SMTPD_---0XG7Kxdt_1796191705 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 14:08:44 +0800
From: Qi Wu <shijing.wuqi@linux.alibaba.com>
To: Harry Yoo <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Mel Gorman <mgorman@techsingularity.net>,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm: page_alloc: do not capture HIGHATOMIC pages
Date: Wed,  2 Dec 2026 14:08:22 +0800
Message-ID: <20261202060822.6767-1-shijing.wuqi@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <aw2YvsxiydxuBY4B@thinkstation>
References: <20261129142350.123923-1-shijing.wuqi@linux.alibaba.com> <aw2YvsxiydxuBY4B@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 2E369C0012
X-Rspam-User:
X-Stat-Signature: tzeib7mpwxyjooxk7w7fxkojc51cmuyw
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796191727-63851
X-HE-Meta: U2FsdGVkX18a6fh7rCv6+G2wEvzF1Jp1kKHXX71Mqnlv+yST0xIx3e0KR2FuHXNima+4C12onsgi4EyovmCubKcN1sEAgXWnLVvRVXtMKUBJmm8HxBzn54lKHz+txMYxDyxWAkJWApAaf+LKvkYJjLcfioURPVKSu+Kapu0a82ZPp7H6iPmdCgknUWDLuA+oiwWDI+RpW2c/EUFiohZOgwoS2bRX4A2WiVsiUkxoSL1mkr81QoqbbGk4YpVvKqJcMYiPw5qopMw4wqGgu1Iv4YkfxRGawKrGrntmA89jGm0BPHYlEYcAqIih4mGmfqN4IV4zR1sdp2W/qGGrPsaHP82Vd7gVWf9swIJeeeON2vvldMfcEmXUO/dMuUc2P84VGXUqaeYdNvSl/od+DFXg1ZuLFwjMa1lAcB9YKaLhtjzfGw5fZgypxbcsmbU+65BzrEJ4Qu9gXTP3DlIPJ2xduY4dCuHJ758KNrDFE0GOgatcXy1V4RbxTVHtETV6HNTh/oNOzu19W42o1HjhQCQLzvV2LBDj8jaN5EtbNEC/Q2IXtl3xyfhD1T3LQOB3Mu54S4cMeqAYcaZSy/UQpKn1Z+thpt2e5PYmQ7J1+Ev3l3+1uot3QgtZcQAMihgI6xle/k5SA5uuZqrHOFoGBf23T1woz5tt6cLcaBSQ7JXcXV6l9mdeZyYo5xXE0Wa2P7p+sokXWnaaqwU+klyKHB2bELKlJ/B/6VmPNfe4tWET4+zG7Fr7YvBIdKfBWmXSW17pgODNCAdQQc0bnUnbkm6uEQX2R35gRh7phYEoxqAZojnTFpRvHcEDt57Gztvb7D5K3mDKvSDOs9bsToJ4iOLA6pE+sxLy6DGfpm7gPP7VA0lnb3Pz3PdrY+qgI8hBe8vses2nYkLk4obWN7RIziu8oAqLDh4mYSbekQljj3iiqKgrquwQaCwLbzcQ0dNF1G09arO5Q2uHQH1JMrMNXi6
 8MpWj2Kk
 Gcv80Ywntd2wR/XXLTA3BDPzjUXZ/AxNNlRrX9RKAfGRzK6Duz2xTUfaz/IBXuhccOwW+vRujNNx7I6hZzaN+7B+3Bmflci8wxRTY45z3Wou0OnJCV/3dcqHQjOdQsZuXBesdL0c/DFmBJrgMmgx8VB6sHx2WCvAsw5V0M0JZbxwOEXmVCK93guAMJ0mPAB577GzkhGhNtl7yRXfl0D4DkkMCGVda29/Ykpm6HsiVRAJew50N5lOifeiktkztCVPhGoNWhoaVhpnsaMHpzFkMUnhs5awOntucrE2Z87RlYlFjo9MOZ5NNZR4tO6qlZooZ3OrbPM1O8i6FVY2ULuHhBXYIamvHM3t+njXyIiZEprtW2/YPix11OJ5SQH1HrOJoMNTUVrt+RtSKOVDJnl2JQXLebAZijKd88bnnbr69ZWYi9OKcqr4h9GMR8LDdzXD2/DhjPSIK/Ta5XO0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Harry,

On Mon, Nov 30, 2026 at 03:56:39PM +0000, Harry Yoo wrote:
> The idea of this patch makes sense to me, but would you please at least
> try to reproduce the problem before claiming it _fixes_ the problem :)
> ... especially when backporting a patch to -stable.

Fair point. I reproduced it on the official linux-7.3.y stable tree, which
carries defrag_mode natively and the order-0 promotion (7e8756d7ad22)
backported, but not this fix.

Test kernel
-----------
Official linux-7.3.y stable (7.3.7), unpatched, booted with mem=32G.
compaction_capture() there still has no MIGRATE_HIGHATOMIC filter.

Reproducer
----------
A deterministic module-assisted reproducer. The trigger is constructed,
but every step goes through the normal allocator paths:

  - Page Alloc Hogger (Juan Yescas, RFC v2) holds UNMOVABLE order-0 pages
    via debugfs until the UNMOVABLE freelists are empty. It allocates
    with gfp=0 (no reclaim), so it only takes free pages and cannot OOM
    the system.
  - A small driver pinned to CPU0 keeps allocating and holding order-0
    GFP_KERNEL (UNMOVABLE) pages. With UNMOVABLE empty and defrag_mode=1,
    each allocation takes the slowpath: reclaim frees movable/reclaimable
    pages that ALLOC_NOFRAGMENT cannot use, so it enters direct compaction
    promoted to pageblock_order and arms capture_control with order=0.
  - A helper module fires a hrtimer pinned to CPU0 in hardirq context.
    Each callback does alloc_pages(GFP_ATOMIC|__GFP_HIGH, 4) -- order>3
    bypasses PCP, so it reaches rmqueue_buddy() and creates a HIGHATOMIC
    reserve -- then split_page() and frees the pages as order-0. When
    this interrupts the driver inside compaction, the HIGHATOMIC order-0
    free is captured by the driver's capture_control.

Detection
---------
I enabled the mm_page_alloc_extfrag tracepoint with the filter
"fallback_migratetype == 3" (MIGRATE_HIGHATOMIC). The regular fallback
arrays never contain MIGRATE_HIGHATOMIC:

  [MIGRATE_UNMOVABLE]   = { MIGRATE_RECLAIMABLE, MIGRATE_MOVABLE   },
  [MIGRATE_MOVABLE]     = { MIGRATE_RECLAIMABLE, MIGRATE_UNMOVABLE },
  [MIGRATE_RECLAIMABLE] = { MIGRATE_UNMOVABLE,   MIGRATE_MOVABLE   },

so such an event can only be emitted by compaction_capture(), where the
tracepoint fires immediately before "capc->page = page". Each event is
therefore an actual capture of a HIGHATOMIC page, not a regular fallback.

Result
------
Without the fix (unpatched stable 7.3.7) the reproducer captures HIGHATOMIC
pages, all with the identical signature alloc_order=0, alloc_migratetype=0
(UNMOVABLE), fallback_migratetype=3 (HIGHATOMIC), captured by the driver
task on CPU0, e.g.:

  ha_driver-6747 [000] mm_page_alloc_extfrag: pfn=0x209710 alloc_order=0
    fallback_order=0 pageblock_order=9 alloc_migratetype=0
    fallback_migratetype=3 fragmenting=1

This is exactly the path widened by 7e8756d7ad22: an order-0 non-movable
request capturing an order-0 HIGHATOMIC page.

A/B on the same tree with the identical reproducer (300s each):

                     HIGHATOMIC   other-type   compact_stall   OOM
                     captures     captures     delta
  without the fix    18           -            +282            1
  with the fix       0            2293         +28             0

The 2293 other-type captures with the fix (2252 RECLAIMABLE + 41 MOVABLE)
show the capture path stays active, so the zero is the filter working, not
the path going quiet. No regression: allocations still succeed, no OOM.

Caveats
-------
The trigger is constructed with a module, so the hit rate says nothing
about the natural frequency on a production system.

Thanks,
Qi Wu

