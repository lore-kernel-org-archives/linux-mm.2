Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3923606A336
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 05:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=XwXTtbkd
Received: by kanga.kvack.org (Postfix)
	id C4DAB6B05B0; Mon, 21 Dec 2026 00:10:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C249C6B05B1; Mon, 21 Dec 2026 00:10:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B12E06B05B2; Mon, 21 Dec 2026 00:10:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 401946B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 00:10:29 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1EA401C4E35
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:10:27 +0000 (UTC)
X-FDA: 85566814494.11.13BCB83
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by imf03.hostedemail.com (Postfix) with ESMTP id F34EE2000E
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:10:22 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=whu.edu.cn header.s=dkim header.b=XwXTtbkd;
	spf=pass (imf03.hostedemail.com: domain of 2024302183046@whu.edu.cn designates 162.243.164.118 as permitted sender) smtp.mailfrom=2024302183046@whu.edu.cn;
	dmarc=pass (policy=none) header.from=whu.edu.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797829825;
	b=qQdsm72Zxn+V2aH4lRe5axJICTlssk4PGPrgDonZbIz3V5Ijn+f+TMVV36ubxzQ085jGUh
	w1MzF7QyEyF3gWDzT+k9e/2kWe4YN05b2t/oKu2v1Ur/h8bsvUhOXKM2cW19Est73/hjjc
	ZGlu2v2PJtObpVR43fLWlNtZ9khbcsM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797829825;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=fUszAdz8JLvCVcBrynGyrFwAOWf+vtqJYRvZIwlPNXk=;
	b=w8gtufzB+McpJu8yrwGKumliTlFKHNgIR3bITFE9Ucxsjsy1HQJPURLyvIGJy05JK53hN9
	yX5e1KymnyKbKpZvnb6EBZh84cHBrzXMfiRlR01oUA8WwH51AnGnlKW5TqlXCR1Dal2ahI
	JqaEZhAipaNk5j9nMr+/gn6PcKexR1Y=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=whu.edu.cn header.s=dkim header.b=XwXTtbkd;
	spf=pass (imf03.hostedemail.com: domain of 2024302183046@whu.edu.cn designates 162.243.164.118 as permitted sender) smtp.mailfrom=2024302183046@whu.edu.cn;
	dmarc=pass (policy=none) header.from=whu.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=fUszAdz8JLvCVcBrynGyrFwAOWf+vtqJYRvZIwlPNXk=;
	b=XwXTtbkd5C83C9o062Zad6vKB2QQsLwgUYsv9ojIqjPbakNtIDH9wLXovUbGSa
	dJqtOU5rhrqnGmp4LnTvgSOO9uW/Z4XxhsOr2b1ET71ZHbc8U+ziEHyx/GUBiBwu
	J0E8NO4qxD+src4IgcfFv7qIw69UZkW/foC0pqkpE8bnQ=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgCHfRi6tChr+baKAA--.35063S2;
	Mon, 21 Dec 2026 13:10:18 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wC3ct25tChrL9MaAQ--.51439S2;
	Mon, 21 Dec 2026 13:10:18 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Catalin Marinas <catalin.marinas@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: [PATCH] mm/kmemleak: serialize scan_thread lifetime without holding
 scan_mutex
