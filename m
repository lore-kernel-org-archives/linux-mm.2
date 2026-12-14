Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E889606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CicgVOkC
Received: by kanga.kvack.org (Postfix)
	id 11C456B05BE; Sun, 13 Dec 2026 21:56:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 07EB76B05BF; Sun, 13 Dec 2026 21:56:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E11F76B05C1; Sun, 13 Dec 2026 21:56:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 442516B05BF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:23 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C569F80243
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:22 +0000 (UTC)
X-FDA: 85541075004.11.B1BB8AE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id B8B0D180004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:20 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CicgVOkC;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216980;
	b=Wz2/FC3UPcdlBzSlGqMEOUHD2rGqx1vqDalzT6YH+556o/l5Nndea69qAxOxMnZCiHVIWw
	YrIvO5fz3h9rgzoGdcoH4m8sMOhAsiyQuADrXZmbUVFK2KTmISQXcvgOHGhMzsjiF9kNKK
	/CDrEVXq2GCJhXUJ6lWW9JFzmp5oxn0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216980;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0zFNV2oNyV2Jsys+eq1/l4JEt6gQGsV9wL18c8ZaIxI=;
	b=T4g9MbSaBqQH1xuyh99d4L63JuObxX687AUavq3HSZYqd1tpjVwjbnVIuvZknysValk2wt
	onpbatyaYCIuDA/rMBahgfZ9lOdJFhZeezT/btkV+zF0AFRGxextGYYvY7ujrpfJembhUf
	W48SFdSGW68OBWymoWHcW6E3Sb8y+Go=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CicgVOkC;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D6D861C65;
	Mon, 14 Dec 2026 02:56:20 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216980;
	b=vxz+0dI9aqtFCccRnl6zgdVVL1wHbFPp1s/XIsEBw/vBj6cnUU184ef5tFg60oVcMdGJ
	 HTgjpJjZ8l7QAmCxRSkFGHIP4zLauYy8qkJJF4HsurWe42eRooprdApBXSTMDeK+8LFwv
	 SAlPBQ9kFCvJDDcToMDGVyedj1XCtJAXyjiwjQo+Bd65Uv80SUPCcPy0O7LxQBmJ7gSxH
	 f/pseiX5lgvgY8dYh0UcY0R3cqVJ4LJaQ8Q60UShwFqd6PkF1FFlMy2bQrcb+5Hj0jSIJ
	 CNNToWGHLFlh6fizarluMThJuW1os2iBv1xDmbTrbedPZDWfCF8wRiYAVXwJpMYGL2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216980;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0zFNV2oNyV2Jsys+eq1/l4JEt6gQGsV9wL18c8ZaIxI=;
	b=mPUKUrr7Pizmcl1rV7tr1tM7z0sOUiQpPxJGGe1/Yvqw435pBv5fdYC19IDBJiln9sZa
	 LcIyV6Ipk2xasUjLNkW0wlIA7x1dLKEcfCZHGCuVZTWzfhK96Khk5hnyHsXGQJEQU/lDw
	 iNvz1Oz2NaFW2fwL/+kHfq/F9kxCQrXX5i0hn23hDNu3bVZezyLJ70i+XygwiXb1CxYtI
	 ev/8Qs+Rr5TLiwPQ0ppj6zBmvw0jYjYaEP+jIs0P/hP0lKL/YNsEXyJAkCSttARaXrHVP
	 XHOD1t1FfZwlHvjjECrpBLVhtYLmGkScjJ7Bw1MC6ltERwffGZh1UqMvlISdhfe2M1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5ABCB1F0180F;
	Mon, 14 Dec 2026 02:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216980;
	bh=0zFNV2oNyV2Jsys+eq1/l4JEt6gQGsV9wL18c8ZaIxI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CicgVOkCyBvkuIeMwlVTM3p1tUv0UL13Wnq4RNXPKziQh0AUUOVGOcOZ1PgepQj+k
	 vz2zwACwcGMSwBldnf3JWTj/jBcMVPg6ggCymtr/ciz0CSD0wG+9vekqLLHcXkHyw5
	 bcTl/nk9MXodB4CcDAM8PuXKxYJNSnhRd75FqakJGjsS+GD/l78aLCvT+HOnp4Mebl
	 SQZVxhwdJkvFXqnmHUTvraEuWUThaM/gsPbk4LKaAUicjwMH3nZh5UPJOaM80NwdV7
	 mSJuM0gnxa+Zu64CbHo+csuZz2w3YNY9HG2RTqp/1UcgrNEWbYU3O0lo4FattAa/4u
	 qgQGbznX0szdw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 45081538CE;
	Mon, 14 Dec 2026 02:56:15 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:21 -0800
