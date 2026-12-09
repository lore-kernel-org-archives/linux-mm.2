Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D492606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWXsZRlZ
Received: by kanga.kvack.org (Postfix)
	id 525286B05B2; Wed,  9 Dec 2026 16:33:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D5EC6B05B3; Wed,  9 Dec 2026 16:33:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3EAF76B05B4; Wed,  9 Dec 2026 16:33:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C645E6B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:33:16 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4175F1C3DDE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:33:16 +0000 (UTC)
X-FDA: 85525745592.29.F1003DF
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	by imf17.hostedemail.com (Postfix) with ESMTP id 8814740014
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:33:14 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fWXsZRlZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of shalasheg@gmail.com designates 209.85.167.54 as permitted sender) smtp.mailfrom=shalasheg@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796851994;
	b=6kVHDkShHKnEFDVvLpuLKXbkBzJZzs2XscBP5oAJtMZA9xCAbvjvicSo+ZIIsLZndBTI+a
	pupqjtcuyvlCo/YuzAJ0qlu4BWuWl7XB9Y+U2uaCjySm6Y+sLWDF2H9R4r9xZk9wZ0B9k+
	nSFNycJF0nqX/K6qnlCulvw4NXvpJkU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796851994;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=dU/1kwN6SJpo35gm6xSiP2ESsFJLV59+djiGMbGpAKA=;
	b=YOw3d4lUt8XuPFd6zVJQ65pIKkLhyyBExyRB693OmB513sOkabCnqw7cJdYZ6S6FT75Ppp
	KjTOF1KIfXtwLy4DrnBaE7QZ1Tvxvd4WAUCZin0Qjk8gd1eE20+qaslzgQq+fXcEJBlJY4
	QEBOL9OpCasWzqZvlgXWJ/LK0FEQcDo=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fWXsZRlZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of shalasheg@gmail.com designates 209.85.167.54 as permitted sender) smtp.mailfrom=shalasheg@gmail.com
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so1149579e87.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 13:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851993; x=1797456793; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dU/1kwN6SJpo35gm6xSiP2ESsFJLV59+djiGMbGpAKA=;
        b=fWXsZRlZF0CYjUTNrGx2WyRHPPlh4HPmfDFaUEPLOuSornSVV5eM/YuESS5NdN3swV
         mQSsdlLt/801rgKpALJlX8MHnBC2C6WYBJ6GJpcVtPZ8o4mGPK7KOYqzosxnJecWYc13
         riLAF81ykUZ+Ico7YyS3g9fftYEZdlT1vixGVa9cu6A+s04ynz/NWsWBCi1vvgDXW6AZ
         8E/CJQsrNKAexHqR4Ngp4fU2UISJ1lCB1baf7iSveX1UkI7HxWhPtfYmCawuTVSs/tti
         1KGrfOKKzOTya9sEkbzuN1RIU/+AFj8kSU/CsQkHtuJ/7QWfsi+l2Vu3YCe65p8cUqev
         0aQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851993; x=1797456793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dU/1kwN6SJpo35gm6xSiP2ESsFJLV59+djiGMbGpAKA=;
        b=Ri3DvzF1R0X80lp/Pssv6LCVk2aZTVmPQR6RRHg5RfB87YJS7+tR+Fyo1mxrz0wpdW
         nP7UijdbeEnP0g87GswzrTXn/zK/z13K5EblWgDLievz4dXuzGkyTsf/obUAu8gnR1rq
         ts7bkaitIzHI6RBBwOwjgKgp/u78J71mGKQYncJj58RAcw+/8j+mIOevAgKM2OABGwkm
         Sj1IKNARTuSeaObpAmPfU2rUbfEuN6hazr6mEkr0Ljimp68PbX8GAVDnhpV0e3ygmUoF
         z7whIrJXSc+LNLppcCPnxaebFA7DkE+0dy/l5cfWp5/nH8n/9VTOjUr8FHUL7LCMuhkw
         sgPQ==
