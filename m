Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D97BB606A331
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 19:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DD0x9DP8
Received: by kanga.kvack.org (Postfix)
	id C10A06B05B3; Sat, 28 Nov 2026 14:44:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC04E6B05B4; Sat, 28 Nov 2026 14:44:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AAFD36B05B5; Sat, 28 Nov 2026 14:44:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 71F6D6B05B3
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:44:50 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 97A9D805D4
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:44:49 +0000 (UTC)
X-FDA: 85485555498.06.525EC00
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 0275016000E
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:44:47 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DD0x9DP8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795895088;
	b=g+6nR0VOStXgMIP/gGUjIC+aKgb+1Z18H8W/AELLk6brbX1pQ9FKtq9w9PEL28eXR5NcTR
	aTifZHLsrmTF1QIll6M9BmD89DjosLBwbf+uCTnerEDVePV784wtEZxQoCWFf0ENF3mhbh
	HMlj9vL9hvFOqjzymO6YDkDkaJ4fpwU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795895088;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PKALt7hreBaU4lqITNbcBBBAe8XT8p+lC6EjmmzM5Fk=;
	b=Hzg48QNBG4wqV4DyMTvwiq4tNz2A9gwwbcZW0hVWtsk7atM02YxkUwQZBludlqeIhGrvla
	yFnejRHkKjf5W1GB2HDnHFBPF/x+pzp9fDsecglugxn2AwOS4Drw8Rzwph1iyNfklc7AWc
	nO5ZuENiyfmUc4v+sYH93PCFCjnTjk0=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DD0x9DP8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 26492609E1;
	Sat, 28 Nov 2026 19:44:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1921E1F000C1;
	Sat, 28 Nov 2026 19:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795895085;
	bh=PKALt7hreBaU4lqITNbcBBBAe8XT8p+lC6EjmmzM5Fk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DD0x9DP8aD1aAwYk/3tUsEpCwT9l4VasfqqRiBfhqkTGKxQKNGhRz8+FE1NAwPVrw
	 Uir1j+JWzO7hpvN2salBtwMXnB0wmfVPMV/oV/3GTAMYJnr2GIOYvuqcVmBHKSB8Be
	 +vyA2shTm6jAxA2qmtiS7RT7D7KwvBMUWweU3aG6WkKfh/h6h+WFld9KQujYEaV00z
	 pKmGhZ+PLZUQEWZ0ZdcQre4CSvX2rSy/HdUnwJ43ntwvdU01RWvOZgcY39WxjPU98s
	 mN2WgN5TI7ehoa1TqukkF0seLhC0ELec29C5T6rfPPDgFDfey1ewHyR6QajtE4nujU
	 6s22dQBnk5d4g==
Date: Sat, 28 Nov 2026 21:44:41 +0200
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
Message-ID: <awsvKemo8ZZQGu7e@kernel.org>
References: <20261122193539.3334213-1-jarkko@kernel.org>
 <awYJnFNt9kkBqj59@kernel.org>
 <awsVeNYhLWEhZYId@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awsVeNYhLWEhZYId@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 0275016000E
