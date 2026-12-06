Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C32C8606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 18:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V01n1JhD
Received: by kanga.kvack.org (Postfix)
	id E3AE76B05B8; Sun,  6 Dec 2026 13:12:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E13056B05B9; Sun,  6 Dec 2026 13:12:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4F6A6B05BA; Sun,  6 Dec 2026 13:12:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A759F6B05B8
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 13:12:31 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BA8F2C07FF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:12:26 +0000 (UTC)
X-FDA: 85514353092.11.33665BB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 3759B80011
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:12:25 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V01n1JhD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796580745;
	b=5F16oRZZ55rW6It9+qPFacosHLaf6pTUFFsJoJomdfuznaj9c3oLCUoM7wqlVzpRDXBJuV
	WqB1m/SVBK2HKepqKfOk5TdQr5Myu0mrfRPyq+dKTmakcM7wWtHvNIUSC2ps1V349EahVr
	9IA841kdkefsxjkEukTMrPLjfxsEAeI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796580745;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h+ZGh6UG013mb/pA05QHg6SmWJnyA770XYys9wZmwLQ=;
	b=0kJQe0b8K0Lun0x78okNYWuBjdPvlrzhAbsz2JoyOVTKRMNmOaHYMD9yaMY1OG0nm/9rB2
	N7bbx+0x2LUpaFzuN/uqsMskqhM2p1pGn8LhmASS3r5czjii0LlkIu0QmGDDTEoNe9BLdv
	9S4QlwoMAaCK7abQcDXBrCq9r49Yki0=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V01n1JhD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CDDE160E7A;
	Sun,  6 Dec 2026 18:12:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322981F00A12;
	Sun,  6 Dec 2026 18:12:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580744;
	bh=h+ZGh6UG013mb/pA05QHg6SmWJnyA770XYys9wZmwLQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V01n1JhDCw6myjmblgXmXUxMTNtqg9J7UWbP7yhxW0hWhtkC3B9K+y+tA//cmIfP7
	 P61tl5hzVcOCk2w4O0NnCSW2WKM/Cxm0YUw+SL7FvYmQUVGn13rOHSfO/x89W/VT2B
	 hDQ37YVxODx9ZPwEdj+rlCNCL9me+6aObKx2dMjD+cvFB+jrMqhsXjGv1HaOP6IboI
	 dSJSU0It98nrGX78BrmNmPmDki4VGlSjLSGecMHvjhTEzeBlbkQLPqdgvMWDN8XD90
	 vzqwTgP6v9cReevqiFNbzruR/LM9gVIq7Xau6RXRBySsPPB34JL9AJb5/aDr/2H+Yv
	 grrt8TylueX0A==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>,
	Aveline Noir <jm5905938@gmail.com>,
	Enze Li <lienze@kylinos.cn>,
	Lian Wang <lianux.mm@gmail.com>,
	SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 2/3] selftests/damon/sysfs.sh: fix typos in test messages
