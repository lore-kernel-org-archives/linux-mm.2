Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E3B9606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEhg9MyU
Received: by kanga.kvack.org (Postfix)
	id 97E8D6B05BF; Mon, 14 Dec 2026 05:14:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 957256B05C0; Mon, 14 Dec 2026 05:14:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 86D476B05C1; Mon, 14 Dec 2026 05:14:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 25ECB6B05BF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:14:36 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A341F120278
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:14:35 +0000 (UTC)
X-FDA: 85542179310.30.22C1B56
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id DAA21C0002
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:14:33 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gEhg9MyU;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243274;
	b=Br+gR9kTi0GUH+xSbRu85Wq+2DLCueG751sC1JiCqTUG/TJIE93g+fdQAkCmaxnIMGD3Nv
	bTJL18X5LicSbrdXciNwskkZLqPipA6FfoAINX6JGS6MM/PNrgqSC9oLA5KZAgmTz7aPX4
	/IqUltjZTz8xvNASe8+sA42zrZMfAGA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243274;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ta48SyUKui8zX9wu0CZbGnlViR7uBuo98kL4vGex6OE=;
	b=L6TN/p2umbQNorwVOmv7N6EqDnTdtX7U2TTKcAOaTIyctJxog1JXoUFadSPG6KtN6ZsHCQ
	Ocjwt25WXRZTprxM+gHCOe2Qa4/v6qgUkJu0T/wLaI95ERb2ic4otjDmzBMuK2vdxx5NcA
	ZSt0Q2p6aNh7K7qQm9dVR7OTGebzA68=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gEhg9MyU;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 72EF46200C;
	Mon, 14 Dec 2026 10:14:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FDB61F01563;
	Mon, 14 Dec 2026 10:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243273;
	bh=ta48SyUKui8zX9wu0CZbGnlViR7uBuo98kL4vGex6OE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gEhg9MyUiAV6DyXxVrgIhaGHniYm6y1AcRsqgoPJSTE4O45dPAefA9JzgLO7OcbGi
	 bwI08tobi/U/BKsMN7T8GWwnuTs2KvL/+ffIa4D9WOX8SmFDJeUOGKVvACFGraZjwR
	 z6EU4e5Xje13+vj7O/GeiXugg+GVJJCdJ6zzTLLNT6mirP8dssc9FpYAu+RiN18bYK
	 IfDWadrCzIsOblHGYVLuicn2GGZqYU3uvFVw5lGnoIH13MBkzLFZ3t1NROmdQ2MEPe
	 BtukCpsWfh5kkXifR9wq13sJVNdLrT1KvOOgydBTt5qF9vjoPm4B1L9mTZg4g9scgL
	 9t1Jcb/M98OGA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:13 +0000
