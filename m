Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DF14606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 04:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrSUf6Jf
Received: by kanga.kvack.org (Postfix)
	id C3B246B05B3; Mon,  7 Dec 2026 23:05:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C12106B05B5; Mon,  7 Dec 2026 23:05:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B27346B05B9; Mon,  7 Dec 2026 23:05:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8C3B16B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:05:58 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5C79A120B25
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:05:57 +0000 (UTC)
X-FDA: 85519477554.12.099456E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id C237CC000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:05:55 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HrSUf6Jf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796702755;
	b=EGzd/vxyQpGyTr0TwWptATqjVd4ARL9R63irPa4NmKKnoFLUl+/UAbpE1K+/pTtS6SkcF0
	+H6BZLSmCj8/jgdzuborxV6vDikAtApot0AHo9fJRwlNCDeh9p2JQ5hi1uX05BuPBWnMv9
	xveM3aIwF0N+Ev4fegKPoq/5JiK0fdE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796702755;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AYQJjWCvWC6JNJSnBUiGKR1xZAFfKuBaeApaPtdxrBQ=;
	b=K4mh23Ai5BVvzIbk1qFOBeVgz6A9YchY7QtHf4HrDW4wBsKS/7RMwIVGrxR09qoNAReq3w
	4j/Oy7g3gyn5LbNJjNqCPlHLagWKIrNJyFzLDwzPRs0UpBsJQ1oJ9L30Ld6FI+r3DzHx7q
	vihxojTJnbc1ouriFrAMAXRlLbQPeec=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HrSUf6Jf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7898A61252;
	Tue,  8 Dec 2026 04:05:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 029F11F0092B;
	Tue,  8 Dec 2026 04:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796702754;
	bh=AYQJjWCvWC6JNJSnBUiGKR1xZAFfKuBaeApaPtdxrBQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HrSUf6JfR4LMVZiOUleg7Z2i0IvOvhvG6DuJWZIIXTgdTLn36gRQ37n/b1WgfTaLg
	 GbFnhk5nl9UdU3buHm+HKvqnn5pHEWbDCj6n4JXYoYnVgqT3D61he6DLnEP1tfNQhV
	 zwRlR9imw3w3ij4nt6tbPZS+fHKlTyl/QR8pi10y2O9TBbaxKUNXqQs33rWuDde5Yj
	 ktewa85n61+Nfn/RG77uL/LNldqcWreRhqJbbR69j6NK3Fjtzw6+fg3j5vw76R0KTv
	 q8iap/yVLqvzTATI9Tr1VOErxoxUgKpkCLFfv7e1AtfZ31EMVOrt7vWzcJGcLnxubz
	 9emSBuAmxJ1xQ==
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
Subject: [PATCH 1/5] mm: move clearing the dropbehind flag of a found folio into a helper
Date: Mon,  7 Dec 2026 23:05:42 -0500
Message-ID: <20261208040551.94273-2-snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261208040551.94273-1-snitzer@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9j8n94ftrijbmywgfmsq513bgq98i9im
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C237CC000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796702755-371016
X-HE-Meta: U2FsdGVkX19SUaA4ylb7MOuXOHLSEcTU4ZlAeKjly96ERQgGCDQXrUDTogZHmRm0yYe4jHAGKYTmLVUe/daTc5opka4L71TMB/V1Uj6+Zbe7OJsW6rpJHScd/jIW7eS+6jYRY310pviL66+AS/Gx3dOe9RMY2G/e020QZqmn5+BolnO5dgZRUp0+57qG6JbrokmKBljEvLHTxebJiOaC3eBa5E/yDitbMrBzAqcrGG/nGq8dZMkmemBlXs9JBNWUtE5Vq2fPaabOB5uNUBwxSCj6zEBOtZ4wNtLcTjdbesrdcArJu2etuazOom1j+I6aMdnwaBemSJjUPTI1kL1wlPe6AFriWgkppDLWqelUaY0PCQEvWeIh5/zIpQUfIUlQw0VZQG/D0ZivLWup2mFZhorcEU3xaWoKkGWo6m6hdTHhbL+KQKtMq2OpGTEtGMsVx0255m5p1/YSihSoOoY6r/wK0VKoj1MBF2fv615XKOmDN+AxLIrroTq7E+Lb5NxDEMVPScZ6i4N+Na8W1LUXGzIkSsRZH95I42aKcqL24ucl13IVGQn6zF2vNUq6rpGk+Nty6kF9UtvwuGna9TSxW4pPLjGlAAD+MdQkZCqG2LGXJfup2FREfkRcssK1L8sq/IKdNzL9xLU4V5yr22pC3dEQ/KiOVPUK0LYzHVEznFpuLgbvjNm3kJS41AnlXcrqV1ucw4qNwt6G4KXk4sJTQ5//nHyKbzdZlLC2Sv27GDckENjAWQLpPtFBRRqfHGT2lItE3TZ2G9SJ7Hq+HavQX/wttrZ3nyRi9KtIBfIPB5R9wV0ouov0HTk596hphfqce/xWv6Y3D8sVbS7Hkd2RSGsZNoEZMlGAqd9yUvqlzOrwEslhJhNBDL28r91xUi9uqhLu9MUsqO+XtTMdHFbqx5D2nmMAQaLBRDasubj/7kLKKmYF/3Il0zywpYJ+6vF28TJg6IJ7+PTsW/oKKJk
 zZTFjGYK
 kQbzjiW8lWtqmgJEEUbVzHoA1qvsz+8FRoRnUfdE94jKcQpf0w8Bguuc+PDXocOYig9cZfwhrRiQGVaPm4l4qbNMy+J9JAjva9kjw9yjWn0PZerOzyW3eKFQs01EpZyYIMiV+I4fq3uXc0M4SxferES4o9rXf6fVeBT/bhTSjV/Xa9y5BW0SIMajHP3U+QF7Mc6ekrKa4QZaTbN2ecQfbIU2TZZITL30QBeIP2vjgXzF3hYL9GVnJBLex/tuZWi9FbiW8FT4g/08eeuTHuEnAC9a3Pe/QQk5jogaXspqUca0GPZDOexX8gE6x6+qFuM9TG3u65obtMn4O2J5H5HYicTQMNgErE8hD9A+LFjLmiCcSOrqzv0n/SWR8QU0xb2nlgIbzXygmOwZwyMI0YfFu+ssngbOk8tvRZVA/i/ZspVFxeArRniT83vxolfduMQ8DpW3Pja2R0VMzrSDUlNhqffdXv0feB6TT5J49M/jZ64WonCo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the code in __filemap_get_folio_mpol() that clears PG_dropbehind
