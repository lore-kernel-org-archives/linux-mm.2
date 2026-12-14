Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AC2A606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcpeo/+L
Received: by kanga.kvack.org (Postfix)
	id B07E56B05C5; Sun, 13 Dec 2026 21:56:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A90386B05C7; Sun, 13 Dec 2026 21:56:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 931306B05C6; Sun, 13 Dec 2026 21:56:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2464C6B05C3
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:26 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7A56B120230
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:24 +0000 (UTC)
X-FDA: 85541075088.28.B9391CB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 5DCB78000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:21 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="mcpeo/+L";
	spf=pass (imf02.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216981;
	b=uAhQzdfPJesnZZxRriP9houe8OUWa/jLSCoKnsFJAkdVHAe5t3pyjGsJlo7xECf6i7FPlg
	yVUTQzWkvUefLXFKqpW2RqLxEAvKhluDD2OpZdiLfbniVeySGqoJW0bx6Vg3NnYCO2r7/X
	lsn7rP9hjueqbrO5itQolXlceDH4QNI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216981;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oGRQFCDjlLlsVOziJIMUDvBL+GTCkkY1FkGnGclLlB0=;
	b=c4mLsNiF74bSMlefnI1DfK7C4m8JkbUvwPQ2u3WxJAjD+hugggIb8vI3pBzzefCHIGTB3h
	GgD36CVJwh8wuSxfVrMT0nFSaMvOxLMN82KPap1lJA14z5V/5ldR4PATlXYZYSBb9neMO+
	9TUpySCmSY/NrgsQgoW4DIh0M7ZNB2c=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="mcpeo/+L";
	spf=pass (imf02.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C7C94500A;
	Mon, 14 Dec 2026 02:56:20 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216980;
	b=EL9XEmibizatPQCZ6F6X8eDXZB2bJfD4BUTuBKpRWA3Qv3kxW+zUiSkBsqu4TuEJZkf2
	 twhEhRznZOpx4QccOfK4zhuh++uEQY3ePFk2qMhGf11gTNYERGEkCwq1wtFUycdgiix87
	 gjUrZ/gzSNJUVq+hlaRTEUrfYVOFE4Q2rzWgKjFcgLnNcB2JsakYfEefEdACaN8LlpQs6
	 Ty8iqY2H9kTkuqM6JvMGX2+YOeUtLaYN/vgnDVtvA/xR0azp+vWrK1Np9b7rApFl2AD19
	 bdkjbyoO5qomcwKy8CCPEzRMubU5mmE8/R4KPtMZwK+B4qqlf0sS/zKCKOwJLFZyqIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216980;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oGRQFCDjlLlsVOziJIMUDvBL+GTCkkY1FkGnGclLlB0=;
	b=HF/APzxaNkpl28v6TFXUL9AISn7MFOBw2FVOqrBSlpWUrs8YavpJEuO3HLGQ5j2GH/c8
	 4XiaC+xe9/05C9SZjletXuBMJHjECVoruN+n/8bhOKlf5QbYmS+NXccRpAFCStkFX0PX1
	 asxjv85kTL+lxKlpdP+b0/0rCfqTG2S+Rym/7wUWxrwvpQ7JwAPeaKi7k8p8ypcRMq9V0
	 H6BZzGHOPLWlH1wJww/USt/yuBruaPNeRAVOQrQEwDr7W6l5sC7T2RaeL19Ez1M4feCAr
	 oWaVniwIkwBqWnD/TfRm/sANCz3iA//4c2Tz7RuLe4Qrfu5ccrJJ+ZOjlmMStKA7fwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BE0F11F01579;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216980;
	bh=oGRQFCDjlLlsVOziJIMUDvBL+GTCkkY1FkGnGclLlB0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mcpeo/+LuPJZous5yqrwyl92K8AQMjwyW6Xh/8aXG9R6OZeTBVcIANO5/2R820UFQ
	 vNJxfWctiGFkM7ND/stad/YYE4Hpr3mp62aot9wEU5hoHunAibL+ADr+788rpLaTGn
	 7HuuOyOKjzS06RZOCJkLFwpwosOLIkOdvZaLhAJlWTKMiAT9lWSUrKyx9FFXB38f5z
	 et71cFRPzHh/eChcmCW67OvBaP4QecT1A/oJncDEgBfyZW/wXLcJ5X78sOyHaGbKsa
	 YO/2p4Co1w60JA3Os/yJnOoKbQTBi/FJuFmR5BLBuVkYClJXCAhX2jJYyjHbGRonWv
	 VGZK5VTeiHtag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BDCB1538B5;
	Mon, 14 Dec 2026 02:56:13 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:14 -0800
Subject: [PATCH RFC 13/21] selftests/mm: add unreserved allocation OOM
 HugeTLB test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-13-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=2662;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=jhOZ8DRLbkzbEJOPZhyjbptk+OGMRkns3E3h+yKmdec=;
 b=MmremjSuZf1oHWDmK7X4W5y2zJpUPnrE0xxd1a/RVc4+XTspdWct4SitZ3YWw0VkYpf1qOua4
 IvvuHE0fg+hBzb9BjjiM8UQ4QD9F7o4Gqyq/N9JyuBSlsUS71e0wAzG
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5DCB78000C
X-Stat-Signature: 9t3jk3eyuptus6t4ttsm15xcojckef4y
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797216981-367311
X-HE-Meta: U2FsdGVkX18UUju9ifJaSh6J99XCn3dTf/hH6sWrL5c3sQ0efSMkNJkc5hBu8vl3uT+Clc4NWyYI748fAdx9+jms0rI8oFjzvSacf0ktgeymqkUUQRKA3Y7VLi/a5qD4GFlue5mzpiUZHCeaaPVcHoOvBiaRh6WShmBHbtuqsmx6kRYoWnJ6OfdqZUDJcVKPkZKhkTNXs7G/Tqc4+mDSS/YbSnXPB1EtAGPYmswdQM7l0lnC7EL2NJNetBs9fFxlc+1dUmvquoPavnx+yTiUQNdzGMO8mN4szuzBCyGGTbwX9fTucaa62+LT8l7iSuzNCQKKF3RDGOVxrRc6U7blFkABAARu3X1FMZSh+lhs0f7DRsxGuZHwQXdzt+v4WgXjNv9VZWbTYIzgttL1iTLux4OwiZ+12MTyYO19772B8+D/c2LBafTU0D257iqpo3Svb0eyQBsWDbUbKKP5Iq7OaRGxJvN6zbvl2bhnOKLRRZ8lm+zkV2namA3KFL3IY6Kql7SDQVnOcQW9OAWZoB9/SYBgapkuijCJ+Wl7ije0T7J7PFSFj0AkcBC/sRjK4YSj0/4AhH0JCp1NYx23YvY4JbzorUS/zKVmGHv8nc4wYdDTxjcwK/XqLvQwtLMjPj3o1lPqhaSNZWiiuJXdmitq+vnlxnJPyHaOwc/jXCP7LUl7fL7Wft0CI/ElBafxQ2qU8be1o3TA2CmfdgL7Zxp/3m3LjxGuSmtfJJVfppbAjsqODfeG5GN9pA+MR6po375WYOh/IyJ9Ka2HRaZrXYGu5vHNtzPPMIoXTCRpTHIo7xQx6KgxPDn+pMGOhg7N6IGi8adRH1uppRKW9em6funrOlWjfCQoXboUl2olKeNL2T7FNOMRjfEuaxJ+MFjudIslAVvLWN0v91AN9TZ/uVBDuEFIv5FodkB6WZ4lUrYAKhuPMKTlkYvP71uBqqW7dTVbjPHCIinE8bERWOaKEVf
 OzJfJmfa
 +egQiLakJAXShYZdmV1vFjR0PngyiWYJ6OCTpY05+9HqKAkPBHQEysgBSoqkfSqPaA9pWS/XWPtQOwZYWYoKZNDA8M1SK2WrHjDvp/qbtBJOWwVHdVjTz2FlfxU9P4P4iF/tY36c4dU7HWxv/00lY32kZsyHbTZ3OKxIEoh2n4wCMPiMBimaPZKMJsFBUa/kaNdiej+DpL0D2h3OR5qv0V7Q/oxiNRBXI6NbwfyGfP8MfX6x5IsQlOOYVRSGJnHE8fe41c/7DlA/ql7cYF4S+SEFg5C4mSvMRfr6Sa0dOfy89WrjT61GO5UWObVbZx3o37LDE6wtfuD+3ORgPAafcU4YlAOPomGn340/0Waht8VGfz8Rj+Q9Z1agkDnfhR8zWzGGKNxq+qmxey044pMUZvKGE2C8BG1uMrZNzt8JSZNKI03xzX9K3PoBTOsx7SnNhNnU7ao2969HwdG8ohrHfp5yQ58ORNVx4b1mUjLiO7mC0HtOUHn2wceHXr2yNbLZETBWyNwkqagr6fBtYI+9WVOxSwtzJC4gqVh9b1js9irxqFCjgp5qvpTDPEwzjCtJEnJPzz18V/oIybxqpXR890oh8daQ3w/l6imX1UXfUDz+8w368YrPUS0yQl4SjcuOOxHU9T53rRQp0DxBXIm1Svi8+mknCKvL6jjDJAAJNlKtk39AXauylkI5IDT9ixK2sxp9lcHtke3NgUmvfPJPJwqYybWw/OcfIKuk6KAO0Y7W8b1mpzIVShvB+Jf/q2qBg4gY28h8gov7AiCy9GxeF5nNzRm35HxMotR0B
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

Verify unreserved allocation ceiling enforcement and atomic failure
preservation across all five subpool variants.

Allocating up to the subpool or global ceiling and then attempting one
additional unreserved page must fail with no space left while leaving
all accounting counters unchanged.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index eeb4dac428d77..45ec8d4890c9a 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -617,4 +617,49 @@ TEST_F(accounting, unreserved_partial_free)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test unreserved allocation ceiling enforcement and atomic failure
+ * preservation against both the subpool maximum ceiling and global
+ * availability.
+ */
+TEST_F(accounting, unreserved_alloc_oom)
+{
+	long limit = variant->max_hpages != -1 ?
+		     min(variant->max_hpages, TEST_NR_HUGEPAGES) :
+		     TEST_NR_HUGEPAGES;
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
+	/* Allocate up to the exact subpool or global ceiling. */
+	ASSERT_EQ(kernel_allocate_unreserved_pages(&self->ksys, limit), 0);
+	ASSERT_EQ(action_allocate_unreserved_pages(&self->sys, limit), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Exceeding max_hpages or system_available by 1 fails atomically. */
+	ASSERT_EQ(kernel_allocate_unreserved_pages(&self->ksys, 1), -ENOSPC);
+	ASSERT_EQ(action_allocate_unreserved_pages(&self->sys, 1), -ENOSPC);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Free all allocated pages: subpool floor returns cleanly. */
+	ASSERT_EQ(kernel_free_pages(&self->ksys, limit), 0);
+	ASSERT_EQ(action_free_pages(&self->sys, limit), 0);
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



