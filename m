Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85B39606A338
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UiBTiEN/
Received: by kanga.kvack.org (Postfix)
	id 2BB856B0638; Fri, 18 Dec 2026 13:51:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26C196B0639; Fri, 18 Dec 2026 13:51:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15AD26B063A; Fri, 18 Dec 2026 13:51:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DCE006B0638
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:51:35 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5979C1C4197
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:51:35 +0000 (UTC)
X-FDA: 85557997350.19.6D7E131
Received: from mta1.migadu.com (out-177.mta1.migadu.com [95.215.58.177])
	by imf15.hostedemail.com (Postfix) with ESMTP id 18737A0007
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:51:32 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="UiBTiEN/";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of jp.kobryn@linux.dev designates 95.215.58.177 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797619893;
	b=4GbOnC1ume3FfNpTpL1l1lKmqJkImmpEVbjvZ5GEJBkVOHQL7xSJHj9E/9u7UK7OMLX+6M
	7Zm9V4taUxe7qpHtR4UdjfF1l2Y/xt7GbsXVfyhm+P+xUT28GIdVIpY2hZePDCsYdb4WgG
	qjqvfhkw9qppDpnR6b+qdTcbbroItro=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797619893;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=khY0CTGHeINYyiiG+p2nVH3d+EqIUPw+/UolhoTDKjk=;
	b=aU8ROym3FLnv/jSlGvsBjPrY8HVqk/t577pT+dWqeWADRghftI4kr1NipgUSp+YB0lnc8v
	ae+CTKu0BipxEUkjMD6lDcQAO5kJ4bbrezrhyk8upBQsHXWI6RtR1SHqhmmhdRP1yP75I5
	kspmVZxVMIcAP9+8eoJ3jKIG4NMb0/Y=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="UiBTiEN/";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of jp.kobryn@linux.dev designates 95.215.58.177 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=dFZ2YaQ7zpuPobgUybdxPxHLHQu2mkNgkIfKxOpATbE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797619888; v=1; x=1798224688;
 b=UiBTiEN/ri/rHqSgtn4P1u47Dx6PHy5jR/wwMxl0WN+gzVMIBb4bThhE1qjm5YWdhVHSF9OY
 V3bg/HtL0nrFjcBhjPDPrDBl2k2ExUtEvlYuxQ3p0pkizNkqPqxfMLC3V7y2Wzomb9HY+VgtrmU
 E3RTW57Wti+1ZnIlUTb0b9+w=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f90c3af1a4041913;
	Fri, 18 Dec 2026 18:51:28 +0000
X-Mizu-Trace-ID: f90c3af1a4041913
X-Migadu-Flow: FLOW_OUT
Message-ID: <8a28bfcb-8404-459b-8ccb-c145b13b754c@linux.dev>
Date: Fri, 18 Dec 2026 10:51:21 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com,
 peterz@infradead.org, jannh@google.com, eddyz87@gmail.com, memxor@gmail.com,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, surenb@google.com, david@kernel.org, vbabka@kernel.org,
 hughd@google.com, kees@kernel.org, mingo@redhat.com, tglx@kernel.org,
 x86@kernel.org, gourry@gourry.net, martin.kelly@crowdstrike.com,
 andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
 <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev> <ayVQdeotgdsx7ZI9@gremlin>
 <1e514b3b-1661-4913-9cb9-d8d32ff5b534@linux.dev> <ayV0ZGOfSrMpPRdE@gremlin>
 <ayV13vZnYfP-M4NO@gremlin>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <ayV13vZnYfP-M4NO@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: prq5cejb5gcm6gooqjuuptxhzr8f619e
