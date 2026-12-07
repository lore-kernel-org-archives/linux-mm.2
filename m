Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E601A606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 05:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPbUgavi
Received: by kanga.kvack.org (Postfix)
	id 061BB6B05C0; Mon,  7 Dec 2026 00:47:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 012266B05C1; Mon,  7 Dec 2026 00:47:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E6BCD6B05C2; Mon,  7 Dec 2026 00:47:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 81E7E6B05C0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:47:40 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id EFCFDA0181
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:47:39 +0000 (UTC)
X-FDA: 85516105038.03.FD8E35D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 5D79DC000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:47:38 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MPbUgavi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796622458;
	b=n5LMedkuJ0H6B50p0c2HIDgo2Bf6BgJ4gOGLUhMTgJyV3AQzLDBYJ+M+RzMGodjeazpoxv
	CLHstEf7jLUtD1xI1NPdAQ+ZnDKncrWTdMG3HTr5cCg196E6ixosWKp5K/DyL/NQCIRzbm
	Yny8HDmb3VmV2EN2+jGPc4RLAc0pt1A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796622458;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9K4TN3GPTfLWSLdaKOAxj5xJmYIvGFD3hv0VFGX9Jqw=;
	b=Rm4CSgjGg35omd1IBnr9zOLoaGzJR2+1fVMehc4i028Ho+SGrp8zMB6qYNh4y2p4cejSe3
	csYlhP/RuwEmdxVDQ+U4tGvCEoSZEKLbiTO3OoRTkwHMboPxVgpO1RWxzokkM52zasgpEX
	O5ajqiI5/J4vGRLXuoW+0FqKewRoUWs=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MPbUgavi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AEC5060E46;
	Mon,  7 Dec 2026 05:47:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91F881F00936;
	Mon,  7 Dec 2026 05:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796622457;
	bh=9K4TN3GPTfLWSLdaKOAxj5xJmYIvGFD3hv0VFGX9Jqw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MPbUgavigvOI0Ww1hbUGE9SqLOAjRf/ohWcXMBqjbVBdwZYrdJmcp0J7dHDtd1R4M
	 0yPxPp3eCUITYbyK0WHwLcCUDUYs6UnnpdQPBHMmiCTNwji6MTUFi3VD2VDAtGKzZe
	 7kVIXwcRDOfU+73EOuAd6BekoGt3mA/6Bda03Sta2QGX7qdqce0h0pDEYvz65tpBmy
	 5MspcoFkKYkDb+1DWu/Dz+dtqPTecCQCKuDWXla03PLmP4S78/06MJ4eg+G6snRBSa
	 rfaanHVZua/NAG7av7/yWEzMwsVyExPX21XJ2HQvIxTJVWQmh2CYGr/4HE3+F0m/Rb
	 kJrCwYk0t5mjA==
Message-ID: <sashiko-outbox-253374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 04/29] mount: Enforce mount_too_revealing() for
 foreign mntns
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, "Aleksa
 Sarai" <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Andy
 Lutomirski" <luto@amacapital.net>, "Arnd Bergmann" <arnd@arndb.de>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>, "Christian
 Brauner" <brauner@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "David
 Hildenbrand" <david@kernel.org>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Eric Biggers" <ebiggers@kernel.org>, "Georgia
 Garcia" <georgia.garcia@canonical.com>, "Giuseppe Scrivano" <giuseppe@scrivano.org>,
 =?utf-8?b?R8O8bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe" <jgg@nvidia.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "John
 Johansen" <john.johansen@canonical.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josef
 Bacik" <josef@toxicpanda.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Kees
 Cook" <kees@kernel.org>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "KP
 Singh" <kpsingh@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart
 Poettering" <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Mel Gorman" <mgorman@suse.de>, "Michal
 Hocko" <mhocko@suse.com>, =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Zygmunt Krynicki" <zygmunt.krynicki@canonical.com>
