Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41748606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouw9FCUK
Received: by kanga.kvack.org (Postfix)
	id EA87B6B05B3; Mon, 30 Nov 2026 10:07:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E7FC56B05B5; Mon, 30 Nov 2026 10:07:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D961C6B05B6; Mon, 30 Nov 2026 10:07:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6E97B6B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:07:42 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C61771C44F4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:07:41 +0000 (UTC)
X-FDA: 85492114722.23.F9BAFE4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 154CF1C0015
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:07:39 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ouw9FCUK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796051260;
	b=tkq+6iimqyl2pyzKA15RTQJtojW4AIOlR6jVKyZojIHDcreCSLAWpAZjtYtSyxOW+W1LUN
	Fb1hAXNMPdAEreXVarAGiIAgkFPmYeSx8FJxHJYnzxCcjVmB+MoWTReM2Uzay6qRTRCWRT
	8IYpKIRNUvqn5r6DYnpR4KdpatkzxXc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796051260;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Bre2p4ypoeVbeQ86AnF9IuP2uYfjTGWyi7vfWqYwa8Y=;
	b=niggfCYuozD808pLyFSx89ChPcJvyNmR8qOUHyFGLzKSKNkr/N1LNPXystxqDlZLA5zaPB
	TKn8pgR4aCmBF6porgAjXHgHRLmeAL4nu2HXAyYBNhBy6XkiCHShLOKf+SRzqBV0qI5gWp
	MBFYmEIigR5+KlbJC2iQ6Oecxi83dt8=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ouw9FCUK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3F26343ED1;
	Mon, 30 Nov 2026 15:07:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F71F1F0089F;
	Mon, 30 Nov 2026 15:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051258;
	bh=Bre2p4ypoeVbeQ86AnF9IuP2uYfjTGWyi7vfWqYwa8Y=;
	h=From:To:Cc:Subject:Date;
	b=ouw9FCUKaBakJxF6uBQ9f2FDI5vfPb5ja9EuMiEKlF6XPaOxFuoMEKsClzkfnVL9i
	 VfaCTDfiL5x6e02SdayUTg0m7wii2oB8PzdiXTOSp4Xjc5bAOSXt9g3L35Z5fyXVEe
	 St2zIvHkyMrWIxqRF7594JQ1oqFktx68jf86w109C+s5P9ETnAGmuEWIqgpK+IyyW2
	 okHdgj9/r/ICUlfZ4Jy3RT/6OXGEum5IxayfiSX970+vyxNNynjiAZZ8Eqydb29mH7
	 HNuZrisy2Im+U695euP/PgFbV7223rgJ0dbgBOWqyop6LWVVch4ug3T08gsBmJuhIs
	 bjZZYCT/3M8WQ==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Aveline Noir <jm5905938@gmail.com>,
	stable@vger.kernel.org,
	Dawei Li <set_pte_at@outlook.com>,
	Lian Wang <lianux.mm@gmail.com>,
	SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH mm-hotfixes-unstable v2] mm/damon/sysfs: skip registration if DAMON core init fails
