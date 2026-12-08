Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB6D8606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M09Vnh26
Received: by kanga.kvack.org (Postfix)
	id B93E06B05B1; Tue,  8 Dec 2026 17:43:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B6B946B05B5; Tue,  8 Dec 2026 17:43:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A806E6B05B7; Tue,  8 Dec 2026 17:43:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 800406B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:43:27 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 139E1140224
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:43:27 +0000 (UTC)
X-FDA: 85522293654.19.61C084E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 5093C40007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:43:25 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M09Vnh26;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796769805;
	b=ORu/8ltzdocK78+2BpoZtdLDg4HYqLPz4PXk2g+ocpCCIaseXIqv+5mvMXaZumfagLm69A
	+wkJRqgXUDf4VDE+WsKIyNo7R458qoNz20yW1cRf0oEyj+drglKRYd9AF1vfmcClKoZlyz
	QAfk9srIlw1VkrRzLzJAersQ/XZP580=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796769805;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2BICrgxWT08oeicLETBk12MOmpDNxmpShP2EJ5hDak8=;
	b=4zg13Jw3jeia3+dZFkKqe9hM2bmvTHv/HRLdldccFltEQ47PUlU2MyCMoqcaFLMa6eKGMf
	ZH+zI/1e9mDRiLo2GCuQkbXT+8f0EIhYZGWJcnAHhjggTbH3MVb+qL/TH5iVpcMv5et4Lt
	jb4KyndW8GMjVjmvvwA8MnOPYLdrxeQ=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M09Vnh26;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 68765415AB;
	Tue,  8 Dec 2026 22:43:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 97B421F0092B;
	Tue,  8 Dec 2026 22:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796769804;
	bh=2BICrgxWT08oeicLETBk12MOmpDNxmpShP2EJ5hDak8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M09Vnh26M/Q9ckrXCMic9giJ7TjWpQ2tPvH+FYOC+V7lPEL7amOhI1SACe/oOgjY/
	 VrLE9NU5Ekr0jcZKiITPn+FqtwWQJy5mtf5nbtJOdVFF5LsN+biwvq4Tu3ofGNFxfP
	 b0VBIkGyDTxWCZh3hbBqd3+01E75eW7xesSzV77YU+VWLlYscdd0EGm680tuDasb1E
	 +2/h5G7Fe1ZqXObOZNEz5366GRR0PUdH+KcJxdW90kDZ/SkuhYUUeN4T07nSax88Qf
	 x7aSXsVSa2/2ypn4Fo1XENw2UpdgCk75PSvQXBqq/P0ALIvv/kQMr50pLAwAlhV88Q
	 mKALSvA9uNPUw==
Date: Wed, 9 Dec 2026 00:43:20 +0200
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
Message-ID: <axiICL3p1qPeGI8r@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
 <axiFBSrKLr-Waw6X@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axiFBSrKLr-Waw6X@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5093C40007
