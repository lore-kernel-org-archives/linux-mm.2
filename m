Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE07D606A333
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pZFc3fGP
Received: by kanga.kvack.org (Postfix)
	id D1FEB6B05B1; Thu, 17 Dec 2026 11:49:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCF1F6B05B2; Thu, 17 Dec 2026 11:49:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C0C856B05B3; Thu, 17 Dec 2026 11:49:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 696136B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:49:07 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 572F94035A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:49:05 +0000 (UTC)
X-FDA: 85554059850.01.361077C
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by imf22.hostedemail.com (Postfix) with ESMTP id 9C1D0C0009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:49:03 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=pZFc3fGP;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of 3fRIkawYKCJIEGD09x2AA270.yA8749GJ-886Hwy6.AD2@flex--surenb.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3fRIkawYKCJIEGD09x2AA270.yA8749GJ-886Hwy6.AD2@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797526143;
	b=6uMLGklM7borwUAteILcmeEGObae/8mfw3zBad4cazjva/2e8rI9gzS4/3XM2SBvli6k/s
	xfR4rqABNaqZAE8kGx+sjuW19ms1d6/2Shn9VQT+VnUpLsBmJ3aKVpO03OoK1sXrFOjbBy
	3ofUuYF1QBBIF0iNqQn8fUDCAnTfobA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797526143;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EvLLbmWRLiws27z09GZ1AVUsr/3nYwi4js9z9h5oRjM=;
	b=Fwkh+BaSICInKCJLMAA6SmBdOkD3KNSXfZkCg8oSn6oYu8ypImXuL9M2Q3708O0FoDPDYq
	lUCoDZ0j1MD3+tTlSfv1mHOBrHVPstvY7zQAFmgNt2sfAe+Z6W/x5ZX31JKJMi4ctghAcH
	1CbyKJGmbV2xOfiOvdGyQnWjnAo/f2o=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=pZFc3fGP;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of 3fRIkawYKCJIEGD09x2AA270.yA8749GJ-886Hwy6.AD2@flex--surenb.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3fRIkawYKCJIEGD09x2AA270.yA8749GJ-886Hwy6.AD2@flex--surenb.bounces.google.com
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f81059so777440c88.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797526142; x=1798130942; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EvLLbmWRLiws27z09GZ1AVUsr/3nYwi4js9z9h5oRjM=;
        b=pZFc3fGP+6/TtuD5+cqvxdWCgYKFGI8rspHPWFLW4/u9LQYqx3igM6Z24TLs7Ajp6K
         kkcWwhpJozDSK2SWs2W2Xl5LSnbFRK54XNL+8QihvPOjATEYNxvYuXfItfve6fSNWw0c
         tuQ4ci/L1VFsvElLnANtPxn88+SGqX0o304sdqbeg5zVDu614u5DrywHxc9OigeuC9Cr
         K/9YnS+rRZQ2GTJNusAGVLlPoInN+Gj88Rp9+S6kTcLnju7gtzQI7z8UVPbsxa8WVnCZ
         yDlivSKDRvA0U98S/cs7RW/9VGXecczEyQ6pcAlMOF8uTdRI2WsNbMWoA0M62zN+pVOx
         n6mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526142; x=1798130942;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EvLLbmWRLiws27z09GZ1AVUsr/3nYwi4js9z9h5oRjM=;
        b=RMOuv21hf2SXQ2UImDyMkqBcKstvtxLp3yD5xRD0pITQ1QwAxP2rvjYd6Ns7VkRK59
         1mHf0gIAfDslsdpsCXUP6VVGpNNA3Uy6GZNS/G5ZYqqdiLiUwf3Hj7iH35Bd8rHTcWhl
         gM+goSMJDFUiMVyKOw+rUoEdkWo5RFOZk+A8L3+lFqYn8/U3HuvxvhBO0C1PPJo1gL1p
         U7hCJDiJ6AWs2qwlOE9BI/hl7p4r1eIbatnZep9slcOROUdJFOBX6pBjJL5DDwzgitCy
         foKml0M0h7eEgk0lGHThssexcCsDVsBfA8bdPrASU3adHNja2BLEBHBg+4+n5d6IeCth
         e/mQ==
X-Forwarded-Encrypted: i=1; AL+hErFZhYyj7nQrjxKqqpb2Ivg27i2ZRZ2Xnzd4mgQRPrh1JF6PIo2u1+/e/frrN6FkrswuhVfGrcPEig==@kvack.org
X-Gm-Message-State: AB4q+uFS+D06funnJc1l1k1FoeYlj0bfWVAmqaXcwg7gP4jpId7Lg6HN
	pUhvwiiTCInmdJiEnANuP7UBmwnZeC/pxlcT6XeHv79qwHtRodyC5208WI42dGV8O+5rlgW95IA
	oAXfkTA==
X-Received: from dlgv4-n2.prod.google.com ([2002:a05:701a:cb84:20b0:1b9:6547:32d4])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cb96:10b0:1b5:6e71:3f0b
 with SMTP id a92af1059eb24-1bc0aeb5237mr2180942c88.18.1797526141983; Thu, 17
 Dec 2026 08:49:01 -0800 (PST)
