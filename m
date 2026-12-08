Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3F2A606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 04:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KA+UhRbs
Received: by kanga.kvack.org (Postfix)
	id 4E7A36B05B5; Mon,  7 Dec 2026 23:05:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 450A96B05B9; Mon,  7 Dec 2026 23:05:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2EC1C6B05BA; Mon,  7 Dec 2026 23:05:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D27036B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:05:58 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AF84C8054D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:05:57 +0000 (UTC)
X-FDA: 85519477554.25.B8980CB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 0C9D3180003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:05:55 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KA+UhRbs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796702756;
	b=N0cM0N7iktJAL66x/NkbYrK7Ac8lF18i6oixetq6O6+4yoOCa9gyl4NWSUG/PgAHWED9pU
	1Q3yxU3ozKrLumvnBGOY2+3DuHcWbEREMno8zLfvchSy4gmr+D4RDgAn5aoEH9XfEMsFt0
	ASUPK5epdSkDe5lVqCFqaXxsgvyIT4s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796702756;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ezIKlYIkthGTOMmTk4gxVDmjkYel+PZrcnnZ/4vSKTk=;
	b=fqZjCZzJWnaYiHDhIIIayPSRoZeAKrEoiLhhY/gvt0fpYKfCJ30CEF3sbC8WkBtlIpokis
	zSie1r+d3wCKGVWszPNUfmxZeeqjQCe17pJQkarGG6rKdpbVDaDRJaJhwUTLtFcZW65h23
	yt3Zjne3SykV5NNCDmLC5lvK6pEsOdk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KA+UhRbs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A6CF060E26;
	Tue,  8 Dec 2026 04:05:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0271F00A07;
	Tue,  8 Dec 2026 04:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796702755;
	bh=ezIKlYIkthGTOMmTk4gxVDmjkYel+PZrcnnZ/4vSKTk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KA+UhRbsszaMkN16hyQYUNL5pKDpZwGRbdor8TzKmAneB6Ba4IPqK5tol/MR5KWyO
	 tFalLVIU49pbr90Ro26QDO0D9bfKK8b+gk6bCo6ijVL6203lO81cG9+7YtGV/wbCKC
	 eaJljFekvH77scdScvm14EF6FBRkoNswS+Ikd4m2E8+ZTgQFGvmWe37NQFlRIvg9qh
	 kQ18peQ4FAopEl4DrOxd7otbahz/rTJBxBuD1Nhx5QUxykL3kU9R8ak2alxx85HYBR
	 SyTGCCt6EeJAApX7TPvua7/PMWR9+CrplDa2+E+v21OUUBiHH28347oNKFH/9xd4XQ
	 j2Pd1fuqLB5mg==
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-nfs@vger.kernel.org
Subject: [PATCH 2/5] mm: take a folio off WB_DONTCACHE_DIRTY only if it was counted there
Date: Mon,  7 Dec 2026 23:05:43 -0500
Message-ID: <20261208040551.94273-3-snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261208040551.94273-1-snitzer@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 0C9D3180003
X-Stat-Signature: 9kywb3khqayzz49pmxustgowns17nxgh
X-Rspam-User:
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796702755-832999
X-HE-Meta: U2FsdGVkX18yi6UnQWCNCFpKJi/sIge48AwqmWW4hCwCJBPpuZraF2L5N2GFIiAJBhxtWymBmUZeiGY1M14GfdNaMs5SKgrsPEe9yVnFUkN4wv0DxhnWkh7/xuTSJ1U++Zr6G3amvYnp+V4ILmI5Y6NEyPGe7IFk7yN/Ed8z+923mVtuuoJPPR8XdNDaCXL9ta1fzHgp9taF+52427keWyhKryhmgVTIB5QLeGIC5mEoQWCIZlPCD/JNi0HuGf+qNyaZ70KJZjxGrVmeDoBkhQ+VNImFcXEPMFxbJLjTpPvskY8/YHikIaigdcIsep22thEhzP7Riat8gVDwfvuBdcDHTSuBmfdtVDmV4JBheFwrQuRJPjko2l5we1Fmjal4Nbilm4FthoPUmaSylz1NJzokI8aIlI+Ia2mefsAi21PLIC9JzYd+7dVFbxF9KlacKuTCDxNU1Va6YZiapjQ47nHCTpnq51zWPEaY9vOXWlM4jaltVFOSNE4hgJ9wvV527lZI2qTSDkeZw1OhfHeCkve5OSuPfJUK9JphJMoQM8PSEcFAJnu738VY3ZcgqHDb/SF7KzPj9Ro9vHUKTy80kP4tIQBS/jAejzD/Tk/XnAQvzFvvySgJrTEKHpBxVupF7wRwNRhCl/CqYhEoHGusm4k0/tpocK/ykgEqhcKucKPwWYQTyfR/j5L7SpVkt0T0d2+7d1l+wvrkQ9Gnm/gX97FmnobfFvBqc0c1/Sw2iis1NFRSgdOYxE+9/KgWhijgMWZzjFUlcJ8Cg+W7HvYX4iRzuyPU8tH57GhGR1O7x3yg4mt40kJpBuule3kG6CQtfUIqi75aJTrOgPTPnBDBXM34s/9TdPckdq+QpofCdooop9C+849gDPyfQalNYLhfE68d6fGuBMvRnR0UpkHct/hZ+tZS9MHDoKcl5xpUjpqhff8+fgYQEQTuEzhoNrcXdheom9xBdjM4RD7tW1V
 rWBCrKua
 JNpOvP4Sjf8UMclDK/GBWew+xvbTg4eL8wzJHHrW2sedoGpN9ttM1kR+ZqjO6KrWaqJdBgZYlAWQya5RKIAYxAMO5uwCm2KSrQkMoPE7BRJGMm5P3YwGDOTae1bhLHqKnwkEU1wRqKQ5QjIscXnbKPa0MDa8HQBIfdawInaor7osR22sIwB8kBVlny2O42Bx9CATdcjFhJXZiddAHHB808MvQ5rQ/b1jrRNWrAKxVdiNGqQVickM/ov54dpIUUwT8arBFRoRj5UD+mdyDCeF75YcuiktcGeWrvPoKXVGGFqUgq+v8/WW1h9JxeaUTTMnwFdfOfiwod7mhP06h/t8BNEnGMTejV6A+Iaf7Ddfio1i3IUQbShHB0UzknzT1vUKUrVSjOFi29Fh0MSWjVMcm8UA+RfFf54RXSCZ9qANQBu+vQALR296QuCXOf1zrAd1RMbVrKrlmAa6S7t3rs0ycNmDOQgI2o+ixSYuPdaeerJtagahF7n4CppZSYvnDN1Lxp4EXxQke+sAqC16051szVeDkQQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A cached lookup that finds a dropbehind folio clears the flag and
