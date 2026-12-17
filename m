Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E636C60A380C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 17:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ark97+7P
Received: by kanga.kvack.org (Postfix)
	id 843046B05B7; Thu, 17 Dec 2026 12:09:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 817F66B05B8; Thu, 17 Dec 2026 12:09:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E2556B05B9; Thu, 17 Dec 2026 12:09:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E2EE26B05B7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:08:59 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5A1CD14029F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:08:59 +0000 (UTC)
X-FDA: 85554109998.11.999A23C
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	by imf04.hostedemail.com (Postfix) with ESMTP id 8DCD44000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:08:57 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ark97+7P;
	spf=pass (imf04.hostedemail.com: domain of 3KBckawkKCEcynwpq3jwppxxpun.lxvurw36-vvt4jlt.x0p@flex--penghuang.bounces.google.com designates 209.85.161.72 as permitted sender) smtp.mailfrom=3KBckawkKCEcynwpq3jwppxxpun.lxvurw36-vvt4jlt.x0p@flex--penghuang.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797527337;
	b=Fc+q/lQhlsSqHGoKWfE75eXpwegDnRRhelRBd9H3yZ1LMH53rzGHcJpQuPry6c87b6yygE
	+mO90nRdwuS/27eRG9LUAgVPuIrKZiEbRRWxLAuemoBUdfEnWPZqkZxaemfeeNY8NsF/WD
	H4UHII+fVzEKYf22HZPoWMAxcHJI3xY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797527337;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nOZCoAD+aGRhu4q7Y1pSNljZ3zRjGWbSX9iohk7/+Zc=;
	b=lx4XVXQEtwwEhDLVw6kE4oHjBWga+zEpWH3pgpglSPoggmG+Q8HiqA/iwuagI3+KEeA/mU
	G2dSKVjGGtalJAq5NPr9Qnyrq+G5777d6OjlRjytlKWur1Ux97Aq3IDDQZ+DsGlMcnp8P5
	lStK7FcVVfSI4xf5J5RNKZV6fe3I01U=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ark97+7P;
	spf=pass (imf04.hostedemail.com: domain of 3KBckawkKCEcynwpq3jwppxxpun.lxvurw36-vvt4jlt.x0p@flex--penghuang.bounces.google.com designates 209.85.161.72 as permitted sender) smtp.mailfrom=3KBckawkKCEcynwpq3jwppxxpun.lxvurw36-vvt4jlt.x0p@flex--penghuang.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-72738a1bea3so705700eaf.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527337; x=1798132137; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nOZCoAD+aGRhu4q7Y1pSNljZ3zRjGWbSX9iohk7/+Zc=;
        b=Ark97+7PBeLhhdImr7HZ/adfNI7s9rtdqZJXKqWtswCfyuI9uzfFuXxg0qq4evWPyJ
         mBcTHBidpa+kv/PX0X1gbZrzkCASqJviao01n74U4qYTKEmFE/qvyS8DUxiNMArbjC+w
         t0pwZ4ior0xpmNbMpvK3/3FKDXWgVHh8o7e5xU5YPfGq2FRBSvvuSxUzEq4uCJBYffQc
         eRo+VL6Ucq2GLXcgiuPCzJ0k1gi7TIlMxCx98WUWHJRyJYktGfJfFFiux+JF5Ug8lfKL
         Ps2xaC2fdb4eQjnV5YacpxWTpP4+y7NLmpWiLSDEGg9Ygsbelz5KHbMAtI7Odk5iuHYo
         EyeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527337; x=1798132137;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOZCoAD+aGRhu4q7Y1pSNljZ3zRjGWbSX9iohk7/+Zc=;
        b=kxCmbS/r+8tUkbNzJ3u1aKd4VuZS4Y6T3C/nK99WIGOEBOdyjfTmuXl6EOGYuLffe5
         3cC2DHBs8eYB6GIqcKpTFAJ7ag3jTpsPCDCic1mK+hRJPfdMyLfkiUSpyeY5YM4Cz0M8
         Qzf4nKsSIg+xax61jurBpejOZX7P3i2TPTJmbRSs1ZUzHTBP22JjwWE2ziOezb2/QgBh
         sVF1430v41At0B42qMli/Bqtn+Ambr4WOl5XWDqHWImds72fFec/R8ecXWYYp3OjmQzR
         R9jg/AR7F1PevCgJ2H5m0NfpxwYOpTMtWr/JVh25aKV10IpydKhtVAGkdNZ7jpPLETIk
         zIww==
