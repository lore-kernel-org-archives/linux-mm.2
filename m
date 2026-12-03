Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE165606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:31:33 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id AE4376B05B7; Thu,  3 Dec 2026 08:31:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ABB4D6B05B8; Thu,  3 Dec 2026 08:31:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D1B46B05B9; Thu,  3 Dec 2026 08:31:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7316F6B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:31:30 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EA2404065F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:31:29 +0000 (UTC)
X-FDA: 85502758698.22.4B5FDEF
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	by imf09.hostedemail.com (Postfix) with ESMTP id E3866140008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:31:27 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.161 as permitted sender) smtp.mailfrom=listout@listout.xyz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796304688;
	b=kdOxwDwwjF8Qi9BQwSnlMtHyG5uYA53NXSmugxL2jnLPQSbhhHe1DXBYVBxdQU/2zzCl6e
	qUuyiGQxdasY6tSAEPgQAEwjB6ZsaYD6sFLDPmeJrpgZRo7/0tdt/Y7z2saY75vXAEz2W1
	Rok47dCYfPVOIcUSsxUv4pbnt/J9YBw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796304688;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5gUKtnbRhlK7BcMeSePGp64rw7FzV66IadKVKu4iIug=;
	b=zATx3inPsmSTVf9oDKbcm0zhkb+++T9KuPSDcjGVZ6TsaKU66bdHUIFpByuDxrUu66Yr8H
	WLGuszESeT/Ez/POpJHn0BqHPNBcm7IVwTYHMNxWHAPEUVSwoLa1aje/i2UDyiLMBaR6wM
	DxnAPbWFEsUeNvb+eV99jRJn8wUnHBw=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf09.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.161 as permitted sender) smtp.mailfrom=listout@listout.xyz
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jgFrs0dNczKm4C;
	Thu, 03 Dec 2026 14:31:25 +0100 (CET)
From: Brahmajit Das <listout@listout.xyz>
To: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <quwenruo.btrfs@gmx.com>,
	Chris Mason <mason@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com,
	Brahmajit Das <bdas@suse.de>
Subject: [PATCH v3 3/3] btrfs: re-attach folio private when a released folio gets dirtied
Date: Thu,  3 Dec 2026 19:00:59 +0530
Message-ID: <20261203133059.2193197-4-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203133059.2193197-1-listout@listout.xyz>
References: <6ab2d179.e8212013.2d060.0001.GAE@google.com>
 <20261203133059.2193197-1-listout@listout.xyz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: E3866140008
X-Rspam-User:
X-Stat-Signature: hjz7ujsaxhkycxhcx1n1akc31mfxehwa
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796304687-276630
X-HE-Meta: U2FsdGVkX1+XnK9Nly/t95VHqRq/br2zX6t37+z9wkatmzJEUoZCGG7KPlcMCW3zncqDSGf9hroNVQw3LCmwEP6Gktu62exR3SA2i1C5xOlHYC/m9py2spejH5CbzULC3D9TZZCH8pSEH+D4s8jIlIvIxtPgUxbusrLDkselrd4GrEyPIFVSolOMyVpCA8cjDv9EcHOgdv/CKVMPcJjnyQfR10mnlQ+MRutHNwfOMRJ7oUjgt+MvIz6ijlPnUVBaLZ+W7n0GBCvFr0fg3kY4xHu8m7UpZP0SX7mo4/5bvD/azjd7i7u27bYEZP94NGqpAQA386g+XK3D0xxOHbFovy5rZkozf5/Q9JYmlsoIT7jmHewROKvxypyA43+Us+kvDEfMiEcKWhv7YQgiy8H33c77Zu5E+nVZ+n4JAbWg3SToDFxvcMRQhLGVnIipBDdqmumBRZh4ooQTnRc8kNkqP8VY7DIeJLeLjiXNZ2RUl5UY7t/DM9+BiMc0ngVSOeY4jSNR3UpHnXMV/xt/bzgFXEj8JdXRdxLMtEdvk0hUGYJczc4/8aDt4NI+vdCiLeeIEqwjDbUWYORhuB6Jd2GJuPSOmkIpwQnEzodePQ5LDzeVTF826G+e/y6kX8nia0BYFxkj225KNXKDtkXmsHdJXb3u6YLRMj3tQts6nbv5L1Wb8Yi8aqK3bxoqEZuEtjiXefle0n65rmi+3U+HwfDaTJHnI5+lHpYy9vXBsIZLrhTFQ+VaXWoaYTetMtKT8CU1SuP9rKrCJzmVYOrkPw60B1SLUmTbl4/feonlDQ320Gu9epN2WRAyAR7EkM0vmEqyjUi6/edzXFV9QZbSs0Rj8dSvhyyeReDCkT3YjjJvH93x2QPIx9lAaAt378v0S81zTchMO+LcrsPQb5YbtQC0GZ+f+zWAiByKsqKkvAl1crsqYz38RLDOvs5VjVhyBIv2Y9WCCmkgEvzo4WLNHcK
 nv5EUSBc
 alhapmnaKxy3ixSrC0dUXhvC2pQH/Zs3So5gKuY43p9xmlzZSjvSyosQD4SoXZhWzEzqWVwPEt5mKojgiCCcHm+dpAG2OXojojGLgCOXezJxVkYPG9K5QBYla3A3fGwyi0KgQbFMf3trHbtyV9WAilm4uumcBaQCmVV4mlp0yV3eAsJdYh0oGNZtO0hlD5lRRsrUj912YBduAg0MuLh3ALV/Qw08Bjkog7xJdMuyauhP60ZeDCyDqY47fW31c5UgKEdxPUqjanks7hav55wKl3uSokLVb2z/so3+fQmwvwi2Uwkp8xvAIRW9USkfzJPCsRcIbTroWxkV3Be+gokijuDwGSNGhU4/1KVZrfZTfu/S7h/AiUUC62kQPhSL4+9inZW9wSrVdeUr4Vipu7dMaby2BQq9giSFQvtCAA4mD+d6Y9y5YBX8YXYQ9v2s0rcr9A3Mx4vz8yiVogYglP+y7hpvshrAeQMpm84jHZRZvf+uqhduoQE5m3eUZ8LyAkyvohkFIqO+itqvnr5RGPFcYT8lKtxAxLEd0s6w3jog4XzXJ/l4+o2IeXrkdh7fRhg8Ki+RjvnbQOEOh0+RsRZk9uobmoxKRFqszwR2139aFMhDXLdkDobbtlGXmntFEk41IeDpvFR/6/vshMEkawgmk9t1jNr8M8RyNbnX+jLEW+INgl0IgR/8imlyU7w==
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
The folio was only released, not invalidated, so it may still be
uptodate; btrfs_attach_folio_state() now syncs the uptodate bitmap with
the folio flag for that.

