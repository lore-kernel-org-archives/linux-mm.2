Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC0A9606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:36:18 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id E10156B05CF; Tue,  1 Dec 2026 09:35:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE6A56B05D3; Tue,  1 Dec 2026 09:35:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CAE726B05D2; Tue,  1 Dec 2026 09:35:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AB2376B05CE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:35:40 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AB1E2A8DEC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:35:38 +0000 (UTC)
X-FDA: 85495662756.27.5DBDEF2
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf15.hostedemail.com (Postfix) with ESMTP id 7F09AA001A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:35:36 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=none;
	spf=pass (imf15.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796135736;
	b=KDVIWKZQbv+Qd1jWYtWTE04xScX+m4Bk1wgQoXV2QTQbcFUmlgayNosOuPNAEF8EXxGrEz
	zixmoxgUJ7vSEkDreKYhXYefzyk1xxhSctytqYTIzJ+7VmF12Naw0/pfXi3vtxo6U3XavJ
	QnOL/gUZrDjyiVFk5tIJh3/RctmVquo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796135736;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VqHNRpMmBb6Bj8xpyW6r4He0IHjzmwjAY09SSNXVEvQ=;
	b=td+vy/gmtlnRFd30HqeIv5hKT1IlfNSm4EzIfqVhc6bsr+JhcnKV/mBfrq38U971cb4VJ6
	WkQFgsrFQpgCjLREy5wzQG5DFnHxTGQaRi681+FIfrvzI59S3W4LG8dYHWOfr4vrr73ZK1
	RnG8vmzX9VYaaqJYeuDPWUJhi6AHkN4=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=none;
	spf=pass (imf15.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 4D9DC1F790;
	Tue,  1 Dec 2026 14:35:35 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1C7DE137C1;
	Tue,  1 Dec 2026 14:35:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id rOleODXbDmsHVQAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 14:35:34 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 2EDE65154B; Tue, 01 Dec 2026 15:35:33 +0100 (CET)
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: <linux-fsdevel@vger.kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	<linux-mm@kvack.org>,
	Mikhail Rudenko <xyzzy@yandex-team.ru>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	Jan Kara <jack@suse.cz>
Subject: [PATCH v5 8/8] ext4: Defer inode reclaim if it has preallocations
Date: Tue,  1 Dec 2026 15:35:10 +0100
Message-ID: <20261201143522.483168-16-jack@suse.cz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201105733.18997-1-jack@suse.cz>
References: <20261201105733.18997-1-jack@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2241; i=jack@suse.cz; h=from:subject; bh=5d0bhwSlVwQ2moUUqSxh3fmdkgNHJa3u6plV1bhKRNk=; b=owEBbQGS/pANAwAIAZydqgc/ZEDZAcsmYgBrDtswxLIOrynhOetNAORZ//kv7Z/0JZmP5nrti l805u8MRcKJATMEAAEIAB0WIQSrWdEr1p4yirVVKBycnaoHP2RA2QUCaw7bMAAKCRCcnaoHP2RA 2XuiCADqM1dFD4jvfGQEHEPTl7LHzQJuS7OIgSKeQSjIw2abnqZ8f/kO4CcWYKgqxBuR+B7yaj1 fr87J0dwmYFJrjCf6A9rZ0eopAGiGEu4FM0v0SPjJK92ZoeT5Mc1Jayh42iJ8xopDim8oRzdnBz CKzBgyW11RGVbtkdsIM79S5dLEJy88i7nFTmOhagvgP7+RQ3fbpEhzySPCC4ZwTkE3puiPuxnGq 7dq5Puk2e7JODH+QczCnc0e0iLj8lq3cyvfxu7zCUoJSaNLT4V2oQQB1b381NwJ//76wphTPPNg ZjBk0CgYOaeiIhwR3UpvShI8pyoL94qk72ip02yXKwbIkyIo
X-Developer-Key: i=jack@suse.cz; a=openpgp; fpr=93C6099A142276A28BBE35D815BC833443038D8C
Content-Transfer-Encoding: 8bit
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Spam-Score: -4.00
X-Spam-Level: 
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Rspamd-Action: no action
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 7F09AA001A
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 8xyopf7euktyrph1bdidf75cf8okhg8e
X-HE-Tag: 1796135736-661962
X-HE-Meta: U2FsdGVkX1945l5tcyqhSCCYI0ER8T2/TEIveoXShy2o4PN/jCm3tgQje07K37xucxJ45R0UrUxLGOeaefutnqY5ql+YveEbnRpKVSPcLtECN9Sd8L9wVmnTbm/y/oJ7DJL0siuPOabSqFPwA4xHnVYTd76x/fzEB0zzQAAgeHPmyYPRe535rzuWu2KJZhlc+4CehKQcE1F567Im0MgccWI/0M9L2MDk0QD2Fu7CJjTG7spNpbO+xz8rPsoEC49aAaW0H3N8Bkny4j7VMNjmmcjFQuVoW1GExzZY74H6gLB0aqQWaKID/5BLBnQDwk1PMY5u20d4R3L9S0f/SbRPwVZogpKfOtdOGbT8iqH6OcQ2NfTVH1oEl3quZzXIHGSpK2Xfh0VCekeliPUvt1lEHIej+Tq2ahT8jyMsvWftoNLiGswuhdWrLHrPaLKAptc94j+LbztA5MyeJigyLt8w/kkZBiRCax4PGRdEHvjIVPScRExd3PHGLYPaJk95cO9+4aHOk/5RYWmVzWgNsCrnanZGWisJRdREAEZWe2Z6tqSOWAaZ5RnoK6qNjl6fa7Xz2fkXGdZOcSKL4G8qy4PUCrWvFVVXTcxOirfBOWDSa9IX1dLB3MdQgIHyNKvzK3nOgJamrT1MlR5pq00GbXb1gHqzU7zlT6fzs0Y3faZJ7fUvWNIw9gmOROOG0fzYSwzWt3e4mvcuZfy7B05WgUjkkHIsyAN0jB1lcqhoQNpw6Db9k62M0wSmb+cAdog+IzpvAA8raxBZhSuD5rxtXY903rD7YBagC5+2XWIiNtbyyVucUJFxgmAikWl37LTMkV0KdPM0th3R1Um44YY/Kc/f+Z5JVjxgtlZcdva9oDtAZnco6PotesssNQTDPEPqV2+xXlsykoBMdoBEkVB3gxaJJ5ItndjlnKxrlfYdYsv2tq2Wr7tYdDWkgVNnNq8kekMlNmQOARl4WFkdNupA2tG
 WGzx4ay/
 +xP4QS5NkBpSUIC+/Zzt+7IllmBpXzvYCDg+MvFCLxsxkrBNy3CaUBlUn4oH/mpW5Jam98o/C5ldakbCMAb234n/qYAtVuw6gT3NDzbz0XNhVB3xcAL02m1aOY/oJntjEALrB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When we have to free preallocations during inode eviction, we need to
load block bitmaps and run transaction to modify them. This takes time
and also requires GFP_NOFAIL allocations. Mark inodes with preallocated
blocks as needing offloading of inode reclaim to a workqueue so that we
don't block reclaim for long and potentially deadlock MM subsystem.

We do the marking in ext4_mb_regular_allocator() to reliably catch all
the cases adding preallocated blocks to the inode and additionally when
adding delay allocated blocks (which will very likely result in
preallocated blocks in the future) so that deferred reclaim throttling
has a chance of throttling tasks generating the work.

Signed-off-by: Jan Kara <jack@suse.cz>
---
 fs/ext4/inode.c   | 9 ++++++++-
 fs/ext4/mballoc.c | 7 +++++++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e3129353d4ed..efc2f8ebe7ba 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -2113,8 +2113,15 @@ static int ext4_da_map_blocks(struct inode *inode, struct ext4_map_blocks *map)
 
 	map->m_flags |= EXT4_MAP_DELAYED | EXT4_MAP_NEW;
 	retval = ext4_insert_delayed_blocks(inode, map->m_lblk, map->m_len);
-	if (!retval)
+	if (!retval) {
 		map->m_seq = READ_ONCE(EXT4_I(inode)->i_es_seq);
+		/*
+		 * Inode will likely have preallocations which are hard to
+		 * reclaim. Mark is for deferred reclaim early so that deferred
+		 * reclaim throttling hits the task causing the work.
+		 */
+		mark_inode_reclaim_deferred(inode);
+	}
 	up_write(&EXT4_I(inode)->i_data_sem);
 
 	return retval;
diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
index a15285224cdf..d138c4b697b3 100644
--- a/fs/ext4/mballoc.c
+++ b/fs/ext4/mballoc.c
@@ -3113,6 +3113,13 @@ ext4_mb_regular_allocator(struct ext4_allocation_context *ac)
 	if (ac->ac_prefetch_nr)
 		ext4_mb_prefetch_fini(sb, ac->ac_prefetch_grp, ac->ac_prefetch_nr);
 
+	/*
+	 * Freeing preallocations requires loading bitmaps and running
+	 * transactions. Defer inode reclaim to a workqueue.
+	 */
+	if (!RB_EMPTY_ROOT(&EXT4_I(ac->ac_inode)->i_prealloc_node))
+		mark_inode_reclaim_deferred(ac->ac_inode);
+
 	return err;
 }
 
-- 
2.53.0


