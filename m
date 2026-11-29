Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56B8D606A327
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+3l4mg1
Received: by kanga.kvack.org (Postfix)
	id 761236B05D0; Sun, 29 Nov 2026 05:13:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 711876B05D1; Sun, 29 Nov 2026 05:13:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 601626B05D2; Sun, 29 Nov 2026 05:13:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2D8BE6B05D0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:13:19 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id AD6BF1C3EC0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:13:18 +0000 (UTC)
X-FDA: 85487744076.04.D073A24
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id E8256120005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:13:16 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b+3l4mg1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947197;
	b=zhvcff+G0nMm5Nzv6ulx3LgoiLClhegedjHcn64UHNTn8S4XRGJz+sdPtX3j1u2GS08GpR
	6MFfGVhdUujUATuaZsYwDiQpAu6U1MMFzjH+aWLEfNOvzNdSKZd4AABYpqgoT0lVWxINac
	OGMvHujASp3Z7kZQaaiK2ggWCKcqf9w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947197;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lhyTgs/C2vqFHqH68iAOPo5LmGKMUoZK0V3XXkRaDBQ=;
	b=DFSZd/jyT3sSymEqG1kMWInaxRLMDY/UKkl3GXCjLd8ZdI0STDsN7R2eLkDnave73cME90
	EORqYperpNoClM98gSDvTD5OCLAacN2bjxDJamZsP4PWISGDemqWHvrCQDpAlmn0o6geFf
	p2WQwEmJONthzCC4IleiJyCzx/SCzyM=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b+3l4mg1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3620342344;
	Sun, 29 Nov 2026 10:13:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533C11F0089A;
	Sun, 29 Nov 2026 10:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947196;
	bh=lhyTgs/C2vqFHqH68iAOPo5LmGKMUoZK0V3XXkRaDBQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=b+3l4mg1C/z5lwanRTJeQkD96QfDJw3j9jFdL0Ip0rx30lbHqiYl/TXoLh+ffIYU1
	 sMm3cGXJA8qtQ117Ws/2Ya7bnDFVkN2CTYbwkKNzCzq/M7mUb+YGPBq4ViuTUevPoj
	 dOuECGzrqqou8CyD3OGcdA7oj4F2HPB4dQisGhhFQT6haVBQRSvAcpWrsUqfXj9Z9b
	 D4X+ZRu7jOpVm3PMtUW9bECa+A9LZbNGXXByViKHaIFIUa43BXOTJDbFlJxJRRfH5A
	 PyDLXO45FkmZ5gsWKQ3a6p4AYvCsZsRCgRlPeM2E0mDqfZPoB5SqG7ug+1jDbvyHnL
	 SbMZuJm8CwAAw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:51 +0100
Subject: [PATCH 20/32] mm/migrate_device: don't collect secretmem pages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-20-f66094116801@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2025; i=david@kernel.org;
 h=from:subject:message-id; bh=3jqtcM0SeQ8dvg8nBeJ0cO9lIPeX2oSVMc3OqLS4Z7o=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+pyTjVXnnMu4cbmq0b+J8Tm78iVcN9981Woh7Cd5
 bYwGYdHHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEyEaT/Df59uk18z2yznyArn
 336s4fnbSG5e6YEL0f7KzJ29V8+ERjL8D2I4mmNd/WnzZZNV4Vfj3B+5TNh++J/oiqOWD3z/RAW
 nswMA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: E8256120005
