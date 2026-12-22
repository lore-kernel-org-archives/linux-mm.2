Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5836606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ciI1Ns9C
Received: by kanga.kvack.org (Postfix)
	id 53DA66B05B7; Tue, 22 Dec 2026 11:25:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49FEB6B05B8; Tue, 22 Dec 2026 11:25:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31ABA6B05B9; Tue, 22 Dec 2026 11:25:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 029A06B05B7
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:25:00 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 760541202F8
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:00 +0000 (UTC)
X-FDA: 85572143160.07.ED27EEF
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf20.hostedemail.com (Postfix) with ESMTP id 7F52E1C000A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:24:58 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=ciI1Ns9C;
	spf=none (imf20.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.128.46) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797956698;
	b=gfZdagbuZfFgVW5Jh57zwjOrDrn3c5bFMF/8fE+suV42s4+MNQx/FRBWSMvmDKlUVU5Bcd
	NefatwHyJjwRKXHY/aql05WwXGiSV3PgRPdCkHaxv5urx+vKDm+BF/oopGpLIWiGH6X77u
	6hfUB4lq2+gGh7lonhDR+l/zLYksAUo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797956698;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NwjhEEFN9PbwPkEZlk9hIeCuMY0q7gAjs7pPS2/4gr0=;
	b=OAd6zpE92+sl6L1KKzUhjtpV6w4LOx5Enkurnon0Vue+3dBzrukS3+qIbne0c6Dq807v+s
	kdBJIHmwwIkt57rq/sqPpvE/FL2WsQBeYonsFFh3fbeJmnYS9byXQywnL0otfRKunEOpII
	h42U82zId3Ogo3KEqa+zZMzg4+FlILI=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=ciI1Ns9C;
	spf=none (imf20.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.128.46) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd84544573so7327335e9.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956697; x=1798561497; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NwjhEEFN9PbwPkEZlk9hIeCuMY0q7gAjs7pPS2/4gr0=;
        b=ciI1Ns9CtO1kTvK7gljK5GZ5sXfuXIwemcH08jUYR9fciXwrNQl/Bh4Cwhz42tY4by
         EXMTMp+sigSd6e2P8wPVZpcOAQefBW8yAnGDTkAzZi9zyN5fEsWGHm/gmFreQ7YK15gR
         S4JlAJaRsgQBbBtA7WtsxzMqKsODjosGT8w4EIaakhk/KunxVoLrMyfaB0/UHYVznzx7
         TRFlLN4a74EZYGX3oEcPhvp6Z/mcS0zi/AxDuPvCkQ1jQxHPnakrNZX+E04VlB5VcEhh
         VOVGDGBCmDGTVtP4t+FstlFN56VoQrbJ+nVH3Zz9+jhvGuflBycNxVtIJ0Q2qJKqqCYr
         4LrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956697; x=1798561497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NwjhEEFN9PbwPkEZlk9hIeCuMY0q7gAjs7pPS2/4gr0=;
        b=iVIPUaUvY7otNd0KZabk0tqVLk0TEDArds4An0f9txSfqi5iJVjc767HnZO3+YUNNH
         FeCG+MkJ+5ZkScZ6gWLoM49SIuV49gysjkVyvGLkL/nHYMAAf2RSL4ccq6d5RhhyNM4q
         h6Ms5eQryz3I4tXTF9ntoWWylt4CR91d82GaQS5Ja4Lt6Xr8yGVhXzwHZs0Ut44E+hAq
         gs8FccFyHKnibN5TXhrhP3TNkPuRt0cmMsobeoxycOspMpOW41fQ4BQrMxqM4XfLM6EY
         gsaSPaVQ17i5XMdScn9h1yul2dhywIPNH44MY3dN6IRvR1UCZHr9bj9XxXVjWonxfey5
         ieJA==
X-Forwarded-Encrypted: i=1; AL+hErEJz4umzfTUurvnX6IMa/q6BbCqYCB8k+kvedJXeSmIhnn9Qyb3zoFH7R3R2eR/MuLe/nxzD5TY4Q==@kvack.org
X-Gm-Message-State: AB4q+uFv1A+TdVYV8G6+QKR9P6ue5/nQm8vB7no+3q1RyGmZxZy3AUhu
	Q+JlnLZEkw4dgtz32RmzlLCsQtLKiDi9B6H9pRVI9T7OL7QcNjg5GlopRXqqHgdfpnM=
