Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45612606A333
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ud9zk9yT
Received: by kanga.kvack.org (Postfix)
	id 40CEB6B05C4; Sat, 19 Dec 2026 08:00:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3961F6B05C5; Sat, 19 Dec 2026 08:00:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 25EDB6B05C6; Sat, 19 Dec 2026 08:00:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id ED6456B05C4
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:00:18 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3D167120CBE
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:00:18 +0000 (UTC)
X-FDA: 85560740916.22.6F4D7D6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 9D161C001C
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:00:16 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ud9zk9yT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685216;
	b=mGpWJjxFVL3DW0pu/kW0J74hvdpB/VNxQFRqdHZlT/b4ByxbRWYHUkVFvbpxaykPrVhUjd
	1rfdkxzeXqKX90vFKDvg4q60PLaBJSoSXEWhIyFokW3T3/h+69n2oQFNDRkBcnu+p9fSWL
	Npq0xEIAskt5vuT+o4+cp9FVXYBSTRE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=lzMnY9FkM/FNFh0txdT/JFaucfGD6ewEC5ebC1Gn8G8=;
	b=zix/x0m4zw9IFMdJJNyedZFMtpjN3plCGiHo0wzy/IJ/YKHWBun2nqzCv0wsxgATABi7TT
	nxnJugk97A1aFO0d05lpLfRuYd5KOu3v3Esn59tiHHvVB0SyXitnlb+AhpI0fzKiGmMacz
	cc/+S/YzBiR/NHL2mKEXr4StnGVe0zo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ud9zk9yT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 164EA602CC;
	Sat, 19 Dec 2026 13:00:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AE091F000D9;
	Sat, 19 Dec 2026 13:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685215;
	bh=lzMnY9FkM/FNFh0txdT/JFaucfGD6ewEC5ebC1Gn8G8=;
	h=From:To:Cc:Subject:Date;
	b=Ud9zk9yTbhuH9beDNSmO7etmTw+NYgZqvVtj5zcoo9rZWiCdVbGiXiUy5ntNGe4Nh
	 igShSa7XwYmy0ITiwjSRD4xCVb/Gr9jzofmMMvK4TF50FWky4hD9aCBn85YuSodLz7
	 CEItnieA7oLsdPxvACF8kX8mZnL3IfdXOcY16eDnCjxrWkWHbq5rBEaB+8LkHh1z31
	 srCrRirwN0OCDkEYPteLP3dLMjCcRFKvgzE/bh2KfQfyICoIVO+yJAmvDF0ywOxDqO
	 p2AsT3qXR0GriL3a9+PepPhkrCdNvcrZYcuxVW1rtTtIKHWCZXXLJ59LHeBhzM7P4S
	 4Yu1Rxfa+XlUA==
From: Christian Brauner <brauner@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>
Cc: Christian Brauner <brauner@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org
Subject: memcg: kmem pages freed with put_page() don't use the per-cpu stock?
Date: Sat, 19 Dec 2026 13:59:53 +0100
Message-ID: <20261219-unstimmigkeiten-kuhhandel-revitalisieren-9c98f7e12a92@brauner>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6714; i=brauner@kernel.org; h=from:subject:message-id; bh=1WE0mjbab3grpO9KcERP0fqX99uSp0UFB/t0gwMlRcY=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJn/T8BxiHls+zWPTY9d/YZNkIPUWZ3FlNdIio KTQiJqF9AaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayZ/0wAKCRCOsFbVPuyx LcRDEACgP0dGW7xjnf0gJwgzdwKPgxmuIoZLYE5aktHM6PaNy3BSpLaJWUnJ9e8WfzLhQU3BbCd w1BkJtFY3FsKTCm+EFB7xheARf1lqal1iZLuPTQ+ibuK3vb1iAzNHfqDNZltc2v0pDs3/rGuOr3 kf1FzyqkfcCST7aKWWiPe+EBSMZvZkolEWbcLePfGRH9QBSyEKIgeEadPANdk3OpJoqokqXdB85 MFHA7w0KJjGONo5oN58kskgHivxOe0CJXNUp6F+RAkyaj+HSv/tY7jVGYmgVY5KzMvWZmvzkdAG SI3ofvRHRh7KRGMNMpvygd0ctS0NpWZG1NiQNpQtmnNL3f1rx6uNZgCcRMEqFvO5lp1tUvDJ32j cvBFtLkuTfGHifTsw4CrObIWLxlI6Vp5Wzd+1W7wQ0QaO0sh1t2dMGc0kScuvXKNlMSQJUwkTWV RVpdspwP9mZwHCLM+1dXVraRHYN7bj9vGNt7eHDiVL0IUCKmDiFkdC0Qzz/A3BpEHHKHgRD40v4 b4WGRCnJoxXSFw5R2UbuaAGp9D3ypeTtXItFZ1IxCUSUY1M9npHizJOThS+8fozE6UNeU/Fc1qe MBAKPYsJQbX/fdzKX+jL+4lZlzYcEZEku771Nmr0Q8kq1WXjiw2dMUlzlmHeJMS0f1ciSyhvke8 D5
 VeyW9Acu
 kgzdw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9D161C001C
