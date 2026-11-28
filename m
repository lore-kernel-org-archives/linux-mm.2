Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 618EA606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 22:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMZOwFwX
Received: by kanga.kvack.org (Postfix)
	id 1099A6B05B6; Sat, 28 Nov 2026 17:30:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0BA0E6B05B4; Sat, 28 Nov 2026 17:30:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC3746B05B8; Sat, 28 Nov 2026 17:30:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C1F4E6B05B7
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:30:10 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 42BC24078F
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:30:10 +0000 (UTC)
X-FDA: 85485972180.13.8DC4C78
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id A7220140006
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:30:08 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VMZOwFwX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795905008;
	b=FOjjPj6/3PJdHwG8I0mID2yMrYhWAgsTYzjUqhOGLANrakSYU3CxFK1NKl8Dy0qFFjlvt1
	UCoE+RewZvPznmvVTelpLTcSkMjm1LUr9wYMM08IlTFSzYLI/Qr8oXf7RlcvVOpOvAzeq4
	wkxWATIFmvHIuPTTu26nyl+YDmktv14=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795905008;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=icBNc1by1Fld0hpbBmwxSgK0WKGq/U4FcMO0wK86hI0=;
	b=ZI/VFXySO9vooORtmaZYmrQuwv29qY0UHnxZnWbrRSvs4JDTvbyHMTv/QporhyXX3AN0XM
	ZEKPUVnDo5wpWcXlR9CqUnWWzlsFRKwT7dqjzEyRFp5eCLqM8+NTVMhjztSR47e1vIIvnA
	om5RnlvyecnNtYRXrGmqOIT0gYg8ris=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VMZOwFwX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 386F0611C3;
	Sat, 28 Nov 2026 22:30:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0991F00893;
	Sat, 28 Nov 2026 22:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795905007;
	bh=icBNc1by1Fld0hpbBmwxSgK0WKGq/U4FcMO0wK86hI0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VMZOwFwX5vM6Fmw5NEDIUPpc2aBOYDMB//LeijCc0L2b64jaqbV0ARgvbm8mwiB6c
	 w1kV6fIOV8ASIOfx8uaBpcv3nhS2baf/Y5aiD3icAMk3X+nMq3VkQ8a1SKhDiX0ZZj
	 ooliNjKPIM40vfqPvN+4zfGFlAxWDHViMdHyGaXsZfmHowsaPwzkRLYKJp4V4GvRce
	 0N9rJVljdlqTzMTVbyKRKfhC6HCh39ZIndRvOGMI+GgzPSvST36lxyzfGY4YYvKKcz
	 uX3FKgdgheXtJuGdvhrtYPg9F1CABuh5mQzCNFpJa6iGINpNk6NZCyD/1ExctLNP1x
	 664Tz8hMlwW0Q==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Lian Wang <lianux.mm@gmail.com>
