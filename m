Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1B8F606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=KeS14ekI;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Zp0l+vZe
Received: by kanga.kvack.org (Postfix)
	id 22A626B05D2; Tue,  1 Dec 2026 09:35:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D8EE6B05D4; Tue,  1 Dec 2026 09:35:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0EEE56B05D3; Tue,  1 Dec 2026 09:35:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D26366B05CE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:35:40 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C372E120EEA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:35:38 +0000 (UTC)
X-FDA: 85495662756.11.C4983EB
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf05.hostedemail.com (Postfix) with ESMTP id 85B39100004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:35:36 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=KeS14ekI;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=Zp0l+vZe;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796135736;
	b=fIYbBSNfpmM7AUMowPqUeHmp2rYcXy6Q8KpgGL2LLGYPq38SPgzW40gGSbnW/C9pOCqEao
	2nrPDmwQRL0BVB4a5ST98rMaVrvGBgf1yGElnIkrieQ1wI3MijxFHIFWl8JzeC7MA8yCTO
	4SZ+Hkyz8lDLLES1WiHLpTvKH6SRRSA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796135736;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AuPY6JU7oib2B7eIBBihTTAwyyTcJ+CpBfm6TG62B7A=;
	b=kLAUCt1Azwf/i1hN1+WWn7EJ0KsDF8QBF/KZh4MfnYUaCdwBVROZSqQwScb2VCDduWMY4B
	MyKd0wjXIKQleX6QHk/EPrL+T1/VUG6SuZ7u4JyZt2LpPKtH28awoYvx2XT/O4bTsoBqmj
	dQzL78tCGDudfjxXhXMlu865Jb+HxrU=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=KeS14ekI;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=Zp0l+vZe;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 0BD5A1F76B;
	Tue,  1 Dec 2026 14:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796135734; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AuPY6JU7oib2B7eIBBihTTAwyyTcJ+CpBfm6TG62B7A=;
	b=KeS14ekInsq6lASYn6/CMW3xwgfNP8u8qZxPNt/S8TxGuYarvOnKcahnOwnAeTCRUlrsfB
	faIkoQwQhgm1/8t5zHpiWUJRnLWtsFkJ5XN7n2m8kja6U9gJroOc1C8piEYYtIVz+W9w4W
	Tc8NKV8avAOwDh4jc/o5x1YRYvhlC/I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796135734;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AuPY6JU7oib2B7eIBBihTTAwyyTcJ+CpBfm6TG62B7A=;
	b=Zp0l+vZegRbgYZfsupYWWddTK/izc7LgpUjIyT0ASgAjmetn8dzTfWAQP7QH0IeAIQq5Mx
	aODh3yAwyWME3rBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id ABD681352B;
	Tue,  1 Dec 2026 14:35:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id p3knIjXbDmv2VAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 14:35:33 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 0D2275153F; Tue, 01 Dec 2026 15:35:33 +0100 (CET)
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: <linux-fsdevel@vger.kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	<linux-mm@kvack.org>,
	Mikhail Rudenko <xyzzy@yandex-team.ru>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	Jan Kara <jack@suse.cz>
