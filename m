Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6E0D606A68D
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 05:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=d59Ld/tU
Received: by kanga.kvack.org (Postfix)
	id 358A86B05B0; Mon, 21 Dec 2026 00:32:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E1826B05B1; Mon, 21 Dec 2026 00:32:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D11D6B05B2; Mon, 21 Dec 2026 00:32:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E19146B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 00:32:34 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 47C50A132A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:32:34 +0000 (UTC)
X-FDA: 85566870228.17.614971C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 868D28000F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:32:32 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b="d59Ld/tU";
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797831152;
	b=e3S2XZ1a/tV6dIdHZ0nAbrHcRJ9Q+LeR6MbW9ORuO4lCQEKfLoTzE/J4C2V771bJmhUcCJ
	yzRvgzAwh5jiAUTOlqMxOtajusXUvoIKvdNbXnfftY/Ir1E8shPjf79ereqRsyvvnkx1Hj
	/z9wcOlIrZg0YnajQKVrsl7A5oyI1bU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797831152;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CyiWnPQcip+PUE6ffaa2qgWbleG1iRt4AkoLqtrzEIk=;
	b=3X9ihpcvKeIeHq2JP29keFgPpD+vmxaZ3ymyFpyRFmSmLNEi5XQJYl3KGRLBCAVLCY6cXO
	4KaGHtUisjqZGsti5xIun8ZWUmfaMOKLDKWF7s2sKzcArS/BOLcv9gYug+JUg6KB6FI3IO
	HJOarxnag6tLnKvhrWw8umW6/q8ccas=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b="d59Ld/tU";
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0328C61276;
	Mon, 21 Dec 2026 05:32:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 464021F000DA;
	Mon, 21 Dec 2026 05:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797831150;
	bh=CyiWnPQcip+PUE6ffaa2qgWbleG1iRt4AkoLqtrzEIk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=d59Ld/tUrNgcc/3KP0XFi6p/MqYk1+3MQpmFQObx2HQnl7LXeKG9xx7RogBgSkDTE
	 4OPllbEzalq5H8NrOAhdXgoVHvN29lULIonVCqMqPndxYKwA+FwTlyiR1nZ7/xAU+W
	 EAO2QkS1x13iz4fSSNy8nWsPc81viVTOg+vCmxgU=
Date: Sun, 20 Dec 2026 21:32:29 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Matthew
 Wilcox <willy@infradead.org>, Douglas Anderson <dianders@chromium.org>,
 Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple
 <apopple@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park
 <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, Matthew Brost
 <matthew.brost@intel.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: migrate: avoid blocking in
 buffer_migrate_lock_buffers() for MIGRATE_SYNC_LIGHT
Message-Id: <20261220213229.7d546adeaa064fd2d916d3ca@linux-foundation.org>
In-Reply-To: <20261220133856.3478257-1-sunjunchao@bytedance.com>
References: <20261220133856.3478257-1-sunjunchao@bytedance.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: dxu5738r7usk6hhzt1mwkb74hhoxgyau
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 868D28000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797831152-527341
X-HE-Meta: U2FsdGVkX18+LXpzMJ/XYvLbics2nKkV2rns4gpxOUOGI2inqtTIby4vAjTmB7ksVw+McOL0vsDBengk9DOsYbxMolSDx367/CUrMVEimyxqaSZdFCUHoHITjruJ9TOu3TIORK2lZRJJ+ADCMIo+cvMrIYcvTwyNUIhGc/YvEeUvlPfDxcwk+TiceAVEngPJcjr+0soStYxb37VC+XN4pJ82KOaloNbztxEi6S28NCK2XK6uw5Ikr244R13OXhsjw2nRlw8j4fgxaaLkZspztSBwUtx+xdaqZvDhNJi1q8x3G4lTEGraoY7mVBj1PZRMEhbjAPusoDBPhnH8AjH3oznirkJCmTqSru1u4k3bQHxuOX2Rt6ecKZC6xN183+UoWuUAZdF/7uPkCikRXhDxbtUwGl9bTefV+RHp172vLuQROfUjvQaq6cwX9A3jLd5Ve+Q43jkMbUk8d3567b562j7DIzskZt10t8wNOmRwUYYtOwC0qoOPhztZNFfFUAxdgqy7xI3Cy2wgFE1in7c6tgfEUpB4LUyNukvZacMKNGk0lwnlh73OwgHrw7zpKZIxGxjBoU8mSXYcQD4cf2o3OCVaKwbf10fa+SQKIJhNLmBRM+/3KYblNcjsWySi+EAihK+mWCMCmQ6rkcEGqBQ8opVLwMJQ16ArDNc5NEhR+3UG2ihIsfss/sYPLVHYyyovoYxSbx37oLrimOAs+MINu0L71bUmz8a7sMK3bBsUsn1nla31K6jQlw7Lhdu/JgHkBLLiYY2uaITopPIDeDqAblntOBDygofp41F5l2A0WxCIIQzViJ+ntaaC02J3Tb2yNbfWXdSg9efSHKatcwssus0b9UdYRe9/GkWDrFDRVq6PFkVfOZtHWfe9JXmxT7+u+V+A/yC1iBE1i4MOTr8qPIlHMgcKlCQz8S8ZzwLDVUU0yXGKWzi2GoCx6dRv0z4K78m8/J3fivji8cydSpW
 s18xcRmc
 8CezbEJnt6rDJi1Tjxgs9aNvpqtXBjZtiZFSZNnoyTtYc+HksC3RCrqSrVUV5ZwaYOB6O/IusAp1iyF9f1OfaQ9kXTwVRQiDWdHm+mjuLwubcK/vnUVo0uyz1nSJZcN2iXSFMnYV8LBdxXuYBYyje4EoROCHqCESeS/Xv1JMILf6SXmZY6p6KHwXV2Ia0SaRbEJd4Xd1o9h9/avNHfc8Q6Mkd0BksJYZHMvJ9DO+BXHtu/Ve7SPqyBZkxu4k7xuYt21YC8qcRH2ArqJHgHAPKzXqH/zCD7F+k4PK64Ew7ukYKZCiicOiV+i/FXA914dSkNtMnwC8fTA4Q130ib20opLOPJSVfv/uj+6NpQA8zgv3psE56Ya2XR05aoAzWjShET694Qb1kiHlGLw0a9CPMFqr8mcwpx80no93XswxOW6Exq4IwptvcufRZl/7RA8w5NJ8tQvowyFXuPaAUNcyJ5GiwMtEKmpPvRUUViFw/oV8YEFViMMbEJN/NfFRBLyg69c2g1xxj0FGlWZ1Cn88vioNK7t2GMWATrb3uyFCSOMKHLZuQni0U8+AYR3C8RH6VfVVMXsUnnuhc6js=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 21:38:56 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:

> Commit 4bb6dc79d987 ("migrate_pages: avoid blocking for IO in
> MIGRATE_SYNC_LIGHT") made buffer_migrate_lock_buffers() skip blocking
> on !buffer_uptodate(bh) buffers in MIGRATE_SYNC_LIGHT mode to avoid
> stalling on read I/O.
> 
> However, dirty buffers undergoing writeback or journal commit still
> have BH_Uptodate set, and buffer_head has no separate writeback flag
> (BH_Lock itself is held across write I/O).  As a result,
> MIGRATE_SYNC_LIGHT callers such as kcompactd can still block
> indefinitely in lock_buffer(bh) when writeback or jbd2 commit stalls on
> slow storage.
> 
> In production, we have observed over 100 hosts where kcompactd
> (proactive compaction and kcompactd_do_work) triggered hung task
> warnings waiting in buffer_migrate_lock_buffers() -> lock_buffer(bh)
> (median >600s, with stalls exceeding 24 hours), overwhelmingly
> co-occurring with slow writeback or jbd2 commit stalls.

24 hours in a call to lock_buffer()?  Observed behavior in production? 
Yikes, migration is an innocent victim here.

There are a spectacular number of possible fixes for jbd2 stalls in
flight (below).  Do your servers have the appropriate ones in place? 
If so, do you have any theories about why this is happening?

No opinions on your migration workaround but please let's get a handle
on the cause of these stalls before deciding whether we should
implement mitigations.


I/O priority of journal and metadata writes, and blk-throttle:

  6a3afb6ac6df ("jbd2: increase the journal IO's priority"), v6.7.
  ac1e21bd8c88 ("jbd2: increase IO priority for writing revoke
      records"), v6.13.
  0f3b05c1215 ("jbd2: increase IO priority of checkpoint"), v6.18.
      Yours.  Checkpoint is the write which holds the buffer lock
      kcompactd waits on.
  46e75c56dfe ("ext4: increase IO priority of fastcommit"), v6.18.
      Yours.
  86e07d4b9b0 ("ext4: temporarily elevate commit thread priority"),
      v6.16.
  29390bb5661d ("blk-throttle: support prioritized processing of
      metadata"), v6.12.
  a9fc8868b35 ("blk-throttle: don't take carryover for prioritized
      processing of metadata"), v6.15.
  6235ea3f8b8 ("blk-throttle: schedule parent dispatch in
      tg_flush_bios()"), v7.2.
  919b5139bd1 ("block: flush all throttled bios when deleting the
      cgroup"), v6.13.

Lock inversions against the block device folio lock:

  981fcc5674e6 ("jbd2: fix deadlock in jbd2_journal_cancel_revoke()"),
      v7.1; also 6.12.86, 6.18.27 and 7.0.4.  Needed by every kernel
      which has f76d4c28a46a ("fs/jbd2: use sleeping version of
      __find_get_block()"), that is v6.15 and later and 6.12.31 and
      later.
  bb94c7a5d31b ("ext4: avoid buffer/folio lock inversion in
      __ext4_get_inode_loc()"), after v7.3.
  2e6506e1c4e ("mm/migrate: fix deadlock in migrate_pages_batch() on
      large folios"), v6.11.  Large folios only.

Other jbd2 hangs and loops, less likely to be the cause:

  9d98cf46322 ("jbd2: prevent softlockup in jbd2_log_do_checkpoint()"),
      v6.17.
  27ba5b67312 ("jbd2: avoid infinite transaction commit loop"),
      v6.11.