Subject: [PATCH RFC 20/21] selftests/mm: add private unreserved allocation
 rollback HugeTLB test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-20-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=4747;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=l5mdKLXOj4/j22ADxnkTAnt3POfX/2hiDB5MPSvi2PA=;
 b=jBLYkhg30L5hOsvWCQzDV4D0Eg1Z2XsQgrvlFAhhKgO2DihY+mULinMIf9WNAHfH+mvFD1bvb
 6xE21BaA2jyDkwsb5BVMzC3kg4YOytsGZ5bvBoMCgzjNkJy4HIBaO7D
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: B8B0D180004
X-Stat-Signature: 41qbnkc81ez8e6mqow68t59tk5gi77e3
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797216980-677676
X-HE-Meta: U2FsdGVkX19HT/67RslFukfDsMnpFbM4Z3C9qy/kxMz2nyxD/B8WILBzY9ks+jKmJkjRQ0dgaYttNI2rzPdnNpxq0OK3BNzQ5o+i7YRcbQpzemfAYibduOOpZFiE5ITrn9jWKlf2xymggqiIlpSrz/chJkeKiRAdvOJ4flodrlPcHvWLxkoyhM0EVI6l9J07+ycozRKW603jwMl84X2hy3wTDiIof5e79mZvwlCGrzuy22HWct5N39Z15P27kp6c5m+2yuHl0qRHRJjU0v17epAkF/JBdVfttEf4vapALdZSxsAze1X8VFJ5/oYaePX5z5O82uZmKLDtnBDqZN3o9mAwWMWrytynWclDYKXZmZ7tQC1Yalw+ocnreh3kKK272jQDPE6CX+XmOeZJNrqwSNB5mloHBab+hkB77HUZuIN7VfHjSuO+bFt6QKwjunf2qOE3RMJyb0d6w6J+ayl8ud2ga7d9KBRCrYg23/nUjuaNJxlLdJKQiCjrPFBFqfs1uI4QR7FSpVWGDw/K9E8YxWR/Hs1iljGAxjwXOeC3+SdQ1ZqUZCy8/PvG7Bc3yBQ4nQDZfcMP0R9BIy0wABc7/CrORoc2rsapT4Fv096k7/AvXvQrW6L9ikt5XTNOFmSp/Xtow0WgdMg9Rt8t+lxM7teD1NGAtISWHWV9UJ87osCACKNQHB8sQ+lxF/Id5jJsP/MgKnhQL4JFODv41dtkDcopa1ML2C7/kjq/wtzdsv+mrS/Lkqh1SVC8zPxT96dCLPeO2iznI8q7OJxUrXkDI+Z/5cuWnAxjQHZA7xnM2XwaaVdwAIeFv3Qjl2xTT/X2SnUVX27Z/xSFilBXQFjFhwMrquBif5pIFVOPeDuVa2be4YfyWTKgBB/tdFlAaCXDwH8HqltK6PQGNAD2CA+20ua8Hd42M0JMnJALjvlkwS1LGR2kNFAhJq5QnwbP6jJKzMp8+MNBDda7a5q564D
 g1qA/MXj
 oWwfKRplXCABzGf+LvDDjRFM6CLsTlS7hikIt1IiGHmeOC3INt5iberIeAl0LmP01N/scRvR8UEdN4yelRFQ0iPuBa3iVUHpVdcp9u7lABUQQyT43hdx/OL1/m/kb/0tYsaDgVVwyxfPIMbIVnz4tkHQj/mWapj8cE0i4gmWL8UQLjWPAsfRkR+/V6Zw650gbG0tvlKWaUYNKNkX41ikHFRND1T9yBmEI6y4QmislrA/W4XNGb/cOirqdg8ZgTsdmUYXIlB8MP5JzB546es5WbeRHcFOJc96ccuncr0exezPwHJ85C6zzq2N293Wh6f+R704W/09458/hjS3sSUGh2I9veU7Fe/GATt9r5rFDjFZmNaBDbORxRzNEMKBzJDi8jMiHiKa8FgiglJnYZ8YByCmIrnNGkqr+HCR7IB2EWysA9mgq9TWmjsGc5hyb7rDBPekTy/x1NxvqaNUTF0lNpH77NFERXZpvHD6a0wGuphGTRsC6o77esupEiMUvIlDY809K98BfDXawnc4JvH/q6cSgjzP1E5S1377acTi2eRW893ONcAVAKK5Yk7WuTOinak1J5M6adie4u9NhUec1xUkFjED/SIzImsiPXBFGGmD1zB9pwZI0Klk3Ivejf3fYHgQnxBHgcsIworSYQDduBHGbTYFLXvbBvH4csvUjwx4e1N4EPXBA87YOp7/xOE5TVd+8qRc2T4OyZpsbNqCUF/celaOH4DRfyelF+L6klWcZSiyiTK0pHob8vfSVltUthWxeVkCnPCUo5gY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

