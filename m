Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E44BB606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTvUN8qm
Received: by kanga.kvack.org (Postfix)
	id BEFD06B05B1; Mon, 14 Dec 2026 05:13:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC8056B05B2; Mon, 14 Dec 2026 05:13:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ADD776B05B4; Mon, 14 Dec 2026 05:13:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8A9B66B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:13:55 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id F0F24120248
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:13:47 +0000 (UTC)
X-FDA: 85542177294.06.0F42318
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 2997F20009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:13:46 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MTvUN8qm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243226;
	b=vAgleShiOpX0bVbkgV8TPmhGtBXVo6LPaH9wPO781IuIcomedyF3HyYWsS1aPT/pNDCoxW
	9EyglahLr8zxVZxEBkVOMNKCSUXMNAR2h9q17xIUdpeG27ZRLnNj7HcxuBJNRnhSq4o8WH
	yo5YU5JKr0wuR+Th/OTfraa4XJH7vDQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243226;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/k1697TujFj4T0hilv679EDYNaHTRVd7wa6hSrGcsMo=;
	b=q2j07Qi90fXXbFtEpe52Cr+TLX2Zn96MZ+EjQu7JWnK6xI4jAKd/s5WV0J4ySdiBfkBHlb
	K/YbrKCoCLsm4YVBpywk5aTMwOkAlggp+tAr+bAWjLViaqKt0m9VzkD7gt67j13Tg5osTB
	hI6jqTc1kXxd8e5NBYJ5dWVnz/21D/g=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MTvUN8qm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 410DF40719;
	Mon, 14 Dec 2026 10:13:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A6D51F0156A;
	Mon, 14 Dec 2026 10:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243225;
	bh=/k1697TujFj4T0hilv679EDYNaHTRVd7wa6hSrGcsMo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MTvUN8qmf4dO3mGchH+TOllGV5+hXJtTouJzdS112D7Us5V++vDoXAABIMW66Z5FQ
	 aPoERT0MeACri8gEgGUSIjchklKzQf5i5vmQl+vvOcbhMC/jQpz6V/F1reuQGDoCVH
	 OeF2KB1JuHmdlTZydFn6MHfa0nHI81JIwCmJypLw1rLTaNLJViXWKz1x3hrOIGMQIq
	 kEgIxUZGVRU+3rA7ySA5TqA3aYtk+Ib1IRCjDLp5lUy9O8nldLJwPXayh2vee8gSJ5
	 XPIFmIBwOJYKfWkiOokKJ/W3feSFR40+IGuWwzlqUxBuSE5DICrzGZzkE0Q6sLmqhF
	 sN/nEp+eliJ/Q==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:09 +0000
Subject: [PATCH v2 01/13] MAINTAINERS: remove inactive per-cpu maintainers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-1-01225afefe67@kernel.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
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
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1524; i=ljs@kernel.org;
 h=from:subject:message-id; bh=JDeQSNsZdeiCWr9vZZb9nEJ78j90aQAlyGNKEAI+u60=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlD9rf72/I5OBLy6jfXLv77LUDrxIXqB1Ueivw5ZDRm
 vvycnw1HaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZhIRhojw8PE6+xxV+sT2m0t
 NC4tmnxOtc7y93QHN6vabw2bXeU4WxkZZp+2k5j4+ln4iulCe80e/eLovSQ3OTnBJtVV480uETd
 1dgA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: f5hzc6oa8i4p9ag6iaqsyrwsxnxbg8gi
