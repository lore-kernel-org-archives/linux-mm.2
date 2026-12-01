Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7BCC606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=UsheCFCJ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FpM7WhPq
Received: by kanga.kvack.org (Postfix)
	id 1DA6A6B05C4; Tue,  1 Dec 2026 09:35:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B1DB6B05CA; Tue,  1 Dec 2026 09:35:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 079E76B05CF; Tue,  1 Dec 2026 09:35:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7F3F36B05CA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:35:39 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C68081A0DEF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:35:38 +0000 (UTC)
X-FDA: 85495662756.14.E22F314
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf01.hostedemail.com (Postfix) with ESMTP id 8A7B74000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:35:36 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=UsheCFCJ;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=FpM7WhPq;
	dmarc=none;
	spf=pass (imf01.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796135736;
	b=GkjG58BsuuJmi28+Z4pwpkK6yxFDMWmdPRD2tL52JQpz7deod4CdXQ9l3xaJYliucjCfjV
	D8xnAKN4ZBviro94KcJyzXL+5Hf+x+BImM8qJP++A7beU1m+FYvXF00y2IDcthfjkCRgez
	AsfenaGzmOO/pP3QIX+o71bigs4J0YI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796135736;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F8rZXwgteqbZbs17ttmtOi9dk6Yv88pwn4UCPhm5Pu0=;
	b=XkJ+DwavC3uShoOt/CHszNkGtLGYojcI1OGCI4CnUqsQVcM1xs7kjTfQejzGoeE0bTJlEq
	eNwp6aLczYdO7ZtomztYniPnoU6a75kVRaaZQOPyK3gCi7+ulTvukbvUEFCglOr35V0UsT
	zxKXzhKtni/7OFJRBar0blbf61lI2Sw=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=UsheCFCJ;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=FpM7WhPq;
	dmarc=none;
	spf=pass (imf01.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id C33021F766;
	Tue,  1 Dec 2026 14:35:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796135733; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F8rZXwgteqbZbs17ttmtOi9dk6Yv88pwn4UCPhm5Pu0=;
	b=UsheCFCJrYBa5Ya1DNM74GjjJ9eQnU9+LithwKo3Fg+CsFZIbQCP6IO3KnNk8+JolFidmz
	xbFPDWVdNfY3J/mPSyh0wtnjGvTX3O9VISpoNSJXfmTWABpV6rwWsB9DmlqCdt6lYtMNtC
	1MPSyv4GOs+hxIvdrFao1sPlpgjIqSE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796135733;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F8rZXwgteqbZbs17ttmtOi9dk6Yv88pwn4UCPhm5Pu0=;
	b=FpM7WhPqsIZFJpKkZw/1uX2UecrHiNfksdIAomoCMrVmHE7DI4xKYivPG9Hd2Bs6KXvZXq
	f44ALr7SphAZsWCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9B3E013505;
	Tue,  1 Dec 2026 14:35:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id qjlQHDXbDmv0VAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 14:35:33 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 065595153D; Tue, 01 Dec 2026 15:35:33 +0100 (CET)
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: <linux-fsdevel@vger.kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	<linux-mm@kvack.org>,
	Mikhail Rudenko <xyzzy@yandex-team.ru>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	Jan Kara <jack@suse.cz>
Subject: [PATCH v5 1/8] writeback: Fix missed lazytime flush
Date: Tue,  1 Dec 2026 15:35:03 +0100
Message-ID: <20261201143522.483168-9-jack@suse.cz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201105733.18997-1-jack@suse.cz>
References: <20261201105733.18997-1-jack@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1480; i=jack@suse.cz; h=from:subject; bh=tLXfmzOP5aDRq6/jjTuDwN0YV3g4qhMuQ+lBEQh65LU=; b=owEBbQGS/pANAwAIAZydqgc/ZEDZAcsmYgBrDtsqDckjefXnIPfvqV9LY2Om2mltH57I/iZxn kiceOSv+1CJATMEAAEIAB0WIQSrWdEr1p4yirVVKBycnaoHP2RA2QUCaw7bKgAKCRCcnaoHP2RA 2Z0RB/93eSqa3j4Gq2fwHC0sKn7DKGqArbRnpNLUfHwwfAOi5Eyvd302Z/lFYcAnHKcokTUrYPH hGsH9YqE2Ua1ExCBOlyw0vgsOznTP3yxfb4Byp/mu0odhx3FlquRXwD6FItDQ/Ctr1VsEa2lsMs VDAeqBUD/PS81R3fgTAOUd5efz1LGUrLQpzxgL4+bWCf4Rjfww/d/sOnfqiE24necZQcpz2Z+3a wGauSkwYXCKL3vg2bZPnBjeOg3ATtGN597Btszr8+CWlUXt+OfFlr0Udom3JVf49iSNCq9d7dZh ffuK4Z/wSdsTNt04tJtd5B7DWAnuCEwiBk5z+YBJYKIWtpKA
X-Developer-Key: i=jack@suse.cz; a=openpgp; fpr=93C6099A142276A28BBE35D815BC833443038D8C
Content-Transfer-Encoding: 8bit
X-Spam-Score: -4.00
X-Spam-Level: 
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Rspamd-Action: no action
X-Stat-Signature: wjqoq41br6afi8oynew375nk5qo97mfg
X-Rspam-User:
X-Rspamd-Queue-Id: 8A7B74000A
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796135736-822173
X-HE-Meta: U2FsdGVkX1/J3Jt/NzmCmnwe/KkeLp9cIwwQ39VN9GYWO38bIDPXV0UBp9ngoGwAHcwZMeKfFwfZRBvNAc9APyRuyuPO+CwihCuRcJ0IT1scRyR+sfPQ25sOiDfbV1Zwo9lZpzZT4ZsYjbIyTjG3mrILN3vX24vdXRkCtd4InjkFdswW1APiULJ/VO677v58O26EL5oOHCwn5tu6Z1jbH+edKhKYxIJ0vkLFTTNXQxkqJB/zhKIkoJOnF+38mvEYtpj216TxvOrCo+Muze5QHE5sXHfqjYil7P8XTTPDs2F0TJkHCuT+0kCn9hSFt6tvMrsUG82LY9O8DLFeVV+urY2uILun1jldxBqFUUjPEBxwlzGO0J3rcnLpdW3n3qeaC7QjTZi1Kyy9tMqWVvVjNeobQt0hdXO0/0OqZGMughCO4lPM0e+z4VAqpxqpNsgKVv9yC5nHvdOfwUd092xyQhtzAFXQc2FNow5iIxOEwOY50vzxKEhxR8wnHZoOPemH2RYmTwYvYuhNKg5tCDZWUkzgHaZUm9Mtl8LuWAb/kTFraz6lXtAVOaaDT/Be2UGxv2wl+slGFSfOpWQ5SqSX2PqJyGhRia856IAP2v6S5X789mKzwFE8iYs742IedRu8bKn5pFLMA/H6h7YnVJigej47s7h5Hy2oyc48K0w5P57DI6WJbou+m7Ua5QjhwCL9/3UpePTHgHbYhjBoBJCA4EbOW11cx68KqnuA4Do2xuV0VZA+7ZY53z0zTpOEg5mbvZc4uuwvH1a3JXPM2eh7Pn2blmaKcVV0Pwzm1iLXgPLmlFIxmDtFw7rI9u9s3O1ahXhRyAPm9LyUEHK7zQS+fR3uhqoSlEmnscZBeEOp3Rt6n5Zoa/2IuC0eUSGTuZvXmOCYqQf7DnsnvGqd4fsWJNDuFA1m1N6aJmmTgnRbPzHuiXMCyjMadfX1ruaqpLIYQxRfmczkSqSt3oDom30
 hQAMG3fs
 8KRwY8Iw3n0ZaWM6eCjuFJ6VDuyjrRZDad4Z0huQYhby+1/9qGE0ZEH07i3BeCbdahumQFLjaxwuGD7eCrZTvMSW7yf+PGyVDvT8exD/7F4/pbDZ62IA9het4jKilaEKADQ/7pCYA6Znt7cw1TrZlpLKSz5c9VVAbA5cynZlrfgVKd/mSkCXlHJJQEYmBY0rncd5JAXDnsIOTMND5FI8B7beJrIPq2f1XxejP1ShiGvzECKvCSK2AdJ1kVfHHGEM5chLrHftU1UUzObXqLBdjLVN4Ybpr7gyBtxR98XSaT6xbQlhnurxPRpmdRbNPolpH3xX5PmP5Mu8x1PJRBlhuOjbVDb8bTVN5DqXm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

move_expired_inodes() moves to b_io list inodes which were dirtied at
current_time - dirtytime_expire_interval or before.
__writeback_single_inode() however calls sync_lazytime() only if the
inode was dirtied strictly before current_time -
dirtytime_expire_interval. It can thus happen that inode with dirty
timestamps gets queued to b_io list, then fails the check in
__writeback_single_inode() and as a result is just placed back to
b_dirty_time list with a refreshed timestamp and so timestamps aren't
written when they should have been.

This is a very difficult race to hit in practice but changes to how
dirty time expiry is handled on last iput() will make this much easier
to hit.

Fixes: 5fcd57505c00 ("writeback: Drop I_DIRTY_TIME_EXPIRE")
Signed-off-by: Jan Kara <jack@suse.cz>
---
 fs/fs-writeback.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index de77b6bc1dc4..65b1af2879e8 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -1910,8 +1910,8 @@ __writeback_single_inode(struct inode *inode, struct writeback_control *wbc)
 	 */
 	if ((inode_state_read_once(inode) & I_DIRTY_TIME) &&
 	    (wbc->sync_mode == WB_SYNC_ALL ||
-	     time_after(jiffies, inode->dirtied_time_when +
-			dirtytime_expire_interval * HZ)))
+	     time_after_eq(jiffies, inode->dirtied_time_when +
+			   dirtytime_expire_interval * HZ)))
 		sync_lazytime(inode);
 
 	/*
-- 
2.53.0


