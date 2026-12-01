Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64AA8606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvkDPZUY
Received: by kanga.kvack.org (Postfix)
	id 1D9CA6B0609; Tue,  1 Dec 2026 15:19:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 18B1E6B0651; Tue,  1 Dec 2026 15:19:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 052F66B0671; Tue,  1 Dec 2026 15:19:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CEEA86B0609
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:19:50 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5252712104E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:50 +0000 (UTC)
X-FDA: 85496530140.26.CDC4A23
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 2F5EFC0011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:48 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nvkDPZUY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796156388;
	b=Tl7zTLKnb5Oeuo0wnIU861YuLPjOFzUnJFTOBdEnZEChNyxkh1XneDp3Wb1GaL3LIyXl4M
	qj6QImbfnO5yTi/LZ7N3X8ybU/EC84G4JLAFucE7JNdJCXKZ0XQ8D+oghcaxDIshlyExv5
	YNNhvbSInOKEwMtl8NWkGXoQ64K+aeY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156388;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8QMm67cj3sP5JDq6M6x8zQ2a1XbA3Fi0yuEQ1niugII=;
	b=8XWgvKs5GKuC/tZo8FTq+PkyNX+euQovUbE95Mv8j/QlHFQ2GkhgBiNZXD1T9cPmA4njWZ
	XZVoZt+ZM0IV8QXGPKepJmlS63osJkE+JIb8S/ofbpdr7binW612ikLp4HUYISQQcJeuE+
	MzTkq9RKpk35XLDXSGOqSvLYpmB1pQM=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nvkDPZUY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C8A9D61299;
	Tue,  1 Dec 2026 20:19:47 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156387;
	b=e8NJ9N9lc9332hdvEL9rSFdvsXwA8nkdGyQNQDMpCNx2QfYIjACGBkFbgPgxOFv2kVqq
	 Z3P7is799kRHuJRFM7N/cuqFNCeaW5ngHLxs+kZLQDIc+bnbux0meC+EQs/V2QdPJ1c0T
	 BgiiWrF1mvVhCee7eozyCu6R6WxfZ64rRparztH+gZiXcdK66bFLnjlUdJEnDwq8ux9ir
	 AcXsWIWgUEykN2Wge5x7CBeXxzsTaiwUlZxbk7jNhyr3Mm6AVITZ2Yk6X12y85nti+2Vz
	 Az4vFtCgJxvf6ih1a8doR/4sETNQDgp8Aji0TBuCdakIUA2JRBvy7DGyHPVe7e7POtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156387;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8QMm67cj3sP5JDq6M6x8zQ2a1XbA3Fi0yuEQ1niugII=;
	b=IRFWsMg+to2c3WHriPjcdOJCHp1PjdLpH/hVjTFl8bqMlAmw30tOM2BKqsfBa5XYLFx7
	 jhXDW9FDn+qYuTRc1Z08XNHp+nVGbePIbVU8nnJT0agSfaHSnTuJ1YSvNtYhFqcp+j+gx
	 490RM5leLXpVM47qUAcMH30VcpXPF+HoWYueq2RQd8hutWIc+/k7SoypZQ4DjUXnNatIp
	 /dDiVLmwEDMtZrGUudxW7VLBuqMNlH2+/SV2qhoA10UTOgpwbhjn42xFElO8PLnJJQTkg
	 SSseyoRhQaP2W5vMik+CLJVSJS5neIQIlDPW3hgzTpET/SZhYb1vSkfj62q0CvwR7DA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 404A31F00933;
	Tue,  1 Dec 2026 20:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156387;
	bh=8QMm67cj3sP5JDq6M6x8zQ2a1XbA3Fi0yuEQ1niugII=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nvkDPZUYOSYFInlq+kqCut+bDKp3LH1p2bUDGG1HNL3i86hABKH8QbXNLo+z+ScI+
	 2eD7tsmxXjyZjDMMxUQxzQPPpoIwbpLs8O1gfYAHSZBIkC1zS9Bc/pixums5TTuEMj
	 LkXxl0v9k0nqSz2LG+NxDxMh83KcimUNz3/UWfJq+XgKZK/BrPGGLtiLBew9fJT1XM
	 R2OeJ/uTs1IXN5dSGbmA+R6wtoCeptXdRh+ii64QYhOMYdD7SJ5pnrWPIHWSxTDiGl
	 4jbxThNP4Uf9RrgC62PL0AEdYMS6q6TOejwOvdMCHUbwgVRo0uvnL3z0W9fF3zmrIU
	 OhZq/qr9qr31w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 476B94F0C7;
	Tue,  1 Dec 2026 20:19:22 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:53 +0800
Subject: [PATCH v7 13/19] mm/khugepaged: convert to LRU refs based
 operations for MGLRU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mglru-fg-v7-13-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
