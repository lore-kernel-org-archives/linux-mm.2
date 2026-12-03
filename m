Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF902606A68A
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GN8CTe0w
Received: by kanga.kvack.org (Postfix)
	id 6D7A56B05B4; Thu,  3 Dec 2026 17:00:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 688276B05B5; Thu,  3 Dec 2026 17:00:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 54FD46B05B6; Thu,  3 Dec 2026 17:00:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E4D8F6B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:00:19 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5449B8017E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:00:18 +0000 (UTC)
X-FDA: 85504040916.15.B39E312
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	by imf07.hostedemail.com (Postfix) with ESMTP id 7FC0340018
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:00:16 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GN8CTe0w;
	spf=pass (imf07.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.171 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796335216;
	b=qC/SSePKl/FpXvskOQtD94+QpNWlsdErkRYOV00pam6eyQ214dNFAb5hRHxEdFoWC6areF
	0RVobRK6WOtbU/tS3FR7vtxC3BQCesIwU83FJvtPcMIXpdI9Na+bsxBGHMtNRiCJ173Dxs
	54vRDCbfErt3lcpvSwSl2Hhw9eHwKGg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796335216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ThsQRIMfyIdHvaog63ByKDjLPJ3PzJvnlt5rPdm40sQ=;
	b=NjLps1d6Vo+LZTBNp9sO3stl2vtSt/uUk6v0+e19jmV0VTuKei6JhXRkxgZ/iliHY+FXRu
	/bkiwiJHsx66MnDrdBAbhJJOr5NhVbYYFCZkRnWItjDy9EvbFVI4kpUWxBN7ixTSCMKnHU
	2PGxcdhxzoghJLFyPwX6WSV2HV/sXXs=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GN8CTe0w;
	spf=pass (imf07.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.171 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4c685c751so2495007b3.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 14:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335215; x=1796940015; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ThsQRIMfyIdHvaog63ByKDjLPJ3PzJvnlt5rPdm40sQ=;
        b=GN8CTe0wcW1e0m+ZUbif+g+Kgc/B3JQQ9qPt49UaXbeyqQQelKrNTpImAMsF5ySRhk
         MNHJSKDpX1KPaZE6r3TjVMmvV3HMwc45NanC0uzaRM87W50NfrOzXAWeIsFvZ04LbpN8
         gl6CU/KjNFys73bXQx9zAZUK2rXHVxEjkmKKiosVKb3L4b2Oxn7RoCfgTccmVojp3KlN
         xdH/H+/wt00+kkNTHifpqd3cceSdsQrpU+h/U26R4K2pXIusLNkmtudZJLtQOmkX2AC7
         P2fEdDR6Qkt9DMQwG8McmOKvzhDw3hE/9Tys0xWmy9I+6LpOvc7fa4+ris6dehmag+fL
         2zzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335215; x=1796940015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ThsQRIMfyIdHvaog63ByKDjLPJ3PzJvnlt5rPdm40sQ=;
        b=CV++FeOnj13pSTYS9UsUrzFaLvoOQc4HumPOTYoymnm8sjRbpvP5wDvWGdlbt25K+h
         MKgivv2Jk3m3HgPK7+QbNPrIHSr9wkUPAUFNrxCDT3iitIqbpnzXOb622nfrfOhK+P4h
         7jgXFyXORVF5Kf8WkXqM6Yt56mS3KlsBN0CjZXAs2iETzBBsK4U3M9J6o0FhwQJaVkND
         GMmadexSlhMmpqoIpI61kbcszTle4sku81oueN/cx95/teu018GbyG0hEYfznPFBW/yt
         jYjyxG9L6gx2fw2FfzIwZ8vThjgS+KMXukD3Fr4X0Kx4BxUQv8x2I2cYcb/AWE/HYP93
         LU8g==
X-Gm-Message-State: APuU4Z+RMHJXvnAMOSPAswHVe176Yi3Bs/UbhYiJFmx/4pAARTVCHloQ
	7/aGRrx3q2PxEexvKN9vcQQYRUaO6OxjIWFePRZkmPrQTVTyHEncHYztfTkOBNAv
X-Gm-Gg: AZFdTZejS9f6WfyKuYGpNhHfA/ZUVzNo0Aau/cfb+y0xqtPqkw+45kTs6T2nYg+44Fo
	YNKdi96lzbAj7U25VmgAd7zSEKM8TO+preI2w1ko7Da0MvbOf2XG+lmNRK++1xEmOe1AOmE+6X3
	4osl47k4d3GLTJnlmov/ob4SnqyqwtSEa7VyFwI3pxJVfq5qFD+yM8yR/CUgEnyLg5s4nqqz9GN
	VTEN+mZ7qH+6Mknwb+Rst1MgggQiTgFGlYq+lK3ILqPAHKOua1u0FKPDZYXXxLzOrIzllD1P4Fa
	q8tzNqulYlBx2JCv9juQPBbKQNQqIblSZ+FJfRbMSAYIGCD5Ne4TbOvf5FIE7o5FO9f+ZWtu/QF
	prp9XaKo+LyHqXRp6x2/A5kGh76mfORUEqhGiMWj3H/UsmdOUaD2+dJfqN3M1eOtCd7h5vqhV+C
	nUKe3onkDpHl0/8n3VvFWkU2PDcDBqtRKFPk3d7pmTwv0lNWA/GSYKDI7iFEddm/PfK4YC4sXgk
	BtogOSR3UzIKyUpNxwFmRWlGWSVq6LDlju62fsstm2Rr9pbcQC96IHY0REd2mXydz9nqX6odbI2
	TzXW531IGlaSVE9DV84RMvf1WEjlsSdJi0qF3F7m4Yxec5lspwM49kk8wPzgJ8LP0F7ToKcqUAh
	9Ma6kSTjTRVizZmNlefsH8kEMtbdVnt8rTZmr
X-Received: by 2002:a05:690c:6284:b0:8b4:cd96:e2d7 with SMTP id 00721157ae682-8b66065bc13mr1120047b3.41.1796335215458;
        Thu, 03 Dec 2026 14:00:15 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:b::])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1ba08sm194709d50.14.2026.12.03.14.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:14 -0800 (PST)
