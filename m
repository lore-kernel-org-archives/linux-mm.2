Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE4C1606A334
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABjTyt4H
Received: by kanga.kvack.org (Postfix)
	id BC97D6B05CB; Fri,  4 Dec 2026 07:55:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA0F66B05CC; Fri,  4 Dec 2026 07:55:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A90666B05CD; Fri,  4 Dec 2026 07:55:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7B5726B05CB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:55:05 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0C2E8803CF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:55:05 +0000 (UTC)
X-FDA: 85506295770.14.C7C788D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 51FE61C0004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:55:03 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ABjTyt4H;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388903;
	b=7zDCYAqpya5ezV0VX0FyUY9DILrDYsHu71XUW7ev+PaEHhUuF7Sc7OQvN5h0OUhkBmv+vX
	bkXK8D4zMaeBGWtQ6r+GfnQwRBH4nKJ1KbV+LfTgNGrsE9zexDsY43cAhfcDCI0nbx2Y+j
	mAkJclzm2XMv2YMq+lfESswJSpSL5xg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388903;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/QIopRIy07+3nzQC1J55pkzAYQg7bu+2EOAwxm9ADEg=;
	b=HWbz9lTBgrq9aZIPf+B8ulTXEuBKKN1u8mfBo9MEb67g8Kk/AEQZVzoKtMb8oSeGmSULnk
	JT92ks1zYaXQ8g4hAqchBhAy75VJgyVN116L4jQS3VCf1CzYlZ17+EMLkLRHYEFgD3eIdj
	Oo1w5KMCLi6cUBLh2Pwa1kK8T6BqHGQ=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ABjTyt4H;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E2FF0633A7;
	Fri,  4 Dec 2026 12:55:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1FF81F000C2;
	Fri,  4 Dec 2026 12:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388902;
	bh=/QIopRIy07+3nzQC1J55pkzAYQg7bu+2EOAwxm9ADEg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ABjTyt4HfSc4fzGIjeVAAVC/374m2/uT2LfAbA7DO/rs51sNH7jxC8ysijuokxT4C
	 U1jbzmcbKOIuyrZXMUB1y4noWT4na/qHTDHoB3i9jk8AJbXU7ECKpGmtiO+uUEhKr6
	 tQ2mITBQXTyzTGNWUvLeeNreq+IXZ6kaRgMaxLmDCpy5hQD4CMgQnVXWMTkXwDOUGu
	 SqPKFHYZ2efG/aJLr/cReshV5z0tjkJAy4mzLFAh0hc/IE/rKOqm9I+gvzTuJnBz5T
	 ZC/w/zf1elXpV1kewBVkLBeNYg6U0wC+O6ByYy1AA3S2bb+eDu5ipr5/hiND7bnv56
	 0kyxxOIqt8xbw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:06 +0100
Subject: [PATCH v2 15/31] mm/huge_memory: don't map huge PFN entries if the
 arch restricts PFNs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-15-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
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
 Chris Mason <mason@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2839; i=david@kernel.org;
 h=from:subject:message-id; bh=HdZ/4HTpC+H9a8M8CPAMGcpmHCJ4r49a1h7Se/NDL+g=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv3/pyDDUekpKsxRcqJGNIHdIH/fz2lT+T8uXmZ64
 fFKmYNLOkpZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjIBWWG/15POsw5JezV7vYu
 iuvKW+jXYDlt+6x7FwpV79qw6NRvP8jwh9/D/Kn8FSexjsYAaQ5bhlapSZMOlSb+Zudx5VUxmBH
 BDgA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 51FE61C0004