If the allocation fails, skip marking the blocks for fixup rather than
dereferencing a NULL private.  For a folio beyond EOF, attach the
private in the beyond-EOF branch of extent_writepage(), which can
sleep, before calling folio_invalidate().  A folio inside EOF is then
rejected by writeback with -EUCLEAN, which no longer crashes after the
previous patch.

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
    v3:
    - Split into a series: fix the NULL dereference on the -EUCLEAN path
      of extent_writepage() (patch 1), sync the uptodate bitmap in
      btrfs_attach_folio_state() for all callers (patch 2) (Sashiko AI review)
    - Drop the explicit uptodate bitmap sync from btrfs_data_dirty_folio(),
      now done by patch 2
    - v2: https://lore.kernel.org/linux-btrfs/20261202041853.4184717-1-listout@listout.xyz/
    
    v2:
    - Re-attach the folio private in btrfs_data_dirty_folio() instead of
      skipping folio_invalidate() for folios without private (Qu)
    - Attach private only inside the beyond-EOF branch of extent_writepage(),
      leaving the unexpected dirty folio check alone (Qu)
    - Sync the uptodate bitmap of the new folio state with the folio flag
    - Explain where the folio private is dropped in the changelog
    - Cc GUP maintainers for the GUP part of the reasoning (Qu)
    - v1: https://lore.kernel.org/linux-btrfs/20261130182637.468143-1-listout@listout.xyz/

 fs/btrfs/extent_io.c | 24 +++++++++++++++++++++---
 fs/btrfs/extent_io.h |  1 +
 fs/btrfs/inode.c     | 16 +++++++++++++++-
 fs/btrfs/subpage.c   |  5 +++--
 fs/btrfs/subpage.h   |  3 ++-
 5 files changed, 42 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index 9dded5c670de..e2a6a4bf7f4b 100644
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
index 95c9530554d0..a8fdd1b834f2 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -10739,7 +10739,21 @@ static bool btrfs_data_dirty_folio(struct address_space *mapping,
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
+	 * We may not block here, thus GFP_NOWAIT.  If that fails, the blocks
+	 * can't be marked for fixup.  Writeback attaches the private later
+	 * for folios beyond EOF, and rejects folios inside EOF with -EUCLEAN.
+	 */
+	if (unlikely(!folio_test_private(folio)))
+		set_folio_extent_mapped_gfp(folio, GFP_NOWAIT | __GFP_NOWARN);
+
+	if (range_end > page_start && folio_test_private(folio))
 		btrfs_folio_set_fixup_dirty(fs_info, folio, page_start,
 					    range_end - page_start);
 	return filemap_dirty_folio(mapping, folio);
diff --git a/fs/btrfs/subpage.c b/fs/btrfs/subpage.c
index 97d4824ae623..3b86c37af5aa 100644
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


