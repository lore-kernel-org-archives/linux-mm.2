Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3DF7D606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEBWDivM
Received: by kanga.kvack.org (Postfix)
	id 601186B05B1; Fri, 11 Dec 2026 12:42:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D8BC6B05B2; Fri, 11 Dec 2026 12:42:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4EEFB6B05B4; Fri, 11 Dec 2026 12:42:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3069B6B05B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:42:13 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AA972140AC7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:42:12 +0000 (UTC)
X-FDA: 85532420904.20.C8DFF49
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 09167C0017
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:42:10 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LEBWDivM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797010931;
	b=ZUAGsVxl1vQBSnV1RJo4InvrFZkq2AkRnGM8wMUqup8sSOMmUqlvFWU2eY0MtWXc8RF+01
	qybXvxz8Ym1DcyGVjiH9FRcpCBZ28JOIcmokQId4t+ArK/EjXlIgxD3vIimUTOVs8Zu/mw
	luHoS6qXuQcxPQcNP3inGN43QxJQ6m8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797010931;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=rT3u1gbc5jk6sY0tCpjWPdZcHXlLbS9PSgSPc9jZ1Gs=;
	b=hMBkXesQKgSgiSMGRLCT6j8OxQhK9tUBjnTG9ie2P1eez6QseoOYmD4s3pyBtEfJxNjQxn
	b/2Qx12/kr+SxvSJPZd7cOZDMY8bIstun8WzBb7yBmKpbsGzR0PCIJsGWu1JOiPxrN5otl
	bvdhSYuypQrHx2a10qp97qPZN/QoVfU=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LEBWDivM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 363E64569F;
	Fri, 11 Dec 2026 17:42:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24A251F01563;
	Fri, 11 Dec 2026 17:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010930;
	bh=rT3u1gbc5jk6sY0tCpjWPdZcHXlLbS9PSgSPc9jZ1Gs=;
	h=From:Subject:Date:To:Cc;
	b=LEBWDivMOX7yyC5dC2t/pM5U4f02JzSala8vj+oQ+6+olKyQ1PUItSVdlyNdvC9Dc
	 WJ+xMeElG2LZD4GOX39uV38ADEaE+DXxvzTgMNo/0GjDxmcb+iZlwto/Pi3iEglnW9
	 wBvreAOH4WS2QJxauDCQBNehgvJZ69sVo3gkBE31Qn9HC/+533H2IMvV6w1K+ypFut
	 2eu7RQgNxd9wn7aYji1rtEnt2bLGyCbrFv+KnY7MXH4YTRembINI0bb4IWxOU0Z/t2
	 gl7qlOekEdDcxk/0+pS3EB/1ZrzBLbjAjXL8M5Uo1+hhypdjqvlvpoL8fv/39tXiq6
	 pLpX/nXW6eBdg==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Subject: [PATCH 0/2] mm, page_alloc: AI stable fixes part 2
Date: Fri, 11 Dec 2026 18:42:01 +0100
Message-Id: <20261211-pgalloc-ai-hotfixes-pt2-v1-0-37c5a6be380c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOk1HGsC/yXMQQqDMBCF4avIrDuQBBHrVaSLNE50ipiQiUWQ3
 N20Lj8e/ztBKDEJDM0Jib4sHLYK/WjALXabCXmqBqNMp43WGGe7rsGhZVxC9nyQYMwGvVJt558
 0tb2HWsdE/7HG4+u27O8Pufy7g1IurPtQ+HsAAAA=
X-Change-ID: 20261211-pgalloc-ai-hotfixes-pt2-f0046f9ed48f
To: Johannes Weiner <hannes@cmpxchg.org>, Harry Yoo <harry@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Wu Fengguang <fengguang.wu@intel.com>, 
 Haicheng Li <haicheng.li@linux.intel.com>, 
 Andi Kleen <andi.kleen@intel.com>, 
 Christoph Lameter <cl@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, linux-cxl@vger.kernel.org, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 5j9kbz9ohuxnn8ybnq35jrxwm3e3zrs6
