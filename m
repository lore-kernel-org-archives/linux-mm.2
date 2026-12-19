Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C2BE606A691
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPIscRVv
Received: by kanga.kvack.org (Postfix)
	id 5257B6B05B0; Sat, 19 Dec 2026 08:20:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4FD996B05B1; Sat, 19 Dec 2026 08:20:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 414046B05B2; Sat, 19 Dec 2026 08:20:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 17CC26B05B0
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:20:46 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9CCDE1C47B3
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:20:45 +0000 (UTC)
X-FDA: 85560792450.20.C76DC57
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 087514000C
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:20:43 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DPIscRVv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797686444;
	b=V3LyZGfWKLrrw2bBiUYdmC3P6z7DqEE3qvCzOqllFEDSCBSXtj+24d1qkL/Tda/OUyyRwS
	NdIEAE8+eQHqe5bWF5eJtkf4wKtIxvVyaMNDj8Wc2NxDX8Rn9isgZFi/QjlTPfaTD/YUOv
	vmfElcjDX9GUP6x1jpoba8qH/HYdtdo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797686444;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dQrnScLkdaGUAQN7HcIiiJdf2OmTaoRLmKVWQCrNmzg=;
	b=6GZZLJo7F68myTyFcBxZMIMQAtghBZx636Oel4Wk4fNom3wDWvCux8Jmb5VM1eDvwgqxJD
	vJqcbApicrCeEnxVpJeYeolFwxrcI2COxcGrbZ9Waxn05pppEHULlIQ3LDcUjdcbba5y39
	WAVm3JR2DNjhqRDTH91SJeWQcZEzjs0=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DPIscRVv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 336E74189F;
	Sat, 19 Dec 2026 13:20:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A85601F000D9;
	Sat, 19 Dec 2026 13:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686443;
	bh=dQrnScLkdaGUAQN7HcIiiJdf2OmTaoRLmKVWQCrNmzg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DPIscRVvNWHkTjaSB0oux0Rh3Jtjdr6LqJHzPFYU2N0/iafhfCl/TgtXszYNDDbt5
	 fRD5Nn0BvEYfZpUfLOztDl3+8gES2SdSodyzvV7eLEwFE1iOovzcNGhyCre0dCb/D0
	 YxZLeIBx/2T3NbuNy0/bsjUYG1AX3nqXFYnvMDHu64hSBakd9q1cXNqSpYlKtTmaYl
	 Zw1QEW1JXB+wukAe1GiIRP2qQoAUrlCtJFvOMOCGFFaGdzUZ8XHG3+zGmok1CTC2NU
	 +hL10+1yd5IXVULJpMnfIsi9ttLxG4nwHJrcGRRVAmt1m8wMTz+eD8is2nWC1SGaUI
	 VlUOxGRzteS5w==
Date: Sat, 19 Dec 2026 13:20:41 +0000
From: Harry Yoo <harry@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Linus Torvalds <torvalds@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, Chris Down <chris@chrisdown.name>
Subject: Re: memcg: kmem pages freed with put_page() don't use the per-cpu
 stock?
