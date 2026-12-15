Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77D42606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMSy4pAh
Received: by kanga.kvack.org (Postfix)
	id 3A8AF6B05B7; Mon, 14 Dec 2026 21:05:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 35A196B05B8; Mon, 14 Dec 2026 21:05:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 24B936B05B9; Mon, 14 Dec 2026 21:05:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DC29D6B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:05:53 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 43875140573
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:05:49 +0000 (UTC)
X-FDA: 85544576418.14.5BA8B1B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 3612820008
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:05:47 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hMSy4pAh;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf13.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797300347;
	b=JlQoM9fhmxPfwV5euYtwN+3vvx9Wx3Y5Ay79yk6vjWSQHU8exK/6SKTwBjDeCibmQ/EFQH
	bLBKS2AD+SRMXE5xcTK3toqcHuk2HUHZCoL/1GFrAtvjlJrXKeUKF2E0nDnBx6Onl+7Dy7
	ViMpVBkD9X8ouCXsQnwSBq4I6vqPzZQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797300347;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sRVjD/bDGhP6GL0DrHTBmZUHktajGvmCHpH2ecwWjSY=;
	b=UQdotLrJQYK4EsbliO9qYK1/byoun8gh1EHkYuO0O9Vpvgwdfi1PlYSg2Kg6FdhG+w2a7G
	o3LK90XjbIQti40RFmLIlMdH56VJ2gJajR4jBv/5XiSk8RU7yDgojUUXLRGCGyRXfvgE0K
	zZ1my8ENsAsDJthAFfssFJMWzHI8f0o=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hMSy4pAh;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf13.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AE52E61F0C;
	Tue, 15 Dec 2026 02:05:46 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797300346;
	b=JtvtUx+DKKuNGcAmdTJqhBMUkeFDOXnK6rfYRzDJ7MQsgR6RmS7HNFLhUbmtXsUnKQMq
	 zZd3fdvUx2ZZfEyoriveKZEBjPW81DRWwaTA9i+64oEkI7ZM8mFMRx7m2KJr7ilX7XqHg
	 3xryMZti7l3RoVqKna04fukEPrjR25IZ2zk1sL+63RQ7ESzYf9Q7Nrg1QHdGT3L0V7S8H
	 LK9vTl8SQ1Fur/JJidl3MuxT9/DDSkEpW/b+95xY/Nr3f4F+Dq3s2tzYsUldhKH66PkoI
	 8ZvqraPM3wdh6sKkHYpkuKifDcJ9fvjuHX/HxqF2cOMbY59rOjhWO0SmvJbEIYw79Lw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797300346;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sRVjD/bDGhP6GL0DrHTBmZUHktajGvmCHpH2ecwWjSY=;
	b=m2aakwhauwUBoCbou1dDwMRbgiIWrmszS7AxR/yan81Dty6nohk4HFdxPocOZPhdG//i
	 t1058n60Dlp+IoYulzOzkbFNwalQJxIVJI5pRA+gZb4/zeOoJ7YBFU3gVrQOKt8nIAORU
	 2LeDp1Bfk1cyFtbZhTjgen/whpkCFd3xdTWEPeAwrCIeqYg3W3oiHxYdMxmPpcXrUsa6I
	 d0HqjmMRSsMy5lC7vWQgRXOFMuPYTJFInxCuA4inanpsBOqkwHwZKG+2gwNHXbbjAEGVg
	 0cBJTGi5IS6SMXHGBK04ZB3x4t1094BuzrnALhC0BkrIly6po8fDlvsPrszyZjjejTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 662EB1F01567;
	Tue, 15 Dec 2026 02:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797300346;
	bh=sRVjD/bDGhP6GL0DrHTBmZUHktajGvmCHpH2ecwWjSY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hMSy4pAh3IWc9EvKMH/Urwd1/wgKGnW/fNLJaWPq16JmHO9qIPkRbMreVfgwUeirV
	 igUHiBDaztRKbgcBcSIkSAXYhn7tlF1rJXONlZHyDqVPLKD+kTOSoxb/eGtXU4ycRq
	 OSYi2s0a25fK51QpYp46M/eGjR7ZLsG/Jjq6ZmQ6tOVtmTZ+04EoFdYZtfPsWs1cfX
	 zs5RGRM/iS8uIImsCa2vqZDstAT6/zBt+KtJFalAm0b9jDT28NtStY5Kqs7EWDqOel
	 F3IYExxOq5bhr73n4sBEy2BaknbgJTlnwihiIpi3oLIAfP0c7m/SRK1LXg7pPPKAeF
	 T3fmdKnSwK7rA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E55BA53F08;
	Tue, 15 Dec 2026 02:05:44 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Mon, 14 Dec 2026 21:05:43 -0500
