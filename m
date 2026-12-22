Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9259A606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hn80IUWA
Received: by kanga.kvack.org (Postfix)
	id 531996B05D8; Mon, 21 Dec 2026 22:18:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4E2436B05D9; Mon, 21 Dec 2026 22:18:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A9FA6B05DA; Mon, 21 Dec 2026 22:18:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E45026B05D8
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:08 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DFC4C1401AE
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:07 +0000 (UTC)
X-FDA: 85570160214.03.00381DA
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf15.hostedemail.com (Postfix) with ESMTP id 61DDAA0012
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:06 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=hn80IUWA;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf15.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909486;
	b=hEr7pI57YztSu7djsq9u4DKSHRqNIddXQpfOtVAZoAgG7BRQQ9+g4tnbir+je15RUWY28z
	CtcmhW9pDzT6jOZO55EqkV4XLlP6gGZHpEFKaE8H64Y+6EWRfCO/wI+Nj9vUt83mPCTGxl
	UxRLybIf3opbUsG96HMeu7onz+SOQ2o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909486;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gJQJbIlR1gziTFK7hc6KEjaQau0q7ZnTmVy0waKG1WA=;
	b=ku/9UNzyE8rIcU8RaZYgZ2O8XzaAEmn0F/+WJdAFS+oQWyxKzK8XgoXl6cKfkGh5iApY7i
	fG2PnSPAdSvu14u8L7uG+NSwnRsVI+mwea+h5DGB6BGurBOGJhMtyaQbGSXADXpeZo8Dkr
	cp4eYHzsfJydGO1htxBK9cTb1+cgx2s=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=hn80IUWA;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf15.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=gJQJbIlR1gziTFK7hc6KEjaQau0q7ZnTmVy0waKG1WA=; b=hn80IUWA5bxOA77mdqSguTA2j6
	l1vr3ZN5M9021ecmb2nsu2rWBxotYP2uzd9PTxWj1IOrI1O2FNxQvKT+nKy+yr1exNRVsKcLh7gX4
	gJ3Cr0eoUo2wui4Cx/RIcdJMJghSRfiZAQ6RXexaNGw43NRuQvb7pA65cRbayws5ffMvdnmaQff/1
	Y1GImLlIc7E11PGyY9akG+fHFfSYjNA0L9LaTtnTs4vQljgbsuST6jD6NEYRtftzfJISEKHwIXsat
	XB0YCXhUOOHHo4+c0QaYy7cj7NNCbU/q2NI3sHiZ1zPSfM6v734pVUts7Rc8IY+x/ITHnN8lNpup1
	8ozdqnJw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqO5-00000009YhN-19hF;
	Tue, 22 Dec 2026 03:18:05 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 33/45] maple_tree: test mas_store_root() status and iteration
