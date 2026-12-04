Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 806E5606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hU5EGU+9
Received: by kanga.kvack.org (Postfix)
	id A95486B05B3; Fri,  4 Dec 2026 07:56:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6C5B6B05D5; Fri,  4 Dec 2026 07:56:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 95B626B05D6; Fri,  4 Dec 2026 07:56:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 738A06B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:56:54 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 11955A03DC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:56:54 +0000 (UTC)
X-FDA: 85506300348.19.1F55B81
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 5461810000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:56:52 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hU5EGU+9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796389012;
	b=yrD8QXnoqVuoDCCOGobPpF0/bR4sdwg9m7YtQSa59esy69fmr233o5CdF08ik77l+FBrIW
	wKASoRPfU6XsnaLk/5HbkTMx10DGrh/WCg1kFPdHChjB3Jq2Upw/ECoealgGGoAzDuHJip
	NYwQYir8RHTa9fRVM8D/AqPbNusbdAE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796389012;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=baq2rQ/G0eT0pOIhKQAAFbt34FQJoAWWD98TIUl+TIE=;
	b=vMvz6gGvirymRSp7KITyznJnEsGs+yA//exr3XS2cszAMuwClvWxQl7ZUc8fvTq092na+0
	a2MSgXxW3xQl6ZuZ5tN8DnRXR5ySOSPE5HoSHzM8OndL9pHIKTGLtdZuVVHR85+4sRal3g
	jYaeLtMN1zENvWHs6zzslw/xfacVDBA=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hU5EGU+9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EA046624EA;
	Fri,  4 Dec 2026 12:56:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F7561F00936;
	Fri,  4 Dec 2026 12:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389011;
	bh=baq2rQ/G0eT0pOIhKQAAFbt34FQJoAWWD98TIUl+TIE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hU5EGU+9DRNIN6+EnFblxUEj6PNJAJz7TOaiwjYZa3q8ZCcD+nE8rf0f5FctdbxPM
	 KA3344J3hWqaGK2OfIwS/RUOAs3CfhQ97Tvth6URvNaEXCPgJFPLjxcw/d/OMR04ap
	 aOPFd8iCvlWZD+Qt+y8E+HKOwbpZV8JLsavVKtR9+uIClOzxLf7nml8AT1FHiXBmfh
	 z9cQn7nxHyo+vbWl61aUQ6jWte6y2IxXKKLgN6FELuLO80NJFpP+blHbZkTLQ4lAqB
	 Apbbm6ARmZ61JUIuk9g9TajyJl8UI6RCnjgC4CW6uWqdXW8k8xq0HUjpPsSdkMVMZI
	 jyVivdiddboVA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:12 +0100
Subject: [PATCH v2 21/31] mm/migrate_device: mark folios leaving device
 memory dirty
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-21-9aad65727632@kernel.org>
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
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3147; i=david@kernel.org;
 h=from:subject:message-id; bh=kG6gze6D1OmauBT8uzPHQFnEt85BOsgsZD4wASrYa4c=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtjPMCLKMTFcLO/Ah0bAps332s5o/3WmHVpgUmked2
 8hx3duuo5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgInsz2dkWD0h+teuhptK3t9W
 2h+yTjh0iiHuf72+ms7Ls/tWOu1NtWP4nzp/ysQtc6/OOCJ4yOz81fk1Ua/m69mc/pl7yqNI+Oc
 OJkYA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Queue-Id: 5461810000A