X-Gm-Gg: AZFdTZfrW1Fk/cdDn+pW0e7d/lxXAGaE7SwCGNDeY6w/KHFj9U6k/6T+d8wOH3zHPhJ
	Cb4l53ymE7MxiaItXU8mLt5yjgdZ46wdXWPXQzbwe9ygbYSZ58EBqIPoYFwwXJSNoRCCgrmgN8x
	lQEnD3XCCgFmzsIn5rSHJhk7rjs10yb5sv6qkdeN+c9PIddGpqi795H9w2S/Dx6f10Ww2WQ1qns
	Al4EhYuH56in8MyG/punfDKfO8CT7+HciB7j8U64iz8PgnvYjpoccYmB9yxShkzsUkJggQQDrsl
	/d+zGWj39metYY3VA4MMoC/bbNz13+/tFrUOLom8eOADNo9RqgPHBlEGPQFCZZKmtyE/9Kqq+cv
	Jd82+bkyP6uSR8kC4DLs9zYnAL3gQddiUApd/T9JOkJdAZhxePEi8fBaZ+p9E8+Mh64tZ8nhfES
	7SzmHR7JGHmQKeVmfR0wFTO8+hUJSOUbRNWedh+Ww9ecDU0ofAA1/FdTiUnIGaSx7uIJ+oXWcEJ
	Y6PxzO4QSF8NNREBwpfzvLdrvc913Rl92ZcZ7GoYennDu29XuH57mpLgqDEedzvX7q9t2rXFpA+
	QpJ/Ws9zGoT4G2qadZj3+F2w0Ka6N5SYGQUnJHsXnBytFEq9gUJZt5O1qQ35xVpr2/Ws2j+VlXu
	Ocw==
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bdcf80af8bmr52517935e9.0.1797956697018;
        Tue, 22 Dec 2026 08:24:57 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.24.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:24:56 -0800 (PST)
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
Subject: [PATCH v6 02/10] stackdepot: add caller-owned stack trace fetching
Date: Tue, 22 Dec 2026 16:24:43 +0000
Message-ID: <20261222162451.986282-3-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222162451.986282-1-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: og1qk3bgj6kmzygo8gywu7utroa5o5e8
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7F52E1C000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1797956698-178666
X-HE-Meta: U2FsdGVkX18KSRlA2Koyg5tODsEhzLdpR/wlvkKhYG5tUnMA6hOdD8RG2oyy+iItjmq8oCbLSAytXWuQDmaxGCo33O8DS5/36vlaVAUfveYEyu5vR88m2vGLGhlTQgC0wNOjxlruNP3m4CPo4Gue/lbfKH1aalXcm3WtEDQL3eUYueVW4PUSTEXNhuDoBAbLwJT8AqMDrxHP+0mIE2XjeiP2lnrdO20uIkMDk/TRvrXv7p9qIqy/54fX6m67TjJnbs/AmK9pb+8RN53WZrkXDfi3ldukjNyFVe2gL6/2//vxl6kI8niQ95SHT0i5285C8yq3Q2kkPGW6vqvdFptQ11nq1c44bH9+XvHlOhIqWqKvyVir4R6IQL6Su26jymRlYCH4HZhhDFCRwBFFD6Vmr7x16VCfvCzk3PIadqckEDiR1u/40V0dAHIG/5VB1EB0c3b5awcNYun5GHAC1greTTFLzDuI0crvRVtySJJpiPDvuFCDcOFam4SKnDYVVfh0xl92JNlwf4s9kPn53ANGBcCAjD7jhdGDAGCV+hTKTtd+JBajYrWt5d4468GT34PoddP1QkVpRY8hE/B+/m6u0DCyJLMpBzjz/uU17lLgWiWu4uulSDzUPeFKYa8fbstutyIuesC2s02IPKuOw8FC5fgZZA/gknqhCPHLzocC3VKolXYxrinFcz4FE9JjaIpbyuetfe8HEwzSDmGP+9FHgE7KcRMSYoULNZPoFJqz59tTD5yhIFX4rJjY1aAlfd4VVvyFJdrNIAsRgjghTVk6GFHYlGrcJUvgkRW4YMWsQZCF8+Q8h0n1nUr6B4XiljP4uMWcSz4D1l3mfhH6ZgWmwakcbs4/P+0r8CtyXhfVMWKnzFwSYKtwqpIIiO54OU2ceqmWVTpJNYP764oyN2I9zXsjdNurApEHaZsndmAe9jGfTrOkaJZCJ3BnCanZC2cF7H9fHDovm3L02WQcWWO
 ZwNSaZPw
 MbIO1dc+wfd+zNpoQlre/PhnNkhvcmW9q3BDiXYtHzb+Pp42t0qW3Q5xFvuFB4ocxXtw2ItplmdLjxSkwfy0ZgpQ8qhyRCw44EaAnYYYcIVIEVMKaQw/eUt8wZHhw8ui83kt/7Q1T3+t108E9HjXIlOjxzN1EMC6iVRe+7S7FRoxO5LLZAgZgrpH3Bgd2pCAj4jsxoFcQVbCqA4U5WHs64KFECnaP20rb1E0nY2v1axLToFsIboTP/oOAWZyyFkxOMYEj/3vN8BUy3CqeRbwUz2A4U0lhTu1q6dw99pffv93cvupBfWOQ7iNaEWfPdLJI/rj1Zwe9vHmYQX1Fg9mB7Gxi2h3ARXvK5ZqebO8NWarjNE21shJ/ijEoJergJ/0pEmmPebZTLz3WfSkoYRLL4g2PEjLMjBe8GKGo0An486Y2qMG/xzd4wSDjW/Axc/yr3RbnzkcstQfroEg6sffS9uHX7rcYRR2MtimMQz49mTGq3TdiWSdZTcO72uR/IV2shUqdP4lR7HDhP0LKQpzogiTsoolz1M3BwqIFhnsKTqxHcVPX7TS6mEcbNpiGph8ts74awjD434sm/E6A0WoJ422OvPyEPJjOrY0hY22XdS2CLy7ToCW9NT2PhZoBDnhCE5+z7vkHwPr+KRDuLeDK9pl9fI7/h2sli5t2+QY5ahgxWM8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Caleb Kan <ckan@cloudflare.com>

