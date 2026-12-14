Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 965FF606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkj7HykV
Received: by kanga.kvack.org (Postfix)
	id A920F6B05C9; Mon, 14 Dec 2026 05:15:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6A346B05CA; Mon, 14 Dec 2026 05:15:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 959716B05CB; Mon, 14 Dec 2026 05:15:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 755A36B05C9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:15:36 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0D74DA87C4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:15:36 +0000 (UTC)
X-FDA: 85542181872.08.1DCE29F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 1CCC240005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:15:33 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kkj7HykV;
	spf=pass (imf27.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243334;
	b=lin/Ih4yYIeY60sg8KIFWXsZI9ymTt6bMHnvKjruAUixcetK2Tu7H/D3wPE0j4D15IGRAU
	Q3VjCc1zohYwEEjW8TE9HfgWh87j92ulUHI/ITFJCtNmmP+W6PtFJLMnj7DTo6KN9BIjF9
	uMGd4iukZTyvhbgiLrGd2ah//WeNzV8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243334;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o8TYFGv10BhMfQZzSZtmQjUnuQjiYGHh2U1yiTEr8ig=;
	b=bO3geZlntcuO/Dj56VOCJ5Lozq2inCVPYQKtmBOEm91W4tdeZa3Y0FCPU5ye6y55tfWPGB
	VAWYc2/vjrCMJCiIOGH+Qcet1ugp4SGlSfXcVgiBbIQv1OaRtl7YLRnlrQkn/On2xHwwd1
	CJnENDj4z2NjQfdwXlhztPUPLPh9rz4=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kkj7HykV;
	spf=pass (imf27.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AC18762045;
	Mon, 14 Dec 2026 10:15:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF0D91F01563;
	Mon, 14 Dec 2026 10:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243333;
	bh=o8TYFGv10BhMfQZzSZtmQjUnuQjiYGHh2U1yiTEr8ig=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kkj7HykVVMK1TF2MgjaI1U6J6a+wsRFp+TsBOxy7P1EhfEJSKGkvCNGWud+N9926o
	 H0A/7DLg55VHMk/m7H2dO5c0pWaf5/X7fAWjVdj/tRa99seFS2VFUcdWzb6Ag6tGY/
	 koZq70eQs3VmNUA1SjQ0H30JfRJ69ZvjnwrUssn4riTLUp0l45za4lo4Z1+7/b5bZ+
	 8dxboSLAe9LOn+wywl3+t+EhplE4bb8yVSw2J8mez+rINQDhL7FtMaim0wtwPnEBin
	 Q9/b0f8ZcaTC5UcV+ydrHuzu/aClpzdonCGtpOv7LhUvA3GM9pdCxS0cYt0j7g5ZcN
	 DFuEUG4bQ/nbQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:18 +0000
Subject: [PATCH v2 10/13] MAINTAINERS: remove inactive KHO reviewer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-10-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=721; i=ljs@kernel.org;
 h=from:subject:message-id; bh=mvzE0nppAw1fQZPaA1D9gLTKATEDtobxkJeTqjm5N1M=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlDzrUs3HEPeHefu6LT2WftHGqBafOvOgbJS9WGR9XT
 jEzsCnvKGVhEONikBVTZHn+RXx/kEjYvM4L/m4wc1iZQIYwcHEKwET2vmX477LvsKA92/mF0iqx
 cZf0zJSiG+5e1vnj7zM3t089+31pE8P/OrbkU5sYFyqFbjN/qRFfP3FuUuWnmBnSs1ImypdvqCt
 kBQA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1CCC240005
X-Rspam-User:
X-Stat-Signature: g1ww7u4aqjdowegf1b7magj6tzfrcxgf
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797243333-43574
X-HE-Meta: U2FsdGVkX1/emI76BDc6fiRWUMjzdQ5MVicSOf3+5b//gZeMQQjnm2MGkWjyBbCE4wxZfhDJHrm7w1mGFt4hOky3C8eTlKA4PPCNWTPUi+VjmabS6oRBAczqNoncwBgrzN/Ei4Zx6X19ptEnQOHUkD0GAni6uQOGxi37DrHSBWVm1EIcfyGM8lBBUADEH72j/3iFxhRks0igdmJPwaVRjPWQ73WZ44kiJYjCsFu3yXQdEiQ3Fj9HfO2U9myNkom0yyyEfPZ1CoiHI2sxJarakh7yKBjOzuw67B3lh8L4jWGYqT9TX81f4YoWCqDiUHO6iKpqzCRhsUQ2BrAfkuips5z/JNQX7OoBk/r+lohrz7txoX91BLIXNaYkRxTJei4oe9fjjhNivGE0yyfo1nH1RKcSuE1TzOecOYsclCv0B1ATQxihf1crIqBmkKgXrrsNqIHEdS4jwgMDbCYXGgk8GwozqVAj+ryO7z51/nYX0g0ZHAp0V/k/9LRC3gKwOKlTvmenlfAwcqA16d9Hh8gyN7SVJJ+xGxXn4PdrknV0T+QwOkS8vRJRRWPM4FsfmhMVORWpQlswujSt9yVxbLNo0QKYcHOWit7vjiTm70Hnr/uMs2ZccyPOFsWqpc9rpApZmiWBA2bK3O4k4+lXBZitdJmaV/yjoDDKHL3XVpQJ8mKSVtIXfrz4NuIgWyLJJAfI6eYFL82VyTJJtdCnxFcDqBoRmyf+oyTLJbhRmgDBvYvP4yTN9/m8pJjWXtBFHfzcUbTbQIxlTNtkjbfHTQj9VuMINItgRIkig7hbIBLuKzIK1UVUFB7zCVFkO2WD2RJ4JBHRr0cLABgtr7344eqSBTkB7R7VDf463Zf8YrbkET5ctPTiBbvMcOwJvCzFRkojYgpVurQTs8LgzaOv+vbiSVIhQnqHvqBcxH2P8Wv0R7XZAnB3ucg/RXOIdNHaI+bFqmqIKmNXUhhs18MNj5N
 M3Tby74l
 slm8OSff9qWrxPFvQF5mNwKCReA+fo9zjU8igkfWzEP+NOgbABo9bAoHIIe1Ma0WZt/l8Ryec82zZkmHZSWxDvw3aNtlULEJ/emZ78kusSpVx5joTKL7EFWPHmyQA8EOVa8/TcNgbU8iflIT89JoBg6YRRMHJW1z02XA/IG7dFnzMlqz4WFBsHNzhw9tnzdZQe8l3QCmVJYicgErJzR8oqmAEHJik19laYvofwntg+wZf/wGjG6um6hiy9Zzfdv4zdBr6aZMQl6UUEsu+oQ2NrRgskacaxdEhyU36p7o5tRfDDHmO8qm7GDU7T5otMoUePsALloUzxx5ywldGFxhkaHEDoeIyucdazK5OgHK3JZ1uE69bRGCmay/M/PQtApnOGoiSAVd5iE9Zlg5Et9io4kNz2dYCHybuBP7WY/drx/0yrEnxTMKOIsRua/s68f5RVE1BL34YfpWbdyi3NjdhMppSPdqBbcxyn8JP6XR2WKnBQuVup1M553mtxNwpPvPwyXmK/RMoc2FZ1j21yeuOZvhhYQAJKlNaDYJgOwUYZY7FpGz0ZUv2siMZtip4+DjOBBMMRf+oGGndHsrVbBXHD3h8VWR5h7kpSfRlEdFxR5VGu04FdiMKVw8sH7a7LPUYVVVGiBVKK5M1uakRUJQzop2SkFhR8yuHvsAGeFp8YJCMTz4nqtRO1v3qu3buwBE/nsY8d3R7ugApCH33YaqXA3WoVHD4ybpROM9TMXR87mP+kB4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 193 series touched the KHO entry, drawing 906
replies.

Alexander Graf - 2 replies.

Remove them as a reviewer.

Reviewed-by: Alexander Graf <graf@amazon.com>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5886e17e8c49..2a4c25b31a9c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14784,7 +14784,6 @@ KEXEC HANDOVER (KHO)
 M:	Mike Rapoport <rppt@kernel.org>
 M:	Pasha Tatashin <pasha.tatashin@soleen.com>
 M:	Pratyush Yadav <pratyush@kernel.org>
-R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
 L:	linux-mm@kvack.org
 S:	Maintained

-- 
2.56.1


