Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 470E5606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 18:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCkLemxs
Received: by kanga.kvack.org (Postfix)
	id EAD546B00EF; Sun, 27 Dec 2026 13:59:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E364A6B05B0; Sun, 27 Dec 2026 13:59:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D24E16B05B2; Sun, 27 Dec 2026 13:59:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A73F56B00EF
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 13:59:24 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 346BC80525
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 18:59:23 +0000 (UTC)
X-FDA: 85590676206.18.16C2727
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id B0F9540003
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 18:59:21 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FCkLemxs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798397961;
	b=23xndz7Tr18/Jln07tSHLIMlzSVkm55exTxaHF6FdrIAOKrPy8o/LtcCcDqKfmD8Zep4Ag
	r2ODlgKXQ6XsyUNizgV365f35nuU4AtRiNi+j9WYSX94niozMI7LH4sDvNUaUOVtChQ5mH
	Tw94yh4jw0FaMkcV/MB0EEdp9vESBn0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798397961;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=jjWJlpZMJlMhXhFj8Gf0n80ipOLzLe+VH+5oFalQrXY=;
	b=jA+rnsG4JRjiHsP+g0gvVu9OLj+HGB7ihAj+9AFKudoKF9HW+JLEcx7Uti2JslwiCcjS9k
	neCKOuKfYHRcwZ0sTTQH3PVKFI3/eUzUtRblzcwpwJ4S1ArAQwW3znAZX6/BFUn5zTvhb9
	LNLYdzfgKinSBGTwc6SYmO90/ItstcE=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FCkLemxs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 25B2A417C4;
	Sun, 27 Dec 2026 18:59:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC60F1F000DA;
	Sun, 27 Dec 2026 18:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798397960;
	bh=jjWJlpZMJlMhXhFj8Gf0n80ipOLzLe+VH+5oFalQrXY=;
	h=From:To:Cc:Subject:Date;
	b=FCkLemxsj96hRQoVx/J/pcutYSWq42MWQtaci4U/526WKzSNs/IxUueWPdYYaYCO0
	 8v8JGcm1aZqig+IS427Gue8YjiaLfqHis2fAB9WgzzZ1wcyFj/j3sT+aWG1kdr9qnf
	 yAb3nI4sVQJmxp0wqpK+LHq/xPemR09ACaGcO5CqxiEPg4q2MypTXpmOyjjXHgTfuY
	 AUmSyEPuV31V7Uim9uVVAPhwGVst0YNxFuIWFBfMDm2aecf6UOvLIioJR9H2gpdExx
	 hBr+XUYtADhRVMSUa3N2p34FWB7rk1ThYuAwPhio2Lpy7H41NXFIZz3bL6h933FHHR
	 7bKwfmP0GabcA==
