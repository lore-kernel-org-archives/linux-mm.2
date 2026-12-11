Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2901606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1Wvl9ls
Received: by kanga.kvack.org (Postfix)
	id DE3566B05E1; Fri, 11 Dec 2026 02:05:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D941A6B05E2; Fri, 11 Dec 2026 02:05:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C0DBC6B05E3; Fri, 11 Dec 2026 02:05:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 948F56B05E1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:48 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id F0035160928
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:47 +0000 (UTC)
X-FDA: 85530817134.19.1A3A999
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id D5340180014
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:45 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J1Wvl9ls;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf16.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972746;
	b=Tv9Y0ElatdWHLhq4feoSyPGeGhYjcT8XOtDCO+GtmCDy/P+qa9Vj+c7h6OR8+kxYzYWR65
	6AddMbwRKmPdD/CAsBnmE3kom5NrOxPI6HYcjG8uTvQOyM1t3nCtrkwT29jryDS6wv1Byf
	1EKC+/jOEo2+1vSPEFPMotykoI5nya0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972746;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+y9sMMv1yRwnMz41d3Hm5+Qh5wshZzmXhT1+dV17OZs=;
	b=5ZzKwTzr55WwYHmBFtVK1pk+gGzmFP8EFria4MsBLfPi0bouvceU9R7ZTETYu+LWjSaVzl
	h/jMX9fkC3E3fYWixzGBLlzATol4yOir7IC2TDx7fpUcjEqk7kjlTvPsV/d3UrxqPCIUFa
	vzF5Chr0Ei2fdIr4OWJK0M5nFZfv/mM=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J1Wvl9ls;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf16.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E6F85433B9;
	Fri, 11 Dec 2026 07:05:44 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972744;
	b=bNtAXkyFewzEfjuW2zKQWhggt/3Pna35uWWgz90Re8NW3+bCLqSjq0jUYfLHtKfdGJnx
	 +EEGoj221i8BPX1dKRAz6/vKqODOMnUJFgKHHWVUJhkfhGP4QA//YxP3faxIANMqwiDWP
	 CNS4tD9RSaTq3yuqySqHVinw69Z2MZ1o6/KIF1mvJYnpQojiRRE0LiWP4kh713B5oDTGa
	 WGZ8Gt1uV06KJ49toNQCxsJ5qzrpzI+JmZ67BXixqLTIJNhmGQo67dk8U1poM66bF1Wn2
	 WGu0h6zAlu6GbnCTxAikCY+CmY3+wRUfei6yqpn4j0rmhvCmJy9TivcaWbxWVQ9GmbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972744;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+y9sMMv1yRwnMz41d3Hm5+Qh5wshZzmXhT1+dV17OZs=;
	b=FKOAO7HThANarcJHQxQd1lXJ6om/34bQ+SuzapuzrzXeoxSTKvcVbXGY9+uqSgnvenmr
	 2qtxknXzGXunYz15uc7fDkYV1LjP7fVVGOdFAmYwtvf9jjM3xtShWbayMuV08aScvL0SM
	 LHJ1EK5F+HPDuYm8mF6SNav03Cu2W4LmGIPy+K0EuypudOdlH1Ghv0or0qZ0JB8iWPTIo
	 gR1ajlbj0BItXW0pmpfdillyWtjlpcOrwCP9SZhc2P7kBaq5PDql6kGtOMQy/lq9Ycv0N
	 ATnMfy/kYErNTJowua0BS0C65gdqXx3huRUmDBK6mgPSenMAB2i6trG3sznQu7RTZNg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B91441F00AC7;
	Fri, 11 Dec 2026 07:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972744;
	bh=+y9sMMv1yRwnMz41d3Hm5+Qh5wshZzmXhT1+dV17OZs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=J1Wvl9lss9uPcumDTgNcHmCJnHy9R+ZXyegpu/iANgmXRV56ASG0J3PVCxqA+obuo
	 ZeywQHGLbILn5huBqb2s+hWvIomOkNb4+ZMFrTIM1o9+WEbPnaGg/2tXUAmfYWs0Gs
	 MFLNY+y+Yp9bTKZeeaAD6A5wwgC0TNjm46FKvc3BRN9S7A7I/i/OCABsPUJZXL4/k2
	 4AOERS5UpUuHVFJ462aYtt5rxY9AbDznVk3KVc+t3O7KMXfSMtzBoABxg5Fdb4C4p1
	 z3RhH3tXWWhQH8++O59xrK67vWV/b/mBCckgzlSpnTQdWV+sO63gLMV3ZWsE9OqhEF
	 nyPMUaUnCoZQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7301B5262A;
	Fri, 11 Dec 2026 07:05:25 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:07 -0500
