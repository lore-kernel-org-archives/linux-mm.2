Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3812606A33E
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BypgECU3
Received: by kanga.kvack.org (Postfix)
	id 41D426B05BF; Thu, 17 Dec 2026 08:35:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F5766B05C0; Thu, 17 Dec 2026 08:35:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E40B6B05C1; Thu, 17 Dec 2026 08:35:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 040506B05BF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:35:15 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 87662A02B9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:35:10 +0000 (UTC)
X-FDA: 85553571180.24.7702ABE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 754381C000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:35:08 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BypgECU3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797514508;
	b=Xeav1lk1wEcwj1LG3FLvi4DrkuAPhgWFbpAK4ioJqA153R1LTtABlultv3HXAKEpI5jqy6
	2WuHNXNdHRuq1CjGyBe25kpZNuNz8sN/BXHeJT2/nLdUt84WyFcRwXUaW2znKdz5a12Q2r
	0rvS21qfXvUoWDk6jEhjIVaKJAHoP6E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797514508;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=psUBrHvIm+JK9tD3SxBl4YYY8j4Fl/7nj4Lcc54v3E0=;
	b=jQczRMda2xvAJ5JVP27UmHNLqAPzVtclKlbB2pn2cgyTPwJcZ2p/vXgM/QBBkE/r/oL8eD
	IXX14oMjXkUJdh+zOoBoQNm3IzxWJKKvLvRHUKoeJQAl5mlsYCgI6rNch2jBQnM+Rd7KGr
	V128OeHX2w/28zmLq+m0VXXebF9Zak4=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BypgECU3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B6DD062625;
	Thu, 17 Dec 2026 13:35:07 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797514507;
	b=TmGt8PFyvG9ENWvh/xMkP9Ei16hMTmRuEjHqzais8cnSCNKKsWKga+xlkjRxALbtWRj0
	 QWMGyou9GM96zOPu9jfU79c2jJz2SVlZ10pqwl7JvlVlC2JsgxmrGTfyve4LU3J8XryXp
	 0eUFpffowR4URmP7igUR2dD22nON0b+6Wpy7Ck6xmquSX0zFdGCA4lelIEY7jYo6twIQH
	 LGhrUUPtejKdXbOBZ/RslQ27qC/3lWiX+CtPADnbdX3qO9P0IOIRocqQuP9t6sAgwCAEU
	 F/20B4XwpjPCXhqSlBKrquIQMmgAc4aAIIwmsitssmTXM17eilp+Oqg2wT3mjWVMw3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514507;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=psUBrHvIm+JK9tD3SxBl4YYY8j4Fl/7nj4Lcc54v3E0=;
	b=ZC/R50V0wA0Dfnb3k8W5R4J9PEc00dcVYG48SZnDc4TXPZ6/TVBNjk21gaWus6yTATqt
	 Bl5GNdZ2I7Rg9/otIB6Wp5HPbsxu+Mo0lZgOicZDHzzqIJJLTtnIFFdi8mInf802BAA/m
	 9001OBgQwp6RkpfP0vHs/0eEoYNUilQFcttoaHQlP3Tw1fguvxSBhry92QkCL90VeVPuS
	 In9IB3A1Qd2FJd9d2ygSRk7oYr5e86KCjl1KDUHRAF3mwggO2CofM4Nj5zy036hc7I83W
	 l0NhlXRX8ZwedLam6xdLI7GCZb7cPyZenadyBbADTJigNVlErPA8emYTGwe9jw7bDdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0EC171F01564;
	Thu, 17 Dec 2026 13:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514507;
	bh=psUBrHvIm+JK9tD3SxBl4YYY8j4Fl/7nj4Lcc54v3E0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BypgECU36voF5dyxvFGu1yEGUXPAxHDEiR3E6JdCFTKW3iC2yGt6MMeljQXAqMyA8
	 IJpcmHN6hbHxOtpdz8vuV6SWuLOwvf58C+EI3tV+g4YBvXo28lhrqW77ht72YEgA7z
	 iLQG8YQBy+CSryTru1rzAojG2OBT6sNrjauB/FsOVs/5Fp2zfIDkg4gaFhUUc2//1W
	 xlz262lAi83iBQC8mPaGf0E7jr3ODowhgrmD/e/XSQ5Jjx1MSJTyFTquZI3oBcnJEq
	 +dER0NJB4AFlWtFUgjklIV1jeAZwkZeoc8ZvF0fQd56lP2tdZVLmnhDTz7yFGHkx5S
	 EiYLMr9rd7SKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E47854CD9;
	Thu, 17 Dec 2026 13:35:05 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Thu, 17 Dec 2026 08:34:58 -0500
