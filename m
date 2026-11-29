Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E67B606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=og7kQPR/
Received: by kanga.kvack.org (Postfix)
	id 76D486B05C2; Sun, 29 Nov 2026 14:02:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F6776B05C3; Sun, 29 Nov 2026 14:02:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E5046B05C4; Sun, 29 Nov 2026 14:02:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3350D6B05C2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:02:07 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BA88C1A04FA
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:02:06 +0000 (UTC)
X-FDA: 85489076652.07.0D0F495
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 272DA140004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:02:04 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="og7kQPR/";
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795978925;
	b=Iiht5HeB+Lh3B8yIVv5Xtlysv1SmupyxlbaMuzC3eAreT1d9q/Su287ExG21y1mefB1aIa
	OczM8W325/V4lRWhNUl59m5SsBLDaLEaKS+sWiiJex6Wg8P64oZ4NfMKhMLHJ2agxRRmsQ
	DInANx886+/yEWEhflEgGNs0ImXL4dU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795978925;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eNnoulXFSNo9RrdByho+CB58413wbEr5p3UDSSApc+Q=;
	b=hADsrQ/yxGILAUjUVcV5o3xA4vywvgwj+mZMF49mmUjtxfbNCTDBT/AUIo5FfvjcCCHW22
	n5OxZziYCz7dFdE7QBmfrNjnsKnPvAauzbznzkrLTxNmRgwB79B3NsyzzXrWHpZawbzzK3
	3jlv5ICE7yKXdvmPouzDjVeWU4ovR04=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="og7kQPR/";
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 78C9540479;
	Sun, 29 Nov 2026 19:02:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0D81F00897;
	Sun, 29 Nov 2026 19:02:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978923;
	bh=eNnoulXFSNo9RrdByho+CB58413wbEr5p3UDSSApc+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=og7kQPR/c0EIhlPovki0nHB43U2PbxSW0kBVSu0nbgsb+AE4fb6/wgoJeGL2klNfO
	 flxnzIzKlfU0TENWDGqHDNRz2M3PYsD+QzUL0OqwDl5E4tnst+2kE0D3EQblJxdQ8Y
	 WwQAfs4kkWREkVUu44anRCBNOp6CcKxJ712fJPZYVEQZb84Yhj2/mf0aH+BpYroFfK
	 u64X+jmim08BzNg0skjebqXR08wXNIFQBavhaVm2zp4xPlHIJ/K0CsBsHJgaljdspL
	 Ae7psdW6s0zgRON91CM4HQ189SHWb4Bvt3m0YAuccGu1othDNgjYO2ODAMJy2lv9u4
	 k+kRIvV0TRA7A==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <lienze@kylinos.cn>,
	Lian Wang <lianux.mm@gmail.com>
Subject: [PATCH 4/4] mm/damon/sysfs: remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS
Date: Sun, 29 Nov 2026 11:01:51 -0800
Message-ID: <20261129190152.89889-5-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129190152.89889-1-sj@kernel.org>
References: <20261129190152.89889-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 272DA140004
X-Stat-Signature: scayi4gs38k6nei1dkng76zcjah6tcgk
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795978924-687429
X-HE-Meta: U2FsdGVkX18vSztMCC56IG/yk6hVipUS2E+ZjSZWhqs5DeSn52ZZ/5Pax1B5tELj2+2GHo1B5T/SWSIfkddyEp6g2fycDULq4O/CSdZLyVr8LW+jFc7yvTvzZ4lJzIq07Wu6ydlMAidk3SUz+ZOBrXhkzVwHneQhmgMCoKc3SnoulJuezRyIkRRtInhB71SmUFG2/rIxZdreUm/q1Q6lN0mF3UDf92q13Arj0KvCtVT9+s9y9l/I/xRVlV6BGD5X5GG0yRiX4kWlPXdAgmACCF5n+FILckNMXdS6WQgmc6C7yc9cDFRo0WI3yz2MCOkGAfJeCwzarQUfX1QHhWG28bDlPOtfjITtp5aUdMoHipvIgoT1nX60zU7UU92f+zv/3cWjY5/WwH6NwotZvmovqe6M8YtcROj1vzt3lRDAgvXxRb5mwcKpTuLa1gh3SMdDb8T9EJkMF8J3bb20f3m9MLc18SZFUUCstTTKiZNw7dBS/wviPrcOT9BZWCnVsxPFnAWW3fTz7DgMUayHVdA6abHIl9MHjJzNx/oR1uL4Ea6Ix7ZnOyxxoFQzPmwsqWg6CJc3ElLJjwZPMCWXJ8PJm5AzXfT/eWzWxdLzl2/vshT7eTuImV2GbTFHvgKh5N6DJgUJczMDTrvnIEZ/GvOPoaVcXb08y7mHP9h0wnGVI8ytXtjaWByONmsUN3KoRzFPSrUrVRi+9QNMLn6KDi2IbYan1i+UnA9v+b9QlwNCB9717QZ1qnL6Esi0WTzf7FT6JND/FFjHgNUZqQVkpFoInLCMa4CVK+sPg1Wd1SHlZYxjE7rR0pVRO6CdlH9WouxGrIzH9HKEv1/bUcJACsGvZCO2rokon5kKoyVrtKJbFvIDGkL9h5t+n6Pd+ZvLSBr3UCx0qZoNr0BIyPlaT+WDLLLN/9BhKTmIFBcy3gP5l/EIH1j1z3JmSrTBCzZM9qFckUKkr6dxMO0NqbjcgOO
 d7cxxse8
 BfYUtCxIKneBxN3XOCKqmdJhYEvz7QQBPHOtLfoEbDCN0XlgCeblTeiQOQOKN70oftZVPvdwLHkHM/Y67afycgNKolevMcKIJLQGBvpdD9TurGKETORW/h4duFBjhjb05yWbXdBaCuy0Bah8R1cMrAGer1nmLU5Iimnv8413pCADXMEs0G9rGl2hMUWO72ClmJ1FEla9yN8sV6a8I9m254eD82ShY1p+5c2LVaEbYvfVZ4eWXE73Y6RrJSBmGLZQ3OmU1mufxKjYgb6Y+n/rV+MsfoH69duztci5Cb+ajVUuhz6sWPop1aatwdrZwQw4bXfEYGU+LPLTpf4xepc0BKtEgKddJBrpu6nNl8zAHdVB46/ZfeQ+uFU0rp1GrQaEsaDA5thT9pNhva/zGKw1Rbr91loA6syImSiTZcLvdEfpFod9Y8IBMoWiiK1CtUzdNLB8aA897EW6H/v64yUXbhRES2B+OoKsxCHbV+NULXqmxI9DRqwskhy15GEleMj+f4iWR/Cbj6H6OJenSjiM6IQBNeYPQgqmy/kdBItCWTON8jhyuBiKrQC4kTEqxVR7Wx8y7JZmK3mRbi3/WowCAaV1o2dbmg1EsyWAb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS, which are not being
used.

Reviewed-by: Enze Li <lienze@kylinos.cn>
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

