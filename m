Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF4A9606A330
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 18:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IP6irW8W
Received: by kanga.kvack.org (Postfix)
	id 8AD2A6B00EF; Sat,  5 Dec 2026 13:53:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 85E0B6B05B1; Sat,  5 Dec 2026 13:53:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74BFC6B05B2; Sat,  5 Dec 2026 13:53:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4EC0C6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:53:29 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D32021C30A4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:53:28 +0000 (UTC)
X-FDA: 85510827696.23.362078A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 31FBC8000C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:53:27 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IP6irW8W;
	spf=pass (imf02.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796496807;
	b=cHERUozis7j511X612i+ZKHdEua382CWHwJihrh9TWTRoaWSYaCRZ2HJhh5RsyMnhl19+w
	Fcg626LukMvMvWO6B/pG1uKrsyAlvq3crIHWFJxUkeF74okHvT8GUT/Oue4z0aLaJHbjzT
	xWz2loFuLOrNMLNRIQupeMVG4ZWInGY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796496807;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=V75T2YvwPend3VFBLpgKHmF0yhx9Z0mD8l8hMVjNjdw=;
	b=sFpzf2hDDKqP3lf3ZzYs2DnkkAoh+xobdlCCgNhnvVi6ts96gW3RY0tz42CdtaP7znAHpV
	8ZWSDzHGzL+jAVOdMMs3PS7ORTRLDtglV0qM1JRs/nCa7fmjlzJAU4rNN3/igo8pEl3nqp
	wkPrSXdrpaxd13UmYlczoBO3CE5cplo=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IP6irW8W;
	spf=pass (imf02.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 1324040DB7;
	Sat,  5 Dec 2026 18:53:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 414A21F00936;
	Sat,  5 Dec 2026 18:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796496805;
	bh=V75T2YvwPend3VFBLpgKHmF0yhx9Z0mD8l8hMVjNjdw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IP6irW8Wbp233dgAiK1EYFxVo1OCCSYwBjmzzNjloO420ad7RwG4mgJXIkunFT7ly
	 FAdmgtJchm1Tt94NrO8KHLNPsOEF74jGeJg7E0gi7sHi7MfpjXM6pytGUYEvDb8TLM
	 pVZcW1P+aJtZHQTQgEWVz6XjdRq4AsuDff/CXVTR66yNAVAJXrJmSZbK1yNKczRmW4
	 gry8tDOhFI8X4LKMdBlvKe6yfYqKdYIZ86huLmrfWaJRSdmnktp1S/xVVYqMOJbvlu
	 mPBoCqJ9L2QVOvznHvjMJuxDcVJPZ7XEKN80X8NLkdt1wyjYYAgCQF7H12GHbV66db
	 VHZMj1b2UVm0A==
Date: Sat, 5 Dec 2026 20:53:22 +0200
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
Subject: Re: [RFC PATCH v10 00/28] runfd: Staged namespace execution
Message-ID: <axRdou_LGQ0L9RCA@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <axRCTbaneaPNOEBz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axRCTbaneaPNOEBz@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 31FBC8000C
X-Rspam-User:
X-Stat-Signature: phkihu4g7zfxboxm59b9fsptbi3koero
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796496807-318020
X-HE-Meta: U2FsdGVkX19XhejjqkpgJAttsVGspwSzsbJtgRyHg4kWF+BGz6t5P9d9uPeBP9XijGo5s3l/vDpXo/awyDsaQP/Jdk1LRZZVyJ4G7OpCH83ayAjOYgfPxCBgL0w1Pn2X/4qoP3Qt3JzQ1WAZDNsqPTv1ggeJGfPpCeSzGKRSATzhljLoMVar4as7h47ywncx1t79BJ5wTo8Hh1KDPLUfybzoNxou9aChRl1WxRNsHcLQBoy7lSZHCH5FIbPEVASZJw5TNcJycl+mLdCYxkVeF7YSVBGcQnYCkpx0BBUXy9lvvfNhxDqfmEwLLoKWWy9043TYkkDbU+37t4YN15p0aQEFnEiJ+p+Q0ohf4N5zyncF98VnKJwghnz1pVAYFIw7c1sCh3QCKN/Sr8SpU2Ol8F3tKbXlAyI9suiJMPOIu/WoyiO6VMZ8XOCP9hctSam8pUznbGj0j3taQeB7sbEfjwZm6qwzj2n0df/fcMSNGLrFWP4M37FL0bE/H+/WIOhbIYam1MxoV/ulClWMUSK+w+vETHQ0DOgPym9iqhqsLrXE33jyZXYodm0VVkMAPQE3e5zks0yu1vu2rJwFu8QtsAP9o7S8gR3B2dMf3HXu6mWE7Ja/HVCjSb8Pz2j6jVou+4qwHNJVdINSJwlkQMMQiiQ5KcXg7MwNIV6fHrXmtzGxVvcJxGl6yB/83iXDXmfnU/nb0Kcw4RGOi8qAOy3ENGWWlAYFIoE6tOEc5J15x9uooRlF0PH6pH9ED7SnPiY1Pz/69rr4ECS54EMQ1XLaf6hBxfxZjEl/cN6EbEfYXtkcutQlbliXmqZz/+SwAmqeeJWqqteHSl7n7+A4+bttqKXOpimLYC43nZeKIj3RqKroxigIdgT3LNBThIMa0bzJylRO53Zs6onWcgh4DKtWGikRMho3hAjxGoravJoS8HoGkLVHHEPOoj2sBbFMuo19FnHHqsZ4+2k9TjCKU+Y
 b6AdInic
 FkFCbwoIyJMGWxGugXcadvOrszNlm1/8Xk8ul8pGno4fbHoGhDkAQJDESjeFiy5+H4X5KXvM9TZc5FG1srrMCAsSO799KJVs6SLKZZVjX+T79b3A5fyzBkDRfPSA/p3ZzstGolcNU05E690bKZrmgf+0O6ewrblFXgzdO6gaykbjknAkGe2ZrHMppiZJ4zrCX4ZUQByL+NzB0asdej44CZ+56cJia7EvjGxniJ69IEPZFAleV7akf6fQJ2Yiv0HyQsvi/7+1vQzq4fuNewD5J5iga9TCZ/hd/tSHyDRf9oh0w3wT6HsCiXxDXh2sIcXJdu3MbXrfZwuFhhPXy0T6bqoIYooDa7ZPxd5lD+lydw44otjQwhdS8fGXm0ejUpxTNqqx80SK90r5EnfyqMhH3d4lvxCd4P8S6p6NsX3lYi/B4DWyvMZ9wY+7ptjaamvK7B95Diu/jPYEdKkduUQIRQdf5AAzY12geJsfOfg+VLVPz2QW3o9JRxDgb15cMgq+z1x+syq9iSm+s5BY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 06:56:49PM +0200, Jarkko Sakkinen wrote:
> On Sat, Dec 05, 2026 at 05:26:05AM +0200, Jarkko Sakkinen wrote:
>  > v10:
> > - Reduced to *SINGLE* new syscall.
> > - Rename nsexec_open() to runfd() and update the related interface names.
> > - Replace userns_set_idmap() with the NS_SET_IDMAP ioctl on the user
> >   namespace descriptor.
> > - Drop the in-tree nsexec selftests and package the standalone ucells
> >   runner in the Buildroot runfd image.
> > - Include the runfd kernel-doc in the userspace API manual and register
> >   the ioctl range in a separate patch.
> 
> LSM pollution is the next potential target of redundancy now that
> syscall pollution has been fully addressed.
> 
> At least these are low-hanging fruit:
> 
> 1. security_runfd_free() is redundant against namespace_free().
> 2. security_runfd_share() should be replaced a shared hook with
>    Landlock, which already contains an equal hook.
> 
> I'll address this and then I don't know i.e., need to see first 
> how LSM surface appears after these updates.
> 
> My goal is to squeeze this patch set around 2000 LOC but not
> sure if that is possible :-) A realistic bet would be something
> like 2300 LOC of added complexity but let's see how this goes.

After:

	85 files changed, 2446 insertions(+), 267 deletions(-)

That's ~100 insertions of complexity reduction.

I'll look the remaining LSM surface and try to see if they can be
tackled; or do they stick. Less is definitely more here.

Br, Jarkko

