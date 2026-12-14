Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4ED63606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcmYIlaK
Received: by kanga.kvack.org (Postfix)
	id 893746B05B4; Mon, 14 Dec 2026 05:14:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86BA76B05B6; Mon, 14 Dec 2026 05:14:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 782366B05BA; Mon, 14 Dec 2026 05:14:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0AC146B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:14:00 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A20611402CD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:13:59 +0000 (UTC)
X-FDA: 85542177798.15.6D72D89
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id E15444000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:13:57 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EcmYIlaK;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243238;
	b=IiYuyLCitNhcnWXDhC8Jtps/TQ2PR6Gf99aCKLcXMT7p0ZvP2oTEV2iVYSgeV83gDzAOVI
	nkxsyffyXhZLc8OeuzHZDP+A2XiJ0Gvsl9j1ZCrUxudhqUeWZqZoL71+Kxn6vYAzyBIm8x
	qRtOM/spAKWcuXVIZFsoVOTVoHM/Srk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243238;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6xp212yWkhKRBVEvIXS0ZYOmXiebp+iEapK7xLOGqiM=;
	b=ypW+m+pWqJGEdGuVQGPrvvFZlHIWifuymWsi00Xe+mS0jt4OsX3NeaL/ttDDF+UmXBzLzF
	W/U6IMfvSNjxOr5uOjN2wEagRNYpKNOg6/jSF5LRP5XE1yL7WX2xlDPp3T38OE6OoSwKgd
	2q8i16Hqc2lVrnSgRlB9De1huDiewkg=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EcmYIlaK;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7088C6200C;
	Mon, 14 Dec 2026 10:13:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98E651F01563;
	Mon, 14 Dec 2026 10:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243237;
	bh=6xp212yWkhKRBVEvIXS0ZYOmXiebp+iEapK7xLOGqiM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EcmYIlaKBc9rRG1LQKl9SXhS2NOZRg3T0PRdinhs5G3djVF6NTHnmUpir6O+QQ4FU
	 A2LimPkQeTde6NidvslI11mNsIUOlkIWW0hsXnE78x28csgTaSDp9By5+6nYEhopHf
	 Yo77+P8p2lQC6VmNQiygSFyOQZyV17nBwsz7jerwLTe836TCfglRYNCrHegep22jr8
	 cRYybRhspWrCDAmXLbMwurA7Z6zAxvd+oRKiDcVft03v4pUx85Bo93fpB+YJMb3VoN
	 XFmugu6XF9K9qgaYIX+/GH7DhhQEPI7IWKpD+3oIDjDG//2KxOthtnIvRLG7ajinFO
	 O9VZVkSM10HOA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:10 +0000
Subject: [PATCH v2 02/13] MAINTAINERS: remove inactive memory failure
 reviewer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-2-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=710; i=ljs@kernel.org;
 h=from:subject:message-id; bh=PIAKLLrDqOfjkKk/XQyKAw0Adb2KmjXl42o6KZv0loo=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlD9r3MzgZGDN3HorQPNoq33rUUWn/XS1BraJvyvmr5
 b5ONrLoKGVhEONikBVTZHn+RXx/kEjYvM4L/m4wc1iZQIYwcHEKwET+P2Bk+DnlnO1j+ZwoE9dV
 Jz3rt9s0PBLu2Nb+kW+XxY8dLTxC6xgZJkxNsPhygu/f1YMCs/bsDBVKNT/6J7F2z3+51ML1L+8
 ysQIA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E15444000B
