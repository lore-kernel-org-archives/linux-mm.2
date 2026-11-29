Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B021D606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQETh8qb
Received: by kanga.kvack.org (Postfix)
	id D6DB76B05B5; Sun, 29 Nov 2026 05:07:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D45916B05B6; Sun, 29 Nov 2026 05:07:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C5BC76B05B7; Sun, 29 Nov 2026 05:07:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A89766B05B5
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:07:20 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 435541605AF
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:07:20 +0000 (UTC)
X-FDA: 85487729040.21.5BE76DD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 73E2E40007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:07:18 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SQETh8qb;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795946838;
	b=7uPeL0/zXutfv+BMaPV9apbbA0xGTrzXPJlYWZ+XJQUhovb7gLmehFUSzwrmcf+SAf++1J
	5MCzEef37LrxOCakyctA15WF/+/fGqdZ3TpNuxzmf2DfdY6y99M0SGcSiHvNDRMg+WTydb
	CxLxh1EV2Yey8ZIV5KjcTe4x25cXBTg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795946838;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZyJH1WYiA6kFmRfcWOxojPnW62gqYp97bfOje+XT3hE=;
	b=zwTM3x1+VBrBrJKpasRfua/d8RvDssVZ1BfLc6xLGakgNo9Qy9If1mARRFuvnkqcvKy75K
	cZif1fLc5BkwEYbmR84t7sRtxVb3qBGORRxF4J2MXdXZuWMp2hnP9TfWoxLKA+RvXC4duF
	okenq+2oKN4nSiYlYqQVzTTuB9GpEd4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SQETh8qb;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 03FB860F36;
	Sun, 29 Nov 2026 10:07:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1E81F00923;
	Sun, 29 Nov 2026 10:06:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946837;
	bh=ZyJH1WYiA6kFmRfcWOxojPnW62gqYp97bfOje+XT3hE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SQETh8qb3eHCob/9TwAxdQwpIit3ct2e+hB/ck869pLEr8N8b7gFDUaBa8skbubUX
	 l9oWzqfCX23F7ns/nuFlchqxK6DPojPA1VnRsE/GLyCDx5pIHIAb2/w3SDWtXCBhV1
	 iYuegks/Xmceob3boIMK1qGJeobFlvwUeVelRbO7+ssqa4rXmvhRvYPeB2SFToIUC6
	 uwbDPZEzWC8k6DMhnp8p1k1+jSeH01SWU579Gyqf/rBLGrY97EytFgyu8NSxeth4vw
	 QDJlm0RHibkgsjLIah/Ct2/B8+5kIwG2seM8ptRQQdWEESqeMIoornEf6VQ7xIZy02
	 h8i47Jswx1xTw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:32 +0100
Subject: [PATCH 01/32] mm/shmem: count only the swapped pages in the
 requested range
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-1-f66094116801@kernel.org>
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
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2214; i=david@kernel.org;
 h=from:subject:message-id; bh=ZCU7/y7MvLJpu4yd6uwekoywpa5Ayt40GV9BCRjTR/E=;
 b=kA0DAAgWx+nLGEVVu3kByyZiAGsL+Sug2w9wKWldAr8ewxQF4/SqsgnhtXbhPrS9iQryF7Wv1
 Ih1BAAWCAAdFiEEUlPfMOnprn17Rg4Dx+nLGEVVu3kFAmsL+SsACgkQx+nLGEVVu3n9qAD9H43t
 3VoilWSxMawjj1slHrlTfZjkDD45Bd4U2j/O6ZwA/2JCR5yAizje3lZ0RbDfDkSWPrWp6x6segx
 aeT6HRb8F
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 73E2E40007
X-Stat-Signature: dqk56c8qxm9hqausobxjzq53zq45hcd7
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795946838-254149
X-HE-Meta: U2FsdGVkX1/NEbNpU0qvE2+KSDDz0gvBN6tgaAVtjtH3Isu3Kg+Rr9DcsEZBQkY3AL+tspemMxrYkiTP9WyDv/2a+Ucx9c05I4lbq7ja+RzdGeh+p81qi60Mepylh2GQkKv1IFF07qkbtodcM30GleUY7x0NE/H7HNvigYIkKs99zGmnKA/nclswvNfx8ybOhNiOeLBEBTEKkvvhL2JR0/O8adBTOChL4OEm5nOHKSj7pSVOl49p2Z89dDEybwUo/lRihhMp0V7pIrRHJmO+3Pbt+wNb4iXtTJYvGczmSsZUxhYvb7GhzAzUuOsZBAkW/+8c+CBpalQvs5LChcXdiO5EnU+sbXAFiQl52zdY2IccBk52JFTsVpkaiKTuaS0lIo85O2dSODiSNqgCNy6U1kuS++TDuWcPt2PWM+yx1UjI/r4P7AJbNhN4rlvKyPDi5MmqM6IW+wlrHVnMm0dJXO1NXuA3pR7WCZR9Tn84okgFINk1Bdal3LZh6mcYgaQyBiZxSCg3VSLkJBuuJy3dbBF7KKQidpobNRd+9Mf88v5XtG79UE+4lQ/itKgZg7jnQStF7kzlESDaiCLEMVrcQ8OCeH/rEX98bjFBhwD1GeqcdKrd/x66TcJZ9OmEvczcpGto4hNyeY+xdXHUDesQZXWijbAxYuh0S8OS6qnvjfeOQ+pUL+yF/gP1MkhGbXEn9nBmyXy/XcSb0ayBXgUu1ErmTZJvPWE0+pldcewaJv9A9NiAM92E+aCeAp3kjtGqS7zAzamEepWMBjK8jStp3CDv95O75ZHxDchOYTVNkFhayPaJdZbZvw+qKYuvFebC6DYmEjMNg4yNyoS9OoZhKiUQqFnKtSvbs4dIeikofRdSqwsruyfWkCHfmstVelIo6spikch5HDaRMa46hgtMGJDtr4dnVrzsjGBQ8+y0fzj/p/J908b1h1bIzPhEHWF7L6J0N894Qxq1mNeWmEq
 1LkUGo86
 fvm5HrIV2xQWCwzlXYLs/XMyrQ1IdXCXxwnPmV39Iu5AuWILHGioOkWLiFMZ8rm+4gZrFPKKU4m84G53a+pklokg2cYqp6ZeKCSU1JDau9jAtcFQrwnPP3mN1qgrgaMBfgktaymkWuso3WfT77DOoeJRh/Tzca1WWm6adWUnyhALPpfSZ2bgEpJyXEgwaaNGF6GPYWTIhXr3/B5PkvCkaudsFEbxxdmJ+v9OwBLmDEbuZEx3fUT9tk7QysWag5JYgHeyGXcvRgrSQ2DnCe6fZwpBRbviMdkkC8Ij2VyMzR7VXSgZuyZusC0vwEeG2HmOS7DMeXVClB3ZtjNXBmIk3oj8t5+4wQY8JYwvNRNVpMxOkBQY3uFU+sBFg1KVaAVIkudsQOZP6qdxk0/peAyoeYE2qYez68ASuTJ9RNn2RNsMowbsKC8Ski32ZIlpjAkbkfN8VF2hSDamwXrAun7wZ2CqjBER+YU6dmAliOGT1gakxbr61yPfxxTkjU007eEIypPD5ddB8d1Cs/Tw31it8+onoS6e8J+HLdYcY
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
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 99374b6729a4d..fca7c1f6c8574 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1255,14 +1255,32 @@ unsigned long shmem_partial_swap_usage(struct address_space *mapping,
 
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


