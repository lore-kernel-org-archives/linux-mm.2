Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26DE2606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 20:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7RlGI2l
Received: by kanga.kvack.org (Postfix)
	id E2F6D6B05B1; Wed, 30 Dec 2026 15:16:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DDEEA6B05B3; Wed, 30 Dec 2026 15:16:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCEAB6B05B4; Wed, 30 Dec 2026 15:16:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 966B36B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:16:11 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EAB41A8ADB
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:16:10 +0000 (UTC)
X-FDA: 85601756100.30.7E7E21C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 38E7A20015
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:16:09 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j7RlGI2l;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798661769;
	b=PcVYP74//DjfW1xWn7WwdCiwHk3aMUgwoXm+re/QUNvCCauQ4AodA/JTmZedvV9MrFGsgH
	OPXQDonPB5ecRWpYWBDExnwaTrQ/7TCUlMCJ9cWkRhPBT3NRyiwttOAYTRp8AtToN4s/RC
	pcQmwXuTDfd9T6upgl+TIVI+nzkOmUw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798661769;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nu/0BQ4+goQAk9rfP+xgzGM/HUop8qhc4rsu5Kmtwhc=;
	b=52z4ZVzmzICwVZJ2vdcW7ePF7DAtjGolFMcDB27Ne8PPCh53eOiSoqGBM6TMplBRZaO1Ip
	IKP5mHgYUOeeWDkQOTa+I9oGpWySf6wRndx3hUixmN4UmVWuYnDrsVdrBfBcSKSoEsqpod
	p2UKmU/d5iAOiwacZWKaiLavYFdGXdE=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j7RlGI2l;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B21A760CB6;
	Wed, 30 Dec 2026 20:16:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 776E81F000DA;
	Wed, 30 Dec 2026 20:16:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798661768;
	bh=Nu/0BQ4+goQAk9rfP+xgzGM/HUop8qhc4rsu5Kmtwhc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=j7RlGI2ljQpGZRhHlouTUt5y8f45kRruXyo2PyJkcZh8kiK8UzUVSpkChXWzzivuC
	 CAwRZdrQOin+/4Hanf4tQX3TaA6z+40J4KE+1vMzZpH1UQ103cYWWJs7LzYoW+lHOy
	 4HxJy774LDo8CJF7eHRfJi3eOo2QcYPoSi6ABvoVv8EfXuHRfmkbsCbwc4es5jI/+A
	 kDGg3fri+CMenoxIa9nt2t/UuVs/B1Fh/GzwqO0ag1GpyFSLVGjBEY6xce+XJuDi4g
	 67KkFhOmCFP/BkXPorzxVWcs8ToIZiwL4H8AFM60cma/JY9RncvPuFz6zIzdU+xn4E
	 YIzk+OMqgI2dg==
Message-ID: <60f984cd-cac7-4b67-9dae-633099f0161c@kernel.org>
Date: Wed, 30 Dec 2026 21:16:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: compaction: skip DMA-pinned folios during isolation
To: Shaun Eccles-Smith <shauneccles@gmail.com>, wjl.linux@gmail.com
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 akpm@linux-foundation.org, vbabka@kernel.org, hannes@cmpxchg.org,
 surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev,
 ziy@nvidia.com, khalid@kernel.org
