Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61B9D606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkvYBzj3
Received: by kanga.kvack.org (Postfix)
	id 07F7F6B05B3; Sun, 13 Dec 2026 21:56:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0082E6B05B5; Sun, 13 Dec 2026 21:56:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCA376B05B6; Sun, 13 Dec 2026 21:56:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 57DAD6B05B3
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:17 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AA913120230
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:16 +0000 (UTC)
X-FDA: 85541074752.12.257DAEF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 9500BC0009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YkvYBzj3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216974;
	b=QHHvy2Ysbs7kkO+ZPa39w18B8GQ4RPgnGU2LTHuK4hF9OB7/NcxF9WJfPCqV48dc0yfo87
	i53TRlZPpWbmFbdhWc1d1i6H2Epr7QCH21/uMtWR1E3UyduVz5klTVlUtAojCFQVxzWnB4
	XxOsD6La2Az4AbztpBEXeyBUR18iSZg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216974;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2vja8h/WwbQtW62i1bn5dBePon35B4WPRf8Tf9xQjIE=;
	b=mu21HNSSVNdBCvHuCraZPF72KX8oKH2P5m0szCg21jbtkITm2f0dAdn4Tvw1T2apCif2E8
	75TcvEglhTp3cHHHJfFVw4omFfmvEt3iXZnQFgTJBQq19+O1uW5QPVZdUf7xucT+ByNnEO
	wSbCv8ThwyDqD03r2mE3jZDBgSAJj4s=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YkvYBzj3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 21DAD6123E;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216973;
	b=p74PkBV9iQvSL9icxB9bOWRjdvqeEepe5LP4Cu0DliNp3gbcBoP5rDQUtDYzZSX8xVfS
	 gTVUobrn7ESe9phtd9FGLJdYpwj0Jusml5M0VHkX+gpELC/o5XKAZnBttAd7LIL7Xe2mO
	 Q+2RtQg+h+AhK5Uo+5V0u6HBbEjbPw7ZZ2n1f5YsgBkA6CnCQg7mrUJqcy4x6F8zGI0n+
	 T8c195E84nWFQ7MPQIyQGDXPFT0ZPL/xTKN/yDD2ex/+x1LxYgC46oge6LnXB9yDCf/+y
	 G7Wobv835BoDxJTBedzUob8qGEE9gIUKCx8TxHGQiuoeo21yZVWhMXRaDdrGRsdt8wg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216973;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2vja8h/WwbQtW62i1bn5dBePon35B4WPRf8Tf9xQjIE=;
	b=mYnSqAydLGY0ZM/BcrV2Fv38768Epzi5iy2HAIBGqxo34PNraNMsXrxoOlUiwy02UTNE
	 Jw49YtxyVq457S1ynnU8mj3IC/Zyx+HFPeffc+YcVmVX9LiayR8zuFIvlXcPsiDUUQZ7/
	 XFxPZQ2d44MOizpwh4ml+bNo01gOgV5ZcK8ZXJFsG/59RCegRoLufu+W8kA69jomqE/eY
	 iDe/w354NGF1qldZc2t8rorJkZLdls69qfb3GyVSTz8oXv/fZJCOLLEs4XFolcteGvuAi
	 ZT2VnQJi+WXBGvlcZewFvv81oEn9LO7noMytGfJThC4617ocM2Gc4Sdoo5HZ5OOBbaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 228EC1F01565;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216973;
	bh=2vja8h/WwbQtW62i1bn5dBePon35B4WPRf8Tf9xQjIE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YkvYBzj3/n9VmBzXfAK4MFajMoG6bysTSDN6OadujYaEW9vViB/u5eSv9zu1jL50g
	 kluNOELFrhqRxDUUjS7V4xC0Jq6UvFsKdbNYLLt7LsQwRhA7A47RhUjzeWXnq5Rc+W
	 PHx3p/iuIh5yeQeiaBIAx0oJj5pFa6NTLOHNQWc9HtD9O84MDX2bLw2ZKfo0JP4/1v
	 j9idzxKzDxlcBxvqN0OAVuEi6nZmBG1uVVapSoWjcswt/mp58FpBcsHVH+2jwYGUyV
	 9Jwg9IdI0yYLjeMT2VBmZmcGxKXhdEdVe5pTRPp4pFftV/J7GiLDi/391i9j0hWmRL
	 pCxq4vAn7ohGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A25F25388F;
	Mon, 14 Dec 2026 02:56:11 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:04 -0800