Date: Mon, 21 Dec 2026 13:10:06 +0800
Message-ID: <179782980660.186134.4965535990944003511@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgCHfRi6tChr+baKAA--.35063S2
X-Coremail-Antispam: 1UD129KBjvJXoW3Jr43Ar4kKF1xur1DCr4rXwb_yoWxZF1Dpr
	Wjyry2yrW7Ar4kur4jva4kXr4UKr4xWFWUtFy2kas5u345Z3yfZFWFkFy7Ar1fCFyktr1a
	vF4FgrWkur4DtF7anT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkEb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAK
	I48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1D
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWU
	JVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jJSd
	kUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUICGsn9bQbqwAAs6
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: F34EE2000E
X-Stat-Signature: 69n3gay7c6cueq4sj95pnpcj17cqkyga
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797829822-793804
X-HE-Meta: U2FsdGVkX1/omFnDGFSnr8xlmGyr8XNghLlt3OzK9BD+hoGJEBBUcBLS3dKHhExDWM8Zq9myx2he+DvKmOlIwZdGTSr0OqBNIMTDqUWUH24RHb18oe+hTd+oF4MN+JAceEkXZBab47fPDCCYAmjh1oi/abWrnkYJ9Y48Ip8Rn1gGIFevH1eN1hA3J00Q/7RrdsxJrOU5tbswdqydNuICkm/rHkt/yFCpix1FRlFXRU4rC5Od0hNTCuCnAkGsN7waBO5F9eltc1FfhnrIWdQ9anoKijDkIDTHlh61BQ6OPVDYb/ueHQlht/mA1IgM6+Hk1iCZfkloA/TX0z/mxhQ8sxHKFPF39qAYogxYR9qFJnkyOWcVVy1mIm3hE48F0S7CLxqnKN+iGfvf5FIHVEVtDXRtcKveyzb3nyNe00h/CLSG3dffu9S6qJX4DtYogWNWxI9QE9O9vpIDzDXJj4kxVaE3NUN9ejaPnnc81tHP5SF0hF2UnksO/dUSKL4uV8jihDhLwMt8Z+P69A7d2FPCOvoC2AxMF9kNYuh+fxtsHiYmFvCHkc6RWRo8DsCRjdJuYc/LWx+J4iD0z91T/Qtv6TEISmTLf9/MU7uNLZqXdhCUMb+07xzE139BkphNIna0AkoLnuvV+E8blZgy83RkDAaitjL16UZqnUA/WVkxEpuuIU+54aRw4hwkbvleDsGTLuWav4vrjm5T5+Pc0u9u1nbiB5rpWfXKPIQexaGMc6aWGAbu9UWrjjhp2hTuJLwOFucUOV5HA/fkQ05Ht6hy6zB1f4GmPW0ZJR31vzfMlEVusBcS8HHMwWDv2GGcedJUqj2slIQASKYRiPAf0p9omLOAHSts14lvTZuG1o4vB1J/FMRWlrUk3MiExzyjLGwnC+4panT7gII8ZfYLtmYCHiFD6RNMNKbTatLyi3nDTMkD4FIOVHEB457wNe7hd6T/PG2J7k/ylpFF4feeTSi
 k0loFVss
 IJ1XAvZsMNo9Rmg6J9zZBJ/HEs9eCqjhgX4sAbPCybMZSfNk4fAQPcZlPIg9Lxi/htic0RhrfkIyU7Wam7kDCRD03GRDWtPI689h/WRBIU5CQdC+EqeWIqkPQWzu3IGnjkNhQCS/52AW+k7Wt9/5mIpMEJC2eBJo6L/CbrvgCC516hj4O4MhohMkCbSDdzTtOl00FBZLs1sfm/B5MfPZdm0fBLXueQgk0F0Zwh0YdKQV+mtVwdYzVhNn+dfTRwcBlL3prdHo8Sy+mxvvgX8J2uTy93oa2/f1QYwSngfpDEpz6U0IGbydl9QcqvRmgifJOF46X/Ibfh/QhbxvleTBYl1CKY6k7SWQ0f5ZaTpKNK4OD/S2kQ/M/Tu5X+UIB5P5mFdpC+7p0jov45rsbmZ3cgxQH07rsH6ZqFUe3OQcTaX9v2yf3g+6R74H/4OTPbzGg2NW3AqV9pDljmQ7Rzq1pAswQztkBMNSGY3Pj84fbZfQLZ3QphkTtW6cK21bOkRsmet2mIY6+iGbbJUE1zSYLhLdB+53wHwSD/pn+bVdLWqZ+g0XEZQtEHEMgi4HMfKoRonWa6TOaxRWxVEetz9XzIGI3vRx+Rzn4b10JM3juacXzSuuJ0wUi2MVfvQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Writing "scan=off" or "scan=<secs>" to /sys/kernel/debug/kmemleak
