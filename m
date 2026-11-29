Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6649606A327
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 14:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNc158af
Received: by kanga.kvack.org (Postfix)
	id D48B56B05B2; Sun, 29 Nov 2026 09:11:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF9D26B05B3; Sun, 29 Nov 2026 09:11:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC3BF6B05B4; Sun, 29 Nov 2026 09:11:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8FF896B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:11:07 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 73F0340824
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:11:05 +0000 (UTC)
X-FDA: 85488343290.08.4A06639
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf06.hostedemail.com (Postfix) with ESMTP id 885AF180006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:11:03 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GNc158af;
	spf=pass (imf06.hostedemail.com: domain of shalasheg@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=shalasheg@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795961463;
	b=NDVuMj26F9T7qj6JHrnCbiYY7jKmYJw3vxryOaQUNE2sutDvZGqHMQb2fgeQxeCsWKHQA1
	DyVh4tCHer5xmqnCDfIPMSqQmOkYA87QoBE6ETvf+Xco45nUrbgzLe59kHDrqH8BK1anZy
	G7zXv39XvQPTMVAwj3AUGgZMXqytpdg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795961463;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=cNS9UWC/UcgpgHN7NJvqaXmMZfy/I7jXaN2Qkz9midk=;
	b=8H4KcPHG41wSJa4vGyRO97aU1uILHzWk91vU3WmxjHWW9p2oIaI8Ter3usBjWVwP6NdBK9
	me2+zEvtZhDLsCbyTP4Wj89AiIPQ+Dc8BUQjimasw78gx2tPorcxBRLpGTnljvlClz+i8X
	5C/uUN2ZI/UCtS/2vHlkBFMuUPjEsEU=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GNc158af;
	spf=pass (imf06.hostedemail.com: domain of shalasheg@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=shalasheg@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-49412eb1474so6322240f8f.3
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 06:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795961462; x=1796566262; darn=kvack.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cNS9UWC/UcgpgHN7NJvqaXmMZfy/I7jXaN2Qkz9midk=;
        b=GNc158af1OC0ewyoyOs3vJhoCvScS9ybp4w2dKMo6dFkCzdned4d6k9V5qJamx40MW
         CJwy/ORvOmaTSyvey6kJYaGxZl/H2fhTyq74wsUGNusQaxNd1u5AqHZovxdkwPvyMF4w
         e9uyKm5bfWAsMEz3N+OYBl3LqLDAdYyr/puadTdfPLDOeGz2ZloEV834J8VLwi7FSg/2
         tzJuabZRRBr8Q9jggNbWm9rTYz0DWrBZ1rqF/9wwRoutqhT558gO2Az+t0ccLjuSU2bu
         a7p2Zw92lalivt0MuC60Uyj9aAL61sZ8JK+pCRefnkhrQhDl8D13Dt6iQO1lkjDPDwfl
         yF6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961462; x=1796566262;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cNS9UWC/UcgpgHN7NJvqaXmMZfy/I7jXaN2Qkz9midk=;
        b=gGcrf81yzgD/mfK+qsl/sYdYEN1xvBayxQCDuUvch5jh7KSWKmo8X9CK/O371G1/f7
         CWTeIux5gXtcWjwW7+124VS4c8siK0EvFPc3UuB8So9eY3L6GYgTqpsjyxvqjLvrasWC
         g8mAu0Xhzreuy+cA6qtgWCUTdkX3DYhkWCQCgmPJiNQMZcQ0Uar4+qCHR+s3NgPaW/+4
         iR0CzUF7ryNs8IuEDtQCfdkPalQs1dqVC77qqpnqTbQUgRqj0wNBtPcgLRMcxrWfF9pQ
         SXHHG7d1xU97KeN7rWjtn7mfgq0abLQ7uiczEkpgJ4qb9P/IP6VL19tT5z3mAP+B/cyE
         B8cQ==
X-Gm-Message-State: APuU4Z9V1ZJE4j8vqnSgt4JRh8z6/leF9nD9PlbFEYNsYOINIruBelEa
	0ZD1ZOpXXBXOGDGKleW+FgngRFCVAfmyTwByc2D/0/b4VKP17jXAWtnvmsYCOEtKjUc=
X-Gm-Gg: AZFdTZedhGvrCwXTzSg8Qlr+X6idhEswotpqarcwb5Bl27T1YZKlmCm5d3weAXsDvFg
	OZyjCzrn9RfCu5AgH2wjKYZd0fyzJpcTF24ke5NtvwxWYwqR33PDQjrS4xej1J13UQjRWUETBDh
	ERrTBpyFOCH93TivMWKiby0MtwCmF6KxQDNpvOD5TlqoBISuSZLDs48kUkcUWHXkdaqhoX50ZV9
	2HVBFsFVCaOdtan0baLsoehseuNjk1ScQVwWylEdfM6RuHI8EDXKnwITw47rHizTdF2dsS6Eh/Q
	NUbHUBuxqEw/Dm5CVRQ+k49J48ac/A7p5xRUF+ZK9dFnsM+0lqKgmK+FcMs3QIUNZioQUpJUDDg
	MPSBap8j3bMezho2rt72R/TseP9T2T3sPW4Hkq2qqEr/QJCiAxhbVMOb+CsSFw+h6vcoRqh7CPJ
	FaWqG9DvrjoZR0C5N4CJUlNPEJNiGhrOXU5PzZ231tUDgeSUehoNLd0xac1mzUG3CbHbHqpqdMQ
	ntw6OUxyOxmAE8FAIa9xgtrpktGU99p55+/js+3siazp+UQebS1ypp3+0G6Yd2eSiFJLzdQwmha
	HAly7B9Kes/zgr0mm2k6k/gAwCa1h6C8O75ggFbJv1sbyEYnPj8bhRIq14JkaoSu
X-Received: by 2002:a05:6000:250a:b0:49e:1601:2fa1 with SMTP id ffacd0b85a97d-4abb514618bmr70181128f8f.33.1795961461884;
        Sun, 29 Nov 2026 06:11:01 -0800 (PST)
Received: from [192.168.68.162] ([87.237.44.52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm56334815f8f.36.2026.11.29.06.11.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 06:11:01 -0800 (PST)
Message-ID: <c54762a0-ad7a-47ca-b260-29f44c4e1a33@gmail.com>
Date: Sun, 29 Nov 2026 17:10:59 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org, dennis@kernel.org, tj@kernel.org,
 cl@gentwo.org, linux-kernel@vger.kernel.org
From: Egor Shalashnov <shalasheg@gmail.com>
Subject: [PATCH v2] percpu_ref: replace the global switch lock with hashed
 locks
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 885AF180006
X-Rspam-User:
X-Stat-Signature: zc8czb11zkus9a54n1edj8jifz6x9eqm
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795961463-444763
X-HE-Meta: U2FsdGVkX18B5Up9Cv1viQRPDKpX2HGU3kVfGx0iri1nujk6oziJVVDft5auNsO4UR6okidst4NDsehXjYdbeWmK/wb/aQmhfFHyUTcYyQRDtpdFakSB8qt9yR5/bwvCu8JaJgfT07d0HsQJPcx8a3dApCk8PgNH6OVSIz/5ffJnteXJLO+Zf8DtCoye6ApWzkFZNG299gC+W+M2ATI2lsgu6S7Ho4kNrSuM1LxzCRM1Quc/zTLUuqZkmw5FjyDADAwW5Gi4U5ymeBHDydprQoWZeaksIycY0tVzdIT9IFHe0dPpi1baXtPtxYCjQ1hKrOWsyjaLXyFmsXeOSL48jVbjRkX2fX+yRryU2NUuEjdRm1ISWy+K9yaNlmSCyWOK2Wp5zKqcgToXFP8FDYhVVBiWFDwhTPlqRDLTCDBR6F4hG2QfNVFcamyxfp5erl23pfzjEX692oSbHqI/YUP2K7KU1fIcjPSIms+dzNhETfc45f4nKmKf4dz+0ZXv2C5885ow1wbj57PP9tV/L+cm0lPLJ1sjw/bUs4Sml/oUYbxmwx7SsLLL44io1JpRS770eF89ykRJewBvI94xQ+Dch2dZRyhvim1p/aQjzhv7N2OVDLvzE8nLGoKcZsK6uIYhhumaL8pk/8oxuOaV2GYRFGgThqjEcCZ85l0Gx8w2cSi75HuV5KANfrsfDsoX5yfPymB0r3KMjk9UzKS8fNzG2FFs1FNll5JIHHBHw6u1idqMPxNK5NIc4nnGCWpPwXQYmcrKeJUMFoa27/wDwcTmcoUb6JdtxP1EwAx706eFM8wGk+kB6oSOrwB6G7GzT+Rnu96EBTkC2IBTQaXEcODJTM77Adzi12+l/A5k31whTG8f4MSaWgVw3aZqnvkDZBAgcBFKLIaSfo7IxxARRxIbCFgUTkDWrbtReyBj0nHz0y2LNcaquL6Vxvbndl7lth0KAD+JLrVmfZD82w8ihjF
 sc5Mj9se
 gPa8BztC06zAILDRYw5ky46lbQvcTVUkUcdAOAR0kV15CxZH3PvarEqLsQIU5bIMqIzq+iwdbQO++SVAK2PJamWHVCYmCj7ieIJkHmPHWffKiVzbIZm4STnwXIQPhZqevUNCrUHZG+WoR08AormqXXxUSL42ozGDmMEdTsHnIneWlgvHG76nfG5XWIjUnek2BXcrL/muAAIGmL9cQUAV/AKCPPPGT9F8guljWYxIOjaOt48siYd9l0P/KIkomFAmSemW4jPqFuaZ+02GcQ4ukNbuEziuC5B4ChTP5EyMCqB7cM4pTQKNXcvbSGhL/i8UNbpydwoI0dJpf7vx4Qygcw3KIXQCBZJo2Jngfu+YzVGFJlCUuXGiL3s1Hst2j9QCXrJ4t+otuji/OGIY0gZLeJVY5oEA/DrsR5/3aByu8Td3iNoNp9tjtpocgHaAv88uPmlaChmT2CU3zVi6ZjXH+1Ekz7hpCaT1mhF6ReJVhiRvZ2gvk9K9fbWh+P05T2NYLb57NnRrWUKU2pI8l93pkjr+uLGaTk29oSVZlQJWqQFrUdjCNRTgSjCqSFTrQOagcVOJ5iinijYxa00/0kfq9UtVYLqsJNt3BLIIOkMAzQpl7GlZS+BSa2SYj/zSjpPvG3dBfbkDz9Pu90zZTolN134l1p/OKnB2m74dpb6NIsBsmgGmUKFYcwqu3Q2+8sQysCpgDh4kW3HDksp4kDgCpDr85IE7YYklTx0hiKoRAAZXDS44R7VLOPBGq4hJF+muHA3PI5TOg0bSWzvVbBHNWcx/CSGSu/U5zqHUCt5X7KX79Do2hTW8yayINUxuIWNXPNGFyrM5JP2GsnuWWCy8wsxdf0Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, percpu_ref uses the global percpu_ref_switch_lock to
protect the mode switching operation. When multiple percpu_ref
perform mode switching at the same time, the lock may become a
performance bottleneck.

This patch introduces a hashed array of 64 cacheline-separated
spinlocks to fix this issue without introducing a separate
spinlock for each percpu_ref.

Signed-off-by: Egor Shalashnov <shalasheg@gmail.com>
---
Changes since v1:
- Replace the per-reference lock with a hashed array of 64
  cacheline-separated spinlocks, following Andrew Morton's
  suggestion.
- Initialize the lock array with spin_lock_init() from a pure
  initcall.

v1: 
https://lore.kernel.org/linux-mm/6c943754-05b5-4017-9145-0d145766909a@gmail.com/
 
 lib/percpu-refcount.c | 69 +++++++++++++++++++++++++++++++++----------
 1 file changed, 54 insertions(+), 15 deletions(-)

diff --git a/lib/percpu-refcount.c b/lib/percpu-refcount.c
index f8d90689af9f..2c89bcb56e88 100644
--- a/lib/percpu-refcount.c
+++ b/lib/percpu-refcount.c
@@ -1,12 +1,15 @@
 // SPDX-License-Identifier: GPL-2.0-only
 #define pr_fmt(fmt) "%s: " fmt, __func__
 
+#include <linux/cache.h>
+#include <linux/init.h>
 #include <linux/kernel.h>
 #include <linux/sched.h>
 #include <linux/wait.h>
 #include <linux/slab.h>
 #include <linux/mm.h>
 #include <linux/percpu-refcount.h>
+#include <linux/spinlock.h>
 
 /*
  * Initially, a percpu refcount is just a set of percpu counters. Initially, we
@@ -36,7 +39,26 @@
 
 #define PERCPU_COUNT_BIAS	(1LU << (BITS_PER_LONG - 1))
 
-static DEFINE_SPINLOCK(percpu_ref_switch_lock);
+#define NR_LOCKS	64
+
+/*
+ * Ensure each lock is in a separate cacheline.
+ */
+static union {
+	/* Serializes mode switching and teardown within this hash bucket. */
+	spinlock_t lock;
+	char pad[L1_CACHE_BYTES];
+} percpu_switch_lock[NR_LOCKS] __cacheline_aligned_in_smp;
+
+static inline spinlock_t *lock_addr(const struct percpu_ref *ref)
+{
+	unsigned long addr = (unsigned long)ref;
+
+	addr >>= L1_CACHE_SHIFT;
+	addr ^= (addr >> 8) ^ (addr >> 16);
+	return &percpu_switch_lock[addr & (NR_LOCKS - 1)].lock;
+}
+
 static DECLARE_WAIT_QUEUE_HEAD(percpu_ref_switch_waitq);
 
 static unsigned long __percpu *percpu_count_ptr(struct percpu_ref *ref)
@@ -129,6 +151,7 @@ static void __percpu_ref_exit(struct percpu_ref *ref)
  */
 void percpu_ref_exit(struct percpu_ref *ref)
 {
+	spinlock_t *lock = lock_addr(ref);
 	struct percpu_ref_data *data = ref->data;
 	unsigned long flags;
 
@@ -137,11 +160,11 @@ void percpu_ref_exit(struct percpu_ref *ref)
 	if (!data)
 		return;
 
-	spin_lock_irqsave(&percpu_ref_switch_lock, flags);
+	spin_lock_irqsave(lock, flags);
 	ref->percpu_count_ptr |= atomic_long_read(&ref->data->count) <<
 		__PERCPU_REF_FLAG_BITS;
 	ref->data = NULL;
-	spin_unlock_irqrestore(&percpu_ref_switch_lock, flags);
+	spin_unlock_irqrestore(lock, flags);
 
 	kfree(data);
 }
@@ -265,9 +288,10 @@ static void __percpu_ref_switch_to_percpu(struct percpu_ref *ref)
 static void __percpu_ref_switch_mode(struct percpu_ref *ref,
 				     percpu_ref_func_t *confirm_switch)
 {
+	spinlock_t *lock = lock_addr(ref);
 	struct percpu_ref_data *data = ref->data;
 
-	lockdep_assert_held(&percpu_ref_switch_lock);
+	lockdep_assert_held(lock);
 
 	/*
 	 * If the previous ATOMIC switching hasn't finished yet, wait for
@@ -275,7 +299,7 @@ static void __percpu_ref_switch_mode(struct percpu_ref *ref,
 	 * isn't in progress, this function can be called from any context.
 	 */
 	wait_event_lock_irq(percpu_ref_switch_waitq, !data->confirm_switch,
-			    percpu_ref_switch_lock);
+			    *lock);
 
 	if (data->force_atomic || percpu_ref_is_dying(ref))
 		__percpu_ref_switch_to_atomic(ref, confirm_switch);
@@ -306,14 +330,15 @@ static void __percpu_ref_switch_mode(struct percpu_ref *ref,
 void percpu_ref_switch_to_atomic(struct percpu_ref *ref,
 				 percpu_ref_func_t *confirm_switch)
 {
+	spinlock_t *lock = lock_addr(ref);
 	unsigned long flags;
 
-	spin_lock_irqsave(&percpu_ref_switch_lock, flags);
+	spin_lock_irqsave(lock, flags);
 
 	ref->data->force_atomic = true;
 	__percpu_ref_switch_mode(ref, confirm_switch);
 
-	spin_unlock_irqrestore(&percpu_ref_switch_lock, flags);
+	spin_unlock_irqrestore(lock, flags);
 }
 EXPORT_SYMBOL_GPL(percpu_ref_switch_to_atomic);
 
@@ -352,14 +377,15 @@ EXPORT_SYMBOL_GPL(percpu_ref_switch_to_atomic_sync);
  */
 void percpu_ref_switch_to_percpu(struct percpu_ref *ref)
 {
+	spinlock_t *lock = lock_addr(ref);
 	unsigned long flags;
 
-	spin_lock_irqsave(&percpu_ref_switch_lock, flags);
+	spin_lock_irqsave(lock, flags);
 
 	ref->data->force_atomic = false;
 	__percpu_ref_switch_mode(ref, NULL);
 
-	spin_unlock_irqrestore(&percpu_ref_switch_lock, flags);
+	spin_unlock_irqrestore(lock, flags);
 }
 EXPORT_SYMBOL_GPL(percpu_ref_switch_to_percpu);
 
@@ -383,9 +409,10 @@ EXPORT_SYMBOL_GPL(percpu_ref_switch_to_percpu);
 void percpu_ref_kill_and_confirm(struct percpu_ref *ref,
 				 percpu_ref_func_t *confirm_kill)
 {
+	spinlock_t *lock = lock_addr(ref);
 	unsigned long flags;
 
-	spin_lock_irqsave(&percpu_ref_switch_lock, flags);
+	spin_lock_irqsave(lock, flags);
 
 	WARN_ONCE(percpu_ref_is_dying(ref),
 		  "%s called more than once on %ps!", __func__,
@@ -395,7 +422,7 @@ void percpu_ref_kill_and_confirm(struct percpu_ref *ref,
 	__percpu_ref_switch_mode(ref, confirm_kill);
 	percpu_ref_put(ref);
 
-	spin_unlock_irqrestore(&percpu_ref_switch_lock, flags);
+	spin_unlock_irqrestore(lock, flags);
 }
 EXPORT_SYMBOL_GPL(percpu_ref_kill_and_confirm);
 
@@ -409,6 +436,7 @@ EXPORT_SYMBOL_GPL(percpu_ref_kill_and_confirm);
  */
 bool percpu_ref_is_zero(struct percpu_ref *ref)
 {
+	spinlock_t *lock = lock_addr(ref);
 	unsigned long __percpu *percpu_count;
 	unsigned long count, flags;
 
@@ -416,12 +444,12 @@ bool percpu_ref_is_zero(struct percpu_ref *ref)
 		return false;
 
 	/* protect us from being destroyed */
-	spin_lock_irqsave(&percpu_ref_switch_lock, flags);
+	spin_lock_irqsave(lock, flags);
 	if (ref->data)
 		count = atomic_long_read(&ref->data->count);
 	else
 		count = ref->percpu_count_ptr >> __PERCPU_REF_FLAG_BITS;
-	spin_unlock_irqrestore(&percpu_ref_switch_lock, flags);
+	spin_unlock_irqrestore(lock, flags);
 
 	return count == 0;
 }
@@ -462,10 +490,11 @@ EXPORT_SYMBOL_GPL(percpu_ref_reinit);
  */
 void percpu_ref_resurrect(struct percpu_ref *ref)
 {
+	spinlock_t *lock = lock_addr(ref);
 	unsigned long __percpu *percpu_count;
 	unsigned long flags;
 
-	spin_lock_irqsave(&percpu_ref_switch_lock, flags);
+	spin_lock_irqsave(lock, flags);
 
 	WARN_ON_ONCE(!percpu_ref_is_dying(ref));
 	WARN_ON_ONCE(__ref_is_percpu(ref, &percpu_count));
@@ -474,6 +503,16 @@ void percpu_ref_resurrect(struct percpu_ref *ref)
 	percpu_ref_get(ref);
 	__percpu_ref_switch_mode(ref, NULL);
 
-	spin_unlock_irqrestore(&percpu_ref_switch_lock, flags);
+	spin_unlock_irqrestore(lock, flags);
 }
 EXPORT_SYMBOL_GPL(percpu_ref_resurrect);
+
+static int __init init_percpu_ref_lock(void)
+{
+	int i;
+
+	for (i = 0; i < NR_LOCKS; ++i)
+		spin_lock_init(&percpu_switch_lock[i].lock);
+	return 0;
+}
+pure_initcall(init_percpu_ref_lock);

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.54.0