X-Stat-Signature: b1kjr1nz96fie6xeukho4y1qp68mfi54
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796769805-938291
X-HE-Meta: U2FsdGVkX1/THs6IXuBNQYZA3PK9OsDz2cpkKRLQU9JqXRMc3tFL7BhommXptQWrg4WYiEtsE5YfFjw1aQbJj0bc9ACwYWbJ5h4DzZVXLpZd2AbYJu43LoVp+K/owMn8PA9CToXkLNciPVeSWHhwccPaqwWPAKt0ZXLOdO9CPgnc0lGwIN/ZgODnteQHH4IZbXeWvi/ToWusW/GFlJILQ5F622pTFKU5KBcAd65ELfHdYem1kdqSJn1uf7RFoDpSBbUkX+9WH+XM70Fz7niL/Oq3+e9BMw5LBPfYFJvg6jx0Mg9By+k7omUjPTIALbebqUYQPpMkxHBE46DcaB7US9f8IMTgSxHqAAopNuHXkOqr4i3OKkDpyGuNpUa8HLnroO18mXBm8PBKH5OtyKBsMh84tSUyp/286fMrypGaFCinKHT2UypEW/5s2XSpoXV1D5i45JFm8DrcjaUkyt8rPye8Yl01EfHxU4EkU7agecqWu4X2NU7Fou/AkbbBenBvNLxTBO7zlCoq3z1jPMiCNfzCCDhILS2AdFuge/x4j4sHj64m8QpCt9FDg+HrEhPVo33qChVdnz1RthaNmtNb12xy3eucH5tR8baRt4fRimTeGevbA9PZs7QRyFPwNjt0IDk5kn4HPH0pTuKUOz2kUtXT/nX7naArxUhnXz8YCPX6lKFxh8RYepaNEyY/ks3qOS9Xx+dyij2lHA+nURl88qdKPOG4tBR4qa5ee2ddAZuXNXrdFVNWHwBcGbmIdJY+lFKXoU7V0x0nREoef+LY/DxoZxVf/nA+NINZ7vGxBOTZh9dIyj+WaaIk52vERSkUvpPhrES6U4llDedf2w4PWZZ7OPVwCwcWwhvQvDDd+wFkj9ksFPcBLFOuLoydquWC/nQ8/YZWUSRaK6/Ed9xOE6i+MySZFLVLyVwjLua4Wz8tLzGLmqLI3G/kdA9Odm9z4r8BBsV80S/KPTtNBlS
 TZosuoTg
 TDW/MKKpA0JVaHgEy0fdXpH88WBB8Jwu18hMFB9OQsb7V/L/UAZQssviWZfbQq11a2a+eiAAt9TwzyVKDtU2lt8WvjzDc3uVVHPv8114Y6Nt485AoBBQyaVr/wZbQHRbupkmH9Ib7Kq1eAFW5QFCcoETnLpLwgMNrzyzVlyZjBJQipfWI3OTDT04q73w9cMGVLAlKxQMzulm2Utsu6N9KdozdNLLPenEV3dPVSHF9jfvwaS4BfEfmT32A6ARiGXwMF450EtiPYD69DXflErV/xYCQAMSySHsEZ6uX1OcGWP8a/+MAEYTwwv7uUzNY83DUWKIl7S21WIvJjmqFu4sJhmvMRRBGcWM0sdA5u5zYJRh5MJ9YzppfK1hH9n9/dkz7jBNLVbzWgVumFj/IIfSqwZkSw6VDUcwGumdiDsc06otUkyWDKrHWKvb8Pi7rdhGU3Fy2TsX+gqIdX322/D9/tc4Miilf5H4mBY0t3Pin1Fzo/HjdFd6iZep3XuTrwc3pUeAF7DeWF3EgIq0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 12:30:33AM +0200, Jarkko Sakkinen wrote:
> On Tue, Dec 08, 2026 at 03:57:13PM +0100, David Hildenbrand (Arm) wrote:
> > On 12/8/26 15:44, Jarkko Sakkinen wrote:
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
> > I think you now sent 5 revisions since a human last replied.
> > 
> > Please stop sending new revisions until you received some proper feedback on the
> > approach from relevant maintainers.
> 
> This is something I conceptualized already early this year, time has
> gone, and there's still no suitable tool to patch these issues. When I
> saw Cells LWN article I realized that container management comes first,
> and let's see a few years more... I got fed up to the situation, and
> thought that if no one bothers to fix the toilet, then I'll have to fix
> it
> 
> I think with the current AI madness giving 8 moths of window to have
> others their own solutions is a lot in such an urgent issue.
> 
> What we absolutely cannot do is to handcuff the management goal and
> security goals. We need a faster path for legacy patching.
> 
> The code surface of runfd() has no formally any obvious top subsystem
> maintainer. And since I based this a lot on SGX experiences and this
> was never taken this far in 2019, I have very few others than David
> than myself from who to ask. I think it was better that I did this
> semi-offensive mode just to spark some fresh thinking.
> 
> For the independent NS features e.g., NS_SET_IDMAP they are of course
> have a maintainer but they I still decoupled from runns().  It moves
> the arrows in the sequence diagram fully to the left lane in every
> IRL softwware package I tried to patch so a practical LLM sec
> problem provably attenuated.

I mean as a security associated in Linux maintainer this is what I
*have* to do at extreme. It was a legit secop. If that looses my
professional brand, likability or whatever, it is a non-concern. I aim
to perform and address the threats when I have necessary knowledge to do
so.  And I give time, bunch of it (8 months this time). If I had known
earlier that nothing's gonna happen I would not have fast-forwarded
12 iterations in 2-3 weeks.

Further, to clear the air a bit I offer to help making Cells great as a
reviewer, as I've dissected it from reading the source, writing ucells
emulator etc. I learned that I was wrong that it is bad. I have clear
idea what I think is good in it and what I think where it surpasses
its boundaries. It is not getting whole a lot attention and as a
reviewer I think it is kind of cool topic.

This is also because it feels stupid to learn fully an implementation
and have no use for the information after.

Br, Jarkko

