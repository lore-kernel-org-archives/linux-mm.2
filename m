Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28802606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dx5k1Tcy
Received: by kanga.kvack.org (Postfix)
	id 49C146B05B9; Mon, 14 Dec 2026 05:14:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 475226B05BA; Mon, 14 Dec 2026 05:14:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 38B306B05BF; Mon, 14 Dec 2026 05:14:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1D2186B05B9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:14:24 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AF0F9A8817
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:14:23 +0000 (UTC)
X-FDA: 85542178806.19.88592B4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id DE496180003
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:14:21 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dx5k1Tcy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243262;
	b=pqqgpQOcICvtQzCclge++789D5tTJU5w1tZSzaDqcppDiU7RjIOWcKGemh2LG0ND2ZX6FV
	P4Ga6QFZ34HwGXdOdc4ydoXpJ3zKu5wZvFnK7CD9lyTBiOBuO60t+gwZrpN73cgZ2kcY6W
	dF/AcIeVR0OROJ1gSpdWdOf3vwDD+44=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243262;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IMaFYVemf3X4bhIrxIHP/kTc1+zR+GxI2P1auPYFWcs=;
	b=8I0GEjzyLnXXmAkzEh3Sj/9YdlAFLExZWqZSTToaG49p+4rQCUyEEPp9hip2NT9eFsIh8c
	FH8B6adNeajI5jes0UNf5Mxbksju7TwjPsLsvUoGQCuijzOLXLYplN3+z1kfxTKFoMRud0
	ks93eF3yNTPguoPyARQRMVqE4Yd3KVs=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dx5k1Tcy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 73D7E62018;
	Mon, 14 Dec 2026 10:14:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00581F01567;
	Mon, 14 Dec 2026 10:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243261;
	bh=IMaFYVemf3X4bhIrxIHP/kTc1+zR+GxI2P1auPYFWcs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dx5k1TcyieEab/3EJpry8tjbRjDvoFRCdTiGV5nzFT4i1niLxI5wn0dQTqB7elESZ
	 1h+xUQXxPdWVaJyxH19LaUIQS3frhPj+D36vBhvtOLIsfCUe2NTeyC00YwzzR/SqJ6
	 RTAbfGS4I5Ve6nAnno/RDhtR3cGiNDAD9GRkFoFeZ8I4JdmWDsBNIsjLZ89yHzseVb
	 A+VsaGecSOjIcLwAT9qtCXAoQFYL2tdhPGZQh8fJAuHcd/xR0luzPqs/V+6V4nHiJB
	 Sk4rZlv+STs1BplSJIarmQmExo+8X6Qj9L1M0ywHbKvkug7+JzM/AkdcoRdReS6Pzl
	 1zwKMJqEkPuFQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:12 +0000