X-Forwarded-Encrypted: i=1; AL+hErFpVZ3G4sYbbGzEE2r81b93rr+9h872vzvWUHGRxT6k0EAAaaGv20uNq/+x/sRkrMQ9DRd14+lqyg==@kvack.org
X-Gm-Message-State: AB4q+uF7yB9LJRgupTh0t8nTDEBacRLwjnbzL1c4msKc0NqruA7vZf47
	iJashkvF7h4IoGyygE3/WId7pt5KrJsAZMk6eZaxYix5fdsz9GLdjpoWM6v9uUfvHXXR0mYwiK5
	eJMaXCBGTlO7upfNyjw==
X-Received: from oobhz13-n2.prod.google.com ([2002:a05:6820:4d4d:20b0:71a:ef5f:73d])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a4a:d418:0:b0:714:b51d:f512 with SMTP id 006d021491bc7-725d542ebb0mr1533693eaf.17.1797527336249;
 Thu, 17 Dec 2026 09:08:56 -0800 (PST)
Date: Thu, 17 Dec 2026 09:08:42 -0800
In-Reply-To: <20261217170850.3003141-1-penghuang@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217170850.3003141-4-penghuang@google.com>
Subject: [RFC PATCH v3 3/6] locking/rwsem: Publish the top waiter priority
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-btrfs@vger.kernel.org, Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: f9kkqua3yu8tjquxh36wq6qmzb1aw85j
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8DCD44000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1797527337-356998
X-HE-Meta: U2FsdGVkX1/N3tpw3j63sIdDDh/pn3BJm61Yys7NnSQ7jTY4Lam2vOEO44inpenF+8lhHsir6tk1r2MWILT/BrG3O6jDqv78Bf1Ij7WFPApKoYLLVda7wLMXuVqMY2fC/4/NJX8Xv1ykRyOY3EQ5QBy6Qscj7wem3AIMaXOxtOlOTKWIt8g2laYkhh3rT2OcsQgVQW3f9GZ7TUf5WkM7Uay2/kNqv0Rtifts5evObeKepIYLzanS1WiwFG7o3djRfctGd31mAos4Vio076p84taop7uNC1p+FiUp06kywjMLKOWySRVxESfxI27nsrfhE/OAQ22255LWMkmK/tFdbZqJzak7O3Z5F6Vce03HjhnRSYS5bxl2pzYCcKh9x3q1j0Wd8fm/V1m7t/suF7JiIEe7y1gcq/zfY/2Sj9thB4HFM/PkmO7kcpnyXCTZG7lC35XJsUo4VQFOrqXmyTfnnjJK1BaC9FrUqSiszQhEQ8rJwQYuPHzm1WyWR6ecnQ4fv1ni66XSvyGfLWAW2RajYcj4n7uWkk4OOxyAyS4dnN7iGo/27O5FZUsFPhjTEY62R1ZqlhQDQRSWMR3CHreJ0etrZzxqgmeCGx7yIqW4GG26oNc4NJgrIN58wNEMUBewZdcCUIoz1PgkB0FmnqyCax1Gim/U3EmPeB2L+NqnJ4rk5YMkMK+p5TtZy6TuEOkIr/R3K/kLyESyCY3HDFWFvlX8tsRgZbDGgQ0YGLPHd/p+mCkuMLvyeBwhn0KG12ZqE3Nw04hIAeK+S5OMwYcE7dHaTQjAXGIE5wcQ3wwPPpADyN8JhOXC2LobbTiYmuZupPVkjD+N12686OlSpNfmmaZEVCtnHn/1xQPvFwPyr99KPG7PCbJ2lg1f3coTlLk18wiEi9kawsnRiIAtwjLXs30IpL19VGNu9D3fSsUpB0ilK9rp7AsQP68fuc9qgUAdJ7CqRGsuQkkg2e2O1wt
 EG2VLOgF
 h3VQgQJ9rB9GZAVoJxWiF0/Iwsj1OO15l8U7N75k0rimGyJOtw1fO6MNPYg5FPp1NpAm3RVhWflNUgWBQC2+p5M66nPl3dLbZqaE7dHWNmzU1fxQyH018TUwrrDMQvkLZ3VpulXh/bTzu6nTC66LSZai2meruD96LZGNykLDADBc7URxUTDf1fgrpD/dmuOnV9sowO8FzbTsQ6XDF9BZCh8ezliJOd7ZhWClFS89BroKh7vzyFPb+JKvVtIfolppbx6OevHvpH9a1bFQiESCK3ZsQhOsNoVLoh8EMULAlj/ndndTQl/Q/9/BMevyUbeox5xawsZ+d3uv7DQP9K/B7g0TKO9OTWTcYvskWBlQgHFLwvXg9qh0ElE7wEkt9bP+XRRmB0ZfCBvGEjROSIQAQHrm9nSK4lhBJLYxasgwJ8X1PYmJgfly9t94kwsU3D6oDwRV9g3xatClCAFuBzorHMCbWscizdzy4ymBrjOTsZISPj5sW3DStjf/pM1mVVovNx3PzJuMDcLtBZo4fLgLbAzPS12IHfZUtzAtUMEQ7Ur2AE5dYvauLZn2xXclWGHbFJgTBvTBugkdFXXPNSa4EfiJGd7x1Lxx5UqIpUQes/5F5Q2dNq0gVBRW7ogFrUAUdgvMsLsgIyZWsTGlyJXFyKLAYI5MCI1qOY6YX+4uc3dvzOWQVIOn43sHCUjaNaWE7MRofrMFoslH5iD/apZgecwiIWyMeHEac1zstAc6CN75FO485NnoGJzeuC/5iznCVnOq2sy1Md/EIaAd0YTxosTeAXQKjdprrLH3AIeh249Phm8KZPMkJf49rMffON0gYs6UAJNcS5JF24AM/JrPEC7AQS4igdu7ZaEab
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Holders need to know how urgent their waiters are without walking the
wait list.  Pack the top waiter priority into sem->count bits 3..8
(encoded as MAX_PRIO - prio, 0 = no demand) and expose
rwsem_top_waiter_prio(), shifting the reader count up by one bit so
struct rw_semaphore stays 32 bytes (54 reader bits on 64-bit, 22 on
32-bit).

