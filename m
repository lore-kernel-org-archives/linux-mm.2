Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42AC5606A32F
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GTmXTE2O
Received: by kanga.kvack.org (Postfix)
	id 6E9B76B05BD; Wed, 16 Dec 2026 23:43:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6BFEC6B05BE; Wed, 16 Dec 2026 23:43:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D5B16B05BF; Wed, 16 Dec 2026 23:43:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 33F2C6B05BD
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:43:07 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id ABC88C01DF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:06 +0000 (UTC)
X-FDA: 85552230372.23.45FDB82
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf27.hostedemail.com (Postfix) with ESMTP id 8529040005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:04 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=GTmXTE2O;
	spf=pass (imf27.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797482584;
	b=atZ523vX3lc8TGOk3g6evozfPwULCT2olzWH8j69M5iheZnw5S4wdlK1c+VjLEwNR3V6sF
	SOynjFpedZx573FzMUt33RzGeUEErIFr5YJQnO0Dw5bfPSObHli1oeIYpaF0X4IDWh+lrZ
	QCPsxduoDGNclhioNzCpNRWJxCGr4lg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482584;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XBequdr+7LEkZLcgIwYwTTzWg3ZfaxKQDkYdQ/YypfE=;
	b=E+DQ01LrgK4l6N0/hP/HK8eYRy+lNr7uktxN+idN8UfKsxDujuadskKyaRGR68OdH+w16X
	EpqaBNiK1vlHXF0R5D3EAB2cDbcckKIloPlYxYGdID0Jami6ugNK4yAU4VmnPDb8ixaY2o
	BEBqzTVYHbGeDwclhEKJnIFImhrocnA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=GTmXTE2O;
	spf=pass (imf27.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482584;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XBequdr+7LEkZLcgIwYwTTzWg3ZfaxKQDkYdQ/YypfE=;
	b=GTmXTE2O1ULVNAgXpzF3k0OXgoxAyd6kwU3lEF87P3A7WM+L0Nat8zFjCLRTCy6kSzLXXp
	+Rdxr797yo8W2N7vo4CSr3ZgN61myeYnpAtoJAbX6YmazueqNibQWAInlBCNxyRwFxfmat
	FVO2Hu2GEJkbmr7K8QkV1aegnppG3/w=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-74-VFnlAx4PNwiklJtur6yT3g-1; Thu, 17 Dec 2026 04:43:02 +0000
X-MC-Unique: VFnlAx4PNwiklJtur6yT3g-1
X-Mimecast-MFC-AGG-ID: VFnlAx4PNwiklJtur6yT3g_1797482581
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c161813a6fso109242e87.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:43:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482580; x=1798087380;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XBequdr+7LEkZLcgIwYwTTzWg3ZfaxKQDkYdQ/YypfE=;
        b=FA78V60jvXpVs4DFQ8PdPOoVDsHEARHQVLg4uMALAwoQmaX/QMh/NdlRzikeD1x6aD
         6JqOdd0YJZESBAEosRe/efXzg6T/JyfEIdlHQYT85DOb3AB3d5J5gveS55qqD/D6qZ8B
         WsCIG8hIx7p8cayiIjWQvb0zhCrrasmE0yujgc5cHEmJZxje6YXhdYEVyHj38jnm1N2M
         mNXtpMJ//Yjb+CS/cDwG4aqt7+yPTYpXs6+WPxsojahPvl82stthoqd1OnaF0xgDRATY
         oTccjpHwZ+hxvdsgSYkJUzcJJrd+P0UWkQ+LqQK6M351dN0nwEMAr0uA2bde01u59q7g
         sh5g==
X-Gm-Message-State: AB4q+uHkvMvudRIQg1A2NihoI0DouAzuF0zb99BD0pcg8I/6CBhGFyB+
	KsrD5FwA+isjwSpTTVz2mgEwMJFJnPo9DecFoK90IKl/eM/lskEv8jLbtVXDetVi9tXpC+1RYgx
	WkAcPy8jKFko2RjuHzIyUbghXl/Vtv4xXtFTj715S5a2TTqm0BpMW2tIo4u7OMpXRlkcDqDAsBR
	/7DEg1UrHKRaSGvExTUYVgJM8bO7BexgdM3ui6Rw==
X-Gm-Gg: AZFdTZeaGERka54lwh5mQCa9TB8wODggQ1BQJglEL5rkxyJjhlqsjLFiwPY5PGh5uf7
	KQlvpik+AvhOSIaDYSBq0IdA2LNKyvNS51HvQKmBm7asD1SiR7Gl2fTaSTvq9f4WPxkalstbJFR
	FMmx3Wm3SoAqE2SQnKdFAFmtziPVsDOBPSTr+RtTqGdV+F5hop5cqwA/SCifbS1vrhJ1xxcHRD9
	AdSuWzmdfo36uavMtO18JQBDKEDFONq48JzvuvnMtRjGw0k5Gffe0rUCpnxjMv9B5gI/Cs0fvul
	Yl8FhZFQfvNuUutYa+k4X6crEF7qgmx/FqjOzoJqPLO4iK54Ib8aD5seJrPblDqq12W0Kk85eDh
	Q/X/PTLboJOF5oSwDQXF//ByCM8qqjCLIyreqmPQxYHBNDDNtGEGtQiBZwFTLZf0nsEBY6qerIZ
	NU58dD
X-Received: by 2002:a05:6512:3e04:b0:5c3:bbf6:48ad with SMTP id 2adb3069b0e04-5c55af1a5e0mr188245e87.59.1797482580687;
        Wed, 16 Dec 2026 20:43:00 -0800 (PST)
X-Received: by 2002:a05:6512:3e04:b0:5c3:bbf6:48ad with SMTP id 2adb3069b0e04-5c55af1a5e0mr188216e87.59.1797482580153;
        Wed, 16 Dec 2026 20:43:00 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:42:59 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v19 08/19] mm/hmm: add lazy MMU mode support for migration in HMM pagewalk
Date: Thu, 17 Dec 2026 06:41:57 +0200
Message-ID: <20261217044208.3464597-9-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: qYd_Rnd5N_oGTqYIuAXQHDm5YnS3fVS9_bxxneX8yTc_1797482581
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8529040005
X-Rspam-User:
X-Stat-Signature: jptnyjpxp9q3yhgxwxibg7e7xnx4ydbu
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797482584-450275
X-HE-Meta: U2FsdGVkX1+BghyHY0fgmtP6xdfnQGmvO4BiL39NukjSu5XAGYrUaxMyvsYwHIdPbTlCot6hweJghe8e0hoATDuLYfxjdESVUxSrPiVjX7WUY2jdB/FFKCOwa5X/Li4lIwTkZucuTcbg6t8xZv6sjfX1KEfJgsMMoNreA+gtdvG5tdy+VoYmvj72Agz6DxgivUZTi8tsOK6vMy7hXRkHTXKxxObiOXTBzFOWw6HeIKKRZM3zcaoKXzrUr1rBHw+tyVqMWxei/Q+AOcBKbZXJZkudWRJAiah+stTKfw5BZTJJFx503z+6EcBvRO+h7FzBJj8+cf68siMEKI7Zj3JLr30tJ/P+oTALL3nR65asWz1N+eKVjCFwiMaTTsl3lj4uuRVQnO560fITzWN0QuHTvLcEh/vZfGN9k0vp2q9qjy/k6bhXZN5Xpgh9a8j0Y5bkc5/JS9PNABaxegOA7/KNhNj/nJxFTVIQxb9LuqNDS0/bWznd3k5Rg4C3gpeAYTs8sLVEnRvVf8/q8CupoIqhu8T7UMwhM49kFGOx/2Ha3hdAnfLZMM0vAEPiy1+nEGGluMZ7xQToiyJQSr58BQ9SgTkYCAisZJB8334Curnpx1Sh+kAbNU0pHsXBg0thPvib3rFV/3cYPmZePyEhcEDO6r/WRwf0zPRa/toD6EFXrdHd1LymI/y5ktEDl1hG/oGeDC4E8lXU0aF65UOcs4W9wrYsY0+C4CO+d6DvljHrRCz54mZla86La2wXg+kUDoNfxDz6nuIojzpWVgvDgMWCYxJYti/U2UVFkUcjPwBciamKJHM8s6DMR5/G1zq7sKWxnkSXa9H2AgJhieDCXrNSY/qsLKFiXXqGCPiiwWYh0GfkfwgWGyD/ebfKvLucLShMSLe+AgCR9MoaQMkayTFcPyq9R5stzPgeYFYfmwskBtSPV/97sY/hc20Fm+pktfWEU6mgyhtuKgJfvzUHmuD
 XnbelNxC
 zA3dfrcqI5P+xHf5WxYZwtIn4prZ++BqjVwcbGV4ZuoBmd7FILDiachM9US7Lzd+THcNaMJ3FIZpvzChVDZJPAzNOKgfzZ9gkvIvDdDwRFAnbW9c2SzOpEPBxCPh8ULWP/uVxr4oagKKx57tpv5XH0308DW+/RD6QWCeoeFiKNojQgOJH4vo0H/56ensbW9YH8Ls2VlKIxXcpvMg5//wODpR33+txQT/9DZiymaUNMFp2IFkXfZTk4X+eJvV3sONnNbZJ9ex+y82dPtuVOCtniAEOdPWicSIibYAHsq+Hb4+4boWHndOTjozy1VxG5pswtCSsrbmon7kA5UyCjS1J9oUjFTNVU/F7rIz0ttNXpg7Znz4PTeBPt7/KIeoj+YcRDq9sNbXSuY1Q2EIH8/SvFXVN7FoBEV9VEA+4EmTYJUGjsyAnWXabaPL032phyVk35OlIAOhUG51xkRp2CkW7Q+DGzaGLOUs3BiceKzBi2O8YLAF1RwS5DtJnATZJEcAXiWNZWYL7d3MxArpP3W5c0XsTnx/DXZX7E8Ts4XALXYwJ/z6pbPPm3y8B3HTrBfEJOKs4M3NQFCbi24LstkjkwYH07gPfuLC89r7ZCjVdKgAD7ukaWbwOFxiadxjRCmxYF6K71BBfiJN3RBY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

Add calls to lazy_mmu_mode_enable() and lazy_mmu_mode_disable()
while doing migration.

Cc: David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: Leon Romanovsky <leonro@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Suggested-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 mm/hmm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/hmm.c b/mm/hmm.c
index 1a2265d0a081..6600aac21ecd 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -161,6 +161,7 @@ static inline void hmm_vma_walk_pte_unmap(struct hmm_vma_walk *hmm_vma_walk,
 					  pte_t *ptep)
 {
 	if (hmm_vma_walk->ptelocked) {
+		lazy_mmu_mode_disable();
 		pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
 		hmm_vma_walk->ptelocked = false;
 	} else {
@@ -1840,6 +1841,7 @@ static int __hmm_vma_walk_pmd(pmd_t *pmdp,
 	if (minfo) {
 		ptep = pte_offset_map_lock(mm, pmdp, addr, &hmm_vma_walk->ptl);
 		if (ptep) {
+			lazy_mmu_mode_enable();
 			hmm_vma_walk->ptelocked = true;
 			r = hmm_migrate_fault_ahead(walk, addr, end, ptep,
 						    hmm_pfns);
@@ -1882,6 +1884,7 @@ static int __hmm_vma_walk_pmd(pmd_t *pmdp,
 						   &hmm_vma_walk->ptl);
 			if (!ptep)
 				goto again;
+			lazy_mmu_mode_enable();
 			hmm_vma_walk->ptelocked = true;
 			if (r == HMM_MIGRATE_REWALK)
 				goto retry;
-- 
2.55.0


