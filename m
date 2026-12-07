Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29D05606A32D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MAjDzPPm
Received: by kanga.kvack.org (Postfix)
	id 365706B05B2; Mon,  7 Dec 2026 14:52:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33CD56B05B3; Mon,  7 Dec 2026 14:52:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 22C3D6B05B4; Mon,  7 Dec 2026 14:52:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EC52A6B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:52:18 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DFE50C0AB2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:52:17 +0000 (UTC)
X-FDA: 85518233514.29.BC7482B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 4BE6980010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:52:16 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MAjDzPPm;
	spf=pass (imf30.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796673136;
	b=7v5GBCjWa3/KscGW8gVPMbED7r3xMxmdMw570w+zstgXerjQJVqYznAadiJ7RVC5CNYsdt
	NLuVT4RibjCmbEY6Aza9PDIO1G2qCAn6z4HJFMmeS6ML6puv/8CfZRvbkm4od54UNu/QdX
	U8X595vksp2aHasK8lvxL5NVcrcnMtk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796673136;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SVOagT9TGplfRsc55hiIH3mGlsNJNM+9Y5ScFvkgQ7g=;
	b=eyQJotxiZ7VaKQWmlY6UjXinkoLuYQSIinpcquFwTISZTc5vCO1LnSwNRTIQi8VB2G1Z8h
	8VN4JB24J7j7eNNln56o8u8gpLUDWcfQ6zSOfiY0A/KX/F8a4lCER/Hg8Fpc4S3eKNREPv
	eaBYkyqX8cCCHrfEShJyYFfWAkalphc=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MAjDzPPm;
	spf=pass (imf30.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id D0EE760A4E;
	Mon,  7 Dec 2026 19:52:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CAD351F00936;
	Mon,  7 Dec 2026 19:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673135;
	bh=SVOagT9TGplfRsc55hiIH3mGlsNJNM+9Y5ScFvkgQ7g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MAjDzPPm3k6e/vbsdItTUoSZgXKXpRCWKW0DbH4iXKgdIBLLhVywxQBdiPLzkm5Bd
	 dieiNBy4LkREq+sUL5T0jO7+d0demwW54Gc3dJl/WrDFnIrEKWcnDHj7f31UORtKPT
	 HlOvOG5Q34gjie1w9A93PZ4vkxRNrasu6UN9Vo5V1j7cXaf1gD0OI9hGx/PeLddV9N
	 +vG9VrvXFaOl5kJc5cF4aufudQRFIwWeQD/ite4YrqXRkfeA6992TZmkNepuikPpXZ
	 I82Kbh6QmO3FHsn+no/rrxUh63bJI8M+dhKOxzH+HSLdaww+oghE3RVJkLrzmxfite
	 dhvXKklVNo9NA==
Date: Mon, 7 Dec 2026 21:52:11 +0200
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
Subject: Re: [RFC PATCH v11 28/29] docs: Include runfd kernel-doc in the
 userspace API manual
Message-ID: <axcOa43CJu14IM6S@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-29-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207044042.3902629-29-jarkko@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4BE6980010
X-Rspam-User:
X-Stat-Signature: x3qtgydwxjhee6pp65kwbh6b9riw9ogz
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796673136-575316
X-HE-Meta: U2FsdGVkX19zMFfRiNe9M+JdJVaBfc/XvpAO7tXmWWY1+t34fSwE6JDiZN9HQgqAT5R3j9j973c9ETXVLSYMxaBwwLT7/SV2xfVg3wo0laBk2UCHfLvUnblGXzzzI0wY8PvHXtFZcPnbRJnmrSZhDjNM0PXqnIikRwkg8/uG6OrHx6cObLTuMDYxk8ZOlSqgn3Jcpe/ESsByFuFMDLseEvXwWwNs165DVyRy2NcauGIzt37xj6/VUpE+mYLaarz+wIbkL7wbnjFCR35J5SS2IPbccXVBU5Y8F13nNuLx+tCJkxxA8zhRJlrakpyorwVS6jS4q5epH2RwGCU5HgLqQmsjB2+hNzy2OuAa3TQgoWT/p761Mds5jHWvgWnTVr4w/FdrZIAr2fkRWruA1ls3hF9tokoVr83oNCYNsUQtqLs+ybDLebgiVSrr+t2PMjzpx9D20PYYmPk/3Im2V3K7r9MtkMYC05yxsjGeYJjh6iTtpGw0aIwF3LqcwlnEBLO+zrPiHGSiEyZqORI5g4fRN2d9Oiwoza/ahkLPWz2Vx9dRQTEZ/RkVpL5C+kPKLQDaPpP+FL2DNHoZLe3UOuYwuPdoBPHNa6OnLOgu9uS0EBnrTHnAWIdK/qeKJ9z3Jagp7yRMqVReSJoFfP253famfY+jKOW7nu/9knfZ7CAoWff3D1hgO62Zun2WR6DnEQN8T4zKKFfSViI61WStPVMp13Kf9KLwETw8aESQWmkP0wPxFmRXoatZEO84tK775ip6evXKcy+/0nqnWIDRF4Uj11WT0JfSPZNVMvPd0Z8EBs3aQXBkaNGSbYiHS7/cOSUg4Vhi6tBnlOyO+xagEqJgKsEaqy9CEuPAaJmWrmhwr+3rtMni0rBCsUR2gwDT2Xdf11Ono28aHngdXZiTaotzBnBqbRsiap+cTfzwxgEia9RRwuV5kMshdcxKbxnuabAkAfWKNg5gfSpW/skAWQc
 5wf3DaMn
 HjYHQeSWdYa7x3N39E3C4lwrWdkDX3798M4oKBAhHtGPguVL0BRL9S4k6MZ8SbG3KlsIftltDpMNdX/GCZOXStJJnEUXwhRxs4y8dDgQ5XZQlI4kprYjlUSIYR3QEQW5mSqNEAF5jYNb3f7u6Dgtk8lS+J1TeJdyjFh0VVlsRIYp0UQ04G3NehXpniQQpamADwTDGLEsvtrpllMNFtqZjglweEg+N/PEcKQ25eXcjVSM5GSlTOOFH2IzN2tCYdUZZ1NAaQOmbw4z02VwVpD5xLuV/+K+6vqA1NRj9InPhcBwYC2G4Q6WBG0SjXfNKNGx8TADc1bXEftUioh+XqieKjUEDVQx72zZhd8ZTrio6TdvGVZlkmek7QKubgPuGLeDMb2RlAJIeXpkSQQw5ZNyIAix6Y3nrX5T4uayzXwDSSbSIV/9YX+wtu5pN99s5VEdGCcx0UQN7hSCLLsT/VyvKAGsgrFAwKOfcn9cStvyHkqeNGiHK2yyvBJq8PmAUVojWbjVz7OLaDac/jfmXJufz1kSEKLHG7IUXGGTZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 06:40:41AM +0200, Jarkko Sakkinen wrote:
> Add a page that pulls in the existing runfd kernel-doc, describes how
> NS_SET_IDMAP, FSCONFIG_SET_RUNFD and MOVE_MOUNT_T_MNTNS are used to set
> up a run, and link it from the userspace API index.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

As the next step I will reintroduce kselftest because only now it is
has an anchor, and I know how it should be in order to make any sense.

It'll be a model-based test with randomized runs and printed seed for
replayability. I'll figure out a common sense model that intersects
with the majority of the runfd.rst constraints.

Then, idea of runfd() will have implementations:

1. The kernel source code.
2. The specification.
3. The kselftest model.

The invariant is that they must be always in-sync while still being
fully decoupled. Redundancy is good if it has a different viewpoint.
They essentially give the rails for a long-term feature life-cycle.

Right after this, I plan to wire and verify the following software
packages:

1. K3s: A VM test.
2. bootc: A VM test in an installation use case.
3. Chromium browser: A bare-metal test. Does not make sense to do all
   the effort and not test Chromium properly.

If any of the above packages hit the wall, there's no reason to continue
this effort. Let's do the science lab and see how it goes.

Br, Jarkko

