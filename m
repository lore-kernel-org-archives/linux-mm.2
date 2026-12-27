Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94345606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 19:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ve76E4KP
Received: by kanga.kvack.org (Postfix)
	id 261FF6B05B6; Sun, 27 Dec 2026 14:24:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 19DCD6B05B7; Sun, 27 Dec 2026 14:24:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F32216B05B8; Sun, 27 Dec 2026 14:24:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B8BBE6B05B6
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 14:24:23 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E9A5D80531
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:24:22 +0000 (UTC)
X-FDA: 85590739164.10.F3200CF
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1AD48180012
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:24:20 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ve76E4KP;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf24.hostedemail.com: domain of 342UxawYKCNQIKH4D16EE6B4.2ECB8DKN-CCAL02A.EH6@flex--surenb.bounces.google.com designates 74.125.82.70 as permitted sender) smtp.mailfrom=342UxawYKCNQIKH4D16EE6B4.2ECB8DKN-CCAL02A.EH6@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798399461;
	b=1oX1l6SKh7HLHwnICpEvpYVrEJVp/6gyKzTzybOPiPZdq4GpCg2am9jsiJXVWoKChKq4zi
	oXxIhROf3IUdrAfFTT4hPi9i3qSbqsIy21j+8JGfcvgN7QRujOv6DQEO/6XdzbmGk14DN7
	ENzm4kGTBVJX+uQIlfeHi02Kj4xARVA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798399461;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wM7b+XScYRwj5WqMLt0auh0K/u4EdutNjaMdry25ffw=;
	b=3WqOKPzybmKo+TKQ0K0DUlT09CmJUrP9GVjBG8rHHV6eQ2tK7Bnhc2oL3+u7ixrcYv5OtV
	NQ+Zo2WP61X113fSWaOUYGz1BOqli3lj4HJSWw3BJ8VN3QHOTHAwM6S0GQGpuxjL9/qy9i
	CxnlAZQi1gaN2bkFmfNB/6T4UwT//ow=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ve76E4KP;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf24.hostedemail.com: domain of 342UxawYKCNQIKH4D16EE6B4.2ECB8DKN-CCAL02A.EH6@flex--surenb.bounces.google.com designates 74.125.82.70 as permitted sender) smtp.mailfrom=342UxawYKCNQIKH4D16EE6B4.2ECB8DKN-CCAL02A.EH6@flex--surenb.bounces.google.com
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b620482f57so5263739c88.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798399460; x=1799004260; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wM7b+XScYRwj5WqMLt0auh0K/u4EdutNjaMdry25ffw=;
        b=Ve76E4KP9WsNg5W7xTlL9+EUlAD3Mbm5th4iIGjNTJMxmUY2jgyRNkV6yWQvGJmB4f
         r34uxip1DrEM8hS5TiHiYWATg9zhppxb7Me/z4MFlvXdQP5lKVpHzTZ7HCHLiocS6NCc
         ztSY60W0NrqbOgiyNmh2g4dwuXjGMDwU8L4HlfHUYa3YRHfC9NLTFHi8jZLCbWn/ERGS
         YO8/V1/hqK2U5AW7fI4PG3QUysPT93ZF0huK9pDhSuIAZcWNj9SDuji+zEVFs4PaRyBK
         JLQqW43QWGeGJ35IJxUY2R/tLbCifc8nArNpWyn0N4B4qBa5tx4qbOR4Ez7pK83acv2f
         JN/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798399460; x=1799004260;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wM7b+XScYRwj5WqMLt0auh0K/u4EdutNjaMdry25ffw=;
        b=SGz2f4rPGx2AqJY0Nsiwlzx1D1Ta8UZXJGRRe2y7jWgOZ751xI3uKXnmMcCXhgXzHj
         XcSxbOboteDNSdH9VK4eKhrb0ujYxPcS8Pni97U5Ltqp56pop6M/UziOLHtQy8+lYWji
         GUw7Z2WL1/59xYcJl3zMSakR6sDrdZ5NWlP4HP5J9UTwifRDQO/zTbcDH81Vmm8nHgyd
         kToqfItk9Uor4KQTsohjesyK4s+gOeVpLt/e4uCTLA1KXiSkuxCtDaBRUVffeAhbqoPs
         lP2GY0Nvj4zLQgMaPeA0FKMQWWhRx/8IUyS8VI+/61bh0kApZyhEpCsvFXvsaNcR4j5P
         21yg==
