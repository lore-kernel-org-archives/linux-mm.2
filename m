Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69DC4606A334
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ny/aCSof
Received: by kanga.kvack.org (Postfix)
	id 09CBC6B05B7; Tue,  8 Dec 2026 20:25:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 04DCA6B05B8; Tue,  8 Dec 2026 20:25:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E80B86B05BA; Tue,  8 Dec 2026 20:25:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B67AB6B05B7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:25:25 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 39669A785C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:25:25 +0000 (UTC)
X-FDA: 85522701810.08.1CAA086
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 9501616000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:25:23 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ny/aCSof";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796779523;
	b=mEJ/6DqxYyusSklygu0mKMi2aLQRN5Dgd2tZerUBLoY+lH7dhFclse3Um4NzVH2HlalLjd
	ccjgfbXz1f3JrKoygZTuRpyQICfc8JfyUq35a7739HaWF6EXV7Jg3bT3xZsZZYsWU9R/hv
	IilTFZ71MusyLlObSP5u4+8Jyf7LbjQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796779523;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hXmkLI0hdBU8J1XoWJP3WWxkoSI6YXNi+BhQ8tXxTPE=;
	b=sOlxL+Kj1nEudlHtSmw1yEBgozOfLJL867GUDV0iNudtl1mZxE5YkS+nwyE0VDa1248w+H
	2BoWxF1GlAt3U+2BHJl8MUw9nIoVixIRPzkRHiLsNJC+ep1GRF6pF5TtLqe7eo1gw6zMyy
	oSJ2kH13bp94dvr7F6NakHvf9kDJ1u0=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ny/aCSof";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id E0E8A6014C;
	Wed,  9 Dec 2026 01:25:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D65E51F00936;
	Wed,  9 Dec 2026 01:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779522;
	bh=hXmkLI0hdBU8J1XoWJP3WWxkoSI6YXNi+BhQ8tXxTPE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ny/aCSofOK+WIW4ccDpSh7DgAoU0J3g0Nj5s84QdofJuUmwJ3CHLU/pZ9ZwxS/C6h
	 EX3L95T6VLrSySEAm3XwBKZ2mEiHbr6g7mbzVRbLbwjGBivOc3Lbr39rU2Tw1sr5wV
	 6jSbRsIXb8+vukMH0W4CIw3icSZfCIM5Zy8KHdJEZnOwweO0B8nzmm7BgNnXTu+2rP
	 YeYaZRvbVuro6AjME4FvOzeJhKxTHcgSfz+ShT7CG2O99ONzkkHw5cwx9TqLdIozgD
	 20EIrHG4KoRklJD5PRVuY23RMQWu37HeYRWE7nhB1jCRcSKBqVeGVeAFlHjLNx9Ozp
	 RQCyT9Kf5ONsg==
