Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78C38606A32A
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFjcGOfL
Received: by kanga.kvack.org (Postfix)
	id 97CEE6B05C2; Sun, 29 Nov 2026 05:10:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 92EB36B05C3; Sun, 29 Nov 2026 05:10:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F7506B05C4; Sun, 29 Nov 2026 05:10:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5EB966B05C2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:10:11 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6B3FA1605B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:10:10 +0000 (UTC)
X-FDA: 85487736180.19.0936A26
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 9F94340006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:10:08 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nFjcGOfL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947008;
	b=Aq0/+O2Yu62z3SYqCkptNWeB9TKBPgljxz4fhYaS6g+qxK6qxxsdtsNuwUrW1beqV61ROc
	o07B2GeLgvDbsfe4bHSWqohVzsQQHjvndqgPlRY3gZhmKrXhXU0roFHraDPqlmvp+rQi8a
	B1r/tk/K+kuyN185bRemmXcSFITV6MI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947008;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u25TT7SK9fduxaOufwDwQsg1M2BL+9VP7HyHp8Yb6S0=;
	b=js17aNDgYEk4A3pfuMzQxsaz2nVgKTpZyn0UeGMk4vYGUvSJrV1yTE134wQIyKqnVvd/6t
	5elVhgMnZu8n8+cI6pyrIjB8gSWJUzMQ0qbL0VYAr3bYXe8aPLlAkBltKWZL2To/uHWJ/R
	r+KpbP76T8H7uqaIlL6kNWXdxSk5Wqk=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nFjcGOfL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4136661278;
	Sun, 29 Nov 2026 10:10:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26EF31F000C1;
	Sun, 29 Nov 2026 10:09:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947007;
	bh=u25TT7SK9fduxaOufwDwQsg1M2BL+9VP7HyHp8Yb6S0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nFjcGOfLxXhl/0Ojp3UsPMIkCsIDpn0eXuKkz7xR8EYFS8dNGx3mdIqyoWtXf/hqW
	 hHoSgIHvyI7+KpNKSR/M5YZ5GMYAkAXsytdD6Q7/s4Dk8nuc6G8lvalvkGuWRKc3Vj
	 Ls7MnTorXNk7jrOuivFvDNnb7Vn6C9KdF1fOUxUbhkHiIRlr4A9OPKB1f7iC68i1kU
	 pKbgAFvlfrf1kwHS+0183lM5hBhGc1AYQ7+1GbMKAyHo4NY4Aq1iN55qrhMVu+WMmW
	 4yBxamoKWcpox9MHnOfVzSFGe8uwFpsmpIbnKg6nKYiMMS8otSECdjiVMNC3XZNVnR
	 rvB0V1h3Sg2mQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:41 +0100
Subject: [PATCH 10/32] mm/khugepaged: don't wait for userfaultfd
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1331; i=david@kernel.org;
 h=from:subject:message-id; bh=yb7fLC7h5P1jTZPeO6rUBauFC9VvbYmK1YgIVOTE7+Y=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+o8N1XqsptRI9TStonb8UfYS41na/81Fn1hXrzk/
 GU1juT3HaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEyEfTPDf48z15dYB230nSCz
 ZOPN1G4+Fbvwl9VaLBZV0zbV6D4JzGBkuHPCVshky4z5TeH3T6+Y1Lzl3+M1ykbzjouYLM+UqD1
 zlgUA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9F94340006
