Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70FCB606A6A7
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 04:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=NzC6uMHt
Received: by kanga.kvack.org (Postfix)
	id 44B1B6B05B0; Mon, 21 Dec 2026 23:10:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3FD936B05B1; Mon, 21 Dec 2026 23:10:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2ECC76B05B2; Mon, 21 Dec 2026 23:10:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EE24F6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:10:37 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DE3E71A01BA
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:10:35 +0000 (UTC)
X-FDA: 85570292430.25.1EDC2F0
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2368A20004
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:10:33 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=NzC6uMHt;
	spf=pass (imf13.hostedemail.com: domain of sunjunchao@bytedance.com designates 209.85.214.181 as permitted sender) smtp.mailfrom=sunjunchao@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797912634;
	b=3kEwlAQkXz7/gwCD5ITmNtME9S0R7VT9tq0kXEXz8YGTE5uVv4vC7+JstM2GSFzcIgjFqo
	cuHWwPFGi8TG+ll425P7zLmCDDWk/vdWKPfr7yRCBakb0tKhb1SqlOUSuXfSv5I+PlPRKK
	ElB9nMnHW6dWM/Tei2pe11cZw+cyECw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797912634;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O9bqicNxq91/rI8HPSpyx/t2asy1kb/EduuA36ib4kc=;
	b=y/i/ygn16Pd2nS0218ZhPoADgq2iIbG+GAkwhTxsaUs97rKj9iL3gd3QW+P8BCp5Drua0w
	EvKh1QMYghFYfX8oyJvweWLbg2NoQFCEk1IeLISoT9exEKbQIJUZgJA36EvtnnawSDVui1
	1Wt8brWgFBm8WFdFActlRP8Mq9T/B4E=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=NzC6uMHt;
	spf=pass (imf13.hostedemail.com: domain of sunjunchao@bytedance.com designates 209.85.214.181 as permitted sender) smtp.mailfrom=sunjunchao@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f717c96531so2986835ad.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 20:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797912632; x=1798517432; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O9bqicNxq91/rI8HPSpyx/t2asy1kb/EduuA36ib4kc=;
        b=NzC6uMHtNF3oRz8ocMFp3nRmcy7RaG53bJFx+flqed6ElMhJhtULNWvVY63NX3+4i9
         A1VbNIQUhPzWrS8IvdgKgjOdZylb2kOfddcXhZ1tLHtuD3pPU/+eDsWZM6mmtxzwUnDs
         /OSFU59M9puNrXyBlfvnpcJqibfQxXvZcL528Nv/g7Hb9FJJIo+v1he0BCjUM1H0ELAI
         luBAj/6JjHq7M5ox9bOshMQJNz4pMdvtuWPF/DMAmPB3Dpg311emN0NNlpNVfzmeoiUm
         ck4RijfmXEI9mSJmZiOAKo5C685rLiDVWy/VK774Y715yy5MjjYOiSrZ2RnN7YEDlIJV
         X2/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912632; x=1798517432;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O9bqicNxq91/rI8HPSpyx/t2asy1kb/EduuA36ib4kc=;
        b=ieRV3jAzS5rzU85i7pdSum6Xf9uSzzz3Nqv+Vjah6G1DsyfEhGtwvVk7C2NivHhE2o
         dkRVmL1wVfZyzKnZ/Q2sxZCUKrkkwxTF/OY04+Nk8NFNgWpAk9+a/BeutR+bQVBhOfQM
         c2R0hiq5KlR/olVBMczeWhKMrCEEfaX3iRvlVP1ZdxE0F5IZk6OHSgar1dI/+4taPkSG
         IFluL5NYbburvW7Kxea5OQSlAHfPRyaFOiHEgKv4bUkaN4KKAv8Tqp4fe678XLJXePA/
         xq1NiMjZKjETW8t1q/irEQpxvCLd1FWJydKiFuKPzfzbi6fjVZhARSAY4cQ5HXR7ARKg
         gSgg==