Each waiter samples its priority before taking wait_lock: RT/DL
waiters cap at MAX_RT_PRIO (nice -20) and SCHED_IDLE waiters ask for
no boost.  The field is maintained under wait_lock alongside existing
sem->count updates; rwsem_mark_wake() tracks skipped writers in pass
1 to avoid a second scan when it reaches the tail, and
rwsem_waiter_prio_recalc_delta() stops on the first remaining match
and caps scans at 64 waiters so IRQ-off wait_lock hold time stays
bounded.  Nothing reads it yet.

Signed-off-by: Peng Huang <penghuang@google.com>
---
 include/linux/rwsem.h  |  31 ++++++
 kernel/locking/rwsem.c | 245 ++++++++++++++++++++++++++++++++++++++---
 2 files changed, 259 insertions(+), 17 deletions(-)

diff --git a/include/linux/rwsem.h b/include/linux/rwsem.h
index 4bd533bc74f4..9385a721ddcd 100644
--- a/include/linux/rwsem.h
+++ b/include/linux/rwsem.h
@@ -16,6 +16,9 @@
 #include <linux/atomic.h>
 #include <linux/err.h>
 #include <linux/cleanup.h>
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+#include <linux/sched/prio.h>
+#endif
 
 #ifdef CONFIG_DEBUG_LOCK_ALLOC
 # define __RWSEM_DEP_MAP_INIT(lockname)			\
@@ -87,6 +90,34 @@ static inline void rwsem_assert_held_write_nolockdep(const struct rw_semaphore *
 	WARN_ON(!(atomic_long_read(&sem->count) & RWSEM_WRITER_LOCKED));
 }
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+/*
+ * Top waiter priority packed into sem->count bits 3..8: 0 = MAX_PRIO,
+ * 1..NICE_WIDTH = MAX_PRIO - prio (no extra struct rw_semaphore bytes).
+ */
+#define RWSEM_BOOST_PRIO_SHIFT	3
+#define RWSEM_BOOST_PRIO_BITS	6
+#define RWSEM_BOOST_PRIO_MASK	(((1UL << RWSEM_BOOST_PRIO_BITS) - 1) << \
+				 RWSEM_BOOST_PRIO_SHIFT)
+
+/**
+ * rwsem_top_waiter_prio - Priority of the most urgent waiter on @sem
+ * @sem: the rw_semaphore
+ *
+ * Lockless snapshot; RT and deadline waiters count as MAX_RT_PRIO.
+ *
+ * Return: the lowest waiter priority, or MAX_PRIO if no waiter asks
+ * for a boost.
+ */
+static inline int rwsem_top_waiter_prio(const struct rw_semaphore *sem)
+{
+	unsigned long count = atomic_long_read(&sem->count);
+
+	return MAX_PRIO - ((count & RWSEM_BOOST_PRIO_MASK) >>
+			   RWSEM_BOOST_PRIO_SHIFT);
+}
+#endif
+
 /* Common initializer macros and functions */
 
 #ifdef CONFIG_DEBUG_RWSEMS
diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
index dbad91bb6f47..15275a0822ed 100644
--- a/kernel/locking/rwsem.c
+++ b/kernel/locking/rwsem.c
@@ -274,6 +274,13 @@ static inline bool __rwsem_boost_untrack(struct rw_semaphore *sem)
  * Bits 8-30 - 23-bit reader count
  * Bit  31   - read fail bit
  *
+ * With CONFIG_RWSEM_SCHED_BOOST, bits 3-8 hold the priority of the
+ * most urgent waiter (see rwsem_top_waiter_prio()) and the reader
+ * count starts at bit 9: 54 bits on 64-bit, 22 bits on 32-bit.  Like
+ * the handoff bit, the priority bits only change with wait_lock held.
+ * They are non-zero only while the waiters present bit is set and are
+ * cleared by the same atomic operation.
+ *
  * It is not likely that the most significant bit (read fail bit) will ever
  * be set. This guard bit is still checked anyway in the down_read() fastpath
  * just in case we need to use up more of the reader bits for other purpose
@@ -296,7 +303,12 @@ static inline bool __rwsem_boost_untrack(struct rw_semaphore *sem)
 #define RWSEM_FLAG_HANDOFF	(1UL << 2)
 #define RWSEM_FLAG_READFAIL	(1UL << (BITS_PER_LONG - 1))
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+#define RWSEM_READER_SHIFT	(RWSEM_BOOST_PRIO_SHIFT + RWSEM_BOOST_PRIO_BITS)
+#else
+#define RWSEM_BOOST_PRIO_MASK	0UL
 #define RWSEM_READER_SHIFT	8
+#endif
 #define RWSEM_READER_BIAS	(1UL << RWSEM_READER_SHIFT)
 #define RWSEM_READER_MASK	(~(RWSEM_READER_BIAS - 1))
 #define RWSEM_WRITER_MASK	RWSEM_WRITER_LOCKED
@@ -304,6 +316,13 @@ static inline bool __rwsem_boost_untrack(struct rw_semaphore *sem)
 #define RWSEM_READ_FAILED_MASK	(RWSEM_WRITER_MASK|RWSEM_FLAG_WAITERS|\
 				 RWSEM_FLAG_HANDOFF|RWSEM_FLAG_READFAIL)
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+static_assert(NICE_WIDTH < (1UL << RWSEM_BOOST_PRIO_BITS));
+static_assert((RWSEM_BOOST_PRIO_MASK &
+	       (RWSEM_WRITER_LOCKED | RWSEM_FLAG_WAITERS |
+		RWSEM_FLAG_HANDOFF | RWSEM_READER_MASK)) == 0);
+#endif
+
 /*
  * All writes to owner are protected by WRITE_ONCE() to make sure that
  * store tearing can't happen as optimistic spinners may read and use
@@ -516,6 +535,10 @@ struct rwsem_waiter {
 	struct list_head list;
 	struct task_struct *task;
 	enum rwsem_waiter_type type;
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+	/* Fits in the 4-byte padding hole after @type on 64-bit. */
+	u8 boost_prio;
+#endif
 	unsigned long timeout;
 	bool handoff_set;
 };
@@ -526,6 +549,174 @@ enum rwsem_wake_type {
 	RWSEM_WAKE_READ_OWNED	/* Waker thread holds the read lock */
 };
 
