Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B2D5606A68C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ya/8EDIl
Received: by kanga.kvack.org (Postfix)
	id 281E26B05C2; Mon,  7 Dec 2026 08:38:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 232956B05C3; Mon,  7 Dec 2026 08:38:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 120DC6B05C4; Mon,  7 Dec 2026 08:38:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CDCE26B05C2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:38:30 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 610A6A0988
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:30 +0000 (UTC)
X-FDA: 85517291580.04.D67E3C4
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	by imf20.hostedemail.com (Postfix) with ESMTP id 7E33A1C0008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:28 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b="Ya/8EDIl";
	dmarc=none;
	spf=none (imf20.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.46) smtp.mailfrom=matt@readmodwrite.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796650708;
	b=PM4SH8PnZDCypMb3qqGKE+dtCRv4+sEAFuAeJjHK/9tFiaMMvtbJB4/Tfx3K2jPX9gQ0D0
	FpePQplKrBQiIQ+qNGe5xP3T9tLCM7Q0OR1UK8EI6nu/P5dN2R3WtZ+wJfiG8wMbv5lCSi
	CWcfGR70UTlebkc2g6swQexgCaj2eXE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796650708;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nSSIky7WNFKH6hZTLH3tJbY9vIYCJTkSQXAE/qoKiuw=;
	b=w5uxkLVxwrfAdYmB34IQOgNNFG0U1cYlRXpKfBeLVLmGBCeeY4dzIRGhqK0nPB287Rpx0/
	4vqaMq0XboIwnH5lAhJyTjEh2hrGTxpwrH41K0gNYHpb58FZpYPn/1o2aURRXc8msDxzhQ
	mTZaV0zuxC3MaTHO8lFfjEblAQDSfXE=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b="Ya/8EDIl";
	dmarc=none;
	spf=none (imf20.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.46) smtp.mailfrom=matt@readmodwrite.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2800902f8f.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 05:38:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650707; x=1797255507; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nSSIky7WNFKH6hZTLH3tJbY9vIYCJTkSQXAE/qoKiuw=;
        b=Ya/8EDIlO01L9VtHQSDe2a+YGy/qvReOcISA6L4yL2dyMMcCELg/wGKAMBF9y/S2aL
         TYBFGHXGScdJWRvT2eaxqfJ5Gz5IgL4Eo0c3uweRNwKAIBZFn+U/27P63aZubvLaZXPM
         YY5jcfAwVlQxFWlMkaejBmdM9xXXCCZQAGTVm0UviliE85ylTgk1MpdWmt1Nck9Dq+zo
         xEmVJT1C7pyvPrljqydK7DS7Q0Lu/cw3sYKHWWuwt98evyzbMAfX+mW2oxPnztoHznlc
         K98LhO9aA4TGEN2cDwWxEBBxRsAawWYdKRq8d1R1bUll3Vof4lvR+zn7cNBAC0cSF00a
         G3hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650707; x=1797255507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nSSIky7WNFKH6hZTLH3tJbY9vIYCJTkSQXAE/qoKiuw=;
        b=ICYUeTaTYYN9Hthphgjylzi/sNOJscAnuQOs5EKTCw4yCExNddRRnfHpadd9WxlJ9F
         JNr7muKyDZfT0+158KZPkdx6VEh5ov9Crkf6n2PQzuAi4zO/yAVneBhr8oIeN2mxmUSD
         q0r08bfu5bQeYVjqYRosyrsTSeIAtphSNYHI7PI6g+2Y1xUq1x+lerJbZqOiXgLYQ2mF
         y533AmgL20jcg0zcZ0H4TTeadd580uvh40IDRufhzAfpvXIdcOhW0UIVvnzN2dDUi/V0
         bJt8HVqajQERhSxoTee+G3x77dCTCD6BUs+4L28BFwnTHpQ0D7ASsh3N+RiJc5FlKKKr
         /PxA==
