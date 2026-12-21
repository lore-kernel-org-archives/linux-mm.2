Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFE3E606A333
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=L/5OSigx
Received: by kanga.kvack.org (Postfix)
	id A39DA6B05BA; Mon, 21 Dec 2026 06:56:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9EAB16B05BB; Mon, 21 Dec 2026 06:56:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83DA96B05BC; Mon, 21 Dec 2026 06:56:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 56BC86B05BA
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:56:15 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AE7568147E
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:56:14 +0000 (UTC)
X-FDA: 85567837068.12.AC6B00E
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	by imf05.hostedemail.com (Postfix) with ESMTP id 64655100010
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:56:12 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b="L/5OSigx";
	dmarc=pass (policy=quarantine) header.from=amazon.de;
	spf=pass (imf05.hostedemail.com: domain of "prvs=808759899=doebel@amazon.de" designates 44.246.68.102 as permitted sender) smtp.mailfrom="prvs=808759899=doebel@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797854172;
	b=qeZ/UxIRsLy5SYUl1o6BtYP2FpBvnFbxzDtp2BZcDHYMGpHGt5TySevPHEi6A57/YzTIV0
	GP4qneJtfOzuCgIuhCYM7iIwgdIbc7aF/h2dXZPPWbhBcduzOrSWW0iPaMyUMaoR2L9sjG
	WD+6YI/EhDpR8Px4CpGNGClpJIJNhYc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797854172;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RhKk4LfiQNZEtdDpBUcV6rzOMrD8fL7QSsYbi06OYLk=;
	b=MhE1TvmfH/CWfI0frih2yHNgRVLMENdnTwVb7Eexy34oLyAkeBpYI1WtGIF2AL6Hcx0kiK
	Gqt7Z9utTNLpFzPIm7FMCdLaGJ1GYNSIhB5iBk3oaOop7zM6twj8NDBqHKTNZtbx6UG4Mk
	XwiBrVay5qLOkVQt+utJqwxklsEs+bw=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b="L/5OSigx";
	dmarc=pass (policy=quarantine) header.from=amazon.de;
	spf=pass (imf05.hostedemail.com: domain of "prvs=808759899=doebel@amazon.de" designates 44.246.68.102 as permitted sender) smtp.mailfrom="prvs=808759899=doebel@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797854172; x=1829390172;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=RhKk4LfiQNZEtdDpBUcV6rzOMrD8fL7QSsYbi06OYLk=;
  b=L/5OSigx2AiBco7xDX4RfjNRmyjb5W6Ulx8mnKHa3wck0WOkdvHwdNyk
   x9Zb4eSm0/WGIdIJ1t8S6c1Q3etWJrjfFol9YNx219+KYA7ROXVxwEyig
   sI6jxQybnXKJBkHQR+70/9fz+rctx+Kgdk25lmjyORKy9hiZ2n2+m3Tk2
   CVq39QmqLsgQWkdgrMZ1VsUV4onVs4CUfkCC4HXbTLp+HM7YRFwDscaaR
   mSqNf3JBHHHsHrFSOvAVP0PO8+HpJgoWRLyVYjV8RXxfCuNrcljyEWx09
   fgRfLejjChl9hrWtFjQizbosr9EXmvzwb9yQ2k1CSgb2KjdkBg+rnq5bh
   Q==;
X-CSE-ConnectionGUID: lU5yM3zxSyaK+P2eG0xmDw==
X-CSE-MsgGUID: jUMMLoThRNqMguV2vS3aLA==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37492043"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 11:56:08 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:5735]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id f0cd6411-3f3a-4bd5-a11c-14f22f3a166c; Mon, 21 Dec 2026 11:56:08 +0000 (UTC)
X-Farcaster-Flow-ID: f0cd6411-3f3a-4bd5-a11c-14f22f3a166c
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:56:08 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:56:06 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>,
	<linux-mm@kvack.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, "Jose A. Perez de Azpillaga"
	<azpijr@gmail.com>, Pedro Falcato <pfalcato@suse.de>, Bjoern Doebel
	<doebel@amazon.de>
