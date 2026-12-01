Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83B39606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cprQy9So;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=G3WNp2oH;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cprQy9So;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=G3WNp2oH
Received: by kanga.kvack.org (Postfix)
	id 00C476B05C8; Tue,  1 Dec 2026 09:35:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E5C3B6B05C4; Tue,  1 Dec 2026 09:35:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C38D06B05CD; Tue,  1 Dec 2026 09:35:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 71E4A6B05C8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:35:39 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C4387A0F0E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:35:38 +0000 (UTC)
X-FDA: 85495662756.17.2E1A19D
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf19.hostedemail.com (Postfix) with ESMTP id 8B76D1A0012
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:35:36 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=cprQy9So;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=G3WNp2oH;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=cprQy9So;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=G3WNp2oH;
	dmarc=none;
	spf=pass (imf19.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796135736;
	b=ZwslqpIkLfcMi921D1IegErhoUPrYgVhgnZY6tklz/C31fUCTDtpXhpJyEYGzcoq5FDApA
	IfmxPr6SXWoD4IrPsZ23YmKPTCWVHAgjPxuiEifmSws+ASO9B7dL7DX2QhCttvxEEbsdnK
	TAcefDyyYEHbWfcu2rR1BCMTtjqktlw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796135736;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZP3COtzHvYwYfvsIp+zerRdf0Ak7o3q8QSW42XwXnSY=;
	b=63iwoJTMz4YF3rJbA54dQJ92DXIShLqc5Yc514PIAJloL+3ub+IYHEE73M4oKSDFXij/ij
	CA/MxBjdYijb13BLO7EaR7PB0UO7FuPjsiqVTbYFKtJVJA9Z/Ipc13fWEkB3ljTCyKN/RD
	URCBC3OfOVS1WfC42bA09Y5ztVoZ59g=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=cprQy9So;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=G3WNp2oH;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=cprQy9So;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=G3WNp2oH;
	dmarc=none;
	spf=pass (imf19.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 27A1D222AD;
	Tue,  1 Dec 2026 14:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796135735; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZP3COtzHvYwYfvsIp+zerRdf0Ak7o3q8QSW42XwXnSY=;
	b=cprQy9So2A3Iqf1oFRCBwLHgmQlvAyhttW9Ds0pAWSGFMDPyHXtdgXRBd4TnHqLlkKg87u
	Ldb2cftPawOMHpS7cuTp4TSTY8lVnV9ChnpbsL3jk6eJLtBVcUAhj1zSpM4melx595yq7f
	rs2VxKYTJVGQWVGZgjI0SaMvjs4ricQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796135735;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZP3COtzHvYwYfvsIp+zerRdf0Ak7o3q8QSW42XwXnSY=;
	b=G3WNp2oHKL9lrkzp4fJqKdPDXIW2NNT8vIFT6fKv7vT/Fqm3lFgF9V44DglTGDuhPBpcjD
	/TaYVGLpkSRpE6Aw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796135735; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZP3COtzHvYwYfvsIp+zerRdf0Ak7o3q8QSW42XwXnSY=;
	b=cprQy9So2A3Iqf1oFRCBwLHgmQlvAyhttW9Ds0pAWSGFMDPyHXtdgXRBd4TnHqLlkKg87u
	Ldb2cftPawOMHpS7cuTp4TSTY8lVnV9ChnpbsL3jk6eJLtBVcUAhj1zSpM4melx595yq7f
	rs2VxKYTJVGQWVGZgjI0SaMvjs4ricQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796135735;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZP3COtzHvYwYfvsIp+zerRdf0Ak7o3q8QSW42XwXnSY=;
	b=G3WNp2oHKL9lrkzp4fJqKdPDXIW2NNT8vIFT6fKv7vT/Fqm3lFgF9V44DglTGDuhPBpcjD
	/TaYVGLpkSRpE6Aw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E5F6A136E7;
	Tue,  1 Dec 2026 14:35:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 2hiNLTXbDmv9VAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 01 Dec 2026 14:35:33 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 1D6CC51545; Tue, 01 Dec 2026 15:35:33 +0100 (CET)
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: <linux-fsdevel@vger.kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	<linux-mm@kvack.org>,
	Mikhail Rudenko <xyzzy@yandex-team.ru>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	Jan Kara <jack@suse.cz>
Subject: [PATCH v5 5/8] fs: Defer reclaim of unlinked inodes
Date: Tue,  1 Dec 2026 15:35:07 +0100
Message-ID: <20261201143522.483168-13-jack@suse.cz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201105733.18997-1-jack@suse.cz>
References: <20261201105733.18997-1-jack@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1687; i=jack@suse.cz; h=from:subject; bh=M1QJmdQ2z5tKLcy8gX51kXMe7jJRwVOjaKMqP43STeg=; b=kA0DAAgBnJ2qBz9kQNkByyZiAGsO2y6h+BMmMOqLgP2kyr7dUNgeoAPEDzg7bXeKLHbCLQSeY IkBMwQAAQgAHRYhBKtZ0SvWnjKKtVUoHJydqgc/ZEDZBQJrDtsuAAoJEJydqgc/ZEDZ12UH/3AL AJDksdNSWLODXEtTRFLMQy9CrweAtq/yz0O7VeFDXGnvGOQebYDiildPEl1FkSMDsGzTXB3IkKI WeDYPB2NeM7PjSzkWhQKC2VMW+SshRTkcB3um11Ty29O2ADubFCR24PJRk/sKzSceJmiAfwICur MDtVu/a99v0X9OAoW/Megnv9iQRQyAqAYb1aasEHL7IidT05qHSTmHJ4SkAvA+c85TvIO09b15y 9vgDlLC4itxVnrVGlgqCbRK72blKwnXDMw01+77bgc05GMyIWpHcM0fPvONUnYPdg9vfIrxvHJN AlyFQxDqXItT30PBT0+S68SaYnyqHjw6v146WwM=
X-Developer-Key: i=jack@suse.cz; a=openpgp; fpr=93C6099A142276A28BBE35D815BC833443038D8C
Content-Transfer-Encoding: 8bit
X-Spam-Score: -15.80
X-Spam-Level: 
X-Rspamd-Queue-Id: 8B76D1A0012
X-Stat-Signature: cujk4if13c7hey3ktdh8gd5zg58kg1im
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796135736-321485
X-HE-Meta: U2FsdGVkX19/RPMtr9ia1i4VM9MqVMjrZVCx7Bmi2anA9ezI9mzORIpdmYkVaU/+B3ySDH+f182+5I9bmFbbtqGqwQiR/Au22Ew7yMnNTk7wi1bZRPyUQ9S36c3enxUvzxrKILZPVKMn5HaJF6aHCG3L1VX9OiOqgHf6Y5xRxbKTQhK9PVb1ssn72F8t57X7rbEIIg8bNoFN99+jUR6XeNyCn3apqB1bgNNzDYGEucCuZwCpayTxlQQ4LAG4GoRH3/ULPPaEy5AuGSzwujeurdXgMfoNvmvJ/eFWBFRdaslZgmbyZnQyPQ3Td3M7PKJWO1piuoHUFpqH1gg+GvX5KGUaaXs7yiS2MKSasbOIlCoJA2cm2eR0/rncgBOLF71Agu9iUu7tHnrwJNqI5ZwDrFCLEp1d6+dAg7z+W7DyNFvhDInY/9+OT0XRc3FOl3iz3VAF9G/snTxdSOEzm/rHb73mBgRXedvqmEBfrofbOHLGC3GWD7LAsNBdE0aeMrmscjnRwhnWQ+kl81QLz0z5jQO0hDN9WG31T3j82klGy7V01SsXejLELjwHJ/UpKoOmpNa6hZ6dPLzZz+glRsOEEuTX8knwW8YIJwsNGAKZ0XTOkTuHK09Dc2NUCv7dm1Zs15sIe7GYBVfOwY4Yi0s1h9p2IebzH2yA1qftaCWMoJf7vq9dAkalngNdhcp9V24lcFqiIOFDmbVKSItaa4kH6yxjdPN90Gg3OHGtOjq6oqyhW1GY1/sMSzLBYwSm6nOnYnOLLyGcq+pim5zOYcxwnK11GvyiBSj1yNSK3mz7zrAoA+kCqIKYGHHGA8G9wwpgmuaSHV4HeTH97/njeguVDjOK6x+g9Wt/e8j1cspfPeB74MNG28G9La+ZVoIflWTaPu5elHZ5pqkimgRnC5Qn0gwoZXgOeUP9bG8Z5mdaMzuU0mbUTmnteqJTdFS9DZlGFWdlttF+f66FIiQzERz
 X2hBnXss
 Wd62UrkZZXhkN+o64qGjD/c00k+2MReqt1eGMxJBb5BrKabIvaX8K6eCwcSHvYa7VVcyZlIGbPenfd21ZpF2EXXgFrwscZB4PW6x6sOOL1GNY2FZw06EOxxCSB2qVzvRKhz2r/jM3IvloWPJTQRD+3m93va8j0TBakw9S5EHCezTeoxjEAlWsAUKtTwBXuUh+x5KBFaoot+KSbezQom1aPKpqZ/rlA/6lmcyGidnqtQWnAM7AKxL8/56xBoJF1CvVo8IwoS6Z8Ccly8p3+KhePrOayiAXZUbohKTt9Hj9hQLkSWRwdUXsvrHqF0mTBHGVgRLbXUFW8ID9s/dLwg+CnwdIDKAieXtsFNga
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sometimes it can happen that reclaim of some slab object drops the last
reference of an inode that is already unlinked. The frequently reported
case of this is a reclaim of overlayfs inode dropping the last reference
of an inode on upper filesystem. Because the inode is unlinked, evict()
will delete it which generally requires writing to the filesystem and
memory allocations - not good from kswapd or even direct reclaim. Defer
inode reclaim of unlinked inodes to a workqueue when the last inode
reference is dropped from a reclaim path.

Signed-off-by: Jan Kara <jack@suse.cz>
---
 fs/inode.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/inode.c b/fs/inode.c
index 5713e18229e0..e6af38faa964 100644
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -2240,6 +2240,23 @@ static void iput_final(struct inode *inode)
 	inode_lru_list_del(inode);
 	spin_unlock(&inode->i_lock);
 
+	/*
+	 * Are we going to delete this inode while in reclaim path? Likely
+	 * reclaim of some object (e.g. overlayfs inode) ended up dropping the
+	 * last reference to an already deleted inode. Offload the eviction as
+	 * it's likely to require memory allocations and block on IO. Since
+	 * this eviction was triggered by a reclaim of unrelated object, the
+	 * inode is already outliving the operation that originally deleted it
+	 * (unlink, file close...). A slightly longer delay thus should not be
+	 * observable by userspace.
+	 */
+	if (current->flags & PF_MEMALLOC && !inode->i_nlink) {
+		LIST_HEAD(defer);
+
+		list_add(&inode->i_lru, &defer);
+		queue_deferred_reclaim(sb, 1, &defer);
+		return;
+	}
 	evict(inode);
 }
 
-- 
2.53.0