Subject: [PATCH v2 05/13] MAINTAINERS: remove inactive MGLRU reviewers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-5-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=783; i=ljs@kernel.org;
 h=from:subject:message-id; bh=/hrlM+4ty9xYr4hZmAt5nm/3cfFrZEqlEyhLq+IV5a0=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlD9obqVXt3Fn9YZJ8Bbvk5H+V2w9bLy18m/YhqTwz+
 s+5nV9kO0pZGMS4GGTFFFmefxHfHyQSNq/zgr8bzBxWJpAhDFycAjCR+5cZGa4ZFi10CF88yWb6
 saNeUf81dk5Iv7zCzkldu/rHoWWXZv9g+MN9VEJ52XouvQ9CB+Lnznyqs8Hpukn4Ivbruo3e3Ht
 uLuIGAA==
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: o6i7c1717n1wiiyyb7e1dguetfm8fiqb
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: DAA21C0002
X-Rspamd-Server: rspam01
X-HE-Tag: 1797243273-383285
X-HE-Meta: U2FsdGVkX19GBnF5adfk3LiQJ6Z5EfpLzwA8C/ORwSlAwZd8Er6pvsqMMPUUofwMXOpYmUiBBGqHIMojSzYvwrl/dvHqQbwRquxJYe+RKfZfDJaNHg6udFtzAF5FoLo0W0ZX9dKRCFMdb4LRJ7eKgAhWfzd9RzecpX3jkDtP6+70mBW4vmKrG9iaazuOSw9lTAm1lsIkCukGKbzRJ979kPsTrmAstKTPSpEo3L5kwqxN13yDUxWkTiSdSKl2u5lyHmXuM0qDXcfNBrNV8seOSs7umz055bihFqwidWy1Hvqrjjf1poNDnPDJlpL9hChEDmMYm5oLPLsHtjVkk/AQQWItc/2uEO2hVaLXN17sqrM0LcWvqXSLCZq9fjgl3Z57rHcvS6dp7YJeGH1cyImPtgMRbWFBaDS9HwE6uSitH7ctBLC8Tle6jpTxC49oMUeMWADnKLjlImBa1UDpTdUgiw8P9CBobuFEd0isDEy0fQcD6JowNJGygegNcRNuTqFecJZvf/EvMv4XYbSbCyFfvskt8jexN8ne2jadLsVGf+Y6IWKUpN4qLPIE3jy3skUm84GfanUYmjIMYHWlUtLkbXJC4l7cXI/cebESOX+4MWng7GGrsNOJv81uHE5C9mhqn5tt+0A/HRbFwmPK1421LZmqNRCzxiwgT+tdJOi7u0pouQThq+bR50WkLA6fGSsB95lfR+YyVcSFBnyS78JpEGzdr7Xwql+HJOj1s0mTCOdDBbPCL7Yuqb04FdCMBOCzsf3e1S3ezJeUHCWLfsASgKVJ1IaTEJ5WYerbEErddwgy3DrXgysW3CB+Sjtkh6HgpacL+3d63U0Rk9zwmtk4GLfE5iZz/Xd3hDJQmX2dAvbOlCUkV2CNcMHLQjxFOJVWVR/QTBZ1k3BRzQXn4RUKYVUZ/VYfbY/wO41vONdXnyVOozYwqn/7aO7ZcFeF9TA5lXR7hMwJAhgNd4MNB11
 vbZILduX
 OxGNcYOuImO+IGty/EC67fsPM1bOFJa1EFT/7IcNlUKJXGq17Y6tZLPLrm2oeHkWzVejwW7CDXhC2JXxz5lmDbmahrHvMncwWX1gEpnRDel7eOc12SqXF5Y8ADDC7v8604FUgnHi6A+IzIxjzTu/6nl94tcGLqZa0yUGWTpu4UONWgvmzCZOj2Qt0RgA5OLp4Gi8CJRK1yOhMExue/JZumABZLKut0OnhnJbSEBL3IF9V7Y9vw8j+/mQuCkI91udGJ/dufxE2z8hqWoqrZr8Zgi9ODDgy0cLukDc2bk3GB5YuXVM+YsnYnfyRYkHbA+DxapAVG7hVaJZ+7tM0fLQMee+4EjqXR+2MKmdR32pQ2psCOd8sAXApNVeq0LsTI8zVC2UCBHmnYwjoO42WgSZHPkq74y8PFL4WdJz58Mrqg767D1D4J8khv1PjsbK4cVWKpbY/sKotiHYR4kl8vzlcZ3IQTNqans6hprxyhcBt+MKLRdHAf2FKkasHjxfgD/urcephVZSn4dOs9XnRkOr3JEhcAeQJ+z9qBx0JTiYxi6U3hzB4juolSvgHs9jpspgihk0opXca/G45ffRSjl3VBvSi/tiNGzrXLoIMZNf0RGsbtipHxROAMujLRbTriTp74xz3XSGf3S2+IpVQuYJn64PUHw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 651 series touched the MGLRU entry, drawing 2,756
replies.

Wei Xu - no replies.
Yuanchu Xie - 6 replies.

Remove both as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 354239a012e7..022648fadf97 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17627,8 +17627,6 @@ R:	Barry Song <baohua@kernel.org>
 R:	Qi Zheng <qi.zheng@linux.dev>
 R:	Shakeel Butt <shakeel.butt@linux.dev>
 R:	Axel Rasmussen <axelrasmussen@google.com>
-R:	Yuanchu Xie <yuanchu@google.com>
-R:	Wei Xu <weixugc@google.com>
 R:	Baoquan He <baoquan.he@linux.dev>
 R:	Baolin Wang <baolin.wang@linux.alibaba.com>
 L:	linux-mm@kvack.org

-- 
2.56.1


