Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A823606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 05:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=gnsbee5C
Received: by kanga.kvack.org (Postfix)
	id 626086B05B5; Tue,  8 Dec 2026 00:30:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D61D6B05B7; Tue,  8 Dec 2026 00:30:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 450E76B05B8; Tue,  8 Dec 2026 00:30:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1CFCA6B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:30:17 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 920F6A088D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:30:11 +0000 (UTC)
X-FDA: 85519689822.29.802C4AD
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	by imf05.hostedemail.com (Postfix) with ESMTP id A344710000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:30:07 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=gnsbee5C;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf05.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796707808;
	b=uLR5TOLlcgfsnbBWKQBuHPP87pIQm04hnAjVojVEWjxlMi2seyI0XFwd+2XYd8CwO3YCpB
	ZvJIzaBgkHkpi0k+2zk8tTPe+E/Ti3A3gXrd09ohj7NisBRz18ULtMdsxWUTl+XtGUmr5n
	sLrdMV6nU60yXmXuFMi2p3nYf2D04L8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796707808;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sfmpjasGXIzlNuFNYfU0pcV8Y2VYbtLL07Kp92Gx5zQ=;
	b=hcLFxpAqNj7QtE5B5SmwngrmH8EFTfhwUr+VtWveLl4uIzJzYQh7G4bjrm/Zq72XTDVdcZ
	zHXUUrcYjRdFAJuIP/FNPcRydeEijjKmBX0sW7RSs1OeIqCd70mTuxr379VG1mV/0RtISL
	DP7khNYkVHf1pUkjJvYYOWN6lD4R5zc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=gnsbee5C;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf05.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796707804; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=sfmpjasGXIzlNuFNYfU0pcV8Y2VYbtLL07Kp92Gx5zQ=;
	b=gnsbee5C28hsgl890rFHu5UwwYQWnUqlEEAFa1fxemuFdTCyF+6N048zVm0zIGsHN/wLE83ml7kO27KMwKByaLsSxBg43h56LZWrsUrL+gNC1El4CNan9P35rZgKBz4nvBGQT65xsF3XKpVtleazoVhXyT172zCqzXk1h6VxH2c=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XGfixOp_1796707801;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGfixOp_1796707801 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 13:30:03 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: akpm@linux-foundation.org,
	david@kernel.org,
	hughd@google.com
Cc: chrisl@kernel.org,
	kasong@tencent.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] mm: shmem: retry swapin when the swap slot disappears