X-Forwarded-Encrypted: i=1; AL+hErH1W4nRxUgdhd5FZUR4mbGKKZesItuwNz0Uk+NivtQ/0PIf6BpqZ2la+ri4oZEbJDL+QEFMZInjrw==@kvack.org
X-Gm-Message-State: AB4q+uHZgYCeepN7eBQmvW8vr8yY32BcKProKzKUa9QeH6kFF934+1Ee
	SRkjIpUSk5VdSlxBSBwjm8s6A1AplT1MDoWpsHxPvQ0zRE1f6mBOOOYIEZHyV/HmlTg=
X-Gm-Gg: AZFdTZfc1wUZUJWlngo+LoP61V3+zcywocEFDMrLvcmaMaUoSc5QWNoQG0x6n9NWjn8
	bVP6qkNJOLZQPDmBIuqF/x0avnTskA/wwINNRZb87lCS1XA0IinOQ8djADkcnoBvhrndmqhyGUE
	1lQLcffIWhq4MFrSq5vs8c9XkJObuZ42Dx4HwikkTDV6L8mKVLjEcvv16H8AfK1I0599fMgz983
	IogqP1TidiCwavv/Ru8NuRK6PKHbcCnzxM6gvMRafRPcpxayY9biRPFfxzrGCjruxMgReGvcXv6
	mIWnIW7RctROwzNGlLt2EEB2rL1ry+LQUK2EAcKJXPPY6gV5f/lIj6Q9en0d7xfJbaUOaNnPRvl
	pPyZUq+OnfSID5gD/4cGYa1grGf1bkggssmxaY05kSsAh5eAy8zi5lCx8NgISMtKdPhVy9NELRc
	wTKIx0HvFFTYO6XbrCnoSVQNGwE+I1i6cS4ZZcrijLbRgDeX6KdxkGxHlbJfP3wpq603zyn7A7a
	Y4Eo6pYf5xA2zPcV3Ome+EBsq+ZKFLflw3bC88BJQvShfmIE/bXZFbWP8B4F5mHhDQ/adRtAYEM
	yWzs4r6m5fyu873INvzDqPutJzXRsiM=
X-Received: by 2002:a05:6000:2ac8:b0:4a6:67e2:5c6d with SMTP id ffacd0b85a97d-4d1e8db7b85mr14843637f8f.13.1796650707072;
        Mon, 07 Dec 2026 05:38:27 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:26 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org,
	kernel-team@cloudflare.com