X-Gm-Message-State: AB4q+uHMjE6r2iBGJ0ug83FJ45YMFmUUDwKJNAXb4CSX0jeZFNGnNQiV
	JuNPajbuqY92WafHpP24S8jZ6TdGwWarBJOmR+r4H+HTCp7xTYiT9SxBJa+WoDGZT+3Nw8if
X-Gm-Gg: AZFdTZcZuap8I3y4Bbb5LaIWzTaZJUH/cBk1hoG5Bdc93zPlb/4yBSCu9LDWCIJ4cJo
	Rh5lxlAvDtQh++DuKFdeamMGusu9zGkjh3F07ZaXxpF+VHua+PJA/SmQJgUfNl0IGNsQEauOECM
	1ClyutHkUJqV/ft0xW7hLrDOLZ10RLyXDJqOmmSuHn1w3KJoDWHz3EflaWldToHWPPaex/cm9It
	my6OGZno2fyh5YQL9NLSTlZbDadFIS5Ex6OFMhAYv5OlnN6O61QUEPrbZ2A2qQn9x+iCnLcbsNp
	nv4kTr4e0Me489q5Ikyuw0lUrV7CKxdpuGWhOC6QTW7WCmhZmXUjKNitTOWYnERVs3qk4Mfo1fh
	ptifIt06/DCyow9NtyXX6PEKNX4SMJ7urQ3dIwF53blBRjb3tkU7cuJiAd2D3Mt/BSYxTXTz4HS
	nj+r2niH8U8ISSxky3bqaqkkBHmSOe//dvUOrFs9nMemEs0wggCdp/z6UtCko10vMRfzysjbHyu
	ZUfk33gq2M759orRu5b8FU7ruAKaJTlYOuJJ70pjnI7zLdgxaKP9t7mJdr8VUiSEpJ8il0acsv3
	gQX937d18BRjtZhBHqCwMX2z6kToEoaHeOREN7XZGsjWGnc=
X-Received: by 2002:a05:6512:220b:b0:5bf:aee8:7b4f with SMTP id 2adb3069b0e04-5c3b4b5c8e1mr1088445e87.27.1796851992587;
        Wed, 09 Dec 2026 13:33:12 -0800 (PST)
