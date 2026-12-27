Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D78DE606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 19:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o7a7L0eN
Received: by kanga.kvack.org (Postfix)
	id 98E426B05B3; Sun, 27 Dec 2026 14:24:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93DF36B05B5; Sun, 27 Dec 2026 14:24:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7DE9B6B05B6; Sun, 27 Dec 2026 14:24:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E68766B05B3
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 14:24:20 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 714891604BC
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:24:18 +0000 (UTC)
X-FDA: 85590738996.23.7FA6014
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by imf08.hostedemail.com (Postfix) with ESMTP id B2251160002
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:24:16 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=o7a7L0eN;
	spf=pass (imf08.hostedemail.com: domain of 332UxawYKCNAEGD09x2AA270.yA8749GJ-886Hwy6.AD2@flex--surenb.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=332UxawYKCNAEGD09x2AA270.yA8749GJ-886Hwy6.AD2@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798399456;
	b=JRgBY47YxjgXMY4OIjIYZuu9Csy2WXzz7fcu3tT4CW+eChM51J2NkQv1Axbzl60aYOWai5
	ho0QRR+zQDTl+SMokGSINg3bLL9B4sz9l/yo0xUYKXfDZ/llNnTHS9z8QPai5YTh1i4zzO
	RGptMG9B2DAGn7QVNgsDOhcwsmY+H8k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798399456;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tMKrlX4UHwFei+z0saUx8sDpDJxce4FqvU7A06Ohe+0=;
	b=sGjXVYRESIu7VP73CJArC/iThBLpktlDNwamzHVDuYF9fG/Jm7KtUUNtr/AFUdzNAXXYs8
	ORqFzazQ+QWrwecvA/0GRSbdCTSswp8Ua0WRhAGh2zU0gMwGglodxUrNzFuoTSmqSiMPYe
	HqavvTPoOImUgjWGcH12f8u7U3HAC+s=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=o7a7L0eN;
	spf=pass (imf08.hostedemail.com: domain of 332UxawYKCNAEGD09x2AA270.yA8749GJ-886Hwy6.AD2@flex--surenb.bounces.google.com designates 74.125.82.199 as permitted sender) smtp.mailfrom=332UxawYKCNAEGD09x2AA270.yA8749GJ-886Hwy6.AD2@flex--surenb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so4635844eec.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:24:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798399455; x=1799004255; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tMKrlX4UHwFei+z0saUx8sDpDJxce4FqvU7A06Ohe+0=;
        b=o7a7L0eNKorz0yp97ebM7YdhCfylEUwhBwGbOHfdLAX9KdMILZQ/ozjUUvFNDkmuv0
         hLJYJZxffe6FfOE/sWERKTgL/r0JcnIVrP6AMO4htj11ahoZhwBlJIZTL/Ijvk+e4kkr
         gaMQYVvMEAadTQwPxgfq1/+w+NSAJ9eh1R7n8CPmaCOrhf0CO/J/NtW1Z7LC/y3NW7Hc
         YupnGinfOfZAyGVOC4lR7/VzW2jm6JXxkElAMYFDmwOYQM2ABkuLwL633GRD1PYfeYML
         t8IZRsk+BE6GCVw88l9UT8/pNEVwCKTedfEJ1cfGfxrsb3YoZ6QfprxxVCsjpN1wxRXy
         kOLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798399455; x=1799004255;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tMKrlX4UHwFei+z0saUx8sDpDJxce4FqvU7A06Ohe+0=;
        b=NNSvu3fycMbP0ZOXEI6TjKdg27O8x6VpoJEcGozeKxWONBJvfWtWV583VImm2diWeu
         Acu4OPe8WxVg0JNpgtnoDEXUPGM9ti9/HCLFrset/McbV1yLVk7L3xgI8Z80tsJwHHf+
         bZdYgI6m/tjDWxCL/LXymmv8KDKDIaN90YQG/p1XSKaFveQ3xqqsCzQn/Kmv/JKtMSBi
         LCYT4PrisTX42P75UyEmBZGMx+ifISd5Vm/eR6yiqEivco78HgIHaD+rkdGINo6T9lt7
         KODhQmbLGPlHYbVGSqb6qaXOE0g31/1TBJNofZke+0BpTOSUJgy4QDFi71T5deaq1cku
         ARug==
X-Forwarded-Encrypted: i=1; AL+hErHLdX52CBNzieTYkVKH8bpPbfguVK2THQ8e1A1XKOM/sc9/QCRQwYQeGv7FUDL2gAfdKFL6bvBi/g==@kvack.org
X-Gm-Message-State: AB4q+uGTM3qfrNBr+IaSOZRSKULcoDUa/Of5h/K4Pue/B3FBs55DLH8w
	FVllI4IOiKf7XXyONIXMh7mmB/mkML23LQJN2ofT4rEDI2wyO8/Lz0UNysrwK0EPbJctOKHdU2B
	BYl6imw==
X-Received: from dybrt1.prod.google.com ([2002:a05:7301:4701:b0:38a:4753:749d])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:d709:b0:389:cc82:330b
 with SMTP id 5a478bee46e88-38b2782e54emr23290437eec.24.1798399455156; Sun, 27
 Dec 2026 11:24:15 -0800 (PST)
Date: Sun, 27 Dec 2026 11:24:07 -0800
In-Reply-To: <20261227192409.3379080-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261227192409.3379080-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227192409.3379080-2-surenb@google.com>
Subject: [PATCH v2 1/3] mm/percpu: move need_pcpuobj_ext() and clean up
 obj_exts ifdefs
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, vbabka@kernel.org, dennis@kernel.org, 
	abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, 
	surenb@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	SJ Park <sj@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B2251160002
X-Stat-Signature: bj8964g3jk1pxaf368etd3ubkp89tprz
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798399456-389629
X-HE-Meta: U2FsdGVkX19D/0F3tZETmvJ9vXNxR/zKQlnLWD5rkAnB7E8lpYr4sDuXuI4z+I8+pNPTYUu11eSYS8dTO4wON/dmV/gHIwLY4HpqAzcvYCo9GpQQWjxUfqJ+ALP82/EuPhDOv6QlKPoEHFbQbvVSvuoMBT++B9li/jKwXru+vZ3dXz7gb9R2NpP/TTPC8T54aTVNlm6lPdkgYtofg8gS/sc1AqWJEDL6zDrnbeC07dO/O30COC7Hx0RCHMDxL4C0K1KHiBqHi29cEoU643DmM/ZiCn/rVyydrxdfl+LHBRlzwNvRdwO3cIeNHaLkAZzuVN1wJ65jlexIlWzmqLJcb6r+rTOAQwdljyjd2TnsvYKrtuR/fbNsyDYG1ZY/jLu0VWdU7Hd/tkSsayfGcyUkZIoiNEej7KvkW3DSTS5HUrHF8V9KopbShbJdtZX/+G+XXB2P+4zr6pOwb398wIKpf15OpdKkm9YFBHCNFMFe5u5PqPnqmblsw+qLxeEXpYqt3FdyGQyhNDtzxLkeYejsDtXYZhVAhwiAK0BoyGQD8Yx5Bsp4gImb9M0es5KsVlgR7QxA9QpVJtAl/VGTLo8g1ggv2y/Rkitf978gm0m3KGrqph+zYXuds7RVZEtUlRV5gQH8dVLcth+eh1MQvwi9XIG8LDxmYGBb55pRCRf6ZxrUYKW7U6uswv4iQ7oyY6+ZOdRgku4eSur0GzDJUhafhsV5BISC7BM7ccF/Ptib1rMl2RET4Zxupv7+bwtcFalNA59nV3IQvhCd7Xx1mXbzIUcyfnxdNebox4xTDd71/bZnwHi/Bunywg7KYfBhVUDiXcl0charIItdfOQBC4Uub5IXb+y34roAmW/q0OQqr6wUvhQDt0Og3Zhq337bUiYg7SZEhiQTiNtXjjMrfNzgo5m6rK7B1Q2koCJjCPzTA4ziAvU+nEsH7TniwL6Mj6deEP4eYCxylAcFqzXW9tv
 R7oaHUF6
 +jlI6LTY0HCGDvdP1oE/7h4CqBdwLb9aDM/4i3YAKGuX9uiouCFBGybH/lvjSCqTZ1C2CSBXfGxoQZt/uNR9wbY4fJatHU2SwJ3gKVBbF80caAyuPEiZqHfQekih9qUOCWyL3oJG3/1ElKyDPI1GUuRiXNiFatVdmcBDh6fPwFwsyUKErPYcfI6rFjXG9mHKt9N4ZxZbNMqKE5WqMMi1DIrwT+3U1DTS0LTm47zFhG0dk07Vig7P9lkmauEcDbhaPk37mvOb7DyjD4YPJaHhL8WEiPD2549E8Ciw/6aMfyPPEsvyOVNpFViRTKNdyJjCFMLxNOcFnA29tbGXhlUOfCNqVGO4PEeVbrbaNgp9kOlKnabHWHzOph+Fyz73yBCqpw56HORcOQ3jYDmaGk27idE/2s/3NooricJKaPFubZ/UGO1Vmj1QM6jHRLzc5DRYFeXTCj1r/4fM0P2pOk5aqDgZ+oH3KCgD4UfNhKdRSQCGpJ9zS3AaAnSPpc1ozok85rjcWPv5oCSeGo/xBPFPeL6g/yZRqIIfoZHYt6x4S8nd9rH50J5lYo/eCsrbZMy66yVguZbQsOZp+OhUC1sa4w80JnIITWtmdWcp15PFiZvOKgvjlEZubIIQcCcDNLVxUGsWe6K+wRebKrqrt+my6slLzjhDtaQ1nt7sp2D6D4V6vxX1Z2wjHjT1Rmm6xfSBw6s9IxPux+HgyZApAd01VGdDqLcjmmLPg6PQEpt9bu6RNP9GmSfwnhzCf0IGW9w/goo7LR6y9qBOvZxDgCHERU3IpwpNQxVs6Nn8jKIp3zkcYKNi35ddkUcEUz2tKQGvz1wTu6Urx/Znh8GI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

need_pcpuobj_ext() has no users outside of mm/percpu.c, so move it
there from mm/percpu-internal.h.

While at it, wrap obj_exts initialization, allocation and freeing into
helpers with stubs for !NEED_PCPUOBJ_EXT, to remove the ifdefs from
pcpu_alloc_first_chunk(), pcpu_alloc_chunk() and pcpu_free_chunk().

No functional change intended.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Hao Ge <hao.ge@linux.dev>
Reviewed-by: Abhishek Bapat <abhishekbapat@google.com>
---
 mm/percpu-internal.h |  9 ------
 mm/percpu.c          | 68 +++++++++++++++++++++++++++++++++-----------
 2 files changed, 51 insertions(+), 26 deletions(-)

diff --git a/mm/percpu-internal.h b/mm/percpu-internal.h
index 8cbe039bf847..c9cb948f13f5 100644
--- a/mm/percpu-internal.h
+++ b/mm/percpu-internal.h
@@ -87,15 +87,6 @@ struct pcpu_chunk {
 	unsigned long		populated[];	/* populated bitmap */
 };
 
-static inline bool need_pcpuobj_ext(void)
-{
-	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
-		return true;
-	if (!mem_cgroup_kmem_disabled())
-		return true;
-	return false;
-}
-
 extern spinlock_t pcpu_lock;
 
 extern struct list_head *pcpu_chunk_lists;
diff --git a/mm/percpu.c b/mm/percpu.c
index 9cae47e985b6..3a42265a79bf 100644
--- a/mm/percpu.c
+++ b/mm/percpu.c
@@ -1301,6 +1301,53 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
 		pcpu_init_md_block(md_block, PCPU_BITMAP_BLOCK_BITS);
 }
 
