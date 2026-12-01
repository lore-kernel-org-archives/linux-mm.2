Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25C66606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=a5xrHR63
Received: by kanga.kvack.org (Postfix)
	id B4DBC6B05B2; Mon, 30 Nov 2026 23:44:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B251B6B05B3; Mon, 30 Nov 2026 23:44:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A3A546B05B4; Mon, 30 Nov 2026 23:44:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7E5426B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:44:19 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DA740140D10
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:44:18 +0000 (UTC)
X-FDA: 85494172596.10.DE1BC8F
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf30.hostedemail.com (Postfix) with ESMTP id BC96880002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:44:16 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=a5xrHR63;
	spf=pass (imf30.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796100257;
	b=CBxMNND2Lf+6zk5lm/78oGSwBvBiRzCCDr6qemMLQYH9wSG36/xcdpJUb9YilZ0jrcHZmD
	Pncm1Ql9E5lFnc7ICA55BarI/ofSgQMVbHvbCulzQeuxxzpsjbzz5yA4tpA9+IqNcUiQiX
	GoxgoAOLHFJbm2df3GIEigDKAnDuKdk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796100257;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EEY7GR97ijVjh66InHu6zGl/bD534D6M4kr3K4owlXc=;
	b=FKB1YEBwkRI+l7KYWB9f6Y+4RL85oV7ogW11rPzkAGZwVRUpC1pTg3z7tv7f1m2dm3Cjr1
	AtOEkahfIXCnYfvcdhV84+zefnuZvun8TbihVQdRSjnxsDncLFGVCdhPk40kBARElR3iLq
	xvfOI5RocpFFB0rDNG6xOkt44LSs4Xc=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=a5xrHR63;
	spf=pass (imf30.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9B70F1595;
	Mon, 30 Nov 2026 20:44:12 -0800 (PST)
Received: from [10.164.148.53] (MacBook-Pro-3.blr.arm.com [10.164.148.53])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EDDD63F86F;
	Mon, 30 Nov 2026 20:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796100255; bh=DCCBi73ar7cz/+7OvmrHjpJj7bskLpWlQvTKT80REb8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=a5xrHR6336XwDsUa4sJyT0RZ/RmK4awjBEcj+jhZaYYi1bVt6KZ74DwigWHLXPaBt
	 7+TFkrW25/esyD+sl+4KXvTNN1fz/CKxf9vT0iiDkylgGm8qyMw7UBETJfSn2ci4n9
	 ta6yw6wgVi7FkIPaqdqIKnV3G6EPXT6GmSAzOdxA=
Message-ID: <946b0aef-643a-4751-90d2-15763b84258a@arm.com>
Date: Tue, 1 Dec 2026 10:14:09 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: mm/mprotect: testing a zero-offset fast path
To: Chengfeng Lin <lin2530632123@gmail.com>
Cc: Pedro Falcato <pfalcato@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 linux-kernel@vger.kernel.org
References: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: BC96880002
X-Stat-Signature: odwizbpcq8izy5px68wthxw9gfbpz367
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796100256-303361
X-HE-Meta: U2FsdGVkX18cDL/rVuI9C3ZRLUUwtPXHh/C58K2CAYA5PFDszv3s0H75VyjqLbzDkQymfgyx0mZTbGPTWc4GREQTpKOw9O4x/+LyNzfAwErpvDnphLOmV91iRVmP5eNGEvhKvexdKmPOgpoFnTW2hehmc+TO5Wyo0UXXc6OFo42UxDtjg/wdwXFRjGgVVpF5ochjL+DQ4pdbRmjZRULu9h/CZhYR6SrusSiWbDrx2RoSk7rvy5NYMtfGoITKdBFQl0swJ/tpZK1BTrTChADTR5bOATfGvV6QY6wHTUo7gJHsYiDunjAsJkH8LQHrQmLHe6OuFUKeT/G4ws68Tpnd51p478dXVzcNNPE36KHAcF2xYgvXVOMw7aT/parVzDktHzVFDfFN9JSjfoYaQ+wgqABPWQT7SqMfacaxLXjWz0Jwcv2avuEvTOgm1vdQArYIWCmhlEU7lC7LeZfCA9u+QPETG/peDQgWw83KJh7DbSqysPi4XIZcisteuJGJttopDstcVt66nlmuOp6rS4V1nlLxDMjJE7aMTMkI5fDu3NQnv98umjy3KkTNFISo6IPZbnn1VcCw3HdqcNoMhcBXDK53OYU5njyF+f7kHAOI/qSpDaDylJAuhAK4vl2p2kLTUsM6BbnqEcVJhvlv7hzHuieMveSlomtCKzWaTGeGleIpgXhK6jV3onNZIpJrp37hhlWXOvzIsSZX/rurKL2uCplJgv6lSp4I/71E8orvGLcWUQVS1jNG0RrGBMK2O15ywKK/qgyPoj/s7MbojUJxs2CYFAisAfMq52EhWSEB4wlgpybAzErxlEiaOC7ZJm5r5R8SuMO4Pejpj2YotwW2jBBcm/jO7b9f/jIVVLQtgkeXd3uOiN6oBRM6W9yw/NcQOQ6d2DwQHd4C/0TQopNRO9Eqo4WeYlqbpspN4rqU4tno3xLM0JsnJTn2/lJTv3lkq1xDjegPDZvz4Q7FM4n
 5ngIIVzd
 JnwE/4rvMDWAqOc2Gh6syKaYRwj3tD/fzVjVcEwLMRzGBx9d1ffnPGvCeOhOQEFFv/cU2WSWKd8MYWGNIuprKYLak1pzw0mhWG+2wNdKgrpbccp28rP2piwgYdXodWca+vFwNFevvqZDJEPd/PCMZVHoDQkhQhxoYyi6U0B46ixVh20ySUaSyB5nZqB2PBuGMoeXDtq1Al7C02JjWsHYPOwIpsZKuR1B0UatIjC6Hcc8ytsy4RPa8Hz8KBWBHmNetJ4dhhQN6/PPyZnxxn6OKarOVrwbaqlD1wfhWYZ4oIs+JgiVkrGv9DJx6zJQ1/ODn4Wc4BFJ3ZUnXuuH+7qOIqaOtJWe3MrNNK/oU42WIg/+HeXOzo34yivfjj2mHXFfovbaFdggsxlRyPU0CyHZJuf7ADmATi8Tqonz+ch2+CX5IejtW4a0hukrO0eZixqsU4z21zxitHzlFhlX8NycZiYZtuTW7QaQe9ZL3ZVfLG4ishlA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 30/11/26 2:51 pm, Chengfeng Lin wrote:
> Hi Dev, Pedro and all,
> 
> On bare-metal x86 (i7-12700KF), I tested mprotect() with the libMicro
> benchmark used by MMTests. Before timing, it writes to a private
> /dev/zero mapping to populate its pages. It then changes permissions
> between PROT_NONE and PROT_READ | PROT_WRITE in 128 KiB requests.
> In a direct-parent / cac1db8c3aad / direct-parent comparison, requests
> took 8.1-8.3% longer on the commit than on either parent run. I saw this
> both with and without reading each page before removing access.
> 
> To isolate one cost, I kept batching enabled on v7.3 and skipped just the
> two pte_advance_pfn() calls in prot_commit_flush_ptes() when idx is zero.
> At offset zero the subrange starts at the first PTE, so neither the old
> nor the new PTE needs its page frame number adjusted. Nonzero offsets,
> protection commits and TLB flush decisions are unchanged.

I really don't understand what your objective here is, you have sent two
reports in the past as well:

https://lore.kernel.org/all/662955ba.f499.19e3b2cf478.Coremail.23020251154299@stu.xmu.edu.cn/

https://lore.kernel.org/all/7c9eeb21.1c04f.19efaacbb2f.Coremail.chengfenglin@stu.xmu.edu.cn/

If there is something we are genuinely missing and is a *real* problem,
please explain in brief. It is really difficult to read walls upon walls of
text, even more so with all the LLM stuff we are getting, and that I am
busy with off-list work so haven't had the time to look at the list
as much as I would want to.


> 
> Means of nine uninstrumented runs per arm:
> 
>                                    stock before   guard only   stock return
>   libMicro with read-touch,
>     us per 128 KiB request            2.462113     2.377241     2.456938
>   Separate 16-PTE fixture,
>     ns per NONE + RW round trip      2669.41      2591.66      2676.70
> 
> The first row averages libMicro's default usecs/call medians from all
> nine runs per arm. libMicro filters batches within each run. With -w,
> the pages are written before timing. With -t, reading each page before
> removing access is part of the timed work. The result is time per
> 128 KiB benchmark request, not syscall-only latency.
> 
> Request time fell by 3.45% / 3.24% (about 80-85 ns) versus the before/return
> baselines. In separate observations, all 8,192 batch queries returned one
> page and all 16,384 PTE advances had offset zero.
> 
> The second row uses another private 128 KiB anonymous mapping, with
> 64 KiB multi-size THPs, pinned to CPU 4 and with no page access between
> the two calls. I separately verified 16-PTE batches in both directions.
> Time per complete round trip fell by 2.91% / 3.18%. These reductions are
> for the two tested workloads on v7.3.
> 
> For the native workload I used gormanm/libMicro at
> 976d502afaa2d9b919564d7fa8a08fec286dfc89. The single worker was allowed
> to run on CPUs 0-19:
> 
>   taskset -c 0-19 ./mprotect -E -C 0 -D 30000 -B 10000 -L -S -W \
>       -N mprot_tw128k -l 128k -w -t -f /dev/zero
> 
> The v7.3 comparison used this diff:
> 
> --- a/mm/mprotect.c
> +++ b/mm/mprotect.c
> @@ -127,8 +127,10 @@ static __always_inline void
> prot_commit_flush_ptes(struct vm_area_struct *vma,
>          */
>         addr += idx * PAGE_SIZE;
>         ptep += idx;
> -       oldpte = pte_advance_pfn(oldpte, idx);
> -       ptent = pte_advance_pfn(ptent, idx);
> +       if (idx) {
> +               oldpte = pte_advance_pfn(oldpte, idx);
> +               ptent = pte_advance_pfn(ptent, idx);
> +       }
> 
>         if (set_write)
>                 ptent = pte_mkwrite(ptent, vma);
> 
> I checked mainline v7.4-rc5 (fe6ff8d5d675): both advances are still
> unconditional. I haven't measured that revision. I'd appreciate your
> thoughts on whether this small change looks useful.
> 
> Thanks,
> Chengfeng


