Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 007D2606A330
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 09:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhiM4ud3
Received: by kanga.kvack.org (Postfix)
	id DEE926B05B2; Sun, 29 Nov 2026 04:05:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D9EBD6B05B3; Sun, 29 Nov 2026 04:05:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB56A6B05B4; Sun, 29 Nov 2026 04:05:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A17A36B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:05:32 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 226EA4055C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:05:32 +0000 (UTC)
X-FDA: 85487573304.20.5EB5201
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 5EAEB12000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:05:30 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YhiM4ud3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795943130;
	b=3KkZvSjw6MeUe8a2cQdfxrUDzntZ/+EDu0MzzZAZhhRGbFBO10xRbiPo56FMGodFpjDjit
	+4dfijPUXK+I+tksBawWbg6gPT7kfM93TwwjtMkTt2xSNHuZnnPXETI8GiFRRVbTQJHwa4
	Et6l6pCYqWXepAYE7H05ID/J2TBO4Ag=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795943130;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cDJQqqFuY4VRaas+JDisRGwJYeq8k/IZWnauzyP8Qz4=;
	b=ccy+7mETxtFDNyiB/xqtZ2pCi+KXo9HI55AABLU8gxP8WwbXOUooORF6+7UaXisH0+Ljst
	YG+AOmGLf/UnYnL6nV1uc4/cASLjRg0tQQYFX8mTXuvP6xB/USEZaLaOvrI0361BiqE+Nb
	DXfkQmFmjxWZmQjaZzkA0AMuqlM8ayo=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YhiM4ud3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B40D9433EB;
	Sun, 29 Nov 2026 09:05:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E7121F0092F;
	Sun, 29 Nov 2026 09:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795943129;
	bh=cDJQqqFuY4VRaas+JDisRGwJYeq8k/IZWnauzyP8Qz4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YhiM4ud3O/+/8MP/mZXzLW/fLGBiUYsU1aZKBbd7kcQqUEKMPfzBR4b80QcHsbhvR
	 Jj2GGItqy+Wiwz1rdLl8dF/kTVMpx5/rI5zGJU/M/TNyUvNaXtUN14BlWKFZcBHORP
	 P0r91N09hrIXM33ljUlhHkF9Ry8xmBKaTvOaF2Zh+KxhGKWnoCKS6g3rF5RYfCwsxV
	 bJDY1YF4fl+mN2ho0+Ka/3JBjjUzRsCUoNoevw5olBj3tYgmPbunTALNhqC3T7Jchq
	 gAg1JvyZsA4ejXMtcLOtZ8lvawmRgQ0Qr0jh9xexAHKfeGndwFWexYhapZ8B1DW0F/
	 7QhDMQsTHfibg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 10:05:10 +0100
Subject: [PATCH 2/2] mm/filemap: update the folio order range atomically
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-filemap_fixes-v1-2-1546675e3c97@kernel.org>
References: <20261129-filemap_fixes-v1-0-1546675e3c97@kernel.org>
In-Reply-To: <20261129-filemap_fixes-v1-0-1546675e3c97@kernel.org>
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>, 
 Ying Huang <huang.ying.caritas@gmail.com>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 ZhangPeng <zhangpeng362@huawei.com>, Hannes Reinecke <hare@suse.de>, 
 Christian Brauner <brauner@kernel.org>, 
 Luis Chamberlain <mcgrof@kernel.org>, John Garry <john.garry@linux.dev>, 
 Zhang Yi <yi.zhang@huawei.com>, Baokun Li <libaokun1@huawei.com>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, Theodore Ts'o <tytso@mit.edu>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3170; i=david@kernel.org;
 h=from:subject:message-id; bh=lwp4N6sX9bRrcWddZWr8pK3JDzWGmjqD9UV29NMG9TQ=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5X526rlR0JJZdWe9B6+5SuUVBxqePxJ688Gn929W73
 kmebtPZ2lHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBEmEUYGc4fPP2mpaHv/+ym
 KxO3XPmUezFvdeD27j1dXJMiOFS2PlzP8D9A6lxT7YX0uiDpO6VxufuFrn6ViztUH5EwK+lFgdn
 OjbwA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Stat-Signature: fkex9h4c8nt8cgjhjz97c4mxpypnkj37
