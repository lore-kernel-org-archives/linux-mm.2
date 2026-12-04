Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9DA4606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=no5gkTsD
Received: by kanga.kvack.org (Postfix)
	id DA0B86B05D3; Fri,  4 Dec 2026 07:56:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D78326B05D4; Fri,  4 Dec 2026 07:56:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C8E476B05D5; Fri,  4 Dec 2026 07:56:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 956D26B05D3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:56:18 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 37F38403DB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:56:18 +0000 (UTC)
X-FDA: 85506298836.19.EC4E7E3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 69E18140002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:56:16 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=no5gkTsD;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388976;
	b=vzGgknHhrxchVG/rDeSskxxpc77oV7Ka3ypkO8ZC7x0fHI7efRL4trDkHbJbOyVT+mR1PT
	uIF/TTEzFa4k1l5o6CfMDu9IvBgB6adK64Sdj4JG7xdiYMhn6rv1WEQ4L6RoPiP9DVz0kx
	sQoWHwOQfa27cWDKu/SbvzXfTjP/CM8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388976;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mb8Pb/nH/47vcEabNBl2L34p0jDEqWeM4C0gb2pxyww=;
	b=hL0W6UCWX1+jn6Uox6NO+E8LL0yfQw9QSJUt5E4fYxdVTOmMXQE1Rfli3VnrIgY9twuOfj
	hx/2YCqqxVnJGO6n9mwopubJwZZ/LBD7wfr97njF3gWQBjr4mDxC9t3HL6TaZe6kwOfD1K
	jgJOFqfkLXsCMTs2zJxm6lIU2IqdREY=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=no5gkTsD;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B55C043741;
	Fri,  4 Dec 2026 12:56:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FE3B1F0093B;
	Fri,  4 Dec 2026 12:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388975;
	bh=mb8Pb/nH/47vcEabNBl2L34p0jDEqWeM4C0gb2pxyww=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=no5gkTsDbyB2GdaSCgqHPP1hhsb815xpJwPyEbDWs+TcEseNmPP/m3AAH2kt4Lh4l
	 2QFjyQaDoDbLiHCyWEVizO9Yg8sjYspP7DOiMHTjTE8v98vwjhv2p5L1o5aSwB1CFh
	 QbfB3GY/HJST2UVX7lrm/ealsm3LQKN19rxDsHqQ1ASVVXHRl8tYn3xlWeePU0xK9W
	 r56TBF14iuHcFiPk6WtZWdCNh/OfkZz/ooYRafWP0I/Nx4LVPiwKTUdpVHtt8XQrH7
	 C79BY+CHXfhulHuJjfdUru9HnIw8N84DuM0lzuIxupZv9ZQfuRJO12h+upQWmUzjpK
	 7wA204FuKGzFQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:10 +0100
Subject: [PATCH v2 19/31] mm/gup: check for fatal signals in
 memfd_pin_folios()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-19-9aad65727632@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1420; i=david@kernel.org;
 h=from:subject:message-id; bh=yuQ8N96x6iDMJgmKT6yOioxSX3WJQnBUdNZuRn2GcR8=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtjPITDl033lCeonspbI/grZ311XfitQyYyyyv2en1
 G1rNLOgo5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgImwbGT4p/SrwOyYr2jQq+4/
 ju2tvndWHGV5sPwCm3GVVsIl1a2iRowMO13OB5u9te43D3tfaVFoX1K5YNaTS3FPSgy0nb9WH/H
 lBgA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 69E18140002