Add a test across all five subpool variants verifying that rolling back
a failed allocation on an unreserved private mapping returns any
consumed subpool reservation to the subpool rather than leaking a
global reservation.

When an unreserved private mapping faults in a page using a subpool
minimum reservation and then retries or aborts before installing the
page table entry, leaving the restore-reserve folio flag set causes the
free path to increment the global reservation count without returning
the page to the subpool. On mounts with a minimum size, this drains
subpool reserves and leaks global reservations that survive unmount; on
mounts with both minimum and maximum sizes, it also leaks subpool
usage.

To reproduce this rollback path without depending on userfaultfd, the
test pre-populates one page in a file, maps it as a private unreserved
mapping, reads it to install a read-only mapping without preparing
anonymous rmap metadata, and writes to trigger a copy-on-write fault
under the per-VMA lock while a helper thread contends on the mmap write
lock. That contention forces a fault retry after the hugepage has
already been allocated from the subpool, exercising the rollback path
repeatedly and checking that kernel accounting counters match the model.

Suggested-by: Chris Mason <mason@kernel.org>
Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
Link: https://lore.kernel.org/all/20261116-fixes_hugetlb-v2-13-4dd9e94ea9ac@kernel.org/
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 77 ++++++++++++++++++++++
 1 file changed, 77 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 0328040680c13..fb74cd88ed98c 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -6,8 +6,10 @@
  */
 #define _GNU_SOURCE
 #include <errno.h>
+#include <linux/compiler.h>
 #include <linux/magic.h>
 #include <mm/hugepage_settings.h>
+#include <pthread.h>
 #include <stdbool.h>
 #include <stddef.h>
 #include <stdlib.h>
@@ -953,4 +955,79 @@ TEST_F(accounting, unallocate_to_reserve_pinned)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+#define COW_RACE_ITERS 1000
+
+struct mmap_lock_hammer_ctx {
+	bool stop;
+};
+
+static void *mmap_lock_hammer_fn(void *arg)
+{
+	struct mmap_lock_hammer_ctx *ctx = arg;
+	void *p;
+
+	while (!READ_ONCE(ctx->stop)) {
+		p = mmap(NULL, 4096, PROT_READ | PROT_WRITE,
+			 MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+		if (p != MAP_FAILED)
+			munmap(p, 4096);
+	}
+
+	return NULL;
+}
+
+/*
+ * Test failed CoW allocation rollback on a MAP_PRIVATE|MAP_NORESERVE mapping.
+ * Concurrent mmap/munmap in a worker thread contends on mmap_write_lock so
+ * hugetlb_wp() under FAULT_FLAG_VMA_LOCK hits VM_FAULT_RETRY in
+ * __vmf_anon_prepare() after alloc_hugetlb_folio() already consumed a subpool
+ * reserve. Rollback via restore_reserve_on_error() must return the subpool
+ * reservation rather than leaking it as a global reservation.
+ */
+TEST_F(accounting, private_unreserved_alloc_rollback)
+{
+	struct mmap_lock_hammer_ctx ctx;
+	pthread_t worker;
+	void *addr;
+	long i;
+
+	ASSERT_EQ(kernel_mount_subpool(&self->ksys, variant->min_hpages,
+				       variant->max_hpages), 0);
+	ASSERT_EQ(action_create_subpool(&self->sys, variant->min_hpages,
+					variant->max_hpages), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_create_resv_map(&self->ksys), 0);
+	ASSERT_EQ(action_create_resv_map(&self->sys), 0);
+	ASSERT_EQ(kernel_allocate_unreserved_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_allocate_unreserved_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ctx.stop = false;
+	ASSERT_EQ(pthread_create(&worker, NULL, mmap_lock_hammer_fn, &ctx), 0);
+
+	for (i = 0; i < COW_RACE_ITERS; i++) {
+		addr = mmap(NULL, self->hpage_size, PROT_READ | PROT_WRITE,
+			    MAP_PRIVATE | MAP_NORESERVE, self->ksys.rm->fd, 0);
+		ASSERT_NE(addr, MAP_FAILED);
+
+		ASSERT_EQ(READ_ONCE(*(char *)addr), 0);
+		WRITE_ONCE(*(char *)addr, 1);
+
+		ASSERT_EQ(munmap(addr, self->hpage_size), 0);
+	}
+
+	WRITE_ONCE(ctx.stop, true);
+	ASSERT_EQ(pthread_join(worker, NULL), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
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