X-Stat-Signature: bs3xesm1hdyyfay4xqdue5xby1x5qzg4
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685216-580573
X-HE-Meta: U2FsdGVkX1/HVDP36LPcSVTZgd2+paydYK3EZeQ9NVXReJeBUxIRe7yzAo2wyYrtOXmOhwR8gjA0fr/nYLt3HA8zPzYCBe5I1gPS7NTr0Sk4DzRPfUjzdkl6TvGmopqOofxQmX0hyyt4YtdWhrzWv/8fakx9jIEGV21Fu5nvVnz1p08wFa9GwH0GEGVxAFf9ltDGXX0+9vsI13K84REqI+mttSuDBnA0fakFmJuNJ8jZ88fE2L+siexRie7vl2YIYhaESv6Wv8AbPlmQB51RX7Kz0qJz7jwbeZugiZuhe+slgCGqI0CKPDutOpLzdKf39q+zgKqxGlGP/m+O1lBliobAJN6FUUsI9CiFEeMIYtMcxUNS3dpHpXQFA2zt4Etf1JzQfETN1DiOtTOGGYnhxq1+1d9ygc/lba88hD0jzd3toja1f8sv6Vfj4Z9yRJzMHU69Z+OGzGrByPLMbnKAnzahB5IjCnr9BghqmOFYqz4LwHlQnIiP/rFGTbyx0KmsdYv5jojDdT9qn1aR1FwyyrnXzPyOd/ZyFlT+A5C03rluzDbNW5A5oe7OkaGR7jlHklZIJIxatzgy23ezh5uvcu4gT1AXyoi33pVmqI1I+B2cRO39R6e34lILZBjoah0/0yebWFOMvVPlRxhjUSTQDvNdzFdua3zHbPtMQyhIlh/YMbLjBlxjP4PP9eTGA9VWNaPO8INyTqtRJg1Gl6XuCO5S6vlK0dO57XYkarRfMPgZWD9pDH8w5owVg6HApdDuP8ZLmQ9Sn+Pt+eX6lDpgJ/jZ1OXaF+NQY5vwu7F0FnPpGNsuBqh/83fkRO08s92YcI6I16E+FlGig9zIHK+s1YDgccnkyFDVPSKPE0BJmzr3U4YTtpt9Lzikzo99yaSw6hBZ0Q/wTeB4JEbX3QXnDTjRW39De7zxjF4hW65j7uvArs9JjTbx2ULgSfMk/jTsRtmcQWD3LAOk3uOM9jT
 7iBgpeW7
 fPbdRWP7RvUxS47VjGpGoTuZ/N7XH+jW6K/I1esNUyCyEAy+5Zhq2kYCWPuHZdyCgSwCkeQ33c+XOLDCF2UPqRuY6fHNrk7f4NDPdsl7rxMWc3BjOsWGc2AHPvtQWNEFkBxZAla/BCVHeoHPpYG32eJidyA0PKhn6/zx+ZCFE4yyZHkYNeINKT60C67nKqVjX9BC0/7TPMjSmfVj9m60mmoXNGMZHaEOR1WkuLaPrJ9rcp8r2msOo/R5fhX5Qcijtl04LBsr5iKFnGpP6H8rY/t4FWoVwXF/5cbfmnd4oTlmZVlJejAQgu9Vz53l8DGayniNvWG0ys+XZ2VnnDWMv63kVwAO+vOQfzjaxBuB1jT+2r/ZJr3l80RD3GMQf738zM4eIejfUnlyv4YsRkM4p6gUV4Ill8UmIf85a42yZmF8tjOa9NlHXGLIpze1OehJfx4ICjS6Sm+b1xBjdkzwm8SolXDOB74GnFIMTHy+gnrmx3mUQzYGknDNAhGf3Cl1vRjtqSmS2VwmN2jbEX2Oq+BIWz0Qnf9BSVDspRpRfAHM8bUZVi/kCzVDomwhfRylkW/aA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I've been testing pipes on a big machine and ended up looking at memcg.