X-Rspam-User:
X-Stat-Signature: bkwraiwewyghhzxqt7uxnqec73srn31u
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796388976-303030
X-HE-Meta: U2FsdGVkX18A6DlLHZxcEffgmCBJ4Hv2mqu6bBoOsVp4UB42ID+//LqcCjKVS1eUiG6TfC7UZsxHtBqjaSeqa/bBa3CbkEOjHQrLzGem6mMma1yg1wCy4jk655iBfzyk77C4EFmtTM3hxLy1mmSychGnEXX6TDOAXLxlYn5xJCz+BpFo7/aL9K9BgpQhgoyBOqSXVOdJbVS8CPiCu91VxHYG/xXzHZ5SIExrCHjEZuubj2g1Y7ZLTEVDqwYT3gA6dpwbeKBsUDonHox5yedmIiaT6Bdi/N9UDmwBlSP8rM+W05uxiuD2i96GZGIvhQX+3UX6FpJq+4kT+SuH6uad3/R7xF5UJecqlrp3Kw7eN0I6nFUo3zr57+4aXUvVqsAlhrkATD/iRYYKsvXp/mkgC7YCRqOu+pjkBF/nW0kuo3IPQYDn9qUf1ZW2kzsAhNkGVtk+MEHi1JlyfPTyCVxi2PTLx1okBotHo7GkHt0M3Gk6Xxr5KI8bymJ5N/Vsr1VbNO6Q0Y3CIDx/aHCqFVP4OwNxH6veuLAapLIMbVQfy4Qrn6sfloOpLCqNjZC12nYH4Avo637Be7bgwnOYy84Ud1K+ldK6lOkhHkB0ZNkV3y+zvkopEv+XQzYkBPDfwZy6QCspMWDger21ehg4k/HittHfQq7l86sIyNPhCeoOI/Hpi5kMr094YwoJWuZ7pmpzanblRG4jptHkC+dqlKTX7FGC3sRcSkihxZPmhlL9kWP8R1ooiDsOadcarAiof8MdRV1HjRE6FwQ6Neumj2SnxAxX26LGOST7JQrmaDIFk+NjPO5Yqp7bGHjz9pKelgJGgfNfWHxnMIwH/sZ3BPUWTxYHEHrtZ1xctZOW+rJTjH8aZ5+V7tmMcXY9/A09FvVhUe42xgQ+lnkxqcvIZanpWBuLKp9yJlPZHY8DE4BWwecMRPeDPLTQ7mvrLN6itn1+2odReQYB/cfvHEtfA+w
 xSlMJJXk
 J/8j33U/k58bcNEc56YM0pWbbKpy15mCbtQXOBtqty9X8v6h1CISWFKFliT6gwBQjUEg3zW3N6ktLOTyoXOpDlBv0nKCDQu8+ILvdrXM/sd7WG5sxq8GsnBQ4Vx/jjHVa99HBA+uPI+oYMF1+Tv9+St1K3HULTPBcb9gPzauBrE5B6ZwVQkdiFxqNEHf2zYjBpNf7fwb6DnJmijyVE6BN7HeERkhcpNxqmFYatSgNxD7cHY1Z2I7DS4ukD0eDDII0a1dN1p8ZwJZTByA1rIMLZc7I7ei3ZffngZn7bD3JAUd49oPq3Jhv4STGR1hvzmTe+QtWrbcAHwRcPQizPhOIg0zvlqy5o9NwO3ib9LmIzELTfJYYTaIrVDUxQkp/ShQjuWLqabgQumxkezwWnVIN15HdEWq5Ruoc1lwmdti8fbO97FHZe0ekU3hNlLiP4tYylGRG4BvLvPgW1YWIle47Fs95TYTswCazblkdGXjbkKs73xJ8tce/VWqzWwZwlDN9BFPZuHbn5yNN9WUjNqWxP1rVRzJ9m3PANyRX4PujcDAyyE35dwf0892r4/WdpoeCNOb243XPabQ3ucm7nIFnB7EYd/FhLabhZR/m3krsScQp7BuoAOqi9TtoWeDgI2bBAqF7B5ibctkUORHWZqB46ddx2Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memfd_pin_folios() retries on -EAGAIN until it can isolate all folios
that are not longterm pinnable, which can take an unbounded time.

Consequently, as it never checks for fatal signals, UDMABUF_CREATE, for
example, cannot be killed while it holds the inode lock of the memfd,
blocking a fallocate() of the file.

Let's fix it by checking for fatal signals before each attempt, like
__get_user_pages() does for __gup_longterm_locked().

This has medium urgency, as permanently failing isolation, as recently
seen with hugetlb, makes the task hang forever.

Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/gup.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/gup.c b/mm/gup.c
index ec0bc99202169..a50463672f803 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3623,6 +3623,11 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 	flags = memalloc_pin_save();
 	do {
 		nr_folios = 0;
+		if (fatal_signal_pending(current)) {
+			ret = -EINTR;
+			goto err;
+		}
+
 		start_idx = start >> pgshift;
 		end_idx = end >> pgshift;
 		if (is_file_hugepages(memfd)) {

-- 
2.56.1


