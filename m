Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3056E606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DwTuOSm0
Received: by kanga.kvack.org (Postfix)
	id C852E6B05E0; Mon, 21 Dec 2026 22:18:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C35676B05E2; Mon, 21 Dec 2026 22:18:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B536D6B05E0; Mon, 21 Dec 2026 22:18:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C8DD26B05E0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:24 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9C1A71C54F9
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:12 +0000 (UTC)
X-FDA: 85570160424.04.E28669A
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf19.hostedemail.com (Postfix) with ESMTP id 1C99A1A0012
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:10 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=DwTuOSm0;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf19.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909491;
	b=Tr5v+jQmUnB7s3IoFiHTedzEkzcO+F5wS7EtmKu+RnbHhqdwZsvJxdKstSyOnk5odS5T6L
	UcqwKivAEbV7bBfrkd51jcUcR85ccb3NBPhSFmBKcQRlZpSdHiZ0+XssdDrCXwh2EIyeeG
	QwD5pIs62QkRzxQz+y2YTPodOY9hepA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909491;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KLK80+LoZQZlX3/d4l7V5AppqqUVSEk8WnAzplEpGt0=;
	b=uvOCDmSYNf2IkC2HCRmluU/RUCZq+wfG+NXwZ34HmuyzjbLdqJPyCfVE9pW7M/fsBGTXtD
	s0XDRjKPfkbB8f6EUxqI56sC6MdfeZa24MiJ6ETTUziL6Aq9YS7lyTJZivwt5uMvzmchzr
	FS22JuODG0ZyVSd0hY0CpkkK+AWcJoQ=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=DwTuOSm0;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf19.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=KLK80+LoZQZlX3/d4l7V5AppqqUVSEk8WnAzplEpGt0=; b=DwTuOSm0p9d50XSKr7C0G3frMD
	xGDiL0MaDb8qK0OAxq2ReTz9TG6xAsoJt8LSUWOLcfiBXV+ZnMpFUV25ErY2IOc0HeZOfe5Op7C2A
	LTzS4qaf1brOGmhKcPfD8hCLE6mNf8t49UFdPeltSTrtVt/3Y4UPHjGE6LVoUBFw/WDwMD19laRmH
	6FLtYkUHiOiRgEVCGdqNuBbco85tdLQc5QM8Ko/CTh0VD7bOmLqby+dGb+BqsBhsRn1KhKVuOZDR4
	Cpih422UFP2naQCPXW/iDKZLWYFjbSCpLBWmd5mS+OZ6mAHv1CM/vtL+BFZC16zQf7EnRCLXBtT1u
	nKRGLiNg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqO9-00000009YjK-26P9;
	Tue, 22 Dec 2026 03:18:09 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 35/45] maple_tree: test reverse setup bounds on scalar root and empty trees
