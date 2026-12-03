Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2240606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IW8vfwjD
Received: by kanga.kvack.org (Postfix)
	id 186716B05B1; Thu,  3 Dec 2026 13:03:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 137F36B05B2; Thu,  3 Dec 2026 13:03:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04CB86B05B3; Thu,  3 Dec 2026 13:03:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D17F86B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:03:06 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2E42AC086F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:03:06 +0000 (UTC)
X-FDA: 85503443172.08.F633701
Received: from mta0.migadu.com (out-127.mta0.migadu.com [91.218.175.127])
	by imf03.hostedemail.com (Postfix) with ESMTP id 097D620016
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:03:03 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IW8vfwjD;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.127 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796320984;
	b=DmYEB3GXdDxJljpITGMgM1e0spTvATRIFUhkGkI02x1cNkIkTkFFMWpEm/1zWgAYNYJUxP
	GFweNO2c73AM/T2/5XLaLBIC74yudXPIM+cQPYwTjktZKQYmLNkQ5pvGF5n26UITbIEAad
	bUSfD1wVJZ5lHHpsKBpVZyVCshvAHF8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796320984;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Y59PwUIzAQo3oQuJAvPJbmXyAtdRKblU2xrsPBnfxuw=;
	b=N6I1J1JjFfGdO/UrgEMhOK17fna9i3Qhg8FVhXSwg6rfjd8RBWXiYr8oz4FBY1ssiNuiLf
	ufI9UKgNwKhkiIPhiA+XxV9VtuiIElLQP6AOkky8MVNF0O10Yrrt/fwgg2q2Wc4uhOG02w
	0JqZLuYcsaGsZisX7Od/8r4+sk7aH4s=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IW8vfwjD;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.127 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=N0SCOaA52HGPV6ocQQ1PsNWzXbSOBx/MJBoJkEfiBWo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796320982; v=1; x=1796925782;
 b=IW8vfwjDZsghVD+wfu4XTLEFrrv4aaoxagCXBEh1c/qwwWgkAAALAC1Sb/AoYyHOhgA+uqVO
 xE/XF1+XOPIgTrgrsvq1dOIPCJWWUWtH6aJJ4SAxOIU1CcVmCwGEkh4GEwdT24SIn1kB6QWveqD
 xFJj3vvZ3FS8ajk6gkYJPITw=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id c18bd8cc7d8338e9;
	Thu, 03 Dec 2026 18:03:01 +0000
X-Mizu-Trace-ID: c18bd8cc7d8338e9
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	hughd@google.com,
	david@kernel.org,
	baolin.wang@linux.alibaba.com,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	chrisl@kernel.org,
	kasong@tencent.com,
	baohua@kernel.org,
	shikemeng@huaweicloud.com,
	baoquan.he@linux.dev,
	youngjun.park@lge.com,
	alex@ghiti.fr,
	linux-mm@kvack.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH] mm/shmem: bypass swap readahead for zswap
