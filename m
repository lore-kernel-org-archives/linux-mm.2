Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06C36606A337
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:33:09 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 0A4626B05B7; Fri,  4 Dec 2026 01:33:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 02DFE6B05B8; Fri,  4 Dec 2026 01:33:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E5F216B05B9; Fri,  4 Dec 2026 01:33:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4E1C96B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:33:05 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 003B51C33BA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:33:04 +0000 (UTC)
X-FDA: 85505333088.28.C53580F
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	by imf05.hostedemail.com (Postfix) with ESMTP id 4E08310000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:33:03 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.161 as permitted sender) smtp.mailfrom=listout@listout.xyz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796365983;
	b=iThQUzxNhSM6oJ1jPBtEpB/TxX/7IAFQNxTQ5uUdX9Il9GxsJZ3dJhuNLJK1h6TlVaEJoO
	AEJNb0dtW77y99zyxnjKQ6gfGwFBRAfzoyP5d8pvMwLTxl9ndH/3utNnFy4WWzrKCcctDa
	MaPaSiEUGTvoSx4yoP5F9FHbyBdpYWE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796365983;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=us2gru6JH5DnuL61/xgaht4gJ7TPS0chGbe6R2p5zxM=;
	b=OTzc3nEIsBVD8/4c2XcCUeMRiFpchnjUgjE8WEAHIjOqJkyE/r667lTxmVPZkfjBKz3fqn
	n0yVVRH6mh9h+A/2jwutSDpSRmZ9iYU+xpEgayrkW87rzk5BLDQ7FCOxmNsyjz5yMEny1x
	YkQKYxBFl6vSm2lGt2YUMnGRY4w+ZS0=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.161 as permitted sender) smtp.mailfrom=listout@listout.xyz
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jghWc3R3hzKng9;
	Fri, 04 Dec 2026 07:33:00 +0100 (CET)
From: listout@listout.xyz
To: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <quwenruo.btrfs@gmx.com>,
	Chris Mason <mason@kernel.org>,
	clm@fb.com,
	david@kernel.org,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	peterx@redhat.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com,
	Brahmajit Das <bdas@suse.de>
Subject: [PATCH v4 2/2] btrfs: re-attach folio private when a released folio gets dirtied
Date: Fri,  4 Dec 2026 12:02:35 +0530
Message-ID: <20261204063235.1033893-3-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204063235.1033893-1-listout@listout.xyz>
References: <20261203133059.2193197-1-listout@listout.xyz>
 <20261204063235.1033893-1-listout@listout.xyz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4E08310000A
