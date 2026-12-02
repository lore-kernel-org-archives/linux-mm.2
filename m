Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81898606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SV3R+Li/
Received: by kanga.kvack.org (Postfix)
	id 3BA456B062B; Wed,  2 Dec 2026 05:38:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 392B36B069A; Wed,  2 Dec 2026 05:38:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A7696B062F; Wed,  2 Dec 2026 05:38:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9FE016B069A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:38:56 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A40F480246
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:38:54 +0000 (UTC)
X-FDA: 85498694988.16.8C8A8D4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 0D5A61C0003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:38:52 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="SV3R+Li/";
	spf=pass (imf21.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796207933;
	b=RvcGBzYCffeADvPshQNDfDvpBn/GHw+nkzcLXU8vP/t8treGwk2ynn0xBb/k4MflYp8vqZ
	1n2YIcRcihg+EYvpTshdRtwsxprUIm7jMdthS4vqqt+yTEVYBGU+lodOPo2h4y5sKLx/Z0
	q9AHX7T/+Zd9fcHLDPFI+VSUYN28jRc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796207933;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1OkOjupRMcnJWAPJ8/8wxNv4cnwIeYNhTR3Ca23FHcs=;
	b=oqo04k5g73sR7H48IV/ieNbyUUUPhRya2XGEWQFMGHg1yMse5zuRaTLQHE8lzhxZ4Ho4Bk
	F1sposfS33hWNPgLuTUgsZVY9msD2v/fXa+jxTlHHp/PjnIPTdHVmBxqHJcLjFVKEfyWGE
	SoQqvFQhuqRf/LjgfygKoRTm1fxfDCE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="SV3R+Li/";
	spf=pass (imf21.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 2818162450;
	Wed,  2 Dec 2026 10:38:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 10D371F00893;
	Wed,  2 Dec 2026 10:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796207931;
	bh=1OkOjupRMcnJWAPJ8/8wxNv4cnwIeYNhTR3Ca23FHcs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SV3R+Li/nfhAglnRmaIED0BXIIQgG4lCOQ4qU2xICb1cT9AakFp+U8lgSXol4ju2q
	 TA2E9QJT0bKrvWTqnjUVlWMqJADv8kDlnfgEeUhMfsdsHLWRUt0QWnYtAx1e9ieJuX
	 Z54UGTV9uDZEMmCyznxt9k+4xWQXGhq91iECgjSvj8qGD8i1ujCfOhuahmSf8vUvPV
	 jzeq6+8NMLRtz0ASUFxduZN7MzjdX0uJpJ3uCgtM8dlh0QH4Vd9TcV50RKdK+YAn5p
	 TlO/XDd4EHdzQ3Gg149b2JdGAI1Srj8j46xNlkUVmLjvUqR3bsUAvg3iAuEp/zd+dA
	 xNvJ47VZJBCvQ==
Date: Wed, 2 Dec 2026 12:38:47 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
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
	Christian Brauner <brauner@kernel.org>,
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
Subject: Re: [RFC PATCH v9 29/29] MAINTAINERS: Add entry for NSEXEC
Message-ID: <aw_1N_zn85YSjjRK@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-30-jarkko@kernel.org>
 <aw86AMDZZdPft3m3@kernel.org>
 <aw89-6Z7cNQXs_zr@kernel.org>
 <aw_uHbrZwtRzu1s5@kernel.org>
 <aw_vr8pSdPtBupK9@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw_vr8pSdPtBupK9@kernel.org>
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 0D5A61C0003
X-Rspam-User:
X-Stat-Signature: mz4r3fifgwp5d3mf9rdhrcewb8p1sren
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796207932-114858
X-HE-Meta: U2FsdGVkX18l2o5NrlVDFrtCeoXwRHhOV2yW4CvSshwGAuTNh6qIQZT2vnQRAW00t1wJrGbcG4hxbpiLxca0mPzNRREnrU2lZzX4i+cideQ/OFZkz3FrUmDmB7rcX1KzPeLsQk3L9ObdDNK53bEOSHAPlmKryG/b3YS4vmb8bacA26R4uxcvgvhsZY1AHWvMJXhdGnSb6Ny1Qcg4/oVKlFQD1U+ojkccSwW2H31i59ZF+4jTUhKTDnSK26VlsicDI3wlDV6FSnWcw2wcAUu2Q4lEAYFGdM8Yg6EpN2ztcwqJcTWfdyAIdHfBNht5glLjeZcN6BSiO8GfK1yWc23wDEot/x1AALZfnsA7H+2eUxebQM8iVV1u7krrCFXGdRaydtjRVCOcbh0ybZtedeeRlPbaahfvZ5AC90+AJ1GFLre/DAn9Nep6KhzEKdUFv9YYJVpuYyWyThZi3bsYK/w6sHapHT7YWUl5E0F1AbZ3Od8D8F8jhUAGVtM6Q63jfHdHxXuHqwrJfdFPTE4EdoY89G0ydjyUmjCInkvWznHauAGMaZ+HXQP2ahetfVdmjuNkepjuURXYn8cF/1OC8bymJ4v+iR7ndZi6rXKPnUIMsBvj+SDq/EOkuH3Xfl3W424tzEYAuj0ymOihbywujGPFf9WDAPOGPJ++/G5XOslIlayAaI+/R3rsjf2cC+++is1kJjNyPuQViDqajFCNg8B7GLqGZ5juwIB1kMwoCIWQjJU09fqVejWgXPSYhqN0FyKkCPj/LPuNsvGOLTLqgdjAXCJuBeSGgWF2u30d1BYJa/x7/nq1CgrSgMv1GFh2+/VU5CZaEeRWgizFh7ksSZ5TaVB1slDQLysjIMKySj6SHlSNzmfFO/OcCibGVpTKd6ri28Z7U7DbMw0gNQUp3jdiA5S3zQTMebQcy7VqXol3frXJbTQLOndox+grJawEee2xqgkCPao3PCSN3jKd13s
 Z33VfdmB
 kKN4mhSgEzake2s/sw9SL5O+7Af5OhGa80HMljFI5EBaubiZK130SqzB2zkOONuMIYPKppHqM+rExsYYB0dl09O6r8vDekrAC2TY5dOcgkKYoJQw6KzW1ZAPyotfiMGVhjnFyaWbJ51lBL26PAFtGI1dQlQjLJe2xZsiRdxEIzrHqXqaMsN+b0bTXbOmd37Y4mRuv7N1WFTWNxOYpdYcaBqOz/2VusISoXLzCTHhs/NZK0m4R3CVRdRbMFXdLEcB8e2t+tLvQf9iLIJcbfiq3FeRY/Rnpt0eiljEcAoXUkWTXB8wU1EueNbVm91mgDiGaNqVovxE9++P9JHDzZ6KkABejYRbBM12w6JcS/zXr0KgqgymL/RgyTP3RWzWeEaEPEL7xZyVqc5QegqFxbmvo2tlLyvVMZ3azFzZo7qEKwMG8fHlaEhrvfU4GkdrbbgXwjF+kRYUEuBMNFX/nIP/FZogH9PmDksB6/aAbPWBJqEEwox4Ta2UmpoS8M70SGxMd3kFRDMpKmVXFQEs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 12:15:16PM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 02, 2026 at 12:08:45PM +0200, Jarkko Sakkinen wrote:
> > On Tue, Dec 01, 2026 at 11:37:04PM +0200, Jarkko Sakkinen wrote:
> > > And if the patch set won't fly, I'll discard it without second thought.
> > > 
> > > I can measure this and if the quantitative facts fight against what I've
> > > been doing, then I can at least fail with a peaceful mind :-) I also
> > > proactively want to prove myself wrong, and there are odds that of that
> > > being a legit outcome. That'd be totally fine by me.
> > > 
> > > The topic is complex enough that I rather trust in measurement than
> > > arguments (including my own ones).
> > 
> > I ended up doing a trivial and non-portable wrapper called nsexec-cells,
> > and instead of deleting kselftest, I ported it to use Cells uAPI via
> > in-kernel syscalls. The commit was renamed as
> > 
> > 	"selftests/cells: Add Cells test suite"
> > 
> > The code for kselftest shrunk to about quarter of its old size.
> > 
> > I can run it either with Cells-enabled kernel or, with nsexec-enabled
> > kernel by issuing:
> > 
> > 	nsexec-cells tools/testing/selftests/nsexec/test_smoke.sh
> > 
> > nsexcel-cells traps Cells syscalls and sysfs using SECCOMP, and
> > executes syscalls I introduced and pre-existing syscalls, such as BPF
> > LSM shenanigans, which is a sweet spot complement to what I've created.
> > 
> > I've now peaked the source code of Cells a bit but it is not comparable
> > to my code.
> > 
> > My code is not specially awesome kernel code but I mean... Cells is just
> > across the board quite bad stuff. There's no other way to put it.
> > 
> > It's now so that I finished the job; and Mythos finished the slop.
> > 
> > So we'll wait for it so that we can let it win this artificially mounted
> > context :-) Love this reality.
>   ~~~~~~~
>   contest
> 
> Freudian slip ;-)

If someone claims that it was done with tears and sweat, it is fine by
me, and I believe that.

If someone claims that the quality is actually great and it all makes
sense, I'd think again about tokenmaxxing, start going to gym and do
something to recover the cognitive abilities on top of that :-)

I'm also poet of Claude alike Haikus, so let's put the previous
paragraph into nutshell:

	AI is like a car; but for brains.

Br, Jarkko

