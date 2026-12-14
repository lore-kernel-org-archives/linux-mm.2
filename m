Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0324C606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxLuuqU6
Received: by kanga.kvack.org (Postfix)
	id AE6516B05B8; Sun, 13 Dec 2026 21:56:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A69CC6B05BD; Sun, 13 Dec 2026 21:56:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 826F46B05B8; Sun, 13 Dec 2026 21:56:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 380AF6B05BA
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:22 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A6397A8113
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:21 +0000 (UTC)
X-FDA: 85541074962.22.C101094
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 99D24140005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:19 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UxLuuqU6;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216979;
	b=7aXRquq/mTwHdj+LJ2ljvA1LubPagvjBqKCQGb6GztKFtK6Q/0pXA2tTJv5AXCZf0xAM0p
	yCtZLya4Vo8GsAZxkXsnqAfUjvawflYeh/5gN1JNEqjYJ6zMDLFCrKFWGfJLEJJmF6qtF9
	1Llx4KkHp+JaeAF5Zr9B+iXxT6rf3p4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216979;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+pgFatmFjy4oPPPd5xn6TQ5y8cTQMpBYlR2Rq/jNwEw=;
	b=mcxw4sf9MGpxvwUnfp44W2F+OE3M0H3R5TuXQu8jrOBPBp6dRpchht+NnAhE69acNFkbVV
	f815m2/6WrGHRGsgeqwD44vQ9yQDfaR5SvFZHabKaZ84L7IzLapEg9tz9uFXftnpEyQJTN
	S1E6rVFoaX5ZP1yKiZZIxpPWCoKh93E=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UxLuuqU6;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6CEB461915;
	Mon, 14 Dec 2026 02:56:19 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216979;
	b=p6gqfHxGgji/qXpg2AvFO6EgdmD55qKn/acxqzFtWLb4wJRNb71wiJx6eqwwnqLQrquQ
	 lsjkAk0cszXxJWR8y90bWAFlQiujoyqlBbmQkDWRKjg9+bwBUMOgMseGlnIGe1TYC8vDL
	 sDUvP/pViOYW6dzr1ctDrqJjc6I5a1aXQe6D98y1jmVIhBh3L+vnbzqBnDd+iBlXmpqmk
	 848pTtz+0Q/GaD8qtNleXkFJh2ujE7qPxdR6gBTwsXlaay/Ziacj0O9Tbtsi/odHJhUTo
	 qulGvd2cPl50/kg0NXy1WD7209kovxQYKWjK6yTFHrt/flPlb+Fhel8wKvdIjfpW1fQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216979;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+pgFatmFjy4oPPPd5xn6TQ5y8cTQMpBYlR2Rq/jNwEw=;
	b=n+YAOC+gX2X4ht0VVFjVS/+XLDPamLP/c0zFH+JlaDC7qW0OeovB4ElYYyhfPxp2NajI
	 9xNUOCon8/Og4dGGN4tz+UT4t03lM3BLazGQD8x+TIFjIyCNXMEB2mrIXcy2LLAAFf/Lw
	 teosMWtHbWWygTYUymC5vkTEt28nK34Gm9SpNdOg6/4J5FgMWuhOW3EZt6nuf7WJwpvzy
	 FIF9SOKXDqomBQbAwm3m7eJJszjBLLTV+d/wTSWtcsDUPNZrG2g/iKwvzmn5kEiiQgMVT
	 1TU50/abavqArbm8oWIslqTDjXQlWou+IyyGcoy8iXO4GN4wPenTNZvABmoG6HuKfIw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C15661F0157A;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216979;
	bh=+pgFatmFjy4oPPPd5xn6TQ5y8cTQMpBYlR2Rq/jNwEw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UxLuuqU6/VftNx589cFAEFpDpyGgR3J13obdjcCpeSsmMEl7h86kzyijMSV/Z9HOM
	 PeYQD2DGMO8ORf39iK98CMYuR1BFVEZDVOXjyppk3DaQXLzSWkfb1ccT+l5pVloPUy
	 2QGfj+zO6b8F/WB+HTgSGQRJdXQMP43o89LW85P6T6M3q5I8i5KmnBCPxdEbQ1ZNMJ
	 9BGSpXfCoQ2G+sCyDOgZo0qgAVBhNkl/JHuvNeEpdMT1U8fmOqJq5T0xPonHyHCYXI
	 sGjXcXEzYFnqEoPSebWeOfEWppZV7VjhCuNC5aAKKgqbbgFuG118FXHv46S/UisFv+
	 RPjrL4njBVFww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 019A4538B8;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:15 -0800
Subject: [PATCH RFC 14/21] selftests/mm: add global-OOM unreserved
 allocation HugeTLB test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-14-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
