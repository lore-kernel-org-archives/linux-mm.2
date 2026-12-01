Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5CFA606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRFDFdgN
Received: by kanga.kvack.org (Postfix)
	id E4BAD6B0684; Tue,  1 Dec 2026 14:00:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DFB106B068E; Tue,  1 Dec 2026 14:00:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D10906B068F; Tue,  1 Dec 2026 14:00:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6472F6B0684
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:00:46 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F105D140FA9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:00:45 +0000 (UTC)
X-FDA: 85496330850.06.020EBFE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 0F0F0140019
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:00:43 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NRFDFdgN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151644;
	b=KfREnz0LSWmA2c8kjOXDD+YgwgFwhqy0MoPY5Thz4vUAAFY0khtwwzO6CSx/1FPGeZrmcM
	fF8sPhX8eTNcLJC95FIT81A7x6Sw7NBDVuQAqm2ivleCBvIsWOPoQ/LEzZiMoO1DQ9ntCg
	oXIgz5UxgSuHG5iUDKq31fnendXH/RM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151644;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QEgByBJn2FnuLVYyyFyidPX3fJeZmq+G67oYEZMaZxA=;
	b=pMSOTar0EG/8oFXagrQxIw+rV0BndYQEJl0xbvNJ9i4MJ92XKOxWDjr/Qk/0qWWkaxK/9u
	wQ2MhkJxU9ko/CRqk9OBZL/xoe2N8K+eamjYhAJ8Znw5YYJlO3MviYdJYLMT5SKSSktMcF
	u6Lo21i8rqy2JRKh7gQfUULY25t64Dw=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NRFDFdgN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9561461B78;
	Tue,  1 Dec 2026 19:00:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68281F0089A;
	Tue,  1 Dec 2026 19:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151643;
	bh=QEgByBJn2FnuLVYyyFyidPX3fJeZmq+G67oYEZMaZxA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NRFDFdgN5HVGMeMYNzzsSazW/xzLuZAGnK0dMKX6Rnxs0//W+wvb+DzgVkqXzDhRK
	 BrSmx2mN05IKkdGto453KFTDDnk8/b8s1HN8Fui1CZFpjPNn7+c2lnwWJizx6KXzfD
	 R0XgKgIPRdR3s5GmuPYKnCKs7mipFIMmah/pShc0CcLVLEejFuYKLvfiKXC4sCmdfv
	 ZkPBPpzJUhKxyPPlQbZBF7Vmhlx2dAMb9oEqeadQ/k1KwRhKerc4rEOxv66mOg6UML
	 pFcQp0yJs29On4XOuJDByIZZ1h3JI7X+1tNqOcyznsxwONAJjK3eeNW8KKaEZ2QvCh
	 gJ99TmF3jv6kg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:58:58 +0000
Subject: [PATCH 06/17] MAINTAINERS: remove inactive MGLRU reviewers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-6-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=934; i=ljs@kernel.org;
 h=from:subject:message-id; bh=kJgxDXeMPaO/4T9N2jaRCTrnhh303rNzv8iHN4fwuUw=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf7M5Lnu/vLBisenw1IWnVlj0xJcMGGmS2PpY/aDQ
 gpWOjYRHaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZhIYTwjw8o17Sr82cJd9uzJ
 6Vpz7UzMb8SUGy8Qu3YjlmcS868HixkZ/u1qMxefsVp8/o33HJ3Pv2v3S93u0c92PLvIRHBPdKk
 FMwA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: 143ob5ibsdf6z3w7kgdwp37yy8me5rhp
