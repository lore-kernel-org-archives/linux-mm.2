Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0AB5606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAium89d
Received: by kanga.kvack.org (Postfix)
	id 827CD6B05BA; Sun, 13 Dec 2026 21:56:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D0B46B05BD; Sun, 13 Dec 2026 21:56:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 650A46B05B8; Sun, 13 Dec 2026 21:56:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 21DB66B05B8
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:22 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2FF10120230
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:20 +0000 (UTC)
X-FDA: 85541074920.27.028752F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 2DE7AC000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:18 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HAium89d;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216978;
	b=BueKBmBDbnuZeN0pAC8bBchwVk7UUo4XZ29b5lTEeC4sYx8z9/zKtjZxBMXVWxcqpur9S5
	m/nZeCY42BtanHhmd8/fCmtLPhVvhpm3k60uE3PrshO51PrxV5UGg8rS1tLM9i0jrD4NSW
	kO9ZpUEnIFjiOfn3cHSiv2nHcQ+DwWM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216978;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=erEXf9kdjkF2csIL/T21VR4GYRpxvFTJGzoAMKJU3uM=;
	b=pZmak/6X2sv2uIYjnireNi1Zudvyb1myy0t7/LE0nXNqgnqPH/7pVOdfFMVVEfiOuDfPPB
	8evpeWPdSRJsl1BwVDYjYX6aHKk5PrUJeskDy8Kk+lcW31DoXM/klA++Yin5940Bv9kVno
	0le6dhBMukhTTwFkuJnTivHiXAef+yo=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HAium89d;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C4A0961B22;
	Mon, 14 Dec 2026 02:56:17 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216977;
	b=pvp7jMD6DPawIUvIIncbKAxyRdpb7AERFKp265WfLPpE3jilezj354fj2mkqlmc9+X2L
	 SJwuH240Sfs3irF7hQw92lzWaj7okTeROwORiglHC/qka55k1ZWuvr/8oK51H5kfc7nPS
	 UlQyavk+BMFexM7H4MfL3Yb3+WlYi6KFHJjUxiER1TDYuThdT6oCZymK5RvsOtRCUQ8mf
	 H99RWqdsFz7EEn9RNZjS9XImbGnJCtWJ+8re0lwk6rQtOMmtOpE4tL/6t81lfkPkl0Sdr
	 vvMV4myiE1vdgM56469YmPIqi3Id81wPlNcUs10iACyYppbc73+CYMgF2idkPHQJk3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216977;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=erEXf9kdjkF2csIL/T21VR4GYRpxvFTJGzoAMKJU3uM=;
	b=bz+pISLKaXXxg3ZjSp7svZ1iQC+zOc/Nzf1mThvRnVCKX19Y2cVa4aA58z60aPpbPYyx
	 r4slm0NKr/m1fHm5goNqdr2eaJfL8AV3dbBbkm2hNd1OHHrXVVicU10YldvARChujUsbG
	 vf3nQZ371tjT/t1AJkrTNyLoPJkgmL9qkEhY63CYpd1wszD/Vo9V55VKLjRNMMiAEPgwP
	 s8o2btvZHNHiWVnNgMuhGGuGeXG8HWMdYCi76Eb/V5fhtPRnnmgC09ZTDUF2PdgXLEaSM
	 HC7nX4x3T1Ypmp9UV1I9GbvkTU+F12qR3ZZKiuVgebjWWSqWYpuybUPZIV/FHPHJM2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 85D531F01569;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216977;
	bh=erEXf9kdjkF2csIL/T21VR4GYRpxvFTJGzoAMKJU3uM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HAium89d8Qu7W69kQg3ElxgNvpPA0nAibzd+v0310map1/kVua0W1k7N7xVH6/Nbe
	 UdNzQmC6ZfJMNXxKQGXKYjjdjs3opguOxz+HkPR3/fxeh1eDCgxQtd24VebO1V+NST
	 L8FqsHF8DGuDjAmu5cD8STdymVZvkCsv3kLksoZZPUeW07nK8CeAeq91k9QFvTUPFq
	 +hgW2U8doBBQW3aNrJYjyJk4aQMevH3fPvhcgcFkGVbsyBTfstDq5Jv42b1j2/fP1H
	 dC7a21AZ9+0rjCIWNmT2SsVOUb6jrmJ80sk747PiIPzAqvUIv8BYdvsfqslp0QDttr
	 wpliWMqygPLjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 530EF538AE;
	Mon, 14 Dec 2026 02:56:13 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:12 -0800
