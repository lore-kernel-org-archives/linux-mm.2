Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2518A606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 09:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GihsXLT+
Received: by kanga.kvack.org (Postfix)
	id 397ED6B05B0; Mon, 21 Dec 2026 04:25:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 36F706B05B2; Mon, 21 Dec 2026 04:25:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2855E6B05B4; Mon, 21 Dec 2026 04:25:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B59906B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 04:25:50 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 397FAA0C36
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:25:50 +0000 (UTC)
X-FDA: 85567458060.15.020905B
Received: from mta0.migadu.com (out-4.mta0.migadu.com [91.218.175.4])
	by imf01.hostedemail.com (Postfix) with ESMTP id 508514000A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:25:47 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GihsXLT+;
	spf=pass (imf01.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.4 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797845148;
	b=tFd9K/IvlDiezhTQXYkBUbXEUWj66F7pCLJvDhHvIwLLj1YN3sxqDfSh4Q40DvFyflbUwO
	S7FTGsDRyTpKddrhay+x8Pu8aDYqogvyrCeqiM6ZpJmcaNOOVwLuUB1e5eRKUBlbVarOJN
	TdWESsE3V2ByLTvlMoRfEYGwzWEuG/s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797845148;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C2AppP9eIpc9PQhMtbOOF5nIP+nALtr0makDiVP9vWs=;
	b=Ag26T4cIV7pqKSxIOeCPCqwMAddc92cXIUR0AIDHI1vCXSL/IPaJybqezV3ogedklOr1Vh
	sNolftnABNxJbTOqlNS2YbZ+H2tMwWPHfwbKSTVAH2kh9Fp86uQCIQScCssG+VxnbiaO3M
	ELFIW/iIoy5fF1rpp7heRDtPrJmY3S0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GihsXLT+;
	spf=pass (imf01.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.4 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=0bA+bu1MiRK3SIBU4JTYEvlpQBc/c1vOOHM5mjU6o6s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797845143; v=1; x=1798449943;
 b=GihsXLT+Q9s/waC2ndbfzLBgIZ9mhMaQaBFuv900xmL6nMRWpAppgMKprvcVqs6skVnkn7O4
 yXSyde4KoHSyOPpofSZhIccOvOQ2TBnzdOMKfHs5LZJN34HzJsU0PJhwFgYSXA2OjYwDt3QOLpA
 KitGJDxvgR9Fnm0tZFDh3arI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 8b4375e97a990668;
	Mon, 21 Dec 2026 09:25:41 +0000
X-Mizu-Trace-ID: 8b4375e97a990668
X-Migadu-Flow: FLOW_OUT
Message-ID: <d0d78105-7e00-4901-ac42-c303de33403e@linux.dev>
Date: Mon, 21 Dec 2026 17:25:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (macOS/Intel)
Subject: Re: [RFC PATCH bpf-next v3 0/6] memcg_ext: dynamic memory.low
 protection requests
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau
 <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 JP Kobryn <jp.kobryn@linux.dev>, Andrew Morton <akpm@linux-foundation.org>,
 Shuah Khan <shuah@kernel.org>, davem@davemloft.net,
 Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>, KP Singh <kpsingh@kernel.org>,
 Tao Chen <chen.dylane@linux.dev>, Mykyta Yatsenko <yatsenko@meta.com>,
 Leon Hwang <leon.hwang@linux.dev>,
 Anton Protopopov <a.s.protopopov@gmail.com>, Amery Hung
 <ameryhung@gmail.com>, Tobias Klauser <tklauser@distanz.ch>,
 Eyal Birger <eyal.birger@gmail.com>, Rong Tao <rongtao@cestc.cn>,
 Hao Luo <haoluo@google.com>, Peter Zijlstra <peterz@infradead.org>,
 Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
 Kees Cook <kees@kernel.org>, Tejun Heo <tj@kernel.org>,
 Jeff Xu <jeffxu@chromium.org>, mkoutny@suse.com,
 Jan Hendrik Farr <kernel@jfarr.cc>, Christian Brauner <brauner@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, Brian Gerst <brgerst@gmail.com>,
 Masahiro Yamada <masahiroy@kernel.org>, Willem de Bruijn
 <willemb@google.com>, Jason Xing <kerneljasonxing@gmail.com>,
 Paul Chaignon <paul.chaignon@gmail.com>, Lance Yang <lance.yang@linux.dev>,
 Jiayuan Chen <jiayuan.chen@linux.dev>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>,
 Barry Song <baohua@kernel.org>, Geliang Tang <geliang@kernel.org>,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, cgroups@vger.kernel.org,
 linux-mm@kvack.org, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
 <DNOI61CZNXJK.1TEZ3CBC97RYO@gmail.com>
Content-Language: en-US
From: Hui Zhu <hui.zhu@linux.dev>
In-Reply-To: <DNOI61CZNXJK.1TEZ3CBC97RYO@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 508514000A
X-Rspam-User:
X-Stat-Signature: qgaq6rq8gderw45ten97o948kszsua36
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797845147-309017
X-HE-Meta: U2FsdGVkX1+BU34k+8aJu8TegSVGWQpW+C4eoAnU9XpiI2aB4LbN05HrDzBlZUGaXAMTELlpGymMCEnYXoJwBegAMxP0iUp04VN0z89HMswX7clk932VKObcOYOl6NzuZnwKx2IdXj9tb5owZpo+wVnvm/o1ecxB5//ybJesYPFgHBSmzLNj0oITwQThHEotcrKJQ6uTaA9UP4dTaTAAwJpoohdNlAKk3l4F6XDgmpbMlRd4ygv5G3nzMcDSkRRSOSRToDoG+SHjHiaTJWCrNuVFCsssZHLjCkZjoOd13W0zuMyF565ep4AAKOZTdcoAYz6WhVb6OzZVRUKVwBWnRzPTHOnZ4I8ReYMulPIM1DxGQreqvfDW3nPYtrcrKoz+ffituM6CtFYPL2hx5AiQyv1Q+QxEpWPmgFIVXSUowfGGQ2Xl3OUHhPbuM0sSVrjbdW1Kd4BeGPoQAE73ZiwRPO7amekTco2xLgCuW2i2dpcG0IwKz7FqSp758sjvF45165k2qeSYMaJz0szXmpLo5K6R80JIsY5S6aNMZMR6Yyb8OPvh2fwKuBL8oxCOQT9MRDqsqnIyFD4WfyrQe6lZUADAi08ByK10/wUr2J1TupJ+fGPlRx/Bhci5uomjWq2JiRx9Ei3lWNtfekphiO7DYKF1WCZ3MI2FO6EuZHcXvyr+tCSvXR4iZAS0zLo1LtTutcuTzrQcdz7t4nrE/phj/0ttushP6aMV1BG8dGEJPpQAEChY3YpVX4rEdWvvsfP2lsQrWBvQKK7qbJWK7iL6mnWfssN4q28n+Nz3hm3DGXBBtB6uWahDPMcRPPSyTYgqJWXgPnFmYfet/STo8Ad1ySXQ8tYoOBh8o0o5VYhEoHCZbtzKBP+KB92do8sA5FGxy5Zem5fMmX3St6selmf8wfUV20yATkoq/HQJpSR7zwaD/Hcok27QG5YrBJJNMl1CM/JfeLPLcaKDlXZdzu6
 P7hEP2BF
 6J7KUxmb0AZGkCf95tTzD8ftHUEHTPGucepwi1xoK0LPqr92hkbeHfZSkSAYG/BSeelhH+x9P30GmZrnIxBEEg80HCN10/+MCPy14oMPlO2qyMqT+Bxg3PqKz1LI2LdsJi0QOOhUBAC7zbON4AQXW6wOw7sTU/tHA72/9gFdBOduUdP/8shH5K1eK9wM1uW00b9EoIBETiT8OKs1zehO+0SCriHV85wqdo+9WXxHQ/T+IYfI4FTY/QxIHjOcUOJbcdbuXYbrrSe5kVf0WoJwScdfnneLr2xOhX18wQqM0UcZufYkT14GqO0VICPWWuKzNyfAOHpl5GX0K3l4PfVx4HGmZqhuIESOkR+EFp61eDPPnrORD8XBKzOZs7QAqCNV9osOLbDCcIuq4EHAv/SxyFEXLj6vmc9WhmQJffKw769aEzfkkt1kryJ4uMHdKPM3vRQLdjDjBljQTUUnMsV9RzvYUfDeJwwmOB/QTrsgvTX44NP0ynbOjXtrmxYfuusLL7mp4ZKRisWX8nwSIEeL/KyMOmojpioNCsWBmMJn4VJP68uTymLf36j4mcUwaEZ5rwLqs1vD+/kEETJXBNJ7FxM0QBnaobxW4buYdtt2wIDTIWOVqwe8IRI2AXmXKDuF8birXouTD/tRNj81Ktx4E4X2JHA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


2026/12/19 14:41, Alexei Starovoitov:
> On Thu, Dec 17, 2026 at 02:55 PM Hui Zhu <hui.zhu@linux.dev> wrote:
>> arm that claims something userspace cannot do.  The workload places a
>> victim A (32M file re-read on a 500ms pace, hooks attached), a filler B
>> (112M of file cache rewritten continuously) and a one-shot 64M anon burst
>> C under T (memory.max=160M, memory.low=64M, swap off); the metric is A's
>> pgsteal over a 30s window.  On QEMU 8 GiB, no swap, psi=1, kernel
> No. This workload doesn't need bpf or an agent. One write is enough:
>
>    echo max > T/A/memory.low
>
> Then reclaim skips A as long as B has pages to reclaim:
>
>    shrink_node_memcgs(T)
>      mem_cgroup_calculate_protection(T, A)   elow = max
>      mem_cgroup_below_low(T, A)              elow >= usage, skip A
>
> The prog gets the same skip, but only after A loses pages.
> That wait can help only B and C. The cover shows no gain for them.
>
> Tejun asked for a realistic case that user space can't handle:
> https://lore.kernel.org/all/5572f45165fa3ec7d16e1d17eb2c3fb6@kernel.org/
> Pls don't respin without a workload where the prog beats a static
> memory.low.
>
>> Patches 1-3 are Shakeel Butt's base [3], included so the series stands
>> alone.  Patch 4 adds a prog_tests harness for the lock-holder sample.
> Shakeel's newer RFC removes the call that high_policy() defers:
> https://lore.kernel.org/all/20261122024737.2741569-7-shakeel.butt@linux.dev/
> Then patch 2 has nothing to hook.
>
> pw-bot: cr
Hi Alexei,

You are right about the workload. Let me say what the measurement was
trying to answer, and where it falls short.

It answered the question Tejun narrowed to in [1]: "what's left is how
quickly and how often the protection gets adjusted." The three arms - U
(a userspace agent writing memory.low), B1 (a bpf_wq poller), B2 (the
in-hook decision) - run the same policy on the same evidence and differ
only in where the decision runs, to isolate deciding at the collection
point from merely running in the kernel. On that narrow question the data
holds: B2 decides within the pass that steals the working set, the
out-of-band arms decide after it.

But that is only one point, and I leaned on it too hard. The measurement
assumed dynamic adjustment is needed and never showed it in the workload.
A's working set is constant, so one static write to memory.low protects it
with zero loss - better than any arm. Beating a dynamic agent does not
justify the hook when a static knob beats them all.

The next version will cover both points in a workload whose protection
need changes over time (idle/active phases):
   - the program beats a static memory.low: a fixed value over-protects the
     idle phase and starves the siblings, or under-protects the active one;
   - the program beats a userspace agent: the collection-point decision
     tracks the changing need faster than out-of-band polling.
Only the second was measured here; the first is the premise I skipped. I
will not respin until that workload is in place.

Thanks for the pointer to Shakeel's newer series [2]; I will rebase onto
it.

Best,
Hui

[1] https://lore.kernel.org/all/5572f45165fa3ec7d16e1d17eb2c3fb6@kernel.org/
[2] 
https://lore.kernel.org/all/20261122024737.2741569-7-shakeel.butt@linux.dev/ 


