Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94C38606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 08:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EdQQo5qx
Received: by kanga.kvack.org (Postfix)
	id B5D506B05B4; Tue, 22 Dec 2026 03:39:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B0E256B05B5; Tue, 22 Dec 2026 03:39:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A4AC46B05B6; Tue, 22 Dec 2026 03:39:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 778336B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:39:33 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B2079C01EE
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:39:32 +0000 (UTC)
X-FDA: 85570970184.15.F9E9162
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0C7D980005
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:39:30 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=EdQQo5qx;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf02.hostedemail.com: domain of 3QTcqawsKCLgiYjcqfqglefemmejc.amkjglsv-kkitYai.mpe@flex--kaleshsingh.bounces.google.com designates 74.125.82.69 as permitted sender) smtp.mailfrom=3QTcqawsKCLgiYjcqfqglefemmejc.amkjglsv-kkitYai.mpe@flex--kaleshsingh.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797928771;
	b=lwo9LkBSnORWbwXpG4uAQWKIoFaMrOBU5sN1Usmd6XVaFJvE4NwhL/VomBH6yK0k+hn0bv
	mGD8y18HX1ycSevOD4ZggODkTQlxByR3cgtr9Xq/Fo4SbgGhB3l94IJXqYMynZk2hMvWUU
	Pq4iXvjlESuEpT6MLCZ1T35qUq/96Pc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797928771;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=4oXtbLugPChWgWLzyvzfxcdxOgkkUKeoS67yNvo0bJk=;
	b=HeZnVbIk/w73D0OedSkHmJFdYARZhs6zDXWN/yLaXaFJqA+xyY5efFjv/azCQu0qdWWU7B
	BLsnrcjviT2cZ84qvyHCO+rLac6hS82uae9Ggndmfv6u2YqbIsqUayjXsnZgo7xKXw9fTK
	2pSLtfpE/99yMxwTDQG5v5tihY6mKZ4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=EdQQo5qx;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf02.hostedemail.com: domain of 3QTcqawsKCLgiYjcqfqglefemmejc.amkjglsv-kkitYai.mpe@flex--kaleshsingh.bounces.google.com designates 74.125.82.69 as permitted sender) smtp.mailfrom=3QTcqawsKCLgiYjcqfqglefemmejc.amkjglsv-kkitYai.mpe@flex--kaleshsingh.bounces.google.com
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1c68ac7feddso657377c88.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 00:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797928770; x=1798533570; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4oXtbLugPChWgWLzyvzfxcdxOgkkUKeoS67yNvo0bJk=;
        b=EdQQo5qxoxMIlQnORHfalG1NzTe724OqdixCQvKGVAyQJt7aRX0dx6Ceu3MJdUnDSi
         01Yei+YFfZUF8L/IUs9iXtw394O3kue9KWA6m2j6ZkRqW1F78pvJro45GAQgxlk0Dnhs
         Th/+jEwWere8f7WRITZnuMIIGx8CbitS0OLFRQIOrQRmuF3kTeztlxp2hDHRqq6/KbRk
         9WZxOV6Sg21BE1ipP7KzZFC9HAYtTEspvUzmKBQ12Xp5FvKgenw4jVGL1eTuuTBfJSI1
         KstDtHZemCE+RXgAnU2d+tuKkvMiCFJx0VXaO+RavwpAG5Jk3dBKvFO+Z2RAsadRkbfv
         r/Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928770; x=1798533570;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4oXtbLugPChWgWLzyvzfxcdxOgkkUKeoS67yNvo0bJk=;
        b=PKiq9c5wQ1XxNRM9TanH+4n2pO+YqvOa6HOW/VKV/GMSvHhDEsoKjoYi0BcytzbGU5
         xrN24LZ8oJjNhJt1Q1cyDLDxr7pVAK+U6cwdQGdUyoxSnzdrmDsDnIv+I1YUSry09xUj
         PLkXfr99w5bCzqDcUCCrrFJynA+yi44dRn98aqxlUFpGTkidb58foC8e5AJl+N4GtSym
         PkoqA+dU8qNiXxxqNoRDyF8FLtLzZJBY7WiTt0TDQ0LKeGcEGdGNaISuvM4/Gp2fiqO3
         xHGMAJwhmr4SJxpkwR5UhufPliHfA1e9gWG0YTELb2yEACy58hOOhm6Ef81+cIgOA6xG
         S8Nw==
