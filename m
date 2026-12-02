Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2E93606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 11:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6bCNQ0C
Received: by kanga.kvack.org (Postfix)
	id 8ECE36B060C; Wed,  2 Dec 2026 06:31:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C5666B066D; Wed,  2 Dec 2026 06:31:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D9DB6B066E; Wed,  2 Dec 2026 06:31:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 53A956B060C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:31:44 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 82EDA1202B1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:31:43 +0000 (UTC)
X-FDA: 85498828086.11.D08787E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id DF4A620007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:31:41 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n6bCNQ0C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796211102;
	b=3Cr+AmcCbhDeYkKsRSWmUVL/bBtNW7L9piyfCZlEWp1NhlDWiURnbI2qxfJW5hlGYdKTUu
	kn3mvQ5B7X8oq9R+V8NB2RYVX7KNFz8Zk0y/5EMp7Qi9lxh30IokbQnJinltFrdgvy/IjI
	m145RwZkGpvTDr9jPo1rXGZkeFwBASo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796211102;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p+oB5g9546NBogNNj0oesjx5XKlCNYxh0qgqwzl0a5U=;
	b=buHR8YUACYWbmwrpndX4Y30dQ20KZPcj1dL5PAgTizj6spL5+d6EhuQHP8N2bZewOd8Ga3
	GeEUmNDCOXzrYv7CqajKGiD1kYmMtBf4SKQVoscDjeSaOpzc0Tsr/wN8JhNhMKU4Rq9x7W
	dCfQafrWiJi1sFt+3Vqx1ifywPhwxyo=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n6bCNQ0C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 6831D627AD;
	Wed,  2 Dec 2026 11:31:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 50D911F000C1;
	Wed,  2 Dec 2026 11:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211101;
	bh=p+oB5g9546NBogNNj0oesjx5XKlCNYxh0qgqwzl0a5U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n6bCNQ0Clkh7M3LLXH6Gm8A2XGXrdYTxya7s+7xXTsO7P//Bt68J0rM08u8ecOVpL
	 skkXNyXVZmiD5G9/J/O9iPDyaF782DthN9oA1KB15wIzLn3NifgAldyQ7y5VtVvM3z
	 qbNSdKfMjxk55awz4IV0A+YP4y1gT7tBDaYf0NCGfiJB7WNTL3qNmPOC0NtyELPTdf
	 qMFJAs82CAY6HY8FE2glK1+bfdXhBUnojEOVt/AGk9QhKQ2DC1IsSY2+grqcMRresd
	 eRROuQ+0H69CV5KOAs8lwWIAZ957P8jOPLADVVt6KiC0GMalT7gT8wCY/0X/ehRGko
	 k3bo9gwV4Bsrw==
Date: Wed, 2 Dec 2026 13:31:36 +0200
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
Message-ID: <axABmMUfM7FNPbUY@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-30-jarkko@kernel.org>
 <aw86AMDZZdPft3m3@kernel.org>
 <aw89-6Z7cNQXs_zr@kernel.org>
 <aw_uHbrZwtRzu1s5@kernel.org>
 <aw_vr8pSdPtBupK9@kernel.org>
 <aw_1N_zn85YSjjRK@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw_1N_zn85YSjjRK@kernel.org>