Date: Wed, 9 Dec 2026 03:25:18 +0200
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
Message-ID: <axit_jH7TaDSkzkE@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <axirN3FwHMSZ1AYN@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axirN3FwHMSZ1AYN@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: zh1bukt56br85xgdzrwe3mrpfspmnsis
X-Rspamd-Queue-Id: 9501616000A
X-HE-Tag: 1796779523-627264
X-HE-Meta: U2FsdGVkX1+cY9oNyXn+FwkihgAB0U7/k6+nC76L25UvVq/z1CfreK0/mOPZ5rjDHG4L98qMYaSZEChoLEV1qNrLRRg6eSZ2DZlCDxluIvvlN6m5yr3gh5k2yOOtwvftN1qUygScqtQI4UuH887wquf1lThEETYAY1RF3gA//SISNoVUstFba3LFg+WPbSrW8XrYAwZbDXV+K+Bu8MIdw+n+GikLk1BJV5X/XZQTRXd/C8L9B+XpN+RicRsuIFfSF05a2wOy2/Lj8vScgjiZSMYF0ugUG8s5qRJ+mkL/t72+xhldc7hO8911/pg+yptafnG76djJtCFpJ2JBu9wbBXnDChAgQUEwX+r0MaiVAIbYCU0+Q99PCSloIzDB0lsrwmUgBlVJJZ3Q0vd6oPSi/oJRNlAzfHCXBepi7VDymCrv2PLZSwNmpGlKlTmg/bqmoF+0Gkul2Sy2xAkgYjbc2p3a68db/khDLYpPjQWr/vi+01DqUUkAl4r4gxIs4dDo4ysdshmdYI8JnLnZObHs3JAA9IZrm+5zUxDqgqy0fg9qpNW3WFcH0kc3FjyvNjjhoU3q+VT0bNDGcDA1ZHkB0OVf8TnWvpBtYjiRXt/zqb7BrN4n856V6nIVabK29+gs4rWql8TzEMWZ/UqDx0L9MAhAeX9sTCzhifP4xA2SLVxaDRF9i3hqENcn3flng+LZxIJwV9FDkS7fgkXEw9ESvWx4Y6VJ0nOqk3X5uzz9vc7lQwaATIaBDxWy7nDZb0m6NzQQZInqEZF12qVMgDbfYs5Rd5fbnMN/5InSFtO9gNJLRH55dWqpz2Qu430q/c6E8/sxchpy+qjYlqJnOEzEmHs3sWt4+DnJrJgl0OAORLiUd+g3KEOgFpBSKR0dednjhm1mjJyBKrEzol801I5QZnHAkxRe7IYIkjJEkPLfpRzrtiL85jBi9XmM0jXUeKfdTVv/hyu7WqptHAe3U1v
 TfqkF4xo
 BLDPvf83vCCTY5iTwqznlBYYJ9JG6l/bJWrF83o/TaDS6Wbom1FQdowNIJ/sQX4Vpccy18h8MXC1FDZFc1NL6kq4sh+fDLeODXBFDoUMGPzTuK5KShgnh2qo6iDAnmzD8gAJLFUGLG5FU2KkRIOclGso1eUx7lNH7HiMBOF7jNN1k3TLaJcoZW8cBiSZzaCObpVRWEenX2klTWsVePUl5zA4tC/ubEBw+mzNTn+s7cPvjOl5cD/LaEI3nq/kCte7qp9hOGQW/ZmFqyxUTKX8AJKdotGAjUbAAJdvvwAfRutJJmeCiEPFeVHYkx7tdV1GQU5Gh0SOqrqDiovlvFslNGUiQMr1wmyFIQ5YSaVuvfGdeHSV8tUjZ6DFWhj2CllU50jmJ6o6m0OGyyTdncY6WENjo4/BpDTZ55c1Gcr+6cpYG5h/aumcN5uUwS8pqzj3C22uw0K+D/v2UhB64LjarmOSuFQf26zfUvOu3FQclNBU6NzVepo2MfVmlXNExFy3Q82vGCmpuOtXY4so=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:13:31AM +0200, Jarkko Sakkinen wrote:
> On Tue, Dec 08, 2026 at 04:44:30PM +0200, Jarkko Sakkinen wrote:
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
> I can promise to provide 8 month window for as critical issues as this.
> This was the max wait-window.
> 
> To have longer windows I would have to stop thinking or reading about
> anything. For me this was more like a frustrating itch than anything
> else.
> 
> I would assume that it is very common sense to think kernel having two
> tracks for process containment:
> 
> 1. A faster track to provide tools that are considered but do not
>    require anything massive for kernel that it already dos not have.
> 2. A slower track focused on making the management of containers better
>    and more secure. The faster track should aim not to cause any
>    bottelenecks over here.
> 
> Just with vim, patching Chromium sandbox took me 15 minutes, and last
> time I've looked Chromium's source code was 2011. Trace derived
> sequence diagrams for anything I put this on hard to not get in
> balance. They look boringly same.
> 
> This tells me that give it to bot and they can mass patch like hell.

Try it with an agent harness. If you do use my tree over patch set for
up to date version, which is just bug fixes because uAPI is good.

Br, Jarkko