+static inline
+struct rwsem_waiter *next_waiter(const struct rw_semaphore *sem,
+				 const struct rwsem_waiter *waiter)
+	__must_hold(&sem->wait_lock)
+{
+	struct rwsem_waiter *next = list_first_entry(&waiter->list,
+						     struct rwsem_waiter, list);
+	if (next == sem->first_waiter)
+		return NULL;
+	return next;
+}
+
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+/*
+ * Sample current's priority for boost decisions before taking
+ * wait_lock, so recalc never chases w->task.  SCHED_IDLE ranks below
+ * nice 19 unless PI-boosted into RT, and nice -20 caps it to protect
+ * RT/DL.
+ */
+static inline void rwsem_waiter_init_prio(struct rwsem_waiter *waiter)
+{
+	int prio;
+
+	waiter->boost_prio = MAX_PRIO;
+	if (!static_branch_likely(&rwsem_boost_key))
+		return;
+
+	prio = READ_ONCE(current->prio);
+	if (READ_ONCE(current->policy) == SCHED_IDLE && prio >= MAX_RT_PRIO)
+		prio = MAX_PRIO;
+	waiter->boost_prio = max_t(int, prio, MAX_RT_PRIO);
+}
+
+static inline unsigned long
+rwsem_waiter_prio_bits(const struct rwsem_waiter *waiter)
+{
+	return (unsigned long)(MAX_PRIO - waiter->boost_prio) <<
+	       RWSEM_BOOST_PRIO_SHIFT;
+}
+
+/*
+ * Return the sem->count delta that publishes @waiter's priority, or 0
+ * if it does not outrank the queued waiters.  The published value is
+ * the maximum over the queue; wait_lock serializes all its updates.
+ */
+static inline long
+rwsem_waiter_prio_add_delta(struct rw_semaphore *sem,
+			    const struct rwsem_waiter *waiter)
+	__must_hold(&sem->wait_lock)
+{
+	unsigned long cur_bits, new_bits;
+
+	cur_bits = atomic_long_read(&sem->count) & RWSEM_BOOST_PRIO_MASK;
+	new_bits = rwsem_waiter_prio_bits(waiter);
+	if (new_bits <= cur_bits)
+		return 0;
+	return (long)(new_bits - cur_bits);
+}
+
+#define RWSEM_PRIO_RECALC_LIMIT	64
+
+/*
+ * Waiters whose best encoded priority is @gone_bits left while others
+ * remain.  Only losing a top waiter can lower the published maximum,
+ * so stop at the first remaining waiter that still matches (or beats)
+ * @top_bits.  Scan from @start with @bits already accumulated from
+ * earlier remaining waiters, capping at RWSEM_PRIO_RECALC_LIMIT nodes
+ * under wait_lock: if capped, publish the max of the scanned prefix so
+ * @top_bits never stays pinned stale, and allow later rescans to raise
+ * it back if a higher-priority waiter enters the prefix.
+ * Return the sem->count delta relative to @cur_count.
+ */
+static long rwsem_waiter_prio_recalc_delta(struct rw_semaphore *sem,
+					   long cur_count,
+					   unsigned long gone_bits,
+					   struct rwsem_waiter *start,
+					   unsigned long bits)
+	__must_hold(&sem->wait_lock)
+{
+	unsigned long top_bits = cur_count & RWSEM_BOOST_PRIO_MASK;
+	struct rwsem_waiter *w;
+	int scanned = 0;
+
+	if (top_bits == 0 || gone_bits < top_bits) {
+		/*
+		 * O(1) check of the new head waiter heals @top_bits if a
+		 * prior capped scan dropped it below a waiter that now
+		 * reached the front (including after 64 SCHED_IDLE waiters).
+		 */
+		unsigned long first_bits =
+			rwsem_waiter_prio_bits(sem->first_waiter);
+
+		if (first_bits > top_bits)
+			return (long)first_bits - (long)top_bits;
+		return 0;
+	}
+
+	for (w = start; w && bits < top_bits; w = next_waiter(sem, w)) {
+		if (++scanned > RWSEM_PRIO_RECALC_LIMIT)
+			break;
+		bits = max(bits, rwsem_waiter_prio_bits(w));
+	}
+	return (long)bits - (long)top_bits;
+}
+
+/* Publish @waiter's priority if it outranks the queued waiters. */
+static inline void rwsem_waiter_prio_add(struct rw_semaphore *sem,
+					 const struct rwsem_waiter *waiter)
+	__must_hold(&sem->wait_lock)
+{
+	long delta = rwsem_waiter_prio_add_delta(sem, waiter);
+
+	if (delta != 0)
+		atomic_long_add(delta, &sem->count);
+}
+
+/* Republish the top priority after @waiter left; others remain. */
+static inline void rwsem_waiter_prio_del(struct rw_semaphore *sem,
+					 const struct rwsem_waiter *waiter)
+	__must_hold(&sem->wait_lock)
+{
+	long delta;
+
+	delta = rwsem_waiter_prio_recalc_delta(sem,
+					       atomic_long_read(&sem->count),
+					       rwsem_waiter_prio_bits(waiter),
+					       sem->first_waiter, 0);
+	if (delta != 0)
+		atomic_long_add(delta, &sem->count);
+}
+#else
+static inline void rwsem_waiter_init_prio(struct rwsem_waiter *waiter)
+{
+}
+
+static inline unsigned long
+rwsem_waiter_prio_bits(const struct rwsem_waiter *waiter)
+{
+	return 0;
+}
+
+static inline long
+rwsem_waiter_prio_add_delta(struct rw_semaphore *sem,
+			    const struct rwsem_waiter *waiter)
+{
+	return 0;
+}
+
+static inline long rwsem_waiter_prio_recalc_delta(struct rw_semaphore *sem,
+						  long cur_count,
+						  unsigned long gone_bits,
+						  struct rwsem_waiter *start,
+						  unsigned long bits)
+{
+	return 0;
+}
+
+static inline void rwsem_waiter_prio_add(struct rw_semaphore *sem,
+					 const struct rwsem_waiter *waiter)
+{
+}
+
+static inline void rwsem_waiter_prio_del(struct rw_semaphore *sem,
+					 const struct rwsem_waiter *waiter)
+{
+}
+#endif
+
 /*
  * The typical HZ value is either 250 or 1000. So set the minimum waiting
  * time to at least 4ms or 1 jiffy (if it is higher than 4ms) in the wait
@@ -555,6 +746,7 @@ bool __rwsem_del_waiter(struct rw_semaphore *sem, struct rwsem_waiter *waiter)
 						     struct rwsem_waiter, list);
 	}
 	list_del(&waiter->list);
+	rwsem_waiter_prio_del(sem, waiter);
 
 	return true;
 }
@@ -573,22 +765,11 @@ rwsem_del_waiter(struct rw_semaphore *sem, struct rwsem_waiter *waiter)
 	lockdep_assert_held(&sem->wait_lock);
 	if (__rwsem_del_waiter(sem, waiter))
 		return true;
-	atomic_long_andnot(RWSEM_FLAG_HANDOFF | RWSEM_FLAG_WAITERS, &sem->count);
+	atomic_long_andnot(RWSEM_FLAG_HANDOFF | RWSEM_FLAG_WAITERS |
+			   RWSEM_BOOST_PRIO_MASK, &sem->count);
 	return false;
 }
 
-static inline
-struct rwsem_waiter *next_waiter(const struct rw_semaphore *sem,
-				 const struct rwsem_waiter *waiter)
-	__must_hold(&sem->wait_lock)
-{
-	struct rwsem_waiter *next = list_first_entry(&waiter->list,
-						     struct rwsem_waiter, list);
-	if (next == sem->first_waiter)
-		return NULL;
-	return next;
-}
-
 /*
  * handle the lock release when processes blocked on it that can now run
  * - if we come here from up_xxxx(), then the RWSEM_FLAG_WAITERS bit must
@@ -609,6 +790,7 @@ static void rwsem_mark_wake(struct rw_semaphore *sem,
 {
 	struct rwsem_waiter *waiter, *next;
 	long oldcount, woken = 0, adjustment = 0;
+	unsigned long woken_bits = 0, rem_bits = 0;
 	struct list_head wlist;
 
 	lockdep_assert_held(&sem->wait_lock);
@@ -704,10 +886,13 @@ static void rwsem_mark_wake(struct rw_semaphore *sem,
 	INIT_LIST_HEAD(&wlist);
 	do {
 		next = next_waiter(sem, waiter);
-		if (waiter->type == RWSEM_WAITING_FOR_WRITE)
+		if (waiter->type == RWSEM_WAITING_FOR_WRITE) {
+			rem_bits = max(rem_bits, rwsem_waiter_prio_bits(waiter));
 			continue;
+		}
 
 		woken++;
+		woken_bits = max(woken_bits, rwsem_waiter_prio_bits(waiter));
 		list_move_tail(&waiter->list, &wlist);
 		if (sem->first_waiter == waiter)
 			sem->first_waiter = next;
@@ -731,13 +916,27 @@ static void rwsem_mark_wake(struct rw_semaphore *sem,
 		adjustment -= RWSEM_FLAG_WAITERS;
 		if (oldcount & RWSEM_FLAG_HANDOFF)
 			adjustment -= RWSEM_FLAG_HANDOFF;
+		adjustment -= oldcount & RWSEM_BOOST_PRIO_MASK;
 	} else if (woken) {
+		unsigned long top_bits = oldcount & RWSEM_BOOST_PRIO_MASK;
+
 		/*
 		 * When we've woken a reader, we no longer need to force
 		 * writers to give up the lock and we can clear HANDOFF.
 		 */
 		if (oldcount & RWSEM_FLAG_HANDOFF)
 			adjustment -= RWSEM_FLAG_HANDOFF;