References: <CAF86v68R1FsBTuwPWCgLgREWmyC-9x_NKx6-W_AadZRBLnOEzw@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAF86v68R1FsBTuwPWCgLgREWmyC-9x_NKx6-W_AadZRBLnOEzw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 38E7A20015
X-Rspam-User:
X-Stat-Signature: xchzwutf8p5z5akodoreewwwi3pa4mnj
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798661769-899125
X-HE-Meta: U2FsdGVkX18OXBu+TJS0nM8ygpreLytspEWL5cNmYnIyd5eWUg3DZBhpQekh3t4RFUewlZ9c8r5eFYcYKv43HZGaLFcqbqN6XnL3EN71b0biQtjJKLvpdVXI2g7BbCDKlqfA/Ew4jV+eYjRcsih6v7atuM49DabQSirpQuX0MtBGLHrm61wUqaOToq3VjpI8LxRjGM+vhRCR/RekmMSVm3Tmcp53FmOJaC7QZk/Cf1LP/fUkj7emw8crZDXOAOSHTPVNl3rYI1IvW+LJ8h69jZh6V5YrYfV5qIrqOyNVkdyKYLhmz1B5zC2OhPMdbhKxHdyzVa7oPbvdPh7tYSoWPCrKR3vhf5wVuqA3NW/uYn/sSmPX1Kd1wBZuB9GMmuvLuH3L83bA3jpiYtA005z0+rljumbspQvPWvq9xOTuLq/qKULMpW53sFf6rEcBrNA+044xN6UlaRq0Rhlp0+ygAyCK+lmCS8B28XscEOjEN8ewAL8vnsdb/2/BOH+Td/NGl2Y7gfWHbYrs37F6lkH1VDIu5Z0z9viFB2sU274URvIwXvsDHfkPoIencBqR5uCOpKNLmySop0V3LNes3HLdHTEllTdY8fUoJnGDucuUQpT5Vc0F3MqFsbvdRDF4RquqXIdFNYIhKR7Ee7ydV5+sHjkLck5nnTIKa36ruLnEiS/r2t5K0WgeIBXwVpnMFEBk3FhQ5M8Xz7pT4217RfAd6LyBiTY9yIfTO+cC2ghQBULr0urW0iLZlHwwzfGxBX05UdwBCyA6ZqF96M0e5SNUQWrX2TaEzppGVMzweU3dL/HzBVBee4eD/yPOK+zvQMNWF8h8eKThBnQkZLBw61bw/XFqJYN/C5e7JuDBZVcimPJHiFgCLSL8tajEbKJKrQFjbpaz9WzwmdOTzltQNP5DSwllu9z4XMVh0y9+y5kO9vKOf06zTwX7YH0KLs4zZ6Nhyxf7I8AvmkXEedXxKNY
 voPTNC4X
 alwGm/wZruJnHbTl+nPiVjafJ6uwGq2sJLs+klj/9IcStugHGGqWmu+h4BQru8IqRmrKWgtPpSVi0BoWn06N854PTviNk/FC23k0B5m8z5uLdPa5FSca/x1hLITY5qYusGZ0SQux0iondm61hxizbnFXSFboaL5nkx7cYiB6o1DM5kNvPQk6ixm6hHD+HJttknnOR7jQ0CIlq3oz5AHKIg2suFXe6A2LXV/pBRyR3lI/DVYThkoBGeJ6rewALNZctf8NlLFuX95ZAs8G/T5Jv3YjHUJ8hZf2zQMb28x43abolwshSZ0QbbKQ3rGOUtH/audVN5X1B2vkR0gpPxOW1kYXtQd0k7Znq6q5sH2VQHQbCBt0BPDe5EzUzv//AedmcyKpnKMUqP/kxv5zeJZOb2Qf3ouQvSj2B0VQzosJJDywbjARyDHVpqp9jUu55B80rn98EdKCN3+l9dlcaf58sAx/I7llcjyvw+hIU0lUKrIW73cS7ckrn1RdTXisp1pB6aY6RcZ6ZsJ3LQnoD9X8MW4Znml1ksPNHj+fNVKu8TJr4Kie2zH0P76usIw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 07:25, Shaun Eccles-Smith wrote:
> On Tue, Dec 01, 2026, Jialin Wang wrote:
>> - shmem/memfd folios pinned by VFIO with FOLL_PIN | FOLL_LONGTERM [1];
> 
> Hi Jialin,
> 
> I think I hit a real-world case of this problem, in case it helps. I
> have a Proxmox home server (32 GB RAM, 7.3.7-1-pve, THP enabled and
> defrag both at "madvise"). I was having vCPU stalls during
> timing-sensitive work. I got Claude Code (Opus 5.6) to investigate,
> take the measurements and help write this up, and here I am. I have
> reviewed the findings and believe the analysis makes sense. I have not
> tested the patch.
> 
> - VM A has a GPU passed through with VFIO and 9984 MB of guest memory
> in a shared memfd (it also uses virtiofs), so all of it is pinned
> shmem.
> - VM B is 2 GB with no passthrough. Its balloon device has
> free-page-reporting=on, which Proxmox enables by default, so it keeps
> handing memory back and faulting it in again.
> 
> VM B is the one that suffers. Its vCPUs froze for up to 10 s at a
> time, while the guest itself had over 1 GB of free memory.
> 
> I recorded the mm_compaction_isolate_migratepages and
> mm_compaction_migratepages tracepoints on the host for 12 s, and
> matched the PFN ranges to each VM through /proc/<pid>/pagemap. Every
> isolation recorded was done by one vCPU thread of VM B:
> 
>   isolated           530,992
>   migrated             4,414
>   failed             526,578
> 
> About 84% of the isolated pages were in VM A's memory. During those 12
> s, that same vCPU was frozen for 3.05 s as seen from inside VM B. None
> of VM B's other 11 vCPUs froze in that time.
> 
> Host counters after 19 days of uptime:
> 
>   compact_isolated   43,451,829,742
>   pgmigrate_fail     43,206,536,129
>   pgmigrate_success      85,274,062
>   compact_stall              26,846
>   compact_fail               24,941
>   kcompactd0         58 hours of CPU time
> 
> I also ran a test in VM B twice: start and stop the same program 24
> times, over about 12 minutes. From inside the guest I counted every
> time a vCPU froze for 0.4 s or more. The trace above was taken during
> the first test.
> 
> - First test, balloon driver loaded: 33 freezes, the longest 10.1 s.
> At least one vCPU was frozen for 71.5 s of the 12 minutes.
> - Second test, balloon driver unloaded and all free guest memory
> touched once before the start, so that the host had already allocated
> it: no freezes.
> 
> I did not test unloading the driver and touching the memory
> separately, and I ran each test only once.
> 
> So the pinned memory of one VM can freeze another VM that has no
> pinned memory of its own.

Free page reporting really isn't the problem. The problem is a later fault by
the VM on previously-reported memory that the hypervisor discarded through
MADV_DONTNEED. When trying to allocate a THP, it runs into compaction.

Changing your /sys/kernel/mm/transparent_hugepage/defrag setting would likely
avoid the freezes for your use case.

-- 
Cheers,

David

