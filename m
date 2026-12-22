Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1015A606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B1uLw2lH
Received: by kanga.kvack.org (Postfix)
	id C357E6B05C9; Mon, 21 Dec 2026 22:17:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C0CF26B05CA; Mon, 21 Dec 2026 22:17:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AFC716B05CB; Mon, 21 Dec 2026 22:17:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 72E836B05C9
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:45 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 904651616D5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:44 +0000 (UTC)
X-FDA: 85570159248.13.A737346
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf05.hostedemail.com (Postfix) with ESMTP id 11C2F10000F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:42 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=B1uLw2lH;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf05.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909463;
	b=T2lSnJAACv39hGggDDtn25CILvdYJAguipxJzqWtZWRzTRK5N1Yh4SRj8LtTHX1RjPv+fS
	JB7nSWrRIspmg7JbE5pFapGd86rQ+Toy3RBAkK7hCOkGWdDtfyO0dAocIb5cj03gE3yATV
	rDe+pblU2mT3vzILPNYEPWB+TGtfD0o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909463;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TBsb23ZojJHPTqCe6DflkgKilftvxFdn9Ll9g2vdDWw=;
	b=Sdglk2QtAeSPGml5jnpNAlXtd3SPe7qFbCR+zUjrjRGdiAEMwrinFaxd/hBoOLI1GaIDyM
	f1GIQOQow54OpiX73gB54t6ef8g+d7G2lbdnDzjgcbygPtZuvcIEe0df1M/WtQfMAnwmrJ
	AlKSn12AaLw9cVUaCVNXbHrjcxO0q34=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=B1uLw2lH;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf05.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=TBsb23ZojJHPTqCe6DflkgKilftvxFdn9Ll9g2vdDWw=; b=B1uLw2lHUzJgYHIdvpuKshGTPC
	JfAUpq4U7pXqgVV0q76xtDBrwp1Xj+uhUFvZM5YFQYqAvwSDry+H+NWtL+fYWh1OWJZA8WQZLGnkC
	oY1a6eCRlIXdQz0Lu3Uq/UsqVtN0BlwT23dHj0bj2jgdLjBfMM1IBJ3jgJTHq7ntLU3YIIIVWXkrm
	Kx8C7R1Jeq1Fupos3SidtajJ07vY9ALqCi2ACR+rEvp91KArVZ/mV/mx6SZWJ5P/NYgQe3iGSvQz2
	jAisYMPbEk94epgKEdARyyJxF1cbt9QboNchM8kwJDMx6VjmEtYLkk/9dH16xVu7uyK2S6Axx34o1
	yHnIm95A==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNh-00000009YYM-45LO;
	Tue, 22 Dec 2026 03:17:42 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 22/45] maple_tree: test active state reuse in mas_empty_area*()
Date: Mon, 21 Dec 2026 22:16:14 -0500
Message-ID: <20261222031645.121343-23-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: i15pu6f5g8ktwkd8x66nnwujk34qcxpm
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 11C2F10000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797909462-876535
X-HE-Meta: U2FsdGVkX1/64BUkyqt47vvSx7hNs5QFoZFkdNxglxLcep/gCiir18ps8RMWThK77H3kc45td3bpshYl1rAseVCtniQlE3t1rf4tgFgxhS566RxcdN80KipK+iAX0FPlkyoOwvnSP5LixiGwvlBqDD+rHnrwit2FOOadSOMom3fQIrXpbPIyViX4XaRqEyeIRTJgZuUcAdQq4mn4k5KO9EMS5yfq9Nt8OQu3g2lODbHF1Wq4/v1BKectCghzhMTC3Inc3176CEyNaExGAT+bUHL0bUV1pQKQBoyuNz2ohFF96FgF+expGrqb7v6iECqll1GjP+SLDRfDrnJtl3/4YhLmKhcni04NF3rbOxG5T2kfxfw+GUrHPQIftBLOceNXsewIVXekDaLmnsiuZQ9mbvEu3wip4SzRTMYV6NtcmpwZpvK7m5FlsfsefIYFt2ZFc9USZ0ggR0qk6w9jmaPYEcJuyZyFoqqxlYXRfDoVAuK7w7DYnnVJr9/rg135V+b/pavH6PR/0TIiZDQebbmJLqjJtZW8BsO/oMQq5GjXApRh91rnWeYAflX/zjVvrnDKePq3KtV4kacg9k88JxBRwKkTSCnXoTMwhNPki8V9b7zobuhyEYjWtqB7olj8OMzerOphsaEx9VJgJz7GkGruJYDcMoueJPA7Pe2yu7Ihl4Vtb/of0HUCnD5koSQuJ/yc4m1W0h1w5QV1FCrDC2Z+hzrDV8tVDaN0fhX/Q69ias5Dd1UEAsidr3BiPC0b4nq57EeuW+df67T+H+lCnAzZdPs4iq6LD9suETna7yxvbIgD9B2Bbvxb81jX3msmGmWQ1keG35VA5aAvxfR63tcN7UgRUAV+eBUW6LLhDMpOMtscET3qQo6RJzYGT7tVJOv3e0N4ODTHZeuUBnJRkwMPKECeFKnDLRiuCr95MWYyG5yooQcomJgmgSJfiZ5KkozVv/dmoVTYFh5i/p5aRX+
 vDaWUiM8
 Lm7X9ICADoXjPvKg2FaQSvTCd8KZgLdcRiRowpAojCS6CmG2VzF/jDllPsvJIMtNniiA6clsW3FEBf7D9aYtvFCI4pvy7sttDzfz94G/Ug/r3y/eMKdPoFzG0cFW5toSvAmieXiTGaaQuBelHzVf1HTRzyqnTMpFxNEXvxDo/0xShEp1wNrG49iRM8quTnqudB9LoghzwGrN3yNpg+GdYp4VwoE2l081M/5by0Em1uCorIDEyPunRe9cFkEXs8Jv1at8goPFJtdDulfvXBgy6kDiWoqby2npUQjK2g8QppBuSUuuVAq3kUe7j/ZL1T68PbLIEVfLY00/p5Eeim7ykfwVhrJPh+3YkB07n9Q+sSb+RMQgBDEoisqBlXS3EALTvj+HS+G2uK1e/eReNKibMqoxm/hOrgJzL1U0e4Yhb89QuBddO1flFihyHXFXFaSYfCZJaoe5BS1vm0qcG0eKxHi4Q0sbF4vp5SS8D890CtiWqe0WA66H9NaCt9TfG/qi3v9DJ8oivQYthhWxKM5g4LAPIpgwYmlR1COCQKo9uDG2eVwnN9OTDfzBrJLP3eH7gBCaj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend empty-area tests to cover reusing states across leaves, reverse
