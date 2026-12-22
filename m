Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4319D606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bBcBS1dS
Received: by kanga.kvack.org (Postfix)
	id D7AD76B05B8; Tue, 22 Dec 2026 11:25:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D2B6F6B05B9; Tue, 22 Dec 2026 11:25:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF3346B05BA; Tue, 22 Dec 2026 11:25:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4D7AA6B05B8
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:25:04 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B39E1A9CC1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:03 +0000 (UTC)
X-FDA: 85572143286.20.297E4AB
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf03.hostedemail.com (Postfix) with ESMTP id D575620019
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:01 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=bBcBS1dS;
	dmarc=none;
	spf=none (imf03.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.128.50) smtp.mailfrom=matt@readmodwrite.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797956701;
	b=q2UKAbKr6D4mYRNzIQfSW+PM0/3Fr3tnrOhCNo8UAOFrcbZzftUq+qqeqQLgTRg+137HHW
	vgacJK8p5f4Tv8TDeEhSky8UNvPN0oq0GufHTWQmjpo4M/Pd3JEuEWhctvIfwLV19AbpgL
	HnHBYWtRHRTJsA1rTe00oiLRX2WZ7hI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797956701;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QRPb1bdPEJaSuViM8MiNbfK3TSX7/6vAYykVhh9RMZs=;
	b=L0k3m88dROaNPeyE8AHfDSi87WcAXGpoeE9/pHvAIXlSHttBoWzLbDDpicxJvpq0gaROe3
	RCK/qSlnOpNgalrBUoa0Pnzvw+L0spzxWszR4o4j4dGA2JB40mmSlJat2iU4yeQXINUHOC
	1XkiPF7M45mB7lQfz3LNTzc5KU2/Db0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=bBcBS1dS;
	dmarc=none;
	spf=none (imf03.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.128.50) smtp.mailfrom=matt@readmodwrite.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so7516965e9.2
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956700; x=1798561500; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QRPb1bdPEJaSuViM8MiNbfK3TSX7/6vAYykVhh9RMZs=;
        b=bBcBS1dS7zJGsZxPY0mTi3T/pR7DOWvXvBmlZrcEBikNO4EdghH3y4L8Gg4RTIVu90
         jabc4mldX/WwYVMmM+b7YMT88Cbev0ueg8p+asGx1DXdulWSF5BG4l9XjIJtonEu63pC
         Yna8sjPKi3Amx/WQC5kkxTwKA/bvLn2lNkNPVBNK3GlzWwLeR5nq2mU7OZ44j0TsWw/u
         gVBRw3GIsMzq3r6/NDPTqFUvhHc4wlpzL2F6/zsKWc3B7yQnE2sV4PF28ZtzV1W1o0U+
         ztr8Oirj6ivmsmFhKInwb1LLitc41pkHNSIlENZXRnMFOa0AwLcfaRFi3ROPimcVhf0u
         CFkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956700; x=1798561500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QRPb1bdPEJaSuViM8MiNbfK3TSX7/6vAYykVhh9RMZs=;
        b=iGhzAWQwbvtaGD7LS0IiLBUvPIUgtQcyO8k5FsTWU16bzZYIsB2dbzsXpLIf0dyzM+
         nWzWVEC3wMAyQRLRUo7UQO9GQbyP9Cl9E9RgesE6PF0KH80FSH5GoppAKSRWyEV6mXvk
         KEST9/K0zsgHNIQ14jaxVV1BqRn5qVYdT2Xue3k2bZRi8a/UMDzMyKMotFhuEpQdKOqN
         b/aybXW69G20NpVQ9KUZN4/IUskUXKK44a01WqocCYlX5G2R/vB/0AGbqoC7Rqg9cJDP
         AA1B/M687+oIYAFf6h0hvaP9sKvSOF0eZF1USMYhyQvcGKhgu7f8PxuE6YQvodf0LMm6
         4uVQ==
X-Forwarded-Encrypted: i=1; AL+hErErQYCzz3UCJRyhkMGcYrTbLxEZn26MNbgwKHzJ2Bg3uNqCod4kARuj1enh1OL107hSC+HE/D00HA==@kvack.org
X-Gm-Message-State: AB4q+uH3VZkegrW3vijjZ/94NjYuTfBLNoP1pIU8jI39Yhbe5UC9Zj68
	MyvxFq/ZSbiwt/4JaFt5e4FSMnT13+p0XKvO8w6VkWsWa6Gk9MgWGBjmzCH28RgQz5Q=
