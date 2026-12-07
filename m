Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0EA40606A680
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oskOuogb
Received: by kanga.kvack.org (Postfix)
	id 986356B05BB; Mon,  7 Dec 2026 08:38:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95F756B05BC; Mon,  7 Dec 2026 08:38:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84C726B05BD; Mon,  7 Dec 2026 08:38:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4BD926B05BB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:38:22 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A5231C09AB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:21 +0000 (UTC)
X-FDA: 85517291202.20.61293B1
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	by imf21.hostedemail.com (Postfix) with ESMTP id CDCBD1C0004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:38:19 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=oskOuogb;
	spf=none (imf21.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.128.43) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796650699;
	b=a3XfJ7TfUu8bdFMf0VFiT39XT79o8Fi7l+dWZQv6ng4Rtkwr/iyzHEDWjZsWyDDoK0IprP
	HpFDKbE+H+IExniVcKAWb2BL8XGn9+7Oh/O6bPrO5Mm7zigzJpWUxFciSn4InIF8MkRiWW
	xN+XBnQBaZx4fEH9n33WgviqZZL2XYM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796650699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eMKilXOc8iF9aDdrmQW0L2QZLW9z0erSCAgXdVbBET0=;
	b=z62NqWMZnFfoBAXS2C9Oo6RJDxH6a8I+ysXxbsJ1S2K4yXzwdwrfSG/QReO7MRlBx8DwD4
	thh6TV4BCLNENJ45HLrFXgp8bILbaFMwzJ9zSoT8JmOKQ/eOxQ2SdLBEXj5K2l95kGY67j
	gnLxoEIeHGV7QrDXEE6UhZI8DpvDIU4=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=oskOuogb;
	spf=none (imf21.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.128.43) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso32284225e9.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 05:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650698; x=1797255498; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eMKilXOc8iF9aDdrmQW0L2QZLW9z0erSCAgXdVbBET0=;
        b=oskOuogbk4G9KhTHtdXd9bjZP7hAzKqPSdpqxvsbUlIc9aA1NX5LuEW+Sw/mTLIXlT
         fdN6kWBt1/e8/L4tOAQ69NREKMgweHz8dFgVh6L70rDEJ3U9g+pozrwbtruFzrAgEN2o
         ujz8TXRc1qhBLG06voJuL96gFhGLseB6DZ/cPxXaiQ/VAdxUkczNycEebIDRzMvkOZah
         GR4SXGwa0CfqHvZzZV4uRvnhIT4ZUSBFk+dv0dGt9vLOZDlbUDU8RP9Rc6PyCyI+NUz4
         tFbmZc8tLc35BAzTIHLN8FGct1qCELWUD0pFX5S04A1ght0/nDM2pKpnjyCHVRQHtPdb
         gkgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650698; x=1797255498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eMKilXOc8iF9aDdrmQW0L2QZLW9z0erSCAgXdVbBET0=;
        b=C70Mv2C7pjSQuLol7I+QZ8lSeRm4Tsnb6GIIUJDmTtT4AfQCqey4FYIRlG6Vxxz3GM
         tuNBpVCEhGhn5joF1tb+YuxepfRD/acPk2moMKsaZyVF8Grt7ItvzWUKdMrkdjRivMlr
         uRCzUI1xfsJv1mcS4T00axjcsLvtTpumFz9W9rCQjAAooYZNHBEkfIyhuJT6WMzF8eNH
         t4eLWxkSRNYXLSlIB61GyBV5wCbzHG1gAHaw6qFalmNdf+k4OUB2tJsNVsmJoeZjKqhI
         dzYHcgBgrLRHU0Xv+MxzJaGT8dL9P8VpTbXAmcgFE+Erbmw92h95fKvrgFxHaI7WnI3/
         vazQ==
X-Forwarded-Encrypted: i=1; AL+hErEOO1i14QpFpYzjcDjJ/KwBf4ue5ZkAQLB9UnNteIpA4SoeElQbtAF8RK4IXGjYTCCK6YypstJAjA==@kvack.org
X-Gm-Message-State: APuU4Z8ipoeBtFJGWy6rWmB0uApqgJ4DmeuHC2rPExNnFqkyOO4O9Owx
	CuMSUrcYFI/mUfAm80ote6xoAxNx3VncaUvlpSfwXPSfS8KxMW0tryb3AKPjBBC1uOI=
