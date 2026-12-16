Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CE85606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiFoQJgU
Received: by kanga.kvack.org (Postfix)
	id A6C306B05B5; Wed, 16 Dec 2026 10:11:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1D246B05B6; Wed, 16 Dec 2026 10:11:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 90C676B05B7; Wed, 16 Dec 2026 10:11:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3763A6B05B5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:11:05 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8B63AA01F6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:11:03 +0000 (UTC)
X-FDA: 85550184006.13.7ECE39B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 057A88000C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:11:01 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jiFoQJgU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797433862;
	b=MK+g2gmlGx7evG3UHv8PP4tQV3adir145Z8arNITNC6AVTvQxkuzpGVQAikWPA/v/PKaKj
	Z1a87Ede6uoYNke3fLdEEfC3LHizdg4kEn8+PoFN8Yqb4HJVbTIVXDXouChCCSncte8p7G
	TcbjlCIxl1V/dOD0Q5/cqVLAhxeAb40=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797433862;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nu+6fxDKOEj/2Em7afNpynyQeBsUj0ie8XI4IInQcDw=;
	b=DBhRxCnuyev1DXFvPTBxLwAa7DP4s/iqviV3wkVe8fwtLcvToAfYJLrzA4TV9dlh8Fl6X9
	M0X/rU97GKDHo6tEUEePKlXS7raREJSs2B/0KZWVuUysUpMpY46W7ueFYN25Dd21ocgvLO
	lWj19F65d0fSA8GkkHhnejRdLFZCLOw=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jiFoQJgU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 57C0F628C5;
	Wed, 16 Dec 2026 15:11:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3DEC1F01568;
	Wed, 16 Dec 2026 15:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433861;
	bh=Nu+6fxDKOEj/2Em7afNpynyQeBsUj0ie8XI4IInQcDw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jiFoQJgUPg0xL6g1NMZRbRC97egRkTBT0HML6XmBWxYf3hluNflIZnQgmigX3KCrS
	 nnslTN0ZDxxGSMRgygUFy8+/eFJHNTDr1fs2iV/mQFrEZD3FcYRJCH6hC8PKD3DXsR
	 WmOftw+8K8VzoamNgDouygnJNNRR7pgCGpl180P2tRS8H8P8aaWqNR86NRMoVNgi0k
	 CQ00zSiOOgW/vTAXztjOmdu0tSEBMhznMIoE0cIExFEDaGBEHQyvi1cx/uvBWy5+eV
	 icaY9IaxqE01XigDKk0QxeKCQgokqguclsM46epi6c4ZGIBYTrmNfzYo5UmXL1/raE
	 TagfUmqJ/imCA==
