Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64AC0606A327
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:08:41 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 74C146B05E1; Tue,  1 Dec 2026 23:08:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 723476B05FF; Tue,  1 Dec 2026 23:08:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 63A836B0611; Tue,  1 Dec 2026 23:08:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3ADCA6B05E1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:08:40 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2E5D6C01B7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:08:39 +0000 (UTC)
X-FDA: 85497711558.30.B63561A
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	by imf13.hostedemail.com (Postfix) with ESMTP id 3D87E20007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:08:37 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.171 as permitted sender) smtp.mailfrom=listout@listout.xyz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796184517;
	b=qGoGJ4ZVbFq2vYnqq7RreOiL7ii9nG+g+ETIbGO0aCaTUmY5tDmuBBIVHLWlb0CHzDU9ci
	QbUsPSzhY1sHmeU9GCNNhOzuTa4Uit11T6pfu6c3P62HcX1K8W/jCAXHCZgeF5zfkwJLCm
	QYXyc3s8CHVHe2nAX529RJm8UUd7R6U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796184517;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=qfftM110du9wzwkMQ1CBY7UuTEHDDZmm/R41OcOHoeo=;
	b=F95s8x29Q86zKdFgbtgYu2xndxkbX58oAcf6slvYAoGTlAu38Yqjmw0S9Q9XAMt8aYe/DL
	VeKfsSF/ZFsQG2hJLq+t/DesY4fGB5z1XtuDc2r30QVDJG8sMkvD87tmUisGkE0JXjMbD+
	vLowFHfuPak6fBrEOBnfvDG0ZpBE0ic=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.171 as permitted sender) smtp.mailfrom=listout@listout.xyz
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jfPPs5qvCzMlsg;
	Wed, 02 Dec 2026 05:08:33 +0100 (CET)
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
	syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
Subject: [PATCH v2] btrfs: re-attach folio private when a released folio gets dirtied
Date: Wed,  2 Dec 2026 09:38:16 +0530
Message-ID: <20261202040816.4163572-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: m87bq6bdaq4ngtrqg4qpz5iy61zc4h65
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 3D87E20007
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796184517-240677
X-HE-Meta: U2FsdGVkX189OZldf7fjHC3PtqPzvoJ8xFl4wfWTAQSaAsrupcNXEyEB+vv7V4b5+H7jwAyDRbmXM6FfgqhtktBQaBM3dPH5tNYQUyzK/Lmctj9nNuBLlhHCb8ZmOH+j6Cyb8Xk5VxVh0SHxHSDKJPxeNg+H3hQflX2n8maYAZMp/VOZUAorst5bi805F3CP0GT+ah3fPD02hBI+styrO5xui0oN9HctPy9PuwqlP1MouBJUmoLKbDh3Y1PT+SgColJBobAjgS2aiUtQ5c0Kr45dWOdmaQfwzse7guV5NIkf7CZ653gD+w6uIfwj3gC6kGPj1N4I/oWlkWs6A4y8RrtyrTcfi2XKfj12bIPIY/pxVUXjtVH1ZmASc9uVUlEu+VqlaYPp0KlS8a/5Ga6jDz9O//Z7n5fQPBjF003FQMj6Cf6l5xSBB6BtaUahjVT/sR21m5ADMus+qDYN80a7fTVqpJcTl7ZRmsU7qE4FwQMjtdJxGTSnWj++YE2OWJFBOfSNTfOybwH0M9V5ekjmwJyQNLcb0ovM2DyKHq5fEf/s4dkYbI/UCOG/qY2Jfp7WbqYLrn8O6D50WSA7pM06B4UjVFMmZP1ll5oUZ1CQjVE+uF2BWAYZ1pmzzdx38THdz+VK/3xhmuj0HjpZ67r4484CiwZlSLDyAZdx0Ku6afrxo+8ZVPCgrLFuEm7Jkj0HgC1K+7sXzbpz78kAqM4DlwsdcCZofI1DLUW+JnyBmEnm94q6SI1NA/OhFwITvhY/m5aCK3x3Yp3keJ5bI29Kk3ADQLfFodsSI4kozcWzCI2o5lbPtUeCgwXSSQ+sgLuCeZF/pNd+k1xeQclEv2MU66VktU1DxpluCRcMOEHFUkeI3+vgo2W4IVOQiVRrNBgweTQs73NnO8kb6KoQ3jDyUru8zuW8OXBba3v2TqD6RENj7qrdJoGsAWmE4PNa5GIfh/zt5cxYb8zf0yVQxEt
 hLd1ipM9
 ijoh0XHIvJxSNeHFen4LiWliyZB6/4nG3OJOhn1V+KA6ousQsisHIlKb/F2SR5+0sVAQtXW2yQ80WyMiOVnZEO8I6+By3TDddV5TCddxL9L6Bp4yKseNTY35ZSiYtdEKy1CRisT1ZzR4HpbcnMrxo67guvn0fx1EiUIeYBbEcb3vsCXOcUNDTcmgw7Gyd/HGV32enzzjaLCHjTZr8CLXJOoj/iPXoK0Y8ybIRasRFGoJH5jsK8J8wOn5Rp5Wthl/A4h808vqHVfPaRd9P1EYC0pyrTqHPtdRf2Id6FhV/HyGPyuuT1HSx3/G3qBCZgB30jDDLH0g2LKfB+L8shh4Pf/Qpeb9BG9kJoy06C102TTjlnib4oJaIZ/ywPEQ+l6qqFbtN+qFYOBGqaz8dwOeXuOKMr3zKDcS82QUImDLe/4SiACJwJKJ9aPV7kEpBoHyQoG8oLDG4awXGWJSDXsLa4hkim6r3u64EztzbE5pxFExkwgItAGe7wLuJAs57sz0C+g+N5daVpTMRrnCHsY6e3nuyfiRNZNXV1chTAAgpPivPiSsubEBk8rN3V/SwCueIdeUWsBensvB9jFtYi5yutV9T3zqs+A9lqDaU1t5hxEKoxkQRiasHK4MYJz9Ij4fKOFxQvb50Lp3QOR6cjCvjOiT1g2lKXeD/DTEyUEWASw89rY4aiHdmUl/X8w==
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
---

Notes:
    v2:
    - Re-attach the folio private in btrfs_data_dirty_folio() instead of
      skipping folio_invalidate() for folios without private (Qu)
    - Attach private only inside the beyond-EOF branch of extent_writepage(),
      leaving the unexpected dirty folio check alone (Qu)
    - Sync the uptodate bitmap of the new folio state with the folio flag
    - Explain where the folio private is dropped in the changelog
    - Cc GUP maintainers for the GUP part of the reasoning (Qu)
    - v1: https://lore.kernel.org/linux-btrfs/20261130182637.468143-1-listout@listout.xyz/
    
    Open: if the GFP_NOWAIT allocation fails for a folio inside EOF, the
    blocks are not marked for fixup and writeback hits the existing "marked
    dirty without notifying the fs" error path.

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


