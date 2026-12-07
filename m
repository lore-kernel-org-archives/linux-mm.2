Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2C4E606A683
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GT6x/d+l
Received: by kanga.kvack.org (Postfix)
	id 3925D6B05BA; Mon,  7 Dec 2026 08:38:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 369F26B05BB; Mon,  7 Dec 2026 08:38:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 280F26B05BC; Mon,  7 Dec 2026 08:38:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CB30B6B05BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:38:18 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AB952A86CE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:17 +0000 (UTC)
X-FDA: 85517291034.29.DEE9897
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf25.hostedemail.com (Postfix) with ESMTP id BCCC4A000A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:15 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b="GT6x/d+l";
	spf=none (imf25.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.44) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796650695;
	b=jCWOQ8RrDt8ylX7hbrRGpTzFylvSNYPwT22yM08c1fDtEaAzSS7qjW4Vbr90id5Ymmt0Of
	cIAbW26im23OYX0+7srVKEtOfu0fiHMlSNwHTGTjwdyLY4VetCpgpbcMC2f2O1sefUEA1e
	+HVo50jqBebMMCPUb0qQKYJyUt0UxJk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796650695;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hDI/1SGvxVF+1pl+pSrMZLlX/4iV4zdCzwTWTGUSXhQ=;
	b=og6Qf7fX3Hl5QlTGdRuXkASOGDcs9PzxysAS2Yk9v87Pb7XCuAvtla9fWnhLrSrmaM1xkc
	cMMdBWdDVdyZqxivrPdK3cFKqeP2bnS9pE4k5YGKkn/16K9aeNS+BcjrfGA8kVc9CAmJJ4
	90SHddJUzXONZgJ0S0ECd52w05NLmSI=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b="GT6x/d+l";
	spf=none (imf25.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.44) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so2833478f8f.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 05:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650694; x=1797255494; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hDI/1SGvxVF+1pl+pSrMZLlX/4iV4zdCzwTWTGUSXhQ=;
        b=GT6x/d+l4zz1ZrlaaaZ6ma6t3oumR4VEBaT1jK2IsY7PfBdStd2AJP1XQnOJIm6xlx
         Vgut4ovQBJnc7JEPPDwI7dW7YXDK/4LRkBy+i0hVgL1fSpO+emVxvKe0mM4tQMg3ZAke
         2tIjaN6VNkt/oQm0ChlwcErKmihG4XRNe4XyU8iKF/20SUIU8Z2pwDZPxhqbc0RAL1za
         aZncTL8HuJ3mT1Erh9eRVh4rXlofKl6FeNsRUZypoS+HoZq0KpEc+Tripjiu0tJ07tg2
         QBlI40W/KU5b9HZNtLNaTj03akFAbWepHDZpj10XQQ8AIyj7Yh2OmFfAPxOmXcLB5NwK
         UBig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650694; x=1797255494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hDI/1SGvxVF+1pl+pSrMZLlX/4iV4zdCzwTWTGUSXhQ=;
        b=ff1KNoG/0bkf9Yj5hTiqrT+m/XXeUyKd0tklRlfnXzfa8t/SHisOut16Njy+k3G6s9
         MhXdU30k1/veiqYgFXuYC4Gf1Pg01S7UBIzQtW643U3t++pJLys9WfDo6v8iL6ZanAGr
         m+biwQBdvTJHU0QIit26Rm3s9Y1CS77V/AF9hBo+4lilTHZo6gjE7Y9I3F5SstAoxbw2
         +weKeN9lbL44soi18p82TZd0CH5hufrTAwtt7/wNt+NYEl+r8m0npWUtTNru0ZYlwYNe
         4TgRSSRViZyKMvSgP1Lql8LY4RoyokCwmGOnXH+agh9z6+6kQqg6uXgvHsnNgA9bzCfg
         eD1w==
