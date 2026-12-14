Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB8BD606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 04:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X/E+ivJP
Received: by kanga.kvack.org (Postfix)
	id 53C526B05B4; Sun, 13 Dec 2026 23:58:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4ED066B05B5; Sun, 13 Dec 2026 23:58:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 429056B05B6; Sun, 13 Dec 2026 23:58:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1F7DC6B05B4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:58:09 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 92219A85A2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:58:08 +0000 (UTC)
X-FDA: 85541381856.17.C37346E
Received: from mta0.migadu.com (out-151.mta0.migadu.com [91.218.175.151])
	by imf28.hostedemail.com (Postfix) with ESMTP id 53E62C0016
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:58:06 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="X/E+ivJP";
	spf=pass (imf28.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.151 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797224286;
	b=BU2TKPmz0J6CLg6IEHyOJ5ufIKrCVO2/qOUwPfDZVu3uEy9aRKIXi0/RjWPFLrnu7EpSMa
	KXAlFcjVxjnJuA44P0D7PG5uKRhgqWgUxzgqcZJwW2QCW62jclNW7uxPC/kjn43ok+6jH6
	gJR0nYo0VmB2zudUlhx7N5Rm7ekkAaI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797224286;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tfjek4xLFUVUqeZfAkdJABrFA9GRV7WMUJQi6Ql9vA4=;
	b=HT40yJbz75RgfoWZRDYuANxboL+IsxY3q8sOk/eO3HOfpo1tguwg9oPTm9IdKQ4UbNzRmx
	H+YoRjh9/7XQmWSNX+OcZeAUF0RsBjBPSuUEW4cji1uxZzbtB6yITyxP8ii7QWji/yiRuJ
	Zj1b63/malmNYhB1NlxfRACSa9TKbSg=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="X/E+ivJP";
	spf=pass (imf28.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.151 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=2NAeoZbx4PevgtGLbZlF6iG4Ny7fUukfzLUbrOm6GYU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797224284; v=1; x=1797829084;
 b=X/E+ivJPb63iveqxrldeiaWTcvMUEYj5+Q6OuA6ISZtreKPnfAoKm/D9qCXRsJOFx8x+cCUE
 vvWrWhE6bGzSB3F+fnXHjCc0iWjIlMbYDWXkvNQnzgcqUsJUIZbbU2AMFQIXdFjM1tECRUFT4Nk
 Fq4c/XXdQhzy6v/iGZKOydeM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1abec127463329b0;
	Mon, 14 Dec 2026 04:58:04 +0000
X-Mizu-Trace-ID: 1abec127463329b0
X-Migadu-Flow: FLOW_OUT
Message-ID: <7413ccf4-eb42-4d89-80ea-e72a033b82fb@linux.dev>
Date: Mon, 14 Dec 2026 12:57:52 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
To: Baoquan He <baoquan.he@linux.dev>
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>,
 LKML <linux-kernel@vger.kernel.org>, David Hildenbrand <david@kernel.org>,
 linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>
References: <20261213181635.2596444-1-urezki@gmail.com>
 <f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev> <ax9q5EhIm12jEM0_@fedora>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <ax9q5EhIm12jEM0_@fedora>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 53E62C0016
X-Rspam-User:
X-Stat-Signature: nx8cyx4mkyqsqsj33mt6w7wze6mwzgi5
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797224286-584184
X-HE-Meta: U2FsdGVkX19qwocEuj2R/sfCY6uOMAjcx/ZRkBqjLq606VmcHLAfdXw3ST+Hnk/pK5YxHy8Sui8+uJr6mKrlWLDkt3jpLvbNbDDOXMHNS4vCwQw2m7ul/BfJPW8Jrn1tQfHM8ZGLsv50LEHraiaOwSmJ6iNzuhVLNPdJyp/FxrsTQIGmzTeaDsDzoE7tq6asGtSrb9bMDQWylBbWKWadUkY6FQUvt/3KraG+Sr51dCOyAQin89vf+SZ68FH4Q7GOTUb3rCQ/BN87N2XwZYGsTnx6zZjiI6+5zY2bE+66NHhPfKU1UfKU9W3tLO84w810kOsWnS+gMt/TyPEDQT03aJycOfx1ygaUWFErISrAWkjK/8ySYNHRdl4dkEx80p6SytetkKcaK2ut1CZMJnGGVzjQABMsreFwAKO66cNyF85W6XLJvtLsrwPkQfA7BLDhPnWl0jkPVY17DtxqbTEZgkuC3gvwgQowtDEBxi2iu+zSrislPloQTmuQvV63xLI2wGzVJQNU5KE2vv+lIyXapY1lo7jMcrMCuy0cw6xM58Ml4hTAmoNVFAYUHvSos2UMj59GIl0mjHY29CnoEnlCY+dPuuY6k4AJUXeSCtGete6QwCd7BjGYDVnwuHPkcGaDPSkREA3a4Y7LwAUCz6GkNgUbNd6rTDIOpoYU0CSsVQB5+3TfQn5GaS7xr4bwPeA/cM/ErsdskEPTRGWCsL3QRGeX+IXVvNy6rwWkYKMaApXrwHd+U2S2GZz30BS91zWeyGD0Xeq2Fy/wRxJKVk+/VEg3EYruQzXyiKi+G2zg8ZS97F/l76kLcUZkgy+/LVf2l5znN8kqPJbHQpW9mW0ZGz/UC05w28WYZtP0tsvtmzETZFzu5DBFqeTq24G0H/qgYlXmue65sCj3HayzCEK7uVMCJAH41Wjevc38eI8l+gsmMOBQ5QqAsOcpf4N9knlLE/fdIsGuTttzw8fxty2
 jdk5wGCl
 IPogQgjNCIGhSUZwLkB+qSKpLeyy90SU+kSb+0kQVI2/c1kcqXPmbKxCSOuY1oA5xZ9JipvcvIFgCdx+/+Uxw3c020by0YaKOamuL17uSkW4VHn66PSnrvDwhqT54NoZZhhGNpLKvD2t2QlmzBWLo8KN9oIbKx4ydy7gFCXI/vVTAH49uwRn/MA3Z8Qs2/wet5Grn9SneqlmtBiXlMO04Dc3kkTU6jqW9KCnbp5GxqhulLZthBR3OKE6dSp89FX3DOhvjK3o5ExwNVbukCqYsYf5BS6fU8tefDPT0TiRZHGoG23PpNtFKCy/lRolWbwUlFt9ui9XxotVEYfRCsQjMV/330YyKsILSIry9fflDLajVtHnZEsnT+ebSmCrEuQrJcQN8FLX6t98zVBr53i4bW8+h7rf8S8uMqN+Vc4WUs+gcx/mnKsWtPZfKYHuRd3OTGNISi6SvlCeJYMyE8YQdoNWBtkIucrymPV5pATZvHX8+OcMzxqbZ3/r1uvlBSnGzmYtrgg4NqUSRz1g3vY22vccsHj6q2UQ2eqFCRv+QUAypey3mXpBOTdbSS8hzHO0YP1Hx7DAINaxgF1OapSPDhyCMRqqgG+3Jv5kD5PXyiMIOM62hMyxgLMURaUGxGmDR6rcI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Baoqun

On 2026/12/14 12:04, Baoquan He wrote:
> Hi Hao,
> 
> On 12/14/26 at 10:09am, Hao Ge wrote:
>> Hi Ulad
>>
>> On 2026/12/14 02:16, Uladzislau Rezki (Sony) wrote:
>>> __vmap_pages_range() may fail during installing PTEs. When
>>> __GFP_NOFAIL is specified, the attempt is retried without
>>> clearing the PTEs left in the previous attempt.
>>>
>>> The problem is that, next attempt will trigger a kernel splat
>>> if PTEs have been partially installed within the mapping range,
>>> the __vmap_pages_range() fails and the retry loop never makes
>>> progress.
>>>
>>> This can be reproduced with a map fault injection:
>>>
>>> <snip>
>>> ...
>>> WARNING: mm/vmalloc.c:586 at vmap_pages_range_noflush_walk
>>> CPU: 33 PID: 2091 Comm: vmalloc_test/36
>>> ...
>>> <snip>
>>>
>>> Fix this by calling vunmap_range() to clear the mapping, flush
>>> the caches and TLB before retrying.
>>>
>>> Cc: David Hildenbrand <david@kernel.org>
>>> Fixes: 9376130c390a ("mm/vmalloc: add support for __GFP_NOFAIL")
>>> Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
>>
>> We are still discussing whether __vmap_pages_range should perform
>> its own cleanup on failure, right?
> 
> Yes, Uladzislau mentioned your patchset. I would keep the cleanup at
> the caller side for this fix.
> 
> __vmap_pages_range() has two direct callers: __vmalloc_area_node() and
> vmap_pages_range(). The latter is used by vmap(), vm_map_ram(),
> vm_area_map_pages(), etc. Moving the cleanup inside __vmap_pages_range()
> would change the shared error semantics for all of those, not just the
> nofail retry, so it needs a separate audit.
> 
> If you want to move the cleanup into __vmap_pages_range(), that's a separate
> refactor and should not block this one.
> 
> And besides this is a real issue, even though rarely happen. It's
> reported by AI, David collected them and distrubuted to maintainers for
> urgent handling. You can continue the rest of your patchset.

I didn't know the background story, so I missed that this is an urgent fix.
Sorry Ulad.

If that is the case, I think we should add 
Close: https://sashiko.dev/#/bug/linux-a99dfd25-ba6c-40a4-94db-2046a2d97d70

Reviewed-by: Hao Ge <hao.ge@linux.dev>

> 
> Thanks
> Baoquan
>>
>>
>>> ---
>>>  mm/vmalloc.c | 5 ++++-
>>>  1 file changed, 4 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
>>> index aeb1cd4a5385..ff04b4581dc4 100644
>>> --- a/mm/vmalloc.c
>>> +++ b/mm/vmalloc.c
>>> @@ -4153,8 +4153,11 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
>>>  	do {
>>>  		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
>>>  				page_shift, nested_gfp);
>>> -		if (nofail && (ret < 0))
>>> +		if (nofail && (ret < 0)) {
>>> +			/* Remove PTEs before next repeat. */
>>> +			vunmap_range(addr, addr + size);
>>>  			schedule_timeout_uninterruptible(1);
>>> +		}
>>>  	} while (nofail && (ret < 0));
>>>  	memalloc_restore_scope(flags);
>>>  