X-Forwarded-Encrypted: i=1; AL+hErHrPa9HFVQgWPXJOVABuYxNhEXfXr71R/kcZ3UDnkkV/yAaZ3o2IrK1zqoWDniN1uhB88UiU30dhw==@kvack.org
X-Gm-Message-State: AB4q+uHgSjMEBsFcA88joIYeXyXZMCSer1XerkbIbjWBgvEWlEqQ6nsv
	FnHv9NeWjOG/0WQdkHspYg8PxEJ0g4N0NSMrp5oXD5Zl9jIiffiOo2PCNBNi2Ff5jm8=
X-Gm-Gg: AZFdTZfpQGSZqR4A4ZatPvKKs7FVcn7PXM6H3LuKPvMYTl1Xq6KxOuiA6q5RyA4Kg7q
	yBN5fNtaz24ATPfG9SNtPG165FEoJycV9VEOWSKeBFEG6kDx84WIo+kAxDvxFvbKaBIUWXFKgZk
	VG1bmAi/EWjPEZfI1w8D3DmLnvgW0i+vtihZjw/vr8nybAAmnmNXrQvpWjZ7BvtZqM2XLvQBB6g
	IL7wGAqQ7gAGAVumNK9HfTun/VpBa9yllD9pQev8yGJoRhrQ54wJ6YSq8EXX/F+bnIG2SRdLxY2
	515x7bYJzUUk6R17jVR8L73f8z8gTwnOfmkTqXHkwnXEnkh1aJG9yW/oeECca5StBcA4LnNVb2Y
	JUpo8IUlFXSRRNbGME+eHXNl4TxG+d8DnAxMxOgTDMXd9HAkF4wwyph1sSWUAv9gfYaku/X7j9l
	U4L+rzbK+alihomn1I7i+vCw5QC767cp5eJUZpluj3Bjpd1cXNmSrOBjjDB63NIzscCzw5yTFsq
	0FodWYd7o6qelXupI3WAgLF5R0fxUfKZzi9aKWcY5f1Kp1sxBI/Vbqdk4jSIW1o4NCzyBLVbVc7
	9HWo/DwksNx/pHUYlZS19Iiy3Yt8m+3WSRj3h8aJ60J03vHJKm80NASQ+Jz5zVMcZuu9gkR1dZi
	DjMpcqtt4Rooz0l+jRw==
X-Received: by 2002:a17:902:fc8e:b0:2f3:fd5a:8d3 with SMTP id d9443c01a7336-2f77227065bmr5875075ad.67.1797912631640;
        Mon, 21 Dec 2026 20:10:31 -0800 (PST)
Received: from [100.81.23.93] ([61.213.176.59])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a072dd7sm58449435ad.0.2026.12.21.20.10.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 20:10:31 -0800 (PST)
Message-ID: <8d4111f7-06eb-4132-ad05-e0b7a52c288f@bytedance.com>
Date: Tue, 22 Dec 2026 12:10:26 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] backing-dev: convert cgwb_release_mutex to
 rw_semaphore
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Tejun Heo <tj@kernel.org>,
 Jan Kara <jack@suse.cz>, Jens Axboe <axboe@kernel.dk>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261220114842.3175722-1-sunjunchao@bytedance.com>
 <20261220214435.0564bd1652dcc1aeb64eb2c8@linux-foundation.org>
 <e413d2fe-61e9-4a97-a215-03104b05f3c9@bytedance.com>
 <20261221130534.5d259c40dee0122287bbc72f@linux-foundation.org>
