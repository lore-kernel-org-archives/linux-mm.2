Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CFB2606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgFRZ+TN
Received: by kanga.kvack.org (Postfix)
	id 1FAFD6B00EF; Tue,  8 Dec 2026 20:43:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 184906B05B0; Tue,  8 Dec 2026 20:43:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0283E6B05B1; Tue,  8 Dec 2026 20:43:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BFCD96B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:43:06 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 425281A01FB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:43:06 +0000 (UTC)
X-FDA: 85522746372.17.7E14933
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 98C7AC000D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:43:04 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CgFRZ+TN;
	spf=pass (imf10.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796780584;
	b=b61ejwEV9TeUjc8cncoxVVuD6Eo5wcthi81P184JsLs85VtZi2Ou0ESwc/AIgwCZnVUytJ
	hI+V7mzvDkSLRZq3HoNGKaMnQ82ThiX6bYuIBl93l+TOhimWbN/OA+jY+YC+XYNTmZRIFm
	1ws24DxtLUZGGfD1QkagotO2nldBWok=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796780584;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aQKQfSsHlV90Z7WanqDHlPzqZfm5ZDyP2JrI8Lf6xcQ=;
	b=ZL3hnB9AZ21rgc2oKJiGnrPg1mu+09k1/wGPYDpWsgt1LID6uOMf2opdVEIpz5AUR0DS4a
	ZOkf7OFs04kSzukrVpmWlp1y+zyfJkNFidI54Jf8Vrsjw6bUOJ+4qTqiIHAIRFSFfyYAwH
	owdLohs+ojIWipa65HVQNRnbKBDabGA=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CgFRZ+TN;
	spf=pass (imf10.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 1A4CF600BA;
	Wed,  9 Dec 2026 01:43:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0ECBD1F0092B;
	Wed,  9 Dec 2026 01:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796780583;
	bh=aQKQfSsHlV90Z7WanqDHlPzqZfm5ZDyP2JrI8Lf6xcQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CgFRZ+TN3hDJC7tiuPPzD7lb3tym/DWgZpe8EKqN03S2eWblpcG+ujOVOD1IUSCgr
	 FYhWrU8lQOWJs7cbJ9ZA8eUNziC28QOxuf61tpnVDIQSvdDGv1hiTPxNb9FT7uukIX
	 /qdjUy8uPAviTai76vpNtPL4SmiOo+Rd/6KkKIzkutG5kaVwdFCFlQodxFVgoWQatJ
	 4TdC5wRdU/fpFQeKuFSs+1vUhUVtPhTMEXRBH57ALu8UrznGOYkorIsrvJcsYtU27F
	 D+mAEgbK7hx7TXpFuK+cd7mcbh0EK0DUVzZBrKAB3JuLKfqIMuEMSSxH0LC42JPMWW
	 94Hf7tTVkcz6A==
Date: Wed, 9 Dec 2026 03:43:00 +0200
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
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
Message-ID: <axiyJGxQSObSNuj7@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <axirN3FwHMSZ1AYN@kernel.org>
 <axit_jH7TaDSkzkE@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axit_jH7TaDSkzkE@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 98C7AC000D
X-Rspamd-Server: rspam03
X-Stat-Signature: pxz3hw31gjhpw69gffp5o9r17pacddyi
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796780584-929159
X-HE-Meta: U2FsdGVkX1+057hd6BoKkMaQ7s8HGjyqk1BgqUOKQWkW5JuZUNFhubKbjRviuJsJ+12yR9PYgVDQ9v19cDP9Dpl487i6xdB9caKJHf6LafoTuoJAdnvxsektphPkC6LNWyjbov3Xux/Z7fK7ZIoRNLytWnugBQxdsBVHoPCbp4O/xKp6kuy+KIvhNAVT04HbgG49F0llw1ageZBkcdxgwoTVD6F0/vqHm/BLNgt71fjehGBtrfb4JHN9MYWuW6Ia+dJW+vGEVShCPEpwtONNRnMu1zDwRk/PyqJ8ia/Z7Xqof8dL1BnkJn8zANPFvqPVccRrA1PjiAjC8EDrvK+0yYt2A/gtrPlowcbYoLTzX043+XCFx70vfgcvUs54JxA8B1lZBa0nGU005T3aeSPScM/0CFZL1pfQhVWocdmznW0oPBD5w7UoWabtfHsYq80gljKtRTzZh9Te3sMcTWILri5AZpP35hq++1seUOCxV8hJHMreQhnbn4v5ewQocNpfuu/ryR1e8ElxTLLTy9q5R6Ii/h7atvgM2Nda4EJ9MEA7PCySWSAsBSek0NIMZsjqw82HpsSv2teFCZeqKlbWSOQG8fl3F7r4p4CIzZPjwulRTuFXdTpXzI3lvoChloO40HvNoabYZAXP4jG90KFy1ryQwYXQw3hxq/5K5oEpoVHMO8lBZtS7yUln+j2uOmGoc8gWapM+pQJiYGg4dcjNJPakiWKxkYir0CbzQXvhZtl0kXvfpQ4t8vxw69mGN9FPU7Nd6G3xBX/hs1OJWFCNbmfQgvlgboIG+uWkR8on+eu5sYhUai7dNdBfp9LbqRTWkI8NF5ZsWmtpzJIynp5EHCs82ULQ/mHRdgzFia8mUmsINU/L4ZtueaBvouxiVqXLeHrQgNJXP3WVbxJlxU2unBlVyF6tOZ+7ewdNVMDPWMi5swlUtXQCqpWRqie28M0+ROnumLljnfzcW3jSQtN
 OkJIHJiT
 XJdrSr7Kn4+c/DFxr2DL9kLRSl0ifLp6Ca40PpTe2iZmMdddtQtmrAGjY0RZ9B4It1X/lhJU865uirt31LwWdjvfrP1T1rbw1qwjJqKKUhcA1avnXCuoM/XxNYnjDzu1TLBLoXmc1fLTDSrrN7bc23B2EDB/8c+EzYomyWJCVr8kuHQxnfHgEcC3S0u+NSCZ76afZ43jnOOWRZUGADK+Ho8oX2g5l52cxMvYQiSZ57JYxEvjaDjvfXlK3IeP6OA/QMFwBL6aevC3Tne1YnHLV00pgza0QZsJKsfZcAXMOjaj/0ytsjqh1qeG4G63X50RsIZUehWCzY2fqaBFZs7owT2vH7M4p4t4EFgCCJpnZ6mLqrpcrpsrwVSqJw0jI3/Lpznje9qqVP8X9FifJQ6JWOLZx88MTTxfOLQme2iUGVlI3WL081vxd315s8haJKT1G/924nMvgFZMjv1Qzqkp1joy5T47oa3mshsaXxUeZFbByGwCiSl6Z6vTvPnPtwk14uytZyNoa8rCh1O8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:25:22AM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 09, 2026 at 03:13:31AM +0200, Jarkko Sakkinen wrote:
> > On Tue, Dec 08, 2026 at 04:44:30PM +0200, Jarkko Sakkinen wrote:
> > > This is an outcome of my own analysis, which I'm quite happy about after
> > > all this, as I could understand the role of Cells finaly, and harmonize
> > > the architecture accordingly. My personal take is that the sum is better
> > > than its parts.
> > > 
> > > This is a pretty good ending for this season. I think, despite the mayhem,
> > > it was good that I took this to the end up to this point. I would never
> > > have been able to understand Cells as well as I do now, and get is
> > > value, if I had not gone through the rabbit hole. I'll just leave it
> > > there.
> > > 
> > > Hope this provides some insight, regardless of standing point on this
> > > matter. The definition of Cells can be freely corrected as I just wrote
> > > down my informal understanding of it.
> > > 
> > > Thank you.
> > 
> > I can promise to provide 8 month window for as critical issues as this.
> > This was the max wait-window.
> > 
> > To have longer windows I would have to stop thinking or reading about
> > anything. For me this was more like a frustrating itch than anything
> > else.
> > 
> > I would assume that it is very common sense to think kernel having two
> > tracks for process containment:
> > 
> > 1. A faster track to provide tools that are considered but do not
> >    require anything massive for kernel that it already dos not have.
> > 2. A slower track focused on making the management of containers better
> >    and more secure. The faster track should aim not to cause any
> >    bottelenecks over here.
> > 
> > Just with vim, patching Chromium sandbox took me 15 minutes, and last
> > time I've looked Chromium's source code was 2011. Trace derived
> > sequence diagrams for anything I put this on hard to not get in
> > balance. They look boringly same.
> > 
> > This tells me that give it to bot and they can mass patch like hell.
> 
> Try it with an agent harness. If you do use my tree over patch set for
> up to date version, which is just bug fixes because uAPI is good.

Cells is neither enforced to use this. My Cells example was to
only so what is imaginable rather than what I think it should
be.

There are two possible futures here:

A. Cells would use runs.
B. Calls would not use runs.

In the future B, it would be quite likely that Cells ought to be
for more data center centric use cases and fbrun() at the other
end. Nothing wrong in that.

Cells is not designed for what fbrun() is good at, and that goes
in the both ways.

Br, Jarkko

