Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93EF9606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNQeL6pU
Received: by kanga.kvack.org (Postfix)
	id 8E3B26B00EF; Sun, 13 Dec 2026 21:56:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 845D26B05B5; Sun, 13 Dec 2026 21:56:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E6D86B05B6; Sun, 13 Dec 2026 21:56:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2AD6D6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:18 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1959E40231
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:17 +0000 (UTC)
X-FDA: 85541074794.30.793844C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id F240580005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gNQeL6pU;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf30.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216975;
	b=W/YZtPxK2v0+zV03U74w+gNAcNVFVnuz7p5wmPaEfcUXt43KPuKLA537F7LF+SVNSLwwYp
	6zvd33jfs/eYxb/pv776rM+oaS33uRKG0fEwmoNDGRN0uyH7qszdi+tAyQ0oMxEPBt9szs
	1udouXiKb2TapOv5+mW232R5SiNXdq0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216975;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PIBtKSYma7PTIEIo1yMojrU7AdO7dSbxYCZPJWX286c=;
	b=4sL4ATSO1KNAN80jGyEwKOZij/LEdJ/sMrEeAaSjolL6xEogq+dytZqVKQl59+LjbtRiJ/
	0wE1fgQI8x8cMluci8tYKj1jHPSK2hmLGk6gkmqq4UYOuR9Os4ZkNA2tAaHKxTzbIusbkK
	GHpHTbR0wD7FVSZDVZ9eJgWjU5sjLE0=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gNQeL6pU;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf30.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DADD44EEF;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216974;
	b=t0dvVuWl+1/34s/U6sPXInf+uBo4MbR78tukNNtXRwL9wcwUII+TTn5ZTI3Mxhjb0XMw
	 J801ehDAtACgavte/a4F6EzAwqDotj3vNIGA1CxyDUFyq3BjD9mkHHr+y0PSy1GfJegRD
	 ARiSEjPPpbbs3zXuo5Q2Koq9bJ2u1Hd18gHS2Pj9Ln3xyU8kKlcCN6qXRcMxs1x1bHkPX
	 +dmwqEtNP5lVcXkgCecTLhZ3XccBRIxD4YceOKT8ZuEjV1uY2t3t7Z5/zhg4gRMk7Xg0y
	 YqaXsDVmPpm5cAS/wjgU5QOqt+W3sJJ514Gh6LeASQWwxqyedrQVwC+DV2EAaAKhrZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216974;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PIBtKSYma7PTIEIo1yMojrU7AdO7dSbxYCZPJWX286c=;
	b=PSliHgEHC83URU1Nwh4nytrmrkr736/aU4BOirLoOMa12/tVmhmvWx+rNzqErLoo8j/4
	 tKm5KXpmdLJ0cA9g1bIcgiiVrUyk6Vc/lGh5WozI84pBzvgDYD2E4B5HZkZHdQPQ9Xea1
	 E0RgUIt/XBCEPFGrFq1shw+SzuUGWyiF6Xxt2d3yECYoRck8cBFWMHj1oVOJjRuu/Z8pp
	 zmb/90y3373h6p+eDb1KqZmfVYJXrE+o+n9yxavEKOjhbXBETL+dMoP1ThnxV4JxDOkOx
	 gKRhPcRIPhpfcQ7Wy9CqihW89DvnzityFhHwYRmfXBkIv9eFG+Uxx26XmsBHuLBrSLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E3E5B1F00936;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216974;
	bh=PIBtKSYma7PTIEIo1yMojrU7AdO7dSbxYCZPJWX286c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gNQeL6pUGBMCRJ8FYYc+MO+2pm3+owsU9y1U92l9+fBIOTgYg0ydhZa0prkTkm3Jh
	 zApWfArCJQO1WgBFu77iFyyBrYuP5OZC0kdg2dbJyFiCjoaHpDetxCieQoA9mz/RfV
	 l5LcZ7YZqVKDjs8uQsRdirqsKrv+pC62Mzzb19LtfBzr9U40I70uS1qZWrdY4gJaiq
	 wdM3M3kiU//NQoWo379QSTc+psmkuKgw44qoayXRjNsvmMyB45cqPzJnvYyzUCm+P3
	 71jYqaDR06gqIYVDXSkjzx6L1/D4fUfOyiAEwdfn5+xlBfJwWR2pVyiyY2J63UG7/r
	 ZOowoiQ/YUCMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 159EB53897;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:06 -0800
