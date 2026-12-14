Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01C82606A69A
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBhM34S9
Received: by kanga.kvack.org (Postfix)
	id A1C506B05B2; Sun, 13 Dec 2026 21:56:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CD7D6B05B6; Sun, 13 Dec 2026 21:56:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F77E6B05B2; Sun, 13 Dec 2026 21:56:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3CDB46B05B4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:17 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9C03780201
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:16 +0000 (UTC)
X-FDA: 85541074752.07.5D8836B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 956B21C0009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mBhM34S9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216974;
	b=AWNq5kRqjUI5o7UID66utcTBgvY1fg47cxRvOfNvi9DdcLZEXK19GwkBAdqgcP74y1hw2A
	lPLogTXHI7C/jSFX/8wUkmizDrdkv9O/yN+BCuf4y1iXxt9WKc0rmeZfFvi2tOr88+uCP2
	nVUGfpJAPsfKtkS8QhceeLAmcmd352c=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216974;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1NsrvFyPCwco3H8IF7+/JVvBmgc62WwVe6YgPhR1ho8=;
	b=Cxzl85MLIFw/PSiRaDuLtDbyqkqi61njby9X2eSvPW+ld5c+uRQ3iv3k5Ol749ILJw4Ooj
	dBJX8uQfWHFYTwILc64xTlLeLL9nhpLv9GKh0C3LhtJfjOGxa9bB54ywNqKBW5+KK1/Ty0
	GyRketpZ9gx2E4fTTwa/f7je2AJXD/I=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mBhM34S9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C96D961386;
	Mon, 14 Dec 2026 02:56:13 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216973;
	b=YTx0K8Xw026bXSDCGyNoEwLm2KgWN2uU6QnvhOXXy54WLIWin/92DOEKxKB+AZhQ2TFd
	 6DkJ2027+kODLfM4PP051skcd2zeIteuYonP5SVPB9+LYfBcWv7+vQdjVBkzXlf8XATN1
	 +GsGckzh0Y8HLWQ1y9ia494Zy0uQr4ukSyuRZhKi9Pl/qsafMxwM+l9bYCaNEMWT2c0Ml
	 OTv3jrTh6xhBKDb1SA1UanS5ZgxqfRo5xhA7QM5AB5QWUU30UFdTWA/tjqaVysKmN6Kb3
	 V6feqNJ97+OQISjNpskjgQGJ8lkCxbYg1O0LLf7YW4QkNRpTK7pz+3s9z9YXgmTGYdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216973;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1NsrvFyPCwco3H8IF7+/JVvBmgc62WwVe6YgPhR1ho8=;
	b=O0DKB+qyLT4KlKiwew/76jnduG2urBVvP5PqueeWtlhTMoCuuyQZDfn00+sc3Y1cUmRF
	 fNYsLfcbzftKq6qPALmj/mwi+9YGSfPhbsr42JYRpclWpSoltMiGSEV3zALEQR0cQel/r
	 bBimgPHE80PjfxMftBBw8y43ZxvkTPS52hKaQpP2C/P8jpI++fedyBq4eRk1VDm57721v
	 UZNO0bYV7HX+Jmqyc+NyHButm1Hz6v7r1gv+fxfk4ZVckPaIHTSDzVWowSLRhkvJf0aT7
	 CcMi1VVKRpIiLY4WaVcqY0JvpfOvKWztgEZ82zg6m6SNC3VBw0+Hy9N2g7UILD1V0fQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 577BF1F01566;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216973;
	bh=1NsrvFyPCwco3H8IF7+/JVvBmgc62WwVe6YgPhR1ho8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mBhM34S95jnzj/W/QptXCZ3InNTVim2pHblpKzqXa5toYf8+FaLNyUKJEUtngVRWP
	 +nvVyTZQYRctFUCmzR9go2YdtuT+XIxQxG/N7ike5ut3rNFQBpHSdHgCtDCdviEzgN
	 HFBWBBtrZX7YlKD5ZGqgq/xojsJwUqPu09zD5rfwWv1brLpFekf1gQY40TbSk9pfqy
	 FOl3Ks5a7JpJU69zEHo8/phRA+bIgmiNP622dRgBo0po12lTxISrImCGz2PbrcOTnV
	 Y9eBBU7zfdPMi+YWi8U7qhgtXJsveIPa2ttJUpuDAzyStrwxpi4lvnxle8yTHADjL/
	 2nYtPSDAc0uYA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D700353893;
	Mon, 14 Dec 2026 02:56:11 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:05 -0800
