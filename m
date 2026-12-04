Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBE95606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0RQlbKq
Received: by kanga.kvack.org (Postfix)
	id 0CD9C6B05C8; Fri,  4 Dec 2026 07:54:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A3736B05C9; Fri,  4 Dec 2026 07:54:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFC676B05CA; Fri,  4 Dec 2026 07:54:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8A4766B05C8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:54:29 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E5060A7E5D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:54:28 +0000 (UTC)
X-FDA: 85506294216.10.601E2D1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 1D54612000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:54:26 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k0RQlbKq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388867;
	b=n0EIth2hCZnqxeNvjloV+2y5hHhFvIVE90koGdZoScmdbOkGzWBryOy3500yBQRO/dzXXx
	gQCCjpjUb6m42HuMZoaWG6yQ4I7Oxbxpunq5kD8MxNpwOhZuayyI5mBX88V2nbnayAAltn
	Vo6LfpZ3jSBy41yTKlHfwogHnZcT9ns=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388867;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MUxWP6srNddUi88RojYz7R6iK56Etq721QTpLcDbnVI=;
	b=kvVfpuQTwuhHqSgsBIrbAbr08RoSNwa+S6fNLtKyu56hQGMgYq+XdrRa6zUItJbrPSD5aF
	qBzIzEsKucFWj4OKy/Vp+VKIzbILqhD2KMdVCb+diTuyEnl+3WNBgSj/+kIpWwcngUmIGn
	e0+QEzxw25b1n1a2vWEBD1kUTMuxJ3w=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k0RQlbKq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 530844519D;
	Fri,  4 Dec 2026 12:54:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB15D1F0092C;
	Fri,  4 Dec 2026 12:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388866;
	bh=MUxWP6srNddUi88RojYz7R6iK56Etq721QTpLcDbnVI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=k0RQlbKqdI4rIJuXg7ro/bbxnE5hng0i8gatlPQIefa0V5lXv6of5SLVGsfxuvxRG
	 l/sfFVek9oteEUjogDlchWCgP/EZV4K8wMyrMsidIoy370pIO5a4dvh00v/RBZ+flX
	 ufVj0Tt9dfPsR5/RMtJvzQx6eUULvSHIyjDiIIPt/SlTeKkyyDx2KxXEW3F7/4O3BN
	 0NeemNYL8Z6RM6YpA05X/qaljy/pNsw3gMO4y2IaeaO9krnE6vtvhidhLxq8K39KFb
	 wlfhFd5r1suGgaTSKvmohiz4enEwUg9jm0hkk5WT+wAxVkWALm5WylE+ovuHX4AkV4
	 aumsloqCsqS8w==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:04 +0100