From: Roman Gushchin <roman@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Michal Hocko <mhocko@suse.com>
Cc: David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Roman Gushchin <roman@kernel.org>
Subject: [PATCH] mm/oom_kill: avoid truncating oom_score_adj to zero in small memcgs
Date: Sun, 27 Dec 2026 10:59:17 -0800
Message-ID: <20261227185917.2872668-1-roman@kernel.org>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ceib3d77hkqxakgdrja85yjhnjoyy4nx
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B0F9540003
X-HE-Tag: 1798397961-693434
X-HE-Meta: U2FsdGVkX1/TzVF4x2o30z+USgNyFEtHWRC9SXSrOBSVQeojTQo79oBBsxunZm3RuEK/4bIl3Ya38aKlNJBiI75ciM5Us/JNudLy1RaoezTOyLANSdpAJDQzFaLd1somGV/mENGzGWmu3uqSejUZfxNTRtBw9ljwMzvv5uQvjy3Md4AGxoxGdiBywcTMHe3EHak+fj2OO6IL7QL/Tt40tlHjALnbCLGHCrHgu6fwMYRkKAmXGPZ8vynQoIyDhUMaFUdVd0KJs9TdSBzLOKFm9LA6LAFKlyu96yPS8MyYp2WBsDsoHdAvFcRK1orgya1ZOwFO9cYTIkHD6OJPUmpNKjyGCIFcBbJn906QC28bC97GKovvmaFFBvWTZrNcHYhEH486YstifSJc6bD5kVY8xvFetu0Gftb3cOguri5dEyuV8hAZoTrerXib5dCZkvo2pc9DWdkIJ/1FFni1upsF/cr3hiJBsnExxYHa+La7jHNOawbVk2+VizOFCTVz8CmrUZJexFxBZhkb7hedZFlY3/W8BB9xS4+JA4+Lqs1nevpl83laUk2ld6otJR+74HJveQhesh+HZesaCYVHs0hXkxHIEkkGKXLnXnLv2H+oz3QQGiuzqSdaN7wS3yKuX9GjlEQCFNbDKXbDLjahpq/ohq6Fvp/fJYD8t8X2VVi9F7/YeyczXdxp/tKk/XJofI7GMxuM2aYBCUuJaXl5HPjZpi2K86he09GOF+gk/ftiKwuYG1BO19UfY/h4l4Kc7dejjTwEg12eZVwH+kO6zqy2y3DobId1YuRByus26TDXqB3H1D73rxgdKfpgkDr47kaIXtmOtvhfJOwHK8sWovOkBtm30/sSeXSSK3H7Bu0CPJujdR8r086+rfRytVJbGyoU8anHDe0GFWP3GMVA3LA+GGqKl4VW9/UZHEqXE3R+ljQ0vq5mrgW+sqcm3hYV9zo75hh7nkTll9YEBEAw7QB
 6uEkkUYA
 p0H3E11c7jwnSeKWTTDM+TN3DKN2JkBlqj8lNO9jno7iIqsnvmICxenWaUIouUw5o9MjkfPrZ05Xmp2CdjIpzSzEYNJTTwT9z60vM/tkcycc54hvVzm2ANbRWghEzGPStW7IxzASW3DIWT5yxW7r0G3Ddno46XmwC+CakCwaoC83kcFKinFjddFhcIbJ8DFswnwhqgqFzCuMShwTWE5AyoFETzZ7JsqXTNO7tMdPgI3WNL4z8vPsd7rn5Z/fpBK3lqpo8NWBSAwkG0dGPjwce6B7DNMrlpjRem7CGvyURV/sPuebfgSuuHK9bCrwfYj7YxoUs+/LPg0S3IuyiqxIe7Jm77CirounoXrxeqaEFuJjKqgznxcvLSVFpyRW7wrcXwZtIQpwLSmHe7vfei6UaMmfcxX9+BMmJAn8rMxZj49EnieECiidF+C/j1f+oU+V0eNR1FqZkoZd3jrhsV1n1cbKGzOG6+GvUGboiuGDOVBT8q18gtmk+nslhfJxGhBBchs94
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 61eafb00d55d ("mm, oom: fix and cleanup oom score calculations")
changed oom_badness() to divide totalpages by OOM_SCORE_ADJ_MAX (1000)
before multiplying by adj to avoid signed long overflow:

  adj *= totalpages / OOM_SCORE_ADJ_MAX;

When totalpages < 1000 (for example, in small memcgs with swap disabled),
this division truncates to 0 and silently drops oom_score_adj completely.
Even just above 1000 pages, dividing first loses a large fraction of the
adjustment.

Use mult_frac((long)totalpages, adj, OOM_SCORE_ADJ_MAX) instead, which
keeps full precision for small memcgs without risking signed overflow.

Fixes: 61eafb00d55d ("mm, oom: fix and cleanup oom score calculations")
Signed-off-by: Roman Gushchin <roman@kernel.org>
---
 mm/oom_kill.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 5d48bd862c27..aeae8f1ba1a0 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -230,7 +230,7 @@ long oom_badness(struct task_struct *p, unsigned long totalpages)
 	task_unlock(p);
 
 	/* Normalize to oom_score_adj units */
-	adj *= totalpages / OOM_SCORE_ADJ_MAX;
+	adj = mult_frac((long)totalpages, adj, OOM_SCORE_ADJ_MAX);
 	points += adj;
 
 	return points;
-- 
2.98.0

