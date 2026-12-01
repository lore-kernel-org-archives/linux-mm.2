Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23084606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=spNxMleX;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OOHZR6wR;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=spNxMleX;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OOHZR6wR
Received: by kanga.kvack.org (Postfix)
	id E8C4E6B05BF; Tue,  1 Dec 2026 09:35:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D4A576B05C8; Tue,  1 Dec 2026 09:35:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC3E16B05CF; Tue,  1 Dec 2026 09:35:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 842236B05CE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:35:39 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CBB04A8E56
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:35:38 +0000 (UTC)
X-FDA: 85495662756.16.858C11C
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf20.hostedemail.com (Postfix) with ESMTP id 84E161C000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:35:36 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=spNxMleX;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=OOHZR6wR;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=spNxMleX;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=OOHZR6wR;
	dmarc=none;
	spf=pass (imf20.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796135736;
	b=26cQ8wGIgZBPhL0zUkC486rLJj5yl44uKAZTNmByz+M1VY0DdZR4lbrGeLWAUlW7CWb8Zy
	XzNInb+CX5mkLIddbUew/ch7k7ZvyVNv5iSwfX/A5sSb1qXrYIgtq1CHLnwI7GCyKcpu6D
	thJX1peHBRS8vEbvfoNmcod3Y7nLQdY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796135736;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YoAmIVyUDe8BYJE4pxTFv1rdo8oyz463pzX2HX/h5W0=;
	b=Tc4/PClg2nekCMChNwqjvLwKwyM6zovyr6kxKlrJX1oi+bGL9GoUOS5T1SYoKKXEYbifFO
	Kjs5Rt0cD7h9Psqb3FfwUly1JtxKZaF1+l4ii2elTTan2bngkoUUTIaA3Tw7fhgYZw7Ubm
	FsqkjFe6JHpApatFAXCuNe5Ot/YgVzo=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=spNxMleX;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=OOHZR6wR;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=spNxMleX;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=OOHZR6wR;
	dmarc=none;
	spf=pass (imf20.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 3A3E6222AE;
	Tue,  1 Dec 2026 14:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796135735; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YoAmIVyUDe8BYJE4pxTFv1rdo8oyz463pzX2HX/h5W0=;
	b=spNxMleXQIF01RG3zwJxFsvqPrFC/E/1XmZWSBFGqdebdSpVNeH3zHjIBZI7nrCs16tkEf
	Bce3IolkdeG/Dkv8XnIfR7giFgsYMqrrkZFLbIB9TakCtf9iRl7GW5vij3uRubuacMQVWy
	1CHi8NwINO4MVF7YSlVtARPGGDwn2c0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796135735;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YoAmIVyUDe8BYJE4pxTFv1rdo8oyz463pzX2HX/h5W0=;
	b=OOHZR6wRjuzvcrRtJyXJajmngl6RG1dhojCJfX9/1oj2TBzb7m1TqW71WQ05ZwXc7ZQ69R
	YJC+3S7uo5iF67AQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796135735; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YoAmIVyUDe8BYJE4pxTFv1rdo8oyz463pzX2HX/h5W0=;
	b=spNxMleXQIF01RG3zwJxFsvqPrFC/E/1XmZWSBFGqdebdSpVNeH3zHjIBZI7nrCs16tkEf
	Bce3IolkdeG/Dkv8XnIfR7giFgsYMqrrkZFLbIB9TakCtf9iRl7GW5vij3uRubuacMQVWy
	1CHi8NwINO4MVF7YSlVtARPGGDwn2c0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796135735;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YoAmIVyUDe8BYJE4pxTFv1rdo8oyz463pzX2HX/h5W0=;
	b=OOHZR6wRjuzvcrRtJyXJajmngl6RG1dhojCJfX9/1oj2TBzb7m1TqW71WQ05ZwXc7ZQ69R
	YJC+3S7uo5iF67AQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0325113735;
	Tue,  1 Dec 2026 14:35:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ePaYNDXbDmsBVQAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 14:35:34 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 2382F51547; Tue, 01 Dec 2026 15:35:33 +0100 (CET)
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: <linux-fsdevel@vger.kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	<linux-mm@kvack.org>,
	Mikhail Rudenko <xyzzy@yandex-team.ru>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	Jan Kara <jack@suse.cz>
Subject: [PATCH v5 6/8] fs: Defer reclaim of inodes requiring metadata writeback
Date: Tue,  1 Dec 2026 15:35:08 +0100
Message-ID: <20261201143522.483168-14-jack@suse.cz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201105733.18997-1-jack@suse.cz>
References: <20261201105733.18997-1-jack@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1029; i=jack@suse.cz; h=from:subject; bh=rOSCBsMqusrhBKYmKGVg06c5EaRWnHXFUFTPpcBcs38=; b=owEBbQGS/pANAwAIAZydqgc/ZEDZAcsmYgBrDtsvi6jGmZ0+SDnSmv4mCJMsCwPzLiKR3x/Jv 9fY7rnxvn+JATMEAAEIAB0WIQSrWdEr1p4yirVVKBycnaoHP2RA2QUCaw7bLwAKCRCcnaoHP2RA 2V78CACfOw+0XPrQnAGBvlgBplS8eZHTWujfjxKyKSyERP62cw+Afx3h5kXn+ceeUIx4qSr5rG/ B9Iucz3z0wSnICuKRfBEZSuFRFjB9hkePylEZ7fY0buMPwraDR5WjhAgeQ9ECv621qgFlNnxYA8 SBkZbVOoT0gTR9xeGt6AH4YJ5OZt1+fQ6pjzZesosW1LrOga7tUh04RGUj1IcLeMkNO3qKgQjCT lKhqUTT1U3HdEV/odcyppTOMtTxg644exe7T967BXM+LWFOUG7SBRgFUd9E5r2Br7gcMUj8uUM7 jxXdE9QOC3bWlXxNaiY76kEQwGwCXT0V9exYKat+7pL9dB9k
X-Developer-Key: i=jack@suse.cz; a=openpgp; fpr=93C6099A142276A28BBE35D815BC833443038D8C
Content-Transfer-Encoding: 8bit
X-Spam-Level: 
X-Spam-Score: -15.80
X-Stat-Signature: f5x99ack8yb65byzgxwwz5eucmtgrsok
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 84E161C000A
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796135736-176434
X-HE-Meta: U2FsdGVkX1+HWma/vYGDnocy43W5AvkcyqZ+/T6Oy3eaY5U1h6wLBzzoA1zJlWrmi5WOh0LvyuStnypAovJlP+Rm8ukaE5rGezdMl8IiI24BWgSmeUVnVNR38ajbTzkQckD2+vKqEi2y7qODm/RYox4rztJ0jE+Ol8EFMH12n9g+tKqzxTNovmvasWdaaAGFADjQWIL8jspP6WnX6OwVM9FcR3D9gXnyQRK/6mw6iXKZDXF8xo8WOS+BrQ8s0e6XsGHXLrppipVpYFRSiSrrgNVwnYRcTQTux+YAhDsRKINq8u54x/RpIyJvSmaAEYlMhTdvs6bVpm3UAVo6IAE9Aj1xNkozvRYRQ1dhODVSK93r+HK8tl95y5ZDolINhnFyWBnX7iFl2s/69ysYnbKXD5dbQbin0Kl2glQYSo8mCuiY0DyuYFzFdPti4NVKEYoEBRQ8b6ohydwG1x4CFdHIlIJUNcIAwQwtWuvRAVPX8n9MYopl9VJGs5NvT8GvhJXin4HxJbMmciFhWCPf2EYKOj7nYw4VTRK4ycB1FGmo+LTp3m2aA/rV1agfoK4u0OajwY8+JyWl/UQPSoY8ts2gZWW9MYEXgcJJzpVWtcKynOtgMlQVxLMtrLg28lHQ1vaDq1Ot4kNpAKGnIxIEKGnStArGm6w5N9wjnrfM22p8wflBFvm1ZKwZKIy6V5YMaOshPBzZw+h/cONerLpErJsdUCpUk3gemqvlMIP50gPl6TmSkCoBLf1YMcXsQiJMnljlddI1GtDK7C9APopujc8CqQ+N+SMXdCwFk3y3BvOCLMFPfroXtynf0CtNfZ4TzCJQvUVLNQbBuNViCd40TsQL+nt69SzxR6NA0f18OBDj/N8dPTetux5flBtSCLKZeh47IA1Wmf0y9smUYNxdUgRG4iO1vsrPFbRudSWkBMALpYU1p8sq4ygWrdLMIiSinYke62U4Pwg5CG/ZPHBUJ1l
 WSKtaZeo
 HpOKFWH9ochKeU+KzEfRbwydnR5mu4jLcz4Ha9BQKUHqGvHfkeJ0iJFt44xh5wjZO2ui21QyBBSzxPaDTl30c6Gxy+jEdarWpmicCQw3kTA9NyYIHXaUq1sQGCpFSvTifWmQrKO54MQmlTutFxOJSXk+uSPjp3N3MJhhYS6snT2PirxYMxrxJF1+pY573/AYRHU7BLxj90PwnNtwf3lBVgPnJMFrUDuyvdOfiwQFUn7XWLwvhIO5g8IrbtM+Ya3gjXTNSc8cX0KI//e+movIZKjv08+j4oezpeIWACDfHJGiu+zwJcwxW4CDdBrPn3lmYepAJHoFe6rCkZWQ4BvImDNdKdg3g1vZO06Je9QllzheF54hBB9Sap2RvIQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When we are reclaiming inodes which have I_METADATA_WRITEBACK set, we
have to callback into the filesystem to write out any dirty metadata
associated with the inode since we are going to loose track of it. This
will require IO and is problematic from memory reclaim paths. Defer
reclaim of inodes with I_METADATA_WRITEBACK set.

Reported-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Jan Kara <jack@suse.cz>
---
 fs/inode.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/inode.c b/fs/inode.c
index e6af38faa964..5cc36e3df2e8 100644
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -1084,7 +1084,8 @@ long prune_icache_sb(struct super_block *sb, struct shrink_control *sc)
 				     inode_lru_isolate, &freeable);
 
 	list_for_each_entry_safe(inode, tmp, &freeable, i_lru) {
-		if (inode_state_read_once(inode) & I_DEFER_RECLAIM) {
+		if (inode_state_read_once(inode) &
+				(I_DEFER_RECLAIM | I_METADATA_WRITEBACK)) {
 			deferred++;
 			continue;
 		}
-- 
2.53.0


