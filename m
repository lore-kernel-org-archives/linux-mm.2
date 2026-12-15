Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DAED8606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 07:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rKuWu6qr
Received: by kanga.kvack.org (Postfix)
	id A969E6B05B2; Tue, 15 Dec 2026 02:37:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A186C6B05B3; Tue, 15 Dec 2026 02:37:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E0016B05B4; Tue, 15 Dec 2026 02:37:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A70336B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:37:11 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 335C11C3F6E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:37:11 +0000 (UTC)
X-FDA: 85545411462.09.0B799A4
Received: from mta1.migadu.com (out-65.mta1.migadu.com [95.215.58.65])
	by imf03.hostedemail.com (Postfix) with ESMTP id 6D4C92000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:37:07 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=rKuWu6qr;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of chengming.zhou@linux.dev designates 95.215.58.65 as permitted sender) smtp.mailfrom=chengming.zhou@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797320229;
	b=wehAjs6WoxDziqYIVFI2GB3jk0w6klEQBd99aV6664b8VKH9sFD1JRihtT9Lh20BuE4eX/
	ESQg5CTLJEQTBtNXhaejP+b/5rDWrTi9sVmfMUK4KLplcJIjSxaMxVx+lv0dsKdq59u6Ia
	vrkiq8qFQBRGJNRxA9DELDyvXCkcv2U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797320229;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EeZisldwhYoss0+PggeVAVy+Zdebhcd4OhROxHYb8CE=;
	b=esVKfvAHSh1apfd5YptcifpNdbI3udqV+jzaY7cfBh/LSr1bVqvn8srOpyM8cTsT3aNU1q
	cW49DTKETwDdDwFiCrpoEBe+SjvDGcuCdvZYgQuKT8oCJyZ+mM27MGYwXeLQ6WWk2xnk5s
	jCDOILb+rZEVfvbX57MvOze1Dca/+BU=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=rKuWu6qr;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of chengming.zhou@linux.dev designates 95.215.58.65 as permitted sender) smtp.mailfrom=chengming.zhou@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=EeZisldwhYoss0+PggeVAVy+Zdebhcd4OhROxHYb8CE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797320224; v=1; x=1797925024;
 b=rKuWu6qr1LS7ZE9UrKqmNxeLoEiZ8/BMpK18or6BuAhBVHlhUqGR+uZvrWCZ2KR+oYZNuswk
 7sfEmcV/QYEUcdJWipKGyiLlc072hsBeDyKf+2SwY2IDubVpAr+SDurp53JJRcIscEg8aHO+ain
 kzQSRFIMXfY/EK8jSYCtyMyM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b486e5f1a46399d5;
	Tue, 15 Dec 2026 07:37:03 +0000
X-Mizu-Trace-ID: b486e5f1a46399d5
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.100.1.1.12\))
Subject: Re: [PATCH v2 09/13] MAINTAINERS: remove inactive zswap reviewer
From: Chengming Zhou <chengming.zhou@linux.dev>
In-Reply-To: <ayAS-KtHz67wcL-3@gremlin>
Date: Tue, 15 Dec 2026 15:36:37 +0800
Cc: Johannes Weiner <hannes@cmpxchg.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Miaohe Lin <linmiaohe@huawei.com>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Mike Rapoport <rppt@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 Alexander Graf <graf@amazon.com>,
 David Hildenbrand <david@kernel.org>,
 John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>,
 Xu Xin <xu.xin@linux.dev>,
 Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>,
 Michal Hocko <mhocko@kernel.org>,
 David Rientjes <rientjes@google.com>,
 Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>,
 Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Chris Li <chrisl@kernel.org>,
 Nhat Pham <nphamcs@gmail.com>,
 Youngjun Park <youngjun.park@lge.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>,
 Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>,
 Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>,
 Yosry Ahmed <yosry@kernel.org>,
 Muchun Song <muchun.song@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>,
 Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>,
 Rik van Riel <riel@surriel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <7C282A0F-7BD3-48E8-B166-8554BFAE7FC7@linux.dev>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
 <ayAC7-5MFPK4wEyk@cmpxchg.org> <ayAS-KtHz67wcL-3@gremlin>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: Apple Mail (2.3901.100.1.1.12)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6D4C92000E
