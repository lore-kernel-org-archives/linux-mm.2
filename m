Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FF35606A33A
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=q2ZdlYwK
Received: by kanga.kvack.org (Postfix)
	id 2CFF96B05C0; Mon,  7 Dec 2026 08:38:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A7A56B05C1; Mon,  7 Dec 2026 08:38:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 16FBD6B05C2; Mon,  7 Dec 2026 08:38:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E91D06B05C0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:38:28 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 863561A08E1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:28 +0000 (UTC)
X-FDA: 85517291496.02.DF2202D
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	by imf05.hostedemail.com (Postfix) with ESMTP id AF105100008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:26 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=q2ZdlYwK;
	dmarc=none;
	spf=none (imf05.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.218.54) smtp.mailfrom=matt@readmodwrite.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796650706;
	b=E3Ht3aLV1SSxEvwxudWVhBoRB2slmnPAd9cADnkALdPbPU0in5DoeRt7B60qMcb49dhsKW
	exyz1Xw3QsZA+AttGTfK4bCM1me15jOdynKw6usRgYjQjByX1GcJIgkBmhx9c2gz4+dtcR
	3g/u/kkEPLjwOfvY/0qFAWZ7dTFDOKg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796650706;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MLaPVfmkKOUXWY0tT0/OTsQFU+zm40iV//pPBc5YcWI=;
	b=2mi+SeRuTBvNG67sRKfKByfmZCGs7+gn3VoqKRp+bqX4pFNqWDvPffTBoq3HDEErpqJKV+
	NIgffhXJ5liwb/3fuKUtu70m3WQ1c++1DBltAQRaM1r4i1kN3DXRT2/ROH4N37n9eIwYF+
	gDQSFtsaTfy+NdEOfcWaZKFtOoNgDPU=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=q2ZdlYwK;
	dmarc=none;
	spf=none (imf05.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.218.54) smtp.mailfrom=matt@readmodwrite.com
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c521de65d01so522913666b.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 05:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650705; x=1797255505; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MLaPVfmkKOUXWY0tT0/OTsQFU+zm40iV//pPBc5YcWI=;
        b=q2ZdlYwK9Ou8Wq3BJaSjbGl2D1jrNN94DK3zgBaLzkDdlzGM3KK8WnSPSlBaS6TJaH
         tTpcSLWUqxSS4764wOZPcVxOiGGf9n8wFqCsrdNM39F8VWKqKupTgN6msWOpXG05ytu6
         t02t3incwyJ0NqjSvvc7A9GVCUbLm8odA/M7RcBhTeFWQgQyeqeiDRDkERrU2tIdoR7o
         Eh65BM/BkOJ0S/YX28nj26AzLDzGt9bZ1mF5+G3dtoSqWnYnLFvyv9Hbxgrk5wQ6jR6z
         HHb4GAjParH1i+06VYThqGm3Yonqls35DAxBvpzdX/lE3tIuCmTdnuH9IQvzMA1no8g7
         vslQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650705; x=1797255505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MLaPVfmkKOUXWY0tT0/OTsQFU+zm40iV//pPBc5YcWI=;
        b=Q8UNVi9erof/fibEryhChxYP7vBe1emWC1ugpRSp/ZTPwdN+eLgVDn9UxTfOkd8JUh
         T1BRGc7sFAp2QqCPYGc/sXoMFjAjdVbh1rMoihBZOcbfxwFcy+vH6W/hbyAgvOf/MDg/
         gGfxsfS3sW7ihP/f8+pXLZpb6S95y/ITfBp+tp4wJsml+wKw9pEbdedn9Meh/MVKCU76
         jWRByrSuRFm5MEvbgqBtQ/z9/N5rm3Xs+oSeVQKGbNCYAqCvhd1ssME9Z3N5KnQE1FKU
         90kIhQvXFsBmXQE3AJjjTdc6UfJEQW1K3ju9sOZ2VM0VsnC8DRUE6e3um9T46IGvDs4Q
         0VGQ==