X-Forwarded-Encrypted: i=1; AL+hErHZ1Dieo6uX8PgkiAgE2CwQ+h2AG/VjCxZVUkTtdM+mX0vovgeZvKoAHPcoeJlqyKjdqX1mT3IDZg==@kvack.org
X-Gm-Message-State: AB4q+uHjHcYjlhU7ofQ2w9NhDF+qIGZWlT4LuwT5urfasooCZgyyFkk2
	XMNqqIIl0s53CC/jDq3U2WlmYdv2sZjyjjaTP+DgjrCk5cmNZKmC3KtrPayZk+8wHeg0zoAW5bI
	/a8E8pg==
X-Received: from dlaf25.prod.google.com ([2002:a05:701b:2419:b0:1be:3ceb:c9ad])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cbce:20b0:1c3:7255:fa4
 with SMTP id a92af1059eb24-1c9b8372191mr15105741c88.28.1798399459604; Sun, 27
 Dec 2026 11:24:19 -0800 (PST)
Date: Sun, 27 Dec 2026 11:24:09 -0800
In-Reply-To: <20261227192409.3379080-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261227192409.3379080-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227192409.3379080-4-surenb@google.com>
Subject: [PATCH v2 3/3] mm/percpu: shrink obj_exts when profiling or kmemcg is disabled
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, vbabka@kernel.org, dennis@kernel.org, 
	abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, 
	surenb@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: jmhmhqrobjoa8p3e1k4eyoifeebkmctk
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1AD48180012
X-HE-Tag: 1798399460-613148
X-HE-Meta: U2FsdGVkX1/v2No6acNYFmfWp6gjYTS7etio9p+Xc/pjD1o0pEMi9frxuomDHMfrCeLyaxrn15KjwfwElHaJw2Y2yZ6vCOvzotrmtOxDOJ52cdpWmE8KJW8YW2vyDH0Hbz9R4d0CIUR6ULo1NuOZTS8EmFDIF+Offw13LKe5R2yMGfD118iO9SN9F8rm71vN7NUGUbs/10ay93Fmpek+dCiHmlz6PKxH+KlMqp8yYNjPdOlY8rmAzqeK/uVKYQzbJtKmI1AmvUrMo5sV/3+ioWH5Gn/JPf5/exRN3yUGGHYKb1wPAUKPhm2CRMzsnufS+33ATcJKYKgkjYK9yjSTTnnj6n7vjMU10HAIYC3mltmQgHCGKjwYoCgLnn/6NEZcnAk+nkqVF+JIBWMkd+lPPpOLQQQIILyW8ctOMmG+T8fdNtBjGkWs0i9E5PSuA64h8R+W2MUZFPjn4maCX+Uk9wRvQ76B+cUx+CD4CZnwKS7aGzVoEuSJNkDk3F2/VFKvAZfG0S2IUmCI/1gz9XGSGKcAFo348D/ROo6WLgYBLeaGOKvWWQnT3AS/KQj+9fIoFHzld/M3L5zTcxTl9yCWRAj6QzCLeVN4KBPYUFkUnDAPSDY9pPImYqhlUAXh8DMo6QcnZZ3XxCzf5XxZJhA4unF95UUcJMmBeYcvJBnBIs5wXb8NtElZosqi8VulZiveZwAOhv/GPizn/9MlWADe+QNoE8mWUs/wdSrglrDYBakcLAAGaWzLLB08FPKGfs+Yi73iqEa/uYxEia3f9YVd5q/iplCaPPNJAux3QZaAufdKSKJo9LvbrSq1Qjq7EUvm9n4NxDLSR3WaY/1wgdL/UraZdbIbV428+roC6r0eDP0A5+NBpNpyFCK4qLaSmmFq42SALG49Xm1UbX3f+SQk+Lg7XIOxRWPPB3gReFK+SWZoVUvvZydiHXOXWjRZCWnIJkOUw/cVImqSvFNZ1Xe
 66Q8PdEh
 VdiKaAELEpUdRf75StAioHGQWbj/K6qhhrSLtL5h9WiZnshkDY939z/WUgVrMjvq6ySQ1IApiGlO1rA7uGUKFtiKf3laV0f6pkzKjAfzcK+8VeT+DtNXDF93RuUomUt4/jUrnI4I/+vrYVPQKLJvQcXukD/SPG2GVCVtTkS035LvmrKPXKtsvXLdesKrRoA4+k4ciVPqMrSPlQDvppilmuSYDriwGbUExDxyTeqGR7e3okzH2+B6BbH6xfBPseUitvydO/qo6aLtdaJ61WWtyVX4yp3bZoA4MdlP299TbFtKTwfRSej+2rsMYjSNhZrlUHMfv+Yo4rwlRp9jdiupwgDJaR/7GNe/GvJ0o0vylax3x89owlsHYfWV1FN1I+iAQgF61Aurfyt/YkdYP4QkKFy4kvA6XkczknOzk/bTrMzgyhUv/WtSL1bhZOxLLcQtCNXE+TI/kZYAiklFs47LjZsahBUMlraKpdUo+urbB6MfWpiKD5aN36Rsw72kjckmNqQqPRtJmvIaLuGmrHwX0hpeEnbMHuiWdZyXg+2ABTmq3nIthdQ6a1ONT8mk/xv/qEyN7C6lFIU0ZL9KwS7DTEl5EEl0BYs16MMRFuQ+WYjrAOHvxjUq3pjEd+G+V9QCauvAbbHKORnK4UkEe8iFG9D2NP83AEe8YMmPfwky5ttGo9dFpOSikLG9mFSbHmN14Zu1S/mF8oO4tG+mO/FTki+HBK1wAjcJUQiWipTLYznMXj9ppIn0qWWtWzouSigUMW3py9XSBs1gXcEJ0dDU8wnPG0fVNWA/ByecoHgg8Ny3QpK505zjxpoPFNA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When both CONFIG_MEMCG and CONFIG_MEM_ALLOC_PROFILING are enabled,
