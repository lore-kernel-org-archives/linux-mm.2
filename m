Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4CFE606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNKGGq1U
Received: by kanga.kvack.org (Postfix)
	id B7D356B05CA; Mon, 14 Dec 2026 05:15:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B55226B05CB; Mon, 14 Dec 2026 05:15:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A45626B05CC; Mon, 14 Dec 2026 05:15:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 839EA6B05CA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:15:48 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AD9241202B0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:15:47 +0000 (UTC)
X-FDA: 85542182334.15.DA8C99D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 0A225A0003
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:15:45 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CNKGGq1U;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243346;
	b=jcEQ4lRG9d5CJeBnDsiCSkaPLRKslyBKDgjgUm48lUBuDmGVH1NB2v/d90U4Y/jn26fWw2
	ZhSl3lxBuy3r1SUJ4uIDW/kIEB/G1oqMbN/s+XhZfDcUvjp9IfxGdCKg0S+C5Vjrs30aMF
	DKLu85RNkAdrEK05blp3r0r7uetBm6E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243346;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=axdWZ/qBnEVmm7C5Kg++x2DQcUObY1h1A9oSv5ZjhkM=;
	b=UP6Y+jm6ChMPcGzfgeJ6ai/Vyi0h9vunNxL1c+fQXhzgz01eSRZBUBNFsiufhGEW4JAL+I
	cTmDTeeOePXFnHYm5QqocoZFtKeIABV3fMZ4DRFKFdd8uvQqIRoFueUobgDjp0kbU8Fs2W
	HDGXaepXKWwiNfoKoytft8E8kMwyYjA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CNKGGq1U;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A684F62045;
	Mon, 14 Dec 2026 10:15:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7C451F00936;
	Mon, 14 Dec 2026 10:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243345;
	bh=axdWZ/qBnEVmm7C5Kg++x2DQcUObY1h1A9oSv5ZjhkM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CNKGGq1U+OvrcDouPEXZ+H7ng4tqfGQL8LjzqADq8DmeNO62auppVMLuxX9jqzo83
	 EM67KEOjb0nYgXy9ebcOixHUASdkRhSpCiZ6EFShnxfGktWDnfkURtaXwsmKkqHu1T
	 T9cgSowULsukQEjk1PQHyAsx6Kq9uN/cokiONWhPQL9+gA2Pyaz74jlIiy09Q7LmZF
	 P5P1Wxsl/jLw6OprXXTIF7OmMn6HdMU6Yr6W3eknnQNy7O1FQOqJJznBmFUn7Hd6G/
	 g8rVUmaTRgab1BL3oRaD5v2jrubjiEMLX2/p/4ZtFVTPOaoIAWbjsZ1Rk8nyYj5jgc
	 83GmXtWlVwjQw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:19 +0000