Subject: [PATCH v5 09/10] stackdepot: Store compressed frames in stack records
Date: Mon,  7 Dec 2026 13:38:06 +0000
Message-ID: <20261207133807.3175503-10-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207133807.3175503-1-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 5symgt67bjd8nrg5iyqorifbtsz43eh3
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7E33A1C0008
X-HE-Tag: 1796650708-315452
X-HE-Meta: U2FsdGVkX18xXMDO0ihS2/lTysynIPQLNBLEArglikhLLBkl7CrSr2ifsZmmKtmGvatAdnx26Eato4ombSm/V6DR7BfruQQS9HikIlTEiOlx6Qe98M+8AAwcTkM/zXO3VVVbFS1dxzQZuyOeY+zswLCEJelI0KNXyAVtyxy+5A2w/urrp6BFv1yxC2IspqM4TZ7uaP0aIsEj7H0Qkm9HtCL94b7ADYt6FTgMQBeNGYkl77I+/isYJBIrsCHqypev72X8g8N1kwWcy++ec0gRcPJEdAvsHKidkxjJwHYTTrppdCRxy3Ik2rl7wR4VFKHH1SPRKoKsXdcninUTtXioSDTgYdIkQCH/HX6kVA+GYH6cCA59DIvR5LXrXVKsiOc886cvdNog45dEA4uh1BEQERXaWOjWZ+NZw7/XxboKoiFqSm1pF7hcd+/yBm9boLCqAbyJSEYYDIsOXcezSCAulV5DGsFL1H2aa+C0m8eF9XA6RJfNHmWnfZwGExuUFKQpDuQTfcauFXTh8BbleLFQJRKDE0tYOojF598JyAgEjQU7hCV4amzjkcA0JRaSVCV1Q2LbeyhZSqlABkrF3L2ivrzKt8glUD3Jjzdl/4NfzupiqpVn5P6QxAMZd9Pmsc6xI9jhGE4X8rvc5le/g+hLa+BUrP8Z6AwRV9lawlhkssigqfkib+iRxbBPb+F0ELMc2YPbUYQWV/G0XCmAvV0tQa/s5mLx5g9WruTyF8jqtdggBDc0sC7mxeA+z55ilz0OcATis53pFc0XFc5GjG2vXzH/9M2Gq3JoDltjYBLHWMTOcge0n+zVQHOpqzOTKKMoZ7zLjOa2qvDQT/UIV4gYHLGBwz+dbgHcZCLMf7LveylzRQAOK1kUonLgitJIL86vUA9pLTYFYeijXQVPVVfe9x6hYgTWAilUWwzeJ+tbaM7Qh0w5QIwhlpucFoPBft/HBmZ1DlDa4BQd4TTUoY2
 Mf7iwol3
 LKGM9dMwk9VfKBH1wIq8AUAb5EY/hNfwSq9tfh3WLb9fIkxVQBOnXDWuLDzDSZkvf33GkxXSggb2oKcBBPy6wIUG+caq2Y2A673vqguyCLheNyQDnZFtzwbaXjD8Fk7Kb55e+NFZznheURqQYkBasoJl3ozC/mamujoqOS/+sQshivkzROOyG2k9gI9di6dsSBP30gVqblrNJ50Ym2VgUvnhth4S0kgf7y94cHgb052COVGbcntSmnS5CGP5IHBJ5qy45PiFgqZOKQe3yc5k79d4LhF1pn+ugNQbZGhyQtpbHS7rPTxZLfJ1jDfzl4px0YgX7Z9VWe5HzR+RJuWsapCbGSYIZJo85pSzeVYt6kRXFT+qhTByPBHMfNtBGUtwqdeOK350lyGsch5kv34tq/G1dpDkSnKUU88jr8Z3x8wT9burXDgC0LhuIv985oldX4HfG5lG34JysIszGZd7P/XET1smoDXko1vNH15dnYbEahpGkwmoccPDTJwS/KJS/ZReiMIeVCG8RF3eIQgyu3qvSJFQwWvtwOIPhlc2mKrtSBqtrctW+bttrXEuICI+k4Kbi1LX/rrtKU0iAdwWd387M6gq2MjfD9+UNollv/KjPwFNAfjUKRUlAfuNySc28UW8vimL8rqR+qm/1GoizJFdq8ADNJD4CgnO7wth9OTNOzmI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Fleming <mfleming@cloudflare.com>

On KASAN machines stack depot can exhaust stack_depot_max_pools. On
64-bit kernels, kernel and module text addresses can be losslessly
stored as signed 32-bit offsets from _stext, thereby reducing the
number of pools and saving memory.

When every frame of a persistent record is within +/-2 GiB of _stext,
store the 32-bit offsets in a new 'compressed_entries' union member and
mark the record STACK_RECORD_COMPRESSED. Narrow 'size' to u16 and add a
u16 'flags' field so the 32-byte header size is unchanged
(CONFIG_STACKDEPOT_MAX_FRAMES is at most 256). A record with any frame
that cannot be compressed keeps all its frames uncompressed.

Evictable records (saved with STACK_DEPOT_FLAG_GET) are not compressed
because those records always allocate the maximum size anyway and
compressing frames doesn't shrink the allocation.

The hash is still computed over the uncompressed frames, so identical
traces deduplicate regardless of representation.