X-Forwarded-Encrypted: i=1; AL+hErHcV3J54RMDfyzVUJJnY49q+zoY9hT56zHzgdnqzPUQMyFpWF+nsGsM+T389OkrBumJbeg18YcNLA==@kvack.org
X-Gm-Message-State: APuU4Z8uXbbKviYaxPbLF1BogIIMg0Hp8H/AjeIbxGH7ctSGXt4hw9rF
	w08/E2Nfr6D/vM+q3PC0lNyMRQcD4te6QGcqgBblQIOyBUUG45762Ln7GjRX4RktCEE=
X-Gm-Gg: AZFdTZfb+xJHcRRd2veAlGFI5oW92t0qgRMUkaeDYukik2sTE8j2QeTiapPHeR0Suj0
	fNTb5fjZ070JtSyvRBYftspELVXypIekOtTZWVK4sRhRyXwcQiGU545Nr+ZKsTNveW44INJFbSf
	xz/4hgtdPiSzgeCVu/ylrmh3+xwsY5AuABCXIK9ttr49YxNlexcRVNyYUMelpSbwgZ8dblkpARn
	gESuNnn2rTJWYsyCjP/mNDA0GtkEi41g0WPLpB8lUXnZL6vh/f2NVy2fBYNlenZxWilLUwqzqH2
	w35QsSnjEYfNWnmIHoHI3mJslUnjVRdLXTTYvW7isGtneR76GOladGww/m+R/cEzDJxJI2/OecA
	WBLVf3z+S/xSaEcYJncsQVNGGKPK8xnnz8CuSCc6ecQYvJjdwVHuRTDE/pev+shKojmrhuOrqAe
	5G2qEj3z0KSpmDPA4M1JqqYmGXSbkHXe96I/mUPft/xTE4ATvJyTHpC5qA/7zNY2E+3RG3wHzP0
	039ozk0A7v/asvApXHYPOAq4hr7XDnvGKpI03EPq3/zcLWPyNw0grZ6pKk8+dkiRt1qzQiU2VQ+
	JNcNpLpfJ2EvqMwGzNUJbWYQZtJlNeY=