X-Rspamd-Queue-Id: 2997F20009
X-HE-Tag: 1797243226-440871
X-HE-Meta: U2FsdGVkX19Cu9aqOGupfQAdp3ncZX142BBdBet/IPbDcK6UM548p1qwyReU0LYEwRc/rStrnam1QZtQodmkrqBjqR/YN5B662hfaUmfTXyPCnlIKQ7X8hREqbStZLcD3HlJy+8DHPj+E1Yb42tGxfo7GROoQH7YLfKRr7mlEwg9Rx1nYE3vN+rppPWX+l7aWtaQ+8g0wFBwXL3ERpG7Rufo1I9xPd0qAv8rOcS15nOeY2ln7sLuXD3/0MWZjFs0q7+6UWcA59/4/nafAZeqY3KHC//qjpFr4F9J0BQp1m3Sl/1VjtZiJ0iIJsW4+Qo5Smq09GhqJl8f1qtXY+qT2AC3kwIeVw7M/vk1G79ZP67Onp+9tkcHfXfzO+W+mfnCsXVdWYxj5yEwToXjvGv38iWlyHYGrr7R7LX3Bw5M1AumJYp0/JKjVCdKwFzs83dPdPqQbLKsy4iRkVU5tEUKUxz/oREwI9o2XDCSDnWXqDO0KZlBTSs/ECbZz9zRyrO+1x72X8XJnzfOuOM0UaCnVJ3oR7ynC2S+hOxRG/PAZdNNNDhaVi3QS5NxbqZOjMJ+5HqXZPuOQj4gx9OawQTbNBu1XuZd6A7LVZkqX5RV6VjLmqYOpmsQFJ32+rB7cYFLvq7gEhs4R29GXSTEgj2vCRiZWMJcb0fEfnYMEjQCpRUO1bhzHxDuadVhaQ4/BiL7i+X/zonvyNjwcfka5h9iUs4Pg692G26LKCSYxDn3KYdc9bBcy4l6v0ogwfp+NW5uzE7fRqvSpFApWp/JzlQtb7JghCAdhRmCUwkp7ChVdZACMNHo4bE9B39ARp9z5778jtledVVxSvJURXSACadMTmO39mcJnRl+iKxQKfE8w31m+7NfEJGQyDMcpy12g3SaNYea7YD1UfdPjO/33mzEuYV7eHsWRgg4bkQz1eer+zIzwrVP4lCARD6WnXsLtn0TcXzehbXepx5B2jhQnPR
 dlPf5fVZ
 +ey2CT1X3imYHbjzaf3FnQUph6DmlTfTNneBqcHsnfE1h4ZLFEbBRvI06CE2aXP7aFVF3pMMRjCuuvzYPDdpo3eoLsCIYT5vbaQOWm9i5pAR4v0PS0BTqcAMon9ZRSxHsLyJ1mzwG64DenEJ5uOa7Y+sJL763oUPoTIzHO3nRVLXJI4QGKBZDiwKRj4kl6MV0rKME9NcSdJwWGK2ueb+5U7+K/4ZPPa8ORFmKrwub4z7ce9gE70BS4h+88tHbQqzDgQ/+B/aaqoWUJL9fbhkNEnN2GTqqxTocBAk1sFTfZ5gq7OSJVxsdqxJ+ANnT+UunW4/FZMzhReL6z1ISnBsZoHaZKEbDmm4ck8UKLD17f4QerWM/V+j5opKd6sowZTu/06j4LJJB18Jpvjmie6sqLD7aShF1L98Lv+5zk6syeTZD7lPS0Mq7dI6qkgpGYe0mrMLMi1MAovxeW7P7OKdv7V4QE5F/LkCWMwcjWN6Timg3f1zmDMFaiyS29v9ppAFEvh6L5qI8HpaSkYM79ZSshHHynN8EdXgYxqvJCrpAjjQ6X0xiFcq0Bt5tc5cxVvC6OGg5QeZKCyuT2ocTn27qZekfGdLyFjuOpd2Bh2RA+NJYs23xCSQVRYr4umDmnSr9wpuADel6d09ROeoRpY1czLUT7FnCb3ank/zk++IkK1sj4dXCU3shcMJK8YexI/Bvj6657TekkqqKyYm18Cc4zG95IjTO+c6iNeAwNNLGBl8vAnxmVmoDIEL+FovDyLQS5pWMRubzvSWyg9BMZsIrkL3N7w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 137 series touched the per-cpu entry.

Christoph Lameter - reviewed 1, last patch December 2014.
Tejun Heo - reviewed none, sent 1 patch.

Remove both as maintainers.

Add a CREDITS entry for Tejun and update Christoph's to reflect their
contributions to the per-cpu allocator.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 CREDITS     | 5 +++++
 MAINTAINERS | 2 --
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/CREDITS b/CREDITS
index 226a71e45edc..06d8af83a21b 100644
--- a/CREDITS
+++ b/CREDITS
@@ -1677,6 +1677,10 @@ S: 1668 California St.
 S: Mountain View, California 94041
 S: USA
 
+N: Tejun Heo
+E: tj@kernel.org
+D: Per-CPU memory allocator
+
 N: Benjamin Herrenschmidt
 E: benh@kernel.crashing.org
 D: Various parts of PPC/PPC64 & PowerMac
@@ -2391,6 +2395,7 @@ E: cl@gentwo.org
 D: Digiboard PC/Xe and PC/Xi, Digiboard EPCA
 D: NUMA support, Slab allocators, Page migration
 D: Scalability, Time subsystem
+D: Per-CPU memory allocator
 
 N: Anders Larsen
 E: al@alarsen.net
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..5bc0167f1a48 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -21908,8 +21908,6 @@ F:	drivers/net/ethernet/pensando/
 
 PER-CPU MEMORY ALLOCATOR
 M:	Dennis Zhou <dennis@kernel.org>
-M:	Tejun Heo <tj@kernel.org>
-M:	Christoph Lameter <cl@gentwo.org>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/dennis/percpu.git

-- 
2.56.1


