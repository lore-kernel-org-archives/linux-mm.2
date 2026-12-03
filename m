Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41B6D606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMu2daxY
Received: by kanga.kvack.org (Postfix)
	id 0438A6B05CC; Thu,  3 Dec 2026 12:03:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01AFE6B05CD; Thu,  3 Dec 2026 12:03:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4BF76B05CE; Thu,  3 Dec 2026 12:03:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BA7676B05CC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:03:30 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0ACBB1A06D9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:27 +0000 (UTC)
X-FDA: 85503292854.17.44201C8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id DAD0780014
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:24 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UMu2daxY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf02.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317405;
	b=6hrHKawHAsRjC79j573h1qfnglqkacIj1HwEqJHaW+oM0XM22x5X4ksRvhKvnaxgXLIfZl
	AIFbWhjcfeYDqRN6W3xbOrHVb/V8QDylUdu6MMOhEbE9onNBc92R/geJu7JkU3nb+EO0IB
	GOOW5OMJFTGEPAVmMF8U4bUJRmu0g30=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317405;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y3vGMmUwf053p6qZKtayeiM+wFZid4/XR5K6pOR7G2M=;
	b=CrSGHX4vFIimtqAq09m2pwxywKOLFaJ182u7dquv7L1D78gQXLyndeNLvV9/OjX1wwNYb1
	v+peg5bZ4xbsyyVTovWBnzpqxh0AFb4vEBN+FrFEAfUboof0cVuhytMNyFs2qrJBiPteuZ
	uKpUK2O4aVAN1HrswdEsJWaukDpfiXU=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UMu2daxY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf02.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7C30062C02;
	Thu,  3 Dec 2026 17:03:24 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317404;
	b=GP9IFw/xPIzQZkv0juOc2/abq94uayvYV8sbAosi+EydELG2ExONjoY6Rla/yNS1bWmn
	 bpVZWiF4uYNqQS1SULVy37B2Y7b4FI2vuC4o+L2JBdX4AiY1yvLhBnG5xrlGBRdN/6mtL
	 haeDgHUyhua6SLnz4IS+TRQfCgS2sYDfA5lsgdq+8A1nnwrl+zcNVoJR7H+fkZXsMJQJM
	 PVwebb1qRx3GH0B4hRLfY9Qsj2hbPv6jcoMS8aQwUaC8aQhTVINwncoKXSftw+QB/2FeI
	 sTjZ4nJBjyjCQT3tgPiV6Z4lCpZM6yW3QCmGuaaJ8G7HBpJRgZNUM8UcVv1GyXkkkmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317404;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y3vGMmUwf053p6qZKtayeiM+wFZid4/XR5K6pOR7G2M=;
	b=QuHmx2fXytDifeYb5f045mlY3gh1RfZHcoSBW35Q++UPdI/EEy3l6LCWhO28CYuXa7cu
	 2XhcZQnlYjwnU14IVsJzbeWxU62Bn9NC6cHImfwd2OI04xJIKXEDR4c1FFHCujxwAc/d9
	 cRCIUXj2PODmt018KoMbgheWdQ0e0whI22q/gce9hAqJ2wKbJ3Ze2gSpbIFVZqiqmzE3N
	 mQ+HEN8sL/lpLv/IvNmZilzJmnbFz4Q/+e6aFjofSSnWsUSIk18h4XP+HvV/RoKnX7EUK
	 BO39R8kO9BR2Y3BnkWF+2+/Gi3BI8Mj/QyzYeJa6/u2HgtlMnyz8xCfADN5dyRZgDUQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF24C1F0092C;
	Thu,  3 Dec 2026 17:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317404;
	bh=y3vGMmUwf053p6qZKtayeiM+wFZid4/XR5K6pOR7G2M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UMu2daxYlGNHYtWA8lY0gIm6QtUOrAyC3y6kZdzx5/qi+U/AFAhQKOOSRgtjHcxrO
	 Cp9CxPNRd78PR3oxDv1XZZeF5ciru1ztrVMclgrrpRjKSrR4av5OBxGRocI2zIq8ot
	 WHFZ1sxpVCIToeIY9ANX4vtBCb5N8TXRsOEWY9CmNLSJ3goezARYM716W5F4TmGvtB
	 WszUsafipDuf0qJvc3yyz0JLDx+LuL95UWUrdGzxZgRb2cdrJjG6Q6a1m6WAcrnxB8
	 xEbq1fxqMKKoPLde07dbX0tNorXxf8GpgxLp6dPBh9NFMnzoiL73m3eaYTg75rarRw
	 VBAN+gUfSvSUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 15DAF4FA67;
	Thu,  3 Dec 2026 17:02:52 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:43 +0800
Subject: [PATCH v8 12/19] mm/damon: convert to LRU refs based operations
 for MGLRU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-mglru-fg-v8-12-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
