Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2231606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 04:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFe/S6Dz
Received: by kanga.kvack.org (Postfix)
	id 0C9706B05BE; Mon,  7 Dec 2026 23:06:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 053166B05BF; Mon,  7 Dec 2026 23:06:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED2CA6B05C0; Mon,  7 Dec 2026 23:06:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5D00E6B05BE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:06:09 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B91391A0A87
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:05:58 +0000 (UTC)
X-FDA: 85519477596.08.BA0D5B5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 299CF40002
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:05:57 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BFe/S6Dz";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796702757;
	b=OESYC12hkyyGVTXB6HZ2o17zzcly/8RBa7b4VC8SQbkafBuzeZYw/vWvVAybT1pj0LhmDL
	EzG5VWuBLOIXYK/8omtHsDU3d+etrRuNj3MB3fNbLw3ZRDyntoofrdlL5h0LyrBdHRXMrO
	U28uhUT9nwSGfTYVod61yIBOl67EMo4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796702757;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rLJAafYICZUhw70TnEwiMlngkDDUwxR/x1cUky2khq4=;
	b=Yl4REkfqu9iPKmv35dTEdvSsexhwg87Npe+nAm482O7JXQg+CYNSkw0OpyXQwfSkz4pshZ
	AvvWccs474DPZgpO9FIPudN+UPp3WC0NcvuYE6Xg5d+hZkkmsw4UeBgvywbee2ZY1OVSXh
	+4ZtXBe6F21sjZxJg7DA5OZ3iJSnMlw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BFe/S6Dz";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B8B6C601DC;
	Tue,  8 Dec 2026 04:05:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B5881F00A15;
	Tue,  8 Dec 2026 04:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796702756;
	bh=rLJAafYICZUhw70TnEwiMlngkDDUwxR/x1cUky2khq4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BFe/S6DzhlJvcWM3clEs0SnYY059zdwK9ZICieAGX7sBcPNN1MPGuVbId0PbZ3Dm7
	 Y9CGsN2IfYVX1RQuvLQIWqqL8DAsfjT+6L6AEG3FURPQnWLP1K4hNWfOjko8Dk6xFX
	 gCrB6TzSnfUZSSJOy/AaPhWJIOPLer4y1x30JFxq11UfIGjYj/S3fu5JjbarxQyee8
	 yUiqwUgm4uxCJXe1AG7fV3DDpMpK/dx/pKAn2Lezq5Fp5Nuk9N9AeFhd/5nf+afMzS
	 LrMRLmXawZzs5oxkl+4Ubz7/PhDrekzStW70SvIq5ipG1oatQJ2tk8v/6N3Zx7/8bl
	 al2Uy7YvGFd8Q==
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
Subject: [PATCH 3/5] mm: expose WB_DONTCACHE_DIRTY in bdi debugfs stats
Date: Mon,  7 Dec 2026 23:05:44 -0500
Message-ID: <20261208040551.94273-4-snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261208040551.94273-1-snitzer@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 299CF40002
X-Stat-Signature: m9aafn9fhngjei66m9gteehft1ud8xpq
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796702756-682707
X-HE-Meta: U2FsdGVkX18KSI+c0tIeS/s7XfZlSt+6j1LSPgyR3eangpbRublEOwgj7cIBPPsMObXLfK1GnJoXfjQRpwkuLR7mWFC9ITpdbQSuF7Vm6v7sh1wX7QcmWFuEofCefyTMZRNQVM7C5HDIKdzlgo1D/WM+CA48EyOYVll4HVq1uZNDH6m4+1QfxDLlxD0Hac1LAZ5zSByIvrLg23FZl2bSIU5QdllQKlwQUTyG0QUb6Bf2o7cblBI/2k1vAXJiIaeGafA/2AQThZ/+fFWOvz3hWv2RGOxdxdaAlY4BiNmbprUPCXHxOmqV4J6gsqi/9p7j7cAQd6HrsRsWlMupNd3RyypyXaq4IMG9OhB9Njwr5FVIBD9vmkdoXDtWrnxsC6DKJxdvQpt/bwHJCxN0Y4BU43mCWalAmfjahMzTRP5hoFLi5zgvMAv7Vgunh9dJNxEeCeFKjGPKfGrHBioKSa6KufLSStBC9pKtH9FutLICkNIw9hj02KsQfdbaHs7p2k8HHUT+U5vewwzvMAgnjkTnYEOQotBZsq3n8n++KWpcW07nMZLw91c/EXoOPPtSdyWuKi6VX///UTenPVZZE0zBsGT0kHCjCy6AoczUHx7XodnNMJAHXBDyLl09SgJUnxH7ABy6wSmVzy5c8GJrGlYbzqDEObadvn9k6ahbg95OQBfg5SYFDs8JRVlN+10dQYXvo6XntsFtH1Tbyxoj6KDn7Tull6qyYJZ1LfIw4CDizFSaIEVcR1ZgwNoqwO9kIYIpbRaYv6essOQ+kb/J97Zv9ywTefNS4HItXzoXeexHAb5e7rQPzbNE3/VeB/qDm7aysvuQmdB5zqHWy5hYDcnvHxjYTyCMlumHZ6qWU331PKI8wkZq0LzPxyPf7nbI3HBFvd7bCoLb4VNdkI3WrbR9F17yu106E5tKvjAZfz4CVVxsNaWj4U/D++hVqQfnGidAKB2JkHlcl48FVBQPLCe
 0fZIO2AZ
 nPkjadMJw5dGx0tqS21rCClN2mqHU0rTS6BOn6jqLoqG4aB3MiBbJrykErEm6sHz7SEJBe/aRLDcIVe3g0inUCb3ZXxQkPp7kYiu97xPniWsCnLhpksXhzPPhhxcAxeLWbsj7oVC9zfuiuiJVp9WfcEidXxilcgC5idXmCHlXgE/9yVgyJMda58+rTpQs+IR4yqhaVArAPQezgCm3MmdxFLzO6dQQoiNedI5w/erdedj0JOdQZ92h+jlvSoaRvzC+svpBt2eNycUMSFUCbfshYmalCVQGjoQj9cuQwEijmq5ZO74OonN7xWNX6szzDvkLtUlbvkEZFkYEndZF05OGjlA7vcIKt3oV6OAHD3qno3kOsBjGZaYee11tR4Xr6mmknZko3FiQ9HdKfn5CJGKi9ygqhkFF8vKua0wL9gqvvEGfypc4KVQnvwBGF03fVhaci6kp/DO+ZB2TNRRVRXqy+naY/Dp+TDyM5ORUdS5yngqCWJ+55QtwnVSOtoA8Cu9coHTK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The per-bdi_writeback WB_DONTCACHE_DIRTY counter drives how much the
