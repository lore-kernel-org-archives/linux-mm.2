Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4597C606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 11:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nAqOR7AW
Received: by kanga.kvack.org (Postfix)
	id 54CCC6B05B0; Mon, 30 Nov 2026 06:51:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4FDA66B05B1; Mon, 30 Nov 2026 06:51:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3ECFB6B05B2; Mon, 30 Nov 2026 06:51:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C298E6B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:51:18 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 570111A096B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:51:18 +0000 (UTC)
X-FDA: 85491619836.03.CDD85D0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id B3FFA20004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:51:16 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nAqOR7AW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796039476;
	b=aNMWlCTKdm8M1Pa0Hm83P5TaGkTCIaFHmC57ou6Xzwbxm73uPvWxuWMZBZpI9o8zAmjCUE
	V+TE9xe0qmPqO3BTgxsHOW5OKUpB3pBwkupHLZ46PrjsiryNqElUhfhRpnKLGnYeSMuQE7
	VCiRkc3xwb43QMXg1s5NK1usG5Ol/1o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796039476;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9DyK6h6CJiWyKcEVoUZFipZfzZTHRYThVPvyONO977s=;
	b=WQWyHY/FJbUJ4t5Ip7qIsGPXLcsSODkug6P20fkQcNdcGync4glvAAypX3X0cN8VqHPTaP
	/hGtzLTbx5gqsiyUyzNUYPmhK4dEaquzRp15n3DbOEpXxWNXXJRPjO51bwDNcPiQh2ooAQ
	aKyKAWr5nc+fAX6zI6K1BZ5rW5M+HSg=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nAqOR7AW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0BEBA611C2;
	Mon, 30 Nov 2026 11:51:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D42D1F00926;
	Mon, 30 Nov 2026 11:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796039475;
	bh=9DyK6h6CJiWyKcEVoUZFipZfzZTHRYThVPvyONO977s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nAqOR7AWOUFUrfCH9og+Zo00svz8Hz3jtzCi6ti8eZuCCGpkU608zW2htlDV/tlSC
	 EPNJ316hqYQmdPFVq9Vv7H+Y2drkPeXZmb9K+dcwBlK0LvI2DnnHkAwD/qysTQK+tX
	 0EIGfxTfGT2meEMNHQ62lTlnvXmJ8LABmMV3lmIL0UjpQHmdKE2pNek2N+y9m/ZNKm
	 DkJOGVRLpzQqgnq6JkcCz3vL8lqSvI30l8se3dRQGnASS44xCuWtwwnbxTkEJi5+UY
	 GDwI4xakjssSQ9BDR9nTEMDSy7lr9haQ/L3rImAeUKOrl/Muy0zb0Re/irH2S1zDTJ
	 dCoRQM8nfjNSw==
Date: Mon, 30 Nov 2026 11:51:02 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
	Kairui Song <kasong@tencent.com>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Linus Torvalds <torvalds@linux-foundation.org>, 
	Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <aw1i4o4RrVpUg3L4@gremlin>
