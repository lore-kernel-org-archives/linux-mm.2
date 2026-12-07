Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F240606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Ix2rD/Qy
Received: by kanga.kvack.org (Postfix)
	id AB22C6B05B1; Sun,  6 Dec 2026 23:15:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A3C546B05B2; Sun,  6 Dec 2026 23:15:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 92AD26B05B3; Sun,  6 Dec 2026 23:15:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1BD046B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:15:47 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8A4C5C0853
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:15:41 +0000 (UTC)
X-FDA: 85515873282.17.10788BC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id CB000180005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:15:39 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b="Ix2rD/Qy";
	spf=pass (imf16.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796616940;
	b=A06XCeDU9ntOD0+II32SDnQ7M9cUbWKNk1zLLLJUW7lhkkOuVkOjqwW78vHeF+169YAzI0
	Oknt9/kR71iiw8oS7mgi6AP/wlewk71CfQI5mmVVGMgCXEffd/Dk8CBNe98Q9QN0ZWaJTs
	APkxYErKB0GRiETuv8kX9vuTP0O5m5U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796616940;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zSX4shPyhVSXxWE7UDaEhtcNy5s0brBL1YhPlN8qO9E=;
	b=ZxiyRk0dL5rDV2TjvZUQs4FuENUSUck5KpiStRzDcXRF54splhtXh1WQ0WRoY1i1JRBL6i
	N4Q/5Z+5Eh+TVS7BdzoGi8FQgE8pdVIh1fGSmllFw+dNhQC22U6icYkA1xtCxJu8jEay8q
	rqxow2Iw95JuVANzS1PosVHsMGfTa8o=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b="Ix2rD/Qy";
	spf=pass (imf16.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DF97D6004E;
	Mon,  7 Dec 2026 04:15:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6983D1F0093B;
	Mon,  7 Dec 2026 04:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796616938;
	bh=zSX4shPyhVSXxWE7UDaEhtcNy5s0brBL1YhPlN8qO9E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ix2rD/Qy7Gdxzt/+fRP4tQ2qS3BMzOAEBdaGDs0fP8DPWg3b7LpCwuemdbqe0lUEr
	 AiSkgOHkHWIGEyqPWTq8PYHFIO6vJupjbReL43QM/jiIE3gE/DYbQf2Kl+S58k++H1
	 ryKxH4WX5dD+DuG1QfdcTxII45phlHjj+Jxj9SuM=
Date: Sun, 6 Dec 2026 20:15:37 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Egor Shalashnov <shalasheg@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, dennis@kernel.org,
 tj@kernel.org, cl@gentwo.org
Subject: Re: [PATCH] percpu_ref: replace the global switch waitqueue with
 hashed waitqueues
Message-Id: <20261206201537.d41706c07d347236f1dc071b@linux-foundation.org>
In-Reply-To: <20261207001028.523644-1-shalasheg@gmail.com>
References: <20261207001028.523644-1-shalasheg@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: CB000180005
X-Stat-Signature: hhhn1xqz9ie3t6jhxuks1ci6ux55fazp
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796616939-472737
X-HE-Meta: U2FsdGVkX18cy0Remflmj4H0KBFEiLPH7+AAC1c4ZQh3VckEgaid7fSx/xeb96YhsmjOCQbUPRHD5iy8dZvX0Bag1J8p0f4dcJNxtfyLOktQVE0isjl4yqlB8J0F36J3+n45CeIHFWtrtjhCZVofbaZL/ae03gJjLXhu7aOhyQMSo4bTimEPRJy9gQewCIarqugXJ/cxnmaLPLuVA46xIyto2X91/lyHh+7ljbnZw6a9HDlzqRfkPTe0f7piAcvomz7RLXiiMSmQ84m6rV+ItqDQzG2Rab8cz6lAsiJ5xi3/3UA65zrFFfu+b9WeDBU+9AJS8nERnmp9zS67ZWsCDPTlRAkhR9BJyRyKVCRDMBrD7Fz5m9/AL75B+kQ2zfTDlEzHBn/LwviH/VgvhC4tiJHkLMb3R/zEdNIT45phL7fZe3nc1T897eetd8sCPemMQ51mL1njehW///Ywc0Xv/AcrO3DbGAOv6hLGg5h7Xr54xZTuKNYad2ExLN0v9D3ALEZ4XTXZ4b3i+Ou41iGnqyKea+gWEyNvETwy7B+WfLZ143JHjVR1QAbePfMcjcxJwuW1D2B5l3GXupB/m8HvrfYaYrUfYbetzxUUhhaVFTCdyga6jPceulNlbxz8xoAkWMAJ67wU5sXaho2+tvR9MXOiarMGAJd8yA+k7C5wnmvI4FOS7Y1f+P0Ae1fT2waXh3qVmuMSJL+/MOygNMcie6kxDC4qXfhei0z/iucxPMXmoklPwMhe2AR+IMP8jN3459C5OAZuEMPkHvAgzUq2BkigUK/sXsAPHVOSe2nusYwH+n/rPO2gC7c8IroLIVa4kr7pcEJbYFgZjBHl9mGG8NNqjhChtbwIV23jKU4xrNoHYYMEt6qTYk/RJqDqPvwgETutABL4LEjFDt+h/cslRDJPcTNVS56OPVn40qHssT/jgFD79fg1+6KE2MnW8uyvO4NtrEbA5Gy2txNv2aM
 ATqRIrO4
 deaqFGASkFroqjJIIcvZDrPas/4puetKymAJm52hvEx+WVcwSExe0QKdlkpZjRw/L+Dki6WjsnDX/mIX+mQdtwV2PLd6C6hoAScR12jVA+d7Mfm1MWLcojGDR3bomh7zj9I0oCK3zZOSnJbnK6nuZVTBO0/LM/O0ovb7OYs1lqx89cllRkdV0nreS63Mw8vHqGQduldVfSJ1yWl2b/E60mOwN81nc3CrQiZ82NiJNMXCyCK9olmn16JXoZvnCelnGEPJlIHrn5syfUUQEyvqjhGc5QEi8gU5dTYm6an16m+4emlnK9AE7iOrluNG6FLJArekV45U+UeVODFPEsEQ3G7OUOQ0xl5h/BtxBtl+hmXk8s21aa/UrN2Ap74tU/L7b8p+cDiuygAk4h4AcgoJbT1NOrxcwS2AwUR8KWZSti4SJvoZ+q5Hve696VNy4TcWQPi5OnNQfGCm0yDWWH2aOeuZ8TbiQavIZ0bG0M/ByNb4yHHWX6crcCmZewlUVIaoGuHfmsg07UiZbNvb339oP3+RmRw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon,  7 Dec 2026 03:10:28 +0300 Egor Shalashnov <shalasheg@gmail.com> wrote:

> Currently, percpu_ref uses the global percpu_ref_switch_waitq to
> wait for mode-switch completion. Concurrent transitions of
> independent references contend on the waitqueue's internal
> spinlock. Completing one transition also wakes tasks waiting for
> unrelated transitions, causing them to recheck their conditions
> and go back to sleep.
> 
> This patch introduces a separate hashed array of 64 cacheline-separated
> waitqueues to reduce both lock contention and unrelated wakeups
> without introducing a separate waitqueue for each percpu_ref.
> 
> The issue was noticed while investigating full-volume discard
> performance in a thin-provisioning implementation in an out-of-tree
> module. Logical regions are processed concurrently, each requiring
> its reference to be killed, drained, and reinitialized after
> processing discard. Each percpu-to-atomic transition completes with
> an RCU callback that calls wake_up_all() on the shared waitqueue,
> even when no task is waiting for that reference.
> 
> In module-local fio discard benchmarks with 128 jobs, one pinned
> to each logical CPU, the earlier 64-lock results and the new
> 64-lock/64-waitqueue results gave the following completion times
> in seconds:
> 
> Volume (TB)    Locks64    Locks64+WQ64    Speedup
>           1      0.722           0.116      6.24x
>           2      1.399           0.207      6.77x
>           4      1.471           0.390      3.77x
>           8      2.834           0.668      4.24x
>          16      4.997           1.312      3.81x
>          32      9.467           2.354      4.02x
>          64     20.311           4.946      4.11x
>         128     40.135           9.532      4.21x
>         256     83.590          19.501      4.29x

Thanks.

We should be able to use wait_var_event()/wake_up_var() for this?  It's
256-way hashed and doesn't take a lock if nobody is waiting.

LLM spat out the below suggestion which I haven't checked closely. 
store_release_wake_up() was news to me!

: store_release_wake_up(&data->confirm_switch, NULL) is
: smp_store_release(), smp_mb() and wake_up_var().  wake_up_var() tests
: whether the waitqueue is empty without taking its lock, so it needs a
: full barrier after the store.  Without it the waker can see an empty
: queue while a new waiter still sees the old ->confirm_switch, and that
: waiter is never woken.

(I suspect that as wait_var_event() becomes more popular, that
256-entry array won't cut it on big machines.  We can address that
somehow when it happens, although that's a bit lame)

--- a/lib/percpu-refcount.c
+++ b/lib/percpu-refcount.c
@@ -5,7 +5,7 @@
 #include <linux/hash.h>
 #include <linux/kernel.h>
 #include <linux/sched.h>
-#include <linux/wait.h>
+#include <linux/wait_bit.h>
 #include <linux/log2.h>
 #include <linux/slab.h>
 #include <linux/mm.h>
@@ -70,8 +70,6 @@ static inline spinlock_t *lock_addr(cons
 }
 #endif /* CONFIG_SMP */
 
-static DECLARE_WAIT_QUEUE_HEAD(percpu_ref_switch_waitq);
-
 static unsigned long __percpu *percpu_count_ptr(struct percpu_ref *ref)
 {
 	return (unsigned long __percpu *)
@@ -188,8 +186,7 @@ static void percpu_ref_call_confirm_rcu(
 	struct percpu_ref *ref = data->ref;
 
 	data->confirm_switch(ref);
-	data->confirm_switch = NULL;
-	wake_up_all(&percpu_ref_switch_waitq);
+	store_release_wake_up(&data->confirm_switch, NULL);
 
 	if (!data->allow_reinit)
 		__percpu_ref_exit(ref);
@@ -309,8 +306,11 @@ static void __percpu_ref_switch_mode(str
 	 * its completion.  If the caller ensures that ATOMIC switching
 	 * isn't in progress, this function can be called from any context.
 	 */
-	wait_event_lock_irq(percpu_ref_switch_waitq, !data->confirm_switch,
-			    *lock);
+	while (data->confirm_switch) {
+		spin_unlock_irq(lock);
+		wait_var_event(&data->confirm_switch, !data->confirm_switch);
+		spin_lock_irq(lock);
+	}
 
 	if (data->force_atomic || percpu_ref_is_dying(ref))
 		__percpu_ref_switch_to_atomic(ref, confirm_switch);
@@ -364,7 +364,8 @@ EXPORT_SYMBOL_GPL(percpu_ref_switch_to_a
 void percpu_ref_switch_to_atomic_sync(struct percpu_ref *ref)
 {
 	percpu_ref_switch_to_atomic(ref, NULL);
-	wait_event(percpu_ref_switch_waitq, !ref->data->confirm_switch);
+	wait_var_event(&ref->data->confirm_switch,
+		       !ref->data->confirm_switch);
 }
 EXPORT_SYMBOL_GPL(percpu_ref_switch_to_atomic_sync);
 

Could you please try that with your discard test and tell us how it
compares with the Locks64+WQ64 numbers?


