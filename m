Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF480606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:11:55 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id CD16B6B0607; Tue,  1 Dec 2026 23:11:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA8E86B0615; Tue,  1 Dec 2026 23:11:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBE676B0616; Tue,  1 Dec 2026 23:11:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9427C6B0607
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:11:53 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8D3EDC01B1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:11:44 +0000 (UTC)
X-FDA: 85497719328.01.DA4E7B5
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	by imf28.hostedemail.com (Postfix) with ESMTP id EB235C000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:11:42 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf28.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.172 as permitted sender) smtp.mailfrom=listout@listout.xyz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796184703;
	b=Tcbu4dZdHWim1qGfAr6RQ2gU81i7PzRpXod0lAt4h6HoNYjl68iAkrpkI4yjTApzhY6P6I
	c0JEo+iZ+ExfXr5hZsyYMM+v3B3vYBRekWdHbhcr4O3dGQG+8c8mkzhsZ/PY299luds5Ic
	lQPnhbU6RyaQLxgTYm+eA7AyTtbvysA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796184703;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=EHUlB9OfRkwfkBFNZV4Qq2XGcKkEfd3Hcl7dvmVlT2g=;
	b=8oaiZblT2GM8zRDUVXkSYk8XenWZ0cgFyzWu5wFBHQ3c04SdPR2ozzVr1KPWS5MEhQ5RwB
	eLLXFuFfVRdoIttDOe4Cu0w96i7q4h2ZHZBLKyR9QJ7e1J96FGb7BQIHJ4CpJLogwLwM2a
	Ui8ewe3yPSaNgfqCHUCLOiBrIO7Qyp4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf28.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.172 as permitted sender) smtp.mailfrom=listout@listout.xyz
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jfPTR4r2FzMlyy;
	Wed, 02 Dec 2026 05:11:39 +0100 (CET)
From: Brahmajit Das <listout@listout.xyz>
To: dsterba@suse.com,
	linux-btrfs@vger.kernel.org
Cc: quwenruo.btrfs@gmx.com,
	clm@fb.com,
	mason@kernel.org,
	david@kernel.org,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	peterx@redhat.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com,
	Brahmajit Das <bdas@suse.de>
Subject: [PATCH v2] btrfs: re-attach folio private when a released folio gets dirtied
Date: Wed,  2 Dec 2026 09:41:28 +0530
Message-ID: <20261202041128.4168140-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: EB235C000B
X-Stat-Signature: sb54gcxhe4tpmg949knexjaiojjhjuu7
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796184702-266893
X-HE-Meta: U2FsdGVkX1+QMRsvVfsXI0OuY6PSxdieFKYa690f2FZy/nVc6JYfkbTb1iWoMrXguoeDmBlmJglnQGCXQiPMqvn4cNSZyzx98lpcXkfmYPWhfJAZYkboFYbsQIx+1tMUw8F6HgDBjfafFYezod2zpjqoAx16e7cORg7zdR4zQQsU8DaxzEmhUQa1MYpON2cEBp7VA55+Ij9t55cX41sKlgcYgIHI9C9wodS2nFkpzKN2tN/2Wkxc8lCx46VNhL3FQD6rJ2EPFJFcxJNYaLWvsvctr9w37n+V79GKfLQSco5w1o+W2eE4M7oqFCwGyjHNgb1jEERBIP+eJl8VvdDudKr/j3vYs0NQrW0b2UicnFvrLzOK76QNCKG0EeuptYSFAISK5BUYKT/FT3LyL1mVwQAFBIIIB0pFUUoqfAkvSlKic4KGR/C5kVwYHkif7lf7a3pPy6q9wkh7kE2iIJuo9DxP/XrmZPOqqa8Cp+OIsaiZKytt3UI3X4/j1M74UXV/RjHZzd6Km5uTh1adByxCkf31p1jmyvQYLLqyA03xHwV1HONQxWC2zT1HErbUGwyoFUQMC5/pW0VVkaO82zViUyOFgjS33YydpVkw3TyCsWplGTpQ3NV0bve0fkwFu+KeDOn+iBJ6T6jHVyQURfVtINpf1wIp7fwpDfpwQty9ik5hGjgOzzdTybHx1Idr5OlfP7djznxaFlcMguKIo+b94ira2GgiSq99vkRbKNrClrfaRIwVmmaFW3bcvby0pnmQiJ2DWjsiDsW1WcMOu/N70cR3RxbdhF7BCufEx5wa2dFiwg5YJCaXx3/tEdcT8fGa9ZxyYT/3/+qyH7cmmlW76rT05K13tHUbNDvFCgyERDajb+wurv5NhLg//5G8MZ7+N4lHY6yj20+iZD8fKZfAj97fiAv/qRxuyVmtYtyuS62B/pak2IUm8lZqABSk7/KG+WQX42nE0daNKjyzeJe
 7z9bfsSi
 ZF7qSaaXI3KJaktmqxKlLYOktAm0Em4F8kR/qyfVh65nBFEk3w8ggXNRb6qUhBtk0S8HbqnMyH+J4yHFz2SaO+LLY0/+qd72+wuuNNiv1qPWwv4TAGF/9CPwkykJX2BxBqQCga3l1SHLQYwNcodCxBN8Xt88e+wJpRd35KDIwEViSU7rOrcIDizwon5H15mVGdlZEmS0A4iWxmzoY4CvcZ6Ex0AWW1uAa4z0CbP5iSYcoT+Gq+Okn/K3i6lxWyw2/XAka0q6+ciCbbNNWdohoR1bTMfOVE/p/ufG4SfudZw6m+wvajNjd5zZWsVw+k/CTTMiTyq1/ZLuh6XOCmB1DfvdlojYbwPqWutpWKsIOlYxvTVDpJXzs2jrJmBvLlHUOMCjLTMQpBrNE2MQgBApiqdwYYNYB4NCjdECGZHoscQZlcTBCymjsNhVJCntSJwWYryNdwY5oetyDSQTHHGVywoLsZHHP+b240GRLrT8VFbYW6uYpmkMi34kCXFI5Lm4gHXVjoZz2se/oTTPZ4dBx4NI3ntC+31oFddrRIGPsVwdVhMGCqJAZxIe6HebnllHI2/Z80gfTC2Z3Fr8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
    folio_mark_dirty()
      btrfs_data_dirty_folio()
        filemap_dirty_folio()

