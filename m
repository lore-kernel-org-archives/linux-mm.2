Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E28BC606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSrJffMw
Received: by kanga.kvack.org (Postfix)
	id DFFA56B05ED; Tue,  1 Dec 2026 14:02:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D620B6B05F3; Tue,  1 Dec 2026 14:02:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C511D6B0629; Tue,  1 Dec 2026 14:02:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 99EAA6B05ED
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:02:22 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 062BCC1033
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:02:22 +0000 (UTC)
X-FDA: 85496334924.12.4148057
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 25C28140018
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:02:19 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eSrJffMw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151740;
	b=NWT1lvBHGsCsqbSJKcUIG9XynoiYbm4NhvC7CP7Va/tjsKieVU86uT3WpNpp2FKRO71bXb
	halD1EsX0W4BvjAA2P8pCBh4fGaYMilcCXYG7R1eUnAjoPeLpyY3+Z7VsWPZ7tp8xtVcji
	iIgbyyHZUPY8vU5uRrwL+J2AChivaQ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151740;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WBN4knXPOSbh/ZFRhIJzrCCyieA+RFIVnGMfmGH9xfY=;
	b=AeBI1HbszaPth49ze7jbHKqtZXQ57iLGtMz0WZurbWZwtm14pXZUIU394Loni06A5v+VSe
	Vsa9/nbda+rOtunQ83jau+3+UZzWh6wog2+tTUizc617/AsEKJHK2Ql+pb++l07axoO6Oq
	Zf8Rh37moxOFDR96o65PoMZyZN4SFAY=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eSrJffMw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4DDFA4248F;
	Tue,  1 Dec 2026 19:02:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 400771F00897;
	Tue,  1 Dec 2026 19:02:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151738;
	bh=WBN4knXPOSbh/ZFRhIJzrCCyieA+RFIVnGMfmGH9xfY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eSrJffMwooG/o4XvEVNds9dlfrTqvCt7EKRQlx43vCmv8K767aVQdtQLanI4uLWA0
	 hEg1PbwnGOWivt9Dn7lE1sbPyOKiSYJbKm454rcF4rB+ToY7fiEBRQZPPbFL4ZE6KF
	 unwm88j6IbJxxSUupt8BCU/WUcNPxDf8FgtXPcN4j92oRngDYA8J+etY0la6oJWQMO
	 yvDuHNAQx6kRkYpFY5Fc9ZMloR4pvWF40YgFiht2w8UhRnKjxwvrk9OzvL5f1NVbG9
	 GiXksVyDtTuyG/4rTajPZEOEBvGGIv+26QjjDkTNMFrrT8h7JNBl0RjxQljK+uEsOW
	 +JUx0FCJwD5Xw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:05 +0000
Subject: [PATCH 13/17] MAINTAINERS: remove inactive userfaultfd reviewer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-13-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=786; i=ljs@kernel.org;
 h=from:subject:message-id; bh=2on/dmcTCYClTUnwbPWDrFVGeIlDs9IGbRtTQ9YHYiA=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf5Olwpl4yrmlnitcCw+8LVzzPkf3Vcl7zVf0s/t2
 rF2q8jBjlIWBjEuBlkxRZbnX8T3B4mEzeu84O8GM4eVCWQIAxenAExEu4SRYeLjx+Vy9emrv4m4
 3bxrudlUStrz59vn1y6dXyTdeDjVoJXhn8aXxh+qvy1vhDhaSx87maZwZ0L4gfJLKx0lazYsWe9
 kxAkA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: o8iifti1soge788hrmk185ngjof5a8uk
