Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E606D606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjPITNSF
Received: by kanga.kvack.org (Postfix)
	id 13EE26B05BA; Tue,  8 Dec 2026 12:02:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0EFAE6B05BC; Tue,  8 Dec 2026 12:02:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF99E6B05BD; Tue,  8 Dec 2026 12:02:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BBD446B05BA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:02:21 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4EE02A0164
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:02:21 +0000 (UTC)
X-FDA: 85521434082.21.A620D71
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	by imf09.hostedemail.com (Postfix) with ESMTP id 5507A14000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:02:19 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gjPITNSF;
	spf=pass (imf09.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.48 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796749339;
	b=YjxuUmBZRZvNayyrM35PHW3jr5o+J7M+UVNUXXP6jI53f2lFbO5bGf1Mha+FSCjxYbvNJT
	c/pO9I+yikPq4AnUZ+5cPv8yjKsSvnw1Mu+FV8DSCmGmkLuyMpqHqU27sPNKQzCPc3jAkG
	Xw7DH5rFbzEYCPxDxPXTSb8ZkfpZbAk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796749339;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ewlv6ya/jHGuVUoiduGeB7cfxzS10dl0rsh2M60bOtk=;
	b=E9euEWjXsPX+pgWk7EgBaU8BblBw7NxAplSnFklI4OdR5ymTDJxINvB1njRlmDQGIzilBW
	hSb4lvSbpF2D+5XxVEeWovY+GGA3H7Q5vxNdYHlXJukI37rQWAazj7D516jqkiF4vx3xzv
	j0Ymz+VWVq8PXhT7az6qWIZ4Qimfino=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gjPITNSF;
	spf=pass (imf09.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.48 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a3c08d6928so6881656c88.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 09:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749338; x=1797354138; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ewlv6ya/jHGuVUoiduGeB7cfxzS10dl0rsh2M60bOtk=;
        b=gjPITNSFRuy+TGKH56iuo+6n6gXfJJdX+M+dYiq7t+8OQalJbHYnq74Or+EcnIcSuR
         IBXRk0WxsQwnxIL5vR9zn+Yj9m22tJAlFcQNPlNiAXkp+yOdLlkf9Uay0rbwv+bf7gxB
         8CtbJYEcJy3/hv+trr1uDd5emOXetKU0mzXVnV85jngRgo1zkXRxgb0yUau5EPmT0I0L
         fAepgyKX2Nm1w1eQ4JJb8YBvYiKC4K4L+iJrj4385ZW2QB14XV+UGiXow5GXjSdr4avt
         peadx+vpKP9PiBQtLmliP/X+Jx+VjL8X0cz05KPys4wczVlV1twkOqEBqglAzL6IAFYO
         iTxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749338; x=1797354138;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ewlv6ya/jHGuVUoiduGeB7cfxzS10dl0rsh2M60bOtk=;
        b=m9X9Ci1DOutrfg1NdloKSqVgSH3PbPqAMB2RGKJ6yXCm7NZgDJEz2dlPBs5SYhisb8
         w0BFbPoTlygYjBrdwnQUdqki2is7YA9HF9uhKdD00fcm1cFWo/RR3cLbN0wbKg3GBE1R
         INQKdcrXhJ9PWttLImNgtbl6vWfZ7z/CGWxo/q0+D0h4BddZrKPCIFBZYgZjqRIrvY2Y
         Q4xbLEp5JhNsEDSoHQpO9amZPqbBXoNLKzUOaazjnZKw4k6juL7akTGUgQEbqsxHjNJn
         ZluzV9N2HX9NjILdbI50O9UX95RGm2Wp7OrTrhnsqXH2sxjsW4Z0ULJaZaloIs5X3mxP
         fSTA==
X-Forwarded-Encrypted: i=1; AL+hErHS1zhgpJ700YP0id9w4hwyP+Nfc03ziboJeysztc33uCuTaqOBmaXVGopaKYXs+nn2EMxAfRTGNg==@kvack.org
X-Gm-Message-State: APuU4Z/8RPK/IvkmOlSC1HQxXH5XDCI4EhTvBcjDzwUPQYVD19gwYFlz
	yq8GHNTofntUJBDKhI2lvMGV44Bs9xVviUiLH4og5XusuCmnrZBWqMH3
X-Gm-Gg: AZFdTZcjdntY5PIUiWGLivYlHWx8JwRsak8MdVzLkuDYe60KducTpxpBz4sES5R8eLh
	VpH6IzDyYEA5dEKz8EtdkhK0APDUb18RVT2qNbTTnfirANiQZZI3O0bn1Bvuu1aRW7cdKsXvmjq
	RsBR4XD2sZHOGEhNE2ytd12u1tr0/ZP8KgSIIPuGBV1PuvBlCJsR+By31X1iHeOSXKCy5Y4j3Qb
	eNB14GM0CCLNo+cDzotm3AROleI7Z/ogw4cBpUG6AHYffovfu8gSxtVTCoDtIziPXQHYduJAmL9
	Sdaby5hgsOrL3PfFo9h0mz10NdH3ID+sQJ8KuFxwM44K4Ush9HsnoS0AfWu/sC0GcTrJlg2XTAI
	9ca9Ci+eb47sTc/OiW6MwtABaT3y7ywin+DJS8IfYhVvcTPbqpTh8vSAPKpcIs+bq2Q+CZq8Q/3
	dTZQwIF2mSbohxUP8Js1v7FkTR840X0//iL+a6NEKu93uA9/4Zttxx9j58Tji3pEA0RZWmAh/6C
	YvGUQ4o15cHS36ExcIaPPp8cXjctDQe+2xRiFWzwF4IHbbd2CXVexYkYBxmTL9gCW6zQrGYCbQl
	wOIWG0HNt9ME97mxmapPcsUiUoVn5kMv6PdFEyPm1Gzy4Ig3gso0iy/prbA=
X-Received: by 2002:a05:7022:b1dd:20b0:1b5:d170:5d3a with SMTP id a92af1059eb24-1b5d70641b7mr13410378c88.3.1796749337845;
        Tue, 08 Dec 2026 09:02:17 -0800 (PST)
Received: from [127.0.1.1] ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm42447117c88.10.2026.12.08.09.02.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:02:17 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Wed, 09 Dec 2026 01:58:11 +0900
Subject: [PATCH RESEND v2 4/4] lib/tests/slub_kunit: add a test case for
 kvrealloc()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-slub-calculate-sizes-dead-return-v2-4-cb6b2be5e5db@gmail.com>
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
In-Reply-To: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, 
 David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Sang-Heon Jeon <ekffu200098@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796749321; l=1728;
 i=ekffu200098@gmail.com; s=20260723; h=from:subject:message-id;
 bh=LaFqvwNJZmzjcXq0d9E6FC/L4+CheB8jJw+oM/msu1U=;
 b=PxADPuFM/nfRwTs1qdPfSd7fPUGWS31+gOC2bEMYJ2TySgxmRtu47SfVhQmelFCqr5hQj7N82
 Ncx1KRvAnqBDc/hoW71ybTI4b3vRqAgclofOSMKdtb3/4AgHf5PU4Jg
X-Developer-Key: i=ekffu200098@gmail.com; a=ed25519;
 pk=LAMITDi51RK/pAL8zOGzYEnuA92ed9a9bPklFCRuhf8=
X-Rspam-User:
X-Rspamd-Queue-Id: 5507A14000C
X-Rspamd-Server: rspam03
X-Stat-Signature: zm9kz4ti7agie3yuckrm4u158ece5uma
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796749339-938633
X-HE-Meta: U2FsdGVkX18BeLaAmB9tntkW7K2aJ1cFHLeyNsN5JkX9og4425b91W59/jPww/Vt2swOBMgeFWjuj2qL7fsl8OWaPmVgNIPNBOMDxWLK/Fr6GoLzoCV1eicCdvVx8pdGQZtzYIHTNyoxmUhjfBR0r22yM3ZE0o8pS7Tkmq3O185p1cCH2F+Wcb1erk34XGs8lNMPn79FMRN9KQVm5s3uqn7fvM/udKLdK3Q6mjNfrLPhfyRlwX4tlYSOVi5Xaok1DI6avilHVseZtdIqxC++Bp1mtCwGKmRLJe1EVf4WiMc3KybvZXSTDc1atmooDJYQbC8waxzAI3EJ7vJ91LAfg/pcBoyYppHmPuKndeUEGgqu97YXRdYsf/UyrVfrdXZGf/ZsXCtDPmDVqHvLu34l3Zw3vvBfV83ZwueN8lmIDZtzHxddYTlVnnvb0LUR3z1Cp15wL8qrmZNXq9pMX+YA0EBK7DoCt3LOuSlvQn/s7xvYikpQt+BopAucmOmtD++GO3PDsoxjSE6Qo+oDb9Ipr4iNjHbewcfimOnobUZ1sRMl3aeCTje7+bEtWXAj5Hq86R0VrVsYtldy0qzyvirKDIlRRGqI1nI7p5ueyGG0HO6wim3fDAYgglI7CQA8ESFY8G5Q89hdF/UpyIrp203dyXCOLjSW+AZS0PL0cDZw7xBxYkyzQBe2DV6ffZgriWSnIR2HwmDRdhV57j6GoW2df8eVzjdpGfM3MKIzbEkBqowiNQxM2LQ6Tn+mw1DZt2V4bfUTtXNDpYq8eveB5bI/W5j3n0XUD8cXvP8bbFMXv1I3UYhP4yDLyoWYO7vhhqoDOKYDDh9jWgDf+L+zQ43w7+kl8rEaxCRpFfS+EJYAd0Q89nL+MG5VOqRwav9Hq6Gtz03tPTG2opBt4TeI4k9SyPsi4kIus24hqoDsf/hTr05Bj4joOa6pl7GhK3LzASyfWoTdQDo8vu0fFLq06nU
 67348oDT
 oOX317uScimdlkcnj2IlRJiuzMFTDfzd/xZPQH8GEIn4jex3r/Jisp+vA4DJVWikOe0LCb6ueRZK9gSnFnkvpxVPjSBIliWtJdOZdJh2cpVYvCNQ8777VfWQZhL6uOVI4S99v5k7VW915ny2BBE0o6SafH+a5MntdL+cOZzxvdVkHj3KUEBrQOQfP+N/Ws6SsKWYiBz41FStbs73oyySZSUcLYQlsVHEaaeoQSIPE8wAoCS2jQqPzELkRkbla65tt0CV+4dt9frDRqtYp+YiOOCH/5h5T/08Mq1/U2U8WgUv1vklHO+6I6jK482DYmBXuVcdhoHq9HPTbugI89dBvKzyL7HspQSQVRVL9oy1wP+/+QdsKNNPAzHiRYS+Xjktoet+GnKR1aDme2rfeZdND5CSegBD7rB91HNFAvQDdSE7pTiZukLLpcjLu7J8Z4SgNBUuRdG7GgLvSHMilQqxvrS7hxTUMEmoIxA9ENdoLCEa1r5NHkM8mmtdM84s9OewpfyZBoN3sOy06EB+YI2ss3BrO+N4G7kpG5LT2GLGTLmb8CfSubO/YMsvakuhyJRR/iHtEQhJ56m6DVz09ksjArY5+VsMbtLq024qKcdcwRADO38O3G0HLdYWsKl2VYkSqhdQaeYzusSb5KyzrTnRqvmS1rG+T4AoZA0Y4h/2MYC7tYXaJC7mEWNC3+w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a test case that kvrealloc() zeroes the bytes beyond the requested
size when it falls back to kvmalloc() with __GFP_ZERO.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 lib/tests/slub_kunit.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/lib/tests/slub_kunit.c b/lib/tests/slub_kunit.c
index 40427f7edf4c..acbb53e1255b 100644
--- a/lib/tests/slub_kunit.c
+++ b/lib/tests/slub_kunit.c
@@ -324,6 +324,32 @@ static void test_krealloc_redzone_zeroing(struct kunit *test)
 	kmem_cache_destroy(s);
 }
 
+static void test_kvrealloc_zeroing(struct kunit *test)
+{
+	struct kmem_cache *s = test_kmem_cache_create("TestSlub_kvrealloc", 64,
+				SLAB_KMALLOC|SLAB_STORE_USER);
+	void *pin;
+	u8 *p;
+	int i;
+
+	migrate_disable();
+	pin = kmem_cache_alloc(s, GFP_KERNEL);
+	p = alloc_hooks(__kmalloc_cache_noprof(s, GFP_KERNEL, 64));
+	memset(p, 0xff, 64);
+	kfree(p);
+
+	p = alloc_hooks(__kmalloc_cache_noprof(s, GFP_KERNEL | __GFP_ZERO, 48));
+	migrate_enable();
+
+	p = kvrealloc(p, KMALLOC_MAX_SIZE + 1, GFP_KERNEL | __GFP_ZERO);
+	for (i = 48; i < 64; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0);
+
+	kvfree(p);
+	kmem_cache_free(s, pin);
+	kmem_cache_destroy(s);
+}
+
 #if defined(CONFIG_PERF_EVENTS) || (defined(CONFIG_KPROBES) && defined(CONFIG_SMP))
 #define NR_ITERATIONS 1000
 #define NR_OBJECTS 1000
@@ -517,6 +543,7 @@ static struct kunit_case test_cases[] = {
 	KUNIT_CASE(test_kfree_rcu_wq_destroy),
 	KUNIT_CASE(test_leak_destroy),
 	KUNIT_CASE(test_krealloc_redzone_zeroing),
+	KUNIT_CASE(test_kvrealloc_zeroing),
 #ifdef CONFIG_PERF_EVENTS
 	KUNIT_CASE_SLOW(test_kmalloc_nolock_and_friends_perf),
 #endif

-- 
2.53.0


