Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 455DB606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oMOx+bqo
Received: by kanga.kvack.org (Postfix)
	id 627CC6B05B2; Fri,  4 Dec 2026 07:56:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5FEF76B05B3; Fri,  4 Dec 2026 07:56:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 515896B05D5; Fri,  4 Dec 2026 07:56:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E40876B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:56:36 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 68CF2C03CB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:56:36 +0000 (UTC)
X-FDA: 85506299592.27.8B4F1D8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 98F9C14000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:56:34 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oMOx+bqo;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388994;
	b=cvqgGqQy+fF8Fj9g4IMWix4kfKH02q7wfmPuIHiBv+zwdv9QUbZops9PVS9Rss3/M8Ag+C
	Qb2LHD8GyoK0RayqP7Wtu2WBM73PZLoOIfMO2XktVsKvO6gPlb4svaUo767BsOvRfOJqHq
	yBbwN477fnKcuiDnvwcfalwGnghrdNg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388994;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hNFltnq0Cknu++IEBEF9ea9f1ppuqGfULZ8sgAD/9bo=;
	b=flArnp08heqEJ9qiayofeR7IDru/3z2WZ42gEPgfG9mizPPlHbLNi8r3YYud8OSMmopIWn
	vdAXqKUc36e+FODx/DKUSgfKeJdX/0mCAp3lgBO1+APAsdImhX4QKCnOml9VdevK//hXTy
	6wAbCjeRW6MyhE5wsyKpIFbHNoH42uk=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oMOx+bqo;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1C4CB6246F;
	Fri,  4 Dec 2026 12:56:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6050F1F000C2;
	Fri,  4 Dec 2026 12:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388993;
	bh=hNFltnq0Cknu++IEBEF9ea9f1ppuqGfULZ8sgAD/9bo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oMOx+bqoQjyvLkocqMfq4z+CsbwMTBV+Sfb2/VWT/SUB79Btn0u4CvXxhHiz73B1n
	 F+dZ9rAwEGvPMPyBPTMfEAqQYGM9QszNDSWAU+EH1j3lI9aoG0WuvZnh97Yjs0mRjw
	 TOSl4j4+evhf5NvmT5smWk4Qz5vm6PJMImI0BO2wjtC/9xkx7CDu4BOZd+Jwl8MwMm
	 XvP5pJzghSMHIidIbgcxF+a5H7RZ9tWgK8lcD2c581nAIW8prJtWuzvzNSY3ES0ogI
	 8SZHSwTZQh4mUf4N35k7YHoL3jANYgXQrohOGfzpMaqgp2cRUQeY0mhoMkwgbPMKXM
	 slhShN+azpGPw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:11 +0100
Subject: [PATCH v2 20/31] mm/migrate_device: don't collect secretmem pages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-20-9aad65727632@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2045; i=david@kernel.org;
 h=from:subject:message-id; bh=oo3w6WcYtOviFIITV8ze9dDQqLgMVpShuxjHXi9m9RI=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtjO8Orznt28Ky76pH4xy+WJ8v0xP4Zot9FAqMmDLR
 KVCs/3+HaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEwk5iPDb1Y928u35JnbLxZd
 kGu9uMd/+dXCdhdVT68/C+/JGaY/u8Dwv+CWXLvu7Vc64pz3CjxOXni+TSTg1I7f+inVsSUZZ3p
 XMQMA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 98F9C14000B