Date: Tue,  8 Dec 2026 13:29:43 +0800
Message-ID: <6f0900082f2c2a65b3045d565141cfde1e527c66.1796703590.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: A344710000A
X-Stat-Signature: zeuqkx7qp8eh6okprp3i7uc4nmc4cdrs
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796707807-650768
X-HE-Meta: U2FsdGVkX1+eZGBZWP/+g33varrMC6TYCMDZyrTkVNqrvB/sBOmk6PNOkRq8By7+t1ZzkM97OaCrZq2IW7n//qaQn80+SiL1I3BXFnKtx/7aWu1Je+AobuaVnfoKgPK/jSbPx6VNgsm6OR/jm6gucz9Ov70Jv8gHGzzpY89aQX3HXrchSJRhHS4f1MsCIKT25TA50T+0CN8qGbzRpv0dPhBjRtbxb2Dn5rmSiPCeV9FvLVUR1dGfoRWQfTGfMsB4F6UBxssVATfl2lwL39t/c5x8phwqdNzzYjfkLLCpMmzlLC3MNsjB2s+oYTz0R/0Ef/F5lcEqBOAn8KMEmLwjjn1n0uK7oK9geaa33JwHE7Iak8GfC8Ug3/9PCckNUbgz8+hWogypFQCrKoY3Wzh5FJwI2obW+3gps67CGMpZ2gvmj6/iHk38/cl0JS9b/uukIy3nL5flYLqaXpJDXNwbII9u2Mqq8BFYTOUq0jnFHRuBQpTAKQyZGiSay2MHoOQQV/YVWqcCJCNF/bhFnRMGuVoJnEij/jdPf0orQOKy8PGSC4A0pDNhykIsxNLJQ9PoAeZiPNEVAP3KltTwjQqvSMDjAuKCKae9ltizEc8rWf1pGJIMzvEhfkWouqSHCrmWqUGKoAX2IxBmYTjweA88dR1IuQMHEGc/10fDjXgkqc8qCtl+TOk2VURIlydgx7halw02LAVg+LYQzfqGT/qrXEM2ZQxAxsYBZKHO6o5kcT19M7B/dC5XXtgJpbBO7CCtIGKYh0h0t9AgkfkB+Cf3WcgumtxOQARQSLz/KVo0mi8SUvHPCh5c7qes+zRw7LZPNTwv7yWcw5ApBM9x/bfqrerYeqopo9a4pQ0v2qeJvGbN/U/3EfyamUTfAzc+hxARe5af7Svfz+lQ7m87rWmu+UV2ilHouuZMqWjAmEB2/Tntuals+/OAjBhINGRd7oF04dNlIvIeJOJ9kA2JPjX
 eVSKJB6u
 3/+ZYV2g+NyDyssKSxgKsNcyRNPDKNEfava9qTFCbXA01A//7iRhEgdd6+HB0z2AcAvdvt7p+SVePEfsBw2+GivpyjtURtB3QYvYLiidPZUkPwGq+MtsSuhskY1bwVe1I9jCSolAB9h0qlkZisKTtvWXHLvhc1oO/kVVJlo8FuHbhOXcbguO/xenz+YBnxafBMDEV55SHAtqNQ5UDOS+V02/dzq4y5ou4HvIRy2m3uvVEyUdw+ZjmNcIjQj5caL38qj9Sx5D6ScJqsXAUt4Mo+1d6nqv9Lqph0DalpzFTWFf07KMykbLDFOjVcbW1m0V5PaxSwNRCLQ1B3uiMoCLFAoVvFdIFVr+92h2HPxLxSL2VQIUBCGE1maQ5ze8+pJk44Fko7IDcgskvZNFkBH+Z/j+1tsO/c6NeS7jtSOcdiwNjj3zTKw4IwQd7mIjqNPzUzXAEh/WQVptD7lQsCFo3zWHCje/GfLDF8WPa4fLyywEq7aQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SWP_SYNCHRONOUS_IO devices, concurrent swapin can free a slot before
swap-cache allocation checks it, returning -ENOENT. Reclaim can reuse the
slot at the same shmem index before the final mapping check:

  CPU0                    CPU1                    CPU2
  shmem_swapin_folio()
    shmem_confirm_swap(..., S)
    shmem_swap_alloc_folio()
                          shmem_swapin_folio()
                            ...
                            folio_put_swap()
                            swap_cache_del_folio()
      ...
      __swap_cache_add_check()
        -> -ENOENT
                                                  shmem_writeout()
                                                    folio_alloc_swap()
                                                    ... (publish S)
    failed:
    shmem_confirm_swap(..., S)  <-- matches; error remains -ENOENT
    return -ENOENT

Callers retry only -EEXIST, so this causes spurious SIGBUS or skips
partial truncate/hole-punch zeroing. Convert -ENOENT to -EEXIST even when
the swap value matches again, forcing callers to reload the mapping.

Again, the race is hard to hit in practice, so it's not urgent.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-e239709d-95e2-4d9b-bd59-263488f32879
Fixes: 02d733a7ec1d ("mm, swap: unify large folio allocation")
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 315070c33e6d..074f2ef36281 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2745,7 +2745,9 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	*foliop = folio;
 	return 0;
 failed:
-	if (shmem_confirm_swap(mapping, index, swap) < 0)
+	/* A freed swap slot may have been reused by the time we get here. */
+	if (error == -ENOENT ||
+	    shmem_confirm_swap(mapping, index, swap) < 0)
 		error = -EEXIST;
 	if (error == -EIO)
 		shmem_set_folio_swapin_error(inode, index, folio, swap);
-- 
2.47.3


