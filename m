Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14A58606A696
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dAq40LU9
Received: by kanga.kvack.org (Postfix)
	id C1BEE6B05C3; Tue, 22 Dec 2026 11:25:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7E196B05C4; Tue, 22 Dec 2026 11:25:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F8776B05C5; Tue, 22 Dec 2026 11:25:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D96F96B05C3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:25:12 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0E7A8801B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:12 +0000 (UTC)
X-FDA: 85572143664.18.0D4636D
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	by imf27.hostedemail.com (Postfix) with ESMTP id 351AB40009
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:10 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=dAq40LU9;
	spf=none (imf27.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.42) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797956710;
	b=Y1Xglz+xVNwtzZl0QqDyuPpNqc3O41VaBN6CQMGLTVVrg3p59Oo766aG6iH4VYcDbYoBT2
	aBg+2/FTOC53l3ySUUzINt9uD4uxDa6VhdCZV1Sb8L/M/3B1aiguNj5jiaH2CVsJ66I025
	3K+o+bw6P9LHRd/f6BpDNU4JN1bX1Ko=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797956710;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HKLVpWy2t49/epIHk4Bag7iM4E7j32m43sLgVcC8W4A=;
	b=saunYsubh0Gq7iAL7syN6yTX2jg+6GjqEFwxkR34TQ4WrtC4k3rmttmlM+clYat9dSK8Cq
	AAvqJLu9HHfcv5N0/r+TUlFfa905V8NjWCifTm82Krwg3McoB/k2zAg7e5ga6ngsfpTvap
	KqLxFlt9C+GZZRiMqu+vQibiRJmd+nM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=dAq40LU9;
	spf=none (imf27.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.42) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso513180f8f.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956709; x=1798561509; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HKLVpWy2t49/epIHk4Bag7iM4E7j32m43sLgVcC8W4A=;
        b=dAq40LU9STQMzvM5TyhsPmlokpXAySP5XEyOc8Cwzx4nfpJpWVBROddWg9v3Qnotvb
         dQJyK+rVLyjoM1B53fQ7sp89mxiyRjXuYmVs+I0+bHiTbtucoFbdzrOiUNzGokXiK3ls
         vp8bzjoAUJmBvn9vaxZBSWA7XwbHlrS/K12SXMajqDBXsnGimEWpwmb0mArzzIq50IVs
         th+XVM5FRzYlBJ1sVuUpwF/NFcoVP7/ZaJWg9ivFlXvu62EdyrFApoAYPloUQikInyIj
         WmeFWhHmtFuVTSX5vKzaAJ3HkNZmvTHCQ9bzlwo+bDQD65CvPopVTgATL9H/uLzYsqw9
         /ADA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956709; x=1798561509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HKLVpWy2t49/epIHk4Bag7iM4E7j32m43sLgVcC8W4A=;
        b=kVMk3bnY3aZxU5BIqG6DStUVwIRORIjSocLTLIWai1FNYqsASjErWu3n1WlnycSOsY
         2GLRebKVb+k4eLtL8TUnhDi6wajqjfXT4V1leipprcvu41rH6df+aF/7Q9JHOnXeDDa3
         NQ+ju1GaooBk2Qbhh9MGdQxERPi+VCgQgMgeZVku4HfZGOEtfiaCdI9FvpIkg1qruB6g
         IdNptTV556zTzjOJ0sn/ZvyVL0xcWl1Eoo9d0qlWgVDWmfdiphSjgF3yL1Q65sitxYOW
         HLCrSWHtx/ylDGSLg+DfrNUEHYGtIGVdoRsUQSocdGCSU4ijzCIt13ifBw1dnURi4Lk+
         xRnA==
X-Forwarded-Encrypted: i=1; AL+hErGhgfTlgBJU+BzWJBTh1tBPbULnj1BPmgNrJbzKy0J8bw4Mc5L3kUH/R7N+blhKUXe8Bf2gHZ7mrA==@kvack.org
X-Gm-Message-State: AB4q+uF6Vm3A/SQZqIkD2ZCJ/Rht3c+Sjf1VKJjSMRcJN/pI0Py6PJfc
	4kU7B3aEkoA8FoqBifaMMbUYZR88kW+eXISJFj6cLuV1OcZB+q1i0oErdnpJujaOnJI=
