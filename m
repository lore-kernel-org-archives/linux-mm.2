Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F705606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDIVrgxG
Received: by kanga.kvack.org (Postfix)
	id DB3E76B063B; Tue,  1 Dec 2026 14:03:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D642B6B065D; Tue,  1 Dec 2026 14:03:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C53866B065F; Tue,  1 Dec 2026 14:03:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 988EA6B063B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:03:16 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 217BB160FC9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:03:16 +0000 (UTC)
X-FDA: 85496337192.18.B611BA6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 2496B1A0019
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:03:14 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BDIVrgxG;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151794;
	b=OfyPkXwlXcj1Q/XF0zJjZcsqfIkBuJTDsrIAFhSx71pYZ4k1ku30lauNa+1lS27idnYdWt
	sTsq59VxzP7B9fk/d/0+bG2kKS0fND4XHsFR1wCC6gqpAKWuWscpT2qBStlSKZN3JnIN8s
	R+6hECfPdmAsZVSny2qdZggy4TXjJAs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151794;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AMrrTImqkKkVHKgQW312I2rjQHo3T+nXsvQfYu9eG1I=;
	b=23SaQIKBIPtUcfG/aitYGZGvPBjFVPyVMkpxBatSnZyTRmaIjxHqClLEXIMOTnXXNO7c3T
	deCkXuO7sZp3yc98pTzz9371he6hPDZU5I3RvVE3ixbtGYgtofgUZf2Hz6dGKqRnkIKxf2
	Kne5eOG6nC6J+NRa0FKB1LCjS4529xw=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BDIVrgxG;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6242543D57;
	Tue,  1 Dec 2026 19:03:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 466A71F00897;
	Tue,  1 Dec 2026 19:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151792;
	bh=AMrrTImqkKkVHKgQW312I2rjQHo3T+nXsvQfYu9eG1I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BDIVrgxGz0OSMeEiLNdlj1iAyK8UjFuY5Kio4wwHCKmT8JS/c89bzX+FFm1zHkQgy
	 yMEE3Sh5vTyto0TJBi1qq45zNp7AHjxH9YlyUUUgX1lzjG7yZpqpdq7qXJXL5Fg6y3
	 QJJf2Fv6fz/rjiG6tRStt3yzIDvGnstRkI1lSQh6xKP/9F2NCscACkflSDOQX6fblv
	 fYs7wui6OOCGIjJk51S855NHFcerXGH5sq1+9ftBnfQSpDBQ4kayMYJa2/J6tsQCy/
	 r3anuSuuE457VboeeZH2I+HQVgOPcpgJDGd/ffTwbNfvCPXq29HqhGayuierqWpE1C
	 8ucTz/EELJ5/w==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:09 +0000
Subject: [PATCH 17/17] MAINTAINERS: remove inactive rmap reviewers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-17-a20c7610600e@kernel.org>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
 David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Youngjun Park <youngjun.park@lge.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, 
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=913; i=ljs@kernel.org;
 h=from:subject:message-id; bh=CQHH2AcyCdiM6YQ8J5KrmKjgnWXrhcx15IYIZL7t73E=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf7lX1DSdlRJ1Px5f3OEUIFhQZxqgdV54flHD2tGF
 4bNt7PrKGVhEONikBVTZHn+RXx/kEjYvM4L/m4wc1iZQIYwcHEKwER+/mFk+Py1Ok+Ba2n35W1W
 jnOV7LddCdkeO0OaLWv3Mq9X/DsC0hj+aZ52XHy7XvXyz5ZXchy7Zz3ed+b3ly73qp5zmwtMxR3
 /MgIA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 2496B1A0019
