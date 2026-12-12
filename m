Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4CF52606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VvuiWNjW
Received: by kanga.kvack.org (Postfix)
	id 2A0016B05B5; Fri, 11 Dec 2026 20:11:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 208B56B05B6; Fri, 11 Dec 2026 20:11:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 07C326B05B7; Fri, 11 Dec 2026 20:11:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 713596B05B5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:11:48 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B8F61C0BB1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:47 +0000 (UTC)
X-FDA: 85533553854.06.165DF27
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by imf26.hostedemail.com (Postfix) with ESMTP id 0E1FE140006
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:45 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=VvuiWNjW;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of 3UZ8cawsKCGINAMANGULATIGOOGLE.COMLINUX-MMKVACK.ORG@flex--namangulati.bounces.google.com designates 209.85.219.72 as permitted sender) smtp.mailfrom=3UZ8cawsKCGINAMANGULATIGOOGLE.COMLINUX-MMKVACK.ORG@flex--namangulati.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797037906;
	b=AbkgN7GIL3RhcsD/52+xUTTSMBxXRsfrQv6pnP51K8rK8qIgVcgiDlp/DQ14eYQJ2rI42F
	6t8QSCvXHGBG2E7Prt2epTbafSNUeLXnQrmLI5q0aBQOSy7XNWQPTm0pp7nNDgroUwyJi1
	3KVHMkUZMbnzvTIUzwYLy1hTH0hx88w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797037906;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uRLT5b1AbpFkzB/HNIHo4XqMruSGPyMzyeTCSli6mPE=;
	b=yMfZcdyi5uNesNx8b0L7TqapHJ5gYQJ5ffdFredBRxFrpL93957sS5jTVtXRXfcO2o2kCC
	e7k+x5/gOPfbwtWKVCJtU1aSrtcA/nQ+l2iljnUhcL7TE05PX4XgfTltqFT+z1GzYPzMiI
	xuvR58xU6TUETMb3ddDZMafwrnUO+Qo=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=VvuiWNjW;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of 3UZ8cawsKCGINAMANGULATIGOOGLE.COMLINUX-MMKVACK.ORG@flex--namangulati.bounces.google.com designates 209.85.219.72 as permitted sender) smtp.mailfrom=3UZ8cawsKCGINAMANGULATIGOOGLE.COMLINUX-MMKVACK.ORG@flex--namangulati.bounces.google.com
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923d6121736so32445406d6.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037905; x=1797642705; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRLT5b1AbpFkzB/HNIHo4XqMruSGPyMzyeTCSli6mPE=;
        b=VvuiWNjW6Ne5r/WdzfffeO/Xd4w+eGYhhKLlHd6wsFSesaqr6AJcFp2ucqT1Ek8jHG
         PiGQUJ20oMW2WtVDzKUPyI6TKFZ0B78I0hM0H9t+4k7ZxwVXnexVhnxKpx+Hifvt5jlV
         ZeWHLbmSPqYSsfykw69QmNrEz0jsPHLZPlzIkGSXA2EoQgLiADeuyznkXosFroPc5TBC
         pQZgVeraLZI/0gvIeFMA1/fdetBuedcZFE64XbwfsTMmcxLfXbJKY0uA+3hat5STj8Xf
         lekTNom9wOlsMpAh7NekmHtS6kuq1+CQG6Ig31TPvX/A8z1xcD2bgyKj054OOf/hs6Hk
         RE/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037905; x=1797642705;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uRLT5b1AbpFkzB/HNIHo4XqMruSGPyMzyeTCSli6mPE=;
        b=fxj5v42gWomfOZQzRs/lIC1+QmzRT3FLSZV2yiwEInrhcpoxGkWPNACQXHcKC7TraU
         1mBnz/USIKfcAO9sZcnss1Gzsg4jO0nh2+tqbPQR1mFPynqLfwtyQSQVptHQ+fxHM/w6
         MGQpKQnoHx9pHM7hlhWQfOgcK5imkQM6aOyYo7SfVAXuYhJzpska4YSgzkTghAGYAfJb
         mByGWXjtBL9/zQNlB0e8eVd6iXu37ET/9ya7Mpn8qAuNwYq/LbmCuHdTz0kdk+xcToMp
         zy47RqZXNyv60MyytlfdQFAHsr4aCzVTL2hm/+C1VFVuDbgidYOYKNr8+cQ27qoRSu3T
         1QaA==
X-Gm-Message-State: AB4q+uFDsD0p0tXOCsEKXtRDtiyFudT2JrQoBAbfZUpa6vevrdtWg//l
	5gPWulfrUTGZh8SGvOw0lhmop9bLRoDy2dtTxRZg6aFY5uNGZT1q+QtkdXGkmDq2a3rHyEpbEE5
	M9JYC6J85kyVpNAbomH1nj5CkQw==
X-Received: from qvbg14-n1.prod.google.com ([2002:a05:6214:83ce:10b0:91f:8f6:9128])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:20c1:b0:921:7e96:51a9 with SMTP id 6a1803df08f44-923f5ebab28mr6883866d6.52.1797037905043;
 Fri, 11 Dec 2026 17:11:45 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:06 +0000