acquires scan_mutex in kmemleak_write() and then calls
stop_scan_thread() -> kthread_stop(scan_thread).  Meanwhile,
kmemleak_scan_thread() acquires scan_mutex inside its loop before
re-checking kthread_should_stop().  If kmemleak_scan_thread() enters
mutex_lock(&scan_mutex) while kmemleak_write() holds scan_mutex and
waits in kthread_stop(), both tasks deadlock permanently (reproduced in
QEMU with CONFIG_DETECT_HUNG_TASK).

Introduce a dedicated scan_thread_mutex to serialize start_scan_thread()
and stop_scan_thread() across kmemleak_write(), kmemleak_do_cleanup(),
and kmemleak_late_init() without holding scan_mutex during
kthread_stop().  Check READ_ONCE(kmemleak_enabled) under
scan_thread_mutex in start_scan_thread() so a concurrent
kmemleak_disable() cannot race to leave an orphaned scan thread running.

Fixes: 3c7b4e6b8be4 ("kmemleak: Add the base support")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 mm/kmemleak.c | 92 +++++++++++++++++++++++++++++++++------------------
 1 file changed, 60 insertions(+), 32 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 20c0eb41c873..caef37b48d9c 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -37,9 +37,10 @@
  *   scan_mutex is held. At the end of a scan, the gray_list is always empty.
  *   Note that the kmemleak_object.use_count is incremented when an object is
  *   added to the gray_list and therefore cannot be freed. This mutex also
- *   prevents multiple users of the "kmemleak" debugfs file together with
- *   modifications to the memory scanning parameters including the scan_thread
- *   pointer
+ *   prevents multiple users of the "kmemleak" debugfs file from running
+ *   concurrent scans or cleanups.
+ * - scan_thread_mutex (mutex): serializes starting and stopping scan_thread
+ *   without holding scan_mutex across kthread_stop().
  *
  * Locks and mutexes are acquired/nested in the following order:
  *
@@ -247,8 +248,10 @@ static unsigned long jiffies_scan_wait;
 static int nr_suspects;
 /* enables or disables the task stacks scanning */
 static int kmemleak_stack_scan = 1;
-/* protects the memory scanning, parameters and debug/kmemleak file access */
+/* protects the memory scanning and debug/kmemleak scan/clear operations */
 static DEFINE_MUTEX(scan_mutex);
+/* serializes start_scan_thread() and stop_scan_thread() */
+static DEFINE_MUTEX(scan_thread_mutex);
 /* setting kmemleak=on, will set this var, skipping the disable */
 static int kmemleak_skip_disable;
 /* If there are leaks that can be reported */
