Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AF71606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 08:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LtbpOk2b
Received: by kanga.kvack.org (Postfix)
	id 19A456B05B3; Tue, 22 Dec 2026 03:39:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14A5B6B05B4; Tue, 22 Dec 2026 03:39:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 088616B05B5; Tue, 22 Dec 2026 03:39:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AA8E66B05B3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:39:31 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EA39A401D6
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:39:30 +0000 (UTC)
X-FDA: 85570970100.19.BC718C9
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by imf10.hostedemail.com (Postfix) with ESMTP id 46792C0019
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:39:29 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LtbpOk2b;
	spf=pass (imf10.hostedemail.com: domain of 3PzcqawsKCLYgWhaodoejcdckkcha.Ykihejqt-iigrWYg.knc@flex--kaleshsingh.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=3PzcqawsKCLYgWhaodoejcdckkcha.Ykihejqt-iigrWYg.knc@flex--kaleshsingh.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797928769;
	b=Npxy7tkWOoN2hNYohJp332yGKJn550yeIMqHemRrArfzkViSH8jvR1tbXfmjLDoNn8MFtA
	iE7erKwulv/IKc2gkXJ7XfN3rLHS5ULSGi3zVM5EayS0EXIAv3Ss2lsJl710doapeXnjaH
	oDLZSHNW21faU0stqI5qlfr+frviNMk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797928769;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=mpRL1xz+9RW0YIpo/+IEIGyuvO35oT7xhqtEJutJt4Y=;
	b=UMpDoUoWRwCLLX8+Mrrj8cfFli/biGEJSWtMmWr4ypd53GCL9MEGQBIc0d+c1zlYETg+Fj
	XK8yKnBRchO3KPgbHrN5kNBJ2ayFb7/0RK9PEXpaiyrOYb6/HV854K5nM2klCK1iST5J8h
	OTZQAy/SvQ+g2Q8ScgO7yVgc5/P1414=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LtbpOk2b;
	spf=pass (imf10.hostedemail.com: domain of 3PzcqawsKCLYgWhaodoejcdckkcha.Ykihejqt-iigrWYg.knc@flex--kaleshsingh.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=3PzcqawsKCLYgWhaodoejcdckkcha.Ykihejqt-iigrWYg.knc@flex--kaleshsingh.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa8523538so548119eec.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 00:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797928768; x=1798533568; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mpRL1xz+9RW0YIpo/+IEIGyuvO35oT7xhqtEJutJt4Y=;
        b=LtbpOk2bO+SjFwlBEtLPiCEWTnrl3PwXpFl8jEj669Duz9CjiGU+w7pcD6C60qPWIO
         6mIjogiRaelB0atriJzlGYyXjoD87lFHMQzr1l5WeM1gttIZ+RDvvh9Bc8xDhLq0pFyu
         /V0utkWLSQquZGK+j66bGAZsmM0lEt8bPp5e7N4W0T/PoJxiUU1oDj2dxyGuI2X22v3v
         H66Em6kqT3sNg0VuuKJq9FzB0DdmqaI0ka+ac1Xnkrjxf8HAtcjbQyHKNbTRzQDIfWip
         SNf9fwGIOomnkhpO73N7IxuLXfgxy1QiRMFZFqr2tYY98xhXHgHtPIZOfOGhrnWpT1dX
         wdow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928768; x=1798533568;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mpRL1xz+9RW0YIpo/+IEIGyuvO35oT7xhqtEJutJt4Y=;
        b=nT1vEI5Gn4tSmtfbX6XY6h12Qp531ONEt/EhLWbYv3kPP6yu0dyhCF00P8qwMItyJZ
         scgFVooLjY4K2eveEcgIJZ2uRQtd/e61jCU3Q2P1jvrnZ3z14+ExbXYCbcUe8b35Y1i5
         43PYDp715q4jHnEjFC4YmUytWWq34HLV/rQXzF2rORzEkJhXB2oDfJOI0d5W27j/fudM
         hz5Xhv/y03dNJXTPbYFQp4m8w3dXCgebvKd26ZfskhM3h9RK7+fNSHP+ZpxDxU+eyTSR
         CYFQ+WvzzP3ybSlJnYeUxPC/tW1iSexHSdMq4TlX23NCeVNQIhg617N+Vxy5UQ1yNBbW
         dmvQ==
X-Forwarded-Encrypted: i=1; AL+hErFLQkKjOYCDCgrmyaBy2O6KKhylCoRrF0nd2/szsJmcfjkr31O/mU/7p7fyp2TAt0DUM8JyK+3wUQ==@kvack.org
X-Gm-Message-State: AB4q+uEnx8PlTGTge56ezlb6Xl2anmvG4DEBhstT02kI+iQ8wUEHU249
	cwyrZwffl70E7nU30zG1Ve98eb3szGa88B3j5NAaRjA6UsHvZQJFp3wlh1uaGfgGJbXNUpHzTie
	Dwsd/R6IydpScYVoFzJz5UC5Ucg==
X-Received: from dycpr2.prod.google.com ([2002:a05:7301:fd82:b0:389:e4b7:496e])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:cd94:b0:389:abd8:9f87 with SMTP id 5a478bee46e88-38b27905a8emr1880928eec.29.1797928767755;
 Tue, 22 Dec 2026 00:39:27 -0800 (PST)
Date: Tue, 22 Dec 2026 08:39:26 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222083926.1848361-1-kaleshsingh@google.com>
Subject: [PATCH 6.6.y] mm/slub: tolerate faults when reading a stale free pointer
From: Kalesh Singh <kaleshsingh@google.com>
To: stable@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	android-mm@google.com, android-kernel-team@google.com, 
	Willy Huang <willyhuang@google.com>, Martin Liu <liumartin@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Mike Rapoport <rppt@kernel.org>, Will Deacon <will@kernel.org>, 
	Quentin Perret <qperret@google.com>, 
	Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: 6af8eqtdfy6urwtfczp1qbfnxbk4ger4
X-Rspam-User:
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 46792C0019
X-Rspamd-Server: rspam01
X-HE-Tag: 1797928769-623150
X-HE-Meta: U2FsdGVkX182lUBBKMNvklIr8HNWOfF7gNp5WRk3IHb85NhA4hca4O/tyMt9wj4yp+Jg2EXOarOKAOzrXjqtI3fnbYVwaV8dMkilcai6DS/LcNECY8KgbW3OpAi2NDdSTW00o4EqsJZOqwom62IQ1PGZ9vNUCUQwwnGmWZilXdmHNlf8AjA8rbM/qe8awxZDyzch6VmMAvsmtWJGk/Sim2LGKCLmhmUvAayEhb6UBezT2nsHj8Pi4bvp+4RnbpATC6U7W64mX0BR3upcMURExVBJgf9lGBJbhaoO6Z1LluUUoKUR3Fo4c9FUS112tEWj18ExYgn1wH1mzpVvCa7xw9J6fjLFAYI3PDx8HsQqMXKdCl2nj2ZyWgKXBomWxyWPRZ5OdPxAbwebplIHc2vIfFTGi6Hn2/r9FltuA0PFBH8Kn4138jw2KnYlHbyIbt120w/qqKNKcaLDHdu4UYk96WmcUE87JpN/MPhNFCxr3P8VGzAnuqffBCxC8wdwIrj/cdAmDwiyFNQ0HiwxAtq57hEDDGW/HdqUQuT0QsrpTS8ITj/GiBadJvtuA+1AOoQ+ikjmbGtJ6fAjP1zI2/+7j3DY1NS9VQtEiGYAlb+aNYEuk1Q9iRAg8a6mSohBm48i/bG+6spqjriyoBylWE6NuamH8jxzC0yYtbpN+9GQXzITRZ28FEQ2Qwgvi/FqX0vO+cvDqxWS2yKDwzIj1YUW8QC/SvIIQ/d5/kXyn67dohv/a0lL2RWAM4hQ1uKXAu7pdN0pjlJF/48Vt9f2ofnM6Dyogn6I00A8feoD73nDuKnJu0sUzxDtKdgaxKEPOpH5UirZNM4QLV+WAHuFg0ahl1WOvY4Qs/fzxZquxO+7zZC6aecNXuSz9btn3YhsqK5vitG4/pWOZnZiBUlxAkd8w4Z7SHBubaM6G2FrJlVFIQ3/plVAKg7r95qyIt8TfvwlCv8ZYUlOwFpkdcK0izj
 81fVB3r3
 tRHv1YJ1ZuzWg40ykiPX2OpAvhRvKo5RIQFhKR9h4Tws6/6T66Q6xroNtafTnj2m3HKMuvJ6C89xPdlglqTzCaHVsZbA/VggJU/PIiupxtqUAeN+IPI3sRvYVYBg79T4MfGNIeBDuY7rf8SVJN2KOop782W2XyY4QWf0Bi0Tf/JEO6k6EMaGBTrvXEqScqzv13aWNOqYCgIuTPxInfXmFfrKPdl54oHQDf3Y+zuj7xJAXTy5jJ3KzFW86ZwKcC9kgh4DqbXJ51Vt9/9h9VYELxTSOvo3LZ2Q50vFwYKMeQqB9+x97YHSbps1VDJGWQSx2Z9zNk4mSszeS9Nd+nkkqeBMugmiaulFO6kwMsa6a+cPs/9ExQ52iliZ40qT7H5OcyIMX9oA7kqH8YQ5NBIcFODVs/baSsn+slOYaHkfUFdgv3NFcOAM8OsfzNitiM9KyqV1T2+6IKLWfqMy5xpwH2SwSB1zxlYQAIhRaAgMBGA5AmoOFRW4H9EZTQRLVIhjX9zCfO/Rahl2Nq3cgImIiLK9JhkB/qkWRbFtjh7S2xwlNJUwU+jFdf43I9o398wSYfwsqjtHz9B/80XqePu69C9O6axNUGmwrlJP8VqcA/M3zCbJSzrI+SEqotqzFH6atHaYj65+MQFODIIvACTAT5FGou1LJHIGjVK41iQ/kQSdEGxIKySTB5rrJ/XKBkkAZ2YG3u8ASOJn9yvsjiJN4573is8MaQl9gd9r7rFV9qeo1oB16nWi265emhQoWjy/Y3CBsRtzjMmnqffOmaHZRpV6yWeE2s0vVsg6FVmLh3M2x1URACL2mSa0xoa96PhcUOA5nB1AidxKM1e/e90SBZ+ocQYB1Cpg1uIgD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[ Stable-only: commit 17c38c88294d ("slab: remove cpu (partial) slabs
  usage from allocation paths") removed this code in v7.0 and cannot be
  backported on its own. ]

The lockless allocation fastpath reads the free pointer of the first
freelist object before the tid cmpxchg confirms that the freelist is
unchanged. If the task is preempted right after loading that object,
the object can be allocated, its slab freed and the page removed from
the linear map, for example by an unprivileged memfd_secret() user. The
read then faults and the kernel oopses. Only debug_pagealloc kernels
use copy_from_kernel_nofault() for this read.

Always read the free pointer with __get_kernel_nofault() under
pagefault_disable() and return NULL on a fault. A fault means the
object has left the freelist and the tid has changed, so the cmpxchg
fails and the NULL is never used.

A test module triggers the oops within 4000 iterations on arm64 and
x86_64, and patched kernels survive 200000 iterations. In an arm64
alloc/free microbenchmark the fix costs up to 4.5%. Always calling
copy_from_kernel_nofault() costs about 7.5%.

Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
Reported-by: Willy Huang <willyhuang@google.com>
Suggested-by: Martin Liu <liumartin@google.com>
Cc: stable@vger.kernel.org
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Will Deacon <will@kernel.org>
Cc: Quentin Perret <qperret@google.com>
Cc: Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>
Signed-off-by: Kalesh Singh <kaleshsingh@google.com>
---
Android hits the same race when pKVM donates a just-freed slab page to
a guest. Android's pKVM injects the stage-2 abort into the host and
this read recovers. In upstream stable kernels pKVM BUG()s instead.

I used AI tools for parts of the analysis, the reproducer and the first
draft of this patch, and reviewed and tested the result myself.

 mm/slub.c | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 4ada836b8e97..3c73aa322b54 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -435,15 +435,29 @@ __no_kmsan_checks
 static inline void *get_freepointer_safe(struct kmem_cache *s, void *object)
 {
 	unsigned long freepointer_addr;
-	freeptr_t p;
-
-	if (!debug_pagealloc_enabled_static())
-		return get_freepointer(s, object);
+	freeptr_t fp;
 
 	object = kasan_reset_tag(object);
 	freepointer_addr = (unsigned long)object + s->offset;
-	copy_from_kernel_nofault(&p, (freeptr_t *)freepointer_addr, sizeof(p));
-	return freelist_ptr_decode(s, p, freepointer_addr);
+
+	/*
+	 * The lockless fastpath calls this before its tid cmpxchg confirms
+	 * that the object is still at the head of the per-cpu freelist. If
+	 * the task was preempted after loading the object, the object may
+	 * have been allocated since, its slab freed and the page removed from
+	 * the linear map, e.g. by debug_pagealloc or memfd_secret(). The read
+	 * below then faults. That can only happen once the object has left
+	 * the freelist, so the cmpxchg will fail and the value returned here
+	 * is not used.
+	 */
+	pagefault_disable();
+	__get_kernel_nofault(&fp.v, (unsigned long *)freepointer_addr,
+			     unsigned long, fault);
+	pagefault_enable();
+	return freelist_ptr_decode(s, fp, freepointer_addr);
+fault:
+	pagefault_enable();
+	return NULL;
 }
 
 static inline void set_freepointer(struct kmem_cache *s, void *object, void *fp)

base-commit: 0ad7a9343d6d5b101c34035514f78da107e48a81
-- 
2.98.0.rc2.307.g244b56dba8-goog