If the folio is beyond EOF by then, btrfs_data_dirty_folio() does not
touch any btrfs state, and the next writeback calls folio_invalidate()
on a folio without private, triggering the above ASSERT() in the
bs < folio size case.  If the folio straddles EOF,
btrfs_folio_set_fixup_dirty() dereferences the NULL folio private
instead.

Fix it by re-attaching the folio private in btrfs_data_dirty_folio()
if it is missing.  ->dirty_folio() may not block, so use GFP_NOWAIT.
The new folio state has empty bitmaps while the folio, which was only
released and not invalidated, may still be uptodate, so sync the
uptodate bitmap with the folio flag.

If the allocation fails, skip marking the blocks for fixup rather than
dereferencing a NULL private, and attach the private in the beyond-EOF
branch of extent_writepage(), which can sleep, before calling
folio_invalidate().

Note: syzbot has no reproducer for this issue.  The fix was only build
tested, the race has not been reproduced locally.

This patch was written with the help of an AI coding assistant (Claude),
from the syzbot report, console log and review feedback.

Reported-by: syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d6f123d4060990f0f3ff
Fixes: 0680cbbf39ca ("btrfs: trigger cow fixup via dirty_folio()")
Signed-off-by: Brahmajit Das <bdas@suse.de>
---
 fs/btrfs/extent_io.c | 24 +++++++++++++++++++++---
 fs/btrfs/extent_io.h |  1 +
 fs/btrfs/inode.c     | 22 +++++++++++++++++++++-
 fs/btrfs/subpage.c   |  5 +++--
 fs/btrfs/subpage.h   |  3 ++-
 5 files changed, 48 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index b2739838c646..9d54dbd01591 100644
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
@@ -2046,6 +2053,17 @@ static int extent_writepage(struct folio *folio, struct btrfs_bio_ctrl *bio_ctrl
 	pg_offset = offset_in_folio(folio, i_size);
 	if (folio->index > end_index ||
 	   (folio->index == end_index && !pg_offset)) {
+		/*
+		 * btrfs_invalidate_folio() requires folio::private for the
+		 * bs < folio size case.  A folio can still get here without
+		 * it, if btrfs_data_dirty_folio() failed its GFP_NOWAIT
+		 * allocation.  We can sleep here, so attach it now.
+		 */
+		ret = set_folio_extent_mapped(folio);
+		if (unlikely(ret < 0)) {
+			folio_unlock(folio);
+			return ret;
+		}
 		folio_invalidate(folio, 0, folio_size(folio));
 		folio_unlock(folio);
 		return 0;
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
index 95c9530554d0..f30f334a099e 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -10739,7 +10739,27 @@ static bool btrfs_data_dirty_folio(struct address_space *mapping,
 				    round_up(i_size_read(&inode->vfs_inode),
 					     fs_info->sectorsize));
 
-	if (range_end > page_start)
+	/*
+	 * The folio may have lost its private while it stayed in the page
+	 * cache, e.g. btrfs_release_folio() from a partial invalidation or
+	 * from a failed large folio split, while it was pinned by GUP.  When
+	 * the pin is released, the folio is dirtied through here, so
+	 * re-attach the private, as every dirty folio is expected to have it.
+	 *
+	 * We may not block here, thus GFP_NOWAIT.  If that fails, writeback
+	 * attaches it later for folios beyond EOF.
+	 *
+	 * The new folio state has empty bitmaps.  The folio has not been
+	 * invalidated, only released, thus can still be uptodate, so sync
+	 * the uptodate bitmap with the folio flag.
+	 */
+	if (unlikely(!folio_test_private(folio)) &&
+	    set_folio_extent_mapped_gfp(folio, GFP_NOWAIT | __GFP_NOWARN) == 0 &&
+	    folio_test_uptodate(folio))
+		btrfs_folio_set_uptodate(fs_info, folio, page_start,
+					 folio_size(folio));
+
+	if (range_end > page_start && folio_test_private(folio))
 		btrfs_folio_set_fixup_dirty(fs_info, folio, page_start,
 					    range_end - page_start);
 	return filemap_dirty_folio(mapping, folio);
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


