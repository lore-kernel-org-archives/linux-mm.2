Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC237606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yNTfNI4g
Received: by kanga.kvack.org (Postfix)
	id 1AFB46B05E7; Mon, 21 Dec 2026 22:18:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 161666B05E8; Mon, 21 Dec 2026 22:18:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 029266B05E9; Mon, 21 Dec 2026 22:18:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9B6586B05E7
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:38 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EDB771616C7
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:32 +0000 (UTC)
X-FDA: 85570161264.05.4F8927E
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf31.hostedemail.com (Postfix) with ESMTP id 578EE20005
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:31 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=yNTfNI4g;
	spf=pass (imf31.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909511;
	b=e1i9D/XhsecSAodu/YKTYduAhquBGkM0YeFboniJzdAbu1LFsIT92AE+QMl6KUEITSWHTa
	noDDqyqXwj4GwnKzSsYRiAb7q2uDtMYwi6+y0ukp7akwsDwBtVaXjIYaLIz7TauL/H7W8E
	IfntiN63b0x1QEDbNMN8RmV5oZyRxxs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909511;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LS6S8w2HpfYOrMKIF0Yuy0Op2B5Afb4P0Sbd1BFrxdU=;
	b=uQWdxJf+AiMl/79abB9GlcDkU7NQGc+d/ZeQ31hFHJ8EQt939Y+J9CWmynwqazug6kNfJZ
	Gh/qmI0JG8ss3HVl18dj6b699lFI1Nw7G2k7J2j9zywXAXtk6HlfcEJ03bLwAoneps6jJ3
	S93Cff8mvQb7NpeiagcyV8/0ytaftOo=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=yNTfNI4g;
	spf=pass (imf31.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=LS6S8w2HpfYOrMKIF0Yuy0Op2B5Afb4P0Sbd1BFrxdU=; b=yNTfNI4gEfVX4msswGSz2c596H
	ndEo5RJyyluhtlnN+Cga4dN7/uKz9hOn2DE5nlD5nvyA9uSERHj8T0xOx4vtclwFRtmfkmt1rZylM
	VWJZi8GGM4eJRB5+cwczAGN2yCyA52ynkuyhZCKEfvDryEzAl0vGHIHRjV9GzOD9/tlIYT/dy3Na0
	M+kprlFPJOn31Dd8Vu3g9pMiuFn5Rq/mqmZx2IvOZjbKgSQCucFNAcRvEh/Ch4cR+p4rTfFI+x6ao
	o4x2iO4iIFidGQSeuF1U8tLn4w0aAwwkXs/O7wHE3VwfbLNeVyvwmo7JzsXrKSEvv1VkRdJcru0Gy
	JQvB5sug==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOU-00000009YrX-16D4;
	Tue, 22 Dec 2026 03:18:30 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 45/45] maple_tree: optimise mtree_load() and iterator entry paths
Date: Mon, 21 Dec 2026 22:16:37 -0500
Message-ID: <20261222031645.121343-46-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 578EE20005
X-Rspam-User:
X-Stat-Signature: mimy5bzsrfr3wup3s1kj15ufda7ng8du
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909511-848205
X-HE-Meta: U2FsdGVkX1+fa3yLajaDczkQ+nlFtRqeykhj5q8rq9UIGW1IZDdyJHZYa7Ajw9TrnsTMNlhchT/OowLojIvkladCrPikIfa5tJUxZzRcKF1I8OiihxFcNNI7pAcuNwUChIFyCMmSmiKEYVUuTEvYthZ5WWa6B2oWB7Hoy6cxi7WNNKqjE1zOLlXEis4w68mk494r7IeafrlG9XDi4ECn2NUfoVC9LiLWZjjUQ4P2R2aIXPb+1zDci9p2+LbP44ZIQSyc2dfiP4Km4WzRr3nbhcDTbhQNZ45YnXYwFgMXlnzzb9ikXZ8JZteBqW1f/8Kt6Z5eBQ6AK5Zb0xjT1/vfivJ7AOVlDdJsfRastTSOzF55AbSpOURTdmmyN2EqzHmFe3QTSYyv4SiO9e1FnDEvaIzx2r30qem/KEHT7EQ64t7m3499JxVRHtoi1kVAOkKteRo+b5es2IveQCkVtBwah8HsZAKzpeJe3D1Oxr4Swac75T7G3e1Ai53HhDrNvxq9tGNqTmAz27T2jtqMdPm8cCypRLEsrPiepJRGUyRe5KRhV+v+oOkYU1kfXo1aNodofx1W07uDc/zJpg0H+DJ2XFZQq3lfD76Ayh3Pai23dZpzOf+b3qDqNSm88vmP4mV8eraEGQYyV07hZeWBZmz/nfNIP3lUAPMwCV8vfBK5Cnc45dwzI94zeb1BYrWFZp2jAJlcZyDuQncyqx0M9JQ+tnlifNjsAaJHQMl2GeB++1gUOBguJPq1ZTqaZ2ll46Ya6AorSKoKlsoBNaZ1MjY3PQKgVx5caVQdDgJcobJPbYS6gS+qixY4wgDqrjZdD7xgh0uipFM3aobBuc5RvlXJqye3sBNlXJMyRHxqvkO76d9Jy+eeNk8sKjhOnKrrzJVYycT4EBtFNPCFDA5ihOWNMyAd4RoFiYfg20YFQKSM/47MKsGZ6U4i4qGolJiRWhCfhLnsWDt9L3D8BUzo7EK
 /qpMQr1O
 1fusXWdxNwAVP2c+cEG+5sU7mSbKS6BZHfAT4ajTvQsN4kpxSg3AQ8XYGFwv8WQgld2F9IlkvVYSwhnBn0VV27FS7m7d1oNxnXd+W3rBAyKeBFmUYF94KJ7Rcs3sUewZfFZHJblQQsMIB4kUzEwboYOAKoGBfLQAexeYPAwVTaRDB7Bxb21dQ8jYY0cSqBVsZtu/k9MP0XKBSmwGUMgEoioLR3nLzDx8GG4/egIGrDBkvi0lkdukUUyDzaqaRAi40QNS9uHCYR/PYF+3CKzmavhAYXmjH5nj7prAq12vaQPWyRFVRNm0SDnbDbo+shmIrx1FIihFR/vsKB4ao1Kwg8gMOwcVgaVeIzKXcOQIu6FTZnsMoCPsLUCR0pJ+kGZFBlnu8co0+D724ZnPa96IszkZFnzn2BVoRTgrlNxE/39Y2mPJsIJF4S1U7eYnXD8QfT6j9qiapdjFkqiOkPS3o5RB+YRmgdtvYyI2GGXfVLC4j0xKe5ilP+BVrWb0CQyeIOTVP0ylGPMjRxJmItoQxnluCRXpqz6+oryiBM//Vhe6KRqfhgPLZjb8XuWIcBmWsGAko
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Walk mtree_load() directly in registers with ma_lookup_walk() unless
trace_ma_read_enabled() is active, inline the active-node and ma_start
fast paths in mas_{next,prev,find}*() (moving cold setup to
mas_find_slowpath()), inline the !mas_is_err() fast check in
mas_nomem(), and mark cold allocation helpers noinline.

Kernel size on x86_64 (lib/maple_tree.o vs parent):

  Metric (ELF .text)      Before     After     Delta
  GCC 15 total (B)         66315     60405    -5910 (-8.9%)
    mtree_load()             695       421     -274 (-39.4%)
    mas_find()               443       116     -327 (-73.8%)
    mas_find_range()         416       119     -297 (-71.4%)
  Clang 21 total (B)       49185     48689     -496 (-1.0%)

KVM benchmarks on x86_64 (vs parent, 3 interleaved rounds):

  pf_bench (ns)                Before    After    Delta
  pf_read_seq_vma500            543.1    530.5    -2.33%
  pf_read_rand_vma500           558.7    547.5    -2.00%
  pf_read_rand_vma5000          593.9    584.3    -1.61%
  pf_read_rand_vma30000         673.1    659.2    -2.06%
  pf_read_rand_dense5000        588.3    582.3    -1.02%
  pf_read_rand_dense30000       652.5    639.4    -2.01%
  pf_write_rand_vma5000        1047.6   1022.1    -2.44%
  pf_write_rand_vma30000       1376.7   1359.6    -1.24%
  pf_read_2t_vma30000           339.7    335.4    -1.25%
  pf_read_2t_dense30000         330.0    326.6    -1.04%

  init_bench (ns)              Before    After    Delta
  mmap_munmap_clean            1118.1   1099.0    -1.71%
  mmap_munmap_vma50            1134.6   1098.4    -3.19%
  mmap_munmap_vma500           1151.2   1132.2    -1.65%
  mmap_munmap_vma5000          1171.3   1152.1    -1.64%
  mmap_munmap_touch            2541.5   2474.5    -2.64%
  mmap_fixed_replace_clean      558.0    538.6    -3.48%
  mmap_fixed_replace_vma500     569.4    552.5    -2.97%
  mmap_fixed_unmap_clean       1043.0   1016.7    -2.52%
  mmap_fixed_unmap_vma500      1069.4   1047.6    -2.04%
  mmap_fixed_unmap_vma5000     1093.4   1059.1    -3.13%
  mmap_batch_500               1613.9   1560.3    -3.32%
  mmap_fixed_batch_500         1762.5   1719.7    -2.43%

  stress-ng (bogo ops/s)       Before     After   Delta
  mmapfixed                   11311.9   11531.6   +1.94%
  mmapmany                    52913.7   53185.9   +0.51%
  mmapaddr                    98676.3  100042.7   +1.38%
  mmaprandom                 572499.9  569859.6   -0.46%
  mremap                        500.0     510.6   +2.12%
  brk                         94451.8   94451.9   +0.00%

Userspace harness (-O2, 8 interleaved rounds vs parent):

  Benchmark (ns)               Before    After    Delta
  load_2k                       58.24    56.22    -3.46%
  load_100k                    147.59   144.49    -2.10%
  mas_find_5k                   10.09     9.08   -10.01%
  mas_find_range_5k              6.19     5.57   -10.02%
  mas_next_5k                   10.70     8.40   -21.49%
  mas_prev_5k                   10.53     8.54   -18.94%
  mas_find_start_2k             63.37    62.71    -1.03%
  store_exact_nomem             94.98    94.04    -1.00%

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 include/linux/maple_tree.h                    |  18 +-
 lib/maple_tree.c                              | 155 ++++++++++++------
 .../testing/shared/trace/events/maple_tree.h  |   4 +-
 3 files changed, 124 insertions(+), 53 deletions(-)

diff --git a/include/linux/maple_tree.h b/include/linux/maple_tree.h
index fb4a3b41301ca..f6b1f250d2164 100644
--- a/include/linux/maple_tree.h
+++ b/include/linux/maple_tree.h
@@ -577,7 +577,7 @@ int mas_alloc_cyclic(struct ma_state *mas, unsigned long *startp,
 		void *entry, unsigned long range_lo, unsigned long range_hi,
 		unsigned long *next, gfp_t gfp);
 
-bool mas_nomem(struct ma_state *mas, gfp_t gfp);
+bool __mas_nomem(struct ma_state *mas, gfp_t gfp);
 bool mas_nomem_nofail(struct ma_state *mas, unsigned long index,
 		      unsigned long last);
 void mas_pause(struct ma_state *mas);
@@ -619,6 +619,22 @@ static inline bool mas_is_err(struct ma_state *mas)
 	return mas->status == ma_error;
 }
 