X-Stat-Signature: 43kd4cou1sncpa6ianq4ydi7hp64w1ca
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796151793-644112
X-HE-Meta: U2FsdGVkX19UlK+jx8GGkPi37YrXMfpE/QH6Cqact/sy3lZlTO1lFhI78f2xm1jybfoCAxS7uUU4gdbRGVzJc1Vic2lmcIcEZOGvnTkJn70E0U+a9qUCXeIddaOHETK7rbtY+ZiDkmP7nfDZwiEt2yCFrXy3fY+0birGe3NDNu0q0FlWoEB8cZlIaQ/GU7BIBLqS+Qid/AGCCehoPwZ2HkXCKMnepDhO7NHOvqk3OW7or90nfjw7W1XwQih6us9dQ1n9YZ9UF85Nu4niHgi0Hr7FmPSGEmCroNh6szwKFil2g64WsBOM2ApmUXlYBK4jXC2q2FRKOYD6i5CdON/WBJJzrfwtyp1q7o4qAImFoAdQhdcR5OrZQt6sUiUhwyJNGB13WosBH3Qk4MbIflFPNw5FXCGPm+S2ZwhSo8heRiJm7w2Hzv1RkhxqwMv5soW03klleomlEwDqmNog4TW4D2oquKwmoQItZcyuzUElZ7NGLVmRk76YU+ewyxp/ER2ee/RMp0Dw1o2CWCjj2F9673ZzQWvgQnF5sm63C2GXT3dfHmTlFpGMo0ekQBk1Z31gWcUNJxObkL9ag5etiSmAUmyNjaCnNMUtyjgMQGee/2tVDQHauciawBvlcKSX2k1Mn7LCbrrqSMTRnAjEeUHMnGTF+aZbD+Z4M9J1NuKb2USTfUQA++CkJyQxLU50CclInsDbdbksSEefDoleGak1F0BhhbZmKTvAmzCWcScFCVcfSdKR/zSMbuWJX0+d9sTi4xfgxP7tQ9X0ZRabNzYfsiUpHLCaBIs99VzuMYf/sYTcOfntmB6LQutvuxtixwdt/b+JqJ81fSnKDnjUZpNFJRflUAa+x3Vzx/Sd6o2gTa0oPpAJAhn13SB4v3oHj8eWgN8A3xiDDVz5sQIH+R5zJbp8dIFVPLk12gHAkWMCXBQcV/dZ/r6m/2+AoV6yc+LUEHj8qSsU+rD/h+sUiyc
 Uq5x7rpL
 dn4nyd5/j7AuGKFfTpXvbuOwspb2niJGE8meENnv3QYA5zLaVKhLsjdpPurcZ9S6L/vxkaCep6u+aUQ1k1Utl1F5CAldxEEs8ovfo50OWVaMEbpci3E1d3aFl5TJwKkfjH9EMFMvYj8mLbcPdoKw1TQB0LCd1WmxcztsFOeZKZ7vzxk6ITOW1E4U3CqAzKvQrJzIlxoCrebg652tvn7yLKggaUgZEj9Ziwzzh2VlHv/0jDz/ofbTC5yUdAF60x6ZyGJMdQWze3+YOfu21d3hKQ7a5OVlRMjOuNWLaAZDB+c1OyuO/8trCCVyQg9jMwRsMrHGaov3BXVnbNejzYYk7qr+Igu99HlgzgdTnsJiAIxj6CW58u4UTEKdXitAFsMWHZQ1bQYUatKf5kHwmh9wlcmXmy/TQpSxdGhsKYPseiOBmumJQVtBaRSshWFwTY5Tpez4zB1vsw2dUqVnIoH0138lgYHye+vBALwADypR5Lmn6hh++rXC4hjcNK5znUCm09OWd3umcH2Sq3zASH9OyDz8rBQto99e1YfEma5iXTJS28YgE8sdfPVuztDdogMJ6VleRKHFHxRuM3WHJVL8IYd8HRAU1oNhfIawKCv3SohXPlQFhRzUsJIBRZ9A72pllPPR02EY+FnkW4IWIs7TfEh1YFleX6kgIdThycg2Bb23IUCyiLqJuVcqGPqr4iwQ1vT10VTCJ5hNQwxdwCY/TrJ56Lno4oTKwjJH/K4+UbQnLM8//MDgT3IKCkQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 224 series touched the rmap entry, drawing 1,106
replies (139 series, 648 replies over the past 6 months).

Liam R. Howlett - 11 replies, 2 over the past 6 months.
Jann Horn - 3 replies.

Remove both as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2888332038b5..8c80cb01211f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17796,10 +17796,8 @@ MEMORY MANAGEMENT - RMAP (REVERSE MAPPING)
 M:	David Hildenbrand <david@kernel.org>
 M:	Lorenzo Stoakes <ljs@kernel.org>
 R:	Rik van Riel <riel@surriel.com>
-R:	Liam R. Howlett <liam@infradead.org>
 R:	Vlastimil Babka <vbabka@kernel.org>
 R:	Harry Yoo <harry@kernel.org>
-R:	Jann Horn <jannh@google.com>
 R:	Lance Yang <lance.yang@linux.dev>
 L:	linux-mm@kvack.org
 S:	Maintained

-- 
2.56.1


