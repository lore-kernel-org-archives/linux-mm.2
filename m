Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55CC4606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6pVaoyr
Received: by kanga.kvack.org (Postfix)
	id 8191D6B05B5; Mon, 14 Dec 2026 21:05:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C8026B05B6; Mon, 14 Dec 2026 21:05:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B4D26B05B8; Mon, 14 Dec 2026 21:05:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 22E5C6B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:05:50 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9247C40DBE
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:05:49 +0000 (UTC)
X-FDA: 85544576418.17.1CA7A88
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 681C4140008
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:05:47 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H6pVaoyr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797300347;
	b=iLR+NwM79U/P7O5+HC0KvZ9Z7oM0+8SNXsbKBb+QPefCGJTZVHgzYZwOCwudYNYPZkhRZq
	FFzZWyPWQU8mMJhScpz43qnfE8QFs1Kyo+a8dNBS3GPlao92xU8lcy1BGbsq8/fVHnU7ui
	+JHP84h4Usw/tFgCMu/Kdgr/GA+Qd/0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797300347;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WgaFe6RqBFj+H3b9OL7WKsq7i1TYYnKovoQYuQl29ek=;
	b=n4woJOyceAaFqkVWD2o7Xliqf20t12JTMaca5Cm+PxQK5a4xUuutabuULpxScfSnrffFkq
	LlZZVZ2wSl4aTXHkAsBM3X82PtmEMSaodWyqaThrLUpINXfn7h8+5LOp1XPWKDmrxkIMe/
	+YLZRTJ/y4UhhkzoLLyS4JMygY0IVlY=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H6pVaoyr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B6987454D6;
	Tue, 15 Dec 2026 02:05:46 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797300346;
	b=sfu/OlyiDcw8TuhKBTNbIh36V46FloB/HR0PiT59sG0CLd/WdoeZzBepEGewJc6IemhR
	 fyP6p+JqOK7ZEZ71CFPSDdNnue+V5d6umtxto6TkO63Kl51y+ZLak1RD4pewk7it/1gni
	 rv/mGdgHVUE/ddy7SYOgpDYkofbs8KzeYUV/wwRooGQN/ZMIkXwJgsSPDy/bg1aVmoIU1
	 7Z4GMOMEAPXWUqmVAdXO+GybKVn09pv+HQr0BesjhG6p/s+SiGS2WwG+pzSjMfQEEqIBR
	 HPJSzGXRlTvVTlIC3GTS9drFw1w0BBOg1y3BF5759qzmfuZM171i7fy8QEZEfq5XFJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797300346;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WgaFe6RqBFj+H3b9OL7WKsq7i1TYYnKovoQYuQl29ek=;
	b=mwglmasIp+VJZ4aFuwO6cuNJI7Tvm5Jjsl68ZCeqChT1QfgL9KJI6ycx7DQMocYDBcvI
	 ISlL8FyLkgn67tFliqGc26d/nHvhjfnr3Lcof/Splu7yW/C8NChJSWTnvtwFIh+ogW/aM
	 Fc9HvHbFk2sQ+XTVeyKPK5Ckhh5Tgx2McOC+I9PozMLcT+qPQwNXOQyd/KTNOjYrby0Vm
	 8biJk3UYShy7hov42jvP2lOPY+cc8JFc8HvDLFUY+SqA7UN05sMBCoK484zffgCwubn6e
	 +1wcSXsiuARzffV+Rn0J6pw8N0e54y1F4yWh99tkh0ddWDmsngyqHreYxp5UUWVY/CQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B6AD1F00936;
	Tue, 15 Dec 2026 02:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797300346;
	bh=WgaFe6RqBFj+H3b9OL7WKsq7i1TYYnKovoQYuQl29ek=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H6pVaoyrYF4UlyKLGQ6NQqLVKdkmBW6/cxKg7znQKX8o7RlztrHzLISXVgKoCs739
	 aNsGcsWMozqnuDdPQDBSlT3p3SWPJxzyOBWFyEPUSKUuDpzS7e9PfnMfbT4m5RwTyd
	 lejLkttaZjTA2qxbXd/fEg7RIs7yKx6OhukaaVrd04IiBVkEruvNRkHeRH5LvRIybK
	 JG24d4nLtyZ67+lR01SzEpMhnPzSUtUptDOi4au/n+6Z6LcS+/B+lBhVlQHNksvR1g
	 WjNMD99nTyy4E52WaNfs7AOXIEDbYPDiiPlhYlT8BOux1DvGb/YDXpL7z/zo11sqSG
	 pej9AZJ4GDfaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C94353F0C;
	Tue, 15 Dec 2026 02:05:45 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Mon, 14 Dec 2026 21:05:44 -0500