X-Stat-Signature: skngsne5rn7e7qzgyybwqmdndptr18au
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795895087-149758
X-HE-Meta: U2FsdGVkX1+MYpFQ92YPU3PYgIQBXee0VIGu99LQy4hMUzps1Bq5yAHLMxg71DIbv6HAQFOXvHhl1jo6n8/dIPvFVInkLbg1ZdOo5Akls58PDkO37B2XFj9KtG2vf1Iwait9w8zf9C1wpmxAwQk9vxITjH+0fU//u1nBWHLd0YZP34YEoUuKPL7J96xlAelLIEzcoe2ivdPt0hnnmuIO3JOQu5Ntv8V/ZoSmyDLMVQL3B1HA08QlIBNk7JmAV4btPzxjz8jS4pTTa5ueG1qiILdpErV0IsaeEbhyfdda9hKm/b04cFVihWEchWCg96L51s9TBmMuIt63xwDClgF8UNJmjUsbiVAuvDJ9AMy6Zd2zsUqco5tTglKJLQ+mwNU5ueE3XuwlXeWHLE7gz7qM4i9oMg9qlElzXLfiBxqxNYHRSaxPeuWfIqd5Nmy9xVpSAuw2CVHOqarFBvLKUAhoGJ92du2LEIJ2yxtFCm7q9ZrKATppoPHgo69jMTU9Rz4CLq4u/XpEiIq4QBQwkFE1EXEQkhAq0QR5A+ZM9rf19QaMA4uNvGS0eNDyzwDubAFG8a7hjeZ0Cw0b45rPV9HlfB0J8k+ntPrU1JmJcRxwcQQkop6GyS3G8nWOLA8WTKBzzpyJ6IKsqkJjYSzmMCoekqcxmkhWdshG9aE3urWH3kDkQqxrTkQneAlKD9HUbnMLiucMzaJ+c9a29A5UjKvuQPcsSELvnDfqvN9bOq3mGTIGc7EDeDDWFqF1QfThrmAbE/fhuAKBf49tg3ZSMWf8KTErEJHrRU9sF6ynJ3CAHbVR6rCm+BRQ/pVe9oA3dZgzGkOWiTjGlQRVz15DjHKro0Tc/DYZ5VVnCPDWfgH3UOY/ir/f8i2/WnsGUBlZu44AKrdYaR5EN15vFNRfwiJAUHU6OkbPYP23I+mi/ePT4tLExIa1vsMeY9viJYrhlhg3wFlen0CLvjFOd6O8tnb
 jGAPEEPG
 e5CJM8T3/vHDqTy3geey2sOKD4NL8qx/Fs3Z5ejQdigN3PWzLgvD9BuxXFieHwNvCmmaKCwpzJitCtdsTwrQmjqKOvV5Znm59NBl9Z41nuo+/531ztx/yK/gcXKM96W1EZiM4Hg1IF547mOhyyxEe+tCo7/4FooXKmlIS13zKKHyEMsJCsbb5jkudc0NjjyGV6VWGjaAesLxKyBpEHRyiC/gFV9aJCLF7HpsVZHeNhcC7j0NZbiw8hlMzalUOnW1/xqsYuk1xy6VeXYeWOMLbDWboZHLNPIYKrhTWQ2WE1BdasIf2IdbxR/o9NP56h5WgD45uRcw/HArCTQVoIKq5sOhEH0KLGDo0R7CI/vcQr2rlOyZlhlvS9ncEnzNqe83WmicjRAeVdQu1L6deVW2RAjqvy1difT3YP+239xN7jGiEWXw68o4jj+FemfYYzjBEaAOw3TALhr8NSfRFJBiqvbjg+FOGT2HsPohSl/5B4yDa5lE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 07:55:08PM +0200, Jarkko Sakkinen wrote:
> On Wed, Nov 25, 2026 at 12:03:08AM +0200, Jarkko Sakkinen wrote:
> > 1. Rebased RFC v7 patches with refined LSM support and fixes to the
> >    known issues as of today:
> >    https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/log/?h=userland
> > 2. SystemD patches:
> >    https://github.com/jarkkojs/systemd/commits/userland/
> 
> Bubblewrap: https://github.com/jarkkojs/bubblewrap/commits/userland
> 
> README.md update explains all this:
> 
> 	When supported by the running kernel, bubblewrap opportunistically uses
> 	userns_set_idmap() to configure user namespace ID mappings and
> 	userland_open() with CLONE_INTO_USERLAND to populate the sandbox mount
> 	namespace directly without pivot_root(), falling back to
> 	/proc/<pid>/{uid_map,setgroups,gid_map} and classic namespace cloning
> 	otherwise.
> 
> Podman ought to be similar wiring as SystemD so that does not have as
> much demonstrative value (but would be equally trivial to accomplish).

README.md update for Podman:

	On Linux kernels supporting `userns_set_idmap(2)` and
	`userland_open(2)`, Podman opportunistically configures user namespace
	ID mappings via `userns_set_idmap(2)` (falling back to
	`/proc/<pid>/{setgroups,uid_map,gid_map}` otherwise) and provides a
	built-in `userland` runtime (`--runtime=userland`, also used
	opportunistically for default pod infra containers with private user
	namespaces) that populates detached mount namespaces and spawns
	container processes directly via `CLONE_INTO_USERLAND` without an
	embryonic init process.

https://github.com/jarkkojs/podman/commits/userland/

Br, Jarkko


Br, Jarkko

