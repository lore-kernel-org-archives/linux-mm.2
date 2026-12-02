Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B246606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 11:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqyUumdB
Received: by kanga.kvack.org (Postfix)
	id 2E2F66B0602; Wed,  2 Dec 2026 06:39:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2BA6A6B062A; Wed,  2 Dec 2026 06:39:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F7186B062D; Wed,  2 Dec 2026 06:39:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A9E586B0602
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:39:17 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4B2ED1C1347
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:39:17 +0000 (UTC)
X-FDA: 85498847154.04.D987BF8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id B4C2C40002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:39:15 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jqyUumdB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796211555;
	b=tspOz6AbA8VUuZ1P3m31mVP/tWo0VEV4qMCGlwb1F5Uv3LTAmaQuS7dN1MivYIWv+DEraO
	At0OKP+z9PZAlUVg07I6ALfUjTuVooZF+0SG/A9wRTYn2B0OVF+qufbK7mUA7aXO1UW9wX
	sE3y/gNzdy0aROR3peCWYZtoztk7+Kk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796211555;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Q3GOrn1MJD61AXLVMREkti8baOvybMdAxjEIB6YrWGo=;
	b=gQPwwq2Mbgl++tAiT8GLyDB+mPvQrmGytnaigBtvdgpcr+wwnH46Dh5RQrFy10ZyxPa4Cx
	MmlPslnKpdDE3v/P4XQnpE3P2285A3GoBZaRTFJ/kqAOJn4965x+ZNBsiCznAMarEhEzwQ
	YlTnwzQGdsLqDXz8FIOOxeX8o3M9y9w=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jqyUumdB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 42DBF60E89;
	Wed,  2 Dec 2026 11:39:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB05B1F000C1;
	Wed,  2 Dec 2026 11:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211555;
	bh=Q3GOrn1MJD61AXLVMREkti8baOvybMdAxjEIB6YrWGo=;
	h=From:To:Cc:Subject:Date;
	b=jqyUumdBsrIUvCcyDOQfGV6Xzlkgml0Otk5Wy+GXh6MVg8RfWcXrlQfwvADEqyQGw
	 VdF2NrrVY2Re+7xMyvHQp6YbIzkc0ZyrELFcMz4Olrvtq7TEUo7PtOx6sQqk+eiBnn
	 cSnFjrrhHS+kOoGc8uOixlRsmtOx875NY0+bJzi9VspS2p7f+lFvphvk5RzyJVaqHY
	 jTNUWq//xhAChZB0lTaPUadYJ0uF298InK3Ie35zNzDrc6/Jzxoypiyse5rRo7qJwq
	 D5dqkuCyRjL+3c4Ub9DPcVLFLEh01vVohQdtb5KXYFgNVfGMYzqio03ptAjHMIUzxe
	 IzT+SbfU5pMcQ==