X-Forwarded-Encrypted: i=1; AL+hErFc3xf3vcwtKvd1KSTASpgdNrXLeFrLvTqIryXJpABV/3vVO72ueCpnT1s8+oRqwrs2PQlsItvd+Q==@kvack.org
X-Gm-Message-State: AB4q+uH6woIrJv/aIP+lamc3fh8n2mB2SIMhvew+7QrArREYg7WHQTy5
	N+tpmg4WBeiRdVcRRqJpMZ7XGr/PutOvYYGHClqnS+KSEKYXSt+FTCgWr0nk4B+8gTsY2zDdtst
	SVUc0jeR87jpeUrv3CbJWOsBFRg==
X-Received: from dycrm8.prod.google.com ([2002:a05:693c:2a08:b0:383:9b3f:7909])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:72c8:b0:386:688:7f25 with SMTP id 5a478bee46e88-38b182df476mr1776694eec.18.1797928769427;
 Tue, 22 Dec 2026 00:39:29 -0800 (PST)
Date: Tue, 22 Dec 2026 08:39:28 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222083928.1848659-1-kaleshsingh@google.com>
Subject: [PATCH 6.1.y] mm/slub: tolerate faults when reading a stale free pointer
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
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: e3copgnrdc8dtjxp5ombstn4nk6eywiu
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0C7D980005
X-HE-Tag: 1797928770-252688
X-HE-Meta: U2FsdGVkX18BT9XJ2kdjKVtlF7lBsGPyggPBzjs5+q6oqL/ixv8FzoBct/l4eGDi/aISVghPMn2SLUcO15j1syFeujP9jAfQn23U9cctRmKP+8te2kaRNto4oEnh7YXTQQLS/DwKVl/F75Aq0zNjlOyNLsI0oXpvct14yms14j6HG8hesk5W/YKVf5O1K3dKUeP9k706ow8liOfXOW1FQQidI1HeZxt2WGtzyy654OU6DgwYUDGdw/6xpz/s5BdOPXfduT8FbaGHWwpG2TrQLvkiaxu2d2HsD++I5Vsqhk7GcfW9pOA9AACREFsacaPMyqOESqAe/oYAxoKtMDuaSrwgPGUBGIRFb6cgfdOCywZrZP+wIpzvasuS9vaI2Fg8JGWY85ZHS/awkdS6IsybBCMPqmkuHlmyYEXfpB/iS7nDGglVAuYLyFfc9wz1Cgm0eb/J8WpnK3Zg4t9FNfXSoBlayl0vLBMzxlLsAsXU2OUZIJcnTYxmkthMzvw22M6RD7CqketTSIHB0eTXRvOtvTJw8s1aMfGYsajj/8DLZWDGOE/4vjI+aPSuG0+HIL2M+780ILdsd90/bPPt7Uiirdoz1aR06Kgrkcu7uX+KUJkx3UTSN/S4/0zVHZuzTt+0ULJV6qXkLbpBx34qTDs8NTSLX7p0mPBT3hmMoBAHtMLudIJmG2d3Q2n3b4Oz8CQl/js1zvt8QCOM1j4Is1DDF0IaJklN//rnq4v4yG77w0tgZnpvscRcCkWxG2H/SkUho0odwjdmXAgAa8hnyp6uGZ7Ew9jAdCO4COftUfWSTZvwhpOK2+MeByTRCfaAGvjTd+vVuqs7T7aQHPu9lSjcIuJRqYz7eIAHAJ7tkEizuXsiVuMxoC27QO+B2EoOkpya3pAYP7K2J9C73k7/YqnE4PSfcjsg3OVk0sIA5Nb6JgJKuWAG0kFogbieoy67fXAo/Diwb/AEbSyxALqgKe2
 Soc3YEu8
 saB7PUEAUWYj4YaZIWdSqTAzzePuvkmIB15V/t7VgWWgZWl9Q7au9N2uukr7s3KUr38WxMOLPAUnVhz45loIk+iPYstbRJbIh2V0oXLmwpq061MAUoI97LWvCmM2U9vdXMqfXv8ZuRA+bzLNxbh+PYI+kAxHv3BQEktL+5yQNPXlvkcoFOlxqwMj4R3oju7Ipg4nesA/vOyzuYK7mZ+u3EApViBkwWa/Tub+sK8c2AU1Hg3BjPB5qaUPciGdPQ7nYV0mJgLTXqSMo7xEnyETnDZbphBkr2YICPY/t6iDDXVzKBlSk0O9GJ+e5Oj3/F8d7o2PFMxDv2jPwqpWNXviC6N/x9ZHLuyGWrgLkNdFXd33cmg6TfrmVDoeE6S3EeyQcnFnrRqN90p7Hd1tSb1VvI/szF3usrOYzAyWd4QT7d0IG1i2zc1+jb4gxOVpJHms6A8/1kIUT7XByh+TVuaEhQySWa+0xNCIFYGrnNe/nF/9YT8gl1AJoT7TqeeqjYxlTyX0aj05xbsYrDx3bZlyzsupTnKurKuXRsjnRJOWyU6Ek304JG14REDCBbdNRe/++Iu0T4ZRIx9FT0fl0A0YJURkn1jR/XBgbThRC1vGFqAop4Tx4kGbOAL98PtKuGft5GEJah07+GY7QIlFYzEPvcFiFEiWgHxJH7pBLzEGXIBuoCbccjjlRIw0rd7Kn5KwCYia6mY7XZHbEPX0lzq8e0B6b5AyHrI9FrSzeCHqVpj7mcbp339OoTgXaPEvhMfB3JWc6yLYLKM6bfhAnHi71/zXtnqMIVYDZSC9d+08c6cAPezMNkhCMZdvQubUL082hDLtf3CDaqGtptQ+d7iUnz8/LIOmLDr8GWXY/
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
In 6.1, memfd_secret() needs secretmem.enable=1.