Subject: [PATCH v5 2/8] fs: Fix inode writeback list placement for switched and redirtied inodes
Date: Tue,  1 Dec 2026 15:35:04 +0100
Message-ID: <20261201143522.483168-10-jack@suse.cz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201105733.18997-1-jack@suse.cz>
References: <20261201105733.18997-1-jack@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3886; i=jack@suse.cz; h=from:subject; bh=gEDzytAMDuRNBUrlRluD2lHeySDhLvfQOL6NR/jSrH4=; b=owEBbQGS/pANAwAIAZydqgc/ZEDZAcsmYgBrDtsrSW9kHw3u+63iUjUMjkc18vT/ehBFPSicL ZuzrySs94aJATMEAAEIAB0WIQSrWdEr1p4yirVVKBycnaoHP2RA2QUCaw7bKwAKCRCcnaoHP2RA 2UogCADAZ0SA4u683ZU7gr2nLrzutGQVAKtvPcZLaabW3pSihtbjo36PLm59WatVNScENhaMb4D abGJHBMWsMZbzWF7qJVTi8umhsY4QOhJBmcBkDEF6jinCQx0JJ/kmbcX65P6kCkvW0mmk24RT34 KMcd9/EQOtVb0SWnw8E+ig0gODBp1MfmH4m8KPD/2tuyYKWdor1IycoK/HxDzL+cn643staX5Do DG1vXz6eXlgcNqmbw23SRpbkqunYr5AqUB7XJZDe7UKOZySuSmOHB5USdX0mmqi1TPo7lg6wa0/ 04J+6grvZcGGWGksD9Y3/KbppzE+a/8qGQzHLl4JGFOZAOKG
X-Developer-Key: i=jack@suse.cz; a=openpgp; fpr=93C6099A142276A28BBE35D815BC833443038D8C
Content-Transfer-Encoding: 8bit
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Rspamd-Action: no action
X-Spam-Level: 
X-Spam-Score: -4.00
X-Stat-Signature: rwik4hwcu7c6ad4x6trdfrqszqxf63pr
X-Rspamd-Queue-Id: 85B39100004
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796135736-961974
X-HE-Meta: U2FsdGVkX1/fJG0SZRMMNwVenuM7bFveHNz6bEBtVMVAOY2Y9NXvYCyKjPTDK5Y0sdwJ/CMMSVuTeGKyC0QF/sHpJAVMcsyCOABArsfS2hlc1+RtEq2LFwCto3Kon4ZN9MMEgP+3FsbrNaGGT53Mjma3RuIU5+14gt2dkGPxHFymPgY+hvbaRlO6SEClp+cBtIdtro/b+VegCHsafLYq+ogjS4uS1pZwoTeH2Yuf8GuGE42z8ak3+1r/CwaG5xaxQebz0pbAsj+uEv6woxDvZ5dYhwTkWKwBOi5EzFMRCwZ2hB6NrdPDwqKi3bco8un0auPrAaWaSdKC2FVeSaV2g9PspRiPTWRZO/DTj9LNXa1B2QK80EFnp4WsTXZccrpg/x6oOCUjmZsJrY77oeA0dk9xG3RbbcVp2P6iFc6m2885xyY4K0b8ABuSNKmI4DZlTtvu0eXxzYYaQuROYwSP6+YdCgPjzDIms859NAjuzWTF2x/ozIfUdh75NPP9MkNV0kQKfXNm3xgoEAPc9A/3pbQJW/s2zXkIdrpff6s/hvykkuUuCvS02+6pO2uFaB0uHJiUgn3rbacQ2+t4Te3+/LrOwfE7DYcDo+ItbH4bTt7CWaylrkL8b/q9c4PAyM7nZT/lls7Ysn9O9zxYhI8pyQv5yXTt7j5WxW0En6YGyRcwdab8vOc5377HePBquGA/N4DGUWSlTceWj69aNFgAm+/xm868WiGim/EXrNsjipA1X/k7UXzHQgFQa1J250WsxZeWMrtGx7L1uZ6/lJKaBYlTOlUR6t4UzY/sSynGq6phrOFwxFH/VM2H3BEzrqyRUQB3MFZyZ+pCibOWX9Pgz4DE5sncEFRiCV77fvrsXKEN/E00Fy4hKJm+PaSgqOr5Osz+4Li+NXNdod4zEHHzCg88xCxle2W2SXFyOB5XUKUrq1F8Z7PHBSQyhVdjplg+leldVSz33KhdgY5ERXj
 LnJVE4T4
 tiu+SdWbY9fjyGwA1HXtm6c/2IwVoO0IXpARMUACOYZOwQQr+Ztfn9hWHsonADHdMuJyuiA0YIVEWobdour+HNE2f4Mi+TcPCxv5PTVaG/qubT742wmI8b1xQ3PI0yh3VAen9BZG7nwT3nMWQxY2NpEKjVAjxudRce3QABfn6R8QhjD4DOBR/uvT/kNXKAmSTzZYGslSibfLQsGBQXfsiXSqZX6zytXUP6J5quNipG7lYSfR0oLRbmuRGEGIkvuPMxLLIMrWNIqbM7ahIbbaa39IJ7j/NXV65KQmjCO2FZPAQHDq0KPA5+oIHpGxhq9QwzfqDR53iqkUfvyXkTQLAkOb94FxIzhRgdlcu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

