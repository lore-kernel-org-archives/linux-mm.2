Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7EC2E606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8Sjoy/b
Received: by kanga.kvack.org (Postfix)
	id 9346B6B05BF; Mon,  7 Dec 2026 21:42:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E2BF6B05C0; Mon,  7 Dec 2026 21:42:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D19A6B05C1; Mon,  7 Dec 2026 21:42:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 47F3A6B05BF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:42:11 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CF1F2120B5D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:42:10 +0000 (UTC)
X-FDA: 85519266420.16.0B7A4FA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id A95E41A000D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:42:08 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="L8Sjoy/b";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of devnull+akafelixab.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+akafelixab.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796697728;
	b=3vlf8o6o8w3xCORL5rwey9cN1biG9VOYuTL9cZoiABMei/726GCnl5eZFwuv1LP9vGAcTU
	Llvc+Q/wO6IBEJqsdujtlQx+6sj9YgnO82PNizFDHS4sMLdrFX/koaJlXyV6Tlz7Q9IZt+
	8K0wcCwD4tGytzJx0txfuL4jzNM9I+c=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796697728;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=E4I/DN3sNl1njqQbuIqXc17V7gJK/rkbc0JPmnTwOE0=;
	b=XrUeDee7pVQCS+uKuCTrG53yxUQrksvbzmyrFaqjgL2Ks3WbPV9E0gUU6tvtd0Gzrbvgbz
	ZLJ2Vzm6Bt4vWh3l+miTul2YErp1k5pAlJ/WOr+B6ypGWaDi7XHv00Uz+oGcF88ekOA8Jn
	nIJm8uXVU4ycW0V75nos6KEzm0ZUpkM=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="L8Sjoy/b";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of devnull+akafelixab.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+akafelixab.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 02DCD418FD;
	Tue,  8 Dec 2026 02:42:08 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796697727;
	b=3FNaRdn3CAXSxVyNIYr5Z0vZTW+5P5dMX7kWgAL/K8RJ8aDVaETHvYchOaVEVhMdy2+P
	 M0POTDN9Qe4qv9Vvm2spBdqs7yoYtVe7hZbDhceWHfqQ2LeIOm3jCXs75iM9BLA+RjWMJ
	 dxwOG/4Qz/+BwMKvl/sGM3HhZ1tmHl3OTVwFp1gwRsyOcvuR+zotrf/P9t47cVN/XEDL+
	 5WQRLxS/UaZdW0lcCYvRvObNDAdqBljN0OWjjjK1ddGHUHIZff1KNkjqKkhBLnL6+YBg3
	 ZZ1cHfoaYDAIyDUFAlAx6MKtUgzwgxhAekpwb95cicb+RlVQ6XnS5f0g9GibbjPZS9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796697727;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E4I/DN3sNl1njqQbuIqXc17V7gJK/rkbc0JPmnTwOE0=;
	b=suZvyBtEk2Ik/zykclzf97Af27MHT1j3WPmkSRWhL7tj31bNaE3Ky39pLfdBw1xcqfWU
	 6x3R37qQ2b6vsdw/kacsnc5QoSpm6WG0aG/ObMs2tBM/bRBbZQcy7xBHNiy6gTJTFHdQc
	 F6HChjZgSc8O6lVey9gM8wk1vflFdeHd4vR7/KGzIwq722rhNtc+vao2HehMAirD3Wugy
	 epkXNxlYv9EX/lZfpAnGbnOVYejwPGM1hgScMCQEOQHoxEdqYKqEhdcCwUQoRQEE6UAAz
	 gE3FtQF7vgueVp8HC7nZ6b8ktWZcaIjsnbrZlTfUxvRBUehjJxtMZkdnKNwTmekBNUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 592FD1F00936;
	Tue,  8 Dec 2026 02:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697727;
	bh=E4I/DN3sNl1njqQbuIqXc17V7gJK/rkbc0JPmnTwOE0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=L8Sjoy/b8pQ18LkRHJI1ugJi45kFEEnGe/XXPUz2N5AoWhyiuL01Ai0Hps7MnW6nF
	 aNlxJDxIJTumJEVz0/HYWpWZB762esWaGcGj0jW5efynh4UnvLUBFIcX4njpl0/RPv
	 FqQWoZyTH2MPL/Ols4SZpAhnTE2oxeC9E6tJOE1EiCRhU1k1Jy8GUqtvcZqwHpFOA5
	 iXP+H4amokjdsu2GsL1Yi7cOCm7xfd2MgkjBxzDlZL7WiStUByebcajIKiQuEeRkU+
	 nPnUik6UPa9uS7XPiGZ8yHsns9OLKfFXQ/a4mC82AwlZLXfmUL12fXnXcdBJEbAbnB
	 keKd+tdjfDocQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AEBDB510D0;
	Tue,  8 Dec 2026 02:42:06 +0000 (UTC)