References: <20261127230128.111933-1-ynorov@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127230128.111933-1-ynorov@nvidia.com>
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: B3FFA20004
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 6ppi8k7aobb56yehf5bpw3kn9xrmmbyw
X-HE-Tag: 1796039476-783878
X-HE-Meta: U2FsdGVkX19VaAFQsODBsn+mN0yQvcR85MYlE2y5mneT77Tu5n9GugDYgTgk86Gmm5QYxpU/JucGkhGs/qYzu0xP+HNkSYGzKWgjm5J1whwJF02f7g8lZ2c1KSBVX5wPzmCTcEmxaFd4MKVHb8kdf3KpU+gactMXHef3CCxdgctpSaeUpkMLN3T5jcX/4hvEFtJR2PUsH9YRSiZbB5O5JS9EyE42ukxc+HcHY0ZrntvqKb7mg/n6Q/R8EJ1ludWVu423yvwiFafR9jx3GcKwG8Xu8mZFozmO/H+wgMmiUwnLHDA12JGRwZfCHSDyQD+C3jVr6+G596N7/KzNPOX5i14EIgm300pAbZxoc1h2j0Z5vEyCBJQw74CgmpFbSTReKWFStD995wlkHj0JQF877tlXN6XMaVMRjPnGXqxDhZPW+T2lTA5UIlE0YooYjiPPBdKl0vrv/FfjhqSuf6HXyamQiPg49wY75hflWnJD4Ybf79P+n6q4hYaj55zzcLmbyppfjYF1kNhPQC9bRHM6tg6BaqQv8svyh3vbO36pHRwhks0tdEALFH6dJOc2BvA2ICSkplkMUUMxqvlTdqVT6Bm7ggOPuJPK/Jq9Ov1GSDsdS3t5Rg5zSBgw0GFRrwkG7R/4rfo6a4KyceNUta2AdfmlloYVg8nFYGTO32mQ8mhksEOl3DcqB3FYmHLpn4210K3XbxSSLPtv74UiZle7Z6qsRML5QbDnzpkOaL8JA7StyMkeiMxTQsKAckV1FXWVItOZV8N71K7F7nzSWntZFhnRbpVJLhTgbCMqfbQ3wffa+ADTW1s9rrhQS9LPaMhca/4eQGFlEkB3Lnab7jUEbLtrIEP/HPo/bt6Eck1cyHgeoheL1xSGJLjzZhrS95GU25OcB8y1C8facg7SBo63NyDMHMkiMwnROu0zFSd0La8mGQKhTCUgbfIc1mJP4+gCw5c3jjl1+7JBYu+sRAQ
 eHTYT25n
 2zD+VrZo6ZUlNl3/Jk+pEbAMIjefAuIVdZyODXkIrIhKmAj0lnzWznMNYMzyIVH14jF6TLiohoEs6uoAr3OxnBUiCEA7NdooC1EYfquAfoo+G3iwJ38gIGSs7ZNWceYOopr8RIEDVF9Pvtf7K/sUmSVSf2XonM/u2olCl6apXYi2nsAHsF3nvSSE0I63d54tgG4K1cyW0D75qZXBeqKhgg3oRMHAYu2bbZ+BAXdUNqH9FzuOiJIH0pqWHuPT4Hf62FpVWule+iqMEREIYdD4cChoESVmIDSUyc3X4PU3bKN4mvdzYNnur3pvmpTfuognTb5QXZR05Vn3yYCxL5zxGs3Yls+drNZ7eMzQN3vw6pWM1aKquTPDhW6Dlu7gcMZjT3QQE4c3bpCVfCinl1a1FAoccfqUfiR2oPc5hRfl1I5Eixri4JL7N0kvCgXOBKb1AGrrvgYhgtDbWAEycHS0iPTS1b+Zn285VXeVZ2qnlH2SZxBWaoZ1ZGHFJ+pV0gWFy6ZCw7FVNE0usay0Rc34f6Ye2gl/BUsf/lWLM0Kd2rH1b2RfBzXaB7ahznKedD4cGYapBR8ntG2KEZq46hahyIAhDdZge4f6InbhAyag7Wu3DGqKScr3SU9ScNA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 06:01:17PM -0500, Yury Norov wrote:
> Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> nr_node_ids describes the runtime node ID usage.
>
> Modern distros, like my Ubuntu, default MAX_NUMNODES to 1024, while the
> actual number of nodes is typically smaller. All nodemask functions
> currently refer to the MAX_NUMNODES, which adds a substantial overhead
> on every traversing operation.
>
> This series switches the kernel to runtime length of nodemasks, which
> also saves up to 8K of .text for minimal config, and accelerates basic
> nodemask operations ~4x if MAX_NUMNODES == 1024 and nr_node_ids == 2.
>
> Yury Norov (11):
>   nodemask: add 'small' and 'large' compile-time sizes
>   nodemask: pass nodemask length to node search functions
>   mm/mempolicy: reject migrate_pages source IDs beyond nr_node_ids
>   mm/mempolicy: preserve full-width userspace nodemasks
>   mm: switch to runtime nodemask length
>   MIPS: IP27: switch nmi_dump to runtime nodemask length
>   ACPI: NUMA: switch acpi_map_pxm_to_node to runtime nodemask length
>   mtip32xx: switch next_online_node() to runtime nodemask length
>   nodemask: add nodes_copy_and_extend()
>   sched/numa: bound cpuset trace masks by nr_node_ids
>   nodemask: add cpumask-style operation size bounds
>
>  arch/mips/sgi-ip27/ip27-nmi.c     |   2 +-
>  drivers/acpi/numa/srat.c          |   2 +-
>  drivers/block/mtip32xx/mtip32xx.c |   2 +-
>  include/linux/nodemask.h          | 122 +++++++++++++++++++-----------
>  include/trace/events/sched.h      |   7 +-
>  mm/hugetlb_internal.h             |   2 +-
>  mm/mempolicy.c                    |  55 +++++++++-----
>  mm/mmzone.c                       |   2 +-
>  mm/vmscan.c                       |   2 +-
>  9 files changed, 123 insertions(+), 73 deletions(-)

Thanks, given the current AI-generated fix onslaught I'm not quite sure if we're
looking to take anything non-fixy further this cycle ([0]).

David, what do you reckon?

--
Cheers, Lorenzo

[0]: https://lore.kernel.org/linux-mm/a2f584f6-e382-4876-aa6d-d5a34de6ee59@kernel.org/