X-Gm-Gg: AZFdTZcLDk05IEw9Kq47c2uq2Rg2YUH/Ay6RzyJAQM3wc5hmeMzHZtBmY0gAhrYNUm9
	R+bT5PquUatKNvOSeFDOVr4glRgcmfzG/HNJvnYnJR4n+0hXsYbo/HDnfALSQRJC7Yrjjn8+RrC
	1Kgrm/E49Jf7bGel0x06cLxrVVHb8gk7auvfleNdK6kv3ZYpL1VGMSpMDK9kHF+K9L9AP0UHBo+
	aiVsyz1ylemgBBS9xZxShmqIozRlRmIlEVWDTq92akFzCXjYSQSojRxMjd+p7uuvi8D9lfZYD1p
	KKPH0CdgU7hr9f7Z09U1COAnwtPkJ1IagwHvrLPnFQgdelbjaO6WUm71YjlznspgpKcw8GQ2imw
	h1lN0HC1s7+EdIRpmisoSwLLCok2iWv60itb988DLYY3z8usLKau6CeqKBu3iOPU3PqIslj9Z9r
	qVGZRdksxPtVEiAacVUCnSltJ0pePu67tmck5/Az6w2uQvbZ7bguOYKtXPUEw3Abfvqi8A79c8R
	yU5LBtBrAdMXnVQx4NnUzP1PKW/cnxvFG6HSElOA6c7UfRJA6QZ92TDdg2bQkjcFgvfpdgZ9A06
	kwTTpQPXy9hJ6yBkYJlSHAsa8wazIiCdh3KubBGrPiVKN8/jdLJeCJydFubF0fdgspjAIlwzvvc
	LS4t23vjyGQBiyZFvYdjSbEY=
X-Received: by 2002:a05:6000:22c4:b0:4d5:a2ed:6764 with SMTP id ffacd0b85a97d-4f00e1d8fb2mr5245127f8f.46.1797956708803;
        Tue, 22 Dec 2026 08:25:08 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:25:08 -0800 (PST)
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
Subject: [PATCH v6 09/10] stackdepot: Store compressed frames in stack records
Date: Tue, 22 Dec 2026 16:24:50 +0000
Message-ID: <20261222162451.986282-10-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222162451.986282-1-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 351AB40009
X-Rspamd-Server: rspam03
X-Stat-Signature: 19fjfzp4tz7c1p314c8pncrbuymebebo
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797956710-547072
X-HE-Meta: U2FsdGVkX19IGU0wQG+NDY4UQUkIoKCKPsOvQK+o45iPd3aa3yXNn6e1SeAYWut51CfdAgRcwOBPOq//hrhl96uQzCFD9DY5/2MBLOmWLxfdEW7bDQX88cR4VwAncZzlPO10xkUPIOms4MF06EjhRs2p1VadiIg6T3SdiMBANHB+W+BTQn+cuK6iJwew9zWouwkGXNJvD19AczsS4tQ+vDT0Ahuj2aSHhKmGTkzQe+7zf+96cWnUTjfTtmBR6Y/vugPyVnPlrsZ2TT8c0iqqxiagp0zhL3QrBzYbV0YCVsuB4bcMlCD1FWn+8uroOHLtbNaN7pro/bNzGdrWIISGccDB747WiYtnk7GgeMk67Z4DO9HyeQ2yiyfeGrdwm3xrI3ccYx75RJJrBtdgtc5M59URawV3A9lZBZVY62EXk322X79C0nvAaI0F34W0dEzIlDbR38UagQxnf5fFvFOWG04TBwU+JnlX5NH9MnWh7eMkfEouVUKL76vOottFQOa6Sk+B2iV8JhraKY7y11bHNJkWY9QA6esUrx+75sgMt1D6qyHdV15uUwR7+XmZ/pGw/IlqHxsArWt0hr6PFoB3gaMqx8Kn0FX51RpQAEkmy0JWMNfGETIJWZOb61pr9FKkEzY9/2T652BZiX3Oc2Uw1Bs9R//J0IpwxfX8KZ4p4dURaX/8H0nNre5dW86oXPOq+QGFdppqCh6v2NbMsD1RjhEEZWT5kigU3Ti+VAYZ/FAeoRYPo0sJ8N10kAj50Fi6/txV9TSsFBYjZPRV6jBA7qKj/I27L6nYcrkrgMXi5PvTOmBIYGuXoFZwkM9No9oHvVUQKdSSHpI7s6vHGR0ePWOVsbiRnWjWumuGFPpy+60sVgtxC5v4zDJ3ekPeOQq7QmdxDWVDWz316ab4IAVLj8ywAHk7Arg7bA6IJaS2GPlrFOLhZX7Or3VMqUyUcsqrCt0q/7nYIuq+QkVfAn6
 W08lLqek
 xFxL0XhyF4qj9tYVIwospf6R69ma7tg4G34dQduK/sxxkaoBuWdD++0RaEx1imqnPceQ5heU0GUru0k3DyZhlIjd+IdJ6sTA0Sk5sKEU5bUoSJIK8FEGbx1B95PsHbcn6etli2AJ7evUxFWNoHDu9BsCyf34uBnka0gLFJF9uh9VHV8u8Y0c92tD/5ao4Bqal38yPSmHOEtNOaYtyMeGcudbfS7xefg5a5X5Cb4kXOpN/CA0MmyhJbwjlN0rq8Pvbi83vSms9j7mKQtHo2c0qsOMc5r/vfYTxRj7aNJ5TOJDqBsxVXtKpCPJ0KtL7rPF+1Q73es84I9SgW4ag024TYMWoj98wvQgo0ecvKEvAp+aKQdDH+2ssF6W9KbSD5nLu6Ofsjxl8y3eP4jujHn51M7CwNpYwgsVnxxk993K/qzA8zy8Kq1Bj7ESBjGFvseVELpyana0Fg6JgoiUsRLjQtFbuhE+6G2MI11FNTjrnlQdgxCkdvefmn344aXX5WRy29kHwlotXMKhgkYxyW5A0uX5KOM7wx5gpxKFlRSMsg+082rlpaLUKqIRb2uLGIEwiPapBvA/R0FvsABauh/kjW2ouLWL8pA6YbWTEx8uTy7w3rmsWxDMhRW470skfJDKmQEVDdfRn1zb+BkDaTVSXLBQTg/5HxtV3EQJlrXNw6E9XKNo=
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
Reviewed-by: Alexander Potapenko <glider@google.com>
---
 include/linux/stackdepot.h   |   8 ++-
 lib/stackdepot.c             | 116 +++++++++++++++++++++++++++++++----
 lib/tests/stackdepot_kunit.c | 116 +++++++++++++++++++++++++++++++++++
 3 files changed, 228 insertions(+), 12 deletions(-)