Received: from pc ([91.223.70.239])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b461863fsm778317e87.62.2026.12.09.13.33.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:33:10 -0800 (PST)
From: Egor Shalashnov <shalasheg@gmail.com>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	linux-kernel@vger.kernel.org,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org
Subject: [PATCH v2] percpu_ref: replace the global switch waitqueue with hashed waitqueues
Date: Thu, 10 Dec 2026 00:30:08 +0300
Message-ID: <20261209213008.695939-1-shalasheg@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 8814740014
X-Stat-Signature: ersm84r9r4irc9y1tpdws3dg3j1j3tsw
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796851994-489793
X-HE-Meta: U2FsdGVkX18pbfwvFxmc7Qmst9TIvcXlZ693T8ACY4TcpllL8aWAH4uK3dCsu4huEl80r21/TL5uiySXojvt8KT1fTxbUimB2+I5LTQqWX6q13CQLrfLl+4WoGp/MzPGxKR6MceslsW6URvUDBFclTziUW3Z+QJz2UvX48/dzu0aewkJsup/ew7I5ljuMejHtpio9cELqWxg4U2GcPcjz1nWx0r3ByuD5qMJVMN1+0bbQITMd3w2LQ04+m+ue8TP/mz/5dXQ+U0q1fDFTda5Res2IclskVSzonwVn1Ue+roCrIjbn6wrFvaZdxlgvkBLJpIEqgHK0AlEnRBqsRtmAV6W6cg5jgNk/1Gc4MjKg6T3E/LWpZr8Khd+/5w/nq2mOzKL78U2DHbOpO/V+ROvPTaIcdVjx8UGD2PkYRXe6N85d924PngI8wUZeZnJH4cz3p7Fqa1g8ilXGSP/bh/jLH7vpsDCmUcygHkKB9DX+bH4gp9BYASq6fDqUnaG6h6QmMAIckpQD6tJNEJE9LjBKPACKVJlXV9xp9hpmJENf41OdgNVeR/O65Q+U+gKiKlITw0nvOR5tVZ4bsbh/hfZEyl5gF5Li0+IWvfhnMdPGfkGVQN6h6iQh6TSk0LPoZiz7ucnJhSWibqEV/kDdTHiUrEL28oHFC7jfMzZdRbZVUImA/w2mLJt2mOfjE9kTl3SUIuPdVQGuZOOVdjsNqqsh/KgclPuMmrHIqf1kPd4Fk5Qv4eI7CY5ZFAfGCZK1IU/T1a6SnqvgcCY7+47XLC8uLDnGDdrEsf0BEtp4DCB6hJGvUwpr9FvMRzEZViB81W39cEzsxjIQk14jyOOp1FR9YaRelyCOBz6Q/Zs1+j2uIBuG+wlvMtwHfwwcXuWZ3wV29XwjIMBz+q3TkBGwmWqEu7B93nQzmmJs3uDCFddmvjzO6nWauCNpPXkmAyY2sU7p1tUstEo6yR7u5ELfdB
 pqlM8X7h
 ng08p4ZxVQzBlwlCHY70EErFEOOTmOZWYn1+N0rNgGoWY0gVjNyQAPeajdJopiRsQ+MQmNMJnEy03AA2jaWndzD0r+GUFG6lt7kA3AKJ934mgEYE7ul2nXbZGs5pHunthiJ9m7LP+/RbisnFj7UdrJvGIbpBU7mXFheoOqGd7Z1utuNc2yGTpmC50xwHKWRa+9VElYLbiTeHfqPJOlkcyQpDvzV2+AUOmkxmdTxlkAmTKqKDMyvoqIXzRtIXQoiC4SMejcngK09SL7wav1TDlUtUG+El6qaKS7T23PnxN0t32IN2J5MunNrcBytZq1ohAA8ol2cl8+WgUXP3VueXCa1a3HbdMWrDM7DQnPX0VaJA/wnLMmH2HNGr+mUK2xM3XBAWdrVyBPcViAHpEorHx5owEaxdoQB3JPrZcmBdm6THcWYJOCxHi+C/O+IP8qFq5PMySfU/iI8MOhH/ecRUFmZOMjCiVZGBcZQuqZfg+6WllhFduzIfyvei67i/Lut0znjR82DBO0WRVHDIUVVqz9DUc5yStX7BDwX3rIsZrBwuZj43wMZzw4ZfDChAkWqVcQKF1mwNY9BUU5MmajM+sM3DzAAKGrBNAcw59bfcxHSa9ff/xXBq5ZosO1b+ophwGrkiyH4N9ALCOzYXYFZy8lSO3nP3VvsQZQ+XMN9/TsVfxd8IGQK7oaqARKTmk2GGuT1QTe/0yNJ2ZaBpol99d3mHh+zhoWVxJ4GlMEDC77lOdKGxESUaqVs1NxyMf2rPx6zF05ugr52HzhxWNeTQ/nTU+5dOmYudjuW4S
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, percpu_ref uses the global percpu_ref_switch_waitq to
wait for mode-switch completion. Concurrent transitions of
independent references contend on the waitqueue's internal
spinlock. Completing one transition also wakes tasks waiting for
unrelated transitions, causing them to recheck their conditions
and go back to sleep.

This patch introduces a separate hashed array of 64 cacheline-separated
waitqueues to reduce both lock contention and unrelated wakeups
without introducing a separate waitqueue for each percpu_ref.

Initialize the waitqueues before cgroup_init_early() from a single
init_waitqueue_head() call site so their locks share a lockdep class.
Use wq_has_sleeper() to avoid locking empty waitqueues.
Publish the confirmation callback's updates with release/acquire ordering.