X-Gm-Gg: AZFdTZdCfp6M8I6o4CRIUBvRpR9u8+qbxNth2J9nMzgbE+09Ed0wT1NEKYrLG/rr3P9
	8k3e0V8T0foat1XqoTa2/4QrMzq3uipBN7RNQQeLIju0EYRrLJPw4Ishv4w2pYwzh8Sgc5Klil9
	TxS2xR84CwjCWUPHiYSVFjaKeFOVKGyp8t9W/a0o/pCThROYQK4Br8kU/Zn0wlBVBLPwle9VbBe
	WGDL5stHzbabAf/6uTBH1+c09xt/ipoenAuo9K8N2f2CDxVLLWiL48XoTYrjWENUjSzRNMawN5i
	TWqe3nMrrOqL1WJpxnIacxPzmFFCbX90zwCF9xZp648cseCgHsvqWe6GFIrjCjXPj1zUIAMZAD2
	IpDbovf7xoEiZv9qkt+tZ0HUBF95VrWTtPK8hSwSDrc1phSuzhIGmUrGEj+KMpVHPuTmB466Lnf
	XNk5u3CuwxTB1lV3XHJn7A7quED15Q+S88MfXJk3wDE7L86XI+wY9GJHerQVqDG64eNWBayPm9H
	rWJEiKBNNoAiPKFu+FelkqWUUjr6Imv12nVCVoOrku6xFCNOtqP2mkFktYaLK/FKKAd56CBEExQ
	mAnHBU4D7XVutf9SUqKeJy8/3SBgGB6W8IiNGCCb7XP47DIcMZoh
X-Received: by 2002:a05:600c:628b:b0:4bb:8711:fee8 with SMTP id 5b1f17b1804b1-4bbeb8d43f9mr206640005e9.20.1796650698414;
        Mon, 07 Dec 2026 05:38:18 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:17 -0800 (PST)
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
Subject: [PATCH v5 04/10] kmsan: use stack_depot_fetch_into() for origin reports
Date: Mon,  7 Dec 2026 13:38:01 +0000
Message-ID: <20261207133807.3175503-5-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207133807.3175503-1-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: CDCBD1C0004
X-Rspamd-Server: rspam03
X-Stat-Signature: bseyxouwyxhk6iqpaf4dr4p67ii3qr9x
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796650699-843785
X-HE-Meta: U2FsdGVkX198Fw0AN0GKz54TcuEEI3WFNicuQtcZ3nsfoCkWklI4hZUfvyRrSSAGknavykYyfUBC+wowF78QIgk+fxw7Snw+qdvihrNeYsAH+7a9Vi5/hR6pjTxix4WVEZoN/Ld0MU+2lTlM6lpADDJaCK60+7kNgYhrAjT11suLXBhHtUXPOrJgzsL587yQX3haJylxhImeRNGYVNjAq6VviK29v++/SmOZeDu/LJA2UXqr0mO1aqewRnJr0K3Xcqoy2WFp+OWZ6xDctbNHqEbIc8na3I41MVGxmjtKD7QZXXutDZdkn5nxgyCHujlVZCFHI0RS7ObtGwl/+gLcVzIO7z7qGTty+AgNcMYPZ/uoLdGrb8FiJLTNp5atG0UKtJqtgbkgB+VvI7n3QPuLOYWG+sousoArX6k+qCaoZOCUvBYg3h7tsyEweq9/qTPm4XiXzEwOnfUXsYT8pmx7VLou9dFwEKkrcY3tHj5WB1D6EIQdYcW2GwrAAXzf7FjWcccNb3LiS/g1H7nFoZ0lb8My3QM0YiX3UgS2k9wPw4XoV66kH0sfJuVby/nlUkdgPhGQYkwUP4iLnZTwsZhug/6N2z5TOACENAIOJ+UjFNlNfsZJvFQLBbBngOoROZm6sz/+9TJbfhxYDGUtJM/SahlILICCm8Rua85r3Dk2YTN1sXa70hqLyz6uuwnOg0jCa75pvhoW1GOkxXonQSc0b+p7jIk5KZJvLSBz8//+KqANKq3ZlNBzRzCAMtWK2unSnnP5EahkIan5ZBjzu54In/wsxvWdkbz5rR0cUPajdS6VYwY7V03/FvnQECzK0KLoaD/F90oAK5k0WdnlzLYkBRJ7qFATtEb5Rby95yRCDYy7+Z8320XlobGDu4MCyWTmOZpvmxMsR9YliNxJ5oh/eUeHBNJtoM3nm+WI9AfCknufHtqbu3EucOkRniJXqVDoMlGlcbKo642Qy3zNFho
 fozyBDfg
 LCoXGYO55j7Wjzv57w8YzTVG7usvfezkr+uVL26blFFO1a4DtF+27fmdO/N6owBii9adPXs0g5P03mrQ7R9yIvXWpeg1hEggGlDu9NVtRJimkV50wSX4eYwA8mayD/6VoLaFjZBME1qfYede5LjvWTPlixFb8X//z3D2KgsfLpnDVV2qCmluUpqZw/D7EQ5ZHjipSF9dqIT/qONepb5pDvE3X1IYABKe4kujiBUWlZo4QhS9fXMF4u96u4dZP5m7lEM+9f1VVWXsw07zOJK15liKhJY+VUTsvlg69GpCBYs56/ibaN1+FIaHBR6AOjpVrv5HAZ8BQV64hS/NG+Dw8/PqXEx+WOblqd1d5U9M/dzka0T3lby9UiDqT9SJK+kyQU/Sxk1V2gvowx8RjiSNynfBmWw9Pv1SSCmjNhkPFPS3140NrfdjVeQ2oisBbCyw/zQN9dDRYEHKD4KMVWy7hWir6rXdtK90lhSakB9Vu9xO9rG6j1AvbpA7PBaNUw+/sN1XlFFYXqgE/NeAFudnsGpHxLI8NecEPbUQxMEz8mzfgkg/NOmh/YwIlkG7X0QGHwjVayn1FZvHVO3aqx6vg17B165FJhmtwQpWwUdtnACjFsZG4qjNhE4/6EA9EPFMX8FuCK/ZqLVPaIFA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Caleb Kan <ckan@cloudflare.com>

