Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FE41606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HieJZMdc
Received: by kanga.kvack.org (Postfix)
	id 247A96B05B9; Thu, 17 Dec 2026 08:35:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F8FE6B05BE; Thu, 17 Dec 2026 08:35:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 10E926B05BF; Thu, 17 Dec 2026 08:35:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 23EC36B05B9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:35:11 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id AB09E1A02FA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:35:09 +0000 (UTC)
X-FDA: 85553571138.29.FAC93D5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 8B694C0015
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:35:07 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HieJZMdc;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf10.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797514507;
	b=2DfR6Ne7U0A9jwfoUKOVxwIxonjn3eC1mqWeOgRjDghe1ate5hiaqHB1FqWmPTLUPT6ZW7
	CfbrTOhmrwfciP9MFRYzv3Ve7UmjbRYH9nXyPM0fCUmwqAOGB783xmkgsAymgisv/J0Pt5
	e2RgQSDuL7L0IW1RtH1NFgDmnKE7jMQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797514507;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v+lHBlnil5eZV3rx6+Se0rrk0rXy6L1wPwnMhcHlr5k=;
	b=2cs2zEEycDbzOZgFJYAwBPMyV+h2OSCYsJCHvras+Q9aJ4EJcc4mtoKr832efDYgKw7QyQ
	ctM2KQ+wsMXkiZBLKhbpUoy+/QlSnQKOIZ9yo1V/zmNqNjPK5xrG1SI9/H1RZMUMNGStZS
	6W/RgyZq3wbgjQtw3fq6Cimq56r33/0=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HieJZMdc;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf10.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0903A625E2;
	Thu, 17 Dec 2026 13:35:07 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797514506;
	b=IG6yzsuHt7uetZgOvFHVS6tqn4MuVy/5M4YZpQi21WuaontGQgDolJNvESgjhjjUMwGo
	 Gwx2MXkMTbfywBeUwEeJ/iUCuNcbV52yzd6J+dSKEiHuCCkPRpm3dDCXB0VM/vU0RqOqJ
	 arK6efhkrWYCaseA7AkzxAOmuzdTYsocsW6aj31y+phHR3RtOD0NR5XuCS6WonzbsrMxY
	 Ffojbxp12qzN/Q4tr2WZPb3f8lPgtMfd75jyc0nbX6c24EIyVIMjI3PrBoPt97QwFOWqC
	 j1Ky8H7J+rbwZ24SexEtzQtzE/Pt16OVSrBr6vcTaC2A+WaHAq4DSOPAyEOZJje6dNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514506;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v+lHBlnil5eZV3rx6+Se0rrk0rXy6L1wPwnMhcHlr5k=;
	b=QvcCd+RSQ1yXkGub6a4gDc23NCdpZT8Gr5UWJApaDBTjqAo2sKgt6ZO3r6Dm7Wtd1+Di
	 r/avII5BekEaBj1zdecPkhu9GLghxs3cuZRuzWEg/Luguabwq+rYYvp1Lj/pCAiPchh4B
	 CqTZLdJEq/U9Vj23nJQdnCsti+kV0HuGBU5D1jGcTTUeI8mgS+jLl6Wc4vXuNUOc6aOZT
	 T+Dn1SG+2Ig1/Ct/ggKNfeK6DHd0Xf/75oVeFPLVh8JdxdUc495lkFvZrEVWqjAw+Dn13
	 v1bC2bXApTSZIEXX0nrvZgfIVtkx4Sk6+OdsV0V6mfkRYwOB4/ZqALgOOQyE/VkFFMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C9EB91F01567;
	Thu, 17 Dec 2026 13:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514506;
	bh=v+lHBlnil5eZV3rx6+Se0rrk0rXy6L1wPwnMhcHlr5k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HieJZMdc9AAufZdcEsOKL7yxSDaUtd//N5cJ/bb5FthxenUMFvVMSfG92p4ycHUzf
	 PGFhf88jGZoofoxLEUXPuF9hCx0ajT/yTizi/7esXUjBzs+r5kVdcLUO+xnkBMA8Hh
	 0PGF+NL8fW36r/DhMVPjMiglRAncl6GOiQNqNI7tAwiQcaj4Rx4gfpejfa3SPbhMgt
	 41jKgW0bEhupXqkrMMjEhJdzQO2Pg11poDg77eYZbChoFRV0Jxuj/0yIUmm48XwD7P
	 Yzu/urCzWg1pDNRlmCgerVHVXefpzxEdLM5t7PCo2G81r0adEAuiaUoY3PB0VDVcZO
	 VgDjWr3Y5//Zg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 54AFF54CD5;
	Thu, 17 Dec 2026 13:35:05 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Thu, 17 Dec 2026 08:34:57 -0500