Subject: [RFC PATCH v2 4/4] mm/damon/sysfs: remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS
Date: Sat, 28 Nov 2026 14:29:58 -0800
Message-ID: <20261128222959.585723-5-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128222959.585723-1-sj@kernel.org>
References: <20261128222959.585723-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: A7220140006
X-Stat-Signature: gcs6jjxd6s9zctr7fpbetmi5qyg3am6a
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795905008-831873
X-HE-Meta: U2FsdGVkX1+fuvrZMIYel78R6t44tQqKDymXHHf3j93pa/5EwS4jY62ZR0gNHnmiwlKdFt9q53NzFljkdsaHw2t5ixBeGxcNg6SPvijq4N+cojFj2ZI/1jnjjJRzhUZNVg8omRXe4X505ZG5aNLEiSda/jnScF2evr2fn6IdP1/3/X6CTuERepfc7O99JsX5ShXn70JRDoHEqECIXYXF5S6dwVGKdTbE05p8BlLYaCfXBMbingrQLcJyD3KIYxhuScdRds41WlArXLtyFw4HDdZQhxf464oSPkwD4bhdZqaHXKHIEKEZxfalb2HSP9tgjp1fO7W6pOB8l2VrResQ4IyWyxwZfy+dy6a/06H9TF4r2dNv59p+vjMvoPSJOjYmyvJfzg+ori8w8MztM2qIhgEvljPm5MEA4q7VUL2eufsEdy0GXfORhYJ3sxT2tl77TuM5LlFw8aKMrcTbw4zf5rC/0wUj0CP7KhdOYZfC/77UZRPjJujzVdzuaq3SeLxDVe1gBrCBtRrRgShLmGoUBLure5FRfCZaBSy82gIYqjWU+fnZ+Z+Xfat+9LT78rfxab8Ljn537/dcFnY/d5Hb0Q+MvoNvUhTgrIeeFMx0dZMD9SdJ3+ecuxargiEj8b/W6vZwmDlEew4JBI3cB1AMXYis7KcohEzvLm45hsTjjsWmtlcB68H1OU8PumvQKd7ElfHVx2dBRi5G+iCtqWqiiCMH/h03DWaF/MRQFsW+rxMUj9mO8aLdh28MkKfJN7mqc3GOy41aZBonaeKUt4r8axA+OPXViGSGJ9RF7KcJGj5lWt1T8BPRK6EWBYuXL1XlicJOB4DuFOnlwfsM2yJcb7KTr/lMSDcyT4gfdeyBFDkZGQiKd0am2Xoz+IgsabCy60VagBq37bym4qHyRS5fSTNlyzYOR6Pq16eX/loyLMkZAC8msqN1zHKvdJHPqp7lZPlUfwMdoaPU/+sPxeo
 GfgxfNiT
 hANxslQB0gnK7kI/xWAPANftu33iIDUV5yx4QuZSNXzasJj14pMszai03MZkI0MEgzyEUDeYc0NUfngNMtrbhynipqUdf2VZ7Esv7TX7hsHEPdeZBEQ5nSQxFdqPo0CYcwVbgh3S/J2VCr+jH+MC3Tpn2pLzndXsm8vokRJGMkrB45FZMFzgSGaADmUa+ZJmhUtvttcIlTk/hpNdM46xVAO4gyMMnJLxTZvWGqdWFAC4QGXBf2loVxkxn60tBTCuC8az/PJKKK/KiRf2ip+Yx5Rzbv+v+iNU9TTHXZxmJmBgSDz6EBupn1X5fQQfIFYxF7Gy07bgMshZYPQTy+8S5LgbR7OHyW5QRCHszSz2/BmXJSztVRNzGxztwK07nMn8GN4uUyvTNgwB3rX0gBeOtKgqiGSbX2UUle0GdHbnV2P1QgGuP91/FwM71W7BQn7RbJvO2KpkJGC/8ObzwxJqI6BKIdDiBzmJVu2gHq6hsK4y+Xiw/btp5HraNDCLyw4BDR1S8OCSQSlAYifHkJFv2SNKFWsXU1CR5tBd0y1h5Z2R9VuVsrogy1Laz4N+ZQE4QXC24izaePmK2HwY3JWkucou94GyECPKmv9GW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS, which are not being
used.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/sysfs.c | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 5a91a1c3e438..1ae072675ba3 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -2234,24 +2234,6 @@ enum damon_sysfs_cmd {
 	 * intervals.
 	 */
 	DAMON_SYSFS_CMD_UPDATE_TUNED_INTERVALS,
-	/*
-	 * @NR_DAMON_SYSFS_CMDS: Total number of DAMON sysfs commands.
-	 */
-	NR_DAMON_SYSFS_CMDS,
-};
-
-/* Should match with enum damon_sysfs_cmd */
-static const char * const damon_sysfs_cmd_strs[] = {
-	"on",
-	"off",
-	"commit",
-	"commit_schemes_quota_goals",
-	"update_schemes_stats",
-	"update_schemes_tried_bytes",
-	"update_schemes_tried_regions",
-	"clear_schemes_tried_regions",
-	"update_schemes_effective_quotas",
-	"update_tuned_intervals",
 };
 
 struct damon_sysfs_cmd_name {
-- 
2.47.3