Subject: [PATCH v2 13/31] mm/khugepaged: stop MADV_COLLAPSE on a fatal
 signal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-13-9aad65727632@kernel.org>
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
 Chris Mason <mason@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1692; i=david@kernel.org;
 h=from:subject:message-id; bh=YymgsucDoxzvPrOGwl2IEtBsZNClnTXE2aKoSzlIW/w=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv1/7X/hv+isgzcP3L/YZuvK37HuofCvSqMT+pfjO
 GN5dvW0d5SyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRtU8ZGRZyLrul94YlR0rT
 6FDEw3OtejevcHw9y/7teaP/3BerbPcz/Hd8dVrr1dIfP79OSX15d5fd2X77sGJrhVSflA2ndl0
 WNuEBAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: u8o8fqgk3wxcdiikyofucewkdp1cakmd
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1D54612000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796388866-668804
X-HE-Meta: U2FsdGVkX18Kj2XGFHBiCJvEeIrw0sCJ9+4uSNqiBhcUh1BG5u1OJdwUb77Q7YuaZkkipBJbiBTslUWQP+Ian82Zy07MfJEfOo9Ssb4NEK06i/StDBp3xM/7Z5CGF5uOPaWrfx6sLxtCdinEATnTGjRc9R/OU85LSQtmj8ylGnCUk0g0LcHh0GbIykcfh49fmEPMRQqps9ikHLWpBnHy5v8oxg6Mqhh1/ptJTKsDEUXlxPrx51MDa2knXqf+o+cHaq9yfXQAuHHBH1j2qhUfVqpBexyk8AbuJSTqYGFUH8YDqICBDW8u0V0egxLK+ycT6K4+eCyyHyEXTciSCZs5ahRFgl9t9HtOZW53CXe17VfSUj5Xkl74otK/tuvRdIPgssrBzMFwSpXlWUVzE/TLoHU2ISITYRTGLYLFDpvb55KwNdLbm1N/BtLam6+0hAg/4VWkldSJtMKTeLreq8WrC2GujHMh9KygYeQCStslYWr9hWbLSqD55+PfgUTmB+XumN9gh2mCIqNG1/PYxWzHz92TqEvxlPDpJ2reHLJ8qIvN2v2yLqI/aTG1AaoWlKVBKZUyap4h9Bgvaj2zzKZiPLm8hovN65arlFBS6k8yOx/Za7u6w+uBqZ4HiLmVW2ThxVN39HgIknPTwfMWSOqrOLG2UxVjL4PzDME/UhAkAB4TVq1MuX7ozbkUO5uFeKsRys3+xWStCPoycMpGS2IZmaG4Xk9NCVqOgcPVMJnHLW0Y76RRHb1w/MDfcNzp733rUEvAaLFO5AGGJ1Jj1UX5SaAHdr1SHJmquKqAj9hRCVIBK9xsiLU12EJLl6NqsYqyng665R/dnqyfh1lNc+4biet+hYraNNRGaaj0uHu6HiMaHZHAaeqT4esAfViqZJ55jc4q5DuZNAO50FBrAtinFFQAJfyffq0r7DJUBFYZZ/HjloPDx9sNYtDX4TUsIwtbkML1FyPsQrmdCkqSEcX
 f34tGvJc
 RYfeaCWVMOf8LpU89CY1yHO1uUqVYsqKZwBbcNYwQRNuTAdsu7nVNYZiybQdSV9O+TQKuitsOOlh2bw8CuuFQ1TT6DhSYtkP8oK6J+Qdw/c2oh0gPsMGfZ6wheKtx9vudDzFiKgFa89nLzz9XPRbr7sQT+qrtmAi9zPFMrHj/vRbHhJz7qdrsTAbkve5Kw6y4FwnuEnEcrdTRr+EBKAQMX5wsnTY7ApyAlSsA4VO5HGPEUCzXEOfHbB65cr85458rkFy1zQyxqszrRRk2U+cn8RZpCr7eekmLSUQFFkwc5WEnSqTYVHsm5wy0iERzVSlW0m+kv+cD230hfN2PAyNgBOMGjrCBymXhQt53pNQUjH/YmWAkYmHLj+lvbKszqSdMmX6g0eCds4maku9MC23bc+iqoxkKPSp5NKKUd4mykNsUANWud77/nqWvM/HRjpXdqC1+bgamRPemATT8YValCyDVSKk3/kXpkb+iINuGbHFF7jb8BhZWZYt1OgniVA3mEGpD4+VgafdvSokFTxXjuhcJIq4y9Rtb704hF2XeDpkBAoJQvVh8prfOCWobd2cUTmgOueRdDcikfXT3DY/kJAOZyR6IKFZdVs5w5GhBbd2Sh5Ie5TyvE0ISj4sNjeZSuTjDUyKJhFrpQI7bxzkuuULLNv6MZD/0vpGW/f5eMToaTcoKi4FU+cc4f2JxufBSEk9MHcAiw4tt6aiprYmnU6bKVFlhHRU7qIiwM80PD46mYnw2opTc+H6JnSCb/qv+devoRkQXS8HSglpE7t2G+32nAg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
the rest of the range. Consequently, the exit of the task can be delayed
for a while for a large range.

Let's fix it by checking for a fatal signal before each PMD, simply
breaking out of the loop. User space will never see the return value,
so no need to return -EINTR.

This has low urgency, as it only delays the exit of the task. No need to
CC stable.

Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Acked-by: Zi Yan <ziy@nvidia.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: Dev Jain <dev.jain@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index de00e0d2a6d5f..1c9fb79abd627 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -4,6 +4,7 @@
 #include <linux/mm.h>
 #include <linux/sched.h>
 #include <linux/sched/mm.h>
+#include <linux/sched/signal.h>
 #include <linux/mmu_notifier.h>
 #include <linux/rmap.h>
 #include <linux/swap.h>
@@ -3368,6 +3369,9 @@ int madvise_collapse(struct vm_area_struct *vma, unsigned long start,
 	for (addr = hstart; addr < hend; addr += HPAGE_PMD_SIZE) {
 		enum scan_result result = SCAN_FAIL;
 
+		if (fatal_signal_pending(current))
+			break;
+
 		if (mmap_unlocked) {
 			cond_resched();
 			mmap_read_lock(mm);

-- 
2.56.1