In-Reply-To: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>, 
 Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>, 
 Gregory Price <gourry@gourry.net>, Hanxiang Xu <xuhx@hust.edu.cn>, 
 Hongfu Li <lihongfu@kylinos.cn>, Jianyue Wu <wujianyue000@gmail.com>, 
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Josef Bacik <josef@toxicpanda.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kaitao Cheng <kaitao.cheng@linux.dev>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Lance Yang <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>, 
 Usama Arif <usama.arif@linux.dev>, Wupeng Ma <mawupeng1@huawei.com>, 
 Zhao Li <enderaoelyther@gmail.com>, Ackerley Tng <ackerleytng@google.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=4339;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=47CShkJE2l+XlrYCkkv6Zol4tLDUH1XeecNFJdU0tq0=;
 b=R0Sp24tZ/5QThG8swEgamEXfzNM5dluGZJsOQBQN0f5FXh3TqMn165Ke1HzRsE9L5O91TKwd+
 CtiEpXjcmQQDOCSp4Hp6KabpqX3fKqAHqS3+E3T87DoqSAHoc3QdV1V
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 6t9jdh3yssjkpiss3e4esmse9nc8biwt
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 99D24140005
X-Rspamd-Server: rspam07
X-HE-Tag: 1797216979-58340
X-HE-Meta: U2FsdGVkX1+IRmXFmP7Bzkrskf/PTTRw1FfQ0EAUejGA6dpoktZ/Jaq6O2qJoyFj8GeYERUFbxPfrwA2D2zHzBY3SxJiH8guBB8WW09NNNOSYolLeU2mDjaCpcKK8FvPsHTv2keBp1SUHpbhbtVBxq6F2hZzxOBYmZxl0kvpzQ5QRqLiKvkwWtT4t4G1/hyBZUi5J25UWVHBekpR/w+nnQ7TXCVpxRz+slCUJ/qBjzWBoMTlsALp7+3eUc++yuU/dqs7W1pti4xmYqLY2R2huX+IKylhW9fUwqy7WTu2SfbmTP11tIRrjQKkmEMUOuYvTRQOZab4t9qtvYr6IMN6/g0kFhm0YVYpOpuUAKYeM4wGCWOQdO9iVJSVHkXMlY7no3gu78GkKUZ+48pOjKTF1uqdxJkn+06Z3TTitaljfNiR67G7yvOkJb71w+3JuACtTVXXQpDfvExI64OVH7lmbggkP3x2FOB3Ob44oi5n3Oy+nuwvySk9lM6asnO/dxlX2zPKKqYuF4bU2dy2ZaGV7xti3G+Z1aHapvaDAIMqaH+vGQ47FhnkLQT/HHq170mt0dzbH6eWHDRSq6erJNJQo0dPkBEkXmUMFpAGQBsVkSD4U0TnZizQP+jerKQnPU++2Iz863JDhPkrByx1DrYL2VJBtkEwEXkibJurvgJ9BdMpj6CaPwrnV+mfx7kyhwDRxyhr4KwmKgD567LsxPssNaaxOODr4tu8xYSkUFBvMSJhZrN/4caZpkO83NYDS5vv3rpukswMNgjNxn2RfkiQsj9nFG/eM1nZJxVq8Iy/RtjEY/zVqEV/Uo948TEUrL73H6BQuED6oRZ1oAUPFigOm655Dji2bpWkzeg10+exDJaxtzrnc5mtHaSPaIgbfPZmxkcclTGVwldYx1UGDrWK5i+0o3dxsQ9AZTaNnR7KTKJs4HC345DdwxEChISHNze0kjBG0Cnew+V9xA7kQhd
 hjr9Sxx7
 qnXSYtuJfW4VNW0ooFeR09XOUYuF5GwOHRBIZ2RH9i0yKGcBpsVtbtZ8EzNQUzeYxzkp4L2VwP5E5ZsV3a4QvGgglKSJepfzZJ8MSUNiuAAV+9MF/xLCEhuQkWpc0RcdwwxJyT2o92uM6ZD/kiM1jk8lnJIdBinHgOgRzkkH+NaYzAt1afB6GkCS6WusZqSuKrCBRvXZvggE1cqVq8rPHx0DPr6fmhcy94H3j3CEUCXkZCDI3I3A+pvtmAMgLpvWN1UI3ZQqemtIRaZKhKMVoxMtsTCE63MQkfSstJZsWPQqNkBuH51D63WJgl3Mjm4ea5D1A2Dk17/wiOkMsi1ZIGutJRnGEcSh0cgGSRJpMY/ipWblGb7edA1FzwbDzVPBxRzqCfaCSLgIjAr9RDi4zgA/MzgqjNrkcUfGJ3r0F+MOP51YeHE9iWmHuLlsfaoM8Kt8tjCzlOEYNUVexKUDChcGzO07b/W3CtVzdSLNLDQAyt+3XrOT+z/XBgVp+taL8fFBAq+VCv2uK3DD4g7flF09+oJ7oUM2JXQaoYSllYwcF8XCSokHWFy/TvPoOWXIebVOHZt7ftqpUdlnKSFegqMZt3xqIMw0J/e35AKm3OFGpaBu/ZowTMg2nh6tBQ52A12swGGxb/1rwPi/EwNMEx60gTG7/r8rVIGUPmteGW6DnE1HpuDPWy3AogN86FDWrlbso8WAaVYygh5xmi4FAV7WxlQiJegllMN6tKO0hmJgASJlEug/WdTE7UGxgCJro9ivXxFjKOH5YcPozIH8/pj90cq9ypcpptuqA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

