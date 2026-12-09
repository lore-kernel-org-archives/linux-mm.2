Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E55C8606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C6PwWf3z
Received: by kanga.kvack.org (Postfix)
	id 422966B05B5; Tue,  8 Dec 2026 21:02:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3AB1D6B05B7; Tue,  8 Dec 2026 21:02:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E9196B05B8; Tue,  8 Dec 2026 21:02:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 891F56B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:02:41 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 170B8C02CD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:02:41 +0000 (UTC)
X-FDA: 85522795722.02.15BF74A
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by imf08.hostedemail.com (Postfix) with ESMTP id 4FD5E16001E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:02:39 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=C6PwWf3z;
	spf=pass (imf08.hostedemail.com: domain of 3vbYYawYKCOwgifSbPUccUZS.QcaZWbil-aaYjOQY.cfU@flex--surenb.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3vbYYawYKCOwgifSbPUccUZS.QcaZWbil-aaYjOQY.cfU@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796781759;
	b=0rNP4/Jot8bXJfAVl4bl/Mg7wk7bluParb8P3wLs/pIfiJ8VY1EYyFxHiwbJiS1fVXeuD6
	92y7vfZz2QVD6dfTEoxDBxVZ5D5DJHSKO3EkVcdDbhS1n0xFbtnCag1BEs5O6FaNbWNiX3
	peSpZy7xZCBAM+1t2sbYJKEIBkliHBI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796781759;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NhmfakCORLmQQIJVDy358xPVVCn/D1S2p747QL/OMj0=;
	b=W267VcQ5WUGVLSGfCzfmaXtZh4I8QZSr89oG+xpKCUKRBZevhaW10nYACnwnNBw8+EIMzB
	rq/e2dNDc+wjF/fTzSY2cb8bQnWhyKr5xlC7tC720Shf+mQmtnuNgjwXKYQkYUDPu6lP2y
	5ZQJIb0hlg6CrNdN0QKvPJpd1jDIvm0=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=C6PwWf3z;
	spf=pass (imf08.hostedemail.com: domain of 3vbYYawYKCOwgifSbPUccUZS.QcaZWbil-aaYjOQY.cfU@flex--surenb.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3vbYYawYKCOwgifSbPUccUZS.QcaZWbil-aaYjOQY.cfU@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b588e4bd7fso764077c88.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 18:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796781758; x=1797386558; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NhmfakCORLmQQIJVDy358xPVVCn/D1S2p747QL/OMj0=;
        b=C6PwWf3zN+KuhJsdwcFIXDmUITEQM1xTzbLOJnADz9561a45Un0AAozqn+/ui4OW2t
         DJ9VpwFmyGiOP19cMn9DuIw8N5oP92rsYL09VyRbBI8iYH0CDsD5PNxE2uq7jhVu3L5S
         Gf32ukFNHfZhKkBMbKWwtIs18VSO80VMF8SDOZ+Hhh70D1U2ilj+NZY7G2EGxXXCjm40
         EpHUMHNwi55UPPtLDL7OQfo9yKwaTEhTQ0hM0zjL4DzUidqeVy1zujdu2UKZJ/X87+TL
         yHhKhmOOouDkqDigBRuHcIaGqB8RUR7pnGzJ6uvboe8tA82vSw7jZ8xe6f3le39gSvSz
         ZsSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781758; x=1797386558;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NhmfakCORLmQQIJVDy358xPVVCn/D1S2p747QL/OMj0=;
        b=PEMXmNAAR+pVuYKN3PhyRdA7iZGO9MuhaPf3ErDiVy1eJOHwPAVnSydyjkWiY+AKRu
         SqvrXmBdAEgwT28SoRWO2fVzV6x0H9hzR+7aQd61/WBOaw7H9xkyW1GbaTqsLzIRNV4g
         cFTaiS0T0m5RpC59xot/S01qZ7dv4lw0Djs2ow6y10dulV4NZqMDpgo/yNmyleQ9izJM
         avZ7+Sb/zWis3XfZ9y3HOyvJ+YXMD4SWbZ7KXGCmn1DdNZE7k2ZQHzxTEXuCz60VOvbe
         w6gj5zLUi/6Jr0zVtsoZywMZd88AQeWBY4PmGldRqN18YHeoGm8sBghVUSLJJie/vv5C
         4ZbQ==
X-Forwarded-Encrypted: i=1; AL+hErGW3q3HDlCYFxCLSRqFTSFRGYkvXNu3atD0IsKKG9lQ107FT1w2zCBYU5Vq9frDOi2fuTsERa+hUQ==@kvack.org
X-Gm-Message-State: APuU4Z84xIcwoKxY3vErjYeMrMyYLJ14cF9PiUvc1iPFbFP4nia6+KwI
	BF7Mc4cabDzA/kqx2n/rXZTGqkW+pgs0wcm+XAR0vqN6Idxb0IhTJltwLS9XboCnlF/R2ct2kbA
	FaHDYZw==
X-Received: from dlec15-n1.prod.google.com ([2002:a05:701b:428f:10b0:1b3:b4d2:9bba])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:7f13:b0:1b5:3417:9bc9
 with SMTP id a92af1059eb24-1b5fe85f1a3mr968755c88.26.1796781757497; Tue, 08
 Dec 2026 18:02:37 -0800 (PST)
Date: Tue,  8 Dec 2026 18:02:19 -0800
In-Reply-To: <20261209020219.509452-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209020219.509452-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209020219.509452-4-surenb@google.com>
Subject: [PATCH v2 3/3] mm/show_mem: avoid unsafe locking when reporting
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
X-Stat-Signature: kedr8kwfu7ij6d1zjhfnuypiyit6d3dt
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4FD5E16001E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796781759-43338
X-HE-Meta: U2FsdGVkX195XWcIuFv5nWcAk6iDiuMMA4awSinwLOJpahrU6d9cq0KAbJCA03DaHVjIuI5Sw/mF6AfoRoo9DNBCDV+gTPFJTneuHwRcFtR3/Gzlx0epGhoDKRociuwrnyHHCpCs4eHsRR/xxD77pTW9M0pWCpuUiygkwWk0AF+KrmSTrMYID+XuWPIOHWnpJJ6ypjYC4hkPE4hAgv1+Txut3QAGrA+YnfOHNNMYM7bGaZPRdRjaYFxuA6Z3ytR3KR7D2KUsRv8GXK43cl0qKAhwZIFtbfQXlwR3BzxICz2kSAWMZg3Cu37SqoazdnlAvLWVLuNtlOSMPMqNcfazNZhn6q5LpMi+as8mB5a3bfHrvfdWtk74d5WR7dkSTkKTKviP1TQErns0jwTOrn80MPrrY+hsUHzSldx64P4R8ySnhH4PvMC/p7KGNmPC8OKhVec2ODblV7iCtX/xtYnK97LsJc/0gdWW3M+dFygHMPzy9VGpSFtAJQx6/PtGe0Go5h6zYIpvq35a54wBfJ2852VnDMNlLruljb2EN7nP1U9fBkZzQ8UoEAnv1907jizSULS+lNDyhpSxeDtIaEPJJm3KNo5C8seNXyEpsBJMEdJRMN85fbKA+lzG5ggz2ebdYAPcRBJs+zQdN8JCnSrkyeO5ryvUCtn/nsJNLCADwPI2CdRZmziG/WGd/FPZB8tn0/q36eezvrnbBycV6+kYTNHBrrLIlRcwRjUeqBi+tMPlcY12eoMqzzVrRQJLyjQRbnVnsiYTlMu8M2pqGTDJiTu1UemaW87U5tK9fdbOdYmjTZaZ7M8VC3PnJYgFtPpLjxWUbPzVtik8f7ioiuYEX6csUNQGUDeEc7Y93NyUY5FXv46e97VGAGQmAk0eqtKvqh0K5/qZc0f8mxNLmsOQq9vgMX/+JaGCiEggaPWfkl17eQHGm38xq9T0AhJ8EiCw3Bbhiq+P4uMWYvLV8QL
 ugbgYnGf
 aw8QxChrPEDR2HNwtCy4FDnPt3ajiOPLDEIoRjo0CSOzN5C97ABhvPCqNXxOQ3sngdL4kRbGYfxGcgrGR9S7dSFH31n4nVHtcCxgP2v51vVh9NZgJqNs+/nEmQL4GQgLFi5baEaFY77LZEEAZaz80ZtlSkO8iWR+Ok8qkzPD4L7OlO/7GW9TMzFfbOjbZuCmYoeTRYkkvav8tkOU5EyqOvM2spOismYAJs4XR8++cPxks8qJLlNNSETyyBSH5etTatdPRMHs/u52KQ/Bda4MrSPtPMcD6EztPsaYy4Iy/OVSKGDedsut7Rke7ZT/3Ji+gpKzoP/zQkypXK2Y1Wjf92VIECDZA4PbNMqdJl+pM3WdZ6rX5syKMQX7enVOnjbXpqYISQSX+11xAXt6COIzFi4XdCKElNab2YlMyHU8kcg7kDZBYY6lu2NdwR5KPniFRZ3/dId9Uk9qT8izrwMVVMGROkH6T4MishdXpNKGALhDqlgPaXbQLR9Qu7kvi1lp9Ryu9CjAZ6owvOsS5gtlD9L+lUnbnjFLcPy7LO+vYaXziBnwRx8sJ5TID3pTJgBUNLhYbgLJwxvJD4wNZfIrTXeUpbcmuWnVw4kaM+/4Samo3ozhx8MLSB+jjObBajinHB4gZptZdheoybqo70mKrGIgFwxed69b80kEh7pA/f4tNQRYuQzRpwPSP/QQ7O3h1xdBhzyF95n/r/ttmsuvbAzTJfUroC6MdZccv2XN0tTb3kC92wdZtztMjYIsyo79ZzGtEvjmaBHN5CiSpUi/c3fpyjmul95VtwcN06C9QeYD4/SnDSxKLqE8UdzKhg+TordL3wI/uFjtiwKnQR+l2PWSelOdcquoYdE975ws8Ah4p6gc=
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
 mm/alloc_tag.c | 30 +++++++++++++++++++++++++++++-
 mm/show_mem.c  | 11 ++++++++---
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index 7c12053445fe..b04c987f15c4 100644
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
@@ -610,6 +612,31 @@ void alloc_tag_trace_mem_free(const void *ptr, struct alloc_tag *tag,
 }
 EXPORT_SYMBOL(alloc_tag_trace_mem_free);
 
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
 size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sleep)
 {
 	struct codetag_iterator iter;
@@ -622,7 +649,8 @@ size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sl
 
 	if (can_sleep)
 		codetag_lock_module_list(alloc_tag_cttype);
-	else if (!codetag_trylock_module_list(alloc_tag_cttype))
+	else if (!alloc_tag_can_trylock_module_list() ||
+		 !codetag_trylock_module_list(alloc_tag_cttype))
 		return 0;
 
 	iter = codetag_get_ct_iter(alloc_tag_cttype);
diff --git a/mm/show_mem.c b/mm/show_mem.c
index b938cbcd774a..503c94faa0c0 100644
--- a/mm/show_mem.c
+++ b/mm/show_mem.c
@@ -433,9 +433,14 @@ void __show_mem(unsigned int filter, const nodemask_t *nodemask,
 	printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned_pages));
 #endif
 #ifdef CONFIG_MEM_ALLOC_PROFILING
-	static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
+	/*
+	 * Prevents concurrent reports from interleaving. Use an atomic instead
+	 * of a lock to keep it valid in any context, including hardirq, NMI,
+	 * and on PREEMPT_RT.
+	 */
+	static atomic_t mem_alloc_profiling_busy;
 
-	if (spin_trylock(&mem_alloc_profiling_spinlock)) {
+	if (!atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1)) {
 		struct codetag_bytes tags[10];
 		size_t i, nr;
 
@@ -462,7 +467,7 @@ void __show_mem(unsigned int filter, const nodemask_t *nodemask,
 						  ct->lineno, ct->function);
 			}
 		}
-		spin_unlock(&mem_alloc_profiling_spinlock);
+		atomic_set_release(&mem_alloc_profiling_busy, 0);
 	}
 #endif
 }
-- 
2.56.1.987.g2ec0ab4260-goog


