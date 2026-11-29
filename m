Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2A79606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 03:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZeDNjA40
Received: by kanga.kvack.org (Postfix)
	id 9A5E86B05B0; Sat, 28 Nov 2026 22:38:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 97D126B05B1; Sat, 28 Nov 2026 22:38:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 86C926B05B2; Sat, 28 Nov 2026 22:38:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1FB1D6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:38:31 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 97F80A07EB
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 03:38:30 +0000 (UTC)
X-FDA: 85486749180.24.66BF0C5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id F3ED0A0005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 03:38:28 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZeDNjA40;
	spf=pass (imf15.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795923509;
	b=OztsK72fnkdDTxVsFb9Cmgfquq+Tyvq2Y7CL5Y9TxcdTwLfy8+VjjoCab97mFooC6kWCw4
	GuMD9RdULFLX0aMYgin/fv0m7F+TJ5x3kQJ5BU5nuXHjjTTTweQMOmXAhma8ooYfRKeeBu
	DwhNjezyGqNh8rc0kv47lgwOUZ6aUOw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795923509;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zsNGD1+N8rKRMiXjPHpc5OAXKVMzhLv7AHYUWBEXymc=;
	b=Gui0vw073OXcBMSOp78O8CDV9d/vQceHBPCU88IEjJQ5dkFBdKTUdUy5MWZuSkAYZvblVK
	wOOWLVnw0uEN9DN//u+1Xeocy6Py9+Xpkw2ZWThPttsihQPy/YscIi+QsrHVTvUxsCq9oG
	Z2SwkGVw8NvyfFaGp/+c2ZZNgHlgeMQ=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZeDNjA40;
	spf=pass (imf15.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 0921560254;
	Sun, 29 Nov 2026 03:38:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0AFBB1F00897;
	Sun, 29 Nov 2026 03:38:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795923507;
	bh=zsNGD1+N8rKRMiXjPHpc5OAXKVMzhLv7AHYUWBEXymc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZeDNjA40/XSmfaRQ1pD5adwgES5Qd5kp3TE8i9exVFueuzL24sSapJiRU6I4YMhWZ
	 XQBmpNJTucvRboka+1nnzNLHCkfa5gZuCr0hPFoUk1FzAj8qn6o+B05tfvUCWOJXXa
	 KKvnuT9fPu1m9u1vyx1fN7Wvq/ysBiQA0MzE5ioXqWN6GBM5DzS3L2YXLFIg0RhJpL
	 r9WC1OL9dbfEzcugYJoJXCJYSJ/oXuMDMc8EwCt4mfGVS2l7/f+nAWwb01p4C1JvC7
	 cEyp2KCLv06S8/1WH9a5/aFJqxwaRHISmVYlTvZZKc5jqkf8Nq8ouyWRxLbpEzLGcX
	 n9xNq6r1+1NCw==
Date: Sun, 29 Nov 2026 05:38:23 +0200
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
Message-ID: <awueLxbxjAW3Trqn@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
 <awuPU1-MMtyDROlE@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awuPU1-MMtyDROlE@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: F3ED0A0005
X-Stat-Signature: 5uwkr1gbacp5s716oc568irejk1giatq
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795923508-545361
X-HE-Meta: U2FsdGVkX1/QfM0E3K7rgKBxNGbMM++FuzxUNNftjNoukTEaXamgD//UOOiYwsdnlbXjC+T0py0Feoc1/NWOw7u47L6Nv0C3R3aCT7C00vDRB+C+hfMghp0uxS/zRa3E0D5l0L68Swj2ARSZYbseuP41mpBT8rfxIH6BL8qwz+whXtha1OZUvMLjyCgEHtuTzlo6kwDImBnWdxiJThD9vv3MUj3zxhDXe5renR2hWuWOHY9+SAtlqR0JuQ0oOG/uJDw57wnkz11V7ToD9fpKRfkiIvoF0gGmb+3Fg5KsywoYp5BmSg2bgVsd4aeEdUcGNPHnKismMBd9tpp55kYMuDw9hxPpTxNrRU5TceliBj/VUjgoYP5Yc6mfl59F0Du4yCK5D/NkScTil4U558apmLsQ8q/umANwUTTwahPrOrTIu55Zq0A8snqOREJ214lm1KML86mF0ahBkWBoVf8/qS2oCGlbErNCJ12xUSuiKW7X6o5WWWcIcVPsgaMJZAXBUCthu/+D70bzDA4daqOJQzSgQfYhmoJKudq8IL6YtRXizutKML5SeQULLErUaERWawgzDQ5C7NXjwc4/BjV/2PSUfVyT7XCpqwRdnDcwbm3VaIvHINow5xt4LymyEeBDc9eYpEMqH1JcDFgr8xmhhN+sm2egE7vHONOGapp1XotFtfAbkkxWCJ0OEf/z5oT/yt8506O/sbxLl1QTMyD32xlzwdj9h2PmB2oJ4HDNUyJDUtYJ83Z0vi0fhOPdjH1xAz8fAJDj8jafRlZjeaVKiPZmaTxYCcaW1pJh2zVeRDJ/uTEqOxB345ZCe6ENnr08RGVSeZPtnlP/sT3VlHH/Fodkxcn0SRYEn0FEWY8Z0KZCu3+/dVKv6qH+w0zqhJsULNanViBDON3LMH7KRzsEPsBhoiNTg2r0prfxfztg+gOPRStkD++2t1KZs1g+ricybUicBdzeQZly0KQ0Kv/
 8dLtWs7Q
 8+C0bYmYiitIMrhNWMH9QY+3afKfQsxNoUzX4y1N3qxAnisY3KZlZpYWPOPfjzyztJjHdigOs2NNR6sKm0sBxZ/cjE1UYt7yycqcpB0tP1KM7X2oFac3vuXLuM5QBxv25xU0a+AsjiCP37BZNt8hmD8EBHA/t9ZtCkGuncCqj2JO5S3J4MBZwsEZo2/SToeM5xTM/mjhoUSQfSf+CJiJ1KsBcv8ZSzUHOYEzAFTWY33y018sCCLcMBFfP62+Zh+V6IjU1EMZCUFmZ0bWb2Klfo76IxtqWC+T9yC1rkJupBgnjt5nYM8YOqnVDd2Ka07DfN0ERONTZ3HQEhPFBy1aboviodYXbTVrxWpsmhAsLmd71y1ILZRqhu8Z0JHPBfoPNZ2UFPsCZ2f7/JWHmJS1wrchcovO5XQoAEIXa3s3fFGOCnmBrNxANiy9XnYlniZobHIVDyVAfK/C04n5lCR+8dotr/26HbuHOkxSjrKv9bNbHnfCJzbzxHfLAvmriOtGPtdHFqr2CPmR0a92BOOV2QW3oyqDiReGl7Rwb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 04:35:03AM +0200, Jarkko Sakkinen wrote:
> On Sun, Nov 29, 2026 at 01:57:39AM +0200, Jarkko Sakkinen wrote:
> > WIRING
> > ======
> > 
> > Experimental userspace integrations probe userns_set_idmap() and
> > userland_open() at runtime and fall back to
> > /proc/<pid>/{setgroups,uid_map,gid_map} and classic namespace cloning on
> > older kernels:
> > 
> > 1. SystemD: atomic ID mapping via userns_set_idmap(), systemd-nspawn
> >    bootstrap via userland_open(), USERLAND_SHARE_NSFD,
> >    MOVE_MOUNT_T_MNTNS, and clone3(CLONE_INTO_USERLAND), plus live
> >    systemd-machined bind mounts and udev device hotplug.
> >    https://github.com/jarkkojs/systemd/commits/userland
> > 2. Bubblewrap: opportunistic userns_set_idmap() and direct sandbox mount
> >    population via userland_open(), FSCONFIG_SET_USERLAND,
> >    MOVE_MOUNT_T_MNTNS, and clone3(CLONE_INTO_USERLAND) without
> >    pivot_root().
> >    https://github.com/jarkkojs/bubblewrap/commits/userland
> > 3. Podman: opportunistic userns_set_idmap() and a built-in "userland"
> >    runtime (--runtime=userland, also used opportunistically for default
> >    pod infra containers) backed by userland_open(), MOVE_MOUNT_T_MNTNS,
> >    CLONE_INTO_USERLAND, waitid(P_USERLAND), and pidfd_send_signal().
> >    https://github.com/jarkkojs/podman/commits/userland
> 
> Two important pratical consequences:
> 
> 1. Userland features can be upgraded gradually across OS stack.
> 2. Given the self-contained nature of the syscalls, they are relatively
>    easy to backport e.g., for enterprise kernels.

Also, container upgrades work naturally with this scheme as old and
new versions can hang to their own userland fd's, and there's proper
staging before the live state.

This type of extreme fluidity made me like David's approach and makes
me like this even more given vast improvement over that already great
groundwork.

Br, Jarkko

