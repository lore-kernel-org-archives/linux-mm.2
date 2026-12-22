Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 716EC60A2636
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uuEqNdvB
Received: by kanga.kvack.org (Postfix)
	id EF32E6B05BA; Mon, 21 Dec 2026 22:17:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA3D36B05BC; Mon, 21 Dec 2026 22:17:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB8DC6B05BD; Mon, 21 Dec 2026 22:17:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AB0F16B05BA
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:21 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0A58C81766
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:21 +0000 (UTC)
X-FDA: 85570158282.30.33F0B26
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf20.hostedemail.com (Postfix) with ESMTP id 80E4C1C000A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:19 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=uuEqNdvB;
	spf=pass (imf20.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909439;
	b=66+mZvvpI0A4lIeV2dUbsk6NfkgGUjF3Os1iMfStT/RIggTj1YzvToHOAf7W94J9X2Gfnl
	lBfpgszA46yNWVnqGmNz/4tqZE1t/ZKebXv088YsZ5S4tDuXKOsex0vXbJVRCZjhMFwzM9
	zy9i+wH8wR0WOt4fvfo5DXEb3SNVlP8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909439;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0oeQD1FVRp3y49klbuRFZweT5+GkFQvW5X+2Q1vVcI0=;
	b=BRkRU/I3aB2BqUUdPgpP2iebi3j663AjEuD8o1QZYFxjgj4Xg1/ecUq/JdMUKpMgfcHEs9
	jwdJ2ned+h73WhArq9MWaSIXwZHW2qAjqNoZuNPMFP77P8npUpMBeH0FZKDEIbe1SFCa7s
	iIXpSZd8IYkIjNMdYgfFX3EhUwdGK04=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=uuEqNdvB;
	spf=pass (imf20.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=0oeQD1FVRp3y49klbuRFZweT5+GkFQvW5X+2Q1vVcI0=; b=uuEqNdvB7OfHpRmJoJ1x6rQ0rS
	wPVlU7jvQ+SSUhqL5I0bVeFoCtCNDLcsQZQEORePvzfMTyF7h9xf1edIrnaP2oAoQ2AX2y/BE/UtB
	a5MtG1Qtl/erVS6qQPCXsIPlGUvuDFGLCqIX+xIOTFMuXBCQV5tgGmF2FkoBXxfVek1qHUYrNHZ1Y
	dsVrftpTIpMadz/VyJYCDg+TVaUxuoFu082IqxbhItiRpC6dPnHPKUNRx+TYNNZ4tVd8WZl+omrg4
	YTFI6v85wicrZWxuogn1CPKj52sn7MzzLepiOqVlE9GE70YzTkgSj3R1I7LcG2xdfQX9YgVTGz2oM
	49NX1aTw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNK-00000009YNt-2Oev;
	Tue, 22 Dec 2026 03:17:18 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 11/45] maple_tree: Make rcu free testing tree shape agnostic
Date: Mon, 21 Dec 2026 22:16:03 -0500
Message-ID: <20261222031645.121343-12-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 80E4C1C000A
X-Stat-Signature: iosxfxhu57ne39rdxhy6bnpat5t9pb75
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909439-291658
X-HE-Meta: U2FsdGVkX18Gm7am3wQY7L+/D5A8MLm3MqMy9xGiZhjUQhBwaBp9KW8cLodSJ7IjkRbtitdcDNozOzeo3aZuMEg2ly/4WsDKAHtaQJFPVWY2kl7oY9yTP9FDnr5hkRqpiagZHtYToEtbe9XBVLSkklGmZ/hH/NIWPgQ6HndQnosxjRz01DLsmMR14ftg/bYivN6Xhh6ml5fi7ylH5Q2vlcsW3Iv69BKgcpj3YuXUhJWAdW7aU4EAF6/dv4dbKcwTSGQXtnU8+g2k3dUMy/l1N4wiLlor04mi5r2KouS4LEUY2iH7OKp7/8HcCf5DHfCNQ6A7xPLux0qMdx5th/luHf0U6alAtWi1c8EHYjQkjLryH9jqxRcjPLYrJdSHyP0GEV3ei0kJnU1Kumhxwx79eyYm7OIalIZE7eNs5CwEY60l0fU+HTPH7hkh3sB4WVNIorI1HT6xBMBVXW53L1mlHDbuQGn9qtnv1D6mQvIpDiDNtJgf5KP1scra7SQMD8houHzVEJ+hjMA69EZyCrUQQ6/XZlXwogy8cth6AAFHuPl9wJareCQqiF/zLTmDAvgYrwSV8xiqrl3o9cFQPPfH5D996743gRLQLUoRLTdj9+VOUVOzC13XHk3DfA0+qwt7cNRa1JifJ7JrZD0B24GMwGWEFjjfgLQ8yD/2AVeGscJ57CzLeJaDeAfm8EJmBmHttytmYa9UVg+Z6bRQq8LwRFt2N+k6Qk/UBJP2cPGDhKf2YtAjPLUTczDTof3o2nPZ30KpEwRh97QknP5YFvf5CKrzg6kSZ/FMgZceoMcPwiPEXsp2/kpml8CuG7O0QQA4Xh4xpPQGnOxEb+ialhavPZAM2nWmrcxvcmfpEUQRnmYxNIB8sLDLtrBHCykewnaF2tAfekQl+48y6HO/9tCI0AkrCRUCc5fd2W+b/ZP5TcUDv6QHo2CMB+IJhT9Cdh4lJT0xNn19dCFBqxuQYPm
 yIA0u0Bq
 p0Qjhek8dCfKP5h4ygA3s4cGE8jk3mrekHfXtg9XgGhlOufKlR3lReSP0S6ohSQA1jRuJ71v7YhaPli1mv97VEZ4iFmPRzZfJxlTyrBTu6SPWroSknGc7ckiU+vG5jZXncYu/WoIzXCZjO7TotMwLB1MxoRZweo1512sOp37vte+w4Myx2JBty54GPk/WuPCCtZamf5+PIKZO10FIS3/tsd2GtVXDh2DBb+Tio8yWGbk9YrL4zOCacc9VXAeARkrAqcVexmeJY/yUAOgkHbWZTjPnv5WiypqR/EfmA6RmyizsQQMgedaVFXOjgfhsTpJV+bbTAU4avfa9x+tEo8SBnF2A/MSyiGaQBRoNeViYr9DMAqNl9vXcC8Kha7eWb3zHq1ucxtPgCezfQmnH3GJDxEI1NaQaBSfMWyEvgrO5QA//Jix+/PPXHHm1v3H39UPG0M2vCarlgED0FXNyT5t1w/rPv00xX1xt10E9GE2g8pL8WTe+kOjTUWkCdEWLQxSB0a06dMLnjhjkDojPm3YToxm13JeXITPMMFOuinohMJgnhnKiQxWZRQiqqc0lmx2gatD4LpAqawLFxi9eo48e/DgCOg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The testing for the rcu free issue regarding metadata [1] was specific
to the node shape.  Update the testing to duplicate the tree for every
fill above the leaves and destroy the copy.

Link: https://lore.kernel.org/all/20260916-fix-maple-tree-range64-rcu-v2-0-0b09de37eb69@cslab.ece.ntua.gr/
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/test_maple_tree.c | 92 ++++++++++++++++++++++---------------------
 1 file changed, 47 insertions(+), 45 deletions(-)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index 1c57e8a1484c6..36b315a6811d6 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -3687,49 +3687,6 @@ static noinline void __init alloc_cyclic_testing(struct maple_tree *mt)
 	MT_BUG_ON(mt, ret != 1);
 }
 
