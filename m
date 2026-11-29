Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D67B3606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 23:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgbTlBhr
Received: by kanga.kvack.org (Postfix)
	id 8F82E6B05B0; Sun, 29 Nov 2026 18:43:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A88B6B05B1; Sun, 29 Nov 2026 18:43:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 797C56B05B2; Sun, 29 Nov 2026 18:43:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 422C96B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:43:35 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A4F8D1C41E6
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 23:43:34 +0000 (UTC)
X-FDA: 85489785948.04.8EF57B4
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	by imf07.hostedemail.com (Postfix) with ESMTP id D8B5340009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 23:43:32 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VgbTlBhr;
	spf=pass (imf07.hostedemail.com: domain of shalasheg@gmail.com designates 209.85.208.174 as permitted sender) smtp.mailfrom=shalasheg@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795995813;
	b=lb+mz+lLGpopnq3iEFCOuGPk+G6QuFxH+fRUYzUVWNq3GHFFXe7wv8g+u/WMZKxsBRfIPr
	ikdSHT9VUFMxgC+EoDkfYEdqEEWLZkrcp14rIDtB6pFDiJkNF9ptEYscVxgX4FgRPcjllO
	75pV3Mk2QSvRn96iSKo1ZKVmO0phqLg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795995813;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=kugTaDyBaroI5W024pHsAWRj6usAp9T65njNFIN0FMo=;
	b=ikIiYlAPE4IIZSHV0fPtMeNXhU+qViVUHliVIbRA1MorYLf1SFcvtCdnc3NVMjX88l+cH8
	awgHgcDxhIi0tZ4Qxc/1YVAbyN2w1WvicR83S6ITx8VgwBthGYQlDgzJ77d/GI/BgMPQzn
	T2JHLbQ+FFutHvAp0u1/VsJ51RRG8Eg=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VgbTlBhr;
	spf=pass (imf07.hostedemail.com: domain of shalasheg@gmail.com designates 209.85.208.174 as permitted sender) smtp.mailfrom=shalasheg@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3adef977ad9so73467041fa.1
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995811; x=1796600611; darn=kvack.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kugTaDyBaroI5W024pHsAWRj6usAp9T65njNFIN0FMo=;
        b=VgbTlBhr7Xp9gZXSAyMuWKaFBtNKvBPiTupAZj4hzI79GIlfQORAIWQ4d0GDT979Rq
         GtuP6j84LVpaDLS8wjJeOr4kA0m7I7prDLP2O5MSFeZHe9HAUXjphsvzcqohRFQ8FoNZ
         xidmchhXd6zrL9x9ZANvNIzMTCAZZnd3PjawHJtkf3puOTEwTkMJXnry1chbhifazHJN
         l6ePSFDDevEcTdE9LA+XjmHXsDujntIhF/Yv0jBRlJrQ+bAWMo3sY91DZoz1VVy9Mor2
         llPmUagW7VD8wIr5CaS1q4HuyTULM2eAO3cWaG1p2mfzEt1L5Xxu4JBJtGEccRKLVP16
         3xzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995811; x=1796600611;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kugTaDyBaroI5W024pHsAWRj6usAp9T65njNFIN0FMo=;
        b=LI0EhZsFLN2FW+/nJiYe6vyMJf8lH6ymx9r3nrt6/IQ0g17tU4+QZNIe/X7uga86v4
         pfFCHari8WuvYQPpyt46BzoYLJt6BwwoobIe/i1gJqGyWoU4C9jCmIuw32bxcc9QC94R
         9xehtMNSoE3dyQuSjrpQNGT1UpSlQlXM+opn9iaF/FJqw4G4+AoK04nekmwRCb+wVjxR
         CJyTUpTlIA6/acbBXd3rM4Iduh2rIYBBDu8qRi1STRl/dujsWcIJAsC5wf/fyHzMzXb5
         KjTduFkMEJnbjINqoAg4ZMpndWCpFkGMhX52HFxWg88SN0mMZFnTx7g5Qe03P8JOjmKU
         4p9g==
X-Gm-Message-State: APuU4Z8mDTv/ZHttrhDfNytrZuK9nYDeXXTfLEhpiUszzpdEAl6h6vTO
	euBQWKX49i7j9Ds0T5M3OcO5/1E5bxefqAk5reu3Jl/AAb5Pj7wnNUp1yyS0Tig+
