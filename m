Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5829B60A3821
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lCdM+U3J
Received: by kanga.kvack.org (Postfix)
	id 88AC26B05C1; Mon, 21 Dec 2026 22:17:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 83BAA6B05C2; Mon, 21 Dec 2026 22:17:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 703CD6B05C3; Mon, 21 Dec 2026 22:17:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 411216B05C1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:30 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B3D031A016A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:29 +0000 (UTC)
X-FDA: 85570158618.02.25ABD03
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf16.hostedemail.com (Postfix) with ESMTP id 3900E180014
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:28 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=lCdM+U3J;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf16.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909448;
	b=Vk7cU+1osb+o+ONmx/hVXXyuNgooyTk9nvCVksG+sAoEbQYFE1B7CXcW13eyyXEdS3PuP+
	CXkZP+nSVFyqUR1t+TDfBhhsUKUPT6gAZqPiWRkZ4b1a64ORyk4sQwQ8gZhrj+vIuvRnGZ
	A+KLRwU8xZcGwANBrlI+m8eBmqF9cPY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909448;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EpTN4hvslJmhaFq6JHRny0NY4umQOhBNPwiI9Xbx8PM=;
	b=bW5xdKZYyxPvMYawPFt3beG/SP9vzUEW1SyadoXCYwv7Xqzi7DTtr1kIqu+0yKtPsZr8B0
	jREFRXjHjl5/ojlJ7bNK1N1zrLbivoAIft8lHt5Lkfaslxy/spATi+FPwM7Tl0JlkhUr11
	zWn2+5shQW7uttUopzLRxe1FZwevqRs=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=lCdM+U3J;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf16.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=EpTN4hvslJmhaFq6JHRny0NY4umQOhBNPwiI9Xbx8PM=; b=lCdM+U3JWalf0eY9laeHt3tLCX
	sV6YFzEbcYswSwYH9tY49bv0U/r7P80wcKlnywohuSEw0yWVmVC6aD6H7oR+tDdH3Grs+ruvxzrNw
	aoW5qrOjN2tIvle1sTFrudXNtz8MLs2SXHzpEad6OpuMUw1kYHaZIN8H4WRUDR1uX0xJesOUlab01
	UXdjPD54Tc4+SjYWw+P29mSDZpr7JlUzKSp/J36164X94seuFXdNh6Sp3BdUBDU/vXYGP2NqSqu+2
	NYdiAoN5vmENxr6p5nf+r54HNW7jcc3P8jGAO4rZbzz1aj3RVm5D420oG7BzSl28B/P5gXYjzWC9Q
	s8kspvWA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNS-00000009YRW-3Eiu;
	Tue, 22 Dec 2026 03:17:27 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Sidhartha Kumar <sidhartha.kumar@oracle.com>
