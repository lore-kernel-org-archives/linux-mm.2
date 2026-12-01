Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81CD4606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdMR9lTn
Received: by kanga.kvack.org (Postfix)
	id A9DF96B05C0; Tue,  1 Dec 2026 13:59:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A75CB6B05D4; Tue,  1 Dec 2026 13:59:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B2956B0621; Tue,  1 Dec 2026 13:59:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7F4F16B05C0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:59:39 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 24C51A8FDF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:59:39 +0000 (UTC)
X-FDA: 85496328078.05.51D6826
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 54B27140003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:59:37 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FdMR9lTn;
	spf=pass (imf26.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151577;
	b=mYA5+xjieUQfh0tPwiBuUmwL41bWT1Ks25Kpb3m79PEwaAgsque57BCSACglOpo8m83Yio
	PfYVJWCvyOKukOhx0zqHTVuVO9Pd98RYp3s5+zSP9S1EKbu4shcpQidfJ9SOzS3rcC7Yv6
	GVM4J87E/1MtR9MRUGcOcv0jbuC/2Ls=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151577;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MB0SoL4+u7E1LGNh5wEGQSeeI4bjcM1SDFYcqZ+DW0o=;
	b=q5xqQXkxpeb097Aa0ok2mHmLNn+OWAMT1r4Fd3pYWk+R511XMzeymefogJ1jvEdP86FJXA
	04/qwsZDjaQV8qG73icOSsmbl1B/2t3eFC9GUET72gXts1A3DhaTHr+2RNOKOxVyT8WQyY
	Ult4L3uPXmsXeALUsTo1VOKxsYdjRgQ=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FdMR9lTn;
	spf=pass (imf26.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9B7AC443DD;
	Tue,  1 Dec 2026 18:59:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE2011F00893;
	Tue,  1 Dec 2026 18:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151576;
	bh=MB0SoL4+u7E1LGNh5wEGQSeeI4bjcM1SDFYcqZ+DW0o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FdMR9lTnLgZLu9XOZcIH6iouEh1yK7FneqwFvUG5V+ZVUjiHjwV7Te/sGy+yu08h9
	 YZzF4AnXllAtwX7luerCxnzXMeIJwvdnHQ6b8dBrVHX4BdcZMRTvaE+cjmH0eFdOvo
	 TfBR+QbYrvb2+kfxR9O40Do8kJg72drLEBkcobhIqBFdglwKoKtGaxo/oR4XZbc7Pz
	 CCk0rNXg6/HCycaBcZ17hIKcLpP/iEi5Fnu33Jfb5oc6JEq29rUcXN+bb3p0Qyc9XR
	 zYDIrhy1vFXf5NQa78o5r6RFxrJ23xNQEbRBFJvkSXzDnVWtmmdllh/zNHs4jFqlLH
	 qNvwHtz8+WHEQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:58:53 +0000
Subject: [PATCH 01/17] MAINTAINERS: remove inactive per-cpu maintainers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-1-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=758; i=ljs@kernel.org;
 h=from:subject:message-id; bh=K/o1BBiS+sIl4lQse5PSYPbe7+efuFwBcI512xNRKFc=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5JX73c3z2OLnB4st+jlgvDRG7106qCz9J6D6LuZX37
 GvmRDOZjlIWBjEuBlkxRZbnX8T3B4mEzeu84O8GM4eVCWQIAxenAEzE5CfD//gVE7w6TortlPed
 xtVRfV+6MWDz+SclE/8eZZZaNavRW5OR4eEFifSlOa9VN3zYtjF3w/vnJQ+nbbdyORIU5sGZKLK
 ghRUA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 54B27140003
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: jpm8tw1zy4b5zgzqpokaykesy1doe66w
X-HE-Tag: 1796151577-75136
X-HE-Meta: U2FsdGVkX1+sc8Y6Qxw3lOK2xwqG++uLWFOgfAGFWJQ0YcN1U87eiO+jhO1Lp220fHsoaqzyM4ZkdzfV3efx09XXaWo3huU6GQGKSYPbjHAFewoX4bnrR/CZQbzWc5LSs3S+gJD2HGpsTtZnMYCISEMBM5ZG74T7fVHUSqzF79Wi+vbBRZbcQZ8pWQcQJhn1EFnn66mhdZalIcQ+K4MzuZDU2mnGZGhWfwmao2qFXRoo9CvOrs25D44T3nJ/9jmfz/f21pnhotYV0q2qZPSxQAsLU6H2p5cXisuyAJn7CEgYsFPRTNLPTq3mYdeyCMW/Qr6T8wZnda5cqFUsK5XfpIurs7JCBN6Woa/NNHMzIpCBBE8gg8EwujTiqudjtdwfOzOO/vbKaBRyIpK9J59oJjQEqVrGU3TxXDfBeG8jo1QjLcjZFgvkZdF2kA5iv056YrVRxITpGEZhAiQ7WjTTT/xCYu/MACbDB/l4uJE47MsfXezv0O7bA2tySTVVJumPx+jlrWELJy0Mon9srembCrewsGu6vJd5TxJD/EXIvnHv00HmZvrXMSt3nDUXOrImjELbYj6gneiE1WxX9hAsBT3Q2nikzS3SB3tlYJ+SzEI2BJKmVRjyzQqSaNsrr3DP3mEhyLVh4QF2o4/3eVb36Spg2sAdkXSx8EeA+0umwVO8Vlp9/gFH5gSBzLFSqqAtP2COT9FX43FQGvY+0ogEAg7eKxIZiBCTe0J4T5ibkp8YaUnlcru57PVPM3y/CLDMyxvBWNUSrZuUzwF/x1ZaW9JRL1UEQN6sCjpzSOC0Wc8yRcK90fzFWqY/c7U1UaqU1YfqR1bbHcTg8cVFd0opu27dISj3onyLtsiNNL5pJ96udPGERiG5KN+idKOQ/pJw9+MT0dgSNgbRhqFBHtfeGFbVL7BsGmkcpxWehQQzycQGbpHDfr7PQrZYcTtTQDAjZzkvlbkI7PYpYMczcfk
 xZrCU4KV
 +PY2K3m/nRVJmB6CTBAMdhUW3P7jvt/U36k13nIwvSmd0xzspFVfFhsJOuQEhkfJK8sFuNinV/QKnjaDFf0Xi9HoUsxp9tbi7iclrGgmS1lYMTLtQgzhmpP/l05ns9pZl0s+jC8pJ8ZQbSk5WRu4uEe7A3kedNlXcmQF+sh/jJHHWFX78uuLA2UHyTUlEcWPv6qD+bYNBi8Se2+yUsqUgtVT0x3BaciQ4jVqUwSxCRBDlcAvObK8Nw21iuWwnqzu4eQo9ablyQFRoXREhVJMBdpYlSDwnOXxCMuTzfagDj+ZUXW8p4U6cw+VUoCUHisZHMLJXcUL1wKjA3X4OSHEIjjDIgNmW4gXa/icjuNUrLJKxrjRTn5BO8DWArfL+q3LDUGT2N2bxiN1ifAlFdRamzZ9wxLofsGj7pJ0TLAOxFSHtrZadn6VZ89K8zfvSennuqM62bArkPX8xpmoxIzPepojjNKUw6dnCRBcVrdwAF8y8Zox1PlAbddIC6nJP55ZmPjwmETnQvUenf5MeOEGYn9jNhWGdJp7ytlpAsSasFCN2Y/e91pwj0LoImOpSEl3sAcp0mlHXX53utlLnuW2gWGIjMzd7kkSBk8WTZrJQBwff8dq+czPyhlRheGhpnBEM+fd21CyIlTa80XxGIdYTnYtotw2/bnmywrKV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 137 series touched the per-cpu entry.

Christoph Lameter - reviewed 1, last patch December 2014.
Tejun Heo - reviewed none, sent 1 patch.

Remove both as maintainers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..5bc0167f1a48 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -21908,8 +21908,6 @@ F:	drivers/net/ethernet/pensando/
 
 PER-CPU MEMORY ALLOCATOR
 M:	Dennis Zhou <dennis@kernel.org>
-M:	Tejun Heo <tj@kernel.org>
-M:	Christoph Lameter <cl@gentwo.org>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/dennis/percpu.git

-- 
2.56.1


