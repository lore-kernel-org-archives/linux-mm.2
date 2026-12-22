Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72D3B606A69F
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ajwp+Bg6
Received: by kanga.kvack.org (Postfix)
	id EA4A16B05B9; Mon, 21 Dec 2026 22:17:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E55546B05BA; Mon, 21 Dec 2026 22:17:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D92DC6B05BB; Mon, 21 Dec 2026 22:17:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B01A46B05B9
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:17 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 08D4FA99D8
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:17 +0000 (UTC)
X-FDA: 85570158114.01.A06CFC0
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf14.hostedemail.com (Postfix) with ESMTP id 83953100010
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:15 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=ajwp+Bg6;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf14.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909435;
	b=F7+nShi2UlS4h01mmBtlKoT9rVZwGyIyPRrr33vDznEKK+pvWGp6/ECIgVmFr0TzUw0Yh5
	UNY3Pnb5oCEBOa5xhzD3gYnqGH8VHN69UZiwgn3JrPUmJJQ/GVI3SV4v3vz1z+5nODK5/A
	+0Rb+VCWSSGR2bPkGYV2OL9Th/TOGtU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909435;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eBd7pFBr0wfIg+Zgj4k69DJtgAnqbtYOQWxO4Sye/Lc=;
	b=L0SebAfYur9kid9lTIoLo61ptqcfa9oNMWtooKgngtlvI4Vwj13mdATii2+R0VcQI6uIsV
	I2VEVI/1vhsZy6Soc2ipofZx/WZiiPHRQspzP8mGXLtr7leYELVBY2FJ50Zjy4QOXZaw2X
	Eid8AW+obRRCtQqr0ssAU8siDvK43Ws=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=ajwp+Bg6;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf14.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=eBd7pFBr0wfIg+Zgj4k69DJtgAnqbtYOQWxO4Sye/Lc=; b=ajwp+Bg6PP3KaOLbamSiKbi8fu
	63yLDjfDV9rAb08uPGwLE4P9xdHDaunWI8yAtbEYoI4cNFUS6oxr2QeX8ZnbudNhC1stp/D5jCtnG
	O55G3NmJDhVJPccbe1+NW7w+Bq0pBMzwGAwp5Bc/7XMMVYsvWrweiR4ubnvjeYAtt8DMd1FxsIxDc
	pdXyg4Nproz+NmQ2M7/Ul5fEFggZ9/umBKrwMp6KZgBj4wjBhhTslDTah1MnXRmk6+GG6Z/fHleLy
	jEtLbR6uw57gULGV9wfvLfDK6+M6YAMZd5CHrn7tQnvqezwKYylvsM7B9bEdM4ygXTxBkAH/8Su5c
	dLA3wIvQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNG-00000009YMZ-1xJ3;
	Tue, 22 Dec 2026 03:17:14 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 09/45] test_maple_tree: test a reverse gap search over the whole space