Date: Thu,  3 Dec 2026 10:02:53 -0800
Message-ID: <20261203180253.2129141-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspamd-Queue-Id: 097D620016
X-Stat-Signature: i39ojj7w51jax9mw3rnbht8145w915qa
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796320983-781579
X-HE-Meta: U2FsdGVkX1/rK8c9DG/oQmnRxk3GhG4EiBjh2MRYzJ5kvlEz8EaJwxIhPB+zxiHzYiMwU2xhJTyVvOhEmtsISvA5bmEl4oND9bXSaSlsA0TLGjv910DQmGa3KopE3gU6HcDmAkeYkMFOL6/fMD8+On0WGDySTBiFPoi4u8sobloB5cUItxIXKVeJxxOrmhPmh3AqdaXLFK9wR3s2ugZp9dy1aAOlvRr7mOG3AS7SleIh5osJGPAm84d3x/1DJDewyQUY8nnRPPXzE66mECG5Lqk8tNO0dP8+/6AXRH7xI8J4ZGM6N1GbIAQSMtVP+4vv6HD3IRJPamlsR7KWAbaAdO5RBydkOsMlUnvBEgH6S+tuIHgvb+zGpV9+VtYvxEmaHJZOGsVaby+JqpJHkDPaJI4mSQqKWBrMYf98jNyqzqMtaODCedB5Xfpx7mi273T7mEo1XtO1GYSGvaLpswnhWyAYha+ufaPfJcmtqYVpRY8OPiAzrh61qAzUtf2Buh5QugtZDsynX3OKrHFtTAsLnaXVSI8DYb3HZgAQdbQSr0iWx70/OkLmQtBuw97ly+8ssMKLBFqXCme8svMqGqarzzwXS8AMYH0Jqlzim4fmGvP/M8Fn3LlHz8AMNznBhcAfJ3KStlaqi1K4kpA2lAxjtu8AA4WMIqghDfDE6bQiwFhhLUTh5zoVJjB/RW88ko/pbFApmm4Jt3SuQgKNbD59FqfCPX2fnAJHTrw6TsMRrzxgVwNdI1u5HJKAsokXiIrPwZUyVY1qXEm/glq0UwiQr77iiIEsRgiLxpQkZu6gOqXckrxHxaxyme4n/H70L9PV7eHJ9HTHPkcRJHX8pbFV4Bx2rcOK3333eKCYiUf0bo9p8U3cPThx0ijiDt4nKG/21E7MTSjF8QXhK7atn8WaRjGp3vGYCkG04GiFJXPGYkWpOV5b77B/XfJmImjykWWHu3lGKh/9s86N9s5jgA0
 tAlAlco4
 Qj+z3RwNtguF7NmU0LuedrAmhjSW202K7DF6jI0y5x3yKmROVZMwTgsTwPSawIN2nXPWzMUkktVzXEUwBKdOP8/pMq+z/n1rQr8hI9VPsVAr1lGzE5Ai/tIjldo1xFLCla99VYeybqYMxWHNA7XiImL8DDZ+m3XykcJigbB+0wjA5pgvKFkcZHGtookLXP3OB91xeWMIcJKEEeVSDQ0XCkubXE6LFLNQT0rmbAW/kpND4dsCOor40PV41q8Vq09j/F/TaAmXa4QMvkf5BVukmWAp9IKqf84u0sriHdnnud4Jy1ryzjxlzFbbo2laIRSWO/dwYy/X8j82eVlrhdaFgmV7bMgtsUuOrZR1h9UecggCaOuU+PPl33TQZ1JtjFxObLDnGx793gY0UZob5YE1yVyH+GrGO4W3tocEfqzgAWyoirOHZSbyTG5PcUiCY8cN+QjdO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 7ed825f0f766 ("mm: bypass swap readahead for zswap") made
do_swap_page() skip readahead for zswap entries, but
shmem_swapin_folio() still only skips it for SWP_SYNCHRONOUS_IO
devices.

zswap decompresses in the faulting task, so readahead has no I/O to
overlap and only slows the fault down. And since zswap loads are
exclusive, pages read ahead but never used stay uncompressed in memory
until reclaim compresses them again.

Use swap_entry_synchronous() in shmem_swapin_folio(), like
do_swap_page(). zswap entries then take the SWP_SYNCHRONOUS_IO path,
which already uses order-0 folios once zswap has been enabled. Entries
on the backing device keep cluster readahead.

On productions hosts that run VM workloads backed by shmem guest memory
with memfds and swaps only to zswap, about a third of shmem readahead pages
were never used. In a QEMU guest with a 2 GB memfd in zswap and
page-cluster=3, faulting in 10% of it left 36 MiB in the swap cache before
this change and none after. The memcg grew 24 MiB less and the faults took
12% less time.

Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 mm/shmem.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 344f7edf5e15a3..eba2a22af9a052 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2570,8 +2570,8 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	/* Look it up and read it in.. */
 	folio = swap_cache_get_folio(swap);
 	if (!folio) {
-		if (data_race(si->flags & SWP_SYNCHRONOUS_IO)) {
-			/* Direct swapin skipping swap cache & readahead */
+		if (swap_entry_synchronous(si, swap)) {
+			/* Skip readahead: synchronous device or zswap */
 			folio = shmem_swap_alloc_folio(inode, vmf, index,
 						       swap, order, gfp);
 		} else {
-- 
2.53.1-Meta


