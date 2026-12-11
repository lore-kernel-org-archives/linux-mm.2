Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6ED0D606A684
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DBchwC/I
Received: by kanga.kvack.org (Postfix)
	id 8E6716B05B5; Thu, 10 Dec 2026 22:00:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D3B86B05B6; Thu, 10 Dec 2026 22:00:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69B816B05B7; Thu, 10 Dec 2026 22:00:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2AE9E6B05B5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:00:56 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8DBACC0908
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:00:55 +0000 (UTC)
X-FDA: 85530200070.01.E8A5761
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by imf27.hostedemail.com (Postfix) with ESMTP id B6E3040013
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:00:53 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="DBchwC/I";
	spf=pass (imf27.hostedemail.com: domain of 3ZGcbawYKCAEtvsfochpphmf.dpnmjovy-nnlwbdl.psh@flex--surenb.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3ZGcbawYKCAEtvsfochpphmf.dpnmjovy-nnlwbdl.psh@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796958053;
	b=tYGgVFT91F/VTGhQ24ma0l9yDTEMGTqHtOpZkcIQRd1lEw2gS7TKNx20fD1g9XbOhrFfOj
	ogR0bbO4oTxAAmtvgR+r6mlBLYgvtq/uFettBrycl0t8j8u/zJ7g695anXVizvAA45bAxU
	7y5+Tt0tzqO2teEQmWofsnJFFhAvEUc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796958053;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1PKtgwJRUUQ88VJ9fLrM/1ZmF3GmGHBSNFRNxkGkwzk=;
	b=JiaHTpToi/1ZNL3QjaVXyZdsylUxiNA0yOrkmWfsWaK7pVelU3LzNMZO9iKNDKtDceJSFa
	hVVHrqhsihM7PIGHxQQ5pBLpnZlzF0DCfYgYmcUOFmxrx4tvrv8XxgkndD+IoVCSDiR/68
	WnvdrqBD2uH82bAUTYhY5ovz2kEqLn4=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="DBchwC/I";
	spf=pass (imf27.hostedemail.com: domain of 3ZGcbawYKCAEtvsfochpphmf.dpnmjovy-nnlwbdl.psh@flex--surenb.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3ZGcbawYKCAEtvsfochpphmf.dpnmjovy-nnlwbdl.psh@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so453264eec.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796958053; x=1797562853; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1PKtgwJRUUQ88VJ9fLrM/1ZmF3GmGHBSNFRNxkGkwzk=;
        b=DBchwC/IoOTmf71gMWDz1U+hnj5jTuxpNkxz8/lyVMV9p1MQNhtKt7F3hVLj6DZcb7
         xTO4nU0pX6zP5n8kem/EZXm/6BfJqBz6zLWqxbv6l8GPuXqA39y3ib0p0eqKOFMjcRHh
         WkkAoTngrsstFiiUbO5kJfgT56KXdUHpQbMLHzAD+Mh20dH7aIhNkDGhCDsVWnaJ5+9e
         ol00GL/L0R84SVgugVjeL0cEF1IlwdEW1nf8P5DI1AqM5BNSEST6ErKBJk8Yg2UeJ/Ly
         6ofl/qiXMNED2524wLeV3hz0dZXMtHrGTaS+7QKG4l0oww0GGUfv9m2vtJjC5LeYTvRp
         Bd/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958053; x=1797562853;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1PKtgwJRUUQ88VJ9fLrM/1ZmF3GmGHBSNFRNxkGkwzk=;
        b=eOuFiuYCHjOiqgTlvTOlKlFdcTEZOdljqn1uDbq/GQmj5S+bIACXohM61F5In0v0ya
         JNYmNov37Mx+NxHNMDbf0wDnAUI0HqaR02wvd9MPrqlRUyUR6BfLa9Q6uo2iy/z/vKnx
         xKaOCArWSxx1AljFnQ02yGiO+96pONRsu3TcerIb1qM+Faxvn/kHeT0v8Ts2Hgv0QTwD
         J7uj6V3DImfqry/mJs+9gN7ZyHgozRq1APOE+F6OPyjZxUJ4+qFucVqb4YXgElVkqZgV
         idtgPqzOCwtnH/i6CyIlLBEscYAzA3zTNz2GMwWATtT4cWtMYd9uEdV1tHh6W2/tvdFH
         Th3w==
X-Forwarded-Encrypted: i=1; AL+hErHWxlDIaUGYDQpDHCbBHNTr64EKt9FgTOfqAiMISHob3BvZ3ufw7gQDjirJGg26am90bYE2zildeg==@kvack.org
X-Gm-Message-State: AB4q+uF02Tqn5V/TuNIa5q4F/Ek0LWKMp1YSFPPew6n573M8lJbMqlLU
	b7aPKTLN/wt6vBL26mCje0JnwYwe9vuzsRg6B+wOVADmPLwfWiVczHZoDLEelnHaXFYAV/uJiTc
	8lcit5g==
X-Received: from dybmh45.prod.google.com ([2002:a05:7301:f2d:b0:386:2134:b328])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:4312:b0:389:cb97:4b9b
 with SMTP id 5a478bee46e88-389e34ca821mr1226641eec.5.1796958052063; Thu, 10
 Dec 2026 19:00:52 -0800 (PST)
Date: Thu, 10 Dec 2026 19:00:41 -0800
In-Reply-To: <20261211030041.2301648-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211030041.2301648-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211030041.2301648-4-surenb@google.com>
Subject: [PATCH v3 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: kj985f6kusu3zbbr4boxozi1ahcqr1sr
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B6E3040013
X-Rspamd-Server: rspam01
X-HE-Tag: 1796958053-35921
X-HE-Meta: U2FsdGVkX18SaXeLDqRuvUOPAVFJHLHWp+ile442wty899eo1N1rjqf8vDpTrNxLdd60CnZ8gmfJ6jj5k5AFELqYI9ZPHJvVFNNhdiXPOjP20cGYQYXnhCFw2M5FmYnigtZh5Gu+zZQqvbnvXpJQgkorSFbXAf+Wf1BwiWPfo+oele/sSotgc7XUx8soejvCE6Jj0Ps4T2lR20s1P8jsSb5HJgy6kM7b4TxB7+sdH39SS4/FGDZkNIZCPowa/r2wqI9fKLTZ2LiNDf7c7qle+r2tF6xQvlsrKQlOYPg55e4QHguJ/tTruPTjBl4am3YMgtrIgEglIYtIl4qBhiJcO0h3OTtxlmYt5sT7No0e6wsaKiuwNeBF6bOfsrHdeLIuOu9ZLv9nJXNxBcyS9XPJoTvY1aLI688ryY31VgyHFZBgt4E37ZMdjSj+pFQHhbogwcWCthWRZilVFk4Hv5MaucCcwF1YOkFWzSUKW/NKc2Y2cSNiH0eiS93m65AaIXHzzJFOacfqKleUEKjz1ClanoBcrRCeYKx1lQ1pTIulnpH1aU5mOKRzVJ083R2C+pXECgTdsZPdhqEUuaX54nnAbnkPIZXkd/G7jrIl9kBXXyULzN2szOrch7Pk14aKEj4DA7xiP21juTpSS9SREzlebuwdQ45Wt4SjhoLSXpEsYfj9SFzahE2N+jpa9+lDxsG6s2vx4qTPVvXNBUylFO24MgAjWF7bKlefHU38MTvjOetiRyLJkFWc2fg2HOCZKPkzy1svodQJxl+8yK5VcM7sBhMTUVQYoY/RvQWiZxwLZudzqV8k9LblYHeEAnZQvF5YaWKJoPgY5Z6TeAT6h100lUjY3znLAmdQXzDcdlmnv809TtwyDwZ8WZR8LG6mBsJ3ID+opZ7S0xYS/EmlDRLqEwgf+p8U+NWc8NlfR6KEGqkHTUG/k8pTpHiiCh0oVi6TlvPkEOxrGc2U9hp/2bw
 nlbBmLPY
 reHg4D3TRo2+xmIMiBXdDPt9CTOjnG2F18NCCOBa1q6wb3EIR+kr6eW6Okj0bF500aLFouAq6ODrtvEpeZd2cG5oUr7Po8mVa16BkSSSigYy7k0B810u34rW5Arz7qzfYMe4eEJ1bbLV9QFAHLcOns7p24lCfq1wtK79LO350qAFvYTgaK354+GL+TAbdZja2AhyaKN5Iwq/bBPbDncpg/xXCMr/MEgTUpHorizEYcFCV1ExZ+oM4jhuDzMNhkx0X+jynEUQBjGWCQNc2axys9IMUxEGC3y3a3PFhvwPqSgiTd/chvZjU3wGzj27rlJHlxDrAPrUYswwCUbUg9q+NtllcxpurqEhKZpqJxuJiq2ThzuLf/SDvprbTbcK7hOb+QkGp8RFhks64mMojCHADBEU+s+NRqILbQoU+y2HKOsw6VUS6mpFLTV/UL+myiYV8fnGZ6hYtDxBvMevJMz8yPEtqcfJpR5qSyIu/SRZxkhMq5/smA17TjTiHLJP4ZkY0IusmpTSjrzUawSUtzWFB9Tfu30ffG8DqOPT/WxsQqDGuovyK1j4pm8chbNxKPKvqlT5cvLrqry287zJn7n+PC3AGcpWFuXLQGcJdUoTmLBsrra7c96EG+A0ET3ri5Wwudw1q1svNnN2714wcpiRv1V5RjlwUAPOEmmBUdZLCD9TKbwfjSit0Hjnl6pdGGw6lgJHOpzGWVtkm5/KLm0GudnBAJzzwH0z60lW92JotO/VP806K8lRgXaGID0oRbvjaXOpwo+NYvuvAg/pI9nTkmcn+eHdHul35OplwoNNNbmCON/Q554Caxdv9Xy7isG9jtNqOkum+DmP2g4xyGtpXkXhgetK9kmUPCLUd784LNze8GlSz2UFstQ5RFg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_MEM_ALLOC_PROFILING=y, __show_mem() reports the top memory
allocation tags. __show_mem() can be reached from any context, including
hardirq, NMI and panic, and the locking used for the report is not safe
in all of them:

1. __show_mem() takes mem_alloc_profiling_spinlock with spin_trylock().
   On PREEMPT_RT spinlock_t is based on rtmutex and must not be acquired,
   even with a trylock, from hardirq or NMI context.

2. alloc_tag_top_users() takes alloc_tag_cttype->mod_lock with
   down_read_trylock() and drops it with up_read(). The trylock never
   blocks, but if a writer (module load/unload) queues up in the
   meantime, up_read() has to take the rwsem's wait_lock and wake the
   writer, which takes scheduler locks. From NMI this can deadlock if
   the NMI interrupted a holder of one of those locks, and during panic
   such a holder might have been stopped on another CPU. On PREEMPT_RT,
   __rwbase_read_unlock() additionally uses raw_spin_lock_irq() and
   raw_spin_unlock_irq(), enabling interrupts for a caller which had
   them disabled.

3. alloc_tag_top_users() drops alloc_tag_cttype->mod_lock before
   returning raw struct codetag pointers to __show_mem(). Once the lock
   is dropped, a concurrent module unload can free and NULL tag->counters
   (and reuse the vm_module_tags slot) before __show_mem() calls
   alloc_tag_read().

Replace alloc_tag_top_users() and the printing loop in __show_mem() with
alloc_tag_show_top_users(), keeping alloc_tag_cttype->mod_lock held
across both tag collection and printing. This prevents concurrent
module unloads until reporting completes.

Replace mem_alloc_profiling_spinlock with an atomic flag, which is safe
in every context.

Skip the report instead of trylocking the alloc_tag_cttype->mod_lock
when dropping the lock would not be safe: in NMI, during panic, and on
PREEMPT_RT in hardirq context or with interrupts disabled.

As a result the "Memory allocations" section is no longer printed by
__show_mem() calls made from those contexts. Reports printed on OOM are
not affected, including with panic_on_oom, since dump_header() runs
before panic().

Fixes: 8147bc15b409 ("mm/show_mem: add trylock while printing alloc info")
Fixes: 1438d349d16b ("lib: add memory allocations report in show_mem()")
Closes: https://sashiko.dev/#/bug/linux-852c758c-0935-4ef7-b76a-6a9c8cd55b2a
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 include/linux/alloc_tag.h |  8 +---
 mm/alloc_tag.c            | 98 ++++++++++++++++++++++++++++++++++-----
 mm/show_mem.c             | 35 +-------------
 3 files changed, 91 insertions(+), 50 deletions(-)

diff --git a/include/linux/alloc_tag.h b/include/linux/alloc_tag.h
index a13104ece95e..16a9c15b9196 100644
--- a/include/linux/alloc_tag.h
+++ b/include/linux/alloc_tag.h
@@ -77,12 +77,7 @@ static inline void set_codetag_empty(union codetag_ref *ref)
 
 #ifdef CONFIG_MEM_ALLOC_PROFILING
 
-struct codetag_bytes {
-	struct codetag *ct;
-	s64 bytes;
-};
-
-size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sleep);
+void alloc_tag_show_top_users(void);
 
 static inline struct alloc_tag *ct_to_alloc_tag(struct codetag *ct)
 {
@@ -289,6 +284,7 @@ static inline void alloc_tag_sub(union codetag_ref *ref, size_t bytes, const voi
 #else /* CONFIG_MEM_ALLOC_PROFILING */
 
 #define DEFINE_ALLOC_TAG(_alloc_tag)
+static inline void alloc_tag_show_top_users(void) {}
 static inline bool mem_alloc_profiling_enabled(void) { return false; }
 static inline bool mem_alloc_profiling_permanently_disabled(void) { return true; }
 static inline void alloc_tag_add(union codetag_ref *ref, struct alloc_tag *tag,
diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index 7c12053445fe..5483b7439cf9 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -6,6 +6,8 @@
 #include <linux/kallsyms.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/panic.h>
+#include <linux/preempt.h>
 #include <linux/compat.h>
 #include <linux/page_ext.h>
 #include <linux/pgalloc_tag.h>
@@ -14,6 +16,7 @@
 #include <linux/seq_buf.h>
 #include <linux/seq_file.h>
 #include <linux/string_choices.h>
+#include <linux/string_helpers.h>
 #include <linux/vmalloc.h>
 #include <linux/kmemleak.h>
 #include <uapi/linux/alloc_tag.h>
@@ -610,27 +613,51 @@ void alloc_tag_trace_mem_free(const void *ptr, struct alloc_tag *tag,
 }
 EXPORT_SYMBOL(alloc_tag_trace_mem_free);
 
-size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sleep)
+/*
+ * Trylocking the module list never blocks, but unlocking it can: if a writer
+ * queued up after a successful trylock, up_read() has to take the rwsem's
+ * wait_lock to wake the writer.
+ */
+static bool alloc_tag_can_trylock_module_list(void)
+{
+	/*
+	 * Not safe from NMI (might have interrupted the lock holder).
+	 * Not safe during panic (the lock holder might have been stopped
+	 * on another CPU).
+	 */
+	if (in_nmi() || panic_in_progress())
+		return false;
+
+	/*
+	 * On PREEMPT_RT the unlock slow path uses raw_spin_lock_irq() and
+	 * raw_spin_unlock_irq() which would enable interrupts unconditionally.
+	 */
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && (in_hardirq() || irqs_disabled()))
+		return false;
+
+	return true;
+}
+
+struct codetag_bytes {
+	struct codetag *ct;
+	s64 bytes;
+	u64 calls;
+};
+
+static size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count)
 {
 	struct codetag_iterator iter;
 	struct codetag *ct;
 	struct codetag_bytes n;
 	unsigned int i, nr = 0;
 
-	if (IS_ERR_OR_NULL(alloc_tag_cttype))
-		return 0;
-
-	if (can_sleep)
-		codetag_lock_module_list(alloc_tag_cttype);
-	else if (!codetag_trylock_module_list(alloc_tag_cttype))
-		return 0;
-
 	iter = codetag_get_ct_iter(alloc_tag_cttype);
 	while ((ct = codetag_next_ct(&iter))) {
 		struct alloc_tag_counters counter = alloc_tag_read(ct_to_alloc_tag(ct));
 
 		n.ct	= ct;
 		n.bytes = counter.bytes;
+		n.calls = counter.calls;
 
 		for (i = 0; i < nr; i++)
 			if (n.bytes > tags[i].bytes)
@@ -646,11 +673,60 @@ size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sl
 		}
 	}
 
-	codetag_unlock_module_list(alloc_tag_cttype);
-
 	return nr;
 }
 
+void alloc_tag_show_top_users(void)
+{
+	/*
+	 * Prevents concurrent reports from interleaving. Use an atomic instead
+	 * of a lock to keep it valid in any context, including hardirq, NMI,
+	 * and on PREEMPT_RT.
+	 */
+	static atomic_t mem_alloc_profiling_busy;
+	struct codetag_bytes tags[10];
+	size_t i, nr;
+
+	if (IS_ERR_OR_NULL(alloc_tag_cttype))
+		return;
+
+	if (!alloc_tag_can_trylock_module_list())
+		return;
+
+	if (atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1))
+		return;
+
+	if (!codetag_trylock_module_list(alloc_tag_cttype))
+		goto out;
+
+	nr = alloc_tag_top_users(tags, ARRAY_SIZE(tags));
+	if (nr) {
+		pr_notice("Memory allocations (profiling is currently turned %s):\n",
+			  mem_alloc_profiling_enabled() ? "on" : "off");
+		for (i = 0; i < nr; i++) {
+			struct codetag *ct = tags[i].ct;
+			char bytes[10];
+
+			string_get_size(tags[i].bytes, 1, STRING_UNITS_2,
+					bytes, sizeof(bytes));
+
+			/* Same as alloc_tag_to_text() but w/o intermediate buffer */
+			if (ct->modname)
+				pr_notice("%12s %8llu %s:%u [%s] func:%s\n",
+					  bytes, tags[i].calls, ct->filename,
+					  ct->lineno, ct->modname, ct->function);
+			else
+				pr_notice("%12s %8llu %s:%u func:%s\n",
+					  bytes, tags[i].calls, ct->filename,
+					  ct->lineno, ct->function);
+		}
+	}
+
+	codetag_unlock_module_list(alloc_tag_cttype);
+out:
+	atomic_set_release(&mem_alloc_profiling_busy, 0);
+}
+
 void pgalloc_tag_split(struct folio *folio, int old_order, int new_order)
 {
 	int i;
diff --git a/mm/show_mem.c b/mm/show_mem.c
index b938cbcd774a..ae85ff955b41 100644
--- a/mm/show_mem.c
+++ b/mm/show_mem.c
@@ -5,6 +5,7 @@
  * Copyright (C) 2008 Johannes Weiner <hannes@saeurebad.de>
  */
 
+#include <linux/alloc_tag.h>
 #include <linux/blkdev.h>
 #include <linux/cma.h>
 #include <linux/cpuset.h>
@@ -432,37 +433,5 @@ void __show_mem(unsigned int filter, const nodemask_t *nodemask,
 #ifdef CONFIG_MEMORY_FAILURE
 	printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned_pages));
 #endif