Subject: [PATCH v6 3/4] ntfs3, ntfs: pass IOMAP_KILLABLE when zeroing from
 the initialized size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-b4-ext4-eintr-v6-3-f54730d2cbb5@northecho.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797514504; l=2043;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=niAWEg1e0gWIjK5P+wFWZILSJ4uo9h9NA/nBRmJjL4g=;
 b=1HvJPn5u2OH+DZgRyfK6guYBPaOIufipqQWefsK6dT14yJXQMJkaRKp1NrK6oZIJVgb1r0k7B
 3/t8j3CzQZLC/D3Fx2EjYNTNX+R8ysKIcAOdKkilM2UjdpSWSGAZuTK
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8B694C0015
X-Rspam-User:
X-Stat-Signature: 8euzmiuyin36ckxrqg1thnp3mbxdgne6
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797514507-540291
X-HE-Meta: U2FsdGVkX19VnahldJHQlLCzo6Si6/774sh4S3/255zh4AtV91+Uxwcd8y77u59pJv0ZIVV5vRxpmG5qM/NRbWcaaOlfCOlySsQ0ol4GWgFz7fHnA3Hp2qR0+bh+vbgSPa9Vn5hMkGpToxicdcHrxytDeECYBtlDZznzBBoSzRMVQd+vRdY7quNryltsL+ipuV26CFGJtAAddGXHGahclFQQLxRDE8gm4FSxKTNBzITsNULxvcLrYJTWFs/RpDvbeSN8wOaMa/G6r2PdVbLO+2BF26sr2grEB6011g16SKb5phvfdU2buQtVdaeCy9J6RHskCOK0eCm0IHbRPk8mOhn0VLVZKDfoVjQQ//NHfuaj5p7JOQW4wvt/rn2F210KqJq7KTxoZxBdymrJDoqkw1+3W3oJZM8qMV8JGO1gO+FL3VH93bxShxlIHDuMW2n3lZ5nAK1xDMB8+zMOQ/YQifIb1YrEhMGz9s+YcwgvI4Xz6mWyALPh4NHxFG2GAMnXmZTvZf6BBNc3pPjhwgkxlwecxZ6LfNhIlv0P/mIglF0NsvRscNuiYlfsA+QXeHaG19vpRigulFnnBAhQvznnP0LrOTEWWULBP7PNumryeVDv/LZPm4kOM+Bdi3iCnrDFRAArsqhPUySjlP+oPFae4l+NMzK97uEf6aIuLJ5vHC9BdvdS0LH7NeAYdsDW+fqqEILj+FmJdXS6cOUo6l9q2je0vxBfozqGPNBnzo+aghHHrS5wuWE66pf9mNwI2LoG8ifyaUpSRKnBMoyRpDEUUN8aejc3FfbQDykNS243lKDZlvHkhPH4ASv0ysCtUa5D1S4I7PIAdOoZvs80QlLQnXYz2CPpxXk4/r4gBnJFUlu97HkpfHWtvI0QplaXgw4/4nP/ORPOw44wqfvU89ceSxWYQNLEsKQFZg9CY6Op83b2UP+tGTMKhnuEkbwt0P0czAD4eB1sWC6lHASvzcd
 K1IPewst
 BrQQSpzgDrm1lqfqcwoD5ZvMubpITlatovjcc56lvwhGTCKbDrUWmdLs/bhNA79fQKeus/FTMVizpm2mCVd/RyO1PJpjRyWbm4UeNcEZdh8mM6IZFYlrc0ZixL9Phh8JsJ6lkuR3RJirN7siJhM1JDOXwIAcng3ttZ/V3lTqtUGwkYjjIzdeodmLsIq0vCUWs2Xm8GlM49sGlnS+mBdzaTCNUphqAspz7jNMSD5wlJO7zyeu+DyJdMzYzpi9IoeJGyGNdXSLYDatMt1G7ZsRA5MduECClBti+B1GLVqtAGn5ktiLv8k7wdfeAmt/IQVIgyaXw+c5R3Z3ZmP4VBLv3u65ZEZEtTRRYXG97c1wv6BPwBv+/FPD9IQ9pbYyL5Q5h1BM7fJZpUUYjmm52++Jl40EinicfVya61sLrD/PSdy+pWKbV82LgqFyxGq3Tq+MF50tWeWQlmf1mmJcQfaD0+O7NSGz87QA9rAtsGLmGkU5AmJ1Hxw597UtGNj5PwruTlcKf7ALI6IWeEO3giPBGzWoSCcRYAxwRjeKxeorvHN44cyU9//tvVuhWYksHTPms1fbvwGg8iNdLuCJspbMcxOBBHClMpD1wEWux9QryQ7odphYW0KZWMIFWMPrlDzk66yh8T0yAGl7wPPNe0Jtzd+976fa84nXnh6RAWCNgJ/oQcsSOfhPvL6JERBmRm/s5MqZQbZCoU5MSFK1TJUo6Y68GfWRL1vTS+mmY1SlyE/CxCzvo0WOFLMYfQsxEYWaHpMVq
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
Reviewed-by: Christoph Hellwig <hch@lst.de>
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