X-Gm-Gg: AZFdTZfMIExvnT4FQEIFWc0fdzH+8f6dFLUCMt+cS8y6x1hDicwteov1bMDsERMQ3ME
	4gxAd38g1ijafGu+TVa4VY0KPKYd2pdUKm8nIhw6SNxNxFkTTOG0s0OKTTbtobXpFw6gYiHyDVa
	Yvejw5D+aFqOsLLrmfHm9Aajv/XWLoKwyhChyLrmg5CYqi5/A6OJ7ZMlzXXeaPauBZSSGOh94Zf
	C8RlBloNQ5RrNBC5qZXLmn4C4bM8dh7EqUMrqeYZthOzo0/Az6A60gJZh3NHDsgzH2OlTSrn0rf
	avHJqClQmtPFy36yX5VaCpNYu6YISahE2iu5VSd1FHllV5Yhi7wfyGbZE//yAVyoGW1qBW6s7dC
	sI2OSV8TXR3D+i0rRMUt4ESiNBeTseJ7ea5n5ZoXPUWwr7CgKRBhXZrSSNcDTIY9/msOQDXVsum
	8Vl9BGZtd4j0p8WtuldeR6tpQoDmr+MqRhmvHjMF+phEgVxR6XifGHUY4JjVrljJnclQrhx6DCS
	R/2Fq3ZjmRVk3SN5QFbtoukTVDiUk3yr849i2XuCJoC6Yxy/pB4nPUFyl8RUvMU3To5BD07O9SU
	f3wS1dcM4z2NeCDGbJfZiIhJi7zMYNK7WWvAufLw1M33i2/bMbtJACF/Sv6Gdjc=
X-Received: by 2002:a2e:be87:0:b0:3ae:25c8:dca4 with SMTP id 38308e7fff4ca-3ae7fa429f1mr90996951fa.26.1795995810902;
        Sun, 29 Nov 2026 15:43:30 -0800 (PST)
Received: from [172.20.10.6] ([31.173.87.203])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8050fdeasm84701541fa.15.2026.11.29.15.43.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 15:43:29 -0800 (PST)
Message-ID: <0100d9e7-140c-41f7-be26-f1148b101fe6@gmail.com>
Date: Mon, 30 Nov 2026 02:43:26 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Egor Shalashnov <shalasheg@gmail.com>
Subject: [PATCH v3] percpu_ref: replace the global switch lock with hashed
 locks
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org, dennis@kernel.org, tj@kernel.org,
 cl@gentwo.org, linux-kernel@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: D8B5340009
X-Stat-Signature: yt5tpdkqbpbd3zt4qa5r58pk6tco8ksg
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795995812-562703
X-HE-Meta: U2FsdGVkX1+9t0XSz2ayQYaG0g1bwwvV2wgoV2udXg2uVXlVwOtNJ87/vtat1+e5VrNku4kiU8W/G63LMviIrcoKLX1xeM5yzS9zOeD+xLxlOQbXugqBB6Ffw1MsEMpSDUvahcgwVLXq5ZeG0rVWLB4vIN+hRM7/XscOe/oyys1t9mNU04Bie8rJ+c+eTPO71lsugDTRClZ3y0VPdCPv6cBaDyHmiMxaUros4usElBSuLFFfNcLVdg2xK+pWGw+iAzI+QrKsVVh5Err/VPacOR/IWYBK3hL6V/oV8SXisZilIAeOVC4zIrAv6vceMhZg1nECAPksVP+eOJvNbh7k3pUIkw6CzFaEDMP+obkSJYmGjI/EdSGh30bdr6G8zc0QC2bpeNJSThXLZHM7JMePgX/H6pWjb0JOh8ZC4+UQGqQ8jQSBcGjAVdvHd0e0wXv0TWRiDJjwaBNcmlH7MYwHz7onxuThU8wfZgJPgILaXRA477YRmzfZrY/5jEvzjd+A4KsRHpZA+FkZD6b3TcC045/4Rsfkd+u0jtHcIDMj3CT313/6IuiAd52iSe9TAK2xLy64WDfxwDWhPmsuxdn4YLqMw+CZWNrNUmHbEnVSu0jYJbJcKdLm6emrMAlFn/Ngde6H6Wb433IubGpFxhfBcmTaJSoC73Dla32rGDHcKT5S1pWWifeW22CtpZ5kib/DheacOX0SOM7jLRLwhzJe7GqIGExXsVewKXpQE8xfVsNlrgaPjE0IG8TP6+UGzPWtMtpSw5+hCGc2jpjk6iJl4Kyw7QaKRFTgTTXEh5Ne0HD3K+xdNl8wPPDxquKzVd7NjgE22b7qv0F8W4afvGLHL+Jlh12R8hdCuEOf3I8wIsGqrR7+fC/wQm2Nl0iXXhoGp8zEX4ZYuc54HWnwIDDnx4sdlY+MX0wLJMNVvgkANUsm+eXDlkEKOwB6YXbeqk0q9+a6oaweotEUKJZI9dK
 SIU6ZFzh
 Ca1qoTmiXiy7x/nkTxL/Kb9asH9WySB/vsox6eb6gmoLSiAfJ/NqRvIy26daF7cgNe+G87anASWdQBwoxw1buktiveas/iJMtOAjjDH5SluqPWIxgrBzGT4V98Zzaf4rAYfT3/9S/+3XxU1Ik2ulWKKwmlyYaEDBoP1TbKs9oogMuQsy1i/kRYhoQlFWeFsozDo/dk2UQp/d5ynFmg8EZnvbrCvLG8fqBoge1J6rNhlmiAVay4CW7/xGtz7QN8uFj8WAtSZ5P8Zu0w5ZHc6AflTFXwd/YwRXqwEFVlavjN+6sNKbRE/nYFBFnkdpTg1NhcPvWGMPdFZ7Up7ZwBliVN1LR6sa+cmxEa7u5NO3HwK3sgA56sYzqR6BpmqatN0nFJ74vTZMRNaKifbIXlE9oI+UBz5XtoULTL7CiEOkN00P9d1tr44QCJB+BtCoDvQ9uUffc122FLD9FoX621kRPE40Hsh1thCscJPeYqaJPubei/KWtfgqaUTAtKu5vzqiHKW52YkjKPjKwXIJVnIGY0iJALlEQpu7z5ZImc/NhjNd5WdG+BIr+bAAeIVKycANRQjtzdmmU8//+mEnXhPNx+KTa3/hNGx6YFdNBU5FyDCBMEoivYwdvRO1SI0/MgUkA7cMXXsMlA3icNS7+fwQfKw+ZilDoioXzRgOI0cf2BAep5Zzsh0UvNsKXT1LkslGL80iBqB63LYWyDw/xcEKRzq2u5LfMHzyHfG16smYb5+JxcUWMmpxG/uSHZKwvGc/tKoFvLKYzsyWk5G0J7lXxA2IahvUvS5rwOSWh8ADbqeXP2oEdHcxqhY2mdX46PNx5mqV6gQCUyqaEi05UwDpHfXl3dg==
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