X-Rspamd-Queue-Id: 5EAEB12000C
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795943130-741229
X-HE-Meta: U2FsdGVkX1/QwcxIa5wURqCQUARGjySXTn2XMrI6SXPHOMSkgi/lf3VvAsKUQTqFOXe2dBz8J6EXBLHi6An+HpiyKopGHPh1m3U/96+gEqBfAGSRcmk5Z0+7+0kQZifamBlQur7+wFLmrbsSQTGy41pG3vR3FqcMy1p1ygIKw7zJTchRTEIIGvnifiJjEA/Oi8apAdYpQ0gSIIMuC1wVR1nKXL+8tppv3zqS4LMKuqCxYMwfOH2DOZK0YjjtKcWWYxrK+qf6XPhZ8Cx10Gjlb5137UTlEZKv5gV+cMZI5Xt5wvmMzbDnzYJwLNpU8WnXzBEr12bG0eIxBuMACnkbgnA8KOEVV3mx75y+kRNwm1chv4PXegjlzp8JcNYtTii88KvxfEnc8H8NML2j16zA4AA+15l99T3EZ2AIt3I/OMFU5rSkeYAeayy94EksPl8+p2jK8umrignw4mAIevBFFx8skrTHL7xum7LqE3KGl9S3jHkQiFRmELexlzsbA22Syf79ASMe3bpJQgw2u55Y+m5qgb4GgL2PD/ZPM/9yutDk3j2fKIkepgUfaYiCqCZ29OJqUF0JVE8h4gq7G1DinMe2BntQrwTlos5Q2ENEx3qUvp4R201Ylb/+QVkJ6SVH2OADATPvAQJi7ZEJ+WxuS2RWO/SIrF4ySTA8tNRpuSd4VQxxCbBgFmWUMZ2gqMu/xEsNXSddqCbKbh6CgBorgsX3tMjK9pMUOim2Zlyg2cJWtIgWzG8c5cTzXxWtv1YT1L3uH1HCdnC5Qe3dZ0HzJPLPbGly7LeWtZL99KWXnZlShfPzOzCs/HkXK6nLK05V1rm4aJptvGO0GTx1iE4b9Y/CpKKMf3fsmfEd5zFt1BRKecZ7qcjr2aUekPq/dxLl/UpdPcRAfEhUUuyGMv2ZDPtUpBQr/t9A2XX1ieCqjkdPV1AvgolsnMn4A6N0prHPb/4MfcrCGfgKawbPbIy
 hLvJpAGk
 aF9hg3iNIt02MJRth4jNLNZlwbTW04nCtaHEVGKzbkrPxjFd9vRH79JQLpXXQvideWnJweZF1yq981KHnaKmIAH2UobJugvzKDgW3DbnEBXkIPrZy3Qctui/ukBO52znq75EdX9xUz+0T/CM5p/hsgwMpeZHrA8p/DYwlgbuW6kBTLI1/kZWneL/VuhSPA4QXa2f3dPed9FoKTSqiyy4hmhQq1XTTgEXwrptjF63Xs2j0sjP2VhjCDADUYGXxGFpS5fapkEdLl/wEpZ4YJVBNW0c0yz4vLithiTWRSzg+VHiLrtykEUCc+EwWz7SjGsW/VaczD3gZ5ybUa24t+W13ScaNIb5C+kB3ifjIZ7HFLps/bKxerbpJCFrQSERhcTxKu4wc1yxxteGOA+gKMszWkpwhAQbqDy0J3hvWEjT9rta0Lpa8log8d69KkPOl0rgsHQkJXg0JR/RxhtJ/NChOFsFq3e7UJ5BhL1gnix7n+PqeRn8KrGFgeHpm7NvIovOAgsX5xD6P3iKP8HbP09XcCJzjJTRFGuoyIc26sdMLTJciaM8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

mapping_set_folio_order_range() updates mapping->flags with a plain load
and store, assuming that nobody can modify the flags concurrently.
However, set_blocksize() and ext4_change_inode_journal_flag() call it on
active inodes, and none of their locks protects from concurrent
mm_take_all_locks():

    set_blocksize()               mm_take_all_locks()
    ===============               ===================
    load mapping->flags
                                  test_and_set_bit(AS_MM_ALL_LOCKS)
                                  down_write(i_mmap_rwsem)
    store mapping->flags
                                  mm_drop_all_locks()
                                    bit is clear, no up_write()

Consequently, we can lose concurrent setting/clearing of AS_MM_ALL_LOCKS,
resulting in i_mmap_rwsem staying write-locked forever or being released
by another task.

Let's fix it by updating the order bits atomically, and document what
callers on an active inode still have to ensure.

This has medium urgency, as an unsuspecting admin can trigger it,
leaving i_mmap_rwsem locked forever.

Fixes: 3c20917120ce ("block/bdev: enable large folio support for large logical block sizes")
Fixes: 58fd191f99f3 ("ext4: make data=journal support large block size")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust comment and description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/linux/pagemap.h | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index 73af18a373670..0363ce1b1e5ab 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -411,8 +411,8 @@ static inline size_t mapping_max_folio_size_supported(void)
  * something the core cannot know).
  * Do not tune it based on, eg, i_size.
  *
- * Context: This should not be called while the inode is active as it
- * is non-atomic.
+ * Context: Safe to be called while the inode is active. However, the page
+ * cache must be empty and must be kept empty while setting the order range.
  */
 static inline void mapping_set_folio_order_range(struct address_space *mapping,
 						 unsigned int min,
@@ -430,8 +430,8 @@ static inline void mapping_set_folio_order_range(struct address_space *mapping,
 	if (max < min)
 		max = min;
 
-	mapping->flags = (mapping->flags & ~AS_FOLIO_ORDER_MASK) |
-		(min << AS_FOLIO_ORDER_MIN) | (max << AS_FOLIO_ORDER_MAX);
+	set_mask_bits(&mapping->flags, AS_FOLIO_ORDER_MASK,
+		      (min << AS_FOLIO_ORDER_MIN) | (max << AS_FOLIO_ORDER_MAX));
 }
 
 static inline void mapping_set_folio_min_order(struct address_space *mapping,
@@ -448,8 +448,7 @@ static inline void mapping_set_folio_min_order(struct address_space *mapping,
  * indicate that the VFS can use large folios to cache the contents of
  * the file.
  *
- * Context: This should not be called while the inode is active as it
- * is non-atomic.
+ * Context: See mapping_set_folio_order_range().
  */
 static inline void mapping_set_large_folios(struct address_space *mapping)
 {

-- 
2.56.1