Date: Sun,  6 Dec 2026 10:12:13 -0800
Message-ID: <20261206181216.85373-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206181216.85373-1-sj@kernel.org>
References: <20261206181216.85373-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: okzoecsa3ggsnpmd3u3qbzgdth8d5aiz
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3759B80011
X-HE-Tag: 1796580745-844880
X-HE-Meta: U2FsdGVkX1+45pi5Sb2drWt4XEti56fC1EE0DgDDZJ1QN6uLyO1i65/m52moYINeorIoOEG0QTP+7kY/L2ehEaeAxDl15KoEbmi3i4hOOAEVNICnLuPw/AKPL6J3aYnOCxJRMi2BKleBFe4f1sUQLCKoX96wMozNk8VBUM19hWmCLoxHoZt0fiu6G/Y6xFIuHmTFP8OKcxFjlNm8ZMVTVvVHaw9dHtIZC656jmvIVocSR293EjgRC7ROBsJNEertwhfqjQkmHTz0ZsCR4v+zsg/cQRHtgwiADz7xfWgVqM4n5wVxzH0845d5Zp39FyfclZfLBEZ+Q4F5csg2ZxG5kIHRFOe9FvkG925/IIbSltHKqIOvxu7P332HhojBTCkZ8RG/5bh1bBpq1VkSFesJ0ZdRp6ZNK05jDOYrMhzfv+zeBA/uwSBWUqNTXXy+0lVpKr1+faonjAF4sENE0apbDh7RaHsSE1DexcLMCVWQyc4n2ykLsFmvtXbBKkMfW7EFwDrUpI0YruDeMn72dmnOipEY+e62QTlgQZHt4iDp+tjsWdlXaOgrdBXaYPZrgwmDdgK3ydf0N0w6vkpQ/iGiQ4n3OCiEAd5utxsPAQ3ZsZcRDYOC3k0Ss7MxHGumXMmIpNz/96QPrClO+5aC7ySVIYH9podU+z9bcQvHRLCnmwJZ8mat1xN0+89dz9JJxO2KFEOmVAHUiJEaic/qpxreUs3QjnlcLbutJpDcSlxB1bMavpMD4Wj4kWCaHSEnqFVJS6UI82mRqh54wD8/ydDiP3CQVrGTkJyIBzU3jxLZTZFXIzVySarRR8j1dENoEXECNOvnTm6NJ/pWvBTz/BwWkcq7lbcVMAYOAGublvfRxl3bf15PQnt372QbAL+qb5+Ls9jI/+mA+QUP4UpMy4PUrxb6X2R11nTmzgmYPnEK2VHhO/y6SXv/MbEZzambcutPVZh4j/DzvOxvX4Vg8PY
 dI6c1EZy
 Eq3PGJh92S5W2SB3YEj0Nuvg0pAg6szYaolaZcdCLv0S7VAnsNYrDBhJbED51KeTrKDQ8BKE/CMsIS/h0/7aDznA+hESX7KhjSK4ibU65b4s3/Al+Egy3+YEgGyK7ieIKRz9tyZDh8xd65cO9k/o+mjF3vJk8/Lo/h8QiQ+pW6oHU+9e2NC/D+9Yk3parmhGZVYecxoVLPZMfkMfncKSt4cM5RxFTNP6/zrMf/JnZyqxQCAfy/hyMFwTtG/D1DZE9d89JC1zEKKtnAuj7Ceh1f+xMv7+iAEV78gSWL/RF8a2ZWo8qTGaITYSQ24ER9m6svNHaaTIytd4GAag973uGSS8NdTQfjniitPV/4YVTOX7xB2FknICSbgyB5+y9K3WbdPDAtqR1y6rbWTDEyXdsHEQoyuQBlGhZgnH6R6I126ETbYWVGcN/cdW1vnbRFGiE5WCl5jFnR+2ZYwEghXusiYHMFrNeTw2WHTeVykrOojgogmxzjKjTe85l336dN4Npmpj9CHuEjL0ItvDbFFFIgZJQILaHRLiuU1vchWVm2Oy3HNVV6VJ1WoNqM/ncttFgvXfL/Ba5OUYrQCYmEDNRcMlmsg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>

Fix typos in the DAMON sysfs selftest failure messages:

  "invlid"   -> "invalid"
  "uinvalid" -> "invalid"

These strings are only printed when a test fails, but they are
user-visible, and the same function already uses "invalid input"
for the producer_state test.

No functional change.

Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin/reports/")
Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: SJ Park <sj@kernel.org>
Signed-off-by: SJ Park <sj@kernel.org>
---
Changes from v1
- v1: https://lore.kernel.org/CADE88ABCCD135D3+20261204080240.374858-1-zhaozhengzhuo@uniontech.com
- Collect R-b: from SJ.
- Rebase to the latest mm-new.

 tools/testing/selftests/damon/sysfs.sh | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/damon/sysfs.sh b/tools/testing/selftests/damon/sysfs.sh
index 577953ee4e63..c8e88b6bef54 100755
--- a/tools/testing/selftests/damon/sysfs.sh
+++ b/tools/testing/selftests/damon/sysfs.sh
@@ -516,7 +516,7 @@ test_producer()
 	ensure_file "$producer_dir/report_type" "exist" "600"
 	ensure_write_succ "$producer_dir/report_type" "user_report" \
 		"valid input"
-	ensure_write_fail "$producer_dir/report_type" "foo" "invlid input"
+	ensure_write_fail "$producer_dir/report_type" "foo" "invalid input"
 
 	ensure_file "$producer_dir/producer_state" "exist" "600"
 	ensure_write_succ "$producer_dir/producer_state" "on" "valid input"
@@ -526,13 +526,13 @@ test_producer()
 
 	ensure_file "$producer_dir/addr_start" "exist" "600"
 	ensure_write_succ "$producer_dir/addr_start" 123 "valid input"
-	ensure_write_fail "$producer_dir/addr_start" foo "uinvalid input"
-	ensure_write_fail "$producer_dir/addr_start" "1.23" "uinvalid input"
+	ensure_write_fail "$producer_dir/addr_start" foo "invalid input"
+	ensure_write_fail "$producer_dir/addr_start" "1.23" "invalid input"
 
 	ensure_file "$producer_dir/addr_end" "exist" "600"
 	ensure_write_succ "$producer_dir/addr_end" 123 "valid input"
-	ensure_write_fail "$producer_dir/addr_end" foo "uinvalid input"
-	ensure_write_fail "$producer_dir/addr_end" "1.23" "uinvalid input"
+	ensure_write_fail "$producer_dir/addr_end" foo "invalid input"
+	ensure_write_fail "$producer_dir/addr_end" "1.23" "invalid input"
 }
 
 test_producers()
-- 
2.47.3