on a folio found by a cached lookup, and takes the folio off
WB_DONTCACHE_DIRTY, into filemap_clear_dropbehind().  No functional
change.  The next patch changes the helper.

Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 mm/filemap.c | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 5895c9a7bd4ca..26f776e679ab5 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1956,6 +1956,24 @@ void *filemap_get_entry(struct address_space *mapping, pgoff_t index)
 	return folio;
 }
 
+/* Clear the dropbehind flag of a folio that a cached lookup found. */
+static void filemap_clear_dropbehind(struct address_space *mapping,
+				     struct folio *folio)
+{
+	if (!folio_test_clear_dropbehind(folio))
+		return;
+	if (folio_test_dirty(folio) && mapping_can_writeback(mapping)) {
+		struct inode *inode = mapping->host;
+		struct bdi_writeback *wb;
+		struct wb_lock_cookie cookie = {};
+		long nr = folio_nr_pages(folio);
+
+		wb = unlocked_inode_to_wb_begin(inode, &cookie);
+		wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
+		unlocked_inode_to_wb_end(inode, &cookie);
+	}
+}
+
 /**
  * __filemap_get_folio_mpol - Find and get a reference to a folio.
  * @mapping: The address_space to search.
@@ -2087,19 +2105,8 @@ struct folio *__filemap_get_folio_mpol(struct address_space *mapping,
 	if (!folio)
 		return ERR_PTR(-ENOENT);
 	/* not an uncached lookup, clear uncached if set */
-	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_clear_dropbehind(folio)) {
-		if (folio_test_dirty(folio) &&
-		    mapping_can_writeback(mapping)) {
-			struct inode *inode = mapping->host;
-			struct bdi_writeback *wb;
-			struct wb_lock_cookie cookie = {};
-			long nr = folio_nr_pages(folio);
-
-			wb = unlocked_inode_to_wb_begin(inode, &cookie);
-			wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
-			unlocked_inode_to_wb_end(inode, &cookie);
-		}
-	}
+	if (!(fgp_flags & FGP_DONTCACHE))
+		filemap_clear_dropbehind(mapping, folio);
 	return folio;
 }
 EXPORT_SYMBOL(__filemap_get_folio_mpol);
-- 
2.52.0