The contention was observed during full-volume discard in a
thin-provisioning implementation in an out-of-tree module.
Logical regions are processed concurrently, each requiring its
reference to be killed, drained, and reinitialized after processing
discard. Reinitialization also clears the per-CPU counters while
holding the switch lock.

In module-local fio discard benchmarks with 128 jobs, one pinned
to each logical CPU, the 64-lock implementation gave the following
completion times in seconds:

Volume (TB)    Global    Hash64    Speedup
          1     3.393     0.722      4.70x
          2     5.039     1.399      3.60x
          4     8.705     1.471      5.92x
          8    16.955     2.834      5.98x
         16    34.056     4.997      6.82x
         32    67.177     9.467      7.10x
         64   134.081    20.311      6.60x
        128   263.881    40.135      6.57x
        256   543.297    83.590      6.50x

Signed-off-by: Egor Shalashnov <shalasheg@gmail.com>
---
Changes since v2:
- Use a single lock without hashing on !CONFIG_SMP.
- Initialize the lock array statically and remove the initcall.
- Align each array element to an SMP cacheline boundary properly.
- Replace the custom hash with hash_ptr().
- Add the workload description and benchmark speedups to the changelog.

v2:
https://lore.kernel.org/linux-mm/c54762a0-ad7a-47ca-b260-29f44c4e1a33@gmail.com/

 lib/percpu-refcount.c | 69 +++++++++++++++++++++++++++++++++----------
 1 file changed, 54 insertions(+), 15 deletions(-)

diff --git a/lib/percpu-refcount.c b/lib/percpu-refcount.c
index f8d90689af9f..58089913fda7 100644
--- a/lib/percpu-refcount.c
+++ b/lib/percpu-refcount.c
@@ -1,12 +1,15 @@
 // SPDX-License-Identifier: GPL-2.0-only
 #define pr_fmt(fmt) "%s: " fmt, __func__
 
+#include <linux/cache.h>
+#include <linux/hash.h>
 #include <linux/kernel.h>
 #include <linux/sched.h>
 #include <linux/wait.h>
 #include <linux/slab.h>
 #include <linux/mm.h>
 #include <linux/percpu-refcount.h>
