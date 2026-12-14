Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C436606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5XDwMkO
Received: by kanga.kvack.org (Postfix)
	id F26C76B05B5; Sun, 13 Dec 2026 21:56:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EAEDA6B05B6; Sun, 13 Dec 2026 21:56:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4F596B05B7; Sun, 13 Dec 2026 21:56:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B8CA16B05B5
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:18 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 36E984023A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:18 +0000 (UTC)
X-FDA: 85541074836.29.038F989
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 2F9E8180010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:16 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N5XDwMkO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216976;
	b=e2u133i0krkHhf9ijr/1iA07s5I+93oDHpG0H00HJwdbSx/f1c2m5Gb7kgsr+tixm+IfxH
	f36U0JkDHm4GyoTxUDSEkXlQDz3ZywDMizFz3mG1RRPgQvv6e8JdSzhMxgLEj69v93aSw1
	S/FlULntf/1JgvbqVAgdKWCOPN9oPIY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216976;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qNFQJxQIJWWVXerCogGSdM+g0hOfsXI0mEZ0dgjUKrM=;
	b=125b3oTNGz1uNI/gMbhOyWkZDUAvOa9EtCE54tdKz54RljAGqpJfngyFLi9ynYnPk4dq0S
	mfEjRIOkhMBo2/oW1D/0UcKu3nRFTNZ+/ekpCr0Xbqu/TVtOiwx8TAubtCg5f/ixlG2BFX
	xMftxdkWvu9l+2N/mQ++SCtBqXI9xs0=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N5XDwMkO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C5F746185D;
	Mon, 14 Dec 2026 02:56:15 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216975;
	b=F2y2fRK/8vXULqHL/ilPA680Hw+5OxroU3ZlmCljOZmci8Auzj/L4oeDDzrWupJIF/Gr
	 5YWbQQ7pbziskDjnUnlquSZwDbLU6/FmD0ttGb//JhYEcbh2F62TWoskMFZYojdyOmrBL
	 k8fGgo9G6WwasL/jVpVP8frRiK1jOtKN9AbuaoUhyKkmYFVhKx9OPwtGz+/lMtEktBJhB
	 MYelwUbmBBzc26421kTMLKoYs4ovCqXCstwXMpuLb6f6YvCTt6pKI5mWLvw3ndlZKf4eB
	 YJagFnttePZGZY4aVtYXBuvBpzxumLGxCE/R/2/YTlZLpdOSIpk9x52NNckcm9eQ1qw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216975;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qNFQJxQIJWWVXerCogGSdM+g0hOfsXI0mEZ0dgjUKrM=;
	b=OjAjfCpseLwkXq42SEteT7kPqeG2zFp+JhvL3JTFSvMSWCb9utBV7XdKwos2tPHp59nW
	 PsNuo/7FsxECVYOK1ONJZRUddMMS96VNAwRKA3bBFGWjguv5eqM+VCttGe7siXRVX0KAl
	 UweYqgkKih+P8zNLBjebw2he6/ro77b+f9MC2yx+ztWB1hfrww8YZzODS5ZjtFYH8OI1Z
	 n/UAsALZLmo+1iWb7fmun90STwhosceu8FTnuzWuXlEgvDamzbwPMlbuQDcSW8fPUby0+
	 rmC5tB5EyoBB3dJWBEOybJ4zEtL19IOT28euv2DaCl3h25jYSYHF+ZHnzXlSYdKss2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C712B1F01568;
	Mon, 14 Dec 2026 02:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216975;
	bh=qNFQJxQIJWWVXerCogGSdM+g0hOfsXI0mEZ0dgjUKrM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N5XDwMkOZNlGXx1cu/cMvZYT0etktLxuvqE8N1Emy5IostLCUCc8u0zxWrV0Sv2uL
	 kK8LZTd6KS+clbbFfb+SioQMhzYmmnZf91FcseELxSoysPHtAqpJ+6FOGGxX7OT+3F
	 LETkr5H4xggP5zYotU8NglIv2MYVWWnJcnTaFfA3OdZuZ2P1VKdvqwdUtEyBWIuXLG
	 LE4gmh3ZiquEsktuZoRfVaNAyC+znFvrSLt5s9dZHDS00paI2npylH4Evxtvcq697A
	 FadYJCZ82ukJ2hEe0uxJ/7BVYEnPEH4TX244ADLEZtNzONubWUwdM4pfMqtmLcHKL/
	 vgLWLCFdvW2Kw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B1639538A2;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:09 -0800