stack_depot_fetch() returns a pointer to contiguous storage owned by stack
depot. That cannot work once a later patch stores compressed frames, so
callers need an interface that copies the trace.

Add stack_depot_fetch_into() to copy a complete trace into caller-owned
storage. Leave the destination unchanged when it is too small, keep a zero
handle as a no-op, and document that callers must keep the handle valid
while copying it. Warn and return 0 if a caller passes a NULL buffer, zero
capacity or a buffer that is too small for a valid handle.

Unpoison the copied entries before returning them because
lib/stackdepot.c is not instrumented by KMSAN. Add built-in KUnit tests for
exact and oversized destinations and zero handles.
Later patches add tests for stack depot internals.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames, WARN on undersized buffers,
 expose stack_depot_disabled for the tests]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
---
 include/linux/stackdepot.h   | 38 ++++++++++++++++
 lib/Kconfig.debug            | 16 +++++++
 lib/stackdepot.c             | 31 ++++++++++++-
 lib/tests/Makefile           |  1 +
 lib/tests/stackdepot_kunit.c | 85 ++++++++++++++++++++++++++++++++++++
 5 files changed, 170 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/stackdepot_kunit.c

diff --git a/include/linux/stackdepot.h b/include/linux/stackdepot.h
index 2cc21ffcdaf9e..223d8fb7570a7 100644
--- a/include/linux/stackdepot.h
+++ b/include/linux/stackdepot.h
@@ -110,6 +110,9 @@ typedef u32 depot_flags_t;
  * initializes stack depot via one of the ways listed above.
  */
 #ifdef CONFIG_STACKDEPOT
+/* Set by stack_depot_disable=on, or if stack depot failed to initialize. */
+extern bool stack_depot_disabled;
+
 int stack_depot_init(void);
 
 void __init stack_depot_request_early_init(void);
@@ -199,6 +202,41 @@ struct stack_record *__stack_depot_get_stack_record(depot_stack_handle_t handle)
 unsigned int stack_depot_fetch(depot_stack_handle_t handle,
 			       unsigned long **entries);
 