-static noinline void __init check_range64_in_rcu(struct maple_tree *mt)
-{
-	unsigned long i;
-	unsigned long nr_entries = 226; /* Build a full maple_range_64 root node */
-
-	MT_BUG_ON(mt, !mtree_empty(mt));
-	mt_init_flags(mt, MT_FLAGS_USE_RCU);
-
-	for (i = 0; i < nr_entries; i++) {
-		MT_BUG_ON(mt, mtree_test_insert_range(mt, i*10, i*10 + 9,
-						      xa_mk_value(i)));
-	}
-
-	mtree_destroy(mt);
-	rcu_barrier();
-
-	nr_entries = 3166; /* Height 3. Root has 15 children + metadata */
-
-	MT_BUG_ON(mt, !mtree_empty(mt));
-	mt_init_flags(mt, MT_FLAGS_USE_RCU);
-
-	for (i = 0; i < nr_entries; i++) {
-		MT_BUG_ON(mt, mtree_test_insert_range(mt, i*10, i*10 + 9,
-						      xa_mk_value(i)));
-	}
-
-	mtree_destroy(mt);
-	rcu_barrier();
-
-	nr_entries = 5191; /* Height 4. Root child has 15 children + metadata */
-
-	MT_BUG_ON(mt, !mtree_empty(mt));
-	mt_init_flags(mt, MT_FLAGS_USE_RCU);
-
-	for (i = 0; i < nr_entries; i++) {
-		MT_BUG_ON(mt, mtree_test_insert_range(mt, i*10, i*10 + 9,
-						      xa_mk_value(i)));
-	}
-
-	mtree_destroy(mt);
-	rcu_barrier();
-}
-
 /*
  * A reader that restarts after its leaf died may find a tree without nodes:
  * emptied, or emptied and then given a single entry at 0.  Each case starts
@@ -3945,6 +3902,51 @@ static noinline void __init check_empty_area_resume(struct maple_tree *mt)
 	mtree_unlock(mt);
 }
 
+/*
+ * Duplicate and destroy the tree under RCU at every upper-node fill level while
+ * growing to height 4 along the right edge.
+ */
+static noinline void __init check_range64_in_rcu(struct maple_tree *mt)
+{
+	unsigned long i, grow = 0, dups = 0;
+	unsigned char end, last_end = 0;
+	struct maple_tree new;
+	MA_STATE(mas, mt, 0, 0);
+
+	MT_BUG_ON(mt, !mtree_empty(mt));
+	mt_init_flags(mt, MT_FLAGS_USE_RCU);
+	mt_init_flags(&new, MT_FLAGS_USE_RCU);
+
+	for (i = 0; !grow || i < 2 * grow; i++) {
+		MT_BUG_ON(mt, mtree_test_insert_range(mt, i * 10, i * 10 + 9,
+						      xa_mk_value(i)));
+		if (!grow && mt_height(mt) == 4)
+			grow = i;
+
+		mtree_lock(mt);
+		mas_set(&mas, i * 10);
+		mas_walk(&mas);
+		end = mas.end;
+		mtree_unlock(mt);
+		if (end > last_end) {
+			last_end = end;
+			continue;
+		}
+		last_end = end;
+
+		mt_set_non_kernel(UINT_MAX);
+		MT_BUG_ON(mt, mtree_dup(mt, &new, GFP_ATOMIC));
+		mt_set_non_kernel(0);
+		mtree_destroy(&new);
+		if (!(++dups % 64))
+			rcu_barrier();
+	}
+
+	MT_BUG_ON(mt, mt_height(mt) < 4);
+	mtree_destroy(mt);
+	rcu_barrier();
+}
+
 static DEFINE_MTREE(tree);
 static int __init maple_tree_seed(void)
 {
@@ -4234,8 +4236,6 @@ static int __init maple_tree_seed(void)
 	alloc_cyclic_testing(&tree);
 	mtree_destroy(&tree);
 
-	check_range64_in_rcu(&tree);
-
 	check_restart_no_node(&tree);
 
 	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
@@ -4246,6 +4246,8 @@ static int __init maple_tree_seed(void)
 	check_rev_gap_first(&tree);
 	mtree_destroy(&tree);
 
+	check_range64_in_rcu(&tree);
+
 #if defined(BENCH)
 skip:
 #endif
-- 
2.47.3


