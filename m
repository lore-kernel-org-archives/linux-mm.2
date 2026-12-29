Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 093CE606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 05:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJhVHV1U
Received: by kanga.kvack.org (Postfix)
	id B67E36B05B0; Tue, 29 Dec 2026 00:41:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3F286B05B3; Tue, 29 Dec 2026 00:41:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2D926B05B4; Tue, 29 Dec 2026 00:41:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 468156B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:41:30 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B6264408CE
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 05:41:29 +0000 (UTC)
X-FDA: 85595923098.19.C582998
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 99E8D80003
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 05:41:27 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XJhVHV1U;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of devnull+i.dz.ax@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+i.dz.ax@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798522887;
	b=1jvcrbwdJlqrY+iQjWImnAnSEzk/roj4EQ/l5GzUFHFZcelqIR5LKGSm1PV/CgPbmbfNv9
	qeM0KEC2hMXE0JP7UL6sAMTuKZkxBwqrpimvl6rMN/+KvMSPA3tM7aW6JPxtovKROIqN9p
	lrQK+v4nywORnM+bcUm6I/jOChQirNs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798522887;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1PZAX6A+EcdvGVB6ctFakq25pBgrtgUzFkNBQn4IQd8=;
	b=FpZY4F6l9l+qtvVEHAi+YFPdRH5rtwlB2BAaGC8t8zrImYQpUf38q+u4HHY6l3xn77eYdO
	FGlMr1vj/JNIAHlAh2hU/DpN/ybJ8uqylrBCLfu9BrI+IJvF0KosCjP5JK/pZAbI3q/t9i
	AWxEWN9oL/PP8y1ivlGU0fE89AFPLBI=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XJhVHV1U;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of devnull+i.dz.ax@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+i.dz.ax@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E90B9443A9;
	Tue, 29 Dec 2026 05:41:26 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798522886;
	b=vHFgSsXoXyIe6YoKnYvoUk+8JKIkCXIs3r7wVll8yZsp4ElJAcCg8spTbofDuSXX5DnC
	 OEFk9sfKCDsJEkhpB+1TNSDfcUP82jGyFX3S2URNhyYFW9uBDVj+vgI/0tAGQ/AW5qVkj
	 TrEE60vEoRYPMIbjPayLeC1I37mDyDmASyt4v5Ci4Pr0Nff9Nk1B5IZrXYKvkPrRv/yj/
	 AUp1h1SqVBIY1kuBhINdOyCeAlDTkSc27DWalNGcAmuLqtZAEPHloFw/NinQ0wvrOG+cF
	 q7yjXWzoLnLZqStFwtYiKIzoltZ/hXv1vUc5xkmu+COoCm0L2uq9/U6Cu1tnkzvPTaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798522886;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1PZAX6A+EcdvGVB6ctFakq25pBgrtgUzFkNBQn4IQd8=;
	b=hoPQmsQSSg+M1qs8VzwdG4Lt4c9trEMr6Zm++p1kNXSxehpwI9ePqsXgh+DyUAbY5e1Z
	 8j4qbKtbgXzmy5loN4kR7hefidSFE3+AEvyEdfp1ve9gyiqdX7yMSJc73F8FX+XFbfBxI
	 Gs0YSE+wQHnXvBv6+OjuYuMdmYVU6vdpW6jrDJk/pJKoy3KOHZXZwV+X0ZyXFMj3eFknG
	 36XejT/UtlF9OG8HoJnz9NWGHJFxQ6jGn1yWOnqLXD2BUPdViEr25Ed18LBAvldRe6gyK
	 xQyPYxGsBZJG1ND4Lp3cciRd+jXmsW5PiUWh6rHhnYuWOgt7UNbKyynlITAkdCYtkDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F2DA1F000DA;
	Tue, 29 Dec 2026 05:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798522886;
	bh=1PZAX6A+EcdvGVB6ctFakq25pBgrtgUzFkNBQn4IQd8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XJhVHV1U8WPy8rCiIxOo204gHkVoM1FXjofT32IMBlR/zRoTcyWhAHpotGOnegSct
	 tkzVohIdN6WQ4GU5upJD4WLUaUqHEpviJVSj87nFCBYcsVy9dbBMSaLTQ3LcJarFJP
	 VYuPz67KODUzbx3ULedZ6RkmSmyNmSlu87Rmm14pDW9pBcNHueg9gRPQ4USM2FAXXl
	 uaC0yCBRLdcYNfm14BAZVBf+iLV7BIYeJ69X+Bn0FrOKyoeVXMxYs6S4kLfXHP5Gq+
	 x0wyvKbnlSaqraQ2R/Z4mSiu2i55ARs56BzblImuQn05wZbHoHKmkqNZd1gCHljb2q
	 NMvoQlvJq5yvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C339D58568;
	Tue, 29 Dec 2026 05:41:25 +0000 (UTC)
