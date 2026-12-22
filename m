Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77B2B606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ct1A3j9F
Received: by kanga.kvack.org (Postfix)
	id 1D6596B05E6; Mon, 21 Dec 2026 22:18:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1871D6B05E7; Mon, 21 Dec 2026 22:18:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09D076B05E8; Mon, 21 Dec 2026 22:18:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 96D726B05E6
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:35 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0EFE781766
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:24 +0000 (UTC)
X-FDA: 85570160928.21.E1E33A5
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf04.hostedemail.com (Postfix) with ESMTP id 7C4ED4000A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:22 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=Ct1A3j9F;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf04.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909502;
	b=H13UxzfyHWYSL77FHwEsWfKI4XsxTYU9K5v4ZNRDWmK+jUAI+Do8XIBpx5+XLFjct2cdaq
	cakw/p+RFN/YgkUX5oiPeE+m6tCrPn6hOpTVdyI2uZa/4ot67iqPLywTBDwzffiwOp7pGr
	yWS8L2ypVswAShB8dL8+zC+LNZ2x1Fg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909502;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6m1rY+s+kwP5Ru9/4WzaHy5DiftikEqIewHu0UbjqB8=;
	b=ihrJuaGr2suH2hLJFly/Q8qz2cD9kTBeqmqEIwToxvCVGvvBqAIBrmRtD43GoDKYNMdDGc
	J8q8VQAJIyqgMiEQ9LWz53L7UlBlyEAIKhK47Wwaeu03CDeUknscEDDjnWo8T3/gFzw0hl
	sVH7XliLlM1uLqxedpTYP8op0eH3OPs=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=Ct1A3j9F;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf04.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=6m1rY+s+kwP5Ru9/4WzaHy5DiftikEqIewHu0UbjqB8=; b=Ct1A3j9FPCnDZfmAgzQheKHOrG
	ct3n2N8R3X91IDHVcxW/xvLC4IF6VnFFcmTNNvXR3bwhDeo1AcmHuFsqPdW4817OxKgSJUcG+GvND
	QrtxMhYHkwV1OMXS0we1i1OC7SkVyJKYHlL9zyUVlfBQJ6gupKEVA3qVxu6vaSzZI1O/uhBRjwJrT
	/CpmmJStfXlimTgKueIssh2QipPfRf4nQv6QQjIWviMTfwz/t9voPPqz8lYqLRxu+GvBqD6U5jUa+
	ThcVbUpfsx8qA89MrhiCFpup9qVDBPC1HGvizYG4J5dau9IKS9AFXMDnEez1CV+DDEijVCNo5eifL
	GCYmmNJQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOL-00000009Ynu-2I71;
	Tue, 22 Dec 2026 03:18:21 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 41/45] maple_tree: add mas_replace_entry() for in-place replacement
