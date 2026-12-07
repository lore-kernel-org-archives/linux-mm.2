Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF495606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 00:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kcWHxsoP
Received: by kanga.kvack.org (Postfix)
	id 09F696B05B0; Sun,  6 Dec 2026 19:10:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 050256B05B1; Sun,  6 Dec 2026 19:10:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA8186B05B3; Sun,  6 Dec 2026 19:10:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 857106B05B0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 19:10:48 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B7FC38087C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:10:47 +0000 (UTC)
X-FDA: 85515256134.28.0739F15
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	by imf10.hostedemail.com (Postfix) with ESMTP id 06996C000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:10:45 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kcWHxsoP;
	spf=pass (imf10.hostedemail.com: domain of shalasheg@gmail.com designates 209.85.208.178 as permitted sender) smtp.mailfrom=shalasheg@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796602246;
	b=2n750zcKPm3oPJtDoQzWjfYdaJOYusnA5ZYMLJLUb+TjbOb2pDkZw6iuekTw8r+VIhr2IN
	2BYYr3P4u9mjCw/Zn4/7Vwtu8A7/AQAUJQOAyk+bR4QqhHq10VXUFpVprmkgorostumcg9
	WRb/UJC+byprqMYC5r2VnCbHnBXMLAs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796602246;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=cbWaRyJ15xabFyJoazjOZwLBbOWGtd5ftZmF9Z9BfjE=;
	b=iaTjNWY8wTRubwC5y3VFRf7u2wtLbhmrZ1o4iqkEYiPMiriRpd5Ae7NRuIUaXl0+BfWgvr
	iNjvjCwh2/yg3EC5RcyZTYexNF3tH1hyIAH8vRuOVQRNzxqvNMOkaJ54DOG+wyO1uySemv
	yb3EySL6QFM81I6/xU1SdOFOMfBzFIc=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kcWHxsoP;
	spf=pass (imf10.hostedemail.com: domain of shalasheg@gmail.com designates 209.85.208.178 as permitted sender) smtp.mailfrom=shalasheg@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b00e7fa033so14638391fa.2
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 16:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796602244; x=1797207044; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cbWaRyJ15xabFyJoazjOZwLBbOWGtd5ftZmF9Z9BfjE=;
        b=kcWHxsoPeqn6spBn+YkhCvuxFqj/ggp3jTjL0ZjohGLz0F97/acP+owNLAEPI+yKHI
         920jIoE2JnoZUtZ/JTT9NoXJcUllKlKRg2HWFjmmPIqX60D3fShx948Ahxma1Nj4VxYK
         6hn2Gi+ucb3nSKMIOC2zN/QNpJCnQi7TBQioXMvdiIEhm1c1MswHDsgOgadBsMIYg0Ww
         IvZcCmQwiuDE7id8d1pCOoGuFF8pY69yvPn03skYPpsuEeAK4B/6yMuebQoeupqVM4WM
         1LMdRGdRdWmlKygtXrpo4DGA0w1Gg7dn57G7DJSmY9mHhmQPayw7pdjcV1mSJ9c3NJfg
         A5/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796602244; x=1797207044;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cbWaRyJ15xabFyJoazjOZwLBbOWGtd5ftZmF9Z9BfjE=;
        b=qGqHM1ZHaJWcMsMfoNcETeB0rZ+yvBD56vxgPEOgFw1pvCQOvK5GHOW98D4R/7ofUS
         ZzUeZYilOikVj9KQixwqDxNWs817L3N9LRLL9zC7J9IWQCGVpukBsMO8N1bsfpmTqIMY
         HMg7oFtFaKsLzCHQ+9i8ib2AjcmH12wH0ob7gBSYvWIP/JZUHV3vmAWpKgp8U8yk/jzf
         8gIWV9zIWlTUcFtx+LEY6m8kWFt9cKcar6szyAwXBlJ2sm1YYnjuBej5ynwniPd2Axw0
         C6/wsCXORUfk40y+wkcxDa2FG3WiD2DI5rgS7WBBYmchUtwwIVwkQp3NAPT25saF5G2q
         Oi+A==
X-Gm-Message-State: AB4q+uG5iAkFz78rgS+G4r7V2sXb/jlZkW8ED//Kv90k2jJmIhd5nE1J
	3XKMiKcxTjyVdULUKJ+S2S9+Z67bSO1TugL+JLuAZWopSNoualc5MLH8xKm7PwN6lOw=
