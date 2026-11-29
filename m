Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D099606A327
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnEflsql
Received: by kanga.kvack.org (Postfix)
	id B2F596B05C9; Sun, 29 Nov 2026 05:11:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE08E6B05CA; Sun, 29 Nov 2026 05:11:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D02F6B05CB; Sun, 29 Nov 2026 05:11:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7725A6B05C9
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:11:45 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0610714059A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:11:45 +0000 (UTC)
X-FDA: 85487740170.01.AE43BCF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 37CB82000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:11:43 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BnEflsql;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947103;
	b=R7hDMWi4fqmVODp6KYEBm3BcWL84J+MFfJmE2+SVvzeFygNgGo1lDLprAWK7TNl+wolY97
	dZhZg12mqvpiqIGfAJT8qkknv91CfeO7IO+B85umiZlxXFDR5v06pmBekoiDU366pIkLr6
	YGIGK6HZkKl0stLgES1QP6dWTY8MGuQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947103;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A2kY553suwUJl0h0kmuq9QYP5HlDOjFDuihFbcVHU10=;
	b=HJmPkLSkxjHjrwojyfYC0bnjiKiQk+fTx66Qm6Rq9AAKw81od8BjqvL+4NcsUSK8FMvR7q
	nx4dSK4bU3X5dY934tBrl/0YQ3YW+09xNCStp5qHnvD/fwo4Nmo9R0XsxuPztNyns7UJYS
	zT4AIp2X5PwkPYwyCR3t1Lpo2LZrALw=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BnEflsql;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C5E1461290;
	Sun, 29 Nov 2026 10:11:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF3F31F0089B;
	Sun, 29 Nov 2026 10:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947102;
	bh=A2kY553suwUJl0h0kmuq9QYP5HlDOjFDuihFbcVHU10=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BnEflsqlqsoJ7W5N6FCuVXmqKr1y0+i+3x6pmBt1DdEjpKq5EoPZ6VJgTYikSUhn1
	 Vb1lgTD5+4kAz1do2cuSpFY3UTY/bUkn4vlqQde1q2V+PA9GXucPCbe6YaIufq/AKE
	 3GVHcQU9mXuPYqAK9oM/SI+8BsZd+NAO+iO0iLJ/HMJODtD5IZMty5jZEO31tjYbNq
	 1lgA8fSmowtjmWsCE6/ZMFLhYWWTnVFTN79nDuC1Guln0lG1rhQYQlH+s9lkuXyQk6
	 loqYKVc3UR9CtxIzx2X/eOaLV3qc8sxpayZa0XG1yMw+SiswQ3nlWmg23m/KXmS+s2
	 JiZXw18SSvEJw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:46 +0100
Subject: [PATCH 15/32] mm/huge_memory: don't map huge PFN entries if the
 arch restricts PFNs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-15-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2779; i=david@kernel.org;
 h=from:subject:message-id; bh=JXLuyY6j8R74YUHpvUM2EWezeQOl6lWjbPNH5I6VxJ4=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+qk2dyRZlxYk/UsQ+f23qK892178ydPf5DtZxUs5
 tHXztbeUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwESy3jL8ZMy3zjTMOvqu/qlj
 wCEv/rKML48VLUPfWz107mWYXexkz/C/2uPz/OmxLw995b3wks1c+NBj5+3Tr3DoN4gmaixce8K
 FEwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 37CB82000C