+/**
+ * mas_nomem() - Check if there was an error allocating and do the allocation
+ * if necessary.
+ * @mas: The maple state
+ * @gfp: The GFP_FLAGS to use for allocations
+ *
+ * Return: False on no memory.  True otherwise (partial success as well)
+ */
+static inline bool mas_nomem(struct ma_state *mas, gfp_t gfp)
+{
+	if (likely(!mas_is_err(mas)))
+		return false;
+
+	return __mas_nomem(mas, gfp);
+}
+
 /**
  * mas_reset() - Reset a Maple Tree operation state.
  * @mas: Maple Tree operation state.
diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 971c07393506a..f7720da7bfa15 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -1104,7 +1104,7 @@ static __always_inline struct maple_node *mas_pop_node(struct ma_state *mas)
  * @mas: The maple state
  * @gfp: The GFP Flags
  */
-static inline void mas_alloc_nodes(struct ma_state *mas, gfp_t gfp)
+static noinline void mas_alloc_nodes(struct ma_state *mas, gfp_t gfp)
 {
 	if (!mas->node_request)
 		return;
@@ -2843,7 +2843,7 @@ static inline bool rebalance_ascend(struct maple_copy *cp,
  * @mas: The maple state
  * @entry: The entry to store into the tree
  */
-static inline void mas_root_expand(struct ma_state *mas, void *entry)
+static noinline void mas_root_expand(struct ma_state *mas, void *entry)
 {
 	void *contents = mas_root_locked(mas);
 	enum maple_type type = maple_leaf_64;
@@ -3060,25 +3060,24 @@ static inline void *mas_state_walk(struct ma_state *mas)
 }
 
 /*
- * mtree_lookup_walk() - Internal quick lookup that does not keep maple state up
+ * ma_lookup_walk() - Internal quick lookup that does not keep maple state up
  * to date.
+ * @mt: The maple tree
+ * @next: The safe decoded root enode
+ * @index: The index to look up
  *
- * @mas: The maple state.
- *
- * Note: Leaves mas in undesirable state.
- * Return: The entry for @mas->index or %NULL on dead node.
+ * Return: The entry for @index, or XA_RETRY_ENTRY on dead node.
  */
-static inline void *mtree_lookup_walk(struct ma_state *mas)
+static __always_inline void *ma_lookup_walk(struct maple_tree *mt,
+		struct maple_enode *next, unsigned long index)
 {
 	unsigned long *pivots;
 	unsigned char offset;
 	struct maple_node *node;
-	struct maple_enode *next;
 	enum maple_type type;
 	void __rcu **slots;
 	unsigned char end;
 
-	next = mas->node;
 	do {
 		node = mte_to_node(next);
 		type = mte_node_type(next);
@@ -3086,21 +3085,17 @@ static inline void *mtree_lookup_walk(struct ma_state *mas)
 		end = mt_pivots[type];
 		offset = 0;
 		do {
-			if (pivots[offset] >= mas->index)
+			if (pivots[offset] >= index)
 				break;
 		} while (++offset < end);
 
 		slots = ma_slots(node, type);
-		next = mt_slot(mas->tree, slots, offset);
+		next = mt_slot(mt, slots, offset);
 		if (unlikely(ma_dead_node(node)))
-			goto dead_node;
+			return XA_RETRY_ENTRY;
 	} while (!ma_is_leaf(type));
 
 	return (void *)next;
-
-dead_node:
-	mas_reset(mas);
-	return NULL;
 }
 
 static inline bool mas_is_whole_tree(const struct ma_state *mas)
@@ -5379,8 +5374,10 @@ void *mas_next(struct ma_state *mas, unsigned long max)
 	void *entry = NULL;
 
 	mas_may_init_lock_check(mas);
-	if (mas_next_setup(mas, max, &entry))
-		return entry;
+	if (unlikely(!mas_is_active(mas) || mas->last >= max)) {
+		if (mas_next_setup(mas, max, &entry))
+			return entry;
+	}
 
 	/* Retries on dead nodes handled by mas_next_slot */
 	return mas_next_slot(mas, max, false);
@@ -5403,8 +5400,10 @@ void *mas_next_range(struct ma_state *mas, unsigned long max)
 	void *entry = NULL;
 
 	mas_may_init_lock_check(mas);
-	if (mas_next_setup(mas, max, &entry))
-		return entry;
+	if (unlikely(!mas_is_active(mas) || mas->last >= max)) {
+		if (mas_next_setup(mas, max, &entry))
+			return entry;
+	}
 
 	/* Retries on dead nodes handled by mas_next_slot */
 	return mas_next_slot(mas, max, true);
@@ -5531,8 +5530,10 @@ void *mas_prev(struct ma_state *mas, unsigned long min)
 	void *entry = NULL;
 
 	mas_may_init_lock_check(mas);
-	if (mas_prev_setup(mas, min, &entry))
-		return entry;
+	if (unlikely(!mas_is_active(mas) || mas->index <= min)) {
+		if (mas_prev_setup(mas, min, &entry))
+			return entry;
+	}
 
 	return mas_prev_slot(mas, min, false);
 }
@@ -5555,8 +5556,10 @@ void *mas_prev_range(struct ma_state *mas, unsigned long min)
 	void *entry = NULL;
 
 	mas_may_init_lock_check(mas);
-	if (mas_prev_setup(mas, min, &entry))
-		return entry;
+	if (unlikely(!mas_is_active(mas) || mas->index <= min)) {
+		if (mas_prev_setup(mas, min, &entry))
+			return entry;
+	}
 
 	return mas_prev_slot(mas, min, true);
 }