From: Nhat Pham <nphamcs@gmail.com>
To: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Hugh Dickins <hughd@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Arnd Bergmann <arnd@arndb.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Marco Elver <elver@google.com>,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Jeff Layton <jlayton@kernel.org>,
	linux-doc@vger.kernel.org,
	cgroups@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Subject: [PATCH v7 02/20] mm, swap: prepare the swap IO path for vswap
Date: Thu,  3 Dec 2026 13:59:52 -0800
Message-ID: <20261203220010.1302207-3-nphamcs@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 7FC0340018
X-Rspam-User:
X-Stat-Signature: ne9y93dy11ojx5e85hoe9tmsxis8cgwe
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796335216-616190
X-HE-Meta: U2FsdGVkX187gZb8LhULq276tFZKMne5QsMrTMHHM0fAYo8hiqlpSpnv/XVS/mKaVqJqGrIfhblOz45kDql1724p2EdmpcnCIXDisQKSGQcHdzVmISKNnJncBYPnAcMhfaw5PPdyG5UAS/+DRFkgxnhkrGdKQvL1w+Z4JtzGaB2z27Sq9SUubAvuKPMiaYR5e7ZrJiPYI+xZj1NpuGYm1XgxthSvmM5etLWwqZiVwKNJSeow/pcylpqrEv+xHY5SCg9Txu4jgKI8IeahS+W4r5R0iOmUQAOe/8yKxMXCkN2NDRJtCmKmHhZr6JIuD19kMaHp5lYBgPV/wtCKfq5SjcuvraAFzfbiBo6q4IoLqANsk3lmUfk8G98u51rj2X3BWjFuuvO2k9ghIJRpJhTM2mAPaAiv1FDG0QLYZEinhVSZQWRr+FT2ZyO6tghTGS4PfGHCd2fRMzVGQ/SRsK2Ud8won9TjAk1l+4IGwb/SU2RPlRyfYoBLfAbGhfJIgoPIfkmmcHjstWz9uBG5FuIYu8Br2+T4YyX9TB3hdlpPEMoGC6TH82P+NK3GowEcumkwPynE5YxNvX5ecpkoLnGdTYTL/zxUVHyZKIRFqLhyYRuF2vfzzbHSJmgOvDXszU5sVpGcQG+b0CztY9oSnwzAAUt5he56B8Z+vNq983goUMG2itjY5Bw6GCufaZIbwgIpoS7z8S/pfGU/raCx6IHOOGwC7/L2xwCjRHAr9bSNI7nYQjWM2XppgXA1jTsJBtBGLO4R1BzgscXCYipFR3Stzc+abT877dBNXBqVjj4UsYu4dHLUBrJXbnMHMNfwDuCi/wfrBCnYL82Tf6Nch48Y/DwhykojZZFw8JsqkT+9ieRFEYj6jqqZKTltYM3qLXlXZx+obvJwafZk2vH+P79+xjFRSh2n7XQJm3EW0LWMPlcEadA7zlIdem4gbdVkOMFBhPkOzwd7nHJU0HyiadO
 eqUOv2VN
 pHKsLpcwqaLxNYJcqCIwBrInTef4HPE/OJMJVZEFWt9EM/+GbENVxBAopBLhTiBmzMuLkjJcflvJZAVtl3wWkbedMTB3N3kjJk9VG33rY7XnrDvkh7P5Ojzm+052Wyt7Kl7kkEavLCVgyTo6Y67YgOZxPdOnZENzslFmNTRk0k0b5WCG7KsLJzRBaQD/xgn3qZRAi2rLulS60LqG4rAhSyrf66OCsTjnjT42qXnHCtw2Ziheqnu8SeW0Qa36y5VPIR0C1yqE0TVI25wevsDxBg+na60gVTYasKuj3cSTJt7Z9fA8yKbvX3xSPYlkCyMEhLdFX4evvEuiTAlsA2Ohl1t53uQCxZk6Jw70nS9xw7bHfbiTD3GJG0D7xv2ldbwt0J+rh9k3ZHwjGfPcFynUqL4eQT2XwUjRODTJFty/DWiwwOWmiSt2tPfxPT7M9u67IqbsrdndzNxSaBlV7gfxOa2Y2Pe3I6mNey3OC1bSXFJt7TUFsiZBJfa5CUKy+84f0Rb6VMH7GVqfxil+5Sl44uvI/P6eGp5TowBmLxvXPM5FTbarioN5LhCA6Rw3yFr/TM7LcfZ9ZFWbj+UUlOkpnHV/ScAQWonCHPp7nEps2QXazpeGxFbCd2NEpYqlGUeehSqgL5zH98ZzkN0dxddZnczykGz1+9bRSfQcmq4yRhgFlmPhChsoL9OhEBw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Swap I/O derives its device and sector from folio->swap. A virtual entry
