Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6BA1C606A33B
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFy+1he4
Received: by kanga.kvack.org (Postfix)
	id DDFAF6B05B2; Fri,  4 Dec 2026 02:39:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D91746B05B3; Fri,  4 Dec 2026 02:39:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCD486B05B5; Fri,  4 Dec 2026 02:39:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A687A6B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:39:05 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 94F9E802AE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:39:04 +0000 (UTC)
X-FDA: 85505499408.10.5E3279E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 0267DA000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:39:02 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MFy+1he4;
	spf=pass (imf25.hostedemail.com: domain of snitzer@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=snitzer@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796369943;
	b=xhiP6raPvZNgMJ30jlxb8mQkXbhZNUd30s4EYD+x4lvnapi6BX+SgzFzvVgRbGhB6UtXGH
	qu3G0AFceCsOxI12RO8tNtCrFwU9Bgb1hA8/IEmNlT9aS/fyrrKoDIG7MeGwFv70NkIhcU
	6sRs9irCmaykfQNCIwWuTikG39MLgSk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796369943;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gAQ2NnCr1R6Mjqs2HmwmBXm9vp1lxqh6Gcq/ci5mKZ4=;
	b=UZDXN7txOmHmEUIjETHzIt6VJd/Jq4DddtlEMU6pSIPf/quWhv97Hu8s7kU9nvUBqEz9m3
	9KjJTZQwuOyxLhww8Yly/9LdbDibsp/DbANYufhE1U15H2zMo1/2I9t3s1MOhUJjqqIt/b
	RC6JzekMThFXAi+jf3FXuiuYhbIYPLU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MFy+1he4;
	spf=pass (imf25.hostedemail.com: domain of snitzer@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=snitzer@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 249E4456FB;
	Fri,  4 Dec 2026 07:39:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4F371F000CE;
	Fri,  4 Dec 2026 07:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369942;
	bh=gAQ2NnCr1R6Mjqs2HmwmBXm9vp1lxqh6Gcq/ci5mKZ4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=MFy+1he43oXAz0iSuJlxb8Z/4BbTfsKjdO2oTM2iaxa+UCy9+sOwywDk/5i+Blort
	 ie2QO2dzAOUXptLMVgcj6N0VZdtChESAX5oSsUJ2INonqYwKF5V2yb/S3PSqxRBzLg
	 jOSAxdQ0aTLlLShOOdIrIiGxTTGIjCmI/RauiFHYgAFfE9MiptAO5z1J9rYnKFUZI+
	 dMbSJXPPNHkYs+gY62hOfZGgYtxA+IVyD4ZxJH28eRZaKVSQGKXnDZNurrrMiPzrnc
	 yLvZV+/eBJcg7aQPt63q2ckNVDJXTA3F72UmWGUILYp8qo7x4UuvqiGvYWtY7YlU2o
	 ux6eRlXvn1kaA==
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH v13 1/7] mm: move clearing the dropbehind flag of a found folio into a helper
Date: Fri,  4 Dec 2026 02:38:50 -0500
Message-ID: <9bb3fc4392430339c93dbd2434fbe08c40fdbd66.1796367526.git.snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <cover.1796367526.git.snitzer@kernel.org>
References: <cover.1796367526.git.snitzer@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0267DA000B
X-Rspam-User:
X-Stat-Signature: jh1ofm531xhpuq8ujfwd6ssuk53cxty9
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796369942-120461
X-HE-Meta: U2FsdGVkX1/PtCWYNC3mRZ+Xh5qazLNG01s9nYH9UDq8EbeSLAH5NLDrUkg93RNLrIfNJWPTZa1dsod1DlvbK3s8u8cg/ngnEpkTjdWMRXpqkKIRDZxHaJdtAA2cdaCB9ybmjBS9DAY9Fzk4aPJiptZt3mFwkvHTuW6IoNFgzWv+2WfuqlgcMPB1Dek7HdZiT36jI5jGUAGB1mR7pNbo1sC1dYFOknCo4VZy1auG3S1W8qJzJ8FA+pwe3OPOcVcsR5oKgSJMwE/i2wr2MMPbXk1aPPz1F71yRLRSARiIeW1UXP6KqENzFWOo/c9mW/9nYOluVectgcYE1SW/pS8vVRNSLfVeeNEs7feHHkwU4/as40QLHVB5uVkxgDo19A2mNs7Zvpu+wNwPZehC1tKFXFQoyrbqe8k+ihLC8jYde7VBYgfh4kAC4820YXLYcnNw8Q8A7yfvy3pVvrUzPwhM7U0Lhz048OUkeOc2iP16TnpTA28I80bL6mFU5JaZMRFNoOzv53sRZe0rbFx1botYPMUsyb/6xczPDRBzdR59TmZiRU1LDm9EqaqQChrlEPBBeIMffIyTOZusG/GxAeYTUP2C7gGrG+PGI7pvoIcLOd6cJXTkYSFF0WihW+KL2abqZPIFBcwBpa7UR6fI3RBBG+mA7vpz+SpaVlFz/lRu9/mNxeeEDScdKOvYJGRzpZAjZQ0v3OZs7GUWEhokr9jfkRPc/AYpSiwfFABkyNPdF2WiNQsj7AKUDTKorB8Uj07+fpKJTb4OAPoj8XQM3Ybx27Lq8XakrPZewY1HB6jNLa5iUoqApvLysABEUQy+UTQmlth+UKaxWzQ6nop04HlXHU1Pqk8RV3nhkUbaddkkQW/4gP9K9edtBmjnD0/N4Ppu5ldSefM2C8BHm//dhvjOQWrLBs7SPk5K8A7aRRBZQ3psfbaCWpTASEV+LNfg3mCCJ7yXY0CN+DgZMRH6JgG
 pfCzxkmQ
 YZbugu/feZJchlIek7qxZB8T5mG7E95xpRopO9Zr9lZIfCqe+wx92sW37Q5RaGMjhwCZ7tAjKFrTn3Mgnzks1KulUvFL1PGj5N2KFesa2VxMhppMpTVEu8sQTDtH//BmFlMg4gcih1GqfgCspHv3XHXo/xlslrdXtSg3fO6fW+LZ4n6SK4N4+TFPECi2ud9aSNWqfFJXv1dGjlJ7EgpwV+l4YNiYuKGV2HFwMKDyRGbcFdRGX5+UfRuCpzTZU3uyyNDD7y+rJlw3gQ6cWL46gq/BOyfBEJhLpBv155Yff3OCNh6jLaDdNKmN8Z1sle5v3wQ3O38XjGa/qtm7CdKLE5J4oDntkvoQ1PTKst8xRl4kA5UuzpHIIU2T/H/veFei2UyH2MrNcYQx1Ngz3ITxWQATNOs9K/ue7HTO37CKbCDDmFnkaBLk+VKxujYocMgrM/6SjwruN7BXs49QGAyo5/gFYX+Bsh52Fe72wP1JOXF6Layo=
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
index 3bf31cc9d2709..0e7b02d5abb60 100644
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


