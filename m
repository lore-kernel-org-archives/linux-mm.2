Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4FF9D606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 18:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTaG8Ijc
Received: by kanga.kvack.org (Postfix)
	id 349E86B00EF; Tue,  8 Dec 2026 13:51:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FAD66B05B0; Tue,  8 Dec 2026 13:51:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E8D86B05B2; Tue,  8 Dec 2026 13:51:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 008736B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:51:06 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2C6121C20AC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:51:06 +0000 (UTC)
X-FDA: 85521708132.20.293F8F5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 72A258000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:51:04 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VTaG8Ijc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796755864;
	b=8YMbbxhZrjb2iSXULdpty5jOVrlJwr8+h8oRfKxesD/uuHAJfR/EygMbMFtNWEnfAraBgh
	OjdPGkwM+I/cQfxJsPwmgVAuaQ39591reBd5V9dDzBTt7lCt7Gc5aLZqP1SSMnC+dj2m9C
	CvkhcYLuUtAKUh09TYL6MvV86oIOm7w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796755864;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PMnz+DndE9mDE0xdy6v7r3vGATegQLDkeyHTa3p8p6E=;
	b=CH61zAT4vRVQ1G7Tq4W4EJyMjVyVLoIEAPSv4NArYJhBBSk8kN0pIFJPPGfV1b65gpVJTz
	6Cu9INjiU5Ronf2qXIilmZeWEJ6XR9+PdU34ERPpoUsKOS8sKh5fTLBRiV8nRarpEq23X/
	mBnPD9n3FzNmx2vqEnOwCi1Z4ERddpU=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VTaG8Ijc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 36953401B6;
	Tue,  8 Dec 2026 18:51:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 509921F00936;
	Tue,  8 Dec 2026 18:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755863;
	bh=PMnz+DndE9mDE0xdy6v7r3vGATegQLDkeyHTa3p8p6E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VTaG8IjcOk/J12oeyOUebC23+oCMIcimF+wnaoyaX1IgJsIMesxJIIpr8WVyE61Mw
	 N2YeLFDylhHzhYfTs/xYKM2WlGbjEsDbiklWH+NVKvcYjljimAHkRWnLRlyRQL3irs
	 BwwjWedsANAK6VWcFGTU3hhkFEr+0f5KgsQgVDlolk6ZB+JqDC5280z/i7Hs1AIFcu
	 KctAv1xcQ7x5V81RyCBy54jLGXaoWfvyeuk0MSon2DOLDCUmjj5ga5ssy9i9AOm41Q
	 pPQeZZStZKHEgERabNMsFwIihjGspHb0PBvzKsaOUf/rvj/w+uQ3F/G/B7MAjr8xYE
	 ztZcBkHronltw==
Date: Tue, 8 Dec 2026 20:50:59 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, fsdevel@vger.kernel.org,
	bpf@vger.kernel.org, containers@lists.linux.dev,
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
Message-ID: <axhRk8G2xRhii-09@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
 <DNFHQMBR5QZY.SLQ8NNJ50PN5@gmail.com>
 <axhCfw9CV3ZP8ZKW@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axhCfw9CV3ZP8ZKW@kernel.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: h1sq6r6pni3wx1hpodymekbuk1epckgn
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 72A258000F
X-HE-Tag: 1796755864-69206
X-HE-Meta: U2FsdGVkX1+dbGYC+ZxGJ8uu8er1244zO+9QIFAMV+26RRWWxsfCLGmV7xmPpGtjg9eWHdyrdQd7rKY/WrYPkgQ3qesr/8gGNZ7w44uVphis4J5SJKErhWLk7udVBNB9xPEKIvxcFlAyQEAuBO/NA4RWpeEk4Tmhnwm3IF4rFC3c+5+0TxUG1iOJglE6m9J3aDz+D5KcAld/5MKeI5lSp9ncleCcIzBtSSh2aEAiIKFm7lKg3fgNkoKKUtDQvFbs/MG3CQYbMric5+iBYTJ+zaFR2RzuB5qefmbrCbsVtXEMQizOkrNgx+TgM77pPpyMj/0FIpT41UP4s0hnDoPyNpK1uvzHXcSa3RjvKXtm6wHFowwvINpulmw5MBHg0AoJvGTDraFNRPLoqdOJ0URrQE/fQ5t79QPr2PPkQu3+37ChZrtWlSSCT/t+lo2mkbybZ6UrptsAVNEyuC4Za0d669WmiQ55/vTm5XdlV+NNeygIIKaaT20u3UsNm0UVWrUIILb2DLHj5lOGVcfxlIVMv563nn1/qm4kalDjoaHq2e6x+RUI/9jGr1uPz5rUeGCYKe/FY8ZyDfJ9ZA9s/YetmS4CHnY6TPIHS+jyl/+RA7SrFAqErDq87803/N41Pf7mYoUZQqs9PUwvzvz81htRroD2Sy172bg+M1f79BTMwXVga741wpXlcBeDHooSZEqixplzNoF6WmATLZ2W91TXSE9wviBh7/5nZwoaQ5VKgNNgqB9QDr+ci78w5r66gZ//JFe9YV3mXnlyn86SefXyg3Hu+hlaQBjXa9QwdI9hSK9Hk1KmPDrJzywAr8DMy6B5yBsNuifR2ngsYEUdTc2fL5jhllaNNl1R64cvfteSV4RhzicezWAbQPrkhzR/16ctnkUZ3cqXKHiTdmw7LMneC21A0kT06e7147pp2u+wMFRkmrSgRMA+nbp800SRrTHSWyhjuZwOwTbSH7YafnO
 GhscGg2M
 s4k82PCvylGt1q2FEKqhU2nl5VQnU/bmVT3oQeBWBsyKmpK+BtjuxmLTMfSkDKJ5L3x7N6Gsm3kLH102phGiP/ErMOBksiybaEkh7w/cEsMz4/DSvaKyRefHjNNUYF48m53lMA01OxvbhhtWbkvqs8j46PI13SQ7057uiJRN1Vt6iy4eH+3SGvrzUJD3QYOwyWrlOh+SjAGM/BNWFgPGUeurO0FmqM3vvWZV6/njy4n6c7bS4B2SBGadxX4NRx4aWUGhXG1dtBext/3oHtglxVVx6kPpNnkmR39jFZakPDujG5XxbRfb6T7XebU5UHuM/S4EjjwhLYqi01VV8ejE1ZjLpGepZXeRkSRk5zYrKVPkoLtmoM7ZxYXNNjBfr5qyQmFLa+QSHX/T1ClmoBl0s2JkRymt0a3lkekYhzzqUxsd3JNekaTRpBi0GkWI8juhvFGd7CZZzMyTV9rGAiWq3t9cUun4cZfEmhwMXxhgugqS+X3NpxQTiiVNWBSDxCnIpPUgEg9gca6Xwmdg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 07:46:43PM +0200, Jarkko Sakkinen wrote:
> My patch set does not have a "relevant maintainer" or I was not able to
> define it formally at least as it is not e.g. under namespaces as the
> implementation is not coupled.

Formally there is no top subsystem. If agreed, that PID 1 trampoline for
tasks is a namespace specific feature, then it is. As of now, it is
unclear, as this dissection was only now just pointed out.

Br, Jarkko