From: David Zhuang via B4 Relay <devnull+i.dz.ax@kernel.org>
Date: Mon, 28 Dec 2026 22:41:22 -0700
Subject: [PATCH 2/2] selftests/mm: test soft-dirty after moving a page
 table with mremap()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-mremap-softdirty-v1-2-3c73d5dfbedc@dz.ax>
References: <20261228-mremap-softdirty-v1-0-3c73d5dfbedc@dz.ax>
In-Reply-To: <20261228-mremap-softdirty-v1-0-3c73d5dfbedc@dz.ax>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 David Zhuang <i@dz.ax>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798522884; l=3537;
 i=i@dz.ax; s=20261229; h=from:subject:message-id;
 bh=0PF7xJ+M/VdGU3haJk2iKlwKBp4zNY/0iWlfxQ0TRqQ=;
 b=UTgF/cx2I3DQDWG3J/Q0koQG0OehA/6MVPjOF0JjacWT/2Zhma5HZtmadHqDDZRKzj58usX/A
 4XhH/+CMWp/AU0dKB3vfLSrckPbsMtXnIA1bl1V8sr3PQDalOUyET45
X-Developer-Key: i=i@dz.ax; a=ed25519;
 pk=TtanTREq5cWOG+6e8sZXtulzH2BkVckrxTxQ7i9Wna4=
X-Endpoint-Received: by B4 Relay for i@dz.ax/20261229 with auth_id=2033
X-Original-From: David Zhuang <i@dz.ax>
Reply-To: i@dz.ax
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 99E8D80003
X-Stat-Signature: txet74xq5wiyhf5u4axhmhjgoc7ph1c3
X-Rspam-User:
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798522887-897014
X-HE-Meta: U2FsdGVkX1/oOmEA/o2uONJeZn59S9qK7eg5m93KnGHTjeEbWTbVXz2fgM9Be8H5jaxqrcEEbyduM7MhTsZt74ZEaKJR0VTyJaI0k10avVOXx9XHsaVu3rjWk+8XWr8vSlo7ulVIALziUGrajWfL23C0X1VYk3+lI9oW0P3LTGOqJ/IwbyCQeUtxSCI5hgwJoOf9K89i0h0drJyIDk91w6q7h73iwt0jkQFx9MeAelAcqMQwhutaYCOX86WU3clggTEzoRO/nIaSnAqX51x6NzO0xvkjjlEehcsypkGApjzOjgjMjlwD0sUaP897etecP9W6iQ+sN+MmaqgxvjLypnh4HVRDrQVFiufdlx9sWYv38LE0H2ZBDfLm+J2OrmyH1qA1KVAZeR0XDoXWGTtzVITH63N2+UiNX8QOFL44+8u5+9ppFVqfFLv++Lsgp3x0frxCj4XhETtdx5I8dMOcUrjWYI2o7LUp8FRy6YWvb75qr2fIacgXWHDCtZPd8wCjW+MOQENVbmio5kRxabIOib59bkhNh1LZdFoWwQEoZDaKgVDAd69sQFzwtem6swzE23CO+222UMlicPhF8gK7pvUr1etjiuevD/C0PqpTfSwhR194yBOvZJaH3Ji/sEPfEhbMVgENEGoDmEACFHtLzN6qkerqvW133v1aGE/3BmHtVvCMkAAM9nz6jaUB9irgVzxOOT8Jxyvb4twj5LSEkipEvIK0fsnUHbQ5ysIrAQDB+qEZUHG2Y4dD5fUWyqbPV2TAc+NJevJmdpOp2XilyFfJjFCEbNznnYqyZOcnyGMFss0NhYXP+P/ne2HyYHg9WEIOUx5xyxJaKAa98s+p72oZBnsQZJ94BQXN4mR2cX+gaqFpGaOVW93P5XH9YUjxoE9E2fIbG5X8f/MhPBbE3pe0TANy5ZtNk/rd4W8n57nMwRTllZVYT+PJhVNG2emXUU0P44khl6sZib8djVf
 fuitQ9jm
 ljVmE54h06kesWZ2+J9tjP72LeTaQZfS+yg5CD4FGDNGQ45uLZ0PTGExvkY3trYl25ondF6/cDdL1w8ElXNexxCccp7pmc4XzknUM5hGonwyajDghSjJTijDS+L9C7vr7oe3lQosGWkhu6bR7zqej4XW8HlvBqQENSnZ2ur/8KrGea74rTJo9qUGoA6D/f1cYECyd4cfrI1iDntNIFsMDRs+EsyY2Unoq9745/pHySI8Gnik1RoaMfDnEeAqD0jBVZGzvQPJQZe9xoe2Nsl0UT7TjBsRXi6redIat4uLYP5c+f/whkV51UlvNyboZJ8KdtRb0rCh9WynpJDBlpLXg72NAXol8IxAkdYgPIRKGHjDdSjzjS/nW2+uLik+NyHfqM9PQeXYT9jmX8egX9/PdO+BcxIWXTZfTvFrIsrRXu991brl9BUUpeoQk6shMJp7u2QCK8dyispPYQJyM+q7R1Lr2cN6oySFHPgnJ3F13wkQX4tDuHQ2LcU7O+K7rBXRbohxRS8SQtqgLT2EzaAAP6Kz7i8GsYDRa6Nv8bk0XGQsYOk8519aJ4wm0FkgOHrsXlkd+lXJV6rVNEgNcA2gkdVB29g0wUZ9r/I64h4bESBNZUZTwmVENO83A0apjfeEEQHAhVKfm7XYiArQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: David Zhuang <i@dz.ax>