In-Reply-To: <20261212010810.3436586-1-namangulati@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212010810.3436586-1-namangulati@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212010810.3436586-5-namangulati@google.com>
Subject: [RFC net-next 4/8] mm: add split_page_compound()
From: Naman Gulati <namangulati@google.com>
To: netdev@vger.kernel.org
Cc: linux-mm@kvack.org, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Mina Almasry <almasrymina@google.com>, Willem de Bruijn <willemb@google.com>, 
	Luigi Rizzo <lrizzo@google.com>, Naman Gulati <namangulati@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: et9jrgs6z8yb11kh675sce65x9e3e41c
X-Rspamd-Queue-Id: 0E1FE140006
X-HE-Tag: 1797037905-511040
X-HE-Meta: U2FsdGVkX1/pXnRBd33uO0A7ABcAfzlE9zaNzTRVFBlawo1rUQlVz4Iucm2E2/2iTE1BHA+nPILUrfiF7maTS0Z80Kz5rRvR0sM7jyCduwDyKWXcdCUfjkDLWMBMOppt8K70ZWUEQ3hZPL3O0nlfZhoko3zTr8MMLXbJVtbMfOTnGfrsq5/93I1qTsESR2BFukh8FTAtRHQVzKiQ4yL/4anYeTsC4Rmckxyidutq8odLGkif0L7TE/jXn6+cUwX+fLl9cda3XTL52KTCyNMfg60ZQ1OwIlKRxDsT0ruvuKjfmXrQIxw+k9HSQ6arlFStVe/akz7Z2ZTvYprwfUqWZcvwYtusPn6BuwHKDeEUblSgg3ELQ4MTj00j5MldmmlREC/Et5uPYJQ90Tz/15YIS7i7k4h+P1s8jB0BmN63Gr55MqGiwHM3Ggc9zlvYGMxVtTcVD0MhHVshW+KB/wgZmzn6yAFn6w5pS9Rv//ktJPpJfPb/bEXaXbp9mdsKRaJPjuiAdfeLIJEIEz72+gUE7TT9R59TQe+dcwmHVfl+HtfTqVQHUw2tazEwRRkhJZeDWtEPW5vK3xXD/xk3k2+4gQOnK68px8ssHOSOrRSMn/NcTwVILosayUowDbQjCusRxdGTCjToeIvmsSoCNaYwg9wi5sSH11Ha6o2QG3P4PCnZJ0OuVL57LtyPqAQAi7fKVAdhcvksH0FQT/uPWDqnPTAIuhAhf+E4o/ZH99UNQedYUoHbHxmaYSeE+FRkRlrUsvC1kE6ee7wYO2o17lTx+Ms5qIQP6OWL8yIeAwESRCNJ0LsiSRGYPzaFD6g4Fj9JPuP5tKWR09KF1R/ylPpajxvCXXlStYasF+8pGTKkzY1TA8NGHNKbLQ4Jm01n9RAELIaIY+Z9wwC1/Q0Qm23EtD5ivJL1VMe1Zsjq3GkxAY7Sm9qnjn6X+PP7LXJAbmPHDm46JUPWga6RQx3o9oL
 kJEvcwmA
 eTNpd3HlFeLvpN9wwL9vDGtspQq9qnCcc7YMYdSCGq/CyE0b6jqut6vF6CUlS/HMInsqnzm7F47FxFYb67+KJ23X5Fpko6S9teiz+pRvrkpADXHDsFfyEG5iOmtFk9EBBvNrPGbcEz/mXQb3zoWHP0b5NIdAH4wiydDmfl+s/5DcxzLyIsAXLq4bUpprFFT60WZJ3xgY1MWZxXuctFMArGIfcoA0JIkiOi7WW2K09oWhOJ7UqSwuYHXteVZX5cBGw59WKHOvEhLRYZ3saINwtB5vjT6+MJaqeelF3oVD8LQiij5aC5RsEHghlc/nbWXOBStUkBmUa8tJ21mUiBZRF8Q1N8Qe4avjgcVEh9j0jyhxrDKIQD7JWgmEnDX+Y5C+WwN25vlWpnzwL6AG+U0+llfAtilC5F4UdlxavCW00mCgw7nX+bjTF4SecYH10JvQyjKjbCHa+yJz7Uj93j1dq3ChZYX7L+Q0PRS2LV0VFHi1/z6/6q++YSkwyFbdKnia1A9MUBA6vsis1zn7OBvCWvHRD29sZQa0BMLqgSYIiPQS1OzRZPVg6Lu6lDyzhRqQRNpiS4xa8hWFKtD1N7rjgwurJx5HMTLYZBhtXoII1K23HoET9SWTNOh0uK8K/LGpr3jAE80Bj4GQD/3lLebJtf/mrih/C3xLtvW1k/Vp3bJRFPJZqDZE3yD7NcEgYIri6lW86j8QWd11o0/NHOrfNtpyq+W0rMOsDTk0URi9HOhJXXSBbuyDXdd09QZzWX5jY61whIeExJ/VRZS3aoi2fS/W1oclL16//0CyskQxjAJkT5jqDtCfoxhdob8eFRG6lAD6ssItdOMf+3QEDvSoZpMv+lLUwmJ3Eb8sy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Luigi Rizzo <lrizzo@google.com>

