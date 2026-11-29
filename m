Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BDCC606A326
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 02:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ej4i4k51
Received: by kanga.kvack.org (Postfix)
	id C76C36B05B2; Sat, 28 Nov 2026 21:35:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C27F56B05B3; Sat, 28 Nov 2026 21:35:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3D8D6B05B4; Sat, 28 Nov 2026 21:35:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 916F26B05B2
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:35:06 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1575CC07ED
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 02:35:06 +0000 (UTC)
X-FDA: 85486589412.01.F5A2690
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 60091180003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 02:35:04 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ej4i4k51;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795919704;
	b=22NCIM0Fn0tA54zEkanMpTxYC7X6ulLvSyauytjSZ4grI3uOsIALs1QXVQsyRKY2PBfwzS
	Qs7yI9uNmosSHXtMKWq6mh2svzzbxfsTOfeX6wpskOUfZ6lRvcSPaY1JcgnhgzeoRgmYht
	EoqnarX7LAEUH0v/46i5oV5ecF32mcU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795919704;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nDzC8u43tqpcEKQ2Gn6/nrDTslEJEfR3lqWqsn+to38=;
	b=a7EtSHGE4827Sl7mVJe6A93/8pJvovccT4yhXm0dzaTYFpQcUmeRYiZOheS6YmbhRhqHh+
	eJ++9k8T1wQh//l/dlNSFhKyhnNi7fXLcTnKq12ZF5rdcrktA8awy63+GCeljkQdkggkef
	rSAQGxHIDal1ldvU0+TA7Uto5prLgQ8=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ej4i4k51;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 434EA412B3;
	Sun, 29 Nov 2026 02:35:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6C4FE1F00896;
	Sun, 29 Nov 2026 02:35:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795919703;
	bh=nDzC8u43tqpcEKQ2Gn6/nrDTslEJEfR3lqWqsn+to38=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ej4i4k51Erj9PKlNjywTIJnoAeF2AIiVe2UlAGVz/DqJ72h1KTDk1JheEnZKUmeb/
	 zCeqx98/8MCyaPbL4Tg30MeazoBQYXOSEGLggRHDb/jdloPxgB7qLTM7UoZfwvSD9I
	 wZi2UzbBqzHdx8ulGkGy8LN5JXJc0rR5F1LsybiWfAb/U28so+T10XSJ4NLfsgo9Zj
	 w5Uc0bQt92sewfcC68B94NG2mX2gz7LTJbenpxo34RL2CU3DThIyL4eDc46Nmiklpb
	 V7U4goAZE1XTDNs/wcl2FDP7xIiYWDQTVK4rjFLMIhzZSJjl5T+G7y5+715HfMs7qd
	 Z12woedM82bww==
Date: Sun, 29 Nov 2026 04:34:59 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	Hugh Dickins <hughd@google.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>, Kees Cook <kees@kernel.org>,
	KP Singh <kpsingh@kernel.org>,
	Lennart Poettering <lennart@poettering.net>,
	Matt Bobrowski <matt@bobrowski.net>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Neal Gompa <neal@gompa.dev>, Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v8 00/29] userland: Userland containers
