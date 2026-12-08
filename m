Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 142BB606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPcHIiaC
Received: by kanga.kvack.org (Postfix)
	id 3C5A06B0608; Tue,  8 Dec 2026 09:53:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 39BBC6B0609; Tue,  8 Dec 2026 09:53:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B2816B060A; Tue,  8 Dec 2026 09:53:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 045ED6B0608
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:53:12 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AAD2D140B18
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:53:11 +0000 (UTC)
X-FDA: 85521108582.15.C8261A9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id CC5A540008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:53:09 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HPcHIiaC;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741589;
	b=AaPplz4PRy1R3Kk0w4wHmciBo8YwMkylIpueH4CsdfVSeXrl5zLH5H7klnRplA/tQa3dv2
	fK6vYB5fsF6bd0tUGzgo571h6eL513gD3gdGPR+lMCSLOi1TDU66uYZgsbwEMaDQC8MRQh
	F3QJFb2EzZeM9WOoGe45tf/z2Uyto58=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741589;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9Mn/GrK+u8x2JNNkxhk1w4ZTPDI6tIa2maENK1sb5bQ=;
	b=ciWKxhdUYIo3HXMoIvIzUzemZgBgTk2pwhyz4LWZp/IjaY1sFbxrRVPreRUAaHQ8pifNhc
	VTp6OdL1sNV/0saLBB2+46G/JxIGWLFK0rbNBupU9y+rIH4cdzNrazL0RKcexLLrBrReDO
	/jBvScWqv+9onEElpaAmkLyt5O4LL5w=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HPcHIiaC;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 162D762420;
	Tue,  8 Dec 2026 14:53:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1098D1F00936;
	Tue,  8 Dec 2026 14:52:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741588;
	bh=9Mn/GrK+u8x2JNNkxhk1w4ZTPDI6tIa2maENK1sb5bQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HPcHIiaC/2F+QeI2wV2INRyEErmAWBE9+FEzovX3d4D2S3hKFJPxdyALi1c8/WYrv
	 nUKUHoN7buhYPBaGgG8csFf/R8wz70IAxa0JnxpY0chFokUQUCnv5uk24yaYQDzhMW
	 lsBAhgKYjEZ9s+Gj0gmnndmfV67tqnW+EQI6m/mZkHJHXtbHHRmfGRK8AHafHuIPvj
	 F2niyHY5idyIasyiviSkFvIZ+1oXmJtN4juzSfRuIm9mRRQlr+puaFBCLBPDly8eFE
	 +UAe/bA4BSl6vnZfJzxwFIPyVKPzrFgQgIREeUpjl0m3bp/XchiOmcpAXUh9Nkd4Z1
	 uHHHTcE3OjdiQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:03 +0100
Subject: [PATCH v3 11/33] mm/hugetlb: fix truncated copy result in
 UFFDIO_COPY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-11-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>, 
 Jinmeng Zhou <jinmengzhou22@gmail.com>, 
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, 
 Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andy Whitcroft <apw@canonical.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, 
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, 
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>, 
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, 
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
 stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1785; i=david@kernel.org;
 h=from:subject:message-id; bh=yHz3VG4R+5jDix2Aldx4LQtWwj1exNNKgRnSy+uh8dE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCX2MfA1Wy8u3275h8nhpVfhyko/fRHTDsNIbzY1E
 4bbvwU6SlkYxDgYZMUUWYKC7xu8fLmuttqNjxlmDisTyBAGLk4BmMj9kwz/9Pp/vtdmXPfdtjZ8
 Opeib0nJhdvvBZmdmKutbZJTxI44MTI0rci7KmqxKfC++o6T1lX39s6xkRTeLBS+4OPtBPl7Gny
 MAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: jku4g76ahxsfa95ictruqakbtqrxydxd