When an unreserved allocation runs on a subpool with a maximum size
limit and no remaining minimum-size reserves, the subpool usage count
is incremented before attempting global hugepage allocation. If the
global pool is exhausted and allocation fails, the error path skips
returning that subpool usage charge, leaking subpool quota on every
failed allocation.

The existing unreserved OOM test only fills up to the smaller of the
subpool ceiling and the global pool, so subpools with a maximum limit
below the global pool size fail at the subpool check and never reach
the global allocation failure path.

Add a test across all five subpool variants that drains any subpool
minimum reserve floor, exhausts all remaining global hugepages outside
the subpool while keeping subpool usage below its maximum limit, and
verifies that a failing unreserved allocation leaves subpool quota and
global accounting unchanged.

Suggested-by: Zhao Li <enderaoelyther@gmail.com>
Suggested-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://lore.kernel.org/all/20260428113037.88766-2-enderaoelyther@gmail.com/
Link: https://lore.kernel.org/all/20260515202902.461539-1-devnexen@gmail.com/
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 63 ++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 45ec8d4890c9a..4ed0f4b184e92 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -12,6 +12,7 @@
 #include <stddef.h>
 #include <stdlib.h>
 #include <string.h>
+#include <sys/mman.h>
 #include <sys/stat.h>
 #include <sys/vfs.h>
 #include <unistd.h>
@@ -662,4 +663,66 @@ TEST_F(accounting, unreserved_alloc_oom)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test unreserved allocation failing due to global HugeTLB exhaustion while
+ * the subpool still has quota available (used_hpages < max_hpages) and its
+ * minimum reserve floor is already drained. On failure, alloc_hugetlb_folio()
+ * must undo the subpool usage charge taken before global allocation failed.
+ */
+TEST_F(accounting, unreserved_alloc_global_oom)
+{
+	long floor = variant->min_hpages > 0 ? variant->min_hpages : 0;
+	long outside_pages = TEST_NR_HUGEPAGES - floor;
+	size_t outside_len;
+	void *outside;
+
+	ASSERT_EQ(kernel_mount_subpool(&self->ksys, variant->min_hpages,
+				       variant->max_hpages), 0);
+	ASSERT_EQ(action_create_subpool(&self->sys, variant->min_hpages,
+					variant->max_hpages), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_create_resv_map(&self->ksys), 0);
+	ASSERT_EQ(action_create_resv_map(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Drain subpool min_size reserves so the next alloc needs global. */
+	if (floor > 0) {
+		ASSERT_EQ(kernel_allocate_unreserved_pages(&self->ksys, floor),
+			  0);
+		ASSERT_EQ(action_allocate_unreserved_pages(&self->sys, floor),
+			  0);
+		ASSERT_KERNEL_MATCHES_MODEL();
+	}
+
+	/* Exhaust all remaining global hugepages outside the subpool. */
+	outside_len = (size_t)outside_pages * self->hpage_size;
+	outside = mmap(NULL, outside_len, PROT_READ | PROT_WRITE,
+		       MAP_PRIVATE | MAP_ANONYMOUS | MAP_HUGETLB, -1, 0);
+	ASSERT_NE(outside, MAP_FAILED);
+
+	/*
+	 * Subpool quota still has room (used_hpages < max_hpages), so
+	 * hugepage_subpool_get_pages() succeeds and global allocation fails.
+	 */
+	ASSERT_EQ(kernel_allocate_unreserved_pages(&self->ksys, 1), -ENOSPC);
+
+	ASSERT_EQ(munmap(outside, outside_len), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	if (floor > 0) {
+		ASSERT_EQ(kernel_free_pages(&self->ksys, floor), 0);
+		ASSERT_EQ(action_free_pages(&self->sys, floor), 0);
+		ASSERT_KERNEL_MATCHES_MODEL();
+	}
+
+	ASSERT_EQ(kernel_destroy_resv_map(&self->ksys), 0);
+	ASSERT_EQ(action_destroy_resv_map(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_umount_subpool(&self->ksys), 0);
+	ASSERT_EQ(action_remove_subpool(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+}
+
 TEST_HARNESS_MAIN

-- 
2.56.1.987.g2ec0ab4260-goog