In-Reply-To: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
 Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
 Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
 SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
 Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
 Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
 Kairui Song <ryncsn@gmail.com>, Xiang Liu <liuxiang.277@bytedance.com>, 
 Ehab Ababneh <ehab.ababneh@intel.com>, 
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 Aveline Noir <jm5905938@gmail.com>, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=1249;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=ODJlx3vsP8ey0v9cSX99V9xQMozqErB4W2w9lOG+HiA=;
 b=KAzS6oBD4QzGM5w9meIm0m0odPAqwDY8qfuOevDFfDEa037d+BZN3H2UMqlgSCVmOKF5h5EcE
 WbT3TwQ/RPjAja1xk9Upimf7GUS9GmU3iBxCBSbfBzjTmj2bud+xSSL
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: DAD0780014
X-Rspam-User:
X-Stat-Signature: hp9ua5w8cdb3xyhtcnbpce6a1wxe85cf
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796317404-443096
X-HE-Meta: U2FsdGVkX1+z2pUwY9JKTfG0/GuN/WbT5tSRcYQsxWS6H9o9u80JsiSZy93MudhaWfmXwLweNhsNic0zoMYcc0ULEa0Ve3gdMbqtQJdgP0l2osqdNqQeyVtoKXW4hfmcMUBtaJKl54XurhVaSPVYfEja1zQ40jzjY57BnAaihwfn1BZUbbKuoibU6C9fXc7LJO/AABQAsHYxPlzBoISEAg7ooSeF4/5q2t5wmLNjAOfWyhKealjL5/n3ONwBL7geEpa3+d1eI4zhbh9OBv+UjWalB/U3R9RBk1K+vhIY4r6NcSFCs0ToI7G1GfqvErm+3RGzfTP20s8Yl9op+LEdtX0alJ3pVHMTiFRJooCohbGFB/GU0O+MzbkFzhTrhhx56B4ocqk65fimwcZDSg6ftCgsAHc1w3+4CyU3WgJKu/70xKWEw3YqrJ/jnnHudppJXS3O9DRTco0jKLmX09j/XyTnUxeFCNepa7R4S2jodPDECWRR1+OKTijMSEaxzLQS8KOHmLGczUDpSzirEOIbaAbQPALcZx8P7xy7y/a5LdrNaWkgw1FA97Mzu5sIVd4q5H28VPeAHG7Mu9vnsqETVwXks+H+tojBVW7NV2IS2JiLb5s8JYtWN1Rqk70JKPkEXUNx23ARabzJLyJH9FHvwTbmbLvJbDIbfGQJBaOGyMTvD3DRAw68HKG00FZW69hUSy3LjhMeyR64FFVY2kgHL9+ILaAARh+0EodK2UMbgayW5dB8Ver/aiH3imduELZamtEzpWQSpMG7KORGrnm/tz1ZrphcoUfxKKDvyLufSD8U3ptqOFaj70y29/hZkmmAhI1bsz9q6PFhhNdDBocM6TXCKt86H9ekQtS5bkSPjrj0txCcgxX2tmQM8cr6AnWzSLS2X2skyRwnkoblPOh39tlgbPedcL8VXjszPdUw+qJl9EGrU6Lg1gTucM3gDJQlDoWEzBJqlbMMSAZ8gfB
 HuAQuoBz
 6IUEv/D7oJKcdlimiFVwAHm/XhQmDSK91V3je5kZ/gdqjDEhBkldPHH/SkBq7u2MljYDnHDrobHEGOMJiPStzK0vZmKEjZDRm6LCUI/UY86Ljx+YXy7A8qjhzkJqTrwOf/mmtIZPfZta1wg5dqy2xL8YdccVH8k84uRKY1f3WF08X/bK+UHVE/NQbSdrL1qMJV11trO3/gP8XTdeOY/JveGMoD+qhnHX4agYprBvuvhyVCGQR7IzScgpeUgIVw9/rOfWtzWB+fV/M4jXHvgNfpFoep+s+B5eoVmMRIwJHbP6kt+9NpMUL++wdVHFjBcitMDBMf1C6he0qb6n9q3vV84hzj4sZ3+C2dGcFCdEW441OUjtSYYp8Dr/RLt1cYzr+8x8CxcJvHkrkb/z/O9PvU3KnW/5flg/p/u5es1fdGSrYvikMJ9kbNUAeTPWBtF/I/Y6hJSAIC1hAfFxFfGxGnM6E6WPjMQMybdshYFVs3MWzcKUq4Dm6Ax35RKgpLxKUhDlgCJ0T1zqcyUaM+1Vj7+V+B0pnQgDTgLJ9qxlB7L60tWERP5BHe7iXttEvj4aClKR1fWG0vzG2BzboHnc5t/FY2cIeIPlpGjQc2gygwklhmPuk1LpB/xjZfGpZPoQyy3XlkkAobSYLkpuNQ39CVswld+/CjRQHpFcQurwdm8LR+xJL7Z67Ku6C1/yMue0YKsJLrjtF+WTQ/GfbCJEFz4aSNyzKBtiEItpylzyHIjo26iFQc8e0mifD72+znZTanrHba/k1d8l96XIAIreWXQtXJOmUrb0LBdzCiNNotHpDqMMQG0ZsP3sJmofyZWM9LcIqZvPFvZ19j/J1cdMA4zXKTHcLdtM63yixv+VtbHClz1mkm8bb9gUBK3RWO63r/Jb/0/jlIhVZeCQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

damon_pa_pageout() cleared PG_referenced directly, which under MGLRU
corrupts the folio's refs count. That flag is now
bit 0 of the count (LRU_REFS_FLAGS).

Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
also clears PG_young.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/damon/paddr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index b9d83e64a588..4104b8eb76f6 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -290,8 +290,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		else
 			*sz_filter_passed += folio_size(folio) / addr_unit;
 
-		folio_clear_referenced(folio);
-		folio_test_clear_young(folio);
+		/* The region is cold, better drop the hotness info. */
+		folio_clear_lru_refs(folio);
 		if (!folio_isolate_lru(folio))
 			goto put_folio;
 		if (folio_test_unevictable(folio))

-- 
2.56.1