This is mainline without any patches and I have a question about what
I'm seeing.

A pipe allocates its pages with GFP_HIGHUSER | __GFP_ACCOUNT so they're
charged as kmem. Once a buffer has been read its page is released with
put_page(). The pipe keeps a few pages around for the next write. The
rest is freed: A __single page at a time__. For a page that is charged
that means:

put_page()
-> __folio_put()
   -> mem_cgroup_uncharge()
      -> __mem_cgroup_uncharge()
         -> uncharge_folio()
         -> uncharge_batch()
            -> memcg_uncharge()
               -> page_counter_uncharge()

and page_counter_uncharge() does an atomic on the usage of the memcg
and of every ancestor up to the root. __For every single page__. The
per-cpu stock isn't used at all afaict.

The charge side does go through the stock. try_charge_memcg() only goes
to the page counters once every MEMCG_CHARGE_BATCH pages. And the kmem
uncharge in the page allocator goes through the stock as well. If the
same page was freed with __free_page() it would be:

__free_page()
-> __free_frozen_pages()
   -> __free_pages_prepare()
      -> __memcg_kmem_uncharge_page()
         -> obj_cgroup_uncharge_pages()
            -> refill_stock()

So with put_page() the CPUs that free pipe pages never give anything
back to their stock and walk the page counters for every page. And the
CPUs that allocate them run out of stock every 64 pages and walk the
page counters as well.

On a machine with a lot of CPUs this gets __really expensive__. I'm
testing on a machine with two EPYC 9965: so 768 CPUs. The kernel is
mainline at 55b53566aca7 with Ubuntu 26.04's config and
CONFIG_PREEMPT_LAZY. This is an ssh session so everything runs in:

/user.slice/user-1000.slice/session-8.scope

That's 3 memcgs below the root and no limit is set on any of them.

The test is N pipes with one writer and one reader process each. Every
write() and read() is a 4k packet and the tasks aren't pinned. I let
that run for 10 seconds and calculated the time per write() over all
pairs:

                                as is      root cgroup   nokmem
  384 pairs (1 task per CPU)    17.31 ns   1.27 ns       1.19 ns
  768 pairs (2 tasks per CPU)   7.14 ns    1.66 ns       1.62 ns

"nokmem" is the same session after booting with cgroup.memory=nokmem.
IOW, the machine does 58 million write()s per second as is and 787
million when the pages aren't charged.

stress-ng --pipe 768 --verify shows the same thing. It reports 656 MB/s
per stressor as is and 2924 MB/s with cgroup.memory=nokmem.

In the profile for the 384 pairs 55% of all cycles are spent freeing
pipe pages and page_counter_uncharge() alone is 14.6%.

Shakeel's f2d21fb73df6 ("memcg: trim the per-cpu charge stock instead of
draining it") is similar. That was a socket workload where write()
charged 1 page and read() uncharged 2 pages on the same CPU and that
kept draining the stock. Running from the root memcg recovered the
performance there as well. But the socket uncharge does go through
refill_stock(). The put_page() of a pipe page never gets there.

