Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 775EF606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 19:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSW4pitH
Received: by kanga.kvack.org (Postfix)
	id 5CB756B0934; Thu, 10 Dec 2026 14:18:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A2FB6B0935; Thu, 10 Dec 2026 14:18:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B9EF6B0936; Thu, 10 Dec 2026 14:18:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D3B7F6B0934
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:18:38 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 95C888082A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:18:36 +0000 (UTC)
X-FDA: 85529035032.18.274ABA3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id E1A2280012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:18:34 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FSW4pitH;
	spf=pass (imf02.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796930315;
	b=4iJdfSEHaDH9VzNW0x40mwCcGG6nrsXmXLAQsAeSkTpvQ6rCQeYWsIo6X2sxBveWANlvWn
	a+S1fjVyjm1OmLfaT0oaGCIJaPop4m1RjQhFxjxfJCDCAf5HfSg865lszbXr4sZtIUz4+d
	7e+VK/FfMmFg2iK5TAhzKdasF4aeF1Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796930315;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=buuupCnWnsLz6jja8alYws49hluiPuXbnktmI1DmyrI=;
	b=WR5lIy/EKJzvKsZWRH87eGJvplku5HfML8VRyfn0VouTsx3QSNwwHLkBBtO6RvDVaUUjpQ
	0FTggPVhqhNVsthnBncS8ak79rIjTI6Js/ZNpiDFAkXVMmlhbHRDIODMoV7k5hweYNLDox
	DakyqB+dsbEwjZnXYZvXmKKwsUl8M4U=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FSW4pitH;
	spf=pass (imf02.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 2560A454C1;
	Thu, 10 Dec 2026 19:18:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4BCC11F0092B;
	Thu, 10 Dec 2026 19:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930313;
	bh=buuupCnWnsLz6jja8alYws49hluiPuXbnktmI1DmyrI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FSW4pitHs3vMqdwhBW+BPUTtC/v+g1WQrrdiQ+uo71W9n2PqkSos5R0OdHCkpA9im
	 0lSDSS/xHzBN6fjBmMP0TQL63ZfrxMr6Yw7v9SiRef5u5c1C1ToH0FsQZvABb33Pbj
	 p1H6twlSJD+I9dakaLJuUyGIdgbQApVHytParAG2Y8LBae8/hAaOGMvn0WJ2Sih02J
	 tnhIuMMpxemkmT4lJb/RKq4Ek6qFn1M98MV6aQqyON7e/qffKbtGmGJRbATKcTJsx1
	 5z6czMjRaW5j53EPJO2TgzE2IdK9sW0OIH8u3dSv9e1mujtGfDJIkFz7JWsAEasYvH
	 zfeYnazdDgt5g==
Date: Thu, 10 Dec 2026 21:18:29 +0200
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
Message-ID: <axr7BcCcQtp38e02@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261210-navigieren-gondel-sitzgelegenheit-0c14e6f83929@brauner>
 <axr0NyxXtY4UpjH1@kernel.org>
 <axr1IIQ1PW3blocC@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axr1IIQ1PW3blocC@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E1A2280012
X-Rspam-User:
X-Stat-Signature: zc9y5417knqb7m8gaq8e9848bjhgp8gi
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796930314-208235
X-HE-Meta: U2FsdGVkX1+lZIeNvumQ2whE3nSbG5C7CJmSy4FxsL2bLv+4ypgyXJGUPc0bdVEMzt+8Wdi9HWRXa6y1h1RuBOE8PAZObxoDxMeaft0jyUYxRlc5QIVHpoTCVTFQHih60VsNRpyLw2b0XDg9IRjGyq2C4HKlqkoyRFXjQPj2bNfJBiCzWMbgafWVXrP4I/3ccH74yqRt3pZF9xDjzCfmXfhrrKhpTl8rYtOAKpCQjmv0F6mxYYUNetGUkrKVqaMYukLV053L9ihl078j5jp/2VCklq4QFaZApsrJ9KH8K2+S8u+8GaGVo3he/X8m9AhqdCWs27DWQYqCeh+O0PirISaYk7k7e6ptCAVl2T/hZrYr1OY26nSdarBFsW/vGJbz+DoYE+E2pBE5wxNV9zAFHfCBObpavKBj4gkIlzTVtGFejGrYkoIKPDKVWDo7qQvbAatHN3lHn1+6f8nYBhzo0+ydT01PAtfh30RFnbjJEePQzFw3HRhNQYSSii+hRpP7HIj9zKTDkO87sar5O9KBo68WATygKeQZRYok7lnfMqE7Djpj14aoaaA01zuEtTklJkNTSlj87MbOx9d5ZARCxB1LwVQG8KsAvCWUAL95Kxdrhwi8uvf/ELTN6e++ZQuNNsanKCqDUARoIZGE2efLR9lCNf91anXqstis9SYlN+5WOFoKyKzwulEROhMqVWTmaN8OwjNEURBkT/u9SluEqA3UpB2C3EflnbhB+2ejpJN4kDCx/dErK2heV4weL5PasNMydpBT/XoACPB9qeaZ9nvRWO37Gvs3JqsQja8Mk91P3vMCeJT4AFHG9bYYkWVgFbSKrXIlT1OcopoE+D5/hTonLqkynW6x2oEDBNTmUgal29A8M0d//Ryp/SJ1uF6yWFxfKSwESXKf/v7R0po21dHnZR1uOXjjWBLRMUJv+ylnrMWaTq5doBqeY6HlrwroXwESalAxpk3kzOV61FH
 fsQZ80eN
 YwLA5/Y0famFYLU0d8GfE3cDSdlojX1HgQDiLTtYiK3BISVf7NjVCPHv0Z+QtFhl9jSKSXi8H+lgZx6RKUCgfehZDllUM08akZDdd6E6edgZE75NSNFliOHQzWEStv82D2EXSf8sgDI56NQhb/XzX0NbcbWmTNx7G9C9n4UoIarPiknkHaF5RmCWsIO/TOJR7de0w/BQG7fwZHVotBdJFgQv/fhbD3sRhoTA/zk2Iu1xNfJyWyCfgy/LO485eiFWllGwhkwQm6jvG9N6abXCBHK4nOn+uq/Lg+LsW7q702P7gUe160Iv7zlPmbQhJlNDb9X676aW3bOveLAeZCUrH5OrnOGIpymXk1F9I1vSWZsGmZNfWm1bF8MfCCNERbElE/BBBJhGSgVqLQ7mazzZKaYNaFzISD8IpfFo5URQloF35zJpRpfL1Augc7AR23ghIbzokYhR0bT3RoFWpGmsNZKVu2vgkShA3b80N2N6CKjew3SzFpQ26KK1NwgoOeeLfh9N87iI3g7inKHQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 08:53:24PM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 10, 2026 at 08:49:32PM +0200, Jarkko Sakkinen wrote:
> > On Thu, Dec 10, 2026 at 01:50:55PM +0100, Christian Brauner wrote:
> > > And stop brain-storming solutions on-list.
> > 
> > Thanks for the response. I'll go this through and improve the test that
> > I've been developing for artificial concurrent runs so that the state
> > graph has chance to end up some of the conditions. By doing that the
> > feature will improve along the way, or shows that it is not feasible.
> > 
> > I'll make the test itself run with mainline, with runfd, and later on
> > with cells.  I can test runfd and cells even  with the same running
> > kernel, which gives fourth test target.
> > 
> > Some of the issues in this patch set that you mentioned have been fixed
> > but it is not the main focal point anymore. It can passively improve
> > in the process.
> > 
> > I have a few possible bugs written down that I need recheck outside of
> > this feature (or actually source is yet to be confirmed). One of more
> > obvious looking I posted already yesterday for vdso/timens, which popped
> > up by reading call traces of test, not through failing test. Sent it
> > just in case, not 100% sure but at least Sashiko confirmed it.
> 
> Or browsing source code while going to through call graph of successful
> runs to be exact. Not a merit of the test since I just by chance found
> it but good reference point for improving the concurrent version, like
> are all the remarks you made.

It would require more time to fully agree or disagree on everything, and
when I do that I use testing route rather than this route. The only part
that I disagree without proper investigation at first is that no effort
was done but it is not relevant and I'm fine for you think to have an
opposite opinion on that. However, I don't think this is 100% true
fact, that's all.

When trying out Chromium it was still nice to be able to easily reorder
the initialization path so that the the end point for namespace
configuration is clone3(). Something is definitely needed to make this
possible. And it does not have to be runfd().

Also the myriad ways people use namespaces improperly is a large mass as
a whole, which cannot be ignored given low cost of exploitation. I'm
more interested on this mass, not proper use of OCI runtimes, and
hopefully we'll get there. I'm not living inside data center, and
at home most "smart" gadgets is part of this myriad category.

Br, Jarkko