X-Gm-Gg: AZFdTZckSBNWBZNOt1Z0p0rPPR2l7qlPgNqqcwBu38NvX0kc3ZExFQbMqcCi7ROte67
	9hYPm8dKkXm7/FzvZaQXn+gRycSmzbK2GP+Uufzr4cALtLdrY9WMZeJecLL99uAQwMyUAT0Xr84
	2CSG4cWLGL4s7NFO95WKixc+BnfVAEii1ELwKfs13+BvwxthVFcgtD6oGdIVn67Jxr5ckiVzpOu
	65S/oiZbEN/ZtxFtDWMjLXcqMM0CwLOK5wiwibTwYmQ+mbKh7luwM+jziGWleCsfe9Mb4yqgMSZ
	tZRf+TqlvqsUnlclSKZlc4WNCz7fCTAro+WhxyqYqmNJY78758OHzJbwDq3AsWqdnbAtrOkt21e
	JJ77kufeb9CEPS85ek5Lux6pkt9ovm24BrSoFQVisAOtT7Sx5lKJ3DCzNh6IJcD0CMT8E1TqEGN
	V/H6WEOoVTW0hmeEQqvuqc0gPMAl+TPuYe3KjAhZdaJJsDvNtYeaXs+iPSGcTf09t2YjClG96sQ
	HtbrETdfoWZBZyOkLctJL6wIFs3RMh9+H4nweKmp1LrkIRPQjNIYUTyjdSV0Z6Id8cOpg8/7yXU
	OBZz9ZiqvSNlXlwGWa6VluAlY6KVj1DWJdzZxhgvMn6va/HWjQYa08L4LlotXqk1ntwf/FK24Ri
	YQA==
X-Received: by 2002:a05:600c:c4a7:b0:4bc:3081:996 with SMTP id 5b1f17b1804b1-4bdcf8b9130mr50537595e9.25.1797956700144;
        Tue, 22 Dec 2026 08:25:00 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.24.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:24:59 -0800 (PST)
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
Subject: [PATCH v6 04/10] kmsan: use stack_depot_fetch_into() for origin reports
Date: Tue, 22 Dec 2026 16:24:45 +0000
Message-ID: <20261222162451.986282-5-matt@readmodwrite.com>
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
X-Stat-Signature: sepy3wmiykqt15jfqj3u5gfwfm3kem3x
X-Rspamd-Queue-Id: D575620019
X-HE-Tag: 1797956701-112391
X-HE-Meta: U2FsdGVkX1+vW4GXLA5KddocMSGITJfVkeA0p9rp2YSlxuwERXwI3HtPAw38T322sVltJIGcvGiGh/rVMuPPGZ7KUujummR4/DxgdpZp37OxknP682nn1UnCDSNa0pb1CJiQjo7diB1eLT1kDcxPbhkGtriQyq8Wm/Ht6yFTBJ1mj/e5bCFy5Or+c4DeGvdE+BhzdDHEY8/l6b8UUh+Bu95AfVhJFM6B1HoCOfvKPGNbpFjOArEHi296j3UB+kyQ9CSgsYPE84XE+Q7nOrEkAGCVxmxDbfPT7lNlgWma4T+9d4qS/RnnhTAdA3D93gFae1EtjJgW7Pmj3tAv0tSHDYbjOTAtS3xCb9r95kZLKh1sBpMQngrMtaE9vIdf4f/knOgs6syTzPl3L+joXkyyq3q/YnTZfF9i9hNyVmIROMOv2cXqePSVHNB0prmDNODiSVzfMnh99S+HtIse/YNXHjQENih1d9k2Twb1lyFyxL5VfB1+nD7FRo+FolHrngFvqwLzvr1q9h7ffRWRJauCMhpnytn3fZ029Ud+7RxgKjF67hrdmgQFJ/NVlZeCCayPechcty+W5Giw2gRyOMHSZ664ph8y+SgNjzWWn6YXUtgaJgAmRM5R/XGY0Cl0yWtgRorLEskr333k5x0zYv860rL3Dm3ozNytl+a7O3WtwTUa9TwJ2OCnzL1/3tOSxkyKm+9t01yGK+Vci9CytFQEcHKURkVqSbd6NwfT5ajkcqJOQy1/RDqWL5mR/XDk24Z3xfi22wdFOAx/4wI/6uugNJET1vb+zDvc7HCxpUvjC0emThbV44F2+mKy8n6eb5tGuHenp5fiiATczki0lfjIFZIPkxiik8gOilhGfx3G1RvkQ2JGNtT33uhTEzDTl8BLh6GyGiF7DgycOH9S+4iou3eYTfFl0Wi5lp1M1MSFLiLSTpu+iL+KAi5fC5DSgugybNTJHMEHNfb0YllWT5W
 SRS1F7WT
 RABxOu6v3SSSNFjE0P6z+6h4QhflnTtnCngzEPR6cpofLC5KT1lvi87obSXtd3ARBYs7TK7u+8JUOnJ+FqdeLy8dVxg4L/PN+ClcT4YTnQUh1xicL/Ic2orIOOWpuV6W9PZSc9uSZyGI60k8I1PNgNlc7RgiFzm4viBiUMduDoeqI+To95p1Vr260QguyvOclDY2hNwm39tYOvL4MRPO2FDhJmNN7c3E1yeazZhPSiQid3Red4KIXkmZ/V82s2tvKLa5yTG8Wgmp1ZpyqYXR+2aqNGR1y8y7RbLdta9pTos+vj18Wz3s6TKc5fiS1ArQiAWYsLL1yz2bpw4Ribr/6RrCR4AFYlHoimlmhTutlRURvJBUo0ABYFSSQdQUizlOzwgoc3Hz3f+RtTktuk+OgsKCxdW4hvITOrA1I6TK8QD5F8Lr/dbupW3hJuxejJ3HWL/Bj06QhWBnm756Qz3rRIAP8EH0jmeP/j8qb5WGXV6k3GJdFIMIjnCRgVD5lrH0VE7HXEaSVAYbG2emPjoJVh1TmL707JGFgZK/BMwJx7ViwQTCkZwi+3ZfA6LvxMl/4YrasJBMALD9MZK+NpPHku4OQfVO/2klqi5AemdCWhJNJ4nv4ZA1GbxZpWvr7eGkM9Dp9a7s65wSyYVrUIuVBTqHoUs5jixfH2R9Z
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
[mfleming: reworded for compressed frames, pass the buffer size to
 kmsan_print_origin_with_buf()]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
