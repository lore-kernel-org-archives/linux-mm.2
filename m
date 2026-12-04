Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DE3D606A333
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FILM7aBK
Received: by kanga.kvack.org (Postfix)
	id C35CC6B05B9; Fri,  4 Dec 2026 07:50:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE6506B05BA; Fri,  4 Dec 2026 07:50:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AAE566B05BB; Fri,  4 Dec 2026 07:50:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 411306B05B9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:50:49 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D1D22A7EBB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:50:48 +0000 (UTC)
X-FDA: 85506284976.17.E764397
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 1A6B440006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:50:46 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FILM7aBK;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388647;
	b=8MIDg9A7djFfxklhlaNTAmB2DiN8yXbFXAnR08DLTR/UsXzj4RJtcOdINAJRFntcdc6Lv8
	u+dQraE2Aq1UEMUcKh6qh7dKc54dgUBCQ8Jv15CTKcFDW4jeSJ5qFqLsLhqubbMw1pAgdA
	FU37OC2Z4N9eB+vXV1cIbrteY7pcvdg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388647;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VCCoQRC8oPvUt/LFbmbe/aW3Uz1cgePTy5nH6Dpn4+k=;
	b=g6nIr2+fWbYqQnnrO9S0QlxtoZ4q6tFf61WsWBi92a8/ZJm/mAZybtq6kYWXxjSs85h4ja
	YB8jWMIqNfPgkuElVuorvByXV6m0oXHTP7dI9J74wpWDwrhCiZR+Yerrhg0Auvzlp/0bgl
	UCyqSLYLdNhOY106x997CHCYfZJSUT4=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FILM7aBK;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2E8DB63373;
	Fri,  4 Dec 2026 12:50:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B947C1F000CE;
	Fri,  4 Dec 2026 12:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388645;
	bh=VCCoQRC8oPvUt/LFbmbe/aW3Uz1cgePTy5nH6Dpn4+k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FILM7aBKh4hWLNkCNq03XKAnU3NFkiEShmxz6qwAbdtWzQeXpE1R/FRRVsCte3nHF
	 zmYp1Xs+PDfMqddwGhlSJUFnothSjg5wOHHQ5SJTmt7qIbmYBMsoJlkZkwE5IvtL2j
	 u0jwKNClRCX8McyqquzRkO+NoepUslPWIWdf+G6A7sHfQnJjiphMsvxnoSOhdwg1ki
	 5na271XkCgLmTgGsrrJYosJtb2JAMfS2SIeF74pCG2y8aC1rEr6uBRmcZqWQi/IbgO
	 wed8fZaSIxSLq77NOdUXt5z83D31CZ9E49bDQwD6FPjYjCAs0SEEe2uwcz45xyZV+h
	 9V3X+j0cu4WKQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:49:52 +0100
Subject: [PATCH v2 01/31] mm/shmem: count only the swapped pages in the
 requested range
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-1-9aad65727632@kernel.org>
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
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2363; i=david@kernel.org;
 h=from:subject:message-id; bh=zyYG7Lta+XYm94fI8HfaGG9D45I3ow24H63jT7XiV9A=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv39sraq/FKa06ctWVVf30pNTmu4cm6fI1/3tb2JA
 qcf7Y/721HKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBENjAzMnx/kveg03+j9pst
 RVZfrZLFP/88vshFahpPTAH/Vj/eq7MZ/llWaq7ljk+deun7BqmDJTui/2vu6U69u0/PIrkhWlF
 NhhsA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1A6B440006