identifies the folio's slot, so the I/O path needs its selected physical
entry separately.

Pass the physical entry through submission and completion. Check batch
adjacency using the previous folio's entry and size, and carry reclaim's
NOFS restriction for the backend check. Physical folios still supply
their own entry.

Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 include/linux/swap.h     |  2 +-
 include/linux/swap_ops.h | 11 ++++---
 mm/page_io.c             | 62 +++++++++++++++++++++-------------------
 mm/swap.h                |  3 +-
 mm/swapfile.c            |  6 ++--
 mm/vmscan.c              |  4 ++-
 mm/zswap.c               |  2 +-
 7 files changed, 49 insertions(+), 41 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index b3849df810f7..26f63356da82 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -412,7 +412,7 @@ extern int __swap_count(swp_entry_t entry);
 extern bool swap_entry_swapped(struct swap_info_struct *si, swp_entry_t entry);
 extern int swp_swapcount(swp_entry_t entry);
 extern struct swap_info_struct *get_swap_device(swp_entry_t entry);
-sector_t swap_folio_sector(struct folio *folio);
+sector_t swap_entry_sector(swp_entry_t entry);
 
 /*
  * If there is an existing swap slot reference (swap entry) and the caller
diff --git a/include/linux/swap_ops.h b/include/linux/swap_ops.h
index d57b95931cd9..61c5abf59a7b 100644
--- a/include/linux/swap_ops.h
+++ b/include/linux/swap_ops.h
@@ -12,11 +12,14 @@ struct swap_iocb {
 	struct bio_vec		bvecs[SWAP_CLUSTER_MAX];
 	int			nr_bvecs;
 	int			len;
+	swp_entry_t		entry;	/* first slot in the batch; addresses the IO */
+	swp_entry_t		prev_entry;
 };
 
 struct swap_io_ctx {
 	struct swap_iocb	*sio;
 	struct swap_info_struct	*sis;
+	bool			nofs;
 
 	/*
 	 * Pressure window: opened by swap_read_folio() on the first folio
@@ -40,15 +43,15 @@ struct swap_io_ctx {
 struct swap_ops {
 	unsigned int		flags;
 
-	bool (*can_merge)(struct folio *folio, struct folio *prev_folio,
-			size_t prev_folio_size, int rw);
+	bool (*can_merge)(struct folio *folio, swp_entry_t phys,
+			struct swap_iocb *sio, int rw);
 	void (*submit_write)(struct swap_io_ctx *ctx);
 	void (*submit_read)(struct swap_io_ctx *ctx);
 };
 
 void swap_fs_prepare_rw(struct swap_io_ctx *ctx, int rw, struct iov_iter *iter);
-bool swap_fs_can_merge(struct folio *folio, struct folio *prev_folio,
-		size_t prev_folio_size, int rw);
+bool swap_fs_can_merge(struct folio *folio, swp_entry_t phys,
+		struct swap_iocb *sio, int rw);
 int swap_fs_activate(struct swap_info_struct *sis, const struct swap_ops *ops);
 
 #endif /* _MM_SWAP_OPS_H */
diff --git a/mm/page_io.c b/mm/page_io.c
index 62d1a5d42287..062bfce6f0de 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -265,7 +265,7 @@ int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
 		return AOP_WRITEPAGE_ACTIVATE;
 	}
 