-#ifdef CONFIG_MEM_ALLOC_PROFILING
-	static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
-
-	if (spin_trylock(&mem_alloc_profiling_spinlock)) {
-		struct codetag_bytes tags[10];
-		size_t i, nr;
-
-		nr = alloc_tag_top_users(tags, ARRAY_SIZE(tags), false);
-		if (nr) {
-			pr_notice("Memory allocations (profiling is currently turned %s):\n",
-				mem_alloc_profiling_enabled() ? "on" : "off");
-			for (i = 0; i < nr; i++) {
-				struct codetag *ct = tags[i].ct;
-				struct alloc_tag *tag = ct_to_alloc_tag(ct);
-				struct alloc_tag_counters counter = alloc_tag_read(tag);
-				char bytes[10];
-
-				string_get_size(counter.bytes, 1, STRING_UNITS_2, bytes, sizeof(bytes));
-
-				/* Same as alloc_tag_to_text() but w/o intermediate buffer */
-				if (ct->modname)
-					pr_notice("%12s %8llu %s:%u [%s] func:%s\n",
-						  bytes, counter.calls, ct->filename,
-						  ct->lineno, ct->modname, ct->function);
-				else
-					pr_notice("%12s %8llu %s:%u func:%s\n",
-						  bytes, counter.calls, ct->filename,
-						  ct->lineno, ct->function);
-			}
-		}
-		spin_unlock(&mem_alloc_profiling_spinlock);
-	}
-#endif
+	alloc_tag_show_top_users();
 }
-- 
2.56.1.987.g2ec0ab4260-goog


