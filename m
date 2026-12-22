Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33D54606A6A5
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=swIdm0SE
Received: by kanga.kvack.org (Postfix)
	id 58C276B05C2; Tue, 22 Dec 2026 11:25:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 53C7D6B05C3; Tue, 22 Dec 2026 11:25:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3DD2B6B05C4; Tue, 22 Dec 2026 11:25:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0F85D6B05C2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:25:11 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8ED4D1C51A6
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:10 +0000 (UTC)
X-FDA: 85572143580.30.DDE1EDB
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf26.hostedemail.com (Postfix) with ESMTP id 9DC7B140006
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:08 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=swIdm0SE;
	dmarc=none;
	spf=none (imf26.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.41) smtp.mailfrom=matt@readmodwrite.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797956708;
	b=YDf1iU7t5krG5jX7fd55fiYKITn/kKbeEih+8nenl3XXi8JwL3Hs0jEupmjlIIjAcJgfHw
	UJ3fFwkKIm1591fodJF3mv6hZFPRBoKKoqtPOeeStDL5Qt75COXNzaZdk8YhYfVIPtH/W4
	CNjT0yDwM72yliWK0GEfWEY36WKN4SE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797956708;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=isN958bYS5ie4AyMOgzqk8P/pOoBrP/ZYRMhj6tB2lg=;
	b=AUopxcJ537w4dlMQKu5Shlopd2+v4nxlXbWurS4EzYcjk4EBd+zEZ3MyV8TrwZ2w2F5Q3T
	av93aoTEWu70VLQNbMPu9DSyWgyPXqREyuiMxkdpcEVHRK/P6kJRLWfdM7GWKXA2rGgYgl
	NjLs6VC/yRqflxZShyw3Cta5MYpdC/4=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=swIdm0SE;
	dmarc=none;
	spf=none (imf26.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.41) smtp.mailfrom=matt@readmodwrite.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efb90d8790so628737f8f.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956707; x=1798561507; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=isN958bYS5ie4AyMOgzqk8P/pOoBrP/ZYRMhj6tB2lg=;
        b=swIdm0SEQrqK8CetlzvqNDSnU7hzKCFETVVQ8NQx8jmbDVw3xZvdpwvP0gDsuORGY3
         g2SUTv+9v7NM6A02ax8g3d7+qZEeHRDLnp+M7gmuyYFtEwTbz5zFVD8P+psGRZ1ggziW
         xQLv0tLQw+GFJTJWlFLJTQMLcufkENZawWALME9/KNwx0JHmeXqrryShayf7wVyj0nEV
         XygRCVjlz3Dr386fRWQQxvnCEfcVuWF2cKhgwPXixqmLzarcLwEv0qkfjNeKzsmZjemh
         MhOeAFMhjom3/OMguNERdwmcjMgiMjDGdBS6v8G+TwbyUzSM8riQJ9kf4vuSV4kRVdkZ
         AkYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956707; x=1798561507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=isN958bYS5ie4AyMOgzqk8P/pOoBrP/ZYRMhj6tB2lg=;
        b=eoamibMp7a7OmDgxJqa68DeTmbL+BaV2MBru3mVKDK34W8DP1hthoKTB6rTnhbx+kA
         5eoNKm3lD4ClWsAh7So/Wlufzk7Lv9a01YKLuiXhFPOmY19ROPwx1NC1I51kF/LvNZSq
         x78SYJHFEBu470aphN1+MUW3AL3q1fSM85JbP6nHgV5A1Uq+o0WTBfA7hL+4jowU9Y9M
         DpLe8FBPyhIhiUesV7atWhkUXqEv4pjYYJ10VY8O0L4yppSEzx+AoRdD/Vy2BSK45rQI
         b6D/9tMsqX5O/wo1NsIILVamHN/M4hpfUNBoux/5ur+MESzAIkrIqUuOshdzjXP33yV9
         y4gQ==
X-Forwarded-Encrypted: i=1; AL+hErHtceVhDQis3q04EXLNBwswuRX0dpymm5tle1LhAaLDIU/mQKuemd5HJ8XUVBKn82Jlwt7zdx55Zg==@kvack.org
X-Gm-Message-State: AB4q+uEzjePhnlnXFsemVWh3N/G+OeffSgRr8PyBiAd5aKawbCiIEnDJ
	xwxEF6BarLC1wuJM/676YQlwjqBmBxNwrxrPQhQbMUfFarso5pnxEOhTTooSNdRY8Q0=
