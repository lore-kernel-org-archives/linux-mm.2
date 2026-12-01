Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C85D606A6A8
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSRhIMo0
Received: by kanga.kvack.org (Postfix)
	id 42D206B0614; Tue,  1 Dec 2026 11:22:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38E906B0615; Tue,  1 Dec 2026 11:22:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2571D6B0616; Tue,  1 Dec 2026 11:22:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DA5F26B0614
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:22:16 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2029B120478
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:22:14 +0000 (UTC)
X-FDA: 85495931388.13.DE0824E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 2CFE5100006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:22:11 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZSRhIMo0;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796142132;
	b=u0HyGR6B6xxFeqDYBWkl/pirfLAJ7ccvEsVATGVGJvp+iAgOhuC1f9yHCxfkyt85diYcdG
	nDzD+MBy8gQBPtTt+JyyFOs+wxkO9AUVPhgRkvdGPeIhNPyKOlzYssHhw74PqUKvu+a0My
	Pl8zdTVgRGFrsW40N5HZpQZg5sGn2ac=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796142132;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=At/lvLri0LZwIOq4D1UIJeVMa6h8kXlA+ezHsTl+I9s=;
	b=NKXGir2jQjMfmpP51agQYzuQmtWu/tS7p72bqGpMK4gVmmvMQ5UsP4u5kRRDlG9pHbHqqp
	+NRKGWd06YMuYBN3dh3/6AEQudPDhXn2K9LvyWJa+jinAVMF72XT9vXuUf3Tcx4LI6ZVt7
	00GI3inUeLckMbw9Us4tkXLyH/StZ7s=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZSRhIMo0;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E9A6E43767;
	Tue,  1 Dec 2026 16:22:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E08BB1F0089A;
	Tue,  1 Dec 2026 16:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142130;
	bh=At/lvLri0LZwIOq4D1UIJeVMa6h8kXlA+ezHsTl+I9s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZSRhIMo0JvF35MexR++kE/TwGtC4kZiRAF+JbdvRzIpwAYky5hsMGdr2z+A70BC9b
	 7RtKX8n9rXwWNQVu4+A9He/1eiu8DNYaUBGoPGm9id5Lq77L6lwifB/RfKHYmDVugH
	 VD/fbcBGQb6nN8aNi1iWSdeP2Mxp4YvLyODliWUff3yY+0esYoasN0rY6214JnOY+6
	 6pQC7gKiXqtgteXNRIuvpztYyAHw8DqMfjAiXFVIbh4EMRuftM37pZBG9OigqZC7vF
	 88dVRH8zvsigQg+ir+P6Va3EC7IlVpybU3JbrIS1TVVcHJtcrYsYEKiRRCUWoj+slP
	 CL47gykhZtrIA==