X-Stat-Signature: 53ancrw1wk3nepoakfe6ohwqo5heygki
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797320227-823119
X-HE-Meta: U2FsdGVkX1/nyP5M6H4ilCjIBEGgDl41KygowLd8J+su+b2i8kPzGzfe3bH2dzr+P1bYMBUyCyIZganFYkoiU22UgYn0/D94fsPtBeEzaH9a7GH6s5fGnfwGGMzLMnR5/FF97g2aXKWrSH+3+zjrDIYMB/M4uVaPO1+dQaWT6pV7JMNVxvvaNcwcnpGUVzGfRsV+eGerEj1kT3ki59hJlToeY/CKzj2zNmne8tdcmu1kW0WJVLCpdkRn2OFM4Jh/rDqzQKnm3p8cMxPsZ6wwShGd6RnjM798XizBGmo6MMa9oq8y5utWbySYZL7VDZn2hW+h3BRBxvIrdy0Y7YhdgtRND4vCsbWrAA/RZlNI8OSl0nggm5nS88Ls4OghdnfSYEk7mNZd3aCEbEEq8LzaxZy6aCwegsRCYiKRXeBHMcBnEeIa6H1kaXOsM3VzzWXnLYu2wPWdewt4XPPsrXtLhL+CeBKXSiAIBNyZUlD++2/mfhoZP5O0tHaul3/fBwcCyQxIJRChywZ2bSjxDks9HwOnhvxgUTjwMdGy8fyuNAvz19ym8pHG+544fBDxAQzDXuZBpwEGd0aT86ZF7ApzM+PGlswBXSWU97RaPBvYWPAx0HCB22bMe2ozlQvW8GiIMGHbe1yU0c2UiMcfvUjgPBDAwbRGQrdp7ceAJ13ay2GKTjPbiywN6XTexsRQNfu+LQIJYWi2XmqGAr8CZ/ZE2cKK1Ur5cOjUFXEGanDNhy8rE9f5Wkg6gtrOBtdoJ4HXylwlhCa8c7s6qdIBDHD1JnGLY0AmafSmswA8xaKHuK6p8IkdP5+HMH315BAF0JS7nmn6HJJ5Yhv/zPqOTC+oXdq4GRxZjfune3xyl12Nkwgib0M5AmOze4EqENq8xgo680HqQWoSwGPN8INj8g5o/kYDPD2M2hEJmtXh4lf84eoekCi8p+vEwra6tzNfagsY0nTELIeevL2tFyyzLvv
 kI4x0Drn
 +kpTtYfuf9L2+g2PPrEDRLbnL0E1fXCprF0AO6eaec+L40ZsRRNk96G6D95BtuGfOQErR8YeaqQXHV2JQOvgB8wgAQ8oUKLrDlHD84rYvfqfR3A4OPG1b8Tm6X3YW4KQj5101fb4qHM4iw4jKQlBVNgKWoDXJHBlrZfYmsk0N8engvnL+fudYy5CZGJoJL+/BhCxzURKtRq0imNHzb1My6JacGJNm8H1SzTlbN11XtivauNb3djG2g+mwvwo30AO0+jGCWEnios4uDiJLAkBCWWS7br6+gz0iSnKCxES8zeLBJji8gvdH6qkXVo52JhfVPvrMh3G7GyMtJlmuIWMk3Nb3Zb8BGAEFT1hB1ab05HXXN0iabdWnaiylmSCXcsFzgrVvHlUmWC6xVXnboTh55CPR6NRsKGlUIqkfw/T3KDUbuNnnY1fvxQHIIvn7U/fYpSOPibbkgd1ZQq81tdSRX/ii5ljxMlMTunefZwvirUJByAtFiHYNk9krVMYpBgsjwCBmZMx8Q3lU5nUI6iOL/AmNyLuJp16PjbMQ3wy9j7NRQtIA73s8S4MC8Y8Ax0x6X5Wu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On Dec 15, 2026, at 00:07, Lorenzo Stoakes (ARM) <ljs@kernel.org> =
wrote:
>=20
> On Mon, Dec 14, 2026 at 09:53:35AM -0500, Johannes Weiner wrote:
>> On Mon, Dec 14, 2026 at 10:13:17AM +0000, Lorenzo Stoakes (ARM) =
wrote:
>>> Over the past 12 months 189 series touched the zswap entry, drawing =
893
>>> replies.
>>>=20
>>> Chengming Zhou - 2 replies.
>>>=20
>>> Remove them as a reviewer.
>>>=20
>>> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>>=20
>> Chengming is very good. My understanding is that this is to prevent
>> the situation where people send patches that go unanswered. Since =
that
>> is no risk here, I would prefer to keep him on for a bit longer.
>=20
> To be clear, none of this is a judgement on people's suitability, it's =
purely
> about reflecting available bandwidth.
>=20
> And while it is about ensuring MAINTAINERS is up to date, I think it's =
only fair
> to set expectations equally for everybody.
>=20
> Obviously though, as mentioned in the v1 thread, this is all open to =
discussion
> in the community :)
>=20
> Chengming - do you feel you're likely to have more bandwidth for zswap =
moving
> forwards? Do you feel this patch makes sense?

Hi all,

Thanks for the cleanup. I agree with removing my zswap reviewer entry =
from MAINTAINERS.

My work has shifted to other priorities, and I no longer have the time =
to review zswap patches.
I=E2=80=99m so sorry I haven=E2=80=99t kept up with the mailing list for =
so long and didn=E2=80=99t let you know sooner.

Thanks to everyone in the zswap community for your support. I=E2=80=99ve =
really enjoyed working with you.

Best,
Chengming Zhou=

