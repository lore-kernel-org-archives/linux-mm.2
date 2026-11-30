Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57052606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tSPV/aH9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pQmpPX2R;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=XN6xkbZi;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UVeWeHhL
Received: by kanga.kvack.org (Postfix)
	id 0777A6B05B1; Mon, 30 Nov 2026 08:06:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 028866B05B3; Mon, 30 Nov 2026 08:06:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D9E276B05B4; Mon, 30 Nov 2026 08:06:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D73CE6B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:06:35 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 50A301A04B7
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:06:35 +0000 (UTC)
X-FDA: 85491809550.15.B8EFB40
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf29.hostedemail.com (Postfix) with ESMTP id 2698B120005
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:06:32 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="tSPV/aH9";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=pQmpPX2R;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=XN6xkbZi;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=UVeWeHhL;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf29.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=pfalcato@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796043993;
	b=AEEDXYD76+z91Uvne7WaF/tkLnnxS6kh6Haql7VNkQlx1tbELkx9PdvtTr6kaUPeM8WnYX
	h8L3rNKxE+vtc3u5iLIKmOuj8bYQ6Qt1Q9d9ocUhX26Gi0mhqnbLdRbEs9vbx1wyKjpHK9
	IwMxcYINmjCZYdTJHIPL1fd0hwOLwMM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796043993;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X/Z+8RVCqjI/xs45fTcdb1Tgc3GadEEw++ixASrS/+M=;
	b=bStVV0koVhwHSKWOTmcBch1JNU2FlXbOrgbNvJGFKFN4wASNNEEhxUuNwQBMsC6gAhT59G
	JJtKniZZjPMfM2KxqowrDvgLhXOmHpA9L7pHZ3E8nEks7sCDMySxTJqI+SMLEscLVRPVOa
	FdwxzlXCFlDb7I4iIE1chXeWa391QuA=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="tSPV/aH9";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=pQmpPX2R;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=XN6xkbZi;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=UVeWeHhL;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf29.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=pfalcato@suse.de
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id DC2D222838;
	Mon, 30 Nov 2026 13:06:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796043992; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=X/Z+8RVCqjI/xs45fTcdb1Tgc3GadEEw++ixASrS/+M=;
	b=tSPV/aH9pYic3Ps33uedKg2MjGfywOpw8cyKq25wCBv9nGxhic6fvoMM78Qf98qTOMDF3J
	RpC0UN9TmtGLLS9Jh3Co1VrqinCpSVqluU5V/h27NLWEyBCV9Nn4qMC8exg2pry/w3YwGz
	WSSVG+bnCcD5744kwFHKyuFH7H2Ylys=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796043992;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=X/Z+8RVCqjI/xs45fTcdb1Tgc3GadEEw++ixASrS/+M=;
	b=pQmpPX2RB6RiVyAnwsQOuSXfHqLPgg5RZFSDond37GQ7Rvvzspx24WNWzqUxYXxrN+A6QJ
	p8096OzVLIHSynDA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796043991; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=X/Z+8RVCqjI/xs45fTcdb1Tgc3GadEEw++ixASrS/+M=;
	b=XN6xkbZihwm98lpDim3kxf5WkUMDVwY8kJEloMIrtdThSCRd82KA59Q2ZsTF65Kt+auYYd
	A6POYoEgRsLk4dmQ3wN8cJsbF5cZtiZaNRdpweLE2KLTqoXjIXhIJR7lgudYLJ60ikxcA4
	erNYnHrt/3GWcI/3ud1OXWc1zbC4394=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796043991;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=X/Z+8RVCqjI/xs45fTcdb1Tgc3GadEEw++ixASrS/+M=;
	b=UVeWeHhL18mbqHsT2/ID9Pq2abx6vnAYCIEXLGdhUP2JHCjymr9m4rqGflAyxJkodZHLXP
	RlKDRWmQp1V+yDBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 523BC13326;
	Mon, 30 Nov 2026 13:06:31 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lXDhCNZ0DWvROgAAD6G6ig:T3
	(envelope-from <pfalcato@suse.de>); Mon, 30 Nov 2026 13:06:31 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: stable@vger.kernel.org
Cc: Pedro Falcato <pfalcato@suse.de>,
	linux-mm@kvack.org,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: [PATCH 6.18.y 2/5] mm: limit pagecache folio refcount when splicing into pipes