struct pcpuobj_ext contains both a struct obj_cgroup pointer and a
union codetag_ref. If memory allocation profiling is permanently
disabled (at boot or after a runtime shutdown) while kmem accounting
remains enabled, or if cgroup.memory=nokmem is set while profiling is
supported, every dynamic chunk still allocates the full struct, wasting
half of its obj_exts vector.

Mirror struct slabobj_ext by turning struct pcpuobj_ext into a union of
the two pointer-sized fields and allocating one or two entries per map
bit depending on which features are active. Wrap the definition in
NEED_PCPUOBJ_EXT so builds with both configs disabled do not declare an
empty union.

When both configs are enabled, record the active entries per chunk in a
u8 obj_exts_flags bitmask in the existing 2-byte padding hole between
isolated and start_offset (so struct pcpu_chunk does not grow on
architectures with 4-byte-aligned int, leaving 1 byte of padding).
Storing the layout on each chunk avoids changing the stride for chunks
allocated before a runtime profiling shutdown, while allowing chunks
allocated afterwards to omit the tag slots as well. The bitmask is set
once before the chunk is published under pcpu_lock. In builds with
only one of the configs enabled, the helpers fold to compile-time
constants with no extra fields or runtime checks.

Fold the availability check into alloc_pcpuobj_ext() (removing
need_pcpuobj_ext()) and return true when neither field is needed, so
a concurrent shutdown cannot produce a spurious allocation failure.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Suggested-by: Hao Ge <hao.ge@linux.dev>
---
 mm/percpu-internal.h |  27 +++++++---
 mm/percpu.c          | 120 ++++++++++++++++++++++++++++++++++---------
 2 files changed, 117 insertions(+), 30 deletions(-)

diff --git a/mm/percpu-internal.h b/mm/percpu-internal.h
index c9cb948f13f5..d55d7bb530f5 100644
--- a/mm/percpu-internal.h
+++ b/mm/percpu-internal.h
@@ -32,17 +32,29 @@ struct pcpu_block_md {
 	int			nr_bits;	/* total bits responsible for */
 };
 
+#if defined(CONFIG_MEMCG) || defined(CONFIG_MEM_ALLOC_PROFILING)
+
+#define NEED_PCPUOBJ_EXT
+
+/* Flags are needed only if both configs are enabled */
+#if defined(CONFIG_MEMCG) && defined(CONFIG_MEM_ALLOC_PROFILING)
+#define NEED_PCPUOBJ_EXT_FLAGS
+#endif
+
 struct pcpuobj_ext {
+	/*
+	 * All elements of the union should be pointer-sized to avoid memory
+	 * waste.
+	 */
+	union {
 #ifdef CONFIG_MEMCG
-	struct obj_cgroup	*cgroup;
+		struct obj_cgroup	*cgroup;
 #endif
 #ifdef CONFIG_MEM_ALLOC_PROFILING
-	union codetag_ref	tag;
+		union codetag_ref	tag;
 #endif
+	};
 };
