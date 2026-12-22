Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 169A5606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 08:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mrBNg50R
Received: by kanga.kvack.org (Postfix)
	id 592016B05B2; Tue, 22 Dec 2026 03:39:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 541BA6B05B3; Tue, 22 Dec 2026 03:39:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 47F036B05B4; Tue, 22 Dec 2026 03:39:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BE1496B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:39:29 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 15EBA14021B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:39:29 +0000 (UTC)
X-FDA: 85570970058.13.0AF1D63
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by imf20.hostedemail.com (Postfix) with ESMTP id 62E111C0015
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:39:27 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=mrBNg50R;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of 3PTcqawsKCLQeUfYmbmchabaiiafY.Wigfchor-ggepUWe.ila@flex--kaleshsingh.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3PTcqawsKCLQeUfYmbmchabaiiafY.Wigfchor-ggepUWe.ila@flex--kaleshsingh.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797928767;
	b=omi4XInFiEW4qeicH6dpR4nfhAJ687IboRqip+nfBrrYC4/h7fKhbKgldTUauzYfysmQr1
	WCqjnpE+bHF9Y2tZ8Cx8f9rS1agKCV0mlYx9HiFEtPB3bRJvf1floSjsbVpj/GXNTrvGH5
	0hNqNfvBbmBf3bQJe+MubjZdVMqhFiA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797928767;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=fPfbw0as+lqSVbM1B2BFruYLxlabRySHuiYQUgaFhmk=;
	b=ZgyooKq7aDeQA6gwA4Llas1J6g+lp4d9phZnF8+NG6onrSKn283rd3cLYMq6PH/3Nh3GlA
	1KzkUa3CuExmmsIfy8NjJKLOhwK34Gq/JQnzkZ5GOcx6AiZv2OgydXuKwaIaxpngX5SBwD
	k15Ez40AKgyT2x0RYxNOe26fryoKHHQ=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=mrBNg50R;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf20.hostedemail.com: domain of 3PTcqawsKCLQeUfYmbmchabaiiafY.Wigfchor-ggepUWe.ila@flex--kaleshsingh.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3PTcqawsKCLQeUfYmbmchabaiiafY.Wigfchor-ggepUWe.ila@flex--kaleshsingh.bounces.google.com
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa8523538so548093eec.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 00:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797928766; x=1798533566; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fPfbw0as+lqSVbM1B2BFruYLxlabRySHuiYQUgaFhmk=;
        b=mrBNg50RRgp9krFJYhaHC39S8uqM2/JLobKuVfHnh2rq9uuQe364m83O9W9r9IoCl1
         sj8dw2ycceRRWTRtq74PduCd1dj79ykgjS7KjS1fqaYY0sFBojpXpxXO3CTH2GDGcdLZ
         o5CpT5tZvnyW/Nn2xsx+L5nVEf3R1kVOLKrVYtNYYtaxiIgwV5c4cWtZVtsBhvJae9fl
         S9YBudSQDpIC6DkrYtI7hQvh0wq3iywhYj1XOV8eYoW49+d85vYz80ptllmQupRmmEsH
         SKeDsojK3J/1807llX3Rg97k6SoYDYKl/zTeHT2pNRvL8RSs5GD/aQUZiMEbgtSu99oR
         SjQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928766; x=1798533566;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fPfbw0as+lqSVbM1B2BFruYLxlabRySHuiYQUgaFhmk=;
        b=Ud1JuaHHPKA6pFjVJa9thaV0QgZNMSlGRjFju8mBP/IlJv+fCJp2uFVJ9+CnduS2xQ
         KikCZ4E547fqRXNNlFW1TihzSCeWXbfj5q3qnEQ3c7Kr5D2Vsc5ldRpE9jPkucfhUFNH
         Bp9IJraXxCytPSgxzAEkLqDCilCZLC3MPv3CzFnAaGF9bi78e7WmzPbWmXzFaoWvtLoj
         FMiEbDoDCO8hYD0lFr3o67wLgXOvuzR2liUW1cvjy8J/205rysOjeKL55GwDvJws7f0x
         LxK4FfJ/3RglKC317ChhoB2oVThbolowAx2nawCMHASQS5Zi1PzPOkXHnyCvieZhK1Hd
         Eo6Q==
X-Forwarded-Encrypted: i=1; AL+hErF4zEOzndq8yDIi4J8JDrKtIKB+XamLiD0KPcx+Fq+i9R/Z0cL8ye9n83wqp4Sp2yi09xCUBHmgCg==@kvack.org
X-Gm-Message-State: AB4q+uHx9nYxYvQmvyAbUpIPmCl22ENMEEwao3HcuMkVSZ2ckvxzBlU/
	cdt7WiADiR+7HLnDpXyRWPGa/dvJ5esUyfJQjY43rz1eg3N2rEKXvfMuCF8xWGv5TiitnZL62wb
	wBEymlGq9oEfWo8Qt+ev5O/GJOA==
X-Received: from dlgu28-n1.prod.google.com ([2002:a05:701a:cc1c:10b0:1be:f39:d508])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc8c:10b0:1c7:4301:e0a9 with SMTP id a92af1059eb24-1c9b78e4139mr1168404c88.25.1797928765986;
 Tue, 22 Dec 2026 00:39:25 -0800 (PST)
