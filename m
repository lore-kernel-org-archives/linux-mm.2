Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA024606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZTZkQcJ
Received: by kanga.kvack.org (Postfix)
	id 0F2C86B05B7; Sun, 13 Dec 2026 21:56:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 056CA6B05B8; Sun, 13 Dec 2026 21:56:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E149B6B05B9; Sun, 13 Dec 2026 21:56:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 46A5B6B05B7
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:21 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BB5E080245
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:20 +0000 (UTC)
X-FDA: 85541074920.08.539D3B2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id AA837180005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:18 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HZTZkQcJ;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216978;
	b=wtFpbEgaq5DUCmv5lvnQB+b7TigzMZu/lJ9F13XhTg24mJpRUVEVuWoTNAtErOrjiJ6WlY
	A54qQcXxfkrfgNQt02wRiZCwfmhTEzm6xnriNLNBG70kFt1CPRz0MYhtQsKFivXBBA96x4
	UjC2peJZ8z2OimnAX+Ob75CdxmOGB+I=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216978;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r6wMTxCuUi1myFh9bWzFI/hljhgJj9BO1sZ+Hs+h0JA=;
	b=Yza12M11oG8TkeDbK52F2jH4O6cq7nmKsOfq/Ak75xCi36Z2yIGGK2geGOcLgVDlBxeaZ0
	znc/4ln9v9QbDCTdHYblit27mlQ30kZ1H+U2/1cY6tYFasJ47nrsLw+ltcMcc1XlEBwgQh
	++SLTBHlW9gMYT50pPqdUH762+c0jlM=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HZTZkQcJ;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4BE2261864;
	Mon, 14 Dec 2026 02:56:18 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216978;
	b=tdV7JLBK2/qZ6scfddiULIzmAb5C+YFxdX9pEMuAug5quF10DXgn3ct6C0QayhqTERmF
	 jlPFp+BLaz+r3u4DJcu3QnBML49u/+oKLAZfNn6Pwrh6c9POgd0o850DfncSklgPLMbjJ
	 hIjFtBJcplPv1HLO1u8g6Ng8GKrpq12hBtigENcAPFNSPCgEzsRFj06wk4kG9oSXfBidc
	 dLDd6+QRXOaalRlLVcSqJ+GTlsU6QYOLEzlpY8t92SHSrktkEDgeZqFPZoaL6gewUnnwt
	 nBs0WLWhzggzp5iCs3XW2ykzAXa2CA6IjnbdaRapBggHHpVB/bXlYv6DQ9NSiu+Qslg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216978;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=r6wMTxCuUi1myFh9bWzFI/hljhgJj9BO1sZ+Hs+h0JA=;
	b=rxJqgsNSstY65/IFDxTUBlchU3icBJ9ztuZihZj2cEgURkqbzsKazQCigxFnR/kjQwdE
	 +FILHXU9xFpdBDMPv3U0Z8vUkzu6EKzZviT3kzQ/7cCSi+7UA3j0oD8RSHqtk70rMYKpd
	 /ZRivhNYJ8Nd3Ypu9ZWi7bRSZIEMK4Ueshg24e61763U0lSfXrjqtHsuXDrrciZ5lHvRV
	 Vj4j8YSkjvv7qPAaaXP6cnL8RJ64+Lxad24NkgnYZmWONH12okZfdf/w4HHbr05HDQyQ6
	 CeXYIRhAOPNmxnepCNn96OTHe0alw7UAq4b3upbY/nwXNq4ClK2YQsS3g5L1jnsJx+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 869471F0156B;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216978;
	bh=r6wMTxCuUi1myFh9bWzFI/hljhgJj9BO1sZ+Hs+h0JA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HZTZkQcJhQUCxFflvDC1AaiGkTo6cQfJMixkkxk+WCKAEvlt4d4Gt1xXyVuIHA/S3
	 1AEqTO6XfXvD6Lm7vUNKJE33syeo4vW7lRdT640KXgXcuUSwhcKESfCjyfhZ9VO9Nc
	 bOriyOBnomiKVmSFLYp7xHJYYyNpoYFWpAUo2/YzNL4wkoDe7F+p7kJ/+K3AYLP0eJ
	 JTK7mft7M4FnP9lZrKah20O+hNDMkOuncaHzijxmwquZNzfXuhpLbZFwQ/Q5SjHQex
	 wsFkRgpaxBO8cvNFTRKmlsXtPhb/Ikyr9TrxnDpTK2DlXDQi/CoZ/KQm8AFvfcQwIV
	 fh7taVOCUMP+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 89694538B2;
	Mon, 14 Dec 2026 02:56:13 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:13 -0800
