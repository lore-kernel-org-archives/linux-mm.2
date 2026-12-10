Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15AAF606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 18:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NakbgmiB
Received: by kanga.kvack.org (Postfix)
	id 173846B081B; Thu, 10 Dec 2026 13:53:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14C656B081D; Thu, 10 Dec 2026 13:53:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 03A716B0839; Thu, 10 Dec 2026 13:53:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 92DCC6B081B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:53:26 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 39265806DE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:53:26 +0000 (UTC)
X-FDA: 85528971612.27.06AF05B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 920BF140014
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:53:24 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NakbgmiB;
	spf=pass (imf26.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796928804;
	b=Cf3dP1Kt/Btn/kmQJQVNPv0tj5CQqVGN11kSO3wNU0J/H7BJ1Scil0wUFDk8Z7BwiQjFjQ
	h+nNFAMJWuDAheT1WU9oQ2mC8i/HoZ+6K+P/OJCRTUJH2Kio/Bo9yccS73U+DiwtdRKoEe
	ZfxePMcskaXESrR0ngz6NLdLLD2pNRI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796928804;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kPNgLC6w3BmUdiEEg7ovT64cIsHO9aoR4lWi+liqa68=;
	b=Y4bZ5AP1txmsVbRpUdh83687U9MWFMyq1IwERzTty+9GqtNXFscL43nUys6YSvzPHYTvQn
	+5nifxJPoO2wIUspJFMybCLTdZ0/g/7BFOLPKXWaB/huDdS5VC2G5/GH0k/o4TRf2NLUu4
	xP8BRHuXNTjfkejTD3tAFzLS/cFd4QU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NakbgmiB;
	spf=pass (imf26.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 0367B611C4;
	Thu, 10 Dec 2026 18:53:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 01B4A1F00936;
	Thu, 10 Dec 2026 18:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928803;
	bh=kPNgLC6w3BmUdiEEg7ovT64cIsHO9aoR4lWi+liqa68=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NakbgmiBA9JzUzUphikJxzd7COGxX2CcQIGgqJIF4IQeFmvgtHnu2t5Q5CoOsyojG
	 OrC8t5nl/Ck2PJlEK9NoRxxmBwqr+QLMtb+SadtCl8xa/8j07GRYuXDTK4ea092w3L
	 g8WOtgAPsnorthGkBSSdmFZUlYz5NQuotXdkA16gTf+x61cALkCmP+hJ/Kzxc/pgWJ
	 ELo7BDIGyt1I0GvXnry5QYtajZLT+fspvdV8/b3rPLSRlFldFeLgcIZyjmkisNiEF0
	 QGG0qbJz0hmtZAW2LW/lSVplJVMfv0y/qXN6VrLDRS3RZJV/8se0b5E4kEYbAVnpOI
	 TVM88pDWFPsQg==
Date: Thu, 10 Dec 2026 20:53:20 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: fsdevel@vger.kernel.org, bpf@vger.kernel.org,
	containers@lists.linux.dev, linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
Message-ID: <axr1IIQ1PW3blocC@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261210-navigieren-gondel-sitzgelegenheit-0c14e6f83929@brauner>
 <axr0NyxXtY4UpjH1@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axr0NyxXtY4UpjH1@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 920BF140014
X-Rspamd-Server: rspam03
X-Stat-Signature: yux5eotorgfhbrao1pbfqsnbr4nfdwez
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796928804-728906
X-HE-Meta: U2FsdGVkX19Ra02gZun8tfmnrFXUiHYrwxOz9KlqdG4OIjcf9hHlVRbj+zaFpvGY3iaoDjb6aDq5A68L8o1AL3r1wBZX1gw2w6+pkO+dNyG7CS9krk/yW+uUwR41K+XyiP9LrRZzrLhj1r/e0BK9LB+3UTO/RSyxTM8Zo+rRvzVoCeOGE5WfWtFNVyWdmwkelh5Yn4zB3aNdltODzx8bObn6lFNf/kxAOZhJUNW5OJvVtvM4HW9wjV+OsFfO3WbYlG47BvkOXPtQPA7YSp5hFro/rcokjLO11CbUtPVtXhUnTLMB1rBqRHObFpy+h4i/wFr2xvFJWFlsRz4d70nSvWebFXvVYIJxHJwsZjSuy/xO1HFL7U3NEt/JHq+pMuuZH/w6Z5aGqQkDN3OSD/7KW/WIclEtlwHg+v8Ho/MgTFTz9NYBRY0OrDJnYmv8J6ExmhYsUNCy/jST6n8f2GF5vZkgIp2Q5shpMtp1WfgGv3dNqOM7p9Fd/onrBsfIiJn7PSzshTtMMkIocNUt1UsU+Jyo2JRBGbUujJasS/JHt3jcCGtNJ9amhb6ssvdC1hkAXL2SAr0aMOMfU4BLH3oLkK1YQDyvUkMWNfW7NWCpr8C13TSgxTuR+E8/nJopkyWMl7NgH862foWGngWoO7OgMJn9eCXDjr50tObr0CaW+CBXiMO1fX4ENQjvNXiRSuURxTuRJF8+Ftcy5n8Mdv7ffUP45qD2JaoOocJhVsWtPejR6D78uqVQ2UHZhyOvOb2cE5xhQ0wPREXe7eY1owBqPomecpY7xXYTcqEJPpVyFj2I6QFRcM+eQB35QMrqL6U5ugijFyKc2TokJB8W5rrhpMN36kuAHaqCTVCEERM0FVWHCN58eisp+cK6ZNsOWP/bnpsoG4KGUXZ/ScQb0lnaw1okGgR8bYnfW2UjGXtyJqqLxR1gcfHT+vllIJeHS5Vv/hGC29VyfrRcQA0o4oU
 FXbIC/ic
 0Z0jpOfUwxNRbNthv333DW9/Q2zTvjVzcS+jhN8xjMnVpilr5VYeKVAazXJ5B/rAahfdo6QCc5M7rTveC9LtsfJwIdr+WAKia9WLHUcD2Qubt6JwlwM3aTPB8zQfdtsIGducyT5e/7tmVMXw/5OWrPGKQGQD/iA4c58pGJyRFN5NDxD28AwvoTRS7639cbF0qt4dFJsBM+oi0p6Zv5Ir4rIHJF52bska4q8YUZ0eRqYuRFtG6AUVUpssv4ipzxQGAIzE03iDv5u3bPQkHjBSLBXJ8uHYIwAh6nbuOq/+7A/HSRDXUCZe2k3xnlR8d1qMC/nJqJJi2mMwGcFUafjklf36BOfweL80AtbJxbQHMIVrGlaUSPxGH1f+yBa3mEBXZPIVgzC4lwwsz5XYus/byNH4SxDK4TGfAKiXSffm9D0N1PU99GgSPnCSCEsWPpNfnsHLNMZJLqPrlfqKB6yJpCu0wId/IIF+zQ3/xWCIxltXTppUiB3AhhFav9dtzaCxui9Syml5yH42SRjM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 08:49:32PM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 10, 2026 at 01:50:55PM +0100, Christian Brauner wrote:
> > And stop brain-storming solutions on-list.
> 
> Thanks for the response. I'll go this through and improve the test that
> I've been developing for artificial concurrent runs so that the state
> graph has chance to end up some of the conditions. By doing that the
> feature will improve along the way, or shows that it is not feasible.
> 
> I'll make the test itself run with mainline, with runfd, and later on
> with cells.  I can test runfd and cells even  with the same running
> kernel, which gives fourth test target.
> 
> Some of the issues in this patch set that you mentioned have been fixed
> but it is not the main focal point anymore. It can passively improve
> in the process.
> 
> I have a few possible bugs written down that I need recheck outside of
> this feature (or actually source is yet to be confirmed). One of more
> obvious looking I posted already yesterday for vdso/timens, which popped
> up by reading call traces of test, not through failing test. Sent it
> just in case, not 100% sure but at least Sashiko confirmed it.

Or browsing source code while going to through call graph of successful
runs to be exact. Not a merit of the test since I just by chance found
it but good reference point for improving the concurrent version, like
are all the remarks you made.

Br, Jarkko

