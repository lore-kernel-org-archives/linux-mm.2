Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 658A8606A334
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/CUPp0O
Received: by kanga.kvack.org (Postfix)
	id 7F5AE6B00EF; Tue,  1 Dec 2026 04:58:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CC426B05B1; Tue,  1 Dec 2026 04:58:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E2746B05B2; Tue,  1 Dec 2026 04:58:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3DAB36B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:58:16 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D13B140DE0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:58:15 +0000 (UTC)
X-FDA: 85494963750.29.80E8CC6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 06D32A000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:58:13 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="c/CUPp0O";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119094;
	b=yB568i5G7C9X1EnHFSpBTsLprigi2ijH5FBz964nc5kKpzh7ZjlQEQLYWBxk4wlnDljIgf
	oDkUbOrfXfhVr0QXREnSljMNr28zdJ3Sj9hiWmw3RqV8W2K55xTp3RKyabSlIp5FWlxcGh
	NRjIkAfVOlD8fe2EFDdP3/2lLRXDm4k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119094;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GneqzAsXfxj+Wlch5uF5QWfAFIumbgBv7pHrEbcDBHc=;
	b=WCwEnO6svdAY1AaVUKPSSda+50LLdsHdHvuoCLfmmIEGCMXxpAHYU1y+sXynEPLoX1kUJT
	PM86iNSQoMuSWqb26ecdqWGy+BYj0Y2XyuEcPnZWp5ZBe7FHRrSV2yDYgMcXoZJxzlfSu8
	GDMVNhG25XYm3Sf+eqtRmLo7Nhvkecg=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="c/CUPp0O";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 27EA940E46;
	Tue,  1 Dec 2026 09:58:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 961DC1F0089B;
	Tue,  1 Dec 2026 09:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796119093;
	bh=GneqzAsXfxj+Wlch5uF5QWfAFIumbgBv7pHrEbcDBHc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=c/CUPp0OQR4ybga19fykdk6Og0zp191Jm9ztVXHKUQHEE+ICOJGi/gScCC2+/q/3s
	 l3/jvH6OqCM/cscgNXOND4t64gwRA0c6eoFEE3qxvJuffvfGUb35rc2ZWAEPDJzSh1
	 BSxkBnsbRpD6x2qG3T0Fiy12QlBnqhcV65qXO4wQ8ddtwiCMe/SkplgbdfhtmIRDqT
	 dKiLu3uqcIzt7k9GclBsisxEKTLVjHolHtwjkCtD4iFZs6mIx4CCdiUy5psJIWqOum
	 lc9VeefGJajitd6z0URhAS7rmUx7I23wjTKImdyPGnCQrgElXi+mgCjov93BM6jxQm
	 btt7WDR+t7CQw==
Message-ID: <32f27504-ca63-40e9-904c-1e4bec292184@kernel.org>
Date: Tue, 1 Dec 2026 10:57:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/11] mm: switch to runtime nodemask length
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
 <20261127230128.111933-6-ynorov@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127230128.111933-6-ynorov@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: mzuskoigqd1fdo3jb4z1ak8oh5g81kb7
X-Rspam-User:
X-Rspamd-Queue-Id: 06D32A000A
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796119093-534815
X-HE-Meta: U2FsdGVkX19BOUoOXUVcU7KnX5MqRYf5/XXX9auHs3yMXlRixHpNejNXwbuuWQnN4SsIgwOF0uCVVO/KyDGCDZ1xHA1r+UPut7kUrUbdajIkzL61apzvsillBsCfQCLhcMxIoaUpNJ6Izqm7Q8Y/MVMjsa4v0RlUDv44Rnw8koKYbXi4eJFByhUlG3wAz9FNUAWrpFQJAfLTCOGKH7tVE6lQQoyPASvBYo8ZFzxrBEClNx+xguV+x3Gvrwybq1UGbMgCHCOTDHHAb/3icP+NjEpYXYl3yeikOQGmeTYyTL/bN6R98TMTw3Om1WeE6Yl/e5n2C6OvnZXWcLCCDC7qRKNqk+jutyxWLqSeeUr7KnmB800dFnWCsxadCj1u081lr6dQdBEIJ0IWI9GkOaGXpaGuLhYms9uRs26LziKQ3i4S+7YIE2ag/us6Ph6fOBlNIcOjJoXXMGczO9bEl/jeh2ObBsMNJiRACGImaLjfQhaiwt1sbe+ShF1qS05fgtLn27rzXFFE/jDR052UVJt1Km3o6yuKOw/IR9gOLnD1WzOIVuoPR/X2R1EZ2jtSvWH8I/PqQX7PHyhPdW6hHcO8r2ZfyOwKlQ33GSYRbO3om4YHnq+i2EyCr9JqRaYNxW/DwS4JMHbMjtgxRCd0dPyAFhdlItmcqF62y72KiDA7/A2pOnaC8/IbRy2WJr/Z1UBY2iUkA9QVbp862PUocvJYyVoI6u9YqqYpnpn3lSSmEZTypKnvDsvsEJ6gJvPqPgkrKzgjWTDyfMffhFZA0rWF0PAgYmyqCSNLiWAuXa4/3Cvwqcxf/kMUyAJyHaiviJe6jxLILTvHzxVD3e3UrT3PQ98vZ9eO9jxOPuFIZqgLlrOjlvlHCBXUzxbEO0QL9BpLwrjOA8K5shMXlSIKAoZ5RHiMYaarfAw1bDE93nYNCl7J3x1s5MGaOkcqx2uAQrObH9lg42oMX0em/pkKG5N
 +6lbDO2t
 aPQtoZM9MovmM1Vl4HTz8D7NUYOPJ0Vr3RBR8EGvzekYDoUAeQgAlCl+ugoivkYwc5Xm81kBzb6Df6aR1F4Y1966Hk5IISCMSgPUK8OEh9MrG1rmEumBcadJ73MVMU8GTBdlyU/TtTegmpT8s+OH1BO37jHJ0UhhZ7ay2bV+WA8jRY2AnAdoFHatvi5rtmcy7AzIg9hfB4+go7tEz0FQsKZ5a0BGgzpzJDepy32jqtGRq5odxKi5A5rm82Nri2wuLzEBene5B1J8F3FwFtgEzBf3LtCcRtCclfsf8R/xN4IAgFLoe8LLrYoYfa9Z/xXQ8H58J2O46c+qR3j67z19hQaXeM0j50wf+S36px8h9vDe12/a3MaXhiQCrDZvQe0Td2wTqJTy1nqTJKEe/yzNJpt/tRzMeWFcjVeg63VFqJRXwSt+Sw0ObVfcp0JpE0tmIQesCLOdBAamQrvRsrZ0wv8lr7LcNbBvaAddQRyvn6vFTNgfvJ8+0whl5dXrkhaXrU5hEBjh+yWXL0rmfoQ/Wg9NCFPJysk39x81weBu9teoxYVlvXR5FHDwGv3Jv12xdvstrAJjs5y7ZReTm+LlFW+7JbGQhyd5PCIYgIGg0iETwt3KuWO7tlctIhcOi+zcCzVHnLlxxf7H0pDd+lGv8Tl4wow==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/26 00:01, Yury Norov wrote:
> In preparation for switching nodemask API to runtime nr_node_ids,
> update the boundary checking conditions.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

