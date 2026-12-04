Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2468B606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y13K3l/x
Received: by kanga.kvack.org (Postfix)
	id 1ABAE6B05B8; Fri,  4 Dec 2026 02:39:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 135446B05B9; Fri,  4 Dec 2026 02:39:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF0476B05BA; Fri,  4 Dec 2026 02:39:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 762A86B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:39:11 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D8406C028E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:39:10 +0000 (UTC)
X-FDA: 85505499660.02.3FA2EAE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 4A91512000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:39:09 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Y13K3l/x";
	spf=pass (imf29.hostedemail.com: domain of snitzer@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=snitzer@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796369949;
	b=xJHVWyiAw25sIBRZBEgDMiclNT1jxxEd/1G1jv+QtfHTS6sC1b7jWVxVEuSmZevp/wlpGX
	7KQmbrvuBjtOyyLOuMLuh/tSZBKi2SkMGVnSQff1O7rO1ScQwvf/Ngc/oWO0bxWxQekcNL
	CHxh0I203fXY/tdJ5LXzuAk7yMq1+Rs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796369949;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KRNFowsp7M/kEl1WVjbI/wLrS+lEQcPa2pR/kDJCkDk=;
	b=0edUWBclkkDrT8CAi4zIweW6Rsq2Q8pfsPqFIpO9CdVwysqrlLBi0m+WxP+K3yc9eCDo5g
	F1LQQL0eNUv6qVi6BCBK6cTbNuMkWBdfamI2FmiEeGdJFYjV59tMhpOqSRMNtUQ2Iq+H6m
	d14u5yq9HPtXm3hMDwkeGV7qxMIoZd0=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Y13K3l/x";
	spf=pass (imf29.hostedemail.com: domain of snitzer@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=snitzer@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 981934584F;
	Fri,  4 Dec 2026 07:39:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45BE91F000C2;
	Fri,  4 Dec 2026 07:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369948;
	bh=KRNFowsp7M/kEl1WVjbI/wLrS+lEQcPa2pR/kDJCkDk=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Y13K3l/x3G4T+Lr5aM5g7WtAG1gi+aSsV1R7aEJcmLlXnDpMZhqLCCH7DYaWitNBc
	 YXpRDYpX5ek/fs2kVI5vcUd/u4EmPxBSmOs+kNbGyeTwKkG+OWGEyCbJQv4N0J6xVi
	 VXwYAHjI/wN5d1mW0q74hUy/qUjU1rWfjN1NTUVD+udtiH7sIuiR4o7PaEX/hwS3su
	 WmPSKuJPEGYN6Y+h2G0rh6OuXrNHaS37hh6myCTuJgInwAM42G+iLzGuyJ/2g/4ZcR
	 /xRGDFnJ51xhMTvxS2e0OE3MrImuVrMO4eleQV07E5xrvMN07XkBTaaiod7xVOExZ2
	 sU2fq8CRmFVSg==
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH v13 6/7] fs: let a DONTCACHE writer that syncs the range itself skip the kick
Date: Fri,  4 Dec 2026 02:38:55 -0500
Message-ID: <0516f7fddcde0fff5def0b4e6c234d0cb78e32d9.1796367526.git.snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <cover.1796367526.git.snitzer@kernel.org>
References: <cover.1796367526.git.snitzer@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: paf85a5ref4stan4kg5edj1sz4qwt8q3
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4A91512000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1796369949-329980
X-HE-Meta: U2FsdGVkX1/XiVq5WnuxCOsGMx94bBqnysNuTWOt9Jak+cmHntkJvUj2gz0cZHT38FPnGYneH4EbhZXOT5itxjILXQXoJBKsSfCMw0J0GLf8omQkJYTPPX0WxCpmRopqH+ZLxCPIRZizGkXaD4LQhdWnf1/T90MoeQ8zHTWe32e7g495QMbsNUKjrh3zYoa35Y3ISAK3jTXtK9HudQhwVyxQZAFQf02V/rAxe0lhZh5TzlOKlq3/JGpypxQGWdskNcISqhRWGfeizDEUtQ0xugLF6G1RAqLUURSRDSiVMOKDex2jcFHsixamz2CcSN0bzMJyw0ka2JuwbA4fmgavyCBtdonkEnXRnQycV7wewI7bdtiEWwS29b0jdLJ4Mgu9QwVGqz2iN81i0yUI47hhQDNmY0PGwsbCg8rO3FBTilOWO+FzSZiV/p/N4ExiRCcEHswOme6Nclyuhxb/JV2/dEttmpFbdhOi85KiinxXzDYWirVnLYyKORbt/x2hAaVSAareRAKia9v+DPjDHNlSkz0rZ/zKpG/fZsoRg4A//HmLn5oJJkOaLc2xJu4f20LoJgv595NTnVhTq9sGeTN8Ilq9vu/S6PTis83ccTOxe1dwmCAJj94wUNNv/fBH5PVki/o9WFJQTPr943mccQA2TgghQtHXZPBmoosksfFVB9JTsPfv+OstPUXkBCRSMgNfhBTaXe90o18tP3eR8PDokPSuTgDcKJRHwMFcgV6Q9jFycWUkBSzF0QGF4eG/AXL8WpH2jJLhemX2RYJOMEuvEncKrRGhJBljJHduFHYhVtEk9U0ivdBF0fWRieVIKKeYgqg3oXZs/6uAcP8KIHa69qJExO+4+KSRhYeKzksxyIdrryhQuIv5Xgge9cB80Q1YKRT/y0+etKChQppWElr0kZd6Xolcr40c26EL3MPJEZlNKm9tFNd9ZBmK6gLXjWY2dhc/2Dl8O/D7XMkdKcm
 MNJ31QEO
 2RObWUqNPIVZb8ClsxQ5VxN9fb4WkR3iJzRzppnIA0SIKDCMnehCyt6Ge2TN9IjenHO32NgFWhB4aWEbs4rvYDZg/dppFo7FvRh3yb6zW4XxMcDzljTzTyKeZfukvnHjO7oXkUUV2+jUgdML/olr/BYSxfIcG+Ks7WmeS2tvjFRslDYuXKbUX7okKRUtDS1Bw5OsFcpNCU2SXcdMclYPUuAkEzEnjuOxYy5PX6WCTRAyb0rx9Sh7Qebi3yQWoSEfEEe/6XUILNKN5kLGT0uW5D4nwLmRYylV05t1ZP6ldDlAJdzUhKfHLAV7Kv2hi7086LENJ0GN/IiP9xI0IyoeNK+OEr9cvJpamJwlh15J1kGHxq5zP3dSzGnS//sgScrs1h6CMJBqP5McfDz9t+PJE4DtT0VNxj/3fqbEi3Ncg4TtAptAEIMDUzbFb4BOqQYBiwby7yywBeN/uJbUfhO/PfEXs5cgpDxB/tlOmVmUdhxwjx/Q=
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
client sends as FILE_SYNC or DATA_SYNC, and that NFSD splits into a
direct middle and buffered DONTCACHE ends.  It takes IOCB_DSYNC off each
segment and runs one vfs_fsync_range() over the whole WRITE.  Each
buffered segment then kicks writeback for folios that the caller's own
sync is about to write.  With the previous commit, the write that
completes a shared folio marks it while it is still dirty, so such a
kick also writes that folio.

Add IOCB_DONTCACHE_NOKICK.  The caller sets it with IOCB_DONTCACHE when
it writes the range back itself.  generic_write_sync() then does not
kick DONTCACHE writeback for that write.  Nothing else changes: the
folios are marked as before, and the caller's sync drops them.

IOCB_DONTCACHE_NOKICK enables NFSD, in a later commit, to avoid the kick
for a split FILE_SYNC or DATA_SYNC WRITE.

Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 include/linux/fs.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/fs.h b/include/linux/fs.h
index 5b3a100aba77b..bc79277c4bd02 100644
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
@@ -2700,7 +2703,8 @@ static inline ssize_t generic_write_sync(struct kiocb *iocb, ssize_t count)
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


