Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CADE8606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zqp3Xocu
Received: by kanga.kvack.org (Postfix)
	id 6B3F36B05B7; Fri,  4 Dec 2026 02:39:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68B256B05B8; Fri,  4 Dec 2026 02:39:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 57A2F6B05B9; Fri,  4 Dec 2026 02:39:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6CE1E6B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:39:09 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B8C8A14026A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:39:05 +0000 (UTC)
X-FDA: 85505499450.04.2569F09
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 225E640006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:39:03 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zqp3Xocu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of snitzer@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=snitzer@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796369944;
	b=NVmIcB1jEixePJDBEMO4UHV+LkD5lpiuh/DNkCdCbyL8bd8kpEAySupSHnj344+olxnitD
	MHH5uTvBRy6FENrexl15eCTeaA4Lkq1nX7cnUpqRKozwaIxyXcA2i5yx5be06ENLNo3P/W
	JJfxeRPS49G3poQ9ey6vRX3EPOrWK4k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796369944;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qFYUWAIW3Zi4W6tCWeGWdtmMr2YpkQx3KWfJmVHE8CU=;
	b=qujyuUXWNgq8YUUQeTgpyYwzZK0kt4tx3kjZH5BJgsQc5V3EUdeQlpS7SF7TcPiyDdpQ82
	UiJDaXur6HNl6mHCwUQEpKlhuTfE60Ep/bOuspVYdFireRgcl0Q5h/lYJZtXkfqBOPVmkv
	mITZhMZBduxJbeNq94dQ61MWZq+/Cic=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zqp3Xocu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of snitzer@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=snitzer@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C18E453EB;
	Fri,  4 Dec 2026 07:39:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C74E1F00931;
	Fri,  4 Dec 2026 07:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369943;
	bh=qFYUWAIW3Zi4W6tCWeGWdtmMr2YpkQx3KWfJmVHE8CU=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Zqp3XocuWeBkKQSqRqX6K9Jp+CYQHeXr4Ll2hd/DqU0ThD3Eo4sP1ykVlDgqtf9hH
	 5F9+ic3U+QnmHgAY4OFZmOjq86ajR17rwQd6QdNCcJ8o5XTATovVI0yO9ESbM8fzbS
	 wD1W6w7KjNv3+RmEce6cX+GN0olMz3iVXIEWzdpMJewt1RahB9KLJipbwGhR/MVokJ
	 3IX3B2qDzFetJo4BvArplZrqrM9hLwQ0t0z2FAmcaC3ufImRzYP1P+B7S6LVErUKF/
	 O9RA9wWi0qpZqHO0BamvizXh/ublty2+boCdfZT0pRFnhrdP1tSJvgaSl1CwJ3I8Nu
	 IWqE8QX6m+4jg==
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH v13 2/7] mm: take a folio off WB_DONTCACHE_DIRTY only if it was counted there
Date: Fri,  4 Dec 2026 02:38:51 -0500
Message-ID: <2a621c714b77f50436cbbd0edddbce0ec591b5bc.1796367526.git.snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <cover.1796367526.git.snitzer@kernel.org>
References: <cover.1796367526.git.snitzer@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 225E640006
X-Stat-Signature: zxohfcx74kud1toj4c967hikfm1g5ske
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796369943-348795
X-HE-Meta: U2FsdGVkX19SXdQeV0TjK/oujGZ3sVAvNFe786TBXd8Gor4w9mFIEamOcuVi1lLelhSluHhG7PJCuW/jXTXzWXeC878W6dGDIGqbKZUZ5m0DsUcmlZBmoip9aVKSpvrciQexyeaWmnAFgaT+mRTDJAKR9lwLxQYCZQO4yyvRF2YLf/3VqEGz90DF/m4ovjzaoVX+bxb4j5LpyNHnmvarnnp/PvruEeaf4Xkyd83zJh/CuhbXDixCM4orpJ5+vXEbRqR9woRu8As4NfjFeZLvaLsWrEyTCX9vS8jFDttdxeJzPQ7NhvU5VnqUx6yQVbsycnLRW15P7r3nQUz+GNqSQsAGBaCDwXfaEDdEypdlCM4yP+XXv987IHGpyvyvwQ2tRX1tl/h3B83f5xMlwn0SHdBx4yCrMF4L3MsJCyX+X0hY423rhM76uqvGDTBPrqdQ9NCZ9UcUIW73MjP7bE4WrEMlGc9pkiZcE4G2/OKrNvok7cq0JuJToq25jPAc54tOfgVI5BDYCNR5/NZiWPkgsbgVrHyisAXEZ+CfRcTdIm+tKQkYpBiZmrinMTIqVoc4NoSJ4qhUG6xXfBN+JmhpEfH7+hu+d3CpjR0v9FQ2YBWoNhcqkL4SNAOOW2TXcVFyFR64p+AzXKLVo9xp+cuEOISr9p3VuglUPVaGffn1NX1Dsl5Y75fvpzvLLEJDVYllkYbM71ODR+rYAmcihSf2lUDbp72aIUwPKNP1LDWbr3M47wyeVVwPMlrxYSOOHNKKRhmPl1XgL5jnkfLz+VSXdIkA2cgt0Wjur3g8cyJNfZy044hDWA+9/52/7qw+CaTLddQ/sKkcErk1d+tKyliz/tncU6xkL1pOb5ciHh93bnSHsQDgWRTvo8eEWjcglxzPniKD93SJAJnHqvCL5eBr5U5XLkxJb/pVqx/8J4vKNuZG4bBcZ8B4wviwA3YCigDmod/FitMTXyawmXF4AW3
 t4CcSs4b
 RblawMWh5F1aoBTDDSLaX9Lpf4AJp5zT2eU8UjamyXir8TcGw4AkdQG+2+BQdtTYhlsuT2e26h3QwXJw/wH/PwsvM32T109RxdoFPa1tJVvQN+I+f4gr+742JsdU/C9Mp26ZHuTElQCz+5sQqpQaq0eB01XMb9w93WKRFXqrYT1pPMJ7EcYr0Thvcpn8vKun1ity4BKZVi401qfZ/jHVQKRCwlId2TuvfrxFmyzxMzES2mtb5P8KzUpeMhJZtvWT0SeTZ/IzQM/8vVtigunqO1DtkvALiQchpI4i+oJQ+ImxZA6i/NhsAjQb92OeXB1M6slVxJ1Od/a6Ktf5qNZtjqWM5FZBnyFFtKBd9yptER1rAWepEav4NLcEo90eDSH3Q4oS9h30W20+3ytht9O4Kr44yeM94Cj+XYQFaM4qvr/FGbW3VmIj8i8TSwawcGKCtNwYKyMoqRd/aPcAvsMTx6rIbUzAkTTelk5z6qm/aR6cwckISt32RexD0O37Wp5FW3VqwwZT8tdb3dujcLxf1ndlGus/VOaUyDRji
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
index 0e7b02d5abb60..9ecd5060ea4c9 100644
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


