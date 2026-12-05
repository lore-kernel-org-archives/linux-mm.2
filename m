Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17348606A335
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 07:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SnA+7Zt0
Received: by kanga.kvack.org (Postfix)
	id 3D74C6B05BC; Sat,  5 Dec 2026 02:44:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 387E86B05BD; Sat,  5 Dec 2026 02:44:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C41C6B05BE; Sat,  5 Dec 2026 02:44:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0A90B6B05BC
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:44:13 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8931212011C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:44:12 +0000 (UTC)
X-FDA: 85509141144.25.6555A3B
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	by imf11.hostedemail.com (Postfix) with ESMTP id 297C340008
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:44:08 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=SnA+7Zt0;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf11.hostedemail.com: domain of zihengw03@163.com designates 117.135.210.5 as permitted sender) smtp.mailfrom=zihengw03@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796456650;
	b=cq6/NPEufkOKMlb9/5BWta9W1O+Qhn/Kp1SQmC4EwgXBtRhwvhfjWgCKB6Z6oJmAN201sF
	hBbde5oMO6rUUNiWXYpeDhr0HG+SHvzD441qdf3EnV5ChuiKQKLOqk2Md6U0Cl8SqYj6hi
	kgi4iIQq+O2Jmgpd2iV9ieyfvLMdjoQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796456650;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=97KP3FZoYNIQUFqDK854B9yfckcoYa0vY1zv6cVFePQ=;
	b=B43sUhvloHy3jY/dDBrwsTgbEqFBn8dfHtBFP+KilmZ2dmCZzox6UYiQN2JwEWJ98Fp6EY
	VNFDxcykwzz9fr8aRcMaEIzsPhoizwTwmOh2ldGPZkCoH1gZOcpvWJv0N5bCcPgI7OhDTZ
	qln3St632zsQVcgTBN8yA9CqVxYnDuI=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=SnA+7Zt0;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf11.hostedemail.com: domain of zihengw03@163.com designates 117.135.210.5 as permitted sender) smtp.mailfrom=zihengw03@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=97
	KP3FZoYNIQUFqDK854B9yfckcoYa0vY1zv6cVFePQ=; b=SnA+7Zt0qKOLpJcESl
	KIBUFYpxShTnNkzdgPHPsKziX6TwlP20WPeGrmN/Nj9ygupOMuLYDrq3e+jZSgbO
	N1begXsjAsPSsLGYwcnB2Cp0S1SyCVwdrhPPYPsXFKtEs9JOEWe9GU7j9K4MAwHl
	nKfT9ILfSi3b9V4u8es42me1c=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDHtji7wBNrEIjfMg--.9000S2;
	Sat, 05 Dec 2026 15:43:56 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] lib/test_hmm: hold devmem_lock in dmirror_fops_release()
