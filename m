Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C0FE606A33B
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Es1lMjsx
Received: by kanga.kvack.org (Postfix)
	id 70B566B05B2; Tue,  1 Dec 2026 04:58:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E2E06B05B5; Tue,  1 Dec 2026 04:58:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F9006B05B6; Tue,  1 Dec 2026 04:58:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2A02F6B05B2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:58:37 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8FF83C0E0B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:58:36 +0000 (UTC)
X-FDA: 85494964632.20.534F38C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id C807640004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:58:34 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Es1lMjsx;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119115;
	b=EocYd80t3oRgh819w05/+venzMKKwRjkzS437ASjw4+BYv+fWwAQNe/MGu/LL9l0ULIcpJ
	SKH2VOSHupHCqwApKfctYs3EGltHjT+GCJeEcHG9PfH2b9JsXANLOkCyVkfZm+rYskzWuu
	cObq1sjdSdUDJN7gB23hN+c/cQNMGRs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119115;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ql50RBrJYfUADfL403lvRqWXqaF4aTq4yhP4ovo9lVc=;
	b=3IDoxMTdEv03DFg1mHReqg1bTCjI6d3VCAReni6Q37L+u7MJzLqo1V2XeNmzvIDFrD2Y0b
	56LE97P6Nxr8LQ/ctEmxVcZ0wR01Fz3cUVQLDHHwnNgCYDTFGbwc8OLuH6Hi9ueUX7Nx5D
	RY0AStG14Lr/vAqtGwjWjIkNdDBaVA8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Es1lMjsx;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0B05C4027C;
	Tue,  1 Dec 2026 09:58:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFE441F008A0;
	Tue,  1 Dec 2026 09:58:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796119113;
	bh=ql50RBrJYfUADfL403lvRqWXqaF4aTq4yhP4ovo9lVc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Es1lMjsxjXYnBcZyDXgmoG8+gRQ3Eq8d8MUoX9ZonnkwMEh9JXVC6FE11s54/fY4/
	 9sf/ILGaWPi8N2gHIEeEKw6tKIc9elZgI5SGqgaaR9nSBEJCNrUwabZcROpe+Wz4UF
	 MIh6UPMFVtAI+VvPr5NhUyzMYKXykoI8uK4Bhkwa1Xp7+MgA2Nmc89ycUQ5rcGkRab
	 HqgrRI1RFz7hIdnFspv1+xusT+qQ8GpLFBquOw0H7kGZ4mgCPOat6MaLPA3Rqu0ZLL
	 HWT6SLGWfmonBwyFVYU54QMruvrIcKE7LjClXrKnqPqLAfaXbm16Fp3WaLQErc+NUc
	 oVn1AFxQgGhoQ==
Message-ID: <d6d77008-f87e-49d8-958d-5993005319a9@kernel.org>
Date: Tue, 1 Dec 2026 10:58:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/11] MIPS: IP27: switch nmi_dump to runtime nodemask
 length
To: Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 Rasmus Villemoes <linux@rasmusvillemoes.dk>,
 Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>,
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan
 <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Yury Norov <yury.norov@gmail.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-7-ynorov@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127230128.111933-7-ynorov@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: C807640004
X-Rspam-User:
X-Stat-Signature: d9gqwx9o7zh9xpte3scqhrd8x5bhzf7q
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796119114-7421
X-HE-Meta: U2FsdGVkX19GOy12IvQbln/3J956HeYo9QP2MVfyJK5unSevGphNFBUG5YhGbr5BqaAirfEzhRWQFEQHUDp4q8UdSWB9aYBYVHegTQ2ipX8Yy45B5Rm0fuJZOGBmJj/gL9iGo1wdKcWSM+p80tZOJW+yWFIji0Vj4sMV1oTCMlL1idFpJJz2D1fbib5Mfv1uwXloXil9c8dM4MoMxEOkLFNmY4eDz1sn8kr7TWVJthE0U+b0Fzk9OqFKyQOtgrAnPUxBWswmxqYU3GW1FIAhjW+qLBtuFxjFyWDgYcKaJnRukqjvbNRoMe5v9JYcmMaG/coWR7TzHFpabqV6RT2sCcWskXhtCvMUKeuZvpkT+uX+R5lo4ewQoJKpongSiTaDQUTCIDQ4Hm2bOw3r8/Hk07EV9axD35V4lwvCPtYle/SDFMqYXS6jMRU+Zy54wZKQ443tGE/kWPR0kfpEpV+0jPfGl5Uv//WwyOackSFjec6uLgWER87I9/FimUl9qyddcwetQiljaeECmGpI877w9kZmZmBuu/cnkRlvBMp5o5LzVozDk+5L6y0U0S9WFEE1uOwms/xOYw4mU06ewlQltCSvZZPJL4HyOj7yBeOmiz3b9ng/AtdFmweSEM9nJo6f39lysn3k3GjWh/JfPVnSqLsIXgE2wlPnH3PqDlm76osDU0/7uNNVF0YFW/7LaQEW8H1wLFSlr+2tLJ8uP5KhVqjDcWJFPImfv5yKNWOom4W7IJP2Uc+ibLc7w3vxdJdlHnu8bXA7Dne6rBVT+gLK590n3n7LdxdXQ6xWs9BygPHGLnvGkmDwW0mLvhs46Mi4g1uN9/QSQNkubLw0NoSUEILbXb5MwRocLJ9bf4SgfxMdtFIkeZ15A0/br3PXvAikDdN7pyJp5mB/IsM1NSCl+66loGfylYINmRVT7Xshvuh/6Zb+JChgvZp+ZpXvi4T8WI8DaCFoVP7GJfew7DJ
 zM5Xkzxb
 NMISxY08Z6CoPgqVcFqonmkiPH0iUGyktPkI0u12mGJidl7TOPi+NRXdNPv2kmRW/DbQgdguwV+xe+M57NZT3K4uOV3X81AYn4vNuLlSlW6wJEQnc+oz75Vha4OsPUuH9o/LHeJ0oiGVr8LAsw4W0A+4GON/D4WiIMr1nxHnaW7NE/mbT6hcfZraLilnqI/062ZXPKNrSvYaDfWKOLmSpEylj1uCwvqvxtx4Bb5ireKk3tRCn9ZY9+VIegKFWOd0/36azWzoR7MA+5DjP3zUbjhX+V6OSMphQoTdRDWLLsiknRuac3oCHliAjJKorFgE03u9ijBG0yoBQfgeVZDr3ecRRY3CUCI0p/szyPzXmkqh6D/L7xSah7tIOIi62MxLxH5F1HLRyfTrSHd8xKaWsUiFVl1Tm3B419mgcCRzdMOHEW3FTGe+KrFxbQEO+oBkj20IKZkK8AvEuR4irCJtpHQNwS64E3t36ufyBLL14f81QpKHQPPBuI7ZdQfsAo7uh+K8TtcZcOByvdU4U3zBCTKlxP34h9yTmVL7eNtGSrozP1eKn5I+ySJ0QXFD33E5ZhSxQFi7H61F3ImISdVcDe1uK5ptQ41YSV4E9rQkYfgsH05X+x2H3Ufa1ilO3n4ubvTOO/IaWFZbxyDYzAm93ZwkSyvr9UDj7MrUk7yEU4RtTvwBGyrdKUnXcLndTM4SND3xaX0+t5Fmm3T0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/26 00:01, Yury Norov wrote:
> In preparation for switching nodemask API to runtime nr_node_ids,
> update the boundary checking condition.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