inode_switch_wbs() places dirty inodes to b_dirty list even if they have
only dirty timestamps. This is somewhat inconsistent and furthermore
when writeback runs, it queues such inodes, __writeback_single_inode()
does nothing for them (timestamps have not expired yet so they are not
synced to the inode) and so their dirtied_when is only clobbered again
and now they end up in b_dirty_time list. Similarly
redirty_tail_locked() may place inodes with only timestamps dirty to
b_dirty list. Fix the code to place such inodes to b_dirty_time list in
both cases.

Signed-off-by: Jan Kara <jack@suse.cz>
---
 fs/fs-writeback.c | 50 +++++++++++++++++++++++++++++++++++------------
 1 file changed, 37 insertions(+), 13 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index 65b1af2879e8..ec65ec6e48e7 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -416,6 +416,8 @@ static void bdi_up_write_wb_switch_rwsem(struct backing_dev_info *bdi)
 	up_write(&bdi->wb_switch_rwsem);
 }
 
+static void redirty_tail_locked(struct inode *inode, struct bdi_writeback *wb);
+
 static bool inode_do_switch_wbs(struct inode *inode,
 				struct bdi_writeback *old_wb,
 				struct bdi_writeback *new_wb)
@@ -481,15 +483,12 @@ static bool inode_do_switch_wbs(struct inode *inode,
 
 		if (inode_state_read(inode) & I_DIRTY_ALL) {
 			/*
-			 * We need to keep b_dirty list sorted by
+			 * We need to keep b_dirty[_time] list sorted by
 			 * dirtied_when. However properly sorting the
 			 * inode in the list gets too expensive when switching
-			 * many inodes. So just attach inode at the end of the
-			 * dirty list and clobber the dirtied_when.
+			 * many inodes. So just use redirty_tail_locked().
 			 */
-			inode->dirtied_when = jiffies;
-			inode_io_list_move_locked(inode, new_wb,
-						  &new_wb->b_dirty);
+			redirty_tail_locked(inode, new_wb);
 		} else {
 			inode_cgwb_move_to_attached(inode, new_wb);
 		}
@@ -1542,9 +1541,28 @@ void sb_clear_inode_writeback(struct inode *inode)
 	}
 }
 
+static void move_to_dirtytime_locked(struct inode *inode,
+				     struct bdi_writeback *wb)
+{
+	/* If the inode is used, move it to the tail of b_dirty_time list */
+	if (icount_read(inode)) {
+		inode->dirtied_when = jiffies;
+		inode_io_list_move_locked(inode, wb, &wb->b_dirty_time);
+		return;
+	}
+
+	/*
+	 * Inode is not used. Expedite writeback by moving it to the head
+	 * of b_dirty_time list so that it can enter LRU and be evicted.
+	 */
+	inode_add_dirtytime_head(inode, wb);
+	wb_io_lists_depopulated(wb);
+}
+
 /*
  * Redirty an inode: set its when-it-was dirtied timestamp and move it to the
- * furthest end of its superblock's dirty-inode list.
+ * furthest end of its wb's dirty list or dirty_time list if only timestamps
+ * are dirty.
  *
  * Before stamping the inode's ->dirtied_when, we check to see whether it is
  * already the most-recently-dirtied inode on the b_dirty list.  If that is
@@ -1566,14 +1584,20 @@ static void redirty_tail_locked(struct inode *inode, struct bdi_writeback *wb)
 		wb_io_lists_depopulated(wb);
 		return;
 	}
-	if (!list_empty(&wb->b_dirty)) {
-		struct inode *tail;
 
-		tail = wb_inode(wb->b_dirty.next);
-		if (time_before(inode->dirtied_when, tail->dirtied_when))
-			inode->dirtied_when = jiffies;
+	if (inode_state_read(inode) & I_DIRTY) {
+		if (!list_empty(&wb->b_dirty)) {
+			struct inode *tail;
+
+			tail = wb_inode(wb->b_dirty.next);
+			if (time_before(inode->dirtied_when,
+					tail->dirtied_when))
+				inode->dirtied_when = jiffies;
+		}
+		inode_io_list_move_locked(inode, wb, &wb->b_dirty);
+	} else {
+		move_to_dirtytime_locked(inode, wb);
 	}
-	inode_io_list_move_locked(inode, wb, &wb->b_dirty);
 }
 
 static void redirty_tail(struct inode *inode, struct bdi_writeback *wb)
-- 
2.53.0