X-Rspam-User:
X-Stat-Signature: fkpcwiz1cwratyo6wnrod1qz7t5ma5si
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796388646-816405
X-HE-Meta: U2FsdGVkX18qgqe/JZBW9Bb2PKGPvwRwyivpSn1DOmVhsMHfgy0iKgp5BCK2UMr9ZSHjqM/1poJvPlM4dG1OCUFqVKmiA/mr0TYhAal+lhh7ET6VaxFhjYJHXdzssfBCeB2xAFG27N6yIGQhwrqjfYbYwbZraRr/pdkfbRKSSgJGyVpEIizwpiEObZzxobo1wajCRDcnWi6LRBAX8kvEZuld5x3+jmjLnMrs99wZsyaXixCdGG3Vn1eQ/sH4h4IfDYMsGBmdrskkdO0K64ZnISusRZeh/rbe0Y3EKjDx6Ze82xwWLOcts+SfE5O2DNVidGrqhJAkzpS7Z+N9Priln7CokBAnyOTnv0EDcYRfsDBHwtJoIlTWb+LmEzxNMOaUakf6njtKyWoKM6IpJUrvGIGAViA9cLeAyQq9siJiPYXYFMvaTfgwFtuL4J9gD4IO5lfUtTBg7cFJFtxMuIECjeiODGnkwe30aw7LUgUqhBzeGOEPn+Pv5KMFSwd3mNTekHmsyMliqyBE3KfsG+VLshKvVFl9jGnj+3TZSb+1xtsfWiZyzbHa/a1OqGLymmVrgeeSWBkzFcxd1jG1o6w+YQ0ZMDNwRSgpd1C94SaJ83bGJQGg13W96SsfxpK33l63zbKYUL3FOlV/lmuRioTL+CzRSSXTbXbdYffUZL0bmLISQn8Ig1A/rcNG+FkJ64Ntvtr+3QuRPWDBU3E3wPO26xaHtBf5w3d/8yQyPb0CuJ8yIhmjhwhLZuxuvDCCjXe2/F5YYCtKVLmCc92tB8mOGWlFJjbW2qp6bXh9yla0MApvEI6COXFsRf44jUkbHHPAoMq/uETHT/pzNPbCt+Y9oFZ+74JAWGP25UMsojqoq+yCkB1JqVhewdder12Mk7TmjUhgYVj8hOIFVjcXOzTlfwNoAZXlWuqjw6zF9e6x7kIY9cXrBAK4sj7j0GzMGpN2qobs02v1WHeCcIt5KB7
 zh4mSREO
 6GEDNWLaommxPXgNOlkSlGLTq1+DGeLIgXUQYUI2aG8pMAB+RMp5y2/khQUbFe9HJSyBOy5vU6TTsrGYf9cKgihOSNmtBUU3vwBm6ijI1YMwM4ytiLZGiFx9AIerHnXdot2K+Akoh8YszCEBPDCFpaVUS6dsJndXRIMZO2DrGWM/SBiuAbhex6OpyGD5dRmHNb8lA1tUQgClRcp0PGKpn1bRVcV/Ff7d4Q7ds6jOyc5Fm8cF302JNgj1q5owcQ+YFPaeBg1SlIxwkLK6Ihqt8iAdQhGVCeYRjm05VqUeMCCiS0rzcYAbVCmwU2PXhW/McJLOn1CD25HhuVM9xbB5JGZgIBsG+31jZ+Epse/yyFvaR6wHxzdQ0oFrE1ipnURua2BLEX+jBB+gcLHXUxAxdxHAfXFNXNpdS908SltBslE7MjG0WMI1vaGHSvnWliXvmtQxHEXi5IdVbXoO7FBEUFDvOBLLUjeoXAH9lNkKajp6tMGtoId+UJHnEfe/pSNbcDxX/8q2GXDATp+44S27J/DQkdpnlmW3AHiUjMqa2NHLKLNogSpla/uba8DJfFyvP0QtUo67bApD1qvONKyo6iSPTJua5jyoOEjCm5/x35RR6Cw5b+XXpRxQZY/TJvWo3p89cx6X/TKMUiD0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

shmem_partial_swap_usage() counts whole swap entries even when only part
of an entry falls within the requested range. Further, when a walk
starts inside a large entry, xas_pause() can resume beyond its end and
skip subsequent entries.

Consequently, we can overcount "Swap" in /proc/<pid>/smaps and
smaps_rollup, especially for private writable mappings where the
function can be called once per empty PTE, but we can also undercount
it.

Let's fix it by clamping each entry to the remaining range and advancing
"start" to avoid counting pages twice, and by using xas_set() to resume
at the first uncounted index after cond_resched_rcu().

This has low urgency, as it only affects the "Swap" statistics in
/proc/<pid>/smaps and smaps_rollup. No need to CC stable.

Fixes: 50f381eccefd ("mm: shmem: extend shmem_partial_swap_usage() to support large folio swap")
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 9bc4388e38c6b..57eaa867028ef 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1256,14 +1256,32 @@ unsigned long shmem_partial_swap_usage(struct address_space *mapping,
 
 	rcu_read_lock();
 	xas_for_each(&xas, folio, max) {
+		unsigned long nr_pages;
+		pgoff_t first, last;
+
 		if (xas_retry(&xas, folio))
 			continue;
+
+		/* Obtain the range of the spanned entry. */
+		nr_pages = 1UL << xas_get_order(&xas);
+		first = round_down(xas.xa_index, nr_pages);
+		last = first + nr_pages - 1;
+
+		/* Clamp to the remaining range of interest. */
+		first = max(first, start);
+		last = min(last, max);
+		if (first > last)
+			continue;
+
+		/* Account only clamped range as swapped. */
 		if (xa_is_value(folio))
-			swapped += 1 << xas_get_order(&xas);
-		if (xas.xa_index == max)
+			swapped += last - first + 1;
+		if (last == max)
 			break;
+		start = last + 1;
 		if (need_resched()) {
-			xas_pause(&xas);
+			/* Resume at the first index that is not counted yet. */
+			xas_set(&xas, start);
 			cond_resched_rcu();
 		}
 	}

-- 
2.56.1


