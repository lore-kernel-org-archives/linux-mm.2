Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02B44606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1NdH8lV
Received: by kanga.kvack.org (Postfix)
	id 0BA496B062B; Tue,  1 Dec 2026 14:02:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 06B316B062E; Tue,  1 Dec 2026 14:02:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E9C4B6B0630; Tue,  1 Dec 2026 14:02:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B6D266B062B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:02:35 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4BC68140FA5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:02:35 +0000 (UTC)
X-FDA: 85496335470.22.88A7EC2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 77C2F40017
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:02:33 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K1NdH8lV;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151753;
	b=2onlBt1byGrnHBPjMLphoRyRK6jpQs1Dv0vUMWGqQBQZNdTHpkk8hBP198uaMa70jZkYwa
	TJTvyamCaf62B+1DlpXcD0BnayWnyUhhRB02RTc9WtaJI8cv71uS/AmoGGCvBmZZYurFN4
	9sJbBu8bIvqYybg5Kik+T0qRwAylESo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151753;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4VYndIXpUISo0YoEqKm8NVAzKImTc9ZHJHL2J4tKPLw=;
	b=vwU98jFQjuhScFxZ/mxwIZRMZiAUXLEu6hbw0uHRlI866HjPsSwaNAfHaDi36xrCgcfPL8
	tE5Do4oVeNkjywxlBTJGdphlPTuDI5dHJggkIUq072kGW6xuV+VPS3NkQOpyTZ8yW6gexV
	7mwlwDRxweL2ZqGai2A0ws1WzsHDMT4=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K1NdH8lV;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 10EFA61F15;
	Tue,  1 Dec 2026 19:02:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABC9E1F008A0;
	Tue,  1 Dec 2026 19:02:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151752;
	bh=4VYndIXpUISo0YoEqKm8NVAzKImTc9ZHJHL2J4tKPLw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=K1NdH8lV9oQTN8W6AORiwXpzuN1CdFlyXPdyWgXghUOcD2Hn5Yxg6oaIU1rj7it1K
	 wgjL7vvWetoIz+InpbRlxURpolvhgGEYHFuSrbDao3IODYv/bV3st581KDJ2pNriin
	 J0kAqrI+oYLig3uHey0qWSfWNG61W9vPXN6rYFpPRJR0f1RzzYj4IEbbvfC3XLeWfZ
	 ZfuDWN3pJVXIJuNSAQPcXklEQBH+p/W7tmxLa8osh49lmr6ME+4/2ApmaDN27Y1i1x
	 cPv3ddxlFfxCdYgrCHDBpnFTOAKCjLQXyGkWXClhRZ+Wra0D/e60bG1aeGKdGDD8kr
	 LTCkkArn+CSBA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:06 +0000
Subject: [PATCH 14/17] MAINTAINERS: remove inactive VMA reviewers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-14-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=983; i=ljs@kernel.org;
 h=from:subject:message-id; bh=NH/d4wxcuBEAjAdMwYdcG/0z0IA7UWkEmCMEiXHIhBI=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf4Gshk8W1lzi7WmRcF3k2XhrWnrv8tGJ7gfre+0W
 1oZFBzbUcrCIMbFICumyPL8i/j+IJGweZ0X/N1g5rAygQxh4OIUgImsDmf4X54l9f6D6KlzglFT
 VdPkv+7j7cx5sTJuW8Dki0u/Bk+NbWL4pzjxcIHws3uLP2X8XudqY1Klrru6sqEm9+615za+Jec
 vcQIA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 77C2F40017