split_page() turns a non-compound high-order page into independent
order-0 pages. There is no counterpart that splits such a page into
smaller compound pages, which a caller needs when it allocates one large,
naturally aligned block and hands it out in pieces that get_page(),
put_page() and friends must treat as independent compound pages.

Add split_page_compound(), which splits an order-@old_order page into
1 << (@old_order - @new_order) compound pages of order @new_order, or
into order-0 pages when @new_order is 0. All pieces are returned frozen,
with a zero refcount, so that the caller can keep them in a pool and
publish each piece with page_ref_unfreeze() when it hands it out.
Memcg-charged pages are rejected, and a page that someone else holds a
reference to fails with -EBUSY.

The page_pool memory provider added later in this series uses it to cut
a 2 MiB block, which is DMA-mapped once, into compound pages of the
order that a page pool asks for.

Signed-off-by: Luigi Rizzo <lrizzo@google.com>
Signed-off-by: Naman Gulati <namangulati@google.com>
---
 include/linux/mm.h |  2 ++
 mm/page_alloc.c    | 71 ++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 73 insertions(+)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 040cff64381bf..eef6543c03810 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -2129,6 +2129,8 @@ static inline struct folio *virt_to_folio(const void *x)
 void __folio_put(struct folio *folio);
 
 void split_page(struct page *page, unsigned int order);
+int split_page_compound(struct page *page, unsigned int old_order,
+			unsigned int new_order);
 void folio_copy(struct folio *dst, struct folio *src);
 int folio_mc_copy(struct folio *dst, struct folio *src);
 
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913c..c7cc8501d604e 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -3138,6 +3138,77 @@ void split_page(struct page *page, unsigned int order)
 }
 EXPORT_SYMBOL_GPL(split_page);
 
+/**
+ * split_page_compound() - split a page into compound pages of a lower order
+ * @page: the page to split
+ * @old_order: the current order of @page
+ * @new_order: the order of the resulting pages
+ *
+ * Unlike split_page(), which produces order-0 pages, this produces
+ * 1 << (@old_order - @new_order) compound pages, each with its own head.
+ * @page must not be compound, and the caller must hold the only reference to
+ * it: the block is frozen while the new heads are built.
+ *
+ * All pieces (including @page at index 0) are returned frozen, with a zero
+ * refcount. Publish each piece with page_ref_unfreeze(piece, 1) before
+ * handing it out: its release store orders the compound layout built here
+ * against anyone who then observes the refcount. A relaxed set_page_count()
+ * would not, and on a weakly ordered machine a PFN walker could see a live
+ * refcount on a head whose layout is not visible yet.
+ *
+ * Memcg-charged pages are rejected: the accounting helpers assume a split
+ * produces order-0 pages and would mis-attribute the new compound heads.
+ *
+ * Return: 0 on success, -EINVAL if @page cannot be split or if @new_order is
+ * larger than @old_order, -EBUSY if anyone but the caller holds a reference
+ * to it.
+ */
+int split_page_compound(struct page *page, unsigned int old_order,
+			unsigned int new_order)
+{
+	unsigned int i, step = 1U << new_order, nr = 1U << old_order;
+
+	if (WARN_ON_ONCE(PageCompound(page) || !page_count(page)))
+		return -EINVAL;
+
+	if (WARN_ON_ONCE(new_order > old_order))
+		return -EINVAL;
+
+	if (WARN_ON_ONCE(folio_memcg_charged(page_folio(page))))
+		return -EINVAL;
+
+	/*
+	 * Shape the new compound pages while the block is frozen, which is
+	 * the order __alloc_pages_noprof() itself uses: prep_new_page()
+	 * builds the page with a zero refcount and the set_page_refcounted()
+	 * that follows is what makes it visible.
+	 *
+	 * Freezing stops a speculative PFN walker from resolving a compound
+	 * page that is only half built: get_page_unless_zero() fails for as
+	 * long as the layout below is being written.
+	 *
+	 * A failed freeze means that someone, in practice only the hwpoison
+	 * code, holds a speculative reference. That is not a bug, so return
+	 * -EBUSY without a warning and let the caller fall back.
+	 */
+	if (!page_ref_freeze(page, 1))
+		return -EBUSY;
+
+	if (new_order < old_order) {
+		split_page_owner(page, old_order, new_order);
+		pgalloc_tag_split(page_folio(page), old_order, new_order);
+	}
+
+	/* Subpages of a non-compound block are already order-0 pages. */
+	if (!new_order)
+		return 0;
+
+	for (i = 0; i < nr; i += step)
+		prep_compound_page(page + i, new_order);
+
+	return 0;
+}
+
 int __isolate_free_page(struct page *page, unsigned int order)
 {
 	struct zone *zone = page_zone(page);
-- 
2.56.1.987.g2ec0ab4260-goog