Subject: [PATCH RFC v5 3/4] ntfs3, ntfs: pass IOMAP_KILLABLE when zeroing
 from the initialized size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-ext4-eintr-v5-3-8472d845919d@northecho.dev>
References: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
In-Reply-To: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
To: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>, 
 Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>, 
 Andreas Gruenbacher <agruenba@redhat.com>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Zhan Xusheng <zhanxusheng1024@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, gfs2@lists.linux.dev, ntfs3@lists.linux.dev, 
 ntfs@lists.linux.dev, exfat@lists.linux.dev, 
 Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797300343; l=1998;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=ZN1Kv/drCw1izsID5ErP3/cQZ5OvG/XD0+ISDKUJvf4=;
 b=zcNDKnFX1B6oMr3PWWmAgAZ5Uynl3uOWlGBEVjnODjkx6KrvwCD0k9rt04faK1oXU9AzADIH0
 JoHvVGmiFXkCMfVjxArqgqFmU08jewW85IwJgNFI+MjNrJJVKeuKpHS
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 3612820008
X-Rspamd-Server: rspam03
X-Stat-Signature: sg7w55aunq49z93qhwk9tbkwhq8rmf7o
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797300347-897177
X-HE-Meta: U2FsdGVkX1/PAahnmYTazisUzR6S7cnvKCNugJxnD9V86mN2B0CWDxUD588g9aCMDB5m7LR6IjRpX9lJSx7vsDvrAvNON02BH88jfKfnDhOc5q7jzUFcBR9vkagBC1aQEsoVtTGKvn8nsmpcb8kQucPizWBvzZfjsqJdoS7P0RuPFzCJAfsp4r2vjmx2rgO7T/5iJcKfETu79YYWRegFeIm1pxC0fb83+ALqaxOre1PwvNZANqI9d3bPF31gIJMskislhEiP18Qq0oTdo929BxD9zxd3v5lZ3+6q4SIRREfUdMJHzXNihsWe2fpCteffIDzw4xAVlN2r+qQKyVpOMU3scD4HpgBpKrh47HfUjh95Ao5euojEFVDdym5MjSPQlSuNFPyW98iqnuFnSar8T0jZidSgHttCLRzue/8uHZ0/NcmyMUagL/w5W97t98Qrxiq2nlJF25MqgOy6bHXoJnSa0gZzk10EfdA+LoxRsdJPYCEWZMGPkB3GyL11cwDBGns42bwI3OdN8GYFQ7eCvieCuRLdVlu5nLBb5nRVSedkXolwm7S1cQFEIxMujQgrnK1DLobXk+TCKOi+WO43amJSZNIXuW4C26ktYmbf77Ny6zj0rBsg+acUZYcHdClFQE2/I2PpdAdOG1gAUaTw6+c+syFPJ+gLSl/v5dKmqioQlY62rK0dCrBbTM1nvUmBU3ccq6OCfnUb0mf5ldpLWB3cQUMeOy9wNvlVqiBA/jqQged0OLRzmk6Dhlvc7ezR0YOrQ9Pu9PfGFchupYAKZjmCHEY0RJMPRlsV9DWhW0hK77LFIsT7k8PzM2e7YFtX/9nPDqABx3SmCuJCSQck1M06o0tdAGbQIRV6Uz3RgWR+PBPo5UtQWckL09Ym5AhYCHFhCp2wQxojOZo3y+pwCl3AT/x/7fVYvHCJq86P6o3T6EJw5jJ4pKk4PjKX7R384qXuCiWQXJ75dvIaLaR
 HEWaPmKf
 o7xxG2/7Zlu8gureqke6deYJtx6qUwgMQaSatB8j7XU5/3Q227k4V2hNCDEicA3mPhO5a1/WN2eWloMu+zu2HvSBjDmsuB4ztNOl70ARRIlsusu2qk7fHK2gvaJ0RjVJ+UAFcUtKtJDbq23EeQQn/JKGy5ul/+8Vo1kC3guo5pL88eXrxX+itK1WZ73uZ8rgDXPPWDLxY+HQ/kM1oC9DrKzq8BWXZ/fPRpq6WK6BSp4f6qNCGx3g3IlVUTn8MGE69z9a+rHb6yKnM1oPDyY1VyEFgyOSXSztGBkJ53bnG5m8Q8qt2d/xpsrjx4R7is0qtN4a9ZUbX/gTrgSj06WHnRR8daXm2ceOA9Mh8dmXWiFK1goSlBUNellNYhxrNcHrb6xhgo3fX5ZsiOzC3EMms7zAI75YeYxB/DH9joACjPo0Yeq4zvfCCzOF1hBQdlmrEyxbh3BxpNvKib7GF8qPRxBTPyjMCsvp37E/tmW5Zofuqv2Oqme2hKI75mtzojx6W1RkK+qz2rW1XK7hNFOdimeY0uPo21zbdkHmmV4HHL1Q+UK2n+xlHXOGmwoXnGr2iFVUA8pRyxTYEKI6+jPt83XZMobxt9h1HNqheYnwyqKbn81BgIIRXWNu0mu1r26iR3gp+yDCXpmEjXDd2L672CUXDbk1mBaJryQntMWexnmLIq2uZvv0iPvOZDxvK6j7FxAG1qpSl1zLzZ93lPMhQUuPWHNZFOCohkOSea+GQqmBytsJyJ/IiJrccGfmFOOBxAv8G
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Lusk <clusk@northecho.dev>

