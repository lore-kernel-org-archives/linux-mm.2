Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3B92606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 21:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gSAKc+UZ
Received: by kanga.kvack.org (Postfix)
	id 112876B05BC; Fri, 18 Dec 2026 16:47:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 075E06B05C3; Fri, 18 Dec 2026 16:47:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFA696B05BC; Fri, 18 Dec 2026 16:47:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B0E406B05BC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:47:11 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CEC861C4348
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:47:10 +0000 (UTC)
X-FDA: 85558439820.30.C902859
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	by imf11.hostedemail.com (Postfix) with ESMTP id 7C4B54000C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:47:08 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=gSAKc+UZ;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf11.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.9 as permitted sender) smtp.mailfrom=stuart.summers@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797630429;
	b=LGfxga/pkryAGg6V7MWR6b6aKQ6x5dTcoCcqOgUNH19EH3JyFFs2KWd5pTatqLZ9tLuY0T
	ToP5b6Amr1E2ZqFcW32SZ5QDLZ3iMIBrm1CRflzu0734OWu6v/JWsLpAGKMmYJ8rsTr8fG
	PcTWMPcG8N2gYrSwTX7V+UZGifLC7Kk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797630429;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/erlNZ5XRb9/xiLEsGOFyCopORfSTQI7I16p/CDkB6Y=;
	b=WBzcBjEmZf3nFr45+eomWw3l+BplmLKW3tHuU+WEFeMFRt12pg2SZRVVkCVmQJqNzqu7+J
	TPt+sBPOxaxRjywySG+GyOcCEB19g9QhZktQGdK2Lp/l2F0y6TUaKcJne0iFq7aVROPHRH
	UgVy/rfd7HQtiB0P8ANdTkGaR+k782g=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=gSAKc+UZ;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf11.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.9 as permitted sender) smtp.mailfrom=stuart.summers@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797630428; x=1829166428;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/erlNZ5XRb9/xiLEsGOFyCopORfSTQI7I16p/CDkB6Y=;
  b=gSAKc+UZv9nJQKjjCUZmG7dtaeREfd66teUJxbvgPdDv25Ao9ZpXJmjM
   Pse41wBp71TexPLA/glvsj3X82A/m5qTeBLC93cnY6Abp0VPXkPGz6LQl
   y66rZRv5GatXwI0bsQDmWSArYiNH2xnBJNVcT/TFhncvmnWF68EeCtvMW
   6w3CIu8podp0sBx2L3be1OtxZvV2ejifkZaCDhLI9Wq7TEWlWALQ5SX6Z
   Q5QZ6mFJMx+SKJOC49b11ErHTf0sFAjKYEZ1TAJRI5mh0OWFPiwWL93ZL
   ZDQE2qddrzqkX3ToatgKfwifCPB6MhGV6mBxkB0frw8+Hlq3G7qMCpV8g
   g==;
X-CSE-ConnectionGUID: SCnYw103SYmrlFuQO/GXyA==
X-CSE-MsgGUID: RbG01lQdSIaj/x4Yu2DAcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6670374"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6670374"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:47:04 -0800
X-CSE-ConnectionGUID: Yvv7tohTQjm1aWoKgCzKEg==
X-CSE-MsgGUID: 5AVTe/qOT9SD9gKX/jYa8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18029606"
Received: from unknown (HELO DUT4463ARLHx.fm.intel.com) ([10.105.10.112])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:47:04 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org,
	linux-pci@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com,
	alan.previn.teres.alexis@intel.com,
	fei.yang@intel.com,
	anoop.c.vijay@intel.com,
	riana.tauro@intel.com,
	matthew.d.roper@intel.com,
	matthew.brost@intel.com,
	leonro@nvidia.com,
	logang@deltatee.com,
	jgg@ziepe.ca,
	lukas@wunner.de,
	m.szyprowski@samsung.com,
	robin.murphy@arm.com,
	Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 2/4] drm/xe: Clear xe_tt->sg when unmapping a dma-buf in xe_bo_move_dmabuf()
