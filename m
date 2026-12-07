Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C232606A324
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9u1kUR8
Received: by kanga.kvack.org (Postfix)
	id A071E6B05B8; Mon,  7 Dec 2026 12:27:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B7966B05B9; Mon,  7 Dec 2026 12:27:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A5BD6B05BA; Mon,  7 Dec 2026 12:27:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 298956B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:27:08 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B19B0140978
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:27:07 +0000 (UTC)
X-FDA: 85517867694.20.48DA22E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1F8AF2000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:27:05 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m9u1kUR8;
	spf=pass (imf03.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796664426;
	b=VCzeMzJUmfE25YTNIwBv/pmyZz31FQthGVFQIhBhydZQ0DvEJuVHRzChazKeuAi1jG0gqD
	XQezKYsyxlAQMx9lvxMOCGhHdiXE5RLT/jgq4X2i7G11LLVBb9o6pYCnsFK0UA7CVaCWm+
	qa/j9oLwdHBZRBla5DgIBBJ2vH0+rKg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796664426;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+T57HEfalLrZ9ngUdBvn2zGazgK6C5Be+KYf9fGjfEk=;
	b=XuPP+c5pJoQmtcaytxHM7iywAkN2+y6auUeLV4ZVUW++crgnH/JmVbmQ9JtYkqldj9Iwux
	b/WQNnbtL3XareaCF5Qxvmd8AhdL9GKvW9SJULP7ZTKXXsrGJpdKKct16cUAgaJP7wBtpq
	E2W70gf2it7dT8IZQJ7W9hrD+6Lz5tE=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m9u1kUR8;
	spf=pass (imf03.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9FD7745408;
	Mon,  7 Dec 2026 17:27:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CB721F00A07;
	Mon,  7 Dec 2026 17:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664424;
	bh=+T57HEfalLrZ9ngUdBvn2zGazgK6C5Be+KYf9fGjfEk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m9u1kUR8/KvcoAR1HLLBs4+oFaWzyEHQ89lu1w5d0oqJcp6i/p6RXrjZbMLFqWPHA
	 Kut8ecU4RivQ7ni7zcuSSDi6irRWfxe94jKiTaILfUdIXwR1lkW4XgFKPlzSe0P3vJ
	 pFs9pghcvcjdBWC1fVWHZKpH1ueNLhwYViVUI9hEqEp5ZrIOdOgva3uMzoijHI4QXP
	 l69br1ssoedxuidMQODM3IzdoARov37Fw5MbzEwXz0z3uMTzPiQ2xltaszr5XOAg5L
	 GRO2+9A1i+dsMp4jxqKpF4HgatfkIAnZKLJbUJ5AlG5SArsUgeaQBHK3po2HIIbnFD
	 MHxQ2N6f5jhNw==
Date: Mon, 7 Dec 2026 17:26:55 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Yury Norov <ynorov@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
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
Message-ID: <axbrjpKhfsZ--lQL@gremlin>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury>
 <aw8XThqaTZg_yJWR@yury>
 <179640678376.2841792.12783333256826172134.b4-reply@b4>
 <axbL5UqJuopSuMZ1@yury>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axbL5UqJuopSuMZ1@yury>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1F8AF2000E
X-Stat-Signature: r1bu1dgifuqxbyh5cdbfgp9n3fkcbuxw
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796664425-919507
X-HE-Meta: U2FsdGVkX1/0Fa5iU2/j3FGtCUuuJjwR8b5O1HybBzUNDZk2UwZ4DGIeOfZC/CpbQhgsWjkn1+dx/s5OWBG+BlM0Y8wRDfda4iSgjN6kNKsWOegncWJU8uWRi2cMQtmJBCMds0CB2NHbNxRyqzO/3DCcZGmRaiO0fopFX9Sz5+6s3ZB+Mey6JAhAXU0d0meYOEZgSxxLLHilBLTpd6AMC/WpQbseWK91pqn1WvfNkzuBNnC4OUL5EPLvNE5fbijvxb6n7evVrMH+EgBN8YDj541euNEjfNrW0ZvgRMBvhCqJVsswxZGZoltIU0RwzgIlrHR3uboWAKV/nDsxVQxuSYYTBQqbQ/KZ4X3uT4X0r6Sioda/M2Z7sTMyk5NnT9ra+INe30VvANZSpLSecnn9zXekc9nsgbkT7VwGN46n54GwA73mImCb+YegLgzbst+bw9DcAHy1PnIhYAwoBUI3JSjI+rYQnjuqng4k/9iuOnzWiPzWHtXdS44jauBvIvfN7lKT5lrGterhUcML4hOCYTDK4ZKw+1cFv78Xl/enkUAb3AafbFtFk3Lo2HUiMtgH6/BAn6i55NcDU7+e18wAW3/9vgL9tQtzzU4rpzmiB8nL92ttZkt87ZkaSTB1g5q/P7ej8WbJEzH4EyWG0FShNVp3QxjIDcop2MEjxMjCK/ai0260WQ8NkztyDT0T9YFzHcWvwJw2Sul+hvZtUBRLTUxA7ot3Umdmv1vkvnwQHVBnhMHlvsE6lWLCm6YSNQfjqzSxdl1YWUB2rqsJluvhw8vasHFZRYdpPOt8a4oJY6FeOCEzB13UvSnf8kXyFc/5J485o4iuJHaPgaCXAM7SuSud0ynpsEj62mQEx81vYsUFfe3ArlN5FHzx+zXxHk8ffIHRiMsPYa0yL4Nn2yGGEi7FfrSmAeB2b3cHc8YgntOBHSncP45MxTjjrr2VEUU9yJvQJ9VLdIDYchnYyhj
 KJ+B3tNx
 3hTMlnRQs6AWEKtUpySceeMVssLvF9n2WSVSiYn1SJlGSZaCWxAOHVth8OHqKTWvcPzmvjq2E+Tya6eAHFZMh+JnDBwtL361bFVGbamSeAVXIrz0bxnTEI7MhEjniZTAS0SSTWsFUb3ziMZeL3h6T22yiuCp+j4aLSICabbfSOxwl73O2+B3imgBldKHS/M4udY+l/aX/BFwmnkw4Fq1/AxVK+PkbB/iH50FChVlWRzNQhA2I85O9tsbMszH24ZV2qdSZB4kp2v9lJRPf9OzHv3pVc5DKwRjL7daPQo1tEkZhz18lz6ZagzwMtF3cr4kCDhs57N1A8ToNOZsRxGmjvlvJKTpLyF46JWvuIgTSPDsoPEkcmE8DGBQtaWmjMtORz57mKrD2pMLf4CWiltPgXOUXmLjd2dPRc18sCoN99mMluwArlxD3E79fA30hhfw/NxkCyQP6T/eLvlvnhRP9FWAOa07faRhdysojQZ9wM/+HbUO0VWtd7NxBJeE0YDzUnlQiMf7bz2WfJb5IaVylEG3j1mkKE1JbP/Mn1yK4lVDNGAyylRTRtIYN05ycj5Xt+6CinXYz2xeQAe4QcTR7E4WIxVy+WETjivHB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 11:12:10AM -0500, Yury Norov wrote:
> Lorenzo asked if this change has visible userspace effect, so I
> demonstrated that with the most obvious syscall. I'm sorry it's
> not a hot path in your workload.

Just to clarify (my mail client highlights callouts like this...), I was
asking Yury to actually mention the user-visible ABI changes here and
explain why he's doing this change + how they were tested :)

Gregory, if you feel any of this is unreasonable do let me know! I will
send you a nice HTML document with an apology in it ;)

--
Cheers, Lorenzo