In-Reply-To: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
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
 Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=1412;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=gU/D6GGKgw0HJudinBxMjKx8b2iv1hFOPQdV7odkssE=;
 b=D8GPC/hEIsdb1GX9+1OtQs0W217wjVdLQBOWDd3Xh/Oxxktrinu04l/Y2iCO3RjUSyWY3nXIc
 mEBdM/7KMpKD06qPJ34TTMozKgUh5/xxm1j+I94WZ8kOwyBx3Rd5aKM
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 2F5EFC0011
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: i3ak14s4xtonin4yi6r8ihpq84dpfkmu
X-HE-Tag: 1796156388-703666
X-HE-Meta: U2FsdGVkX18k7i6jQ7vInD3mVnGu+w40EsbTLnYM1RSCOSNyHkyReERaXLSpvae86LT4wJjg0aiRkUqObNVp/aDip6/AldCyahP3To9qpbuVdS5QN35tX9vt4YeQ+4u2aM+TRi0U5RIk8GYEqlA/Hah9s2N+k3Orw+VUQjPd+dx9FczOJFa1TRCuyHMQoN2QJBae4uj+13gTkQGLXhg+FxUqxu3kqiyAQdMlj3mc+yc9UyO/0y4673diUoCc3mdbrP0jBKbPzCaDL15mBM8zl4QyMOFP3v2h7NYtirrWUPk6l7nK9CnWCo7kANPENXGNL+Hjgq5h7QbS74x58DfhvgI/LRC/GFv2OrFlZ389m2O8jGTwP8VVu/z2HjBymZOoBusiJwSaVQm9z2GxLMQkkqCczbxkGlhza2gLh8fJAa3Sir5+T8VVZdLrl8ucjHqhyqCSYZc++pe1rGYBORhwU2kbk1R4YbqM8SNov6cGG6LWOpYd1dujIy6aacA1fsY4ExYujSrxwztNQsVGFWf0QPiaZnP0K/MyJkJuJNjBTeZAtQqMOkt0Q4iFGIDj1QToazvFOmZV9CgvgVcl26AqS3VNIaVe+UGICJVAjuaghi5Q3iClvZzdTqVSFBSCPYMie7U4GpGRBQc4oz3UHwTjq2xcnEC8s9F2/Zm9kxsPVIdS+WovNr67jCsgdRq+SbPIA7uBjp0gg3sVQ2nYvxGBKcAPVu153t1+FfIA2w5OoLtQAK6mlZrfLyE2JtIAw63NkrbCgc8Z+rn6UlwTMWWmd+ehTveeikAy3+ALif93Yz+3U6D34XO57H+y8XVEIj115HGayc5DYVoL/A+eRm1stbbhNxl9tpJNK/Rqt8UBrjmgtuTqYRnhbGISQh3ZTrFRinFRDRO/fshLTDX9QSc2DCzp0Xta6hE9Ukx/Nk1nLq2dsKAf9JAqvTpXsHPUo3XzAW2xMt9MIXdS5ITbZ8D
 teM0ev2h
 nwmjjvzwJgqklIodWsV8xq8+ARYn0Z1QkVLkCAM2AZwyzeXRIAxvl1d7daT2Y9mbyynht0WILJpEFZ4qVMP2vy92puxsOn8Lq+3WPCh4TvEm6oNk9c7KBLHTKtwWM5+lexEV1/jvct91Jz691NrPIswoX3EdcklSEhDZ0L5B9DpRiTJPvpKqbTOaniVPCIFvt/1wchagOWavXcq9I618/jKiXjGkZZ0fUbJbBhEjGfgsVd26AQKo4k3iB4f019jnbcGI712xO7NGrYRewxOjLZLbJOs+QXZ9qI/MQKEx6PMBTru3iOR1M1hsxk95cu06ogHjCdn654TcHpEFloddKHyUeE1wKMkCdzD2iGBRnLYBPYvvmTZSHYPtfi/iUv9uQgehuN6PQZ4kHVA6UCXMHgOJarblCBbOdsSocWFvvPFAEoF5fTM8GY2Cy5YMcoQXcF4z/P8pF4LskPLDvCPNaqtB/DN2u+c9Xot7Yzym5/d2Np3BrU2vQBg53ldtztmWRYYf0cteC90E/QwnqXOnicZH5DoFuyN0R71/LhohsgO3kurno7qZP4myB2SBQ3QTZyLX+IwrG5KCNK28CxqWfdm6sShoLOd+EVcYAZtwSQTeOnosvqGhbVT27mCkDMIKAfs+N68m0eehKyyFalNCA0TJcb9goCkZ30Q2/SwIz+SxsQ9nbcF16A+dQxioxAZ3GziGtFiHf39n04aYp8AZKUUQul3x8vzI9XEtOyZg9SB4cSb0Bd1u/3Z147SzzLKibaO/0rKQ8sZYfWTqdyJ1WKocdXdL1yw60OYw/GmXhJGQKXtPfNlDA1Kq8PLNw2Ak0Q/6Vt0r+BmMhaucBdhw7ygyQ7vrCpqs+Fgkc8r5/khamuwIO7I99mVq46w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

For MGLRU, PG_referenced is only the lowest bit of the folio LRU refs
count, so folios with nonzero even refs no longer have the bit set.
folio_pte_referenced() testing the raw bit misses hot folios at
refs 2, 4 or 6, under-counting the referenced folios of a candidate range
and aborting otherwise good collapses with SCAN_LACK_REFERENCED_PAGE.

Test the refs count directly when MGLRU is enabled, mirroring the
smaps conversion with folio_test_lru_refs(), which also covers PG_young.
The classical LRU keeps the plain bit test.

Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/khugepaged.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index c27c967d3b66..9fdbf2f148e2 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -579,7 +579,7 @@ static bool folio_pte_referenced(struct folio *folio,
 		struct vm_area_struct *vma, unsigned long addr, pte_t pteval)
 {
 	/* The folio was referenced previously ... */
-	if (folio_test_young(folio) || folio_test_referenced(folio))
+	if (folio_test_lru_refs(folio))
 		return true;
 	/* ... or the PTE mapping was recently used */
 	return pte_young(pteval) || mmu_notifier_test_young(vma->vm_mm, addr);

-- 
2.56.1



