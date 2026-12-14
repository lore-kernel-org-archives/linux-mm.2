Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96C89606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URkClCME
Received: by kanga.kvack.org (Postfix)
	id AE1AF6B05B7; Mon, 14 Dec 2026 05:16:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB9746B05CC; Mon, 14 Dec 2026 05:16:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A97F6B05CD; Mon, 14 Dec 2026 05:16:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7AF916B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:16:00 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 100321202D6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:16:00 +0000 (UTC)
X-FDA: 85542182880.23.68635D3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 40D9C4000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:15:58 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=URkClCME;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243358;
	b=Ge6A9zw4ptDfCiroeJeJYqiwbSiP4knJn0GRmpcfvHT1D0KXPvqR1THoC6lDgvOvqFKrxk
	yplO77Ww4SR8PXRw/mqgkUVEcSZKJzi3Iaq2mKExFC4hTMc+egUu/vpzm7fxrJMMWKOlyW
	s3jqqOP2NUO/+8dOFkiqszsW08MC1KM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243358;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N70eBirccSoZPX+lLzhxb9ZbY9PykhDNkqAWiLlg0bU=;
	b=UQmjMTFItFyjVMYluVcnLpht57GBTGqFcyVpM7GMTU5aA6g2LAxnnA5RfXdHcRToqpCp5Q
	klqyxKrCc7C1oodrBkJPi11Os6SgmMAvQ3ddJXOF+B/w6Ko1BIuzwMlj8nFVe95/Qgahf/
	rk1nh7VR2ejAD/jGqPKdG9cfzb/ycRA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=URkClCME;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 796E64420D;
	Mon, 14 Dec 2026 10:15:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D27901F00936;
	Mon, 14 Dec 2026 10:15:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243357;
	bh=N70eBirccSoZPX+lLzhxb9ZbY9PykhDNkqAWiLlg0bU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=URkClCMEw09DpbN0WAt9KWzDBmrmsCIDWSLJeq3QIENKzLZ1OQfN+8trcWqsba5ht
	 Tn0qakfd/UBNK0hO7wpR0DnRQz/lmTsoegklZwG6VZR/Sk2UYdpiUykjvERZ5hzP2l
	 UDG9zlwRjeenuG/6wF24UFsJ29sg6v41pwJI2CbKU3wVTI2zPO8UL0Acgebx8AcT/r
	 qIt/OpEBBf01c7GUE++cpTO4FIf5gn0jgbqwhUafnoORlNkO1ZY3ENW/XJTOSo8TaW
	 mx1WE+ZVdymhAl7uyc/ZY+2fglQQrguzOA6098Trwe00RjhMOZUebjHU1Gd38SKrZQ
	 K0NuNe47CqaJg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:20 +0000