X-Stat-Signature: 8h6yx6bkeonijg8jzxdggm3oqx44bw91
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796389012-4358
X-HE-Meta: U2FsdGVkX19bunGvzbxs88F/07ATWNXQA/U3l64IQSmveLBylLnyPLYosjNSGGsRd+NpWwGYkKQRwdatE+V4XxvNMlsUl75/LY/T8D2pfl4s/ep+8hWQU/8wk2gUjCVM5Yw6JkXFFP8S4TCkOz3JVOFKtmz0PHFSwjrOmgr/yUHJcEgVfzmvBGYo4QjItZmvOqXnOvxK+AcClabfamDBXCCJDnFgd1i+YENEAf5Vf8x+JuXDCnkrel4mkNQfSsnjgOO9SJb2ZGm/tNbf6iDbFzXai0JapugxUiWD+NvM9V9Id983NGj/Q2ZgTRABgd8IOxo1QYPcnhx+K6rj7HaNrwRbvyTi8Ul0M1wiC8+W76izwWjRCj12RXyMFW5sMNtC+UGRC6E3Q7P269fE7KgmWi44GHQQoJsNoTtXWBZ5g4GM1+S2OPRqSuILyvBMEzzp40GVNwbUfHp5uUEnUTC90Zh33UGx8wkqaVBfNh3k2JcPLHL9+JA/Ca7RYo6KW0HyVDtTF3Mbekep7oraR2YxT2vmMTYrI2S2+9grFT1wN6cGQqSlzWr43NAeGrqC+6A+IoY9Zi9eSjj3yf4AWAHEj2FWR/Kctq+jnwDAIamAcnfFksZqUisULHbhpFDK+INAl3CU3NTWLfRaCnCuNsUbD+xDeHLsAMd6LandPxB9rdW233FDfUpF9r0JAL7cdpnm8mCKlriMKfextG/RQ3QkhQEbAMv0DIYvjPKSEVIX7x7eYvgLU6lFgHDwJp11vuZ8xSbxfVQrmw1+2Jw7DR2oVkFJVKgrozpzN9mx7PpBNNf/fLoTu6COz3o4bqH1F6eTTS4Xw/EjWSr3b1qJhYsc7aFKY5COdWPGXFbivdQDp4YZjzCjWzZlybRsF9hME9B9SiuFhR5clsO7lMv8KrivbcreCBfM8HB87sr5l6g+nS+QIUrvKrsIe9ykevG0VJ60My4F9IDQerGL0eUWY2O
 LgT5f1MA
 VDhU5S53FaQ6n/U2O4bPbwVQS+wnkNCZ76qQgVcweMeJJL5bepfNGSj7cPOeazOD353eyfAMjABJGXMJsFQfo2ljH4SN2Q3X2egVL4B+DwZyHsMf71f41BbNrAl1qqBLtj5IZM8c2/+Z4dIVBu90AI2rtiZnPpiz+X87YG8dnUOrZpCj1xdLkcpGUBUHDX1QfHeVyBDq3lnarB2ZeWZlUzKElIP1RMTnuq2bd6hh2EZlNNsRi+2dGKkTiCZxeZfW6zu6J4QzNiy3j2TucGhS4MkMcMhbEUFJ9g4U+JguS1vEncPFgPTV/P2DxoJjhmJDLhzv5FjrfHeKTdwZiviEVaDhvnZy9pndYvouTHN/3XI9uG6vBo4/QMP2Sl0R3JrgL27gKyC6vbGItzIPI1m72wBf3Cu1ILoxnSheeFthzAs/2Ux7JtJG8N6SaPaY1KVWixtvio9jzFkQBSL4SvomWg5YKGF79LnrroajABDPZ5N/2WBX4n9fCiRqdWjLmoCqze1K+LvkIBFjuNH61Y4cM67OmYgTW7ZxqmIyNwAHpGsx3YVYMYTpt9Z1yd7PyRrQ99OH2g6cuBNMggfQChF8auMGG4FKmoSac8LI2WBP0+RCOBojtkQmP4bgQW6/+J9z6ZM/9T7C4MOrP8lv/38QPpWcE3jTk7wboIWS6xmuft52M5GY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Device-private page table entries are weird: they are non-present page
table entries, and the device can write to the memory without the CPU
noticing or the CPU page tables reflecting it.

So there is no dirty bit on the PTE we could sync to the folio. And
usually, nobody cares about the dirty bit for these folios, as these
folios are not on the LRU. Device-coherent memory has the same problem:
it is mapped through present PTEs, but the device writes through its own
page tables and does not set the PTE dirty bit.

There is one problem, though: when we migrate such a clean folio back
to system RAM, the new folio will be clean, and will be mapped through
clean PTEs.

Consequently, reclaim can discard the data if the folio is lazyfree:

 (1) MADV_FREE on an ordinary anonymous folio makes the folio lazyfree
     and clean.
 (2) We migrate the folio to device memory. The new (device) folio is
     lazyfree and clean.
 (3) The device writes to the folio.
 (4) We migrate the folio back to system RAM. The new folio is still
     lazyfree, and clean just like the PTE that now maps it.
 (5) Reclaim discards the folio, and the data the device wrote is lost.

Similarly, after fork(), a child that shares such a clean folio can call
MADV_FREE, which does not check a clean folio for other mappings.

So let's fix it by simply marking folios dirty when migrating them out
of device memory.

This has low urgency, as it requires MADV_FREE on memory that is
migrated to device memory and written by the device.

Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
Fixes: 8315ada7f095 ("mm/migrate: allow migrate_vma() to alloc new page on empty entry")
Fixes: f25cbb7a95a2 ("mm: add zone device coherent type memory support")
Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Alistair Popple <apopple@nvidia.com>
Reviewed-by: Balbir Singh <balbirs@nvidia.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 578a4419bb083..964549222ed7c 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -1289,10 +1289,18 @@ static void __migrate_device_pages(unsigned long *src_pfns,
 			mapping = folio_mapping(folio);
 
 			r = folio_migrate_mapping(mapping, newfolio, folio, extra_cnt);
-			if (r)
+			if (r) {
 				src_pfns[i+j] &= ~MIGRATE_PFN_MIGRATE;
-			else
-				folio_migrate_flags(newfolio, folio);
+				continue;
+			}
+			folio_migrate_flags(newfolio, folio);
+			/*
+			 * A device can write to device memory without setting
+			 * any dirty bit, so just consider folios that leave
+			 * device memory dirty.
+			 */
+			if (folio_is_zone_device(folio))
+				folio_mark_dirty(newfolio);
 		}
 next:
 		i += nr;

-- 
2.56.1