Subject: [PATCH RFC 08/21] selftests/mm: add mixed allocated and reserved
 teardown HugeTLB test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-8-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=2498;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=YO8zbisrdhJhr57nqAWOL1ubrsqDcJnNpPBvJuqr19E=;
 b=R3ShGKw7dvTldUA3Nlimq80KFkFxIF6HfA3CCJ0BgGAUb32Ar0PbHVrMLbrCHf16eju92NDoL
 BECFpu5v8/ECJSvjo3ficnuTSlWENMKuxMQFNulG2qGMdzFYkmzFwaN
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2F9E8180010
X-Stat-Signature: oid3mu8or5zmwah77xtxtmkm1xnomjry
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797216976-292048
X-HE-Meta: U2FsdGVkX1+aKyASP21XShex8hKVixkPNSagyKGQSUXBiLkvo0WkuWURDYOPNUyjd9lkevLdpsq3pGkJMnU/12WcjvVyk8t59zEvcC8OnWt5TnPuZMw2ic4gTVnu/ZqkoQ32FDh2PiEeE8h/fq9xNiZxu3zRlJzn7b5TvOFOSC4D7EzweFgJKlZWDaW2x70p53UlCPUg/dqGKGxsikdc8/CVZGfCyc/DMZE4yFOM0BQWsOKBezKwvjRFlVOQ9sC0zM7d6ULMH41tcMzBvaKr+HV15j3XbrB6NaaIiV0N8+rUg/JEVyMJOwgXpbfhj2WRpQAe6r8k3+OfLPziwvFc9QYW9aoN2mzuzxhqGXAYfaBqMhX1V+Iqw8ILoBshfuePF3XEcx7o9nobilbDM9M9ZeEqewW2mPsNL+d8aQzc0BYKRUUrt579M4u/6/aPzBt42HMVrrGoTmKKL2CzpOrr5mhe0aG6Z9rSlc0Bm6PFzY7qTY75tTD9oZ/GskFBpyBzAY/CGDa8qN1tHWXEUWlYhLEza6Y5Mut2yPUCUSfrH5uEeSmgkZjNlQoALJhHPr/ojjKsaaI7LBstpNDvpBP/H+liaT+4ADdgBwe5VBEv+Z0+kW7UlrvER+SBpWvzTnqg62vcCRpdV4p72LPQCXat+F/NbGMW5Rxm3l53H8uVZZIEECq0SOkbGuZ58zuD4CAjPX5+JzAaM3LvSjoP0cVTVe5ayfix6p8I2wq7grJPQfDrSVcEHvfThf17YFL+af3OfihCDbDo6/Zq2qFa9Qd+l80q0EhIrmh3u1a863LpimKnN3PU/OvyONU3qbdYYenK1woZxNVSSNo8WMHinSvRJCjwBkhKJJxohMMKxLyCctpc/Rd5b6d0Uk/NwDZoL2JgPlqtVQ7oLVZeMWWhRFLXQrYUNUr51WPuBVpBjKEOFvVmWmwOA2HRxa7UYFjQoHG57S6VuY5WRgdjSoTLjc4
 NIN8qX+j
 vj0dE1uHYXinO2BNzrvtAUPGodsyDe0hDX/NBEdxANKgsDAOSEqf3u4pUIihOPDceYwvaat8pWAOZyBi0s3N7YfNf5oOipCLh9i9rZ1B7OLXWc7tEx7KzCCEaDT3/1ZTLul/uO5bd1nY1HxARhnC31ieEo1zUwBza6DvZ1TkSjZTvaCEAuWcHq4FbFpMORT+n4J6wJtEOXz3Mm1uEWTOg8T27o2deeOCDf9h9NqXZJViKoL1seYMscjIGix/IhtLcIOyINS+XbRrO/i2RaEhRhFNlDN0p89Ncf6IEvdN14qZbXKoACRhFmIhGZzQGCsKHcmYz6QnByiV7R5y9+OfkOONPnF2hUHgiQx+G/8pG5kHRgeo/AUwBgq1CwE4JQygkNT8vZSdHIVCEontijJtlfENwavbw7duWjUOUgtbY36EVPJospL8n+21oVlitzkilb8le/w306BVEtUxz5tbdlh9Ueu8K0d3HIF5mn1iUX4tNwulCBX/LqFkXGgKCGXbAeRFHeogZh2/lEsFhUWe8Y2idEl69UXJQZ3XJw1YfGVflahj0QMlBSsFYMTyLmAxe1rSsBxz6fNO1nhkG6DkvLqIZk1KN+TDkIQ4ATww80OnppqhboKgHuqzrIUpZuLY2tMiLs+G2DOLuU9D6pXiWbLQEWV4JLF5ElqzOcaKM2W3Q4SOQ4Kc7M2C8mOa6r36SZbeR4R56SFMkin3ngwqmG9Xd83y9j25FUQSlzi0UpwYQ0R9ZpNWU3nExloZthaLzYDAF7S5J4CDXs/tSB0JRAUAthA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

Add a test exercising mapping teardown when both allocated folios and
unconsumed reservations coexist on the same file across all five subpool
variants.

Tearing down a partially allocated mapping exercises both the folio-free
and unreserve paths together, verifying that the accounting accounts for
the split without double-releasing or leaking global reservations and
restores the subpool floor.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 36 ++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 6747a994d16f7..df7951aee4c6e 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -420,4 +420,40 @@ TEST_F(accounting, allocate_above_floor_and_free)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test tearing down a mapping that has both allocated pages and unconsumed
+ * reservations. Destroying the mapping releases both the allocated pages and
+ * the remaining unconsumed reservations together and restores the subpool
+ * floor.
+ */
+TEST_F(accounting, destroy_mixed_allocated_and_reserved)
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
+	/* Reserve 3 pages, allocate 1 (2 unallocated reservations remain). */
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 3), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 3), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+	ASSERT_EQ(kernel_allocate_reserved_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_allocate_reserved_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Destroying resv_map frees allocated and reserved pages together. */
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