Date: Mon, 21 Dec 2026 22:16:33 -0500
Message-ID: <20261222031645.121343-42-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9kq19cmme768a8c1118itmpdd9d38smr
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7C4ED4000A
X-HE-Tag: 1797909502-440996
X-HE-Meta: U2FsdGVkX1/B0KjXFaW5n4sVoZnMM+enVB/XyBKyTzVWGdN7y0+1U/RC6LWaxGrDtEvb6XqvhfuL6XvdOl/MKZIb4PU5WbiNOD+iUzI38bRp08Z0VTHvpIZOw6ojU9ARSPnHWAxhVdVi//nBXdOU8i18mLJ06nuZ5/ial1V2IXwzBnq+T9w6NI6YjhWOmCboH+I9Szy+f6aYwTJxI4Ub8npvOXy4xkYSv0kcwSZDCywRCoYsJC7TTxjgebgE+z1ywlaf38hvJ53YRZbHTdw54C1GWKIfIAszm9vXhAaYHM279hL2Q+A1CVT9Hwst4EKQfQHMunCp5nI8RhfGF1bX684Neo1Fw36Gz7cdWEymwEr3NYW5rTfjiIpNPTUlLMlCn4Jy9jp8ujhZfuoXvJTL0XViOiUVO+tBFEybqiqx1Cdz6LE0gUqTdlj9mwATlkpkq46kj8M/5M7tBlan3LnBNJgy7e8X4zstwv8Z59hSTLF1+tdhmXBDWqtD4FjxH388w8CU3+nYXpIbWUDZeCRIm+iWQ6fe+HrZywUSlkFa0AGO04NOkT3Bl+E3DxpylfdwIC+EZ3x0zFHc2jbzbutgdS6DPm9c87pbPU3Qbock/y1coOCo/81kl7IVm41TzqZgo36YrfJzf+Si/8NmpdEvG1CBrB3m3eRknitjKm8w1QwYdUY9Whu5n96S4e7Czz8k8/PHUGGGtWMXPvcJYNe4h3yd2sFcIr3q3hQnfwdH1MoW/ywtS1TQ1SEub4S/66NIUrRD/DOlJDLNt3CWbuNWIxtjTA5IXqdesTomo24AxQ6en8f7pP03qvdws2DRNEzxGjCrJnFK5Gaj7Q22vTZEqqzoUhgpHnMFsF+bGqtwDAXrK33Fmz1jx1bjNvHgrHMVC1wCCZF88GXAac1v9FTToxzlxn2jUwZGW3AUbXvRpTn9oT21VS5sSQ+kEF2QVyDCRAdN2ik/0jbk/XTXgv/
 ibg5GA9/
 8KoIVjm9I0wbITOvet3ZNWi2GhVbf/aC36PgQn5I94WBAmdLBOp9ZJc8Gno/lSvmJkGwmenI285u452hXliDnERIKsqojsAm8Q4d0OH1uZFcHWVJB2lY4sfAjnDvoGoxCDkp525JpbBwtvGIjnFvDLwcOGsby9P8ISkcUpCvp//Kjb2lYHAdoflQsEZebsPK9qItawZsb9X0/OwDhSX/xrD+fPd9VG8YiinV3RiaR6FyovYG1EZ6Mr+uSeXkqBO+3RZ2QR19uxRbcqx6cDbqIRJH4BVWrec4lJTI/ra3ZdTh6jYLmtvp8LYY2X06qVzDeA0vOfNXxnzBz36gxtsXH7dgCpUv/6BSbxAt2Slq8i6qYvGRlgLuTLTBCrrSWSdPkk10vVt9axJ/wY7W5yXgqp8U6QocqprLX4EH1S6FiMBvmW9LJA6QmpqdJF1JkOVG4cZVZLsuaiLGuZESI4cy4MiTbEi9qv87ceOTrnzeDkxlnzFN8uns/JEbFBDXR15pENfCUtS4HNJjW6vszLKw/T2M7lx6F13k3mVXCfk9BF+L15AsoIfl60K7GUZGiTJDzJE9I
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During fork, every surviving entry in the duplicated tree is replaced in
place with the new pointer without changing pivots, gaps, or marks.  Add
mas_replace_entry() to update the active slot or root pointer directly
without rewalking in mas_store().

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 include/linux/maple_tree.h |  1 +
 lib/maple_tree.c           | 35 +++++++++++++++++++++++++++++++++++
 lib/test_maple_tree.c      | 19 +++++++------------
 3 files changed, 43 insertions(+), 12 deletions(-)

diff --git a/include/linux/maple_tree.h b/include/linux/maple_tree.h
index f733bbbacada6..fb4a3b41301ca 100644
--- a/include/linux/maple_tree.h
+++ b/include/linux/maple_tree.h
@@ -564,6 +564,7 @@ struct ma_wr_state {
 
 void *mas_walk(struct ma_state *mas);
 void *mas_store(struct ma_state *mas, void *entry);
+void mas_replace_entry(struct ma_state *mas, void *entry);
 void *mas_erase(struct ma_state *mas);
 int mas_store_gfp(struct ma_state *mas, void *entry, gfp_t gfp);
 void mas_store_prealloc(struct ma_state *mas, void *entry);
diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index d89784927b232..847c5b385f5ff 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -5066,6 +5066,41 @@ void *mas_store(struct ma_state *mas, void *entry)
 }
 EXPORT_SYMBOL_GPL(mas_store);
 