diff --git a/include/linux/stackdepot.h b/include/linux/stackdepot.h
index e6a53d0b84bf9..c8da7cd2a3f03 100644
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
index 9100b2388f44b..1624f561f7bf6 100644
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
+	unsigned long frame = 0;
 
-	if (stack)
-		stack_trace_print(stack->entries, stack->size, 0);
+	if (!stack)
+		return;
+	kmsan_unpoison_memory(&frame, sizeof(frame));
+	for (unsigned int i = 0; i < stack->size; i++) {
+		frame = depot_stack_entry(stack, i);
+		stack_trace_print(&frame, 1, 0);
+	}
 }
 EXPORT_SYMBOL_GPL(stack_depot_print);
 
@@ -843,9 +923,23 @@ int stack_depot_snprint(depot_stack_handle_t handle, char *buf, size_t size,
 		       int spaces)
 {
 	struct stack_record *stack = depot_print_fetch(handle);
+	unsigned int generated, total = 0;
+	unsigned long frame = 0;
 
-	return stack ? stack_trace_snprint(buf, size, stack->entries,
-					   stack->size, spaces) : 0;
+	if (!stack)
+		return 0;
+	kmsan_unpoison_memory(&frame, sizeof(frame));
+	for (unsigned int i = 0; i < stack->size && size; i++) {
+		frame = depot_stack_entry(stack, i);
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
index 572c4de2de7e8..6c7ddb2959683 100644
--- a/lib/tests/stackdepot_kunit.c
+++ b/lib/tests/stackdepot_kunit.c
@@ -3,6 +3,7 @@
 #include <kunit/test.h>
 #include <linux/array_size.h>
 #include <linux/gfp.h>
+#include <linux/limits.h>
 #include <linux/minmax.h>
 #include <linux/stacktrace.h>
 #include <linux/stackdepot.h>
@@ -67,6 +68,116 @@ static void stackdepot_fetch_into_rejects_missing_stack(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, nr_entries, 0U);
 }
 
+#ifdef CONFIG_64BIT
+/* Return a frame that cannot be compressed but has the same 32-bit payload. */
+static unsigned long stackdepot_raw_frame(unsigned int i)
+{
+	return stackdepot_test_frame(i) + BIT_ULL(32);
+}
+
+/* Report whether a stack with a frame at _stext + @offset is compressed. */
+static bool stackdepot_offset_compressed(struct kunit *test, long offset)
+{
+	unsigned long entries[2] = {
+		(unsigned long)_stext + offset,
+		stackdepot_test_frame(0x400),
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
+	KUNIT_EXPECT_TRUE(test, stackdepot_offset_compressed(test, -0x123456));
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
+		compressible[i] = stackdepot_test_frame(0x100 + i);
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
+		entries[i] = stackdepot_test_frame(0x200 + i);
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
@@ -117,6 +228,11 @@ static struct kunit_case stackdepot_test_cases[] = {
 	KUNIT_CASE(stackdepot_fetch_into_roundtrip),
 	KUNIT_CASE(stackdepot_fetch_into_rejects_missing_stack),
 	KUNIT_CASE(stackdepot_snprint_matches_stack_trace),
+#ifdef CONFIG_64BIT
+	KUNIT_CASE(stackdepot_compression_range),
+	KUNIT_CASE(stackdepot_compressed_frames),
+	KUNIT_CASE(stackdepot_get_record_not_compressed),
+#endif
 	{}
 };
 
-- 
2.43.0