In-Reply-To: <20261207044042.3902629-5-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-5-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:47:34 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: axk1tnofdssm5do4dechwtyg1p99kk6b
X-Rspamd-Queue-Id: 5D79DC000C
X-HE-Tag: 1796622458-362478
X-HE-Meta: U2FsdGVkX1+0L+BQrNKQfSoLYFh/Wnlqn/ONbR8Y+4NLp277DMpLWcp7G1rLPQ9NWt1DdXNh1+rVJZqDzfgSnlXox8WJCorhASTuWumcK0JtLYkbqBxvNznmFSTF01knEVMg0U86UbYdrpqc2r25ZYrJlYP0ro2Mq9wLXBglAkQ8evNbm1WWWBlzhkT48F/nMDqDffumhgV0c3GQ+2/oqKVJ3awEbMnQz3XQY5KZDVr8ClSJiaLXnJ6zOk/NIgFwoFG2VAOiJhcWBiQcs2DTnXPAXgFVvmemcOmFY3MvztaP4XNjhfkZNMuFZl26SvLFURI5EStfM0YHxkG/Mw+H6W0DMaTzrGXGIECiiANJOOk0Svv0H38vAdJo+Cua2PWZEf/VcIjRdJoct+K8IrgUJYBb75RWDK1zzzOZrJbqX8eYMbQeEbI6i6ppTvPfF1zuSQ3uKtbkcv0klgsnl/42htA9O8NZ//0njCYCrOYCUaIEsDGD0SukGZsUa+RY+Oe2L+Vt8uEO1tJG+y22+VJLZz+38e1SZaejualG8nziSSScvmMaRZuYXtnF74MH7lNzOXDwlnFNYkFd62RIaDfKpUvEbjhsT/2m1DCA2JCehmWw95R1IqMrVmcwxHYdkQZpMN4hs22Rtm2R1BS5XIxxYNf2ToIgj5CBucOfzhyfOlgRHNqMQ3nRhsJbD7rpB5IcaInAv2VuwIiRxwn/ZENDMfCX2DhNtsH6hQERsPvxQT6G1F6WkM7gY+lxq/Xt07ImDIzR3jMA9l+7EQPhSkbi380LEOGlrYwM3TSEw6cl4ttRbpGm4aXOVLCyZ4/4io2Wskuh2Fi2n8wQ7KO1fYAS3G50k3nC6qY8bipwB4/QCEoKABLBPqIBtnGVKZIq6LO7shNvpxr9j8xasVsXV77O9L9bOMc6Ap5uI7lEvQjPIPyPryunuIxPjlI1wVm7gCRqtIlWNBEUHVg5bL/Ov+p
 M6pqK9OE
 PPA8mArU7CYlU79eZya0Pbrf4NATI8FTGury2sTDpJ3HgXhE/36r+0VN/t01P3JdR8AlsnddZ/gwd+wYNIuzn7S22yW8jtcgN60A/h+VTTwbygPIN0Noel6PM5yPALZkWbh+B2qedPgmHnthd4D6HcnAdrkxXZjupNVWEQbPX1EgmGO2X0QEvpFBD5kTnzMFXb+YvKBqls2LClc4y1fAv9Uadrmii5GNJTsBK1j5kp4l+JCp5W6pkgy7TFqXCBKS25QTNoo1i2e36dfvPFmQyvi5d0N5Gr2Wb9jWWBgY+oputN72GAZ9UeooKWMgJYOOxfQGTJEP2WbHLXHDWkCRKOwWS+6gG3DLpl66n8XPWrERuhF9SUlX266SJzreR88ORNP5NFURnEezzwj7syc8ysnsJoYqoDDIkhgr36A6tU9SYX5Dlp11bL2P0P/FEoNv23ygIo+kzjkMXajvUaFozYd2yEzWgZUi+EmQwLEBQq7igG9DSeyOCEtAE5f72kcztTAVdyNbu5UeTpjldSuIHb2XM8VylzWLqKfOcjXw3Y7uB6ETKkK10w5C6Ds7zBZnsvMA0ogzqwn0y/p4yS3NxkOh0/ZU+yWtWxYd/vBIJBgi0C5pGPh0+sQ+JvLXKDJtMY8tbktlvsqa1OF5dgycZQKNrdBCkrgFzrO+P/7xV1Cnk+n7xwZazwMoW/ml0KfkC3Fa7VaITDiGgNIQXyzO5VRQ4BBk3C+LEuwcKEJLhK1S48rbWSKAMySbV3NHeaY0Hka2G8IzE9vjLHci84CulUyocyDK13sXjXbpO8OD/3ZhGaSHahTm4FBqnrFCj8GqlkhQR04sFw2EFqJIBUdUDosYQqQUcW7VXbGHGWnXzc0CJNytNJ7bi7wErQh5edkeiq3s26+QeOHfgX9qMgJFHPHwxVZDnKST2KD2Qpv+iPVWB+LIkn/5DLQOBWQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mount: global mount_lock spinlock held across O(N)
  mnt_already_visible() walk
--

commit ea9fd14cc74980a6aa15e987e194e8419384437b
Author: Jarkko Sakkinen <jarkko@kernel.org>

mount: Enforce mount_too_revealing() for foreign mntns

This commit enforces mount_too_revealing() checks when the caller lacks
CAP_SYS_ADMIN in its current mount namespace, rejects chrooted callers in
foreign mount namespaces, and takes mount_lock while inspecting mount
flags in mnt_already_visible().

> diff --git a/fs/namespace.c b/fs/namespace.c
> index e762174ea2e13..8039935db8d85 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c

[ ... ]

> @@ -6590,6 +6590,7 @@ static bool mnt_already_visible(struct mnt_namespac=
e *ns,
>  		return false;
> =20
>  	guard(namespace_shared)();
> +	guard(mount_locked_reader)();
>  	hlist_for_each_entry(mnt, &ns->mnt_visible_mounts, mnt_ns_visible) {
>  		const struct super_block *sb_visible =3D mnt->mnt.mnt_sb;
>  		struct mount *child;

[Severity: Medium]
Does holding mount_locked_reader across the entire mnt_already_visible()
walk introduce avoidable contention on the global mount_lock spinlock?

mount_locked_reader acquires read_seqlock_excl(&mount_lock), taking the
host-wide spinlock with preemption disabled across both the outer
ns->mnt_visible_mounts loop and the inner mnt->mnt_mounts child walk.

In a namespace with many procfs/sysfs or child mounts (up to
sysctl_mount_max), this serializes concurrent userns mounts and contends
with all system-wide mount_lock writers and exclusive readers.

Since namespace_shared already keeps the mount lists and MNT_LOCKED
stable, could mnt_already_visible() sample mnt->mnt.mnt_flags per
matching mount with a lockless read_seqbegin()/read_seqretry() loop on
mount_lock instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D4

