Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48798606A682
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 07:21:47 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 265C06B00EF; Mon, 28 Dec 2026 02:21:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 217266B05B0; Mon, 28 Dec 2026 02:21:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1060B6B05B2; Mon, 28 Dec 2026 02:21:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D051D6B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 02:21:45 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B8392A04F2
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 07:21:43 +0000 (UTC)
X-FDA: 85592546886.22.CDD80B1
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by imf26.hostedemail.com (Postfix) with ESMTP id 59FC5140002
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 07:21:37 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=none;
	spf=pass (imf26.hostedemail.com: domain of wujianyong@hygon.cn designates 101.204.27.37 as permitted sender) smtp.mailfrom=wujianyong@hygon.cn;
	dmarc=pass (policy=none) header.from=hygon.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798442501;
	b=M4D7nTKwUJUrXBvzAysBbeJZumFdUBiO/d/K6205NPKosJxoGHi6LRRbBimMAuEQ0CURPe
	MsdjznDEA/Z5srV5Sf83856OBrk6Kyn6xk+Sx3fptXOHRPVjZaEL20NWpp6YAScLD30bO1
	d1IJT7AwTP2kO6QKsvoIIySI9phTsOA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798442501;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SM3La9JpYXoBlyh0rIrlHAwzBrLSlMWCEQeiApbAIEI=;
	b=tEt9IauX7PtYejUR6maEv9ICiEP5/uJbX63INz+hAPlQj93cS8TKbglyEnkUlRPelAkJLh
	pLZeEPxjrEJsggRFHDx80B2HlfoHpV3hjTM8WOkQd9DxzxoWKvHMVkqkDYKsjOFtm2TU46
	NvL7a4D8hvOjL81NhuPRq+KMvYa6lQI=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=none;
	spf=pass (imf26.hostedemail.com: domain of wujianyong@hygon.cn designates 101.204.27.37 as permitted sender) smtp.mailfrom=wujianyong@hygon.cn;
	dmarc=pass (policy=none) header.from=hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jySST1jyzzg1cl;
	Mon, 28 Dec 2026 15:21:29 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jySSQ5N9Bzg1cl;
	Mon, 28 Dec 2026 15:21:26 +0800 (CST)
Received: from cncheex05.Hygon.cn (unknown [172.23.18.115])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id 17BB77755;
	Mon, 28 Dec 2026 15:21:24 +0800 (CST)
Received: from cncheex04.Hygon.cn (172.23.18.114) by cncheex05.Hygon.cn
 (172.23.18.115) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1544.36; Mon, 28 Dec
 2026 15:21:27 +0800
Received: from cncheex04.Hygon.cn ([fe80::1b6f:6c58:58a4:430d]) by
 cncheex04.Hygon.cn ([fe80::1b6f:6c58:58a4:430d%10]) with mapi id
 15.02.1544.036; Mon, 28 Dec 2026 15:21:27 +0800
From: Jianyong Wu <wujianyong@hygon.cn>
To: Chen Yu <yu.c.chen@intel.com>
CC: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Tim Chen <tim.c.chen@linux.intel.com>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>, Phil Auld <pauld@redhat.com>,
	"Andrew Morton" <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>, "maddy@linux.ibm.com" <maddy@linux.ibm.com>, Michael
 Ellerman <mpe@ellerman.id.au>, "ljs@kernel.org" <ljs@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "jianyong.wu@outlook.com"
	<jianyong.wu@outlook.com>, Yuan Zhong <zhongyuan@hygon.cn>, Huangsj
	<huangsj@hygon.cn>, Fengyu Wang <wangfengyu@hygon.cn>, Zhiwei Ying
	<yingzhiwei@hygon.cn>
Subject: RE: [RFC PATCH v3 00/17] sched: Scale cache-aware aggregation at LLC
 granularity
Thread-Topic: [RFC PATCH v3 00/17] sched: Scale cache-aware aggregation at LLC
 granularity