Subject: [PATCH 15/45] maple_tree: clear stale write heights when starting a write walk
Date: Mon, 21 Dec 2026 22:16:07 -0500
Message-ID: <20261222031645.121343-16-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: uyyf5c5adyyngbc6p4853kpi7zs3wr3j
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3900E180014
X-Rspamd-Server: rspam07
X-HE-Tag: 1797909448-587479
X-HE-Meta: U2FsdGVkX19cQBUDc7bzKrf6BetQNiVE180jJYFCrkyJ9kU3Nv8hFWD//Ys1wlJJ8ISAVCUCSpVi14y8+To53b8fHJnYln71DOgUYVxgE23ALLYmejb6JZM+SurP1L9KmX5NlL9WTSzQN3BCOZrsN1hUmZhB+eaJGZn/CU8eGnbcDOvh4jevIjWZe6Vpk8agcSI4LvzTAH1OB1PFiYZRlHhTxVpRsMbVBTU/II2eOYCURg5/dQVgoSl/004GGYL7ZAR+QtSL5imiK6jGTHQvDEp731LkgmEMBe0zkKQrsPPzgVpF4ptLsm8yygzosHCwfKBKBjJe2Tfc3ibqktiGd+c2gPzVdTddCumpXHb1cZ6f6XfHhKILr2aA2CJ470oFydk+PF8rYlYuqkRItuUwly2D53xARkVyfnrtxnasnCybr9iYKyR0FabZfNFwSG6TAGr2f+NSS4cxGjyoQABICfujBb3WEdn57Dj9aRd7xzW0ha8CsfTGY2S4UoWmaxKWFKvH9uip5I8pLfrjm7M5QeMWmW9L1VFO/OAUl2Lw1Ifb5JrOR2qMpZ+HK3yBtgfdMSJ+OXH9mOTbfKEGxvrH6WOXOdYtHGIMxzJU8sRF3KqWRK6l/Sx7aaSnK0jiTU68IA9HFLStpA/xodrYG5LAYhTCltk2aCc5BGlpynqgjlgLaa0XiJcT/mMzKx8PdZLWYjFAYibCV4Ajf0DzvQQXRQbux0yvhUcD1r/HDbA2vn9hI8uuuorUKiyMKNQR5BgGTAXv6HXmMlOJAIB84lZLD66GCYuUv0ebrcpbLtK2glvSWltTvycsrW6KhNeic+zrjuWvs7xg61xgXYCLV0+bBIggG8vasINfdWRRkoHFc3NX4jfu/sl4lbCTZjvdHocwIQIOFz785ExF8eZd2SAqx+ij5eYlwW3GtpafWkAlpkCeLrzQvfB4dggFjkzNAa4zPt1dQNqAsglxMe36SG9
 7aLrXltg
 L0UiLK0rGaCACGQYvDNbaqtkrXMEMUFIwxjAhmupDATRi4MCrOZ+GB8Eox5s4NX+mYGA/TgXGosaS+Y05FZ6ewv4Ax5Z/XuxcyvUVZJITpiZn5RWY7FbWZOd2Zb/1NCgxoL9pN7LiObCFAOl3rqAaxiOa+FZX5I9aZHY1M3+xv6V2UGxQ1vuVGG0eZrFGRcIjDtIL8PTgjFkXjHWoCNIQbWF44CJMWp80VIgSyC9KrUVjpo+O0LZOPrfAWuYsdpQqUQ9GNkEJ6xlBf2lux+eURZ0oQupFudQqn/pZkqpxe+5g5+mQhckr2YimMDRCSkcYqIJCxemVxvMHFZ54v8gcyX981tl2Geotys5+0QkIFTZOh9klbicntMJ8M5FvQavDjcy7gYcwBiHiEhTG3GjkUkPuMgRYR8/PsiArrDgEL3D6ugHkPf+3dCp84GMkuAtUu0sGljdb7XTB5nN8hZkpL2a0HpGJ4w2xT81ZVM3Dq3nOS7L21qAjkIOdtxAG/URoYEUdNVXtT/fF1ak2rw4acj3dLupaXymLDtBOrKJ+xPYe+khWp91PD5pMWY+R6A5Wp00c
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mas_store_gfp() and mas_erase() reuse the same ma_wr_state across
-ENOMEM retries.  If mas_nomem() drops ma_lock and the tree shape changes
before the retry, stale vacant_height or sufficient_height values can
under-allocate nodes or underflow height deltas.

Add mas_wr_start() and mas_wr_reset() to clear both height fields alongside
mas_start(), and use them in mas_wr_prealloc_setup() and mas_insert().

Fixes: ad88fc17d2da ("maple_tree: use vacant nodes to reduce worst case allocations")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index e93b974f9a9e6..91c71178f140d 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -1315,6 +1315,27 @@ static inline unsigned char mas_data_end(struct ma_state *mas)
 	return mt_pivots[type];
 }
 
+/*
+ * mas_wr_start() - Sanitize write state heights and start a write walk.
+ * @wr_mas: The maple write state
+ */
+static inline void mas_wr_start(struct ma_wr_state *wr_mas)
+{
+	wr_mas->content = mas_start(wr_mas->mas);
+	wr_mas->sufficient_height = 0;
+	wr_mas->vacant_height = 0;
+}
+
+/*
+ * mas_wr_reset() - Reset @wr_mas->mas to ma_start and sanitize @wr_mas.
+ * @wr_mas: The maple write state
+ */
+static inline void mas_wr_reset(struct ma_wr_state *wr_mas)
+{
+	mas_reset(wr_mas->mas);
+	mas_wr_start(wr_mas);
+}
+
 static inline
 void wr_mas_setup(struct ma_wr_state *wr_mas, struct ma_state *mas)
 {
@@ -3632,7 +3653,7 @@ static inline void mas_wr_prealloc_setup(struct ma_wr_state *wr_mas)
 reset:
 	mas_reset(mas);
 set_content:
-	wr_mas->content = mas_start(mas);
+	mas_wr_start(wr_mas);
 }
 
 /**
@@ -3799,7 +3820,7 @@ static inline void *mas_insert(struct ma_state *mas, void *entry)
 	 * is when inserting at the end of a node (appending).  When done
 	 * carefully, appending can reuse the node in place.
 	 */
-	wr_mas.content = mas_start(mas);
+	mas_wr_start(&wr_mas);
 	if (wr_mas.content)
 		goto exists;
 
-- 
2.47.3


