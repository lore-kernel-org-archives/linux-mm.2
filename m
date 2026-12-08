Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A25C606A338
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOejBpq3
Received: by kanga.kvack.org (Postfix)
	id F20616B05B8; Tue,  8 Dec 2026 17:30:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED0116B05B9; Tue,  8 Dec 2026 17:30:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D972E6B05BA; Tue,  8 Dec 2026 17:30:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AC0D46B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:30:38 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2D892140265
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:30:36 +0000 (UTC)
X-FDA: 85522261272.11.BCAE765
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 6CB51120018
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:30:34 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oOejBpq3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796769034;
	b=X62zegl7cGRvyG9DkkihuJyw5kduDHF4+XuLDx5aCPXlYBIaU6mmM6Xb0e2mzm2AVRwok0
	uOlg/xW/xiwCjs2j4J4mOfGDPLid8XHffhGlulk2k4of79rngFFZFTSNfOSeYYYsiF4QH3
	thahohHbQxVROHvjt4HNqLuMkiOO93c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796769034;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ho2vO5BCd7zNGQnrcROdNVSY3XcoYcRiHoVSd+vBMxY=;
	b=zLMlpwTpXEtoWO7J5vwDij/BHqjxzxHKnr0/9MwZ88R9jVxguCbT/8r1WTs/orNoP2ATWz
	P+UWuh5TAExxluugjF6qlQYcuFycvgc6qlrbQzwBbNZf4rNQMyd7TeRylsoTi8fmxOuKyy
	eam+cwgZHYy91/HT7iY/dElsP+dWRFY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oOejBpq3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 8A34544704;
	Tue,  8 Dec 2026 22:30:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AB9BE1F0092B;
	Tue,  8 Dec 2026 22:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796769033;
	bh=Ho2vO5BCd7zNGQnrcROdNVSY3XcoYcRiHoVSd+vBMxY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oOejBpq3REsSx8Xv8aTSHq1Xv8m528K71vLZSTH3/aVeAvSphntnMsuiy2DNJsNIh
	 RVMHy8ltn3Y405hCDOrtXmVM1c9lcm/dCqZSm67ADL+G0rWGFKzIIMmtToLo+qAvNc
	 kw0tvo4YQOA4aPdO/AQ7/XjXnzH+JkbKm2li1ZCAexaNUUyHIKynhXvd5zlHRRkMMw
	 lUqptvClx32qES4yMJZ+K26del1QMrFD5fl/AiB+MhORCDJ6OLa4m/FzFmF0TKqZRe
	 nteJlL9DiCodHGo5/fOYPs2ozcKgHTEqgMPfnCmbFiWkyXONgpuGcqsboINPSbMbPJ
	 LXO61Si9Lw2QA==
