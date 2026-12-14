Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C536606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYk54gSP
Received: by kanga.kvack.org (Postfix)
	id 5616A6B05BF; Sun, 13 Dec 2026 21:56:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4EBE86B05C0; Sun, 13 Dec 2026 21:56:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B2DF6B05C1; Sun, 13 Dec 2026 21:56:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8FA596B05C0
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:23 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CCDA2C0226
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:18 +0000 (UTC)
X-FDA: 85541074836.19.1050354
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id C13E040009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:16 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gYk54gSP;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216976;
	b=e2lmTf0nrXQ2u5TNQNQd1TLRbX3sX8cfBBUAL3Vv6lXE8dXon0+MwDzBXVbT+SbQH0DsH7
	8G2xSCg/yIYn1pwJz7+T3W0imJu+3lIJlITnCrRRnYFzB9b2pvK1QASZyILZs5wnoi7SVf
	/yx2B4dKAndDH/IJg8u99wdzeErd2iQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216976;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pjAzMheCQijAgQwscjryZI6RHqqZIMHWivq/jPNMbos=;
	b=3rIP9Y2k5gr6Tivc0Cl8on0ewG75i0ReQoZscTQICFriLW/IEvJnOGlVqsZTNfweRGxfAf
	1F2jue2qLg8H5qDq40uFvhWUjsSdsKT7W7N8qYpJxRa8PiQCJ539ATncxsM1rOD/oCb6h5
	6yRLSMgIyx9EQhRwK7ZasNyaLsi5JDM=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gYk54gSP;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4D41D61902;
	Mon, 14 Dec 2026 02:56:16 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216976;
	b=PRUuFQfymJZMo5EMHePwmYEEUQ9vVIookrmx663zj7lTvFHlYo1hNknd7vBTQAnbnc6b
	 SiPGU7Y/uuJIVFadz48myw5o1XrjwLxfyOw3YceVAG9MIf0bx9pLl5gqRBOOlynZ/5DYO
	 DYxj/AAH2drMk8FKHUOOOsalA4rXiIvSOtlx2LVgSIkHKYOOmJEdgWmu39LpgYREdDL00
	 VyVZm7hMcBl9SE/pgNm+tWq0hBhFljMjHyO6dfL2uaNshgkUPPpYwy0itz4KPNoDu0pWH
	 wOUUpk/V0ybk8tEm5/t9y6suzw/lYIBYlpsCpIEO3Imj43dsVVi5284+1efkt5TuAdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216976;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pjAzMheCQijAgQwscjryZI6RHqqZIMHWivq/jPNMbos=;
	b=j8+smTgwHZRh+WVp19RmhloKQIZ2Vr9YCQR4tf+DYpi61L41p2FqitOALJrSMWMTyZYA
	 F4fLgWIgwHFfcnc8vSuo4Xb8ftqnMP0KpcwOY71rhhFNZsO+N8hiFlATbD6KWLzk2V/mV
	 +/B+02dE7BZlOSSr9X8p0ZsNuTSQ3IpSMWXn231leX2wYMyerOqQSKl+97FXyrw+gCrku
	 tqs1GcyqEZSULIsOOljvl+10qtdK6oKH2E7mG9G6po8m0GPVKzsf4RCe0aW38AhF0gMtU
	 GNzHCG53voWPCVFbYm9Fc6FbAzOAD1SwxG9Ch1hBjlg2R2+QVptbagG/DVGXnpLrr5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C3B051F01563;
	Mon, 14 Dec 2026 02:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216976;
	bh=pjAzMheCQijAgQwscjryZI6RHqqZIMHWivq/jPNMbos=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gYk54gSPZRPlH7wp2F+y9hCtzQ1mAX2d8pLi539QdOoh81VpcV1pTOJxXdXHTnMFc
	 wFPvU4jzrAs4WQPc6cS1l47mos2SdhQm4xqjoPIyQZtwrci6Hg1B8wW501Rtfln/zq
	 HqYv5bKdNTsyrReMJT94NH7GgUkgxybVLjwZvqbt83qiF1EpS+/8v4u5GudV8ac8km
	 7NllmOkNmotcdHJR1+f0awAA1xWxIHb9tasaNGq5qsK4emb94WUGj0zCBJRdyyqUVm
	 JJyimme1DuuDk7v2Mw32LKKz2BcEC4m65MhlSQEO24Ryf42lLda9xFUj24mGePDkPv
	 yUdiXzVcCBPhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7E69D5389F;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:08 -0800