+/**
+ * mas_replace_entry() - Replace an existing non-NULL entry in place.
+ * @mas: The maple state, positioned at the entry to replace.
+ * @entry: The new non-NULL entry to store.
+ *
+ * Replaces the non-NULL entry at @mas's current position without changing its
+ * range, gaps, or marks.  The caller must hold the write lock and have @mas
+ * positioned at the existing entry (e.g. from mas_find()).
+ */
+void mas_replace_entry(struct ma_state *mas, void *entry)
+{
+	void __rcu **slots;
+
+	mas_lock_check(mas);
+	trace_ma_write(TP_FCT, mas, 0, entry);
+	if (unlikely(mas_is_ptr(mas))) {
+#ifdef CONFIG_DEBUG_MAPLE_TREE
+		MAS_WARN_ON(mas, !entry || (((unsigned long)entry & 3) == 2));
+#endif
+		rcu_assign_pointer(mas->tree->ma_root, entry);
+		return;
+	}
+
+#ifdef CONFIG_DEBUG_MAPLE_TREE
+	MAS_WARN_ON(mas, !entry || !mas_is_active(mas) ||
+		    !mte_is_leaf(mas->node) || mas->offset > mas->end);
+#endif
+	slots = ma_slots(mas_mn(mas), mte_node_type(mas->node));
+#ifdef CONFIG_DEBUG_MAPLE_TREE
+	MAS_WARN_ON(mas, !mas_slot_locked(mas, slots, mas->offset));
+#endif
+	rcu_assign_pointer(slots[mas->offset], entry);
+}
+EXPORT_SYMBOL_GPL(mas_replace_entry);
+
 /**
  * mas_store_gfp() - Store a value into the tree.
  * @mas: The maple state
diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index 0b157b3f30db1..21c24ab6473de 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -1998,7 +1998,7 @@ static noinline void __init check_forking_dontcopy(struct maple_tree *mt,
 {
 	struct maple_tree src, newmt;
 	struct rw_semaphore src_lock, newmt_lock;
-	void *val, *old;
+	void *val;
 	int i, ret;
 	MA_STATE(mas, &src, 0, 0);
 	MA_STATE(newmas, &newmt, 0, 0);
@@ -2024,9 +2024,7 @@ static noinline void __init check_forking_dontcopy(struct maple_tree *mt,
 			mas_pause(&newmas);
 			continue;
 		}
-		__mas_set_range(&newmas, i * 10, i * 10 + 5);
-		old = mas_store(&newmas, xa_mk_value(i + 1000));
-		MT_BUG_ON(&newmt, old != val);
+		mas_replace_entry(&newmas, xa_mk_value(i + 1000));
 	}
 	mas_destroy(&newmas);
 	mt_validate(&newmt);
@@ -2056,11 +2054,10 @@ static noinline void __init check_forking_dontcopy(struct maple_tree *mt,
 			__mas_set_range(&newmas, i * 10, i * 10 + 5);
 			ret = mas_store_gfp(&newmas, NULL, GFP_KERNEL);
 			MT_BUG_ON(&newmt, ret != 0);
+			mas_pause(&newmas);
 			continue;
 		}
-		__mas_set_range(&newmas, i * 10, i * 10 + 5);
-		old = mas_store(&newmas, xa_mk_value(i + 2000));
-		MT_BUG_ON(&newmt, old != val);
+		mas_replace_entry(&newmas, xa_mk_value(i + 2000));
 	}
 	mas_destroy(&newmas);
 	mt_validate(&newmt);
@@ -2111,8 +2108,7 @@ static noinline void __init check_forking_dontcopy(struct maple_tree *mt,
 			mas_pause(&newmas);
 			continue;
 		}
-		old = mas_store(&newmas, xa_mk_value(i + 500));
-		MT_BUG_ON(&newmt, old != val);
+		mas_replace_entry(&newmas, xa_mk_value(i + 500));
 	}
 	mas_destroy(&newmas);
 	mt_validate(&newmt);
@@ -2146,8 +2142,7 @@ static noinline void __init check_forking_dontcopy(struct maple_tree *mt,
 	mas_set(&newmas, 0);
 	mas_for_each(&newmas, val, ULONG_MAX) {
 		MT_BUG_ON(&newmt, val != xa_mk_value(7));
-		old = mas_store(&newmas, xa_mk_value(42));
-		MT_BUG_ON(&newmt, old != val);
+		mas_replace_entry(&newmas, xa_mk_value(42));
 	}
 	mas_destroy(&newmas);
 	mt_validate(&newmt);
@@ -2192,7 +2187,7 @@ static noinline void __init check_forking(void)
 
 	mas_set(&newmas, 0);
 	mas_for_each(&newmas, val, ULONG_MAX)
-		mas_store(&newmas, val);
+		mas_replace_entry(&newmas, val);
 
 	mas_destroy(&newmas);
 	mas_destroy(&mas);
-- 
2.47.3


