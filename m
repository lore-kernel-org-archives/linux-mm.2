Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69C84606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TASd1H2u
Received: by kanga.kvack.org (Postfix)
	id 9AEDD6B05BB; Sun, 13 Dec 2026 21:56:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 957F16B05C1; Sun, 13 Dec 2026 21:56:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 736076B05BB; Sun, 13 Dec 2026 21:56:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 20EFC6B05BD
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:23 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8D581A01E6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:22 +0000 (UTC)
X-FDA: 85541075004.30.C3D4183
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 82C99C0004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:20 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TASd1H2u;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216980;
	b=rrbH+OCBvuLTbfWg+2XuK1WuNNQVnNdVWH+HDgOTSmiVMZ1N3+HDuaLeJNdfYK9M1G2nco
	9FWI9hgDjPz/CAOoDkFar7URbZlbl0d1mSijA4e7m9zkssZV3Vb7F7r3TO8Mz0oBWsMZzf
	UPnfo1QU4uUx10DwYGIg+ozJ5n8EATI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216980;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zdjfPqqkesnvUJtjoh67aWjm0wodT8fhZKQmecGBy9k=;
	b=r3gqKqiL08IY3HXnBpIeyidvsDOi9Fkr7nbeVkFAsyczsV+zMAZVlBi5gT8abHSrzi9xt8
	slgFDBqldS7IQuCKEgg96Zk9dOTxIqk8nnBgFP69lCAcu52w419Xzmh+2pyb4ETKZ91Vqu
	VskG3UKJ/lvWMAJ9MeLKT9IfKXD7qnY=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TASd1H2u;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 54C1C61B0D;
	Mon, 14 Dec 2026 02:56:20 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216980;
	b=eJHO4tDg99FF/5R+qGDUNPLNfQEw0ciB1jHCJ8UpMVL13G2ySPL/4HJz9HiAqDk31ZHQ
	 zNzYAGeeMX7bMlIC2tfDWzBiPia8A0uZm45ttYHFe7SIOtX6VjzUQUc8i1jr5NVpYLVJZ
	 VaWY0epQnnSuQ/YWLOU4Ir6GAejbaiyWpKIqdn5wnsnyRIxiNxVjWVRZHvLatsgxIv1tu
	 xgqb6kEKGBW8UsmKmBsf0CBWb7Vnsy7QEasa1LH1rUqDQPNjRpLov7Xl0C1aSURaDctoz
	 HG73RtytbiANp8NUxnElexDwjmHMMH4bn3JdltxdIwm/CQ4983puV125vNIb64CjKAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216980;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zdjfPqqkesnvUJtjoh67aWjm0wodT8fhZKQmecGBy9k=;
	b=e6E06AOWbtmktR2g9xMzmACSW9D+ldN9vyTgPeIXKFRmpIfV63pq0pILwYWilz6Iw4wQ
	 8ueo4DvU45xyFhsZasG/AaTqaoTIU2OiKniSpF9BeIolv/hyHWjDKwolF7wTaaEoBYCTo
	 xZpYq9nPdpo0658KritmWHIWk0NcwhuWfzolUDmPJeKt/DUgU+/ORw8ZP7X2PL3nQ4sAJ
	 x5fXRxFDwJAHUyqimS71WjQ9JWQJSAbgJ/Mck1r0yElnHQLrSfSvRZDpUvy+6nMSA/Ups
	 A0fgEIjnUC8texEYSQfGMnIJRsAbsq6hERxFsZfNX4TeOHinftt4znS0BVLFy0GuPOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 543D71F01808;
	Mon, 14 Dec 2026 02:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216980;
	bh=zdjfPqqkesnvUJtjoh67aWjm0wodT8fhZKQmecGBy9k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TASd1H2uYLXwLWg6kuYtoFFhS8NwYE7iLVbbZLW6zhCHSA9s6nOJc2zw4cCGb37Cd
	 KU05jNDJWXu/6pHtra80y6zZLg3xF3SLiZNuJQ56PJR0iTkYl3ovujTcVDdd9SgBIm
	 5Zs4mF/ozc0omnmxswplk8GvFBY0X/eF0sA2I+yHIt7Jk3uQyeDa4863Y1OnC+924i
	 s0RykJn/6jJbtiy7E4qhX32Jnmnc6fdT6Cokce39KLn25UfDnum6FpSbEGV52xM4DP
	 litVIDIbWhK2CIkYd+AmPtIUpzdnXgA5A8puPNkTwaPAx7RHLa8SnDp9s8JnXMmskK
	 u4jgYK5l1eRyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 11F3A538CA;
	Mon, 14 Dec 2026 02:56:15 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:20 -0800