X-Gm-Gg: AZFdTZcHpWm+jNUgPwW24MyO4ML79Mvq+irG9c+FOM3/AhYofBWxnCPapAJ37jGrZV6
	Qpgv/TdyqTZALykFFWX/2i2Gqmsioho2TyxT2WFY1yLsjjz7KG1TfWruLw8IIE5qt0bUUieRR3T
	IdHpiyD3qzK3ns8wCjjSnBRhlkNKinqjtqefBoZw81VyRsw/sQFJFyuu2PQpxkQdcTexkdsEQnD
	UhXka9MhwIpQkp2ceY61/AEYBDho2yCdNQykwfpWKaZqDAaS1ESGPtN4peUwazQPqcS4CoaljB0
	dfEdWcFNin3slRPYUDFFNLUjNfpeAcJQPhJ0Ezq5vAjxkZdz3jwvty5msrHOQvnYryfJlEZTTtg
	y1ou4tyN/cH1kKEH+MSrLEV/LjdufrQPhArbaHvbVwV2VzNe2iYZs4hGpj3mQQrrfYNB95NJB7Z
	Tt7zcQjOg5xNZmAGE/oFpjYCEiG5ncU9jcz5X5df3X9Mk7kATyTyEj1bDxVz+doLaq2GyVELFUp
	Z1aa0kJeL5EjPhBvQDLXV+wHYt9tNkb70l3I9QGkhZb7kwXoa2lsev5DYwn7daLvLh3DewG/ciC
	eDMr7kyLMOK0CChef2Y/Zjdc2k3nydeOlJGRVofd4aICBSM=
X-Received: by 2002:a2e:9a0b:0:b0:3ae:890b:8f7b with SMTP id 38308e7fff4ca-3b0040bd103mr22870591fa.2.1796602244224;
        Sun, 06 Dec 2026 16:10:44 -0800 (PST)
Received: from pc ([91.223.70.239])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b02cd48256sm803701fa.17.2026.12.06.16.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:10:43 -0800 (PST)
From: Egor Shalashnov <shalasheg@gmail.com>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	linux-kernel@vger.kernel.org,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org
Subject: [PATCH] percpu_ref: replace the global switch waitqueue with hashed waitqueues
Date: Mon,  7 Dec 2026 03:10:28 +0300
Message-ID: <20261207001028.523644-1-shalasheg@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 06996C000E
X-Rspamd-Server: rspam03
X-Stat-Signature: 96pfocxt8z3z4b7t6w17jeubibouty7i
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796602245-261932
X-HE-Meta: U2FsdGVkX191L3o/AhPr6JFm9vkxZqomLM8Z+9G7d7AY1o5ztvEJ4t59to2iUnuTigT30mW/F+fejDzs+7kl1/r5T/L4mR5AEM3j9VfAmtoQJ53ptZ4qK+6KWKr3PgxwLUfkd2VjYPu3Rhw7O6YHuKmle9M/3KfNTaQ3RqqqaG1b2xHq0RWczFLYs+V7FZSzWAtTLz0EFdXwUQaCKMM9LmJD6xr+NYocJD/N/aOGkc8vGNrw03eb3a68mg3wMAVCyigH5O7Y0luXRpGPOnmsl4J6U7etYFLiR1V5g0PmxR09hj5gntBTPj+CslbS49kNQdtmKp7u5BZ0Dd9T5O/RtSXso6pEsbDmhOzapsn0ZaAwRfOcRBfy71m9TqvEQuI6Hz06lObUsprcnd55aBbgP3SFaTGyHlfydIqcF75UatEH+w18BC1WNJza9DHIRy/gVi0GZ3JDOHXzhQngPJ6etyRrtJPTBRU1xUFnfzIYf7u0T33SImfDTsyWE0ah4ccDHo/dNg3OtzvHPLGLxaoegCXwZMFBuYRMlNfJKkV+ix6Pe6uIJhguABAK+kIQDXzrXKvgjg6/WVpnO0pXfi+tqkE9pjqoJD2uLIA2/ap+/1UCjb6JuXVAFBmQcgp9V5PGv0ocX9esv1N9ISp0l0qbAY88JqnYztcFN/h92M0T70RpG09nZmsRtd1EcfWsHEs/5nwto8q4ePInEjvivUsK9uLIzX9FtWu7R/SZGMf78uRJphnzD/ytku/dYSYPyMokj70irZoWXXAhcfEBQiky4t6G6T1ouRuNIqz2JI8F30K4GAGFcXoUethSYioylsohKrRIvhGhaZE7H807Fl4qhc2rIbde6D/qo9AakEBfVanKI+FA3yG7s4Xrh7s0wo/x/tEJT0L+el5HsjK0IbeI0CScXZVkEe7yn7AYRCWRummJlZFe1rSpJ4lf0ub+wlEt6lgU88jMss5FDWPDtn6
 QE0Bv+RA
 s1PFq6CFvLhQVuZVFEQ3E56pq5Sfr9gF8FLXQg+Qdi1nCIoBUwRKNf8SBnL0BP2myKRzUh5LENqp9WIW0rRIbtQijTpaTF5bp1WKX2wkQnmlpLgteHfF2Ju8avd6t7IvugUw7qhMwf0Oh1IMgVB0Uiuw27GiE7oSWLpbBfdPkp/CUKkq1Jz+cKenaleWIH468+x2sIhT6jOJiQn6j5ErHncntesSgC6L/9/rjXqKSxJG8BJxu7RZKYqsvFNx+vg7F2sJh0XTjLYwh3EUioAj2UdXPqGn3PhlaQijyXRQ12PcQ6TWZkLZoH2F+jyrWZc1/bJRg8CkjqIqyMfscYVIHSuMG52RWZsOBTgV/Mk9aGCtjTmFm/nfy3QHV0fROq+4Yv125iWMWIDVR5Lls4GhpznMGQ06ldkxpD1Cr6Q9MIipKjuonLIg18M2JeNHzU+zgUa0XbIs9j5q66qGyMNksttuAxbJpxE7gGrxS0lrA15z9VZ/mx5RI7HnYs5J51yVpkMVR7VFHPgIQAO+tJYy98V9wMBgnPUMpVq3pUuQPYtVRrnhBUIHz++8GWYF7ZJrBC74exoehJyAPGs5EUDys1q32qw2QVsMZ6X59NKBFUn5oGIQUjZk9CKg/BTIyln8MntzEXvXsSDfQzxm5tkIz6VXFy75aUSuBTtCc/6Hd/mjn5gO9FXbVThUnC9WxB0gKlQB1BYvND+cRIaCv0c9iW7yQo+64e9pefcZz1cE8bsoL01kF5yg7kmBl6xQZRDsQiYu1pyG7S7zknqc=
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
Based on mm-nonmm-unstable commit 906858fe031c
("percpu_ref: replace the global switch lock with hashed locks").

 lib/percpu-refcount.c | 47 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 42 insertions(+), 5 deletions(-)