Subject: [PATCH RFC 03/21] selftests/mm: add HugeTLB reservation extension
 and teardown test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-3-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=2581;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=MK+SXhJkXQocYDhra35ynHzFL/NIZWTkDmzWb/z9nxg=;
 b=ybF5YeL3aoNCKJWe/fCdwYT6ZAwmsvjSV/S4g1kBsw8SzaSqzhPZCwmChA+aCZcrbMAJmLf8n
 XPrdEKgq9P4CIllcDPmSRXWUqLz7Df+96Tj8UF7qMff8MseQSMiBmf6
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: nofxpgtct3khup6kfu3cwbt1s8fa5gzy
X-Rspamd-Queue-Id: 9500BC0009
X-HE-Tag: 1797216974-346258
X-HE-Meta: U2FsdGVkX1/aCnrUjIoVn5Ate4goInWP0CvDr97o7cdPItPuGEzpOSm6aXA8jHxklBKcTKGjaZsh4VkoQcC7oEBiwlz5j/4x0juAaCoaMEm/fU/qpCjiDnwPMfx7wx0P5fQPgVgE1DYvw4j2vPm7KTE5Sw2U9lVpN3CnnZ6Dr5RKzlwCPAYq2n3IDOXEUDouiAZytjzIj6c/9Q3gRl8SSnvUMJma1lV2O5QceDsL+FedSBsstvRAB+/cqXTtc40cCWI38e3gmgQuhVSTbxY4jvskz6Z3X60kxkMmEChrHnkP6ntz7dDfonnEDaj2D7yFt8S+mLFog9Wx9JRxKjQqj/PmL9iP/uYix7duAo4QtSJVbqSh8YHSSMUrsNu7UrAU+EH+OhAOMvUw9U9amVWuj7xl400udV9Ol0lIzVsbrQ9k4AUJ3KRCTrGBbLjj3I/OJ5CZh+8AVEbTjo4Silp4UUalC+IIPWRPcGFH8E7fDukaPr4RSZpAWv++W8RT5UBlk4QuyktJcbbn7fXx+VVkDI1CyylyLKijPGKMVtcAMNdqPoINBDCEtC/t7IeLZW+YXWk+9RxgLbdszDB4zojcta7gzbMwzbg/CFHLng7KRJmZxzKPldziHrtnrX68ji1U09SduXXxorR/4UhhEskLmLISJLNPSokNgF5fSqPCBRgzpl8tWb52bve3d7zQJW2P4WQng3rCLmrA2PcJoQJoQoueFNjk5TUc79OnheyoKS2MaexfrROoF5Hhr0bKrIWRy6Ajgk23EzESemyIrRmHVbIz4HT1S5wa+ozcO3Lna1s0vCzXFfKvo/VnUUZ1g82Ehv/+peXP3tw52aVMFuRKgdY6yANJ8TWh5kTR4CrR1103fuyrP5r0ZFmAcg0MlaZ0j1stCmZaIXtFS0R4KYR2E9zRZLpRKEQ7Zpdu9ICzmzbPZ+mHukP7pCE43T8WrWArZZJLr1+A24Pm2krAYaw
 0Og3BC+o
 h63vTD87qirbq1Kphd7fs5QQBq97SszgHyxWFkdz3/Xb507VQHNG4Fpq5WRPdK3vWntoVVjkshpxkLz1NBBcEvbX7kDXT28NK/IIvDcsu4ntK5hoKcw2RuE5on9zTrZmmaKh/LRBOg/3x2GSU/uLbPpqdBbbvSTbai9o8Khc4JoB9wg+OAhY0JSYffBj7fgnKBkK23qOn1B+wwVWKyaUiS8pnyeI18I5GjyybtEemBz5jo4hk10FcLkQLCEqQdSuFNzI/C1VXxnRHLoXFMgGSUP/SLjgZ6CZQ5WSxN0QZmJcRJeYzjDfVBvOUREM2BGezMhP4Q7zHvicpWtGOr+9CQngVkFXfQ/Zq9bKhmoRmvESd0Ng43WJ2tcTpUWwHUYShpg+UQF614VyCblLiHunKX+7130ZcFCxw9gRcnsfVl0LQ3CTVEqysic3qimGvwzidL2ZlfA/3MVSbM69qv2FmnF+t0BtUp5xr6YWn0CEal4HA2ovCgr0Z5HQnZ5WYnbxNF4iM7nQQWotCCzkeQ4SfLuOR07zpaSWGSQWBQlwnFZNB+zfLUAZho+bpiR4Ant70XKwUn7Cm35JtbYe4tklVzP5lZfsIEGCAmdgYjnVA/d59r/KWZfCTFDuBmA3nmjP3xlAPh+DnyJ2filzB5Xf7GXHZIygmJa9JnM7NLls4NpUuy/isTsm0gRmBfwhuv1vwrAsCSpK06Nj2igHbx1TKjW2jiA/qwVTqBnHhCF502s5vznXUO/ei8F0kHupupx+8ZWFKQbT4zWgvLENzXzz0KeQ0NQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

Extending a reservation past a subpool's minimum-size floor switches
accounting from drawing against the upfront floor to charging the global
pool, and tearing down a mapping directly without an explicit unreserve
must release all reserved pages while restoring only the subpool floor.

Add a dedicated test covering reservation extension above the minimum-size
floor followed by direct mapping teardown across all five subpool mount
configurations so that floor restoration and global pool release are
verified independently of explicit unreserve transitions.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 35 ++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 5b07ed9addd39..415ee4ccc4002 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -223,4 +223,39 @@ TEST_F(accounting, reserve_and_unreserve)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Extending a reservation above the subpool min_size floor draws additional
+ * pages from the global pool, and destroying the mapping directly releases
+ * all reserved pages while restoring the subpool floor.
+ */
+TEST_F(accounting, reserve_extend_and_destroy)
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
+	/* Reserve 1 page, then extend by 2 (3 total: draws above floor). */
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 2), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 2), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Destroying the resv_map releases all 3 reserved pages. */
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