Record sizes for common frame counts:

  frames   uncompressed   compressed   reduction
  ------   ------------   ----------   ---------
       8           96 B         64 B       33.3%
      16          160 B         96 B       40.0%
      28          256 B        144 B       43.8%
      32          288 B        160 B       44.4%
      64          544 B        288 B       47.1%

On production KASAN hosts this reduced the number of stack depot pools
per 1000 stacks:

  arch     uncompressed   compressed   saving
  ------   ------------   ----------   ------
  x86-64          15.80         9.25    41.5%
  arm64           15.97        11.64    27.1%

arm64 saves less because we run a lot of BPF programs whose code
addresses can't be compressed.

Suggested-by: Marco Elver <elver@google.com>
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 include/linux/stackdepot.h   |   8 ++-
 lib/stackdepot.c             | 116 +++++++++++++++++++++++++++---
 lib/tests/stackdepot_kunit.c | 133 ++++++++++++++++++++++++++++++++++-
 3 files changed, 244 insertions(+), 13 deletions(-)

diff --git a/include/linux/stackdepot.h b/include/linux/stackdepot.h
index 0f0c329e42b4..1015f7b8b1e4 100644
--- a/include/linux/stackdepot.h
+++ b/include/linux/stackdepot.h
@@ -20,6 +20,7 @@
 #ifndef _LINUX_STACKDEPOT_H
 #define _LINUX_STACKDEPOT_H
 
+#include <linux/bits.h>
 #include <linux/gfp.h>
 
 typedef u32 depot_stack_handle_t;
@@ -50,14 +51,19 @@ union handle_parts {
 	};
 };
 