X-Forwarded-Encrypted: i=1; AL+hErHHnKyiaL6qRlgB+kuxQzl8/cO+Levx61yKVsYDHKA5i4EOAAR55zevtAr1YsJ2ZW8ZPM8PlzGMsQ==@kvack.org
X-Gm-Message-State: AB4q+uE5vgW6r25BATRxn8S9+DCEVx6pyysS4L1ybrLzGOi4HtR7+9XR
	q46Mc6jBxVm5y1HKXJWJZh1JrGnaFvRuJY4XEVTdd5X5gbHcpI2inB5G4zWlgbQnGQw=
X-Gm-Gg: AZFdTZeYJ5ZB0lQgsq2RfsFYU14lmD4qjhKYBTwGwifHxXU727BzAqsvJzf7VxdMUew
	aOyxxNl/suAwKt80LDbrRRcKl6xAv2uat709GnX1FN43qzuT0cTTmz17tQSaegGOMy677F5avTp
	DUSceK840gUnb32iQpq2/J7BTJ4g4aS5VdBxCiJnZt6GD13xE0EeSXKF54h3j7fXuId4N6cwRht
	1+65XRsqd+2JymdkFwIumlf79smLGXMs9X+KW9gwJcCWcrtNcz7wulFIM8dcm23j3mPlTyCOQ0n
	OBkrxhgTf3nThXgL2YHPu+ezNyyffQsaPu4LrV+MiEfa3+/V7j5e3ofJlN9uTAR85+LVWCuzFoO
	PJdwhcSKaMADiB9yLt10vJv0iBN++fiHTbROaWPgG8TLYPyvc4uF2i3DZDJw9PvANV/9SZqpQu5
	AfQRwK2TRiqHT0pBYkeLK8a0fTRsWOYFUfuO5Tv3admOvUv6EMDFASmeMOp7vvpRRYmkQUzOijG
	pUEXsPBS3bTBZOrFxzkEloVOPpDLHrAmWy1Yg3r0Hc1bl1D2F81ZsoqpcJc3SN1ScaodYwM3uYU
	wDzRcMxJ7REA/5Uc9ODrXEvSK1JIjXao
