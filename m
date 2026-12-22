Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E295A606A69D
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ioxiMsCs
Received: by kanga.kvack.org (Postfix)
	id 30C9F6B05C0; Mon, 21 Dec 2026 22:17:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2BDE46B05C1; Mon, 21 Dec 2026 22:17:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1853A6B05C2; Mon, 21 Dec 2026 22:17:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E53AC6B05C0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:27 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 67B08C0152
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:27 +0000 (UTC)
X-FDA: 85570158534.29.0848669
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf13.hostedemail.com (Postfix) with ESMTP id D4C7020004
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:25 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=ioxiMsCs;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf13.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909445;
	b=IorSjf2iovv64XKqTKIOhv+t0gm8YjRNYBSKNbSTY1DjG0UXZ6dOJ/USxXPTyo50Q4Jevy
	bnAIJ+6KaWRY/iVUP8oRdSU4jN4YNHRmr8VTo40TTBoYK7aukbCzdVHdKvoz0sT/d/Gp98
	8WyEaAzh8JcPmIQwlwiW9BLkGu5zo10=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909445;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NJ4U3OmSFGmqleZTOS5LXT5uVmizwZRNUEqLBqkKu/4=;
	b=Spn5skXBJ1H2YVl/klSvboSi/68kIk/LP3EEVnWO7I7OfeJXJWJM9xp2ONEHAUTgjRXUde
	H78Yf6sORWitRW8qpWAXm0XxcIwvHNT8MVm3EXS1XG9gcHytS2i7kuZinKCzraRaFgDmoH
	YNgiz3Lamax7UQP7phTdJwzFc2Hr3ek=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=ioxiMsCs;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf13.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=NJ4U3OmSFGmqleZTOS5LXT5uVmizwZRNUEqLBqkKu/4=; b=ioxiMsCs9HBRkdEi6M+ttVrLr/
	fJjGX0Qz/8voZNM74xtJsIzV99B4Ha3Dg9D3Wmoh0p0oTDueQNqMC753Ywf8VAu3q7SEWkYoczJd/
	bOjf4lPbLPMBF4kV6o3uDM5xhyoWPUArFVUKW8qjMJan/1Kf0VgF1kP9q9m9J5BdKErsI0Qr4y0ag
	A5DUzcKTBhrCu7lkNQ0MsYMOfQhp7lgdlttYVg1psHc40hZgytyiSqcX/YJDLywBN01roxAedbAmR
	Q3lKM4Jh3TJYhRzBLAQxMHe6dpXhasGRk04JkU1DU/9KuC4R9C2I6zWsVa79bug28hfRDrXRCP5Kf
	UkYAmI7w==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNQ-00000009YQo-3AkD;
	Tue, 22 Dec 2026 03:17:24 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alexander Potapenko <glider@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 14/45] maple_tree: Fix off-by-one in node_finalise() metadata loop
