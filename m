Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F26EF606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 01:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EfYPhPTS
Received: by kanga.kvack.org (Postfix)
	id 609296B05B0; Wed, 30 Dec 2026 20:33:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B9E66B05B1; Wed, 30 Dec 2026 20:33:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D01E6B05B2; Wed, 30 Dec 2026 20:33:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1FC6C6B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:33:52 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 992DF1C45AC
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:33:51 +0000 (UTC)
X-FDA: 85602556662.12.166CE51
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id D31CE40004
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:33:48 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=EfYPhPTS;
	spf=pass (imf07.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798680829;
	b=jeCtSYjBmcT8i/65eMh5F3hX+CnjQrvJAiDp8FBSSVFsbaNNIaJbZIRFZJnAuKSqbA8zgn
	oodpQJteeaD9t2cBF8dYyPNH+FKoeUhmJnhtNFy+10Z5NAhvgY/E2FpDwbsGYIr/3/ZNo/
	cMh6e2LuZn8Z6kqtm80ZvRo2gnYbOY0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798680829;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qas2eE+Spi3YsXP6WIf/U3UkxRAyKSRIS0eGi5XaX/U=;
	b=TsqoLHZBChSQpXjkGEKw62ZVSshCuRosKlW6dtBvD0cgnCBqry9ckwdIJirYr/vF5llTlq
	uDwC+h7uA7CL5iSsPZAMIsC+qyG+kjDTnSLl03i39Hti6VwOPA6IoA5N/P8qcAnaYzvBPc
	OxaZwTRw0t1j7Aa7U6ID4YH1qo0jmBI=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=EfYPhPTS;
	spf=pass (imf07.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ECB2560233;
	Thu, 31 Dec 2026 01:33:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F0931F000DA;
	Thu, 31 Dec 2026 01:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798680827;
	bh=Qas2eE+Spi3YsXP6WIf/U3UkxRAyKSRIS0eGi5XaX/U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EfYPhPTSwnQojnEoNxyh3vIzaBEWObTQ8U+EtL5ZW+pudIrJ+bI4pbTbjVUBPIDNf
	 eSAFYLolYtaIoLyICn++W7YvHfhaga8zahsYsP+AwW0ETXXytjpEUkfIY5ji7uYFrp
	 hvlQeOFdlaDgGllZKdLx6eNX3rEpf8v9xF5mFIa4=
Date: Wed, 30 Dec 2026 17:33:46 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Michal Hocko <mhocko@kernel.org>
Cc: <linux-mm@kvack.org>, Robert Kolchmeyer <rkolchmeyer@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt
 <shakeel.butt@linux.dev>, Roman Gushchin <guroan@gmail.com>, Muchun Song
 <muchun.song@linux.dev>, regressions@lists.linux.dev, LKML
 <linux-kernel@vger.kernel.org>, Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Message-Id: <20261230173346.7dbb7f2a18f90f268d453bdb@linux-foundation.org>
In-Reply-To: <20261230095927.237372-1-mhocko@kernel.org>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
	<20261230095927.237372-1-mhocko@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D31CE40004
X-Stat-Signature: nhkk1119657m6cjd3i864hukobdnr1r8
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798680828-837703
X-HE-Meta: U2FsdGVkX1+6obT7nWaUAJqw6w6ZITGgCecIpJBR946Lx2PrQHu5aWVulNx26kXo9ZQ1VQkWwCDJAokDd2Lc55Xfj7twZsXjbXIG7M6BBdx2Tlk/M51ns7bNJCUJV1Fa8lyrAdmd+uI4nL1mMN3h/VdB/xGEVrXbEiGtCd7NtAPWw9H59SGOKQlnqybI7WddspM/WHqmAZDlakclNV2zmxk+5DN1rkH7+EVR3riFVZ3DnmwO55B6fjjn/84CHR/pHqLur25Fa0fARHHQkXqz0ZR+dt0Y3Ik35OQYY0RUPayVZZStOfvdpDvvD8BLfxTDJR8LEQrzUKsa+3WUKwuqUpGfDB1awP+PaN3p5oPQfPqJNGU56AizyClfWRRZK2szOxUqtnm1M9GQSPlQLgsQbWRnESxewQmjW6nGi78sm01E/06LWpr69cyYaqoz1l9Z3wrizOy1FD8Oc+agFKtsN14btSWY0tCLnwDsAcXHSWatoX+8jidhBMEy6inWPqLoD90HfHH8kHQKHCQ8/s+jQrTh8+Ol7D/WlOmcd5R95og7Y0NG2QUXVzLgBEmgTc3ws/MN9UbqDADj5HoG36BIeSUpZpt0Em7MwSWkmPmofSYxrXkpem1mbQ9mcrGpA1imuIs//9gdBUxxnRD+UWsoEhZ99aRnmEK0uo5gBQDSUV+2AFGrcXPpck/+sL7HA0w771yQwOczkZfk/GDlWRw9RpiF34czvRH7f0dUPY+O7DNE/szwBG/HTCcpWnnOyIBMqD2z2G+f3tWNafhKYDasBQKJKN5j7zHsmDVh2KXVZPT93hXPyyUoQ5/mVF35xj2xryBVc1iBbRw+7OfjBIo0PxHKSS7iEJXN9qiuSM796EK9esGG88ltcoXZ+MiziGdtlGzslvV4k42/gRe4IqZExpk59kYGIrch9sYXqY4YRyYhJdXh6A8OvlMIlMbAqbJjOhxf06j11JY3lwMZX60
 E6cCOEm/
 Px9YOJBd45hI6hVVUz4p0PVxl3iMAejh1toUUD31Onk13AY8uVIhF2Zg7ik4pKFwxqRFoEPSBWWZ0hHdFTJwk2qzoyvKlEiDXhjhQelrspvf8ks1+Q4zimsoiOPBFpa9FUXs3yhbFcSYA1a7JVCP+08edDYtbgdtQVIb4QmkmqH4umV7YM7GATe2oBBjYmsPdBU4u0/X51Ej6wHGcpJprT/J4ieKCg23MlltTl+m8rR08+C4zAgiFR7lnzL+YhTLB2aqmuNA2fNQpLdnjzq+3/lGWBEcIL2fin3XdhXt/FyHBnfbGUl7CdTMV/4kiA22OK/Hn31edcEzXAbEQrphmSzF0sr8+HdG++zsSMByA4DQcyvTTI7PC/gglK/gl9HadXwNfkVGUCOVYl2eenJ5HH5AGmUfnLykUJXk6ApSweChkKbIApb9VgS0TARn9mrlvYRgjNR9UBJnIhq4L3uEWoWF+GDmDLWvb/jmi7bir6ehILPm8m60movgDbuapVb+gaQVtO7zlHfEbeACYA2QFeMMuVXtUiAnkgn7XAn4QEd5dDLqloLqwPzrhRmYe5AwmvGWnq28PHkCt5XLe12nGgqVixUsklpUfpqMh7i+546zBi7Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 10:59:25 +0100 Michal Hocko <mhocko@kernel.org> wrote:

> From: Michal Hocko <mhocko@suse.com>
> 
> Robert has noticed that their arm64 systems with many cpus cache
> excessively and this is especially noticeable with smaller memcgs. This
> causes a bigger discrepancies between memory.current and memory.stat as
> well as cause early OOMs.
> 
> There is no specific reason to cache 64 pages. This turned out to work
> quite well on typical 4kB page size systems. With 64kB pages this is 4MB
> which is a lot even for systems with moderate number of CPUs.
> 
> Fix this by making MEMCG_CHARGE_BATCH page size aware and keep the
> current 256kB size so there is no difference on 4kB page size systems.
> Long term we likely want to make this more dynamic.

Some testing results.

The series addresses Robert's report.  Heavy and broad stress testing
didn't turn up any surprises so the code is robust.


There are a few minor issues which required weird source-level delay
injections to demonstrate - they're robustness concerns under extreme
load, not described here.

The remaining issues:

1: When a reader polled memory.stat while other tasks updated a
   cgroup, flushes rose from about 10/s to 160/s because "memcg: make
   MEMCG_CHARGE_BATCH page size aware" reduced the statistics threshold
   from 64 pages to four.  The extra flushes cost time, while making
   some small allocations visible in memory.stat sooner.

2: When BPF proactive reclaim was called with 32 MiB of ext4 file
   cache present, one call reclaimed 113 pages before the series and 57
   with it.  The first patch reduced its nominal per-call limit from 64
   pages to four.  Users seeking the earlier amount of reclaim may need
   more calls.

3: When a task faulted in 16 MiB with memory.high=8M and
   memory.max=50M on a 64 KiB-page guest, median completion time rose
   from 8.07 s to 68.00 s with all three patches.  The smaller charge
   batch caused much more frequent high-limit handling.  With
   memory.high=max, the same allocation took about 14 ms on both
   kernels.

1: and 2: are caused by the global nature of the MEMCG_CHARGE_BATCH
charge and are fixed by the split approach in
https://lore.kernel.org/20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org

3: is a serious regression, partially caused by that global nature -
~40% of the slowdown is attributable to this.

The remaining slowdown occurs because reducing the charge batch from 64
pages to four causes much more frequent calls to
__mem_cgroup_handle_over_high() on return to userspace.

calculate_high_delay() scales the delay in proportion to the number of
pages charged.  However, the two-second upper limit on that delay is
applied independently to each sleep.  Once the cgroup is sufficiently
far over memory.high, a task can sleep for two seconds every four pages
instead of every 64 pages.

I made some modifications to this series

- Patch 1 was altered to constrain the MEMCG_CHARGE_BATCH change to
  just consume_stock(), refill_stock() and try_charge_memcg().  This
  fixes 1:, 2: and 40% of 3:.

- A new patch 4 fixes the remaining 60% of 3:.

I'll send those 4 out now.

