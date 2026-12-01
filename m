Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BDAF0606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 01:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QZDjmUXJ
Received: by kanga.kvack.org (Postfix)
	id 04C686B05B8; Mon, 30 Nov 2026 20:53:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F17A76B05B9; Mon, 30 Nov 2026 20:53:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D91356B05BA; Mon, 30 Nov 2026 20:53:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id AC3746B05B8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:53:01 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 333C5C0D0F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:53:01 +0000 (UTC)
X-FDA: 85493740962.04.F79702C
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	by imf22.hostedemail.com (Postfix) with ESMTP id 57713C0007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:52:59 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QZDjmUXJ;
	spf=pass (imf22.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796089979;
	b=AiTBw1HaQQoZv15zKnLjJb5i9r3sdZnVKG0tojc1hqYrKf4vR0M0QQglfaA1BbDCZXnapB
	Iyj8kpp5NAfY2xeacxXNGJysWN2/cw2rQ7Y19P8UrJ5tDWJuKLAO0VdATXqf1qSUUSxyBi
	JtrPDcPg5VgUXlUbWJtG+VOgk6yt2q4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796089979;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UOk8WqKw3dNzDIhyg79OJ5O9B11pdpwZkNvz2sz4XAI=;
	b=JRvu2bUMTsLEg1dzOcCqCc7JN6bFnrXRIY68CsL7o+uPHivqonQgqIOgB/mueEf8NZFIvG
	tGIrqcnVWeUFB92JbYsthIZjkcRsJ5nCMR5OsH0DtZRv5qvVTsH6FKtoDCj8M5f8Ho+QKK
	dlaCv4krjL6pyAYSgRpznXlA7Zk4148=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QZDjmUXJ;
	spf=pass (imf22.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so100884335e9.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089978; x=1796694778; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOk8WqKw3dNzDIhyg79OJ5O9B11pdpwZkNvz2sz4XAI=;
        b=QZDjmUXJY7n7O+KkyyZjPm6KoI2x0H3j+1MDMNTSrjRB7xyw6A2/HMk0j45g7Ej1/y
         sUKSZdPpIBvnr2rcK/ZW0gQpAycGH0SGe70cxChMsAJbUA4RM65w9T9mHvYjKPc6uFzb
         tLoY2nmN9vpRLqMOKKBQOLkNcEIA3VlXb5Uh/ozeHzI12hp3zRHpmR3SohLNjdBQ4Lyt
         7VyRgo08za+vuwzKmQoJzM5coWb2AXSI7w1OJrDvDFMjN1I+KTQHiCCGTZhf30mDMfNo
         DECIF0o6mLbsGbbX33ZMSfu4tH9K62QwxQjYnDMUtNHo9ErCtb2TcridIIGvImY2vm3I
         h23A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089978; x=1796694778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UOk8WqKw3dNzDIhyg79OJ5O9B11pdpwZkNvz2sz4XAI=;
        b=GD195HLqG7gFRg+1MQlgPnt7EKS/VQ9KYuRJvyTYpmjQ7MHtg1G2Ez8eKovZIZpPHJ
         mpuduvQHbkCZAPp3jYfnqjGIJYnhClPL96H784Li4U5YdoSPsdkwkeTj93EZD7nIR9+A
         IKcsRGBwjgsJiTmkS//NcfKm6LMJVjn4/fGqxBE2Lggzo4wLjO9MUw7EGEO+LHnUQEZP
         d9eYqHWnwYuToFVo68el6Y0TCcjvroIwjCdHYzQ6hz9Rdm5gY/vKny610y7/FG4j0RcN
         uTDa5ao/qU6RqIMk/c6UEr4cUU2e/saJiuu2G6ToXYWxHcFKnqPrW9p0OMPhiSnZeCgh
         Ur8w==
X-Forwarded-Encrypted: i=1; AL+hErGg3MKyrZpNdFLvkbsbHMef5qc5vxZWLz5NN5QT+BRi0liEyNOCSBOSGq9H30obmelekSEfOrqs7Q==@kvack.org
X-Gm-Message-State: APuU4Z883LkEqAly2z9qB3ntUanjThtwSXdknGQAe8DNU7pYPDWHf4JL
	JPw5mFkmek/76ENK04P7DQcaAVNn4GKL7/LliZhElQqTVAS9j7ocHlMg
X-Gm-Gg: AZFdTZcKWxzpG82BM1iMlGay0lvBSjzYu9mft+VwcDpWbhewTGIU5ynL28l+QbFE9Zj
	c89LUGsS1PJvQijo5FmuunH1jVAEAzD6bl2APofJd+rNf1AjvcgqGqKPZAi+Q2J7fmwB+0Lolh2
	0NmTpwmzc00DbPBmCqjqLiCwYZeZ5PTlwNv91WWHTHJxJgM97YVjz59CHFmbhUrFLg0YTsA1VFH
	p78mXO3vFryp4V9Sf3Y3VlS2TYGVtJO0+WQxCmQKdEhQBziSNHKU8AR6ttyW6SOeietJF/tkPl5
	rMBMRA7kUflN4Skd01W8ZZBOf6eHCbyA/DqkWOKC8aJ8sxd9GxZfIkJB9X2jOjbQjGlUu1j3dLl
	7WGmba7ASzCyOrfJJCgWsuVCcMsZU3J4Zh3eBZO/Eyox+Sk0Ig8Urep7mWCw6v5NeXh5A9DE07U
	3qTW6NuDcelqk73tvdKhVbifXXeSOSM7kqmf0y6nNFriAmiaNigNg9NCyK0o4Gr3q9+IXFdpjLu
	1hvxa9zoaHtz7lHApgaGtd6vrVCkaE/GEztITln9xgSyvb6wnHYZu6SEGWLTjUFu0OGMkTFGUZb
	70ByKLW3qhXjTvYXr+huvfVkDzd7F2aaZeUBGg==
X-Received: by 2002:a05:600c:8210:b0:4bb:6a2d:b438 with SMTP id 5b1f17b1804b1-4bb88786c81mr697835255e9.0.1796089977931;
        Mon, 30 Nov 2026 17:52:57 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:57 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	Arnd Bergmann <arnd@arndb.de>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Kees Cook <kees@kernel.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com
Subject: [RFC PATCH v2 07/43] fork: Permit boot-time THREAD_SIZE determination
Date: Tue,  1 Dec 2026 01:51:39 +0000
Message-ID: <20261201015240.1017259-8-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 57713C0007
X-Stat-Signature: 9s3ahtbkwr6gcawqm8ukjauow4pd7meo
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796089979-183214
X-HE-Meta: U2FsdGVkX19U8RzN3sojcG95o+T3ho1WWEyPnTVMzJ13Mh4kTIPTrSFuvxe+BxKrc+zASjBBMGhVR2M0npX8TQ5MfIWRTGVTBzU8s70fOdD3QEv2Vet94hCWsb8NGuz4/W2Ei0vy0GTZS1sqCbaWhg21DT0KLDP3zz+xB9QN1JJga4H3EyLwzHJUdKInIRVzFYGawKqBDJnOiVwi7gLiRSW/8MBkcrSNxceH4HNndNTMyeeyl8Y2S3TvpMBKxPx5yWmNXaS+Cjgi7FkUCQV2PGkkeatQ6O9Wjoh9J+703MX02zQ60zg9VGSbodq0sXRQfKO3XPvUbNAb4Gid37byO/0Dd875lkd3wFKA3DiL6EyAuTrVPVJarGgItYT2LbcEUSF3CdhHvua62Ocq5eN4cBLeBCCom2M1IrReiXpK68OfRc/qB7stQ0BbsAYvowmSqgE8FYMWeyZeFdtD9RqkoE2dkjNdUcrE8nKkVfYDbcpe4wXKz+GC+QykYW45tYs6tVRyHEhjjOHsppHAwlqITVghwuaJ5s2Ene8sP2/+dyyf157AHBDX5RVnij1xq2WC/Udz9T0oeVh+4xw2Yz+XepmgXkI/hlUX9GR8kK/15dIBQSsKwLjfcLtZ9EgXyr5iDtz49IBazybNZ9mwa1C8sy08DwMq/MD7yVO9bjFlFz8FDJJ1/vmypFjELwGAGhISeQ1V6yEJPN5isJUwFCvigBiGbEirgzvrB2oprY/jmq6/iV0CkTTaq3W0b//h4KzSxsYhizDZnWw00Rlq1p3OzW2Neu46tuNMw5gCyxSkmSxNN8ednPM4l6sLpJ2l+InVycU7t2SsLX6D42RA6viLyCsyn7YkF3Vqteo4zK9+fq/sWci45HUyobjFulqm/bAaVP0qdS9RAFUO4B3ZNgW9BMI2j/yDSCAAPOj8EB8povZgPROwFoPsgYF13E2r/IUnCGquUQFGUJf4cl3Qq4t
 BY4EAFtQ
 1yDFr4+eiduEUczxxfM7lOuvIJnYruXSlRc8u9ET1C5P57HASoK7DtnWNDyVq0NzDYxK+u6iONdF6ZZNlABHW+2+7yKguRf1irJ4TrGQIfDc7CRz77g+KvB5OgWLOsg2SrppfBdqEXKn3x8Um8tqc43EQY5hmA63HG1gnEBCuCR25v0ACPcUlNbVJ8hQM1UWhU0JGoI4/QtBse16W3494mIQnepMCAumfy929o94jpIDl1wyc81p7gklTPMkxAJR3yH3zW5dLy7exk9doip4ZvXmqNk4JGqt7OzDdypJz70QKPm24XwoSzUhXbUfO0Hphpf0xfsBMzFPk5hPNmOyv+v2ZV3/FlIsVam9HMMl02z0Ksb4BDuVv4UdYDtt1Zpk8I3GydMpdhDFMGFR0fKanOvBMKK+WxyJX4VRlujAOxmxaLpUg4esfWEISVsSbBCRU5LY6F1emrrogBmiYMo7W/Ji24ENw+oeUjdeq+csLY59bfLk3tCGdj2U76CG9WHpsK2BSHSkb7O4juWMZXIxhUcZ1m4XXE7LbPynpI/z9bk1A9lAfvbUuvfObz/VB5kzgN+NR2ottrhpi7+L/V5E2Xp/s215RsYy9Hi6VmaZ+jAx/LE4LI9cRAztvpDBIYe6lbSXmFaJcc/5Zs6VKdO81IG0UoJYSXbre3PxT+Q+ySepghKMmpPSyS0xg0iOXqwqyu7QDgHV2yRF/yYJTMV5St6HdXTyYCmRZkrzPGlcgEDB7JUfAwE7sZCnyOErVxRgaeYsJxMszoOrb0K6e2ySdOJPz2lMnMdvg/+Ii+CQoFFQtuOeIDO736BPUayAikRSNoYmnemOByD1Zrils0t422iSun4ybYw0UG7ogATEbKNBgcZ0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

THREAD_SIZE is the size of a kernel thread stack. It has been a
compile-time constant, but with vmap stacks it must be a multiple of
PAGE_SIZE, so with boot-time page size selection it can no longer be
fixed at build time.

Defining THREAD_SIZE for the largest supported page size would waste
memory with smaller pages. For example, arm64 needs 16K stacks, but 64K
pages with a vmap stack require 64K; paying that with 4K or 16K pages
would waste 48K per kernel thread.

So allow THREAD_SIZE to be a runtime value. Add THREAD_SIZE_MAX and
THREAD_ALIGN_MAX, defaulting to THREAD_SIZE and
max(THREAD_ALIGN, THREAD_SIZE_MAX), and use THREAD_SIZE_MAX to size
init_stack, thread_union and the init stack in the linker script.

In fork.c, replace the compile-time split between the page allocator
and the kmem_cache based stack allocator with run-time checks of
THREAD_SIZE >= PAGE_SIZE, and make thread_stack_cache_init() return
early when stacks are page based. The weak stub in init/main.c is now
conditional on CONFIG_VMAP_STACK. KASAN's init_task_stack_addr() uses
THREAD_SIZE rather than sizeof() of the stack array.

No functional change when THREAD_SIZE is a compile-time constant.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Acked-by: Vlastimil Babka <vbabka@suse.cz>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 13e7b56091910f3533cee539b7c1ef857f61fe4d)
---
 include/asm-generic/vmlinux.lds.h |  6 +++-
 include/linux/sched.h             |  4 +--
 include/linux/thread_info.h       | 10 +++++-
 init/main.c                       |  2 +-
 kernel/fork.c                     | 53 ++++++++++---------------------
 mm/kasan/report.c                 |  3 +-
 6 files changed, 35 insertions(+), 43 deletions(-)

diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmlinux.lds.h
index 2a86599cb620..4df6c8fd38cb 100644
--- a/include/asm-generic/vmlinux.lds.h
+++ b/include/asm-generic/vmlinux.lds.h
@@ -56,6 +56,10 @@
 #define LOAD_OFFSET 0
 #endif
 
+#ifndef THREAD_SIZE_MAX
+#define THREAD_SIZE_MAX		THREAD_SIZE
+#endif
+
 /*
  * Only some architectures want to have the .notes segment visible in
  * a separate PT_NOTE ELF Program Header. When this happens, it needs
@@ -428,7 +432,7 @@
 	init_thread_union = .;						\
 	init_stack = .;							\
 	KEEP(*(.data..init_thread_info))				\
-	. = __start_init_stack + THREAD_SIZE;				\
+	. = __start_init_stack + THREAD_SIZE_MAX;			\
 	__end_init_stack = .;
 
 #define JUMP_TABLE_DATA							\
diff --git a/include/linux/sched.h b/include/linux/sched.h
index e4f6323d7855..2b649bbd668a 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1998,14 +1998,14 @@ union thread_union {
 #ifndef CONFIG_THREAD_INFO_IN_TASK
 	struct thread_info thread_info;
 #endif
-	unsigned long stack[THREAD_SIZE/sizeof(long)];
+	unsigned long stack[THREAD_SIZE_MAX/sizeof(long)];
 };
 
 #ifndef CONFIG_THREAD_INFO_IN_TASK
 extern struct thread_info init_thread_info;
 #endif
 
-extern unsigned long init_stack[THREAD_SIZE / sizeof(unsigned long)];
+extern unsigned long init_stack[THREAD_SIZE_MAX / sizeof(unsigned long)];
 
 #ifdef CONFIG_THREAD_INFO_IN_TASK
 # define task_thread_info(task)	(&(task)->thread_info)
diff --git a/include/linux/thread_info.h b/include/linux/thread_info.h
index 307b8390fc67..73d0a77a3c2c 100644
--- a/include/linux/thread_info.h
+++ b/include/linux/thread_info.h
@@ -89,7 +89,15 @@ static inline long set_restart_fn(struct restart_block *restart,
 }
 
 #ifndef THREAD_ALIGN
-#define THREAD_ALIGN	THREAD_SIZE
+#define THREAD_ALIGN		THREAD_SIZE
+#endif
+
+#ifndef THREAD_SIZE_MAX
+#define THREAD_SIZE_MAX		THREAD_SIZE
+#endif
+
+#ifndef THREAD_ALIGN_MAX
+#define THREAD_ALIGN_MAX	max(THREAD_ALIGN, THREAD_SIZE_MAX)
 #endif
 
 #define THREADINFO_GFP		(GFP_KERNEL_ACCOUNT | __GFP_ZERO | __GFP_SKIP_KASAN)
diff --git a/init/main.c b/init/main.c
index 3d619be281aa..2a44990521eb 100644
--- a/init/main.c
+++ b/init/main.c
@@ -849,7 +849,7 @@ void __init __weak smp_prepare_boot_cpu(void)
 {
 }
 
-# if THREAD_SIZE >= PAGE_SIZE
+#ifdef CONFIG_VMAP_STACK
 void __init __weak thread_stack_cache_init(void)
 {
 }
diff --git a/kernel/fork.c b/kernel/fork.c
index 5a0db5a89615..87c102ea8d62 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -393,45 +393,15 @@ static void free_thread_stack(struct task_struct *tsk)
  * Allocate pages if THREAD_SIZE is >= PAGE_SIZE, otherwise use a
  * kmemcache based allocator.
  */
-#if THREAD_SIZE >= PAGE_SIZE
-
-static void thread_stack_free_rcu(struct rcu_head *rh)
-{
-	__free_pages(virt_to_page(rh), THREAD_SIZE_ORDER);
-}
-
-static void thread_stack_delayed_free(struct task_struct *tsk)
-{
-	struct rcu_head *rh = tsk->stack;
-
-	call_rcu(rh, thread_stack_free_rcu);
-}
-
-static int alloc_thread_stack_node(struct task_struct *tsk, int node)
-{
-	struct page *page = alloc_pages_node(node, THREADINFO_GFP,
-					     THREAD_SIZE_ORDER);
-
-	if (likely(page)) {
-		tsk->stack = kasan_reset_tag(page_address(page));
-		return 0;
-	}
-	return -ENOMEM;
-}
-
-static void free_thread_stack(struct task_struct *tsk)
-{
-	thread_stack_delayed_free(tsk);
-	tsk->stack = NULL;
-}
-
-#else /* !(THREAD_SIZE >= PAGE_SIZE) */
 
 static struct kmem_cache *thread_stack_cache;
 
 static void thread_stack_free_rcu(struct rcu_head *rh)
 {
-	kmem_cache_free(thread_stack_cache, rh);
+	if (THREAD_SIZE >= PAGE_SIZE)
+		__free_pages(virt_to_page(rh), THREAD_SIZE_ORDER);
+	else
+		kmem_cache_free(thread_stack_cache, rh);
 }
 
 static void thread_stack_delayed_free(struct task_struct *tsk)
@@ -444,7 +414,16 @@ static void thread_stack_delayed_free(struct task_struct *tsk)
 static int alloc_thread_stack_node(struct task_struct *tsk, int node)
 {
 	unsigned long *stack;
-	stack = kmem_cache_alloc_node(thread_stack_cache, THREADINFO_GFP, node);
+	struct page *page;
+
+	if (THREAD_SIZE >= PAGE_SIZE) {
+		page = alloc_pages_node(node, THREADINFO_GFP, THREAD_SIZE_ORDER);
+		stack = likely(page) ? page_address(page) : NULL;
+	} else {
+		stack = kmem_cache_alloc_node(thread_stack_cache,
+					      THREADINFO_GFP, node);
+	}
+
 	stack = kasan_reset_tag(stack);
 	tsk->stack = stack;
 	return stack ? 0 : -ENOMEM;
@@ -458,13 +437,15 @@ static void free_thread_stack(struct task_struct *tsk)
 
 void thread_stack_cache_init(void)
 {
+	if (THREAD_SIZE >= PAGE_SIZE)
+		return;
+
 	thread_stack_cache = kmem_cache_create_usercopy("thread_stack",
 					THREAD_SIZE, THREAD_SIZE, 0, 0,
 					THREAD_SIZE, NULL);
 	BUG_ON(thread_stack_cache == NULL);
 }
 
-#endif /* THREAD_SIZE >= PAGE_SIZE */
 #endif /* CONFIG_VMAP_STACK */
 
 /* SLAB cache for signal_struct structures (tsk->signal) */
diff --git a/mm/kasan/report.c b/mm/kasan/report.c
index e804b1e1f886..7b170efd224b 100644
--- a/mm/kasan/report.c
+++ b/mm/kasan/report.c
@@ -366,8 +366,7 @@ static inline bool kernel_or_module_addr(const void *addr)
 static inline bool init_task_stack_addr(const void *addr)
 {
 	return addr >= (void *)&init_thread_union.stack &&
-		(addr <= (void *)&init_thread_union.stack +
-			sizeof(init_thread_union.stack));
+		(addr <= (void *)&init_thread_union.stack + THREAD_SIZE);
 }
 
 static void print_address_description(void *addr, u8 tag,