Subject: [PATCH 6.6.y 3/6] mm: limit pagecache folio refcount when splicing into pipes
Date: Mon, 21 Dec 2026 11:55:41 +0000
Message-ID: <20261221115544.3245732-4-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221115544.3245732-1-doebel@amazon.de>
References: <20261221115544.3245732-1-doebel@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: xfg4arnnxetwa4omh97ta5aygsbtasa5
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 64655100010
X-HE-Tag: 1797854172-282729
X-HE-Meta: U2FsdGVkX1/cG3rNnVWZkj73DS9svh5ULZ7yVBSn6HOGlNJ6hBLy/mbG9NIt7sBNGBPZ+sAIMpfENVv5jSuc+pTLcccX36Ssu9NSed1dxX/flDaAEZxMVURappJr7GZXZJJr+bqoWwEcDSvGg6009fudtwREandbRAJRW6rwDfMqdTzBvDct7LVncXgYXdTcqvqfO9OMt09/oTn/FBnI/G1pkUtXVWhEYapRedToQeZgZIezZr1e4t26FKQVJWD5MPZTbfDXDVG6LPVkHM3g1CZpzIzhydI9yq5+omJH7FcDfOj1L+IS8y7QrV0cl/IkAx/dKMPG2gdDp5nE3e0FZlE23NMghX1hnHc0qh4d9/hqssiGkkzBAgCVKBr+sXv8BV+kKFN1jwIzp/Bk2wW/Z27RVSi+6CJbx2eN/fTiEec/9iUHxSivd5+iZRffVF8uwzC4cnOfucZb9d0TVJ+pBvw38qNrmzqd4uiXjwhL9U4RTy+dL5DFOyDrWJqgHYqh5sR6/DIxqGRkF2p0WlOictLgtWvoIjRPgWm0CPwDACqB0mld8FrfC2o4YH7Q9qs8GUrQQzrVvfMo6cXgprIwOy7HiKpImKiRAjuFjqxw5Sk6oB3ZTtWU+1sQs66cRIuD5bChSMbeWXajn//0lHXiUC5KUVgADvbdDy/um2M8cdb64EReCjg2byOc1pFH2+B/JrCR+CdWKAcCnnP6K8tKyiblFluCRgwzrjMSB6I5mKrW7qEN+yPYh473HdOu1clBvb9rwSDzCUVj0/ZOadU3/uxF9x6scWW17/I7shndGHoJ3hAlthiBW79hNycBwXyFrexHjiMMxON8nOX3z730TiS+EyRtCAxkw/zOYOSHcYZ9euQe9OGzGka7ewqTnJOjrMu6Zr2sUlw2YPK1NWD5g7S+Swl3ITL8+Y69Ci/BxmlEyTy/ZAW6icIh7y6RanQqksacG4yxO1RQQeaUtD2
 +Z3QpBBb
 gnE428lL6jTNyBIb2MwOGlBRvEooLrXUiquwPTR2jGHJE+xzsml8y4FLekbnllY8cOs6JM9C0gMI+uri5YmDCpgKfHicP/C5y53VvOTEmzfQTOqbjN48/+pB0TddX/CjoNkBFA8laJvFCvzPBkCSZeRMcaD4DRTrgcL/uDk+BK1vL5L2b770Ug8HfYqbNAFt2OQSwUcMXtFr+5ysaem++ilgP2oss1yO/w66FT91AlyWg+gYgunKwlhkmnft+DfZGH2R1EFN1jSGDnEyHvyYCzqxxsY1nuyJdojKT6eaxzJ9QHY286QiROT7r8ZnVzeyF86qW+jo2IfSFFJD1e0X/0Zx5nQEqRoEpX3bVAXJj1kUlsfn7X5qgf+EmpGupMvwk6KLOXNnj6e0oTV1iD7kMntV0Y8ZEWfpmflFpoBeYOZ3lp2j2lcgGzTy2G0k0qhSeq9q9oeGFBtBnSkMlTjThFRf/KEs9kZg1HuMBv4RaZtDdGt/0lrMJmACArAbXNL+ed7F95vceQy/M7j+wCeibruQ4UJwR81wE4+MfwnNQ4VVGFgqUc6W34+30wRzCrO+j3M1/6qFloPft4UnuCPduUqnXMn1uodOg1mxwKSKFedDQBCTCT0cwegp2MtmPkzNpmytCweRcvda0AeHA7TwuKtRJ6fmSFAF/ehYg6sVPBhMTFsWRy07vUsefFmnN3t3WWrd9y2ikIK/7nKVM3qbgK8iD7QjUgB4iiRbTBbIcjXNN/WEQvuJnq1z1J8K3m63pl79gHyiyKPtYNwY5eKR+gHZ89F6kLlH8zlXChd4YnM7OXVLpSqa2HiATi+9WAZtkcBbR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