+#include <linux/spinlock.h>
 
 /*
  * Initially, a percpu refcount is just a set of percpu counters. Initially, we
@@ -36,7 +39,36 @@
 
 #define PERCPU_COUNT_BIAS	(1LU << (BITS_PER_LONG - 1))
 
-static DEFINE_SPINLOCK(percpu_ref_switch_lock);
+#ifdef CONFIG_SMP
+#define NR_LOCKS	64
+#else
+#define NR_LOCKS	1
+#endif
+
+/*
+ * Ensure each lock is in a separate cacheline on SMP.
+ */
+static struct {
+	/* Serializes mode switching and teardown within this hash bucket. */
+	spinlock_t lock;
+} ____cacheline_aligned_in_smp percpu_switch_lock[NR_LOCKS] = {
+	[0 ... NR_LOCKS - 1] = {
+		.lock = __SPIN_LOCK_UNLOCKED(percpu_switch_lock.lock),
+	},
+};
+
+#ifdef CONFIG_SMP
+static inline spinlock_t *lock_addr(const struct percpu_ref *ref)
+{
+	return &percpu_switch_lock[hash_ptr(ref, ilog2(NR_LOCKS))].lock;
+}
+#else
+static inline spinlock_t *lock_addr(const struct percpu_ref *ref)
+{
+	return &percpu_switch_lock[0].lock;
+}
+#endif /* CONFIG_SMP */
+
 static DECLARE_WAIT_QUEUE_HEAD(percpu_ref_switch_waitq);
 
 static unsigned long __percpu *percpu_count_ptr(struct percpu_ref *ref)
@@ -129,6 +161,7 @@ static void __percpu_ref_exit(struct percpu_ref *ref)
  */
 void percpu_ref_exit(struct percpu_ref *ref)
 {
+	spinlock_t *lock = lock_addr(ref);
 	struct percpu_ref_data *data = ref->data;
 	unsigned long flags;
 
@@ -137,11 +170,11 @@ void percpu_ref_exit(struct percpu_ref *ref)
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
@@ -265,9 +298,10 @@ static void __percpu_ref_switch_to_percpu(struct percpu_ref *ref)
 static void __percpu_ref_switch_mode(struct percpu_ref *ref,
 				     percpu_ref_func_t *confirm_switch)
 {
+	spinlock_t *lock = lock_addr(ref);
 	struct percpu_ref_data *data = ref->data;
 
-	lockdep_assert_held(&percpu_ref_switch_lock);
+	lockdep_assert_held(lock);
 
 	/*
 	 * If the previous ATOMIC switching hasn't finished yet, wait for
@@ -275,7 +309,7 @@ static void __percpu_ref_switch_mode(struct percpu_ref *ref,
 	 * isn't in progress, this function can be called from any context.
 	 */
 	wait_event_lock_irq(percpu_ref_switch_waitq, !data->confirm_switch,
-			    percpu_ref_switch_lock);
+			    *lock);
 
 	if (data->force_atomic || percpu_ref_is_dying(ref))
 		__percpu_ref_switch_to_atomic(ref, confirm_switch);
@@ -306,14 +340,15 @@ static void __percpu_ref_switch_mode(struct percpu_ref *ref,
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
 
@@ -352,14 +387,15 @@ EXPORT_SYMBOL_GPL(percpu_ref_switch_to_atomic_sync);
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
 
@@ -383,9 +419,10 @@ EXPORT_SYMBOL_GPL(percpu_ref_switch_to_percpu);
 void percpu_ref_kill_and_confirm(struct percpu_ref *ref,
 				 percpu_ref_func_t *confirm_kill)
 {
+	spinlock_t *lock = lock_addr(ref);
 	unsigned long flags;
 
-	spin_lock_irqsave(&percpu_ref_switch_lock, flags);
+	spin_lock_irqsave(lock, flags);
 
 	WARN_ONCE(percpu_ref_is_dying(ref),
 		  "%s called more than once on %ps!", __func__,
@@ -395,7 +432,7 @@ void percpu_ref_kill_and_confirm(struct percpu_ref *ref,
 	__percpu_ref_switch_mode(ref, confirm_kill);
 	percpu_ref_put(ref);
 
-	spin_unlock_irqrestore(&percpu_ref_switch_lock, flags);
+	spin_unlock_irqrestore(lock, flags);
 }
 EXPORT_SYMBOL_GPL(percpu_ref_kill_and_confirm);
 
@@ -409,6 +446,7 @@ EXPORT_SYMBOL_GPL(percpu_ref_kill_and_confirm);
  */
 bool percpu_ref_is_zero(struct percpu_ref *ref)
 {
+	spinlock_t *lock = lock_addr(ref);
 	unsigned long __percpu *percpu_count;
 	unsigned long count, flags;
 
@@ -416,12 +454,12 @@ bool percpu_ref_is_zero(struct percpu_ref *ref)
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
@@ -462,10 +500,11 @@ EXPORT_SYMBOL_GPL(percpu_ref_reinit);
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
@@ -474,6 +513,6 @@ void percpu_ref_resurrect(struct percpu_ref *ref)
 	percpu_ref_get(ref);
 	__percpu_ref_switch_mode(ref, NULL);
 
-	spin_unlock_irqrestore(&percpu_ref_switch_lock, flags);
+	spin_unlock_irqrestore(lock, flags);
 }
 EXPORT_SYMBOL_GPL(percpu_ref_resurrect);

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.54.0

