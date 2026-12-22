Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B522606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qHqywMGb
Received: by kanga.kvack.org (Postfix)
	id B73936B05DE; Mon, 21 Dec 2026 22:18:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B23C46B05DF; Mon, 21 Dec 2026 22:18:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A39F66B05E0; Mon, 21 Dec 2026 22:18:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 02E736B05DE
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:21 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 231B41C54DA
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:20 +0000 (UTC)
X-FDA: 85570160760.22.4855033
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf10.hostedemail.com (Postfix) with ESMTP id 89390C0018
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:18 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=qHqywMGb;
	spf=pass (imf10.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909498;
	b=C6KPoiSyWGMjwiQ6TMhB/8xMeV9opWJV6zoDpSFHidAV4ALklslrhX+0v2lRwuGBd0GRGF
	IlG7nW04dm/haXyShUrSHvqxUWs1Kst/ZABgV+lP6BR8vcnQ4Hlrlnc03JQavyYo5kQ92h
	0CduEdRxN2U48hxWj6y2TswER35IWEg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909498;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v/P1YziLUcSJUTrEXqGssQED0Sdcpoi2XiPKViwA4/U=;
	b=v9ubXpORHcY8J31Qv/RBXnx3tstiZyVkzkSJi9G3MfZrfENkGyvhK5Pov3qcBaF7wz6ugd
	47b/BLLp+TNQS6HQLv0UiRQT5pgYgE7oSH7xpRsR5aEUhXFZiEhxYtKig2zsYwT8nZ1CAI
	S0QmLvQP/irgKi9BPB81uxd3zb2tFXs=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=qHqywMGb;
	spf=pass (imf10.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=v/P1YziLUcSJUTrEXqGssQED0Sdcpoi2XiPKViwA4/U=; b=qHqywMGbHlZd5NIQ0A4fUgUA8B
	Xy9ap4IhDdmavP0ZlZw/suMcPt9xYak2VyukyQxhFtXvYdObXCYI13QWPcwRv0x0n0mzKtfxTkPnj
	9i0bY1NFdxyuXfWeo+qzPj/erite3Xjt05anjtPZ7bX0beWtJ0vth40LzkbN8y2ycmoI4G7Qockf1
	pyOD17JTxBfC96GkVQ1xnFBmRAgHoFZeknn+rnfkzGb0s3/oOzkRtHHhctoc9aIpuBr2vDNb6CVsR
	ANTt8UeuuxFxwkmGwmBzKU07r/krbnErSeK7CieEBN1/fyut9swGqc4A1iQdLKp+OZ8WwvCQ7JrZX
	b7XPZCrg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOH-00000009Yma-22TU;
	Tue, 22 Dec 2026 03:18:17 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 39/45] maple_tree: add VM_DONTCOPY forking tests
Date: Mon, 21 Dec 2026 22:16:31 -0500
Message-ID: <20261222031645.121343-40-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 89390C0018
X-Rspamd-Server: rspam03
X-Stat-Signature: tp7hgztn3ne6tmg7y4rt6ewddf9obg9y
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909498-195950
X-HE-Meta: U2FsdGVkX185cDrKS1EKHkwu6j3k6pea01EOI5wo1O6ZMTRm7GQajw9mm9dtu83IPFKF2VMoywtiGJue4x3DqM4cue+/YmaFQQoeczI0Nk4OFlkqHPze73Hu4vMJJAGywlOEQA0aRhnRMJg31ZaQndsoq+uYLhHPVFinBVl34iGFu0ONSoFzKVUooiU6SlO0f7Nv8qIGyFS42lSe1CXAjlNQSeP8pUyTtqiOJtzIYUWGubD2YLd6eO3hrF27i9KNqZ9YXb+RuiaT+uwNk7OaVghemlf8jc7W7e7uOGjxtbCyeUBWEy4r8k5K1MExp+q4WyHZJqmuFR2DF35nZpUMkw3yB2TZU7QtFhZPQTqepOuUXP/qtft+tnKWjaTMZY9X8FOWtBNymH0z9RAMzSNMW4UU4C+jVTwSOxGjcA1fgrHBlugMYNZ8/OicbXpRs/yYY1k/4FcTiNHwBvLg3d0kth4qk3cdJ067dz+Ff+gdQk9lGBX2SoXYzJsNj/cWMQ1TlAm/X6PSslcF9C0faoSjAv3VqQhD40XL8q6jpi4xwEFZijFTPYhgCPzpJ02QFT4wZFsbAMYeWn9AEyQm+bT3MFxTadSPygT8T5wRRIyj7HhkPu8AA7k5bHhZrhjoZQBolOG0VRZCa041uuVXwPlxN+fYoZHydaf4L7GpgdiHdZ9hMW3rmnSv28fN+JYg2n1OIsNShAQsjfTIvy4teuY02mZQn0kDZFmsm69c+pz8Q77D+5i+QB/QBAxQxrrrV3pUBxzEtblrTtPWMZr9Xtlx2U7olgM/1EqaaG3HgpCct5aoLdpcBgTJ6SOkQBJG838wxGmBmtdUW8f7BqxgCCNuRlIJ5rkOgPZ0UFTvetciW9UJfzKLBKozeZxJWcbwmTLfSG86iLgUn3ED+I0UvJl/OG0qUD7wH70qa+SPYtRox5ActF5z2iGLrJxt/IzP/LM4zabpQk8sTHz4OnXDo/L
 6KLwmNT5
 PitPdVj1bUCx+2jRyLTmM5A7Z6ttN/gYj+cezoIbMJzIFc2x4/jHNI5117LYQ58Ajg1mJMSVnZM+AAUEOCMWsob3/MuwLUn4DyPXIERVKyYDgPnOS1dOC56SECVL3PGj7a/xNjxwibVHta7jaUDQcal6QCcG/KPDHht60NmRoyIy3rGLqkzW0jFe1W9rJaqEsR4hENeNRomoN0SP/Xgf2ACPGR9nextwP8dnNQVpEmUrFeI5iZHpDsKdENiuS5NKmU4HEVHog7/45AoKR/NqV6WoOI0ckQ/mw23Nv3fJfmZjuaULvG9yEw9WTAdWCJWFFne1JPq6ovncfFo1m8Kaxb6JJBajmPitSD2qsMdN8w6rOK5W4eTRUsBXpp6iSAHdPVMntGuzHgOLq38iZaSRZpdkgnNHhwYE5MuBDNIZnvqSlYNz3brtdSo88JGzw47wrTDaD3wcVHCPRuEudoC6BtIc/aqmsrba/tm+ModbQWZMc7DaqfAYEwM+usU+UcC8Tvv056Zqzi+1Y0EisnzrzaiXhd4ehRj7cUhIOX8xd9417Szw8vYw3C0q+JDW1KDCTKFsA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend check_forking() to exercise erasing entries mid-walk across leaves,
root collapse, dense leaf collapse, and single-entry root pointers while
replacing remaining entries with mas_replace_entry().

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/test_maple_tree.c | 176 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 175 insertions(+), 1 deletion(-)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index 2cb24bd8c30f6..0b157b3f30db1 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -1987,6 +1987,177 @@ static noinline void __init bench_mas_prev(struct maple_tree *mt)
 
 }
 #endif
