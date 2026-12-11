Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8EE3606A681
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 06:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uJawSWRf
Received: by kanga.kvack.org (Postfix)
	id B17046B05C7; Fri, 11 Dec 2026 01:27:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC7326B05C9; Fri, 11 Dec 2026 01:27:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9DC516B05CA; Fri, 11 Dec 2026 01:27:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 72B196B05C7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:27:12 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B3451160905
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:27:11 +0000 (UTC)
X-FDA: 85530719862.14.52D3980
Received: from mta0.migadu.com (out-241.mta0.migadu.com [91.218.175.241])
	by imf25.hostedemail.com (Postfix) with ESMTP id F1E2DA000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:27:07 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=uJawSWRf;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf25.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.241 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796970429;
	b=NenmGv4nVRHtedd8x7z+fM53+3r61peDh1elhblTrA7be9ag6blKakj3PQwOJNb4ukRllI
	RlZXtlQ46NqiKYxu+Wg/XFcWDwJ7xAceDAaCUj7oEYgHojQ1Y28HzzQaApoYm8Nx42TaAu
	l22dVXEpy+4eBSYLYJ0ObyhGgf9LUrA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796970429;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7sIAjqHsqIXG1st4xevBDaJOnHBBg2xSEGPeJLegICc=;
	b=BpP6llpCfi0oaJyFIbavCzQm5pP8u4NTNru/4ZeOFcmesoVzaam1WiSj6fOPlXMRxdhn3o
	rkyHWkcxUGKpr8Cd5dX2FcCm/NfWMKdLsjT2Xdt/9sRrY0saN6AA1dhLkuZp47eoCbXDOy
	goriUo6Be6XQ1tKVELP8oTsNcO1G+H8=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=uJawSWRf;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf25.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.241 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=42/DsMOGA8M8wy/zHshi60UrAE72A46g28wVJnf8liE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796970426; v=1; x=1797575226;
 b=uJawSWRfV3rqAxTHwziOnl7sIYwPh6PaADtVuyKBOacLI2I8dcLkIgr6V5vYF6e9dCYl7q7o
 UP2rcjIk9vBWP3aN3fqSCx76L8tpatBjwo8QGWnMxit3/LxcZj5q510UtvqPxrGjFJqF0gCF0TJ
 WkWiedb1ADhQhx7/pwEKwbOw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 742bd4feabc48bf9;
	Fri, 11 Dec 2026 06:27:06 +0000
X-Mizu-Trace-ID: 742bd4feabc48bf9
X-Migadu-Flow: FLOW_OUT
Message-ID: <8682ec45-d1c1-4c4c-b77f-b3794a5bb5f3@linux.dev>
Date: Fri, 11 Dec 2026 14:26:50 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 07/10] mm/vmalloc: undo what a failed vmap_page_range()
 installed
To: Uladzislau Rezki <urezki@gmail.com>
Cc: Suren Baghdasaryan <surenb@google.com>, Dev Jain <dev.jain@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 linuxppc-dev@lists.ozlabs.org, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-8-hao.ge@linux.dev> <axmSYSASzxsGQLou@milan>
 <2f703c03-fe7e-4eb3-b39d-2c80f79d0cfd@linux.dev> <axp9dfB6gVAGu0UH@milan>
 <axrc9EENNEUQMr7m@milan>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <axrc9EENNEUQMr7m@milan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: p458t3ipek88dzgictdsbduxzgieakyj
X-Rspamd-Queue-Id: F1E2DA000F
X-HE-Tag: 1796970427-110284
X-HE-Meta: U2FsdGVkX1+6qgy77P2glToHBX8grCzekMatNw5HxYb7At8a/eN71dcul7mdeMUf0JBjqYak5/JQo2yQhj3syH6JX0CaCK1PrYaxmm2BB2QkseduAEc12PkSnuRnW1CYGhu+VoNxsVnMHKWLRC32Hj5A/4SCOyngeCwqRAcuXwMTP4i4zCf+KF/QsE+jxHUpbEqUSYezo8Lj3eEk9kmVURPq8fsAhIB0IuV2VMKShwxEc7FZa18dQ/vlXJhw+pmmB6/hqQLFNdVKQkNh55g1ahigJHybpXTYltyJ3UedQwd5du/d3FCMTHO79147PJWF9QE6Ycu8wK4pm+5dIhpHnMLdVVlpLzGKwkTTmUcFkg03575+LPA+NrhV8cPd2q+Ie4V1HckzJZ9HG5RiAcZ/80j5fszwjxcgcoTOKHVuWrIYkreYiQu/6dsZayLyqtqaARsf/6cI1CZ4tDQl0wJh0jGm8a+qJV+Wy8UB4iu1SoF6fNH9n+lG2FJ+89DlSzFce1bxnnZdd8DN690IZeysRM4IFDlvhJECY+3z481xlNz5wkR1MqCdjlpJY+RV1kkAp0uc7C5sdJjTfu5ja6yjylVY7UPZeEuLftrd/lLO/VZcHG+OKamQHsqOtzgVpnHLPuvTzwpZ6VWjDnNs9F3MhzEw/5mxX2p056PJXum2IdSuiYKI+Fykxf1dsvgSAciSF0s9X+PEV9KivaUBlX4UqLnXMgj2FCROw0djGLEaEoqCs/YHIuD52OMJ7VCPHbRxfzeHsJWj8+Qy9+Ch0e6Zk/wNOtlf256jtPrrFONCnc/514pKvG7eeVGQ37MWcOCQD+iVEKP3Gw8W1EykcGaX82Cv29e/ahNABiq2f3B8+Br+/Xp1u4aRsy796JnZ3qqVbqo0pv8rBd4HoMCVQdwWfSMWg5EjRFX7fJ4UI7sd6M21w7g9E+inKmNiSwf6ajYJYBDPvMcX2C9nPP2AA7v
 Xw1KahoV
 fcF8VOdzdZWeh3ucZIeUeYzmQbJUWMWydlNeqA9EfJ0EfxOApJ4tR1s4dgib6dkB843HqPEuNmQTNTRjpjz0gh102nBG5g9GQA6u9a9sHb/laglto7jzifTrsNbax2G4dkZjX/PJN80k5iENiP0+gzxJm4T8mgXERuyfd6hCj0+Q2m+8yOjUQJHnUOviVLA2MSlZYtvdvuXGkJx0xKwqbnLUyhs6UVh99wwMyLWWbo4jb2zURXQSDfNoX7+Or628Vzlf9D1OBZnKc6fA5f0iY8vc0OPDC1tvdQZYzixy0dnWNOGgD9Kz7IM+/ckFfpGw2Y3pGYR/s2wRRNLOTo3Kh8g9fye1NZsm/fAJl44fjZzRcvkmdXTOHCzl12dnhzhJir3tDJ0O2UQukuqTTx10uTUgCOQf7yOG5bj1Ra7oXvKnnK0MHmsKwv1MtCBR8eykCTZzOuhB5kn6ZW6XvQ9dkE772OjDIpIPktNUNiMBDaYbKR3hotDmqYS8GpK+nv1Xszt0swG3dRClADKhMU2S/8E/U1j8IYG1Wty5oCst+cIptL9sPzrlJh8uFcjsPEftnPvUdgLCCcz+pkQ8e+zKoqQcSibDUhZhEL5uKl9cEnO6RB3s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulad

On 2026/12/11 01:10, Uladzislau Rezki wrote:
> Hello, Hao.
>>
>>>>>  int vmap_page_range(unsigned long addr, unsigned long end,
>>>>>  		    phys_addr_t phys_addr, pgprot_t prot)
>>>>>  {
>>>>> +	unsigned long mapped_end = addr;
>>>>>  	int err;
>>>>>  
>>>>>  	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
>>>>> @@ -372,11 +384,26 @@ int vmap_page_range(unsigned long addr, unsigned long end,
>>>>>  		return -EINVAL;
>>>>>  
>>>>>  	err = vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
>>>>> -				 ioremap_max_page_shift);
>>>>> -	flush_cache_vmap(addr, end);
>>>>> -	if (!err)
>>>>> +				 ioremap_max_page_shift, &mapped_end);
>>>>> +	if (err) {
>>>>> +		/* Undo the part the walk installed before it failed. */
>>>>> +		if (mapped_end > addr)
>>>>> +			vunmap_range_nokmsan(addr, mapped_end, true);
>>>>>
>>>> Why do we use vunmap_range_nokmsan() here? Shall we just remove PTEs
>>>> without flushing? Since the mapping failed and should not have been
>>>> used.
>>>>
>>>> Just __vunmap_range_noflush()? Why do we need to flush the caches and TLB?
>>>
>>> Yes, the mapping failed and should not have been used. But we
>>> cannot guarantee that nobody maps the same address with different
>>> pages later and then accesses it. We do not flush the TLB when
>>> mapping, so the stale entries stay wrong until somebody flushes
>>> them.
>>>
>>> This is based on my limited understanding; I may well be wrong.
>>>
>> No problem, i also may be wrong.
>>
>> We have a reserved vmap address space, i.e. via allocator. If we
>> fail to setup PTEs. Do you have a real example how, when and whom
>> it can be reused?

Yes, back when I dug deep into vmalloc, I was already impressed
by how well designed this whole vmap logic is. For the users
that go through the allocator you are right, the lazy purge
covers the reuse. But there is another kind of user: it takes
its VA once and then manages it itself. alloc_tag is the
example, let me show how it works.

At boot:
	vm_module_tags = execmem_vmap(MODULE_ALLOC_TAG_VMAP_SIZE);
	module_tags.start_addr = (unsigned long)vm_module_tags->addr;

execmem_vmap() is a __get_vm_area_node() over the EXECMEM_MODULE_DATA window.

So the whole tag region is one vm_area, allocated once. It is never returned:
there is no vfree() in its life at all, the area sits in the busy tree until reboot.

It grows on demand as modules load: module_tags.size tracks how far the reservations reached,
vm_module_tags->nr_pages how far the mapping got.

For brevity, I'm not going into the code, just describing the concept.
When a reservation extends past the mapped region, vm_module_tags_populate() needs to set up
mappings for it.

vm_module_tags_populate
    alloc_pages...
        vmap_pages_range...
            fail halfway

Even though alloc_tag disables further population when vmap_pages_range() fails, it will not
attempt to call vmap_pages_range() again later. But some other module might adopt the same approach
to manage its own memory region someday. If that module does not disable the feature after a
vmap_pages_range() failure, a subsequent vmap_pages_range() call could trigger the issue I described.

So to sum up: callers may grow and shrink their privately reserved address range via vmap/vunmap,
and we should do our best to support them.

>>
> OK.
> 
> <snip>
> 5.10.2.3 Details of TLB Use
> ===========================
> ...
> Subject to the limitations given in the previous paragraph, the processor may cache a translation for any linear
> address, even if that address is not used to access memory. For example, the processor may cache translations
> required for prefetches and for accesses that result from speculative execution that would never actually occur in
> the executed code path.
> ...
> <snip>
> 
> So, TLB has to be flushed.

Right. make sense.

Let's think about how to fix the issue reported by Sashiko.

Thanks
Best Regards
Hao

> 
> --
> Uladzislau Rezki

