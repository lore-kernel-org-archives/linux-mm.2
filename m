Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 709CB606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:16:07 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 89B576B05B0; Fri, 11 Dec 2026 09:16:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 84D256B05B1; Fri, 11 Dec 2026 09:16:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7622C6B05B4; Fri, 11 Dec 2026 09:16:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5598B6B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:16:06 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D2FEBA7D4C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:16:05 +0000 (UTC)
X-FDA: 85531901490.10.88844F5
Received: from relay1-d.mail.gandi.net (relay1-d.mail.gandi.net [217.70.183.193])
	by imf30.hostedemail.com (Postfix) with ESMTP id C560680012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:16:03 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=none;
	spf=pass (imf30.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.193 as permitted sender) smtp.mailfrom=alex@ghiti.fr;
	dmarc=pass (policy=none) header.from=ghiti.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796998564;
	b=EUjLtQpKhpderQ2DvC2raKYNnxU99Dbl7uE4JSjsUNbyXPVv5T6n11g2UVIxJHwgJ3CJTb
	WQCfw+cIGO+0TyQdBUBzB2EeqtWbKlwh8aZpdbno74oes0aF8FubJHz9Rruuu9riYPfMDl
	I/fvEuWwT7ISTgElmmeA4xors0iDgOY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796998564;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=un3vPZBnHr1KuazCXDt8fVXUiTf4TiRPIFX7jh+UHWg=;
	b=FGjqy5NX8yDPTYeJ7/QMkwJ65l31vQNQRpGNsK7R/DD6aTp7kCbU+yYXBISDdvkOZRaf3e
	eE16jAfqLC8pIXg9kY1LvaayXioaSvwkHRCxrg+ultvrX3zxde1nNh3Gzb+dnVOSTQRQBz
	47QV2DwkAo5NLj3iwVRy/Jb8IqSaGCY=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=none;
	spf=pass (imf30.hostedemail.com: domain of alex@ghiti.fr designates 217.70.183.193 as permitted sender) smtp.mailfrom=alex@ghiti.fr;
	dmarc=pass (policy=none) header.from=ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id CFEFB3EDFE;
	Fri, 11 Dec 2026 14:15:56 +0000 (UTC)
From: Alexandre Ghiti <alex@ghiti.fr>
To: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Joonsoo Kim <iamjoonsoo.kim@lge.com>
Cc: Kairui Song <ryncsn@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Alexandre Ghiti <alex@ghiti.fr>
Subject: [RFC PATCH 0/3] mm: swap: keep the shadow displaced by zswap writeback in folio->index
Date: Fri, 11 Dec 2026 15:15:45 +0100
Message-ID: <20261211141555.1093608-1-alex@ghiti.fr>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-GND-Sasl: alex@ghiti.fr
X-GND-Score: -100
X-GND-Cause: dmFkZTFtxhsQ7QovQbW5VHYLVQiThEOHhyFjZBsPzlpT6zS4opCC1aLzeGxCETpcuyEwBZpU5kIVQ2rKRnhI82QeNfOkOBbuE/S54IVk4SOBYX5jtZJmA72ZbsvqWBnxCMRDTR7Dx451BZQXlpxWuyDQE7xxM0GotnzZ6CFS2RwIqsU/3F3mTQu+qUBfYcKEd/DYrmln6alJUUbLywtmZd2SxK4AulEOC0AhqizXMf6V4lT0VS4FSKDi69FGecM3FNKuYzNM9QGuO+WmPukT2gXRAGkYNLIoTRGbPD1WBat5OkcN3/4zQxzdW8AS6xxyjke7G0qd0697pvpNhpHbit+kkSSSA51eIzn5tJTfYIFjnsFtj6Leh07LNlcsL9dA02ILv64QnNjtj5TCI/Db8/AU1p2xni2/Zbkjz4E8Dlsh9YhDm8AHdtqF1yy5zlxMF7Y/FCLK0HAvcU34c7pTZf0P1vGj7m8yZ9cQgZEIWtyOfISyG93JWH31steBoYcf5F5FbC3cd2iEp3dppt2tElvDXv5fEIiwbHYO3kM65+pghUs6rpL2UEej+z2H8yzb9Imd/PTgxMmbiqMPRG27YulyPSKnGlGpvZnn1NzLqy+0+bNHn4hhvYIjB+qa1hEHRUif21F8aeUIijRct5+z3TYYCwY73iS29A+uRXXzDQsunaxzCA
X-GND-State: clean
X-Rspam-User:
X-Rspamd-Queue-Id: C560680012
X-Rspamd-Server: rspam03
X-Stat-Signature: edahadpg7pmppkoddme47xpqzhgkefoj
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796998563-300135
X-HE-Meta: U2FsdGVkX19tJB5gjB2CzXcbD7k/CUTpcf3XiYxDdKXciNxFSoT7/AXQ5DEL3fbMyA4TNCIcyBEJhlSPyIuBvjF6XaGM/cZvSQBuJpe6TVp4oDEKsIo+beCnbPdESp5xjhijn7/8g6F1tchWBXclyXYFg+/t6iPmMCLpawWJFSpHvG1F5VQZ6TK/mNPrxdeUgfkmH/3SGRxeR2hejSf71HQHo1ykL8z+f+XUaKISrk+/HiBShbSlR3IIQK1y1HBjD4iyovb/feGBYY7uay+aRzhYnFf0YzTxx8QpIXS/fL5WM5Bs2BYdnrYQdtskGx/yI1GChjRNUQnpz8W0v5BeVF5AHWArJm8iWsXmSML0Q6+5sxSR5zmSdDvIYH+4JXt6frTlhL8r+aN0d6C09a/A+2BvZYmeWYZluG/64HGuJNG8UqgXfWovbkmCPoNASazQYVAlgpz9+8b1VD5Fl92zrcWgL0KV17csNzmcC8EPDhr6WBlXHPHXOaX043XSp7sH6svMTik83nOynh95UnypTbsyTLev2yWJEkqRIAkJoaAHTN2NFu5DrkCOPNAxTFK9Jzk+MGIFLxZvzrfPuXJHW4hLjrfnfLvBVlzFWfUYzwhpGV64W9GxseJ4PxDpndBWDlJzuTqt79nbT5FZN75pDQ+Js3HlZ1IhW1Oh42iKMBCaNfXDJwBiQw1ZE3OgJOkaHHlMIS4AQ+uZq5k3rkl9e6TaweXhaKgFN7BHntOsuFlhtG/680jnPY/Osz+yYX9KXjcaPQ0wkYcvYvuTF58FWcyeQx6pypSQIGnr2xRUrdBYEi9cPcNXj2BdDsB8c140onk6eSSuGfsPgLbplvz0cF4ydznybTXgx2G+P3k6tTLTI0iHVsfBVigNcsT+i7dob+BLBzdBauxpt5hb+M5azDUnHWKECDlqXHKimU6mal6AECW00VxUeH03L6HoKWWBwBr5hFW9Tk839pkDjMj
 T5UlNjYD
 K4GSCXEL3PRnSlO29vl0h9rsQbHOWJgI84JzDCZheRxGt4oNAPULVp0BOWrswuT4YJkBwZd/FvwxFFOSXDBWc+9X0tpasH2EF97ao2XNO1sK9fSK/Lc14HpoJ61Wh9bQb5hps+rK72mXZ6XuRfj/HTF5vqh8ibN3nOZ4vS5hiD9YR+ZAxa5VFgQQZxELPCOw+vbiqy6Hcms8JbP/JWrMQN6gmzFjVx7Vq4pFL/FcZaNpXYCcxcrB8RrmvlvDLv2EAEDtOYbfI/NSQ12SsTc+3ieldVg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 1 v6 [1] stops zswap writeback from counting its buffer folio as