Date: Tue, 22 Dec 2026 08:39:24 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222083924.1848018-1-kaleshsingh@google.com>
Subject: [PATCH 6.12.y] mm/slub: tolerate faults when reading a stale free pointer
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
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 62E111C0015
X-Stat-Signature: mqquoqkja33o1duiu34eaz9iamcw74t9
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797928767-197580
X-HE-Meta: U2FsdGVkX1/Nz93QI/46GtfUq3zCI/75AgGinUbEPXdiuKRIvqAHhweVIsiERzCA6PbReXrrkNC1kyInA4T+2+xMZQ14tKxI+qGNWOv4sdFReQtRQ9UEiSY/ydN3fMEK687HpoO30H1owyAwRUE8u5Ew068BowycrqguKpokiAl49IV5dqkWFTGtT+WNhONGMoR29Rtac0Usx3tj4BqOdQOVsN786PTIG0jNHKFvphqTWw0tNvHjbK92HPl8uVHM5gqLfJGxSS7MYjtFhE1ha/DolSJ8xPA6wYLNImB9bWs2Z2ehAuoqnNHjgSMoszdGSOY7Lf9nMwMaKqPml/sBLEiFdavTA3SjCKSgEukIadTqJZRPGgrm4BYmEbhmOnsFD+JkmC2KI266BSgAwY64j4pixkEyTIL+DNaSF8OVwd9lehWc6Wd0JndANyjsEJIO2Q2kkdfxaKPJKAjtRTRdu6dqFJfrXHaTNwwOzyD35H+OA0Bvvl6Pxr4FmR3P72zYLpD9/PbUALWgwtm2jY8hS4C01NYatuMIrs1HXP9AYPOInS6Bv9uI1A4SVJH4Ke0be8chXTqCC6l9TkniMDj7AQ87yCbn+DriJJidODZ2VSu8KPFEMsblPfJL+Ed+smYQ4Fsh9uuA8b5mig+EIDFRKLiA2/PuAEgq/YMWuSBpUM9tmKoETeGylTK+/BLk2iFbt0rsJLEba0YgZS1gK65ippK5cMyhYgeTiU8aMiJGYrisXrB1c0RYmO1b9w7+AG01LDmHzEejf+JonbgMm4lAqSzEclJViEoGgRsqUHT9toIn1czKU8kvVGaNQ97l64fyWQOtFi+SlWpg58IL9yaPjbhAMD8bSdIFEVK9iS52llIk8x6AbUWfn2keETrvjrPpxfqrYKu+gtgc7uJ/bJd4pOpPjtCA8weIfJa0O4WEO2ZmtqtVbPxuYXb1wzWZQKCKuD4SaJA/J8yofsOSj2c
 Sb+T4EcQ
 QCZLqy3v78rvDwgZV13JUmsfoY5Kxdityj5eYRiLxIYmKFs5N1c+jzUpxsYPrBZkUmJB/csWCWpLKpgLUFiAcMdxYQTl5ooy051seTjU75g1veBsLljG66slf5M3U57LeTMnUhHBWf+oWaaJyB4wzK8ZV41Aut32i5vuJylCXtkxdCkADQVr55Nru+2KUf7VKkMbwDve7KWLHyIzFn4HEkZLG/n7ZMKYYFb4eE+8bBz39atyhgkfbH/q5k2unwQvov5Ly/rSoHPGuDYjJCyu87X3vjGPCX5ZSV5LLb2uy/K7sKFTDPdu203jK7iSlVVagzpbI2oVaJKvUfTN0C5HEFv9fisl7KaxASZ6z10WIEzRUkI5omourxK+b3A4+6+f44FImFwMFeDJ9eUdBjxgmQ3dnIP/GXsHDkDm917JZq09GqUb3/nsvHLp4W+HK1ts4s8uMudKV+jJ4UJVmSpa+pgywPmOrxgerN8C22mRHMdBCNHsHLw2XFQeoVLVPkzjLQAPCl1JafzevoF8IETIifNaXL+lBQLY5vQiObat9rmDsJ6LGrHS9+iCviAZbu0sLJ4uNa+eltA4CCxBFIqFPoOfaqpTq6zCLIvP3MKc3Ict/CHQfP97A9hV8O4fJrddRGZ49IwRBYc48VSXQhaQgh3waG868yg3pWZL/ymthHajVCM3Pgte01BmhsPUkPKnDe9TWPt9FKGVZrLWtYQ1AmlXnP9WqElr/ucTAABPMXqe5opBPkfnvJHuvYmqNIOtzQvpaRM5LPB+aXWEy9J7IeRI7ycLwk/hxfHBG8sp63HjdltkBb/mScNMa2CXwM6UNtmtowt9cdyk2kkWJMgme7RoNAfa4bWYjMWx8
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
index aeb9fdd76ef9..d7a564707796 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -531,15 +531,29 @@ __no_kmsan_checks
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

base-commit: d55bde4653692400e0cbb40c5400b295da34bf82
-- 
2.98.0.rc2.307.g244b56dba8-goog


