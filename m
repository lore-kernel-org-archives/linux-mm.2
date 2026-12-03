Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A1F9606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:31:28 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 760D86B05B6; Thu,  3 Dec 2026 08:31:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 711686B05B7; Thu,  3 Dec 2026 08:31:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 64E336B05B8; Thu,  3 Dec 2026 08:31:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3C3B56B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:31:24 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BC3FB160680
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:31:23 +0000 (UTC)
X-FDA: 85502758446.08.078FF94
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	by imf06.hostedemail.com (Postfix) with ESMTP id 278F9180016
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:31:22 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf06.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.171 as permitted sender) smtp.mailfrom=listout@listout.xyz
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796304682;
	b=Hm5vn6rO2CnLNCUwEFs++BRoI68PSI/s00dsXb9aqk6xlZOVrmQE0SxWK/QuRGsSlxwhJG
	vSjqI+29NHgPl7N9baKzrReHOnuJRw3ZA5wyhhQmyyIcY9SWzpBO5blG2ZZB8HhHMLmhm7
	kB4Vlrfs5WnM6XTzQEFD8r0LDk2Jl7o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796304682;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XkNzsDWXJOiAbR5PT9PB0z5YMsEhmwlJRI0T6lX+JJU=;
	b=1mFbKgrGqJdzzNDczIMp6QoatznxsaPAUGTZ8f6yRgkxoNisKV16V/uApy47hGk+kpwcj8
	UtWykhv9B3Q95SFlz77gfYU00K2/4UePkrbP/iZk61mrg9SXsquxBRJYyO4aDKzEajjH/p
	EQ0QJFuOZrEyg74vDHe0nSmGWBYgxso=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf06.hostedemail.com: domain of listout@listout.xyz designates 80.241.56.171 as permitted sender) smtp.mailfrom=listout@listout.xyz
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jgFrl3Cv7zMlng;
	Thu, 03 Dec 2026 14:31:19 +0100 (CET)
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
Subject: [PATCH v3 2/3] btrfs: sync the uptodate bitmap when attaching a data folio state
Date: Thu,  3 Dec 2026 19:00:58 +0530
Message-ID: <20261203133059.2193197-3-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203133059.2193197-1-listout@listout.xyz>
References: <6ab2d179.e8212013.2d060.0001.GAE@google.com>
 <20261203133059.2193197-1-listout@listout.xyz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 278F9180016
X-Stat-Signature: xd67fu3hzx7ybhqzirrhhb9h5q5twyn1
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796304682-273104
X-HE-Meta: U2FsdGVkX1+jtpctNl/e0RcW9Z+zm/A5YGkrdgR3E0msIvxsTkvV94abWuQrBMUB5HCMipP0viEHHZ8dgg2iaG97GNAzdjNFxKCBGYNvyjPVr5lWHB3Tz1pz57MKDMsbAWSEh4qOKYc2D747mnQPszyNnyUcpjIOYsoYAdONe2sxB1LwX+n7zKqvoN2OlPGg+BTAruMsEKePC6rzoSfueAE7MsK7R33AGwmeRN0qNCn33GHRWFtrCmawd9u8Thd3RuWpqgViTuI8YeePDWus69lwhc9EdzkwJHXxs+8uyaa9hz2GDZYLCFDlOYIO1myyTcrhETNS3mlR7Oz50MyLWg9dQzyDiSZWGpL+izehTH6O+mfsGajRdytJWGX+hl8eKgt7vQf5+wlaJkO0oKWEBMEujJk7JxxZ7LcS4OfKzBcCtTFTeWwOl4aMJzhOmvSTcxXpWsTBjE4jJF6j+WYxfWN/PB/s5RzNVje8PeVybpSC9pzv6LYgTRnyXnrQJyHitEEof84JDfs/P4tRCSI5poxdKieouhzc2xTqIWDCZAeZniFY/1ZP9bHbeie+pZnfnFPFMs1M38Xfn6tTmBssZkIPv4cNAg8Kr4msa+cRgL6NEsfz45wcdc1fSUeJqo2esc+MPlfQEUQd39jY2wf/76g5DLK8VJz1EN5Z+iBkAnNlrGfXj0I3dlpGyhMAxrAvgmcR8KW+AAZ+vk5qnjwD4Ga3JehiIP4zcpgvqBEpqb0fXzc15Dg0nCAByThRtxEOn5JPhjLyeAV06n1mdLBBsZX4JDmD4RPU6XegEsP8k3mx6q1qsUrl7fDoYsZxrbZERkNoztuE6qm9C2NAWG49mnQ4UFXp0lCUV6jInX3vSudAcuxIfzPxzNEvLWBvkyhX8MrQxJVuh0/UF4ZZPvUObBW/SE3XCnIxD3lsMaxuQAbs5HhMc4qminzP141gIE8CPOvNlpjQhYext8c+obW
 NAKjdWLb
 ufQKbtj98R5BWnPFTWKhfaaImV7Yx6e4aVda3Ebh2aG6+zbQ41hkWq7gntW2c1detxmZ1778oYtyIviWFkwrXeuoQ7DzyzTxerR+6qI7S9EbvnscO3RjUPlpaVSAXrctLuQbM6CyspyYrhUUUPj6om+aDmwBM2K/L7z+4KR72o411KYzJ3HRr4jt5D4CgFTbxFVZAjan+zgyAnMzWZSb6dbp454ZJw+04X2meW0nyKTIJmhJZhjMRjFMalZEjTd+1/6zJoyzfnZfjTt1Co6TMd/kL7dkR/IIS3EmgkYPRszyRO5bqDFA097iVAywcy98jCAp7ilJa3IwkY5Avn459EyFsRup7OFqY48746909HxAUkekd1tDwxuIUq4Had785kQpuc4z81xCVo6RNB1hOhmd2d06xh96lL881+vHtUlQo9ScXyb/d09/Wwu8dL6hwVp5+0nibch7IJyY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Brahmajit Das <bdas@suse.de>