X-Received: by 2002:a17:907:d78b:b0:c46:ca2b:84bd with SMTP id a640c23a62f3a-c5262540823mr646497966b.30.1796650705359;
        Mon, 07 Dec 2026 05:38:25 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:24 -0800 (PST)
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
Subject: [PATCH v5 08/10] stackdepot: Remove stack_depot_fetch()
Date: Mon,  7 Dec 2026 13:38:05 +0000
Message-ID: <20261207133807.3175503-9-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207133807.3175503-1-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: kqr17jwzgzt96z79mscws4pd56ehqbyx
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: AF105100008
X-Rspamd-Server: rspam07
X-HE-Tag: 1796650706-614223
X-HE-Meta: U2FsdGVkX192lDqZ5jtR6ZzG1YnehjD8/4fGNO7acBoLdTGXTmLr45c2csL50F512cfUSE+EmzGjLJ2Brxd0Vdrlavvt7RkvvUmE756QKuf6/Wr91+/yRgHos2NdjMvHCKyfQzMDAvL0c73A4wAZnA9w3O2zTCFDFeEUqZIOYRSZhzlaFrqMFOWfz1wNrUozgHdN3CArwv9BRWrD9N0XOwYvs6kJ5z1obK5Nk3Zct527RFOurE18FkFzjJ5PXX8btyih49XK8/KswIAzT6liyX9L7jimV8fpVEI5bdvDwiyYbHs0O0bouVamP0AdTsAT/wnDp46mwFZHAIBAI4V+3IsmTCyHWVKiXg5vw2o3l4qE64Zc6j72aGwhkPHJIw+7wE7wb7weeHBEPw6UoMw2SzaMoog5xAZlED2Tcv45HEyr4qqwurWtpFEig7GIjiIKJzkp0jDW+3mNGgJSglJLnVS3CcC2HnNNvuU96LA14mxtIpQai+nuYyhqa+g/lqKaE5UvauRjrTm36hnWuGOL4b3n8U1i4W96TcxJ8bkImOpNQdIgr8bwPlXRFXuBGHL0zEhBtO0tTZhhwDvIRb1vpIp8LptW5ELzDwPoYBVIIi0cpf92guipSbD9I+bsKsLiKWrQLBWYIyIW1MeWJizQ4pR13TkWOi6dF8YPKAjG4RyMAnhD4sflV4HrT7xM+V6ojg0b+/veQlS1rkWGDL6bZIVXPSh0lN40RBkpeqsoE8yGAiyRVI3Q/2l5oovs4VvqE2jKu2IGlont8JTKNcUi3XZxSfBs73dg6KLQyB95o9MevfjzSoBAiRtDOnZq1PIx1yf+vvHlrRb3MIK8iufUKYDoDnRanom1yBIqmF+8heh73SCKnH9F/w/fFHSh729pX4B3lSgB1bn8Nv4goCqtS5Otlkgk2cJJltuDNf1nGx1Cc57hXW/RnF0AYY3lIWDtBgmDZkIjNodl9CSsVj8
 JEgnOVB+
 AsTDLUDit60vk3lG75RJX6jeZNciqT4YgAAsIEpNkEpSlOCUQ17la4Cf85+zBd2Tt+kLBonpeP6gUDYIvmc5TU2VZjDafN1EEOBYdwqB4SFN1zE+RA4JdOdn3gEbUJlaq8W8gz/Dludx8Ex5TmFQyMbS7k1m2HO1m+HzFlRC58kVBxaW4Uq2uYiRFpPDYw/66gY1fyZDYxoqdA0e8Q1Upj3wW5HqN2FVThKBgQGfusKECfKhpP7iZqMCbNbFVNBys95Hbr6ptDF6tEy/YLSX8EXJI7mtVDfie73Uz0b8EgF2xkTiUmX8oye8tbqxwJBFVyBmvi0xDGpzfxLakFKCDfFE/GyhBFkceO7uR4P/J085pUFeElaD08nedZIXWJOTYiSSFNSaCuQGknlf/5z5hs4TRnd54xr5DL6kqX2MT2RwSny8vOhxvf0OEHt4bbdt4X1TXePdu09VtYqXDJ//uNTiRsLU8lzJZJoqBvHTLJdU+0GN3ZOSpNNq+bl6tEsfaAtpDAe2Oh7QPwPVE67d+buyKTnvlR0iUxahHFHRd/B2F+0qaJT0UhESjhw112d7rK/tRdg4LzeWzV3EbkFPo7Ku4wjMNbcVBWNTDCGfjVWx7TD6JlwUViK7137TF3PFTdXanfcde4sLlUeM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Fleming <mfleming@cloudflare.com>

All callers now use stack_depot_fetch_into(), stack_depot_print() or
stack_depot_snprint(). stack_depot_fetch() hands out a pointer into
depot storage, which leaks how frames are stored internally by
stackdepot. This will be undesirable when compressed frame support
lands in a later patch.

Add a KUnit test that stack_depot_snprint() output and return value
match stack_trace_snprint(), including truncation.

Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 include/linux/stackdepot.h   | 11 ------
 lib/stackdepot.c             | 68 ++++++++++++++++--------------------
 lib/tests/stackdepot_kunit.c | 36 +++++++++++++++++++
 3 files changed, 66 insertions(+), 49 deletions(-)

