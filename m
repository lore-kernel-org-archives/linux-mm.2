Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D2FB606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 04:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBxzESo4
Received: by kanga.kvack.org (Postfix)
	id 276A36B05BA; Mon,  7 Dec 2026 23:06:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D9386B05BD; Mon,  7 Dec 2026 23:06:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 07A066B05BE; Mon,  7 Dec 2026 23:06:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C50036B05BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:06:01 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4E218A606B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:06:01 +0000 (UTC)
X-FDA: 85519477722.26.4E2EF5B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id B850840007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:05:59 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eBxzESo4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796702759;
	b=wANqARngnj9c1RoSWq/aEqws82aIrS29k7lj0B2MOeHxUKaOp6oJ/6CiBeypKGaYBesGRz
	aNfKpc7+E94MeK68zCXkgng8PxNltrDiSdQY9jfKoBhnJEMQe3K859w1FKmQJ6iZ3G50xT
	+75Qp5RcX5rw6CV1Nh2ANXNi1zrcjCg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796702759;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MEKMHMEnsQGEURdiw1EhepIgChtJDHIS/r3gCQ7rX2Q=;
	b=Ojd9MpQiSH19Po1XQGbGTZwc/LxTFkHg2iUo1E/uOmysBLI/PFIPzDUoNJEh8dC0vhXB25
	UfpFXXER3B/zFN4BG+s/Q9OajsPmKtdhhkPg047ETASwkx3Zw/JVrRh6ogdeN9rnE0gVd4
	gwQCdhCkxIAxwyAV1gfvlGNP0VlsX5M=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eBxzESo4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 46492620B8;
	Tue,  8 Dec 2026 04:05:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C047C1F00A20;
	Tue,  8 Dec 2026 04:05:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796702759;
	bh=MEKMHMEnsQGEURdiw1EhepIgChtJDHIS/r3gCQ7rX2Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eBxzESo4+6cAga7+lR0X56IXOd2NMZLsB180aFOqj6gjbuMwOqX+uvR8xaECsZdDN
	 rxin5Z1xDXXKvcf87yyjfIYIutbC+QU9fzvUf/Rfe3JbJTJwSCbnUCm4MWxxAZvs+e
	 pAgvIRDggELg5swF/dvo5I/kIfYGhek0uW6OZUj9ms9z0+7+rPh8TH5JmK1OTrb6MS
	 r6/D/gD5zM1Cw5iz93zSpWfMuRXRBIQedpOiamYmc/gEdZlWGlUkU3nPjfFZpzCcZR
	 KBCyNq85o3Ny9I6k8wvgD+jfBLtuCo1y8gYNkIjYT2gSSTNqfqyARdor+xAJ5nkNqJ
	 Hw+on+k+vVpQA==
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-nfs@vger.kernel.org
Subject: [PATCH 5/5] NFSD: do not kick DONTCACHE writeback for a WRITE that NFSD syncs
Date: Mon,  7 Dec 2026 23:05:46 -0500
Message-ID: <20261208040551.94273-6-snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261208040551.94273-1-snitzer@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 57u3r75417pdapnm6ef45sgu54g6b76h
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B850840007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796702759-18504
X-HE-Meta: U2FsdGVkX1+AZBwv4uG48R0gspHcghYKgmtM8OdEnMSoFxxkxemibciaAzFZ7iovApqoLRz/M5rq5YmWRbuubwNyeeACu0bACwNAMeIMRPCcBZthIHGYtPzVIa/w4aJwJyd8oTL55P+JQoCq2ml2h8rS924CCP/n5jY5EMfbp0I2zg2wNOps/tP3a3KgBQXKR05zgimL0brZ6xu9ju6eMJVEJL7y8JHunzf0IjnEKGvGMyePEwSygH5K9TuPtGBSYQh6f7fw+zWnArgyD8z+bybFoaafEHRU0sqtIp6Xr9gNhI6iUcGpZy//cVyps+Fh3c7dciXHs0Lili3Mk4XJkeQowvkukRI0NyKh0Wvls1yc7epkkeQDEfS+CI5O2K+v8RAFRN7HHZdR6LFvg6//rutNelI0dxFSE8MyRX0ejGUZ5S8twtSMBjs7OZ3jKoBaJg8uKbU3FxLxU4lRSQaYKAVRkWeTHeuoKIEzBve7knMWPlw7faJJ01xptoIiOeT03ehqghe7pE/jfqLb1JoJc/B//Qo8AqM58AUqU2LgJGPQMjH4ZCSz4M8iL//abPG3yX2M5TNrXukojl5ffLQ+smgEZ2RlWb3zZOA0OkgSgTKpgWP/7umQVtDBrI5tzymAKHGsSUzmvMoSbPUdt/zMPb2E8Fh5Xkmb+z44CqI2ZkuAWXRXjSg9EZY6d7xjFD+1LKjUC1pqJeO3HIfrist/i7ldbwaXgAlquW+sIcElD4zZe7EYfVgPYZshSN2WxdHQ3+fnthhmTiUCRyaw/4CG4UGLGwIerZzlbxNGw5aHZagbmkDkS9Avyc2vvW2tib3q0JggYRD8ftrfJYx8wmGOjNtNNVsmQwxHM0lGCE5vDnNYLlxcK186jVz1Qp1JNHZqhnvGXN6sqStbcVOhj9cAG0+QDz/I8sOAQSQ2vDmjICcGaP5qhSMyQUv+HmnxpxVtRgmTeZl+gX1M2/5zZB6
 iBAnGhcA
 CfrzQ1wn0yZiqf6j/XFrqGcssascjMvPPyr2d2miPtjPIWI4f30xth/4UWcOxM6PDddjgI7mUOt+0rpyK1iNh8KX/Afkuu49FPLcWnSAhAK1YAOsEXHpSYQtd6J8GuudxBNAy4tnQVm+x4RKUy5Km93AFurqVVfcHPmAjXHjzSLcNrE6mh+o+AHMvG0Hu23LtjRDQEBgzXhje3xWRv/YVgPiB2VJXrvssUOF0ZJLhUqb0NcVSpUiWEuHlHJq3wFAvpz07XDzKXEY27ixcFintQsBAwPfNMzI5R4WEpm4lb63as8TtkhhBzAoAxFnJa22In8Isp0CPjRfB2Yyr77Rp2bhInF122UAIbb8XttFge7U2g0zk1QWKf/51ErqWNXQSTx2VYLyJhYpq36Qr3yjSDOJcza2JKcEBYvrYNEbR85JhR8pDGgbngQ7KiBgBR5ShZQ/pu0LDg2TWMoVy80DdETkt8Xq8XUIjNTN5mRG3OQ/HqmA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NFSD splits a misaligned direct-mode WRITE into a direct middle and