So I have 2 questions:

- Any reason why uncharging a single kmem page in
  __mem_cgroup_uncharge() goes directly to the page counters and not
  through the stock like obj_cgroup_uncharge_pages() does?

- If that should change is that something for memcg or should callers
  that free a single accounted page at a time stop using put_page() for
  it?

I haven't changed anything yet. I wanted to ask first.

To reproduce this you need a machine with a lot of CPUs. I only have
numbers from this one. Either use stress-ng:

stress-ng --pipe $(nproc) --verify --metrics --timeout 60

or the small program below:

gcc -O2 -o pipe-pairs pipe-pairs.c
./pipe-pairs

Then compare 3 runs:

(1) as is, in whatever cgroup your shell is in
(2) from the root cgroup, as root:

    echo $$ > /sys/fs/cgroup/cgroup.procs
    ./pipe-pairs

(3) after booting with cgroup.memory=nokmem

// SPDX-License-Identifier: GPL-2.0
/*
 * pipe-pairs [PAIRS [SECONDS]]
 *
 * PAIRS pipes with one writer and one reader process each. Every
 * write() and read() is one 4k packet. Prints how many write()s all
 * pairs got done per second. PAIRS defaults to half the number of CPUs.
 *
 * gcc -O2 -o pipe-pairs pipe-pairs.c
 */
#define _GNU_SOURCE
#include <fcntl.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/mman.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

struct count {
	unsigned long writes;
} __attribute__((aligned(64)));

static struct count *counts;
static char buf[4096];

static void writer(int fd, struct count *count)
{
	while (write(fd, buf, sizeof(buf)) > 0)
		__atomic_store_n(&count->writes, count->writes + 1,
				 __ATOMIC_RELAXED);
}

static void reader(int fd)
{
	while (read(fd, buf, sizeof(buf)) > 0)
		;
}

static unsigned long total(int pairs)
{
	unsigned long sum = 0;

	for (int i = 0; i < pairs; i++)
		sum += __atomic_load_n(&counts[i].writes,
				       __ATOMIC_RELAXED);
	return sum;
}

static double now(void)
{
	struct timespec ts;

	clock_gettime(CLOCK_MONOTONIC, &ts);
	return ts.tv_sec + ts.tv_nsec / 1e9;
}

int main(int argc, char *argv[])
{
	int pairs = sysconf(_SC_NPROCESSORS_ONLN) / 2;
	int secs = 10;
	unsigned long before, after;
	double start, end;

	if (argc > 1)
		pairs = atoi(argv[1]);
	if (argc > 2)
		secs = atoi(argv[2]);
	if (pairs < 1 || secs < 1)
		return 1;

	counts = mmap(NULL, pairs * sizeof(*counts),
		      PROT_READ | PROT_WRITE,
		      MAP_SHARED | MAP_ANONYMOUS, -1, 0);
	if (counts == MAP_FAILED)
		return 1;

	/* The children are in our process group. */
	setpgid(0, 0);
	signal(SIGTERM, SIG_IGN);

	for (int i = 0; i < pairs; i++) {
		int fds[2];

		if (pipe2(fds, O_DIRECT))
			return 1;

		for (int w = 0; w < 2; w++) {
			pid_t pid = fork();

			if (pid < 0)
				return 1;
			if (pid)
				continue;

			signal(SIGTERM, SIG_DFL);
			close(fds[!w]);
			if (w)
				writer(fds[1], &counts[i]);
			else
				reader(fds[0]);
			_exit(0);
		}
		close(fds[0]);
		close(fds[1]);
	}

	/* Let them all get going. */
	sleep(1);
	before = total(pairs);
	start = now();
	sleep(secs);
	after = total(pairs);
	end = now();

	kill(0, SIGTERM);
	while (wait(NULL) > 0)
		;

	printf("%d pairs: %.1f million write()s/s, %.2f ns each\n",
	       pairs, (after - before) / (end - start) / 1e6,
	       (end - start) * 1e9 / (after - before));
	return 0;
}

