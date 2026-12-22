Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB580606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aAqV/6zF
Received: by kanga.kvack.org (Postfix)
	id 4BCF96B05D9; Mon, 21 Dec 2026 22:18:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 46D426B05DA; Mon, 21 Dec 2026 22:18:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 35C466B05DB; Mon, 21 Dec 2026 22:18:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F0DB16B05D9
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:10 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2A46A1C54B1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:10 +0000 (UTC)
X-FDA: 85570160340.01.DE48CC1
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf04.hostedemail.com (Postfix) with ESMTP id 97B7140008
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:08 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="aAqV/6zF";
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf04.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909488;
	b=mmKKdPpqMFlZxBKE8TUbV+LMFJkK2gF9JFFwNxam96+gA8dZEHfCAlcvWKH6Xg4HjhhWaX
	KrFfT9AJabSeGmYug0pd61n5yXqvMGiEWD+JiQjXvzEgqxnZm8OOfk6pqMY6tO5eK/iYiz
	DiWjWQDzryeh75qw9j0+PgYnLRd/+fY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909488;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7jSf2iSJ0UeDgkAFH/uliITWKqs+c1PoybPz5+Ps4I4=;
	b=eS4UCIWQbRpH32XMIUNL59jtQfXrzoLOclFaL73wk80Inz5OWwX7N2dR6pmyMOz5DBEI0Z
	l7sPkvA9zDLjfFk/ZpSk9P0NO8MPPn9dDmd31b7bqvgsEhhUGQC9S/uzp9poq/oHjV2f/2
	c9q0R51USiDk7n0gw+N0RDm/wyOykpc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="aAqV/6zF";
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf04.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=7jSf2iSJ0UeDgkAFH/uliITWKqs+c1PoybPz5+Ps4I4=; b=aAqV/6zFVzItz9C3x4IR6rtZpr
	1OB/p3qLT2Id8RHc/bmtNC98zjqmv5dohoeErDQqnnE93ElOQvAjJ9vCdp/fT6LVlD2a0yjVjzYPs
	8OUCvQ1SMuS1UiDIHgM4ahCcmQfjy3wbrUitHrzKhhi1LkwQJl931Opip6SDuNihn7LYF+fYNup8B
	3uoDcRp7iCs/7q1iDHR894rdjQiOfvysKXf9/cSDEnP2l9VEQz8oTP7C6HXFCHQ/yr4ToBJHwa1tN
	NOCmGjs8UvPHgYTDeyhpSxMwlXNsyS2V37cS3ASwDpXxo9N/ohyK8CB5/YbTIA0eZ2IZjQIh2eEu1
	nudlx4rQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqO7-00000009Yii-22bj;
	Tue, 22 Dec 2026 03:18:07 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 34/45] maple_tree: fix root rereads and min bounds in reverse setup
Date: Mon, 21 Dec 2026 22:16:26 -0500
Message-ID: <20261222031645.121343-35-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 3kyrk7fdun5zp7gttn9y9bk1668myo4m
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 97B7140008
X-HE-Tag: 1797909488-173544
X-HE-Meta: U2FsdGVkX18UPLwvMAIsAhVnuVY2WjWEs8gw62JL1fryYjBuPSDZP83PxJ5i/COZ9ys9FQYdon/KorEdkL7i5cP7g0t0clrK/zNValjGdRV9Aj4diopD8UssHbR9gZNTHX7PxaF3ZtkGs6/V2h52L/IIx09wftfmSC6IY9ph7RQ0WCseVcEsHoSjZBN/yMZ1997X3eFx39rNlh9ke9DaGs9M/AVbhro08By2qZWcdUFsM4l1BDnB4eHJ/XrqCYa1ApxtVcUqkPeqJRS6OhRIrrZkPIHeyORbUqdySwEK9ydRVwZ6DzHg9rK4MB1gAzZ/2n26dD4wKm1IKhMcbqoU7BdjzuAl1VnsNgPt6cc3Sk7HEj9eZkNtGaWaKOvtFMDinoWr9zFffhFhWcDUKx2DIddIYyRFKu1dbOZKi0PjEnj46bAZO8ixDvW4R/ZjyGghUgjo/oe2qlOPer7dvaS0sXBvQkauJ8J57DOb5a8cuZhqX/uJVtzQOPzdCP//rb+rK5g0QEGYugprWmjybrErW3GBObEDDsEBoEHW737E3iWdjFYghU7fBuhfp06SbLj/tsF2Wam/YbZ1C3bcTbCW2ReIfPnqf+6osz4nDwNBLNYeK93AeAkpt5BreTRAdov7YhAsLwInQG0DZwepM9hbrcULKO9jYJ4iYSaC6COSq5kzHYepxC3k3CRyHqnJnlNMZwpH7D9TwKYzqQe+GQDR5+CuQ0Y5H2lnw0z638bomjTRWg5C2J+LQHLkLgvUyRtsvd/e3xyqp/bPFQ8esR86bK4YRY0SdFL9hxJ7sYRCXEAUImhQGkCBrS5pj4mSA6soD/oXOcedoXY7hCStPcCu9/1HDDNj3fvRYEWo3nFH4qP7fMKJTdL9uWjU0ft4pgVPh5DG1Q9y7i7ekRdwuG5jbpNFHoBKzfJKdMZsfgFYwfgKluyeeL2TLS8RPn/xsbuGqNBSTgVKnc6mjHjdvN+
 wV0zvRJ1
 QFETd0K0OJhag7V33Bf+eBkdKu3xocAgVjjQO+o8ecr0mcJHciPhLY1xEhTGmGiGT6M4VItM2TRK2FijBSFmnFx8wqoYhMxnlkMZF9pxJSrwX0uOC5bfaJ4df2NI4vbmvUzuHI/5VJmRXQ2jme58YPATeE1P8B4NIiNdgUaADhD+f1LK42SIB0YPFaNPHMSNipGT6wTmRvv634WSYWamqeM0r8HeFOh8mqSLlquf56WLvVNRcIq/6yQnQkDlRJrT1GJOTPoqjCPWsT9l9ZrPse2B4ESAXSDUFkAxqhtuMdepSFnm4LM6N0JOo7czhL7YwMKKTs97OI+f5DH7t9k6IvmFEKI1z+s2a9ReuACcvVQNkDYAggHLPy3WwoS5bXpdeLqG+gJrvX0hk948xT2yQSVXtLG+Zm70n21NnJspnUHKo3ZFgO+E0UYeWKLeO0gXJd8f9UMmg1Tr0/KsclQawx5V+OeF2pJBk38HPWr17Moz2SYsjhTyQkcMO6ZwRFmQw4wt+jNp4dLrcjQUkDWUQBdqlBbJNzCnu7V3wLQbNFATs97V1tCckYAuwbXTQVp53HyMw/JMFKUQ7temT4WegeHVYxO82Sw5BFbrkFM3Jec/xBgk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When mas_walk() walks above a scalar root entry (0) or sees an empty tree