Subject: [PATCH v7 21/65] mm/khugepaged: restrict collapse to common memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-21-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Harry Yoo <harry@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Rientjes <rientjes@google.com>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dave Chinner <david@fromorbit.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=2345;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=mn83NMQ104XZl4u+X73sgv8id6k/ezSNv/ZGkLOR/ko=;
 b=ykqd0Fofqw5c3egL8S03U3XRb65j2olqWo0MMBIxgfbRugzhBP4fqT6M9mtAo3BeJi8V+fbOe
 pbAIpTuhvL8CydkK8IuSc96iqd1nlyrN+TUkR7inZsxL6sKueV+1gTa
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: oezqysrtxbkkbnewbcof8uwgaffwiaty
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D5340180014
X-Rspamd-Server: rspam01
X-HE-Tag: 1796972745-379314
X-HE-Meta: U2FsdGVkX1/ki1Li0ugH2XW6wJzHTURjGoOe4hsoixweU13vph0Ae7fGz44+T2Lvto2ccbuq05t+E9gkDf9A5a8CI3WZCrUry4k4NRLx0wFMbIHHIApdBCfx5zr3hKRjrR+05Mx0pJUfm1+e4bwJG2BGismJ9+XvVjLY/sOoIjZlpzCxof5lyJJ9sbfUaZJZrZGsJIzb8Cn5Ai/pga3Fu8Q+K/8LvbAkdeZch9ac5iPkdBsQTugysnS2Nxm5J6x6/y/XEk5jYF9k/R/nldvyROwhFOkc+1cCilbibbC+Q/qvSTmlhEu7xSgNqXCMdw6iv7rFaTpWb/DHlPA1xcNgzRAxHil3z5kMU8iwRKdTFKJ/r1ATSUWSICm6BMvFsg8jwiTpxW0+0UE8qWq0UdJ9i4QvYPNLzFWdk/sw9My0KVDW77y3iwPMCQsHvYdjU0C5Twt+ZMBDd8SvkeHcH+0Tpjyd548lbO167sDst+fQjGDQg4YEZubl3UHO9xU2srPiggjoQ+rqAWLqZLWTBAddq43q6tNUx8Uohe4jBBScWtecB4fR44g9KIblF6wwXN0xYUJWsXitzbqMt3b6b/EkS7W18wHj7ECFIBxqM8a3iM2ofMd9IXaG7RQbUE6OBcUdV+RMduKts0Qx6C8OrVcHbK38lz1R+dMQKY8+AmWCe9XX1mtMPuzek0PxjLr1cN3RKjNGx6arnj6H5MFRyMCE4eTSPYd9dl/SuCDk8LxpLcX9/4njGDVSYgaKYYhhMs9oUyRKINuSfmyJ1yavqsW3kCZK7BZCSDQ8ZE5yCEZvuTiCeekLWhbDxCwAzR2T84briEcwxrK0/xFU6OHFa3aXa92fH0WGZWvH5MK6A5zB5zM4fZ/M6+gOedcSAGfFW9NU7qomhdSfhfg3l4agLB4knEk1UZ4apsynbIj9bdH9XGQZkWiprogvW+ccSSorZCUveqTgF3vtxPCyYKGTJSu
 wb3xONK/
 swj0JrpEoOV3mY4vOaHgdtj9ScT2gtOozTwMoTnzbCo3yHV+a9l/z0FGxiGiDxS1lOif5w2ym18t+GKC4dAi+R5N7qBqLCCHs+GLm9+UP2dzs84lSd2unSzpIZfZuFSoFq8/HqpAVv9wgqtNE4CoxEI/pPQziWGh4zwViHhOk8gdeo5DNUNZ2RbuDUAgJRWPfncT3qVltjLQF8o1j0/uOQZBN8IIbURoaZiskIweOiMe+vVVkuqIAGTyo3auINYpI21Pm43K5NKsNsmUxjPQNJ6/wBqJ77LpNYOBhx8Wdx00AA7zoOxyYmgAfLmJa/YmGSlKKbQDHEQpa839hH+GAeymMylRZ6DTOATkDY9CjaD+BRWUaU8FKqY3kx9HUNiUz0eDRc68I/7QxQUuFcT/LbuRsvXn9wtjlbkksnRviJiq/Djo36oxPddlh3dvp+WO0EMw3CROvYsOuZMiiOWqYzMok+oOmFMNX6dULbFi/CT8DCnHT8BSdYVBirhyOhY6K3JgeiM89yFha7IS2YzXIkFKBqmB+JX/YvPnwBr31TKdAObZJqCUwviPsZhnTWsMz9aq2hz8H5opqjKXn5LGB5bAa1YyrSHkYRv3u2n/fnMjUikHPC69s/vT6Tc7zQO19FSa60ZM9D9hXOqWUzkBx2CCMt4HCq842eudRowFN1GZSOwbxXOhYhDKrGpnBrhuVYKU/P8q5zBiEEp9pMWFYRJBazTaSLgK9aKUw/HLTgAd21dpwG+VLcFtvkh5kzjbJ6uypIbEyJoMq2LA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Collapse is an opportunistic MM service and should operate only on