X-Stat-Signature: m3ob8zg7ozse7utfefoketxdeghiikaw
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796365983-99759
X-HE-Meta: U2FsdGVkX197grTphU0KFJLI649mLwR+OX/vxhb2ut8pDAwq7KrYaIjy2rAKKAt1H1pTlFSYeYAO0Z6pKO7lk3JnJuXTzhTRQ4WQaqAqthRveFy2L4x2s8nb3B40l8HpmtRgWwQyjXlEeKZV61sBDAO/LjDS8E/amdrqlXIbu2XP/NsWgZsEl8zD9jMwPA4NNOhOwJoKWHoCx0MjV6dv0qtGQIIWSmN6uYlZryypz1bVi26f6gKxbiMKJ1umjvwC9qTDFMMIbs7Eo2U1h5SuYmAzAl9ytH2Vp+EnOcv285leTqs94uiLULILTGNlG0MZnwTfW6sw/lFNqWv5f72TY1QWQSrBgZKtWcocDESg+dYB5MKZbmf3EUYttagfxK7WI6aqpcVcpTU07GRFSbwJRjntkvxA+fv7UTH4W4jYguiqksccPPqWG7uTv4TKrgC9erF4URrawLJ/sRGKaQhk/vFA/NT4cNwcqXD4xW9mqlPQFIc1DbvNz3xeBQImcY8QaQ4B1iP9Tcu3OoFtacq/jysD4DLW163RXwY6/WJI7KPwoHNESfgaChjQ+XKbp6LCDAIq6aGZuWQM8WT6kkZmhVKQIVV8xGcnhWY1S0FSZ/mybkstUKWs7gkvZbuC6Ljp/Jwt6Jpm2vIDEz4X8DQqwcHWHU18rGU5izM3eNnD3QwrF0p8aszwBQg+lzo5UtgF3qdVkdci3kPmrKalzq8hqwP/Sgy3Lg6BIwIpuPtPU8Pp5JjMfoiClQoRsdiezeLYjuRAdY7sY61suldnzoxtEy6p6XnJpjNTklSrSn5tMFajFtfvHtxP5VGomPIwZSdeAhiEu7IdtEK3+AuR11qpcGcxE9SIiIuer40vgq0W1nW5576CfsNSjhB+9YqOPUaER99xDhS+X3Tv5zCn3kc0XT8MsrYbeTgbFw33MD2W5XDKVk84Dcdl/H2CdlqLQgp5mnr+/SmZSQ+dB2u7lR7
 JuU1FbSh
 VUbl1HVCg350CmEcDtR7cY+sq8rPzEq6B+j5j64H5ZTTjOLQoLmVf9Z8RdYG+CCuI0J7yMMpg+I+oIKe7/3X4FSxnJ5H0BuMM7pz9ELJNwb7LvoZM1Smpva4hppFowyGQSHUdnOHKFmzv7OPoVN9d5DBtZtEoaRUOubJii9Gc1LvFdh33qbjn1DHzqKXL8R6f88LgHJF74/6oXvEBukkjvV/W4SsJF34P+A7H5P1Bj5aMikLV/BUIRRSUdJs7jGaNm9r/eap70WdQB7OuKGmA5eNW90wKP1gDCOxUETEgX1BA3nIWhWV3na7uGsQYjbH9E8RtWO3BL3p+frWxP3S1/2MYSvMaGg2ZxTjwQN6PmP2xgD0yPMwdGsBMthQDBZlA54g62DkhHntLh6+V5T+9m3Ryn061ODMmN3V/eYdrv89eIK530AqjW6s8QnubssJm7YIM848vVGoX+KAcgeAZ7N5WupgQd73qT+MHXQMZTej1rIJ1kccKJHB0vOJDc98LFH/CPgJwWoQgo5tDTuPjvXa3KMuDSi+SChZ6ky8nrTjsTAaz7AEo69dajW2u0oNXH5bHdS8wFgqxp02BcdD3tr0fIvW9K4j6UI+WOoMr+XIVl+mTylP0e0R95GdV+YamysewQjdPIh6omosj0pi5ahcxTyzKXp4cG9bYDfWJrgYJ6mpcPPiqPDNhsQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Brahmajit Das <bdas@suse.de>

syzbot reported an assertion failure in wait_subpage_spinlock():

  assertion failed: folio_test_private(folio) && folio_get_private(folio),
  in fs/btrfs/inode.c:7616
  kernel BUG at fs/btrfs/inode.c:7616!
  Call Trace:
   btrfs_invalidate_folio+0x26e/0xc50
   extent_writepage fs/btrfs/extent_io.c:2058 [inline]
   extent_write_cache_pages fs/btrfs/extent_io.c:2843 [inline]
   btrfs_writepages+0x129f/0x28c0
   do_writepages+0x338/0x560
   filemap_fdatawrite_range+0x1ef/0x2f0
   btrfs_start_ordered_extent_nowriteback+0x305/0x6e0
   btrfs_page_mkwrite+0x856/0x1a40
   ...
   __gup_longterm_locked+0x1032/0x15c0
   ...
   blkdev_direct_IO+0x121d/0x17b0
   aio_read+0x33a/0x4d0

The program does an O_DIRECT read into a MAP_SHARED mapping of a btrfs
file, while the same file is being truncated.

A dirty folio of a btrfs data inode is expected to have folio::private,
but a folio can lose it while it stays in the page cache and is pinned
by an in-flight O_DIRECT read, e.g.:

  truncate_inode_partial_folio()
    folio_invalidate(folio, offset, length)
      btrfs_invalidate_folio()
        btrfs_release_folio()          /* folio is clean */
          __btrfs_release_folio()
            clear_folio_extent_mapped()
    folio_split_or_unmap()
      folio_split()                    /* fails, the folio is pinned */

or from any failed large folio split, as __folio_freeze_split_file()
calls filemap_release_folio() before folio_ref_freeze().

When the read completes, the folio is re-dirtied without notifying the
fs:

  bio_release_pages()
    folio_mark_dirty_lock()
      btrfs_data_dirty_folio()
        filemap_dirty_folio()