X-Stat-Signature: bbebcsn71kq3daf8ot6xqp1uhkcsnxzy
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795947196-105231
X-HE-Meta: U2FsdGVkX1/IIokk/3uArIOo8ryc1xR2OvytW+ycqwK6Y4n34bg7Fgx6n4HAs/WKd/AFGTxuhIWxURzupoguruI3oHw6dmosLUGkMUTt93mlbOaVjkdFEe9HerHUfd9Ry4kgZDXsz+xeQHn0Ja6X5gJNDadLfXehL+PI5SiohvfHFq7jPHfW8p87FzYPS1/AG0NiBjwlwddo4P/ygZ62D6ht4Zruz4wA357yRIpj+MqDz7/Lfl+ohhpCUVYn4HmCIqONT32GqDYp7TjpquVrcmRMK+eT9dSEOVoH1tnN4u+XR5a8XDRpQc1iGoSHTEZ3znrKllnChEDospep8Fqvn89WwjZOqUOj1OIOmYxEcHsZ5634FnbzOXIM7qoUh1wScO7crCdU6lqNJVMfhqXN7Wh/Jmmr1RxradzYWRz9bgzf2LCx67t9loo8GtaWsgZD8BWMpRJJC3z8pwNnSfyKBud5kmwQ367D/xe35rHaGInDJoCYyR9ES/szik4Z5Y4BB+iOpQc78al+FhaRbNzsBldvlHYivPi6WyXJ7GQuBSeEI8CvSIq3Enpk8lfuhRWT1RNAhrFSYIyliJwi8jYQfQROeC2qchdZ41Lzj/tacfA2mWa8BaxFhjAA5306HpqFQyQmOyy6jHIXatfLENo7IG7nX+fqB8HcJ2YcoDljMxZvT7ttoZ2+Dv4G5hkBRjc/Rt4sD3SHmFrEQRKRqu4wh+KqijF/CPwxqn6eTnqpn2thr1A4mGsjOZx0dCOWDSulO6jhuFz+zIVNy5RlWS5TKNgfPlr5/eoG1lAJc14IcnQe2NeuO0AgadKuYbjvA1tKMfSP/uz7OlGva38IC4adjUScklG9zh4iFslrTvuwUrTugB1IwIIGTmetJ1LvcmAHFJGf/zZ4zTkTgpnzZYO9fY2CcMoXWkEo2Nq79JX701B842u/rsgUpt9rZkFEUmFV5xZUye8/WbtFT+j+FiA
 HlPXofTo
 c3SOgOAKbecetN/ujy4x5chKGXnAytRDyNzgbIZ+QhBnT61WbB1L7X1yrCH3d4TNJzQDpeLzPAXh0mHb11ni04KRhqZJBMcwPW0KygWhKg/LJkGqRscduDvFThaSkuGEelcLomKImn5OwJR6YM7npT1HGmpFfEn+PXesEwUgE4R5CCxP2dOPPeg8zH+SSYgn5JPVV6GQMTUHDml0G13SjVYxkc9eaALGg+P4ip2+8Q30YlYoEMNKX0gScY/e6MJBryg/aoVH1aOCChhVqSRM25GkrSdRpMqx7dy4Tg+8YM+ITBSL8ckTi5U6WC+B5XzsHIfTaSPoArYpZFqpxKqVZbBi5fZ+lC40mR1VIqfUpsiP9FtIdT83LGxe1uEgl5OiBvNVSi/RJJsuWZdgnTtWZZrQU3ZZCQgrtYfG8dt9r4r2mp0lciWwiUvmxT6JnZcKjhjvdUfUNVw/6vEiCAmVnmtsMCV4TaZn8zt5SE09iUND/mpdFbaPPwC5dpkbVyFirPH5TrpFk2qc7PWJSPe2MPaScuN7kllcSJSGmcHr9JCbbfXRVBlFCcR8iPku12epIquHomP8zYplj8V8moAOJcLBWj0z+ZS1Z0C1VwiqnDtUuXhbnDUZMYD5HVQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

secretmem folios are removed from the directmap. GUP refuses secretmem
VMAs for that reason, but migrate_vma_setup() hands out secretmem folios
to drivers.

Consequently, drivers that are not aware of this might access these
folios through the directmap, resulting in a kernel page fault. For
example, test_hmm copies the folio content using copy_highpage(), and
nouveau and amdkfd use dma_map_page(), where swiotlb bounce buffering
reads the folio through the directmap.

Note that migrate_vma_pages() refuses to migrate file folios to device
memory, but only after the driver already copied the folio content.

Let's fix it by not collecting secretmem folios in migrate_vma_setup(),
just like GUP refuses them.

This has low urgency, as it requires a driver to migrate secretmem to
device memory.

Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust description and comment ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index a953e7acbea61..4d1b2067b60aa 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -13,6 +13,7 @@
 #include <linux/oom.h>
 #include <linux/pagewalk.h>
 #include <linux/rmap.h>
+#include <linux/secretmem.h>
 #include <linux/leafops.h>
 #include <linux/pgalloc.h>
 #include <asm/tlbflush.h>
@@ -244,6 +245,13 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
 	struct folio *fault_folio;
 	pte_t *ptep;
 
+	/*
+	 * secretmem folios have no directmap and drivers are not aware of
+	 * that; don't collect them, just like GUP refuses them.
+	 */
+	if (vma_is_secretmem(vma))
+		return migrate_vma_collect_skip(start, end, walk);
+
 again:
 	/* The fault page is in another folio once its folio has been split */
 	fault_folio = migrate->fault_page ?

-- 
2.56.1