Date: Mon, 30 Nov 2026 07:07:28 -0800
Message-ID: <20261130150729.88226-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4b8xt1yinb17wuscod7tifjxmffzre1i
X-Rspamd-Queue-Id: 154CF1C0015
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796051259-421551
X-HE-Meta: U2FsdGVkX18rCLkHj0a1yeavepvDXIgFuxjWVR6H3/XGi8QMJQHQa8EjWt7ZJ2OHwdMoAu6mbZ6pbHaNeatBLZPvsHXJXIwyUIOjoSlJshrxF9JNSY2gD1W3Msw6QSNCsLaCLkHv6/LenciDBJv9kw0dDxWuT4tEF/kh2JOLCeKackNrwB1GSkRyT6+Sq1F7J2mu42diaGa4u39xO8A9Rv6QzOyWRMFaX8tn6YmR6UMMi1kayED1lxjkLMzZbtImF79vcEFQjpOfPwtgWbJId6o5TsLdKtY3EJBsoKAkuuWhq7ABnlq94vujgEugXdPz6OeomIIXMJ73ShNMrYsEPJKjuzOFPYVFDsNd6S63nnUsLkAdOCEihKyiqyBP5RXCVd/CKds444Ovz7Rn6NkKZbIvGPwm/RA77GvVenkVQx6EeXCakeXBf5I904QW4WeKN72N+4C+m38ofJGS8MsxDidQtX3mUB0UmMysHFCsbsv5j1C5/mnNIk8niwYC1WLPIS9SHvUKZdmNlfAz0rjiTk1l8lpESMYbyqPSSSsGjq/QCtq9dC6SIrEZjS1KY6Rx7L4ONq4vdbPflJYnTFiCnPlW5qwmommgq7Tn6zI1VOhxZ2UetebmbNGhWBL2rZZxJ9BjNu8VEV/5GRYEAgDvHtQZWBHTE/jC4u2W29QIqY94etwA0cygzh8+mCzf9vH+f1047J3cptBF76nbCm9BVRCZrCJYmHcok32pdX8Uql4AA+i9v8H685B+nWQUSSAs1XKChqY/NFjrtxKzs+ymea1Yf+0AoAhYlBVHn4MW95u1qhwgYlP5kLTq85oY5zJCIL+fRo5BOsE86STldQcfR6CQdUqp+z8hUYT58+Eoja+FEpUc1LyrbUCPaliPaZb/fJtLi+U7EZrESugB/osxjU/wc83AZBZYcqWrM527i6vX03jOmHxs1jf1E9EH21yo1leTq1jdIcePopRhQpC
 TnQS74aw
 tPkZjqJ92V/CcJvRfLNKnthenpnfcr1E2NqLd7pptYsDSapPtFd4jJ9M3I9+7PANjn7MBsCVEy9ojjXz0VBwBV2gFp8sRUIzk/3ik9/PQAW6GywxZybF82GOT4T8w3qLv4Xm+ATYrH1J61J9tDCLaykZPfAudALiCWe2GNYvBSw8bpkv75NKx6M+KEEnKScL3GFvYrwXJCdgj9GLbdpzfL3DBLNAoPRuEd97/W3fsBUSTbf4RiDSKB/HcfpnJZgILavRWJxa5HyUXnQb4r1MUjMMmLsh/I3YI6G5LbIUzvAu5HM2+MVCbtOviefQfkJqvP8U2kPnWVqXyh0hSsjqVeO+DFOZlVCMS0MDEgCWddXUymmRXtlb60WmWJsQBa2cAZ96gf79xkspKC70cyQipbNlbnMKImB/7M4toyswYJrXWvkDb7MSg94hBvwnzY9TA9mznO1Dd170PbfZ9cCqfQDm2vewumuq3NkRzxfqd9bikcqCAwEWxhw1KIhd4z0NMjeXK6LMa0W2ENU5EW0snV4kJCsyodCnsBV7tQRsClqzcAP9X/skWoIVWq/URFshI6FLhHtDos9MTX+Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aveline Noir <jm5905938@gmail.com>

DAMON sysfs registers its interface even if DAMON core initialization
fails.  If damon_init() fails to allocate damon_region_cache, starting a
kdamond with an initial region can pass a NULL cache to
kmem_cache_alloc() via damon_new_region().  As a result, NULL
dereference can happen.  The initialization failure is unlikely, but the
consequence is quite bad.

Check damon_initialized() before creating the DAMON sysfs directory and
return -ENOMEM if the core is unavailable.

Fixes: a18709442869 ("mm/damon: improve damon_new_region strategy")
Cc: <stable@vger.kernel.org> # 6.1.x
Cc: Lian Wang <lianux.mm@gmail.com>
Cc: Dawei Li <set_pte_at@outlook.com>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Tested-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Signed-off-by: SJ Park <sj@kernel.org>
---
Changes from v1
- v1: https://lore.kernel.org/20261123-damon-sysfs-init-guard-v1-1-a2a6ca65693a@gmail.com
- Update commit message.
- Collect R-b: from SJ.
- Collect T-b: and R-b: from Enze Li.
- Cc stable@.
- Rebase to the latest mm-new.

 mm/damon/sysfs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 70a4b64fb8ea..973213e4313a 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -3031,6 +3031,9 @@ static int __init damon_sysfs_init(void)
 	struct damon_sysfs_ui_dir *admin;
 	int err;
 
+	if (!damon_initialized())
+		return -ENOMEM;
+
 	damon_sysfs_root = kobject_create_and_add("damon", mm_kobj);
 	if (!damon_sysfs_root)
 		return -ENOMEM;

base-commit: d1d23727a7f0d50eef2075d78d7fa26200303217
-- 
2.47.3

