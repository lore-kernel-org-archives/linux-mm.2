Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E22F606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okG+FUxg
Received: by kanga.kvack.org (Postfix)
	id 246F36B05B5; Fri,  4 Dec 2026 02:39:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F76C6B05B7; Fri,  4 Dec 2026 02:39:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BF6A6B05B8; Fri,  4 Dec 2026 02:39:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8B7BF6B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:39:08 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1C60A1A0293
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:39:08 +0000 (UTC)
X-FDA: 85505499576.06.0BF2CD9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 8BB51180011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:39:06 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=okG+FUxg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796369946;
	b=r8oQFHb6c+vaCxDdXJIATVf88OXogdtwHBx+3TVvSm8k9XArIDXBIUANyMpHgKRoBVB23r
	2fjL0arcDOqHBh7BJI03n2Y4eWiev/zWPWVnwv+YwSKbw/t+WnyxAdk/k8pXt+PY6315uk
	cR1RcRaFOn4wk+WC93g8AIZA/DUrIOg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796369946;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WzNgkiC1rHu2FB/dP0pW1iZ+e5LUgHWtt13Bxpa1LTA=;
	b=6fkFMFbgeRhEFPE+IGWH75d59aG9RZpUfLS+5rZsuVRncHXZzSuyw0tqygP3fIqDAP5CKw
	RUISXR5SxwtbHxHl5QSsnAdeL5Fgbqs1YxOGpdafMmjx+sX9LiV06LNa/+Opw5k0l28G9K
	prvWCQphhD8QNW81ie1mu+2yQz0nD+A=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=okG+FUxg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 376FC61DE0;
	Fri,  4 Dec 2026 07:39:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A28801F00937;
	Fri,  4 Dec 2026 07:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369945;
	bh=WzNgkiC1rHu2FB/dP0pW1iZ+e5LUgHWtt13Bxpa1LTA=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=okG+FUxgCaSrh5ugAG3XBuV3iYKcSbV6KjUYMrBuTiWhn1SKKI453abbc/DwtzcI7
	 UsVyfjvSVoYwPuHrIhK1BS0PkgrNx50UM5YazEdHmD1Lls3m30hQTl5G263FMEhx/G
	 oxMqNOjSdmvd3jC4Fg5r3XihgvXOLEdpWjI6OiRL5Rxx1E2LfSNnpsnTtzscxlpFnE
	 tUbmCKZik7x35Cz5TXq5DvqZs8KHl1UZuI4BRLkCUyYO1W9BTL5kwRe7mgfL0d2axD
	 uJK42bwl7Be7n22d+2XqPRMLObcKWU0xd10VHG9nTmU4jIbjlcpMXUv9Nr9lBxrnV9
	 TD0pTSD54zWew==
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH v13 4/7] mm: add folio_mark_dropbehind() to mark a folio dropbehind and account it
Date: Fri,  4 Dec 2026 02:38:53 -0500
Message-ID: <ec92db9f65c5f8a1be9a71ad300e94c25cfa57cc.1796367526.git.snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <cover.1796367526.git.snitzer@kernel.org>
References: <cover.1796367526.git.snitzer@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8BB51180011
X-Stat-Signature: wixupcuuc43gk1b5e37fz1gbs7a5omyt
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796369946-101888
X-HE-Meta: U2FsdGVkX1/35SUNT9yQbVjMFizpnJfkDC808oovDOhn9SXd4/IJQbGoq9KZ50nvL9/jissDIiD0qiHhHWvXT4s4y15DFR70hb9evTaEWnLl+rDLAoRcNPq2EBhXdXtE9HuwBctx4Ddyuyrt7tYbuddXDKZuuKg7z1T5Uc9bKP0kuBbwNZkSVrLXWti7jMw42GnegpxReMIBhB7l/6k3HYWQdNAWQ0nyzK9jRMB0cjQ+j23MiEWTftQbGyE8JtUBmCY4p03TDKOa1+aqNqWL6IDmS0SfRvHBMMUtQiFyoFjJtV5XgfBjAxXoxqPUH0EECNwWoE2jLI3mghQM9JkUtlHnYGMv52FcsJseabsfVIyMpjI/4ZBifaHHlKJffpcf9RPo6sM63x71x3co+tjMOs50mbix59D/zXUd82dGnRzIxUrFeraHS3o3C53Ng7Ht1hANjXznIQTzdFytuykZk6tEA+7fuFAqa5U1l6gTpFOudGDj2VEhrQVHtq70teRddyQ0fk1bqf4YyurTQAOE4LqG2+IXQNKJDFxBKraysNRt2w/ZwFwQcSSUudL4VX8ueEWymUOp/baGtKLfdivASm+m0QSyj/gY0YYQ8+Ek7un4MHU8mAdlxBVzOoN8k6PTGj0R0x/hpFWTqiwJ8Spbui28Yvljs8Ri+L2BsgT+gNgWzhqnduwv/eWFUGQ9H3kLmsRSv1C8m46qSx4CWSHeA8AjZkhN7Naf9EP7+/iWY162JwZtj9izwwcyqJ9y23m5ys/4bWCBFFT9hflnpAXjTXL9Ijjq40R0y6KftE83sveY07oT0EowQy2H0DrJE15zMn9WJKOcZPiASXiJ+nyx5gLAylHrz1ejgabXYWbHnnZA0GzIRawoF4fJqhE/WGhE1N4tSF2bI8mg/MVwqYDTmJ7pDhErqS9G17Wr4gEeVMKwEMpU4Gswi54J5hZ5YCRSR+MyhvBMM4WHXBfzk2c
 AfWAuAkf
 nEH68rVTZHTm7cLoLSQKA769kehZVEN7jLkN+MZxW6qd9H9h8SSrWgl2BPb106inq62VqxR1tMOyeyopCpOimML8+O6y/0VU2ey8Dn98QbNbU3Fi3IpQOqAUp4Y2jxb11F+z0fj85HRPHqXGaX9hphe6VJg1idaslchJVU9lKV0qKD8wznDfamp+kqCTmdVdlMLYoGh24qPiiQcgEqHrkFG+FvN+Tnutf5+koRuHS0k0Cn11NOsyCdD5zIP++wxKLCeiYv5LWLUvfMhEdLNapbqj7Xu1ewIhwfMqTof0LprgH6DcC0zdKKxuv+hYDRcuIPhWlDTFBITxlLaMpFYwEHjolKy45HJlxJWEz9xXc0OpR/JICXrwUic4HI5YJVkHFf/Y5EL2qth6VnkB165WbfCsV533JFPts3accOq7WqerqpQKnAzV6x5gHz5p0FGLExJ94HW9+FYBXX0MtbdURb1hacVDoKXCXbPZayBIDoaV0DKRjoHmSNocNFyhRuK4qi5P1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WB_DONTCACHE_DIRTY counts the dirty folios that are marked dropbehind.