The issue was noticed while investigating full-volume discard
performance in a thin-provisioning implementation in an out-of-tree
module. Logical regions are processed concurrently, each requiring
its reference to be killed, drained, and reinitialized after
processing discard. Each percpu-to-atomic transition completes with
an RCU callback that calls wake_up_all() on the shared waitqueue,
even when no task is waiting for that reference.

In module-local fio discard benchmarks with 128 jobs, one pinned
to each logical CPU, the earlier 64-lock results and the new
64-lock/64-waitqueue results gave the following completion times
in seconds:

Volume (TB)    Locks64    Locks64+WQ64    Speedup
          1      0.722           0.116      6.24x
          2      1.399           0.207      6.77x
          4      1.471           0.390      3.77x
          8      2.834           0.668      4.24x
         16      4.997           1.312      3.81x
         32      9.467           2.354      4.02x
         64     20.311           4.946      4.11x
        128     40.135           9.532      4.21x
        256     83.590          19.501      4.29x

Signed-off-by: Egor Shalashnov <shalasheg@gmail.com>
---
Changes in v2:
- Replace static waitqueue initialization with early boot
  initialization using init_waitqueue_head() from one call site,
  giving equivalent waitqueue locks a shared lockdep class.
- Initialize the array before cgroup_init_early(), and thus before
  cgroup_init().
- Avoid acquiring the waitqueue lock when the queue is empty using
  wq_has_sleeper().
- Use smp_store_release()/smp_load_acquire() for the switch completion
  condition.

v1:
https://lore.kernel.org/linux-mm/20261207001028.523644-1-shalasheg@gmail.com/

Based on the hashed-lock patch in mm-nonmm-unstable commit 906858fe031c
("percpu_ref: replace the global switch lock with hashed locks").

 include/linux/percpu-refcount.h |  2 ++
 init/main.c                     |  2 ++
 lib/percpu-refcount.c           | 39 ++++++++++++++++++++++++++++-----
 3 files changed, 37 insertions(+), 6 deletions(-)

diff --git a/include/linux/percpu-refcount.h b/include/linux/percpu-refcount.h
index 1e3212e2c827..bff67527c7a2 100644
--- a/include/linux/percpu-refcount.h
+++ b/include/linux/percpu-refcount.h
@@ -51,6 +51,7 @@
 #define _LINUX_PERCPU_REFCOUNT_H
 
 #include <linux/atomic.h>
+#include <linux/init.h>
 #include <linux/percpu.h>
 #include <linux/rcupdate.h>
 #include <linux/types.h>
@@ -118,6 +119,7 @@ struct percpu_ref {
 	struct percpu_ref_data  *data;
 };
 
+void __init percpu_ref_initialize(void);
 int __must_check percpu_ref_init(struct percpu_ref *ref,
 				 percpu_ref_func_t *release, unsigned int flags,
 				 gfp_t gfp);
diff --git a/init/main.c b/init/main.c
index f14780345051..08330274e561 100644
--- a/init/main.c
+++ b/init/main.c
@@ -33,6 +33,7 @@
 #include <linux/console.h>
 #include <linux/nmi.h>
 #include <linux/percpu.h>
+#include <linux/percpu-refcount.h>
 #include <linux/kmod.h>
 #include <linux/kprobes.h>
 #include <linux/kmsan.h>
@@ -1064,6 +1065,7 @@ void start_kernel(void)
 	debug_objects_early_init();
 	init_vmlinux_build_id();
 
+	percpu_ref_initialize();
 	cgroup_init_early();
 
 	local_irq_disable();
diff --git a/lib/percpu-refcount.c b/lib/percpu-refcount.c
index 58089913fda7..1fca0740accb 100644
--- a/lib/percpu-refcount.c
+++ b/lib/percpu-refcount.c
@@ -41,8 +41,10 @@
 
 #ifdef CONFIG_SMP
 #define NR_LOCKS	64
