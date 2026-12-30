Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 176A7606A68D
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2IqnnBn
Received: by kanga.kvack.org (Postfix)
	id 650A86B05E8; Wed, 30 Dec 2026 14:47:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 627B86B05E9; Wed, 30 Dec 2026 14:47:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53EC06B05EB; Wed, 30 Dec 2026 14:47:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 207196B05E8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:47:58 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B1F0740710
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:46:41 +0000 (UTC)
X-FDA: 85601681802.21.D125034
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 1EB1E80016
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:46:39 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W2IqnnBn;
	spf=pass (imf02.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660000;
	b=Vt0XTXSfEv5JkL04+nkEyUb7J2H9ehqMUXBKhBzm8lM03RD3uSnTYf0toX90K8dTHs+D4o
	VNoNrMypmzbJX8mVQE/sVqj4oQ2s0QY8iCXSNWrehz8M8WQeKK90kIzeq7GPzh1rM4M/WZ
	qm1MnZ43rVmu55Gzg1cKVXeqDrOcc6U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660000;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Zo1Q1cB6ivG+IpISKogpF39cZX8+neW4ZcgEnM2Ar/I=;
	b=aB5JyA4u8uiwrLq4qM7OuxxUIzFxoJH4uEsT2L6arEiVNA/x6aLqrChEpYuXWt224h0fMo
	qaoi+M5Ch6ETo8CHVpWoH8oFJWiJJkZCFctZfAvgY3HqbEfXIi3BtOhF93EiwbSR4CUYA0
	fA4pY/9efirZ8Rh3Dplly8hPY3E5B+s=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W2IqnnBn;
	spf=pass (imf02.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 69DA343DF4;
	Wed, 30 Dec 2026 19:46:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B3F61F000E4;
	Wed, 30 Dec 2026 19:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659999;
	bh=Zo1Q1cB6ivG+IpISKogpF39cZX8+neW4ZcgEnM2Ar/I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=W2IqnnBnnhfYOvYG+nF55oOzCcar23WQwYGjf/M62LOkpiXZ+bMIsyBeEel69EX+S
	 7NVcmSefpsXopcQHiN4kEkSweZgABDoq/7C5nRXV3RHG+w14+JvEJ93QLyf/hF/iuc
	 87F4dN8BvoxEEqqHJfEas4sQhdKANdklqcUsgt5g1uCfkTElJLHVgIF9RVCmrhN4Z9
	 sEBS751IBuFv0PCxYNHsIWds/yhhIdQjN1LobpeXIYBfe6UW+KswShR9tjzYkgodVE
	 B1uywrVc1EQjjS2DofYfodkDCF7GCmvJ66Nu+Uidan326bFWiFX6l2uIZzhboMbTJA
	 EkFLDncaTrNhw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:37 +0200
Subject: [PATCH 23/39] mm/memory: don't export vm_insert_pages() to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-23-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: 6dpbo3asff41mzqd5776oeu49i7fqqo1
X-Rspam-User:
X-Rspamd-Queue-Id: 1EB1E80016
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798659999-563236
X-HE-Meta: U2FsdGVkX1+yUU167XZ8tEr1MpLa9A2zZP3bTYiTaXgMDGBWyfBQBeJaGsopkJnu8fTdrikBTwJMX3kjFsIEfLKMiN3kmxU00e5V44NQ3nhUNMvp1HYTR54e8PDF9X1R2upyiC2gSb1Kc2s3F525EBGyiNygx0r5nabVd1IU2DAGNepkbJ7TNthLxizFJyaI6s+YmaalQ/L6qbfi9jmQKFBepVc7gTu4Y41GHRcn6gocQlh2Mlgco0ftgecj4aW0KYAXV5JVd8VcA/S5OO4kgworrbh0RUWF5zlHexPaCKSZPsRdyfFDXgledK6fF3wxvnxr36siNv6AESldI97dHSiq3DNiVM9vjGq9DcdEKbju63HF+5QtFZ05AONirsdmb+Yu1b03b6IA18FpBIkL1rFy8UIfkVLVfFgoADIZ6Kz4j0KbNjvQPMUyl1ECXSzX7pzTVG9B3W9nxyO8ecB3vGKGCYa5EzMVtRFjgW9JtULxbUYYPnBThPyoeDesaKDx01XHGEe0xsCu2Lk9Wad7mVcZyzlf5+L8Mmt/c21b1nLbBqsJ/AOznplLej0UVqa0t+62XPaUgct50e5I0Bn5KvxL7/W6zizXl/rI3u6yS4NcEN5k1TW6l3jb5JGvdWRB4WgNeD/zc5u5dS1it5PfYIU/TRj+ijYsKddbLPB3zbi443HTyufoAfBABKTcBCGPFmgC3xjLR0b5sSeJzKZ9YJ8g3Ie5xrvSQBCp9FneXTlsfnDxyHmsfBPwlH5RG88Zftmbs+4AYOb/u426GPbKBPxu1uObHr3Esf1GUwL0pzyddm3uYTVK3pHlDUJpsB2GmvWgQUra8lqUgvKmak20wExt3goarvyQSmjrCaeuaFcNPyHs+qFPLbLqXhSMmpKUxgsi65hJp4OhK0sF3yARzQfUVopG95IebSesKoQkLRggn5C8Rl29cvBLIX77ApQpvfftwSpG3Uv3tS16yWM
 R1lETQ4W
 vc+IckvUH+D41qCb5uPBXcd4c9lN9trNedcbaKZwDiMgMAcuofOHDNXq95e3/a162pzqnCL/Pa1YP9is6q6dYbvrCOvpXOpwfci7af59Jq1ElH7AXtCoyqfENXcHSigWwZwqIGQByKaLhlUn7Hi9cVNGqjOaCSWA0MytYxksFkgVrbdAEymvHQPApJxpVxvwiZER6ZPrSrv1UItrfXdw5ZF1Biu+X3FN1UhSgJPHSgl1IG7dfjTPgS8u3bqP4IcWvrPROLaM7mVueVC/xUXIIaYpCGXuBzUPtp3dBApI6IBfxt5jXUajVm2PROym7UWtzs6KbF1DuPz26ou1TePUE4QFzszyeNU0Wlsf3MA8ODN1kDYtdzSA11lnknWarkrRM5V7W1GfrZ7DspsTe/ExRbu3uKTMTzhR7jd980S8ar5xmBykV4arrntZ9HAUB+qPcERzM9Qx5GhYDWTmYtaFX0YclqhpYG3Z3BtvDYnZpEexm80X5jOipEI5SyefMqoo2/Pnh9QssygIhKDOBE9ZJwGIFnbca1XRr2b3c3j9Gw6Oh8cSCUwmYpoABcs1ksZeiKsCcF5LNgREBF06iaK+443CtFg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AMD XDNA driver was the last modular user of vm_insert_pages(). It
switched to remapping buffer-object pages in commit e32e83a6c5ec0
("accel/amdxdna: Remap BO pages instead of using vm_insert_pages").

Drop the export from both the MMU and NOMMU implementations.

Remove EXPORT_SYMBOL(vm_insert_pages).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/memory.c | 1 -
 mm/nommu.c  | 1 -
 2 files changed, 2 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index 642cc61cc496d..6ed03dc7428c3 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -2673,7 +2673,6 @@ int vm_insert_pages(struct vm_area_struct *vma, unsigned long addr,
 	/* Defer page refcount checking till we're about to map that page. */
 	return insert_pages(vma, addr, pages, num, vma->vm_page_prot);
 }
-EXPORT_SYMBOL(vm_insert_pages);
 
 static void __map_kernel_pages_prepare(struct vm_area_desc *desc)
 {
diff --git a/mm/nommu.c b/mm/nommu.c
index a971c12f27321..0b4de2c93a529 100644
--- a/mm/nommu.c
+++ b/mm/nommu.c
@@ -353,7 +353,6 @@ int vm_insert_pages(struct vm_area_struct *vma, unsigned long addr,
 {
 	return -EINVAL;
 }
-EXPORT_SYMBOL(vm_insert_pages);
 
 int vm_map_pages(struct vm_area_struct *vma, struct page **pages,
 			unsigned long num)

-- 
2.53.0