+/* Set when the record's frames are stored in @compressed_entries. */
+#define STACK_RECORD_COMPRESSED	BIT(0)
+
 struct stack_record {
 	struct list_head hash_list;	/* Links in the hash table */
 	u32 hash;			/* Hash in hash table */
-	u32 size;			/* Number of stored frames */
+	u16 size;			/* Number of stored frames */
+	u16 flags;			/* STACK_RECORD_* */
 	union handle_parts handle;	/* Constant after initialization */
 	refcount_t count;
 	union {
 		unsigned long entries[CONFIG_STACKDEPOT_MAX_FRAMES];	/* Frames */
+		u32 compressed_entries[CONFIG_STACKDEPOT_MAX_FRAMES];
 		struct {
 			/*
 			 * An important invariant of the implementation is to
diff --git a/lib/stackdepot.c b/lib/stackdepot.c
index 24030664786d..3ee9d7f8fd3c 100644
--- a/lib/stackdepot.c
+++ b/lib/stackdepot.c
@@ -36,6 +36,8 @@
 #include <linux/memblock.h>
 #include <linux/kasan-enabled.h>
 
+#include <asm/sections.h>
+
 /*
  * The pool_index is offset by 1 so the first record does not have a 0 handle.
  */
@@ -94,6 +96,7 @@ static const char *const counter_names[] = {
 	[DEPOT_COUNTER_PERSIST_BYTES]	= "persistent_bytes",
 };
 static_assert(ARRAY_SIZE(counter_names) == DEPOT_COUNTER_COUNT);
+static_assert(CONFIG_STACKDEPOT_MAX_FRAMES <= U16_MAX);
 
 static int __init disable_stack_depot(char *str)
 {
@@ -419,9 +422,52 @@ static struct stack_record *depot_pop_free(void)
 	return stack;
 }
 
-static inline size_t depot_stack_record_size(struct stack_record *s, unsigned int nr_entries)
+/*
+ * On 64-bit kernels, a frame within +/-2 GiB of _stext is stored as a signed
+ * 32-bit offset from _stext. Kernel and module text is in that range on
+ * x86-64 and arm64; frames outside it, such as arm64 BPF JIT code, stay
+ * uncompressed.
+ */
+static inline unsigned long depot_frame_decompress(u32 payload)
+{
+	return (unsigned long)_stext + (long)(s32)payload;
+}
+
+static inline u32 depot_frame_compress(unsigned long frame)
+{
+	return (u32)(frame - (unsigned long)_stext);
+}
+
+/* Check whether every frame of a stack can be stored in 32 bits. */
+static bool depot_entries_compressible(const unsigned long *entries,
+				       unsigned int nr_entries)
 {
-	const size_t used = flex_array_size(s, entries, nr_entries);
+	if (!IS_ENABLED(CONFIG_64BIT))
+		return false;
+
+	for (unsigned int i = 0; i < nr_entries; i++) {
+		if (depot_frame_decompress(depot_frame_compress(entries[i])) !=
+		    entries[i])
+			return false;
+	}
+	return true;
+}
+
+static inline unsigned long depot_stack_entry(const struct stack_record *stack,
+					      unsigned int i)
+{
+	if (!(stack->flags & STACK_RECORD_COMPRESSED))
+		return stack->entries[i];
+	return depot_frame_decompress(stack->compressed_entries[i]);
+}
+
+static inline size_t depot_stack_record_size(struct stack_record *s,
+					     unsigned int nr_entries,
+					     bool compressed)
+{
+	const size_t used = compressed ?
+		flex_array_size(s, compressed_entries, nr_entries) :
+		flex_array_size(s, entries, nr_entries);
 	const size_t unused = sizeof(s->entries) - used;
 
 	WARN_ON_ONCE(sizeof(s->entries) < used);
@@ -436,6 +482,7 @@ depot_alloc_stack(unsigned long *entries, unsigned int nr_entries, u32 hash, dep
 {
 	struct stack_record *stack = NULL;
 	size_t record_size;
+	bool compressed = false;
 
 	lockdep_assert_held(&pool_lock);
 
@@ -452,10 +499,13 @@ depot_alloc_stack(unsigned long *entries, unsigned int nr_entries, u32 hash, dep
 		 * Evictable entries have to allocate the max. size so they may
 		 * safely be re-used by differently sized allocations.
 		 */
-		record_size = depot_stack_record_size(stack, CONFIG_STACKDEPOT_MAX_FRAMES);
+		record_size = depot_stack_record_size(stack,
+						      CONFIG_STACKDEPOT_MAX_FRAMES,
+						      false);
 		stack = depot_pop_free();
 	} else {
-		record_size = depot_stack_record_size(stack, nr_entries);
+		compressed = depot_entries_compressible(entries, nr_entries);
+		record_size = depot_stack_record_size(stack, nr_entries, compressed);
 	}
 
 	if (!stack) {
@@ -468,7 +518,16 @@ depot_alloc_stack(unsigned long *entries, unsigned int nr_entries, u32 hash, dep
 	stack->hash = hash;
 	stack->size = nr_entries;
 	/* stack->handle is already filled in by depot_pop_free_pool(). */
-	memcpy(stack->entries, entries, flex_array_size(stack, entries, nr_entries));
+	if (compressed) {
+		stack->flags = STACK_RECORD_COMPRESSED;
+		for (unsigned int i = 0; i < nr_entries; i++)
+			stack->compressed_entries[i] =
+				depot_frame_compress(entries[i]);
+	} else {
+		stack->flags = 0;
+		memcpy(stack->entries, entries,
+		       flex_array_size(stack, entries, nr_entries));
+	}
 
 	if (flags & STACK_DEPOT_FLAG_GET) {
 		refcount_set(&stack->count, 1);
@@ -588,6 +647,20 @@ int stackdepot_memcmp(const unsigned long *u1, const unsigned long *u2,
 	return 0;
 }
 
+static inline bool depot_stack_equal(const struct stack_record *stack,
+				     const unsigned long *entries,
+				     unsigned int size)
+{
+	if (!(stack->flags & STACK_RECORD_COMPRESSED))
+		return !stackdepot_memcmp(entries, stack->entries, size);
+
+	for (unsigned int i = 0; i < size; i++) {
+		if (depot_stack_entry(stack, i) != entries[i])
+			return false;
+	}
+	return true;
+}
+
 /* Finds a stack in a bucket of the hash table. */
 static inline struct stack_record *find_stack(struct list_head *bucket,
 					      unsigned long *entries, int size,
@@ -615,7 +688,7 @@ static inline struct stack_record *find_stack(struct list_head *bucket,
 		 * management state unioned with @entries. The refcount is zero
 		 * in that case and the below refcount_inc_not_zero() will fail.
 		 */
-		if (data_race(stackdepot_memcmp(entries, stack->entries, size)))
+		if (!data_race(depot_stack_equal(stack, entries, size)))
 			continue;
 
 		/*
@@ -761,7 +834,8 @@ struct stack_record *__stack_depot_get_stack_record(depot_stack_handle_t handle)
 static void depot_copy_entries(const struct stack_record *stack,
 			       unsigned long *entries, unsigned int nr_entries)
 {
-	memcpy(entries, stack->entries, nr_entries * sizeof(*entries));
+	for (unsigned int i = 0; i < nr_entries; i++)
+		entries[i] = depot_stack_entry(stack, i);
 	/* stackdepot.c is not instrumented; tell KMSAN the copy is initialized. */
 	kmsan_unpoison_memory(entries, nr_entries * sizeof(*entries));
 }
@@ -833,9 +907,15 @@ EXPORT_SYMBOL_GPL(stack_depot_put);
 void stack_depot_print(depot_stack_handle_t handle)
 {
 	struct stack_record *stack = depot_print_fetch(handle);
+	unsigned long frame;
 
-	if (stack)
-		stack_trace_print(stack->entries, stack->size, 0);
+	if (!stack)
+		return;
+	for (unsigned int i = 0; i < stack->size; i++) {
+		frame = depot_stack_entry(stack, i);
+		kmsan_unpoison_memory(&frame, sizeof(frame));
+		stack_trace_print(&frame, 1, 0);
+	}
 }
 EXPORT_SYMBOL_GPL(stack_depot_print);
 
@@ -843,9 +923,23 @@ int stack_depot_snprint(depot_stack_handle_t handle, char *buf, size_t size,
 		       int spaces)
 {
 	struct stack_record *stack = depot_print_fetch(handle);
+	unsigned int generated, total = 0;
+	unsigned long frame;
 
-	return stack ? stack_trace_snprint(buf, size, stack->entries,
-					   stack->size, spaces) : 0;
+	if (!stack)
+		return 0;
+	for (unsigned int i = 0; i < stack->size && size; i++) {
+		frame = depot_stack_entry(stack, i);
+		kmsan_unpoison_memory(&frame, sizeof(frame));
+		generated = stack_trace_snprint(buf, size, &frame, 1, spaces);
+		total += generated;
+		/* Stop once @buf is full, as stack_trace_snprint() does. */
+		if (generated >= size)
+			break;
+		buf += generated;
+		size -= generated;
+	}
+	return total;
 }
 EXPORT_SYMBOL_GPL(stack_depot_snprint);
 
diff --git a/lib/tests/stackdepot_kunit.c b/lib/tests/stackdepot_kunit.c
index 70e787e64b3c..23f55cc42717 100644
--- a/lib/tests/stackdepot_kunit.c
+++ b/lib/tests/stackdepot_kunit.c
@@ -3,11 +3,14 @@
 #include <kunit/test.h>
 #include <linux/array_size.h>
 #include <linux/gfp.h>
+#include <linux/limits.h>
 #include <linux/minmax.h>
 #include <linux/stacktrace.h>
 #include <linux/stackdepot.h>
 #include <linux/string.h>
 
+#include <asm/sections.h>
+
 static void stackdepot_fetch_into_roundtrip(struct kunit *test)
 {
 	unsigned long entries[] = {
@@ -59,6 +62,124 @@ static void stackdepot_fetch_into_rejects_missing_stack(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, nr_entries, 0U);
 }
 
+#ifdef CONFIG_64BIT
+#define STACKDEPOT_TEST_COMPRESSED
+
+/* Return a distinct compressible frame for each @i. */
+static unsigned long stackdepot_compressible_frame(unsigned int i)
+{
+	return (unsigned long)_stext + 0x1000UL * (i + 1);
+}
+
+/* Return a frame that cannot be compressed but has the same 32-bit payload. */
+static unsigned long stackdepot_raw_frame(unsigned int i)
+{
+	return stackdepot_compressible_frame(i) + BIT_ULL(32);
+}
+
+/* Report whether a stack with a frame at _stext + @offset is compressed. */
+static bool stackdepot_offset_compressed(struct kunit *test, long offset)
+{
+	unsigned long entries[2] = {
+		(unsigned long)_stext + offset,
+		stackdepot_compressible_frame(0x400),
+	};
+	unsigned long fetched[2];
+	depot_stack_handle_t handle;
+	struct stack_record *record;
+
+	handle = stack_depot_save(entries, ARRAY_SIZE(entries), GFP_KERNEL);
+	KUNIT_ASSERT_NE(test, handle, (depot_stack_handle_t)0);
+	KUNIT_EXPECT_EQ(test, stack_depot_fetch_into(handle, fetched,
+						     ARRAY_SIZE(fetched)),
+			(unsigned int)ARRAY_SIZE(entries));
+	KUNIT_EXPECT_MEMEQ(test, fetched, entries, sizeof(entries));
+	record = __stack_depot_get_stack_record(handle);
+	KUNIT_ASSERT_NOT_NULL(test, record);
+	return record->flags & STACK_RECORD_COMPRESSED;
+}
+
+/* Frames within +/-2 GiB of _stext are compressed; others are not. */
+static void stackdepot_compression_range(struct kunit *test)
+{
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+
+	KUNIT_EXPECT_TRUE(test, stackdepot_offset_compressed(test, 0x123456));
+	KUNIT_EXPECT_TRUE(test, stackdepot_offset_compressed(test, S32_MIN));
+	KUNIT_EXPECT_TRUE(test, stackdepot_offset_compressed(test, S32_MAX));
+	KUNIT_EXPECT_FALSE(test, stackdepot_offset_compressed(test, (long)S32_MIN - 1));
+	KUNIT_EXPECT_FALSE(test, stackdepot_offset_compressed(test, (long)S32_MAX + 1));
+}
+
+static void stackdepot_compressed_frames(struct kunit *test)
+{
+	unsigned long compressible[3], mixed[3], fetched[3];
+	depot_stack_handle_t compressed_handle, mixed_handle;
+	struct stack_record *record;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(compressible); i++)
+		compressible[i] = stackdepot_compressible_frame(0x100 + i);
+	memcpy(mixed, compressible, sizeof(mixed));
+	mixed[1] = stackdepot_raw_frame(0x101);
+
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+
+	compressed_handle = stack_depot_save(compressible,
+					     ARRAY_SIZE(compressible), GFP_KERNEL);
+	KUNIT_ASSERT_NE(test, compressed_handle, (depot_stack_handle_t)0);
+	mixed_handle = stack_depot_save(mixed, ARRAY_SIZE(mixed), GFP_KERNEL);
+	KUNIT_ASSERT_NE(test, mixed_handle, (depot_stack_handle_t)0);
+	/* Equal payloads must not make different stacks compare equal. */
+	KUNIT_EXPECT_NE(test, compressed_handle, mixed_handle);
+	KUNIT_EXPECT_EQ(test, stack_depot_save(compressible, ARRAY_SIZE(compressible),
+					       GFP_KERNEL), compressed_handle);
+
+	record = __stack_depot_get_stack_record(compressed_handle);
+	KUNIT_ASSERT_NOT_NULL(test, record);
+	KUNIT_EXPECT_TRUE(test, record->flags & STACK_RECORD_COMPRESSED);
+	record = __stack_depot_get_stack_record(mixed_handle);
+	KUNIT_ASSERT_NOT_NULL(test, record);
+	KUNIT_EXPECT_FALSE(test, record->flags & STACK_RECORD_COMPRESSED);
+
+	KUNIT_EXPECT_EQ(test, stack_depot_fetch_into(compressed_handle, fetched,
+						     ARRAY_SIZE(fetched)),
+			(unsigned int)ARRAY_SIZE(compressible));
+	KUNIT_EXPECT_MEMEQ(test, fetched, compressible, sizeof(compressible));
+	KUNIT_EXPECT_EQ(test, stack_depot_fetch_into(mixed_handle, fetched,
+						     ARRAY_SIZE(fetched)),
+			(unsigned int)ARRAY_SIZE(mixed));
+	KUNIT_EXPECT_MEMEQ(test, fetched, mixed, sizeof(mixed));
+}
+
+/* Evictable records are max-size, so their frames are not compressed. */
+static void stackdepot_get_record_not_compressed(struct kunit *test)
+{
+	unsigned long entries[3], fetched[3];
+	depot_stack_handle_t handle;
+	struct stack_record *record;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(entries); i++)
+		entries[i] = stackdepot_compressible_frame(0x200 + i);
+
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+
+	handle = stack_depot_save_flags(entries, ARRAY_SIZE(entries), GFP_KERNEL,
+					STACK_DEPOT_FLAG_CAN_ALLOC |
+					STACK_DEPOT_FLAG_GET);
+	KUNIT_ASSERT_NE(test, handle, (depot_stack_handle_t)0);
+	record = __stack_depot_get_stack_record(handle);
+	KUNIT_ASSERT_NOT_NULL(test, record);
+	KUNIT_EXPECT_FALSE(test, record->flags & STACK_RECORD_COMPRESSED);
+	KUNIT_EXPECT_EQ(test, stack_depot_fetch_into(handle, fetched,
+						     ARRAY_SIZE(fetched)),
+			(unsigned int)ARRAY_SIZE(entries));
+	KUNIT_EXPECT_MEMEQ(test, fetched, entries, sizeof(entries));
+	stack_depot_put(handle);
+}
+#endif
+
 /* stack_depot_snprint() must match stack_trace_snprint(), with truncation. */
 static void stackdepot_snprint_matches_stack_trace(struct kunit *test)
 {
@@ -69,8 +190,13 @@ static void stackdepot_snprint_matches_stack_trace(struct kunit *test)
 	char *got, *want;
 	unsigned int i;
 
-	for (i = 0; i < nr; i++)
+	for (i = 0; i < nr; i++) {
+#ifdef STACKDEPOT_TEST_COMPRESSED
+		entries[i] = stackdepot_compressible_frame(0x300 + i);
+#else
 		entries[i] = 0x301000UL + 0x1000UL * i;
+#endif
+	}
 	got = kunit_kzalloc(test, size, GFP_KERNEL);
 	want = kunit_kzalloc(test, size, GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, got);
@@ -96,6 +222,11 @@ static struct kunit_case stackdepot_test_cases[] = {
 	KUNIT_CASE(stackdepot_fetch_into_roundtrip),
 	KUNIT_CASE(stackdepot_fetch_into_rejects_missing_stack),
 	KUNIT_CASE(stackdepot_snprint_matches_stack_trace),
+#ifdef STACKDEPOT_TEST_COMPRESSED
+	KUNIT_CASE(stackdepot_compression_range),
+	KUNIT_CASE(stackdepot_compressed_frames),
+	KUNIT_CASE(stackdepot_get_record_not_compressed),
+#endif
 	{}
 };
 
-- 
2.43.0