resume from low offsets, intra-leaf rewinds, cyclic wraps back to 0, and
paused or error maple states.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/test_maple_tree.c | 139 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 139 insertions(+)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index 36b315a6811d6..5218b9e02651d 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -56,6 +56,13 @@ atomic_t maple_tree_tests_passed;
 #define cond_resched()			do {} while (0)
 #endif
 
+#define mas_is_ptr(x)		((x)->status == ma_root)
+#define mas_is_start(x)		((x)->status == ma_start)
+#define mas_set_err(x, err)	do {					\
+		struct ma_state *__mas = (x);				\
+		__mas->node = MA_ERROR(err);				\
+		__mas->status = ma_error;				\
+	} while (0)
 #define mas_is_none(x)		((x)->status == ma_none)
 #define mas_is_overflow(x)	((x)->status == ma_overflow)
 #define mas_is_underflow(x)	((x)->status == ma_underflow)
@@ -3875,6 +3882,136 @@ static noinline void __init check_rev_gap_first(struct maple_tree *mt)
 	mtree_unlock(mt);
 }
 
+static noinline void __init check_empty_area_rev_resume(struct maple_tree *mt,
+							unsigned int flags)
+{
+	MA_STATE(mas, mt, 0, 0);
+	unsigned long loc, next;
+	int i;
+
+	mt_init_flags(mt, flags);
+	for (i = 0; i < 120; i++) {
+		if (i == 5 || i == 31)
+			continue;
+		MT_BUG_ON(mt, mtree_store(mt, i * 2, xa_mk_value(i + 1),
+					  GFP_KERNEL));
+	}
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_empty_area_rev(&mas, 0, 62, 1) != 0);
+	MT_BUG_ON(mt, mas.index != 62 || mas.last != 62);
+	MT_BUG_ON(mt, mas_empty_area_rev(&mas, 0, mas.index - 1, 1) != 0);
+	MT_BUG_ON(mt, mas.index != 61 || mas.last != 61);
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+
+	mt_init_flags(mt, flags);
+	for (i = 0; i < 60; i++)
+		MT_BUG_ON(mt, mtree_store(mt, i * 2, xa_mk_value(i + 1),
+					  GFP_KERNEL));
+	mas_reset(&mas);
+	mas_set(&mas, 10);
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_walk(&mas) != xa_mk_value(6));
+	MT_BUG_ON(mt, mas_empty_area_rev(&mas, 0, 9, 1) != 0);
+	MT_BUG_ON(mt, mas.index != 9 || mas.last != 9);
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+
+	mt_init_flags(mt, flags);
+	MT_BUG_ON(mt, mtree_store_range(mt, 2, 10, xa_mk_value(1),
+					GFP_KERNEL));
+	MT_BUG_ON(mt, mtree_store_range(mt, 20, 30, xa_mk_value(2),
+					GFP_KERNEL));
+	mas_reset(&mas);
+	mas_set(&mas, 2);
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_walk(&mas) != xa_mk_value(1));
+	MT_BUG_ON(mt, mas_empty_area_rev(&mas, 0, 1, 1) != 0);
+	MT_BUG_ON(mt, mas.index != 1 || mas.last != 1);
+
+	/* Paused and error states. */
+	mas_pause(&mas);
+	MT_BUG_ON(mt, mas_empty_area(&mas, 0, 100, 1) != 0 || mas.index != 0);
+	mas_pause(&mas);
+	MT_BUG_ON(mt, mas_empty_area_rev(&mas, 0, 100, 1) != 0 ||
+		  mas.index != 100);
+	mas_set_err(&mas, -ENOMEM);
+	MT_BUG_ON(mt, mas_empty_area(&mas, 0, 100, 1) != -ENOMEM);
+	mas_set_err(&mas, -ENOMEM);
+	MT_BUG_ON(mt, mas_empty_area_rev(&mas, 0, 100, 1) != -ENOMEM);
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+
+	mt_init_flags(mt, flags);
+	for (i = 0; i < 4; i++)
+		MT_BUG_ON(mt, mtree_store_range(mt, 2 + i * 10, 6 + i * 10,
+						xa_mk_value(i + 1),
+						GFP_KERNEL));
+	mas_reset(&mas);
+	mas_set(&mas, 32);
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_walk(&mas) != xa_mk_value(4));
+	MT_BUG_ON(mt, mas_empty_area(&mas, 0, 20, 1) != 0 || mas.index != 0);
+	mtree_unlock(mt);
+
+	MT_BUG_ON(mt, mtree_store_range(mt, 0, 25, xa_mk_value(10),
+					GFP_KERNEL));
+	mas_reset(&mas);
+	mas_set(&mas, 32);
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_walk(&mas) != xa_mk_value(4));
+	MT_BUG_ON(mt, mas_empty_area(&mas, 0, 20, 1) != -EBUSY);
+	mas_reset(&mas);
+	mas_set(&mas, 27);
+	MT_BUG_ON(mt, !!mas_walk(&mas));
+	MT_BUG_ON(mt, mas_empty_area_rev(&mas, 0, 60, 5) != 0);
+	MT_BUG_ON(mt, mas.index != 56 || mas.last != 60);
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+
+	mt_init_flags(mt, flags);
+	MT_BUG_ON(mt, mtree_store_range(mt, 2, 10, xa_mk_value(1), GFP_KERNEL));
+	MT_BUG_ON(mt, mtree_store_range(mt, 20, ULONG_MAX - 2, xa_mk_value(2),
+					GFP_KERNEL));
+	MT_BUG_ON(mt, mtree_store_range(mt, ULONG_MAX - 1, ULONG_MAX - 1,
+					xa_mk_value(3), GFP_KERNEL));
+	next = ULONG_MAX - 1;
+	mas_reset(&mas);
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_alloc_cyclic(&mas, &loc, xa_mk_value(4), 0,
+				       ULONG_MAX, &next, GFP_KERNEL) != 0);
+	MT_BUG_ON(mt, loc != ULONG_MAX || next != 0);
+	MT_BUG_ON(mt, mas_alloc_cyclic(&mas, &loc, xa_mk_value(5), 0,
+				       ULONG_MAX, &next, GFP_KERNEL) != 1);
+	MT_BUG_ON(mt, loc != 0 || next != 1);
+	mtree_unlock(mt);
+	mt_validate(mt);
+	mtree_destroy(mt);
+
+	mt_init_flags(mt, flags);
+	for (i = 0; i < 40; i++)
+		MT_BUG_ON(mt, mtree_store_range(mt, 100 + i * 10,
+						100 + i * 10 + 4,
+						xa_mk_value(i + 1),
+						GFP_KERNEL));
+	MT_BUG_ON(mt, mtree_store_range(mt, 1000, ULONG_MAX - 2,
+					xa_mk_value(900), GFP_KERNEL));
+	MT_BUG_ON(mt, mtree_store_range(mt, ULONG_MAX - 1, ULONG_MAX - 1,
+					xa_mk_value(901), GFP_KERNEL));
+	next = ULONG_MAX - 1;
+	mas_reset(&mas);
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_alloc_cyclic(&mas, &loc, xa_mk_value(902), 0,
+				       ULONG_MAX, &next, GFP_KERNEL) != 0);
+	MT_BUG_ON(mt, loc != ULONG_MAX || next != 0);
+	MT_BUG_ON(mt, mas_alloc_cyclic(&mas, &loc, xa_mk_value(903), 0,
+				       ULONG_MAX, &next, GFP_KERNEL) != 1);
+	MT_BUG_ON(mt, loc != 0 || next != 1);
+	mtree_unlock(mt);
+	mt_validate(mt);
+	mtree_destroy(mt);
+}
+
 static noinline void __init check_empty_area_resume(struct maple_tree *mt)
 {
 	unsigned long i, loc, next = 0;
@@ -4242,6 +4379,8 @@ static int __init maple_tree_seed(void)
 	check_empty_area_resume(&tree);
 	mtree_destroy(&tree);
 
+	check_empty_area_rev_resume(&tree, MT_FLAGS_ALLOC_RANGE);
+
 	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
 	check_rev_gap_first(&tree);
 	mtree_destroy(&tree);
-- 
2.47.3


