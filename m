Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7EBD8606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVLSxGjX
Received: by kanga.kvack.org (Postfix)
	id 9F01A6B05B1; Fri, 11 Dec 2026 14:57:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C8096B05B2; Fri, 11 Dec 2026 14:57:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DE3E6B05B3; Fri, 11 Dec 2026 14:57:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2C4526B05B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:57:40 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 385BA80B48
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:57:38 +0000 (UTC)
X-FDA: 85532762196.06.8652833
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 6502640011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:57:36 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UVLSxGjX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797019056;
	b=ba3EhWxgD+R2g4SlpRUfZzG660AsAFfGP3DuNg6toaxDvWDPPp1YPrNQ0gLNSJ0ZgDb+Nc
	uaei7A7OvSWiJGHMqpd8ZkkX9PORLitEjkDMLwy8WJXIA+zOjtIJLuDoIcorCD5r/pM/LQ
	aoMpLiCQ/fJ8eVnUXi5spoQADkFPshg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797019056;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=36xFnavMQOGmZyTYn5C++xxWBoUI9e9W9G4qZwhsvZU=;
	b=PXcPL/SFswfQHKOWMEaSTmEnRE3K/q1G23uNXERwuiWHdRZW9kE8FxKBHYCVUZg8zJ8ID+
	sFTmLLrqe3sI/0gEH72BaNmNZP7T/iU2UFsS0fJkdTrJIWa9QI4t0TGbb3DllIord+0IN5
	GHVd4MfyJRTZtiVspd2abCslR24oAc4=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UVLSxGjX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 67FC045F1C;
	Fri, 11 Dec 2026 19:57:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4A611F01565;
	Fri, 11 Dec 2026 19:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019055;
	bh=36xFnavMQOGmZyTYn5C++xxWBoUI9e9W9G4qZwhsvZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UVLSxGjXpm3ziImnY3NZ630uqvaikzike8TFJlMaBxkF70r6u8A5dAqHEom3hhClo
	 pWjk8ke8T4Rt1dfL87vjphf5vAgsRpmdMUQSTQaelPRmuD+tmOoenERjaI+TAJvyAp
	 dt6d93Cq9eQ2FK4JaO5kBjpgM904XIwBmb14onX0+UBWcwKMo113FFNBwv7JSukEgT
	 /hk0ilvTPOcGVYHJDxTLcIIoWn1AO/S2UPquQo7WmFlBOXX4KiRqdQfjo3xRRmWolA
	 FNuWQF3rXMGzEV6YVPeYk1PqPwl9fGbdts9TM73zLnND3bwPtEWSgEAINA0Qa4E2BJ
	 RzUzQ8PTgLEnQ==
Message-ID: <sashiko-outbox-264475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 63/65] selftests/dax: test memory policy on private
 nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, "Yury
 Norov" <yury.norov@gmail.com>, "Rasmus Villemoes" <linux@rasmusvillemoes.dk>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Oscar
 Salvador" <osalvador@suse.de>, "Johannes Weiner" <hannes@cmpxchg.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, "Matthew Brost" <matthew.brost@intel.com>, "Byungchul
 Park" <byungchul@sk.com>, "Alistair Popple" <apopple@nvidia.com>, "SJ Park" <sj@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Kees
 Cook" <kees@kernel.org>, "Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Kairui Song" <kasong@tencent.com>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "David Rientjes" <rientjes@google.com>, "Len
 Brown" <lenb@kernel.org>, "Pavel Machek" <pavel@kernel.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Xu Xin" <xu.xin@linux.dev>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Lorenzo Stoakes" <ljs@kernel.org>, "Pedro
 Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>, "Chris Li" <chrisl@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNs?=
 =?utf-8?b?ZSk=?= <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Waiman
 Long" <longman@redhat.com>, "Ridong Chen" <ridong.chen@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Dave
 Chinner" <david@fromorbit.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Dan Williams" <djbw@kernel.org>, "Vishal
 Verma" <vishal.l.verma@intel.com>, "Dave Jiang" <dave.jiang@intel.com>, "Alison
 Schofield" <alison.schofield@intel.com>, "Shuah Khan" <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, damon@lists.linux.dev, nvdimm@lists.linux.dev