+		if (next)
+			rem_bits = max(rem_bits,
+				       rwsem_waiter_prio_bits(sem->first_waiter));
+		if (!next || rem_bits > top_bits)
+			adjustment += (long)rem_bits - (long)top_bits;
+		else if (rem_bits < top_bits)
+			adjustment += rwsem_waiter_prio_recalc_delta(sem,
+								     oldcount,
+								     woken_bits,
+								     next,
+								     rem_bits);
 	}
 
 	if (adjustment)
@@ -840,7 +1039,8 @@ static inline bool rwsem_try_write_lock(struct rw_semaphore *sem,
 			new &= ~RWSEM_FLAG_HANDOFF;
 
 			if (list_empty(&first->list))
-				new &= ~RWSEM_FLAG_WAITERS;
+				new &= ~(RWSEM_FLAG_WAITERS |
+					 RWSEM_BOOST_PRIO_MASK);
 		}
 	} while (!atomic_long_try_cmpxchg_acquire(&sem->count, &count, new));
 
@@ -855,13 +1055,19 @@ static inline bool rwsem_try_write_lock(struct rw_semaphore *sem,
 		return false;
 	}
 
+	/*
+	 * Publish ownership before __rwsem_del_waiter() so optimistic
+	 * spinners do not observe OWNER_NULL while wait-list priority
+	 * recalculation runs.
+	 */
+	rwsem_set_owner(sem);
+
 	/*
 	 * Have rwsem_try_write_lock() fully imply rwsem_del_waiter() on
 	 * success.
 	 */
 	__rwsem_del_waiter(sem, waiter);
 
