Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDFCC606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 17:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dqLRFsqa
Received: by kanga.kvack.org (Postfix)
	id C05E36B05FA; Fri, 18 Dec 2026 12:54:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD66F6B05FB; Fri, 18 Dec 2026 12:54:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AED846B05FC; Fri, 18 Dec 2026 12:54:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 506A56B05FA
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:54:17 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C9C33120897
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:54:16 +0000 (UTC)
X-FDA: 85557852912.04.254B8E9
Received: from mta1.migadu.com (out-119.mta1.migadu.com [95.215.58.119])
	by imf06.hostedemail.com (Postfix) with ESMTP id 6E5ED18000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:54:14 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=dqLRFsqa;
	spf=pass (imf06.hostedemail.com: domain of jp.kobryn@linux.dev designates 95.215.58.119 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797616455;
	b=ybED76/7ExsOLcSOIBtN+OwQOqao9mB0f7+W6Go8kAam+mqaxeC7wdePYE5z21ObS+6B2L
	4tJSAyHQNz/ChELfrUkQtAgCmvTI+EbrIdHUd9J00XrU/hj3wAj/PqE45gmOXd6ExIEw1/
	WA86tlNWs43UGYec8RXHDjsxR8UN+U4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797616455;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nBiPN0Uuro4f3APbklTL9ewoqKeOHd3L87oxbeclRQw=;
	b=fwuwyH4cavOg4IjowP3KZcswMD30Dn6Rewb9ydBN0OggbP4GaNmYHk/+UBxSyGrfI4Dob/
	itpLQeZSGZ99Wf/+jXTPdbEyrqBDupt13MIpR+KW4Jy3qGeSgb+XKzfDDwsXeSgFrRbeHc
	IRrmmD6NreHjZ+dEno5aBveo5n/ecx8=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=dqLRFsqa;
	spf=pass (imf06.hostedemail.com: domain of jp.kobryn@linux.dev designates 95.215.58.119 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=4GONGmC8lmQkmXfY0mA5PdRnODbf5pz0gMQ0BUf2gxU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797616452; v=1; x=1798221252;
 b=dqLRFsqa2MkpVQOxdTJ5LWfvLobKRvCmP2nzwTeJSfzRw/X5v9ovwNtijqbyEGKBIvEdlo5U
 03ER0l9EhnZvX82HFBLPhyUji9WSj+CwgIGWfnVMk/IARqt+3sRoaRvgwXbThu/LFj3vbVaJhBk
 qDO3cPNPQCIXqC3XV7piFl5Q=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 75f585b77447cb05;
	Fri, 18 Dec 2026 17:54:12 +0000
X-Mizu-Trace-ID: 75f585b77447cb05
X-Migadu-Flow: FLOW_OUT
Message-ID: <1e514b3b-1661-4913-9cb9-d8d32ff5b534@linux.dev>
Date: Fri, 18 Dec 2026 09:54:06 -0800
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
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <ayVQdeotgdsx7ZI9@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6E5ED18000B
X-Rspam-User:
X-Stat-Signature: 1z515hpcykpiug8ugmoqbwa7mqn1a85c
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797616454-81759
X-HE-Meta: U2FsdGVkX1/EHQKqb6eAxTDJFTW4B1QBfAKdNJWfXAorve4uLmkxno4XoW1w7kfFB7f4M8R9EEXHXX89WU2SJQOD08K9rlVfr2ZhrdftF07B84YcmMYkqbfgrBQKz82U87U1jZEsc6TsOYqVeWLimGp4nizbY39iZYbhQ6gSY3FRYxg55UfMNv18EDSY7nJze49PantGJm+iRqUy503SanAeIq9NLhXcI6QEjfIW5W74F87LGVyyzuizK2gb7ZcheMZoyZYmTV2fkWH1+DmYmkyPpOMNYne/C81n8y58cW4aaOaGBHZcuf0AxwFYnFxmMeeTjvyyDCK9UVM4pGnuSMThWIEPTdE8/tgcnAs5cG9Hg+UcmRsYQkDCOtFmDiYOsedi1bIfglhJUqPlua4sOcdpx+JV7ekJkzpBDN9t9mvizh5g3h6IaSi7aL2efGMlwk/7gUzLX8yMlgNLs9bV+AvlMkNfq779EXoVcFfobDSf5qbiosbRaJ/gdQ6zr5BU++CYYQxxM+c6F4+NLXokwDp2FoKYy5/Hk8Ez07nLscVRk/8r24tFcEPqynVSOrsyMuOg9JpNNG2F80u2Z63QuqGPPl0vi/9eHFVO7PQKwJpQ3G53tXYSWH6MBMrOK5GA3k8dXufOKhISzGZt7FXwTAUcGJg8riTPjuR7xJTKOFc6bdgC5Fc7szjX0qhf+8Oe2XyCYz3g+Zl48LlKkcNGG05EahymkYrtIzJWeLnlftsGd90sdWET+B8gWBugUTLAwUKYsgNl1YmV8HFSF4cog0hCqVNwuq9lDWEgPc4jXf4G4/HXj+qocq0nmH6fDhqJijDax9EbjcGULlVmyl3Ltzv2YwMgXvWoVDTDvAORLu3fVpBsM+sdui+wpOMFq/v23DMNCiE6l+2PWWljplpF3/jy3SbHBUqWHfyoK+TM7Ir5SlC/YUDKlL8wD5lZzDM4EAMVp3D9SL1LsAIRW+4
 l9c20arP
 YTaNGmT2J6EuYSrXKY7e0Tcn3JdxtwyHnZ9CghPNPZC+bchLfEztOokzjA/ihwd3Yr7NByK7a9qC12c4DF3zCtTmz9Cfc530y/mzG9qiuKvzB/IxdkpysyH/cHysdWT93E2y7WPvtS0owVjPk8B60IbJaCCq2qynci/NyMpx+4Fnifd8XrqpdOfrOJbAMrDy8oVwi4cjA83dDVsjo4ZplvW2tE0IAG3Q85mMlIlBPc2fQBJ64CBVgZ4Rax9Zri9DcGvX4MtTaiVGrN0kpIyp08a1CQOjZtXGv1kIDn2v0CtCJigKrUlOxwpqYORI6XkqpzP5PFat5SaTSPC/uq4pOPMFhHdPymYc65APFpULS3fsA1DDBLA69f1czxchuup5A4PmlsqeBU7iX1JYNI0CALh59Gq/JctdUZSZ8M/Y1Gk1y8crdlL1PzVvNM6ivQav6YIvQJ5AnTimnDU9o6KdIDVnTG1pJGNrQMfO7n6aQ9e3ZGTq3JLYmvGuQMIfopIAXJVg60x5+dtpuiO2iMMHOE1Z5BGje+EFr0UNdXTIdnzVEtnG3N2KANEP6giUt1zRWl0ckSksn1H3popiIMSVX04PnnLtlPzlED86/uiuA7Rbi1+U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 7:26 AM, Lorenzo Stoakes (ARM) wrote:
> On Wed, Dec 16, 2026 at 05:25:05PM -0800, JP Kobryn (CrowdStrike) wrote:
>> On 12/16/26 2:08 PM, Alexei Starovoitov wrote:
>>> On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
>>>> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
>>>> I can rebase onto another tree if preferred.
>>>
>>> Once you respin the patches 1-3 should probably go via tip tree.
>>> Later selftest/bpf can be applied via bpf-next.
>>
>> Ack. Will do.
> 
> Is this targeting 7.5 or 7.6? I'd like to have a glance over before it goes
> forwards.

I would say 7.5 as long as timing permits. Also, once we agree on a solution
and it eventually lands I think it could be a backport candidate. Thoughts?
I realize I should've probably added a fixes tag.

Take a look at the overall approach though and let me know if it's going
in the right direction. Aside from fixing the bot comments, the main change
is that fork() will no longer allocate fixups. I'm going to try and use
SRCU to keep unregistered uprobes needing fixup around until they get
resolved.