ntfs3's ntfs_extend_initialized_size() and ntfs's
__ntfs_extend_initialized_size() zero from the initialized size up to
a write or mmap past it. ntfs3's ntfs_fallocate() can zero from the
initialized size up to the head of a hole punch. Where the blocks are
allocated, iomap zeroes all of them, and the range is as large as the
user makes it; from mmap this runs under mmap_write_lock.

Pass IOMAP_KILLABLE so that this zeroing still stops for a fatal
signal after the next patch.

Signed-off-by: Christopher Lusk <clusk@northecho.dev>
---
 fs/ntfs/inode.c | 3 ++-
 fs/ntfs3/file.c | 5 +++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 6a12ea170280..26c6d90da6ff 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2597,7 +2597,8 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 			err = iomap_zero_range(vi, old_init_size,
 					       offset - old_init_size,
 					       NULL, ntfs_seek_iomap_next,
-					       &ntfs_iomap_folio_ops, NULL, 0);
+					       &ntfs_iomap_folio_ops, NULL,
+					       IOMAP_KILLABLE);
 			if (err)
 				goto out;
 		}
diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 91c7ebd40378..050cc652a0bc 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -320,7 +320,7 @@ static int ntfs_extend_initialized_size(struct file *file,
 
 	err = iomap_zero_range(inode, valid, new_valid - valid, NULL,
 			       ntfs_iomap_next, &ntfs_iomap_folio_ops, NULL,
-			       0);
+			       IOMAP_KILLABLE);
 	if (err) {
 		ni->i_valid = valid;
 		ntfs_inode_warn(inode,
@@ -560,7 +560,8 @@ static long ntfs_fallocate(struct file *file, int mode, loff_t vbo, loff_t len)
 		if (tmp > from) {
 			err = iomap_zero_range(inode, from, tmp - from, NULL,
 					       ntfs_iomap_next,
-					       &ntfs_iomap_folio_ops, NULL, 0);
+					       &ntfs_iomap_folio_ops, NULL,
+					       IOMAP_KILLABLE);
 			if (err)
 				goto out;
 		}

-- 
2.56.1