Date: Mon, 21 Dec 2026 22:16:01 -0500
Message-ID: <20261222031645.121343-10-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: agtr5sauweswkratq68y1j44oh5k464y
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 83953100010
X-HE-Tag: 1797909435-632161
X-HE-Meta: U2FsdGVkX19i/34HP+gnnOpNnAzBkRM2R4AMqg/AEBMnOQBuEjIX3kqEqkTDNjSLEyDx7kYMKyBAhKuPPudBHwcC3EWQ9eyAH9TI85XsFMNdjaj+kKouYrrnNCC+RvhzCcZa8Rkv6fNwGNhx4yRFBtaSbSqOimDx0LX6+GL9zZcQqR22EEJ1CwGnvWj1GwLYSLWsMy9UuLoKIabCfIjKnmV/SlT8lTctF2ySE9Q2EtOFSeVQvW/u2yuMehn9hYzHkGwWAC9+3cCjQBIsVItsUoKEhdO4AirYDhBgxA1CwxJNTlqX0upgMdhFd6IRzABNSQ1Edg+0PEumvj2FzwrDNM6VPpCbeFHNZeOQGe0Se0QOnsytDmtXYl9973ij8d5VQj6Hj2R48X2/obnAQ2MBrJnqMF9rsrw0ty5aZkhoX8yBd4oFQU3NE5ePuByp/aGxc33V3UZ8HblKX5j0uArWwWuym2468R6poJ6Dqhge+tmLAdR0Rzrsi7NBFmJedlIbS9xRAU2oSUw5V0Wx/9CujX3VCkC0QDhTem4OCbiMukhkSS4swHM/51IDoG6PizqvchOFiZK5TwHcMWJZPAUFJg3F6R7Xo44hbAGNhELjJ/BVeHP2WVigMwfhdhx6DAjKNpI11t8QOqMPFZA48OSTiZ0buHhyThVUt/wcSFPPeEy4Gd4PBQYXhbo9G5adzXlG+eA0FxHB3uZvQ4H8LkHByPtjjMPbsnEwY8Hb8vXvKV2aKFDAu7fIiiJEK3rwqJsM3BBUjGwpooS94siVaB29SlLudALsi8DUX4smc3JpwnbSSErBmAhmU5cqf883NHjeunag31Nug8BM/5b2dTOLOS9DMEO/YMSqEgDBj75H2b51Peq2dRWx7GtlH9nMzFtjtLXmAoLSuhYUPopkD0fX7DmPxJpkzZlitXgMcHK0249h59GNqO5/HFBX7rHEvAZFwT9Ef5VqIAMCAgcvdqS
 tPEHQ3X9
 F1qsom6YRTwWwfEEOo94xUtgSkXS041DzYj+ACtGz9dSXvjzaCPsn0n4JDXai6Rj9/itbL13f/++/eR0BM80TrYpi6nt381j9Ug9HxXn9z8z2I/HJtSjUnrdaOqKowQIi1S1buKgq1oiXnAk+lu/UMaR4i4ERLyqTT8LopDWDZDH1UoSF8dbm35hlwLJLeSsf2MpEieGINYxkb/j5And90aI4upcAJ303LRm8FfQdm5bthn+Y0qlQ1ADx27Be4vqyk9pxAfJKKeoHyDd6Repgw1YUIEEugW0PvnSfoQY0dn1r9EwUB8oDqlYiBn6eGUYJZkdi+SA+Hg4lOrSgBY4oU3Ez/vukEt9GxcidYSTV0nwI3URfthOk8XBL9DROfXDzw52rEC+cU5uJNoxzzVvwXE15cQ1dbA9wQZ5C/BQij1zwI7iXo/CgjJZgwB28BdAWCZ8xuW8oN/wxNfwQgPuII6pIRysiyF3OqjmFTKRMSnwgRKg+pR8PNZZ6OpOd7ZDxlusJ3fvWoV/AR3G/7I2NMeWvSBF96kr5HFNtNbWXPOEa2yhQ3byCW871ZO+xy4zjMB4u
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

check_rev_gap_first() fills the top of the space with singletons and asks
for a gap that only exists below them, over the whole space, where the gap
is under the first slot of every node down the path.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/test_maple_tree.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index 499cd24e54781..1c57e8a1484c6 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -3894,6 +3894,30 @@ static noinline void __init check_restart_no_node(struct maple_tree *mt)
 	mt_set_non_kernel(0);
 }
 
+/*
+ * A reverse gap search over the whole space must reach a gap under the root's
+ * first slot, where the window is every index: one more than a long holds.
+ */
+static noinline void __init check_rev_gap_first(struct maple_tree *mt)
+{
+	unsigned long top = ULONG_MAX - 4096, i;
+	unsigned long size = 1UL << (BITS_PER_LONG - 4);
+	MA_STATE(mas, mt, 0, 0);
+
+	for (i = 0; i < 2000; i++)
+		MT_BUG_ON(mt, mtree_store(mt, top + i * 2, xa_mk_value(i),
+					  GFP_KERNEL));
+
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_empty_area_rev(&mas, 0, ULONG_MAX, size));
+	MT_BUG_ON(mt, mas.last != top - 1);
+	MT_BUG_ON(mt, mas.index != top - size);
+	mas_reset(&mas);
+	MT_BUG_ON(mt, mas_empty_area(&mas, 0, ULONG_MAX, size));
+	MT_BUG_ON(mt, mas.index != 0);
+	mtree_unlock(mt);
+}
+
 static noinline void __init check_empty_area_resume(struct maple_tree *mt)
 {
 	unsigned long i, loc, next = 0;
@@ -4218,6 +4242,10 @@ static int __init maple_tree_seed(void)
 	check_empty_area_resume(&tree);
 	mtree_destroy(&tree);
 
+	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
+	check_rev_gap_first(&tree);
+	mtree_destroy(&tree);
+
 #if defined(BENCH)
 skip:
 #endif
-- 
2.47.3