flusher writes back in response to an IOCB_DONTCACHE kick, but it is
not reported anywhere, so the DONTCACHE dirty backlog can only be
inferred from MemFree/Cached movement.

Report it as BdiDontcacheDirty in /sys/kernel/debug/bdi/<dev>/stats
and as WbDontcacheDirty in the per-wb stats, next to the
Reclaimable line.  Use wb_stat_sum() rather than wb_stat() to fold in
the per-cpu batches: the flusher targets the summed value and small
backlogs would otherwise read as zero.

Reviewed-by: Jeff Layton <jlayton@kernel.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 mm/backing-dev.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/backing-dev.c b/mm/backing-dev.c
index fad1495d3b200..a09c21759fb9f 100644
--- a/mm/backing-dev.c
+++ b/mm/backing-dev.c
@@ -46,6 +46,7 @@ struct wb_stats {
 	unsigned long nr_dirty_time;
 	unsigned long nr_writeback;
 	unsigned long nr_reclaimable;
+	unsigned long nr_dontcache_dirty;
 	unsigned long nr_dirtied;
 	unsigned long nr_written;
 	unsigned long dirty_thresh;
@@ -78,6 +79,7 @@ static void collect_wb_stats(struct wb_stats *stats,
 
 	stats->nr_writeback += wb_stat(wb, WB_WRITEBACK);
 	stats->nr_reclaimable += wb_stat(wb, WB_RECLAIMABLE);
+	stats->nr_dontcache_dirty += wb_stat_sum(wb, WB_DONTCACHE_DIRTY);
 	stats->nr_dirtied += wb_stat(wb, WB_DIRTIED);
 	stats->nr_written += wb_stat(wb, WB_WRITTEN);
 	stats->wb_thresh += wb_calc_thresh(wb, stats->dirty_thresh);
@@ -125,6 +127,7 @@ static int bdi_debug_stats_show(struct seq_file *m, void *v)
 	seq_printf(m,
 		   "BdiWriteback:       %10lu kB\n"
 		   "BdiReclaimable:     %10lu kB\n"
+		   "BdiDontcacheDirty:  %10lu kB\n"
 		   "BdiDirtyThresh:     %10lu kB\n"
 		   "DirtyThresh:        %10lu kB\n"
 		   "BackgroundThresh:   %10lu kB\n"
@@ -139,6 +142,7 @@ static int bdi_debug_stats_show(struct seq_file *m, void *v)
 		   "state:              %10lx\n",
 		   K(stats.nr_writeback),
 		   K(stats.nr_reclaimable),
+		   K(stats.nr_dontcache_dirty),
 		   K(stats.wb_thresh),
 		   K(dirty_thresh),
 		   K(background_thresh),
@@ -163,6 +167,7 @@ static void wb_stats_show(struct seq_file *m, struct bdi_writeback *wb,
 		   "WbCgIno:           %10lu\n"
 		   "WbWriteback:       %10lu kB\n"
 		   "WbReclaimable:     %10lu kB\n"
+		   "WbDontcacheDirty:  %10lu kB\n"
 		   "WbDirtyThresh:     %10lu kB\n"
 		   "WbDirtied:         %10lu kB\n"
 		   "WbWritten:         %10lu kB\n"
@@ -179,6 +184,7 @@ static void wb_stats_show(struct seq_file *m, struct bdi_writeback *wb,
 #endif
 		   K(stats->nr_writeback),
 		   K(stats->nr_reclaimable),
+		   K(stats->nr_dontcache_dirty),
 		   K(stats->wb_thresh),
 		   K(stats->nr_dirtied),
 		   K(stats->nr_written),
-- 
2.52.0