Subject: [PATCH v2 11/13] MAINTAINERS: remove inactive THP reviewers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-11-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=882; i=ljs@kernel.org;
 h=from:subject:message-id; bh=Pwlumr465opH1TBqW0nF5W4BgIfz28Vv/uXWN2EnE6M=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlDzoEHWD68MEnQezdPk/2gl0+bCsNL1+qkj1iz5qeM
 NN6t1VURykLgxgXg6yYIsvzL+L7g0TC5nVe8HeDmcPKBDKEgYtTACaiVM/wP+dx9P+pV0pVO+5N
 MZ68Y8GDo9sue4Y1f3rNYxuRLh33+QfDP0vN46vjnjNuVT111Hht8ZRjeXWZ/sHzDifrZsk/vyG
 QxwgA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: 6k94zqqh8tif5rbg69bx1u4drn4o6dnt
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0A225A0003
X-HE-Tag: 1797243345-134419
X-HE-Meta: U2FsdGVkX193Nqpd45s4LmtW9jRJ+5GmKK3qKlJKp31AW7ZhH9ErEaohQUL9/apSCc9rY2rL+SsBz02vJg0oEsyOfmQrg96RI1Mpj6GlTjlW0+59LgdkaBKY5sWO9cWWL2YRbR7TERrDYFWZnRfWYCPd5ompCqSATLdsgREC+3oMH7oOehioy6/vlWPWI7OpcsBsrHeiHAcd+CimRErj5SYMDbTcHKUiwIifwViAlcFmFWEQLEQja8iXIXx2GHr+RXv9+RzKAn4mtrm70zKJYyhXMwIcN6bjyBfkvvhm+3i3iB/5fLU3IoS6IqROC0azJAYRehbbKzBK+FfN7ul6kdKf18AYYO6fvk49rwPOb4UgmlcUwFTQ6fJEEwvF+rSyk6GMtmf3KbgF+TrHOb+eUm3gK5mMeF/ErLHKT3jr7ltahCt1If7tGtDzsH1O1tysmC9Jp+PhqGwRa5JWVNXisqZXpaW/54Dpgl1rcvUspWPOCXSLG1/+t1jJDoUAYnPrrOg/7wOLLc6j+Mj/6JqweQroB4vX9nGkfSBkxnnlTM40EHeqrcXcMq+dIBM8HkIvGAnwZyDAqYvL2M5XL+r8bqpuSf35lQ1TApWKZ8DVk3jlDo05UzoQHGYOnoEgANjCbPLV2+Q8KVLT6DwzCjV0icp9jBT1akFZWZp2dRekTLqkpw8xkRfQW6d/CsCc+yRJ73gteRaxPUJfmnMuZnnZtW+88Nbu/glEdATJte8cU6uZRj9X4bnElXcZnpK3s3ZuzqI1lHNwgmpUh+FxND8HjBB3il0FFghIPe0uQonGYH2LKwFbsBeB7fq6cNGrhYX07EYgdgK92CF+zAclVQqk/dm4saTWC4rlDL935B6J86SEMZd3aVMfhRj9Yw39oIZDS6NHmlao+kIhzC6RRvdMJawpUbRNRQwlpY2kHdcOAelgyo+k2kbOk1gU4T5NiAX6VvCvWDAv4z2fIqiFW0X
 0RfTG+Fn
 Y7LDFs30LQ0TzLB6yTh3rgbXp4T9mRGlIb97y/5S3hZWxfZEVzpawSx8s8Va/jKYIPLxXz0L0TkcnC3Zz1872wK83Z2MuDRgIduLO+y2onBcGZqMfV6iLpCN4f7radkQEiT+FGvaZRDc//OcmUbGTaS0NvdR5YL3owp+RVniOe/NLvVdpBj2PaT4jIqoLJVJdrKLFHjWWdG7KgiFofKCgyXayJN040LQ1oSzkRzhSsOieUD4qytyafklsnkTbq37UDC/GoxEGfgpDHCFcm3KQcMOq7tKwDsO05jqBNcP7vB6jG1JK0D92xk4xnmbrHRZy7FF5R0NMAwVUKg8KDmztMwRAYo1/P6374Q0to4mUd9aokYCw10cit17yZWb0OhtiuT0yiICO1boN27Q3Z4awzpYsDRzim3SzfiSUwYCvhb83u+QTjxMl8JLVae7LaBooRyYzkWi5q01XAY7/NT4F6ppvvgOcnKhTT+y1ZQmS4kiYbnWeW8r4+4rMROjZpYXoFQlhMll1bfMhMtWDYjjNbIBPXo7I2MugAOedoTuR6bxgakK+6J/Qo1y35ax2M9Z7LfaITwWr4QwORZo+y7syeVzEodC8OaOAtyPfX7cMkf+oIV5Svl4luAcxK2FIbkvhxhSKkj/vo3beuLML/YBXVBkd0ObczNRc/5zstf4PaP4FtVlC54BoUKYcCSta6Yf7nRCBoP+qX7EEV/c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 624 series touched the THP entry, drawing 3,696
replies.

Ryan Roberts - 7 replies.
Liam R. Howlett - 10 replies.

Remove both as reviewers.

Acked-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2a4c25b31a9c..9a0fedd51f5f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17894,9 +17894,7 @@ MEMORY MANAGEMENT - THP (TRANSPARENT HUGE PAGE)
 M:	David Hildenbrand <david@kernel.org>
 M:	Zi Yan <ziy@nvidia.com>
 R:	Baolin Wang <baolin.wang@linux.alibaba.com>
-R:	Liam R. Howlett <liam@infradead.org>
 R:	Nico Pache <nico.pache@linux.dev>
-R:	Ryan Roberts <ryan.roberts@arm.com>
 R:	Dev Jain <dev.jain@arm.com>
 R:	Barry Song <baohua@kernel.org>
 R:	Lance Yang <lance.yang@linux.dev>

-- 
2.56.1