Subject: [PATCH RFC v5 4/4] iomap: don't stop zeroing for a fatal signal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-ext4-eintr-v5-4-8472d845919d@northecho.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797300343; l=1355;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=FUpNrxf+WIMsaIpnhXe5TL0OS8qwTLj5QuANGkmNdbQ=;
 b=orD8sbsDAmH26agzWckUiQWvie+R197JBbqndKaAXIad0i8zvKWDYETK1IUuRyYmHVAB9Z6l4
 87jEt6owVeVAFRist5k/jSu8g+bF0viyf+Hmir5Uo28BJf3vf5a9/m/
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: gujd93ztsyfpin3rqdk9cybcd4cw6ra1
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 681C4140008
X-HE-Tag: 1797300347-43275
X-HE-Meta: U2FsdGVkX19N475oqcKTn5LsgLL4hsto92HMtZxxl4SJcQB3KYtkPIAX0GnEupkLwMWjXQV3JG93CLon/FThrpJacjk5/0Uhbco7mz6amDf/+5x89giZuedE8zOlM6oI8VVidPxyJBcBkjwBn76AXokv+61JFDQIEbBDKj/S2DAezRwbvNKdZhjideOBpIvMZsOcr4+QgS9kkhXdIDML6IbLtozhslGZcKor0uhTRSikTbsLeiHbiPpj4gdvPT2GlTc1rOBTXvcNpKB+1biXcw64ZfZ8IrGnGwYLMV9mEgrUwEfmjXwYwsc1uTg3izs+gsrndM/r1vONndq9aRvSMteTTwkW0dwq2ZdHfX5GpH1g1BpW2wg00DEFzbPtQXfHdUlw/0ERqcCQIO1Qca2d7OxYtCnARRgl2VSrYJ9m+UFwMmioDBXucFUhdh+vwTIOHv9OJtXzXdZPg7WwoWmy0H/pElO2kGahqgelCCyKk6KtMzS4rAtQOLhkttPupv0Cji8+O1iFm14UpZ36QMoYLCb7/xXUb2gA7Jx3/9bkAzEA7pIFAAI0t7USrDP1i+mxrFc+UIfG83bHGiop1R2wyU2BLvJtPFZuYswtkamjQ6QVPZSGsmyO9OJ3EyFhfW/AffLUmycwOvtLsGF0CVjKIf1qH41nN9s00VNt+UYuKUI+9FMNORiZX0zE8CAIbUfM0O05vhKyWa786xfQsiGG9Mr9jvhMwuSPzTucLWvLuIA3jfVupU0jWa3V4s+SysInorNYaDmKnMerUCO84uXZE+LPjrwPXj7HM/ZoOCRmDsBxmilsdUqOQ/5b/6dZKdx3L6lQ+WhwO8t6gd+f0BiaTr2eJIV1VrpGxBGr6Gjr409bf4pkG9wMn6YSskB8m1uxA1IS/jHqVlevdm4Iv8X5rByPAsysLtBWS+wZptqH23DX02f3yXJvYcjEeMF7nyaCR1K8bdtX91RC0rI9WQ8
 /GH0Ykxt
 d8v2YOTqgm3B10bFIV/XpPGh8EYaYfmTWPHAVJMPQIk0tpE9uFEviSRXBF2SfACneN9iyueYGjAaSQAB3vKkq9ALi4q3Y9cAWEyqRJBldHj7EhpXWVgnGCry2Ob8T4bXXNWPmiAGJd8JKsaQqk5nejYjEifdGoaoL82dlIfQbgJlA2VLajrb9pRNIMe3Ajkhiqhy9qtVb+miEQ5tmpgnzw/8cJQpBVbyb4m6MEv/42F+kzbLAqWizPDwCSYQbGvcJtQ4wMnf1Ws1mLDVhaMurZltunH0vBZAR46E20OMJoxxwjHpRoWw5EVfFWX1dHDSf7DDUv5w8BgSw7NFlO2HDQrFI5LW26cgAGfoBsmByoJJ+2pha15q8d1k+kHsOYScoYSOS5/wvxac9TQPvUx+4VX8cX/HNofcXTbXOR99MNFQwb6r0QjmaAOoDWDWHNWWhLH6+bjJvwN2B/5hMCoNtQC2gzuc2hI76SA5qclOMHEMae94KN5buIzkbSYXb2BqudIQpgem+W8fvn4+2PUcXwUaz2nRlwQVAGOBmImexfMwIzoa/k0Ow7AyzhfqoCu+T1PtvRtUpQ67oo6/78Vi+mEnT5V2ig1taHVOsZbGzYSBQbkT2QneO8VNM/WJ5OeGqTRTYN0ES8LRU1sHLid8xOnaCswYUi7LwWzr+nE9bHdaz/7t8B4Auwnv3+ZHoGDkbldP7QlV1QIw5VmmrSbV/MLhcYmbpFms3D/OgrIH6T22amEWNcBzvi3xZNnlfRUZ3ZvwIzSB/u+WYYBL26XdJMlXekg==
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