Subject: [PATCH RFC 07/21] selftests/mm: add reserved allocation above
 floor HugeTLB test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-7-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=2825;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=sGIxj3iNUgEe5m68WsUGyZUuxcKMKRghT1gyZwEoWPA=;
 b=Qo1mkC7rQvxMuV7v73ikcUiJyfe3F+6bJE4GYmHCcRWYFk7UW3WariVQ0BffEdcZakpkG+//4
 vVnUhYiOK/ICL4a9PibbQjwSisr0+n8pBHQ/lM0sEINusx3//PXOOYn
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: C13E040009
X-Stat-Signature: 19s8d4fsepfary5gcwypirmnxgq9znpd
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797216976-847468
X-HE-Meta: U2FsdGVkX19sPgv0VaEhI+0CaZbgeSI+PFIcT+ovtoCkT8cUjoOAe9zZC9+wHKIGdxby/Q4X3kvbFt0oYEMXhJ9JPA0z/ZwJ/ZyeHhP9B/SYSFuAieUGPnU4OtiBbRCOcCcnfX3eTK1p+IHNBFDjvWv45c6vkSQFBJv6+0qpy0gJTDGZ5B31I1vMYHUq53nJ4cD9Vor2cmmJdiP6VT/gfwY1mEz43d7S7ESxWJt26qkBWd92EmIZEkWbckN/HoysUfK0d3TQtLXzUry2F8gWVsZ0ZNIV87DsATxsTr7uOcDFCpzMNWBMQqN75zSCg1Brj/78ilIn4pfvv8NBtITLKaG8WsvaqdZMJS8OwAH0lv5gcrf0A4o9VSevfhpxrvvPpgketw3J0cluHMuKgxK2bTOxAgQetOuVPxCBt4h53Ypbt4dvYsdUdFsZZSzQyywkSGCF0s+9gizfEfUAgoTSeV65/G/63vB3Oq8AxeckqwrjcwsOaiBZ9eTfOvGGG7njP8fODj0XVhhXlaqiAEb2ICkpHpNOOjfdzc/OpdDQOZD3mS19us1zismlHirOY8zB94RnrEEp4N/hSI9n4Cyzwa8pDecZob8lVmYPtc+V/1xgoOIEBQc6AJiWnP6O0rHRnstb2gtM97zhr5pDPy6QSEDP7kXG4bRDH0a86EpsKQao6dzPoiL+eVDPFpU4bG8OoG0rzxjNGXiH/05lbLg4kgYhn54jHYSQnA9fTTMe71oaU5EBVgluO9QbGd+WYHoloTQZknjyb6zOY8CtByQuUGUkhuUJuZCDy7hbsAjE8QYBZ/CMQlmzphYQY5mR9WVGcl2+uh7pyNpicTUTfs61GoJPOaNAGDNr/HVYfiS8OT+D/WdcB/NF1ZFPHtohL4b1hz3EQ8KuUMOOyBLudUqHOiwu3tHzJQrHUKRiJteif8WljxKxPEpNLslIgzYoLBSH2ocqTyE1+q8b5NoEJmE
 ZwuTMKDK
 WucJdAFipvowV2lU42KkMhru06bz5X+MflFTusvhLMf++wvI8xuDqs9rAMnHSifK7ar2nIwSCOnHp7krikRGALjQZRsuHJ7RwjFC38fAwgyH+URSmYe7v7ZgOVJmPLKpDaq/NuNflE8vG7TD1qzenUH/y52Qx/kaU+btHAuejOzkEsQu4gQwoLQkJSxv8jzECvGgG0OoUosjYp6Ek5LIr+b5a0v7QiRiJNev9BUbAkJyHu/Fu9XECdgD58xVZ8/tXNhzRNr2UbQrH2YSq1S5ti18Cu6iW5+E3ZsvnHebu/M4BEgczz2sbtQefGRy2Y+rzy0yVockr/nfJQ/rW1YhrX9iqsHhhEOCclEyrwP3B+bZuIc6xbXgrsvjKrZ7yoiMNrPEW2ok2uVp57xwMS6mUpD9AwXdcidAGoyDmcYLGT0NKLj8NfHCs0pJWb89UQBMviH6B9rHYaZO1/OXBZKmV2n6tdmHO3MPQhxdCasVhEBGW/IYl3p2PwUZB1aeSNJCCUa6aarKFIX77nLzN5NE+NBPoPO66CNf+oz4xAXVr6QBfFaNB3lIFBTMlPCvoxjtWRRQuVqKakp1lwKmeE2gtoN1nl+xKrt7OgHQP/ehdiZhMg/f3b6KIV7hJAaBaciBeYamr3BvUYOP/80U/CI3Ssui47IugWMfhQniraGblb1x86DDSEbCKnznDlh5YqpYj6/uGqSzWeHmTTAJWAxTHqdSji0HAZDLtmdh+FKrmAZ5jzKNBdiE9p+sKIWdiHTCips24iFXyN7RORfeVMbXtOG3cJg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

Allocating reserved pages within a subpool minimum-size floor only
consumes pre-reserved floor capacity, whereas allocating beyond the floor
must draw additional pages from the global pool. Verifying this
transition separately ensures that global pool charges and subsequent
full restoration of the subpool floor are accounted accurately across all
five subpool variants.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 577af110835ff..6747a994d16f7 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -375,4 +375,49 @@ TEST_F(accounting, allocate_and_free_reserved)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Allocating reserved pages above the subpool min_size floor draws additional
+ * pages from the global pool, and freeing all allocated pages restores the
+ * full floor.
+ */
+TEST_F(accounting, allocate_above_floor_and_free)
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
+	/* Reserve and allocate 1 page, then 2 more (3 total: above floor). */
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_allocate_reserved_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_allocate_reserved_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 2), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 2), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_allocate_reserved_pages(&self->ksys, 2), 0);
+	ASSERT_EQ(action_allocate_reserved_pages(&self->sys, 2), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Freeing all 3 allocated pages restores the full floor. */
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