[ Upstream commit c6c9a4c1c9a1669693330205cb9d86fafd3cf235 ]

Similar to mapping pagecache folios into page tables, let's reject
additional references when splicing folios into a pipe if the refcount
is at its limit.

This will prevent more cases of possible folio refcount overflows with
large pagecache folios.

Introduce folio_get_checked() for checked reference acquisition when
the caller already holds a reference. It warns and fails on a non-positive
refcount and rejects additional references at the limit.

Add __folio_ref_count_over_limit() so folio_get_checked() can reuse the
refcount instead of having to read it a second time.

Use folio_get_checked() in splice_folio_into_pipe() and
fuse_ref_folio(), returning -EFAULT on failure, like we already do for
pipe-buffer duplication. Similarly, make try_get_page() use it instead.

Likely try_get_page() should be renamed (or removed) later, as it doesn't
match the folio_try_get() semantics and is confusing.

If we hit the limit after splicing some data, return the number of bytes
already spliced. Teach the callers to handle errors, and stop
filemap_splice_read() if we only spliced part of a folio, so we don't
skip ahead to the next folio: note that we wouldn't run into this
scenario before as we always spliced the requested range.

The check in try_get_page() also covers pipe-buffer duplication by tee()
and partial pipe-to-pipe splicing.

Note that we deliberately will not fall back to the slow path of copying
the folio, particularly as the folio might have an invalid refcount. If
it is ever really required, we can revisit.

Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Link: https://patch.msgid.link/20261112-refcount_overflow_stable-v4-2-ad3deef0bd23@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