+/*
+ * Simulate dup_mmap() encountering VM_DONTCOPY VMAs: clearing entries mid-walk
+ * with mas_store_gfp(..., NULL, ...) reshapes the duplicated tree (leaf shifts,
+ * rebalances, spanning NULL merges, height collapse, and dense-leaf collapse)
+ * while surviving entries are overwritten in place via mas_store().
+ */
+static noinline void __init check_forking_dontcopy(struct maple_tree *mt,
+						   int nr_entries)
+{
+	struct maple_tree src, newmt;
+	struct rw_semaphore src_lock, newmt_lock;
+	void *val, *old;
+	int i, ret;
+	MA_STATE(mas, &src, 0, 0);
+	MA_STATE(newmas, &newmt, 0, 0);
+
+	init_rwsem(&src_lock);
+	init_rwsem(&newmt_lock);
+
+	/* Clear entries across leaves while replacing survivors in place. */
+	mt_init_flags(&newmt, MT_FLAGS_ALLOC_RANGE | MT_FLAGS_LOCK_EXTERN);
+	mt_set_external_lock(&newmt, &newmt_lock);
+	down_write_nested(&newmt_lock, SINGLE_DEPTH_NESTING);
+
+	ret = __mt_dup(mt, &newmt, GFP_KERNEL);
+	MT_BUG_ON(&newmt, ret != 0);
+
+	mas_set(&newmas, 0);
+	mas_for_each(&newmas, val, ULONG_MAX) {
+		i = xa_to_value(val);
+		if ((i >= 10 && i <= 45) || (i % 3 == 0)) {
+			__mas_set_range(&newmas, i * 10, i * 10 + 5);
+			ret = mas_store_gfp(&newmas, NULL, GFP_KERNEL);
+			MT_BUG_ON(&newmt, ret != 0);
+			mas_pause(&newmas);
+			continue;
+		}
+		__mas_set_range(&newmas, i * 10, i * 10 + 5);
+		old = mas_store(&newmas, xa_mk_value(i + 1000));
+		MT_BUG_ON(&newmt, old != val);
+	}
+	mas_destroy(&newmas);
+	mt_validate(&newmt);
+
+	for (i = 0; i <= nr_entries; i++) {
+		val = mtree_load(&newmt, i * 10);
+		if ((i >= 10 && i <= 45) || (i % 3 == 0))
+			MT_BUG_ON(&newmt, val != NULL);
+		else
+			MT_BUG_ON(&newmt, val != xa_mk_value(i + 1000));
+	}
+	__mt_destroy(&newmt);
+	up_write(&newmt_lock);
+
+	/* Collapse duplicated tree down to a root leaf mid-fork. */
+	mt_init_flags(&newmt, MT_FLAGS_ALLOC_RANGE | MT_FLAGS_LOCK_EXTERN);
+	mt_set_external_lock(&newmt, &newmt_lock);
+	down_write_nested(&newmt_lock, SINGLE_DEPTH_NESTING);
+
+	ret = __mt_dup(mt, &newmt, GFP_KERNEL);
+	MT_BUG_ON(&newmt, ret != 0);
+
+	mas_set(&newmas, 0);
+	mas_for_each(&newmas, val, ULONG_MAX) {
+		i = xa_to_value(val);
+		if (i < nr_entries - 2) {
+			__mas_set_range(&newmas, i * 10, i * 10 + 5);
+			ret = mas_store_gfp(&newmas, NULL, GFP_KERNEL);
+			MT_BUG_ON(&newmt, ret != 0);
+			continue;
+		}
+		__mas_set_range(&newmas, i * 10, i * 10 + 5);
+		old = mas_store(&newmas, xa_mk_value(i + 2000));
+		MT_BUG_ON(&newmt, old != val);
+	}
+	mas_destroy(&newmas);
+	mt_validate(&newmt);
+
+	for (i = 0; i <= nr_entries; i++) {
+		val = mtree_load(&newmt, i * 10);
+		if (i < nr_entries - 2)
+			MT_BUG_ON(&newmt, val != NULL);
+		else
+			MT_BUG_ON(&newmt, val != xa_mk_value(i + 2000));
+	}
+	__mt_destroy(&newmt);
+	up_write(&newmt_lock);
+
+	/* Collapse duplicated range leaf into a dense leaf mid-fork. */
+	mt_init_flags(&src, MT_FLAGS_ALLOC_RANGE | MT_FLAGS_LOCK_EXTERN);
+	mt_set_external_lock(&src, &src_lock);
+	mt_init_flags(&newmt, MT_FLAGS_ALLOC_RANGE | MT_FLAGS_LOCK_EXTERN);
+	mt_set_external_lock(&newmt, &newmt_lock);
+
+	down_write(&src_lock);
+	mas_set_range(&mas, 0, 0);
+	mas_store_gfp(&mas, xa_mk_value(0), GFP_KERNEL);
+	mas_set_range(&mas, 1, 2);
+	mas_store_gfp(&mas, xa_mk_value(1), GFP_KERNEL);
+	for (i = 3; i <= 30; i++) {
+		mas_set_range(&mas, i, i);
+		mas_store_gfp(&mas, xa_mk_value(i), GFP_KERNEL);
+	}
+	mas_set_range(&mas, 31, 35);
+	mas_store_gfp(&mas, xa_mk_value(31), GFP_KERNEL);
+	for (i = 40; i <= 200; i += 10) {
+		mas_set_range(&mas, i, i + 5);
+		mas_store_gfp(&mas, xa_mk_value(i), GFP_KERNEL);
+	}
+	mas_destroy(&mas);
+
+	down_write_nested(&newmt_lock, SINGLE_DEPTH_NESTING);
+	ret = __mt_dup(&src, &newmt, GFP_KERNEL);
+	MT_BUG_ON(&newmt, ret != 0);
+
+	mas_set(&newmas, 0);
+	mas_for_each(&newmas, val, ULONG_MAX) {
+		i = xa_to_value(val);
+		if (i >= 1 && i <= 8) {
+			ret = mas_store_gfp(&newmas, NULL, GFP_KERNEL);
+			MT_BUG_ON(&newmt, ret != 0);
+			mas_pause(&newmas);
+			continue;
+		}
+		old = mas_store(&newmas, xa_mk_value(i + 500));
+		MT_BUG_ON(&newmt, old != val);
+	}
+	mas_destroy(&newmas);
+	mt_validate(&newmt);
+
+	MT_BUG_ON(&newmt, mtree_load(&newmt, 0) != xa_mk_value(500));
+	for (i = 1; i <= 8; i++)
+		MT_BUG_ON(&newmt, mtree_load(&newmt, i) != NULL);
+	for (i = 9; i <= 30; i++)
+		MT_BUG_ON(&newmt, mtree_load(&newmt, i) != xa_mk_value(i + 500));
+	MT_BUG_ON(&newmt, mtree_load(&newmt, 31) != xa_mk_value(531));
+	__mt_destroy(&newmt);
+	__mt_destroy(&src);
+	up_write(&newmt_lock);
+	up_write(&src_lock);
+
+	/* Single-entry [0, 0] root pointer replacement. */
+	mt_init_flags(&src, MT_FLAGS_ALLOC_RANGE | MT_FLAGS_LOCK_EXTERN);
+	mt_set_external_lock(&src, &src_lock);
+	mt_init_flags(&newmt, MT_FLAGS_ALLOC_RANGE | MT_FLAGS_LOCK_EXTERN);
+	mt_set_external_lock(&newmt, &newmt_lock);
+
+	down_write(&src_lock);
+	mas_set_range(&mas, 0, 0);
+	mas_store_gfp(&mas, xa_mk_value(7), GFP_KERNEL);
+	mas_destroy(&mas);
+
+	down_write_nested(&newmt_lock, SINGLE_DEPTH_NESTING);
+	ret = __mt_dup(&src, &newmt, GFP_KERNEL);
+	MT_BUG_ON(&newmt, ret != 0);
+
+	mas_set(&newmas, 0);
+	mas_for_each(&newmas, val, ULONG_MAX) {
+		MT_BUG_ON(&newmt, val != xa_mk_value(7));
+		old = mas_store(&newmas, xa_mk_value(42));
+		MT_BUG_ON(&newmt, old != val);
+	}
+	mas_destroy(&newmas);
+	mt_validate(&newmt);
+	MT_BUG_ON(&newmt, mtree_load(&newmt, 0) != xa_mk_value(42));
+	__mt_destroy(&newmt);
+	__mt_destroy(&src);
+	up_write(&newmt_lock);
+	up_write(&src_lock);
+}
+
 /* check_forking - simulate the kernel forking sequence with the tree. */
 static noinline void __init check_forking(void)
 {
@@ -2027,8 +2198,11 @@ static noinline void __init check_forking(void)
 	mas_destroy(&mas);
 	mt_validate(&newmt);
 	__mt_destroy(&newmt);
-	__mt_destroy(&mt);
 	up_write(&newmt_lock);
+
+	check_forking_dontcopy(&mt, nr_entries);
+
+	__mt_destroy(&mt);
 	up_write(&mt_lock);
 }
 
-- 
2.47.3