---
 mm/kmsan/kmsan_test.c |  4 ++--
 mm/kmsan/report.c     | 29 +++++++++++++++++------------
 2 files changed, 19 insertions(+), 14 deletions(-)

diff --git a/mm/kmsan/kmsan_test.c b/mm/kmsan/kmsan_test.c
index 31f47cc4dab40..7c04e4b21873d 100644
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
index d6853ce089541..3cedaa0afddc1 100644
--- a/mm/kmsan/report.c
+++ b/mm/kmsan/report.c
@@ -83,9 +83,10 @@ static char *pretty_descr(char *descr)
 	return report_local_descr;
 }
 
-void kmsan_print_origin(depot_stack_handle_t origin)
+static void kmsan_print_origin_with_buf(depot_stack_handle_t origin,
+					unsigned long *entries,
+					unsigned int max_entries)
 {
-	unsigned long *entries = NULL, *chained_entries = NULL;
 	unsigned int nr_entries, chained_nr_entries, skipnr;
 	void *pc1 = NULL, *pc2 = NULL;
 	depot_stack_handle_t head;
@@ -97,7 +98,8 @@ void kmsan_print_origin(depot_stack_handle_t origin)
 		return;
 
 	while (true) {
-		nr_entries = stack_depot_fetch(origin, &entries);
+		nr_entries =
+			stack_depot_fetch_into(origin, entries, max_entries);
 		depth = kmsan_depth_from_eb(stack_depot_get_extra_bits(origin));
 		magic = nr_entries ? entries[0] : 0;
 		if ((nr_entries == 4) && (magic == KMSAN_ALLOCA_MAGIC_ORIGIN)) {
@@ -123,14 +125,10 @@ void kmsan_print_origin(depot_stack_handle_t origin)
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
+						       max_entries);
+			skipnr = get_stack_skipnr(entries, chained_nr_entries);
+			stack_trace_print(entries + skipnr,
 					  chained_nr_entries - skipnr, 0);
 			pr_err("\n");
 			continue;
@@ -147,6 +145,13 @@ void kmsan_print_origin(depot_stack_handle_t origin)
 	}
 }
 
+void kmsan_print_origin(depot_stack_handle_t origin)
+{
+	unsigned long entries[KMSAN_STACK_DEPTH];
+
+	kmsan_print_origin_with_buf(origin, entries, KMSAN_STACK_DEPTH);
+}
+
 void kmsan_report(depot_stack_handle_t origin, void *address, int size,
 		  int off_first, int off_last, const void __user *user_addr,
 		  enum kmsan_bug_reason reason)
@@ -193,7 +198,7 @@ void kmsan_report(depot_stack_handle_t origin, void *address, int size,
 			  0);
 	pr_err("\n");
 
-	kmsan_print_origin(origin);
+	kmsan_print_origin_with_buf(origin, stack_entries, KMSAN_STACK_DEPTH);
 
 	if (size) {
 		pr_err("\n");
-- 
2.43.0