From: Felix Huang via B4 Relay <devnull+akafelixab.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 02:42:05 +0000
Subject: [PATCH] ocfs2: use kmemdup() for inode block snapshot
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-ocfs2-kmemdup-v1-1-fc7319de03f7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHxuF2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwML3fzktGIj3ezc1NyU0gJdA8NEi8QUc0sTo8REJaCegqLUtMwKsHn
 RsbW1ACFxTuBfAAAA
X-Change-ID: 20261208-ocfs2-kmemdup-01a8ad7942aa
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, 
 Joseph Qi <joseph.qi@linux.alibaba.com>, Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>, 
 linux-mm@kvack.org, kernel test robot <lkp@intel.com>, 
 Felix Huang <akafelixab@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796697726; l=1710;
 i=akafelixab@gmail.com; h=from:subject:message-id;
 bh=fQffZDMJmXvdaytFZr+FeEZPh1u5abAjmL7A2hEibaM=;
 b=TqdUJfarsofA+dOItWF9K1pqDteksSsmjO5zy1kEjrXjhojhfXH+QjP66PnhtwXEi8O1Dp8PR
 XvMv80ipEUzCwCyPObCX6nuc+GnYnL3dwYgq+itmrMg+js7ksTtnOEH
X-Developer-Key: i=akafelixab@gmail.com; a=ed25519;
 pk=6MoLrBqDKJkot4/sEt5Pr+LeVaA+/rrfU9vhtrwkj1A=
X-Endpoint-Received: by B4 Relay for akafelixab@gmail.com/default with
 auth_id=1725
X-Original-From: Felix Huang <akafelixab@gmail.com>
Reply-To: akafelixab@gmail.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: tzuc964zuyi1erqp4b1o16ykqi8ysj8h
X-Rspamd-Queue-Id: A95E41A000D
X-HE-Tag: 1796697728-750768
X-HE-Meta: U2FsdGVkX180uzFqli6yY8IjijlItXDD1I/UHwGDBFvh9T8tMdBp9rBKA0uZs+0GiTTaAkjMKmKWfNPqU2nzQ5Y8ye72ZN13QPwZs79/ej17rnNGwBm5fBBWNOjVHJPnQUQBZBrIrk29mF1iYSXVzu3OSaIx9Qq1ogzs6de1M6f1WuEcV61EUsJEMk3n6WKXqszqOTzCEn/rX8Nk0/yB2xjpkxUOa+r8WxILo39RPN5yPS/sc0C82Z55u1DmLcOtCDIy09aciK82AGJ7ZnxXoBZQ0l4y+PRp22I7FYYpdXTPaCSa6HyNRuc1k3tpu0JeXOMI8bliEfD7Qjg2ltpvw7xhnVBhV6xzvbksyAhaNtgZggWOkxj+kOfoLx9KIQu9+9vWPTIPP6WwdBf+EHZGiG0BUZuKoG6tHTxVKBMpi+mmfzn6qVNHidmnO6OKjKJQWKFCKhz9jWEwtFKwilyt256wY+X3hcAVvf2Y0XJuk6B6y/OHCoFLMT+I3AsVtoLyKoYas9iYQzXuWW0CEA7BwtFHoANThOacbfnFN8dVYlcvxLXY5RVExp8TnDO69ij6mcXJwo3A0w534yy+fbV4nkgVXQjg/KjFdzsxSPS9OwcEUcf+J1/21tBJp0HgHofLvey6fHmrrfP8PZQlvuAb/rm9+FfU8EGWo5yGyyHZHGwnMQ+0olOxIar6kYFnm403BCSb55fOCGWNOUXlwi19Hx07bEwuDMc3PWDwiTiDaL7UF/Z3qQR2YexCB5T5S4JkHIyvx7XlL0I+cqZGVcsIheWKH4DJgmtjvALQDSkmMr6SxJkQmmugparPSEuAukarsahN8omU/fOKVzSOUxo6IZslS+286ZxM7XLTUrqsSiernMe6TXVALH4LqP53+9WLW/5lGX/fmwQvMvC/0PKUqDbQ2/ixkct5IPrs/x0nZpRbSbCk7oStWwL2Z9ClmBayH8INawbmbZHoCl/qgdy
 NRAOfI8x
 6NEWQ9Wn00uwgn9zvME+z/V9qzkT7CGfNmpsuVNMmgieqOr69/CCKeX8rPDE+WEVz5w/fddeO6vy7NFBuFY6oqIKwmddeG2b+y4hcVQjBspLrjenVv1jvTuHMHIWdAGybSnDgIPU/ix/nBCZXkZxCOsWN0NBxTBOIKQhZCc7pWAs5/xRlPmx0GGb2GLu9/o/IA6+hG8JXbnx/GB3djc6zCWGdkpRkgLbpuiksLFPwMpieXobNru7+OWbm2NTg6Zc9l3vuHLBOwUKp2cusJzNjB35Fi7pnnzXbhWjoJwS8Ac0BbVMEpriC4p+vmwh6jrNCHZj1EyMNthYjF/CtQwiXomE8fZx+nM//0U4rSJXb01xLdodf/hP55h01+IWbt4CBV0cXmjMtiEmVZ3etYKyB1dzOTaUxhV/0+e1a/1tiH4bF8mJUwh0+Uhpun0TeMYTuMvPDI+D0ZxvRUovtleFbkE0c25BvbLsVIi6Uhp4OpELezzoLYNfuMvmk+hrlbY4ktg55gTCvDshxU9Dx4g1l8vJJEeaHrmSopjNhhQFAMAYOU63hWJnr3pbrU1iRcDZT7Z/BaWvG7pMqXczHRIKx/6QJlS6/dIVSbhvJsKxrIoUshc5fDiOEs6DQF3bTdKCtha7PCddczWIMva8PXY+Y0WfBATF9MSV6ii+fC553DVYi+4ERhnt8IdvZbqq+9WNd4PATrr3k7u040G1JRk1bJUx7Rat3EY/VVp93lolAocuY0IuEJdequNhHXMZXYgsCHvFBv5BF9IPc4YgptMp8F5JTJmKKeBVpMcrmtRDn7uy4Vn3og422OzNy/6CUHp+9w7GsM5s1NRrzCIIxBeVZrKjXvt5uT119hv0VmcgO2x9zPBhBKc0/P8nwUOcn+QkrTCgxdiM06ewPuBGFOLOQYtjaI+TiulzZqMbbbswG9Xm8RoZXflmGyw4P424L74Muq3p/KjTSpcX+q87rNUKb0C57d4hX
 F7Jjz+wy
 DT+FH+rUlEMAhphgX11cQj25Efk1VWjS2g+DB52TWs3aY2ZbB+ECaQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Felix Huang <akafelixab@gmail.com>