Subject: [PATCH v2 12/13] MAINTAINERS: remove inactive VMA reviewers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-12-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=880; i=ljs@kernel.org;
 h=from:subject:message-id; bh=OVtZqcr8s9NUc/YEO/OuKkcX2XwtoOZ1PBbxM42PWsk=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlDzpETntVlha9y0Q0b+6y4xM3hP5d6vzX3aXG/5dX7
 olg04J3HaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZiIiwcjw/yC4i9lotfbOcQX
 61a+L/q85IOLkN6VtFd1jfdmfHmpMJHhf8iauusFa2b8qtstNndDzxt/vVCZBe+uP1WvXCJ36Sb
 XUg4A
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: dmi16s99iu394g4wbbzfbdzu3cdkc6f4
X-Rspam-User:
X-Rspamd-Queue-Id: 40D9C4000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797243358-839568
X-HE-Meta: U2FsdGVkX18cFSi998RNwS9Lr9p5r2bLUSGPxQdEcaCc8ZeFrRCcXQZifnfSj8EYlUCYu4aEp7EawdPBwjW8tW+z2ZSCOCNZGyqMnd69zQRXtn9QC3vWPCI3wffQpKJa8+ETHvPtK5g4dyIsn8AWessnKiNQ/LEsSZb9I1HESsFc0WCjU1WiZFA+kZ93eM8QaDusGlrTkrRyurnMU9gRUKYa1v75QK9RO+/nGxpoT9lgVJpcUaLrENjrXja4bll53JUrtRJhk/nvPrQScAV2LYReTzog/sjQIxs4c44ZQPKCtrB2og46vSjO6svkI+ZNl1ZgPkFgumyLIOt6h7QMUXl5WMch9Y+nWcSxkuAcoT0JB1WGnG63m0OV3y8HQzAhA+dRR1sIf+My+wZGGC346wFo44V5RhOaGIrtBz9VlUHFyROWQHwNUjhBmCl+9xvyx8RxaEWDJH4YLk6ZhkLocX2qadBVGb0SG1IYtxVTnVnONgbfCqeq3NyNNomHgdpgh+dLyC1daw22ETTULN1BVDdiAbTK0mDzFGm1ruz/mNXqDPR3/GHylPAj/GLiT+qVpL0o134XJPbw+Iek4TL5ovR43YdZYZ9CJasK00zKYgDZN4r9BwEgSaRtx6z3nn4yBrV0O9oGbsRu3dBIPpS6ecGdbQu1yRhXRtvyt6u5AVNabge4u9/WdACVqBYpRUGeJJVK7sYeGHT4JBJPIV17hiiVBWj6a7TJcgiK9YznUp6Ey8a8idBypjZm98eKrzlCloPT7kJYbwbnSO/U5Q145HwpEzYNFK8mM2MT3nFpejH1DL9fm7rJkjPntFSPC3jD7Tq+Ib2Gk0/aqh8NE270d4UBfwELdR4xP7gTgbv9KajSe9SAoK18q32BAkpaXy6zlQXxlJDQa+ZcSnxRWVasu0ywJIC0S3VXuZh1vEa5M9pZjPtK8+B/aRuJfdSuDNs7deLeR8bI91Js3bKDklH
 PAlTGSs+
 2PYvAatsN0IZabvgGoJtfHMUWqPEnVGVZqi1+Uuxd0vIUG3e53byMa0nYb8SPAg8tFEK4l/VEajkzjv2WOclJsi/bx5pIGf1piYHBoKoAT0zQti0DjwhRTS0ndPoA0WwuD6eVWIyIdPVCvN9PX3D4AuNUKQpAeh7CsT8A+1obrXz9j49TI8Sdwu4QQwE8T5vivnqueEHYfNlR1hhtaksCiHiITOg+I7zcUe/Qo0cHspiP7E/qOQyTTQob4WhkeQRg2Z/gdfOfE5co4nVs3zYrstwNDWMNo5sMulsloQU99AJlF2CJ8C4MS/Z/Gc+S7C9vTFM8kDOL/0Tws4Ut+9xBGfwLR3UNK4kpadMoNK95SNeXJxRaDT+3PKK3+x/PLevhWb/E+qD0dhDEKGu0v1gq0W372xlWnV8ADnp2BIkKQxL/5zRBL9Jjt95YR/+rIn/p9Du1KqLRhtaMa4Jp468YZm7PmW6BDKq+wN5DYi/YGYysLpM+nIIkK9Oo9qDqqI+JDahw7zwCwBRlwf2xnJUsLtxNPxDwLv/X/RvgvTFTJ2whT2unzFeCoAYa1HaPg7YnYa0VQ1HN5XuHFPnacBMZQbHRcmuq8FpK9+zl8RE6RDel59LcMxt7y4xK/PUePFSf7cTW7GBOyvP6ad6VHkoocKGdWmcA9R7kISNSZTTVrcTjagG3efgmXcNoTQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 526 series touched the VMA entry, drawing 2,558
replies.

Shakeel Butt - 12 replies.
Jann Horn - 10 replies.

Remove both as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9a0fedd51f5f..baeb266423b5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17950,10 +17950,8 @@ M:	Lorenzo Stoakes <ljs@kernel.org>
 M:	Liam R. Howlett <liam@infradead.org>
 M:	Suren Baghdasaryan <surenb@google.com>
 R:	Vlastimil Babka <vbabka@kernel.org>
-R:	Shakeel Butt <shakeel.butt@linux.dev>
 R:	Pedro Falcato <pfalcato@suse.de>
 R:	David Hildenbrand <david@kernel.org>
-R:	Jann Horn <jannh@google.com>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/vma.git for-next

-- 
2.56.1