If the folio is beyond EOF by then, btrfs_data_dirty_folio() does not
touch any btrfs state, and the next writeback calls folio_invalidate()
on a folio without private, triggering the above ASSERT() in the
bs < folio size case.  If the folio straddles EOF,
btrfs_folio_set_fixup_dirty() dereferences the NULL folio private
instead.

Fix it by re-attaching the folio private in btrfs_data_dirty_folio()
if it is missing, the same way iomap_dirty_folio() allocates its
per-folio state, with GFP_NOFS | __GFP_NOFAIL.  This is safe because a
folio only loses its private while it is clean, and a clean folio has
no writable PTEs, so the atomic callers of ->dirty_folio() that hold
the PTE lock never see such a folio.  The bio path above dirties folios
from process context, as bio_check_pages_dirty() defers to a workqueue.

The folio was only released, not invalidated, so it can still be
uptodate.  The new folio state starts with an empty uptodate bitmap, so
sync it with the folio flag there.

Note: syzbot has no reproducer for this issue.  The fix was only build
tested, the race has not been reproduced locally.

This patch was written with the help of an AI coding assistant (Claude),
from the syzbot report, console log and review feedback.

Reported-by: syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d6f123d4060990f0f3ff
Fixes: 0680cbbf39ca ("btrfs: trigger cow fixup via dirty_folio()")
Signed-off-by: Brahmajit Das <bdas@suse.de>
---

Notes:
    v4:
    - Allocate with GFP_NOFS | __GFP_NOFAIL like iomap_dirty_folio(), and
      drop the GFP_NOWAIT failure handling and the extent_writepage()
      fallback (Qu)
    - Sync the uptodate bitmap in btrfs_data_dirty_folio() instead of in
      btrfs_attach_folio_state(), dropping v3 patch 2 (Qu)
    - v3: https://lore.kernel.org/linux-btrfs/20261203133059.2193197-1-listout@listout.xyz/
    
    v3:
    - Split into a series (Sashiko AI review)
    - v2: https://lore.kernel.org/linux-btrfs/20261202041853.4184717-1-listout@listout.xyz/
    
    v2:
    - Re-attach the folio private in btrfs_data_dirty_folio() (Qu)
    - v1: https://lore.kernel.org/linux-btrfs/20261130182637.468143-1-listout@listout.xyz/

 fs/btrfs/extent_io.c | 13 ++++++++++---
 fs/btrfs/extent_io.h |  1 +
 fs/btrfs/inode.c     | 23 +++++++++++++++++++++++
 fs/btrfs/subpage.c   |  5 +++--
 fs/btrfs/subpage.h   |  3 ++-
 5 files changed, 39 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index 9dded5c670de..9fc36215febf 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -923,11 +923,12 @@ static int attach_extent_buffer_folio(struct extent_buffer *eb,
 		folio_attach_private(folio, prealloc);
 	else
 		/* Do new allocation to attach subpage */
-		ret = btrfs_attach_folio_state(fs_info, folio, BTRFS_SUBPAGE_METADATA);
+		ret = btrfs_attach_folio_state(fs_info, folio, BTRFS_SUBPAGE_METADATA,
+					       GFP_NOFS);
 	return ret;
 }
 
-int set_folio_extent_mapped(struct folio *folio)
+int set_folio_extent_mapped_gfp(struct folio *folio, gfp_t gfp)
 {
 	struct btrfs_fs_info *fs_info;
 
@@ -939,12 +940,18 @@ int set_folio_extent_mapped(struct folio *folio)
 	fs_info = folio_to_fs_info(folio);
 
 	if (btrfs_is_subpage(fs_info, folio))
-		return btrfs_attach_folio_state(fs_info, folio, BTRFS_SUBPAGE_DATA);
+		return btrfs_attach_folio_state(fs_info, folio,
+						BTRFS_SUBPAGE_DATA, gfp);
 
 	folio_attach_private(folio, (void *)EXTENT_FOLIO_PRIVATE);
 	return 0;
 }
 
