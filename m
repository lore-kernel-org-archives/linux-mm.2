Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8976606A339
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KU2V1fpt
Received: by kanga.kvack.org (Postfix)
	id 087BB6B05BD; Mon,  7 Dec 2026 15:13:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0381F6B05BE; Mon,  7 Dec 2026 15:13:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E68B16B05BF; Mon,  7 Dec 2026 15:13:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 747546B05BD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:13:01 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0CF17C0AC4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:13:01 +0000 (UTC)
X-FDA: 85518285762.06.9979B83
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 7102F120013
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:12:59 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KU2V1fpt;
	spf=pass (imf29.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796674379;
	b=Hoo7pU0IvaAU2q92CqUrOdbi7XsmPK8cFUHuNEX/5tIq0+cu9YGxEgq2/sZ6YO67B4tO8t
	wJSJ3rSB0ljdmguuIT+fDFHP6WBdYUQ6IDMviu3vIXMCtY7qQSD5Xmv0X0hGQw1+jc6s4w
	tcQgvKqx60+ApNu4N5Uha5vhjmRyqt4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796674379;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XlduEcFVnPbufLkYwmMMbhID2D62pVcqNULRmgVTafM=;
	b=NcpIgJ0LIXlbNjxHqwuIMhRVSmzI5guYq3bTkfVnesLAgSdbvqvRnBugdKJVCDBJdh0lcL
	yC9vhGnZPWc0kV6f8nBpU0KTCDY3EOxhB+hjBj5U+F702HIRkGtZN0hW8hZxiXryXFjKrl
	S0RlXZY7UHAoJzcpWrZWk/MpmyuNn1s=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KU2V1fpt;
	spf=pass (imf29.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id E6DB862040;
	Mon,  7 Dec 2026 20:12:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DE1221F00936;
	Mon,  7 Dec 2026 20:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674378;
	bh=XlduEcFVnPbufLkYwmMMbhID2D62pVcqNULRmgVTafM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KU2V1fpt8ugaKHRKpOJUcNNKfsXGXeFYQcXloPe7Zsv5i7/FydQDUKrDm+1E8BbnR
	 lNj+aLNITKN/GrUk8YnGOo2kLQZ6gmJO62mpjVHXaFAs6Pohs1Z3ShK277Z8tw/4k/
	 PWQu6xddWQnRRe2aFeqO+3e7Cn52NKYF+/QeNbDMyu0RD4BBGW+j81DCY7YkqUdviw
	 4fZWvzNuJLP05GqzsWsA9fSSda/bWIadduTaWpIfjUQ2QalN6HJ7JXUwXLU2/Yhrwt
	 G91/Yg8u3xXDDKbOtTT9+wQV9b0g5+TVN9wxYHT/qKlykt/4wdr9Fv6OCo2G04V32Y
	 Psc3KoEtXwxwA==
Date: Mon, 7 Dec 2026 22:12:54 +0200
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
Subject: Re: [RFC PATCH v11 21/29] fork: Support CLONE_INTO_RUNFD in clone3()
Message-ID: <axcTRvhNbcwpRFoN@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-22-jarkko@kernel.org>
 <axcSYFV-Cjia8tPy@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axcSYFV-Cjia8tPy@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7102F120013
X-Stat-Signature: 4oue84qyjasis7etidscc9e8twshk9d1
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796674379-781937
X-HE-Meta: U2FsdGVkX1/iXdD2ELluLfsf8Ywvu3WLm2q2BCi5MFqNpc8OTaO5YoX4XWCAeCikXMDayrYez8HTX8e5NFz6q983+bITSNSXsH8Lyi0nbABP4XDMvSr9ll5QQVeHrl8qkCHIHwOAVqYcwyTMhA51/rQCIPtbKq237uQ37rsPzSCMeBn/JMwPyOD9FKariUlDun2wd0M4mNdeuCIJ9fhPwUNbZ56WV+QmL/CTAY1RxjUrb1zoUPNeRSjpAaXTLlxqlcxtGbOpAcFGpgcRLfE3TI+mQBK17ihw2yX/GoGmc1W14nhTDnZLR4WSg+hMOVfTb9QOXfQCBZnx6xivOwGCmWIVrFZ/agyvndtYH90+MOJywWeAOTeG7oEHMRKwgSiA7HpFWELlD1moABmEdqv/hi2OVNKQFcfq406AV4mbcP6JMBTJAU2ZfkXv1dSvlFo2Dej0AyK2VPjZ2Y8XjeATx5E9J+ReDsJNvbXCRrG6cdzRBM1ZHd0b3adhSBtqha/iOs/TZJDK7qiI4iXf/Xqzaqg3JRXaueJJclq0f/kH/FZUkHYqpkPe/J06baHIKInGlaqHmAbHEoON3c/cjgnu4L2SfL/0sneky+ZuDgzXSYR4PXd3WWfpi7jnKZ70LAItuRLL8TgLzb+gcZ1NyBNdhgOJK4uZFNqpte9/tG6gAjYHL43/R+nQfqoW2PoXaM29XJtfGkFROYYnJRe7ptphMBtPtghNiD1i691K1RwXw8f4sZ747QEVYYTRHNMx/yyeIBTG9wJM6D7vPHTcxM8gpfPB1hAh/eJtqxtv3tlWVcG8G+PuzD9X63WrE9zzhYZ0U/zl3Z515JkjL7QATcRT32VohUMlnXs1AL2G/wDKHUuV9j+ltmlV6FwdFrCEhB9qgvyeLS+rgLkoSlzu41rMy1g4kIhj4ZFhUCFxrj2UWqpCbBpTzc6BIu39Fm9ui1FAPeF4pIB5wQFT1jUon9W
 qNm3ZE8a
 ZJZxB73D6+NDC+CyZ/HbmM9wy0GTfLNBJA9CY+rbhUXOfZnkh08X4XsrtfeDgMdq7wHRaAvI6+WSYUbm1Ftbfk2MNjD6pvrsY/y8G91Xe/LA0Lh5PbhZ7AMprF5g6k1iPfx0H5U30qND6DKBXrUWZ/JEdyMT9Ei5IqusQ6ykZCUEfibOpL5gw89x/cPz4XzVxp7rOjNzOq2xXJP2Ve6u+ZHMIzSVKS3oHwxsRrDvSNftBfE8f99bjFDB5VbGc9UpZWiwv0BP37vsax5NpYf18zOPvFgRHHDBJedHG9b9TjxwfFBP+yPIjPs20dCOEHoqyXolHKCooFPf7cv5838wP1cI/SBKzQtZR8ShAkuykwJbZskJIILNSjWZuKgvtGyeLOij4KMFjNLsJz4HWZOvCyYvyVp6G3BFWfzD9IxYSbcK3k5nBqnJUcwS+LRCcM3OHm6jAZXBNHObRwVVevutjXStYayS5r6NMvkpyzh529g5+URUxzkHyBwrHJNvQZ+IVSBu9CgJy8AJtDIppCbnD/vcdPC5YAOxJfJIPctNmfYLPmhg5VtOKGUlsNymddCvgbm0odG+QNUPZk8KBVN5jKDHMU9Jl6WLCB7nA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:09:09PM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 07, 2026 at 06:40:34AM +0200, Jarkko Sakkinen wrote:
> > Multithreaded userspace daemons cannot call setns(CLONE_NEWUSER) or
> > safely mutate process-wide filesystem state in place before spawning a
> > child into a target namespace set.
> > 
> > Add CLONE_INTO_RUNFD and struct clone_args.runfd
> > (CLONE_ARGS_SIZE_VER3) to spawn a child process directly into a run
> > whose root mount has been installed. Transition the run from
> > RUNFD_NEW through RUNFD_STARTING to RUNFD_RUNNING for the first
> > process so it becomes PID 1, serialize concurrent entrants on waitq
> > until bootstrap resolves, and admit subsequent callers into the running
> > PID namespace until teardown begins.
> > 
> > Derive child credentials from current, require CAP_SYS_ADMIN and
> > CAP_SYS_CHROOT in the target user namespace and an ancestor active PID
> > namespace, preserve caller umask, reset dumpability when exec_state
> > originates outside the target user namespace, commit time namespace vvar
> > mappings after copy_process() succeeds, and look up the live mount
> > namespace root. Call security_namespace_use() for each namespace of
> > the run that current is not a member of. Restrict companion flags to
> > CLONE_VFORK, CLONE_PIDFD, CLONE_PIDFD_AUTOKILL, CLONE_AUTOREAP,
> > CLONE_CLEAR_SIGHAND, CLONE_INTO_CGROUP, and CLONE_NNP.
> > 
> > Keep the post-allocation PIDNS_ADDING check under tasklist_lock: a
> > teardown scan between PID allocation and publication can miss the
> > child. For forks that cross into a different PID namespace, also
> > check the ancestors because the caller may not be visible to the scan.
> > For same-namespace forks, rely on fatal_signal_pending() for ancestor
> > teardown as before. Reuse the ancestor check in runfd.
> > 
> > Co-developed-by: David Howells <dhowells@redhat.com>
> > Signed-off-by: David Howells <dhowells@redhat.com>
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> 
> My current standing with clone3() is that it depends:
> 
> 1. If a container is a task_struct with extra jingles attached, clone3()
>    is actually by force majeure way to go. In the case runfd(), there
>    is nothing but task_struct's. Some of them are pinned with runs
>    but they are still task_structs.
> 2. If a container is an object that is not a transmutation of a
>    task_struct i.e. but instead a parallel entity, using clone3()
>    is by force majeure forbidden. Then it absolutely makes sense
>    to have something PIDNS_EMPTY.
> 
> What is quite interesting neutral observation about Cells and runfd()
> and somehow intriguing is that they are completely disjoint. I.e.  you
> can have both features in the same kernel image without them fighting
> with each other (tested with few minor tweaks). It's just fascinating
> how you can end up from so completely different angles to two different
> features aiming the similar goals with no much at all intersection.
> 
> Considering just how complex both are, I just think what are the odds
> of this happening but that's how it is. There goes my lottery...
> Anyway, for what it is worth you could have them as independent
> defence layers too.
> 
> That proves at least the claim I originally had i.e., that I'm not
> doing the same thing as Cells BUT without weighting over another.
> This is actually really favoring property for both patch sets.
> 
> I.e., just formally speaking, I've not formally stepped over anyone's
> toes ;-) I've done zero lines of code of that. Weird.

And for this reason I can also say that I'm eagerly waiting for new
Cells series and can help on making it better because these are not
formally competing features.

It's benefical to pursue these orthogonal ideas further.

Br, Jarkko