@@ -2192,11 +2195,13 @@ static int kmemleak_scan_thread(void *arg)
 
 /*
  * Start the automatic memory scanning thread. This function must be called
- * with the scan_mutex held.
+ * with scan_thread_mutex held.
  */
 static void start_scan_thread(void)
 {
-	if (scan_thread)
+	lockdep_assert_held(&scan_thread_mutex);
+
+	if (!READ_ONCE(kmemleak_enabled) || scan_thread)
 		return;
 	scan_thread = kthread_run(kmemleak_scan_thread, NULL, "kmemleak");
 	if (IS_ERR(scan_thread)) {
@@ -2206,10 +2211,13 @@ static void start_scan_thread(void)
 }
 
 /*
- * Stop the automatic memory scanning thread.
+ * Stop the automatic memory scanning thread. This function must be called
+ * with scan_thread_mutex held.
  */
 static void stop_scan_thread(void)
 {
+	lockdep_assert_held(&scan_thread_mutex);
+
 	if (scan_thread) {
 		kthread_stop(scan_thread);
 		scan_thread = NULL;
@@ -2401,6 +2409,45 @@ static ssize_t kmemleak_write(struct file *file, const char __user *user_buf,
 		return -EFAULT;
 	buf[buf_size] = 0;
 
+	if (strncmp(buf, "scan=", 5) == 0) {
+		ret = mutex_lock_interruptible(&scan_thread_mutex);
+		if (ret < 0)
+			return ret;
+
+		if (!READ_ONCE(kmemleak_enabled)) {
+			ret = -EPERM;
+		} else if (strncmp(buf, "scan=on", 7) == 0) {
+			start_scan_thread();
+		} else if (strncmp(buf, "scan=off", 8) == 0) {
+			stop_scan_thread();
+		} else {
+			unsigned int secs;
+			unsigned long msecs;
+
+			ret = kstrtouint(buf + 5, 0, &secs);
+			if (!ret) {
+				msecs = secs * MSEC_PER_SEC;
+				if (msecs > UINT_MAX)
+					msecs = UINT_MAX;
+
+				stop_scan_thread();
+				if (msecs) {
+					WRITE_ONCE(jiffies_scan_wait,
+						   msecs_to_jiffies(msecs));
+					start_scan_thread();
+				}
+			}
+		}
+
+		mutex_unlock(&scan_thread_mutex);
+		if (ret < 0)
+			return ret;
+
+		/* ignore the rest of the buffer, only one command at a time */
+		*ppos += size;
+		return size;
+	}
+
 	ret = mutex_lock_interruptible(&scan_mutex);
 	if (ret < 0)
 		return ret;
@@ -2424,28 +2471,7 @@ static ssize_t kmemleak_write(struct file *file, const char __user *user_buf,
 		kmemleak_stack_scan = 1;
 	else if (strncmp(buf, "stack=off", 9) == 0)
 		kmemleak_stack_scan = 0;
-	else if (strncmp(buf, "scan=on", 7) == 0)
-		start_scan_thread();
-	else if (strncmp(buf, "scan=off", 8) == 0)
-		stop_scan_thread();
-	else if (strncmp(buf, "scan=", 5) == 0) {
-		unsigned secs;
-		unsigned long msecs;
-
-		ret = kstrtouint(buf + 5, 0, &secs);
-		if (ret < 0)
-			goto out;
-
-		msecs = secs * MSEC_PER_SEC;
-		if (msecs > UINT_MAX)
-			msecs = UINT_MAX;
-
-		stop_scan_thread();
-		if (msecs) {
-			WRITE_ONCE(jiffies_scan_wait, msecs_to_jiffies(msecs));
-			start_scan_thread();
-		}
-	} else if (strncmp(buf, "scan", 4) == 0)
+	else if (strncmp(buf, "scan", 4) == 0)
 		kmemleak_scan();
 	else if (strncmp(buf, "dump=", 5) == 0)
 		ret = dump_str_object_info(buf + 5);
@@ -2497,7 +2523,9 @@ static void __kmemleak_do_cleanup(void)
  */
 static void kmemleak_do_cleanup(struct work_struct *work)
 {
+	mutex_lock(&scan_thread_mutex);
 	stop_scan_thread();
+	mutex_unlock(&scan_thread_mutex);
 
 	mutex_lock(&scan_mutex);
 	/*
@@ -2528,7 +2556,7 @@ static void kmemleak_disable(void)
 		return;
 
 	/* stop any memory operation tracing */
-	kmemleak_enabled = 0;
+	WRITE_ONCE(kmemleak_enabled, 0);
 
 	/* check whether it is too early for a kernel thread */
 	if (kmemleak_late_initialized)
@@ -2612,9 +2640,9 @@ static int __init kmemleak_late_init(void)
 	}
 
 	if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK_AUTO_SCAN)) {
-		mutex_lock(&scan_mutex);
+		mutex_lock(&scan_thread_mutex);
 		start_scan_thread();
-		mutex_unlock(&scan_mutex);
+		mutex_unlock(&scan_thread_mutex);
 	}
 
 	pr_info("Kernel memory leak detector initialized (mem pool available: %d)\n",

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0