X-Received: by 2002:a05:6000:45c7:b0:4b3:e605:163c with SMTP id ffacd0b85a97d-4d1eb030cf4mr12781364f8f.42.1796650694418;
        Mon, 07 Dec 2026 05:38:14 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:13 -0800 (PST)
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
Subject: [PATCH v5 02/10] stackdepot: add caller-owned stack trace fetching
Date: Mon,  7 Dec 2026 13:37:59 +0000
Message-ID: <20261207133807.3175503-3-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207133807.3175503-1-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: BCCC4A000A
X-Rspam-User:
X-Stat-Signature: 9taje7agf5msnnsi4mna68yo47sdm56q
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796650695-893915
X-HE-Meta: U2FsdGVkX19xp2+Kx7xmEUt9S0ZDymRRMhyHN2A5MKXUSgBjAMhskJcI1XEkMaZnr/WCU4uVkPuPCGTIBqYyarj8/8pCilk1bWbxuo1/P9tRgrva3HL0waAcGCZ+N6+QDE5pyjJCYAzxZAeasp/JjrxVZ+Uvg6XduWJHMy5O3HPPlY3XEwBeGL5ZPNUygDaMq6OxzWMc4XFD4z9gpvI67ma2wCfhZMzCiiReZNxm/UUiwNoqS2C8AlSTFU57Qb+TlI63uEyPWybHisZ27UkL/z3Uyp9u6qaRwl2iBb1BTr7xIqYCZcR/HJ//YA4Z7NEfFiCUz3gSyfg9MYMoxJztuX1qO9UWX7BbxrET7BDVhf3zJNT4vORHFn7lBQ/b6G/4XDyKcYE7XL2Z4OSlU66f2szR8zxGzrFhGVUQDpKFMHM97tZ7V3fd8ksqbaSShDwKPlx7ogL67Z+zmPdgbk0YHPvUhCvVV/uskACxl4ZlcYHPuPtvBL18t+jheYC2icUB7GF+3d93StOzp8ZMOe3a1t/2+lU0krrHzlmwThtH9rEbPFKoexot4XX7LrZEeD+fbvB/ENEJH6KayvJqO5ddJYl8UWgUrvgbSP9JHwN/emDh8YaEA20bwa1r6tJ4TuSaVh/tUVFLhLKs0ylnVk25AA47qx57eHETKNV7QD50+G2x1/nUkvoGhzGkl5fMoEHCHYIIwIVXkO65ENNHTYfGerd3MVFMV/PrkPt0CWYF4ewcEi4ZMFkdjswd7m0r+sMTt5L+qUozGlfygIz+NCpEeUkKKzCN9RbtOVm34aQvHOzN1d6a7jFJ6nKpTzICJfmrxNkkA6MEy7JMRYQ6ZLtchTPfRxuWM9xBTXqR4SpCTy02VcMNhYbr08mekrlRo++0W9qkViJ9ZNmT4IwoKKxlHgnZR6ay31oEVwsmwLY74WVmF1sm3vUPXeFa9lXaaC89Okq7mHZ+bbbKBPhMvSK
 nIA7mFIo
 tDGDXuFo4DUsV5qyg7QS/COl5glWMI8fsmogsZNI7xVQW/vhgBwt239LlYzidaobCx7DDC/xuDgxPh9rnaY8MzM95s6wKEG0Er2AfHcgnx9S3GcVvKydUOxEtZxKKXb0+gQINeq8yuLdZft1wqdbuxsbVjMlhVqfviQ4/eKjscUolN2wjgWcWYmTXtINrS0Mto3fmU4RIFhR5CrsJIqq8f2CBNtGK4miMrHO6M3vK0L7oIa9B06MRpo6wsSixdCPdtzIpRReDjsnSqbEruBrUXPq6nTM9lGV+Uvm3n/G0G/b4hHvZ33TPr3FczGrLXX3xlVnT3bFfGet/3tiRdufDfWB51cVm190m9NrUQQLWJSE1kvj0r+gJ1V9P+QKHPGpmjOJ92b7RdB19WphM2r/psTGoI+RZgJI8FExouVTrqJ2osAtoQlf+fzYApU1L4JjNlQSYORWV5pS5Mg3eD34T/kw46aNo4no5QwzDp5lUje0uCmA3nMo4FNeBmCI86/yxQyt+iTI57523VHZRH/wYw5HZXjUL/IQeJpurHJSQyU5p0qwVKQv7KIAWKj0yzrLpjwtMqGOuvt/iLQuLpv+X4MqgDjB1Sd9bpHZ7Oh1z7znTVHoUKGYPylJIR7quWPj+8WEQ2VQ7F8S4oINw0paho/ZHeg==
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
[mfleming: reworded for compressed frames, WARN on undersized buffers]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 include/linux/stackdepot.h   | 35 +++++++++++++++++
 lib/Kconfig.debug            | 16 ++++++++
 lib/stackdepot.c             | 29 ++++++++++++++
 lib/tests/Makefile           |  1 +
 lib/tests/stackdepot_kunit.c | 75 ++++++++++++++++++++++++++++++++++++
 5 files changed, 156 insertions(+)
 create mode 100644 lib/tests/stackdepot_kunit.c

diff --git a/include/linux/stackdepot.h b/include/linux/stackdepot.h
index 2cc21ffcdaf9..8c7404427057 100644
--- a/include/linux/stackdepot.h
+++ b/include/linux/stackdepot.h
@@ -199,6 +199,41 @@ struct stack_record *__stack_depot_get_stack_record(depot_stack_handle_t handle)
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
index 2d22638ec13a..861d0caf9391 100644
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
index 90c52f2e0d3f..f03151cd515f 100644
--- a/lib/stackdepot.c
+++ b/lib/stackdepot.c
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
index df0537e1b91f..bc6532d88150 100644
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
index 000000000000..c82fd5aef9a7
--- /dev/null
+++ b/lib/tests/stackdepot_kunit.c
@@ -0,0 +1,75 @@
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
+static struct kunit_case stackdepot_test_cases[] = {
+	KUNIT_CASE(stackdepot_fetch_into_roundtrip),
+	KUNIT_CASE(stackdepot_fetch_into_rejects_missing_stack),
+	{}
+};
+
+static struct kunit_suite stackdepot_test_suite = {
+	.name = "stackdepot",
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