In-Reply-To: <20261211-private-numa-nodes-v7-63-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-63-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:57:31 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6502640011
X-Stat-Signature: gumzsz6j3ggf53rc5tm8oioxsxyhrf7o
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797019056-132623
X-HE-Meta: U2FsdGVkX19ghYodClrFijYHge2pw0dFiyCwnUzo07nWCFNtyD85j6QACJhoT960mQF+/U15jsqeJ2S9HRHIHkHXmfsxNeGXM3XAYxff1sOlaXpW6vtE1rvL63kEusaw9zqV8YJZsBhRXGwYCOoEy/LuXZmzG04GNWxO2RDj4yqF4x0/9+LtkI0qWIzNBp0K1iHrtBG/O/1pRbIauGbRoKJHWmSL83quk7Rm5SV6BT9Q2gl5LQ3UOpkN7X3e+g1dcnzSf3p5BA8ITrjxRpuc7lvHNpfnkV0BqIKQiGX0Q1po/h7LERIGTUSOe0qOeTCqs+AA3yMS3+l0OQxOWb5b6u+R0WzR1Yy6UNEqIpJDLBY2t5Ockn28tOz3QLKAFMiEqF/hFju3Cx4UQZaIXZaiGJMQlZNg83/xaHYjz8FW3ZNqLnqfydyaFN485dA2KhV+rDAq/gKxdzeNEaweS4Ex/lllXRxsYNru3jq7brprvliTqZ/aIEdeRocepm/Ba2iycmCGrk87y4v8VuqTl6/9Z2ePIk+aOiaDcCoqo4blvUhoXodyIlTH4J3uI+WDhs1UDGHRJ1VkzMK8k+4txSxPx3TTNtWSat1VbmuoFmEaNd0oyC/erbHAMN1uXgCtC+zc3foGAK5i3sOagPDefmrkGOwDT5TtYPaL7XEAdJewg3rBWJZc7pp9Bvd01GZu7EN1xM9rg9rW1ibehyxweTJIFAeqYa9w3v/eaTjVqmG328xs+jprc6OHRFHNXncAj0hrfltzEmXsNo1xnAJNQquATqb5SZUr0l3VMgVzv5UH36KYH5yKf7cmctBElzPv7JIUkoLPSanx4UPqc5OQ2cQ9PVwoht/Rzbh9XPQqkDlj3cGRsgdhUt696fYw94A+9t01z5zdmVaaPKbPbuTyPgxdpIIaZfkZ0DNwROQSvbCD/vgOoabCoFlfQh7f9XHXOkoJSswF775TDDthCUp7QC6
 izSxS1gY
 yjoXMOqJ/Ckwv0OYAyN3yZA4vcmkZoZ2/BNI1P+h69J6EjyuxgNggwPbhraoFow0y5GtMKHuinf11OQ+RpxH/SvRF9li2LO2pDvmsT/6nCzF/G4S1luP054SGSK2HtW46iSFT50oe9pWIySYGsqKmE73cwJ/r81pbfo8Dl9zGWwrXeiMwMjQopaMDUMW6+SjMgydE2ExKzoPA1AoL+Yyxg2BKVOvQCCHdqS3JtttIK5nZ1EYdWA2B/ga/GJ6BVX37sSfefCrR9GFDmLjGDzKGTBMLDmCfndnd/TNHblw/VHKWe6rBPh2+/J+LlxLK+Qi8HUdNy1ecX+oOGu5ZCB2yPJQ8Ph9BAE5MBSGOe12s3yiW0OFf7vPxLwNW6WX/9Msj5/GQsWclHxsTuiHuwvQX9icSSAd0eYXSPuq9KjjRATtW7ni7CoS8pcjKQhbxBzRTgDsP1MxDvkuN0NrM1fmzd5PyQYAJT5hbIJijPqXVVA40hWx40NSaAZhLAvakEKMbxRbGzmzywbTAFd5I09LhOS+QuswFUBoEJzGj9y33AfafxiczsDMahN2L39edSa089ONCzA+N4mo0xg4FWvS0ebpdpedz/56LbsGnLkV+UqWrbHRc/vU6ioL/+fJ9dGZmaV3ZQgBgh4fUthGtNkiuH6Z8PgR+H9BsrtSPKcMsPImI0yDFsudPib1Zb+gcT4+EJ65DyizOdfIpqiwP1M6REBWQWPA+q4gPsgZC3EglK6Uz7NEAz14ExKR9N1nimBUFEb7emQ0+b28bz4IrrZBmADBwxP3PzxfaBWvQyvcnW3Pys8B8wEszbk+otRrnERMucyRn7m/jBRMorCRSf492AHy1hIoqCp8iGnxEzxsW/kMvUtdksXn47CFab70l5YCrMFg1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] selftests/dax: noreserve_binding() and start_faulter() fail
  without THP