Subject: [PATCH RFC 04/21] selftests/mm: add partial unreserve HugeTLB
 accounting test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-4-643564f4f9c6@google.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=2932;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=PnJ3T7zU4neiwNF6j1ZP+opxmg+IvSUzxvVN79uSFdM=;
 b=s/rIK9EC5uDRwxljuSpMpA2e2mWstZLRWQ+5lTZV6ggB0mZdkZFTG0+kzKqHsHVi+9x5pXwiP
 epJAKTLDMV/Dj2ak+0fVPjbRmNVexv5mme5VBN1xEAJT5E8hrkndxXT
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: cexh9jbj8ho5onywcpgrd6e1b377de3k
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 956B21C0009
X-HE-Tag: 1797216974-595576
X-HE-Meta: U2FsdGVkX186dLqPM0w0u9g5MVCUtYJgaYzq7tzRj0bLQXqRDa+5zjtUUqC50hH80kiaiFrfADuhkLh68jw4tH5y7OUKLTpfFEt83OJhxbHw6ahsoxXgXT9bRVXvA5Bvyjs4vctqPQ0AyrD7Cm1x6fZmOLhPPT9PUOOM1gjDrzu5W7/1DrcHxVMczie+yqS5X38CPs26be1w1oCBz4uuq2BSQ3AyLknJmUgCDDlc26h6ewObTh5nb0yFAZTE+LTLnUPUJQae44fpEDkc26pVr3gGiBGzSzocAQ7c5ltV7uQH4Yc/TZ3x96RfbBtagJhkltEoZztHKK1Y2ubt1HzV8m2owOcb30wHYjU+K4IY8RrFvzQtd6GkmhH3Ll+UxpTM8W1y8gYTdsf1blAEMPBcz2odFkDiF85kqjUx3k1dXJxCxlxDNeXAUzB4btt6DJjW0I0BcVvC+I23Ryfl6rUPgZOVZ57H/wtK6QQGck9nkxWrMlVzK3DX0mZIcvL8hdXSdJsAuGQcsKTMAbGqoSo/WwwP+zqw6BAe1UBFx9RWFKh8v6iGjyPWUxo2IHXSSSEUMIQCX8o+Amfa7UWDThxyPx6AEsh5ScZ2WUc3AjbblCsXD2+JpeGWL2H9tNfwXp0p/UvUyz7MQTAbuLuaFgpFyhav8iBeOTxWeWj24YBPTpsdbmYzrDQc9uwure8judMW1daj4crrlkSneyl8msBKPb9SfKMgHnwLFLraWRA59pYv+EuxEv0EqJbKckdgh630FVCsrlEivgoWi1VfVOwOaTIFXL+WNF1y5wiPFrgH8hTQ/ZUlC7WKPE+E+7tqXbBNDVEi4eTPSMpmWFNxCIA0exImnHF/90waTiXNh404nPQ9gfbRi2Yvd3jg8dbWRNVyoR8ohMNu+QXO4WY2Zlk/5VnGWmQNMiVGPs4eI4T23ZqyPn+w7bCON66Hp3LdVDNDVoyhpz2OynaWdavEfHP
 SzFb4Lf/
 GQh1IthkfUrcQoEsnOZvwBxCkwreXI9DWbTEL9blQt/ep1+cT18FNycMWkgThDMV6SH6b4c6J22JRKppEZ7NtNiJMPXVNxWDS9Vr6Y+oEU7iicsCIeUji48UjOvapgrwbfIA1rs7qEpNZ5eTHvGh7ssiwDCuQdDSSN+AkX1C5KTrcjY66MT2agT0oPK9Nmi96jCutOaVybLnw1DYefjo2yC6SeH8gtItmkCgTL3sNvqVExN3Riju0WC1Mk8F3EqeQ0UTvl/2MdojsIjKSI+oaix3RrfOLwVff5O1mqKvn4zxqmfBokJsL51t0aBJb5YrZoc2XUj/M4XKj7yCPqTTk83jReSGIZzl6eZsig+zUESk9Zzpn4lnOGFj+oJQo4PPVzSGNbynT3ZYjgTYFrjCgnCfBoGGVSbIuuxiQBWX00gAtj1PgjSFTOXM/4OPQFEzDak0FdmeKU8ve/DIY2qRUpEoSL1q3QOPWpg9bkUmV3ma8TLO2MNpIT+bNDT9d5xHhUI8S7D/GEST3f+uWPmsptFgiQqFgeZ0RVye7idOeB+CNOA8FRnHms8/BelDKVX60coGlfPSZpeKlpgGfr+0ziUe9YF/6igiSbIsfINjjp8KMv4neiXYNNSrfVWO2tbX32O9ZruEp1JKfdGOU5mJhi4UqMtuh888E2FLG5EJgSLo5W0Rm7QsI2xY3Qcp796a00oMQ57vuglvDBWVBcARPibRV4lCg2ydgEvSXVGC1MTvAvH44Wy0SwuF0eZMN0AesgocFUzkddkC74zX/bhO0gN547PcymsAd0e39SOlvgm96fvabvTcBJpY3ig==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

Add a test covering partial unreservation across all five subpool mount
configurations: reserving above the minimum-size floor and then dropping
part of the reservation while some pages remain reserved.

When a subpool has a non-zero minimum size, partially unreserving pages
while other reservations remain must cap the subpool reserve refill to
the remaining deficit below the floor instead of refilling up to the full
minimum size and leaking global reservations.

Suggested-by: Jinmeng Zhou <zhoujinmeng@bytedance.com>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://lore.kernel.org/all/20260907132055.26696-1-zhoujinmeng@bytedance.com/
Link: https://lore.kernel.org/all/20260916-hugetlb-subpool-always-track-used-v3-0-38aae9b5ccdd@google.com/
---
 .../testing/selftests/mm/hugetlb_accounting_test.c | 37 ++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index 415ee4ccc4002..678b500788d90 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -258,4 +258,41 @@ TEST_F(accounting, reserve_extend_and_destroy)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test partial unreservation across all subpool variants. Dropping part of a
+ * reservation while pages remain reserved must cap subpool minimum-size
+ * refills to the remaining deficit rather than leaking global reservations.
+ */
+TEST_F(accounting, partial_unreserve)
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
+	/* Reserve 3 pages (draws above min_size floor when min_hpages == 2). */
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 3), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 3), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Partial unreserve of 2 pages leaves 1 reserved and refills floor. */
+	ASSERT_EQ(kernel_unreserve_pages(&self->ksys, 2), 0);
+	ASSERT_EQ(action_unreserve_pages(&self->sys, 2), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Destroying the resv_map releases the remaining reserved page. */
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