-	__swap_writeout(ctx, folio);
+	__swap_writeout(ctx, folio, folio->swap);
 	return 0;
 out_unlock:
 	folio_unlock(folio);
@@ -340,36 +340,36 @@ int sio_pool_init(void)
 }
 
 static bool swap_can_merge(struct swap_io_ctx *ctx, struct folio *folio,
-		int rw)
+		swp_entry_t phys, int rw)
 {
-	struct swap_info_struct *sis = __swap_entry_to_info(folio->swap);
-	struct bio_vec *last_bv = &ctx->sio->bvecs[ctx->sio->nr_bvecs - 1];
-	struct folio *prev_folio = bvec_folio(last_bv);
-	size_t prev_folio_size = folio_size(prev_folio);
+	struct swap_info_struct *sis = __swap_entry_to_info(phys);
 
 	if (ctx->sis != sis)
 		return false;
-	return sis->ops->can_merge(folio, prev_folio, prev_folio_size, rw);
+	return sis->ops->can_merge(folio, phys, ctx->sio, rw);
 }
 
-static void swap_add_folio(struct swap_io_ctx *ctx, struct folio *folio, int rw)
+static void swap_add_folio(struct swap_io_ctx *ctx, struct folio *folio,
+		swp_entry_t phys, int rw)
 {
-	struct swap_info_struct *sis = __swap_entry_to_info(folio->swap);
+	struct swap_info_struct *sis = __swap_entry_to_info(phys);
 	struct swap_iocb *sio = ctx->sio;
 
 	/*
 	 * Callers flush a batch this folio can't join before adding it,
 	 * see swap_read_folio() and __swap_writeout().
 	 */
-	VM_WARN_ON_ONCE(sio && !swap_can_merge(ctx, folio, rw));
+	VM_WARN_ON_ONCE(sio && !swap_can_merge(ctx, folio, phys, rw));
 
 	if (!sio) {
 		ctx->sis = sis;
 		ctx->sio = sio = mempool_alloc(sio_pool, GFP_NOIO);
 		sio->nr_bvecs = 0;
 		sio->len = 0;
+		sio->entry = phys;
 	}
 	bvec_set_folio(&sio->bvecs[sio->nr_bvecs], folio, folio_size(folio), 0);
+	sio->prev_entry = phys;
 	sio->len += folio_size(folio);
 
 	/*
@@ -388,7 +388,8 @@ static void swap_add_folio(struct swap_io_ctx *ctx, struct folio *folio, int rw)
 	}
 }
 
-void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
+void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio,
+		swp_entry_t phys)
 {
 	VM_BUG_ON_FOLIO(!folio_test_swapcache(folio), folio);
 
@@ -410,9 +411,9 @@ void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
 	 * swap_read_folio(). But the write path opens no pressure window,
 	 * so there is nothing to order this against.
 	 */
-	if (ctx->sio && !swap_can_merge(ctx, folio, WRITE))
+	if (ctx->sio && !swap_can_merge(ctx, folio, phys, WRITE))
 		swap_write_submit(ctx);
-	swap_add_folio(ctx, folio, WRITE);
+	swap_add_folio(ctx, folio, phys, WRITE);
 }
 
 /*
@@ -493,7 +494,7 @@ void swap_read_folio(struct swap_io_ctx *ctx, struct folio *folio)
 	 * window opens, so that each batch is billed for its own read
 	 * rather than for the next folio's lookup and decompression.
 	 */