common memory. The anonymous scan and isolation paths already filter
zone device for the same reason.

Replace the zone_device check with page_is_common_memory().

collapse_scan_file() gains a folio_is_common_memory() check. Page-cache
folios are never ZONE_DEVICE, so there it only filters memory outside
N_MEMORY_COMMON.

collapse_file() rechecks once each folio is locked, since a folio can be
added or migrated after collapse_scan_file() looked at it.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/khugepaged.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index cad9cb7b39ad..f9cc855e4666 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -628,7 +628,7 @@ static enum scan_result __collapse_huge_page_isolate(struct vm_area_struct *vma,
 			goto out;
 		}
 		page = vm_normal_page(vma, addr, pteval);
-		if (unlikely(!page) || unlikely(is_zone_device_page(page))) {
+		if (unlikely(!page) || unlikely(!page_is_common_memory(page))) {
 			result = SCAN_PAGE_NULL;
 			goto out;
 		}
@@ -1673,7 +1673,7 @@ static enum scan_result collapse_scan_anon(struct vm_area_struct *vma,
 		}
 
 		page = vm_normal_page(vma, addr, pteval);
-		if (unlikely(!page) || unlikely(is_zone_device_page(page))) {
+		if (unlikely(!page) || unlikely(!page_is_common_memory(page))) {
 			result = SCAN_PAGE_NULL;
 			goto out_unmap;
 		}
@@ -2397,6 +2397,12 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 			goto out_unlock;
 		}
 
+		/* A folio may have been added or migrated since the scan. */
+		if (unlikely(!folio_is_common_memory(folio))) {
+			result = SCAN_PAGE_NULL;
+			goto out_unlock;
+		}
+
 		if (!is_shmem && (folio_test_dirty(folio) ||
 				  folio_test_writeback(folio))) {
 			/*
@@ -2737,6 +2743,13 @@ static enum scan_result collapse_scan_file(struct mm_struct *mm,
 			continue;
 		}
 
+		if (unlikely(!folio_is_common_memory(folio))) {
+			result = SCAN_PAGE_NULL;
+			failed_pfn = folio_pfn(folio);
+			folio_put(folio);
+			break;
+		}
+
 		if (is_pmd_order(folio_order(folio))) {
 			result = SCAN_PTE_MAPPED_HUGEPAGE;
 			failed_pfn = folio_pfn(folio);

-- 
2.56.1