+#ifdef NEED_PCPUOBJ_EXT
+static inline bool need_pcpuobj_ext(void)
+{
+	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
+		return true;
+	if (!mem_cgroup_kmem_disabled())
+		return true;
+	return false;
+}
+
+static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk)
+{
+	chunk->obj_exts = NULL;
+}
+
+static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp)
+{
+	chunk->obj_exts =
+		pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
+				sizeof(struct pcpuobj_ext), gfp);
+
+	return chunk->obj_exts;
+}
+
+static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
+{
+	pcpu_mem_free(chunk->obj_exts);
+}
+
+#else /* NEED_PCPUOBJ_EXT */
+
+static inline bool need_pcpuobj_ext(void)
+{
+	return false;
+}
+
+static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk) {}
+
+static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp)
+{
+	return false;
+}
+
+static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk) {}
+
+#endif /* NEED_PCPUOBJ_EXT */
+
 /**
  * pcpu_alloc_first_chunk - creates chunks that serve the first chunk
  * @tmp_addr: the start of the region served
@@ -1351,10 +1398,8 @@ static struct pcpu_chunk * __init pcpu_alloc_first_chunk(unsigned long tmp_addr,
 
 	alloc_size = pcpu_chunk_nr_blocks(chunk) * sizeof(chunk->md_blocks[0]);
 	chunk->md_blocks = memblock_alloc_or_panic(alloc_size, SMP_CACHE_BYTES);
-#ifdef NEED_PCPUOBJ_EXT
 	/* first chunk is free to use */