X-Stat-Signature: 8guuzpt4iqsh7zqbgzaqce86ibdfk35a
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795947103-145801
X-HE-Meta: U2FsdGVkX1/TgOjQq3r54pxeyJTPYuehkivroPunOwtQLs3UHmw0WhDGwdlhRfAGhIWix/MWrpbnGipDigPa6y/MhMPvG1HA6l3kR2l4IGBcKfnk+iq+3fML+XAdURPMjNvy6IyTfSMwHRaazTjmxGooJNsANBAK9xSa2ffUvAvoR0ZayJo/bRG4zcg/fPdUzM2uK2RkH9AV1x4H2tqdWja0eCqA3NGDQVDaTx7kq7q9BKS+voJiG+USRcu63run1PRK6p0gj6zPHtHyzbcbvhM4opbN9dCBRKRkdRpyd/M2dzZYk1RFoPG/lKHWVOK/omFrzx0Lf6ZsLOuFgfpjyPlbm1n95h2fc6nHeOzExgTMR9ULrl4nu6u5gHx2luz+Z3GeORYBZL7Ov4IVlE10XisrxoTCJ5LDFIEj9UtfnknYc9+MLGv7qQ7hi/7a7YcIyfSd4vYg4Ml+sozg51OiO/2H1+kPTowOR7QSui+6ZtcJLWl5lksTRohTVeMgjInobJiJBGgItpC1vvN77xdVCDuFTOdR7TKA18DJ0OKwIvcHs4WYo9XxvKXXunPceQLWJjll47GJVWQnsG7/kPYf8R9noW4vIgrcHZw9F1zRww7LvkYJUy+eioJTY5KuCfRxruM0WQD1iaSYpJ36GafPxWzIniPfRY3RCSR8D3Fc0s9pYrB10XXauOjHjiK7c0v6WDtwzs2aTZyDfIo5CUywpY3cFze7T2ImDU3ou/Vt5r2OVjdGBm8PlB4rFE+oVnWrEo4qXUqUVFXgxovx16rjJx59Vj9v6pZZjaVGFCTA65pJnhoh00hNFVUhraPB7XJ+GAD4YUwCmVU6TQ03St/5jWyp7QykbOlLJhF0OwzqNfQSkBRgvyp+9hgHfjt7ZvmvlcVJXbg8kxITBZvqYkgxvbX23PXMu+WQoIRQZupskIRaI7jyIHVkMgO2x4PTjN6xvn0DfVUlXA2fRi+In4d
 va4NG7Bd
 ccpOWfw+oZiZ7iqad75C0auYXMdx+o1bODhtP0SIBn3JDfbyiXMgPc34TZSWzkTbpwr2eZXDnPk1g5BZJhPfhBuM2O1Y1e7ZOIgrBHT0bl1RN2i6oqu7hSqxvMbJE3oUbESiLuUbM4SSR5FHAp7ihf/Ii07olW5YCB6tcmtlNstbvlNrqEXNA2OJCLD3mHh6Zqm36AicVDSVvD20mfgLdRwbOLpnSzgNTYI0RoyC7yC41YrclEOQWIki1zBABGFR0Ft5AzKDWam/uK+6YK9Aw49ELVeJRdDKZ5S0nMCduZl3N7orB7Z5XvuTfVyE5sCxJxeyX8Xy91YNO5jjtpKGM9Rw60Y57uHSI8FP2F8BHM77m1Z5BRzl5GVbZqQuaQgoTz4DD199enUvs7iihwRj6LSGiK56/4yd9J17WhNmXewiHZ+g/lfDIsOjvLQpr4Jk1wkUqkLvCrpxOj1T5r2FmxK5JuhCnEo9Hi+5RocdcQvS+6mDX0Ys6n1/8do8WGe+5b2St+GusB/E5TDnBLdPL/5ofIRoT2mBD7L0iBn8sO+C2Az6ea0pgX6E0QE6UZUloAAlHoulTdP1nevJi3M1pExWDEQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

change_huge_pmd() and change_huge_pud() temporarily invalidate huge
entries, for example during mprotect(). The invalidated entry is not
present, but still contains the PFN.

On x86 with L1TF, we invert the PFN of a not-present entry, which for a
PFN at or above l1tf_pfn_limit() points into the lower half of the
physical address space, where RAM might be. That's why
pfn_modify_allowed() forbids such entries for unprivileged users. But
we never check it when mapping huge PFN entries.

This was not a problem as long as only DAX used huge PFN mappings,
where all PFNs have a memory map. But vfio-pci now maps BARs, which can
be at or above the limit, with huge entries.

Consequently, an unprivileged user with access to such a BAR can make us
temporarily create not-present entries that point at RAM, which is what
the L1TF mitigation is supposed to prevent.

Let's fix it by not mapping huge PFN entries at all in
vmf_insert_pfn_pmd() and vmf_insert_pfn_pud() if the architecture
restricts PFN modifications, and fall back to PTEs instead. We clear
PTEs instead of invalidating them when modifying them, and mprotect()
already checks for PROT_NONE PTEs.

This only affects old CPUs that suffer from L1TF; not worth optimizing
for.

This has low urgency, as it requires a CPU affected by L1TF and access
to a vfio-pci device.

Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/huge_memory.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 0b4834f843c73..38b16333d3987 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1732,6 +1732,13 @@ vm_fault_t vmf_insert_pfn_pmd(struct vm_fault *vmf, unsigned long pfn,
 	if (unlikely(is_huge_zero_pfn(pfn)))
 		return VM_FAULT_SIGBUS;
 
+	/*
+	 * Disallow huge mappings if we cannot reliably temporarily invalidate
+	 * them later.
+	 */
+	if (arch_has_pfn_modify_check())
+		return VM_FAULT_FALLBACK;
+
 	pfnmap_setup_cachemode_pfn(pfn, &pgprot);
 
 	return insert_pmd(vma, addr, vmf->pmd, fop, pgprot, write);
@@ -1848,6 +1855,13 @@ vm_fault_t vmf_insert_pfn_pud(struct vm_fault *vmf, unsigned long pfn,
 	VM_WARN_ON_ONCE(vma_test_all(vma, VMA_PFNMAP_BIT, VMA_MIXEDMAP_BIT));
 	VM_WARN_ON_ONCE(vma_test(vma, VMA_PFNMAP_BIT) && vma_is_cow_mapping(vma));
 
+	/*
+	 * Disallow huge mappings if we cannot reliably temporarily invalidate
+	 * them later.
+	 */
+	if (arch_has_pfn_modify_check())
+		return VM_FAULT_FALLBACK;
+
 	pfnmap_setup_cachemode_pfn(pfn, &pgprot);
 
 	return insert_pud(vma, addr, vmf->pud, fop, pgprot, write);

-- 
2.56.1


