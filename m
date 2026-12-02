Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57067606A681
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZoQoS6C
Received: by kanga.kvack.org (Postfix)
	id 7A3366B0678; Wed,  2 Dec 2026 05:15:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 77A846B0679; Wed,  2 Dec 2026 05:15:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6696A6B067C; Wed,  2 Dec 2026 05:15:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E5B246B0678
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:15:18 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 77233140254
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:15:18 +0000 (UTC)
X-FDA: 85498635516.21.E73920D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id AE82B20006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:15:16 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CZoQoS6C;
	spf=pass (imf31.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796206516;
	b=kn7p3IPze9QY5jcZvvg97wdnDxySbXahGN4TM+JYqcHHKzjBDZaTpQZZuoChrx7Ezaw/cs
	Vo7rR3xOK7j3uSE2ADrYmyjyj6ECSrJbtCQmwvIF73SalLca3glOjfNlf7BOyqh4mbuuqq
	o0yvpbwhA5d45ICE/TobW9O2xQPvG08=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796206516;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=txFktaLGDL4/cLLCBJvcOWs1csANNzwnme5ZuEHX4oA=;
	b=0Y12PnKPuBhct0eg7agxPdKqrsQGVVRsFI/nOUismKlQ8++1FtUBo9Hva51VMELYc8o/cz
	rq9k/RVF7Z0pB+C1qljU4LmfKq7G8mQiKQOHXJqvZ23rDbvFlAzmXKpQBE2wJtVQK/rPuV
	x4uF8UhnODueZn1ThEg6VD6Q8KwN89w=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CZoQoS6C;
	spf=pass (imf31.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 4040460E36;
	Wed,  2 Dec 2026 10:15:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C0B471F00897;
	Wed,  2 Dec 2026 10:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206515;
	bh=txFktaLGDL4/cLLCBJvcOWs1csANNzwnme5ZuEHX4oA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CZoQoS6CYB95WtAs9ehes1txF5dQ6LU8TIslkreKaeJEH0cfVWiScV61RVgc9LI/O
	 lFOUBf8jrfb8r5mV//gvsU7q09ZdNLaGPBWA1l1u5sbJCEJSzCWs0zdowO7X8nO5pz
	 q6HsRGcRL3vrE03XFuTRVJmipW005GKIdwohHKjDQhWKF0tqYA74JsB3VEzen6E+HF
	 gZ4XVvRHL74KH5ZtHZrRnw9A5ym3ED2JuthXHlf3+iRNhwucHzweN4ZXJToL+/yv0e
	 w84FRyrELWVkR/AUBhhFHyLnpyHb4enJKsmDH97gAXM8HDffyANOtR8qz7lxdZKbBE
	 4Gp+KXDJ8/vzA==
Date: Wed, 2 Dec 2026 12:15:11 +0200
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
Message-ID: <aw_vr8pSdPtBupK9@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-30-jarkko@kernel.org>
 <aw86AMDZZdPft3m3@kernel.org>
 <aw89-6Z7cNQXs_zr@kernel.org>
 <aw_uHbrZwtRzu1s5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw_uHbrZwtRzu1s5@kernel.org>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: AE82B20006
X-Stat-Signature: z9h9qo58fhzijraswceiczom7aeb9k9k
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796206516-183604
X-HE-Meta: U2FsdGVkX1+skon8ng/YDRfvzW4SmUMlEwMLZpYaEi3lfF1xsT4Ne4hahqWDyq7O9zu9QpdgirupSop6X3fSUSBV+dUIV0yOoFS1FiDSBZviTk2ann1Lzod1+A9tTZxrTcc4aP2gXZkX+IK20ONM+zx0pPtXRnYKxg+dSOg4cXP0yBCvMCfyvHQW0G3NH381rY+aYmZHPXAln7DR881T+P7FXmHSvGgGvkR+MBklOyRJLfuQNIFRnaazThnw9zXbq/hMjLr7C71U0Guz7JKLVdgA0IVVVFCjKZqImG9HkASOmVnLz4CkB3gwf+DQRJ2pp5is2nZYoSJKnVJZoOSFQZce8L+CFbVtB64uhXYA3nDgteP+uhdyaTwklMxL+s/GhOx414DsCtyjr6R8gnudn1nAHs5RBAdmXWdG8gbEbDqTDLBrYQQMqnUE5zp25f3uKASQtWCcjv/zLCWsSU1L11JDNScxe38u0BQw9XmjJa3Gx5XRRrKpAN1IqAy9zZN5bpNTDsGH4wiRTA2TVBIIc1+/hjvSCmHvv73NOOO2hmXohYzm+xJJyd1qBpeJwUAfUSHXsZYrZbSlos8kHSPp+HKNH7tN6QOAEGdzMvFodsq+Cw6RkClEnyZ/cyv/VhQDtrA7irH3HLxcp9hc99vQp2FE+Xr1A9aLjedgaO3Mch1knpoP/Rnu68FQBOKQTVzdqxzB8O2f8xwvQMOgcEpwSv4Lf3uEI+M3JUch1ZBXrRmvI8IntjXioX9oVR5NuXOafGGjIGRpCDyVN6xAVsTkb+KqKHi+EFheFvhgi876USORfoas6xPhKmSELllrQSizQeip0+E9uwzB9N+Cu/xaQYyb2lnq9qhjQRgPM72aI3yDmm91GN0N0IG8bT1L+9ylpovhLoQKWLxbeXgpV6UhUhs53Od4uzXW2wL5SrWw3imAOVdhJABoqVASuMuvyXGwRgc3Ap2/nXZXXka+87G
 /dFTImOM
 t0fP1qLfiGg5+doykLgXc9uPwFDRz3zcEFuPYSQ4qTky/m5H/imNl0sV+xNaauGYU2cGnaDtE6PGRSFp6MWODU3W2SODLpE7bFKhd14PiL2zqY8vmKUKhOXIvSWJqUlEjXbswLxHOM2OB+aJEWC+Pd4BUQr1wGmg2dI/RkFffmD0OuXisKA6jRsfNUXuanJSptAlPvvgXvHtBmIB5VYKEbIaIEB/77agigHcIQO2EImK2cUgMQgAa3oW0IxXaq0xS5o4Wenh4i0noiC1jxaPUtXUif1IB2h8N4/V460+SzJxwrRFW6MNyeTa/Ywsp+D/YGYZMdgEsjD7RziHrZAE+w5MCQL2p9Ll7SxBWuR/N5SV6TVg/kr2G8ks7zfMSu8qpiT0vKqOz2wx3xPjLFL505z2adVj2a9nLz1DTKIg1gz5dDjSJv2/3p307zpCLIrLC5GemDv0NXj4mKhXRlM6wgwJ6eB6Q50BXXXxffoXbuMgi6gpkSB0riRPWttMZOg6bPMotfnpOIE50P9w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 12:08:45PM +0200, Jarkko Sakkinen wrote:
> On Tue, Dec 01, 2026 at 11:37:04PM +0200, Jarkko Sakkinen wrote:
> > And if the patch set won't fly, I'll discard it without second thought.
> > 
> > I can measure this and if the quantitative facts fight against what I've
> > been doing, then I can at least fail with a peaceful mind :-) I also
> > proactively want to prove myself wrong, and there are odds that of that
> > being a legit outcome. That'd be totally fine by me.
> > 
> > The topic is complex enough that I rather trust in measurement than
> > arguments (including my own ones).
> 
> I ended up doing a trivial and non-portable wrapper called nsexec-cells,
> and instead of deleting kselftest, I ported it to use Cells uAPI via
> in-kernel syscalls. The commit was renamed as
> 
> 	"selftests/cells: Add Cells test suite"
> 
> The code for kselftest shrunk to about quarter of its old size.
> 
> I can run it either with Cells-enabled kernel or, with nsexec-enabled
> kernel by issuing:
> 
> 	nsexec-cells tools/testing/selftests/nsexec/test_smoke.sh
> 
> nsexcel-cells traps Cells syscalls and sysfs using SECCOMP, and
> executes syscalls I introduced and pre-existing syscalls, such as BPF
> LSM shenanigans, which is a sweet spot complement to what I've created.
> 
> I've now peaked the source code of Cells a bit but it is not comparable
> to my code.
> 
> My code is not specially awesome kernel code but I mean... Cells is just
> across the board quite bad stuff. There's no other way to put it.
> 
> It's now so that I finished the job; and Mythos finished the slop.
> 
> So we'll wait for it so that we can let it win this artificially mounted
> context :-) Love this reality.
  ~~~~~~~
  contest

Freudian slip ;-)

Br, Jarkko

