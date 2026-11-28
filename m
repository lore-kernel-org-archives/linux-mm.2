Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50076606A321
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 20:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqE0KswP
Received: by kanga.kvack.org (Postfix)
	id 4C7186B05B0; Sat, 28 Nov 2026 15:39:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4777D6B05B1; Sat, 28 Nov 2026 15:39:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 366266B05B2; Sat, 28 Nov 2026 15:39:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 163116B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:39:05 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 95338160556
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:39:04 +0000 (UTC)
X-FDA: 85485692208.19.08BEB03
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id E05B7100008
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:39:02 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AqE0KswP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795898343;
	b=Tl1FhQ0PvR3b05qMNRmiaolo9SEMWLUJfwwShRq5H8GOM5Opxs4GVgtGHdWd2skMkDqgB/
	EnNvcH0O0EC0zORxbzbXRtQ+ejltfq5K/PIlwzB6dzsLLx1ZiLoSvRB3+6YU90k7Jb7mf2
	luTAAGE1UPA3VTnJfMqhEVHko7jETLU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795898343;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GUpnZhSUEaoZZtF21GELcWIJKyXD9PubmbWdvhBhFVs=;
	b=EuIZC3WriKKIgKBKJ6QeDJ1C9IHQJyzOb65JQVztB+V+khPxxAQ783nEZugmL0u9hLaSMR
	pyK0tlt4oYiiqok5PEYPYxz4zVh791EJYlTfy5XUI0LuPH73OS0CoM/11uy/2jiK5JOUj5
	l0NqGaDr9kNcYYD53X44qHlWNY12E34=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AqE0KswP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 5E24E41519;
	Sat, 28 Nov 2026 20:39:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7B9941F000C1;
	Sat, 28 Nov 2026 20:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795898341;
	bh=GUpnZhSUEaoZZtF21GELcWIJKyXD9PubmbWdvhBhFVs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AqE0KswPPPjxNTLA3Xf0ncqxNX42I99y2HzsWS9dmqN8f3E01TwlVpaYLHRRgb/JI
	 mFx1+aEnJrUYDiW2YdRbCruH8cBHCes4U3Cq9gdUq4idVEY9l6TemZr+M6blBugM86
	 wEBhXt2H6NdQRthvGkEfvH1zwBxhCbWoF5mMyO+cRm0+HYRBMIYr2q4bvZ3kSx9Pwa
	 wI1nJ2ffOxnfYB6Anl2a+0lwOgKFyrhLEaWKeCq/CnYY2VMD5fAmBjZ5D/BQAOFepx
	 j8ayR/peCwFX80sSYRQujuCFsEKUKlqVqPerlNMZgAxUovN6Q45n3pqoD+cRoUV757
	 XHha9MnA+mnXw==
Date: Sat, 28 Nov 2026 22:38:57 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	Hugh Dickins <hughd@google.com>, Jan Kara <jack@suse.cz>,
	Jeff Layton <jlayton@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>, Kees Cook <kees@kernel.org>,
	KP Singh <kpsingh@kernel.org>,
	Lennart Poettering <lennart@poettering.net>,
	Neal Gompa <neal@gompa.dev>, Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v7 00/26] userland: Userland containers
