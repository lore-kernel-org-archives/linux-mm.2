Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3ED7B606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WovHJqLz
Received: by kanga.kvack.org (Postfix)
	id C59A46B05BB; Fri,  4 Dec 2026 02:39:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C31226B05BC; Fri,  4 Dec 2026 02:39:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B6E896B05BD; Fri,  4 Dec 2026 02:39:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9B4076B05BB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:39:17 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 346B8160207
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:39:12 +0000 (UTC)
X-FDA: 85505499744.28.D13AFCC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 952551C0003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:39:10 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WovHJqLz;
	spf=pass (imf20.hostedemail.com: domain of snitzer@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=snitzer@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796369950;
	b=JB2ylQ+HF9WYwoWzQz3dllN3O3NuuB201g0spzTre/umIq6XnOApzi69/Dp9yM7AzbTVUB
	ziCu6OJf3t7lSKAuvspookIWSmPcsF0m5u8tGwm+fFTB7Vw+B/yWYKmmxB+QAs+EOvJ0lC
	YuVPejoCwLNFX8aaLYGaZLuasB9l5T8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796369950;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=88r+nWMv6Yt2u4g4ZMA6qvUl6UlqwggOlZQRZju3Qnk=;
	b=koy0RM0PmS1N7e9v1EWcPCmCLhTMXEP+O2KVIpnoR6csqsa0nPpHckayOihYREkrvrLV+1
	Pjq676STR065nNQvvAGaUsdGX5FHBHQv8WGkqnWkAVrlxFBzPvbNveLjPI5Ht60CoS3Mth
	lr1vMyCcwboXjxii0E3t8pmjG+u+L1E=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WovHJqLz;
	spf=pass (imf20.hostedemail.com: domain of snitzer@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=snitzer@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E5D1C45819;
	Fri,  4 Dec 2026 07:39:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89E221F00936;
	Fri,  4 Dec 2026 07:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369949;
	bh=88r+nWMv6Yt2u4g4ZMA6qvUl6UlqwggOlZQRZju3Qnk=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=WovHJqLz3tMynS+ZHxXM+MCLD6PZy9cYJej+OZ13+JXGBHFzShMYsTML9PHAgS3HR
	 +wFde2kx8vwrluiY/0lwJibSkeYgXVy3vBEwaJDRyPUJbLouG6C/VmGgVUAkpaXp2w
	 pUZ2Tf6nVNib/RJ2WpNPiIE5bPy5MkJLaQQf9N4ysXB7j6krvLhVw5v+bg9ZzQaajB
	 40wUrTyOljdxBk6H3Jvh8UBVP1L9UxCVLnep6owJSpfLvj4743S1fz3ZxkCaimmSk1
	 Br1M4RV6oedpitZhY2wNYyEY+8Vl/B4xqRvS0kmRO+KO4W3xJl1L9fpHqGkVmUCv67
	 kmcf/CCfVyuew==
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH v13 7/7] NFSD: do not kick DONTCACHE writeback for a WRITE that NFSD syncs
Date: Fri,  4 Dec 2026 02:38:56 -0500
Message-ID: <6d449a5fa8ed7d1ed8bb997383ff8fae040e448b.1796367526.git.snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <cover.1796367526.git.snitzer@kernel.org>
References: <cover.1796367526.git.snitzer@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4hbmtmsc8u6yhqd1orqjrmnskzx9hb3w
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 952551C0003
X-Rspamd-Server: rspam01
X-HE-Tag: 1796369950-826863
X-HE-Meta: U2FsdGVkX1+0k+cdRftIHxieAY6WFR6SusnhCwDHzyKvMglKyoUWeChJKFodNaVhdDGxc7Z9F2RB/Cr7bUsQBEZ2BU4EW2AyFtJA6VhQya4RgRnDUYF43kyrxZ1Oxsm6kkBSg47+gs9v0HiMmdNSCbk81A4aJYuWA5Kn4/99vpbisQ2Gqh8UEBYwsdpY2VMQto/gUesf3zH/Dz83OprKdO18ExqbI6j5ytkkvmFjhymLhCz6BSQnwJdH2+6yz4nEdYt9JvxOXeD45lTWNe31e0cowc0b3obc5Ut6FRnWQAa+HwFEFjZZEpl/mVs7yTBtpzm6n0a0thIJdBEn3siqAnEu8/tR/PbVp3ZuO5vzEz3fOHt5ZLZx0dS8qkdLERO/ny039UGrXgUIn2vZtmfvoj7wAA/sqzClsm8aU8NciF3cT4aF2mxhj/HTUIby5P6Yg0m4lga/E0V/QZ3o3ZsnNqiLB6CgS4ELY2SW2yh5predEg2rzuTBrXJX/rrteVcd9ZSB+XpuyuHS4W/H5EEa/WaBi58+dCwdBLhyY/EDh6qunbaxRNcrcIQ1Apgu44SWBaFe2OwiYY9rNMm/9F56LnJQZUAHtk2k1ZTbvFpkK9rYM+P+dsg9lSonwS9FhIZ/IB7eGVGVvdg44IeOln+K/9eNDPBTjJNjx+Y1w5SaBZn5zcewwuallGsN6YCMj9bR+WOqr8jXeE9FKjk8pQU6CJk0AHoNF+L/tSZc22Kp9fAymL19lUsdrMnUNHYOkkY6SW+tqYLncMlIAhFZlgIEwzk+KUqQKtRRj9ymY5UwUpznFPHV+Y9xErvqgcxCpak7LjXe5Y6M2qjVi3R0rMnDoO8AsX2fEQwsCrqHydGM8CcR4oDuDgFaemrqcFPHfVWsqQvfF8QRjnCy0elei9nVniMrEuQCX9c4oB5aVsGU4cm1f/4vZNaSLrhFcdyXU1MluJHtZ9FgVEDx+h3F6DK
 FbWw5CAj
 /0qgx6pTm4AU3seQELuu3zaCUGUqkJgnO5uydOWotN6VSfMmxNF+utrrkr+jFF77BrJmMaqEeHDFprh4RCQ6ISzp1d/6e7I8DQmgzm8BA2MfG2253TRlJ1BuPIOM7duVS5DG8olB5HCufpN5fVkUZo5N5TSCxvGXAwstK32Mspwg+E0CWsfYjbBu3eWDReZ6mY/mRpMKB1YsHi0pGXBMW+aFdTcxCqJ8kevwP6OuxHe9vGRjaUtuoftv+qF7UCH7Tt947kmrsQDlgBDUS2Jwm7bnHuHw1O2XxrO1p1TGON2jXkQ8h0COwY2nqGNf/Dz5sgXo4tsd+PMn09OIs7ys/d1z/aP0RTBgXBf4aTAguan/jF1uwXTLZK2EuIvuHeaj+JNd76F2iuZBPFuVMzIweEsxQtQymqW/yEcAGqIYnhEzHx0jtevjXavCHBoTA6kAimmBEShgG+MmViaSxls561N2AnBTalNuO0AzIe8nJbAbJrZM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NFSD splits a misaligned direct-mode WRITE into a direct middle and
buffered DONTCACHE ends.  Each end covers its first or last unit, the
smallest folio the mapping allows, only partially.  The other WRITEs
that cover the rest of that unit share it.  The page cache keeps such a
unit until a write completes it, and the write that completes it marks
it dropbehind.

For a split WRITE that the client sends as FILE_SYNC or DATA_SYNC, NFSD
takes IOCB_DSYNC off each segment and runs one vfs_fsync_range() over
the whole WRITE.  Without IOCB_DSYNC, each buffered segment kicks
DONTCACHE writeback, for folios that NFSD's own sync is about to write.
Set IOCB_DONTCACHE_NOKICK on the segments of such a WRITE.

Describe in nfsd-io-modes.rst how the shared pages are kept and
dropped.

Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 Documentation/filesystems/nfs/nfsd-io-modes.rst | 16 ++++++++++++++++
 fs/nfsd/vfs.c                                   |  5 ++++-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/Documentation/filesystems/nfs/nfsd-io-modes.rst b/Documentation/filesystems/nfs/nfsd-io-modes.rst
index 28235eceb0c7d..b59fa6e3fd44a 100644
--- a/Documentation/filesystems/nfs/nfsd-io-modes.rst
+++ b/Documentation/filesystems/nfs/nfsd-io-modes.rst
@@ -197,6 +197,22 @@ Misaligned WRITE:
     above. Set it to N for a workload that reads back or rewrites what
     it just wrote.
 
+    The page holding a start or end segment is shared with the other
+    WRITEs that cover the rest of the page, which may arrive before,
+    after or at the same time, from any client. So that the later WRITEs
+    to such a page do not have to read it back from disk, the page cache
+    keeps a page that a DONTCACHE write covers only partially until a
+    write completes it, and drops it once it is written back. A page
+    that no other WRITE completes stays cached until it is reclaimed.
+    The first and last pages of a WRITE that is not split are handled
+    the same way. A split FILE_SYNC or DATA_SYNC WRITE does not kick
+    DONTCACHE writeback for its buffered segments: its own sync writes
+    them back.
+
+    None of this applies when the start and end segments are normal
+    buffered IO, or for a filesystem that does not use iomap for
+    buffered writes.
+
 Tracing:
     The nfsd_read_direct trace event marks a READ that NFSD issues as
     O_DIRECT. It records the offset and length the client requested.
diff --git a/fs/nfsd/vfs.c b/fs/nfsd/vfs.c
index a990c76dce0fc..67f4d3c7faaff 100644
--- a/fs/nfsd/vfs.c
+++ b/fs/nfsd/vfs.c
@@ -1556,7 +1556,8 @@ nfsd_direct_write(struct svc_rqst *rqstp, struct svc_fh *fhp,
 	 * Sync a split WRITE once, after its last segment, instead of after
 	 * each segment that carries IOCB_DSYNC. A single segment keeps the
 	 * flag so a direct overwrite can complete with FUA instead of a cache
-	 * flush.
+	 * flush. The sync writes back the buffered DONTCACHE segments, so
+	 * they do not kick DONTCACHE writeback.
 	 */
 	sync_flags = kiocb->ki_flags & (IOCB_DSYNC | IOCB_SYNC);
 	if (nsegs == 1)
@@ -1565,6 +1566,8 @@ nfsd_direct_write(struct svc_rqst *rqstp, struct svc_fh *fhp,
 	*cnt = 0;
 	for (i = 0; i < nsegs; i++) {
 		kiocb->ki_flags = segments[i].flags & ~sync_flags;
+		if (sync_flags)
+			kiocb->ki_flags |= IOCB_DONTCACHE_NOKICK;
 		trace_nfsd_write_direct(rqstp, fhp, kiocb->ki_pos,
 					segments[i].iter.count,
 					kiocb->ki_flags);
-- 
2.52.0