Thread-Index: AQHdZ0yyCjqzwFh+iEKAQhuogD8IPbdvAz+AgANOdpA=
Date: Mon, 28 Dec 2026 07:21:27 +0000
Message-ID: <6d101177a8cd44e6942a8240387a6db5@hygon.cn>
References: <20261029022036.4002331-1-wujianyong@hygon.cn>
 <ay+kcQBVsl3OgO/R@chenyu-dev>
In-Reply-To: <ay+kcQBVsl3OgO/R@chenyu-dev>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 59FC5140002
X-Rspam-User:
X-Stat-Signature: s57xn384jng3i8swg5fb934qdaoc4jq3
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798442497-500711
X-HE-Meta: U2FsdGVkX1+wlZmtQMC6O8gB0VqWHzmg0Y5zw63QxzCEB0S3Wue2qwzrr68uiSTEZkdy/lkHlCzoUnwiaE8MMRWX052BSZRcZxlZ+QZvB316MhEqolWq29TbArNSsfd2p8/PRpjXgXQf1GnQjyKyI80U8V4eNqxnxASzfjSmaByLn1yGze76cu5Pm8QVu9SZgJxYCDdyk7XRY3eaaxsj1S48lYziGl4KlVpsZBubxqDNSyP3FQIxH/XYWu89+E179lS/0aKtzyVKnPN9t2r9n19rsxL/pPcITYWMXwg/JLZLfx6X6CPqgBzZgfEhuMC88LveVR5eo/PyH07DcQtCOkRjhu6PKFVGCyJrIsCKdPPnAfo/QJggMUjdYoA1J+aHQcvpkv4EImRZCISZsLc+pa0yCFusG4YSwM11iqaPhIru3zxFj97r01eOYUQpGYvttlxUcfBD2JWgOfs0VMOIuYOsAx0EkWmDwgk+b3n0in89ZQoCqEYzmhRck51bJKKyKrsBgsVQSh8kvvQtyi/5D1/BtldjdASHUM8Pbk7CQ2qtfvN/4ll5VFj1m7LdZ8GPDJU7uWqSCnex6hJ8SWJBjyL0UmGGgluMullL6Z7d9mfIvlLFLTNoX1B1OdYMqIBCm9Ph4VV5FK3A3LblvRYRe3cuACVuM2wqT21jVzQnaXh133ByUxQsLIvfKW0NKDyA2Fl6pyktpu+nUL8ARq7ij/URR+WF1zIEY51CErSda7a/eeBS1DmqZKPVQ5zGAiBY7T1DQFpQQuyzX5A7vUnCvq7TbYfyD657BdUAm0qO8f4gqYN6gFYjIRu/F8gkUrIaA12pd4Ov4yebECEggfBIknhuJAtf7u+faqQb0apQueDI4Ysd8e7/UJfMcbIxdSkNsnfS6PCe6eHlUgdtS3Lr613A3f5EwWch9NJYuo26jLh80R3Wqwc7gqsUyIKrlDTSjU6vM8R6RDP3GdYLQJO
 8PbzQnr1
 Fph8lQ8UhY4n3touru7Z0VvvBBkbp579SACl+iVaelg1x/imZM9+XCRInc8mUuHJS8rhI0nUU3EPVJdj8vZj3xJPWJCF5EwAlsy0uwE+VFwd6fTCNta63a1SBbAzPs53JPRs2ZCJcr54HLX1q3xoTFjiKYKMWE2FjCOetZGLiU44/FRu5EuqK6WWyQvxAFa0VTncj2OcGlTCVvJJqd/SAsWkGhoyxF0BXIeARnaoFs2l60W6wkcHTCOGeDz6nAvT/fwaroFw40AbpDU4o/OKZUco5sLUEZpcr2HlTEBpipdjR734q3XW1wj9y4zZqS8ZgXl7Zh/K7g/dE+k1pp6aqe6p4/UdzjOMDs8RyDvL6qf++PFfxQPSTI3Exe+kB4Kl2v345hPeZZlSxC4ni9gua9NFj8AUB3n3YIEsgDjQUBqzTBsCX147pm0aQqldDE4E3JSGq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chenyu,