Date: Thu, 17 Dec 2026 08:48:52 -0800
In-Reply-To: <20261217164853.3671152-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217164853.3671152-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217164853.3671152-2-surenb@google.com>
Subject: [PATCH 1/2] mm/percpu: move need_pcpuobj_ext() and clean up obj_exts ifdefs
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, dennis@kernel.org, 
	abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, 
	surenb@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9C1D0C0009
X-Stat-Signature: hkudgjfy1qf1n6zkk3fngm6npnp8h13z
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797526143-837003
X-HE-Meta: U2FsdGVkX1/HMrLIn/mJ6nzrDx3/++vziXl2P/xPxQDbO7UvweRAXHsqVNDJpOMkqgB5BMXCXHunEhifHDvZXiWV+axqkksglFu103o2B+D69HsZVpqHQpupLnabWfGI9gTAR8RXdy69ifIeMOzCWmQD5+esCSklv1hVV+qIxmf0ACYYIY3cA0gUg+/ZNExCGowRmXjdpeUmnheTCyOhrcZwMRQazCXqj7BZg1/wWF2XHqI4R99r13p6JKwpjvceeQglykULbhqYT3KRz7UmsdmQjM3nq/lNRzLLck77BikupjeG2saOvxXZZqOapEFNuDRsjoTBTXzwYYdrwSMcxE4j3M07pC9pCgvbP5aAoNJ5YGG/1PKZlVQx8IcY75B+MsK77piuKHFaHXdv3hz1tgwdo7RQLkXdb99OW4K5UtnrN/3ZBg05jmFZj5nl6dSbEbiBWnn11l2Kif6ye6ICKVl09S8YKnJCQeNUFmUBBEnwffG8VL/7Q/XMRToYE72/sImnt8NUa5ju9xAQC4sQ1qZ5vLmjCxIihvkc01sfCCypiOEX7H4WrLt8p6EFfNJQlD/ws067qUTrkz5MIkrw6+2Dvwe142+217A9VqxemQuTs0aRNLNusxKc8qnkhs85YxU6PnxMpEttYBzg6dwYw+KPb+JxCDoUWyFB16Y/2Yxqo9pyCE12EpCz5FCQtfGG2fSOrPw2y4VvMwnI8rUIykpKRotEBEEFqcM392rLYnmLBxOGPFTrhx+zp6AyRkiDcVlC34vP9beptsaeBq0r91EPYYpiMdVtgD8HHpXD4qhslTfu7Zk33R3g6WBJEXQE6uDBL+jC/WQ0hXgnjUCkuzhDZIVjkjCy6bPjY1rYVgydRXYbT03B6zpYq6AGbtGImGGos3+zJQHJtKx+CzeR2pbNVVQtZD+WbqZRm0gA87bjDmHg4n7tiQXsnRQccqASC+6j067iRejwX2LeVkR
 Pww5N5Ri
 krxIXQo78pqhcFmQUj0V7U4shZp8MAa6dNddjeBJea2FXER9uY1R6LPjNgwrI58EprjG/DXaIP1UXX3djeh4ItZtaemNhYVEK3fmtdWvFNSiHaihiVgNU12HkvzLtI8oO1l4yRILQsvcswvP6zjaJlERNQ4wDplF9YmAkHdEu0TQgGZYaeslW8M8QU7NC/REPETe5txjVC7+LfAR5lh2JdzBZoN5OuTyalasTxBnoPCaCLwMhKsYjYp0TZSj2s5lolKADvdCLzRCoV6oTxz3FqmWIc9q2Cq9SlZKin7Tx//bdg7GqFOWuFQ2H695tMII+uISXJwXehxqdhQMp1axr0NimBNJJba07eb3dzt5NNDmB5QLFoqXuElVAfh7gz/zwTTj1wWyEVvQq3aVuJ2snSGcyM79fYqbh07XTne/SHsvC6iuv2ANjNY7UFqX/ximElCPvlJPlGBk7e9t/FU6Hu6VSl8PBi/g3Javy51l2ZsgH+BCSXtP0XhYzFmOYyn8dObC46pxZQU4ggWUuaw91keVIZSR3aGnj+YjKx0vTRnxgvGmFABWlwaRBIzDznBOY9Qjd1l6LbAiiIdnahCEiVssEY16E+abINohAcIF0C/q/3Zl/xJNbHJJ5G1qGIwJRB+miDLGQ0c5qNs5Mw5JuldZo3y/2LberW804hn4C63qI5iAzpeq55FwueOauMb98D2vKktymPtpq+5PQ3zri/DZWxVHBMD6qbaf8OZL2T2r3SibCS4+5fF+3X5tXxcuGYzLQ2ObtPm5zTkXto89vbtxa191Xi59eZePMh5JrtYXLuSJuECbRQ+dToA==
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
2.98.0.rc1.278.g4ba0cf19fe-goog


