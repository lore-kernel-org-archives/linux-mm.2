Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A9AA606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjkVWsCs
Received: by kanga.kvack.org (Postfix)
	id 738616B05BD; Sun, 13 Dec 2026 21:56:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 64C186B05BE; Sun, 13 Dec 2026 21:56:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 476756B05C0; Sun, 13 Dec 2026 21:56:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 019DD6B05BB
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:22 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3266780201
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:22 +0000 (UTC)
X-FDA: 85541075004.19.0A2C04B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 19784C0016
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:19 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JjkVWsCs;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf28.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216980;
	b=PyoWRmKsfemIQVIi7aWsF7vqpJ4a6AiPsXLIaFoqged6VhgKKHrE2FgHzsPyPe5Wt8gvLD
	YjTem2KaYji+wYMDXG/hH82Ljoxf6QluXQcBsnh2v3E6UGS3PTXwsNhVTcznrKGBTXUSQI
	MZCdFQfcAe/ey3zaDqhsLc+vsWk+MMc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216980;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XGi1dpqeUMTbFY78Yn+y1WTVoA1GvOBAo7gjVwuct8Q=;
	b=NsXKIU7c0QvdVnzO6aCi5iMYd7IeCoAEqeocDPNOQsV1SQ8cPW/4BMtdWAD+/BLgZOH+r0
	/nSl/2vOjjnZ16pOW7nTlopdj+chTDmC0kt+MeHHPvOONrctLJRD+dHzn3fpe/Ho2AIUUT
	jXToyZs68x1jYIVaKHoZApiUSbYJ/UQ=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JjkVWsCs;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf28.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A718161B3C;
	Mon, 14 Dec 2026 02:56:19 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216979;
	b=PMZraCc2+eGR6kgOHL9nOOU1HdsFOe9c/Wm5KKE9waP74+juJ7LLRL5Nm2hSeL5CsTd4
	 wDmEJSCd2SbIEJOwqw7gYJ5VDJpp3Z9R08QUOLJUw2sXglIkHknnxbSZQqcVjSrpdo6qb
	 7GZrSrR/Oz5yvwCDSBlqLqOpCJHbFB0KYIH+cZxApKdgPtTG/Q0cosG8k64ZA7KP4T5Pj
	 X5mqyhfDjQFU8vVGuL67x7rZ/P5ZwQrxkKwXaBxF6yu1RppbJhwbAE57vhF7XY3sKz1XN
	 CQlGdiNP3N8XD7CyIxMvza19vE9aaWS1j8+Wfx+qCKHIISSKn364GjjqnLHH6VI/gnQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216979;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XGi1dpqeUMTbFY78Yn+y1WTVoA1GvOBAo7gjVwuct8Q=;
	b=irvWbQDIZAP43+J+i4lKhW043FRbQse2Jxd89x08qK1srDfX26APlDAJPKvWnfpbKc+n
	 Khow6CO/4ysAq89XwRe+xrh+IqjJHnqIhd9Ci97EXVg/twXaFlke4FrFQSsQ2xjMFL8hc
	 puzlX4XtNrM2m+0117Ww6PdX2qTnp5cw7T+NR1sJO0v0yPv0wkFh1Quy5YNILNdjM6ti7
	 GTU5zS/flNHKR+oxSooR0kN3P2/Ji/8MVabx9kgomxpel/NeUcyYa7JqSkkvHp9scNOlS
	 u2zygSrpgvSS8qwvfbTCPqScxhYPL+0gnANuq8DP6pODzAJtkpg4IgSEg+yUfio9fwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2F6A91F01571;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216979;
	bh=XGi1dpqeUMTbFY78Yn+y1WTVoA1GvOBAo7gjVwuct8Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JjkVWsCsmQus5Kqi2pEeymSnXH/2pG3ORCFFcMQMlvvoErbBdqLQFg05fHHUys0gM
	 3aFaAPDY1LccT+NluL2oF2AAUbQJEk4dH+lTKLk2IJWY7tVYsKWk9ctIrXC2aKTeyh
	 CpSrR8LXvzYojs4pPnkIJBADlKoMX3ayTdHSDpfhG6yIZGvEcrj85ASxjDhgHZn81l
	 cmaDsXVlQBBUmLkT8Y1idYZ+mCDWIuN+Cleco52SpNxc84ckRqHZ9Rkk+n7WOVwkl6
	 2WAgFnqhKDHoEoEODOrmiG9JFgqanr9XuA5y6rzC3Uw9+YuxS3M3R59eDpp+bK4/We
	 tViL8HMH40qwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E11B0538A6;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:10 -0800