Subject: [PATCH RFC 05/21] selftests/mm: add subpool reservation OOM
 HugeTLB accounting test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-5-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=3044;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=DavCTMH67FYa4Qg2B4rHE1aSVAo3QfRHbVYcVD/PFn4=;
 b=lymqxinZWHmSdamyKuMBiwQE5BNkQ68nomgDDpJKozhRTJTLt98wDECVWmNu39S/8LzOmNg98
 2bLd/jccFgkCGzyT6slLUqF/Iw89+AHumjULsuK4AgsjKdzHWYOZ7+O
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: znwg5dco174t1gdkxy9poodd1hz1ofza
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F240580005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797216974-66511
X-HE-Meta: U2FsdGVkX1/VwduX+yRG49JdEuqny0SbqLm/+N1fkDo3PSOC7b8dxd/4QTggdzS1SfUr8BY4yH+99c9O5sIdfn9q/Xe47r3EU87B6PqXCUa9Uoe+rqHNLeT4y0gNQnT5Yoeipj6INDQLAIcMjLou2NMasOG7Rnrxn0xmZV6O+zZE3F1m7yDt63qsCJFxP1PxUOhAcAZiMnVpMIVjWPqtudaOEGiiPzsQhV1mt9e+2jl46Np8hcN7ekB80ZeFo582Frf3X9hWirZu2+LJn5RM/QaqsZmD+VfFbFXX1GyxfOUMN1hMcwxYpURRwfW5yuni/9UZhsGL4723uBK9M1YDJ30L1uvL0k4oQ+ge3G7GdPUSd7FIiPxibi1Sz/BD+MeTXR163DhynXXJR3lI3Cn7x3PjbhGxZvK+aj+Jc/bWhcaeXHkxuyjIiBFHl3wGod94GhDCKeoL/om1/UAcCpef7GCNCR9Uatc1/bWoWaFLu6n8A8nUWC1HxshWsOvwXM/bg4SBnw3i+81k8hsHyIj6eEVoEyVtDGBbXDxr+/aLThwnVEhm142xpjt4aVJy8OgOVqgcCFFBhKHG9gnHFiCftK29VktwDTlFedieNXXq7jOoybqN+DFFHJZwoWnuUW5/M/QLiHWR5GzSELye01/Rls+vLUG14WSgeU/V2buqZj8nh+48JQrl0MlS6K9y+klGT2tXtqayF5Lmv9086O56GKW5mlJgeupd9AfjICECN3WdudwHjPCHKJxC/DeeE/ObWAhVaGfVMtPOmZD7qyQpj4BGbCwUu5CWCZ0pl9nt/sLyUng6cT3hpGISYrN+UqwTdLg2cW/b/HLZ79Ghv168AzRQ9pe+E8SJLaW7Jiv8KYBpPFLcJAJdGpRe+6kynV/pqej5AXwG1UNJsFoCDQcvoB2Etml3ne2bEFhgucyYGh67bhQHEjCWygqsDCzfSSrpSxVIIWXoYOMTBf+9khC
 XyRbyVeV
 wFxL6xl34TcWbdw+wS/JUahLZIQVEBkZli9g6EzxbvRxUy7aca0hILvVdJxixXMIxFbgQHjmuxsDQJUNLcu8Y0d73jOqLci+JN3nFMI5Jii9F937KRQ7ZElWI1jNeZI6jAGbQqWbXcu2EyQFy0eDmE9o6BjieIX1b5WpmrqKyMwlAhSz4NYIIwP07BRtKX6YGvfWbU7Llb4uUMPHcVBQKLmI9aiSOVj4/2fCH6Gm+XNt2gISLroG2Bca6riqTOIzTLjI6zTteanGLCf5TQ16lz8FMMtAThtCurFBXTit6oJW1y32pZopi+29Uqb8DD1OuFBSXpep+3S3pIJFBAXRhTimExvxr20IRsVE7Tdi14EaQ4PZOQWfGouGNInecqCVvBrmJCTf7M4KDuQ/vwQ5aZXDvs6ieH7iuPYgmp0m6aVlt69CVec6aHAegWIBFs/6vdlHR+WlmV54+dknDK0ZNKenXUjsVIk+ysWLg3Oo3ybE9qaxxqaefrvV4Vomk+DA79NQvnu6r7mqQkD4wciuvtI4GWcFGtUBuEyezZtfl1X8wxlakEIb5xfmeAm682kBr8g8zodG9XMtERGgnpcEu7cOgJ1DFm3PmCUzSncmfnYIaLGyLBhGBRqBWJDIW4dJzAmgzjMFKEOfPNwF5aYyulAKqiQ/hOFPCG7G0shwGbZswhHgt6KI+nXbVMXpOyD5koXIuIAiq3rnr3TvGZJO4TskP5F2WqC1L3ok8GHDqxtGsjW1B7raZBh0rNibLt/mMNZhX36Z8Lj6S8MbvAUS7gyev1Ujlc2fmGJQk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

Enforce the configured subpool maximum ceiling during reservation
requests in the reference model and add a test covering reservation
failures against both the subpool ceiling and global availability across
all five subpool variants.

Failed reservation requests must leave global availability, subpool
reserves, and subpool usage unchanged.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../selftests/mm/hugetlb_accounting_model.h        |  4 +++
 .../testing/selftests/mm/hugetlb_accounting_test.c | 39 ++++++++++++++++++++++
 2 files changed, 43 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_model.h b/tools/testing/selftests/mm/hugetlb_accounting_model.h
index 8cf8c72d7bac4..6efdb598b2992 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_model.h
+++ b/tools/testing/selftests/mm/hugetlb_accounting_model.h
@@ -293,6 +293,10 @@ static inline int action_reserve_pages(struct model_system_state *sys,
 	if (nr_pages == 0)
 		return 0;
 
+	if (spool && spool->max_hpages != -1 &&
+	    nr_pages > spool->max_hpages - spool->used)
+		return -ENOMEM;
+
 	if (spool)
 		from_spool = min(nr_pages, spool->available);
 	from_system = nr_pages - from_spool;
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 678b500788d90..51ffdbf02cd6e 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -295,4 +295,43 @@ TEST_F(accounting, partial_unreserve)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test reservation OOM. Rollback failing against either the subpool
+ * maximum ceiling or global availability should leave all counters intact.
+ */
+TEST_F(accounting, reserve_oom_preserves_state)
+{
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
+	if (variant->max_hpages != -1) {
+		long over_max = variant->max_hpages + 1;
+
+		ASSERT_EQ(kernel_reserve_pages(&self->ksys, over_max), -ENOMEM);
+		ASSERT_EQ(action_reserve_pages(&self->sys, over_max), -ENOMEM);
+		ASSERT_KERNEL_MATCHES_MODEL();
+	}
+
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, TEST_NR_HUGEPAGES + 1),
+		  -ENOMEM);
+	ASSERT_EQ(action_reserve_pages(&self->sys, TEST_NR_HUGEPAGES + 1),
+		  -ENOMEM);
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