subtracts the folio from WB_DONTCACHE_DIRTY if PG_dirty is set.  That
test races with the dirtying of the folio.  filemap_dirty_folio() sets
PG_dirty before folio_account_dirtied() counts the folio, so a lookup in
between subtracts a folio that was never added.  The lookup also does
not hold the folio lock.  Every other path that subtracts a dirty folio
from the counter holds it, so the lookup can subtract the folio a second
time.  Either way the counter drifts, and once it is negative the
DONTCACHE writeback kick writes nothing.

Fix this by having filemap_clear_dropbehind() clear the dropbehind flag
of a folio that a cached lookup found, and take the folio off
WB_DONTCACHE_DIRTY if it is counted there.  With the folio locked and
the i_pages lock held, the folio is counted if both PG_dirty and the
dirty tag are set.  A folio that another task has locked keeps the
flag.

Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 mm/filemap.c | 42 ++++++++++++++++++++++++++++--------------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 26f776e679ab5..fd79ca97cc750 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1956,22 +1956,36 @@ void *filemap_get_entry(struct address_space *mapping, pgoff_t index)
 	return folio;
 }
 
-/* Clear the dropbehind flag of a folio that a cached lookup found. */
+/*
+ * Clear the dropbehind flag of a folio that a cached lookup found, and take
+ * the folio off WB_DONTCACHE_DIRTY if it is counted there.  With the folio
+ * locked and the i_pages lock held, the folio is counted if both PG_dirty and
+ * the dirty tag are set.  A folio that another task has locked keeps the flag.
+ */
 static void filemap_clear_dropbehind(struct address_space *mapping,
-				     struct folio *folio)
+				     struct folio *folio, bool locked)
 {
-	if (!folio_test_clear_dropbehind(folio))
-		return;
-	if (folio_test_dirty(folio) && mapping_can_writeback(mapping)) {
-		struct inode *inode = mapping->host;
-		struct bdi_writeback *wb;
-		struct wb_lock_cookie cookie = {};
-		long nr = folio_nr_pages(folio);
+	unsigned long flags;
 
-		wb = unlocked_inode_to_wb_begin(inode, &cookie);
-		wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
-		unlocked_inode_to_wb_end(inode, &cookie);
+	if (!locked) {
+		if (!folio_trylock(folio))
+			return;
+		if (unlikely(folio->mapping != mapping))
+			goto out;
 	}
+	if (!mapping_can_writeback(mapping)) {
+		folio_clear_dropbehind(folio);
+		goto out;
+	}
+	xa_lock_irqsave(&mapping->i_pages, flags);
+	if (folio_test_clear_dropbehind(folio) && folio_test_dirty(folio) &&
+	    xa_get_mark(&mapping->i_pages, folio->index, PAGECACHE_TAG_DIRTY))
+		wb_stat_mod(inode_to_wb(mapping->host), WB_DONTCACHE_DIRTY,
+			    -(long)folio_nr_pages(folio));
+	xa_unlock_irqrestore(&mapping->i_pages, flags);
+out:
+	if (!locked)
+		folio_unlock(folio);
 }
 
 /**
@@ -2105,8 +2119,8 @@ struct folio *__filemap_get_folio_mpol(struct address_space *mapping,
 	if (!folio)
 		return ERR_PTR(-ENOENT);
 	/* not an uncached lookup, clear uncached if set */
-	if (!(fgp_flags & FGP_DONTCACHE))
-		filemap_clear_dropbehind(mapping, folio);
+	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_dropbehind(folio))
+		filemap_clear_dropbehind(mapping, folio, fgp_flags & FGP_LOCK);
 	return folio;
 }
 EXPORT_SYMBOL(__filemap_get_folio_mpol);
-- 
2.52.0


