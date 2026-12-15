Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B89CE606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iCTRGHTi
Received: by kanga.kvack.org (Postfix)
	id B70476B00EF; Tue, 15 Dec 2026 05:29:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B21446B05B1; Tue, 15 Dec 2026 05:29:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A103F6B05B2; Tue, 15 Dec 2026 05:29:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7C25B6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:29:59 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 96582A0690
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:29:58 +0000 (UTC)
X-FDA: 85545846876.05.471328F
Received: from mta0.migadu.com (out-208.mta0.migadu.com [91.218.175.208])
	by imf02.hostedemail.com (Postfix) with ESMTP id 4626E8000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:29:56 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iCTRGHTi;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.208 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797330596;
	b=1MtS4doUKNSEOxcTXWEWJaK/RUcf74IMtMa5yN8SJIaBGUPtBkcvf5q68exHspwnQkoHjf
	+57Lqrbt87bCP5qQs4GITD7MFQYLCY1lNRRoFr1+KgHqa6D9cTQoR24nxnEBLSg9G2t3g+
	2ZxtXhEXutCwCG4/WyCKye9p3x2l6mc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797330596;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=x2M5so6ARk+cLejZdceMfIS6WiElUHKwKKBO+5EFZaQ=;
	b=WKq7HcZryUcyRlicSb/uLGgA3blMhDjqUjWn33iFFyAopovueVnOVGQtX7AcM1n+6S0nkb
	5QPvFGV5mQ3rpIrdI6V/hiYSCaEctHCsIwRbhh9M6DjBwqHTeLipKt7Eom6vTLTm5TM7sk
	jzw4zyRfzYP5iBDsYpbjuMIeLGvkPMk=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iCTRGHTi;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.208 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=svldUaFL1/ZAuZXbgz99vfdemgOYBfKBFGFjOpDBJpc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330593; v=1; x=1797935393;
 b=iCTRGHTiF8WpZdXWeJmRLehKrfiU002/f8rjH6I0dYNzKBL5ZcI0Fq+Iso9fPbmbjZtonXsm
 rFVlwmDeHl2qs3CyeJ6mnkR/ep/o0Imbn6E8rbUVTkJLO1vFoCOsQB0KIPlh+wZL4qk7vy6c7BB
 PjiXSdw4inwUWfEnqZ2HbKOY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 699eea163bfa01d6;
	Tue, 15 Dec 2026 10:29:53 +0000
