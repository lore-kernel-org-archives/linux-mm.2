Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77CA4606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUv2EDpK
Received: by kanga.kvack.org (Postfix)
	id A010E6B05B4; Tue,  1 Dec 2026 13:59:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D95D6B0677; Tue,  1 Dec 2026 13:59:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EEA76B0678; Tue,  1 Dec 2026 13:59:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 666906B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:59:27 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8F2FBA0FAF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:59:26 +0000 (UTC)
X-FDA: 85496327532.02.657290A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id B6C4B180009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:59:24 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SUv2EDpK;
	spf=pass (imf06.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151564;
	b=I48bs53IlZk7riDEmJxXvaHWabxs+LeScuncn7D6YAWIKeTzEkM1PZ5Z6hAwmtGmoe+Ywg
	KacQ/3qT/19t7y6uSP7xJal1opEck80rf9L0tCqzt9EsxMVF9iv+dqHRHbZhdELiO4eaqE
	P1TE3EO9C57dcTbeVdt/ZQ7UzmPhmTI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151564;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=JuD9pYpqMyS3B5gqUN16Hj0MJ746O53gvY4HvcSxWDU=;
	b=mjyzGbH6lBnCPUVoLzuK4ntVIUH91kIZg/fIOq2AAW+VWo0Z1IQkCfaOjODCD2N0aa2DKg
	MZf9x962k3UAV78+n74kDEuAzFn4LZFZ8mQFOWa0+dP8Brcjk1TTzTIGlMOOEIc8YNTBZs
	BOPIQD4tNy5mnWVbYBvSeMgCDfVV7CQ=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SUv2EDpK;
	spf=pass (imf06.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 90ECD41F39;
	Tue,  1 Dec 2026 18:59:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD54F1F000C1;
	Tue,  1 Dec 2026 18:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151563;
	bh=JuD9pYpqMyS3B5gqUN16Hj0MJ746O53gvY4HvcSxWDU=;
	h=From:Subject:Date:To:Cc;
	b=SUv2EDpKQWs05K6Uyi9i6aB4TFx2gmeAqFYEEGJpDJLCDNd+cCgrahuSz1EwATCoe
	 eKSH/KR90YnTzHA2drHXkkB8HGBlWwCgRSJCvOb5QPJEl79+9dLCihxU8ILmfbMilX
	 Ejl/pwYt5o+LtQSmohPt8TQuxlyy+fW8/6k7bXUKQo8HCDfkAhLR5mwyWnH98l8682
	 QXJuXn/qiYebXV/nU/dd/DjK/9yrFPGW0LdMSLCAnp9t0Ew3H4TlqZ/mF5/3upuUZV
	 AJ4WRhRN9dqs+wKBoOUuE0FH4E3s4P1XKU0myfRGY1zRlKb/QyeHLlbPj/S/5YaDpQ
	 0smHehRzAMYGw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
Date: Tue, 01 Dec 2026 18:58:52 +0000
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQrCMAwA0KuEfC/QFCfaq4gfoY0asHG02xDG7
 j7Yu8DbsGsz7Zhgw6ardfs5JuABMH/E30pWMAHGEK8cA1P+qvgykbnk2ValWqmK+Szm2jpd7mO
 4xVjGwowD4NT0Zf9zeDz3/QCtdyVhcQAAAA==
X-Change-ID: 20261201-cleanup-inactive-mm-maintainers-4950822d5d11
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2154; i=ljs@kernel.org;
 h=from:subject:message-id; bh=D+AwcMuWGw0SUBwhLxbSjtViPbziqSU+dx8eCJiKIek=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5JX5n7jlcmaZ6cZbYTp0fqQcy+Xh+SNpbiSUoSFmzL
 8rkW3u3o5SFQYyLQVZMkeX5F/H9QSJh8zov+LvBzGFlAhnCwMUpABO5lszwP32n+PWgnkkpc1Ij
 YpkfTP/QVbku2duj5thFgTjWz1av/RgZ7iVO2iW/nNEzX0L57ftJmukZXnacd19ekmJXfbb30cb
 5PAA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: B6C4B180009
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: z7snhbosrg4g3zenuk94cfjxzpt7ykqr
X-HE-Tag: 1796151564-932713
X-HE-Meta: U2FsdGVkX18BE2dw4SNNLWjg4tiko85dSAIXSPzV9BKXxC25ha1V+fCNbkJO2M6us3xy4fPCJL2clD5mL4cgRRfIFnW/rhmyrFsxZCfYC2D58HhEZb4luc4bpKmz/5/W26c8r88U4ZLLqOuzSBO9gTkjHYnubRnFS9qlLsE55ahfh8aQT3xAQUFvGnKNkHLRoHrCGSbOhrh/8nXwlr7xomwEql5BTXy99NxxIf8iUo5Rb0Pla/WdVDw9gk4VMcGCa3GmbQeGBMhRyDk+pyeaPP6LexwVeylCS+AfISmEAvdh7RcwdrXlUPOyRDMtvos1exR1saa7DQ9JSjvWv76mpDwycKsifkqZbO1MAI/oPotmhBA8x0tlmMNOb8WcUMvHui626vaW/RUfDqzL/3PKLXQ/c1vbA7meFmjqXVsTqsenmxP+/VMwSYfk/tIPRYcVdAWxgmd9tXgapwv2Iplf/wAtatlj9y47Ex7MotQh24bnVjijm4TOk5uxpOZRX5K4zgmP16/L30tb5c/GVyBdtGMGbMM4oCihOjynAaNfzg6GcmTkk56cxbkVEU1xaTSEPYsiHOKRbcWElyoUYQY0QGVTZBsfkABknSj4+4ohdmpa08hnILtiz1sB7V+UVSYGi9dNcf+llN3d726B+TBmnqgJLfVMcSlPXz69ftXHDH/7kHt31WydZcaK3+v3SSRPVnpQkDrGXyU7ADUGW8iKAUQ6Fkiy0oGbOL9HTeRdukoXkhN+2kxms2M6erIVjQBF5Xln8bWK0FHEjA4ppPeMj2W0qM/t15aUmV5k+aEcgZDx7XrKhyJ7PB7REyO/kvAeI7PHbWWLUJiHvIl/HsuFviT2UTTd2yt7w3GuKXlxsnPYS2RQCLR2zJ81fTBR8lT3ojOD5/6NKehel1sWElyn+I1O60YYrWGFssVSFNHl38cbV2Ro2fRyoWrTHDIykeJNfmwThsKlO+doBpbSSC7
 8w+acUG2
 FKOY4DlC+6baqgYRY27NT0O995ud1iZwWPpvJf+dmWT8nILU4d7ayV0CkKbJsnpYiZPlnrSaebg1me+nAFJz61SXVTe6fRWuPhO+G+GrafOgdupWvL7CvN6xSjGvn+RRh/mbh864DaTIaf8zIu7oJsLrpREfzB2ofOHHXkrNLDHO0IwzcLkNZuPALc7KUpQ9r6sai3Z37O8EiHY85UtYBRPqp7yAa/AnnP414jPcudG7i9ipaCTtSA8FZBhLxKgeE+skrKlmpzohKsTupWVb3rypEM3M2vhH5RjPDLMFrs+yuUTA+WP8AR+Mxp3YNlDLuXoFLNGr9ukPNZCUQTyJFhSb2DPHBnl/8T9X2QYhDhdF/9mbZW/scupaN1Roa6j45sVsjJL2P4FzVChoijJqCrAdht28C4Eii8xFwW6M7Dc5IXQlK6Msa/Zx+gjUL43pvw713/dIp1t5hoEcRiEukixRwUsHZVzo2+wuzZlcn8Vi/ksmt6CZYX0H/G6iAU0n2HB+s9tlT7gzASpsni7CMdjs9zOoRQ2hUKhai2Kz/epHp0/s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mm has moved to a proactive model of maintainership, and as such,
MAINTAINERS needs to reflect those who are actively engaged in
maintainership and review upstream.

Therefore, this series removes maintainers and reviewers from mm entries in
which they are no longer active, based upon on-list activity over the past
year.

Activity is measured as replies on linux-mm to other people's patches which
touch the files listed in each entry.

Everybody removed accounted for less than 0.5% of the review in the entry
over the past 6 months. Only entries which saw at least 100 series over the
past year were considered.

Removals are per-entry, and a number of those removed remain active
elsewhere in mm.

This is no comment whatsoever on anybody's past contributions - it is
simply a bookkeeping exercise so the entries correctly reflect those who
are actively engaged in the community.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
Lorenzo Stoakes (ARM) (17):
      MAINTAINERS: remove inactive per-cpu maintainers
      MAINTAINERS: remove inactive memcg maintainer
      MAINTAINERS: remove inactive memory failure reviewer
      MAINTAINERS: remove inactive GUP reviewers
      MAINTAINERS: remove inactive migration reviewers
      MAINTAINERS: remove inactive MGLRU reviewers
      MAINTAINERS: remove inactive swap reviewer
      MAINTAINERS: remove inactive KSM reviewer
      MAINTAINERS: remove inactive slab reviewers
      MAINTAINERS: remove inactive zswap reviewer
      MAINTAINERS: remove inactive KHO reviewer
      MAINTAINERS: remove inactive THP reviewers
      MAINTAINERS: remove inactive userfaultfd reviewer
      MAINTAINERS: remove inactive VMA reviewers
      MAINTAINERS: remove inactive mm core reviewer
      MAINTAINERS: remove inactive mm misc reviewer
      MAINTAINERS: remove inactive rmap reviewers

 MAINTAINERS | 28 ----------------------------
 1 file changed, 28 deletions(-)
---
base-commit: 996888d33a3e7fb548a0d85e85b4a5cfed0c8ec9
change-id: 20261201-cleanup-inactive-mm-maintainers-4950822d5d11

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>