Subject: [PATCH RFC 12/21] selftests/mm: add partial free of unreserved
 HugeTLB allocation test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-12-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=2951;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=VNLObEhAvSwWnHd+qglVJ5Lb0ACzgREnOs515C5m68g=;
 b=aTbWRko/ZCEwY3nUv/X8qhKSCxJcq2Qq9TM0nxN2SEduZbv/CD4N2Q02s8IK5fQvWw4STDu2G
 PUQQa5sUL96BEofLSh8cT9hAM+LJsUIry6OOfwPIArzYYrRIFh3cfri
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: AA837180005
X-Stat-Signature: yfpzcme3y73zznbmpppjn9kxc9qr4wem
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797216978-646928
X-HE-Meta: U2FsdGVkX1//4Ija8o9hnY8GP2YhoUctlb1N40cW2vkqWXvhITZByqUg8b7D5XjisNZLNOiesvjgkqDD3XiBMvXPT2RaY4nJk4FOA/w711fya48aMOPBSJLIkOBYQZBKwAaHID2OStrz6IUwegH/5h926ngwMsZwExcaNStPHjsG6S36eLQ37J18dyUS2OLE+384dqBlafwqVw+VqE4ZGqzVqEQLeOlodyBTRxNdC1z+eZ5oTBs8jSyKGMFZTaa/+IOzS906Z6OVbAzbPEQLmiHeinFz1IH2FawXdr1ij/WKFA6tjXHZ9VlcgSaeZMi9Qim3P3w+21apKby5cTx5DHS00QLDaN94Lda3qnnb+GVX1bwku/IDKOjru0/B7HuQhkfrkcPX12kTl+AcZGeNYbxoEI0CIFNXoQTeSIGu1X4HcKo1WodeR3ioXIPvReIKXeu8b2udkzSjmyIE44gG5jgxQFg7711OtEzcWa9kPG65wvQeWIrzI6c5BuMMqw5bzR5glUScH6hnZrvDoi2ldMtg6G1aTr5j8FLby9f26Y5YpM13s9PadEnrEQtV4B6X0SzmwGiW5DQnWPMCtnUi4iwYHQ0Z83CSqfjGbaITy6udfvlv2Ou0A87VjKU3Mku3++D+GOgM/cV7OtRvnaILCP/F0cay2uB8OAHB7SZ/YHtkT9tvT2aZQ34HqxYPY/oWP2b14yEJe4G0HcFhhj7jM6mhpBBRPmG3L22TDxGk+1Ds2PRoTnVHYXem7H4KkUGcVSXsW9giI+9JUMCTBKDl0HYvQ6Vgssa5Js3DJUTGH3N1m+AhS6TNApqKCJSAxTkF/Nbat5s9f4EnPa/YiyaeWQojW/87NC+nrDo8i7vChtli+Q0gE2ZqWVlcH654xda0qx5pd2yinP9SxzKDpC7Ru615sOAcZ7p3iMVJpy1MukUvUtMSJvEr/nz8wL7jsYbtHajybJC0g41u3XfXQ5Y
 QoZMleDb
 2Zm4TRsc0BfueDRAjZOdFveHiupIMWuAyRtZ0LINXgFuaOG5NFATMvM0ao2XL36HO1LrkwNipWJ+jLX+sDmYZWcfz43VhquqdDRBn0nRyLXE5FlcmpiG3kfZIBRaZxXCLRUMw5vZWiSDkNoM5fRviVWse6ci+fS6/6lMtuee5p7C6nqVq+Q39qlYozhCADF/2RJaagq4c/oxkryHLH3sdLGXfZM8hEAqYsadSOcP9WOsYSuCyzx0dT4uFoZNrWgrHHUNd+eJCkZyMIaBCh9+M43vSMBQG6iebeRGBvJbT2Iv47Xxx4xcdqSIu1W3ViCYttMfa/cbgqbItl2AERcstVV5+ysgAhGVE1ZJbcMFV08kypieZmmN4y/k0AgsasurADYL0bjJmF184A0IVUrMAx7k06fbTY4EqdFbzT9i3aslQvztm3Sz8AN+RRLspfpdRDXso2cu5yEXx0qqSSyAISN7bUS4Zp9R/wDSqVs6rbHLKMoftHNFryl0Tw8365n82d8hLMmm/W15uXt+uGN7MOVwT3TI3Gbq8hjncoE+TdfgqvB/FDLMqUz8gqCijdMVz6svHK1zIXmze7D1M6mlIVWBUNUokid526NTtYwymMGOcEMmSkYivFoRMlAt9OoT5whGdUGUGBB4ZEqXiBg9rEZTQ1R6vSC5RV0ioLLHBWZgGmvayWP3NXE6uejaL65YtjzfjwtuRBflI/wsuRdCk+kNQ13roTaw0jRq0QJWaUQnp4bboLQfSoeMB92aViNnk3v3XgBlAFupjhTr7dNOBiEPbieT2DR/rHQjx0IqMPjGic4g/A5WZpHcFzlFBGuplrdQH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

Verify partial freeing of unreservedly allocated folios while another
folio still satisfies part of the subpool minimum-size floor.

When pages are freed while another folio remains allocated, the subpool
reserve refill must be capped to the remaining deficit below the minimum
size so over-refill leaks in single-folio free paths are caught.

Suggested-by: Jinmeng Zhou <zhoujinmeng@bytedance.com>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://lore.kernel.org/all/20260907132055.26696-1-zhoujinmeng@bytedance.com/
Link: https://lore.kernel.org/all/20260916-hugetlb-subpool-always-track-used-v3-0-38aae9b5ccdd@google.com/
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index fd9b29389ed79..eeb4dac428d77 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -576,4 +576,45 @@ TEST_F(accounting, unreserved_alloc_above_floor_and_free)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test partial freeing of unreservedly allocated folios while another folio
+ * still satisfies part of the minimum-size floor. Subpool floor refill must
+ * be capped to the remaining deficit below min_size.
+ */
+TEST_F(accounting, unreserved_partial_free)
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
+	/* Allocate 3 pages unreserved (draws above min_hpages == 2 floor). */
+	ASSERT_EQ(kernel_allocate_unreserved_pages(&self->ksys, 3), 0);
+	ASSERT_EQ(action_allocate_unreserved_pages(&self->sys, 3), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Free 2 pages while 1 remains allocated: floor refill is capped. */
+	ASSERT_EQ(kernel_free_pages(&self->ksys, 2), 0);
+	ASSERT_EQ(action_free_pages(&self->sys, 2), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Free the remaining 1 page: restores the full subpool floor. */
+	ASSERT_EQ(kernel_free_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_free_pages(&self->sys, 1), 0);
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