(in mas_find_rev_setup()), reverse setup re-reads mas_root(mas) after the
walk while ignoring @min > 0.  Under RCU, a concurrent writer expanding the
tree from empty or a scalar root into a node between mas_walk() and the
second read makes mas_root() return an encoded maple_enode pointer as the
entry, and leaves an empty tree marked ma_root in mas_find_rev_setup().

Add mas_rev_root_ptr() to underflow immediately when @min > 0, and
otherwise walk index 0 from ma_start instead of rereading the root
pointer directly.  Keep ma_none on empty trees when !mas->index.

Fixes: 39193685d585 ("maple_tree: try harder to keep active node with mas_prev()")
Fixes: 9a40d45c1f2c ("maple_tree: remove mas_searchable()")
Reported-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
Closes: https://lore.kernel.org/20261212150825.178168-1-malhyuk97@gmail.com
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 42 +++++++++++++++++++++++++++---------------
 1 file changed, 27 insertions(+), 15 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index a2b30201ea877..965089267babf 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -5323,6 +5323,22 @@ void *mt_next(struct maple_tree *mt, unsigned long index, unsigned long max)
 }
 EXPORT_SYMBOL_GPL(mt_next);
 
+static inline void mas_rev_root_ptr(struct ma_state *mas, unsigned long min,
+				    void **entry)
+{
+	if (min) {
+		mas->status = ma_underflow;
+		*entry = NULL;
+		return;
+	}
+
+	mas->index = mas->last = 0;
+	mas->status = ma_start;
+	*entry = mas_walk(mas);
+	if (!*entry && mas_is_active(mas))
+		mas->status = ma_underflow;
+}
+
 static bool mas_prev_setup(struct ma_state *mas, unsigned long min, void **entry)
 {
 	if (unlikely(mas->index <= min)) {
@@ -5365,19 +5381,13 @@ static bool mas_prev_setup(struct ma_state *mas, unsigned long min, void **entry
 			mas->status = ma_none;
 			return true;
 		}
-		mas->index = mas->last = 0;
-		*entry = mas_root(mas);
+		mas_rev_root_ptr(mas, min, entry);
 		return true;
 	}
 
 	if (mas_is_none(mas)) {
-		if (mas->index) {
-			/* Walked to out-of-range pointer? */
-			mas->index = mas->last = 0;
-			mas->status = ma_root;
-			*entry = mas_root(mas);
-			return true;
-		}
+		if (mas->index)
+			mas_rev_root_ptr(mas, min, entry);
 		return true;
 	}
 
@@ -5684,13 +5694,15 @@ static bool mas_find_rev_setup(struct ma_state *mas, unsigned long min,
 
 	if (unlikely(mas_is_none(mas))) {
 		/*
-		 * Walked to the location, and there was nothing so the previous
-		 * location is 0.
+		 * Walked past the scalar root entry: return it if 0 >= @min,
+		 * otherwise underflow or stay ma_none if the tree is empty.
 		 */
-		mas->last = mas->index = 0;
-		mas->status = ma_root;
-		*entry = mas_root(mas);
-		return true;
+		if (mas->index) {
+			mas_rev_root_ptr(mas, min, entry);
+			return true;
+		}
+
+		goto none;
 	}
 
 active:
-- 
2.47.3