From: Mike Rapoport <rppt@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] mm/cma: fix handling of free ranges that cross 4G for multi-range areas
Date: Wed,  2 Dec 2026 13:39:09 +0200
Message-ID: <20261202113910.1412130-1-rppt@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: B4C2C40002
X-Stat-Signature: ooaz8715i9rfru1qtqekfh6p3tbp5qfc
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796211555-815455
X-HE-Meta: U2FsdGVkX18Hs7HoBg/Qe+htdEmyWS57t5xnzbFivBZ4jgfS6e3Kpat+8mSioK8I+HZlF/LqCIRLdf8juLhiQIDj6pyPwaI0IKBvOiIah5nsZFWH6abAcSSDY+eO/M5A5J3G3wGiMKk7o8X12c2zOvymFbzz93jkTompcsbAbh6Vxm8qt9dqj1ggMAQyXmE/nM4gB6FN7byShQtuaTEzRDd6gTd6RqGCmdGsx8CiEujfIF1B6u0CtBwPkWTVpzcj8TzDXk12N4Bx+jPiG9A82QkPNLvVaoaVb6LR98KKNPGLyGOfyp9xUgG0T7soGrQymSfWLC3HcFTe/2qGfAORZPn/xxiZJK0I/y+HN0a0Zt9KCHpzu8RZM7AJf5PXeDnRnc3rota4TdWPD7e7Mm1dpb9llxtZDINFDLVCgifMBSBBA481yYI//xpoAvcv0zwra6WZz1Nwns9scWidL5usgjd1I0F8JJ3ga0b2G7Lm/ggFVNvWkHF1oMMv2xVlgaX3aZ6CpkDDut6RRh6UqjfR7zRVoTL6d/VdKMteynDqP1R49IAL9wnIK5+doxVp3aLe/yy1UEW/DFdJH241Ycn3NoGeUmboXmrMuGm1tjsARqyoE4Ner45AcBinSx/9WXvTCAvNnkdU9ZD63J37BsV/Dn9BWzFOHjJtojImusQSJxGUji6Yl7hpBCHa7Tt33oq8OsFlue/brbpZk5KQ/QCOFouBxPidIIISe7Tn0vKnn6wBsTLg8+tFis4X33E/Ddtdl9mpN8ohfxRhALDXWbtPeO8/z6Jqxh4FvxlpB5HonBQO2Zfg27bTHB4Mfmv9YafY32GN0b1NZ0YoPoDSKIc9sHBBSx78kZKCH5g5MO34TUP2ex7AZ3iqLImhF5EtPfhY0atX98q7R+Nrzg5R8gfbAeFO/mVuSMIPl8jXn92HF5ZSMCN76PJtr7lnaW2e/gctrkiyO+zclvhHYkce04T
 X/oXBceZ
 6E+9SwOL7pLJWZAkujz8ZZR7gV3U5dmaIqO0CHdlFaSGeiVNc7r9lE6EiEQPgkY9N58Y33srQDCcxrIxLtq23a290vJeyyNB0pOOKlMrpDeTl4LLgk2zZ8sSgofSOx3J57Xl9nOmvaDPAdhCKzH1lYyYOpJaNtXDC1X64GcQULeFp3kP2OpqvJ8XBEHDuH1fr/IsoyVh7BYYWPPFIjLXzD+ce6Q6HAUIkTDxhHUsbCJi6JqefQta9rah153UQe9pRFfHB013dJZJzbZ7m+M4RPjrEl3gyDBQ3fz2V4/lWoHX8YeRjuHzG2vTbg1f53WP5i+FfMr1TrJneYNSEZ0tOxf7iybPfngu/NVxALHqknqjhFoxF+f/r9rwTOYqZps1CaiOhlL/ADOOpCkkKbKa08XM8XM1jiQDyH0A/DjjK2CM6d/Z0I8M8ZAm3LrlQiwA6xBPEum1+Sv7w95KtUFy/WoyHCSQnjL9coITI/ZMLQ32OByFiJuOhLj1qCPz5uqpzSmRtSqxxrDyCgUk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>

Multi-range CMA areas are placed only above 4G. cma_find_free_range()
enforces this by skipping free ranges that start below 4G, including the
ranges that cross 4G.

On systems where RAM is contiguous across 4G, like QEMU arm64 virt
machines with more than 3G of RAM, the largest free range of a node may
cross 4G. When hugetlb_cma falls back to a multi-range area, it cannot
use any part of that range and the reservation fails if the remaining
ranges are too small.

Use the part of such ranges above 4G instead of skipping them.

Comparing a phys_addr_t with SZ_4G causes warnings on 32-bit builds, so
make cma_find_free_range() a stub that returns 0.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-59c2cbb5-4dcf-49a5-90c2-72f5b734d510
Fixes: c009da4258f9 ("mm, cma: support multiple contiguous ranges, if requested")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---

This can be folded into commit 64910601efce ("mm/cma: simplify
cma_declare_contiguous_multi()") in the current mm-unstable.

 mm/cma.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index 0c97aadcfea40..de35cfc023404 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -504,6 +504,7 @@ static int __init __cma_declare_contiguous_nid(phys_addr_t *basep,
  * Find the largest free range above 4G that can hold a part of a multi-range
  * CMA area.
  */
+#ifdef CONFIG_PHYS_ADDR_T_64BIT
 static phys_addr_t __init cma_find_free_range(phys_addr_t align,
 		phys_addr_t size_align, int nid, phys_addr_t *basep)
 {
@@ -511,13 +512,9 @@ static phys_addr_t __init cma_find_free_range(phys_addr_t align,
 	phys_addr_t max = 0;
 	u64 i;
 
-	/* no point searching if the system can't address above 4G */
-	if (!IS_ENABLED(CONFIG_PHYS_ADDR_T_64BIT))
-		return 0;
-
 	for_each_free_mem_range(i, nid, MEMBLOCK_NONE, &start, &end, NULL) {
-		if (!upper_32_bits(start))
-			continue;
+		if (start < SZ_4G)
+			start = SZ_4G;
 
 		start = ALIGN(start, align);
 		if (start >= end)
@@ -532,6 +529,14 @@ static phys_addr_t __init cma_find_free_range(phys_addr_t align,
 
 	return max;
 }
+#else
+/* no point searching if the system can't address above 4G */
+static inline phys_addr_t __init cma_find_free_range(phys_addr_t align,
+		phys_addr_t size_align, int nid, phys_addr_t *basep)
+{
+	return 0;
+}
+#endif /* CONFIG_PHYS_ADDR_T_64BIT */
 
 static int __init cma_range_cmp(const void *a, const void *b)
 {

base-commit: e685fdf67323bade713c5f81015eda5094b3261b
-- 
2.53.0


