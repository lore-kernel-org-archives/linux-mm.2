Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 782C6606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKvoHcRX
Received: by kanga.kvack.org (Postfix)
	id 208376B05BC; Sun, 13 Dec 2026 21:56:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 18F926B05BE; Sun, 13 Dec 2026 21:56:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFEA06B05BD; Sun, 13 Dec 2026 21:56:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A26E76B05BB
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:22 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C62BF160111
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:21 +0000 (UTC)
X-FDA: 85541074962.10.FADFBD8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 9F3EA120005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:19 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZKvoHcRX;
	spf=pass (imf29.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216979;
	b=0lBZBBgYTAi6rn/AyDqj9LXk5nm1Prn29+SrTQA5ZsHdkV2EKSNnLzhlFaH3D5qipkzvW+
	5fxKT1fcTNSMNjL6ITPSzHuOaK/wD62gB6WiooWsS5ktukSS/1CAObxdkxwVpdfwhShLJ7
	gMekoVPRKqSXhUGB9z2SmbWofgevw5M=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216979;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iljX9u4NbX72EGdvh3z1UwAbRnBB/S13hahFpfLoew4=;
	b=HimOLbGaZr+eV1MMdTQoY4IzIwGICBU6zBZMKWf/f3/huUQf05MibFoPvwPR0nVqp/EbuC
	/G02I0+BN4mAa7JbX+SIW3xqDt5JdK50jYVrIdifW0K/Uj3qFpLkgJFwml9DeuFvQfvA7+
	RlHrbgzvnOBMCQPGM5ge+3sKC7hs6R0=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZKvoHcRX;
	spf=pass (imf29.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EDBE244F4D;
	Mon, 14 Dec 2026 02:56:18 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216978;
	b=jzsYNxzN0NdKbpMBu7Glo6S6ZlWVrZMH87/wSya0+aSJw2Wvt+iZtr82ObIWTVjI58/y
	 6V1i00j4EtxlqQTMxPRq1Ckgrq38/ZyuzzLPEbJhsx9HeEaee5zTPpye7IUkeSHt1MKCo
	 rWBjriIz55KNQZRqgFdHB7u73x9OkgT0S2MCC0nT7BkIOggDLHuBoYb77EZGAoXibQxSK
	 uYnqNPsDbct0wpvAxvTEENEbtYEw7gHFBwotMAW1WmWORMeMKA5qgR3NsymvqsUZ/BfG1
	 4lsxXtyzk1WSUC9UbkrK2EawyBEHBJv9gJDFrLVMkuqAq8yuaL8AgS8uokRVAwh74rw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216978;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iljX9u4NbX72EGdvh3z1UwAbRnBB/S13hahFpfLoew4=;
	b=OVpzQGd0WyNedi/icCPG8cSjtBgGaRSqwoFQUaQyrmlZx6858Qy0zw/PWiMTz9rINsTW
	 gImkWTx/gTkGE/4Ab2urpBOzV+zANQBW5v2LpbdNB67Wg3nL+JQaSqs4dXAotubEOK/CB
	 c4PrguKi3uc2GrOGA3eJuDTZ9fwZYsYKXxIHs0Tx8todRiLN5fooX33VG2PUYqpDdsyNx
	 32TuiBSXPm59/5rauv10ktolIUke1txo/HSiQod7dcr2RxFAegDu86RQMOvNaePIXDSe1
	 L54NSwBGdtHaEquL1Zx955miwyusDZ5OpMUoVbutS98An/OQhk5Ot4HEMcvkA6aq/+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 385EF1F01574;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216978;
	bh=iljX9u4NbX72EGdvh3z1UwAbRnBB/S13hahFpfLoew4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZKvoHcRXix1Y9+7P0+CXVihnoYNhmhcOQMUGhxg0mPqFS7C2WUQZnsmKE9fnCFOzc
	 ePOpsNnwzOC55+ZO5bCVldGvP6H6F8oAr1Lib/cVh8RIt3rOlCPplZqZPEc1Bpjxqd
	 M5ZbjhXwpcPkucq09bKOE0AwB1qUPsJeNFwxAb3PKRiH91izix4xFZrYtGkYCpvSY0
	 h3lZ4ZyT2hU19o6E7uAu5JLVznct+ODr+BOOomirRGUUujXANRm9kgGqxZMkqRSmF2
	 OiAopTWj2ks20udbW+VepQgJTVLvkQKA+yblbeOkxC//otqhxvRMuoyMhPsdJCvxQ4
	 aWSxylQJ2osQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 20A4B538AA;
	Mon, 14 Dec 2026 02:56:13 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:11 -0800
Subject: [PATCH RFC 10/21] selftests/mm: add basic unreserved allocation
 and free HugeTLB test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-10-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=5806;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=Ceaw2UhaRZdFI5uMNdzeJod7pETrdYaWgtxWArXJz9k=;
 b=FEQ20G2IjH0zIUu6a8/eMBwjSLFL60n1Bn0AbJwgLKu/hrJpoiPZw4QGwm27SHqWbZMEFUyM/
 kkJCmG66dFxBgadSBxFxUj9Rp6cYTw6C1kaGte0erXDwYeQi7H6T8p6
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9F3EA120005
X-Rspam-User:
X-Stat-Signature: x57npb8rfcsgthj7sgafc6i9ptsih1ro
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797216979-913654
X-HE-Meta: U2FsdGVkX1+mft+zGi/DbiaArLMSvsShHpVJ7B1x1QbcYdCy098E5asMZio1d3uZZoFlXyCtAZDHdlZpEqPR+btIVoNBebft20/Wn0fTOJdLzOiCv4x93Xyv8zVIUKdg3sxPoO2MmPIFPB/6Nil86xXN/JKgeYxDVdhRhWvBwICE09vanysdJmrBlOI5qVZ8MRwf+GZGU3eS6XMhaETrfsvSFzODLyFfwQHMs/hbzqqlbxVhcwcmDdtQ0fDHJjXdWaEcvai54lg1odJOX/cqjSPjk/lhV6MdG153irzHs/Xns/rNziDfdchlhaPR9DVb0wAa777rlocjbaUFEUdD/HNf7uASHJ2C7S37naOTNybcdaPx9Or4yHCKxj0q1gRzfEDqP1He5/3OEuqfeFlvjemYzUHgaMkR+7L4S0y6+KFaEv+gSQJcElpg0sN9LIfm51e8fnSLJ4PveONlcN7D9jKEv8/R46+iBE6cCREmyVDr0hSW42qY96NLM3swWsGAezMq9yvliSIgIbmUTQuZlhMd59BVwCl4qADDCdEPMevE1dPinbOPARbtBssR/6DJX4NNy+G8bgjxjLTHUlUngDVOlZYSplR9lzfuT/Pg0DwA7N4/WeZwb/1GHJ1R7p7kShpU4ppGCcGeodaQDTjsrwF/nYQhEdVsvKizbH8sLsd/4l5ATq7+IgnWHbtCg37CsMr6ElrN0ucCb2cc3bobEAvjrEv9JcbU9v5hNv7V/XelPpQ4/Kb1fGdK5H0LN1D4baHqPclFccQkkOFntcWHbhGCTwHticavIdyI/SpJYmoBk+Zu/MhWg0AZtkXVvjeOxOEZaF8gmnvmo1W/21uk9mNOGwG9ZOfdaSdK93A4ho2N88wXSqeOJygTLXgf2GSiHR0Bf/LhGWeKs01mcdj0+oe+BI81Rz1jvpaDz/YDGZP1ZrxxsFjLuzDlP0PGfzHhVu56n+LzLj1QfbFz3MU
 MEbvmRrY
 t9PvyPyCCYTznrRpqx9A1sjvKoedJVL9NKcle2YFRRguE4rj+RiDni1tSTxmiCae/P06I+XjElvDHdtCwHgi5/wBXR0dMNGYUka1pW7cT8sJgv50BxkbsdTMDbo47kDi3yuflSNV76CAe59qkp4rQ/sYPlF410rtwpCQCuKlDqYyWyQA04DpDrkybemOY1L+lspj7eEu466zPYtAH642KDC1Gnz+PczqrXVnzj4HJhDxWhOm9Ab4g5rUg/gwAw/LhWQaENdh2QWlcPkGw2olN4QXSJyJL1ajJrLPVMYmzt2tkxprxSX0JawCmHzBEkBPAkJ5iBtPPh+GVNX+U9Nn6JzDIFQRMuNTptqVMEcV3gnTgQbPF/KngLwqVzmQ93y7B6lWTokEZT+dpuoOyZTDSaBvAzzfgAok1LzW7rAB6r1tZKZmSAsHvEjeigNswLRsAuPSKT2qJHeBbHcTuOYRmvitQXHT74+Dg/oDDks/Akh1+vjr+oHI8zjkPDDECLv6ojmrNIyC+s5KduFBKpNGh8ZUkavSVckPN4tjfJUV1DLd036iiwNzzWrrEwrPhAUKtihcKQIlr5Lk7kx3IeTGxUJ/luhlLZlmWSqJCeLE2Q40XErAwEn5uyep5dGCc3fOJ7K8sVQjU8nsYXzhE+hlDVYiL/i0N/ZMDJNhuOF4/L5JrxvDZZFUWr6nTTN47aCVYIO54+vfxoV4Uc2ksO1LaTZlR9kFF0wh1+O/IRoXSSSGwBUfwTkYIJJiqBV6x7T5FLvN6k0s71M6U4qvpWDp5f51emM7b4Hga95H1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

Add unreserved allocation support to the reference model and kernel
helpers and verify basic within-floor unreserved allocation and full
free across all five subpool variants.

Unreserved allocations must consume subpool minimum-size reserves before
drawing from global availability and restore the subpool reserve floor
cleanly when the allocated page is freed.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 .../selftests/mm/hugetlb_accounting_kernel.c       | 20 +++++++++++
 .../selftests/mm/hugetlb_accounting_kernel.h       |  2 ++
 .../selftests/mm/hugetlb_accounting_model.h        | 41 ++++++++++++++++++++++
 .../testing/selftests/mm/hugetlb_accounting_test.c | 35 ++++++++++++++++++
 4 files changed, 98 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
index 16b53c6150369..92faf5e8d3cbb 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
@@ -287,6 +287,26 @@ int kernel_allocate_reserved_pages(struct kernel_system_state *ksys,
 	return 0;
 }
 
+int kernel_allocate_unreserved_pages(struct kernel_system_state *ksys,
+				     long nr_pages)
+{
+	struct kernel_resv_map *rm = ksys->rm;
+	size_t len;
+
+	if (!ksys->h || !rm || rm->fd < 0 || nr_pages < 0)
+		return -EINVAL;
+	if (nr_pages == 0)
+		return 0;
+
+	len = (size_t)nr_pages * ksys->h->hpage_size;
+	if (fallocate(rm->fd, 0, (off_t)rm->file_size, (off_t)len) < 0)
+		return -errno;
+
+	rm->allocated_pages += nr_pages;
+	rm->file_size += len;
+	return 0;
+}
+
 int kernel_free_pages(struct kernel_system_state *ksys, long nr_pages)
 {
 	struct kernel_resv_map *rm = ksys->rm;
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.h b/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
index 9e1eba31c35d8..a6ba479b06ae0 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
+++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.h
@@ -49,6 +49,8 @@ int kernel_reserve_pages(struct kernel_system_state *ksys, long nr_pages);
 int kernel_unreserve_pages(struct kernel_system_state *ksys, long nr_pages);
 int kernel_allocate_reserved_pages(struct kernel_system_state *ksys,
 				   long nr_pages);
+int kernel_allocate_unreserved_pages(struct kernel_system_state *ksys,
+				     long nr_pages);
 int kernel_free_pages(struct kernel_system_state *ksys, long nr_pages);
 
 #endif /* _HUGETLB_ACCOUNTING_KERNEL_H */
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_model.h b/tools/testing/selftests/mm/hugetlb_accounting_model.h
index dfa2ad8423307..a7c7449de17a2 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_model.h
+++ b/tools/testing/selftests/mm/hugetlb_accounting_model.h
@@ -406,4 +406,45 @@ static inline int action_free_pages(struct model_system_state *sys,
 	return 0;
 }
 
+/*
+ * Mirrors MAP_NORESERVE faults or unreserved fallocate(): claims availability
+ * directly and allocates physical folios.
+ */
+static inline int action_allocate_unreserved_pages(struct model_system_state *sys,
+						   long nr_pages)
+{
+	struct model_subpool *spool = sys->spool;
+	struct model_resv_map *rm = sys->rm;
+	long from_spool = 0;
+	long from_system;
+	int err;
+
+	if (!rm || nr_pages < 0)
+		return -EINVAL;
+	if (nr_pages == 0)
+		return 0;
+
+	if (spool && spool->max_hpages != -1 &&
+	    nr_pages > spool->max_hpages - spool->used)
+		return -ENOSPC;
+
+	if (spool)
+		from_spool = min(nr_pages, spool->available);
+	from_system = nr_pages - from_spool;
+
+	err = hstate_take_availability(sys->h, from_system);
+	if (err)
+		return -ENOSPC;
+
+	if (spool) {
+		spool->available -= from_spool;
+		spool->used += nr_pages;
+		spool->allocated += nr_pages;
+	}
+	rm->allocated += nr_pages;
+	sys->h->allocated += nr_pages;
+
+	return 0;
+}
+
 #endif /* _HUGETLB_ACCOUNTING_MODEL_H */
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 8902fa74b1725..dda0f9104d750 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -501,4 +501,39 @@ TEST_F(accounting, partial_truncate_with_allocated)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test basic unreserved allocation within the subpool minimum-size floor
+ * (when min_hpages == 2) and full free across all subpool variants.
+ */
+TEST_F(accounting, unreserved_alloc_and_free)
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
+	/* Free the allocated page: subpool floor is restored cleanly. */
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