X-Stat-Signature: 8ecpckhsn3q7jqit7o5ri8m4q7mtk7nu
X-Rspam-User:
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796151753-669732
X-HE-Meta: U2FsdGVkX1/KZNk+70VxwgQ5HkBxORJtdT/gv0DW0CKRjg86VX+4asQzd1/Qx3Y4CZhboVt9/Ql4nouUk1s2Isu147pJVzgUREfAdgPmHaPkYwDWXOHysDvd7vnO7xTX6UIxsAKFiIx04mKw9fd0iDrIYUzeO/tM2CuR0x40UWwbZE6GegEjGFqUlr6iljeVdx0vbjxeMQjqdXGcRZLfVzj8LXKP+EUQ0W/oIgIZ092M+ZnZI12CdAGY+4/xxU6j7QQuOrMB4q8j62u6YT2S/TGpM5OjVtho7w2yvkI8RXdMwITz+dElxj9JBJmd1zCKJFUyg4fg71bBF0482YsGKTi9dno9QzTIZWBFhiZA7v2xLad4bafXYo6cMH8PQwZxBDadshatW3eg3tkqeXCCf2ulmX4Ku2ibj/oRKyzC6hPXXTzuyUEGI2aK4YpPWamq6IQqQwjkXofzrB6/c+THOA89SePqM0He4ovuk2dB3p/l3oks0k1y/Vrd5IO7lrhMTq/OOjykJRblhP2V74SZ1Aw6HmD91Fg0u6XX2sGPmjSUjXLEFbVf6g+tWzokz7iy1CXhY3mI0CyWGcKY8jBYrFs+iy6PBJW9gdqWnoKi/rIh9oi85beGfDCrmx5AFmRhHkX8psJIpkskO14UVNc0OWeGHDy0q4q9KncEJtbEiAV92k512gMStNmDvAFo1PkPmSxTnJ3wynHaJM4YY43pTUQkVoUEK2XyLPXmkJLeCKxsGwKaD8Y66fBi53Mlgkp/End0NaFuYam3ihzi3RjVTXaX6cyQmcdDX4jyfTe93TUdKDpLs0J4mRGwiRto04S84VwUIGib9UWZjmM0WSFLkZIPuntqHEW8WExrrFemeaki+xRD3++UbCtN4xeQZBtKBiOf4+2782PB/1pdiScO761fEK6rncu2GzNsm3duEstvqqe7WjPOrSV5h9eORpgW2KulZCS/3S57JpHwVp9
 3taiCC9M
 LV1DtHMB97SBDvfMCiI5Zz+hFtxJa1XambibKd3meRbxOvUo+SEQDOs1uimKwYjf0Y6NYqXD6th+uyALwTIxps1Qg9EVemeKbqZDz+bBX6WsDLx8yul9NR+KFqbGxczTFViU8cml4SfDGEgMDPJpPj9BC79P2irZvm9kAZFsB981ka1s0VHP18WuVnd8uF4IDrmcilgqXmBvgSBbDmagz1hy64KYDD6uqzCUcZVVwsyXOEv/qoRAX1VMuDgoK6pkx69gFwJ1LGmoNFuL9hHewJVPC7SE9EnC+Q5n3quBpHCfoXJPjzJHoXOxPR9dU3YSrohJpZbBkniHhmASebSwhPOVJKiJJQ3mS2hznHmrzbXCtZ2cisF5vK3txEagw86BT/4mC3X3i5M8Ot7tdko7kcivYvFPIPn1OJGxWwY5krZM/9b8B958W5k7yjKaEjhb4uivhGIA1vdyUahoTefWyCCDX4LdVe8dtwYFMkA26OWnIO7KU7U9afeE5XWec5KlTxTrHEXQWgwtLMxzILAergymwmdVovLZ4bc9Ps8OPNV4N96unupL4lEsyKf7DcFrdJdpCzc5wY/EiFj8cN/IYiYqwt/hpCPclW/01Ioqh0PHb+KwvWCJ8hakwalI906vH5mnA9mt93pi+Y3sGhL+Sns4h+LdZqTKDjLRXeRvebkgteK3FjGKx2saUrQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 526 series touched the VMA entry, drawing 2,558
replies (342 series, 1,675 replies over the past 6 months).

Shakeel Butt - 12 replies, 1 over the past 6 months.
Jann Horn - 10 replies, 4 over the past 6 months.

Remove both as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index c634ce9eae18..b96f7e069603 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17946,10 +17946,8 @@ M:	Lorenzo Stoakes <ljs@kernel.org>
 M:	Liam R. Howlett <liam@infradead.org>
 M:	Suren Baghdasaryan <surenb@google.com>
 R:	Vlastimil Babka <vbabka@kernel.org>
-R:	Shakeel Butt <shakeel.butt@linux.dev>
 R:	Pedro Falcato <pfalcato@suse.de>
 R:	David Hildenbrand <david@kernel.org>
-R:	Jann Horn <jannh@google.com>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/vma.git for-next

-- 
2.56.1