+/**
+ * stack_depot_fetch_into - Fetch a stack trace into caller-owned storage
+ *
+ * @handle:	Stack depot handle
+ * @entries:	Caller-owned buffer to copy the stack trace into
+ * @max_entries:	Number of frames that fit in @entries
+ *
+ * Copies the stored frames into caller-owned @entries. If fewer frames are
+ * stored than @max_entries, only the stored frames are written and their count
+ * is returned. If more frames are stored than @max_entries, the copy is skipped
+ * entirely and 0 is returned.
+ *
+ * Passing a NULL @entries buffer, zero @max_entries, or @max_entries smaller
+ * than the number of stored frames for a valid @handle is invalid. Callers must
+ * provide storage for @max_entries frames and size @entries to at least the
+ * save-side stack depth cap (for example, %CONFIG_STACKDEPOT_MAX_FRAMES or the
+ * local stack_trace_save() limit).
+ *
+ * A non-zero invalid @handle, including a post-put handle, may WARN. Its return
+ * value and copied contents are undefined because the record may have been
+ * reused for another stack.
+ *
+ * Callers must ensure @handle remains valid for the duration of this call.
+ * Persistent handles saved without %STACK_DEPOT_FLAG_GET require no extra
+ * reference; handles saved with %STACK_DEPOT_FLAG_GET require a held reference.
+ * Callers must not call stack_depot_put() on persistent handles.
+ * Racing this helper with stack_depot_put() on the same handle is invalid.
+ *
+ * Return: Number of frames copied, 0 if @handle is 0, stack depot is disabled,
+ * or @max_entries is less than the number of stored frames.
+ */
+unsigned int stack_depot_fetch_into(depot_stack_handle_t handle,
+				    unsigned long *entries,
+				    unsigned int max_entries);
+
 /**
  * stack_depot_print - Print a stack trace from stack depot
  *
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a6..861d0caf93913 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2818,6 +2818,22 @@ config RESOURCE_KUNIT_TEST
 
 	  If unsure, say N.
 
+config STACKDEPOT_KUNIT_TEST
+	bool "KUnit test for stack depot" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y && STACKDEPOT
+	depends on STACKDEPOT_MAX_FRAMES >= 3
+	default KUNIT_ALL_TESTS
+	help
+	  Enable this option to test stack depot API behavior at boot.
+	  This test is built in, so KUNIT must also be built in.
+
+	  KUnit tests run during boot and output the results to the debug log
+	  in TAP format (https://testanything.org/). Only useful for kernel
+	  developers running the KUnit test harness, and not intended for
+	  inclusion into a production build.
+
+	  If unsure, say N.
+
 config SYSCTL_KUNIT_TEST
 	tristate "KUnit test for sysctl" if !KUNIT_ALL_TESTS
 	depends on KUNIT
diff --git a/lib/stackdepot.c b/lib/stackdepot.c
index 90c52f2e0d3f4..b026494d9b097 100644
--- a/lib/stackdepot.c
+++ b/lib/stackdepot.c
@@ -42,7 +42,7 @@
 static unsigned int stack_max_pools __read_mostly =
 	MIN((1LL << DEPOT_POOL_INDEX_BITS) - 1, 8192);
 
-static bool stack_depot_disabled;
+bool stack_depot_disabled;
 static bool __stack_depot_early_init_requested __initdata = IS_ENABLED(CONFIG_STACKDEPOT_ALWAYS_INIT);
 static bool __stack_depot_early_init_passed __initdata;
 
@@ -785,6 +785,35 @@ unsigned int stack_depot_fetch(depot_stack_handle_t handle,
 }
 EXPORT_SYMBOL_GPL(stack_depot_fetch);
 
+unsigned int stack_depot_fetch_into(depot_stack_handle_t handle,
+				    unsigned long *entries,
+				    unsigned int max_entries)
+{
+	struct stack_record *stack;
+	unsigned int nr_entries;
+
+	if (!handle)
+		return 0;
+	if (stack_depot_disabled)
+		return 0;
+	if (WARN_ON_ONCE(!entries || !max_entries))
+		return 0;
+
+	stack = depot_fetch_stack(handle);
+	if (!stack)
+		return 0;
+	nr_entries = stack->size;
+	if (WARN_ON_ONCE(!nr_entries))
+		return 0;
+	if (WARN_ON_ONCE(nr_entries > max_entries))
+		return 0;
+
+	memcpy(entries, stack->entries, nr_entries * sizeof(*entries));
+	kmsan_unpoison_memory(entries, nr_entries * sizeof(*entries));
+	return nr_entries;
+}
+EXPORT_SYMBOL_GPL(stack_depot_fetch_into);
+
 void stack_depot_put(depot_stack_handle_t handle)
 {
 	struct stack_record *stack;
diff --git a/lib/tests/Makefile b/lib/tests/Makefile
index df0537e1b91fa..bc6532d881505 100644
--- a/lib/tests/Makefile
+++ b/lib/tests/Makefile
@@ -49,6 +49,7 @@ obj-$(CONFIG_RANDSTRUCT_KUNIT_TEST) += randstruct_kunit.o
 obj-$(CONFIG_SCANF_KUNIT_TEST) += scanf_kunit.o
 obj-$(CONFIG_SEQ_BUF_KUNIT_TEST) += seq_buf_kunit.o
 obj-$(CONFIG_SLUB_KUNIT_TEST) += slub_kunit.o
+obj-$(CONFIG_STACKDEPOT_KUNIT_TEST) += stackdepot_kunit.o
 obj-$(CONFIG_TEST_SORT) += test_sort.o
 CFLAGS_stackinit_kunit.o += $(call cc-disable-warning, switch-unreachable)
 obj-$(CONFIG_STACKINIT_KUNIT_TEST) += stackinit_kunit.o
diff --git a/lib/tests/stackdepot_kunit.c b/lib/tests/stackdepot_kunit.c
new file mode 100644
index 0000000000000..686d95b8626b0
--- /dev/null
+++ b/lib/tests/stackdepot_kunit.c
@@ -0,0 +1,85 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <kunit/test.h>
+#include <linux/array_size.h>
+#include <linux/gfp.h>
+#include <linux/stackdepot.h>
+#include <linux/string.h>
+
+static void stackdepot_fetch_into_roundtrip(struct kunit *test)
+{
+	unsigned long entries[] = {
+		0x101000UL,
+		0x102000UL,
+		0x103000UL,
+	};
+	unsigned long exact[ARRAY_SIZE(entries)] = {};
+	unsigned long fetched[ARRAY_SIZE(entries) + 1] = {
+		[ARRAY_SIZE(entries)] = 0xa5a5a5a5UL,
+	};
+	unsigned long expected_tail = fetched[ARRAY_SIZE(entries)];
+	depot_stack_handle_t handle;
+	unsigned int nr_entries;
+
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+
+	handle = stack_depot_save(entries, ARRAY_SIZE(entries), GFP_KERNEL);
+	KUNIT_ASSERT_NE(test, handle, (depot_stack_handle_t)0);
+
+	nr_entries = stack_depot_fetch_into(handle, exact, ARRAY_SIZE(exact));
+	KUNIT_EXPECT_EQ(test, nr_entries, (unsigned int)ARRAY_SIZE(entries));
+	KUNIT_EXPECT_MEMEQ(test, exact, entries, sizeof(entries));
+
+	nr_entries = stack_depot_fetch_into(handle, fetched, ARRAY_SIZE(fetched));
+	KUNIT_EXPECT_EQ(test, nr_entries, (unsigned int)ARRAY_SIZE(entries));
+	KUNIT_EXPECT_MEMEQ(test, fetched, entries, sizeof(entries));
+	KUNIT_EXPECT_EQ(test, fetched[ARRAY_SIZE(entries)], expected_tail);
+}
+
+static void stackdepot_fetch_into_rejects_missing_stack(struct kunit *test)
+{
+	unsigned long fetched[] = {
+		0xa1a1a1a1UL,
+		0xb2b2b2b2UL,
+		0xc3c3c3c3UL,
+	};
+	unsigned long expected[ARRAY_SIZE(fetched)];
+	unsigned int nr_entries;
+
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+	memcpy(expected, fetched, sizeof(expected));
+
+	nr_entries = stack_depot_fetch_into(0, fetched, ARRAY_SIZE(fetched));
+	KUNIT_EXPECT_EQ(test, nr_entries, 0U);
+	KUNIT_EXPECT_MEMEQ(test, fetched, expected, sizeof(expected));
+
+	nr_entries = stack_depot_fetch_into(0, NULL, 0);
+	KUNIT_EXPECT_EQ(test, nr_entries, 0U);
+}
+
+/* Skip the tests if stack depot is disabled, e.g. stack_depot_disable=on. */
+static int stackdepot_test_init(struct kunit *test)
+{
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+	if (stack_depot_disabled)
+		kunit_skip(test, "stack depot is disabled");
+	return 0;
+}
+
+static struct kunit_case stackdepot_test_cases[] = {
+	KUNIT_CASE(stackdepot_fetch_into_roundtrip),
+	KUNIT_CASE(stackdepot_fetch_into_rejects_missing_stack),
+	{}
+};
+
+static struct kunit_suite stackdepot_test_suite = {
+	.name = "stackdepot",
+	.init = stackdepot_test_init,
+	.test_cases = stackdepot_test_cases,
+};
+
+kunit_test_suite(stackdepot_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for stack depot");
+MODULE_AUTHOR("Caleb Kan <ckan@cloudflare.com>");
+MODULE_LICENSE("GPL");
-- 
2.43.0