When a dropbehind folio is dirtied, folio_account_dirtied() adds it to
the counter.  When the folio is cleaned, folio_clear_dirty_for_io() or
folio_account_cleaned() subtracts it again.  This balances only if the
folio is marked before it is dirtied, as it is for the folios that an
RWF_DONTCACHE write creates.

An RWF_DONTCACHE write that covers a folio only partially shares the
folio with the other writes that cover the rest.  With records smaller
than the folio there can be several.  For example, four or five
4000-byte records that append to a file share a 16 KiB folio.  The next
commit keeps such a folio until a write completes it: the write that
finds the rest of the folio written.  That write marks the folio
dropbehind.  It does this in iomap, so XFS and every other file system
that uses iomap for buffered writes get it.  The write marks the folio
after it dirties it, so the folio is already dirty when the write marks
it.  folio_set_dropbehind() only sets the flag.  With it, the clean
would subtract the folio from WB_DONTCACHE_DIRTY although it was never
added, and the counter would go negative.

Add folio_mark_dropbehind(), the inverse of filemap_clear_dropbehind().
With the folio locked, it sets PG_dropbehind.  Under the i_pages lock,
it adds the folio to WB_DONTCACHE_DIRTY if both PG_dirty and the dirty
tag are set.  A dirtier that has set PG_dirty but not yet counted the
folio finds the flag set and counts the folio itself.

Leave a mapped folio unmarked.  Through its page table, a mapped folio
can be dirtied without the folio lock, and could then be counted twice.
The folio lock keeps an unmapped folio unmapped.  A folio that is mapped
when a write completes it stays cached until reclaim.

The name follows folio_set_dirty() and folio_mark_dirty(): the set
variant only sets the flag, the mark variant also accounts for it.

Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 include/linux/pagemap.h |  1 +
 mm/filemap.c            | 35 +++++++++++++++++++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index 73af18a373670..3f5295d6fd73b 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -1306,6 +1306,7 @@ void end_page_writeback(struct page *page);
 void folio_end_writeback(struct folio *folio);
 void folio_end_writeback_no_dropbehind(struct folio *folio);
 void folio_end_dropbehind(struct folio *folio);
+void folio_mark_dropbehind(struct folio *folio);
 void folio_wait_stable(struct folio *folio);
 void __folio_mark_dirty(struct folio *folio, struct address_space *, int warn);
 void folio_account_cleaned(struct folio *folio, struct bdi_writeback *wb);
diff --git a/mm/filemap.c b/mm/filemap.c
index 9ecd5060ea4c9..dc270b668258b 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1654,6 +1654,41 @@ void folio_end_dropbehind(struct folio *folio)
 }
 EXPORT_SYMBOL_GPL(folio_end_dropbehind);
 
+/**
+ * folio_mark_dropbehind - mark an existing folio dropbehind
+ * @folio: the folio, locked by the caller
+ *
+ * Mark @folio so that the writeback that cleans it drops it.  If the folio
+ * is already counted as dirty, which with the i_pages lock held means both
+ * PG_dirty and the dirty tag are set, add it to WB_DONTCACHE_DIRTY so that
+ * the clean that subtracts it leaves the counter balanced.  A mapped folio
+ * is left unmarked: a page table can dirty it without the folio lock.
+ */
+void folio_mark_dropbehind(struct folio *folio)
+{
+	struct address_space *mapping = folio->mapping;
+	unsigned long flags;
+
+	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
+
+	if (folio_test_dropbehind(folio))
+		return;
+	if (folio_mapped(folio))
+		return;
+	if (!mapping || !mapping_can_writeback(mapping)) {
+		folio_set_dropbehind(folio);
+		return;
+	}
+	xa_lock_irqsave(&mapping->i_pages, flags);
+	folio_set_dropbehind(folio);
+	if (folio_test_dirty(folio) &&
+	    xa_get_mark(&mapping->i_pages, folio->index, PAGECACHE_TAG_DIRTY))
+		wb_stat_mod(inode_to_wb(mapping->host), WB_DONTCACHE_DIRTY,
+			    folio_nr_pages(folio));
+	xa_unlock_irqrestore(&mapping->i_pages, flags);
+}
+EXPORT_SYMBOL_GPL(folio_mark_dropbehind);
+
 /**
  * folio_end_writeback_no_dropbehind - End writeback against a folio.
  * @folio: The folio.
-- 
2.52.0