X-Stat-Signature: gxg87fqsugdbf9tchgmxz7gq9mzd4bcc
X-Rspam-User:
X-Rspamd-Queue-Id: DF4A620007
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796211101-695914
X-HE-Meta: U2FsdGVkX19GRhuOxG9m2RiySasCfkqiyAQ0aquzXf+PZZ2c7FZnK+HY66qV0+eFkoiFITOg2D57Cwc2PRH7wn92ivob9FAPP8s+bh4i17ZwW2U1kgiUp2IbaO0XNhu4T6BxFfMX2G/UlPg2b7avvWZpUteo5yrSRpbBsiPT7tH68zf2/Q4b6YHBcVL47VrIZCRFnNensFMzS/wjesdCvhqCFmd4PoELFN3RhrnKjS+gj4GfKi+Ah+wwMqGZK49Gh9ghhp+RspaTBPBBdPEdEC6VcbR4mz3lTLDeuY8QLLLp3rQd0t+2TSFXtce0y57f37Da5cyseo0nFpLoLOmS0OzncNpv0eeHvCPJaN1Do2j/eIseArIeXBzYBG192U4L9BCPB/UreWkadiADXti5YlyiJkl37EaEEzYWPBgnp0vu5gz0QaBci2z03+Kpp0RXw5b3GsXi3JloZlJ68nOmW8QOr0iWDNwUTWN/89QnwgK27Od+TIof8xBTmrXpNglYCKg0uicR//wvE+85ECZdbiQBVJCrb3agZIaIvWLMFVKsi+ItZ+iByfq/yiI0qH8jz+TMp6aj1svtCXygoaoL6DlOzl7aCeaihd93PKpBPk6P4Nb+LWPNC7DFkihnIg4mMQz3uNrYV5xLBvbYqUqzDKY0RujY+C37/GgMyzit3rDM6Gzfebl8OqOMOSZ/qKNssnG2Uz4Gx4A7jvZgcGBvZomn92hwF46zVFpZ6+TsbBKBW49xxX6C3YavF0o1OVzgQ/JDdf+6ZXy/zfohYTuMYEaQ+dv+dNGgA6cT75shKPp9SwY++itCiCn9gUYKTBF1wNqWW94Sw9FVRZcFolXSvZJxaEoy9BJN7YYspAt2tUsyrOMf9JKEcGynZkbcCet1hc2+Y5BcPYdWNwgPDFs3AYQFtohuNMQrM4G4n2tf90D+pzU8VPYlrTk5QcyArkTI44ouhTc0UNDiy7bSegF
 pKa/57nF
 kDxSzwwsoSkc7llGBi7jgmj7MOGqSHC1AOvk+PZqTUldlDsO2B0EZaLXq2F6rxanaZQ8urFk3BR1RKNTUhNl/w3B/O+PWB4RE2Jkk5IJ5GeKS0zohQdCKqGj/eAOHzzYOOg7oah/GegqTTU/0RMURtAv97fV8YLLv+GaxYIMAcTs7qDcBNO29z7YI1GK7HzW+YgDQyGkk4WkMCf/DFp1/O/JSi5hugnerXsm519kuh0C9yqszooAIqfkKOyjcUjF4HIb7tnfRJoDc4Swh4r10TZALtYA06SaLe5JUK6t6btMmDrx2W7hi/u6qHCA9LuGdjJ5lAN44kXTbLDg7dccPbXq2RgRZXLROkugwV45MUPjLKzlKGIdTybMeRAdUZKn0VLVR521H2T5MjqJN0I31W5mh7yvIpROuoKDfthzlIXiyOmHfw5yhVZelGzqfbUO2Er4PNj5MfP6ncX3QIrvDugoyoqKdpmo/uTRHPJ3kX21tL7hQE0qyxotNQTl1CJAZ7/dJGj0c9QYsm/k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 12:38:52PM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 02, 2026 at 12:15:16PM +0200, Jarkko Sakkinen wrote:
> > On Wed, Dec 02, 2026 at 12:08:45PM +0200, Jarkko Sakkinen wrote:
> > > On Tue, Dec 01, 2026 at 11:37:04PM +0200, Jarkko Sakkinen wrote:
> > > > And if the patch set won't fly, I'll discard it without second thought.
> > > > 
> > > > I can measure this and if the quantitative facts fight against what I've
> > > > been doing, then I can at least fail with a peaceful mind :-) I also
> > > > proactively want to prove myself wrong, and there are odds that of that
> > > > being a legit outcome. That'd be totally fine by me.
> > > > 
> > > > The topic is complex enough that I rather trust in measurement than
> > > > arguments (including my own ones).
> > > 
> > > I ended up doing a trivial and non-portable wrapper called nsexec-cells,
> > > and instead of deleting kselftest, I ported it to use Cells uAPI via
> > > in-kernel syscalls. The commit was renamed as
> > > 
> > > 	"selftests/cells: Add Cells test suite"
> > > 
> > > The code for kselftest shrunk to about quarter of its old size.
> > > 
> > > I can run it either with Cells-enabled kernel or, with nsexec-enabled
> > > kernel by issuing:
> > > 
> > > 	nsexec-cells tools/testing/selftests/nsexec/test_smoke.sh
> > > 
> > > nsexcel-cells traps Cells syscalls and sysfs using SECCOMP, and
> > > executes syscalls I introduced and pre-existing syscalls, such as BPF
> > > LSM shenanigans, which is a sweet spot complement to what I've created.
> > > 
> > > I've now peaked the source code of Cells a bit but it is not comparable
> > > to my code.
> > > 
> > > My code is not specially awesome kernel code but I mean... Cells is just
> > > across the board quite bad stuff. There's no other way to put it.
> > > 
> > > It's now so that I finished the job; and Mythos finished the slop.
> > > 
> > > So we'll wait for it so that we can let it win this artificially mounted
> > > context :-) Love this reality.
> >   ~~~~~~~
> >   contest
> > 
> > Freudian slip ;-)
> 
> If someone claims that it was done with tears and sweat, it is fine by
> me, and I believe that.
> 
> If someone claims that the quality is actually great and it all makes
> sense, I'd think again about tokenmaxxing, start going to gym and do
> something to recover the cognitive abilities on top of that :-)
> 
> I'm also poet of Claude alike Haikus, so let's put the previous
> paragraph into nutshell:
> 
> 	AI is like a car; but for brains.

My hyperfocus disorder, which makes me "overclock" from time to time, is
something that I retain normally under control but this really just put
me into alert mode i.e., I felt that I need to fix this situation before
anything actually bad happens. Mind the spam but I fixed the thing and
told my non-political engineering opinion about the topic.

I don't feel anything if my patches radiate because of this; as I still
executed the job properly. And I stop my gym break exactly now so that I
can stand better code like this (i.e. taking responsibility of my
hyperfocus disorder, and addressing the issue).

Br, Jarkko

