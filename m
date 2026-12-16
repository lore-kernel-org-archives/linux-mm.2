Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F990606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 07:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=omGLe+TN
Received: by kanga.kvack.org (Postfix)
	id 8C92E6B00EF; Wed, 16 Dec 2026 02:44:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 87A266B05B4; Wed, 16 Dec 2026 02:44:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7901E6B05B5; Wed, 16 Dec 2026 02:44:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5571C6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:44:55 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DD59040966
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:44:54 +0000 (UTC)
X-FDA: 85549059708.14.5C7A509
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	by imf31.hostedemail.com (Postfix) with ESMTP id E8E4C20006
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:44:50 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=omGLe+TN;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf31.hostedemail.com: domain of jiacheng.98@bytedance.com designates 209.127.231.113 as permitted sender) smtp.mailfrom=jiacheng.98@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797407093;
	b=DtOFSwyZpyfASaOo7hIAjMKBFv7yiBPY/7AnbUlLZDHs2vjNE50M9hHcPFbEkWodpZQPbm
	K3UXBxwe6xh8cbFAv7bDzwSwX1eySy75BhZRUqGYCza2mlk+lkFCJWmFahuLD5Qe1NDXV8
	bPFMMCvzq61StQ/PTYDGD4Hi6KARRFw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797407093;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=cc7rXbXLs7cb+riRirmbODD7CRWARKlY1nj7F7FEod8=;
	b=NGlHummKxUSLYX6Rm9+FyTMQEkzPwBF2/q74WBJss3DlkfdD5vi3qLmislS9lOhnn4V2hB
	ajyXP6qOR0tRRITdiC0Q58pmMF1IbAWzSZQj82obHPd97k0RgXISpcnbD6j52wjMt+Dx5F
	89z6tjNq/CdCh/aRcHgUW1+W09SW+9Y=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=omGLe+TN;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf31.hostedemail.com: domain of jiacheng.98@bytedance.com designates 209.127.231.113 as permitted sender) smtp.mailfrom=jiacheng.98@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797407083; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=cc7rXbXLs7cb+riRirmbODD7CRWARKlY1nj7F7FEod8=;
 b=omGLe+TNRhQ+U9rMKjRCEY3KQ66gOhnQ2BN3cHi9VWE6BQS/QXSpUpv7r90hL0uq8tNypz
 GUPot6DDnsedxzfRra4rk0CEzrqeg9vu/L5+LenD7NHWJWULqWtdcd/qYXQAdk4+9Gg0te
 E17Zr8aS7mLFTNPNg5Q7Ct/029EFXnz9GdYHyJCtYalbeCKoQSwzoHVUVsQYnW9bHvXZbf
 E9ZVUvvKU2MAbUS7hlhFnNA7v/QLaYp8MTBiHDPSX0fLWy6VSFkfx+bTCumyGr+7M5bCGV
 vP75MDFTxXucyoHgkQzINJfAqo02CYy77qlGQ3JxnX32bHAex55erYYhfmYyhA==