> I agree with this direction for generating offset sequence and leverage t=
he
> inverse array to figure out if we are moving closer to preferred LLC or n=
ot.
>=20
> One thought below:
> Would it make sense to split this series and start with the in-node
> part only? That is, keep the LLC affinity order within the preferred
> node, and leave out the NUMA distance based node ordering for now
> (patches 2 and 3, and the NUMA parts of patches 8 and 9).
>=20

Makes sense to me. I agree that starting with the in-node part would make
the series easier to review and evaluate.

> The policy within the preferred node(this is the NUMA balancing's
> preferred node)
> would be generally the same as your current strategy:
>=20

One question here. Why do we want to restrict aggregation to the task's
preferred NUMA node?

AFAICS, the current implementation selects a preferred LLC for the entire
sched_cache_group independently of each task's preferred NUMA node.
Therefore, the group's preferred LLC may reside outside a task's preferred
NUMA node.

If we restrict aggregation to each task's preferred NUMA node, we would
need a way to select a preferred LLC within that node as the starting point
of the LLC affinity sequence.

More importantly, cache-aware scheduling selects a single preferred LLC
for the entire sched_cache_group, whereas NUMA balancing maintains a
preferred node for each task. Tasks within the same group may have
different preferred NUMA nodes. Even if we could select a preferred LLC
for each of these nodes, we might end up aggregating threads of the same
group separately across multiple nodes, which would undermine the original
goal of thread aggregation.

How about restricting aggregation to the node containing the group's
preferred LLC instead, while keeping the existing NUMA balancing
constraints unchanged? This way, we could reuse the current preferred
LLC selection mechanism and address further interactions with NUMA
balancing in a follow-up series.

> - Moving closer to the preferred LLC: allow it if the destination LLC
>   has room, or if the source LLC is noticeably busier and the move does
>   not reverse the imbalance.
>=20
> - Moving further away from the preferred LLC: forbid it if the source
>   LLC would drop below the aggregation threshold. Otherwise the source
>   is full enough, so leave the decision to the generic load balancer.
>=20
> Cross-node migration would keep its current behavior.
>=20
> This would make the core idea easier to review and to evaluate on its
> own. Once we get endorsement from the community, the NUMA distance
> ordering
> can be added on top as a follow-up series.
>=20
> BTW, I think the per-node offset[] and inverse[] arrays need a better
> description in plain language, in addition to the formula. Otherwise it
> takes the reader some time and has to use AI :( to understand why the
> code
> looks like this. A simple example of why they are introduced would help,
> something like:
>=20
> offset[] lists, in priority order, how many steps to move forward from
> the preferred LLC. inverse[] is the reverse lookup: given the number
> of steps from the preferred LLC to another LLC, it returns the
> priority of that LLC (0 is the highest, the preferred LLC itself).
>=20
> Example, 8 LLCs in the node:
>=20
> offset[]  =3D 0 1 3 6 2 7 5 4
> inverse[] =3D 0 1 4 2 7 6 3 5
>=20
> With LLC2 preferred, LLC0 is (0 - 2 + 8) % 8 =3D 6 steps away, and
> inverse[6] =3D 3, so LLC0 has priority 3 for LLC2. In the other
> direction, offset[3] =3D 6, so priority 3 is LLC (2 + 6) % 8 =3D 0.
>
> Both arrays store steps relative to the preferred LLC rather than LLC
> IDs, so one copy is shared by all the LLCs in a node.
>=20

Thanks for the example. This makes it much easier to understand.
I'll incorporate it into the next version.

Thanks
Jianyong


