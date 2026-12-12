Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ECE04606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHqrk78c
Received: by kanga.kvack.org (Postfix)
	id 954E96B05B8; Sat, 12 Dec 2026 06:14:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 904836B05B9; Sat, 12 Dec 2026 06:14:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A5036B05BA; Sat, 12 Dec 2026 06:14:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 11E216B05B8
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:14:11 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 81998160C28
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:14:10 +0000 (UTC)
X-FDA: 85535071860.20.A01341A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id E447820008
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:14:08 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PHqrk78c;
	spf=pass (imf13.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074049;
	b=etGYUH7rnyekwzIwzydV3JsKpUs3D9zVnBcB0qN0rSIdDOStnS2Gp78r1hOI1Sh1am4ybR
	nIa9WxDe25z6+hfN0MSfyEQRD+Fv4jLoOpLwfDFA/bxiv8JiY/cdSdqsOLGm8gZn+aWDxD
	vY3CQRqrO4g30L8HMLdJjIAkhkgEA/I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074049;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4jSGok2b99fg5nSMrs+f36lJycevT2zu+4uF1IX+Wy4=;
	b=Q9aWfjdi7FzE2ct0ooLpqxwpTBbeQATSeQrMzxwJGFtzhHtvMJHQDjzQjlVZtGx//hI9V0
	yfjBXGwPDL96Rl8puge6QDkbR8tmk8UK3GlDAaknTYqlbdmdMFzOJAyYf9enBxzWBGZpg1
	LagtTqFQW4UKYGshCALp4tAZLr/dmRI=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PHqrk78c;
	spf=pass (imf13.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 6C23C600B9;
	Sat, 12 Dec 2026 11:14:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 65D8F1F00936;
	Sat, 12 Dec 2026 11:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797074048;
	bh=4jSGok2b99fg5nSMrs+f36lJycevT2zu+4uF1IX+Wy4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PHqrk78cigOhyNcw5muqqQph3HxnST75FM82foQQxW18DfyypsXHhBirD4OB9vJp9
	 OcLxqvloHexuPMjg+nJjlsMOpr1ckgeEotRfnEuCtek4tXp8b9xMXsQgaz5Je/7vQg
	 R26XfuUJcw0vwh9jAhYLTR9iXSFFre7Xu5i9kkT82z1+fl45QlFtoDEtQlERjXzj91
	 TbK+3+T3T3tM4K4NBtwUZfLXv7f/kjZ7mWcGjS96Du6Is5+Izt6t91zk6XdqWx44ly
	 AAON6QmLCFSxhylcLAmepjRgqs24TVXwGyHtvyZRxJ4tZlk6XUiDCtTtozIYVIbsnw
	 R/Lr2EUU0zfAQ==
Date: Sat, 12 Dec 2026 13:11:02 +0200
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
Subject: Re: [RFC PATCH v12 28/30] selftests/runfd: A model-based kselftest
Message-ID: <ax0rxlSXK588fGt_@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-29-jarkko@kernel.org>
 <ax0lyGNDYdKzEm7R@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax0lyGNDYdKzEm7R@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E447820008
X-Stat-Signature: kqwcbmb7d3rbpgw1jnw7wx38rb4pmo37
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797074048-997281
X-HE-Meta: U2FsdGVkX192N6d1WAkssiJQBul+aRCyE0T+KPSPxDCvhap3VF0bc1UHs8qE5ohvRCH9paa9T5p3Olhv777X0o6xRocLCVvhHuI2o8+M5e7K668tdbNgHzLPBjCRxULzMzYibk96p7L6j6qRhTkGwS/7vKhcVLBsEoEWHZKWpUCXsjuPFJtk9NosMzDcT24VXOxLcWl4K22cnQraFLQgdU7x0xlzg4znw5gtLPuZjIa/pQlUxiINBmx24GApUe/y1i8YH7qvvTwKJIiJu5WsxWdu4pFI7t4SG7vREkIGOdFNOh/gwsra8NQJNAkubwqXEGYSHs+ttEMNjr9DWzdN2Z5oeFZwRdZUboE2k91L3X9HOmsOYCSwFUcv2UbMXScll5LDxyxDjmQbsj5IyMSvVexFVByBIDifd4ffTe35e93aEkwDRx0V8AxEHZdWzbJzyIuvHoJM8S3aU/KTXu82yh7EwcLUMV/oQwinJsNG63+Ap8AVvJ8rm/h/xiSwG+7PhXp6Z8/KAUkLyl39mFFdx528T9G663iQMXp7Asuzy8Yi9dSZJOvGwp1550+DAlKuRnP8QQJOZ4cabwLYP8mNlyDd0f7Dkpgx8w1nk+YLEIGu6HzotsKbvMNZ6QFElbNHLSYtTupRcRQf3La+vajXB056UQiEwpjygXhrvN2/Q2xiftA+y4vCL7KECrNpXfc6OA5IXde7ehq7cki/T50Qvh6QOLkNmNWKVwjd9r8ebpBJu2TCiS155cmQ0rMNhOfvsaw1x1I8SauiT9H3zIwr/Xzs3ZEL9l8yFrcdesZAUO5+BgQvr/GBuzRcz91C4PEay6/W7ZmqpOHZoHxmdLi3OCPbdOaJQybmJDD+X5Q//swXhCZj3ilKFzupYCcf76hA7ANf7hCI2+q+uWdbk/HU30TdGXWSuDgJbTHPw6PdrRLIoe1PW3ejyeBtGyLTqEGGKmbxwyANnhO+SbyhvXQ
 fsit5gCG
 5d+D9ddSh4lJT8Jl7ZLy+/QMolyjWSBOqOK03Sxh+pc7bZNWnL9EUykKlgClFJYZo8TOhymxKl5+FjO8OHfinLSvhCvISrrOtxpXS0lWeCUT/d7QEm9uVZvGjtaPaScNFkZOJQaKB4tjSnS827ODJtUPIzD+5UwxlH4Zz7UQjy7z8I8VGxwwextXhITW7Rm0tlXT0FJtzkSmsYMTUF15XBsGqlaFri/yfLK8H2U5yunhkiJ8gnENyehfPyBjTwzZE8C7tA5VJ/GPDPpAJ3FsN7pJf6w7ocVT5k6V2QUvZghJ8ebmHr0aINvNNgOUg3vaKAW5BepaGbMGjoZzxXcZO2etjv/KZmGqtByFcqYnLsZ0cnhvLRvVOQnzjcwJFr0//10l4tknJBKJ3XqO/30A5jm+XMzTjfjnNRYzNyaVd7hA303W2sF2kl7IRoo2IaKTXAq7OpT/xaH9GLAFhlzAN8fDO1twoV9aURQSSRw3NyKsysfZ4NWKydvFOpq/hl2XXQ9GYMVLD56TGGTm4AFvGTWyqZ3HcoeKoWyHg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 12:45:32PM +0200, Jarkko Sakkinen wrote:
> Progress is made when the last index in the errata increases.

Silently for the time being but it can be revisited at 

	https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/log/?h=runfd

I'll only make updates to this branch with a reasonable explanation to
add to the errata and validation test. Further, when I update the code
or errata, I'll likely sanity check and correct also runfd.rst, if
there is any need for this.

Rebasing the branch at least is definitely worth of the time investment.
And neither making errata-documented considered updates occasionally
sounds such a bad idea.

It's not perfect but at least it is small enough that the ways that
runfd is bad can be pointed out with a stick, and the implementation
can be radiated through.

Br, Jarkko