X-Gm-Gg: AZFdTZcN0cIY2MJ/aCiDAwdOfBajlzenqTYFD6bHcvW+giEMYXAslfkwtLl84DpUQ4y
	Y4sWWwvzmAt0Fg/YP8+31CyCYvgfRPPzFXzlfiARyA737RJyxpg7Pgc6ZizZXSL2CYFhlmPYS8o
	IiwuLOAmeM6lsOSPzyrb0wOpAf9vyvgWnORFwRhnKYjxyCf9KUbZ/LNFv7h1PJEDaUL2HIQ2bT3
	fV8zp4CZtrkgeTmKN5kfTXVNpJP4fypx8SBJoK1OeG10GtVFdOdRRhrZR1bJaCdR/+ZBeUlViI/
	UEDhH6fJCj8071YaSWWZqZJEPA7Di+2xhsKM2bbVpIlFxq/XQRcfGMwmPeSdDzf48RtD28IH5XB
	WwsRE4DHriYeszTOKg2F5fN3nd8VTNSQCJpr3Gr/fKftv9bgrZwnGYQL9KfyQvo2ww/Zy9tKDO4
	a1EzxTe2mVWQULuFC9Ux/a/klgTCCi+7F5It/mLmQxBvB6KPDHWRD5CpTEwo9Vd6x33OTpi4rRD
	EJrlFrAvhgbqkee+hAbLHe06l4s2Vm8jjedIGVTubFh+BU0rsSTgqbMC474wfOvj1q8ujnFRrnh
	g14m6AJRRk5JWbrw/7Hx1cgtzMoV/nVrm/5bGLEmNhCrZHn9xkHZVKTMqz5HbrEID9SC5VQPqTi
	++g==
X-Received: by 2002:a05:6000:240b:b0:4ef:c756:a421 with SMTP id ffacd0b85a97d-4f005ffb974mr5444462f8f.18.1797956707049;
        Tue, 22 Dec 2026 08:25:07 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:25:06 -0800 (PST)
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
Subject: [PATCH v6 08/10] stackdepot: Remove stack_depot_fetch()
Date: Tue, 22 Dec 2026 16:24:49 +0000
Message-ID: <20261222162451.986282-9-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222162451.986282-1-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: eqethi6ixwmxknqob86t37gptdxtiw9r
X-Rspamd-Queue-Id: 9DC7B140006
X-HE-Tag: 1797956708-159121
X-HE-Meta: U2FsdGVkX19rBrBIA+jPfH9ZDJRbYxpHXRpyHmF1of84PmlLUOc0/MvBrmjtGzysEVTOqpJxFZhzribaMLHZ4q1tLugbIrkp3eIalJD+R8b92uYyT04a/59pfQ2piFdJuj4j0it3UfSNcS1iS9rsDkNtpT5N5bOt5DOc4NjhsRJ0sK+JOnqLcmRl+TJ19785iEsgj0IeIja3n2tru3PjejC/hXt4bbXglcgdS6P/GVVwPTh16AHyyzAwJh60GIW8UU0fL84uqFDcC2aHZVJ3IBorVKDP/nYd4S4wU7/wfFIrFEREQo28rr4YRkRiSRrUN7XFsL7lum0BOClEw+wMtpI5zzg1ZiCycannDcj4lwbKm0X13sGprcM74q0bMUrQujZ9VaRJEmSIVNCMPo1dFCrzQQO811SmMReTO+CjkIDRdp7oyTLGFspMglGrQFfFycUa6h8wAgSNdKEPPys4Oh2U5C+0tZFG7LxPYW8pzEsjRTOx57kxadMOhJdLs4Yqsu3UhFb/Hz7rLxPWG1bEBxcn+LSgm+HkHeNE9UZLH/O7J7mPoMVX11OHM6EAiY0P/JOCAaK+AljZBHcUqNsl8jlj1inThIk7EPZcoECqGQJSyPw9BSuv8D8qmfSwUGGceDGaQ0IAHDBeTJP5UQZeJYUGZlUNnjeBI2zAw/4viK6yWnfssEvBCYg2NkWcRMEVmaRM3kFR1Y9DaE68KPKffzPEHSSAezum3Is+3998vyV50uMl+X31cblsCm5O13tOz/t3xiUzi7BblNK6ARFFDx8DYLUH8mVSFMXWv4KxhozhLGThkJjOxJzoBQqjWHfHvKTh0uIf84hEeE975scs/z6UIfUnTBUwsM/Gqm3qk+nAXHlx5PXY3bvdXbBZieOTjH+t198FMhJD00T9r6fL0s59zl8LQ0eq1WklnpOVjWb5QvRo6S8LSqb2NCKk4Tymp1aQPM8Meld9VWEGl22
 2lOgQ1IU
 9hd6RLwxxSiYU+0P0UwqPSfIgPl6JXMtGmrQPC1IwEYQqeG2BQ2FkkLmPizux6hbEpmCqv+hsrcbbTu7tnLVNS0DZFmkmwYrF4G3M0WbyTnsUY86MeKeMu3tTCdD7q2GnMT4Rc3wjByJJQSC5MjGs7M19cJZ4bmX2KSQmzXj+io001G2QvSBNFjGm6Dg+erQqWiOBnEHJuo2VlMLo1UdauCr7KfIh4MFuM7PITCdDDDvwXldWq3ozly/rsyp/Qti2c1gQXG8s4PwTCEusah83jUhx+K1r+yXiZcDcAhoFzeld1im+DkeQVzuLKhgushKde+blFqjfMzlbEexo4Hs/uwktQduYEhTYq1lf7yGLXPceH3Ka8ZuK6x1ysTYbmG/uu+p/gAzb6CLiIL+84PV31rQ+5aX0RxEIq7t59autclCK3qRXwXY8xPCuXY8VHOq3NFguGi2UmZjHQwGHWtyqoI+jvoC7GxTSJqTBbzoLWJLm+Nw4dTHSGRNT8Wj+cMrzBgk5LQ/2BE+LiUMvmjuCSTEs7PjMk7IInKgOg8dtR0LVwJJRIP7imqJCRVm1qpyZWJEgXw/Y4L9B3ZAy7y2ogk5D3xwIw+FC33pNtv7tLsNQAVWMUWqgtVp+f9nDBDFCwv5HcQMH4OIE6l/8rql1NXObhpzIBZSXjs92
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
Reviewed-by: Alexander Potapenko <glider@google.com>
---
 include/linux/stackdepot.h   | 11 ------
 lib/stackdepot.c             | 68 ++++++++++++++++--------------------
 lib/tests/stackdepot_kunit.c | 48 +++++++++++++++++++++++++
 3 files changed, 78 insertions(+), 49 deletions(-)