a refault, but the buffer still replaces the swap slot's workingset
shadow: it displaces the shadow when it enters the swap cache, and a
new shadow is minted when it is freed, at writeback completion, or by
reclaim if the completion could not free it. The slot then looks
recently evicted while it holds cold data, which is why it was written
back, and the workingset bit of the original eviction is lost.

v5 [2] kept the displaced shadow in the zswap tree. Kairui suggested
[3] keeping it in folio->index instead, which nothing uses while a
folio sits in the swap cache unmapped, and evaluating the refault
before the folio is added to the LRU. This RFC implements that: the
zswap writeback buffer keeps the slot's shadow in its folio->index,
and gives it back to the slot when it leaves the swap cache, or uses
it to evaluate the refault when it is swapped in.

Kairui noticed the same problem with swap readahead: a folio read
ahead evaluates its refault when it is allocated, whether or not it is
accessed later.

The main question of this RFC is whether reusing folio->index of an
unmapped swap cache folio is acceptable, which Kairui raised too [4].

This applies on top of mm-new and patch 1 v6 [1].

[1] https://lore.kernel.org/linux-mm/20261209081416.1152860-1-alex@ghiti.fr/
[2] https://lore.kernel.org/linux-mm/20261201175729.790028-1-alex@ghiti.fr/
[3] https://lore.kernel.org/linux-mm/CAMgjq7AicLjfOe5RVtkPCmzqNQSf+An+OzfwevkVUwxqyAT=Zw@mail.gmail.com/
[4] https://lore.kernel.org/linux-mm/CAMgjq7B+izNFqHHYdEg47HU1QBx6z0tTLCzHidQPB4eR+MCppQ@mail.gmail.com/

Alexandre Ghiti (3):
  mm: shmem: don't leave a stale ->index on a replacement swap cache
    folio
  mm: workingset: handle refaults after LRU insertion
  mm: swap: preserve the shadow displaced by zswap writeback

 mm/internal.h   |  1 +
 mm/memory.c     |  2 ++
 mm/shmem.c      |  3 ++
 mm/swap.h       | 28 ++++++++++++++++++
 mm/swap_state.c | 76 ++++++++++++++++++++++++++++++++++++++++++++++---
 mm/swapfile.c   |  2 ++
 mm/vmscan.c     |  3 +-
 mm/workingset.c | 69 +++++++++++++++++++++++++++++++++++---------
 8 files changed, 165 insertions(+), 19 deletions(-)


base-commit: d0d65ff2e433e741c23715e8359c4a248d432179
prerequisite-patch-id: 5d3401c0f3589eb78a6fb333d48b5f9f944dbcbd
-- 
2.53.1-Meta