KMSAN stores ordinary origin stacks and synthetic alloca and chain origins
in stack depot and retains the resulting persistent handles. Once a later
patch stores compressed frames, these handles can refer to records whose
frames must be decompressed before use, while kmsan_print_origin() still
relies on the pointer-returning stack_depot_fetch() API.

Use one KMSAN_STACK_DEPTH array to materialize each origin and chained
stack in turn. Preserve the chain's head and next-origin handles before
reusing the array for the chained stack. The array covers both the regular
save limit and the smaller synthetic records.

Pass the scratch array into a common origin-printing helper. Keep local
storage for standalone kmsan_print_origin() calls, but let kmsan_report()
reuse its existing stack_entries array after printing the report stack.
With x86-64 Clang 19, the regular nested report path uses 752 bytes, below
its 768-byte size before this conversion.

lib/stackdepot.c is uninstrumented, so stack_depot_fetch_into() unpoisons
the successfully copied range before returning it to KMSAN. Remove the
now-redundant explicit unpoisoning of chained entries. Origin depth and
use-after-free metadata remain in the handle's extra bits and are
unchanged.

Update test_stackdepot_roundtrip() to use caller-owned storage while
retaining its frame-count and kmsan_check_memory() checks. This verifies
that the copy-out API returns initialized entries to instrumented callers.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 mm/kmsan/kmsan_test.c |  4 ++--
 mm/kmsan/report.c     | 28 ++++++++++++++++------------
 2 files changed, 18 insertions(+), 14 deletions(-)