Always read the free pointer with __get_kernel_nofault() under
pagefault_disable() and return NULL on a fault. A fault means the
object has left the freelist and the tid has changed, so the cmpxchg
fails and the NULL is never used.

A test module triggers the oops within 4000 iterations on arm64 and
x86_64, and patched kernels survive 200000 iterations. In an arm64
alloc/free microbenchmark the fix costs up to 4.5%. Always calling
copy_from_kernel_nofault() costs about 7.5%.

[ 6.1 has no freeptr_t, so this version reads the free pointer as an
  unsigned long and decodes it with freelist_ptr(). ]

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
index bafb09a3c00a..99c88734932e 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -400,15 +400,29 @@ __no_kmsan_checks
 static inline void *get_freepointer_safe(struct kmem_cache *s, void *object)
 {
 	unsigned long freepointer_addr;
-	void *p;
-
-	if (!debug_pagealloc_enabled_static())
-		return get_freepointer(s, object);
+	unsigned long fp;
 
 	object = kasan_reset_tag(object);
 	freepointer_addr = (unsigned long)object + s->offset;
-	copy_from_kernel_nofault(&p, (void **)freepointer_addr, sizeof(p));
-	return freelist_ptr(s, p, freepointer_addr);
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
+	__get_kernel_nofault(&fp, (unsigned long *)freepointer_addr,
+			     unsigned long, fault);
+	pagefault_enable();
+	return freelist_ptr(s, (void *)fp, freepointer_addr);
+fault:
+	pagefault_enable();
+	return NULL;
 }
 
 static inline void set_freepointer(struct kmem_cache *s, void *object, void *fp)

base-commit: 69b5e7ce35d05db6f1ce2d86e6aa3251eef12e96
-- 
2.98.0.rc2.307.g244b56dba8-goog