Subject: [PATCH RFC 19/21] selftests/mm: add pinned unallocate-to-reserve
 HugeTLB test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-19-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=3010;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=0UroIQcp7ykQ5nVnKDW4G0CTf+ZIGa9G3/O907rdzI0=;
 b=n6f1ZPZaYUvpnm0kK9y39h9sSvC0HDuz6cm3OOietb3x/BAT4yTLOeEd+c6d2nshr+JEIro1+
 HH2A6rt51BsCgooTFAh+8tFsNihXKqvTqYdVbrpzLjV8kwKY/MnWiEB
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 82C99C0004
X-Stat-Signature: o6wgbeunrq16a959anugrhpu31d9bg53
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797216980-771378
X-HE-Meta: U2FsdGVkX1/jEwVFp4jiwnsttLvxeEcmKikvxSGmovjZpPYOYJXZFwqfjPDBf8GPUIhecG1mbZLlE40T0ATGxZ69h/pN0BDk2qg4Fbydg2cFOx6uZLxlMWuBVRkJWPwkTPfJsSwDenCI7m0Q/gbNrJZ//32t2o9clzMm/OdqaRP+i09c3hjKuQ9gOgDKZTu42qRtyuismegYUHkq60lxldZEpB35zjDXIbpCu9qG/2AsUDoNEPzkYm0emkbpNm0dLACfaVbRQ1qE8tRY5oN93ZnlouvF0feq8M4MbGPQPGxotofJsbud/c2oMIDlj7lhfFEpQgfWux2URCrGm3GoVt3i69mXFeuET1YYnkyrnnxoO70HPJmXx2W14XTjYa9KyqJOfm8+Bjhzhy3aG5l5h/NwdMAaoulbjHIbzT/aTsIfDnKD1D+UWeaaGN0b//5e/A0x3SDeAD9e1NbRbV2b2wJOV4xcrYOny1RuzASG0gQ7eJQU2RvXldrRYNh9rs72NRYWOOaqHUlj1qYaciX4BYKh8jXssnEUL28v+DjxC0/wgA8ptweH36zhozkobwOOoHaPO4wfPvboK8XwmFpM5/Knis7qbBVD2Y0JlaCwzZ7cx3FHbRj/N5yNDkHPdd4VwF27x0Cys6vhw07VZHPFHsj9/c0zngCeTYeRylpVcW4vvdRO/D4ZSvtBRFAI4BlciE/Vtde1oU3s7d5pVa3d8s4jGGKQJsJ8rrjIVRLJFg+TRbkPNp0RenvwzFG6pMJGU57hcZqxzxRrRrjLOKP2mbbxrzqnkuccztvRMcqIDAhvy9nNJo75Fb3Z8NT9SQzYJ+b0Pz6ipZ62UmWH0YQttQ27sSJT90nucGF1XjH8Ej4IFuP/J2oRMG3YVrSLvqY18jDpKVGjnu9zZZXD5crR3xV6+1smSWKT/3YMusXoB3evGd29iteRM++bXydtX7zNct5qSZPxufiJlt+SlqY
 SWQd10iT
 76jA9K0jCz4WxGu0gsmr/kE8UQZz45oSKKB5fjPAcqVh8Z4gU7ZwjBfFYvxDDDBlT7BWrQMbeDVEP2i53ZxOvCJX0xWhw1gx/7dOt3YEpW1UFdQgBLTA8VsLnhto1QauclzEnlkjuFhpjOtTHLqa9LmKYlOpjUVJGuDLvbnuyVJ2o+fXfY9/PBiYUE2bxzLQOgNF+maD6XqL32wktoW0oMPaigzm6h+vNdG92H36se/BvLO9aIhlviHoFMNt7kNJvlK/3w2SV971ydHySvTgu64265X6Hpe6QgtS2qEszIjek8d1rFjfEFYVeB22GsOeGcead8FYLV/wX4WD3hdOzCXl34+zJo4A719zFt8VwGZB0MqYe2etuPHYlmAcdHh8s5FIQ+xxzxANNamFrKZWMLd+DtNpVl6zXuoxI6rzv+nHKf6MTNlCfy9oZlAyBOeM2N5nUiXa94zbiVqArJh0LtDueaQYSdVugwH92DL7WlHrrZKLhKMNmOJglr4EPET6BX6sawD5YdpC86N5rlzo5T3GrZLzwH5NRGUlpSbRi3990gEl/aIaNpyjRRhCBlEWy8UQwKMCO6UwgsmGtXYb5hmYx8mWmtGj+Sz8vVYVR7o/J4NXdQMaYCdFjhayNyHNwQI+ycBWneemhE6xxmoAn50/+cxfsQ1Eda3kBl00fK9MQKdafXJ9CvWEpL7CepYdSA9pZi5npSHkZvnR43ClLcAptgVHSk0OPJupBx1UcLLbQOs6OTBHYoPxsysUaD0LDFXPYuWZsuRXI+ss=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

Add a test across all five subpool variants verifying that
unallocating a pinned private folio does not restore a reservation
into the mapping while the physical hugepage remains in use.

Releasing the detached pin before unmounting isolates the
reservation underflow when the mapping is torn down and the folio is
later unpinned.

Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
Link: https://lore.kernel.org/all/20261116-fixes_hugetlb-v2-14-4dd9e94ea9ac@kernel.org/
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 47 ++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index c32bdef856419..0328040680c13 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -906,4 +906,51 @@ TEST_F(accounting, unallocate_to_reserve)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test unallocating a pinned private folio. Unallocating a pinned folio
+ * must not restore a reservation because the physical folio remains in use
+ * until the pin is dropped.
+ */
+TEST_F(accounting, unallocate_to_reserve_pinned)
+{
+	ASSERT_EQ(kernel_mount_subpool(&self->ksys, variant->min_hpages,
+				       variant->max_hpages), 0);
+	ASSERT_EQ(action_create_subpool(&self->sys, variant->min_hpages,
+					variant->max_hpages), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_create_resv_map_private(&self->ksys), 0);
+	ASSERT_EQ(action_create_resv_map_private(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_allocate_reserved_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_allocate_reserved_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_pin_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_pin_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Pinned unallocate-to-reserve must not restore reservation. */
+	ASSERT_EQ(kernel_unallocate_to_reserve(&self->ksys, 1), 0);
+	ASSERT_EQ(action_unallocate_to_reserve(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Closing VMA detaches the pinned folio. */
+	ASSERT_EQ(kernel_destroy_resv_map(&self->ksys), 0);
+	ASSERT_EQ(action_destroy_resv_map(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Releasing the detached pin before unmount isolates underflow. */
+	ASSERT_EQ(kernel_unpin_detached_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_unpin_detached_pages(&self->sys, 1), 0);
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



