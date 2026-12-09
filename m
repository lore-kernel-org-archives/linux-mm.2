Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DFED606A690
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0VpdZPP
Received: by kanga.kvack.org (Postfix)
	id 2A6D96B05B0; Tue,  8 Dec 2026 20:13:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 256BC6B05C5; Tue,  8 Dec 2026 20:13:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F7566B05C6; Tue,  8 Dec 2026 20:13:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9F4886B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:13:34 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9CE1840243
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:13:33 +0000 (UTC)
X-FDA: 85522671906.03.38CEDDB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id EA6B140009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:13:31 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h0VpdZPP;
	spf=pass (imf12.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796778812;
	b=LZUiCeTupO7OsPAJeDX/hy2vxlJ1Bn2vjLi3TtK9gEt1txEEW25WFiTaFBG33Bc3msk2Wb
	b+ndHV68Imp5g41mdCXBvQs9bEk1arYtOKOyI5dX/foXZb6P9AF1jQa6MUAg3s4a/cJYAv
	ZIhn2Fz6WYNU5hQJCAP4f1I+h6aH3+s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796778812;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0Oe0ywWt1GhcFiiqbYWWlMLHSTGGkjTJ8dRZn3FpmLs=;
	b=UQVQPQ1hBgL7zQjW2JDUtt0sZBjWLdt4mFcN92o0HB8rvsHRcNrrQ4MvKoDia0j6z4UO9h
	KspuJgvViEIC85WdI0ue5ZOq8BW7qROwOy6vrJX2SvQfYwB1jmOrfVbPX5FksITvOwTrWO
	4iPqGT4dO+vm67/Tc/u9Iy3rMDKLfGM=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h0VpdZPP;
	spf=pass (imf12.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 3C6A441885;
	Wed,  9 Dec 2026 01:13:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5DD3A1F00936;
	Wed,  9 Dec 2026 01:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778811;
	bh=0Oe0ywWt1GhcFiiqbYWWlMLHSTGGkjTJ8dRZn3FpmLs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h0VpdZPPS6IcDa8pHSoYgPOZogZV9d0dbIZsGD1esrRXuOCvTBmnEUT3gPHe37JBI
	 jG5MaLw1yxWk6sSf7n848Hei7ZCV5dQR7WYdTqbnGCmWQZT53BVbfrxG/yE6D2/8+u
	 XDbGEvMiqwM2p3OlYoEw8UAssf8G+iBZ58MfqE9ygbdZjrbj0SrsT8ZEFCx46754vG
	 vcY1ZPNC45cC/pZ0P9ZbEOwDd0Dj2EUp4oIGs9Byoj5PmVGjVDHoNzxHFfpeDaNAEE
	 1Bai7kljnQ4h3iy9VT5xRB3pcoXAflKulGBonmq13Tir7c/FY8Uo7zJlABoSjc0ay+
	 6aZ0cnETHdxbg==
Date: Wed, 9 Dec 2026 03:13:27 +0200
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
Message-ID: <axirN3FwHMSZ1AYN@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
X-Stat-Signature: ra14qfha3i45wck9incsspr5dgrkmdaa
X-Rspam-User:
X-Rspamd-Queue-Id: EA6B140009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796778811-396326
X-HE-Meta: U2FsdGVkX1818PKEGFK/L9P9NcbRIXAETFqAqGl2jj1byXMoC1excw7L66Y2V+MTTTo2MNIbF1CP5o89gXkFEyLeG+NoMVH3lOfdrAm9c4rxN6++1XUw/JtU/jxYTGGZDNlEitgDKjj0gh2qjaoUrpCG3FA0rNcz32oh3Ht71fzDg2M8ksttyP8GT8tfX/y/+IUwAEyYMcWnpZ9Jjtk0KuQNpaKJ9B9eIelnKa0S3fhFLPdvvA+1LF/UFnQHSCNU3punkLQrSjGkTV4JnZxtrdZYOmO+/baJSVAs8taE3939cwpjg31n2XMLCtQuOYIVahlBh40M4nLJYtV0uLY+O3uAnuFXonFu/UySf7EZm2jTlwPt0esaG/OG6/w72BS79wkdeYpoywJA+5hXU6HoLs+esqGcn6FE1ULFsJiL/4W7MrXOAHwsJE44s0Z4dtvSmcXBL7qpjDLWFNKE/xespYotmCjgHw7bsZojHlqO7txJZkABPEfG55otjQ1C+Bl8ZkBSGYjtKmXT0mBE1QJ6VvDvGOP70SvU3KVwN3o0hfmIn16EmSg6iqDMx1E6L4pjS1Qxz7zgBbYcwmh0hUT/Nkd3LLRzGwabNnhHJwg21gUvPZgb9zwgE3Nuec6/bNNlv0GcsQf68RcSTfP5YkLppLeXhsI+yB1ucTUWcxnKypt75qo1zvNqiuTWPMSpKDL5rF/3PnXne3VILWEwjD055wrRKhOCyas6GezIpplHdEdTzm7RbwsvMbOMgkzg18CcGmlhLPs5yVYmwvZbDR2iwZbBmADm5ZCZr4vGxMXwgVkHIXexUD333pn67YsfHvmBPaJGPD+uOr9qgLpGtPL/t9/Tr0mdHBxDKhXKPH1VduFl3hxzPeOLKVP5o0X/SH1cN3LbMYKxXj49rgTyGn2xVxUtgrQ2abXm5akTnORwpRqyg3sVjEB5H8w2uMeRXenoptpBeHRB8CgFc/iO4XU
 1eXUyd+f
 lJFRy5ARtU7VEqpfFYOnwXKSFYxvP0mgwXcYxP+ovRbyD5j/rWrqCUCRVHrkTHmDZ9tMt5Bd+PRr5Ua41RFHmUN8sEJpQbkjklatceXb3izxVsiuuAZUYMNnNTxVFHeP3ZX8GtPqWkkj8IoKM+BCVuS4XK2m0cNeAduBkY882txdMc3K5NoJzQHHPZFX/NyZ946yczTIpQ42CevCgJLUIlCAtzdsolrHy0ZbG6BEK7BoWIVos77nVyjytzWawKvj8Ie0DcioGL3PDc9+trpZoWbX8yKeuFU0R4aaLozwOlFVVzeVmYL7vawcJmQdw476z70UwEpczyKL0JdTu1p9N0bskCfljSk7JIUbI/G0oxSgvgVEY54DdadJShPzk84hfwYuknLnA+fZ1u/1BDAQ4WunykgCN5N0pJbDd2zBvKR5CHQbuMQxsxB1hOBsDGVfj/UqfjudcnTlwNdRR2BB6EvlmwB7mvm/4VKB07/UfJDaWDL9hwtUizkbtVz9aiBf/Htq8fokzWX1jR2Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 04:44:30PM +0200, Jarkko Sakkinen wrote:
> This is an outcome of my own analysis, which I'm quite happy about after
> all this, as I could understand the role of Cells finaly, and harmonize
> the architecture accordingly. My personal take is that the sum is better
> than its parts.
> 
> This is a pretty good ending for this season. I think, despite the mayhem,
> it was good that I took this to the end up to this point. I would never
> have been able to understand Cells as well as I do now, and get is
> value, if I had not gone through the rabbit hole. I'll just leave it
> there.
> 
> Hope this provides some insight, regardless of standing point on this
> matter. The definition of Cells can be freely corrected as I just wrote
> down my informal understanding of it.
> 
> Thank you.

I can promise to provide 8 month window for as critical issues as this.
This was the max wait-window.

To have longer windows I would have to stop thinking or reading about
anything. For me this was more like a frustrating itch than anything
else.

I would assume that it is very common sense to think kernel having two
tracks for process containment:

1. A faster track to provide tools that are considered but do not
   require anything massive for kernel that it already dos not have.
2. A slower track focused on making the management of containers better
   and more secure. The faster track should aim not to cause any
   bottelenecks over here.

Just with vim, patching Chromium sandbox took me 15 minutes, and last
time I've looked Chromium's source code was 2011. Trace derived
sequence diagrams for anything I put this on hard to not get in
balance. They look boringly same.

This tells me that give it to bot and they can mass patch like hell.

Br, Jarkko

