Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0150E606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 20:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGVzYy8+
Received: by kanga.kvack.org (Postfix)
	id B43246B05B4; Fri, 11 Dec 2026 15:09:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B1A5B6B05B5; Fri, 11 Dec 2026 15:09:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A576C6B05B6; Fri, 11 Dec 2026 15:09:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 867E76B05B4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:09:06 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0828B160B54
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:09:06 +0000 (UTC)
X-FDA: 85532791092.03.45D0881
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 684BB100009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:09:04 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OGVzYy8+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797019744;
	b=emN8OkoVTlosH4a60pyD/RhgMl6wFQWFifhl6r/Zqa+cgVv02KwHetKfzzx26B6y6DH4LT
	FufZSOne0HEPhfUS/Y8XVh7rMtqmiv0pal/HgTQe6uWj7IiNgdDf3Me/k2l1DyjmS0gnyU
	1WfQ0ukFz5SMEu32Zsjh9IrKb5TDQ7I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797019744;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lV6lWqrsJlFnvxiW8Xtbb9bYh7t542J9fgBptwKN1OA=;
	b=RZo0gwsqw7f6CyoBh1f6pSxmNWFLnJT2NZ8QDTO2BObKgB46xlNMR2yuoFbwbTdiw9TBrN
	2Gh9RNBi3rxPE/hfT5FZqSWJ+JFdg/6ZK1p7CGhT5z1YV0H/GuzK8P7ojyBK0gQB9KaHxg
	54RgR2SmAVrLm31fnOHUgahuhfN3oFA=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OGVzYy8+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8CC4060E57;
	Fri, 11 Dec 2026 20:09:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF95C1F01563;
	Fri, 11 Dec 2026 20:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019743;
	bh=lV6lWqrsJlFnvxiW8Xtbb9bYh7t542J9fgBptwKN1OA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OGVzYy8+q+c+h/KXM2Rw+d6w0XU4gMEngPRRr+di7MjJ4vRW8zUivmyEUwnt+yM8m
	 eMN412GHAF+GKcexro/MyEOih5VDLxRfrQT9iJ48bfGAwov5A4fgVeRHIFgX/RgzJm
	 sYn5UUPBJcJC5rD/61i3XJGE37KcqR1w3OuDCjorOHU6cwQn5YO6MGK7TklFfu1u3i
	 ZIpkufDfvwry413iUoaQHYJP5dQS2/SWX93qvOYHRE5AgG/0mwqIm5yZ6xiZGjE6qd
	 fL2vt1y3wAhqQ9ROGoWPLNUJxVBYLVy/MxuYNTL/su1M04qGDr9VxvLdYT+VcdMu/V
	 c6FqmTEfZNrgQ==