Date: Mon, 21 Dec 2026 22:16:06 -0500
Message-ID: <20261222031645.121343-15-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9bgmjhec99954da6ht4o3qk6getzwst4
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D4C7020004
X-HE-Tag: 1797909445-381020
X-HE-Meta: U2FsdGVkX19R5WfwphARcV1grY+o9MhHypuxDEXhWCA3cEU1dzKYBbHFkmqLAa4C8v1tUNi2vV5WwWSwQImWPCNEYLdf+Tgpk/YfKl6EjjdPkIYCSqcVTVLQYG8X0PLHfN7qYh1UY8H5X7JABbG5zHqnqYpPPDUEwKCvINswO2oHmDNRihApNQvE1pF/z4yCQi/YXCTEoYTyJUSFFfhiaSNMWFLFY/bhFaldzg2PAwB9/ujStTGb8/hSqssM+rzl/9HEzHrKUKCelgIJOQ/GiJ4hYukJ4PjESPoLYSVz/+Gbo7GtDl4k3WflgH9voCBxT2fhZ33aQkilze63rg5Pq3PqYqcHoz/iAjksJXW2bBnXo3oz+pO4e9BeFFissyd9NoqGcmCV2rRvL673rykg260H1k5WFAmPSp7sJ+v9B/uElnJqZCGVR2l6NuC8D+BH+j+gI9+9NujcMtUQTvy01DA9mam+9ZJ+BKGbbv+egESidFuXHcNwWHiLuuuRX8C9f5jHowuLa3oMYEhNS5BqiMDMkBWC5ynYhCou/5PljMydHU2j2b75cv2mweCf61p5LUKKEntT4708j+ZKS3OgVV2/xWGv6DqwTztbLh0nINEZCV//zAdVa4LIjkdtZnzYFKFYw/+2nlGRuxewU+Sethq8O3RVP5KKqkYngqgN0nY1autt0P8UT+RyAkp7gceqZ8Rqsg3QsLFzlmLvOdHBhEJY2/M6gwnIH4ad3Dgbg8jzkQ3ZfZs8FSjhAvCJAvn673Kln/O1JS7Pc0i9lPPr5ujhP4uyGY72vm/TCJPpEz/EC51T09BIFrAWcI+BxiUIPQoth+Rjbym+xLOPEFFTIHHKpS8hCs/FIUyz4+ED7E8ENpTe6XtTpPERECp0cHAmvMDm2USy0LQp3m57UgjQi4338AK4S5bM7VfM5t+6AAjeoIMie360H5lEOjc+7kzxHx1UxmiWdOtnSDjCG67
 Xvv/pfWU
 DhVFCq0I7bBJ7yOFJOaGPbyl8CKLphtAv11boB7y3VyFFcH1axqAug5UcQC/Sb/s/MnVZtHDkYVAcWgYUQMkEQW3KOmTkSPZ8ye78ioMj6xHFWXqBl8eyOZPxPXDpibQT4nHsCQb4IrVfVsyByg7ZD5GT28ljRqwDDLwsT9BJhREQcooJsP+Y2MYIw+vw828l7yoP3E2u8HCWCXX2m/W4Fcib2d2xoSQT++r60FZKeTeMlKf8h2MOGULqE7+E05FhewSL4QE1zPGQatYWmGB9J+okI7TXpjXts7DbRh4kuV/+JO7kf9bdRdqNtLXyLIerH1CQ/ZqDb5CtnCMguxARszWX8PZeoa4mYeG67tuuqPbDE5Ro618MLE4AGweFqUWyDsflnTA8cuQP2C3VE/3l/ffE0PsOlOXKBsOTZ5HLmqsM0ju3WemjppGjjThUrVFQXgP1pdNENE8FuHzDbF4CZXhxxqyne1RA+hfuOD7RO8gXupYQDB2bybawlJv5bSYlURqpakZXT++96/XcRu4JwwfRo14m4IGkLbGUlZm7c6PwGkTDTxeH5ANbBLhZTo7qIFgzhgkP8yWfsVs4tT+dn6878Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The metadata loop currently goes one beyond the slots, reading the
metadata itself as a potential slot for the max gap.  Currently the node
is zeroed and so it is never selected as the max gap, so the issue is
benign in the current implementation.

Updating the documentation for the function to avoid confusion.

Fixes: a9c6716e088a ("maple_tree: start using maple copy node for destination")
Reported-by: Alexander Potapenko <glider@google.com>
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index d5176522f8583..e93b974f9a9e6 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -2000,7 +2000,7 @@ unsigned long node_copy(struct ma_state *mas, struct maple_node *src,
  * node_finalise() - Zero out unused area and populate metadata
  * @node: The maple node
  * @mt: The maple node type
- * @end: The end of the used area
+ * @end: the first offset that is not used.
  */
 static inline
 void node_finalise(struct maple_node *node, enum maple_type mt,
@@ -2028,7 +2028,7 @@ void node_finalise(struct maple_node *node, enum maple_type mt,
 		unsigned long max_gap;
 
 		max_gap = 0;
-		for (int i = 0; i <= end; i++)
+		for (int i = 0; i < end; i++)
 			if (gaps[i] > max_gap) {
 				gap_slot = i;
 				max_gap = gaps[i];
-- 
2.47.3