X-Rspam-User:
X-Rspamd-Queue-Id: 25C28140018
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796151739-723017
X-HE-Meta: U2FsdGVkX18ebcNWWJvWlk3ThQCQbwmb7iNKIITSd3MD//Tqakrr0Ls6Bg82Uz345DXGeKthhKddFHmH++F2XAtsLL9YFNIDMLMkCnT5FOZhRe6WNQT6TJs6/abZsvBevO2cfwfNeKlhD+LbFGmMpYR5w/PndBfKkWiDj8sZS+I6UQQ4cggQd/WaWMA3G8YB69pn+JBx+AYG76OZXYxZA/Q2sva/9X/HuSQ3AxJZSEc3glJFwHp1PQzZUPwgfqFprNYYNFQTjNJw159ewlMUPBJuoEhJNFkyZuaI0CR1fzzFBpW89zXct0CXnOp2fqKmT5s/0pWnMaeFBctBrglmWwykrx5tyQd6uyKRnE4Cpys3Eo6wJ0hFa+7MvjEmckt4udIakIibiDHW/U4OyFfoHK9AIuhw7Fyaq9zKlKkbXdj690tjaWkYd3kxrnHlc5tFq+oS4PpZ2EltsRielKz17vcm/OuZQsOu3mmDsN4avVa//ch6uH64e3RT172rvu7m2MWgVwlI5/XOJc6Icxht1KZEVeS/pyTuAD1UwNwDt2mE/fZGkau7cwgKySrkxsG8m7gs0qNutyb1w0rOTxgJZMemtvjLmZWbilfhv+YIcxZeSLT82xFuafpZDk6Xfv59/yqFcnX8oBe/drvecI/DDyx8eihDUjItMOgqL1j9GyK5ppcdlNXJT+TdZRZo69lSsjjZW2WCpBrZb86tUwbTrW6C7xL2UdAxWOG5EVEjc/Q5W3gD/uYyTsd5g9/78EILtn9MJryF0Xj1LsyUppr8zPSW436QUExJsNaqT1of+17eSD/wTMGAaoRy8ZOcNOSrbDnkzdA/4TV7dHXuEe4rF3pXP6Tgdfdrp84/8DXLbjRhd1eSM+OeJk41jfPFTetQROI5a0GSsEIgopmyEPzuPju26rSvkgV8q1lhxGbPgi0ALX5hmG1bu9M8lFwE6ZFKw4Kg+yMXYUrEC5/3zt4
 Y837osEl
 O6aY1U8fDd9Vl+IIpWqsyFsAMz6j4qcVUCnPw5u+qm+4zWJC4HGjUZMlcvziWFvlaBQdp2vEbNdF9I56Ka+1r1X+qJVbUi+tCwM6GSBaTyphYCSd0/17rB16LdocPqNA2L3EcmQR+8bFR2/0P39ZPb7SAT8op+hXgHCKmdVnYlflWstDJf7gofC0Ufu/04HdF+aKIG6uHub1pC+WHD8t4yXOFplXOo04gUbEEYtfAR2yCSABl4ZoNUf74LWnoimId8Hkvo4TYnTxLLtbXkcqvB0w9QFSMdO6B/xBJR8SF0SSykQyrwxtiF8GFTJvZffrqE3jjFv6NcdMdRK3WAEUCsRzF0aUGDihBUAanSuobd9aqSr+MoJO7PoFUiVHYlGIlAFFtKi6DNuAvvk667yRw7ptZ095BieGkCOMFCD3u7KJ8zpSQvxUNqiiI3h8MjiJ1CxaYXk46p7yuPjmoqrbebBl9pbR7FCv6QXgI8xldwoUox44z+7zuMmYcOYA7xIP8pOvUH3ztqT5JNDStt3ffh60OGVpjkTM2Gh87YYykGgc9ElaJGY/qRIVIBDP7vEZJQxx0F2fkD0oreaxa+NipDss6hpj17cGbartBTZeL8gQB3GKabc55bx5CDTYIrx76h6IH9moM6a7ZWdMyvG3pjCcDyUKNTNhA2uSho70ZN+RuvQgEVIiZ27togw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 204 series touched the userfaultfd entry, drawing
709 replies (136 series, 420 replies over the past 6 months).

Peter Xu - 36 replies, 1 over the past 6 months.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index c0419f751b9e..c634ce9eae18 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17918,7 +17918,6 @@ F:	tools/testing/selftests/mm/transhuge-stress.c
 MEMORY MANAGEMENT - USERFAULTFD
 M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Mike Rapoport <rppt@kernel.org>
-R:	Peter Xu <peterx@redhat.com>
 L:	linux-mm@kvack.org
 S:	Maintained
 F:	Documentation/admin-guide/mm/userfaultfd.rst

-- 
2.56.1