Subject: [PATCH RFC 09/21] selftests/mm: add partial truncate with
 allocated pages HugeTLB test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-9-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=3269;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=wCNW8wnOV55AlUJ31h4LOOghTM/u0IU+0Dfb/zrxI/M=;
 b=vJTLcCOA5YUCFkQU+OoYjPmdqO5q4lOuLjM80BZWgM4/IMLNQDtcILDNsdTae+LK+f4mpLfIf
 ZZijJDKTrq0C0F4OS/tI0K95OoMGXLfxzjLPSK8Oe83KD6ScufBqj5R
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: cpya7yb38xhq3ahiyedo3ex9qiek8udo
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 19784C0016
X-Rspamd-Server: rspam01
X-HE-Tag: 1797216979-475678
X-HE-Meta: U2FsdGVkX1+ji9yu5ViVgTzLTtRpUAqrKwXBHSKGDjN5SJTsLNmpeiAzxJL4VzzoiQzk351rYM8iBqE+oEIjLqkQARsHFlKbF/6HSoyWjg6EM/xV1cnqmrYdkWgdAUtIFs115kUa/LEKpST3Z8EwazwXiKZRrdQqqBvHLUn6QWrMijw/eAAnRI4AY8SrFxJmc1DqrUEJmCSZVp1lSAJws2O0VuVXDMJbqGtXVxEtJqgnqMoE/sMF+fBgVBP9BHQQcjZMGnwWTz4JfdR8lAs/qC9rP+XzkMD6udi9NLXBl7XShH3bLJU3ykJljfZsADKwPHt44OUStd8ONxebFwJr0KkDHayDJK3ByTGocr3G3VtEDhQcnZurIe62hF9r3Fvw9zmPUPf71xR2byNkCPL57GhCLUQr6YR2w1DSaWuwOEDj3kf5LJHWtx40bSTR+xPre6UesbiGd0HDMS2vouyMQlTLNyk5iQYk9LaVkIOr6o+l4pEhxh8M76o9DZpMlWkmc7oU6Osr7natPCj6TxNE3Dlo6qoEnBsfyoqi8q4jSHtyxXJeLzUYn0zhDNzUq7W+iRGuCt8yigUPRcMcy2GdE5ythoBnOb1lQKdt6eJ/gyxSQqMNENE1dIilN5JTyT1lu94sfN4sXLm4tM6i+mT4MZbs/kpWZhzwnd6jUP/dQY8mA0znniniq/NAk7TrGFS6Q+tX7SWNE18lLKNxgndhNlNN57WSW3K6ZZzIG9nHoTB5H94h8MqoJESAfMKA1jw8rjZOhZGn9ffHjGtrRMEBT7jbjjvHSSErK/bdGaVcWw3n4z8Y9mbK2TKCFHvNf+oSgr8eESTIkLDw2YW54MVvIb54cVXLmBUfQ6vSim+XDSHdEeJt+1opQ4UY9RB8823IJFW34NzZ3RP+TBR/EWaLItHGIJWSepv5MoLy2acdyDP9zLy96OBp0FKDSw19H4rnOBjFVmn7A9gTPASyoAc
 A2TRevnp
 m8N6+4RLd/cAvAvZJgwy8jSSSuygBB+QgOjUuxwbpp8m86nXB7eU68YkLcwB8cF16JU4lemp/BwvmkPDKYtI9fjJl6BITthPQB2OKEaW7LLVwyOsHLA9akKicljLdniVuAPQKstGfOZMPr8f+8rvXLS9aENXJtD26L+eJFGR7P5jPD/aQeKqMIzZEN5DmzR3mtixfNxWj3Fu/HoDZzY2aTUVBSCZqEVNZMOk7hKO/8fI8aTrFvsEc5S7NlZFVgNJbFkJ9ht5iPyVNbMlOxuJrz3sHEKHL0Zf/E8fGXSQKrK9RZ7m/ZGPaCRdHRK8Wea50byLfpdbKY616TPemCJXffMjaxjVbMV2mvxxKOTJ2eR3+jUL2PS8CLo47E+H4l2dlK2Rwl3Jkb/W4/VuzE6dIHlrlUoQ2wBQP9/Jn9I9KzISyrvmFBrkItvFk18MlY8NOnJpFrCil1ipTZQeXPfnC34eobIJmv47V3w/pBcu1Vz+k/sgvcPXMk832O81jwG+eJnmEw98xdddcuKAOIrAXpB85tpgKVEUypOEbuuDiG94jOEa0i/DQ8o1YeksIvNOQzmgxNUicKxa7aZ+vJYbA0r8Txa0+TIxd/yw8Cqxrgr4ego3GBuwfI/viJiIQhc2dxERDFg7laym7KFRu+wlAya2bIVbqDa6CuBteqxHcdce3xfLBjgiB4FDTk0jf+qsOnGloPNGzCwWoQHsQXLn36ZCsRkQhZk1e7du1GJ6ZUxnFTvG2yKVRHqEHFWT4/4AoJ6pTDjPjfXglgDNrJYaMGrKP/o41DMIhgvQqYa5Nx6OZvPInxgp1mcsRMg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

Add a test exercising partial truncation across all five subpool
variants: partially allocating from a larger reservation and then
unreserving the remaining unallocated slots while an allocated page
remains.

Because allocated folios count toward the subpool usage that satisfies a
minimum-size floor, partially unreserving unallocated slots must cap
subpool reserve refills to the remaining deficit rather than leaking
global reservations.

Suggested-by: Jinmeng Zhou <zhoujinmeng@bytedance.com>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://lore.kernel.org/all/20260907132055.26696-1-zhoujinmeng@bytedance.com/
Link: https://lore.kernel.org/all/20260916-hugetlb-subpool-always-track-used-v3-0-38aae9b5ccdd@google.com/
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index df7951aee4c6e..8902fa74b1725 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -456,4 +456,49 @@ TEST_F(accounting, destroy_mixed_allocated_and_reserved)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test partial truncate while pages remain allocated. Freeing unallocated
+ * reservations while allocated pages still satisfy part of the subpool minimum
+ * floor must cap subpool reserve refills to the remaining deficit rather than
+ * leaking global reservations.
+ */
+TEST_F(accounting, partial_truncate_with_allocated)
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
+	/* Partial truncate drops 2 unallocated slots; 1 stays allocated. */
+	ASSERT_EQ(kernel_unreserve_pages(&self->ksys, 2), 0);
+	ASSERT_EQ(action_unreserve_pages(&self->sys, 2), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Freeing the remaining allocated page restores the full floor. */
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



