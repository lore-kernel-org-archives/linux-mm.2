Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC440606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6nabmL7
Received: by kanga.kvack.org (Postfix)
	id 121036B05C4; Tue,  1 Dec 2026 05:02:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F87E6B05C5; Tue,  1 Dec 2026 05:02:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F29DB6B05C6; Tue,  1 Dec 2026 05:02:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C80C66B05C4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:02:35 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 67B56120CD6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:02:35 +0000 (UTC)
X-FDA: 85494974670.22.A758FA8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 9C1244000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:02:33 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V6nabmL7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119353;
	b=8AXG3YgQYpHz4mHmEB9RClJvRH347Ht8DRaS4idQg7o5CxIWG5mnqcRJHYqwqqoMQ3XYTh
	kWodGgDVoe7AVSb8dbl4RF2aqclfTbmmeq040UO8nf0vCWCYk5Z7Ua0oUwPxq1398C7SPc
	knE08ksc7x6g7g0PJ96U6ZYPdl+b944=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119353;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CETyXl2VR3R+sAox/mQnArKOMCeXLX/kUriGkhdMkdI=;
	b=kvsJXgMSLynqgaaSLj9QMzjnsoQRkghFcj6+Gq/XlGeIvCzumdGtpF5VB3CalA3MGll4Xm
	fEaL69o60SxS10c4kGxKk6UjdNRHHiNkUtvtFCLBN21Iq8MrcCBcjvpX+7sRLtzgIeTmws
	+nolWNeanHS2AthqDqi5WIARW3uJCPo=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V6nabmL7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3AA4062238;
	Tue,  1 Dec 2026 10:02:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E7731F00897;
	Tue,  1 Dec 2026 10:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796119352;
	bh=CETyXl2VR3R+sAox/mQnArKOMCeXLX/kUriGkhdMkdI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=V6nabmL7JgeFZCg1QGwwzxWnLCUTqzlDOo0G9I1XGvbg8+mSdfo10/Ec6xDniYuMJ
	 QemSYVigh77e3IswPwvC4mvqYndek8OkRrSW5+iQOlmKdP4QUKcgR9SyOy0dQo2RNs
	 72fblEe2rtrzXsmEGdT729nEDLc/Q1RyGn7jV2RGJQv2lRw4yEjSe7RSg+oQsjCE2C
	 x5pcbX/iu6yTsqVS+HgTefPWbI39nlr96W4ncMBk0yiZKxZSY3f5qIz5lSB4WzDAbe
	 XAFm0G0AWjFMSbvIANbkZLJgHQtzzFfXnugg0G5ezEDhesjo6nNwDcrQXQ1AGL0d1g
	 N7W111TdO4hIQ==
Message-ID: <92092ca6-887a-4274-8db4-3debecca8525@kernel.org>
Date: Tue, 1 Dec 2026 11:02:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/11] nodemask: pass nodemask length to node search
 functions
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
 <20261127230128.111933-3-ynorov@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127230128.111933-3-ynorov@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 9C1244000F
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: tshbf8mubi1kzwyk5ohwwet3sd4bfxpx
X-HE-Tag: 1796119353-807544
X-HE-Meta: U2FsdGVkX188aFPIQUU2Mhkm4ZZaDZ2/HDUcr8pjNIgrscIQL/6DWxyl6Pi79gbAt7xF7uxi62Wrr6LkZFJNObyh6eGez7YYckyaCzsl7A/HfS8obNzOabKMdqJz9JQ/fXE0xnWZderoUZ5BRCpXmUAJRFTUUe/GgRbfxhSV1CeoxOGEpRJJ+c0mfn4Xd6FXDikv3gPvg2/CfjDSXbGTxO/Si6zpo56pbr4TkevnbJJiBd7ysnqKUFnfSCDDOg20MxM9/yifq8yUH11qsqCXYu1XbyVepFRbJSfN0YY5paEMqQiiaMOE9gGqnjGKhzVGIMPspj2pIi/MWmpMA1KYGGTJq5mOGJcynXpagp+tFyswyYJB6FFkkOZouoleVzeultOvelpj0pb23mLA28lM7kXZE4bXU1XUVdnQ/Cn2Uf99JjBqm7pRB0VAU60uQgkkoOUFC5gziWT/pxYwF5F5cgnLjk93AfwRB7SBbarkJh/mD7gMKUQLG3YNc4FlLm/a0pQ9kCtno4lxmb6p6OM20f1GW6pxk88IAWuky1RRzwB0L3QgKSvE4zGA0xeh6KtlkBii/d8EVMU09vd+nRcedFdZeXcUDnsWyuou4REuxkNWs8mNbT8Pq3qzdmPvs5GH+NvW5rGfRt0IlpnRa+dPNGxUMg2jhlVa2E/XZnMYFltzM6jh7zDuFAeR4Z7GN7QsLJ3rAqlBYMOkrU6mhpprcg/F7pi9zLE2FoR8aCZlwd+1idLAc2WOk3voEt29FzLQYuw32xTxZMwmf4rwZv8h2gef91rrVMnTTcvCXkkCVNOvY2tVv3mNcZOOelt+MLQCRE4JVOO/ossNOScQ2Yz32hYpVNNStKzyVWaZ/5IYPqbA0P67mY8aUHzpOQswTQGqb0v+qx3iSi1fq3cBrz7bftboZTLWw3Ul+q6o/WP+axYWtczsJ59+RhCwWK9Rt/SDaWqQE6Zba/kL0zcCYJy
 Mir9hxAf
 bWH0Ij49Zi5vB9YeDbXMagvxud1r+ViOtDOTYhL33mC6aFH/9Hq2Dp9Zo9sX2/eAwkglS9vei1W9uoaISUEj5wXSXDZ+fujnPRleeNybOmJZDiZEa8prYwoSwNCFHrhgxrNWsVE5FKwIfnjYEpTnhXBClm0Qy+ktso9a43mcoKg6DeJVuFBqSU3MvwwjLpb8qCxdYl75muDNGlQ2sJ/C8bk9PogkyTaPh2c2g7CZd4GF8C2N9dRaa1TrvCQhnwAuEQvwPiNSMLwJVLKUUHjuxVZ9GO8q/REoJJA9gXhUyNPfYq/yjGz+JdtkJg50COwp5Qa8nvk2lAIAP4gisGCk+cGQnBUdWDWcX1o/j2LqxrcKUkuk+NwPm2nn+4DcW4uXxWBB9gA5ly9WLX97lyM9pCcarS66Gkt0wr9JL2wg2oC7X6zBYiRKXGEZZsMGi+hCsOqJbpS0ZsOkcrniKjn6/0/GNMsQD/JwDsDyn9KwwSEEUa+Q/stOsXwUrKABnzk1xPjSqUDfxUI46Ob2nG6NSKBuuc8/o8yUArLvw8GiFX/oX+a8kTzu6RXku614+POk2BpPzRZ3yRJkrhp2wntcPgkJc7urHCYnPe+yE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/26 00:01, Yury Norov wrote:
> Contrary to other underscored nodemask functions, search API doesn't
> take the length of nodemask. This series switches the kernel to runtime
> nr_node_ids, and where the MAX_NUMNODES is required, the caller would
> need to pass it explicitly.
> 
> Add the length argument to __first_node(), __next_node() and
> __next_node_in().
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