Message-ID: <ayaC06NldhdRF9uh@kernel.org>
References: <20261219-unstimmigkeiten-kuhhandel-revitalisieren-9c98f7e12a92@brauner>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219-unstimmigkeiten-kuhhandel-revitalisieren-9c98f7e12a92@brauner>
X-Stat-Signature: hqkeas6y5schs6y3dh1ybgs7rj1pmzs6
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 087514000C
X-HE-Tag: 1797686443-322598
X-HE-Meta: U2FsdGVkX18pNUaR7XJeu1B90ifdevvMiII+BW9WLQU7utTeaiCtQut7OLOz0RZxshQIRnECBiuRblVzA4U/cAWDNR7aik/djpvLGJOLTLuspvJ1cEYW21SDeRnGVPDNRb2ZhsCiFE9N+nTP0NME920wmuT5iswLXBK8FZ6ycaQrolL4Bii3uSTl8KZiIc9hfG02MNt9nAGF3HA4pK1jx6bVY/m7+DPeGOC6QfLu5qMZDK5sUrLuaudpoKKcmB30572oVqRZCm6krNICW/fFMScfI7kyaQM65iLgQS4wEbHJfQCbdIVNgiJQ02FtGu4msvPz/8+MzQAv5RAi8L6jLF93Ww8SdI5hvvLPso5SRXmtVzkDCbQTMVkwvh/kRBE2zpMhD3vwSSE5Mfh3Ti/FYq6NVzDxwjOTmEiJLiyWHtIvrmIKYAXS1GsxWv1OK1lDDNCQPrvKhBX5ibCVvrF9dEh6Lu2/O+AdijEqyqcKyGIXcPLHrEb+N5+MKl6xBwLSpj9yW8m9+hN9+iRKX4zgb5abZxXIbaXTTyMNatWBDggzqZvj9Mo9w0JLddViIUU9MC//pmavrErSGViMLOHdfyVZHDtvcIz2sYPQlrvocWZuJFIreN2ODdUPEbgJDIxoYqFn0894ZuLdounCO+e4veN8JUH6r+cglLWU2HYS+Qvh1/GXaJy2/ybG/jRdaRA46ue/B2xH39AvBKJg3lKDHBDHQtUhvmnN3+dhRNVr6AjjGY/8A3VifL5QMANQTMBQ+nl5QFOLf472SWZTkxfVZlkBxMMxv/i+rEmkiWJR4w0dsK9Kcu//m50KLA6Okj5Sf3W9hdVxz1GUnYNz8iQ4OA2D/dqzryRfTRBNp2n4EJKNdhfZeGh6umbOXKDTRVL1ggYRmh4HbntV6LFNAOKGJqfJ7eSRoC4DbuqQSVtbTlzttEpEi3NLpC2W6SxcLKS44feNYfrh64tbWkP0gQm
 S8z82lxO
 IPQ0zps5LgRK9tjmFdpl3B9JToAeckpKIPFA5UuCfI3VAbGHfrSYr09aPuU53b4ZWiPSokk+71DeD0tUKuitg5jtytk+YLbtTboUSrMe5KC5KZoKJ7vwYR86cU9l/PYcgZ4jDtNmDl3ZorBejL2hlpq4B9lB/67x0rF/4K+Hk3RPhnkshOKyJH0kV19N3jA75mbist46C/WzoKUD1YNIySBfBGQsXq4yyvCxfPzPAdQWz2lQNPhmxh+LVj1ydAvYWnwDKfEZoXmCqqLv+OV+uBNBMeOyMxdTbvQTjjpnEisGXe1FLJr78OfPsGdP+miZFkya9QRl+fJv9H1XNkqGNoUO6lFIQPZFe3tYekfPxbs7R8qL1TiFxVhDhoci9+EqquUj5gQqlpDxT/R4ox/SSI2mZfBwiKc8NNIyi4658GNavtBh7Mi1gK8Ds+WLGZIS1kM5n0HnHpgKNaRmll6zkOEiPb8o1LwojtRSwmbRqPCdslkQHVGzKP5RTXlQNKMMofSoSC40ghVKn8jqgNfBw0fNelN7+JAQpSSILIyHvH2Jdq1fy0CGlXNpyCyrHgyOKMkpLYVvxl7yd/tWpjNsPBBO0daOxncLqDgag
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 01:59:53PM +0000, Christian Brauner wrote:
> I've been testing pipes on a big machine and ended up looking at memcg.
> This is mainline without any patches and I have a question about what
> I'm seeing.
> 
> A pipe allocates its pages with GFP_HIGHUSER | __GFP_ACCOUNT so they're
> charged as kmem. Once a buffer has been read its page is released with
> put_page(). The pipe keeps a few pages around for the next write. The
> rest is freed: A __single page at a time__. For a page that is charged
> that means:
> 
> put_page()
> -> __folio_put()
>    -> mem_cgroup_uncharge()
>       -> __mem_cgroup_uncharge()
>          -> uncharge_folio()
>          -> uncharge_batch()
>             -> memcg_uncharge()
>                -> page_counter_uncharge()
> 
> and page_counter_uncharge() does an atomic on the usage of the memcg
> and of every ancestor up to the root. __For every single page__. The
> per-cpu stock isn't used at all afaict.

