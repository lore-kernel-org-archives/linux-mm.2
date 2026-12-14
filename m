Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05C01606A334
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWpBvxvc
Received: by kanga.kvack.org (Postfix)
	id 8EFCD6B05C1; Mon, 14 Dec 2026 05:14:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B9706B05C4; Mon, 14 Dec 2026 05:14:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 781E46B05C5; Mon, 14 Dec 2026 05:14:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 169ED6B05C1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:14:48 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id AB8F51A0366
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:14:47 +0000 (UTC)
X-FDA: 85542179814.03.F864BF6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id EF444120005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:14:45 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BWpBvxvc;
	spf=pass (imf29.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243286;
	b=QjOvriwJjNOsCKm7OcHfPyZuLJ215YzquZClgxyDiS6io26TxQX0Jk/CotXNQIqyZoLFJZ
	rsig7MS+FvQQXNjcXObKWglD1ZlBpJ5bEVCnG0hFrd0U5v5SwMa8/YaxY5xq3YazADbjM3
	uENj7eGkckMVg6aSvREC60BI+dFi+AU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243286;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=htIXVR8ctGC6g4IX45RkyAi+NYaiaQUvw+jX738jrsY=;
	b=CJ3R/E4rMVDkBZgoglEpLWDTowzFN10TinwhWSUcSJVPDYNz3YeEmesV3hk60SwWXlV9yS
	F2wY3nWQbUEQqGcN1hJ3NM1edrWU/jUYYMYYDGlYA/vCjSjX0dAscJJNgIlucYAd1BSZ9H
	foGRxNTOSoXz4nLRRbVU/eUeva+6yhs=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BWpBvxvc;
	spf=pass (imf29.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7150962022;
	Mon, 14 Dec 2026 10:14:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EF3A1F00936;
	Mon, 14 Dec 2026 10:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243285;
	bh=htIXVR8ctGC6g4IX45RkyAi+NYaiaQUvw+jX738jrsY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BWpBvxvcrhFki4RusiQLVIuSv6hLkalANAq9Z4Drho2pFZKGsQqvcy+F/Y1jIw9J/
	 7Krq9ygumh3srm73rS44c3u4efJZ9c7A5CFfp8Us9V47x0W2CkE/dYCubehwkGtDaE
	 UtHVa7mO56gu+x42wKvZb3HY5X/FfYDIyIF/TeoQjndIaUNbWPpv6MZHz+54izeFDJ
	 JPTIRIeEhcyrLNDfBsypCzNIZoufZ9CwQr/3ZBqmJF9WES77seDR0e7QCCLJUFygj5
	 iCxxamRMtPhu2Fcx+9kxcwOljKwdLB8efy0fb8MsWKE1ieEDtJPNjdCZplRjCrd7Zt
	 H3DznXIRnFpvg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:14 +0000
Subject: [PATCH v2 06/13] MAINTAINERS: remove inactive swap reviewer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-6-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=797; i=ljs@kernel.org;
 h=from:subject:message-id; bh=iU3vJPUCyDzP80/8fnWGoiXppjP2NwoBaR0TQYXXjno=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlD9q3HSkMei74LqfUqtPv3l5Ty+WpOf0Hjzge3yB94
 pfkCZm1HaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZjIhUZGhivcuzZO9pz2+tRx
 m8RPmW+qHh694nq7i7fC8kaOleaKnJWMDCvbXIz2fnLQc9mxJmJu+5NA08RPT5/w6Tzc9O//uZn
 ff/EAAA==
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspam-User:
X-Rspamd-Queue-Id: EF444120005
X-Rspamd-Server: rspam03
X-Stat-Signature: 5sfsz38kojmtgzjukssqqptxttwouc9q
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797243285-13502
X-HE-Meta: U2FsdGVkX19+ERUIuC5YKYtVCLrMUIF7zRM0ZdBEPV6Vs0gfA8i1cZnE7nibtkiES2eWjJDnrfpTXctDRh0d0WopzK1+dNCzOHx9USRtaVDwwLdISJf1yU0DkqPevHPUjpZNeP+v31pxlMJkP/bLcAw/f3moMA63FqrmALz1QLUKiJeyDdIt5lkN1GzSqRJv0HxNHxCo0DR4kyxOeQoDcN/t0UNhqYora0DrKRAt5079P5ODT68DI3vHE49U7wGih/aypC3QO+9vdxdBRLAWaIdovtuyUtluuHVRJcCEswIa/TJi6J0J39y1SE+5LO6g5nLlc23fUx2v9ig7hP5RIy7BOg/hOAHz3pSh5K12m++XCVSt1EpF56L2dnX/MGHhmVKQr2ci43bS8cz4hhYy1Ic+Q2xKeVrqueWti5vnGjcT9vHIsyfbcOXHb/05YaLPmIxjDaxF95aVlq3UbKvg5k+59AjbODG6b2h35Eo8UVGEPslwJ7Q2zMxPlJhEdAZ5I2OS9L8wDAd8iDTLTp5pNJRhDrYVZ9PFQoStUtFa8O+aUsnVTJOfWJVWsS7Hzb+yd3UFXise4UR43kerkM7hrgMtE7zKu/w21QFI4DWtXVceP6EBYKJ1eEyweMLSpT8Pk/+Hz1Q0xYBUYtnAa+64FdufGqWQavll8E6rEQBcu94lNsAhR7hlicFgA6i94HXi70W/O6pdcW6P8+4imsfB2M9LXstiXrCOQVfbIVSbLHUyFQwz1nXUQUWLgpWqPpxjkPo1daGFI8jbbufr+kQ0W9aQn3hOCJvCSjoIGzrVuizbvOwuAIxsjJOHMsSu8tiFZb2iU7R073tDKjy3usOKI2KE5ujiHu+OJpEr2Z3CzylSk6T75aictAwuYkBVMS6vClY4kqEhI4ktzkx1gMdmlFpXwo893OHFquQBNpiTqSVP7XxG/G1XbizWmCJnOjL8g+W+WBfsqyHNygg2HfI
 NV9eS1YM
 I9siO6iMe8v36bKiCiL7ap0LkM3LeDw2ap5X0H07VMlbR5iA73rP4mi09Yflt7nPn0No5ZqT4VOG7G/dqg5LmkNEkS+YEsymgiWSkEa56w3/Vd5Nvh7PCzTNBetGdz5r81U5xwCFU/1WqpgLsdv3GcbwnynmRhchkIysRcSI1c1LMtmeCPnPf/nj+n+ivp9n51YGEitSem550RkjRJGUP7T30kFFLwIpek0eDNlodNmNuaABUCN0ExKYMxZr3aLsyBSg/FtQYc0op+MXAwcspsfxuB0uYxBW87n2WUGs/zW4qcXxrlWU4HUj5nUcRIsElrtjvFrdQM4j1v3yNcK4c0uYEbxtDuo8Av4iWA1k50ue6kFEh4ICKW74J1sbXeLDxupes9sZIoF0j5hLqbipOSGQMRdNkAL/4yKTMM272tRRCX6yGybq461cOgC9sKwKL7ftCXpKYY1EoIRHoASstrs+/YOYySZcWHK/DittQHHvjHk9CxfR2Zi9hznGjy3MG2JAHlOO21Ak3fPGh6XKXFzYYTgu60RDN1I5INSaGZvxUxLYgI2Tud8ZwkgaReoHLjh+6c7prj6RfCUvD7FyeDyoWdMsH7DgszBxNp6a9OQVtZY4i4a0Mab4fqz8jF4v/7LkgNQiv+HV9Ofb80/cR5nMa9xnLar5l/+AC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 354 series touched the swap entry, drawing 1,568
replies.

Kemeng Shi - no replies.

Remove them as a reviewer.

Acked-by: Barry Song <baohua@kernel.org>
Acked-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 022648fadf97..e7569cdce0e7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17877,7 +17877,6 @@ MEMORY MANAGEMENT - SWAP
 M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Chris Li <chrisl@kernel.org>
 M:	Kairui Song <kasong@tencent.com>
-R:	Kemeng Shi <shikemeng@huaweicloud.com>
 R:	Nhat Pham <nphamcs@gmail.com>
 R:	Baoquan He <baoquan.he@linux.dev>
 R:	Barry Song <baohua@kernel.org>

-- 
2.56.1