From: "Jiacheng Xu" <jiacheng.98@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
To: <linux-mm@kvack.org>
Message-Id: <20261216074427.62608-1-jiacheng.98@bytedance.com>
X-Original-From: Jiacheng Xu <jiacheng.98@bytedance.com>
X-Lms-Return-Path: <lba+26b224169+3ca32b+kvack.org+jiacheng.98@bytedance.com>
Cc: "Jiacheng Xu" <jiacheng.98@bytedance.com>, 
	"Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, 
	"Andrew Morton" <akpm@linux-foundation.org>, 
	"Bart Van Assche linux-fsdevel @ vger . kernel . org" <bvanassche@acm.org>, 
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH] mm/truncate: fix EOF truncation at the maximum page index
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 15:44:27 +0800
X-Stat-Signature: q7jbid1ssigfrb78hgbq387o71ba9wu6
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E8E4C20006
X-HE-Tag: 1797407090-786350
X-HE-Meta: U2FsdGVkX1/skKfCOwi09O90fXaGsXENtwStoonyVQH+ngOcLNkztQrIlaImZbcZMRU2GNllUoojyFL5/W5omONlCEItlFTp7yq/XMaJxHKro9ZqXPu+Z4jh0oXcDsmeanXDAHeEnOcGm6eh5J8Nb0BuIiAmOpnh9yUV2TQLeEPM/NLNsVqQz2bUj9y2XZMpk7DzGKDBrm2x6RigUvjTwYDlVqrJczI6ckEuD/4vkJSPVwdAdOUeIWgIyyzFRsAqo4VcU3stSY9drPuLaHdBOhowOgpILZBreJKKDXZp7nZC5YZ/8nohpD0Jj9AUTnlKb0qmja8RGFtKPR8+Tqyq+ZhdQK/4m5xLQsC7ZzHyC4uIz7nIAAYxI9U2XJcmGoasKsyqcKEwIPotvtlCS6kOCX/XxBucbN9DxfwaNsq6T7o+3ZbK/kP9QKGdhjXIYXSugcX7AoK1UsZ7P1vae+iHjtsaL1nkw5ycGm9LotOMBpeFMoxnGZmpTn6ET8RN8J/aeocKiSzFKotLtbnT9dyVvOq8iunnxQVVzFnJeNAPhIIdflGJvcTdMWko8OWPJzejVZa3wHI7GSlWG2ADodQ1t/L/m0PzqPVr90MR+wNwdS+2Hedm1UVX17xCXdzTJwr0JZ1fEH7t8rm//Bmi3M5OCVFSRy14S0v0CwwhxGESDl/MNCuqGUvQOyLSXl3+TijroYTn3cwvdRCuz812W8h0AKVQesWadQBwQcbiH+QcATCS8OxReGABRNNvJVwGvHpwENDfp5KJeZpdWBcCZrd29QK7ky73GeAM4+eQA2jUXLHbOYdBEEt4ZlkenxV+0Xtm2YFz37AAtGzFUS9ODHeSFbvQUUGU/btNUk7AJtmhsxuW0d77A5ShVdZNQ2jdu814NwlSR2dsg1+yyyNmWLLc+uv8pO/1pXKQo9LSPrmS6FDI/dH+C+qqIqCs2GdeoTO/2TtsykjdRzgKPmBVenb
 BFdSTtrN
 jTJhZ6c54IK6/w+5bSvdNq+nIIe481xDiNkBSvDn4oveCUnUXRjBvvPle8YYBY0co4HX6LjHSh+WUxggeenJemw2ioJ4cS0RAWvhG+iAjY7olFOSVDmFRip4TFQDS2Gk4JFyZFBMw77juZAuQW/IR90xjAgkJlWj+I4yo/fu9bCmbrLk80g/QXd8u3dbJlviFCotskchPjbNmJdFC1J+n9XSgL/9DDWSbc9JxKcxxy/OTeTza/9HLNhOGVo7i3lvcvlkA2wu5AnF86ulLuXyjc11sbzCdOAz5yLzFKlgVbGKH/Y2PWt/Q3HzxBHzTEH3Af7lQidTnCFz/0iR72i4lcZ/OfNIkdtNfQt1qeYjJRftCco/dK3qyzIeX0cdLdakSIxe7WeHuAuocNx2Fm/pXwZKOjwNQR32Q5a19Xotqq1i2Y8RoZQQf6whUQ2dR5T8Dd8qxbtaihZWmoYk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

truncate_inode_pages_range() fails to remove a folio at index
ULONG_MAX when truncating a mapping to EOF.  This can leave a stale
folio in the mapping after truncate_inode_pages_final() has returned.

For an EOF range, the function represents the end of the range as
(pgoff_t)-1.  Both XArray lookups nevertheless pass end - 1 as their
inclusive upper bound, excluding the maximum page index.

For example, on 64-bit systems with a GFS2 block size equal to
PAGE_SIZE, a corrupt metadata block number of U64_MAX can create a
folio at index ULONG_MAX before the read fails.  EOF truncation
leaves that folio in the glock mapping and can trigger GLOCK_BUG_ON()
on the final glock put.

Use an inclusive upper bound for EOF while keeping finite ranges
exclusive.  Recompute the bound after partial-folio handling, which
may shorten the range.  Stop the first pass when the lookup index
wraps, and restart the second pass at the requested range start so a
folio replacement racing with truncation is not skipped.