Date: Mon, 30 Nov 2026 13:06:25 +0000
Message-ID: <20261130130628.389952-3-pfalcato@suse.de>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130130628.389952-1-pfalcato@suse.de>
References: <20261130130628.389952-1-pfalcato@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Level: 
X-Spam-Score: -15.80
X-Rspam-User:
X-Stat-Signature: b35xxy5is6dtn7djftr8p5fk7wk6x5o5
X-Rspamd-Queue-Id: 2698B120005
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796043992-635939
X-HE-Meta: U2FsdGVkX1+MMRqK4OjtfxRcgw/j4CS0o9gV4i4RR2NakqwfQvlEBYyMO5dnTR5i8aa+CVi95JepOnhr/YlGR+Lv2ULMRzr+teEhjCdxyCioF0YSON/7p7cRwBFVMvCJRTvZvjisH25I/vgrP0uSPXhtckSA3xY4AdQD+MQe6KTgCJ10wp3az1SjGpV3bF4zmvKWn2kfqIjQLr98pHYudWXDKDM+aR2DXbjRU+cTOUikRj3XvN0dJ7MS73hCDLLJ+WvFY68Z8C4Jh1//VFdw7TwKdgODDlZuk0MDWDET6cYS0nYdXm5WKMpWF3ThUCpViZ+dX+yJeU8JrCj2VC3J2h6Ht4G9u6TIhOj5LWOB/477smv59qViUT8Mt+rklIls0FakkRi3H0O7ryt8DWc7ZfcY7D2wx0z3x7npQ5u8UbpXHAx6Z6tkyE9oJrseQ2DbY5KcK8hc8k6zBXJIDXQBx/ATDFe4rEP7GCNTUp/3wjgfIULfMvMRLqfWBLQtHF9tXWcnoEEy9zh9LwvFURDu3Nc2nntZPM/3foBo/sL0yCNUOJKfgf7RaCjCw14LshEZSih4LfrTcLj/b9Z5MNr5FM4V4C526rTymcwgF77MAdPLjGp6yyS26hXppTc5gn+Fc5KDCekWQyID++KArfg8aIn2IuNjXclR9EBfmgThf7CBTcXAXSZhuovZXFfrcWYD4o9NEynZc2I2FixkZD7aqOq8j9Pi/9WWhzZcB5E5KCTAWE2kDk8S4cJHsxjctjShxHuK3UF6WOZzw3Y4AYJOuieqqBROohDXamzjANXala3NwSeu4ZpjdWileoFhKW67f2obt6/X5tomY3MWxUjQ3r0Q1+tkiK487HIpL4yIMz0vJz/FoAATHbjxEUsvWwsRV1TGbhoaxTBFMR2aDAT6CK1IJtb3zP9fzXcPrgpe8Q9GtKc3Di0S0J7gVYdWeed3FSYsA96fMS6i3wkQe6g
 xbncxwYN
 tiMwiawZoK1qHdF+dXAg+e6JEk7E08FyKztMqkBVPh8S/bCkVWeb3dSRw4DlhB2FiS/EuDlO8bx1TV80L4YmRZ/15YBy+w7RxzKiWZr4sCYvQVjf9u2ZRBjoPGlLyKVRFtS+CasMP0wRd3UpNljzTOeQ/lNrqVSFsoJ1fHeSqFeTyzatmcHAaPAyzOYYZDD/lBpZYIkWlYff0cYxa/JZqcaEjoboa6DoVc7nWQ5HSUDvReBlB9n4V/e0/f2CgPc7HmC6q2NQer2T6OsusxQE7xwammooVrGLvsfyz6pwoD4ZR8213KBvEzLZEqiCkR04sWv1OVogpLRkVtO9XnY0olnrNnA1lV3NE5ecag9Bkokex9btqDGdTWPCMiqdyuYKSx/dPs//r2WBPt34sbw3bQvEnuRYrASuQuRSFqapWjRzmd84tdjbkWIpD1i/RjVUy+axyCiSbzQl9kZiRS6GDAWbnWqjUKzBPFpyCTUZbhzJl+zW7ynOk3fDf1kzu5NpTUrD8R8AM/Bw8UBklEiq5wL3gD29xHBmHq6i9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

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
(cherry picked from commit c6c9a4c1c9a1669693330205cb9d86fafd3cf235)
Signed-off-by: Pedro Falcato <pfalcato@suse.de>
---
 fs/fuse/dev.c      |  4 +++-
 include/linux/mm.h | 49 ++++++++++++++++++++++++++++++++++++++--------
 mm/filemap.c       | 26 ++++++++++++++----------
 mm/internal.h      |  4 ++--
 mm/shmem.c         |  7 +++++--
 5 files changed, 67 insertions(+), 23 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index 0f9ef3ca9824..e3ff9a1e9ba4 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -1103,7 +1103,9 @@ static int fuse_ref_folio(struct fuse_copy_state *cs, struct folio *folio,
 	if (cs->nr_segs >= cs->pipe->max_usage)
 		return -EIO;
 
-	folio_get(folio);
+	if (!folio_get_checked(folio))
+		return -EFAULT;
+
 	err = unlock_request(cs->req);
 	if (err) {
 		folio_put(folio);
diff --git a/include/linux/mm.h b/include/linux/mm.h
index c81d7df84bef..7b373294359b 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1481,8 +1481,9 @@ bool folio_ref_count_over_limit_slowpath(const struct folio *folio,
 		unsigned int ref_count);
 
 /**
- * folio_ref_count_over_limit - Check whether to refuse more folio references.
+ * __folio_ref_count_over_limit - Check whether to refuse more folio references.
  * @folio: The folio.
+ * @ref_count: The sampled folio reference count.
  *
  * Check before adding page table mappings or other significant refcount users
  * to pagecache folios (!hugetlb), either before acquiring references or
@@ -1496,15 +1497,27 @@ bool folio_ref_count_over_limit_slowpath(const struct folio *folio,
  *
  * Return: True if the caller should refuse the operation, false otherwise.
  */
-static inline bool folio_ref_count_over_limit(const struct folio *folio)
+static inline bool __folio_ref_count_over_limit(const struct folio *folio,
+		unsigned int ref_count)
 {
-	const unsigned int ref_count = folio_ref_count(folio);
-
 	if (likely(ref_count < FOLIO_REF_COUNT_LIMIT))
 		return false;
 	return folio_ref_count_over_limit_slowpath(folio, ref_count);
 }
 
+/**
+ * folio_ref_count_over_limit - Check whether to refuse more folio references.
+ * @folio: The folio.
+ *
+ * See __folio_ref_count_over_limit().
+ *
+ * Return: True if the caller should refuse the operation, false otherwise.
+ */
+static inline bool folio_ref_count_over_limit(const struct folio *folio)
+{
+	return __folio_ref_count_over_limit(folio, folio_ref_count(folio));
+}
+
 /**
  * folio_get - Increment the reference count on a folio.
  * @folio: The folio.
@@ -1529,15 +1542,35 @@ static inline void get_page(struct page *page)
 	folio_get(folio);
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
index d0392be2691e..a6df00536342 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -2965,10 +2965,11 @@ generic_file_read_iter(struct kiocb *iocb, struct iov_iter *iter)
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
@@ -2981,13 +2982,15 @@ size_t splice_folio_into_pipe(struct pipe_inode_info *pipe,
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
@@ -3012,9 +3015,10 @@ size_t splice_folio_into_pipe(struct pipe_inode_info *pipe,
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
@@ -3072,7 +3076,7 @@ ssize_t filemap_splice_read(struct file *in, loff_t *ppos,
 
 		for (i = 0; i < folio_batch_count(&fbatch); i++) {
 			struct folio *folio = fbatch.folios[i];
-			size_t n;
+			ssize_t n;
 
 			if (folio_pos(folio) >= end_offset)
 				goto out;
@@ -3088,13 +3092,15 @@ ssize_t filemap_splice_read(struct file *in, loff_t *ppos,
 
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
-			if (pipe_is_full(pipe))
+			if (pipe_is_full(pipe) || *ppos < folio_next_pos(folio))
 				goto out;
 		}
 
diff --git a/mm/internal.h b/mm/internal.h
index 4a27dac7a42a..e2306decc8a1 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1388,8 +1388,8 @@ struct migration_target_control {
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
index 82216c44f67d..f0b892c59918 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -3608,7 +3608,8 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
 	struct inode *inode = file_inode(in);
 	struct address_space *mapping = inode->i_mapping;
 	struct folio *folio = NULL;
-	size_t total_spliced = 0, used, npages, n, part;
+	size_t total_spliced = 0, used, npages, part;
+	ssize_t n;
 	loff_t isize;
 	int error = 0;
 
@@ -3694,8 +3695,10 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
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
2.56.0


