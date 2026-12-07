Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B010606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 08:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SONVVEHz
Received: by kanga.kvack.org (Postfix)
	id E6AC16B05B0; Mon,  7 Dec 2026 03:43:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E1A756B05B4; Mon,  7 Dec 2026 03:43:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D095B6B05B5; Mon,  7 Dec 2026 03:43:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9C8986B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:43:35 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E63E41608FC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:43:34 +0000 (UTC)
X-FDA: 85516548348.14.44F8C94
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 51EB52000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:43:33 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SONVVEHz;
	spf=pass (imf03.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796633013;
	b=ajkvXgjuF52JzNlha25AwInHu/VeVGjDtWUtWuUIwAhA7oO/1FJ5Zg7x6laiVxlPjTefNT
	3nJYlifyxZO/2uI4D05V5w5QYPyTeeYJ7AHMoouNHGhJ5qmIVL+2NGKiUn/AMlGDRIYQeh
	BHB32oMBE/K0NvjB7Nsx6pByDATfgG8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796633013;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dZfRzhpxoIyuQ9og46uwh0ldHM9hpKtsF+QOfzWNORo=;
	b=fyWDS21RF7pFOAx9fYPy9bm0JQ1KjGpXUg+ogpRhq12QwZJQCzKV+5dp02o58M98Au2VnU
	RuosUsBuRC+7g+o8lI7NDY3Md3MDxJ6Iv/F/TDz12DQMTAMCpvQbG3ctURQscf6Jq28R/n
	AXF2SXXy9nEzoGiVDsMq6190EdYtbt0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SONVVEHz;
	spf=pass (imf03.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id C382460F69;
	Mon,  7 Dec 2026 08:43:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C26911F00936;
	Mon,  7 Dec 2026 08:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633012;
	bh=dZfRzhpxoIyuQ9og46uwh0ldHM9hpKtsF+QOfzWNORo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SONVVEHzJPQZXLP9bgqKYDZRDSG7r7vdtbQtx+rybPDKQqq+zlnaJOE1EYsyFeZyo
	 HB+6CWjWQn4rQJvg1VWYsYpV0OpIlr+FHdKwrFYCkO9wqbSbujZxnvbk1oeSYOeiPL
	 ZYtCzdAvx4ZELG3wxaSyyaA93ZTX9KLmwwDQ0y4jjmupZL9Ys+1Na1924ANClq/uHf
	 k/xds2BaxuixRNXlkKcs6TeNMvM28GPq23gPDACoRoCEElFTmmflACXpDnygyQRYD8
	 jljMp0q8qCBuqNuhl2HYvlttmyp0rI5e80hH4tV8iZ8fnVdoQP2XqUwvuvuG/iSpXV
	 HOL1G7Yv4YblQ==
Date: Mon, 7 Dec 2026 10:43:28 +0200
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
Subject: Re: [RFC PATCH v11 18/29] runfd: Add RUNFD_SHARE_NSFD ioctl
Message-ID: <axZxsP5AGHZ1QCS8@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-19-jarkko@kernel.org>
 <axZu2A0VqplFTLdZ@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axZu2A0VqplFTLdZ@kernel.org>
X-Stat-Signature: ho4jxo48uwzzjg6is4dbfrzye118nf5h
X-Rspam-User:
X-Rspamd-Queue-Id: 51EB52000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796633013-368375
X-HE-Meta: U2FsdGVkX19qeuTN++XI5DMs+YJJW8Ns6afVcBJ12UbIIshDvduIuS/e8hyNgqK1HV4QGVv78fAbX3LJ++CkA6qo9pgrXpBoYQJPky2TrZFieF2R/fQ9sJOf/4k74Br9AaGLX9Q5ZkXe0dixKxcWLy/cu37taQlbMqfhQOY2tGEAwOjb+T9Gzai+hGzKaiWfqeXcRSH2A1zK8krvgirct8MoMVn7Cs+mSnUXCUquqKNK93aco649SHYs6ypNdw5JeYkYkkU5ABJmOZ94iDNQGMjKBa2QCHrJKfzDV8Mq/kChcHRr7D0nOLYWeU9jNuYqqlfACjtzyivLn8fuPfx8UQwCjmNctJSyp9tS1u7IOOJbwA6tGJ6cQCdl0GkLmykoPxW1QpvwAzX7PWY5dz/ZgANvGmob+Z47FgY8qrEnvuv2lP1XKkk46rOlSukUpcROg2NsxzFr0EkowVs/9jn+iwJzl2/IkvXKLO1CxYOD9PIBei1a+h/o/in0/jlzeOC9hHDg66Vp6TVsi1n3BYKncqTVokqrPVK+0IJFO9yQyFbhNswCUj97CtuTBAFq88V5YVcNT/RjklzKjprnVgbRFFa995FXVOHi2vN0HidO9O2km6xZxG5HGRB3LHxUnwYVW6pBO0zINLTfgx3nE6bKw6nAVuD8KANzSH+TqDzm06ifz3FJTcWc0l17RJnQvhVjrt1P4KTetFAafw1jXihX6eH8+Zh9qONRQNIWP97XRsSRD/vD2a4Kpo7iF8VBmNak3Ov5QovlBQAWpZH2aesfPpcKtismn6cS58r+gTKb/uPtv4FJ0YfkWElJC/N+/hiGsc92Ei3KQSgDSWVCnzedjdEFJG5jM+kisVvHdqrH30qfdUE9XsTZGKxXZNyUeVHoz7ACFd2JOjauvWAcvr7oO9GtixawiIzC0hnEcDKBMOoSlV72QqIzQwFHpbVK3iq98dd5j07nUwxZPSIBUZ1
 tb4IHiL2
 NVJyt1wNVWIqM6z6FQQ86//9mWayWOiQ8DwiZNkZB7sj0S26HBAhppTxgEgWrr3zjoQdxEunyi4gHi58f4blU+Q17ivAqS7yWAuH5PRidL8RrD1Oh5is9176ovZuvSClxqE2tfbYLTATjKDIwMgr3kbZOi4AIS1IsJFZTpE2SP2dEirSgEmqwRdx7PftC6uSi07TpzxmVlDx+SxWgzhwxr47ix+icY0pxhjOLhLUS0fNLWP/euzyeNhqnUAhPtSZpsW8AF+jiAMAYEfq6owN3in7I/TYZOgL9dC14QdQNveki0LbE1DScwx3aOmC8+1uyYSrpLqOioB5Tae8fUHWtDySJpl1q67+BGgR1AlzQQwyYWb0L66feyucANybY9aYpiD9LYzC2CtqtHTbcx02vSyHBlctYjunjK5ExfaBKXE3XF2io0txQrBncCRkOgR4HQBnm2Z1Cjv6uijBDfLfotC1YIMvWoDnWL902bipV0ZxAzNZHgm+L5SEIeYJSqrVHTvCkHDDyft/A7rqWLhjWDlsXmFyvTPF2r5HYXZE8ZFCMHG5nEzovuMFeIHvAcPblFCoidWQ+UhGitQM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:31:25AM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 07, 2026 at 06:40:31AM +0200, Jarkko Sakkinen wrote:
> > runfd() isolates every namespace by default rather than relying
> > on unshare() deny-listing, which prevents workloads such as
> > host-networked sandboxes or sidecars sharing a network or IPC namespace
> > from opting into specific existing namespaces.
> > 
> > Add the build-phase RUNFD_SHARE_NSFD ioctl to replace the run's
> > cgroup, IPC, UTS, network, or time namespace with a supplied nsfs file
> > descriptor in-place under run->lock while the run is still in
> > RUNFD_NEW, rejecting calls with -EBUSY once CLONE_INTO_RUNFD
> > begins. Require CAP_SYS_ADMIN in the run's user namespace, and
> > require CAP_SYS_ADMIN in the target namespace's owning user namespace
> > when the caller is not already a member of that namespace, and call
> > security_namespace_use() on it.
> > 
> > Add runfd_get_nsproxy() to hand the run's namespace set to other
> > subsystems, and fail RUNFD_SHARE_NSFD with -EBUSY while the set is
> > held so its members stay fixed for the holder.
> > 
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> 
> It's a Process... It's a Thread...
> 
> The thing is that a process *is a* container; invisible at first sight
> because unshare semantics do not make it apparent.
> 
> By turning unshare semantics around into share semantics, previously
> invisible containers turn into Holy Containers, managed by run.
> 
> This follows the same philosophy why we don't have e.g., special data
> type for thread, and retains all three entities as transmutated
> versions of the same entity.

I'd compare runfd() as a distantly similar way to solve the container
problem as seccomp() is for syscalls, and it is similar reasons nice and
ergonomic to use in order to address these daunting issues in user
space.

Br, Jarkko