From: Julian Sun <sunjunchao@bytedance.com>
In-Reply-To: <20261221130534.5d259c40dee0122287bbc72f@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: iezgnnuj1s6e9pdrw9f8i1txcygbnm9y
X-Rspam-User:
X-Rspamd-Queue-Id: 2368A20004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797912633-158466
X-HE-Meta: U2FsdGVkX1+DsbLUSEEN1vb385Us0PaCIrmc4UzgN9QGqF5LwT+Mg3jhS0kh22vCRuegjAqfVdgL0dkaehZFMWsT4D2WeSGOAkEZbYcOrJx1sOakR7GBeci5HjV4Gdpqy8sY8kJdkseBiG07GEv7OwyfNsyVjQH6gHeCJ2naBHhH1RPCejkqARr0epDmdVLBty9f6wZ2K8CVBNfjNnQGAaLEkSCFJY5JL4uc8T41+3WbALX1EvLqcW/aP7kJnaFEq/Wod6TmQko9yh448KG129qanzeuL4CKL/ClFwY+Lg+F9mMmHPZuNjUkh8lXG5BcXPLoYEP+uNVJr/OyWj4G/hEuRDGeP3gMzLoc4yJk10Vt7ZlE0a0YXrFJruOrb3D8T7srGSUXzFMOjJOty/UKxoajglHE9gJ6hkaNSNB6DWe3BrvhTkVEmAkR6XOELfmRbMNvRdb7AXRyQeATN/sn8UXLMNZWMei66PH3bpKD3qpA5d+TbsfwDwI4I0yMfptgwEOvRBBoImjODVyfOrzvAYQ22RgEzpJpoTa4ZAMJAaLVYl0WxuG8TENU0BTfy7DzUsfOe9+WQY12QsWrz7r8b+/vHNZiwWDZzDqZlXD40Pt98L5XsyA3SwHLAjNXvkSGHUvtqGSySqE9r7YS0ppg7STsZmXPgeiqAE0OdfbMETl1rOKUXEQ66BZPxMliCNULnMCh1wGsQyhkztq4QKxv0encfFMS+LB9xbIjmGYAan9a3nRumBnehvq567lDh12FIyn9L+55QKDeH1DGx6/NVY2vd3vg/0VYDBLgx02Mf2CzYwBKZD11Hu3EzqJ4vVL/06EBQqBAchpqANih9ms8yjsIKFixUL3mXf7VLyXFs4zMTK1c4sypDs8hrixljPcf9HmbmBJr+B6TqU4FFFfR+Y2k7pCBmdg/Y/NkxyUZ+RaLqMNDA3aXe4lUkSNnn/feSf1VQiPMNvZNVmU8B3r
 WR0SNd1f
 QYUjoKmkb82lPH2LPkwrS1YC26uioGbPY4uBb3ika0XdZgcavgTib+P+eBUooIWIq5UzEEUNitVyQFLaMe9WJ2SYPjW+yC5bgexx0l3CNFusCHSHY64YuV1TtNcPcGsmt3FKPz+hCTC29ZyBiydWqizKI2391Is99RMnZDNrCxAEo35I32jM79M8NS/VhWK/YdbTZeCdKWMp5US7ehPkQQr5a2+2U/ZotE09OlNw46DahKJrMhSYR8lRRHluktt1MNnFDussIsfoErMI0GyhiBe0mFrHmAa1ovVpSsu4ASbR84K0u+VDFTPtTwfUsyB80nTDymjSPKf3bRfVtNA/CNwHv9cISY/CdC0u6rcwKft9RFr2rcoyjVu/Q4R6hdl9nXs5Ihs4TF9gQON5SpYz73JXVbJM6FJgoY/TOX3H2jIFFqAmMYObEjahKCKsL3qapA3Yw7TYw7OLuGc98zQX8tkaSZqy7dQPRmtK44OokYuLUsao3k29HKwaGws7prpLySMficufzYj29DaaZvzMuEuE8+yqqR+pUU/ttTk1J+uafYENMoeDwbsyqsYQ26+98PKEa0jHx2Y2wPwBYjvbrWDWYlIw7hji3alLFTqNdw8XDLO/P67NgsiuT5ME8i6L0Nv8n3DVA8qpsvgNKJyiYYKBlCw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 5:05 AM, Andrew Morton wrote:
> On Mon, 21 Dec 2026 14:12:27 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:
> 
>> On 12/21/26 1:44 PM, Andrew Morton wrote:
>>> On Sun, 20 Dec 2026 19:48:42 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:
>>>
>>>> Commit 3ee7e8697d58 ("bdi: Fix another oops in wb_workfn()") introduced
>>>> bdi->cgwb_release_mutex to synchronize cgwb_bdi_unregister() with
>>>> concurrent cgwb_release_workfn() executions.
>>>>
>>>> Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
>>>> CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
>>>> writeback structures on the same bdi can execute concurrently across
>>>> CPUs.  Using a mutex serializes all of them: if one worker stalls in
>>>> wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
>>>> cgwb_release_workfn() workers on that bdi block behind it, delaying
>>>> memcg/blkcg teardown across the host.  We have observed this in
>>>> production, with multiple cgwb_release_workfn() workers blocked in
>>>> D state waiting on cgwb_release_mutex behind a stalled wb_shutdown().
>>>>
>>>> All operations performed by cgwb_release_workfn() under the lock act on
>>>> per-wb state or are already synchronized internally (wb->work_lock is
>>>> per-wb, cgwb_remove_from_bdi_list() acquires cgwb_lock, and css_put()
>>>> and blkcg_unpin_online() are atomic).  Only cgwb_bdi_unregister() needs
>>>> exclusive synchronization against in-flight cgwb_release_workfn()
>>>> workers.
>>>
>>> Looks like a decent change just for more-concurrency reasons, but what
>>> is causing workers to get stuck like this?
>>
>> Inside cgwb_release_workfn(), wb_shutdown(wb) calls 
>> flush_delayed_work(&wb->dwork), waiting for any in-flight wb_workfn()
>> on that dying cgroup to finish.  On multi-tenant hosts, a single dying
>> cgroup can stall in wb_workfn() for minutes (e.g. draining a large dirty
>> backlog under tight blk-throttle/iocost limits or slow/degraded storage).
>>
> 
> I have a reliable repro for this stall.
> 
> tl;dr: your diagnosis is close but not fully accurate.  This patch
> doesn't help.  This problem and your colleague Jia's
> (https://lore.kernel.org/20261221144045.20429-1-zhujia.zj@bytedance.com)
> have almost the same root cause.  A workaround is to increase
> /sys/devices/virtual/workqueue/writeback/max_active.
> 
> - The stall is not a cgroup draining a large dirty backlog:
>   cgwb_release_workfn() runs only after the last reference to the
>   struct bdi_writeback is dropped, every attached inode holds one, so
>   there is nothing left to write.  The release waits because its final
>   wb_workfn() run, requested by wb_shutdown(), cannot start: all
>   max_active work items of the workqueue bdi_wq are other cgroups'
>   wb_workfn() instances asleep in blk_mq_get_tag().
> 
> - The stall lasts until IO completion lets one of the sleeping
>   wb_workfn() callers free up a bdi_wq slot.
> 
> - This rw_semaphore patch does not shorten the stall.  It moves the
>   wait from bdi->cgwb_release_mutex into wb_shutdown().
> 
> - Your stall and Jia's have the same root cause: code waits for a
>   wb_workfn() run and the device makes it slow.  They differ in where
>   the waiter is queued.
> 
> 
> A way to attack this might be to prevent exiting cgroups from getting
> stuck waiting for a bdi_wq slot when possible.  The common case is for
> this path to finally obtain that slot then to do nothing useful with it
> - there's no dirty memory, no writeback is in flight, wb->work_list is
> empty.
> 
> This won't help Jia's stall - there a waiter sits on one wb's
> work_list, not on a bdi_wq slot.  Fixing this looks...  more involved.
> 
> 
> 
> So I dunno.  Maintainers call, but my vote is "do nothing".  I don't
> many people are hitting this and you can work around it by increasing
> max_active.  Mainline defaults max_active to 1024 and your 5.15 kernel
> defaults to 256 so maybe the mainline default is enough.
> 
> 

Hi Andrew, Tejun, and Jan,

Thank you for digging into this, and especially to Andrew for putting
together the reproducer and pointing out what is actually happening.

You are right -- my earlier diagnosis was inaccurate, and converting
cgwb_release_mutex to a rw_semaphore only moves the wait into
wb_shutdown() without fixing the stall. Please drop this patch.

I checked our 5.15 production hosts: on our 2-NUMA machines, bdi_wq
currently allows 256 active items per node (512 total), whereas on
mainline it is 1024 total across nodes (512 per node on 2-NUMA, or
256 per node on 4-NUMA).

I will confirm the exact root cause on our production hosts first. If
a kernel fix (such as avoiding unnecessary bdi_wq scheduling in
wb_shutdown()) is still needed, I will test it against your reproducer
and follow up after the holidays.

Thanks again for the review and feedback, and happy holidays!

Best regards,
-- 
Julian Sun <sunjunchao@bytedance.com>