-	rwsem_set_owner(sem);
 	return true;
 }
 
@@ -1240,6 +1446,7 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 	waiter.type = RWSEM_WAITING_FOR_READ;
 	waiter.timeout = jiffies + RWSEM_WAIT_TIMEOUT;
 	waiter.handoff_set = false;
+	rwsem_waiter_init_prio(&waiter);
 
 	raw_spin_lock_irq(&sem->wait_lock);
 	first = sem->first_waiter;
@@ -1264,6 +1471,7 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 	} else {
 		list_add_tail(&waiter.list, &first->list);
 	}
+	adjustment += rwsem_waiter_prio_add_delta(sem, &waiter);
 
 	/* we're now waiting on the lock, but no longer actively locking */
 	count = atomic_long_add_return(adjustment, &sem->count);
@@ -1340,6 +1548,7 @@ rwsem_down_write_slowpath(struct rw_semaphore *sem, int state)
 	waiter.type = RWSEM_WAITING_FOR_WRITE;
 	waiter.timeout = jiffies + RWSEM_WAIT_TIMEOUT;
 	waiter.handoff_set = false;
+	rwsem_waiter_init_prio(&waiter);
 
 	raw_spin_lock_irq(&sem->wait_lock);
 
@@ -1348,6 +1557,7 @@ rwsem_down_write_slowpath(struct rw_semaphore *sem, int state)
 		list_add_tail(&waiter.list, &first->list);
 		rwsem_cond_wake_waiter(sem, atomic_long_read(&sem->count),
 				       &wake_q);
+		rwsem_waiter_prio_add(sem, &waiter);
 		if (!wake_q_empty(&wake_q)) {
 			/*
 			 * We want to minimize wait_lock hold time especially
@@ -1360,7 +1570,8 @@ rwsem_down_write_slowpath(struct rw_semaphore *sem, int state)
 	} else {
 		INIT_LIST_HEAD(&waiter.list);
 		sem->first_waiter = &waiter;
-		atomic_long_or(RWSEM_FLAG_WAITERS, &sem->count);
+		atomic_long_or(RWSEM_FLAG_WAITERS |
+			       rwsem_waiter_prio_bits(&waiter), &sem->count);
 	}
 
 	/* wait until we successfully acquire the lock */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