Date: Fri, 18 Dec 2026 21:47:03 +0000
Message-ID: <20261218214701.316110-8-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218214701.316110-6-stuart.summers@intel.com>
References: <20261218214701.316110-6-stuart.summers@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: p1xkjw9hbr155wjqmx3qi7r6o4s9qdnf
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7C4B54000C
X-HE-Tag: 1797630428-893608
X-HE-Meta: U2FsdGVkX1+OuZpgpqjO1+zOqIwmWkplCHQljIif7S1Sl/93/Tj6SSyU2xvPaOMTQh8HE9gNgceN5bNNTwliBr4O77GyGALgceHTngb0dc1ABCh+Ou3Vy/Gsq00L2hGLhZEZdhmZCsEQmlSg4aSlqR16mT1qHzkZkaHlEykH2YGi/FLQ16OVZJzvfSswk4s2sDiCNd14eGyVaupgKucc4aFsNmoYCml3Q0J5z+tPRIvrNCN4B19DrGeTF9xom2yk4iX1iXtJ/2D5KvGJ6rML5GDbS1MICH32MxPAf+N8kthcrqL0c1IWcQ+/cJl/OGvGKJf2Yix4Kd57wgPUZIqbNOz+cj67eTPbvnMF0lMyzZYl041EsQpDTB+K5hDaR3lGfDgmdAaM3/KJSh3h47YOAJBfKXueGlraaMcGXnAvT9Z8+V3wtealD9zwUsSvaIU0LOh09MIcFr9giKE/PVB8lcgRsXQOuL2UY8jMDV2e7mCCJtYY+l/yJfmAOM9/+ayrc/CT1R8wIVbeAPLHFX7y+4jviQbMtR9ACG81Yk/OcBskLCbZdNaVnvBWFMmpwjuuBdcImOcNN9o96l8QuyB7MDIk+fyuAOUS6W8gxN3Oir5g+QkFOzwzF76ixj3eQDBjPNbN4PcrT88EiCaX6GZ1eSVCUNnZZsB1k+YSUyAH01/wprWKSUv3FbCfqv4YRWQUs1clGcV+fnC3M/dxrj5ENWG7cbYBiD0Gm6U4ALvvV0ZTeHf/odW77k3aec5xwWsfmBfeIGShXQnF6M+/x9nLLO8f1+1yWkJxrge1eq6jNcb6gdAY9OJwFXNwU8O8tnIebEDnPlmqgvdz8Mg5LvEj7bv94I/Be4BUopaX/TVUThKvdT5TmxT84ph2zlRH3FLiLty0mYDXKjOGr+aXv+DqVPftrOA8ir4r4CJcrKplwXuQXAkQbdhV1dV4GKvH3yN6k/DJn2LabgkXCJEJkFq
 reZAq7P2
 ICKNi1uTTZBNbCGZo63J/0t0Z6xJDTXSixZoKNnz5ajZoCERyJx1SZyjlNbwFM82Kr1n3itVNl5MlkLO+2nBE6GQGLJrVm8bn3QiyIliUFjizdnwtnTLYT+u5wCB1h7PF4OTztZwV5ZbsHIxuiCFR9BkdrCwJ/lCtT4G9SWSncJr6gioLFJSjLhpz5C2jHujHa4I5uPJ3/1BsX0YR+RAvtKsw9D/zW5eS2/DxT2lSFieWf/v20WHdBwjSAXeBumRoP+ZtGCdMTtJwnEOWMhByKxsuXKc4f5l1llX5LkS/cjWyflcAAIwoDkQjv6Kd8xOHuHyPckZw8AlDq21+a4nAt9GUAJK9NPfJ0FEZSiB+8ONDDn0pJXgGaGuZh/EED1dGc2s3xli0LIgOFLnIPHl/4QWChDB/ZiVJ++iji/QDDLsyoE4OnFEE1/+3ie8bvwJ6WqrigbRg74OEPNFe3lFShd43qEeDPgLPi0OKIvbgR2hFBNY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_bo_move_dmabuf() unmaps the old attachment and clears ttm_bo->sg but
leaves xe_tt->sg pointing at the freed table. If the following map fails,
xe_bo_sg() returns the stale pointer and xe_bo_dma_unmap_pinned(), seeing
ttm_bo->sg NULL, unmaps and frees it again.

Clear both together, as the other dma-buf unmap paths already do.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Signed-off-by: Stuart Summers <stuart.summers@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index c89b39b503fe..6ce04e409298 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -874,6 +874,7 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
 				      false, MAX_SCHEDULE_TIMEOUT);
 		dma_buf_unmap_sgt(attach, ttm_bo->sg, DMA_BIDIRECTIONAL);
 		ttm_bo->sg = NULL;
+		xe_tt->sg = NULL;
 	}
 
 	if (new_res->mem_type == XE_PL_SYSTEM)
@@ -882,6 +883,7 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
 	if (ttm_bo->sg) {
 		dma_buf_unmap_sgt(attach, ttm_bo->sg, DMA_BIDIRECTIONAL);
 		ttm_bo->sg = NULL;
+		xe_tt->sg = NULL;
 	}
 
 	sg = dma_buf_map_sgt(attach, DMA_BIDIRECTIONAL);
-- 
2.43.0