X-Rspam-User:
X-Stat-Signature: nia15gxjgyxikunac1ndgy8w5jqncti9
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795947008-923352
X-HE-Meta: U2FsdGVkX1++8SR+tb8Fzj+87RORk5Jj+FvSEZcujGpFcY4YwFluImK4zF2axGSiT0awPE/+W0BPoTsoCZMp9TALsN8O7KveK0d3E65TxYDoP8y0jTBJxiEYmGASj/+H4hJl7PXcL1lj+F/Zr0LG3/kMtK8gYhDs7ex5+24nISTdPnkWVBEq5wqE7Saov5cfkutln9L1FNAf5Ro/rnm8KTvfUFK7XavAZ4dOilwcPAKdMTvvAxVxPmXoe4VnwMe5r3oDKV9NC6VB5sbOC+yzQcemqHj5luC2/VQrF5+hfFmD9uWghKf/c35xFuDruIoC0/DOxOfjKvm9Lc+Cj5Po9g03GvR48DiJWt+VJ3bGyKWP/c8Z5tqdT7Rf/qfhRyLes7EQf0/TTlDuzhNNH7ynCc4BnwIkEb4B0mg3WB6In72iCO1YeoG25xz13Jc+T5kxKR6sFkNCkYojiPsYDyxNLrj2SBTXEtDti2z1SyTVym/lTPiW2OVGoArHm5pnqecNR6ZUMQmC/kfcvMxJsQXwbHxLUwrJOaJR7/BL4wTE7ByvHv4eGELA6jg45X9UIfdsirGYPVswqDU9mmYMvM+9kRd+X+EoidP1nowyMQ8Dy3Vknl+Zs1P2S6FK7leUoOQi1oCVtbZ3lU9V4gqzu7CehCMD7e3Uz6W+rinhBJeNcqklohR7fkknVD+ksliVZsCcuVK60LdLapDlLhfvlLf1pRS5qzjpPdBGIOdy4aB5/GGU619q3NbEbguF5k8hCFmy6yWlsnoM+Wc5b91sT+4GqDCTz6MZkAsicpJrLLDdQL3Amk+AxaDZrFK0aPSHmrFIaxCd8GckKWO6Arog4KTjmzecyIzbVdFZmQLy51XvCt0IoUxZUCKcBF3FoWtSDBTkK4UiBdogxjoSiSTcBag4ere7yeldppLMzkOintsG/ZPaixjRscCl6Cxgo4q+e6uZjvSJVLOVy7B6jKvtJfd
 +Oy8a6N7
 ceTLQTVVO1ZnqiCbjxlEDBoTvQqTfkyb0DvGa5aBUGUQ4PYcbEmCz/R8vHOL8Emx6HCNIOFTxDaEOoNMGAoHB/5aK0FOqvCCqP5DCalTBGjGR0c44oqypfCRxc4+Tnh4jMcx2M2EMFgA8zrnlcmG/yoDb8T+cEdZccX6f29CuJf+YzMtzFWt8RBUKVEATS2zd/Fj1rgvWAuZHmfQ5IzpEVjHBi8XL5FYfOtUMPOxL5VKp8DlOYjLNOEOmW0ydAKO4gks+EaH01jZNLfqkn9jgaAQhUl4TCPpoajAGRD1v0yU8aefeKxd4mj57XQm0q2dxhzPSlnV+NRkgzww5TTtgf5+9upOxKcj9VTjavYTQAjGig7HnBbS/9ptnJsHGPUhk7i6qjecmN47LSfJKoL5W/6QWHUiHWdiW0Wuxxkv7qnta9EHyUbf8j0a0bFVYpTgLLFiNlAFtVEJzNttZuQCDYghqcldvQq0h+GpGWDIDrAn6hFLXGVngYlkFnM9CHcC68o9LLKT9sptlJ/j6qWMJO7u7Fy2Goz/Iahso
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse. The fault flags
are FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
TASK_UNINTERRUPTIBLE.

Consequently, khugepaged or the MADV_COLLAPSE caller can sleep forever,
if user space never resolves the fault.

Let's fix it by rejecting anything non-present that is uffd related by
checking pte_swp_uffd_any(), just like in collapse_scan_anon().

This has medium urgency, as unprivileged users can make khugepaged sleep
forever.

Fixes: 2bad466cc9d9 ("mm/uffd: UFFD_FEATURE_WP_UNPOPULATED")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 5fa9e67351332..708a73f45dd81 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1185,6 +1185,13 @@ static enum scan_result __collapse_huge_page_swapin(struct mm_struct *mm,
 			goto out;
 		}
 
+		if (pte_swp_uffd_any(vmf.orig_pte)) {
+			pte_unmap(pte);
+			mmap_read_unlock(mm);
+			result = SCAN_PTE_UFFD;
+			goto out;
+		}
+
 		vmf.pte = pte;
 		vmf.ptl = ptl;
 		ret = do_swap_page(&vmf);

-- 
2.56.1


