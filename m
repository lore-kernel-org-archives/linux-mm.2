Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01144606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 12:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGwY1yRy
Received: by kanga.kvack.org (Postfix)
	id E8BC56B05E7; Fri, 11 Dec 2026 07:30:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E3CDE6B06F8; Fri, 11 Dec 2026 07:30:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2CA66B06F9; Fri, 11 Dec 2026 07:30:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AD1476B05E7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:30:04 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4E5B31A09B3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:30:04 +0000 (UTC)
X-FDA: 85531634328.26.35B4EDD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 9A61610000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:30:02 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YGwY1yRy;
	spf=pass (imf05.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796992202;
	b=XMlQPOxMbMfTOA3f0YLL8ZxnZSUq/p4Fn8K9n314k126A4GlVacNbjhqYRt+/bN+LPrtJb
	chkDo0KdvN20rD6hz6IiQ/anwC2tVtLG5cwfWESfZ0Lo9oRIaxIKJRVg/zNX7d7m7esvtP
	fR/9Fv7iFaNVaBPk9xxgFcbt0jbQWN0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796992202;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9TQrhWwXaP3b6BbWjaYbDe8ylV/fJqg8XgZYW8VS874=;
	b=tTrInmayHiT1yfAXwaCguOKkDrR7tmYpvf9k6wKHwDJfaz8+cTs3Cx1Q30MoMMemKyQL2D
	ErmEp1QyKTIVFDPCDrh8IW7GaRpHy2EA7HYfiPqBn5WosdAL4B3oVPBObF9K4DBC8u+0CI
	sWjtq8X8baC7gpayGwb2uiLuLnmvd3U=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YGwY1yRy;
	spf=pass (imf05.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id C0960622F6;
	Fri, 11 Dec 2026 12:30:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B96EC1F0093B;
	Fri, 11 Dec 2026 12:30:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992201;
	bh=9TQrhWwXaP3b6BbWjaYbDe8ylV/fJqg8XgZYW8VS874=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YGwY1yRyq3k2+5vcgmfODNQ7SY/Ubl/wKgdVGWeuN0vTe4afDShmPHPRwFQ2zgwSB
	 r+jhhmmv2/PTazqDcd82ZyGmbsIJYJ8vB5G06H3G0HRFR/mmPcNiiWVc2mjtkNVM8c
	 L0OUfjE/fEa1n8FEJn7kpU48nBKIH5trSFtRGpFKjpqD8ZPiPs/Kh8J3yGJHAptMBP
	 SzCwM5zzi8sWLeam+amJKbyTL7uRiwcTSruLETQcrTbrvguAr8Yd9nnuL7jb9CXazX
	 9OAt5hAPb+XN/haWXValbNyCvGDZ3tMX13w8VVZTLKdg5J2jfxBnkQlhxZoKuCpy6/
	 v1qmtYR5K0isA==
Date: Fri, 11 Dec 2026 14:29:57 +0200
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
Message-ID: <axvsxUYFC5hmWSwa@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261210-navigieren-gondel-sitzgelegenheit-0c14e6f83929@brauner>
 <axr0NyxXtY4UpjH1@kernel.org>
 <axr1IIQ1PW3blocC@kernel.org>
 <axr7BcCcQtp38e02@kernel.org>
 <axvoeawj1Ct2MGaF@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axvoeawj1Ct2MGaF@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9A61610000A
X-Rspam-User:
X-Stat-Signature: qcknfkhki13y4nj4o7x6q7fw177z7n1i
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796992202-251373
X-HE-Meta: U2FsdGVkX1/odwIiOBUQx+vZS2ClzfQEQgWu9AEowO3zTDkVn00arWH4lqiVwoxuavhZNRkVMkyPxACkSpnnlQVHt+TmSxdSCHxEaRb5fu0kjI9xn2j9h0kSWW9oQgqla6DzmJmtqCAeRNxj5RG0CwtqAS0YA6Or7JIncc1BTVjqdW6S3idmEWAHqrWnHftia8TgcjJJAY7uHcGPKS04dhH/zkAcgFsOGBBiJeD9NR+x1yl6miSO8u2HO/4zFkxcJ+59paTNzxznF6jlq2Wbgsvw4GlTXHW7g/8VJmejM4cDtiQZeDH3KQtViukRccIUpLWtv+TLwAOMtQq2PUNI/QjJF+lWtLguOQbEy7w01rmcqBpc1pGP/CAfql9twKbFwlyu+MglYAzmcwHE4rngXNJrWFwjVIBpX495QoWQEXraWI5g/O7sKnhdPMERWP9wVACVJ0GIHdw7UbrSc6eLUuqOHnZOyU1xsM6JdKrDidvrwW+dI/DmPkDEGhb/w+Ub+SBzJ0mB+aKfcrCNjzIWskd4wXsM3gjvv2OSQ7Vy2fc4pEMnjiJ+YAhf88aiX8tePxZon1ZOptNDwcb2oaXuC00aAtlNvxh8tg2JpzEu/8KUF9cIZz5GcYHhJdZ70e5ZePjcyjxHO+DSzveE91bBJQzfgJJN8aN6nQCR9J8Jc0M/zxahWVpUZtmjrLs9ini2hUsX8eGgSrLubibVVhrdIPygiZgDU1mRtpsthJYur733am8/qsf2hJm0hgqI/2/Z7bxjpr9mwrUu179/GlyaxTjmNM2QcFc4BawlWuFmfhcm5ZIif7A02MzGNY0wi/pzAlGHRzBYgHAAo1fNDE0f9kivfW4N3UyaJBOS36wsKSL4UQ4ehRzAlM6eYiCOaOiYn0PvzRdCYz7o8wRsJ8KS3muk3b8Q1Gf1xBdV3i0SASB4VL41bqwrIc/LoVJl/Mc991ZAsDTE1HA7cvtWzqm
 /nUUBebr
 1VTyJsxQhalw2A7ZYFoDBuvqmrBZC/hvUrDmYM3O5OU2uc7Up083TCxSvNeSXh1mZ1SVRPbBwCLk2O4OvnWGCiKHcJ3PBTnGE7pui/Vj+LzXqyYlPqWHJ3qVO7v2/su8Xu/FSHS70cvxyBeGjwF8YOl3979AU2tLqb39IEInvZTb+VknNta6g7RQcBI/vlWY+yxL2hKkBcLWx6sSZNMW9Kx2MLg2e8X/pRXAsJcf53bB+jGGDq6B9N98AhBUEsP4GJL6OyZAb6qoBHL297y5qOwY+b+1NbcTxnuSY91OyT5I2hvIUNwWjaVchXVAlw0wGIiHRWiXOxIStDCircdvQUr7Susf3X21+vYdsPcxdWyUisUSkzefz79MnDUsxJV4QEkus6/2mVV5kd8HezZidGwDiqqDezjfM41Mlt2tcpkMUpBqfBEu0CJHLdaGAE5Zd4nWrEMAjBWFm7YWXXS0TomFzPXhacB+S1jSmOgKMWQ7d7XkJNXdD5AJxhto4Gl1XpPDs+rU41c8qqa0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 02:11:41PM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 10, 2026 at 09:18:29PM +0200, Jarkko Sakkinen wrote:
> > > Or browsing source code while going to through call graph of successful
> > > runs to be exact. Not a merit of the test since I just by chance found
> > > it but good reference point for improving the concurrent version, like
> > > are all the remarks you made.
> > 
> > It would require more time to fully agree or disagree on everything, and
> > when I do that I use testing route rather than this route. The only part
> > that I disagree without proper investigation at first is that no effort
> > was done but it is not relevant and I'm fine for you think to have an
> > opposite opinion on that. However, I don't think this is 100% true
> > fact, that's all.
> 
> I'll do something harmless to work as progress meter that can be checked
> or ignored that I'll retain in 'runfd' branch and update when there is
> need to add an entry, or fix an existing entry:
> 
> 1. validate.c: this will have deterministic tests for review comments
>    starting from 2017 up to your response. It exposes couple of aspects:
> 
>    1. If the test captures the review issue, then it is evidence
>       (note: not using the word 'proof') that review comment having
>       been addressed.
>    2. If the test does not capture the review issue, then it is
>       evidence that I've failed to capture the gist of an issue.
> 
>    This way the effort is exposed and open for critique. It can be
>    always checked from tools/testing/selftests/runfd/validate.c at
>    'runfd' branch.
> 2. stress.c: the stress test which I'll. I'm working on improving the
>    state graph model, and making it progressively more concurrent,
>    and doing more dynamic stuff like live mounts etc.
> 
>    The approach is to try to do recovery on expected failure like it
>    was real software instead of unit test alike assert style. This
>    provides more interesting data from expected failures.
> 
>    I'm right now uppgrading the test to have runfdless containers,
>    so that I can run it with a mainline or distribution kernel.
> 
> This way I can occasionally revisit this branch, and if someone wants
> re-use or upgrade  e.g., NS_SET_IDMAP, then validation.c can be
> referenced to check its status.
> 
> I'd believe these are for common good and fairplay goals that cannot
> cause any harm whatsoever. This is what I'll do and submit bug fixes
> if found during the process.

And it is even formally a good faith approach because if there is a
mainline race bug or anything, and I'm able to fix it, that formally
makes runfd *less useful*, and that is exactly my target here. I.e.,
in order to be critical, you have to find a way to be offensive
against your own feature.

Br, Jarkko

