Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25EAD606A32C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnKa+Fm1
Received: by kanga.kvack.org (Postfix)
	id 3E0BC6B05D1; Sun, 29 Nov 2026 05:13:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38FAD6B05D2; Sun, 29 Nov 2026 05:13:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 27EA26B05D3; Sun, 29 Nov 2026 05:13:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0420B6B05D1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:13:37 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9074514059A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:13:37 +0000 (UTC)
X-FDA: 85487744874.25.DD7FD50
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id D2432120006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:13:35 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BnKa+Fm1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947215;
	b=m8mvT1muwjAKBd/ovP6y0t3DSTjlMo3LtOdWijebRqT2NrCkah0lx36WnInVlFX3IDHBad
	q5i6Vx29+rRy4E/WcXtf54Pfb3Iwy/Tqk+m6KsWn5FMfMMEJihfNtW06xA3MtOpkHuLMjp
	tK1/9QVK89kOGauy4/d3pd6QD2ozyeE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947215;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p5E431AtlHn+vFE412xheepKIsPi2RijR77gURMwRP4=;
	b=CAJR6aHbVG3rVyzj/UhNdXuV/09UdleZxUt4rbJvolgHKUGJYgh16nMyyy6SzOBKforJc5
	i+JZhNoBNeec/ZKCCS6Mk+XAihEaAHZc4yhRoElJEc5Q+eUCdzav/3B9/IzfieeT6HgJpB
	RA1KcEfCohDJIhR+JKdzem/DmaUTU80=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BnKa+Fm1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 22065612A0;
	Sun, 29 Nov 2026 10:13:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 107A31F00923;
	Sun, 29 Nov 2026 10:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947214;
	bh=p5E431AtlHn+vFE412xheepKIsPi2RijR77gURMwRP4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BnKa+Fm1hFMVVyObt/wy2GLHOxU2fEPz2SWZqK4JZEjkfqbpZLZa3PY+yHDyH3c6G
	 8s4Rjm0mqACOrQCT8r6OgiHpLxN1n8txZ2ekGa21ZvL7Wc9Ya6uK7L8fdGHQreBDOo
	 G6dP5dhNoVpph/+CZQK3q4StSkMNpBd+A1fKtZeDbb3/wqQLKpraT9svYxNvNHsnIY
	 8+WEl/xzK6xtbRz5WNssbFpkKzJ1HdScV/wwmvh9VeBAc6ClHTOH6oVKEBpGFFeH6n
	 R2ESx23QecXEPucSW5oeJkI4Oscj012j7NV8vtfmp5jprA5YqQlktxVwk1RqGyiUxT
	 i8myQcq5xwokg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:52 +0100
Subject: [PATCH 21/32] mm/migrate_device: mark folios leaving device memory
 dirty
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2940; i=david@kernel.org;
 h=from:subject:message-id; bh=HBo7ew8w4XhI1KugT5VqkFSZoOCOEI40BIVz6OYkzUM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+qmzDXpbdY9+dlz0i22Bb+uz9ixXvSdbK/Lq/OsL
 Up8WenyHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEyE24ThD18qN+fuEOmY0/O0
 fjEH6/ZX1zapnbquuef4nb2HzGQaWRj+aejEbfnoVng2VNz6gvqWzyKbnpt45yrLxMVVfOKcH/O
 aAQA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: rnkjbg3sqgg1zw178xr1xx8f35fw1r3g
X-Rspamd-Queue-Id: D2432120006
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795947215-418961
X-HE-Meta: U2FsdGVkX1+vDlqRqQx1CaZzRGchF+BqCcVhdKELf/1FWbQL3FQUQgOfyHGPbr9Q/L5WUBnaZ0Gjshob/PqExEZGr4U+321xr54PIzC7FR8BTE8JQJtmTAFKyin/8gY04v+1ehIdzKKkCNavvrnUnp9CfLji7mFG/6hFW3n3E6WVV6d67EL1F2yGq5Qf5w253fwDgw/36zwVEFyX6vpsFPa3zMmqjhwkARSE2umyZG6NqUeUCZ6ahPcjDqGvwcUZ6abMRdwrYemxUcwf1slmqw63Xz0t1Q6O73KceBpZ/r1T60sYPwv7HOxJySd0oEiv6U5ECMUIy2vrUUiV5p9azYekDLVB9HFeEHU/q/9e93gJ7FTnEY+iWVAdWL5tbf7kfnuCFGrziKBnRL9IlOfaPG/gaRqk7mKOnYK3Cmg6EZEbb0KJ+ccAL+F7YSr+PzhsIu+l1o8Hmhm/8vYqsIUnw9Ny9ARPmczCrdKGyzduVLJoLPjerYMIQMUeuNLaD078jQ/x8BPecRZC1ZLRqMP552IqsFJnq2Qj2/Q4Wi+ccJvmbJoqZ5kKkaPueHBF6m9zmg3TVHURa3jL9ttUUPT6wm5+Jf8zGwlPkb7XfODkCU0+TE97V/ImbFkvibB59R1OBILUgnNVK3HXcRgzHrcr8aSO6uZKWbRY6CXX9frRQz+YvFQ29PcpoPjdxqg6zXZUDLfh10ZRd3omGI4R6D2wcmtjIHtltU9+ZZdz95s5drk/fMOZxxrjhpodFxAkxVXMNAm7fTmJEwrotLrF3ECIKEHB50zbr6KFzy9gGM8GozpmquMCZ99YIpxYeEO9gGj+Hul0ldyGRY6sVPWh1sO1MubILy8M34o5tT50qUgtDIjDleUNvyrsupmL+V2hp8uuEqZadJHnFwMYtqq57AVRQ2GWkmjJ26hG3G3LfCcTOr0z8AOieIM6oDArVYx1IppGsyVqP8N435PCs68Iic/
 yAEdCJKf
 ZhVHEIVxMEacIIY4iUSs2w64e9T9tN/fWeFmwRypXjO8CMYnmmNDBxENTh2CG8kJG5hxp/nok5OsEtg7iyHL7gYi+ay2sw+KvsSdBc3Mj/OZPIN7eQIewq19DMCIyRy1s2eh+UoiErOxL4T8tuF/T09jXEPxjml94zO9VAW3wuvz4HbwQZaZ92KPhcBAcujg7ucLO2t0A1TRxpLjrFTLroDqKxFAp5rd/XzxugJdvHSEAZJO0WD/Ykp7qHWeYo9ouLv3H2jq0A5euC8nI+OSVA2UO/3xZzAukVtpVwCotjNgU+j5PM9H5KqZFpbFEb+AAVuB6mqFfh5i5X2cRYUCJ0/hrZX4/YMZI1YsYPQwGp2gRbECZXBla8JGZaUAWTGf0PXwQ8LyvefM/JIMU2yY2mCLke+NdYDRJL/I2Z/AlbfbLelLiBkPtyZwXznFK3Yk5scgXG1FZ4ME2rroWd0sOiuYJ1Cx0IIs76/Bh/TrDKJnb16U/Cs7LVgHo+lyaaZVHFO5negn18w20K5cs+McrOaLY3Gg2kQLdZwAxBRNZuwNnTrfjOwlPmXaGVRB5Rcd10q0By52IsPdibVAUG01c9Qz84Q==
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
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 4d1b2067b60aa..c6473f2e5388b 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -1293,10 +1293,18 @@ static void __migrate_device_pages(unsigned long *src_pfns,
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


