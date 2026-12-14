Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE9DB606A321
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 19:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dRQ0RbBE
Received: by kanga.kvack.org (Postfix)
	id 044916B05B2; Mon, 14 Dec 2026 14:36:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01A7A6B05B3; Mon, 14 Dec 2026 14:36:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E732C6B05B8; Mon, 14 Dec 2026 14:36:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8E3276B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:36:35 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 20C29404DD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:36:35 +0000 (UTC)
X-FDA: 85543595550.16.FB33BBD
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	by imf22.hostedemail.com (Postfix) with ESMTP id D6129C000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:36:31 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=dRQ0RbBE;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf22.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.13 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797276993;
	b=zT6+AmXDEoN3Py4T47Kq+A7au8PIvzuNmXqFQtNmu5sZHxwLsQOUbxNXKodJoEojtiDVTZ
	QDnEQjhXRdsOYioCx5768IQl+UFzrzBBqo7QBXIb40xBWNq7KTzPFX/4/6ztbKt86V3RRC
	AHEvKPdp0JcB8Qeh9cztfJdB0zPBFGU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797276993;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x3bBVgTzYjyIZ8OKDrPl7rXhWin/djnCIIAKJrBivxE=;
	b=uPRwQ7oV7QamvQ9FBM7JwLZSkRIQHkkbO/keJeOdtkr5P4gvED/3kGdrQRuWJji5j0IPUl
	Ou23JwnbK13p5XMwL93nB6sD7EiiLvUlMFPKRKfWXwDBb2/QYLpWm913zQPd9Sp+sPBDjX
	xLAH9SFNkccS9xx81qWyjwlej/byydQ=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=dRQ0RbBE;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf22.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.13 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797276992; x=1828812992;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=x3bBVgTzYjyIZ8OKDrPl7rXhWin/djnCIIAKJrBivxE=;
  b=dRQ0RbBEgkjRl+VAiMLoN5Sy457y4u97rkM09TpWJBSfFxI+E36lQ4X5
   pn20mXqQGNwZJ2pQDx7RpqaKhG5OeF2MgqR6MdTVimCxvOEKguQILJWgy
   dTQyz8cwIkHpcGHpB7vI5/d+meVfDu/Pz48NeX8PlSEiWnlzcF3Qm4HQb
   UXSzgHj+8yTwjJahgqjc/5izDZ0Oph2WMhuhBXQ0RKqqkNPCOTSMPqWZm
   wg0AHDrSux4m3gDWmi99pADkvN2+yqE1pjq7UQNm/oItOqN2c9V/HYJuD
   97mnmjV682vtV6ZZYreZs8r14nNnzX1+Sofv2bjLR6DLQMhhNv2T2wsjA
   w==;
X-CSE-ConnectionGUID: fsZSIlDeT1eTtpK+MBw6zQ==
X-CSE-MsgGUID: TlYA4i7DQ2iPJGTuHl6ifQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6231588"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6231588"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:36:31 -0800
X-CSE-ConnectionGUID: bFbd1+ofRDe8u58i1f3LTg==
X-CSE-MsgGUID: YDyO8EkXSg2OfHr9QTMYnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16839577"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.235]) ([10.125.109.235])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:36:29 -0800
Message-ID: <6351bad5-ef88-427a-948f-9cb629491913@intel.com>
Date: Mon, 14 Dec 2026 11:36:27 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/4] mm: Generalize page fault trace points
To: Nam Cao <namcao@linutronix.de>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 David Hildenbrand <david@kernel.org>, "Liam R . Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Justinien Bouron <jbouron@amazon.com>, Balbir Singh <balbirs@nvidia.com>
References: <cover.1796911662.git.namcao@linutronix.de>
 <3b14a1e19d418ecbb9ffe01c45f7b638bf374727.1796911662.git.namcao@linutronix.de>
 <70c10e69-cd2f-4d33-ac16-08b5aee8ef6c@intel.com> <8733s5t4oi.fsf@yellow.woof>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <8733s5t4oi.fsf@yellow.woof>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: u9jbm1pmistx937ei8brt7kh8r9e1cbx