Message-ID: <sashiko-outbox-264504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 64/65] selftests/dax: test cpuset interaction with
 private nodes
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
In-Reply-To: <20261211-private-numa-nodes-v7-64-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-64-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 20:08:54 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: z33ayme6pd66zen9unkwzzgc7xht8sna
X-Rspamd-Queue-Id: 684BB100009
X-HE-Tag: 1797019744-736801
X-HE-Meta: U2FsdGVkX184l9XvCDIf0lvkUgG5hKa/cAi15EmsPBtNAfeDeedfYQi4tmIGBoTdgr/ItJmAPi0e6PWSTEchfZZ/v15j68bQf+fRKWZCC0xzcMXCb/cWHCpDShVLi1wDFHkn5zdReMY5Ht+kv/5d1v/bFSF1MhfW5FuMgHlykeij1Cq1YrGba4S9sqyZ8kp//mdTom13/Vev0WEABuwtT1Cl0Q5JTOAf8Pp1F6Fkr5KZWPNdX8lz9YPLV/ADpJsErWfoT5P3bXOfoMPDxhoXKTwoI0QuCAoC1Tkhp3cTZ7Fj0NyRg6JgIOUFvdCet7Uv83vzrGFg8i01ocUmmAYtFqwmqVc5ufI9vFR5XaROK5y/6HI/ytk8gTkVhgT+ORfVCI8QY3fuhItaB3ZMr807u/XyfHhesPra3oqO8Orvxxcf+xAKFTUNOEbL9rOOUziOszc1AGwP0sJza8HbTJqmMtZ4BuHUESGD25WOKs4FJe9fIDOypToJakSx0k1y4IEw8YI0Q/DmVjcPBBD4+otV67zzPJEiKw2I9J3VlBv4CasO6fIc9rD5dJi5BevoL+o2cwsaBJIkRyeOLj3qeGnXhRAjAo0UFfyLDNrRyURdS2eUKYhZk2yeBQPIa0zQ4qCCpSSqArWSrIgCdgAHt+Ev1RbLcE/7Cq1884vCdzYeXVZKWlzC+xKNId3u4+ivHuYJREAKjAW3KDehbC7tzBBFo6bajtl2c0sAmb/bWMcnz03pP9MBScuR+86vEuBvxqmUT9q5Ap81cxTVkGS3To+4CsVhkQF4Cpo/7ntnxwm56+7mn+Kz79UAmfzA5m3t7n/4ov9aL1uxbzEC9gf9cvU4bNDXsRTTYh9KCTf7z1eAvktRMj4NZy/yNF9C8uKS0nf1OjyzwBKSDWVvUaAvgyN+Dm8iNfPDxA4DoZ6yGTwU1Sho845DFOGGC8UrhRPF4Ba7zB6cB2y/KSCvwhbYn69
 Eo3n3wW9
 78ugdmEnLdNF4qeRhrRBmPCI7GQB4Amxd0pZ57r+ytamPMZrGW2vjgGN4kMl0nVfOd485cPCfOOWmKzQ35NU7wWB7rVXGO6Wo4WfOVyMMlV/D39Mf/9pv0uuxXKOD8H1qU9gHZTd1LxtdnwUf6wiRp8/Ge8OGF4FTU7+8Msuw+Ltg/cmviTINoqrZW+E8BpTqAiExJ/NliJOkpsL9HI/yYkzuTI/iWRKJ8l7GWeLTqbQEH+50WjfbSM1T09nRjtVK4pphSDFqAiTIDQ43UMfAQw8MiToTXpc5thyMZTAqbup6lXWC2Y1k7XeHuYu0CnVF/SvbUNIEZi5QL30cWugQzIbFqbiUSL/Ak38p9WWucrzcrxLAeB6XvW3pOnC/sdUJQ/5T6jkvn2qJYTOB5dE6bJ+/Cf4otjva2nGSHAOznoY7PPJwXIiljtbw7c97+hzD6v+ygt/PGYdVHmGdvc6dYsNSL3NEqxeh0AK01QAbhxvZQbgqAlAbEK6rxSs7ISzaqt3DxA3kxp6Af7emSsgQTbQs71Rp9KLcfzgkrU7ovL1TUuISaLfvTnCIEQ6JyVkwRVDgTaSaU4yBxovRgEsJl8e9uzx9pdKPaGXeC00wKNvsMyWXs3CtAz5b6++PEsVCeBntxz7va7QIh63vr0MGccVKpuiJnxvEYSpbv1M9SxjlnD//+l+iW4JLmV/xz7IhS7og7L5jkJ2ylQTAO5PeVJNkqTNfUZF+AZpkwDAgrghalljnMP8yXXy2U54ZM0GA6txZrzSP5eoFIwg3tzzj7ZdxEsAY3159waVlXGR6gycj5xsbOfrcIKRDy7TRcPBYeboff75BrzfWLDrI8MgZQ5QXYuDPfOhTjcMLbIzblI4c5Fwh1upiw0POiYtQao+pqZAK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/dax: wait_output() TOCTOU race misses final stage
  output
- [Low] selftests/dax: run_common_retype() hides diagnostics on check
  failure
