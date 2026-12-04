Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B0BC606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbvPkXnQ
Received: by kanga.kvack.org (Postfix)
	id AAB326B05B3; Fri,  4 Dec 2026 02:39:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A5C986B05B5; Fri,  4 Dec 2026 02:39:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9240D6B05B7; Fri,  4 Dec 2026 02:39:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6A6366B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:39:07 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D15AC160207
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:39:06 +0000 (UTC)
X-FDA: 85505499492.19.2B8C5C9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 4BDEC12000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:39:05 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lbvPkXnQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796369945;
	b=i4yVVQu8LgTClx2OZY7g/qNvcWZchWrnLa5w6eWRl3HhRHHvmoB8Oma12r6cHKQZWIqbec
	jjyGzysiM9knryDM6ZnBQIdd2ocd230H2kwLm7biQnasf4K+JzVro5O8FCJdOL22owVgAY
	HbSXX4XKCh/XtJjvqE5ivsX/EpOCu2o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796369945;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QwQ2NFvGjIhj7Mz+GUb8m9xey6c3dAd2IeeSW7LMI7s=;
	b=44V4pnZp/i4gET6be+6qOODId16he8RJto13H7jkO7o/s42HVT+dxZSR7e1fbzfQCfF5Zp
	t6gAr/jq+T5M0S2RFIx02RP7t6A//SMkEHUXKQvvt8mcEOgq31sv+7WKkpvrFGeYaFzt4r
	jl/wKSNyZGhzDGKUZrqtCpwzrXyH+E4=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lbvPkXnQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DC00361ECC;
	Fri,  4 Dec 2026 07:39:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E2CB1F00931;
	Fri,  4 Dec 2026 07:39:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369944;
	bh=QwQ2NFvGjIhj7Mz+GUb8m9xey6c3dAd2IeeSW7LMI7s=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=lbvPkXnQ/UFWMGrKLhg5qiLQL/gGVTwxmKm6Ahs4CmpoeaicE19ASrUu2yk5A+iXD
	 SeHVGGwSLPHI+nQAJh6RrLkybT8LmfJURoKQfnMnsefp29YmGHgWuJj6V6Fehz9/XL
	 cPNBmkfNZLMCfsxYCxV5Yr4D4ACO+wL5FGjDUvtqgWONpjM7mrjFm/Ekg5HVVyR0tT
	 GIIKQHWmOZheDiUZqYW7klbTgVXPcCIx9saS4Pq3N80HIUsUfVzf8daeRnhuJxWCJv
	 z2pDYrHaUgCPBwOhZestsLfUYsVGjww3DjaibGzMzHWYSMwz7yV18dv5amxZqH4uru
	 NoNm84nCsTLWg==
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH v13 3/7] mm: expose WB_DONTCACHE_DIRTY in bdi debugfs stats
Date: Fri,  4 Dec 2026 02:38:52 -0500
Message-ID: <e44228a04ceeeea0458e086b857c121aa24b8a41.1796367526.git.snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <cover.1796367526.git.snitzer@kernel.org>
References: <cover.1796367526.git.snitzer@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ea7316j6gtuyog89bst4dq63eq6jmoeu
X-Rspamd-Queue-Id: 4BDEC12000C
X-HE-Tag: 1796369945-635024
X-HE-Meta: U2FsdGVkX1/KiDJqKLhRuUXD72IWo5HzEsMb72wQTpq0GOixUJcj0FaqsZlCp7eeYAnUcz9eMvWitlT4LJHPX++5ZeE678AV6PomKzirnKx+HyE6YE8I+2Gr4PUv24WiGTwqXH+oWWaMsi25/4JwH2tW7yjZmXmnebYRXR+DeVJj/dL0izMTFgFBZUp1d1PI4Bzi+hrxTj8j1MHdqa3Kv+7HXHzqUWVc2UP9+2Yf0iiWeMMvXl+Ld1PGL/rdoZ1wpxuxfwSXkIgPrSpyHFMh+O1UnfShsGwZbJUnd6YaZULCd7XkPRxaKq81hYhcAWM+Qdfi8q8nJFFwn4OtYh3x0eZp7mr34hYda9MjWXPhCOQS874/q8OzrOa+D69+/wWf3+QYgS/s8WKRya5WCPSqKS4aVVhu9++5VBw80L2A5T73pxVzXkYFNDmBi3MITaktxIK+vA47/8lAVnI1xKx/yEQOOGeQpSB51MfTlXQTLecVEbpha9f3py7vpO5dHAbR/CkeKI+nw6Vkn6zPtWJjKwKVqUUt/uHP1uVXzTvuKACi3Le2co0nb3zw1UKJ62QWLKFgU7K75Kf13kW3FWnbNrp790GyPKV2LfLMhSAwBMUeXJ+d/62D03bSCSBR95mNmZ/tqLNSqFisUJe2j5mj5lvJu27fGqyxw8EUcPCKO4bTSvyuXl945sexL4zcLM4QFSEYn4J6xHsog6zYPanj/51ZewLGlxZsdmr/XR4GDGJ6ycG+yd079u2+RhK6RmCb8DD8GIpZKmdvExPW241UsngJOED1kAzSlQPfNAaljCE0mhC+YK3MzPalAFXhnpoE1zsY0I2t2OMADQMD/ejRXNXDQQDHAc5Z/zXLv917cd6GAfo99unvmyxhdiywdc3wc1wEyYlPjffHnWkjXkqEzhlvppvYtBN/EjKJtfaFJcd5znNva5BRljwH7S7ZEigW4Z4y2z9s8+hwGKmwPXj
 hIKCrEk5
 frT1HQO/Y/Vovgj2owLaz6P2lVqPbnR0F6IBCoLTvhfn3tkURlPEkXVwqdutcsHINn4TVGvalshj59uPP0jYClCnexcmJrJgvYZm9PUkWSYAWh2wcgYxukJhbjrtFDpoB2EZR4dBkpOBzbXCkAhNdsbqddJ0qXIxb2D3KDchiWY0aBUOboAi5wQtIPq/MZAyDOzuypsTvmwpEDljbzwQIGUbNxXWC9WqyvVsUBchGLn/ULzmtR+ZsqethjcW43y9NoyKhu9xcLrjFnpYGp0CRYw2WIK3+lJcsXeaydfQL9enZoC6NJhswKtY3nc+7aS8GyRUWTqD9BxZqU4JdqaLSv0KznV4npVn6wlcyWLHNpCknqUYxKYUDn6Oqja7rgT+IR/lBGxSH+RQHd57dTtNA4mC2wh1gSPEf0GY7WsurnO4KEe0LtXujPnGfvHlKSH7kdTjqA5zQ7ZNuUrAXtDz1Pz8BCjgfkzHG9bYjq1nzjkexRyPiXCc783RQuzgdNw2KGfnD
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

Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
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


