Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E6AC606A698
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 20:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL+n+zKi
Received: by kanga.kvack.org (Postfix)
	id 0FE956B095D; Thu, 10 Dec 2026 15:37:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0AF576B095F; Thu, 10 Dec 2026 15:37:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB84E6B0960; Thu, 10 Dec 2026 15:37:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B3EE76B095D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:37:12 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 30FE312083D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:37:12 +0000 (UTC)
X-FDA: 85529233104.29.11F1C9F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 89B09180005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:37:10 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AL+n+zKi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796935030;
	b=WKFBGlfzcE5TGRH7Ub31brccAjRvOTBDxx5mtPPTGqJCE8vOp94R45kK0sNV8hLd3a9P4b
	+Sh0I42VXTLGlwBcIK8yxv1DMiZ+TW8M9+IyMJerIReX/eaGD0ul/BIC95t6T7N112q23F
	fYu382dlYsgk3Z1cCdaS8/0Ql+I9vEo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796935030;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J9kBmYqLaNIIn0omuBhlvpvMwngkxn+ePmtB35K6FSo=;
	b=JVOZEMn0LAho2wqNJNhdR44lZ96dxuP0ZOmIGFrJ5W7sH4Aqtj9L0HLSJW56c/TCjdXqT+
	lO9FpyFlNAHNyuI7Vj64QLvWpSy7VN2/+ESKL83sWB4KJuBEu3bst4N16A396FF7J0zA0J
	TOCpngmfnmEW7al+OEmm8S2qqnN8ykA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AL+n+zKi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 1B66D60E49;
	Thu, 10 Dec 2026 20:37:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 087761F00936;
	Thu, 10 Dec 2026 20:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935029;
	bh=J9kBmYqLaNIIn0omuBhlvpvMwngkxn+ePmtB35K6FSo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AL+n+zKiiHOH2RDvhl4yHd1bl7lyqcbM/l2be7Pg2xSQyz2eC+DDp6PmlwTfOkQ3t
	 1rGeWP/v0VKJcgr2gCnTyeZPN50AJx+qg4CKFAw0uAzJ5E1q292RpvmKkF4gjuMkiE
	 ke3h9QqozLY1pCA3VpBHEhSD4PZ17UFFaMM0hk+z3vse8A9O0fhiw5w7LWGxfGzm2u
	 aJTSSnf59sXlj1PVASXd+nn49K239lngyjwAN90lS72xvMFP8W+9ZXq4AQ5eF6uZi4
	 Gqyh2vTQ+dEVlT12vFZrJJf4axfeW/XkTZKAjOvWeTSDdoNKD0ptiNjpUGcTM6wJkP
	 aFtI5HdwiZbVQ==
Date: Thu, 10 Dec 2026 22:37:05 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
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
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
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
Message-ID: <axsNca3_e5hoHtJq@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <axirN3FwHMSZ1AYN@kernel.org>
 <axit_jH7TaDSkzkE@kernel.org>
 <axiyJGxQSObSNuj7@kernel.org>
 <c37788b4-952b-4fef-a196-3ede47e4fb4c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c37788b4-952b-4fef-a196-3ede47e4fb4c@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 89B09180005
X-Stat-Signature: uu3tb6kob64jdygc79t37cdni68jyxiy
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796935030-376670
X-HE-Meta: U2FsdGVkX1+hq7azLCiyID6JAegf8tajzWDwKUa8TgEDfX3KJyB+HNNX+/ikTS36mQ9dfmHri+GtI7nnV/LJwZcHh4a6QbshrkcglyAMPSgZXxNwoAyfTrh2ugv0sEqSXWeRwfQBKoVuunKFpw+lr06UGLmp84biBB4UfoSZPM/OUy1p0i6VNVOMxc5AKrRStGQfbVhkzjqOLRjxRjvHXvfKM56kBjBPDsM1B+RjgxyHNRhX/ZftcxJTNAZnKiHox9Zwwttmvq1llUYgElzM7B/7lHg38HvALIYsGQe5jsk7/jvtBoUC51pfpQVCj4Kt/1jxlTDWr+eAFs8gYnScpHijcm/SVJVDSZwZT8D0d7CKvfnFZLQZQiTB/Mll2b+cJ0OddwXtnIVODDNoh3D68/6M+w6D716ETpdid3psX1zdSIxIQW1PRwFscWuGxL2Hkns5140NEhaUtapVeaBB6l6s4I6Io9n4WkTlCmbH4nt85Jd9Rcmq0WQxZAtbs8HCd6fSLm8OgexwpIzaFy+R+KrzKd9Erz0sCy5H1z5um4RntwwQqCUgnjg1p+81E4C6+oeilRUNV8HU11VVZGm9LPO1VU5fsZw+4tz3zfG47gZ4YSlvMoUU/6LI0FaPtECZXey52p+nIBFVfQk2uzeJ3veFJig4Vmy3G63wpiF0G62k028QPwFLGNne1lFu5WQwxEusCBgTu7Si2A/3kC2mDN1n+eZHr9y2r4LIe63dyJHAoFoeei1Ww8bm8mZlxBihglW/RbcJuUVtNFUMkiLYHQ7gt1mS4rj5D7H6vj43JBXm5mbY86zv5eFZxWRsEEDp8XioY3oX1W8qstwrEgHqJn4RVBOr5bjjlJho1t12G2g95JxVeH9D+ZfXtlIWBzJwIVPmS78+2EianSNVUmQlguK95NiEe6yPXlZL6t3BtiF/jLpxtma2xczENR9EUQ3yc7ubXmc73abPowYtmRk
 nGl5ETIf
 vlXkKmq1qaDwoYWXXO3jMH65NOCRODdKM3cTJCXEhMclAAiEEUXmd4/JyoAgxEXp5RSzTxmIFIdk0mavIJK74AUSJlCspDFhrQCA7JAoaEPEeMBScnWpzZ9O5kRP4Y/llvFT0jrKZpIxLDs1N5JWoO9c6/YrtIOUDbMMW+gplVlI+S8+J46loHSJMZHcQLsD1jFCOa5HeIRnTnf9hvqpeBrTpO3uC/bGxB+4KkZYHUCw7iSk6Pzo95zX4KarzwMBMnVlZJscEOmOxdqZES2juIeRUgME3nXWT3wqWKrZ858ex4SWAhk+HxTeAbmSP6WeBWVOtSLd/YcRsh/jo1/p9Zm1nNIdu50A2EsdODq7kUKIVxjuJ5Qsp5qfc9n4lXxu+vc3hlY6jEn5MsQpAPvFgyWgLFLBkWdm6ditxgTGsF2rNjsJy5Uaw/pZx/aMBWDy3eyzdamFjhagtZHNPFYPYXkJyv3EQLdjvRlkFH5RXTw2GKQCU/7yrAya8WoRcX5bf8AYnX4yBrxn6P2s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 01:08:59PM +0100, David Hildenbrand (Arm) wrote:
> On 12/9/26 02:43, Jarkko Sakkinen wrote:
> > On Wed, Dec 09, 2026 at 03:25:22AM +0200, Jarkko Sakkinen wrote:
> >> On Wed, Dec 09, 2026 at 03:13:31AM +0200, Jarkko Sakkinen wrote:
> >>>
> >>> I can promise to provide 8 month window for as critical issues as this.
> >>> This was the max wait-window.
> >>>
> >>> To have longer windows I would have to stop thinking or reading about
> >>> anything. For me this was more like a frustrating itch than anything
> >>> else.
> >>>
> >>> I would assume that it is very common sense to think kernel having two
> >>> tracks for process containment:
> >>>
> >>> 1. A faster track to provide tools that are considered but do not
> >>>    require anything massive for kernel that it already dos not have.
> >>> 2. A slower track focused on making the management of containers better
> >>>    and more secure. The faster track should aim not to cause any
> >>>    bottelenecks over here.
> >>>
> >>> Just with vim, patching Chromium sandbox took me 15 minutes, and last
> >>> time I've looked Chromium's source code was 2011. Trace derived
> >>> sequence diagrams for anything I put this on hard to not get in
> >>> balance. They look boringly same.
> >>>
> >>> This tells me that give it to bot and they can mass patch like hell.
> >>
> >> Try it with an agent harness. If you do use my tree over patch set for
> >> up to date version, which is just bug fixes because uAPI is good.
> > 
> > Cells is neither enforced to use this. My Cells example was to
> > only so what is imaginable rather than what I think it should
> > be.
> > 
> > There are two possible futures here:
> > 
> > A. Cells would use runs.
> > B. Calls would not use runs.
> > 
> > In the future B, it would be quite likely that Cells ought to be
> > for more data center centric use cases and fbrun() at the other
> > end. Nothing wrong in that.
> > 
> > Cells is not designed for what fbrun() is good at, and that goes
> > in the both ways.
> 
> I suggest to stop talking to yourself on the mailing list.
> 
> It annoys people.
> 
> To the point that I will put you on my spamlist if this continues.

I answered to Christian what I'll do with this but here's the
summary because I can give you heads up how this will continue:

1. Improve the test. I'm developing concurrent artificial runs,
   improving failing case recovery, as I want to simulate also
   that instead of collapse on assertion.
   
   I also want to add Cells into this over time.
2. I'll fix the bugs that come along. One fix was sent, due
   investigation of succesful run tho but it's a start.
3. That will as a side-effect likely mature this feature; or
   alternatively drive into conclusion that it's a no-go.
4. The main cornern is not good, enterprise use of namespaces.
   It's the large mass of myriadic, i.e. not high standards,
   use of namespaces, which is progressively cheaper to
   exploit.

This is "v13" of the patch set series. which leads to some mainline
bug fixes at worst at the other end of the spectrum, up to to subset of
characteristics making sense for the mainline.

It's good to maintain the branch, since feature is not huge, and do
generally useful QA work around the topic, and also as it is based on
non-conflicting choices with Cells, and can be compiled into same
kernel (by tweaking only syscall numbers and cosmetic stuff).
I.e., four test targets for edge cases.

Just heads up for the spamlist decision but this is how it will
go in the foreseeable future. In the process I learned a lot abot
Cell's implementation and I'd hope to see some integrations for
it but that's not my treat but I'm looking forward to try it
out.

Br, Jarkko