Date: Sat,  5 Dec 2026 15:43:54 +0800
Message-ID: <20261205074354.83986-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDHtji7wBNrEIjfMg--.9000S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFy3Kw47JFWftFW5Gr45ZFb_yoW8WryrpF
	1rGayqkryDAr1Igr12va1jgrW0kF1Fva1v9F18tryfCa45X3s0qr9rK3yY9a4Fk3ykGF15
	Xan0gr1kJayUAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jkR6wUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hz+T2sTwLypswAA3d
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 297C340008
X-Stat-Signature: 3aom7s6ees9fxrjbfr4khy4nu4m4gpjh
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796456648-269465
X-HE-Meta: U2FsdGVkX1/axkhYY2wFKPN57GxfIjUESSBqjelCcpgBpY4fPSU3vPWe1sr7RQeNelYWn2zAOqmWfP8bG/BNznT48A7RLHSwHEthYtFcSJ7h11PHykhp8Rs1P0Xr2Xq9fkFr8UW89pF5YIYDasS3XZiynR1y0ghmdPnZD3RkroxMnB6LLjx4yhzM4SUEzf4VlAzr/WSkgRzcn88Z79dbP+E5G3ULj24NxEv3dzedHC3euO+q36y8DqEqWjGicOqrNScxjoY59b7xvBHjPugTWl6/TYhqMRi1tewmRVy0cTW2lVYNVbaUO3P/cxuycPwT4MS/zSieknUWCvAI8n4GxwTZGUhwC4AD96ykkG8McvHJE1AK8ugw+RGqa1GMs59JgwpYk6fT/toq+/w/0EuXQ6Jb3JkoxlVKx4ieE0ur1W8zZw5YBo1fU5mepaHQqP1olS6w8cQxJ3pSe/Tvv3IJVr5KK7OHWCbNwlPrelG93emEpA/gmclHgxh0qqIAz03IPetADvaxyD7DVCSJFHdJjfFHE5TEDMMvNNt8s7DfxihJzhKD8VrbINJBKkCcNSLZeJ1vhd9bedbwiqqQnYmAhFbbevbc0ocLRYY/JoNLtVD9MUBTKyHpQNrByFaa2gf597EVmSzHba3OArM+mnQi+fOlTNa1ucAx4FLrEDnAtZePK/7ELgjdqZ8ChkOlqDzyLbXQ7XmVe/np7FpwIjOQtfKgO5gpUqMp7xdvsP/W2aaUQAWWNl+AH7cgGZg+57MKiwX6fdxAi84ieJQ0ewELRaBiEMp/9OsHOopmJQAhPSGhHmSEwXMXZ/xMV0DEQF9y9vl4qyW84B+HUis1uorf6PQzqVmeNAAbWDzFwCeq4WLoHnN/bp7qeWA6nhAvi2RuX0yhRjFJ5AWuvxHzJuc7eo84ZV6vl5/1O/LjwjMfEaMzwRNYu4ixsX5RC4PqBBPRO14rtk/JYnULtBUzBQM
 gsi2Uu+G
 jPAn/m1MSl3d7lMbnC3lm/UCWilCdMJNi2sl9bXFivuCTGhGnpu54f3yOzzSOd+a9Ymm/GK7T4keJmFQkLk1tbhr+/IQnGDu0L/4jULjzHQVUaVRfRfMEN0Gij7r+58HRwoaiFXSi+pwU/UGImkayTM3ioa76dADno8KH4c3RNrLwrwiCyY+tsYX8AMZ1XrOPfhFERYlOB9SrQqvRZsQZRw9fWVK5DJ8bSZHJy4f6AtH2bgO7p8zoLRGuQk5FdqY+sEmLIY5k9bCukYNohiowF4HLcuD51OaKzEEEcHWmlVK+9KLkr7PuwvgvUhF6J33HpC/Vm+gUyk6bh8dA+TGxfpQ5Qq0Vuvlmk7aG4ip8RRuEOO00Ik1k+e+bhwl2bC/x6YqgAim22J1x//wbc4J9a/CuGevJTibRds8iMULfjkHkw6X3e29ZC07oQOYvAyV701dzIlAcADiWlRT6RiGNeu8ZnStjsli5LJeJOGVMZnGEam/LGHWwitgI6w+0KQimkE01h+o788MJn+aDFFHlhTMBLLFBPX9bejBt2GfRUTZ+a54=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dmirror_fops_release() iterates mdevice->devmem_chunks[0..devmem_count-1]
and calls dmirror_device_evict_chunk() without holding
mdevice->devmem_lock. A concurrent HMM_DMIRROR_RELEASE ioctl calling
dmirror_device_remove_chunks() under devmem_lock can free each chunk and
the devmem_chunks array while dmirror_fops_release() is walking them,
causing a use-after-free.

Protect the devmem_chunks walk in dmirror_fops_release() with
mdevice->devmem_lock, matching dmirror_device_remove_chunks().

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 744dd97752ef ("lib: test_hmm: evict device pages on file close to avoid use-after-free")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 lib/test_hmm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index a09a766b1..cd6e30138 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -243,6 +243,7 @@ static int dmirror_fops_release(struct inode *inode, struct file *filp)
 
 	mmu_interval_notifier_remove(&dmirror->notifier);
 
+	mutex_lock(&mdevice->devmem_lock);
 	if (mdevice->devmem_chunks) {
 		for (i = 0; i < mdevice->devmem_count; i++) {
 			struct dmirror_chunk *devmem =
@@ -251,6 +252,7 @@ static int dmirror_fops_release(struct inode *inode, struct file *filp)
 			dmirror_device_evict_chunk(devmem);
 		}
 	}
+	mutex_unlock(&mdevice->devmem_lock);
 
 	xa_destroy(&dmirror->pt);
 	kfree(dmirror);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


