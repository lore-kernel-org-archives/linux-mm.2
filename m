Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9E79606A324
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bofMOfc1
Received: by kanga.kvack.org (Postfix)
	id B9E0E6B05B4; Wed, 16 Dec 2026 10:08:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B4ED66B05B5; Wed, 16 Dec 2026 10:08:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A64766B05B6; Wed, 16 Dec 2026 10:08:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 855F16B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:08:04 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1E06AA75DD
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:08:04 +0000 (UTC)
X-FDA: 85550176488.29.3AF44AE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 27910C000C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:08:01 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bofMOfc1;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797433681;
	b=3WaBV+1/9e/gv1BHVzv40LcznGCPmeyRfeO5FYokMbIldzjFuudETrYhnsMNUviCawnlOq
	v5ju/NYkm3e2RdlGBygdXqpaTilMT4/faX3ty/MDFUY7iD6QVylNw7tozRfdEkGzICVr2u
	b+sQbkH46Mg3D9lw9R2YWbyIwo4VLlw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797433681;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wgpii0j8iMsHiYREXxTMFHLiWJcU4qdaHGGwDHchYmQ=;
	b=VxW3ZphpiNKxHX6R0ECJRfFc3Txzs80ZNzdBvmK3pTFe72+48cy/Q6C3AXuYaX0xL3neK9
	0pLcLSFzlOrACwq7NO1Y4fmevEwAtAnCfNaXHOKmFwLPSdioUPMgYdGbp+p6XbfBBcniwy
	Y+LiC5dUlteaxwEhNuWEVjERtwcFSHs=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bofMOfc1;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 24A1F44672;
	Wed, 16 Dec 2026 15:08:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA89B1F00936;
	Wed, 16 Dec 2026 15:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433680;
	bh=wgpii0j8iMsHiYREXxTMFHLiWJcU4qdaHGGwDHchYmQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bofMOfc1brnmmF8b1xnXHelnH6ERwVtXcyRgjCLxyuFB92qGSucn1KMcqGp3L55TX
	 zfqWILIraAZo9Ol3zg9sKto0uvb+PiLVTxBKTDmUy2ezz+BYfVbBVu+PjajYcuwf7d
	 /88no271Nh6dcFvTsPBm+WFjd4P70Vx7HFh3yma8+yPMvMQ+ytRziwVg7Ef0D9e7HC
	 m+nvliL2zLEZiB642OR4R61cmuHVM3ROH/SATiX90JGNJPoP1K20qPcv1x3hLVoKAJ
	 uQUL2A5oV9s3/xBId/2Ko5k7Gzzyyhe48hH26fUy/MsZh5HE2pmanJ148RsbaGOLz6
	 BMxPHqrYrrGgw==
