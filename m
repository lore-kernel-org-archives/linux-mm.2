Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F103B606A698
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PbfWCcga
Received: by kanga.kvack.org (Postfix)
	id B49816B05BB; Mon, 21 Dec 2026 22:17:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B02536B05BC; Mon, 21 Dec 2026 22:17:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A39C46B05BC; Mon, 21 Dec 2026 22:17:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 803666B05BA
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:21 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E85B8A1709
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:20 +0000 (UTC)
X-FDA: 85570158240.26.A455958
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf13.hostedemail.com (Postfix) with ESMTP id 5289A20010
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:19 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=PbfWCcga;
	spf=pass (imf13.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909439;
	b=D5C7ncVLXlEvBtGItbU4J/KJUNCeeDLoQkj5sytuwoVypxuVYUc4gqZhV70phhEQHy05V3
	WGo1uDBnE1ooevt3GWYqrod4t38NifXubhyw9Q0nZF7UPAYd3H16IshRx+Qe0noOHRdh8j
	Pr0vy1FTob1XOLup9LdFa03ykDuCIgA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909439;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q417axjuaEU2be8jP5WK2O6vQDVWEhhf6GBu/G006FU=;
	b=Rd+l7WfU6M3bf7cVhUDyDOL0/SaIsRO6K3+JWfo2ODaym3rfoKmlZ2hsA77bTYGId8cI4z
	Zj9ZH/xfFwuY0URF/vcRzS/GmhojEBHPtSL/yX8hXvM+aJAFg5npyro/C2fj9/zEgw60vZ
	+voVLeLmdH0MsxSrSSU1z5jKQu2HUMA=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=PbfWCcga;
	spf=pass (imf13.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=Q417axjuaEU2be8jP5WK2O6vQDVWEhhf6GBu/G006FU=; b=PbfWCcgapJEPQyk8/5jiLQ+wmW
	GMnFSUPMXVsRp/lEa3DaGBJOy4e7faAK6xEQrvNdv26lboblK+EVoZJd6ABYPK6m2d89iRHE8v6U6
	D6I7rK7IqGuzVQEND85AhEMomK21CUjYgRDGrEuXlsll/56kmPHHI5gmKyocG8glS9tuJnMCBHJk2
	uwSmriyEwmXXGyhi9kMlZm6NjYNqmcbAUnR4r8Rb/46tAS7ogodhDg8MJPXuObz9RyMNeZAQxZrb+
	nLUMCfZb9sYHgLc4Zr6w9pShkPiOqmsg4o302T11fA8s63dYsZikzD9ViVYHoLmlncH5BmNhz5Ogs
	XokDzx+w==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNI-00000009YNQ-2XVs;
	Tue, 22 Dec 2026 03:17:16 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 10/45] maple_tree: Fix potential out-of-bounds read
Date: Mon, 21 Dec 2026 22:16:02 -0500
Message-ID: <20261222031645.121343-11-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5289A20010
X-Rspam-User:
X-Stat-Signature: o6o3bcruecoyae3t4kxogfwzw9gfpxd4
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909439-73082
X-HE-Meta: U2FsdGVkX1/RZjloPlEePohn//7Kh51AO5/cyeFp/BW0Hz5Hj4lMe1UhK4UwqnholkPpfurfsxkS0mv8cfRnp0B/7DQq57Gl1ChTvw9kiWixr6lXTDZ3WiTnvgd+S9/I9etPjJ0aEK8PdJaJeyXDkmZdaodpKlpEyVCO/njLcshar+920FU8xkQZ0DzsqP17Kgg+9Hq7VILKhaAoMOmosbN+EUf2e3bI9Ad41JTyZr4JdpurN7q0Rek5VHbeWyW1Q3hoA9ysBzcMwBxm497FjESHmTo1RSH048UBO8fvC+wuezJcZmlgLMyYGnfx4iYiUKAL3cZGwJy+pwknxuj1AAEKogd6YkZsUp8FmtIlbtUrfawClRilVgh6geoSvBASR+B0TRir6qMYjl793/p90WLhvOfS4J0O72U0GRlPQMasP2kamrLQUSGU8/2Kcu3tB+gXl1y32RIJPdsJanUDgTnKlsMvQXPVr9uCxuIBVwS1a8+T9G7+xc8UsC9GSQ1rxJ0wzIJzpg19KKYTqmfUwoIfFABj33T7zDtYjwu4tUQPAG3e49exWdizc9cChuizLJ6o5zVTeZgbim9EggDeBklaGJRejJW4k884xVsWocxIxREX7ihGuCBAfjKJpIcsfpt0l7PQ0oVlxGL4ibb5Bhig/q0lOEqstE5+x6jaJOssjubaWCcTC+jn3RvRbVUq/j+feNEFghhRZWuFOJNy1kbbFmsh5jmpdiXboe4104IJKm2/WImh9eXBuySKjvn3/4ssG1dcagfqQl1wCI6n7kVmcFi2A05HRm1jiZry66RFnPgXI69IPTZKso01Qqu0sMp+GDg6Ph0CCGWrmBQfjoe5xlMZ6/Ojrnl6DeZPxDNvg21muDbuHL9kcTqz2YV8UjIywCecMZSlFibSy2Xs6Ge7lEtouoJPPD3mMGlH2zSFr/lnahjC4Q09hgj92PbRObaQLoYNA6QZl0fKHKp
 IDHtvlvQ
 KNd/G3SrOr2FFKO03BmWUcda0fs/dMZi110Yo6W24BCwwCz7KJdG4pTs3JggPcY0OYXDeKR9IlyQSmzK9xLzoxxBMaFUDHz0p7/NHaUrSvgz1wYxO0QV8VzkQirQwHki14M4C+0X8/wouYcuMvdr9MHfq8bwXpHvzeBuSl2YgaNZm9Wv8+mbg/0VLBMcEqlUjvUmH8uujxHeamqofCu6t9jXdZ9NHdrW3iYPYWa0KLPMI22MpnNvqB4RTlQe+ysDpj4yEvcQd3JcwGw5HZCCUWXXq3TDdsYKzfvdF7VqBo0U3aIyzS8kMr4nbBZqv63oYxxeUlW72LQXhG6o/Yt+zDFDTA1N0Uyns7+Ki6X08FxHUUhQNGQ8seQRc4/SGFaDM0yZQQPrAT5m1jAvfa8EHEVNitL4Sb/WE/nuW/A5sBP0Y9L7bdWK0CrrhqQQNU+ASKKQqcWfKNGrBqEpSQfyDeDzP/sa+ISy9eY5muwD/7/dwaogNPoavF743zPPJfSPhbu0KcRr2OnOplq8hPMeA1sQ8C1hbF3OFjjkw4qvo9w4DSwI1nvsxCDxu9dWu4IzkDeGI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mas_anode_descend() returns with mas_offset == data_end + 1 if there is
no gap found.  There will be a subsequent call as 'last' was not
populated yet.  On the second entry it is possible that data_end will be
pointing to one beyond the slot count (two beyond the pivot count), and
so the index in mas_safe_min() will index one beyond the end of the
pivot array.  This is benign as the pivot arrays are still within the
node structure and the value is never used, since the sanity check kicks
out of the function immediately after the mas_safe_min() call.

To avoid the situation the loop is altered to record the node position
prior to mas_anode_descend() and will no longer be called twice for
failures.

Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index ec3a4e01c8225..0dda9b2e1401c 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -4428,8 +4428,8 @@ static inline bool mas_anode_descend(struct ma_state *mas, unsigned long size)
 	slots = ma_slots(node, type);
 	gaps = ma_gaps(node, type);
 	offset = mas->offset;
-	min = mas_safe_min(mas, pivots, offset);
 	data_end = ma_data_end(node, type, pivots, mas->max);
+	min = mas_safe_min(mas, pivots, offset);
 	for (; offset <= data_end; offset++) {
 		pivot = mas_safe_pivot(mas, pivots, offset, type);
 
@@ -4561,7 +4561,7 @@ static inline bool mas_skip_node(struct ma_state *mas)
  */
 static inline void mas_awalk(struct ma_state *mas, unsigned long size)
 {
-	struct maple_enode *last = NULL;
+	struct maple_enode *last;
 
 	/*
 	 * There are 4 options:
@@ -4570,12 +4570,14 @@ static inline void mas_awalk(struct ma_state *mas, unsigned long size)
 	 * no gap found. (return, error == -EBUSY)
 	 * found the gap. (return)
 	 */
-	while (!mas_is_err(mas) && !mas_anode_descend(mas, size)) {
+	do {
+		last = mas->node;
+		if (mas_anode_descend(mas, size))
+			return;
+
 		if (last == mas->node)
 			mas_skip_node(mas);
-		else
-			last = mas->node;
-	}
+	} while (!mas_is_err(mas));
 }
 
 /*
-- 
2.47.3