[ Backport to 6.6.y: adapted to 6.6:

  - filemap_splice_read() uses 6.6's pipe_full(pipe->head, pipe->tail,
    pipe->max_usage) form instead of pipe_is_full(); the
    *ppos < folio_next_pos(folio) stop condition is added on top.
  - fuse_ref_page() is still page-based (6.6 has no fuse_ref_folio()):
    the checked acquisition uses page_folio(page).
  - __folio_ref_count_over_limit()/folio_ref_count_over_limit() take a
    non-const folio, consistent with the 6.6 mapping-pages backport
    (6.6's folio_ref_count()/folio_mapcount() have no const variants).
  - prerequisite "filemap: Add folio_next_pos()" precedes this patch;
    folio_next_pos() likewise takes a non-const folio on 6.6. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 fs/fuse/dev.c      |  4 +++-
 include/linux/mm.h | 49 ++++++++++++++++++++++++++++++++++++++--------
 mm/filemap.c       | 27 +++++++++++++++----------
 mm/internal.h      |  4 ++--
 mm/shmem.c         |  7 +++++--
 5 files changed, 68 insertions(+), 23 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index bfc07ffc6eb75..d1f9e5524213a 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -894,7 +894,9 @@ static int fuse_ref_page(struct fuse_copy_state *cs, struct page *page,
 	if (cs->nr_segs >= cs->pipe->max_usage)
 		return -EIO;
 
-	get_page(page);
+	if (!folio_get_checked(page_folio(page)))
+		return -EFAULT;
+
 	err = unlock_request(cs->req);
 	if (err) {
 		put_page(page);
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 8cf942948971f..5e55c39c8e8e5 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1448,8 +1448,9 @@ bool folio_ref_count_over_limit_slowpath(struct folio *folio,
 		unsigned int ref_count);
 
 /**
- * folio_ref_count_over_limit - Check whether to refuse more folio references.
+ * __folio_ref_count_over_limit - Check whether to refuse more folio references.
  * @folio: The folio.
+ * @ref_count: The sampled folio reference count.
  *
  * Check before adding page table mappings or other significant refcount users
  * to pagecache folios (!hugetlb), either before acquiring references or
@@ -1463,10 +1464,9 @@ bool folio_ref_count_over_limit_slowpath(struct folio *folio,
  *
  * Return: True if the caller should refuse the operation, false otherwise.
  */
-static inline bool folio_ref_count_over_limit(struct folio *folio)
+static inline bool __folio_ref_count_over_limit(struct folio *folio,
+		unsigned int ref_count)
 {
-	const unsigned int ref_count = folio_ref_count(folio);
-
 	if (likely(ref_count < FOLIO_REF_COUNT_LIMIT))
 		return false;
 	return folio_ref_count_over_limit_slowpath(folio, ref_count);
@@ -1474,6 +1474,19 @@ static inline bool folio_ref_count_over_limit(struct folio *folio)
 
 #define FOLIO_REF_COUNT_FLUSH_LIMIT	(INT_MAX - (1U << 27))
 
+/**
+ * folio_ref_count_over_limit - Check whether to refuse more folio references.
+ * @folio: The folio.
+ *
+ * See __folio_ref_count_over_limit().
+ *
+ * Return: True if the caller should refuse the operation, false otherwise.
+ */
+static inline bool folio_ref_count_over_limit(struct folio *folio)
+{
+	return __folio_ref_count_over_limit(folio, folio_ref_count(folio));
+}
+
 /**
  * folio_get - Increment the reference count on a folio.
  * @folio: The folio.
@@ -1493,15 +1506,35 @@ static inline void get_page(struct page *page)
 	folio_get(page_folio(page));
 }
 
-static inline __must_check bool try_get_page(struct page *page)
+/**
+ * folio_get_checked - Try to acquire a reference to a live folio.
+ * @folio: The folio.
+ *
+ * The caller must already hold a reference to @folio. Warn and fail on a
+ * non-positive refcount, and refuse additional references at the limit.
+ *
+ * Use folio_try_get() for speculative reference acquisition where the
+ * refcount can legitimately be zero.
+ *
+ * Return: True if the refcount was incremented, false otherwise.
+ */
+static inline __must_check bool folio_get_checked(struct folio *folio)
 {
-	page = compound_head(page);
-	if (WARN_ON_ONCE(page_ref_count(page) <= 0))
+	const int ref_count = folio_ref_count(folio);
+
+	if (WARN_ON_ONCE(ref_count <= 0))
+		return false;
+	if (unlikely(__folio_ref_count_over_limit(folio, ref_count)))
 		return false;
-	page_ref_inc(page);
+	folio_ref_inc(folio);
 	return true;
 }
 
+static inline __must_check bool try_get_page(struct page *page)
+{
+	return folio_get_checked(page_folio(page));
+}
+
 /**
  * folio_put - Decrement the reference count on a folio.
  * @folio: The folio.
diff --git a/mm/filemap.c b/mm/filemap.c
index 8f37f16039422..73a33bf9ac8ad 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -2886,10 +2886,11 @@ generic_file_read_iter(struct kiocb *iocb, struct iov_iter *iter)
 EXPORT_SYMBOL(generic_file_read_iter);
 
 /*
- * Splice subpages from a folio into a pipe.
+ * Splice subpages from a folio into a pipe. Return the number of bytes spliced,
+ * or -EFAULT if we cannot splice from the folio.
  */
-size_t splice_folio_into_pipe(struct pipe_inode_info *pipe,
-			      struct folio *folio, loff_t fpos, size_t size)
+ssize_t splice_folio_into_pipe(struct pipe_inode_info *pipe,
+			       struct folio *folio, loff_t fpos, size_t size)
 {
 	struct page *page;
 	size_t spliced = 0, offset = offset_in_folio(folio, fpos);
@@ -2903,13 +2904,15 @@ size_t splice_folio_into_pipe(struct pipe_inode_info *pipe,
 		struct pipe_buffer *buf = pipe_head_buf(pipe);
 		size_t part = min_t(size_t, PAGE_SIZE - offset, size - spliced);
 
+		if (!folio_get_checked(folio))
+			return spliced ? spliced : -EFAULT;
+
 		*buf = (struct pipe_buffer) {
 			.ops	= &page_cache_pipe_buf_ops,
 			.page	= page,
 			.offset	= offset,
 			.len	= part,
 		};
-		folio_get(folio);
 		pipe->head++;
 		page++;
 		spliced += part;
@@ -2934,9 +2937,10 @@ size_t splice_folio_into_pipe(struct pipe_inode_info *pipe,
  * Return: On success, the number of bytes read will be returned and *@ppos
  * will be updated if appropriate; 0 will be returned if there is no more data
  * to be read; -EAGAIN will be returned if the pipe had no space, and some
- * other negative error code will be returned on error.  A short read may occur
- * if the pipe has insufficient space, we reach the end of the data or we hit a
- * hole.
+ * other negative error code will be returned on error; -EFAULT will be returned
+ * if acquiring a folio reference fails and no data has been spliced.
+ * A short read may occur if the pipe has insufficient space, we reach the
+ * end of the data, hit a hole or hit a folio refcount limit.
  */
 ssize_t filemap_splice_read(struct file *in, loff_t *ppos,
 			    struct pipe_inode_info *pipe,
@@ -2994,7 +2998,7 @@ ssize_t filemap_splice_read(struct file *in, loff_t *ppos,
 
 		for (i = 0; i < folio_batch_count(&fbatch); i++) {
 			struct folio *folio = fbatch.folios[i];
-			size_t n;
+			ssize_t n;
 
 			if (folio_pos(folio) >= end_offset)
 				goto out;
@@ -3010,13 +3014,16 @@ ssize_t filemap_splice_read(struct file *in, loff_t *ppos,
 
 			n = min_t(loff_t, len, isize - *ppos);
 			n = splice_folio_into_pipe(pipe, folio, *ppos, n);
-			if (!n)
+			if (n <= 0) {
+				error = n;
 				goto out;
+			}
 			len -= n;
 			total_spliced += n;
 			*ppos += n;
 			in->f_ra.prev_pos = *ppos;
-			if (pipe_full(pipe->head, pipe->tail, pipe->max_usage))
+			if (pipe_full(pipe->head, pipe->tail, pipe->max_usage) ||
+			    *ppos < folio_next_pos(folio))
 				goto out;
 		}
 
diff --git a/mm/internal.h b/mm/internal.h
index e2ec067fc3369..4e5392aec7dde 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -989,8 +989,8 @@ struct migration_target_control {
 /*
  * mm/filemap.c
  */
-size_t splice_folio_into_pipe(struct pipe_inode_info *pipe,
-			      struct folio *folio, loff_t fpos, size_t size);
+ssize_t splice_folio_into_pipe(struct pipe_inode_info *pipe,
+			       struct folio *folio, loff_t fpos, size_t size);
 
 /*
  * mm/vmalloc.c
diff --git a/mm/shmem.c b/mm/shmem.c
index adb0215ba0b41..6dfbe5b54280b 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2973,7 +2973,8 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
 	struct inode *inode = file_inode(in);
 	struct address_space *mapping = inode->i_mapping;
 	struct folio *folio = NULL;
-	size_t total_spliced = 0, used, npages, n, part;
+	size_t total_spliced = 0, used, npages, part;
+	ssize_t n;
 	loff_t isize;
 	int error = 0;
 
@@ -3037,8 +3038,10 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
 			n = splice_zeropage_into_pipe(pipe, *ppos, part);
 		}
 
-		if (!n)
+		if (n <= 0) {
+			error = n;
 			break;
+		}
 		len -= n;
 		total_spliced += n;
 		*ppos += n;
-- 
2.50.1