+int set_folio_extent_mapped(struct folio *folio)
+{
+	return set_folio_extent_mapped_gfp(folio, GFP_NOFS);
+}
+
 void clear_folio_extent_mapped(struct folio *folio)
 {
 	struct btrfs_fs_info *fs_info;
diff --git a/fs/btrfs/extent_io.h b/fs/btrfs/extent_io.h
index c55b37cb24b7..1da7606efaad 100644
--- a/fs/btrfs/extent_io.h
+++ b/fs/btrfs/extent_io.h
@@ -285,6 +285,7 @@ int btrfs_writepages(struct address_space *mapping, struct writeback_control *wb
 int btree_writepages(struct address_space *mapping, struct writeback_control *wbc);
 void btrfs_btree_wait_writeback_range(struct btrfs_fs_info *fs_info, u64 start, u64 end);
 void btrfs_readahead(struct readahead_control *rac);
+int set_folio_extent_mapped_gfp(struct folio *folio, gfp_t gfp);
 int set_folio_extent_mapped(struct folio *folio);
 void clear_folio_extent_mapped(struct folio *folio);
 
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 95c9530554d0..5d598d143880 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -10739,6 +10739,29 @@ static bool btrfs_data_dirty_folio(struct address_space *mapping,
 				    round_up(i_size_read(&inode->vfs_inode),
 					     fs_info->sectorsize));
 
+	/*
+	 * The folio may have lost its private while it stayed in the page
+	 * cache, e.g. btrfs_release_folio() from a partial invalidation or
+	 * from a failed large folio split, while it was pinned by GUP.  When
+	 * the pin is released, the folio is dirtied through here, so
+	 * re-attach the private, as every dirty folio is expected to have it.
+	 *
+	 * Like iomap_dirty_folio(), use __GFP_NOFAIL.  A folio can only lose
+	 * its private while it is clean, and a clean folio has no writable
+	 * PTEs, so we are never called here for such a folio from the atomic
+	 * callers that hold the PTE lock.
+	 *
+	 * The folio was only released, not invalidated, so it can still be
+	 * uptodate.  The new folio state starts with an empty uptodate
+	 * bitmap, so sync it with the folio flag.
+	 */
+	if (unlikely(!folio_test_private(folio))) {
+		set_folio_extent_mapped_gfp(folio, GFP_NOFS | __GFP_NOFAIL);
+		if (folio_test_uptodate(folio))
+			btrfs_folio_set_uptodate(fs_info, folio, page_start,
+						 folio_size(folio));
+	}
+
 	if (range_end > page_start)
 		btrfs_folio_set_fixup_dirty(fs_info, folio, page_start,
 					    range_end - page_start);
diff --git a/fs/btrfs/subpage.c b/fs/btrfs/subpage.c
index ebf18efe1ea3..c779bf4771b9 100644
--- a/fs/btrfs/subpage.c
+++ b/fs/btrfs/subpage.c
@@ -36,7 +36,8 @@
  */
 
 int btrfs_attach_folio_state(const struct btrfs_fs_info *fs_info,
-			     struct folio *folio, enum btrfs_folio_type type)
+			     struct folio *folio, enum btrfs_folio_type type,
+			     gfp_t gfp)
 {
 	struct btrfs_folio_state *bfs;
 
@@ -59,7 +60,7 @@ int btrfs_attach_folio_state(const struct btrfs_fs_info *fs_info,
 	if (type == BTRFS_SUBPAGE_DATA && !btrfs_is_subpage(fs_info, folio))
 		return 0;
 
-	bfs = btrfs_alloc_folio_state(fs_info, folio_size(folio), type, GFP_NOFS);
+	bfs = btrfs_alloc_folio_state(fs_info, folio_size(folio), type, gfp);
 	if (IS_ERR(bfs))
 		return PTR_ERR(bfs);
 
diff --git a/fs/btrfs/subpage.h b/fs/btrfs/subpage.h
index 9b106a73d682..83e758af4e4e 100644
--- a/fs/btrfs/subpage.h
+++ b/fs/btrfs/subpage.h
@@ -104,7 +104,8 @@ static inline bool btrfs_is_subpage(const struct btrfs_fs_info *fs_info,
 }
 
 int btrfs_attach_folio_state(const struct btrfs_fs_info *fs_info,
-			     struct folio *folio, enum btrfs_folio_type type);
+			     struct folio *folio, enum btrfs_folio_type type,
+			     gfp_t gfp);
 void btrfs_detach_folio_state(const struct btrfs_fs_info *fs_info, struct folio *folio,
 			      enum btrfs_folio_type type);
 
-- 
2.56.1