diff --git a/include/linux/stackdepot.h b/include/linux/stackdepot.h
index 8c7404427057..0f0c329e42b4 100644
--- a/include/linux/stackdepot.h
+++ b/include/linux/stackdepot.h
@@ -188,17 +188,6 @@ depot_stack_handle_t stack_depot_save(unsigned long *entries,
  */
 struct stack_record *__stack_depot_get_stack_record(depot_stack_handle_t handle);
 
-/**
- * stack_depot_fetch - Fetch a stack trace from stack depot
- *
- * @handle:	Stack depot handle returned from stack_depot_save()
- * @entries:	Pointer to store the address of the stack trace
- *
- * Return: Number of frames for the fetched stack
- */
-unsigned int stack_depot_fetch(depot_stack_handle_t handle,
-			       unsigned long **entries);
-
 /**
  * stack_depot_fetch_into - Fetch a stack trace into caller-owned storage
  *
diff --git a/lib/stackdepot.c b/lib/stackdepot.c
index f03151cd515f..24030664786d 100644
--- a/lib/stackdepot.c
+++ b/lib/stackdepot.c
@@ -757,33 +757,14 @@ struct stack_record *__stack_depot_get_stack_record(depot_stack_handle_t handle)
 	return depot_fetch_stack(handle);
 }
 
-unsigned int stack_depot_fetch(depot_stack_handle_t handle,
-			       unsigned long **entries)
+/* Copy the first @nr_entries frames of @stack into @entries. */
+static void depot_copy_entries(const struct stack_record *stack,
+			       unsigned long *entries, unsigned int nr_entries)
 {
-	struct stack_record *stack;
-
-	*entries = NULL;
-	/*
-	 * Let KMSAN know *entries is initialized. This shall prevent false
-	 * positive reports if instrumented code accesses it.
-	 */
-	kmsan_unpoison_memory(entries, sizeof(*entries));
-
-	if (!handle || stack_depot_disabled)
-		return 0;
-
-	stack = depot_fetch_stack(handle);
-	/*
-	 * Should never be NULL, otherwise this is a use-after-put (or just a
-	 * corrupt handle).
-	 */
-	if (WARN(!stack, "corrupt handle or use after stack_depot_put()"))
-		return 0;
-
-	*entries = stack->entries;
-	return stack->size;
+	memcpy(entries, stack->entries, nr_entries * sizeof(*entries));
+	/* stackdepot.c is not instrumented; tell KMSAN the copy is initialized. */
+	kmsan_unpoison_memory(entries, nr_entries * sizeof(*entries));
 }
-EXPORT_SYMBOL_GPL(stack_depot_fetch);
 
 unsigned int stack_depot_fetch_into(depot_stack_handle_t handle,
 				    unsigned long *entries,
@@ -808,12 +789,27 @@ unsigned int stack_depot_fetch_into(depot_stack_handle_t handle,
 	if (WARN_ON_ONCE(nr_entries > max_entries))
 		return 0;
 
-	memcpy(entries, stack->entries, nr_entries * sizeof(*entries));
-	kmsan_unpoison_memory(entries, nr_entries * sizeof(*entries));
+	depot_copy_entries(stack, entries, nr_entries);
 	return nr_entries;
 }
 EXPORT_SYMBOL_GPL(stack_depot_fetch_into);
 
+static struct stack_record *depot_print_fetch(depot_stack_handle_t handle)
+{
+	struct stack_record *stack;
+
+	if (!handle || stack_depot_disabled)
+		return NULL;
+
+	stack = depot_fetch_stack(handle);
+	/*
+	 * Should never be NULL, otherwise this is a use-after-put (or just a
+	 * corrupt handle).
+	 */
+	WARN(!stack, "corrupt handle or use after stack_depot_put()");
+	return stack;
+}
+
 void stack_depot_put(depot_stack_handle_t handle)
 {
 	struct stack_record *stack;
@@ -834,26 +830,22 @@ void stack_depot_put(depot_stack_handle_t handle)
 }
 EXPORT_SYMBOL_GPL(stack_depot_put);
 
-void stack_depot_print(depot_stack_handle_t stack)
+void stack_depot_print(depot_stack_handle_t handle)
 {
-	unsigned long *entries;
-	unsigned int nr_entries;
+	struct stack_record *stack = depot_print_fetch(handle);
 
-	nr_entries = stack_depot_fetch(stack, &entries);
-	if (nr_entries > 0)
-		stack_trace_print(entries, nr_entries, 0);
+	if (stack)
+		stack_trace_print(stack->entries, stack->size, 0);
 }
 EXPORT_SYMBOL_GPL(stack_depot_print);
 
 int stack_depot_snprint(depot_stack_handle_t handle, char *buf, size_t size,
 		       int spaces)
 {
-	unsigned long *entries;
-	unsigned int nr_entries;
+	struct stack_record *stack = depot_print_fetch(handle);
 
-	nr_entries = stack_depot_fetch(handle, &entries);
-	return nr_entries ? stack_trace_snprint(buf, size, entries, nr_entries,
-						spaces) : 0;
+	return stack ? stack_trace_snprint(buf, size, stack->entries,
+					   stack->size, spaces) : 0;
 }
 EXPORT_SYMBOL_GPL(stack_depot_snprint);
 
diff --git a/lib/tests/stackdepot_kunit.c b/lib/tests/stackdepot_kunit.c
index c82fd5aef9a7..70e787e64b3c 100644
--- a/lib/tests/stackdepot_kunit.c
+++ b/lib/tests/stackdepot_kunit.c
@@ -3,6 +3,8 @@
 #include <kunit/test.h>
 #include <linux/array_size.h>
 #include <linux/gfp.h>
+#include <linux/minmax.h>
+#include <linux/stacktrace.h>
 #include <linux/stackdepot.h>
 #include <linux/string.h>
 
@@ -57,9 +59,43 @@ static void stackdepot_fetch_into_rejects_missing_stack(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, nr_entries, 0U);
 }
 
+/* stack_depot_snprint() must match stack_trace_snprint(), with truncation. */
+static void stackdepot_snprint_matches_stack_trace(struct kunit *test)
+{
+	const unsigned int nr = min(40, CONFIG_STACKDEPOT_MAX_FRAMES);
+	const size_t size = 4096;
+	unsigned long entries[40];
+	depot_stack_handle_t handle;
+	char *got, *want;
+	unsigned int i;
+
+	for (i = 0; i < nr; i++)
+		entries[i] = 0x301000UL + 0x1000UL * i;
+	got = kunit_kzalloc(test, size, GFP_KERNEL);
+	want = kunit_kzalloc(test, size, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, got);
+	KUNIT_ASSERT_NOT_NULL(test, want);
+
+	KUNIT_ASSERT_EQ(test, stack_depot_init(), 0);
+	handle = stack_depot_save(entries, nr, GFP_KERNEL);
+	KUNIT_ASSERT_NE(test, handle, (depot_stack_handle_t)0);
+
+	KUNIT_EXPECT_EQ(test, stack_depot_snprint(handle, got, size, 2),
+			stack_trace_snprint(want, size, entries, nr, 2));
+	KUNIT_EXPECT_STREQ(test, got, want);
+
+	/* Truncate part-way through the trace. */
+	memset(got, 0, size);
+	memset(want, 0, size);
+	KUNIT_EXPECT_EQ(test, stack_depot_snprint(handle, got, 700, 0),
+			stack_trace_snprint(want, 700, entries, nr, 0));
+	KUNIT_EXPECT_STREQ(test, got, want);
+}
+
 static struct kunit_case stackdepot_test_cases[] = {
 	KUNIT_CASE(stackdepot_fetch_into_roundtrip),
 	KUNIT_CASE(stackdepot_fetch_into_rejects_missing_stack),
+	KUNIT_CASE(stackdepot_snprint_matches_stack_trace),
 	{}
 };
 
-- 
2.43.0