-
-#if defined(CONFIG_MEMCG) || defined(CONFIG_MEM_ALLOC_PROFILING)
-#define NEED_PCPUOBJ_EXT
 #endif
 
 struct pcpu_chunk {
@@ -71,6 +83,9 @@ struct pcpu_chunk {
 	bool			immutable;	/* no [de]population allowed */
 	bool			isolated;	/* isolated from active chunk
 						   slots */
+#ifdef NEED_PCPUOBJ_EXT_FLAGS
+	u8			obj_exts_flags;	/* PCPUOBJ_EXT_* flags */
+#endif
 	int			start_offset;	/* the overlap with the previous
 						   region to have a page aligned
 						   base_addr */
@@ -81,7 +96,7 @@ struct pcpu_chunk {
 	int			nr_populated;	/* # of populated pages */
 	int                     nr_empty_pop_pages; /* # of empty populated pages */
 #ifdef NEED_PCPUOBJ_EXT
-	struct pcpuobj_ext	*obj_exts;	/* vector of object cgroups */
+	struct pcpuobj_ext	*obj_exts;	/* vector of object extensions */
 #endif
 
 	unsigned long		populated[];	/* populated bitmap */
diff --git a/mm/percpu.c b/mm/percpu.c
index 60439d34040a..fe5a277aa802 100644
--- a/mm/percpu.c
+++ b/mm/percpu.c
@@ -1303,27 +1303,82 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
 }
 
 #ifdef NEED_PCPUOBJ_EXT
-static inline bool need_pcpuobj_ext(void)
+#define PCPUOBJ_EXT_CGROUP	BIT(0)
+#define PCPUOBJ_EXT_TAG		BIT(1)
+
+#ifdef NEED_PCPUOBJ_EXT_FLAGS
+static inline u8 pcpu_obj_ext_flags(struct pcpu_chunk *chunk)
 {
-	if (!mem_alloc_profiling_permanently_disabled())
-		return true;
-	if (!mem_cgroup_kmem_disabled())
-		return true;
-	return false;
+	return chunk->obj_exts_flags;
+}
+
+static inline void pcpu_obj_ext_set_flags(struct pcpu_chunk *chunk, u8 flags)
+{
+	chunk->obj_exts_flags = flags;
+}
+#else /* NEED_PCPUOBJ_EXT_FLAGS */
+static inline u8 pcpu_obj_ext_flags(struct pcpu_chunk *chunk)
+{
+	return IS_ENABLED(CONFIG_MEMCG) ? PCPUOBJ_EXT_CGROUP : PCPUOBJ_EXT_TAG;
+}
+
+static inline void pcpu_obj_ext_set_flags(struct pcpu_chunk *chunk, u8 flags)
+{
+}
+#endif /* NEED_PCPUOBJ_EXT_FLAGS */
+
+static inline bool pcpu_obj_ext_has_cgroup(struct pcpu_chunk *chunk)
+{
+	return pcpu_obj_ext_flags(chunk) & PCPUOBJ_EXT_CGROUP;
+}
+
+static inline bool pcpu_obj_ext_has_tag(struct pcpu_chunk *chunk)
+{
+	return pcpu_obj_ext_flags(chunk) & PCPUOBJ_EXT_TAG;
+}
+
+static inline size_t pcpu_obj_ext_stride(u8 flags)
+{
+	return !!(flags & PCPUOBJ_EXT_CGROUP) + !!(flags & PCPUOBJ_EXT_TAG);
+}
+
+static inline struct pcpuobj_ext *pcpu_obj_ext(struct pcpu_chunk *chunk,
+					       int off)
+{
+	size_t stride = pcpu_obj_ext_stride(pcpu_obj_ext_flags(chunk));
+	size_t idx = off >> PCPU_MIN_ALLOC_SHIFT;
+
+	return &chunk->obj_exts[idx * stride];
 }
 
 static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk)
 {
 	chunk->obj_exts = NULL;
+	pcpu_obj_ext_set_flags(chunk, 0);
 }
 
+/* Returns false only on allocation failure. */
 static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp)
 {
+	u8 flags = 0;
+
+	if (!mem_cgroup_kmem_disabled())
+		flags |= PCPUOBJ_EXT_CGROUP;
+	if (!mem_alloc_profiling_permanently_disabled())
+		flags |= PCPUOBJ_EXT_TAG;
+	if (!flags)
+		return true;
+
 	chunk->obj_exts =
 		pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
+				pcpu_obj_ext_stride(flags) *
 				sizeof(struct pcpuobj_ext), gfp);
+	if (!chunk->obj_exts)
+		return false;
+
+	pcpu_obj_ext_set_flags(chunk, flags);
 
-	return chunk->obj_exts;
+	return true;
 }
 
 static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
@@ -1333,16 +1388,11 @@ static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
 
 #else /* NEED_PCPUOBJ_EXT */
 
-static inline bool need_pcpuobj_ext(void)
-{
-	return false;
-}
-
 static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk) {}
 
 static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp)
 {
-	return false;
+	return true;
 }
 
 static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk) {}