diff --git a/lib/percpu-refcount.c b/lib/percpu-refcount.c
index 58089913fda7..d4dde853a02c 100644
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
@@ -57,19 +59,54 @@ static struct {
 	},
 };
 
+/*
+ * Each queue needs an initializer referencing its own list head.
+ */
+#define WQ(n) \
+	{ \
+		.waitq = __WAIT_QUEUE_HEAD_INITIALIZER( \
+			percpu_switch_waitq[n].waitq), \
+	}
+
+static struct {
+	wait_queue_head_t waitq;
+} ____cacheline_aligned_in_smp percpu_switch_waitq[] = {
+	WQ(0),
+#ifdef CONFIG_SMP
+	WQ(1), WQ(2), WQ(3), WQ(4), WQ(5), WQ(6), WQ(7),
+	WQ(8), WQ(9), WQ(10), WQ(11), WQ(12), WQ(13), WQ(14), WQ(15),
+	WQ(16), WQ(17), WQ(18), WQ(19), WQ(20), WQ(21), WQ(22), WQ(23),
+	WQ(24), WQ(25), WQ(26), WQ(27), WQ(28), WQ(29), WQ(30), WQ(31),
+	WQ(32), WQ(33), WQ(34), WQ(35), WQ(36), WQ(37), WQ(38), WQ(39),
+	WQ(40), WQ(41), WQ(42), WQ(43), WQ(44), WQ(45), WQ(46), WQ(47),
+	WQ(48), WQ(49), WQ(50), WQ(51), WQ(52), WQ(53), WQ(54), WQ(55),
+	WQ(56), WQ(57), WQ(58), WQ(59), WQ(60), WQ(61), WQ(62), WQ(63),
+#endif
+};
+
+#undef WQ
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
@@ -188,7 +225,7 @@ static void percpu_ref_call_confirm_rcu(struct rcu_head *rcu)
 
 	data->confirm_switch(ref);
 	data->confirm_switch = NULL;
-	wake_up_all(&percpu_ref_switch_waitq);
+	wake_up_all(waitq_addr(ref));
 
 	if (!data->allow_reinit)
 		__percpu_ref_exit(ref);
@@ -308,7 +345,7 @@ static void __percpu_ref_switch_mode(struct percpu_ref *ref,
 	 * its completion.  If the caller ensures that ATOMIC switching
 	 * isn't in progress, this function can be called from any context.
 	 */
-	wait_event_lock_irq(percpu_ref_switch_waitq, !data->confirm_switch,
+	wait_event_lock_irq(*waitq_addr(ref), !data->confirm_switch,
 			    *lock);
 
 	if (data->force_atomic || percpu_ref_is_dying(ref))
@@ -363,7 +400,7 @@ EXPORT_SYMBOL_GPL(percpu_ref_switch_to_atomic);
 void percpu_ref_switch_to_atomic_sync(struct percpu_ref *ref)
 {
 	percpu_ref_switch_to_atomic(ref, NULL);
-	wait_event(percpu_ref_switch_waitq, !ref->data->confirm_switch);
+	wait_event(*waitq_addr(ref), !ref->data->confirm_switch);
 }
 EXPORT_SYMBOL_GPL(percpu_ref_switch_to_atomic_sync);
 
-- 
2.54.0


