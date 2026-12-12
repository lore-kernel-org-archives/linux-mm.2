Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACC60606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 13:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVcpaXW7
Received: by kanga.kvack.org (Postfix)
	id 89C766B05B3; Sat, 12 Dec 2026 08:58:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 873AE6B05B4; Sat, 12 Dec 2026 08:58:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7892C6B05B5; Sat, 12 Dec 2026 08:58:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A159A6B05B4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:58:18 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1FE11120C82
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 13:58:18 +0000 (UTC)
X-FDA: 85535485476.08.7E1D419
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id E6EBB40015
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 13:58:15 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CVcpaXW7;
	spf=pass (imf07.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797083896;
	b=009SX/rdeMSCGeC07JTLd6YVDJfTWZEZjHRB/zayXaKeXvHVXOLk3ab2gyxmy9STSIRJLV
	XVXBqrgXEKrjiDUFGLKW2hWvrtudWRA8QvHTWeEVE4s2ibl2nOlppGY09zIXFUZWT0HL/z
	BU1N/4d12nutAaN2PKkKQxpD8l48sbA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797083896;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eCba3MNtvk8y3e40+Qi7wMdBYfL5ualzF7zCnuaM48k=;
	b=IY0Y7F+P4IyjGCZjVVoExVgIOOc1jDoVbEmve+SXe8FMdYl/ZWsRwoBOcZm50MiyYKhSrM
	zM8u5JCd8LhKPy2xWuYHq7Sa3SkzOGH5YnLDWaqb71EIeJDcCIt6N31NZU++Sn8hvLw+ii
	cZP8AQsI3GL8Rkl7PxsqeiedHSouAiU=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CVcpaXW7;
	spf=pass (imf07.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 41CD745559;
	Sat, 12 Dec 2026 13:58:15 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797083895;
	b=vazTOrBqa5SWg+SBPdKXL4DFQo8X525qNwCV2gND19Y0epGKKmYvZDPIMe0kSXEA2SfN
	 aWQmYcKJ/ZFVhNQubR2joIHaie2EmNL66Ivu0wNqVImhZo+n4OVr3W01qnVSRpFMWZ499
	 9DNx9j8OCDk9S4YAITlO+NtvDaHeeRfsAuE1nhS9HH0ADR0LRn4wvHgc2zuPKwqP/2x0x
	 3VFjBVirswNc003It/4mYUuMFR0HnLPdWS9pSyLD+cJ7Uz6R/m8YWpy4LLNGLVKgDltw2
	 YP4T7zSZQqvUZ9lf0+zLgIgpQGuoORtQ8YlLLhmJ91U9c+PMeAPk/wWOrPfq2SQppDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797083895;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eCba3MNtvk8y3e40+Qi7wMdBYfL5ualzF7zCnuaM48k=;
	b=Bo+oZ+y6baMaOuWUa9e1kvpIq3pk/LftJxeYby3fRk1oVTKdMcCgZye9eHTTbDa2rSF9
	 +WBcpvSJHHktxslUU0uM3ILHrhjREua2c2hI4ZVIoIGnUEVAo9dO6OMXG95tjImQA4RNO
	 IIp0p9jJKCo6NA/IBkumMAAciL7qBTYPrMlryqVrAFOqqOasFe6RHLLB+56PiXSBCFeNI
	 HrXs5KCB+S87se8YL0tmU5zSo0oOeif0wjUNoI0uy1LyL9x89JYRo/M8Cz79WkamMnBa8
	 hTxrPgq35Ljji8lB8ZlqnXsXMBAHJ6Y9ejNrGdbl4aDuvA5GGHf0ZBxxbV7L4w4H2AA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C6CF61F01565;
	Sat, 12 Dec 2026 13:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083895;
	bh=eCba3MNtvk8y3e40+Qi7wMdBYfL5ualzF7zCnuaM48k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CVcpaXW7W2FHCUJm5/wI4pezJKyz6/yd7sdIAyCrAVbMKr53IdoGSByrijB5KrP3W
	 RYT6fxzgFNY98bnqPz2kniyGtUOHjBN/wQqhxxidTWclMTnrcyTUBnKtLQrekLQgFY
	 v2xDSZ1lrHyBXmanZJcdkkCg3vIs2TjDspSmdX/34b2qUnkE8xnDt3yuqp5emC8fEs
	 d4BnHeqwIdWs5hycO+1Xv21kNpYMf5SVdETKa+fDiZkBB//WleoaOCeu+jcuZrtfR9
	 YIt1R7dNssw5BlG5cCPSmnjs9oSSp/NhhcKEWZ1V3X5AdSlScnWYhzQtNW1hhRX5wj
	 zvn9PFjE2Kmvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 53B6452EEC;
	Sat, 12 Dec 2026 13:58:13 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Sat, 12 Dec 2026 08:58:05 -0500
Subject: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
In-Reply-To: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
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
 Zhan Xusheng <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 linux-mm@kvack.org, gfs2@lists.linux.dev, ntfs3@lists.linux.dev, 
 ntfs@lists.linux.dev, exfat@lists.linux.dev, 
 Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797083892; l=1605;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=wSZdZQJCnMoFLG97NhB0zKxlFVZjGGnwRufo29W4Zig=;
 b=pXUwJ88WmphBugbxIKfA47Bql5n0baPF0O0EGRwE3XlgG32Nj/D9Vkj0k7+zAfvgqJvdqRZX7
 EvQQbClgZdRC580kfQdTOvVNWdNPryJ3mXCJsZgDbH+a9Yt5RrBC9+8
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E6EBB40015
X-Rspam-User:
X-Stat-Signature: 774639uui9hbti48d4xbus5qdoj3euxe
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797083895-491871
X-HE-Meta: U2FsdGVkX18zFH2N8PLQiVwn9vnCuFanNn5xqKUaSVff1OCHhxgoK5Rvm+bupVq4hN6EHZh02NhVpKSJoY3m9w1TRhRO3ZGkgeinWtgwsmb7R0WgWzJwlmFeD6fxPO9PxYcfFxqq+qq7oewIhvDKDXOogaz8FwaAbpNHuAXUlP1s2at3hgURckbtvcH9h3EdVUmKUNxbKSxZ/dTD6AXFCmLY2t1mcyn61vKFpyFF+wvrrfTogIFb6nQisyG+aLAiynI5mCUjI5VGg83hw4cFXvLr41ou1qdCmuoncyV95Kh3XJWAoNWxqGHMhLFO3evhsNBTqIJj5ejuKS7qPfehkaS9xFJjSls/elgHnUyhe+i71xXsFhz9evx6kF1OCxIxQUlrJZy1BYploAuPm30hjTTBgxTLWwTAuCYM46CvogeD2no6O7SzGRA9e2RuVPIHzEEi0fxx/c+gU3m/BFboK3cicxK5gy/s/HGmGicuPhFALpEeZ/RKZCU5gGxJglXc8RGyi6Er7ZfI4x0qU1KyJSEcYvWGCouJG9k8lb+kPxcpbiMzeAOv0/PzrWHOV6FjCkk0YxsGSHhDdKO6sGJ4YGuMPgd8WMH0aF9QtvKrT6G0n/395ctSDlgIJ5jo100j8GLpmITeUgIlz+egRv22J509kTt7Y1wpHTJ2oSl/+a1mtU/qHJKO0HRbX2AoqobciARBu6cY5K6VCPd0079gOCj3TXySA7Wir39SNnchDH/w/grvPnm44dCKiPpdbuAG1KIwLrTzarCTdvEqG/Fv3Q90Yrjj9Lg5pdpZdgUWRo2Z6tA040KCahPgVQtyikOV02DPzEcKfU60JnxWlFBWrdviwqpXK2QOeSzSIAjfqqVmvpGWAK1cbHQQLADUuiov0IsX0BDY4N6sMBgnKNqv5mwQ4VcOC/YhE2TJpL/ZTlxXGqXf2QqEjouRLf+js46O22Gy0l6d2MY0/VnVejn
 c481mlkb
 mp2c6JO4gUu2u5oGK/CXd0ejZAuXmFiVHKie12i+fbDHOdAg0cMFSeOCRExEDUJhltpGjJCte967grHP5Zx21nwKGz5suJTzKgpyAC8dMwkdEPbNCc1bZ8yCYJXSmzCygXOJkjQMMyL+DQTgIrAkVz/D4tAIsqiq3z1bF2vI96RfoXn5RLRRsNjw2tLfWOMgj8vEdp9LQ4X0B2VPhQcJTBnZyp7aZDEtqrOSTkRCxPsDYZl8ZT54A/GnokoQw0G5Pnj+bMYzzaR6JkjJkw0TYwStFffW80bj/bFqXHYToasozwjkfASA9w+RGZpjXf1HQszJpeA5hJ2uWBMXDyomZMfU7UgHXhF2ICd/tEfdhRCSa/QXMqsUEfvAaO+TVZt9ykrqxscutvEVVoacakyECDlBZ6QpNm2uLN4E9E4wwdveqqr6gzM18wSE1lT381Y/6SD0PGAGPs4lfxARCucW6alVhbJ0qdZ694JsPqduyy9KzT+Rgau/YUMz5mh+J7NAwJLQQCTnzCgZjbrF2ORzdrBBcMpDC2WoVeHqrOYwhDN2LwMAjaBwVdapgsQX+B9PNkdrP12rn87S//NZRvKVJz5V2zDwxDp4GK3RBd6A6R/d66841RdBkc953+O2k2tvzXWWrnr6YlDl1y5oTX/0SAGwVZ6c8UPeqD8f8yELJzkhoFb0ndE8FaiO9ao14/bCL5SuKpNuEsnrK3Xwzr7pusF/h35Mek7dwg4pUOtL0JSbEwFLpVHmeGTsO856OB6cbh+MzLps9zq0muy8qx6s4W+jtug==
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

Zeroing is usually one step of a truncate or hole punch that can't
back out. With buffered_iomap, an ext4 truncate-down zeroes the EOF
block after recording the new size, and the -EINTR is reported
through ext4_std_error(), which can remount the filesystem read-only.

Skip the check when zeroing, unless the caller used
iomap_zero_range_killable(). Writes and unshares keep it.

Found by LLM-driven ext4 concurrency testing.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Fixes: 68738d77ce86 ("ext4: implement partial block zero range path using iomap")
Signed-off-by: Christopher Lusk <clusk@northecho.dev>
---
 fs/iomap/buffered-io.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 9bf7eed9b2b8..21432a7a2692 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1045,7 +1045,12 @@ static int iomap_write_begin(struct iomap_iter *iter,
 	*foliop = NULL;
 	*plen = 0;
 
-	if (fatal_signal_pending(current))
+	/*
+	 * Zeroing is often one step of a truncate or hole punch that can't
+	 * back out, so only stop it if the caller asked for that.
+	 */
+	if (fatal_signal_pending(current) &&
+	    (!(iter->flags & IOMAP_ZERO) || (iter->flags & IOMAP_KILLABLE)))
 		return -EINTR;
 
 	folio = __iomap_get_folio(iter, write_ops, len);

-- 
2.56.1