Message-ID: <awuPU1-MMtyDROlE@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128235808.2369970-1-jarkko@kernel.org>
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 60091180003
X-Stat-Signature: s3exuptwnngdoozxwzaoy16snd9ue5wr
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795919704-582987
X-HE-Meta: U2FsdGVkX18vn3+Bp6SeYQdWGiJpNSL0np7tRHsDSA2TdaeHMXZthrqTo45K1ltTz2EyFrdzCL8LOLyRHvToEXtcs+/607LqRKTjm1W1t55kM3AY4WJErnMqHHnna6yeakiYbiEPOAAa2eXwM3PQkIsZlxlaA0pDa1wv6OEfg70/XG/J4+bzIIJntnrTgWReAnxWVn3Lh3AY8uiwooj8/A8VL2ehnEd5BhK+bmsX2mRNacbbPJD69au4DNhSg1UNXLvs938MTbr37nKhEEXl4SEvpCvCCznAYA9SQkZvNKsUuZmw7Yg0KTD0+hbfSSH5M/JNo/l1yi6rQQrs24Ltcfbz/xxbGLHG21EilLep0sQ5tuyunK+FMtKLvQYh3p/GRH0rxOQLNoK102RPdAmK8HcTSEHiYZKTmpE4Pr/aMewUlqiaflfu7bEPenoAuZHT1ZXiu2uviFhbbjFOFSZGX9ZHZbPBLlPBb8rkR/lNywN0QTO0BGJdpCQkJ+3xONv/bjhwV74X9zKwfoBlIxBRv39I/wufw9YoAxI6G4c8/4Xo5+KID4Cs5XN1L9lfhRuSz40967Q05Th+PiR2uogZCU/183Jum6qL263KZYpEL8wIz5ITUGFCY/HpkYNVzDDtJNTMOoQSwuv7WDVyc97KFbRAW4uq4Kw4k3bZGUt/8J54bcgMyCQinfvW/PrqI3a4xdzITqwLUefxlm4D1CXIMiIhkLv7CphsVrR1dkifiP+Mzr/GfwUZltV5xZ44P6gdNUQ4PbRjJR6ncWvBX20OjNd3/HVa1/Pbswtc4ZghgHPQwBmQAWmk/ZM3y001JUgw5nlMuGjlt4Ri0Etco5EkpgUeUrQVjp0XY/1J6JsoxOaKv6bhkXs1twugI0DYefeYAeGNdWKw5kIJlLH+8GaiUs176DB1E1zYqkPiieX2YIIbW890EkkCoCGU6T1Myf12HXD+eymVypimjKBYjgh
 gLHuHP4b
 IpfmE4gDOHovK7L1Ud8CMt/CAK8LdVC/KObsRHH3O/fNA46jrOgH0fsLRPQoX+XgScrd+uE9hfkTvUZArW1iACBGNYtJ7EovbChqonIOTPgdlKcmrUWDmYAfxGl4Fk++gyNaukDxSRIqGLrrguQHPREa/TR+OtH6AD44PlH7GDR8cOgWkdYmiVkRRUleaSdOpZGcDMowIJBiBw5gchfXPkRb30QQK5t3RPizoULJ7mnXQ3n3QA7M2J/PZqoABcagirV0kCi535z+p9D04IAqW8Is266Dg526bgTDeroUEy9uLTlrJ2DslbRPelijBkL6t4mQvB+GMUWsse9TPR4CwM6vXC1ARBGD9Gc2rzRBqq8d+W32eqZbrNOyIVl0wFlgDYFyb/GcpLCZzJuaZWYAzAMZGpcA/NpZt+ZH4lp/4WGCh46FKEmvcga6jqCN94oUD/W6Qr29z8W5ogQqL2DVSfnibuHz84nmQCyXo1G8NewgszKKWFN8UcXVNnfOQX0qQOokpago0RFBvfZK40hJhG4PrwlWkm4Ip8nLY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 01:57:39AM +0200, Jarkko Sakkinen wrote:
> WIRING
> ======
> 
> Experimental userspace integrations probe userns_set_idmap() and
> userland_open() at runtime and fall back to
> /proc/<pid>/{setgroups,uid_map,gid_map} and classic namespace cloning on
> older kernels:
> 
> 1. SystemD: atomic ID mapping via userns_set_idmap(), systemd-nspawn
>    bootstrap via userland_open(), USERLAND_SHARE_NSFD,
>    MOVE_MOUNT_T_MNTNS, and clone3(CLONE_INTO_USERLAND), plus live
>    systemd-machined bind mounts and udev device hotplug.
>    https://github.com/jarkkojs/systemd/commits/userland
> 2. Bubblewrap: opportunistic userns_set_idmap() and direct sandbox mount
>    population via userland_open(), FSCONFIG_SET_USERLAND,
>    MOVE_MOUNT_T_MNTNS, and clone3(CLONE_INTO_USERLAND) without
>    pivot_root().
>    https://github.com/jarkkojs/bubblewrap/commits/userland
> 3. Podman: opportunistic userns_set_idmap() and a built-in "userland"
>    runtime (--runtime=userland, also used opportunistically for default
>    pod infra containers) backed by userland_open(), MOVE_MOUNT_T_MNTNS,
>    CLONE_INTO_USERLAND, waitid(P_USERLAND), and pidfd_send_signal().
>    https://github.com/jarkkojs/podman/commits/userland

Two important pratical consequences:

1. Userland features can be upgraded gradually across OS stack.
2. Given the self-contained nature of the syscalls, they are relatively
   easy to backport e.g., for enterprise kernels.

Br, Jarkko