X-Rspamd-Queue-Id: 09167C0017
X-HE-Tag: 1797010930-141597
X-HE-Meta: U2FsdGVkX1/wscBD86dNDpU3kW0byyQ0eoSByDF6MnREpMtl+R5ukFEgOm5YONby2ro6wMWYrwFpmgb1oH1SWcuFXz9uC4uMNAEIDzq7f2bLOUtAjBNvG2Zl6U98ynErRwVbVvf0V2IZdhz5YpABW6C83OUCQ/IyWRumkwZ32u0r40mHsGe8Tfj17L0x/6ZwVzk2P1vnL9+NtF6pmP5Rjo2A3pzTFJO2pcedwojIilqcCxRvNzWLav7VFaZRVCYyj74YeYcSiFfZ/SJAQU7xTvTz7n2iVWQpL31T6YUWzi4wviem4Nzannt+FV2C08C8wDFfSElUAtn88984T78c+8tkpNhgYRc0XQXHtQ1vJc1XZOkxDcT899QnDv4hlZZlK9QO8t03ei0O4O8nTjC/RoooajVHpjnAApmOW9ID8vM8SHAuX2rB1JNXCfclRBCQn53OGJvDQs33rmIE47JVEcVn65wAjVZmhHcOqLIxesNeeqOF+qJRZI13bBzWcFnEkCe7okbhbmA9wDm9J4Y1wuGtQ927rRyXYxoN763XqNyPYzCf+OdJmo7ONQUxGFi0HNcQAVJ7G/g7W60jVJWM/YXoVxOVtrVUZDebvt5FFyzniJ+HaJ9/9QVmOBTWzzRiz51orAjkhg0WwNcbNfKXL5r6r5SN465AYrC3p+/LkmvsMUKHTY1z8S5dKsnchQqBz7paDIdkPBLzVFQtGxnMS3QA5QV3s+Q5gqaNBO/tf6ulmymFqMm/nm9nX5fABe+t0fQE6Zq+THV48wEtBU/8YDe5dV2gkNmWhiU/W++EdPoOff9skuLqdMDaYQbf7EeutYq4mQJKdMl1jJkchd5WsJUPKdPEOeAextg8EzDPFKxoAFf13vlhptbbJKEQQ4faSjEykYFxyIr+tGpk2hkDeGZDQSfExbDLykkLOH54EhX0iDo5opiwmj5cUHMyQ+c443RL1j3DtWSVMKpKlup
 D6T+Bwfs
 85WEkkqxy4XiZH6iHNr+7TSbI9kHKubPHziTCazRBg40EfxNY+bhGkAObiFcwT91c56CXD/QyG8wC3Mgo/1rCQw4ctstHMZP2PO/ZRrESRtBbEd/qN154JcBCSEgvNqZWGHbjC9mPOPAuHF3ssTHUw6Y1pE32vlXqHtwJM0VDFFz4GyWP5RoKc0lj0gIphek1Pzb0kgR2rY/kc4X4KKzYkcK9D5OPLf00PkCprndYGvJ8pOn4t3a99IuLzGM4Mrm/T55f+4c57Of8b6WmcVNs2xPLpJ2e1L/w4gevmKwU65Wxe2o22GonB2YVJ6NKpQSsodvK4iIdT4k4/2O9+43/Y6HkG76UxJJ9fH8zDw8K6LFDJY2UUmuqTpp3x/rgpJtHnl/C4fd1TJLMT23sKMiolfUGnUNiA4lOis3w+QLg5anQ78xKm0fyoyxb5Dn8+qN5enoXhoRel7pN8IoLB9rQLz3HR6KWcbIqNGHGI6d8pq85zIRvc7Amq3/4QDE9GehIp9FWNFtl/CfTajo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There's more pending but only these seemed serious enough to process
now before the merge window, the rest can wait for the next year.

Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
Chris Mason (2):
      mm/page_alloc: uncharge non-compound pages before put
      mm/page_alloc: handle zone pageset allocation failure

 mm/internal.h       |  2 +-
 mm/memory_hotplug.c | 20 +++++++++++---------
 mm/page_alloc.c     | 36 +++++++++++++++++++++++++++++-------
 3 files changed, 41 insertions(+), 17 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261211-pgalloc-ai-hotfixes-pt2-f0046f9ed48f