From: SJ Park <sj@kernel.org>
To: stable@vger.kernel.org
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 6.12.y] mm/damon/core: do not update stat for core filter rejecting region
Date: Wed, 16 Dec 2026 07:07:45 -0800
Message-ID: <20261216150746.108099-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2026121610-chance-fifth-37e6@gregkh>
References: <2026121610-chance-fifth-37e6@gregkh>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 27910C000C
X-Stat-Signature: inxnjhr4edji8yj4ih13po8tcy74ycjy
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797433681-475349
X-HE-Meta: U2FsdGVkX1/vtXWjHwuF6w7/n+xA5P6nSADCoG3f1JCXhyV88hRS2OUjaYut2x46A4vTHfkR+MMzkTVsMLyE/Wxw3AgtiIl/4GHLG73ImA45+DmgQNy7QIjBL5nQojUZSNLFdi3WRs8zAMd5YtspAHgfdYeQZV8TivEugpFDZWuZtwcqTuDk/LlHVDEsVHNSxLDCoBhWe/EkV+UPTs2sxyHn3kOrpY39eIhbINhS1Rybh5sSf3gTuWz9l2C89qQft1A5/9B3PANAykS8V41bxPj+BQ+U3nYjQ8tXeG1Ue8sB1yOs/eB7S3nPgHz+sDOyIKfO/iP5GXjg7W9ZmkII3Br6laD9xDp7LN47uCtRqTFy95iFfGUmDMWK6MSL2E6lz9Mlr+VQb1tOB9ny1SiAEYr/VLgjJYbT6gFvnLtJeuFsyrcZ5UGxYROJkWg5rO6w4Wm/eKV4uy2Deuw5ETAWxF9W5B5IwOym81VWfgqFwfXFF7+xgDKEjXfogQI6K5fyJg7Fjdef5wzPPxOEqU7M05VNGCTTmjYQA9u5qZU3MbR6OjEcodfTD9Rk+dhB/OOTHQTiohgUtd5OdQc9tmqvjIVaxZZMo3BW/fspw0CA/ewdhU5bqgtF+PCJx6Jt5BbFmrqYFMD6rpeM/QV/Ok8ZjSYN/QLURI3vFj2TYw/SRbXWYEV8btkjTPo436Ricd8U7pV5Y5NbvVEpsDibfH9Fy5CW0CEfNgSju1ShpCqO+PZW06EQCmhiO8S3plu56P/PeVHcKqDzc0mt77iy5N5Kk2vsAitv+bAVeB/KMPhUccU+rjp6MaENgslqjbm1I1KvZOqs/ugOV1KJHpIFJ6Yk2BCla3crcA7RY7OMrkKBXZnO+06yJxqS0cf+2Fwf+mrw84PpkecQNvd4ut+iYlNzDlORLwsw3HASCRsRZe8/wbY5Y9eNy8NCAP21GgJ94/9uKSvFhgZ75OoH3h7YYfJ
 3veK9O1g
 TLqoMy2TrnB6fpslsLwksx3uICBWs6TlUMWOKfwP8BGTpDqqLxKk9ZVlWqcRC0iste0h66RO4A2+C431DOH5a5drzMxmPRoAY7k3VyRI0rK8TkAGjr6vCO3ZQDf+DWKI7b4R5qIh/mwtxoHwuz4S9MqQSirSmdNYzOkJkn0xOHOo22m+q0Ltjyhs4Ymqci8zA3rL2Mnoh5jqD4Qs9mWrwhXAfSUwV4VA9FkU+OKNtrABifrJ6phkzds9ujIANobYmbZmJNCoaYmbo7KtIQ9sTRWr72t9chkJ3UoHrPgBg2CClthMfl5NWvkQYrItxvuUTFz/2RDgqFvVyQFon2JuZVT9BSFHzdUeXFzqpNamWqJCKYrechKacWsYkhCnLMJV2vrxQtWpx7jvc/au5lT64cPLIriGhyMeCHkfeLukeeM68+ld51A3JnszrKhZkKTw5I+T93uxyRtV5/WsOMFvIU2V3tKFTtJ4yNcgk0CNEkVOM32xfFJRywQJJHO3szPASMWEm5HVbqcWxjF2YEUFfVqoEI2Xujz8C6Fit6/RJ8v+fOTeVlYn0/JyA9jAIOBSquVS+bXLi70ObJekXM/j+o7jXgWk2VvcOBUV/mTvh/8wSWS0lKbnx/C+SgOMQHFwvREdHE5g7b/ykbKqARQZ7nqXwZg==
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
index 2dc7f2a1cbf0d..8063e9cf8e505 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -1485,6 +1485,9 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 	}
 
 	if (c->ops.apply_scheme) {
+		if (damos_filter_out(c, t, r, s))
+			return;
+		sz = damon_sz_region(r);
 		if (quota->esz && quota->charged_sz + sz > quota->esz) {
 			sz = ALIGN_DOWN(quota->esz - quota->charged_sz,
 					DAMON_MIN_REGION);
@@ -1493,8 +1496,6 @@ static void damos_apply_scheme(struct damon_ctx *c, struct damon_target *t,
 			if (damon_split_region_at(t, r, sz))
 				goto update_stat;
 		}
-		if (damos_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		ktime_get_coarse_ts64(&begin);
 		if (c->callback.before_damos_apply)

base-commit: 2955ca0a423d1c2c65dba2900f15a775425a3637
-- 
2.47.3