[+Cc Chris]

I believe Chris Down is working on to improve this :-)

https://lore.kernel.org/linux-mm/cover.1796765403.git.chris@chrisdown.name

> The charge side does go through the stock. try_charge_memcg() only goes
> to the page counters once every MEMCG_CHARGE_BATCH pages. And the kmem
> uncharge in the page allocator goes through the stock as well. If the
> same page was freed with __free_page() it would be:
> 
> __free_page()
> -> __free_frozen_pages()
>    -> __free_pages_prepare()
>       -> __memcg_kmem_uncharge_page()
>          -> obj_cgroup_uncharge_pages()
>             -> refill_stock()
> 
> So with put_page() the CPUs that free pipe pages never give anything
> back to their stock and walk the page counters for every page. And the
> CPUs that allocate them run out of stock every 64 pages and walk the
> page counters as well.
> 
> On a machine with a lot of CPUs this gets __really expensive__. I'm
> testing on a machine with two EPYC 9965: so 768 CPUs. The kernel is
> mainline at 55b53566aca7 with Ubuntu 26.04's config and
> CONFIG_PREEMPT_LAZY. This is an ssh session so everything runs in:
> 
> /user.slice/user-1000.slice/session-8.scope
> 
> That's 3 memcgs below the root and no limit is set on any of them.
> 
> The test is N pipes with one writer and one reader process each. Every
> write() and read() is a 4k packet and the tasks aren't pinned. I let
> that run for 10 seconds and calculated the time per write() over all
> pairs:
> 
>                                 as is      root cgroup   nokmem
>   384 pairs (1 task per CPU)    17.31 ns   1.27 ns       1.19 ns
>   768 pairs (2 tasks per CPU)   7.14 ns    1.66 ns       1.62 ns
> 
> "nokmem" is the same session after booting with cgroup.memory=nokmem.
> IOW, the machine does 58 million write()s per second as is and 787
> million when the pages aren't charged.
> 
> stress-ng --pipe 768 --verify shows the same thing. It reports 656 MB/s
> per stressor as is and 2924 MB/s with cgroup.memory=nokmem.
> 
> In the profile for the 384 pairs 55% of all cycles are spent freeing
> pipe pages and page_counter_uncharge() alone is 14.6%.
> 
> Shakeel's f2d21fb73df6 ("memcg: trim the per-cpu charge stock instead of
> draining it") is similar. That was a socket workload where write()
> charged 1 page and read() uncharged 2 pages on the same CPU and that
> kept draining the stock. Running from the root memcg recovered the
> performance there as well. But the socket uncharge does go through
> refill_stock(). The put_page() of a pipe page never gets there.
> 
> So I have 2 questions:
> 
> - Any reason why uncharging a single kmem page in
>   __mem_cgroup_uncharge() goes directly to the page counters and not
>   through the stock like obj_cgroup_uncharge_pages() does?
> 
> - If that should change is that something for memcg or should callers
>   that free a single accounted page at a time stop using put_page() for
>   it?
> 
> I haven't changed anything yet. I wanted to ask first.
> 
> To reproduce this you need a machine with a lot of CPUs. I only have
> numbers from this one. Either use stress-ng:
> 
> stress-ng --pipe $(nproc) --verify --metrics --timeout 60
> 
> or the small program below:
> 
> gcc -O2 -o pipe-pairs pipe-pairs.c
> ./pipe-pairs
> 
> Then compare 3 runs:
> 
> (1) as is, in whatever cgroup your shell is in
> (2) from the root cgroup, as root:
> 
>     echo $$ > /sys/fs/cgroup/cgroup.procs
>     ./pipe-pairs
> 
> (3) after booting with cgroup.memory=nokmem
> 
> // SPDX-License-Identifier: GPL-2.0
> /*
>  * pipe-pairs [PAIRS [SECONDS]]
>  *
>  * PAIRS pipes with one writer and one reader process each. Every
>  * write() and read() is one 4k packet. Prints how many write()s all
>  * pairs got done per second. PAIRS defaults to half the number of CPUs.
>  *
>  * gcc -O2 -o pipe-pairs pipe-pairs.c
>  */
> #define _GNU_SOURCE
> #include <fcntl.h>
> #include <signal.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <sys/mman.h>
> #include <sys/wait.h>
> #include <time.h>
> #include <unistd.h>
> 
> struct count {
> 	unsigned long writes;
> } __attribute__((aligned(64)));
> 
> static struct count *counts;
> static char buf[4096];
> 
> static void writer(int fd, struct count *count)
> {
> 	while (write(fd, buf, sizeof(buf)) > 0)
> 		__atomic_store_n(&count->writes, count->writes + 1,
> 				 __ATOMIC_RELAXED);
> }
> 
> static void reader(int fd)
> {
> 	while (read(fd, buf, sizeof(buf)) > 0)
> 		;
> }
> 
> static unsigned long total(int pairs)
> {
> 	unsigned long sum = 0;
> 
> 	for (int i = 0; i < pairs; i++)
> 		sum += __atomic_load_n(&counts[i].writes,
> 				       __ATOMIC_RELAXED);
> 	return sum;
> }
> 
> static double now(void)
> {
> 	struct timespec ts;
> 
> 	clock_gettime(CLOCK_MONOTONIC, &ts);
> 	return ts.tv_sec + ts.tv_nsec / 1e9;
> }
> 
> int main(int argc, char *argv[])
> {
> 	int pairs = sysconf(_SC_NPROCESSORS_ONLN) / 2;
> 	int secs = 10;
> 	unsigned long before, after;
> 	double start, end;
> 
> 	if (argc > 1)
> 		pairs = atoi(argv[1]);
> 	if (argc > 2)
> 		secs = atoi(argv[2]);
> 	if (pairs < 1 || secs < 1)
> 		return 1;
> 
> 	counts = mmap(NULL, pairs * sizeof(*counts),
> 		      PROT_READ | PROT_WRITE,
> 		      MAP_SHARED | MAP_ANONYMOUS, -1, 0);
> 	if (counts == MAP_FAILED)
> 		return 1;
> 
> 	/* The children are in our process group. */
> 	setpgid(0, 0);
> 	signal(SIGTERM, SIG_IGN);
> 
> 	for (int i = 0; i < pairs; i++) {
> 		int fds[2];
> 
> 		if (pipe2(fds, O_DIRECT))
> 			return 1;
> 
> 		for (int w = 0; w < 2; w++) {
> 			pid_t pid = fork();
> 
> 			if (pid < 0)
> 				return 1;
> 			if (pid)
> 				continue;
> 
> 			signal(SIGTERM, SIG_DFL);
> 			close(fds[!w]);
> 			if (w)
> 				writer(fds[1], &counts[i]);
> 			else
> 				reader(fds[0]);
> 			_exit(0);
> 		}
> 		close(fds[0]);
> 		close(fds[1]);
> 	}
> 
> 	/* Let them all get going. */
> 	sleep(1);
> 	before = total(pairs);
> 	start = now();
> 	sleep(secs);
> 	after = total(pairs);
> 	end = now();
> 
> 	kill(0, SIGTERM);
> 	while (wait(NULL) > 0)
> 		;
> 
> 	printf("%d pairs: %.1f million write()s/s, %.2f ns each\n",
> 	       pairs, (after - before) / (end - start) / 1e6,
> 	       (end - start) * 1e9 / (after - before));
> 	return 0;
> }

-- 
Cheers,
Harry / Hyeonggon