Subject: [PATCH v6 4/4] iomap: don't stop zeroing for a fatal signal unless
 requested
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-b4-ext4-eintr-v6-4-f54730d2cbb5@northecho.dev>
References: <20261217-b4-ext4-eintr-v6-0-f54730d2cbb5@northecho.dev>
In-Reply-To: <20261217-b4-ext4-eintr-v6-0-f54730d2cbb5@northecho.dev>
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
 Christopher Lusk <clusk@northecho.dev>, Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797514504; l=1400;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=/zGHP0lfsQZvo9Ko45H9a1zVcxL/9ZkHSwz/zbdudo4=;
 b=Tt6YToQgHuEa5AIQreYNgp+URND+dO1/nWVcIjVidSgeUWdjEPOI8m6pOC6U+ADS6UiJrdoWv
 42eYumANiByC/sga36oSeDj962fTLohZ06tjH9U8ag41fUC0MrXvvEx
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: wcef54fzoc8r9bgwn1z49f4fiy3p7h7u
X-Rspamd-Queue-Id: 754381C000F
X-HE-Tag: 1797514508-141529
X-HE-Meta: U2FsdGVkX1+lWVTaRIRzbi6ParpRopfX+AgGtUw8+kSx6fUzAffWYuqI/TguNQ3hR6TYMtnJCG+HYhZFJnuc6yl3T5KF44YeOIDl1dCi0hh6YztL/d4qkwoGkox4hZm1m30y1mEIoNoiBPIAGvvJEZS7zGE+4dBO+0TlxZdsNM8AC+wRACz4lrm5l16xr6Vvelf8X341wzfB5Ljmi3Xq0I87QvI5newKrYLonfbkelGhFVCbuLWZhBHEs94RI2WHDqzKqm7Il2A0+qZ2xDpjzSRWSo5VlRjxSiWyll5riB5lbZb//h/o+xlc6oiXRRwr6iuplbW661SOyzi/1mlv8rMWV8hH06RGjjY/G7UdESsq6+PkLRSttKJ5r2+7uubdxTuke9pU7obcAkhTUPrkcOihy32iCW4JfE8bc9zl8n2g9YXxPg9ZtxvvGAxxiYNaUToi/U1psQLMZaaUO7OIcJI6hkr7hz3wkTDnK359qIHQy7e9WHNDZyxj6ZaQGc55DOdf9ockjS3EAJHto9H6kCDOcFlVlht1z05hb/JRkBzJLVc0dwEPn8txm0l33XxRmOyNF2dmGyxkw/YCEjvfVgp21eBdbuQayRktjt+UcT7E5LAObRMpAv0M7dXZ5/nxFxGqgZ63sw5WueUfvcnUoJfW6zvL/UyYZ6mngKnsccrAQeICv5ZLH87AthR/DAgK12edhMRffuHfDxZliybABZ2sqglbl075Q4yUNVCHqg6fWy1ae0/203zyi2IARHH0ghZDCBsrimXKRXB6RMKoKLRtBsc6ICfnZ6RnL4opWO8S2SIi9D98k+eGIHDQco4lefsCB5JDAA/5fUc1tH36R2500HqucfZSLhNyc+pNYGQXCaPVRMcWBWhFVEyVJWot37gM9syAxagvTZzKPk/g62gJUI2V4Jxq8VXmf+BT5vMlgnJGMbYZKmxyrpfsdBPpLBOeonpnGXeQhEqyG6d
 OMZtpdjT
 fU5Oz2yDwJIPHnN1hjLuIThDY6gQSOEf4ZFl9LDH1EzvQLTXsx9genAO3jNZWmdlIIXn6cjNuwjJMDFUu6yL0qYtaf45HKd4CSu4SsxqLMF8nbnzBrPl0uY8jJBDn7UCQtUXy3BYrNSz1AggJ1q3Qpvuez0G8hKpVF3Rt66+S+xp6eLPLofVZGYwwD1aYxazQlkj8huxbE7/yHFRI7U/SXqpWpfkgI1IuWqEKE3gN2KHRgf5o2ZP4wtgaKb11RBUjuOsWaoQj6mL00dlqD7BQRoOJ9dawa5H/LUYZW85Dm27u5V1N1B1KlBJJmZxNuzB37DNHlLaawy5QqrE6V4dzALejIeluSh2zXrHrbyWaxyMY8GzL5CQ37RGQW2oW0k7C9d2yVSmyS1M9AJtkw1Q7ZP//DEog9GegdsVGOF0mC/FBkpkcMPASDwPja60UPPHUNLM8wUM84glgPuafC9I7zsMTrQvSxJfgOSa/ZkQwy+TeT5J/7y2lHVymKTRAiFGiwfDCEOODbjwNsjREL4U+Q4lgJUmsFXtzQC1tabOQ3LUSC0LZ+7prGjU9jyMZT5aDa/xoozFQW4Pl1xsKIXXSNHQ2Z3SG4jxaahFjPjC0FzSYhscJBY+P5jPpet13BfBIah9Qzty/vAGTQkZDZv80M9X7xzfHPVJcAM2Sce1ulRhR0i4uyYE6n/23F5Kvz+PMixCwKXbnNHZgoO69Qvn/OsHOZwL+aaHQZMKD0LILJR8IM5gXJT8AmiH91jJ6H1bLEO3Ob6Gx186ZbY7NrqOEpyfu3w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Lusk <clusk@northecho.dev>

iomap_write_begin() returns -EINTR when a fatal signal is pending.
Commit d1908f52557b ("fs: break out of iomap_file_buffered_write on
fatal signals") added this for large buffered writes, but it also
stops zeroing.

With buffered_iomap, an ext4 truncate-down zeroes the EOF block after
recording the new size, and the -EINTR is reported through
ext4_std_error(), which can remount the filesystem read-only.

Only stop when IOMAP_KILLABLE is set. Zeroing that doesn't pass it,
including all XFS zeroing, no longer stops for a fatal signal.

Found by LLM-driven ext4 concurrency testing.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Fixes: 68738d77ce86 ("ext4: implement partial block zero range path using iomap")
Signed-off-by: Christopher Lusk <clusk@northecho.dev>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/iomap/buffered-io.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index c736777d7ce2..203d11f3ffb9 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1045,7 +1045,7 @@ static int iomap_write_begin(struct iomap_iter *iter,
 	*foliop = NULL;
 	*plen = 0;
 
-	if (fatal_signal_pending(current))
+	if ((iter->flags & IOMAP_KILLABLE) && fatal_signal_pending(current))
 		return -EINTR;
 
 	folio = __iomap_get_folio(iter, write_ops, len);

-- 
2.56.1