Date: Wed, 9 Dec 2026 00:30:29 +0200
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
Message-ID: <axiFBSrKLr-Waw6X@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 6pz8twfhmh7zumb7jrbxyram4yfxt63i
X-Rspamd-Queue-Id: 6CB51120018
X-HE-Tag: 1796769034-770783
X-HE-Meta: U2FsdGVkX1+GKFx48G+5xLL4OS+/e50XVPRSii6RHdGvroot1F7DD30Xb6JZUemmO4u/rxN7NnEi4FVk6qXoHiJpHnUWcwB2XtSG9Wp9NK2RUZ1++3IBNHRBaNDoK8O/aEFGTH0MOBFxnARH/24rqeIcA4XFAmaNlSHTQdW5IGE98vGmLTrHvbGc6w0A8ChH/7q/vQ7sa8p/zXuNyJ9riM8YN2V0ODMbxY4ObOOoTXhrUw6iCd98jo1J8PXKemL1gQYNM6tk4ypXx43wkuuNzhAOXiK1VRPgnBkOZooGZ6sAPfVTTsIRGEYrfAivBTewEyEwjCVrBMhgdr4kHd2DSA2CKjkUp2wymBf8yP6EfTjYho9jFaI0PpnTpgKAESN/cJzsCm+Us0wMvVoJVeLAjkSFaCWBIkiPXfV6Cz134gkiNNeGieUd6xKcfFTcAi/OnkoyRCEsy/f5gcJkuzdaVBkinf28Qz4/Gms5/XQn/aFD2S83Y9STV29QBL1Tvby6VB/HyHLBDLllh8K3ncOD9sRr3MoetDCj+WEItnyFBEdTsHSzLEfuGgNcthTLeTlo28a7U/81NUMVu1G5HpjrlTTu+xa7mXsZiMoe1uU0DAkD/zpAJMKV07nNA9bVPYDDigsrUwyLRoVdtzeL6Rgp7NWkmlHOR6K+xcO8+cnFKGsWcUdSjgVf2f64rXVfSLJ2dqSRW57lfUNQ1DlQc1SZBGdtgQDoge1kGG4xf1L2JGkb9XDHNZ4ZpcoqkAblx/uOkMtLHcO4LTgmy4gPQpnjxsoy4JEwSeop4fYmeAYmU3RZTRvTB/IrLxqzgfe5sE1y5PHXC/EQLrEfd5kzci6AlS8TAtXpTFRDnx7zADgGTu/w5drJaukTpZlYvboacuG5JAEcxGYjrsGrKZIVxv49N3Me5gQjM3zeK3orw8hIJWbqc+KGaB9Jev8LBzMkOhEUBCiR6QQB4gJhfcoAYSj
 F2+Zfaql
 giCYb5dFnv4l1h/NgrZ8ZM5hL4DQNE47oI70dyT5bauY/iUWpCLLjfuCO/vBvfVFMsJUZFVWgwi1WLjFt2EaaNB7PETDHbTyTqNBdaJ3V/aVJi6F28Fm57vfJzbcAl3doBjQhbsCkbQN7Gf5Efz2vjO3N0hRcXSIZc/4ksPRfkc54d1hivn4oeEuYoabPBOsM2SleIoM8BvTp8T2MIwOUInWkjxDGkWC793mgXCbqXnxjPMlVbUzsY78tx4UOP9kWN4Is4ezwADylAmHvwA6HWLIYKo3TlIiTT7kx7qqmssa8FvtVtSOItrnKlb6y/GXJpys1M/vPD7zYJrQmvGpoL0L2yxtSASgyCOy4/LynPfAHxeO9smfZSM6Cquk4mXbGAGi6dI1E0sxXzJlPiHhNu5tNxVDAl6JdCvdtQK0kwH1yHgVb+NjPJVWrTw08LKGibelTlKYvsC7K3tjmaf2Pfw4etN6GtH2ZUKeJsER6hixkouhpmmMMCT0Hy5oMdfyi3gSax9J+5sn4AcM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:57:13PM +0100, David Hildenbrand (Arm) wrote:
> On 12/8/26 15:44, Jarkko Sakkinen wrote:
> > This is an outcome of my own analysis, which I'm quite happy about after
> > all this, as I could understand the role of Cells finaly, and harmonize
> > the architecture accordingly. My personal take is that the sum is better
> > than its parts.
> > 
> > This is a pretty good ending for this season. I think, despite the mayhem,
> > it was good that I took this to the end up to this point. I would never
> > have been able to understand Cells as well as I do now, and get is
> > value, if I had not gone through the rabbit hole. I'll just leave it
> > there.
> > 
> > Hope this provides some insight, regardless of standing point on this
> > matter. The definition of Cells can be freely corrected as I just wrote
> > down my informal understanding of it.
> > 
> > Thank you.
> 
> I think you now sent 5 revisions since a human last replied.
> 
> Please stop sending new revisions until you received some proper feedback on the
> approach from relevant maintainers.

This is something I conceptualized already early this year, time has
gone, and there's still no suitable tool to patch these issues. When I
saw Cells LWN article I realized that container management comes first,
and let's see a few years more... I got fed up to the situation, and
thought that if no one bothers to fix the toilet, then I'll have to fix
it

I think with the current AI madness giving 8 moths of window to have
others their own solutions is a lot in such an urgent issue.

What we absolutely cannot do is to handcuff the management goal and
security goals. We need a faster path for legacy patching.

The code surface of runfd() has no formally any obvious top subsystem
maintainer. And since I based this a lot on SGX experiences and this
was never taken this far in 2019, I have very few others than David
than myself from who to ask. I think it was better that I did this
semi-offensive mode just to spark some fresh thinking.

For the independent NS features e.g., NS_SET_IDMAP they are of course
have a maintainer but they I still decoupled from runns().  It moves
the arrows in the sequence diagram fully to the left lane in every
IRL softwware package I tried to patch so a practical LLM sec
problem provably attenuated.

Br, Jarkko