Replace kmalloc() followed by memcpy() with kmemdup() when snapshotting
the inode block before filecheck repair.  This simplifies the code
without changing the allocation flags, copy size, error handling, or
snapshot lifetime.

No functional changes intended.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261207111358.DjlJKfBq-lkp@intel.com/
Signed-off-by: Felix Huang <akafelixab@gmail.com>
---
Cleanup for a Coccinelle warning reported by the kernel test robot
against akpm-mm mm-nonmm-unstable (the commit id in the report,
6a1a4080bd91, no longer exists after a rebase).  This patch is based on
the branch as of d69357a7d8dc.

Build tested with CONFIG_OCFS2_FS=m and =y.
---
 fs/ocfs2/inode.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/ocfs2/inode.c b/fs/ocfs2/inode.c
index bf3b30da86d22638721f8cb9db15be57352e367b..e42e0a06e8840e26916388f6409c6ddc5d924175 100644
--- a/fs/ocfs2/inode.c
+++ b/fs/ocfs2/inode.c
@@ -2291,10 +2291,9 @@ static int ocfs2_filecheck_repair_inode_block(struct super_block *sb,
 	 * taken afterwards would record that stray flip rather than what was
 	 * read from disk.  A field by field undo would not restore it either.
 	 */
-	orig = kmalloc(sb->s_blocksize, GFP_NOFS);
+	orig = kmemdup(bh->b_data, sb->s_blocksize, GFP_NOFS);
 	if (!orig)
 		return -OCFS2_FILECHECK_ERR_FAILED;
-	memcpy(orig, bh->b_data, sb->s_blocksize);
 
 	rc = ocfs2_filecheck_validate_inode_block(sb, bh);
 	if (!rc)

---
base-commit: d69357a7d8dcf4c815773d1f8c2f300b5dd19c82
change-id: 20261208-ocfs2-kmemdup-01a8ad7942aa

Best regards,
-- 
Felix Huang <akafelixab@gmail.com>