X-Rspam-User:
X-Rspamd-Queue-Id: 0F0F0140019
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796151643-625429
X-HE-Meta: U2FsdGVkX19SjL0htxaYEGNaB407J/qPFRAED3pT5tBDp/k2SiKdaIjs/GN3XHGekSB2ousB68Nzqf+EFffcB//JW3LhfPIaGCThz0Zy846eWij1kVLlKru8a649jAbHEpwYt+8ztrq3oDsHsm2fdkg0O4PxCmfIdR+VXlWaOCbX90QtiR3WB5WtJaUzCwFwPkbQKlM9ELWPeBa+BWcvu+wAfeWW3S1U2vWXRen9AnkFzy+xiFjmy2HIkvg6c9M9wlkp5quizWgaidmzZ/nz0VG6SXGmlvw2eTm59lR5E6etK714C1xBa2oLC7o4GMXQDFOOSFSbB+D8I5C0NetlYA0imoOHXOLeUtCSVLORPOG5xDWHnyBJQ4StoPGaiCHD+v7cCbX7NUQfLlK0jbSjY5q67/sOZpT9ivId/IVkJMOasx7nz93yvh8xiPvXGyiNU6+sZzXGsANcXwJeSl2atjjNF+KrMiERLaxdD0J5tXUVlzUgejTcP3phOlNq4tg5d+VuTg/HvmDNYavCN2UbcG6CIFoe8krrglGQffKcLZHlS6mu4IURK6FJQTQrEOp8M3+3I4KxDT/rkGq34qLGG4p4599ZSsbsVQ+Od/sfD4aYVDndQqzG9eGf5cnpfpzAYLHYen+mj73eXlEM5q0Cp4aP90h/ibtgNFkN9Ek9QfdpPb+AyeZCoIIloFhU9zb4do45e3W1A+38ZzZlskMQdpVJlRnp58QAWV52afZWfzBjgArI5ooXlRV6ACh0kLG6Z8UDFdWClRUKdYF1ByfR0KMZNM/SbbcdwzLleSV0nTvA84d0pPVK2Jcxdm3ut5pLyrhNCmH0FgIp09WFBbpevmLpQ1hOW3OuKXCBjLYh6rzfDjeg8Eptcr3ffT0Ex84rKkuPxUPvyTIz2/dB30CUZ6M4Xkmu3DE74gzkrO2FxYaQfFdS1SPCNzJd8ip0o5wWkDSGOGBMo2EXHX1TPPQ
 jWM8/BD3
 Tjv38ng9ytGLoWmRyjP9x4E27g6E2OPnPsdWPLtiZGUgghvTv5LvSWoUBT5uLcbJwxnVPVcePDb+VH3VY0C7DEUa+QRUb8q2G1FQdy5r3EW8fe6zK3idMqj0j1Lh9G986aRIvVVqZNXO+r31FR3OM+GgYAtFJqel3RNVoyYO19J4UGan/IWU0OAfhD1YkhWwS38VdB2UtGjlAzs3fKFiroH2vs3ra20iv3OfgdNUHdjWuppiRqEQ5qmr2n6SOa23/abqPcvI0Y7+t1kEigPiYZWnc9NAcyqD4Ngdow0/AMztvTl+5KtFaLYiq9VUYsBJoB4LJLDgJvmp4nhWKMOzp0GxS40zefVzzxft7VHrJ+hPbN/hnXHVJYee33FZa9lzB7tvVvmm2yXCFG7ZPcXx98LLmrH5q0lW63FfqcppUA8OiLZFM9OGvTXKmy27xXwYQEa6AZI1jXgIQLDHskkRR4up63fAR40en7V7JF3Ca3pQfXQvgerYoztFzj4Ohwx4dIy/fZ37AokbjDItQjzGVjDjZ4V7i6ReD80NJZbbiEm5hP67jvxfPFOZIEILmrk7E415i9/Jjzp25wElEhovA5UX4Bpj+nXf62mfRlko7u9rTV07OhozS52jEg592vMkEJklEC5sQa6qhkUOoo4uvqYZHPY6u+o1xsE6w
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 651 series touched the MGLRU entry, drawing 2,756
replies (397 series, 1,620 replies over the past 6 months).

Wei Xu - no replies.
Yuanchu Xie - 6 replies.
Axel Rasmussen - 14 replies, 1 over the past 6 months.

Remove all three as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 64d95ecca4a0..f18bc3cf07e7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17625,9 +17625,6 @@ M:	Kairui Song <kasong@tencent.com>
 R:	Barry Song <baohua@kernel.org>
 R:	Qi Zheng <qi.zheng@linux.dev>
 R:	Shakeel Butt <shakeel.butt@linux.dev>
-R:	Axel Rasmussen <axelrasmussen@google.com>
-R:	Yuanchu Xie <yuanchu@google.com>
-R:	Wei Xu <weixugc@google.com>
 R:	Baoquan He <baoquan.he@linux.dev>
 R:	Baolin Wang <baolin.wang@linux.alibaba.com>
 L:	linux-mm@kvack.org

-- 
2.56.1