Date: Mon, 21 Dec 2026 22:16:27 -0500
Message-ID: <20261222031645.121343-36-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 1C99A1A0012
X-Stat-Signature: 54yhjqdpya4mkrdmqo5i6nm3dhiuomaa
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797909490-626776
X-HE-Meta: U2FsdGVkX19PPO6JSWAJsPsDBuyvuL6YQOqOpjjaVKUKW4jnqHHl8TYVB6FkGeNjDKGcijKP3vkrt7T2dfFefNz4Rfu5LMB02iSJCnXiw6hXYYQGtZ5slmf6Gk041pL2aJB178KgKl8DAkP6w9p36wvSwzGiXh2X1vAZlaH3jMwLUWoyzdbASPGZEbF5E0n6iKU1gKuyF5SUhzFRzu20Z3sgA33Kh0So8avKSluBVjuZ7asG+xzlU1V9CXR4s4YUJP9zAiL6LW/pf0sbXLbXWESFrSdHfBRuZ+gmc2H2DMdbgXfrmJnGqERtOcaVgjS+P77FE0624L6iqgoEJHTVjzANzH5zfLGWjgxK/C23vSv6fxfuY3wA6Yi345l7EetZeKRynjc5Kj+VQ25C5TUfpKjvYWY+1KgGKT5CEQ4gbSLIP8/4bHlAmNqgJ4eCxvBbdY9JR0yZM5BWmRjI+aDr+R609CAKEDrYuIEtFc9ffaEThZBV+cgX04If0gT9jNec5zgElgRobrlGlN3RmoVYFBkSLGu9Gw16ZeG4z1+l1WPWF2pneimOdQwBQ1N5qIzfOVhgAMC7G5zyiWuqnqwQnmqQKJAMBL66OXBx3ruIjfK9B/avoXByXClXXILyxL94VWFbmgzk5NTKUYIyqHAAwAfYiDaRed8eDRxhDiikLtHPn7ygwSm2ivFF+WUJ1NnF2cGmBGtMqrA0IsClFV7Al+WmMBgSywlT9HHTjkGRN2MSfb2BJsmLM/krorUsOfKxxLC+ChhZh5xF4q3m+4fjVpwmbZt7d7eUIKpCx+AYJW4jj0zXBb3EWL2toukefLxkpHyR8K7EsHrddPPdJ/tEHLd+BHAeLW+D452kRhdsN7rTe0P6jP4vhKoHCKiwi8coxGClxmUXg5Kv80VCxZ+ylmjawwhVSpJzEF3sdfXVCc78gMM5dpsn+Nge4dicSEbWRAGdpm07HG3ACkaNFDt
 ma8IuylG
 nZhT6uDexsuYuNl4ng0mCAYuD5c3P6yI+GyxpyTKZCgGZ8TVSHe0kDbTumBAVWZzkd+eKADZVuAZdkBf0fo0er6CZgrulUbDRL2DlGTqOM1qStexdnIKoN9tn+N2ab9CqAtITA/c3LEKAJN3KVjwzpwuV3snawxMRqp7vFQY0GM3/NbhQDhcHilShOFPolpKUakWVxWloa1s1jn2qGg+zj5Cn19Xfr0M5zuPzWYIcn9BrlwZIfH+XWDunVHHYOJ0tGv0ds9bnmp3Tw5Uk2Zy1h1iMz69V0duHqp65vnZ1LxudMK8u8lDvC/YYmxfi9lMozk7QDBNEHUFRyvpPLe5Fvm9KNNVtPrYubBj+wrrYojY5/8Lfc39mRne/omqTTY6jSUVIcdH3JDeVQ4561HcCEINpbKyGRLLJMIBYyL2199ZmUSs4mtI4ERlYMhP0e07et8EhpHjUFq2n9lJvq9sF2j7idH5Vcghkoexu9EN+B2slGxGdRRXc30pgv1Qr9WzMjZjYANvojnD21QDxo9ZJhlcAG1O0r9w/XSGtk7ZWhL3qXCvJ7uhwyYqeIVEnFcJhh2IG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Verify reverse lookups with min > 0 underflow on scalar root trees and
leave empty trees as ma_none.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/test_maple_tree.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index 266cb693c91a7..2cb24bd8c30f6 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -4058,6 +4058,43 @@ static noinline void __init check_store_root_status(struct maple_tree *mt)
 	mtree_destroy(mt);
 }
 
+static noinline void __init check_rev_root_empty(struct maple_tree *mt)
+{
+	MA_STATE(mas, mt, 5, 5);
+
+	mt_init_flags(mt, 0);
+	MT_BUG_ON(mt, mtree_store(mt, 0, xa_mk_value(7), GFP_KERNEL));
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_prev(&mas, 2) != NULL || !mas_is_underflow(&mas));
+	mas_set(&mas, 5);
+	MT_BUG_ON(mt, mas_find_rev(&mas, 2) != NULL || !mas_is_underflow(&mas));
+	mas_set(&mas, 0);
+	MT_BUG_ON(mt, mas_walk(&mas) != xa_mk_value(7) || !mas_is_ptr(&mas));
+	mas.index = 5;
+	MT_BUG_ON(mt, mas_prev(&mas, 2) != NULL || !mas_is_underflow(&mas));
+	/* Concurrent expansion of scalar root to a node must still find 0. */
+	mas_set(&mas, 0);
+	MT_BUG_ON(mt, mas_walk(&mas) != xa_mk_value(7) || !mas_is_ptr(&mas));
+	mtree_unlock(mt);
+	MT_BUG_ON(mt, mtree_store(mt, 10, xa_mk_value(10), GFP_KERNEL));
+	mtree_lock(mt);
+	mas.index = 5;
+	MT_BUG_ON(mt, mas_prev(&mas, 0) != xa_mk_value(7));
+	MT_BUG_ON(mt, mas.index != 0 || mas.last != 0);
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+
+	mt_init_flags(mt, 0);
+	mas_reset(&mas);
+	mas_set(&mas, 5);
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_find_rev(&mas, 0) != NULL || !mas_is_none(&mas));
+	mas_set(&mas, 5);
+	MT_BUG_ON(mt, !!mas_find_rev(&mas, 2) || !mas_is_none(&mas));
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+}
+
 static noinline void __init check_empty_area_resume(struct maple_tree *mt)
 {
 	unsigned long i, loc, next = 0;
@@ -4428,6 +4465,7 @@ static int __init maple_tree_seed(void)
 	check_store_root_status(&tree);
 
 	check_empty_area_rev_resume(&tree, MT_FLAGS_ALLOC_RANGE);
+	check_rev_root_empty(&tree);
 
 	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
 	check_rev_gap_first(&tree);
-- 
2.47.3