X-Mizu-Trace-ID: 699eea163bfa01d6
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Subject: [PATCH 0/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
Date: Tue, 15 Dec 2026 18:29:36 +0800
Message-Id: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqEMAxA4atI1gZs5wf1KuLC1NTJgFZSHQTx7
 nZ0+S3e2yGyCkeosx2UfxIlTAkmz8B9umlglD4ZbGHfxhYV0hN9UBx59D26QcM6Y0nEj1dJnSE
 HqZyVvWzXtWlvx5W+7Jb/Co7jBDUaOSJ3AAAA
X-Change-ID: 20261209-b4-for-memfd-cgroup-8bbe358ba1bc
To: Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, 
 Dave Airlie <airlied@redhat.com>
Cc: hongfu.li@linux.dev, dri-devel@lists.freedesktop.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797330584; l=2415;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=svldUaFL1/ZAuZXbgz99vfdemgOYBfKBFGFjOpDBJpc=;
 b=LvP7K/OubV3Apvxxob84afotU1yIScO4PaDW5FzHV4krCZDHNDdu43HlGy/2xKHqWOo15/7Sa
 nSCWh6nkZA7DDfuLvAMkjBBBPs3NBUvOeS0Bktfe8iVjjBvdzdhszGK
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Stat-Signature: s1dhqhszwn87qc9s3pt9qfxrbsgqzyhb
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4626E8000C
X-HE-Tag: 1797330596-831626
X-HE-Meta: U2FsdGVkX19Zj9JVe+kinzyhI87Nk8oQSNnWoTO2wuPaaxX+o+yoeOnT4q6Rd/KYW2L9zcR5754UiJsWvtQhTr4ggLeqFw8Z8bCfOwokx3HigDimhHzMKCXYj9M2+Dm0liU69ZMj2ECXBaCbyEIQDUGFDbYDHBywPANabtYJsw3LBMIUSgbUuWZlW1oYjUZmTvBnsWoG280xE+nMBNt9iFRc1m8qkz/1mxymdD1EKpEptrAMgtwJ2zrzwMqexB/Ia99KWeQkt4cRVYJtLfRreXmgZJaHv6RVviMSnoNwKJfXBH//VwBJBI+JIhTCrOTwFT7FLvl/MmYMA4pMFTD1V9TFpVVlxcNLvjr7n3UtcqjST5yqu6bWvsSfuv5Tg6OZmAFAM2WTEUB5VQSm0fQujnnR+3myvmWhT1m+40Layut+YKadWfOJbfpgp6J9f3Mw2hmkVrLfOPfSLDN4k011ZPCB2svUkXDZDmPCiUA8/OXgJstr8Fn0U7z9UlpOeD54VU0p0Q7pQaeLBaRM4LcLI9C5b6/agQfyukCgJk9pOWkgRK2fx5Pe9Bm5eoiP59PNjMXZ3U/od3w1yo4Twb5kamVQy8Joscf49Qjf9MRrO7tzcitg+xMtK5mVXygWbJIjFgguX8TqSkpcK1CKrRYunLtwWlCq7MoU5bzcVwGoh9+Ixj0hX8wSZcuwFgvaf40xCFGhPjErYVLm5srVX9bixUFRI8Aezteb8HHzHcXk6VRlUkzMcalQQsoN7uvm75+BIJRrtLJE7VEFcwvY39WFUtDOYBTbh8uGDkrgmr6E7LrRAPMbTaFMf3xMRdHoHWNlL3QgHko1YPUYikcxerJId9XmoXN5Id1nKrcW3kuS1yO2GeT5jCNuZLNAvjaGaCPd3zA/fZfKwr0bWQYkIVsCRBdssc226HnasimW3fe6lOIx4ejIhVvNBCuyjy0eK0B1CV/lsqgpKvlwL/XPlxw
 CwexepkL
 bwnENszLYwENXKeoVAZt9ylhjh7FBOHvkN2ATrhrA56vSTOLP9CuF2FIoX85bQC2fcvt29EZhZ8n4H977yswRiI7YZzNFyz9n6RU1aCo7KNlPW/DpQqKgIet9fvYK/rxnbcM6+3CNGXAwVKn4+98NzoykjZjzXYXhLEZbrxdUGe3ebBcuTIvHTbP7xpfDdx1dNaMIMu9qeNSE7JRNk6cB667Qaw17oVn3BH+atDOEXppRCV1rLYZYbV7+b5Cr/O/D/rZdT2uo67HvGhFzwPFAsE7Sm8CjdTQZlWPcGXHI8YULQyJzbFh4G58FQQdAGWYRwYVoZVgpn4ug/6C58WiBenZInwaKNum2Ta7cQKzvT8AiZH8GfUKzDN54J+Gjtvn5onIghOf+eDEVFyx+gpfPP9bX57S94K062cCP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
IOAS has no iommu_domain attached. An IOAS that only serves emulated-IOMMU
devices, such as an mdev, has no such domain, so the first access can come
from a kernel thread instead, for example vfio_dma_rw() in the i915 GVT-g
worker.

memfd_alloc_folio() then allocates the missing folios, and the hugetlb
reservation and folio charges resolve their target cgroups from
current->mm. For a kernel thread current->mm is NULL, so the memcg charge
lands in root_mem_cgroup and the hugetlb cgroup charge in the worker's own
hugetlb cgroup (usually root), instead of the mapping owner's cgroups. A
process confined to a hugetlb or memory cgroup can then bypass
hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.

The series makes the folio charges use the mm that owns the mapping:

Patch 1: passes iopt_pages->source_mm down to the hugetlb reservation
and folio charges.

Patch 2: charges shmem-backed memfd folios to the memcg of the mapping
owner's mm, using a set_active_memcg() scope.

Patch 3: falls back to the root hugetlb cgroup when the mm has no owner,
like get_mem_cgroup_from_mm().

The problem was reproduced with a hugetlb memfd that is sized by
ftruncate() but left unpopulated, mapped with IOMMU_IOAS_MAP_FILE into an
IOAS with no iommu_domain. A small test module attached an iommufd access
and called iommufd_access_rw() from a kernel thread.

---
Hongfu Li (3):
      iommufd: charge memfd folios to the mapping owner's cgroups
      mm/memfd: charge shmem memfd folios to the mapping owner
      mm/hugetlb_cgroup: fall back to root when the mm has no owner

 drivers/dma-buf/udmabuf.c     |  3 ++-
 drivers/iommu/iommufd/pages.c |  9 +++++----
 fs/hugetlbfs/inode.c          |  4 ++--
 include/linux/hugetlb.h       |  9 ++++++---
 include/linux/memfd.h         |  9 +++++++--
 include/linux/mm.h            |  4 ++--
 mm/gup.c                      |  7 ++++---
 mm/hugetlb.c                  |  9 +++++----
 mm/hugetlb_cgroup.c           |  7 +------
 mm/memfd.c                    | 22 +++++++++++++++++-----
 mm/memfd_luo.c                |  4 ++--
 11 files changed, 53 insertions(+), 34 deletions(-)
---
base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
change-id: 20261209-b4-for-memfd-cgroup-8bbe358ba1bc

Best regards,
--  
Hongfu Li <lihongfu@kylinos.cn>