Message-ID: <b9714a42-e690-440b-8eba-474c6b8dcfbf@kernel.org>
Date: Tue, 1 Dec 2026 17:22:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/3] selftests/mm: add a probe for FOLL_FORCE writes
 through /proc/self/mem
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130173950.41003-1-ndokutovich@gmail.com>
 <20261130173950.41003-2-ndokutovich@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261130173950.41003-2-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2CFE5100006
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: xofgqxpeac6ipxsszqhzfhp9yhfmfb9y
X-HE-Tag: 1796142131-131712
X-HE-Meta: U2FsdGVkX1/ERAislCZuwf8X5d9GSf+zbCBmdzHGbsMLB6YAbbupACIiKmouwD/XCjweOQ+Qsi+DVyzqR28fTibfFBurd9o419k1s7+PwFfZEfz0pjm840f/c5vQlZrmM9oiizl+OW44hq/y+p1Jiwk/FssVaPgv6OU3SqyZrFGIKPxzJIU3QEjcyn9cdgt70dQ7myOIwUm31mkmzJivugKcRL0mawZEl3NJ49qVLyxXt5IAsm/8AFtibbMZ18mgAXF7Pc9iSkMT3nAfIIILezHy/wMxbEClkrM3EiiuLqL14Nz+sqkYHQKw4yNjmW8xgfut2Kfes6k6CC4IemtW4Qk6COEjdeq1bcNUHsdyBRu2Z/FmmsYG43NATctKQ//yGMmqbn3fQ9yKOU3xIg8OotSZMotLjNDpfuqzzn2ehGhfayjPnntCo8gIcGDHWVs07nA0+qjL7D3zc4RjG/UKWOYHs6599gsL/LPKVFFXn65jSHehcAE0Yq5vBvo/S8Ay76d0GCzw4DPKXGs7MGvmahH6Xi2uCmlum6RScLpdbA7ha7pp3sffCrBhE+29yQjH/Za61DdUKHJLJ0mOh8G635FCehGHeNrTV6by8pwuaZRWM4b8QqmRWkVZ5LnT03IuD1azb0UdnahumjF2PvYTMB2iwGnR1DN5yWymqVICAtX8pWgXzteFlEuckL2z3Gqhccg9TJSnKE1rMvpX6eiYpLN8cLNWQm+MAw+syllQU6t9CVZwBs6Op/oMlpaaAOOjZQOmATgPjvpVsmq2FFOK+GrBWF2UUby0iTGosOe4r0XrqZBjcOSQeJCITzqNg9+qJn92SnKuQkHWaJMJCaBv4u72/p96kWztHb5LRt3r1hLNJaBw9e+8kZRor71n0DSt+JSdFQU5bAo613IBskhrfxnWVUVux3nrgtuE5zwxv6qCS9OcglTjVnVGZ5capGbSNYbLrnEKF3unUjMu0RU
 1IKssQPV
 9pnNurimF3/UjDmHVB+KsmZcMd1lg1oc64WLHXs8uSsM8RyYgMPGXIsef/OySrF6uGS2O1mnVAbK5JLIB9Qg5esgbH4Jt9QgZBFVcbLuAEVXTkQYr/S85ROnhIOhThl9rT8CviDFtf714V8tBcipjrRBsHNkvsUYxGrGRpTLi50Bn3U8YHH4c7Z3gV5sQ10AhArEkb9676+V0dqo6H2mnHGOJKwcgO1oeSi2gc1R2i/O93aQHO/1yPZhVizKqdOtGIDkGsriNNAhbUwa/dMMtoD3oshOpGMT0FtAbML4onFSQkqS8WZBpqPuJIzrf9MoQMDmLyMWUMLmuSm58V/nmgyK401mkvIwP4icozp1TjaYruOYwFePBaioTneJgazGy3NFkAYyr3VfVprS4tu/j759uzlj0+p+5zspbk3y8AtJDk2pKvJnrkDKVkr6Hs1bcvz0iPVFxHgn/QSSoIMTjZLbsZul5NSGfaRAPJT+ysh5b5/bT95tehJDUe3QeSN5A5uzVrGw890Bqxpe9oMxOq8G/qomfJnZ3/w1REV8wbbKXerTnRFNPSEXX+Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 18:39, Nikolai Dokutovich wrote:
> A write through /proc/self/mem into a mapping that is not writable is
> performed by the kernel as a forced write.  Since commit
> 41e8149c8892 ("proc: add config & param to block forcing mem writes")
> such a write is refused with -EIO unless the writing task is tracing the
> target task, the kernel was built with
> CONFIG_PROC_MEM_ALWAYS_FORCE, or it was booted with
> proc_mem.force_override=always.  Commit 599bbba5a36f ("proc: make
> PROC_MEM_FORCE_PTRACE the Kconfig default") made the refusal the default,
> so it is the common case on distribution kernels.
> 
> Commit a3907a3169d0 ("selftests/mm: specify requirement for
> PROC_MEM_ALWAYS_FORCE=y") set CONFIG_PROC_MEM_ALWAYS_FORCE=y in mm/config
> for dedicated selftest builds.  That fragment is merged into the kernel
> configuration only when it is requested, so it does not cover a test
> binary run against a distribution kernel.
> 
> Add a helper that reports whether such a write is permitted.  The
> permission is a property of the kernel and the calling task, not of the
> mapping, so the helper probes a read-only mapping, caches a decisive
> answer and takes no protection argument.  A refused forced write
> transfers zero bytes and mem_rw() reports it as -EIO; any other
> zero-byte remote access reports the same, so -EIO can indicate a refusal
> but does not prove one.  Only the two decisive results are cached; an
> inconclusive probe returns true and is not cached, leaving a real fault
> to fail the test.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  tools/testing/selftests/mm/vm_util.c | 47 ++++++++++++++++++++++++++++
>  tools/testing/selftests/mm/vm_util.h | 17 ++++++++++
>  2 files changed, 64 insertions(+)
> 
> diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
> index 515031b8283d..5ccf1e2e7ec9 100644
> --- a/tools/testing/selftests/mm/vm_util.c
> +++ b/tools/testing/selftests/mm/vm_util.c
> @@ -1119,3 +1119,50 @@ void shm_limits_prepare(unsigned long length)
>  		shmall = val;
>  	}
>  }
> +
> +bool proc_mem_force_write_allowed(void)
> +{
> +	static int allowed = -1;
> +	const size_t pagesize = getpagesize();
> +	ssize_t ret;
> +	char data = 1;
> +	char *mem;
> +	int fd;
> +
> +	if (allowed >= 0)
> +		return allowed;
> +
> +	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> +	if (mem == MAP_FAILED)
> +		return true;
> +
> +	fd = open("/proc/self/mem", O_RDWR);
> +	if (fd < 0) {
> +		munmap(mem, pagesize);
> +		return true;
> +	}
> +
> +	if (lseek(fd, (off_t)(uintptr_t)mem, SEEK_SET) == (off_t)-1) {
> +		close(fd);
> +		munmap(mem, pagesize);
> +		return true;
> +	}
> +
> +	ret = write(fd, &data, 1);
> +	if (ret < 0)
> +		ret = -errno;
> +	close(fd);
> +	munmap(mem, pagesize);
> +
> +	/*
> +	 * A refused forced write transfers zero bytes and mem_rw() reports
> +	 * that as -EIO, but any other zero-byte remote access reports the
> +	 * same.  Cache only the two decisive results and leave anything else
> +	 * to the test.
> +	 */

Under which circumstances would we get that. IOW, why do we even care?

> +	if (ret != 1 && ret != -EIO)
> +		return true;
> +
> +	allowed = (ret == 1);
> +	return allowed;
> +}
> diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
> index b5d59729d432..0a1af711e0f3 100644
> --- a/tools/testing/selftests/mm/vm_util.h
> +++ b/tools/testing/selftests/mm/vm_util.h
> @@ -68,6 +68,23 @@ static inline void force_read_pages(char *addr, unsigned int nr_pages,
>  
>  bool detect_huge_zeropage(void);
>  
> +/*
> + * Whether a write through /proc/self/mem into a mapping that is not
> + * writable is permitted.  The kernel performs such a write as a forced
> + * (FOLL_FORCE) write.  The answer depends on the kernel configuration,
> + * the boot parameters and whether the writing task traces the target,
> + * not on the mapping, so a decisive result is cached after one probe.
> + * This holds for the self probe only: another target or a policy that
> + * could change during the run would not be safe to cache.
> + *
> + * A successful write returns true; -EIO returns false, although -EIO can
> + * also mean another zero-byte remote access and so indicates a refusal
> + * without proving one.  Any other result is inconclusive: the probe
> + * returns true and caches nothing, so the test runs and reports its own
> + * failure instead of skipping.

Please reduce that to a bare minimum. No need to write a book for something
simple ;)

-- 
Cheers,

David