A data folio can lose its private while it stays in the page cache, e.g.
btrfs_release_folio() from a partial invalidation, or from a large folio
split that then fails.  Such a folio was only released, not invalidated,
so it can still be uptodate.

When something calls set_folio_extent_mapped() on it again, such as
prepare_one_folio(), btrfs_page_mkwrite() or btrfs_truncate_block(), a
new btrfs_folio_state is attached with empty bitmaps, while PG_uptodate
is still set on the folio.  Those callers see an uptodate folio, skip
reading it, and only update the uptodate bits of their own range.  The
other blocks are left marked not uptodate in the subpage bitmap.

That can trip the ASSERT() in can_skip_one_ordered_range(), which
expects the whole range up to the ordered extent end or folio end to be
uptodate if its first block is.

Fix it by setting the uptodate bitmap in btrfs_attach_folio_state() if
the data folio is uptodate.  On the read path, private is attached
before the folio is uptodate, so nothing changes there.

Note: this was only build tested.

This patch was written with the help of an AI coding assistant (Claude),
following a review comment from Sashiko AI review.

Signed-off-by: Brahmajit Das <bdas@suse.de>
---
 fs/btrfs/subpage.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/btrfs/subpage.c b/fs/btrfs/subpage.c
index ebf18efe1ea3..97d4824ae623 100644
--- a/fs/btrfs/subpage.c
+++ b/fs/btrfs/subpage.c
@@ -63,6 +63,19 @@ int btrfs_attach_folio_state(const struct btrfs_fs_info *fs_info,
 	if (IS_ERR(bfs))
 		return PTR_ERR(bfs);
 
+	/*
+	 * A data folio can lose its private while staying uptodate in the
+	 * page cache, e.g. btrfs_release_folio() on a folio that then fails
+	 * to be removed or split.  The new state starts with empty bitmaps,
+	 * so sync the uptodate bitmap with the folio flag, or the blocks not
+	 * touched by the caller would be considered not uptodate.
+	 */
+	if (type == BTRFS_SUBPAGE_DATA && folio_test_uptodate(folio)) {
+		const unsigned int bpf = btrfs_blocks_per_folio(fs_info, folio);
+
+		bitmap_set(bfs->bitmaps, bpf * btrfs_bitmap_nr_uptodate, bpf);
+	}
+
 	folio_attach_private(folio, bfs);
 	return 0;
 }
-- 
2.56.1


