Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A35B606A338
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 08:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JMfLnHk9
Received: by kanga.kvack.org (Postfix)
	id 7DB5F6B05B1; Tue, 22 Dec 2026 03:39:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B28D6B05B2; Tue, 22 Dec 2026 03:39:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CA096B05B3; Tue, 22 Dec 2026 03:39:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 41A896B05B1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:39:28 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9B25B12021E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:39:27 +0000 (UTC)
X-FDA: 85570969974.26.3C87844
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by imf01.hostedemail.com (Postfix) with ESMTP id EC64A4000B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:39:25 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=JMfLnHk9;
	spf=pass (imf01.hostedemail.com: domain of 3PDcqawsKCLMdTeXlalbgZaZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--kaleshsingh.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3PDcqawsKCLMdTeXlalbgZaZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--kaleshsingh.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797928766;
	b=pT3GOV5efEIcUqECnNCiyePjGbNEEA79+ayZVZI1ggdbenOdvEfGEquwblTVtA7htR6M2w
	bSQ3fs6Dk80qcMtt3MwGeWZLvIq65ZAEm9YE7zwvZSE6Ftutmc04eemc4ogNcf8VIiLuSm
	w7EbodHP9iNjAqRm1gBFs0F+sEryrFY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797928766;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=d19DG2LlukLp4vzO+yClRvG60kThsRyrGc84BgzNPro=;
	b=0UIzSTxeOVEG/OyMFXJbCEJTdPp23Tp69quxwyNRMImEaxDiMDJB3rHCh0FypxUAgzIajH
	oOVD0sW0rJWh0UoTy2Bskq/XVkvGoioU4pTtKwHMpoc/T7i0j1zVD8HZrG1spaHtANgCdu
	ywoyxZgyJp0sEwHRbKnU0+5byGmA3Xg=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=JMfLnHk9;
	spf=pass (imf01.hostedemail.com: domain of 3PDcqawsKCLMdTeXlalbgZaZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--kaleshsingh.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3PDcqawsKCLMdTeXlalbgZaZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--kaleshsingh.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so1176516eec.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 00:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797928765; x=1798533565; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d19DG2LlukLp4vzO+yClRvG60kThsRyrGc84BgzNPro=;
        b=JMfLnHk9ucE2hxiwPNzXhvGP37jGuZnGS6w+1P/Ajv8j2xy68i569Vc4ATZS1MnBJX
         hODl5tFeotNatqhvL6MU9mEFUzrOYJ+QGslgyfjh8ARVsB1iU3DP3HJdN9XzAlF9XAcF
         2jDIFhb/I/Db7eYp2Uetg2Ug1aDeYsaS6bFascBybhFs0eSECIvlGH0qAIWOj9VkzX7I
         0MS7QzVdLODBebh4zu8Rhesr/J1CX4ndfCNBjdqYrdAX0SqMefmgHeygKDV/3oEwQT4Y
         W7BrNQ+lwe6LYjUe0i15R9AOsBsTOWHcOTSB6lpoPkvFO0xqbEQ0i/lWYpLW5G7CmiGl
         IEvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928765; x=1798533565;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d19DG2LlukLp4vzO+yClRvG60kThsRyrGc84BgzNPro=;
        b=OhsGZq/VH2Y3FhOmlok1in+KVecjqjHdqMKJdi12ocYss+NxRcRsVeCjobq/0YrWeB
         OUI7SIDOshFgYfeidZeM3QeCpSqcwVfZ1Gh+zokA1x4eXTqdwb7zJbmXRRNYpKYBVfWc
         17oBRwmbhZVcLs/kFz3uY1wpkQAtkNyOL6BrjljB6rpXht1bArTwBPkUi7cJtclCe0Gf
         x0z1VhSgP3EKTFKL1Mazn7M7/hCUj3gVr15fA/AgHlMVpsVVR8tEvhI4upJZm4l1GwYi
         RDerFpiitPQSmbFH5aLNd5oJrvimpy6nam5LIVWogB82TaDFlPyKlRMEZHcj8eGhxJOv
         FWhg==
X-Forwarded-Encrypted: i=1; AL+hErHfEqM1kg+nwI1iz5wmHNc95LVZeIi6OgBGqbJO/jXM/vtTfPPOLSPm5jxXX/0XwgeGr6JijW6r0Q==@kvack.org
X-Gm-Message-State: AB4q+uGaPvpI/pGOZh3zkzzhs15l7ovf4qXBRr8h9aNYv3TfZQE+Yg+6
	JQk3Bp48FnMTgGB+pJY/wGFF5rLmWwgUo/VHNAVaxsGK4G77dPcdFwyH/wJCci+ImTa1LQFUjPy
	yn0LiW8svRCx0wBrXw3KfT4F9zw==
X-Received: from dybnl22.prod.google.com ([2002:a05:7300:cf96:b0:38a:572d:8790])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:2398:20b0:36c:a44c:1763 with SMTP id 5a478bee46e88-38b2787dd7amr1225130eec.32.1797928764131;
 Tue, 22 Dec 2026 00:39:24 -0800 (PST)
Date: Tue, 22 Dec 2026 08:39:19 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222083919.1847464-1-kaleshsingh@google.com>
Subject: [PATCH 6.18.y] mm/slub: tolerate faults when reading a stale free pointer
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
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: EC64A4000B
X-Rspam-User:
X-Stat-Signature: 3j63a4btgp1wphinutsniggucq68zf7d
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797928765-966003
X-HE-Meta: U2FsdGVkX196E5oZi4AI5VNjQPX35ssfefqTTLxX7J7vKq1AURbFJNPeRtR/baZiJctesA3sEm0H/24tCkXsSNL5wlbTCW+zsKNcPrlRUV3aCosYbsoRgx/ztrPS/XNWOYn1wthvrZSRp28d1dpIfdVauSbvihTs9yjZA//HjSHrJGqGTGHO1+CZqn09LmAWTfJOqWkCjx16DsWcDvuBGzT4wWbUyLUqPjmeiy8VVoqFMRxcJ9t/5sfdAbAD/sVmjJBOiuU1hhUFG3owwmMZXoZS06vC2CoXPmIqKpgd7wEdOygaCHuG3B1+1p2+W+RfvmsAjAiR/7jtnYsVPhg2I2wUuQRy36dur0aOvAJH/HVbXkHUctxMWTNWYtuLtQSMxETeP2dClV4mePySkelxzXbtrg+shf8pNU+qO+yGKJ+rw/KZjf8Oe3mOnl5KOdNFHInAPsb90w9jHjAC0YgQ01oyL2FaHlsifLqqUIsSATXFFxhuxNyAym5ZAekbT2F1qNpnt+rKVyMqozkYa/Qmd8Ym+pDUfdMpL3yukIJW++UIM240ALyRIQk7haPvf5E02qo8+wV99j3cSkFknxfiAh1cUxeXlEkTnOuyTOkoWeU6kNrXqBHeXfQz8BmgVTJi4bA+4fsJ1yXbL01PPCq5mSpIqbqNBVCGkTHJax/Fpi7jOTwMpSgUSOahbUR6wiK9fnyjoANMs0O5tmMlAZD9ljbusUQ3M6Oak0dd2gkKV1OzHlw95fImO6aFaySfslXesQDrBePCvzfKZg0l19Q8ROzl30QcrYdBZlvMpY2e9qkZX5gBtM9qxphZonWHhJB1UE3hoepQv87Tzq2RIUasZ2iT1W/ALRYHNxSRE9tY0ccvBPi9MW/swcT3ft04m6OYOleOdjB9wdVjZnADKw54UJT3BVJODC6nWgQ8HcRdfyWzUQLXIO03GG0sX4r2ivXJohYH5oWNoSQwhVrDc5C
 SRfkCMja
 osYw4cuqkvklkssMCb/bu0uylYkxzXIL13lMZ1yTnNdRX5DrG1AoG3ByUGN735tg3Dd/wUbqNq9nnlEDQeWJNP4ydc931RC2NUct6tjLSzU4DVo+ONRITrQTuckO2496AME6GRqJdlDKzQ/7RomkNcCjA0YyioPMfS9WTOStnWBXtG/xq77urZL+dkXjj2HKvY4MiFrX9RTceyE4JPQVxRus9nQqom16I4iO7bP4lfU1lahGOuC0+HUPpuDyof+zDA/0e1ObZndbT8RKIg+61GvATZ3oNHP8+nqDtUq1tE1Uy1goLBOWpaclLQReraoUZ4mlnJs8q0Jr/bU2K4Bab5i3IwLtk3oIKv66O1e9T5XvD4Qotqw2rgEKIzOZbz57cwx7mwtMY+/SPVzyeMoOp5JANb+tK7nQN8rjsnB0NQ0cJJ/GUyGY+OSy7vphRzyAappuiFdNA3y4FblgfD2JXuwZMECKrihMipWBMIj125sfyU6LCqbZncmbLvBOJLPvzlhqEG0hssGGPaf/vnkVR8IIW6HYvW5gQ7GJ7gqfnKXt9XvYAANvweEJiqI/qbf+D/IgSterd5G6Mb27SW+5Q68U8SDqLIj9eD4TXIWxPOe1frOdD3hlLtejqHNmiesum6+vADvrjzNnI4APYjOv5y5yHZPRBb2NzjnZUNHH5Q3vofhzoPd/2IW2ZWfYeEmf5bsBoHoAdkdIiWOD0hWeQprTmkro9U26nKtFjHx9j55+jDqN58GKybgpQLnBbseYIVl7ymhyordbu+KsZMdKKFswDcXMad/cs+ETEyDHvmROuvoySSCsyHndTpXZp56CKnXYKLtKCFAJB3yWaZ+LMyyK30/F2+VE0l5au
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
index 6cf4be5f9a69..1d90f7e4c743 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -616,15 +616,29 @@ __no_kmsan_checks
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

base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
-- 
2.98.0.rc2.307.g244b56dba8-goog