-	if (ctx->sio && !swap_can_merge(ctx, folio, READ))
+	if (ctx->sio && !swap_can_merge(ctx, folio, folio->swap, READ))
 		swap_read_submit(ctx);
 
 	/*
@@ -529,7 +530,7 @@ void swap_read_folio(struct swap_io_ctx *ctx, struct folio *folio)
 
 	/* We have to read from slower devices. Increase zswap protection. */
 	zswap_folio_swapin(folio);
-	swap_add_folio(ctx, folio, READ);
+	swap_add_folio(ctx, folio, folio->swap, READ);
 
 	/*
 	 * Synchronous devices do the whole read at submission time, submit
@@ -561,8 +562,6 @@ static void swap_fs_write_complete(struct kiocb *iocb, long ret)
 	bool failed = ret != sio->len;
 
 	if (failed) {
-		struct folio *folio = bvec_folio(&sio->bvecs[0]);
-
 		/*
 		 * In the case of swap-over-nfs, this can be a temporary failure
 		 * if the system has limited memory for allocating transmit
@@ -570,7 +569,7 @@ static void swap_fs_write_complete(struct kiocb *iocb, long ret)
 		 * folio_rotate_reclaimable but rate-limit the messages.
 		 */
 		pr_err_ratelimited("Write error %ld on dio swapfile (%llu)\n",
-				   ret, swap_dev_pos(folio->swap));
+				   ret, swap_dev_pos(sio->entry));
 	}
 
 	swap_write_end(sio, failed);
@@ -642,7 +641,7 @@ static void swap_bdev_submit_write(struct swap_io_ctx *ctx)
 	bio_init(bio, ctx->sis->bdev, sio->bvecs, ARRAY_SIZE(sio->bvecs),
 			REQ_OP_WRITE | REQ_SWAP);
 	bio->bi_iter.bi_size = sio->len;
