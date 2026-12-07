Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0FBE606A326
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZIbvQgS
Received: by kanga.kvack.org (Postfix)
	id EF59F6B05B7; Mon,  7 Dec 2026 04:43:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ECCC26B05B8; Mon,  7 Dec 2026 04:43:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE2856B05B9; Mon,  7 Dec 2026 04:43:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 761646B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:43:50 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0132D120947
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:43:49 +0000 (UTC)
X-FDA: 85516700220.30.46A7AC9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 2FEEA18000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:43:48 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KZIbvQgS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796636628;
	b=SpPEuBjS6NnLzV901AR0FkS86NPaVmSac4ZiKlIKrB1EVY3HNCQhQvgaI35lucnruq7HUB
	1s0rJZtYW4cKRSRYXwiKZru/cS6FJ/eQqz/6odLVA8U88VkWNrCY6BkIYm0DIBDh/Ik19s
	4vKzowuxLGjxgk6eNSf8KGA52qgqxbo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796636628;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sl8tb8c9B73UErlf/S/w5HGziNSF4JzbANXLG3AlFw0=;
	b=dLsqyFyJX3KryvuXlg1Wl2baKa+6K38Ve6+99CV02wifWRzEW66oT26RG4fOSh5qFRhsFP
	6VSfSr0yedEwmyhbX8aGftlaMmcMnzHzegl3bpvyBapOoOa2a0Xl9bpfRNlqvaPea5VRUo
	nKCm8QlkaD/oRq5hbm1ezf0quAl4gh4=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KZIbvQgS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7668E4485C;
	Mon,  7 Dec 2026 09:43:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 251DD1F00A11;
	Mon,  7 Dec 2026 09:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636627;
	bh=Sl8tb8c9B73UErlf/S/w5HGziNSF4JzbANXLG3AlFw0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=KZIbvQgSPAkyQX901PokQMajqZYSCOlq5zurXK68HQQPnD+YCK2l0G5YcsxkKpDt/
	 tKUJPtPwfljKhAcP6HOv0J8G7vXLE6/vO0l3s2OWfHtjqh3R4RavymbpDqrhkg/9xv
	 mOzIDwqD/Ra8Wa3fSLeUP2RDp/hDU5N8lC6AchzuDF0g41oS0/g+vr7HahI8oSq9uQ
	 Juzwisl66Uil1dOtG0bjgKTrqblJn1CPTgkazVn/ycVux3OJr0hc10uAyD0uxiVaEH
	 gGgN58BKJWUXpbvu755M2xnxov8QFyHWnsF0VZJ+zQ9GW93sdbdS4QbkoQCNlOPURz
	 FgMyPqZn8CaSQ==