- [Low] selftests/dax: private_rebind() lacks getppid() check after
  PR_SET_PDEATHSIG
--

commit 19aee57d5c635d14061a722919a5a2027343b38b
Author: Gregory Price (Meta) <gourry@gourry.net>

selftests/dax: test cpuset interaction with private nodes

This commit adds cgroup-v2 cpuset and policy rebind selftests for private
kmem nodes along with the kmem_private_rebind_tool helper.

> diff --git a/tools/testing/selftests/dax/kmem_private_rebind.sh b/tools/t=
esting/selftests/dax/kmem_private_rebind.sh
> new file mode 100755
> index 0000000000000..5282ca0f8228e
> --- /dev/null
> +++ b/tools/testing/selftests/dax/kmem_private_rebind.sh

[ ... ]

> +wait_output()
> +{
> +	local pattern=3D$1 i
> +
> +	for ((i =3D 0; i < 100; i++)); do
> +		grep -q "$pattern" "$OUT" && return 0
> +		kill -0 "$CHILD" 2>/dev/null || break
> +		sleep 0.1
> +	done
> +	return 1
> +}

[Severity: Medium]
Can wait_output() miss the final stage line and return 1 even when the tool
succeeded?

On the last stage of private_rebind() and private_retype(),
kmem_private_rebind_tool flushes its stage line and exits right away:

shell                             tool
report_stage()
  kill -USR1 "$TARGET"
  wait_output()
    grep -q "$pattern" "$OUT"
                                  printf("stage=3D...\n")
                                  fflush(stdout)
                                  exit(0)  (CHILD exits and is reaped)
    kill -0 "$CHILD" || break
    return 1  <-- misses final output

Because wait_output() returns 1 without re-checking $OUT after breaking out
of the loop (or after the final sleep), report_stage() reports "no answer
from the tool" and fails the test.  Ending wait_output() with
grep -q "$pattern" "$OUT" instead of return 1 closes the race.

[ ... ]

> +	kill -USR1 "$TARGET"
> +	if wait "$CHILD"; then
> +		line=3D$(tail -1 "$OUT")
> +		ktap_print_msg "$line"
> +		if grep -q 'ok=3D1$' <<<"$line"; then
> +			ktap_test_pass "$name"
> +		else
> +			ktap_test_fail "$name"
> +		fi
> +	else
> +		ktap_print_msg "tool failed or timed out"
> +		ktap_test_fail "$name"
> +	fi

[Severity: Low]
Will run_common_retype() hide the diagnostic line whenever a check fails?

common_retype() prints its private/common/policy/ok counts and returns !ok,
so an ok=3D0 failure exits with status 1.  Because wait "$CHILD" takes the
else branch on any non-zero status, $OUT is never printed and the failure is
reported as "tool failed or timed out", leaving the inner else unreachable.

[ ... ]

> diff --git a/tools/testing/selftests/dax/kmem_private_rebind_tool.c b/too=
ls/testing/selftests/dax/kmem_private_rebind_tool.c
> new file mode 100644
> index 0000000000000..176720e2f732e
> --- /dev/null
> +++ b/tools/testing/selftests/dax/kmem_private_rebind_tool.c

[ ... ]

> +	if (shared) {
> +		if (pipe(requests) || pipe(replies))
> +			return 2;
> +		child =3D fork();
> +		if (child < 0)
> +			return 2;
> +		if (!child && prctl(PR_SET_PDEATHSIG, SIGKILL))
> +			return 2;

[Severity: Low]
Can the forked child in private_rebind() be orphaned and hang if the parent
exits between fork() and prctl(PR_SET_PDEATHSIG, SIGKILL)?

PR_SET_PDEATHSIG only fires if the parent exits after prctl().  If the
parent dies in that window, the reparented child proceeds to sigwait() and
blocks indefinitely while holding the shared private-node mapping, which can
prevent device hot-unplug during cleanup if TARGET was not yet captured.

Recording the parent PID before fork() and checking getppid() after prctl()
closes the window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D64