- [Medium] selftests/dax: thp_split_reclaimed() masks bind_private()
  failure as SKIP
- [Low] selftests/dax: kmem_private_policy.sh skips cleanup on SIGTERM
  or SIGINT
- [Low] selftests/dax: kmem_private_policy_tool.c emits silent SKIPs
  without reasons
- [Low] selftests/dax: start_faulter() getppid() =3D=3D 1 check misses
  subreaper exit
- [Low] selftests/dax: MADV_NOHUGEPAGE forces 4K faults on node-sized
  test buffers
--

commit 732610ea7af0b4b3499d676048b8e664d334a6f7
Author: Gregory Price (Meta) <gourry@gourry.net>

selftests/dax: test memory policy on private nodes

This commit adds kmem_private_policy.sh and kmem_private_policy_tool to
test memory policy, migration, reclaim, overcommit, and exhaustion on
private kmem nodes, and raises the dax selftest timeout to 300 seconds.

> diff --git a/tools/testing/selftests/dax/kmem_private_policy.sh b/tools/t=
esting/selftests/dax/kmem_private_policy.sh
> new file mode 100755
> index 0000000000000..43e603e4236d3
> --- /dev/null
> +++ b/tools/testing/selftests/dax/kmem_private_policy.sh

[ ... ]

> +cleanup()
> +{
> +	local i
> +
> +	if [ -d "$CG" ]; then
> +		echo 1 > "$CG/cgroup.kill" 2>/dev/null
> +		for ((i =3D 0; i < 100; i++)); do
> +			[ -z "$(cat "$CG/cgroup.procs" 2>/dev/null)" ] && break
> +			sleep 0.1
> +		done
> +		rmdir "$CG" 2>/dev/null || ktap_print_msg "cannot remove $CG"
> +	fi
> +	pn_cleanup
> +}
> +trap cleanup EXIT

[Severity: Low]
Will cleanup() run if kmem_private_policy.sh is terminated by SIGTERM or
SIGINT?  In bash, trapping only EXIT does not run on signal termination,
so a kselftest runner timeout leaks the test cgroup and skips pn_cleanup(),
leaving the DAX device reconfigured and auto_online_blocks offline.

Trapping INT and TERM to exit would ensure cleanup() runs.

> diff --git a/tools/testing/selftests/dax/kmem_private_policy_tool.c b/too=
ls/testing/selftests/dax/kmem_private_policy_tool.c
> new file mode 100644
> index 0000000000000..460f80bc32e1a
> --- /dev/null
> +++ b/tools/testing/selftests/dax/kmem_private_policy_tool.c

[ ... ]

