Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 735E6606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 13:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t92+jeHL
Received: by kanga.kvack.org (Postfix)
	id 1A46F6B05B7; Wed, 16 Dec 2026 08:34:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 12E416B05B8; Wed, 16 Dec 2026 08:34:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F10CD6B05B9; Wed, 16 Dec 2026 08:34:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BD9D26B05B7
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:34:50 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 019F21C230D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:34:45 +0000 (UTC)
X-FDA: 85549941372.11.66A59A8
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	by imf14.hostedemail.com (Postfix) with ESMTP id 1963C100018
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:34:43 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=t92+jeHL;
	spf=pass (imf14.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.219.52 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797428084;
	b=pe3LzBu+2U9FBj64/K0FJIGg30vqsuq5CwIIZRpFfMmQp6MoGjgXGqfYkQot7fnZyafsob
	/hXjXdAoEQBiXNoEw3T34lDgz/7gWK4ukHR1YKtlm7AJAbnwYwIhQCfMgHVUNgBHzYJ6Rt
	z46kehLrZALI9vOnY88ep62CgaoDzsA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797428084;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vKOQLTBFzv4wpiTUUUxOlx9Wgu0fg5f2t/mwZHWFqtk=;
	b=2miHFvBKTEuTuDfXOeA4vPGrBwQ4oMp134GOxoeOUmZs0CHkZySaP6gFrSVmxxNeCRoUpb
	xGJyld8wY0Tdxm7JSriGxShgNFVo+JUY+tAZVuo11zYUxF+YGSa012TTw1quWLwdttw9Oz
	cA8to9NOx+qs5GBgd0anDCT/wScOvVQ=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=t92+jeHL;
	spf=pass (imf14.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.219.52 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-923e49b8d97so13360736d6.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797428083; x=1798032883; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vKOQLTBFzv4wpiTUUUxOlx9Wgu0fg5f2t/mwZHWFqtk=;
        b=t92+jeHLrFgAU+im3qL2BnfWHIqeqGUJSkPbOwm9RDIRjzrb5+PnNQZxrCslpBpust
         6KKNU6CkU9BJrl24DWcYVqQ9zR/ZcxXecBwH5R9ZSeplUdsIgiazztpPG1aLIy2M3IPt
         UkrlB3vmEFv00uggDusNVUdcvQbzJ7AgTJz3ct3TF5lbXf3EAw+59tRjv78luGjsVUyD
         8x2AYzxq7d/IaBcXHWOiiKaFdGS26vnmbb/5ajFU8g1p9ILAqrhMTWIt4uwoR2aQZ52D
         1KE/g32om5Bw+ZTVO4AoPhC2rsyRnl26NINDlewzP4Y+Xqz12hQafftfU67pG4cgqM8F
         CLMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428083; x=1798032883;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vKOQLTBFzv4wpiTUUUxOlx9Wgu0fg5f2t/mwZHWFqtk=;
        b=KeaoL96bM1ykMKMFfGpcvxqaFKXcHpz3r2DYb/MfKXYq5Ubnt6p9vaYUHo7T+Dhyld
         qLHkQc6X1BjKgYs5LpD52SRTfEmik3zVBNkE0GbjNC3AvqmVRemnziDIjuekOVcIFG8Q
         VhEhigi6GWu+i9LeYBc7qQrRaYZO8srAfGDLx2PJzOVATVJVgw7qHntbyc8xHw7Y6ptG
         onPqbj74tB3pawHBB53ALUkmAhC9DhRod4rGhrlDXA0HWj/RlBMTIh81ntv/GBEaYZSF
         g9gO2Qg+2EBdoEpvhoiT1x8+HgdtPnSMEcH70g4yTikxZJn/9TbXMUYj+7dTxZf4qiK8
         J6eA==
X-Forwarded-Encrypted: i=1; AL+hErHvX7MXLY4lvlFHE4LlYdSVSRnkoMwSYdgOQlLsDD6MIkBPPctXVMhE0rTA7VVujIcs4c7xIYuy3Q==@kvack.org
X-Gm-Message-State: AB4q+uHipCSJNDBTaQkFuIjXaoCIcyQasZIXhzH6a9PP+xFf39I3rqYQ
	6zJLg8LM4LUIgtd1h6hjdZBGMuANJsRvfH+TBiQOBKSdlT5R0EHjDXLY
X-Gm-Gg: AZFdTZcMR3WJ5KFf84B8rbQCCTn6SN9W1GJaJQAV58AvVNKWdwDCNZjMTFlXTxtPSAB
	OVTOKKnoEvnblPcARqonXyao9BjuKC5OZmv7iTAuV6HIR0DWPB4/q943dUkCyW90Grk9l+BdK4O
	smiULuejlxLOj74hXBIrmxTEwm4jrMuEx9YakjXJIbIStZF0UMiXqTw7HXmOcgD3D6ss5mQSSAP
	Ortj+8qnANLNkLlRjv2vWy6IAkgipiwRBwn/IEeyUZAm7auDzqbyBiRzl8lH3xQWEkr2Kbi1tDj
	U/fdXLJiKTFC7kJoi6UJz7Bz/3jqbC4PilvLIhsxY5CoZD8nj3r0vNzmhYgqugwolPCvPgnmMJi
	jS4dCbP1NuL3ewuKFZckwGVd8JHaSaE/w+RULg/FYRDxEnLIm+AX6JdBLUtO5REiXcCv9tE/YvJ
	BVHl+dGq5xht17SoL3yEVJ/ooLO4P2ydYku3uAwqNP1N0oXe2rKw2LDSzOGVUR1fL28nZ07ifKV
	LiYL+eYyik0waiM+AgsSucCUmyPfe7QkIujUqxRq0zMBFlV4v/dvAIjfFSJTR1tu8agjHPY0Q+t
	2un6JgedA+U7wlVHFSm5et+C+R/PIXooYgKLoeCSG4H+17GC0JZOE1urtmYF+DzZPeRKsN3anWh
	yj/HW0KQSiqWiBjObykbdQyIwoA==
X-Received: by 2002:a05:6214:2e45:b0:91b:9496:6a11 with SMTP id 6a1803df08f44-924358d629bmr48616826d6.29.1797428083239;
        Wed, 16 Dec 2026 05:34:43 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:a::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581c88bsm18693606d6.26.2026.12.16.05.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:34:43 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v2 2/2] mm/swap: don't retry swap table allocation from reclaim context
Date: Wed, 16 Dec 2026 05:34:39 -0800
Message-ID: <20261216133440.3663947-3-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261216133440.3663947-1-joshua.hahnjy@gmail.com>
References: <20261216133440.3663947-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: s4rjas6kw58c1jc8kxr1t4qbme8eor45
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1963C100018
X-Rspamd-Server: rspam01
X-HE-Tag: 1797428083-608186
X-HE-Meta: U2FsdGVkX18tzwObqTpek4FncmqEEcnfNrD6g6983T9j0tMjoMEDPgsHiX1MyEFi2U4DcZAFaPogPSxaYdv0eC73WLmukQ9S6pPtRIrbRB3fNwHS4NsbUN3zXpzdLZgsw5x7yUoNnSJxGMPSGfJdPy83XxqKR33W66JFZIZVmcm9wUL0FyGxU3vS4tLbqAXBhGrjXXG81Nw0eR+rnOkIUkX3votHYCcYR3OzbWPBeMDg/U+3NyANFRjENIXZXmB0y+qnZ0CTy8fS8ioAfe8QK7BsLk2IcVuZTiEVxmpIQ1ikDC9vX7IHkFBYBHZWkzQTdkky8T/yvtOo0KMMVEvJIlYWGecjU1Z6vkWhnbL4YUc4JB/+pX35Gh6ne57sHWfmkfodUWgsdXkqRmOxD/4K/GVzCbBycGyJnFKTftaiSq7U0/fkg8n07rn2Sxsi3XjP7ow2KkNMj+pEQtSHrdClJUjlFJyrB+y/+bZ9nMWnzNL0BVq4h6clnrvhhRI9KdxaQYIZRDiw5NoBskgwawv2hs7KnBNy3vFhfgyDzcdIoizZ6Jwzr6/wliVrZXFX2ncP3b4hoqGatVT5DITSDxV8F0QornnpAgTnA9rU4/Iu/dJpX7Reh1kxUFT4yyAIgXDSbe5ruPNqOhHLvYTdH1w25jgRk5oCiFyOD7tdp4RsCaWT6WXo6ChhV726G3QdjDO47sXPPH5RP4Wqe//COYsCgjD4CdT9faKa3+9zlrQa+1S9vybqDS0qQ8OgIIKsW3ienx4VUSziQbH3AHsoU4GU0xQ+fz4oIGNgj9hITfAtxorCzAi7v9oFVlX/VPrWl0DodEENGksCs5shB90t6s2uvgVOuh1X/lZxaLa6DAlz5k4ehcxZgmcxSxarrBtdLzOmxQTF8DfP/SwCCfppMzOrWIsEunnR5UPELVQ9NQYa+thSuQ6w0bw5qn53jzQiHbjNVRBt6H/A+8g1i6wUoiW
 AEQbbI+4
 I4+34McVWRL4QU4C2cARKKWGLj0DEA1DwWXGOyuUDlrksqGKfss8EcNp8qrNz0JnPkKjcY0pr2AXq9U8UMSoYthEcxG27xVULmHNPCkAcVvNxR0l+PAbOmkR/VbQPVMQ/if8MAEwMW8FyISIWPfF7bMrduI71MWJxvXrsIZXOUrCbnLVGnpJILp8cybLsdgelYAON0VG99s0sUbPvZOGhkqNVcrinfqwmRGXueMSz99LRwyqf4JQJ5Y6RYr0FHMSj2strZjKuBuyHPtJq5lfarHedb/19DtJup3qqGJuxXbheiJx4QTAG1N0BVVpDaC+Zfn9GsxOhBlwtgw1tgZwf3IaUCgUSvmhEYkK2fbxyt3kMTrbFoVzSDglst818dj5rrEREnb+DVndT8/MYbd9MfL8FEBJCBMY0uafGzHdQsidBN8ge3S2ZR2F9hfHCXGlXrXk/uhDUrqUFnZKDmonCoEY2B6rcAgQCY37BvBQLeEzdVsdmhA9dR5anL2/Cj+tUNe9Mz7MMdD/JlW8G2Te/NO5j6Ziyr092uhySZSd5XeQd3K6+zy8UpyTCWlM5YN3FEXa1qf/SCO4EK/nRnEChOAaGH2CjCUb+i58KiHFqaGkg08s//65QyKAC166gGRNcfdrYeNEyEOG06E6sOadNXxtC/ops63tY2gXD1yHDUksAfx59MBXocFUzlgaLbq0A/2a46nX3g/tk//u7ETLgySv/4f31Qyd9Df7d
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When swap_cluster_populate() can't allocate a swap table atomically, it
drops the cluster locks and retries with GFP_KERNEL. Every caller of
shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
the retry is unlikely to do better than the atomic attempt:
- Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
  min / 2 watermark and no access to the PF_MEMALLOC reserves.
- __alloc_pages_slowpath() gives up before direct reclaim and compaction
  when PF_MEMALLOC is set, to avoid reclaim recursion.

The retry also doesn't pass __GFP_NOWARN, so failures trigger page
allocation warnings. Even with warn_alloc()'s limit of one warning every
10 seconds, these show up O(100k) times per day across the Meta fleet.

Skip the retry under PF_MEMALLOC and put the cluster back on the
free list, as the existing failure path does. Callers outside of reclaim
are left unchanged and keep the fallback.

In the worst case, shrink_folio_list() activates the folio instead of
reclaiming it, the same as when the retry fails today.

Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap table")
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/swapfile.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 778483e133bf2..982fd75a6adeb 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -570,7 +570,7 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
 
 /*
  * Allocate swap table for one cluster. Attempt an atomic allocation first,
- * then fallback to sleeping allocation.
+ * then fallback to sleeping allocation outside of reclaim.
  */
 static struct swap_cluster_info *
 swap_cluster_populate(struct swap_info_struct *si,
@@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
 					      __GFP_NOWARN, true))
 		return ci;
 
+	/*
+	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
+	 * watermark as the atomic attempt, so it is unlikely to do better.
+	 */
+	if (current->flags & PF_MEMALLOC) {
+		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
+		spin_unlock(&ci->lock);
+		return NULL;
+	}
+
 	/*
 	 * Try a sleep allocation. Each isolated free cluster may cause
 	 * a sleep allocation, but there is a limited number of them, so
-- 
2.53.1-Meta