Move one PMD worth of base pages to a PMD-aligned address, with and without
MREMAP_DONTUNMAP, and check that every moved page is reported as
soft-dirty. In both cases mremap() can move the page table as a whole.

Also move the same range to an address that is not PMD-aligned. That
forces mremap() to move the PTEs one by one and serves as a control.

Without the preceding fix, the two aligned cases fail with none of the
moved pages reported, and the control passes.

This test was written with the help of AI coding assistants (Claude Code
among them).

Signed-off-by: David Zhuang <i@dz.ax>
---
 tools/testing/selftests/mm/soft-dirty.c | 54 ++++++++++++++++++++++++++++++++-
 1 file changed, 53 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/mm/soft-dirty.c b/tools/testing/selftests/mm/soft-dirty.c
index f9fdf0298..0d3ee7c9e 100644
--- a/tools/testing/selftests/mm/soft-dirty.c
+++ b/tools/testing/selftests/mm/soft-dirty.c
@@ -312,6 +312,54 @@ static void test_merge(int pagemap_fd, int pagesize)
 	munmap(map, 2 * pagesize);
 }
 
+/*
+ * When source and destination are both PMD-aligned, mremap() can move a whole
+ * page table without walking its PTEs. The moved pages must still be reported
+ * soft-dirty, just like when the PTEs are moved one by one.
+ */
+static void test_mremap(int pagemap_fd, int pagesize, int flags, int offset,
+			const char *name)
+{
+	const size_t len = pmd_psize();
+	char *area, *src, *dst;
+	size_t i, nr_dirty = 0;
+
+	if (!len) {
+		ksft_test_result_skip("Test %s %s\n", __func__, name);
+		return;
+	}
+
+	/* Leave room to align src, and a gap between src and dst. */
+	area = mmap(NULL, 4 * len, PROT_READ | PROT_WRITE,
+		    MAP_ANON | MAP_PRIVATE, -1, 0);
+	if (area == MAP_FAILED)
+		ksft_exit_fail_msg("mmap failed\n");
+	src = (char *)(((uintptr_t)area + len - 1) & ~(len - 1));
+	dst = src + 2 * len + offset;
+
+	/* A PMD-mapped THP is moved differently, so use base pages. */
+	if (madvise(src, len, MADV_NOHUGEPAGE))
+		ksft_exit_fail_msg("madvise failed\n");
+	memset(src, 1, len);
+
+	/* This will clear VM_SOFTDIRTY too. */
+	clear_softdirty();
+
+	if (mremap(src, len, len, MREMAP_FIXED | MREMAP_MAYMOVE | flags,
+		   dst) == MAP_FAILED)
+		ksft_exit_fail_msg("mremap failed\n");
+
+	for (i = 0; i < len; i += pagesize)
+		nr_dirty += pagemap_is_softdirty(pagemap_fd, dst + i);
+
+	ksft_print_msg("%zu of %zu moved pages are soft-dirty\n",
+		       nr_dirty, len / pagesize);
+	ksft_test_result(nr_dirty == len / pagesize, "Test %s %s\n",
+			 __func__, name);
+
+	munmap(area, 4 * len);
+}
+
 static void test_mprotect_anon(int pagemap_fd, int pagesize)
 {
 	test_mprotect(pagemap_fd, pagesize, true);
@@ -332,7 +380,7 @@ int main(int argc, char **argv)
 	if (!softdirty_supported())
 		ksft_exit_skip("soft-dirty is not support\n");
 
-	ksft_set_plan(19);
+	ksft_set_plan(22);
 	pagemap_fd = open(PAGEMAP_FILE_PATH, O_RDONLY);
 	if (pagemap_fd < 0)
 		ksft_exit_fail_msg("Failed to open %s\n", PAGEMAP_FILE_PATH);
@@ -345,6 +393,10 @@ int main(int argc, char **argv)
 	test_mprotect_anon(pagemap_fd, pagesize);
 	test_mprotect_file(pagemap_fd, pagesize);
 	test_merge(pagemap_fd, pagesize);
+	test_mremap(pagemap_fd, pagesize, 0, 0, "PMD-aligned");
+	test_mremap(pagemap_fd, pagesize, MREMAP_DONTUNMAP, 0,
+		    "PMD-aligned, MREMAP_DONTUNMAP");
+	test_mremap(pagemap_fd, pagesize, 0, pagesize, "not PMD-aligned");
 
 	close(pagemap_fd);
 

-- 
2.47.3