X-Rspamd-Queue-Id: D6129C000C
X-HE-Tag: 1797276991-244455
X-HE-Meta: U2FsdGVkX1+aBlTQPZByloElxStPZMEvfIjRUsh4zkb9/WSFpaZgubdCoKDO7WrWcOCx1V7BLWASdXLkBJVCZo9KeGy3tbICxtkoHwpdhswJfZbXOVyLRH65auIhWMPA70z5D1PjqSxo3CW6HD74hbi5YhRu5PGeo1oJeyK8rYWxkD4/rJjBsbq1lCD5gN/xJl/iiX+jqiHmQDW6o9GXXMMQv+jfNOkH6Rm3L9Y4AAyizblbcBsP2eXyfP6aDKVunnzySZQOJYQXr95Z28cNRK1xYsppYe5Df7C/UJAw7i9N6mPurtyT6jTM16pnLan6c4siesfZH9NeIYI4TnMESCJabsBUUr0xtNweBcls1zvm3xdH4X9M13ghLnhkpvhYOdYX3B+eWBHUL8X4vfM5/9d0gVGXPlR//IF0sBrcCMe9P86W55BxQGRGDjoLj/4fJ37AvJobLU9bb4Mzq1Vo9FbDkboetosKVpXflC+xHUGYNIXjT9Lu1I7xyu/rnDuGHzSZC25RUr5tY40UDsOkkdHoNnS/l9SUMwYlVnuuB5pGaIXITHJh7eCfrRSKi6C+/Jq62EgfnaHnegorft0g4fpnCjdz+jXIcpH98pTyw5Mh1LsjUIGGuUWsp2rgVJD0wD7CAsk+ZfqwbABKAw97p1bQElluxCBaXsJjFREgoefo3tTzU+4hk5UTDnmfDgm0T8jhzGnrrLQjGWhbMUzWrvOOs/iPGs9v97ikaKisuAfQmaHMRh32T07gVt8fwmUJsWaCHSD3dqe2IwyN0w34kAXZJzoXZvK06j2PpfCzNji5bJzb63Aqn9xnzJxopSeulzWhIH+IQd2ocW9ynecCTqodAhlIMK05PbuKrUqIkNnkHuC06z6ttWFrJ6p9ePyDX7zLKGgn8AKeQR84s9XiukmYUCqCIJRHee6uvCtlkZ6WflLRKNde326OMCcPVB+KsQ9F8L8K6lzXKm4f51j
 tBZGgBIM
 dGfgl65eslZwoP219LDnukpNOIu4I6jfRJEQUftoUzl8yKeLyfJJLIE0Z8fRv9YgylMFBXZsDcICLaSPES6153UfulmsWkdhDte+ldgPiGCP+IChpBF4PejoRnG/HV54ioOHxj/JO4nBOj8qG5hWtA3paIM2KB960+ro4g77TE64dqCfcbBYEjd46b6lXV40ZOqanOiloOd632nEEQX4wPGugBFOv+TfkrG8ycOqkXrLzHxEpL/MG/1w3+bhSj8GjHc6VwkZ8C3cqWkFUqnheLmFX8pUxDmwBhIlIpUA26caAHjirsAaicheT6+COncNnIFxci6OUmlzQk2z6B4WvmU31t1oCmrxyRd0WxVpOFfkDYnXDbhrop1OTQw+2n95OVgFZad8WBJxU6i9wSBIOiBSLqhyatg9yUJ15RYdCEyAt/oPnr3N9iwqJQ+oLT5RCbNgFR9ZAXaK9owrwCI31S8qxnA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 09:40, Nam Cao wrote:
> Dave Hansen <dave.hansen@intel.com> writes:
>> On 12/10/26 06:31, Nam Cao wrote:
>>> This slightly changes the tracepoints' semantic. For instance, before, the
>>> tracepoints are also triggered on erroneous faults; now they are only
>>> triggered for successfully-resolved faults. But it is unlikely that anyone
>>> cares about that.
>>
>> I *really* care about these.
>>
>> This means that if the architecture code screws up, we can't see it on
>> traces any more. Things like errata handling, spurious faults, or wild
>> user accesses no longer get caught by tracing.
>>
>> To me, an an architecture maintainer, that's basically all the good
>> stuff. It's exactly what I need tracing *for*. I need tracing as close
>> as possible to the hardware event delivery.
>>
>> I can't tell you how many times I've used this mechanism and the
>> *current* (before this patch) tracepoint placement to find and fix
>> things.
>>
>> I guess we can go back and add a new tracepoint to replace the
>> old one of this goes in.
> 
> There is plan to add tracepoints for exceptions entry & exit. I trust
> that will satisfy your use case?
> https://lore.kernel.org/lkml/87o6avj02k.fsf@yellow.woof/

No, sorry, it won't. Those don't provide the page fault address, which
is kinda important.

This series addresses a real problem. But it does it in the wrong way
and causes collateral damage along the way. I really hope it doesn't get
applied.