X-Rspam-User:
X-Stat-Signature: weoi3mkokg9j68uew5rmioojnrcm4n66
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797243237-183389
X-HE-Meta: U2FsdGVkX19tMQZzSLMP9rUjlMYrJWqfljuWttEcVnF3wvXvXALwgBqENpU5Taj/E5/DJ+ccO8kcZmBNfsoEXysvNoRDmmrzgj6U2tvTIyYn/qgy6mZpWCAM4ji6+M+LRnO5YfR7TE5wIEvm4dyFuF/Y5Juca4wjTCpgFzqUZY+2PMWkRZpBTpmXJXhxs/r+9hV7DUMKeDMJEi4JZIkb/16DWA+qKfdoN2cT/94LxhPaGbsUbkjs7/FprnRt/aFLbap3ynwr/RfH4qeCiES7AFn1H+3Vni8t2HDWSgdKJ0ey6cq3nNONabm6PVTYzeP65SDbbZ/ki8KxVUD/1Dfp8PSGEXMHCNJbHO61zTsQSg6UkIiRTqxlALEMbacj9sZnVzfl4JDZNDP8qByU9V5dgWPRJPcqnjZEoAouRwcFWC7e4Vr1vbkhDyfRGqPL2dzeSl7xecVt7k/Lnxk0S26UH6q5s3BZS9aFpUUwNY26vokxujFVJLXVUd5kZ32Gn4sKFee+g0hSJ+s4cofqFEUticBWJqBQF017ZnyogrjilSqvo2lMjVl++GEEbm+LCy7x6mxt1+xWn631IMGMfHV4J21xw0M7cP/xbpayRrPopVCowlD8FkezfWj3jdg97TlD1apZjME2P3x8J33I7T/SPCpY+/WsPgM6l3CvQZB7Wwlrdi3wfe5P7WyLEOMGSWkVXd0cwUzVkMX534BRbeiUbEHsS5kIZSHX68mw1GT/JeIr+xr3t8UHKBT99Zt2o5KuCP+/XfgkuF8AHs3k//PjuRDgihuNujw+UqtCVzcquCkFvobz8G7UzubAO9AZi2eBGWuvzaixPfjs5z7kMf7bfbVt1uc1o5EFr/mGianV9KpkvwkYRz/Y16xcA4PAMToEyItXScqujfUKeXsQ5VwJXZrno7KqbVXUtf5zj5zUk9PK7ez1To7lZ4f2iCD20v/Gz+XhDrpjuf65cTlYr6F
 pUZkqVgE
 UUmacfcM4V0eQCd9CTTNM/8Iax0s8iYys2jGbZguM5N+9o7lwtKmt0pVzheKDg26xHwZdN1FTm/JrNyJ9sNDwhvvf093Qj+Euo+TlQi34nC3DUkNE7nHM7lkfj9kcVEODl512VzxaqNTereYsTtP6tA9lAER4xn0Z8BGbBKms7iBZrP9PHSH7FamkQuLe3mz2G7G/3W6U77W+KJqETiHQKEm8v5mpCfEb4iHxib0ndHnU1Ng/JPEaAqs5K60t3FredRAkU4yOAuZQmMvT8kPmlri/67JjWW08d0i2kXcl1VyvUxHh/qK9xGtOD4AiLcD4Jt+T3HVX4aw41CfRAeLm/bdPB/ZuwPr67cGm/Lrzdo9JDxHMffDRLJSieIQHP+m4N23Aa2FoS7x7uTIGdSF2M8ySf4s5N3QkjBUHDOE5ht4l26ATYlsOREthe5FEB+BptmOoA8LB4F5unoMN2VcrdFlVq7ewr79oPYUFZ12YVBQ5Gl6tDrLfI8zfjD7sBg8DP8VySavvAB4TexTgGeMIYJEFSlQj1auPSdqQ58l1ntXjt0acMVNxgH5XwxyE7l/qV/Oe06cVP7vHu73JfQGEKiG4V4f48hrL/JOxo9F918nY5cbE2nggKcS4j12r1Pys4gERKqI/tC525oM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 146 series touched the memory failure entry,
drawing 643 replies.

Naoya Horiguchi - no replies, last tag August 2023.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5bc0167f1a48..3caba2d6204b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12406,7 +12406,6 @@ F:	drivers/media/platform/st/sti/hva
 
 HWPOISON MEMORY FAILURE HANDLING
 M:	Miaohe Lin <linmiaohe@huawei.com>
-R:	Naoya Horiguchi <nao.horiguchi@gmail.com>
 L:	linux-mm@kvack.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-memory-page-offline

-- 
2.56.1