-	bio->bi_iter.bi_sector = swap_folio_sector(bio_first_folio_all(bio));
+	bio->bi_iter.bi_sector = swap_entry_sector(sio->entry);
 	bio_associate_blkg_from_folio(bio, bio_first_folio_all(bio));
 
 	if (ctx->sis->flags & SWP_SYNCHRONOUS_IO) {
@@ -671,7 +670,7 @@ static void swap_bdev_submit_read(struct swap_io_ctx *ctx)
 	bio_init(bio, ctx->sis->bdev, sio->bvecs, ARRAY_SIZE(sio->bvecs),
 			REQ_OP_READ);
 	bio->bi_iter.bi_size = sio->len;
-	bio->bi_iter.bi_sector = swap_folio_sector(bio_first_folio_all(bio));
+	bio->bi_iter.bi_sector = swap_entry_sector(sio->entry);
 
 	if (ctx->sis->flags & SWP_SYNCHRONOUS_IO) {
 		/*
@@ -689,13 +688,15 @@ static void swap_bdev_submit_read(struct swap_io_ctx *ctx)
 	}
 }
 
-static bool swap_bdev_can_merge(struct folio *folio, struct folio *prev_folio,
-		size_t prev_folio_size, int rw)
+static bool swap_bdev_can_merge(struct folio *folio, swp_entry_t phys,
+		struct swap_iocb *sio, int rw)
 {
-	if (swap_folio_sector(folio) !=
-	    swap_folio_sector(prev_folio) + (prev_folio_size >> SECTOR_SHIFT))
+	struct bio_vec *last_bv = &sio->bvecs[sio->nr_bvecs - 1];
+
+	if (swap_entry_sector(phys) !=
+	    swap_entry_sector(sio->prev_entry) + (last_bv->bv_len >> SECTOR_SHIFT))
 		return false;
-	if (rw == WRITE && !folio_blkg_can_merge(folio, prev_folio))
+	if (rw == WRITE && !folio_blkg_can_merge(folio, bvec_folio(last_bv)))
 		return false;
 	return true;
 }
@@ -711,7 +712,7 @@ void swap_fs_prepare_rw(struct swap_io_ctx *ctx, int rw, struct iov_iter *iter)
 	struct swap_iocb *sio = ctx->sio;
 
 	init_sync_kiocb(&sio->iocb, ctx->sis->swap_file);
-	sio->iocb.ki_pos = swap_dev_pos(bvec_folio(&sio->bvecs[0])->swap);
+	sio->iocb.ki_pos = swap_dev_pos(sio->entry);
 	if (rw == WRITE)
 		sio->iocb.ki_complete = swap_fs_write_complete;
 	else
@@ -722,11 +723,12 @@ void swap_fs_prepare_rw(struct swap_io_ctx *ctx, int rw, struct iov_iter *iter)
 }
 EXPORT_SYMBOL_GPL(swap_fs_prepare_rw);
 
-bool swap_fs_can_merge(struct folio *folio, struct folio *prev_folio,
-		size_t prev_folio_size, int rw)
+bool swap_fs_can_merge(struct folio *folio, swp_entry_t phys,
+		struct swap_iocb *sio, int rw)
 {
-	return swap_dev_pos(folio->swap) ==
-		swap_dev_pos(prev_folio->swap) + prev_folio_size;
+	struct bio_vec *last_bv = &sio->bvecs[sio->nr_bvecs - 1];
+
+	return swap_dev_pos(phys) == swap_dev_pos(sio->prev_entry) + last_bv->bv_len;
 }
 EXPORT_SYMBOL_GPL(swap_fs_can_merge);
 
diff --git a/mm/swap.h b/mm/swap.h
index 0eaedbedc3d6..95c5be9c8c27 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -320,7 +320,8 @@ void swap_read_folio(struct swap_io_ctx *ctx, struct folio *folio);
 void swap_read_submit(struct swap_io_ctx *ctx);
 void swap_write_submit(struct swap_io_ctx *ctx);
 int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio);
-void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio);
+void __swap_writeout(struct swap_io_ctx *ctx, struct folio *folio,
+		swp_entry_t phys);
 
 /* linux/mm/swap_state.c */
 extern struct address_space swap_space __read_mostly;
diff --git a/mm/swapfile.c b/mm/swapfile.c
index 818189c82ea9..153e73b96a7a 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -330,14 +330,14 @@ offset_to_swap_extent(struct swap_info_struct *sis, unsigned long offset)
 	BUG();
 }
 
-sector_t swap_folio_sector(struct folio *folio)
+sector_t swap_entry_sector(swp_entry_t entry)
 {
-	struct swap_info_struct *sis = __swap_entry_to_info(folio->swap);
+	struct swap_info_struct *sis = __swap_entry_to_info(entry);
 	struct swap_extent *se;
 	sector_t sector;
 	pgoff_t offset;
 
-	offset = swp_offset(folio->swap);
+	offset = swp_offset(entry);
 	se = offset_to_swap_extent(sis, offset);
 	sector = se->start_block + (offset - se->start_page);
 	return sector << (PAGE_SHIFT - 9);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 99cb209797b4..3ad66f2a16d8 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1115,7 +1115,9 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 	unsigned int nr_reclaimed = 0, nr_demoted = 0;
 	unsigned int pgactivate = 0;
 	bool do_demote_pass;
-	struct swap_io_ctx ctx = {};
+	struct swap_io_ctx ctx = {
+		.nofs = !(sc->gfp_mask & __GFP_FS),
+	};
 
 	folio_batch_init(&free_folios);
 	memset(stat, 0, sizeof(*stat));
diff --git a/mm/zswap.c b/mm/zswap.c
index ff3b0ceb10f4..4732d2938f4a 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1163,7 +1163,7 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 	folio_put(folio);
 
 	/* start writeback */
-	__swap_writeout(ctx, folio);
+	__swap_writeout(ctx, folio, folio->swap);
 
 	return 0;
 
-- 
2.53.1-Meta