X-Rspamd-Queue-Id: 18737A0007
X-HE-Tag: 1797619892-996307
X-HE-Meta: U2FsdGVkX19CV1/2/N5hSoIQkgJKXqWneTkQi7E3bFYQRXMqdsTeACsRDPCecP0fLss+rVReT8poN7RG8d6YdKU9e2NqcB78NENABO3UH4VMxxOA0N2GCMnl2qry48otfzPMTKD6tsIZuHH7yoqvpI6Ww/MNixTJ319OMTNefmYm62a9w5hcY3loKAKYi5evuheKcb9/3q9ufIjqYze9GOSxDElKzYLIl7MCtPHs3iFx1CNaRYdE0O/d1KYIG5jXGBnddXXHE5g/oa6361b4rMRIHLiAi8ML1b026xBYa95GF1DC2ejTV0MHu/xWYxXN3Za7bw46c7YUbVN+mGxeC4tivd6m3VGVGmuxF+nnmtMrkZ6GTsS86qh0Nqzw5pfslbZNAb6s7TKf+mDnBHS6R2jC2Kln7YKDW2/mPfUrOTaPQIiAdxqCbiyrtBy4y/O5Z1vYNZeKyjP03F1HW+Ehbo16hYYfMYbBMCAWHkaSK2a5oQHfqyHjoTt2UIi7R+axVup28W6VbqvUlX9Q74rdxvUh1UiKdkY/AI8mzrtGPlmg0J8veMxznoAe8doWefUf4qfTqUtjj+QedgKkJ5fr0muWRHaBdnbl4eC/69kZj0itC+15d391Kei5hKueHsmA5DnlRiOhlqmYI8Ct3DX4n0DhDdcB1J3LMulIQSGdsKDGhgSbK8S1M7Q5wTUoqwgJqJGELiYtWa//3lOmaqADdvGZSxU4NVQB/4pq4qqJGxC+9erLhRnFG9iXAB7WKGN77SCDRRiOx4ErLR+XAaqOkPOr84AbcaIV/X4aYTmbdVlp+6aFrNXAVVBpCDLKZxhrIzXCDY7qEBo+n9bkVGxfrIszKfFetIccY2kq21/ySW2xdcIsrLqXMR6a54KkDCZO8HLRDDZbtPuM4Hcb/qamg9aYUxc9zgAQyTfZV9owYF5i9aygRxkGOfBBOfUt1PRPb8e8jKrxk1dxOAGFcZ7
 AQmZUokq
 X6tO1JB2nFc00V3YmSibFIeTRUxLI3mIDO8LqZtaaWsL59mvBnCSMa2pkmkSkblBXuZe6C36Rd3qvciMj0fLuqzqPEkQW1Jbr6J0pXeagoXZIuwD9sQt5KShPWmpnOv1DKp1PbKDguy4jiZuQZJb71+sYwkMoHrRJULbS+umz0vXyifCp9Kz1UU26KhCnfE9HXIkoZuTULgp/e/IvGGscs2qx9fGGenV+yoO0eVcus0Ia4yL52puixN6hgPBlJA0lGe7XUHh/KNxNufhVs86ALASqhEhfcdFJusccJn0KC3mby3uinUrbuKE9netGlzvXRV71B5gMXlY/rQFJDZi/jsE4hk2drGPwwxElRA6OoSXGuSTM4QwjDBXa7UmQ3jWGIwbBn8+ptlfCfeOgn3xhVWXVzPO99KqmUCpC9Gp8JcVxDCH7CJt/DW1Kkf5Rb9X8VIUQoYzY3gYRTXRnwZ7FtjaL7spWtglk36kzhM6IFr9N/tpdHlpw1gMdxNA0qHUU5aj1udOmycc7rzDyJaHdnfMZJarluEOHctN0KUXQpgfjT0cugfr7OjYkrS9jXIUTr1rFupqYkFPgQd2CAzL8NytWNAwOMp8RCwls5l8J+/0f4IQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 10:05 AM, Lorenzo Stoakes (ARM) wrote:
> On Fri, Dec 18, 2026 at 06:01:09PM +0000, Lorenzo Stoakes (ARM) wrote:
>> On Fri, Dec 18, 2026 at 09:54:06AM -0800, JP Kobryn (CrowdStrike) wrote:
>>> On 12/18/26 7:26 AM, Lorenzo Stoakes (ARM) wrote:
>>>> On Wed, Dec 16, 2026 at 05:25:05PM -0800, JP Kobryn (CrowdStrike) wrote:
>>>>> On 12/16/26 2:08 PM, Alexei Starovoitov wrote:
>>>>>> On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
>>>>>>> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
>>>>>>> I can rebase onto another tree if preferred.
>>>>>>
>>>>>> Once you respin the patches 1-3 should probably go via tip tree.
>>>>>> Later selftest/bpf can be applied via bpf-next.
>>>>>
>>>>> Ack. Will do.
>>>>
>>>> Is this targeting 7.5 or 7.6? I'd like to have a glance over before it goes
>>>> forwards.
>>>
>>> I would say 7.5 as long as timing permits. Also, once we agree on a solution
>>> and it eventually lands I think it could be a backport candidate. Thoughts?
>>> I realize I should've probably added a fixes tag.
>>>
>>> Take a look at the overall approach though and let me know if it's going
>>> in the right direction. Aside from fixing the bot comments, the main change
>>> is that fork() will no longer allocate fixups. I'm going to try and use
>>> SRCU to keep unregistered uprobes needing fixup around until they get
>>> resolved.
>>
>> Hmm but we're talking about quite a big redesign in v3? It's last working day of
>> -rc7 and you're talking about a respin right?
>>
>> You're also putting a bunch of work in the fork path too potentially here in
>> dup_mmap().
>>
>> I don't want any of that merged until VMA maintainers have had a chance to
>> review it, and Linus said to send early and not later.
>>
>> So can this wait until 7.6?
>>

v3 might not be the final revision anyway so I think that would be ok.

>> I am also on holiday from, well now at least in theory :)

Enjoy. I'm going to explore the SRCU approach in parallel and I'll just respond
to this thread letting you and others know how it goes. I'll wait though for
your input before a v3.

> 
> I have no issue with you sending patches 1 + 2 separately for 7.5 obviously.
> 

Let me go ahead and split those off.