@@ -5694,6 +5697,23 @@ static __always_inline bool mas_find_setup(struct ma_state *mas, unsigned long m
 	return true;
 }
 
+static noinline void *mas_find_slowpath(struct ma_state *mas,
+					unsigned long max, bool empty)
+{
+	void *entry = NULL;
+
+	if (mas_find_setup(mas, max, &entry))
+		return entry;
+
+	/* Retries on dead nodes handled by mas_next_slot */
+	entry = mas_next_slot(mas, max, empty);
+	/* Ignore overflow */
+	if (!empty && mas_is_overflow(mas))
+		mas->status = ma_active;
+
+	return entry;
+}
+
 /**
  * mas_find() - On the first call, find the entry at or after mas->index up to
  * %max.  Otherwise, find the entry after mas->index.
@@ -5708,11 +5728,25 @@ static __always_inline bool mas_find_setup(struct ma_state *mas, unsigned long m
  */
 void *mas_find(struct ma_state *mas, unsigned long max)
 {
-	void *entry = NULL;
+	void *entry;
 
 	mas_may_init_lock_check(mas);
-	if (mas_find_setup(mas, max, &entry))
-		return entry;
+	if (likely(mas_is_active(mas))) {
+		if (unlikely(mas->last >= max))
+			return NULL;
+	} else if (likely(mas_is_start(mas))) {
+		if (unlikely(mas->index > max))
+			return NULL;
+		entry = mas_walk(mas);
+		if (entry)
+			return entry;
+		if (unlikely(!mas_is_active(mas)))
+			return NULL;
+		if (unlikely(mas->index == max))
+			return NULL;
+	} else {
+		return mas_find_slowpath(mas, max, false);
+	}
 
 	/* Retries on dead nodes handled by mas_next_slot */
 	entry = mas_next_slot(mas, max, false);
@@ -5738,11 +5772,25 @@ EXPORT_SYMBOL_GPL(mas_find);
  */
 void *mas_find_range(struct ma_state *mas, unsigned long max)
 {
-	void *entry = NULL;
+	void *entry;
 
 	mas_may_init_lock_check(mas);
-	if (mas_find_setup(mas, max, &entry))
-		return entry;
+	if (likely(mas_is_active(mas))) {
+		if (unlikely(mas->last >= max))
+			return NULL;
+	} else if (likely(mas_is_start(mas))) {
+		if (unlikely(mas->index > max))
+			return NULL;
+		entry = mas_walk(mas);
+		if (entry)
+			return entry;
+		if (unlikely(!mas_is_active(mas)))
+			return NULL;
+		if (unlikely(mas->index == max))
+			return NULL;
+	} else {
+		return mas_find_slowpath(mas, max, true);
+	}
 
 	/* Retries on dead nodes handled by mas_next_slot */
 	return mas_next_slot(mas, max, true);
@@ -5944,15 +5992,10 @@ void *mas_erase(struct ma_state *mas)
 }
 EXPORT_SYMBOL_GPL(mas_erase);
 
-/**
- * mas_nomem() - Check if there was an error allocating and do the allocation
- * if necessary.
- *
- * @mas: The maple state
- * @gfp: The GFP_FLAGS to use for allocations
- * Return: False on no memory.  True otherwise (partial success as well)
+/*
+ * __mas_nomem() - Handle -ENOMEM allocation retry for mas_nomem().
  */
-bool mas_nomem(struct ma_state *mas, gfp_t gfp)
+bool __mas_nomem(struct ma_state *mas, gfp_t gfp)
 	__must_hold(mas->tree->ma_lock)
 {
 	if (likely(mas->node != MA_ERROR(-ENOMEM)))
@@ -6028,6 +6071,14 @@ void __init maple_tree_init(void)
 			SLAB_PANIC);
 }
 