Subject: [PATCH v2 04/13] MAINTAINERS: remove inactive migration reviewers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-4-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=861; i=ljs@kernel.org;
 h=from:subject:message-id; bh=OuzbjkM2VLfxzkowj7vsjB6UKqYQDDORVG2nFt2cHN0=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlD9prtuc9X/Vp1+rZ6sdPKah+28D4rPJt7gbjCpM1O
 ybN3xRzqqOUhUGMi0FWTJHl+Rfx/UEiYfM6L/i7wcxhZQIZwsDFKQATYfrK8FfgwtUNLj/Npltm
 P1hrE/nDdke2u8tBdUdT2etOn2avP9zNyNBg3+F9uTLRu8pj3oftBissNMOrj1tr554rPmbd99T
 uJA8A
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: 168keti9hn3uftujr36kuu9p1869mmjh
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DE496180003
X-HE-Tag: 1797243261-46888
X-HE-Meta: U2FsdGVkX1+dn7ILh6NAH8E2cqklM3dMgxDCUkrcw6Bo8VB515cyBjdph98B00XrtC8DBfg/CWoH2iFE6AW86NwddEITZS9u0+/lhJKuaKZzABUBe9SUGoFSr3AE8mC4tw9aezKhHBNme/AehFpRCazTee3UReC6hVTACHa2vC/N2BGtoX1PrmXPNc14VUMEdpKG9U9+OW95p6vCxf1U8UEmGI78dQxKf65bvjryR0RTdVldPyATTQ3MIPOE223nVWoI38Qe4FunN00fAs+6yiRt8GHhuiuy9QErGsAIe/ergQrY8+JaxKDcR0XNT3tqO68fJaVzB+0kHP+MjaDSWXmpqQKBXPuUmy4VBLYWvTyggmd3OrXaBG22VDln4O1thvBxX4jF0kxCxGK1qH/A3zC7QDtzG3J8ozt3dAI4H6ooUytPaRNI4bjBLBcol3nD/AJDVJDQiD2fQmcp0MyJkHQ80yTM0h+jGT3dpmnWXyYhTLOOPDLRLzkI2nKrMeyvIctVpPfco80ZCAakxKJVlxWjxzhfBXr2VM08L88yYle5KXjynbJeUhZ12I1JgHEziOYOk9uxubeWuWyYm/GdlP+fDy1FfntHxHUCTV7EmbCtFHIsIDGV0Vja4uPMpooAlq9q8JW7r2kyq7wjzOyYSfOSEhng98MfXrK8B3711XR+XESBlYmWO6mg0xNSPhbVIf0ziNVZqtde6MyEqmQOJCX2Jqac/n9iKDPfLchPWLXHIRfqlkMSinkFUnLVV8q3IrByQQ68lSwtgziYL2wIuflds4RxCvRZnkZOHeCAohn5TiOUliOZ9/KsB55jyTQFfwV8rZ1aUjmYR67k9l45fBugJqMoZO5xBq59L+e0YShEvVm26iUW+H5pxPMMDp5em6qmbkAv8/J9GK4JSWWbA5alw2KbjHPd38/ItLS73VrIXqHqd/KthHSYwBu2ZhanLsd791mDpJCQwCPQ4Io
 NPvf+vnf
 OmWVny29JzPDtYOh5dKgLrZXQQ/+ZsiQW0BaTbMcWP21viKF79gM9HqcwbAB6BV912eBfI7ORuuYPLZu/QmkeqiWuLVxYBoFAU8E16w8IygoeumKLMT0JvjTir0yUF+Zj/u71Qc3qOSZSoKpNb5mWhGZRl0fSadCu95GVIDzzxz1G/oiHEicObpYTJYWidDdOGP2GHiS5ivy5cEuyKrfBUzIp4NkkKQ05xqzCl1qeDZQy0GSrXMtx765FiGDP5MKZQMhIsrDAvyBgiz7C6sxEfVyOkySz6nIHfGDqwZK4T36lRtBN8sERSXL8d2RpFBiRgw9lr6vv4c6Be2fLviOta+2Rm+WiEdcp5vcQ6SgCtQNAQcAGdra+hz8iuEooPKySo9/+k1YfaWJjt8BposJ3Eo1RWB/ByWF+7jHeUNumXwH4nxvmNSkGOWfSieUNnhtWCiENs8T+NXPV0zqoL8zbKamUlyopzMf7pV+FacEypVNY0z5stiWBW7TqKMTuN8BkokvuTPJMG6KhUrtXSJMO+uk5hkVOyGuszpSFVXtX3kRU925OK6qBzjWbWrO7gfFmAURQSyKuJguh0AblpuWsaKmek/MWzO6SeLfwH7vnOV+WcmSlVCDpErseYUUu24UbvpVePfeDehjs2ErVlMNxgMKGFcp9XGkbJgS6W9mMagdRl0RgJ0nP2vQDLXivNHhCbFKGRfN2k9dX8TP67EyIry1XgH2oKdrFXys2DRsLsLCN+FCwBQfXltQ3tA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 282 series touched the migration entry, drawing
1,328 replies.

Byungchul Park - no replies.
Joshua Hahn - 5 replies.

Remove both as reviewers.

Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index a379b622db5c..354239a012e7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17646,8 +17646,6 @@ MEMORY MANAGEMENT - MIGRATION
 M:	David Hildenbrand <david@kernel.org>
 R:	Zi Yan <ziy@nvidia.com>
 R:	Matthew Brost <matthew.brost@intel.com>
-R:	Joshua Hahn <joshua.hahnjy@gmail.com>
-R:	Byungchul Park <byungchul@sk.com>
 R:	Gregory Price <gourry@gourry.net>
 R:	Ying Huang <ying.huang@linux.alibaba.com>
 R:	Alistair Popple <apopple@nvidia.com>

-- 
2.56.1