X-Rspam-User:
X-Stat-Signature: 91jyfc1xauuwdaadmzanxbnbous6gt14
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796388994-75543
X-HE-Meta: U2FsdGVkX18I+CSrnEaUpLXn7l4f1MpcSlzunshhFQb9UAh2fxb2i38HiLwM1idRWXJEL29y8564g4CqBM4WnriSFF+T3uph+brEmPayPDm3ic8331kRbQ3c4Zq9OfSRJfsh/tBlAzixZiIMZrBNkDaMe9uxbWXCjl+bWUKbcCZo1PHJkzSgeVOKeYhrustTkWIR7e02enj1minojeDP/g52Fh1aP/AmrE19ERJI+k3RcW85DetH6Z64XmeWie+QYOe9YfR48XDhE1SjinZskcTr/GFJltKtsY5LVNgwnlUpd6sJDuD0q2lLianHdOMm9+DcumOOxbvN3q4L5XEeCujUrzdhBvfYuEBVTKww8GufWRltRd+J90ubyjLPEmsk/bhaGddoJ36x0goKlVIKYAEpX2SMxqQIsWzQoR/T5GvkPJF2rfMuKO+OcovhzBGy4/kI7atRmnXEq0CvYooc3eGRHxhB2Jju45/3mNj7GOm8UmEPHWZShY1OP0vIchf11EZ4B2hX9FGw+EROGOpEvsSVg/UFE6hqkDnFxEgLqYhZgEFNb4ZfAsIo8pCFKK9J2ta2DjmIqluL8oW3gS+mVfXl4jsEipHe2tkLdME3YjhzEu/CLqpd9QU3EETcQBcBrrLNRMiEEMyh6YYrF3ZdLzNjtNqVCz0eZFajbaqXiTNDdJjEdMuH+o/CgP2ab6kzzkbCiNjIxZhZ4Mdz3A8Deu/22fNu6LS+P2J7Ki7SE13kOgFUeHCgluxw64qHaTZZWZbJTW67dZ7NYutgamna1lWRCheF07CORfHhcwoaq07NOsR9B9O4D/0tD6qEZ+aLGweXcScszFx6OjZXaQq8tLqrYsRLibFzc/E+1yS1PXAuds2SVZv2qnWklv4j+fuD6DaChwEXJxcykBE2TgUF+/WZrsgNP1UxvEV++RZq25fLvkNnnjSYXy7imWQhzpGVVa/AlCc5gg/Hma30LTO
 eALxdz17
 Jn3V1QmvZkrPVnB6AogyYzj5ajwPl5GV6UV7oG6CzNPfB7MQPZ2jJiWPEAlOg3JIIvvja4BcWbXuGEGkddyYK8y90rZo9dYRCWXFHmTU04uDnpV/pAycHqd2F4yrHe0joWf6SEBJgpExZHCQC4h9dx9XUBF7THZoXNiJcLLSsdlypj+ORBWYT1JEdPxNhKHt7CR2XepxfAYooj2ajuv5qM7d0qVUbF7BvLunU5xoCJF9zVzBviLTVHzVpPIYjBSHoOVS5aCmSuNoO9e1thGaNPQvljkme+/wyrmuPoSdqOnA7wFheoMUn93xqnrwMB+19wG9bLj0cwYAbyKWi1OFgOrUYgR/rH5TAh9yBTZp9udC6hJKunJkFbPK5nBJmPcvPCR44yIeB1jiUaAYQw79ZoanW0FDMF57Hd0ZoM+UqmOcXCKC0iYCsQ5SELBIQYxy4rT4OkAOOeME72C4+RxOQobGTOrT7yiJeA22C2dTBSr7yoqYlm0AC31R8OkyC4HSldNAONk6PSeEQPcL5q4PXhY6I/9rxtwx4VmUlIzQXwB+yAqJm2XvSbu39fmigx34qmEw+5tKci4JMfc7AOv5KHcKd95JSH007NWeRm7QDUHxydXMwC49ItTWsVUen87Ipx28ywVB77W/v/bY0vY9kC1YV3w==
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

Let's fix it by refusing secretmem VMAs in migrate_vma_setup(), just
like GUP refuses them.

This has low urgency, as it requires a driver to migrate secretmem to
device memory.

Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust description and comment ]
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index a953e7acbea61..578a4419bb083 100644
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
@@ -772,6 +773,9 @@ int migrate_vma_setup(struct migrate_vma *args)
 		return -EINVAL;
 	if (vma_test_single_mask(vma, VMA_SHADOW_STACK))
 		return -EINVAL;
+	/* secretmem folios have no directmap; GUP refuses them as well. */
+	if (vma_is_secretmem(args->vma))
+		return -EINVAL;
 	if (nr_pages <= 0)
 		return -EINVAL;
 	if (args->start < vma->vm_start || args->start >= vma->vm_end)

-- 
2.56.1