X-Stat-Signature: 4ghfj6od3niocx7c9shcj46qie458eq3
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796388903-598535
X-HE-Meta: U2FsdGVkX19FGYTRR3nxgE7cPTqArbZWa1vuzwJdOL1DmXbdRkQnp45JJHbimCkVWWIEZ4Q2N7WatqDGuRGxov9m3+XzrQIgYmqG4iVzmXuLo6zTBYduLYwO1/85pWJblY14VJE4RhQhKIdtG0Kp03XC1jELeHvd0S3kZHal5PjCrohrxU5Ro3wthyKr0kpbrMDi9SymArZhk5zyDsrh3MOUKlXdyzFLkLqRcaDMrZx9dolAxuiDyUFGfcst4TlntDI8Z5i4l/LpLGnY15r79R+MsC1BSvGNf/RsHbdj0AHbudy++84YakQKUbaV0TGMUvedQRXbWtpeI69JiDlK4Y63bUes5nRMTUM4uD2VYuyE5x2RawJFGYZaoOy97L2JlNnx4rFFVFFaPB3pyoMS0F6FKQuQms7FcgJRO6j+3OF12Me5oNBRtBmoq5n1GJxnHWSaik7l9YcvXyaVQzSMzVcGJ2ZtESidrZH8Zjd/mu1cqUKm0ikqY6v8HcLUUN8NKC53n0pm3wUFYdW2WjF/h943klx0DLX7FA/BWker57bIjjO+ayFWNkoiY7QBDr9Qxz88JEP4K+VFqC4VAYtFu10Gr5Q5PtVEgHn4ySTFhRy9h1kIs+iEmT6WF2V6ZzU9ve4udBYgmX0ixHoWWkkWcRw177E9GGZHKsZ5O8sPjO9kOD/AZGrThJ8iYT1WDy80xnK5G6UWIyYJxsvdsP6dvDJ/tcOY0U4MVIfHmElIpwXV62sclPpCGx17WxgJR3cpaiNeb9k8BuVzSucosV4EB/K/ZauIiecRUMUIskOHh1rHtYEbTWu/IZEShmbUg7SENkkfzRsUaykPTRAshfCEkNWOOL9Bmc6QOSNaaShpiIt2br48MZPGN/KFGYWSe1NKlbEg1qmwgxzpVPVr5EGRSoRRqqDh5txGV2Xkzn1Ey6N8pveKBcEiXMc7OhLBVuhi/IiIMQD99py9zTMI0D0
 UKNRTGOg
 B94T58gLaHx3Jjdvr8TtxkUwyzI72BfzdCq768TQlKe4UIEfjkShO4akH7vQhtJp/e2uqJ6ByGSs7Q4uwP4uJGGTYYdZp9XmCXZ5+Brqr014Vq2MlBBk2itprU0D16/yI5ONztKJWPplbJ+MYP6FbNdiVu99grUGTwWrNKwmJdoVu9RqntMAPrNeuZc6XQpX+zLqQ9VHoenXgHy16954am60Pk4GFUY1WiY71dWFTg6dblmlgghBgDGvr/gGzDgDJVsxoiYbiDN8K0kYMtHo9ufm6azygUqo6oN8S7KtIoNuvVl2sC4WX8/GL5h9nAO49T96S7L3uy47HPMu4K/i6arY78VMkK8VZwd00UMvl+54y9QVsPtU7b8xBdsEExeBIIF8yzZRFv3zLrU2CiLmO/HPBNtU6OsHsWhvAsTFYPpu2IRAg33ICeLcbAonlR8jHpxgVRjTW9sAaggi0/ZdTyDnMdkH9rielZk/0A4ZGCJsooaIcF+0SL5qg+EpNMAk3Oa4gJzgU4RCGVBGmkt5fIH4L1MBkfY9PjrQnNPSk/PnWw5ci2dyOoU/UffvaK2ccNufn4GX5o3K+3YygKaR8CStF5DgSCi/hpGnFurZ3noWK6ZI=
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
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/huge_memory.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 2c6dea7ac8354..1b8e90624299d 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1736,6 +1736,13 @@ vm_fault_t vmf_insert_pfn_pmd(struct vm_fault *vmf, unsigned long pfn,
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
@@ -1852,6 +1859,13 @@ vm_fault_t vmf_insert_pfn_pud(struct vm_fault *vmf, unsigned long pfn,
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