Fixes: 5a7203947a1d ("mm: teach truncate_inode_pages_range() to handle non page aligned ranges")
Cc: stable@vger.kernel.org
Signed-off-by: Jiacheng Xu <jiacheng.98@bytedance.com>
---
For background on this issue, see the link below:
https://lore.kernel.org/all/e1bce40f-b8bf-4791-a906-a7f2cbfceb9a@acm.org/
And thanks for Bart Van Assche's analysis.

 mm/truncate.c | 30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/mm/truncate.c b/mm/truncate.c
index b58ba940be474000b657cd9f3a48d911b01b34c1..78d23bf0a6e4a6664cf7f34208c103a59addd9f5 100644
--- a/mm/truncate.c
+++ b/mm/truncate.c
@@ -367,10 +367,12 @@ void truncate_inode_pages_range(struct address_space *mapping,
 				loff_t lstart, uoff_t lend)
 {
 	pgoff_t		start;		/* inclusive */
-	pgoff_t		end;		/* exclusive */
+	pgoff_t		end;		/* exclusive, unless end_is_last */
+	pgoff_t		last;		/* inclusive */
 	struct folio_batch fbatch;
 	pgoff_t		indices[FOLIO_BATCH_SIZE];
 	pgoff_t		index;
+	bool		end_is_last = lend == (uoff_t)-1;
 	int		i;
 	struct folio	*folio;
 	bool		same_folio;
@@ -382,23 +384,25 @@ void truncate_inode_pages_range(struct address_space *mapping,
 	 * 'start' and 'end' always covers the range of pages to be fully
 	 * truncated. Partial pages are covered with 'partial_start' at the
 	 * start of the range and 'partial_end' at the end of the range.
-	 * Note that 'end' is exclusive while 'lend' is inclusive.
+	 * Note that 'end' is exclusive, except for EOF where it is the last
+	 * possible pgoff_t.
 	 */
 	start = (lstart + PAGE_SIZE - 1) >> PAGE_SHIFT;
-	if (lend == -1)
+	if (end_is_last)
 		/*
 		 * lend == -1 indicates end-of-file so we have to set 'end'
 		 * to the highest possible pgoff_t and since the type is
 		 * unsigned we're using -1.
 		 */
-		end = -1;
+		end = (pgoff_t)-1;
 	else
 		end = (lend + 1) >> PAGE_SHIFT;
 
+	last = end_is_last ? end : end - 1;
 	folio_batch_init(&fbatch);
 	index = start;
-	while (index < end && find_lock_entries(mapping, &index, end - 1,
-			&fbatch, indices)) {
+	while ((index < end || end_is_last) &&
+	       find_lock_entries(mapping, &index, last, &fbatch, indices)) {
 		truncate_folio_batch_exceptionals(mapping, &fbatch, indices);
 		for (i = 0; i < folio_batch_count(&fbatch); i++)
 			truncate_cleanup_folio(fbatch.folios[i]);
@@ -407,6 +411,8 @@ void truncate_inode_pages_range(struct address_space *mapping,
 			folio_unlock(fbatch.folios[i]);
 		folio_batch_release(&fbatch);
 		cond_resched();
+		if (end_is_last && index == 0)
+			break;
 	}
 
 	same_folio = (lstart >> PAGE_SHIFT) == (lend >> PAGE_SHIFT);
@@ -434,11 +440,13 @@ void truncate_inode_pages_range(struct address_space *mapping,
 		}
 	}
 
+	/* Partial-folio handling may have changed end back to exclusive. */
+	end_is_last = end_is_last && end == (pgoff_t)-1;
+	last = end_is_last ? end : end - 1;
 	index = start;
-	while (index < end) {
+	while (index < end || end_is_last) {
 		cond_resched();
-		if (!find_get_entries(mapping, &index, end - 1, &fbatch,
-				indices)) {
+		if (!find_get_entries(mapping, &index, last, &fbatch, indices)) {
 			/* If all gone from start onwards, we're done */
 			if (index == start)
 				break;
@@ -463,6 +471,10 @@ void truncate_inode_pages_range(struct address_space *mapping,
 		}
 		truncate_folio_batch_exceptionals(mapping, &fbatch, indices);
 		folio_batch_release(&fbatch);
+		if (end_is_last && index == 0) {
+			/* Restart after wrapping past the maximum page index. */
+			index = start;
+		}
 	}
 }
 EXPORT_SYMBOL(truncate_inode_pages_range);

base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
-- 
2.39.5 (Apple Git-154)