Subject: [PATCH RFC 11/21] selftests/mm: add unreserved allocation above
 floor HugeTLB test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-11-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=2575;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=OeZB0M4+sJ0Vh4uGu1s10ASo3dNnDyc6w3g2XGplXkk=;
 b=JPxrf0uhxLYYWvXoa9n7N19L6TL9HZ+DF7301EZ8o0na7kYBPZIqxPL9e5UpnKWYmdp8vbfZ1
 cwrUiGzQwvKCIw4mjky8KEr7mCh4qBuZ65OLk8b1q0RvxijWxPt/sUT
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 2DE7AC000C
X-Stat-Signature: 6j8m4wx4bfuwwjs5u5szc7c1ptyuewdu
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797216978-595248
X-HE-Meta: U2FsdGVkX19TbeVWpNBBx0f1VChv4e94mG3W1w6GymFA9qz2bWb8owq7ba6Vgoq18k8WGCx9O3y+Jwo/7a+UtEMi09zg476CtrsKhQV2THi6OsfvrawEJyxIweh+wKPIb0surnmTsSJm/JiU0J6Au6O3mxNWq4bdux/j+RtspuT9P4Bd08M/8rUTi5H6Z8s8/Tw7obpg1J/HEj1GxIhdwUk1uS283KPJZxIK8zqPeGCaUXzfBxVzQVnz3hxwSciai5G+J7DZ4d3d/BnUu2vae9DxwpuTNCBMX/4H3oNNNhVX11RXw1nHY0PYDKYKbXqea3XrbdeC/KDbD+pAmM+EE8wqKnFc8eAWTyXAXB3q5PnxEKA6pgQOsJeHD59nwKJLJDqSXbEfkLpbOw5TdLBB5Umqd3WXFw/LQ99MZbc00H6knyNidmLTP0VUKIpGfyKngk5AVWk3rhBGeMWaW7o491OoetbRrg9MoIVjSauZW70rEBi/ffhuQFOBayx8qIgRL8kYdO07kQ4wCFq42SLYKVHnlKwyHQkmbte0YAgpriiTb38dH7FZFS+GlneOZXi9Rd3GnQ2Nc1RE2vf827gJ6nV8yQ/DzllQv+q2tSYH+LqPrPoGvGGdnl4UTzMTVAI2HemhEFEWtXwmfe03+BxHmso2KVT9PSSMqXm2dboNaeq7gqzDlxOf2aR/C5LCDEqVpwbOxg/cfLe5RHJr0F1139C/kCc1BHL1RGTXICrbN8EoDI+Tso91v0/4e7C+87EPtGWpAmsFqVqaqq/DQf8wxF/jN++U2Rb67Jz/TTSI4635cQrHLPwNmF40ov6zWYoDwpS25RPoINPbD+ZTKL80m2tkHFRMdP1hBS6R7Qkqg0Bh80VGpGcnDEmdh0etGJEzThNxac/bHmCk8+whj/c+Ba3XlQvsmfNBOh32bt6SpFujxDAXKxir99m/TQ5tfsY7fPr1IEDw5o+982h4SDT
 AY46wYch
 5TBPI4/5YxjpqfZx3eOIyrMncSRR93V9ZsDFSUL6IHmuD9I6Ft5ZX5jWiV43Xnv5Ft6tzTTHELyl2oIKFlGCCEarzd+0D6VmS7GDfYw67dRh5hMa8GwPC5uFXyuy16udbEjVfHLTI/j0oY/dI3IzDjFl6F/SlFhVU+Cx1zPYbu4xi7ak7OHiFzqa1sfs/T+UacaxO3eoulLg0oZPwaDLRAStU5GV1GzoaUhSjkHG1twiAR9Ed02wkNgfCJWjBNdGRJ6ACjSMY4VDBeohD++tddubyEeAb64Jh6FIrKRsKez6SJaFQlwB7lDuSoqWpUVTW8HdNBmQNRkezyeiX4aqIfCi+D4KmzXS6rWx0JWMXwEbdhy+jWjgZbIxan6BzoxsqJiqTD/DXicCbyWT1Imtou3qx2DyLYCe+OcM4SzDP/IzsoXnwu3OD+iSxRW2tPWsN7bfkIXmnj+ngXc6slK76BVox/x4IgGwGDcKBuruGuxA4YfRqMzoIjHttxKvz6ezlH1N65RhixMyoO6nqmp2zfSUxwlOmkKAFbbOHuoqtMTGALNg81ZUi7pKGISmJhc73V94xH7i6trG3KabUJR54FWqHeifTP2dBu9b9vZ8LHVnHqkcRdEPUzmiM3Vne0cy8M1xjGJFYhayT5+bnimdeMBL+UCfEnyxUuLVNkbtIKx2f8PATAMKABSib24MeK0s03a5JfjQ4bKqgPPuU2myjAJHe6GQg7f5mCooZ0IaNW230N/KtQHpjveNFQU566/3WYvwjYdgt2apl7Hqy4T7g+GlAPxCmJbEeVuTD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

Verify unreserved allocation that crosses above a partially depleted
subpool minimum-size floor and restores the full floor when freed.

When a subpool reserve is only partially consumed, a subsequent unreserved
allocation must drain the remaining subpool reserve before charging
global availability, and freeing all pages must refill the floor.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index dda0f9104d750..fd9b29389ed79 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -536,4 +536,44 @@ TEST_F(accounting, unreserved_alloc_and_free)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test unreserved allocation crossing above a partially depleted subpool
+ * minimum-size floor and restoring the full floor when freed.
+ */
+TEST_F(accounting, unreserved_alloc_above_floor_and_free)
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
+	/* Allocate 1 page unreserved (within floor when min_hpages == 2). */
+	ASSERT_EQ(kernel_allocate_unreserved_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_allocate_unreserved_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Allocate 2 more pages unreserved (3 total: crosses above floor). */
+	ASSERT_EQ(kernel_allocate_unreserved_pages(&self->ksys, 2), 0);
+	ASSERT_EQ(action_allocate_unreserved_pages(&self->sys, 2), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Free all 3 allocated pages: restores the full subpool floor. */
+	ASSERT_EQ(kernel_free_pages(&self->ksys, 3), 0);
+	ASSERT_EQ(action_free_pages(&self->sys, 3), 0);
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