Message-ID: <e63bb019-0117-41c9-80de-0a4ece25b440@kernel.org>
Date: Mon, 7 Dec 2026 10:43:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] uprobes: skip mappings not managed by core mm
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>,
 Oleg Nesterov <oleg@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Jan Kara <jack@suse.cz>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-mm@kvack.org, selinux@vger.kernel.org
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>
 <axF0VqUwSjUTIZWY@redhat.com>
 <CAEf4BzaV--9sZ5S8PsV21xX4SPf=CBktr7yimY1b4CD3LcGhWQ@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAEf4BzaV--9sZ5S8PsV21xX4SPf=CBktr7yimY1b4CD3LcGhWQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: nin3duc69ker7wi7io6t9f5wtozgexeg
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2FEEA18000E
X-HE-Tag: 1796636628-494157
X-HE-Meta: U2FsdGVkX1+4PI6Cm2ekUB3mny4+zTSkecRv13hL8aNZlGJRavkKfDLRwtNujIXpd8O/xnfSZyyFtR1JHrevGn2STv6m3DO5FXHLXnynySkPWIJuGof1g7NFVhXDwdYCiKBhhnwQaRA+8i9L5G1dvzKYXQHhI2XNAlhHYEewHkNOaGrMy4lbzs9m4SkuKc//1Xlo1s0s6WSewmJv8Q7JuxQGo6j+p1QWQ3ixmNTjWVb+WdaDhjQpyga3P/cp0rqpcyigmX4vKXRGQNpRuINeZTVYhR6adush4JW5NV2NNnftTS7ODrwT5aNe+MGJSOTzMZGpYNOiu0E3N0ZBygPAbb/kmasrrQYa9R+H9b7b7LuI2JxI2nVXdBIEK8htFMQxPlqa6TC4hZOmsL5LSldS2LBbrvlbz1bXQ5CJpM4JhFlig+ljNFM45vLbNPRtgdeVGlDGZ4RtBMeySM0zicTHarAtxiU+lIA7xVUtkK75zeUvcB8KTDbPWpcoHGYSRxfDNGc1cHFnBNLLhPiS+2UPWmSMvIJmLCYwIfan+zRg674I0i9ZZP2ZcnAYOVmPls4A92GT3sPQjJlmqwukPgxnpb6dEG3TWbRu8Z35Esi7z7HK0xZp1ASq/xqry0UWAFwho4tCqDRmmduxfDyQc92OFTDWL2zXQSthktZr9oE0T+q4AbNasJeNJNFis2VNejlaitS0s4bR1xsYPcZkINcNuwb6IEcT3xPESTv55KhJWWKP6sWrVQ0z9NO/xJfj5uszhJ1uWxmGhjjz8NnSZTuFNrve9OtN4A+v8eGLubVmno8mxvvXSACsmzQwbf0/g6Ov8Py5x/NM1Cj09l+MnLKeAIwvqzztE5QqQTv5vA/ikrDdjNwZp/lafWSGtHmHmKUick96Kv7vBNP47uC7HzB4jvnL1Rzl6CWWDNOojQJi5FlJnoDage0ilsm7U0+SW0W6iAy6wBo/A2fXLvjmHxo
 Up4kCgZL
 8J0DB8lhuB8UnElRf2p/MrTD7+EywXSNVBdZwrGq1DRwLiMLABHT71dzawZVC2GQhxTPsuoWQyz0XzIe2HA53xvEly6hOtLv4ZP7PCX86jhBi0z85pq5kva26Ccx3rREgAZ3SiDGV5pGPOpoO8HjKujwrGRDm4Kc0MdE54IGMG9kq6RATwz/9T6btiPmJvq+xm0E+VwQcJsPCrL3ChW8Pz6igyHHINrKLySDr7oRY2NN+MAywVuEPypEdCubXR+UVIizQza6P9dwFd0/jIDxpzJePjxkb3jY2ujawIOezLvd9CT4sLd1dUvA8gVV0SnSbsKEEAWI/c84T5Byx/L4H9YbzjHkVbMoctuTC03JfpRMu9RDdxneWe4kXnSR6/M4Wer4CtADFVLU5GMLOlTtHY18uQDhkmaD77wToZUe+Y5xRlAr9SLY7MyYAJ03khE1lCbzA22eqAPcL7U7ceOLIDX2ct2C16z8ljb48RXLfeao6tBkQcvu9ktAuuTqZ5tMU/5UnjCdgdrYdg1mA4v0fWzTDIt11V3xie6Im3AAlET6VW2lEZAss+Ii4fAHuYhrvwOIdRk1r3/F7t4qw4aYXU+ePaRMP1nxrW2ZTnsl/6X0ObkNgb9vKTAev96VPY7CPBCH1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 22:17, Andrii Nakryiko wrote:
> On Thu, Dec 3, 2026 at 5:53 AM Oleg Nesterov <oleg@redhat.com> wrote:
>>
>> On 12/03, David Hildenbrand (Arm) wrote:
>>>
>>> Further, since commit 83e3dc9a5d4d ("uprobes: simplify
>>> find_active_uprobe_rcu() VMA checks"), the uprobe lookups no longer check
>>> the VMA flags, assuming that a trap instruction in a VMA implies that we
>>> installed a breakpoint there. But we never install breakpoints into
>>> some VMAs, such as MAP_SHARED mappings. If the file itself contains a
>>> trap instruction at the offset of a uprobe, executing it in such a VMA
>>> will find the uprobe, and instead of delivering SIGTRAP, > we let the task
>>> loop on that trap instruction forever.
>>
>> OK, I guess this can really happen if prepare_uprobe() wasn't called...
>>
>> LGTM,
>>
>> Acked-by: Oleg Nesterov <oleg@redhat.com>
>>
> 
> LGTM as well
> 
> Acked-by: Andrii Nakryiko <andrii@kernel.org>

Thanks!

-- 
Cheers,

David