diff --git a/mm/kmsan/kmsan_test.c b/mm/kmsan/kmsan_test.c
index 31f47cc4dab4..7c04e4b21873 100644
--- a/mm/kmsan/kmsan_test.c
+++ b/mm/kmsan/kmsan_test.c
@@ -669,7 +669,7 @@ static void test_long_origin_chain(struct kunit *test)
  */
 static void test_stackdepot_roundtrip(struct kunit *test)
 {
-	unsigned long src_entries[16], *dst_entries;
+	unsigned long src_entries[16], dst_entries[16];
 	unsigned int src_nentries, dst_nentries;
 	EXPECTATION_NO_REPORT(expect);
 	depot_stack_handle_t handle;
@@ -680,7 +680,7 @@ static void test_stackdepot_roundtrip(struct kunit *test)
 		stack_trace_save(src_entries, ARRAY_SIZE(src_entries), 1);
 	handle = stack_depot_save(src_entries, src_nentries, GFP_KERNEL);
 	stack_depot_print(handle);
-	dst_nentries = stack_depot_fetch(handle, &dst_entries);
+	dst_nentries = stack_depot_fetch_into(handle, dst_entries, ARRAY_SIZE(dst_entries));
 	KUNIT_EXPECT_TRUE(test, src_nentries == dst_nentries);
 
 	kmsan_check_memory((void *)dst_entries,
diff --git a/mm/kmsan/report.c b/mm/kmsan/report.c
index d6853ce08954..0770658ba932 100644
--- a/mm/kmsan/report.c
+++ b/mm/kmsan/report.c
@@ -83,9 +83,9 @@ static char *pretty_descr(char *descr)
 	return report_local_descr;
 }
 
-void kmsan_print_origin(depot_stack_handle_t origin)
+static void kmsan_print_origin_with_buf(depot_stack_handle_t origin,
+					unsigned long *entries)
 {
-	unsigned long *entries = NULL, *chained_entries = NULL;
 	unsigned int nr_entries, chained_nr_entries, skipnr;
 	void *pc1 = NULL, *pc2 = NULL;
 	depot_stack_handle_t head;
@@ -97,7 +97,8 @@ void kmsan_print_origin(depot_stack_handle_t origin)
 		return;
 
 	while (true) {
-		nr_entries = stack_depot_fetch(origin, &entries);
+		nr_entries =
+			stack_depot_fetch_into(origin, entries, KMSAN_STACK_DEPTH);
 		depth = kmsan_depth_from_eb(stack_depot_get_extra_bits(origin));
 		magic = nr_entries ? entries[0] : 0;
 		if ((nr_entries == 4) && (magic == KMSAN_ALLOCA_MAGIC_ORIGIN)) {
@@ -123,14 +124,10 @@ void kmsan_print_origin(depot_stack_handle_t origin)
 			origin = entries[2];
 			pr_err("Uninit was stored to memory at:\n");
 			chained_nr_entries =
-				stack_depot_fetch(head, &chained_entries);
-			kmsan_internal_unpoison_memory(
-				chained_entries,
-				chained_nr_entries * sizeof(*chained_entries),
-				/*checked*/ false);
-			skipnr = get_stack_skipnr(chained_entries,
-						  chained_nr_entries);
-			stack_trace_print(chained_entries + skipnr,
+				stack_depot_fetch_into(head, entries,
+						       KMSAN_STACK_DEPTH);
+			skipnr = get_stack_skipnr(entries, chained_nr_entries);
+			stack_trace_print(entries + skipnr,
 					  chained_nr_entries - skipnr, 0);
 			pr_err("\n");
 			continue;
@@ -147,6 +144,13 @@ void kmsan_print_origin(depot_stack_handle_t origin)
 	}
 }
 
+void kmsan_print_origin(depot_stack_handle_t origin)
+{
+	unsigned long entries[KMSAN_STACK_DEPTH];
+
+	kmsan_print_origin_with_buf(origin, entries);
+}
+
 void kmsan_report(depot_stack_handle_t origin, void *address, int size,
 		  int off_first, int off_last, const void __user *user_addr,
 		  enum kmsan_bug_reason reason)
@@ -193,7 +197,7 @@ void kmsan_report(depot_stack_handle_t origin, void *address, int size,
 			  0);
 	pr_err("\n");
 
-	kmsan_print_origin(origin);
+	kmsan_print_origin_with_buf(origin, stack_entries);
 
 	if (size) {
 		pr_err("\n");
-- 
2.43.0