Message-ID: <aws74ZoYgKwql5q7@kernel.org>
References: <20261122193539.3334213-1-jarkko@kernel.org>
 <awYJnFNt9kkBqj59@kernel.org>
 <awsVeNYhLWEhZYId@kernel.org>
 <awsvKemo8ZZQGu7e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awsvKemo8ZZQGu7e@kernel.org>
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: E05B7100008
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: hk49txcte8m95p9ddzy8459y6pg5813t
X-HE-Tag: 1795898342-991785
X-HE-Meta: U2FsdGVkX19qAfIM4ky5L78W00cgEwkeJ48EfPldd8JNXz20BhzhIVu5dNPcNT+V2RZNnQfGDc98eJvIEgyyE6lMNZkCJwkjVHpyQon7InIR8Rwzbg+driWScO4zeLl1It6fo67gnt2o/79L19q8/9aOphU0RvxuzQ2jFpEzI3VVgv1iDFotcket9uZvPCB4baSiKMY/RxYobdAMeakRLLsgQtuQB9C8g5DngCEiQjmkDcFuUwIxtwYcitmlgo20lrGETz7M/BFkLFbD3LimjpDF0D93i621I0oQq9xVHj61kcmB+pd0wplwidDAbxZsv0qVcMf6/dQ0dbVydD3o18pfW0anNa+WX/+95jCMHnapiMG9kToWacu5DXB9LFp/VNKEIy+gueu1oo9aGwC1CwOJemsVb70ER19XsfwePAEwt9VpdHWvKAmJUGSrrOSMxjHFrjMFCx1fJlZfkkJbiAAI/dQIF5TRoUutkKNBGvVfQc+AQdrm7e3Lmn3y+sKpAzVBwaowExBwBnK8c3fuIXt+lgzvMBxgemNujTJIjPm1WVP7Qdm5UqGNyyvgRONsaIbPsEL4sSlWpCuLeblVNWXHv/VCVCEMOb4blHg/Qk6IimmIDbI9cThOc4BkI8EIBj5r0sMcDxfu1nDFjyXIcYM3tTUUqkYgNyMfPBH7X9BdxQNm5Rv1OOKi+2EKXI/ozwmdtvAT2E5jSDXjeyJSadLQ5RSgDSxLRmUn4qx0Fngbr6BG6STvj+rg1vdw2cdjHNDEWM/q0SWL2cCNSwov+aU2ju0sYGpGcxH6NQbRaxq+bsV2EIOnqC1YgEwp8f4OmMG5ZDzGtL73kbqh7/+vYY0R+MgQjoJ8ymK3OvEWVsjTFscrq0xkTm753RSSRo4+6mypUA04hSUFIz2LN/clvSwImTG/jB8ux9xH9HZcValpU3goG7SU1lj34IhQZoLKYOdKl43uOjDS+ITU7sV
 qkvCIJLe
 CHzSRp0Gi897fAl9KNeNlivBYuBjkjyx4BP20/6CWvkJYI/KS2mtq2z4R7hvTa+EXts5NqCaUwtFW53Zu7WI/cXCqHZwTda/c5unerr9aDttmuUW4ILdXeH59NfO8s+04cumRvafK4Wetjgimj//172C2l4rjNm+OVBtooT/Ck8LZo2lHur5APcXwijabck2lFE0OxBYHUA9/y8Iw+AcAZ2gjvUmI5DzPwyDulFEoWUXiNG+aAsr2ciyyx7KjajBD/sY8+t36XJeBLedTCOUa9US7hcaUGew/NUT1pZNmzcTMnSft+bygz7FUI8PFy2GHi1SE4ygYBQWlQh/b85krmx1EqyFyV/5TFsORuIcDkDexQgQMI3g5EWs1/EQRuO7Ii9wsDknICFaLrETQEdfW+Me74j+pOxLk0j2AyOspX/78+H5Ncl1WlojWy72OgnuDEkJx/No7rOPJM38eLZzTBwRCLqqFpkyUywvdJfpP5FWh7ew=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 09:44:46PM +0200, Jarkko Sakkinen wrote:
> On Sat, Nov 28, 2026 at 07:55:08PM +0200, Jarkko Sakkinen wrote:
> > On Wed, Nov 25, 2026 at 12:03:08AM +0200, Jarkko Sakkinen wrote:
> > > 1. Rebased RFC v7 patches with refined LSM support and fixes to the
> > >    known issues as of today:
> > >    https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/log/?h=userland
> > > 2. SystemD patches:
> > >    https://github.com/jarkkojs/systemd/commits/userland/
> > 
> > Bubblewrap: https://github.com/jarkkojs/bubblewrap/commits/userland
> > 
> > README.md update explains all this:
> > 
> > 	When supported by the running kernel, bubblewrap opportunistically uses
> > 	userns_set_idmap() to configure user namespace ID mappings and
> > 	userland_open() with CLONE_INTO_USERLAND to populate the sandbox mount
> > 	namespace directly without pivot_root(), falling back to
> > 	/proc/<pid>/{uid_map,setgroups,gid_map} and classic namespace cloning
> > 	otherwise.
> > 
> > Podman ought to be similar wiring as SystemD so that does not have as
> > much demonstrative value (but would be equally trivial to accomplish).
> 
> README.md update for Podman:
> 
> 	On Linux kernels supporting `userns_set_idmap(2)` and
> 	`userland_open(2)`, Podman opportunistically configures user namespace
> 	ID mappings via `userns_set_idmap(2)` (falling back to
> 	`/proc/<pid>/{setgroups,uid_map,gid_map}` otherwise) and provides a
> 	built-in `userland` runtime (`--runtime=userland`, also used
> 	opportunistically for default pod infra containers with private user
> 	namespaces) that populates detached mount namespaces and spawns
> 	container processes directly via `CLONE_INTO_USERLAND` without an
> 	embryonic init process.
> 
> https://github.com/jarkkojs/podman/commits/userland/

You can clearly build an engineering practice for integration,
given that they all follow the same pattern and do not fight
with the old world.

These features clearly so signs of life so at least some of
the feasible qualities should be part of Cells at minimum.

That said, these features would WFM as they are. They cover
the job. Not perfect but at least with ~2000 LOC there's a target
fix instead having targets scattered everywhere in the kernel
tree.

Br, Jarkko