+#define NR_WAITQS	64
 #else
 #define NR_LOCKS	1
+#define NR_WAITQS	1
 #endif
 
 /*
@@ -57,19 +59,39 @@ static struct {
 	},
 };
 
+static struct {
+	wait_queue_head_t waitq;
+} ____cacheline_aligned_in_smp percpu_switch_waitq[NR_WAITQS];
+
+void __init percpu_ref_initialize(void)
+{
+	int i;
+
+	for (i = 0; i < NR_WAITQS; i++)
+		init_waitqueue_head(&percpu_switch_waitq[i].waitq);
+}
+
 #ifdef CONFIG_SMP
 static inline spinlock_t *lock_addr(const struct percpu_ref *ref)
 {
 	return &percpu_switch_lock[hash_ptr(ref, ilog2(NR_LOCKS))].lock;
 }
+
+static inline wait_queue_head_t *waitq_addr(const struct percpu_ref *ref)
+{
+	return &percpu_switch_waitq[hash_ptr(ref, ilog2(NR_WAITQS))].waitq;
+}
 #else
 static inline spinlock_t *lock_addr(const struct percpu_ref *ref)
 {
 	return &percpu_switch_lock[0].lock;
 }
-#endif /* CONFIG_SMP */
 
-static DECLARE_WAIT_QUEUE_HEAD(percpu_ref_switch_waitq);
+static inline wait_queue_head_t *waitq_addr(const struct percpu_ref *ref)
+{
+	return &percpu_switch_waitq[0].waitq;
+}
+#endif /* CONFIG_SMP */
 
 static unsigned long __percpu *percpu_count_ptr(struct percpu_ref *ref)
 {
@@ -185,10 +207,13 @@ static void percpu_ref_call_confirm_rcu(struct rcu_head *rcu)
 	struct percpu_ref_data *data = container_of(rcu,
 			struct percpu_ref_data, rcu);
 	struct percpu_ref *ref = data->ref;
+	wait_queue_head_t *wq = waitq_addr(ref);
 
 	data->confirm_switch(ref);
-	data->confirm_switch = NULL;
-	wake_up_all(&percpu_ref_switch_waitq);
+	/* Publish the confirmation callback's updates to both waiting paths. */
+	smp_store_release(&data->confirm_switch, NULL);
+	if (wq_has_sleeper(wq))
+		wake_up_all(wq);
 
 	if (!data->allow_reinit)
 		__percpu_ref_exit(ref);
@@ -308,7 +333,8 @@ static void __percpu_ref_switch_mode(struct percpu_ref *ref,
 	 * its completion.  If the caller ensures that ATOMIC switching
 	 * isn't in progress, this function can be called from any context.
 	 */
-	wait_event_lock_irq(percpu_ref_switch_waitq, !data->confirm_switch,
+	/* Pairs with the release in percpu_ref_call_confirm_rcu(). */
+	wait_event_lock_irq(*waitq_addr(ref), !smp_load_acquire(&data->confirm_switch),
 			    *lock);
 
 	if (data->force_atomic || percpu_ref_is_dying(ref))
@@ -363,7 +389,8 @@ EXPORT_SYMBOL_GPL(percpu_ref_switch_to_atomic);
 void percpu_ref_switch_to_atomic_sync(struct percpu_ref *ref)
 {
 	percpu_ref_switch_to_atomic(ref, NULL);
-	wait_event(percpu_ref_switch_waitq, !ref->data->confirm_switch);
+	/* Pairs with the release in percpu_ref_call_confirm_rcu(). */
+	wait_event(*waitq_addr(ref), !smp_load_acquire(&ref->data->confirm_switch));
 }
 EXPORT_SYMBOL_GPL(percpu_ref_switch_to_atomic_sync);
 

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
prerequisite-patch-id: 91acb1631a06aa1593751d3423448a8eadf1c10e
-- 
2.54.0