From: SJ Park <sj@kernel.org>
To: stable@vger.kernel.org
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 6.6.y] mm/damon/core: do not update stat for core filter rejecting region
Date: Wed, 16 Dec 2026 07:10:47 -0800
Message-ID: <20261216151048.119837-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2026121611-trend-undocked-a1e4@gregkh>
References: <2026121611-trend-undocked-a1e4@gregkh>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9us1m4abi8x3bqnts3j8w18pgwc8ad8i
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 057A88000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1797433861-668391
X-HE-Meta: U2FsdGVkX1+Zh2n5YPvBjXBBM25dIkCs7mqjZQDtlPby1P4GxMycaxoVA31oKgcerdsOXPiOakMe2bC4Iy0WcyPX8vfai4f4yP9gLUksRjDQsAXXgZEvO3s5q+dgAU+KzeGzcDvzpdIdhDllDUHJakpTuV4y2YkjFOoRTXuyDmadkBQ9QHPEY8/s1U89TDC7JskC/yPRHsWm9/j5ZliUDMPxbR/bQ+9mkDlM6P/km1k8ZPiBKtHu9Dr+7moRqf4wR4uGPAg1ZuhoJqMSgvkGm+IpbfJVhLTxF7/93NajE4AjhWlqJG3ExWUgMAtc/C+mW+okE512Z9bmcVnN7TOvoyheN3PyzD4EjpXorzcpt1tXoToeuzBLyZrM+RuDc2GM+Izd8aFKgWxT5rdHAwswaiuVSdWTHhNlerT7jBkTzopZEUgmNolsVD0LdEkCIrkWdyxbU57+/k/zvlGBgWIZW78zjpD4xYIr0uBJFfKHU0zu7mAco85H+L2mPUg2agnLenPJmsdZVLZ3zUkMSUQdLc2/eernYIPZejI5osQ48qh8ZTZJag2gimEG8mvUMOd+/5CXUtgZSBmiINHqOfZfnQvNJJ+eMLTwL3NUHwq3xPFl4cUshIK5sLly0K22AWnMk6mQKhgH2UFMbLX93ifQtv82eyVPYjAa3G5fw+XgEVVMbVMYbwTT1JOkwjzB9IXpE0YC2nSzYAEh02zyV4LZ0yofWEGmAaK8DVDgXM0pdr+ULG9odqzEI1Y6cFOfo6/MV9+epb2t+EFd+WKhZLnxdGiCK0JuTQZ0SVWsj3KzYspOmhINMAIdwuDh1VkWAPccdV/3q9Xz1MEhjVh4tTCxF9gaZcVJVnmsTaSBWg087eGXQLreOXXHfqwdEChNVVnPfi2XR4ZCpnTgNC7yYRmEDviGRCnub2FwasN7ruZRI1MH/nc2/uNOw43NEWVmSneaOqD52550/OPA5dpTq6I
 ptZwQKaG
 VRq4pUngeoVJav83SmhJha4bDCaGcnOQp3Bw8oSPVgbivFET+9PYpcDUYvkC+9tn44QDzj28RuZmj1s6rSHph2nD4Ty6zttjfEaUDmE0/IXKA5kptWOCOBYgTM7Htmnl2kjiNMrg+zlX7GJkBM0Ss3yzXUOBXJz6if8RJT1eL+faGlpLUQf1tRWB64Y2rqtDyUSu8a9K7egMvwtYR9xNV6CJOplXK93XZ6W1TQn+gH85v2x6sk5LTts+G/FcuyEMLBxMFbhvw1Fn27sA/Ujrg5XXxxqd7E/578Nbvsv554+u3/vGiu9ZUIVN8I5Fz+3pAWKNf+v2t7EXV9RNCaAWm/aDpsef4Y6QdQKmB3YnaGZK35eKqG1WXHBkkOw1a5mFyMX5fcXSW6Jm+lyYh4rsRWPdWzuEMr2Oxhsnlg1ZKe0hXGM9IitPN4sdP9cXL7DQk1uZ3qIND2sSGzrY9cshaWpF44YIzXrdrtCvOlKvC/Bq1xJp4cM7AJad15Wv5ygawSpYPUe758DUTfuSMfVZ6QU96110zhvq2Q6bPeO2NFOz7ziGb1N+ZdazNh+CwLKhVcyV/73KYcRMwUWs468SHEdjwWRefXxJRls7n6IDKMoRuAUFsUmGRFBcjPgfiQJua356wmtIsL405vwZieyUc7BkUtg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

damos_apply_scheme() update stats for regions that were unable to apply
the scheme due to the quota.  Those are counted as tried and failed.  It
doesn't update stats for regions that were rejected by DAMOS core filters.
Those are counted as not tried at all.

However, the DAMOS quota-driven failure is handled before DAMOS core
filters.  Regions that would be rejected by the core filter can, hence, be
accounted as tried and failed.  As a result, users could show confusing
stat changes.

Fix by handling core filters before quotas.

The user impact is not critical.  No crash or leak happens.  Only the
DAMOS stat could occasionally move in an unexpected way.

Link: https://patch.msgid.link/20261129185631.89391-1-sj@kernel.org
Fixes: ab9bda001b68 ("mm/damon/core: introduce address range type damos filter")
Closes: https://sashiko.dev/#/bug/linux-9c51890e-a25c-4534-afab-ef33f22a9557
(cherry picked from commit 3bf51e1c8407258d5560bd0be4d480f26697a6d9)
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: SJ Park <sj@kernel.org>
Cc: <stable@vger.kernel.org> # 6.6.x
---
 mm/damon/core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index d5959c1a2478d..dde6ebe93da4a 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -1005,6 +1005,9 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	int err = 0;
 
 	if (c->ops.apply_scheme) {
+		if (damos_filter_out(c, t, r, s))
+			return;
+		sz = damon_sz_region(r);
 		if (quota->esz && quota->charged_sz + sz > quota->esz) {
 			sz = ALIGN_DOWN(quota->esz - quota->charged_sz,
 					DAMON_MIN_REGION);
@@ -1013,8 +1016,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 			if (damon_split_region_at(t, r, sz))
 				goto update_stat;
 		}
-		if (damos_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		ktime_get_coarse_ts64(&begin);
 		if (c->callback.before_damos_apply)

base-commit: 84d5497a8410b6acf5d583acf01ab96f78128d82
-- 
2.47.3