+static noinline void mtree_load_trace(const char *fn, struct maple_tree *mt,
+		unsigned long index)
+{
+	MA_STATE(mas, mt, index, index);
+
+	trace_ma_read(fn, &mas);
+}
+
 /**
  * mtree_load() - Load a value stored in a maple tree
  * @mt: The maple tree
@@ -6037,26 +6088,28 @@ void __init maple_tree_init(void)
  */
 void *mtree_load(struct maple_tree *mt, unsigned long index)
 {
-	MA_STATE(mas, mt, index, index);
+	struct maple_enode *root;
 	void *entry;
 
-	trace_ma_read(TP_FCT, &mas);
+	if (unlikely(trace_ma_read_enabled()))
+		mtree_load_trace(TP_FCT, mt, index);
+
 	rcu_read_lock();
 retry:
-	entry = mas_start(&mas);
-	if (unlikely(mas_is_none(&mas)))
-		goto unlock;
-
-	if (unlikely(mas_is_ptr(&mas))) {
-		if (index)
-			entry = NULL;
-
+	root = rcu_dereference_check(mt->ma_root, mt_locked(mt));
+	if (unlikely(!xa_is_node(root))) {
+		entry = index ? NULL : root;
 		goto unlock;
 	}
 
-	entry = mtree_lookup_walk(&mas);
-	if (!entry && unlikely(mas_is_start(&mas)))
+	root = mte_safe_root(root);
+	if (unlikely(ma_dead_node(mte_to_node(root))))
 		goto retry;
+
+	entry = ma_lookup_walk(mt, root, index);
+	if (unlikely(xa_is_retry(entry)))
+		goto retry;
+
 unlock:
 	rcu_read_unlock();
 	if (xa_is_zero(entry))
diff --git a/tools/testing/shared/trace/events/maple_tree.h b/tools/testing/shared/trace/events/maple_tree.h
index 97d0e1ddcf08e..8e449f1212649 100644
--- a/tools/testing/shared/trace/events/maple_tree.h
+++ b/tools/testing/shared/trace/events/maple_tree.h
@@ -1,5 +1,7 @@
 /* SPDX-License-Identifier: GPL-2.0+ */
 
 #define trace_ma_op(a, b) do {} while (0)
-#define trace_ma_read(a, b) do {} while (0)
+#define trace_ma_read(a, b) do { (void)(a); (void)(b); } while (0)
+#define trace_ma_read_enabled() false
+#define tracepoint_string(str) str
 #define trace_ma_write(a, b, c, d) do {} while (0)
-- 
2.47.3