buffered DONTCACHE start and end segments.  For a split WRITE that the
client sends as FILE_SYNC or DATA_SYNC, NFSD takes IOCB_DSYNC off each
segment.  It runs one vfs_fsync_range() over the whole WRITE.  Without
IOCB_DSYNC, each buffered segment kicks DONTCACHE writeback, for folios
that NFSD's own sync is about to write.  Set IOCB_DONTCACHE_NOKICK on
the DONTCACHE segments of such a WRITE.

Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 Documentation/filesystems/nfs/nfsd-io-modes.rst | 3 +++
 fs/nfsd/vfs.c                                   | 5 ++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/Documentation/filesystems/nfs/nfsd-io-modes.rst b/Documentation/filesystems/nfs/nfsd-io-modes.rst
index 28235eceb0c7d..3f96524c686a0 100644
--- a/Documentation/filesystems/nfs/nfsd-io-modes.rst
+++ b/Documentation/filesystems/nfs/nfsd-io-modes.rst
@@ -197,6 +197,9 @@ Misaligned WRITE:
     above. Set it to N for a workload that reads back or rewrites what
     it just wrote.
 
+    A split FILE_SYNC or DATA_SYNC WRITE does not kick DONTCACHE
+    writeback: its own sync writes the segments back.
+
 Tracing:
     The nfsd_read_direct trace event marks a READ that NFSD issues as
     O_DIRECT. It records the offset and length the client requested.
diff --git a/fs/nfsd/vfs.c b/fs/nfsd/vfs.c
index a990c76dce0fc..fb1e83ec4cdfd 100644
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
+		if (sync_flags && (kiocb->ki_flags & IOCB_DONTCACHE))
+			kiocb->ki_flags |= IOCB_DONTCACHE_NOKICK;
 		trace_nfsd_write_direct(rqstp, fhp, kiocb->ki_pos,
 					segments[i].iter.count,
 					kiocb->ki_flags);
-- 
2.52.0