-	chunk->obj_exts = NULL;
-#endif
+	init_pcpuobj_ext(chunk);
 	pcpu_init_md_blocks(chunk);
 
 	/* manage populated page bitmap */
@@ -1422,15 +1467,8 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t gfp)
 	if (!chunk->md_blocks)
 		goto md_blocks_fail;
 
-#ifdef NEED_PCPUOBJ_EXT
-	if (need_pcpuobj_ext()) {
-		chunk->obj_exts =
-			pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
-					sizeof(struct pcpuobj_ext), gfp);
-		if (!chunk->obj_exts)
-			goto objcg_fail;
-	}
-#endif
+	if (need_pcpuobj_ext() && !alloc_pcpuobj_ext(chunk, gfp))
+		goto objcg_fail;
 
 	pcpu_init_md_blocks(chunk);
 
@@ -1439,10 +1477,8 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t gfp)
 
 	return chunk;
 
-#ifdef NEED_PCPUOBJ_EXT
 objcg_fail:
 	pcpu_mem_free(chunk->md_blocks);
-#endif
 md_blocks_fail:
 	pcpu_mem_free(chunk->bound_map);
 bound_map_fail:
@@ -1457,9 +1493,7 @@ static void pcpu_free_chunk(struct pcpu_chunk *chunk)
 {
 	if (!chunk)
 		return;
-#ifdef NEED_PCPUOBJ_EXT
-	pcpu_mem_free(chunk->obj_exts);
-#endif
+	free_pcpuobj_ext(chunk);
 	pcpu_mem_free(chunk->md_blocks);
 	pcpu_mem_free(chunk->bound_map);
 	pcpu_mem_free(chunk->alloc_map);
-- 
2.98.0.rc2.307.g244b56dba8-goog


