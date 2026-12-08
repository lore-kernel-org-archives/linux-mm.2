Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A3A8606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 04:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxV+R+kY
Received: by kanga.kvack.org (Postfix)
	id 005BF6B05B9; Mon,  7 Dec 2026 23:06:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF7DA6B05BA; Mon,  7 Dec 2026 23:06:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E0F0F6B05BB; Mon,  7 Dec 2026 23:06:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B89846B05B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:06:00 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 264931A0A8C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:06:00 +0000 (UTC)
X-FDA: 85519477680.25.218BFD5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 8950B140006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:05:58 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FxV+R+kY;
	spf=pass (imf23.hostedemail.com: domain of snitzer@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=snitzer@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796702758;
	b=nqufb16+tEGCukiBXDQZixQFUBzMBbf909VAQOzlrkMQCOVDSMnkEFCseyLQjOxppgs+sf
	21eg5M7K0TGiIN8kFLZTxj3TJf8nMCvPZFM7DaAABLVevyvhFE+sJA1q9jtFpK7XhoEDqI
	9rNt7Pvl1carOaasnyZa0cyXEwLgxWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796702758;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CbUjpq8Tq+oVRD/N+8xVGNAL2UCquEjM371wp56mlEU=;
	b=p5S1YhJe8mUMzWNxcnnAcpJj8JgCr4ikEUSqjvy3FmAXrnTVNIVLNjyg9vq2gAGGzBtyc5
	Qc+8YF/+sdWWEZbdtO+gYmRT6YsWvQg26cuTV5u3ULWLy1icPAdtwXCw8zdIUAiYdv7yeT
	Q5QdfoJjwMTPzM2p4lqkkp4mcO/0V6E=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FxV+R+kY;
	spf=pass (imf23.hostedemail.com: domain of snitzer@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=snitzer@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D99FB4505B;
	Tue,  8 Dec 2026 04:05:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ED481F00A07;
	Tue,  8 Dec 2026 04:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796702757;
	bh=CbUjpq8Tq+oVRD/N+8xVGNAL2UCquEjM371wp56mlEU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FxV+R+kY1VJ/ftJJQruFVrfKpOIrC/i0EBGDiVOeLEs8Q/w1OaFbOywIQFNtLnDzc
	 4Rq/OsWVgV4zpewGPNSZnkffOgImvElg91Xa3rVXM76K3wJ0cj/3gIR3oNCFoGCGOA
	 TFyHqOpkhucwKe/w8Kd25+9jI9SJ1l7EQHaGvIfJ4yw/3+3xWuDZMTAsDPdmkaOklL
	 Zn66Vo8w+n+wXVulMb4GIQOySoN8FlbqtWN9w/C6dmr+8A6zgLKKcELTIgLRxmF8Q2
	 Z1cI5iIObArp2LbhtvuhTB9zgs/xd7lRmnj4sgiO+S68pHZQnK8mp8wixR4F+B8Rad
	 d2D/MEm9PPz6g==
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
Subject: [PATCH 4/5] fs: let a DONTCACHE writer that syncs the range itself skip the kick
Date: Mon,  7 Dec 2026 23:05:45 -0500
Message-ID: <20261208040551.94273-5-snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261208040551.94273-1-snitzer@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: a7n7ikgkgp3mso3ds7jth8nf831dywrn
X-Rspam-User:
X-Rspamd-Queue-Id: 8950B140006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796702758-405731
X-HE-Meta: U2FsdGVkX1/VfH0qemUdp1DDQzyzUHyjn7P9NwwDqRMVsgxkVgTggFfup/fKGC8SMIxR20tvNr/XBHuW4hmnLmsWQlplqlEDyqSij9XOQQBOjG/gAOnLJJBCxaIjWBXYdOKuBGpJ7oyCUl4xH/CtKSXT5bIwdUmve9gsY6eB3xC+Y3Xuhx4yJLGLohQAYWzeSRl9YIkdRUwNJsU7Xrq0E4q3Tl3UNjIMacymYyluHh2gIv8ovwnSnSn1kTpb3TNiqkPRcf9M3lhXHuYlna6H4Xm5AuNvn92RxylTHEYTlN2L/GjPMV0rJnG1KfeJJfYqkwXj3oRB+GtUANT5h57kDXpGwIGAneFrGGarKT9Wfy2c4ucmiGadsFBgIjY9ZpgVBd8zbg7/3WbSfUsKLAveK7lOMc78aWdWm7eQtOR4SLu/yROCzT2pBFAnkhp2WyFMmi+rtwoDu5XKarZjMyWMlYs5kBxn6Mr1jx3bt2bPvUDPWdxoPoYFAecOYfhD8a8fBaSjItaasVcvLpKbl8yDyYECId7Mdb0aTCyv5e5zQ/lBbXdqpWNxw/1+Rx+pMNDS9B4KkEXLNKK29Cf23ai2D8O2YQQghXSLOx4oTs1ovN9cti4qMBrkU0uU0PRndYYmAuvvfUrv5rUuU2bJc806RAXIDxwBUDwnMRJnD76Mmvivba+dj0j/roh4CGUO3HIkoQKRCQVj6/qxz3XZJBr3FJ4LOeXg6eNbuaemoOdu6CwSmSrLr2bbnFR084Z9PKdAnRC1FlDVO86PWoyOxuWkfbgwIm5/JCTRIPtpfs+x253grh/O+/BKbIrqfqOdo+fSOMLgU0MLd7fisncHe9jrsnmqmcXb6rccw+ZVq7vGCIdL9Wec4/YE/73A8o4XCpJJl94BG37f1Bbgh0ihy2uY95WA2dzJ7nuWHihJIXND+P4atyUXQjLCsN0hJdH5qwhqoySSnxGwB1DhvAusRRL
 hUHrRhse
 vmIQORKjIPDgjLrbM3aByGaty2Ov0BLedJSyXUuR/jPHo0iWE6vRo6hmL55kR5vJV7L0rsmTLxI+4i2c+4DPXVrDP6KR9vj0n+Vxg+iUVNOrozgiXSfc7i+Tq/MTiJptP7WBRgFr1+iu9WOS2q4u8NnvdNNzcphIwVNCceX9jEPXUZjABudT9UN9mB1nOx1ffzpX8ZcrQ2cBdLzXB5wxhipPA90lsYRuGNpohynhdcmCVaFdjb5N5o3YWpHu0UtGO9Rv1ggaBfD+YVqFy6D9wdHR1VqkXOikCRKHX5IfWAjES0OovkY5XcV/xWjgTvF5sY4K92ugu0Y76gS648bTV8do+XhJrh/eY11Xaa1hHZvcdkI/TlhbercW4OMxeBLqgH9S/aFndkRTiA6iEldoRNNM9SGlrTyikX22V5zGglOyEBZ3midKXwE+mIQzikv3bh0kJK4B/rW+uZ3ezFsi+Av32AnVoS+Keyo/M5G079M+rF1w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

generic_write_sync() kicks DONTCACHE writeback after every
IOCB_DONTCACHE write that is not IOCB_DSYNC.  Some callers sync once,
after writing several segments.  NFSD does this for a WRITE that the
client sends as FILE_SYNC or DATA_SYNC.  NFSD splits such a WRITE into a
direct middle and buffered DONTCACHE start and end segments.  It takes
IOCB_DSYNC off each segment and runs one vfs_fsync_range() over the
whole WRITE.  Each buffered segment then kicks writeback for folios that
the caller's own sync is about to write.

Add IOCB_DONTCACHE_NOKICK.  The caller sets it with IOCB_DONTCACHE when
it writes the range back itself.  generic_write_sync() then does not
kick DONTCACHE writeback for that write.  Nothing else changes: the
folios are marked as before, and the caller's sync drops them.  NFSD
sets it in a later commit.

Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 include/linux/fs.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/fs.h b/include/linux/fs.h
index 016eeea5da5bf..62a1a9859c2a1 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -358,6 +358,8 @@ struct readahead_control;
 /* kiocb is a read or write operation submitted by fs/aio.c. */
 #define IOCB_AIO_RW		(1 << 22)
 #define IOCB_HAS_METADATA	(1 << 23)
+/* With IOCB_DONTCACHE: the caller writes the range back itself, no kick */
+#define IOCB_DONTCACHE_NOKICK	(1 << 24)
 
 /* for use in trace events */
 #define TRACE_IOCB_STRINGS \
@@ -375,7 +377,8 @@ struct readahead_control;
 	{ IOCB_NOIO,		"NOIO" }, \
 	{ IOCB_ALLOC_CACHE,	"ALLOC_CACHE" }, \
 	{ IOCB_AIO_RW,		"AIO_RW" }, \
-	{ IOCB_HAS_METADATA,	"AIO_HAS_METADATA" }
+	{ IOCB_HAS_METADATA,	"AIO_HAS_METADATA" }, \
+	{ IOCB_DONTCACHE_NOKICK, "DONTCACHE_NOKICK" }
 
 struct kiocb {
 	struct file		*ki_filp;
@@ -2702,7 +2705,8 @@ static inline ssize_t generic_write_sync(struct kiocb *iocb, ssize_t count)
 				(iocb->ki_flags & IOCB_SYNC) ? 0 : 1);
 		if (ret)
 			return ret;
-	} else if (iocb->ki_flags & IOCB_DONTCACHE) {
+	} else if ((iocb->ki_flags & (IOCB_DONTCACHE | IOCB_DONTCACHE_NOKICK)) ==
+		   IOCB_DONTCACHE) {
 		filemap_dontcache_kick_writeback(iocb->ki_filp->f_mapping);
 	}
 
-- 
2.52.0