Date: Mon, 21 Dec 2026 22:16:25 -0500
Message-ID: <20261222031645.121343-34-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mzcftadyu6cx8dat367euid4ipgenfzq
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 61DDAA0012
X-HE-Tag: 1797909486-804746
X-HE-Meta: U2FsdGVkX1+pffzM/1IN5n6M7zqwiNbgJfmiXbsbaPDa/PDJol9PaNUL4cjFtfetnbxWadbPs1jf++Xoh2Tdga8hSADBha6QC7bcqt1oVE5F9zcB52o1HJdFfEdaf2Awij0Wp6vqGh7KNCIIB3A3BRblvPyZqxI6hvJQJiMt8YtF9NQituzUiZSKL3wQimYniJyPc/rnzS6dFLOee2vQlP2KHMLKpst9yIxqgiiE8PS+BM53OQWE9QrNbYHXS9xA3k86b2GzwxyEtWdKBpDTirfy6V6Tgt81DnpR6mWLRAenbmp0KusriwsdDPAtKgOYCmrkwSRSAVLoYvKwY7daBhEW8JqrLM5BUAlSNEy4jZzDwfvoxXpQaBJliLJ+lvYHH6efrjZvtjnCsJdkMJheMz/Z0F8LeeBdBkyVL8t9pLbuvpDz1PtRgjT3WWOrBu+mCcjr2vwJAV3hr2EflOCSh1jLMH6wGO9LCVXTUyFjypsXBI5O7eKpJCFPk93FG0FxyheoS63LQIYXmt0q42gO6jnCTNT5wVi6XgUCbK+eQzmyae/N+ufW+Mog6U8MIKhDqLJa2qqIfYJBeOUv9y/qO31vXVHY/BiXxuVCSagLKGFuiGBgeYHcObmCleXsScvxUkLZRRet6IVnd5XmMxzCNNw2zFV1XxISaWQG89E0AvgdRWl0K2kLX8brZCNA7B4UD3hT6jvCZJzM76pC2qIyhOTdUbxgA/ePmO81O9jnrI3xjjCAmVboE6/UOrDhfXHzaAOySB1nnxTcMrP7GYlr+66ie7ZMtKqslPsTXnNYEtv9fPQbhfkYyyn06qTmSCV9qSs8qRL79PNs6FyVFIK49HGbiiCulM9esPRlotulGIl8CfxtzKGxIuuzSYWHzrwjRLCk2+QVZr+u+XgGNitihfLC/2YBnYpSHgfpjse9aTG9TOLKlGVkByiapAS1kKOdDmdW2WEdfbN0MSfj30O
 S311jJIc
 vbiiP7zRaPUvO9FISWTTfk54yz7NhzxkRaD7N5X+L6pJ1C7vLYRt5j4cOOcjuGjkiEfat9BDbIprSPNCXgP5upmM5t/EcbqYiiekSBMaE064HOZtA7GsPRsE35OJ72FSsMmH6fQsTrHxyR3neVgOifjQpXm4X1CS20behFPoQZl6ihyl8bQG1Bgb8oMpFOLnvptiOSVLCyC7lKaY2NlGWcMaUnVAJ7M/Uae5gRB+MvWu9ewT5yOhYlfK6groiTOi1wZDsS9631ezmb+gt1jj9d/7U0pFShCjIHNufHns8eGkaAiF5ItjjGC3gauVdvPnZgn/cjPMDj87chIYtsgWxDVXj/1LHvy/qo0/XiSieEU90da8gQoMY4UQMRlk54ks9OcTJkySMIDpaXYg4uXV5q0e94taUZSGyA/eYiMQNkYsS1Cy4vsBsEB0lC18w5VNnIFYzNUWZuTHZ29wlEKZ9hfyIEkrjNcAzWgWPeQ34ACVlQD+IwPnLBgXtp1mndP7NYOotANZmEQHVBkWtWm856Y9bP5HX/yOSyrNcNuRqco9wES47ozBrwCgFDiUbWdbsA00O
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Verify scalar [0, 0] stores leave mas.status at ma_root, loops over
mas_for_each()/mas_find_rev() do not revisit 0, and NULL stores leave
ma_none.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/test_maple_tree.c | 48 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index 5218b9e02651d..266cb693c91a7 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -4012,6 +4012,52 @@ static noinline void __init check_empty_area_rev_resume(struct maple_tree *mt,
 	mtree_destroy(mt);
 }
 
+static noinline void __init check_store_root_status(struct maple_tree *mt)
+{
+	MA_STATE(mas, mt, 0, 0);
+	void *entry, *old;
+	int count = 0;
+
+	mt_init_flags(mt, 0);
+	mtree_lock(mt);
+
+	old = mas_store(&mas, xa_mk_value(7));
+	MT_BUG_ON(mt, old != NULL || mas.status != ma_root);
+	MT_BUG_ON(mt, mas.index != 0 || mas.last != 0);
+
+	mas_set(&mas, 0);
+	mas_for_each(&mas, entry, ULONG_MAX) {
+		count++;
+		MT_BUG_ON(mt, count > 1 || entry != xa_mk_value(7));
+		old = mas_store(&mas, xa_mk_value(42));
+		MT_BUG_ON(mt, old != entry || mas.status != ma_root);
+	}
+	MT_BUG_ON(mt, count != 1);
+	MT_BUG_ON(mt, mtree_load(mt, 0) != xa_mk_value(42));
+
+	mas_set(&mas, 0);
+	entry = mas_find_rev(&mas, 0);
+	MT_BUG_ON(mt, entry != xa_mk_value(42));
+	old = mas_store(&mas, xa_mk_value(99));
+	MT_BUG_ON(mt, old != entry || mas.status != ma_root);
+	MT_BUG_ON(mt, mas_find_rev(&mas, 0) != NULL);
+
+	mas_set_range(&mas, 5, 10);
+	MT_BUG_ON(mt, mas_store_gfp(&mas, NULL, GFP_KERNEL));
+	MT_BUG_ON(mt, mas.status != ma_none);
+	MT_BUG_ON(mt, mtree_load(mt, 0) != xa_mk_value(99));
+	MT_BUG_ON(mt, mas_find_rev(&mas, 0) != xa_mk_value(99));
+
+	mas_set(&mas, 0);
+	old = mas_store(&mas, NULL);
+	MT_BUG_ON(mt, old != xa_mk_value(99) || mas.status != ma_none);
+	MT_BUG_ON(mt, !mtree_empty(mt));
+	MT_BUG_ON(mt, mas_find(&mas, ULONG_MAX) != NULL);
+
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+}
+
 static noinline void __init check_empty_area_resume(struct maple_tree *mt)
 {
 	unsigned long i, loc, next = 0;
@@ -4379,6 +4425,8 @@ static int __init maple_tree_seed(void)
 	check_empty_area_resume(&tree);
 	mtree_destroy(&tree);
 
+	check_store_root_status(&tree);
+
 	check_empty_area_rev_resume(&tree, MT_FLAGS_ALLOC_RANGE);
 
 	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
-- 
2.47.3