X-Rspam-User:
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CC5A540008
X-Rspamd-Server: rspam01
X-HE-Tag: 1796741589-336485
X-HE-Meta: U2FsdGVkX18ycoomRwmQb5zqiOZrLFIwWdqnCR0JOo01tiY3tBiHJbudbmOm5yDh2W21pRkMU3tpvhXR4b68vBMptmiyXAQO7y7nr8Y/SE7GRCw0nmjpnSBXLXvBPehPcJ+2xv2AVY0J/yltGJE4zGibnNkJ2O9N/wK9nY52rNcLCD7MzfbNUY22lE1nxT71EvDf4It8pghjiNIsKP02JMYBd1diDuTVEhtXr5J83AlCYQUb4OS4gD1Xxt6qeaJWFXwaCJQMJLEUCEZy84MEhB0hEqcGQKF5yeXRSgqD+5VU5uvYX4GeBun+YylKSCDlrqRdnukhXJCEa8oJpCrEbPQrfkCqIPSXt9kD6C2yaTBDcx4LSavhIpUjPbHhGp8Z2tehpXP3BjUim08kaWZDmoRBHJKjN0wLKnaEYFtXOHv9/6vE7iUJlglXm8NcZHhggRz22qU7gsmvFOXb3V1Y0segu2amutCjdhOSavTQzRo81Zt91zR/YK9LYjOylj2ZHYpVd7QoBmHVqizWMATkUH5feeWLxMRQ6Tz5KY1uXHBZiBY1icgVGDaD9JNC+KereRdZZn/dlMP0EiqcGGg0ZQ5ASLDw792InRxE9LhxAp3/4HNwPj+mn/POWOWtRK9GeK40qZ1BsJpGpq7JtJDscvoA8MaKsxtTrSjiMDPWQrgCiaAWbOqrU73xvnrDGnsAmbIoMCTf8T1w41zbdi3MMuVtu9yl8jVvvS8fOt7YeEFkJlMQ6udxV1UUgWquv0RO//xax1Im7Jo5O98iCmDfTwBHbchXURuTxQLiwjwnRRg6vSz56FmdS27CEtZcrooVdCfEfPuueaXhB6e6/dF3yBgigPEU9A3hbfCtWB7VgH4bEbz51Xa2a4p8vKHN2/STCqcBb4PZ98g+qtQ5Un+K6BcZduhhfmUkF7euEulkvhN16CiP91LcdTvdO5vgRC7RCCXhKUwpXuwPVM13kwm
 EwHDAKZy
 HbMr2gz7Gx2ffj8tRE2NaPBOKxaVzBni+QvgGKDZa84UpatYY5ZCf7OKIy4/TgWm+Rk/j9tgBcqHcmgcO5QXzkdaFurkGLyrG28+CLBQpZaIvxouC7zg/6XbVwHEqn/g85YEMKN8ieBX175uvppzfax/hBIlSiEd6q9T+QOBaGS9mHpGuE5n7MnZHA2m2FBwI9xEqHnF0YpqvFdDpO8OeuXHgcfzXHl/rSdMTNrUzT2wzDDEYJhKXw1EX/9A96f7a/JmqUcWtBZ5inMgACmnsvr6u9qUoAFsMWiW7PTRWiOn3EZbQtWQx5vV16bFZGEjU4++BeHHwRZz+jYj7v5OEpqMJBFbSX1HWotqLjI89Qee8KGVYQaw4kDTG+dB+ISMMWRlKAZBg+J8Ww2vExMPNULRrdDA7rqu/2Zkj37zXbfMO8INqScjL4hKIEMVh7MPfhl5sF0qLdgv+MnBPVUTVyBRir/vLmzFFQ/w2TpaLAGIXHP+5eKDZ+OnKusAEdKHZnWnLyxzlkaeFSLkU18xCB82fcu6lQuu/Tg6gWrdUnbliIc/KCa6lnalkMHuNuKVPRkE/tkn67fIaZJ88HrLD7uSQniVyXg4F8Y0E8UF1ed1Dq8M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

Folios that span more bytes than can fit into an unsigned integer (e.g.,
16 GiB folios on arm64) are problematic with UFFDIO_COPY: the result
from copy_folio_from_user() can be truncated, possibly indicating
success instead of an error.

We will then continue with the folio that has stale data, and make it
accessible to user space.

For example, if copy_folio_from_user() fails such that the number of
bytes not copied is a multiple of 4 GiB, we'll get an effective ret ==
0.

Let's fix it by simply testing the return value directly.

This has medium urgency, as it's an information leak.

Fixes: 8fb5debc5fcd ("userfaultfd: hugetlbfs: add hugetlb_mcopy_atomic_pte for userfaultfd support")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: cleanup code and description ]
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 3a6b1af3f5c75..c3478c4d3eccd 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6608,11 +6608,8 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 			goto out;
 		}
 
-		ret = copy_folio_from_user(folio, (const void __user *) src_addr,
-					   false);
-
 		/* fallback to copy_from_user outside mmap_lock */
-		if (unlikely(ret)) {
+		if (unlikely(copy_folio_from_user(folio, (const void __user *)src_addr, false))) {
 			ret = -ENOENT;
 			/* Free the allocated folio which may have
 			 * consumed a reservation.

-- 
2.56.1