> +static void report(int result, const char *name)
> +{
> +	if (result =3D=3D SKIP)
> +		ksft_test_result_skip("%s\n", name);
> +	else
> +		ksft_test_result(result =3D=3D PASS, "%s\n", name);
> +}

[Severity: Low]
Should skipped tests report what prerequisite was missing?  report()
passes only the test name to ksft_test_result_skip(), so most SKIP paths
(including missing swap, HugeTLB, memoryless node, memcg reclaim, and
non-default overcommit_memory) emit silent skips.

[ ... ]

> +	buf =3D (char *)(((unsigned long)map + huge_len - 1) & ~(huge_len - 1));
> +	if (madvise(buf, len, MADV_HUGEPAGE) || bind_private(buf, len, nid)) {
> +		munmap(map, len + huge_len);
> +		return SKIP;
> +	}

[Severity: Medium]
Does thp_split_reclaimed() mask bind_private() failures as SKIP?

Combining madvise(MADV_HUGEPAGE) and bind_private() converts any failure
of MPOL_BIND | MPOL_F_PRIVATE_NODES on the THP mapping into SKIP instead
of FAIL, hiding regressions in both reclaim tests.  Checking
bind_private() separately to return FAIL would match the other callers.

[ ... ]

> +	addr =3D mmap(NULL, len, PROT_READ | PROT_WRITE,
> +		    MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
> +	if (addr =3D=3D MAP_FAILED || bind_private(addr, len, nid) ||
> +	    madvise(addr, touch, MADV_NOHUGEPAGE))
> +		return FAIL;

[Severity: Medium]
Will noreserve_binding() and start_faulter() fail on kernels built with
CONFIG_TRANSPARENT_HUGEPAGE=3Dn?

In mm/madvise.c:madvise_behavior_valid(), MADV_NOHUGEPAGE is only accepted
when CONFIG_TRANSPARENT_HUGEPAGE is enabled and otherwise returns -EINVAL.
Unlike main(), which ignores EINVAL from MADV_NOHUGEPAGE, both
noreserve_binding() and start_faulter() treat it as a fatal error.

[ ... ]

> +	pid =3D fork();
> +	if (pid)
> +		return pid;
> +	/* Die with the tool, and without dumping the node-sized mapping. */
> +	if (prctl(PR_SET_PDEATHSIG, SIGKILL) || prctl(PR_SET_DUMPABLE, 0) ||
> +	    getppid() =3D=3D 1)
> +		_exit(2);

[Severity: Low]
Can the getppid() =3D=3D 1 check in start_faulter() miss parent exit when
running under a PR_SET_CHILD_SUBREAPER ancestor?

If the parent exits between fork() and prctl(PR_SET_PDEATHSIG, SIGKILL),
the child is reparented to the subreaper rather than PID 1, so it stays
alive and pins the private node in pause().  Saving getpid() before fork()
and checking getppid() !=3D ppid handles both PID 1 and subreapers.

> +	addr =3D mmap(NULL, len, PROT_READ | PROT_WRITE,
> +		    MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
> +	if (addr =3D=3D MAP_FAILED || bind_private(addr, len, nid) ||
> +	    madvise(addr, len, MADV_NOHUGEPAGE) ||
> +	    syscall(SYS_mlock2, addr, len, MLOCK_ONFAULT))
> +		_exit(2);
> +	for (off =3D 0; off < len; off +=3D page_size)
> +		addr[off] =3D 1;

[Severity: Low]
Is MADV_NOHUGEPAGE needed here or in noreserve_binding()?  Forcing 4 KiB
faults and mlock_new_folio() calls across node-sized buffers in a single
thread can exceed the 60-second child timeouts in private_exhaustion() on
large CXL/DAX private nodes.

Both move_pages() status queries in do_pages_stat_array() and
MLOCK_ONFAULT handle THP folios directly, and private-node exhaustion
still falls back to order-0 before setting private_alloc_failed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D63