@@ -1468,7 +1518,7 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t gfp)
 	if (!chunk->md_blocks)
 		goto md_blocks_fail;
 
-	if (need_pcpuobj_ext() && !alloc_pcpuobj_ext(chunk, gfp))
+	if (!alloc_pcpuobj_ext(chunk, gfp))
 		goto objcg_fail;
 
 	pcpu_init_md_blocks(chunk);
@@ -1614,6 +1664,13 @@ static struct pcpu_chunk *pcpu_chunk_addr_search(void *addr)
 }
 
 #ifdef CONFIG_MEMCG
+static inline struct obj_cgroup **pcpu_obj_ext_cgroup(struct pcpu_chunk *chunk,
+						      int off)
+{
+	/* If cgroup is present, it comes first. */
+	return &pcpu_obj_ext(chunk, off)->cgroup;
+}
+
 static bool pcpu_memcg_pre_alloc_hook(size_t full_size, gfp_t gfp,
 				      struct obj_cgroup **objcgp)
 {
@@ -1640,9 +1697,10 @@ static void pcpu_memcg_post_alloc_hook(struct obj_cgroup *objcg,
 	if (!objcg)
 		return;
 
-	if (likely(chunk && chunk->obj_exts)) {
+	if (likely(chunk && chunk->obj_exts &&
+		   pcpu_obj_ext_has_cgroup(chunk))) {
 		obj_cgroup_get(objcg);
-		chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup = objcg;
+		*pcpu_obj_ext_cgroup(chunk, off) = objcg;
 
 		rcu_read_lock();
 		mod_memcg_state(obj_cgroup_memcg(objcg), MEMCG_PERCPU_B,
@@ -1656,15 +1714,16 @@ static void pcpu_memcg_post_alloc_hook(struct obj_cgroup *objcg,
 static void pcpu_memcg_free_hook(struct pcpu_chunk *chunk, int off,
 				 size_t full_size)
 {
-	struct obj_cgroup *objcg;
+	struct obj_cgroup **objcgp, *objcg;
 
-	if (unlikely(!chunk->obj_exts))
+	if (unlikely(!chunk->obj_exts || !pcpu_obj_ext_has_cgroup(chunk)))
 		return;
 
-	objcg = chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup;
+	objcgp = pcpu_obj_ext_cgroup(chunk, off);
+	objcg = *objcgp;
 	if (!objcg)
 		return;
-	chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup = NULL;
+	*objcgp = NULL;
 
 	obj_cgroup_uncharge(objcg, full_size);
 
@@ -1695,11 +1754,23 @@ static void pcpu_memcg_free_hook(struct pcpu_chunk *chunk, int off,
 #endif /* CONFIG_MEMCG */
 
 #ifdef CONFIG_MEM_ALLOC_PROFILING
+static inline union codetag_ref *pcpu_obj_ext_tag(struct pcpu_chunk *chunk,
+						  int off)
+{
+	struct pcpuobj_ext *ext = pcpu_obj_ext(chunk, off);
+
+	if (pcpu_obj_ext_has_cgroup(chunk))
+		ext++;
+
+	return &ext->tag;
+}
+
 static void pcpu_alloc_tag_alloc_hook(struct pcpu_chunk *chunk, int off,
 				      size_t full_size)
 {
-	if (mem_alloc_profiling_enabled() && likely(chunk->obj_exts)) {
-		union codetag_ref *ref = &chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].tag;
+	if (mem_alloc_profiling_enabled() &&
+	    likely(chunk->obj_exts && pcpu_obj_ext_has_tag(chunk))) {
+		union codetag_ref *ref = pcpu_obj_ext_tag(chunk, off);
 
 		alloc_tag_add(ref, current->alloc_tag, full_size, ref);
 	}
@@ -1708,8 +1779,9 @@ static void pcpu_alloc_tag_alloc_hook(struct pcpu_chunk *chunk, int off,
 static void pcpu_alloc_tag_free_hook(struct pcpu_chunk *chunk, int off,
 				     size_t full_size)
 {
-	if (mem_alloc_profiling_enabled() && likely(chunk->obj_exts)) {
-		union codetag_ref *ref = &chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].tag;
+	if (mem_alloc_profiling_enabled() &&
+	    likely(chunk->obj_exts && pcpu_obj_ext_has_tag(chunk))) {
+		union codetag_ref *ref = pcpu_obj_ext_tag(chunk, off);
 
 		alloc_tag_sub(ref, full_size, ref);
 	}
-- 
2.98.0.rc2.307.g244b56dba8-goog


