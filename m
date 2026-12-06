Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8785606A332
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 05:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LoccqCN5
Received: by kanga.kvack.org (Postfix)
	id DE1516B05B2; Sun,  6 Dec 2026 00:21:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D90A06B05B3; Sun,  6 Dec 2026 00:21:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C33486B05B4; Sun,  6 Dec 2026 00:21:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 86C246B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 00:21:39 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 02956A837F
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:21:38 +0000 (UTC)
X-FDA: 85512410718.22.9546CBC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 399F6C0010
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:21:37 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LoccqCN5;
	spf=pass (imf10.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796534497;
	b=Y4zAfSbP10mGx2IcD8Zv80v+PkXU3xm8LkT3v4TdI5zD7BfZ20vXvFfNPy9NZ/Rc3QSqPv
	m+bqbFVB36x0BJ8fuByyotFYGiRP2sVMqEDjOKkt1R7UarHQCuOiSCMXi2wLCfFvmVl3ti
	SEcSzIOpC91fv/JjF5ZU+fb/gysLzlk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796534497;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TKQ+3O5nhRwOaZSAmZF5TyfPL7SdwCiKP8VqLIgAj04=;
	b=V8WM55sYFElf61qknGoJK6CaHQXQjYKaT2I7uwhBKAIiPIw0kLo9ynCfWnUPy7iB4GDTri
	gv5aOrYnZi4OAxwyMvwTvqVBQ+a0suxSKtx/bGPO6LTdgip1GbsbFHWVfQyXqs8UBXc0uQ
	xsyzEAP+C2Z5lenqw2D+xBebmGztkj0=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LoccqCN5;
	spf=pass (imf10.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 0FF3040E43;
	Sun,  6 Dec 2026 05:21:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 31D3B1F0092B;
	Sun,  6 Dec 2026 05:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534495;
	bh=TKQ+3O5nhRwOaZSAmZF5TyfPL7SdwCiKP8VqLIgAj04=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LoccqCN5pzK4tir7n72B5EXBUjW4P/UZ5+LrV5pG+GN9cBMdOHJBtwzuuJxqiMG7d
	 oCxIk+Yizv6iuKJ93Pd1YaUaiVk0PoJA+rZ6r2664v/XuKFVyiclSGm0zpUSG3GgiF
	 rUTCbFmDmzoTwky9rQMN3rgHQfNXIqq9Byn3TXcTggGgjBF8tGVBDwBheeJQGehltN
	 RnHlJsQfdknZhKhUpqVEY5zLq2VyhtEmSgYyIV+uPUPjIpwX9hDaYFX8sqVHacKiZp
	 Oz6zzQIh40DIBu+9BMUyVbCvnbF/OwR6IZXXn2T0On5ySHYW4AbMsc2nZQ/06puinO
	 a9destGk0bz9Q==
Date: Sun, 6 Dec 2026 07:21:32 +0200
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
Subject: Re: [RFC PATCH v10 27/28] docs: Include runfd kernel-doc in the
 userspace API manual
Message-ID: <axTw3CVt2evqesZ4@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <20261205032633.1702772-28-jarkko@kernel.org>
 <axTqOcDc2MuGtrGa@kernel.org>
 <axTtYKYBL50Ppboc@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axTtYKYBL50Ppboc@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 399F6C0010
X-Rspam-User:
X-Stat-Signature: ft9ufjits5qgzjcu76oefegd34wbj361
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796534497-775487
X-HE-Meta: U2FsdGVkX19AQfZtpqsY960jnC8GYh/xITgGqRW8yReaH9ssXGJ6/9FIdIPB0xeudi0v+ziRDvDZG9CLq0UlWFf/iYDNnaRuT3V37ZkSZibhHvCL8qellf+3T0L1icCQsgjp1PdMeqcq2IlsfAiFSHUADG9MqJPum9UQS/Sft1asnvwv0Zpv3ycGrTGUJPLtu83+7x4uqCHt4D1w+Rpw3yHcqtQi29TbDnUVMOD/y9SOqHIKAnxknrvIEP2VDlVZ18AXyPNC8Cx3z0YbS9CoxSEbrE1WA/UuljrcVbDsfKuoD/9/wS1kyFU5HYQQaveJJ3KcghXnavAK92+4u800wiJBej0yp1Hc7VHVRMCj3+8kxAMZg8pubuVimUCTcrF4qLSM2erivPoFz6W0mpsnwIP4ntgC3UN4WtGv7/5dcFwQ3HAx4jgao2nOlMxfK+t407ym0QW7eDkiJ+pGlLCErrnxIhk1zz2kwnkQOvPvd3tMhotkz/3skQiYpGX8SJ8UAmNmL0m+HrzlGyIlaTtNPAWmngzXpLCKFP5eHlwGZO38d437cEKdpwKJ+L/rEgOVB0zxeeRC6b2n+hZyD5UNbSnKBYjEhZ8CmaEf8zvyKGpDd4NQBvkvdheqGLKdrpwz2ANha8+xxxTZEnGRonFpTMEulY0B56cCcIAKg6Nlznb4QjmIlelspP+Zo6xwA8XHR78eT2nn14CxBgegYh9XuLWPOIg0e/Q2ZiK4ihfGQzduU8JrI4yCcLiWw9P7qmIzJcEA3i62xLdBxz29JWo6lA8Thn7VlZJhobHRQwohd3ATNmE4v2uBY3Uyt2DhZc6YLKEsaiM9xgTp0567YQ2EUwqanrdPLFmjLET6QYrke6MZ8qF+Lq592TPyxNvdHjfIGKMShUxbQU0KmWulBfcOZB8kCWU+zp2wKiUK+X1Y2kKkXyTG8CefEKslK7ihcCEY/pxIrxaiU9uHj1hiFX+
 ADk7aHbf
 lqUO9/WwLJ8u56eOgpa4BpOZ+OQw7C9/FcgaxGKCGj9u+j/k4sQTtijJUywqV/q8Gtzm4oPqTFlf/J08cjAovvgj3h4VH0yxYISfqNj1i85KyWH+lG5f6aRqjaplxxXXI+hXs/Zwhp4OvwIfyrlkdVl5wIeofPHqgoIN+CYTKjG7NgyM2AqbZjTr8PXjzExX/E6OT2fbMLH/ILKpgiJ8CAdDditFhZAMxLS+9a9RgCEd67cRdPTFncGzEIq3dFVxmtX3e4PLVmI9ajgE4kcPPKvkNkJGOl7xaAVzHnlvy6TLW93CV6Dbop2sCLx35wgB1YKnFA1HE0FFSbREpw1GO0/yOAMIO22v7RX59YChSt0+9SOx6imKtYtAFhaiTc7Xi1515ECkPQDiqvuyPK2H03ALJQTvhIFz0E891KHujsrglP8DAGYDqZ2yXVFNzRv68aT8/QZyQPOOGV5dynCHKtYIYcxMcCm9HlVkN6kSrxEuczdaok5/LrAmM9Ygr/7en3VbjaT+rKhi63C0btuIDQ8hGUyEgLOu4uc6W
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 07:06:44AM +0200, Jarkko Sakkinen wrote:
> On Sun, Dec 06, 2026 at 06:53:17AM +0200, Jarkko Sakkinen wrote:
> > On Sat, Dec 05, 2026 at 05:26:32AM +0200, Jarkko Sakkinen wrote:
> > > Add a page that pulls in existing kernel-doc and link it from the
> > > userspace API index.
> > > 
> > > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> > 
> > Documentation has been extensively refined:
> > 
> > https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/plain/Documentation/userspace-api/runfd.rst?h=runfd
> > 
> > It contains a lot of datasheet type of tabular information and lists for
> > checking up things, and is actually a useful guide now to navigate all
> > of this.
> > 
> > The kdoc inclusions from other subsystems than runfd have been removed
> > as a result. Also associated kdocs have been rewritten in the style
> > and conventions of the respective subsystems.
> > 
> > The supplemental documentation I added fully supplements it (and more),
> > and kdoc-inclusions are only used for runfd API.
> > 
> > I made these changes because documentation was not in par with the
> > implementation anymore, and any interleaving between subsystem
> > changes should be wiped away as spotted.
> > 
> > The documentation contains detailed information of all phases of the
> > container life-cycle and various constraints affecting them.
> > There's also code examples.
> 
> I chose datasheet/spec style format because it is a checkup list for the
> patch set. Something is probably wrong if there is a mismatch between
> the written assumptions and implementation, and this parity must be
> reached and retained.
> 
> Anything written to rst applies only to the version at the Git branch,
> at most (as I need to actually check that), and future versions of the
> patch set (as a precondition).

Verification is totally doable manually as there is not whole a lot code
to begin with. I think this can be considered as an objective security
advantage, if the implementation is transparent like this.

Br, Jarkko