diff --git a/include/linux/stackdepot.h b/include/linux/stackdepot.h
index 223d8fb7570a7..e6a53d0b84bf9 100644
--- a/include/linux/stackdepot.h
+++ b/include/linux/stackdepot.h
@@ -191,17 +191,6 @@ depot_stack_handle_t stack_depot_save(unsigned long *entries,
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
index b026494d9b097..9100b2388f44b 100644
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
index 686d95b8626b0..572c4de2de7e8 100644
--- a/lib/tests/stackdepot_kunit.c
+++ b/lib/tests/stackdepot_kunit.c
@@ -3,9 +3,19 @@
 #include <kunit/test.h>
 #include <linux/array_size.h>
 #include <linux/gfp.h>
+#include <linux/minmax.h>
+#include <linux/stacktrace.h>
 #include <linux/stackdepot.h>
 #include <linux/string.h>
 
+#include <asm/sections.h>
+
+/* Stay below _stext to avoid filter_irq_stacks() truncating the trace. */
+static unsigned long stackdepot_test_frame(unsigned int i)
+{
+	return (unsigned long)_stext - (i + 1);
+}
+
 static void stackdepot_fetch_into_roundtrip(struct kunit *test)
 {
 	unsigned long entries[] = {
@@ -57,6 +67,43 @@ static void stackdepot_fetch_into_rejects_missing_stack(struct kunit *test)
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
+	size_t trunc;
+	int len;
+
+	for (i = 0; i < nr; i++)
+		entries[i] = stackdepot_test_frame(0x300 + i);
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
+	/* Truncate half-way through the trace. */
+	trunc = stack_trace_snprint(want, size, entries, nr, 0) / 2;
+	memset(got, 0, size);
+	memset(want, 0, size);
+	len = stack_depot_snprint(handle, got, trunc, 0);
+	KUNIT_EXPECT_EQ(test, len, stack_trace_snprint(want, trunc, entries, nr, 0));
+	KUNIT_EXPECT_GE(test, (size_t)len, trunc);
+	KUNIT_EXPECT_STREQ(test, got, want);
+}
+
 /* Skip the tests if stack depot is disabled, e.g. stack_depot_disable=on. */
 static int stackdepot_test_init(struct kunit *test)
 {
@@ -69,6 +116,7 @@ static int stackdepot_test_init(struct kunit *test)
 static struct kunit_case stackdepot_test_cases[] = {
 	KUNIT_CASE(stackdepot_fetch_into_roundtrip),
 	KUNIT_CASE(stackdepot_fetch_into_rejects_missing_stack),
+	KUNIT_CASE(stackdepot_snprint_matches_stack_trace),
 	{}
 };
 
-- 
2.43.0


