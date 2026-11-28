Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4F50606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 17:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4RKCAgd
Received: by kanga.kvack.org (Postfix)
	id A7C996B05B0; Sat, 28 Nov 2026 12:55:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2D176B05B1; Sat, 28 Nov 2026 12:55:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 91BCE6B05B2; Sat, 28 Nov 2026 12:55:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6FFF66B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 12:55:12 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C6DBE1606B1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:55:11 +0000 (UTC)
X-FDA: 85485279222.27.3F6ABB4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 3CC0640009
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:55:10 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E4RKCAgd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795888510;
	b=BGuP2w2IoHzYQqDSgCFxLR7Qp+vkj6ghf5/wY/HYjW9eAGsOaJHoEFodHL+k+2EwRtmE3H
	1x5yIDwkTJvmbemUWpIZzyAm3nfZ99vcnT+Ei3cwboYTBetnXxP0JF7TEGwE2F7XciPkS/
	4YmgFSl5O7qhGFSi8yVWNmMVN9yPMCU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795888510;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=diPCJctt28WKiNtraULbGiIzJdaRnPUyrGlCnKZMbGQ=;
	b=ylC0SG6b1KI7xv1SgNPMPiEd6K/MWqy0XRQA2skve6UVdfiaB3dOGrIRnu9aGIl9s+5TTd
	h5PWLdDXky1TR2Go7b2h/ZPGO2O6Wb7wOmnKEZVk4vcWxbuMRL8jOSWWOyurXq7ZrJp99z
	kSM9+rYsfNc2uVX7M+8tV4Oe6bDIKJw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E4RKCAgd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id E6AB960D09;
	Sat, 28 Nov 2026 17:55:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E340C1F00898;
	Sat, 28 Nov 2026 17:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795888508;
	bh=diPCJctt28WKiNtraULbGiIzJdaRnPUyrGlCnKZMbGQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E4RKCAgdvAEPsLkv1go0Ewse7BOnAd67hKljyOA1cezEp2CIKw+DZFQ4K44qMULqj
	 Klrv1XecPHZ+Ku1tRMwfOHYLjpTYMPkDbC5K6GNmcu2yRVN/M9iVeiCGGtlupgxzth
	 0oTvOGIS8MUxX1Dm5hdP2pAFGbOwPZe6DyWnLt4mcbJeyyUbL38y4XswdlFI4Tqhl+
	 h/UZIOyMhlLLkj5imqj0U35X01YbEvTM8tWcYUIL2midmsPlno+DGq+3OchTN1rema
	 LPYqELdNo/7On7s7lK35L5WGa62oWAwZtQ0wldj3B+zYllZm9DrDjDFxgBrTx3n18q
	 29zfNg2NPDmSg==
Date: Sat, 28 Nov 2026 19:55:04 +0200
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
Message-ID: <awsVeNYhLWEhZYId@kernel.org>
References: <20261122193539.3334213-1-jarkko@kernel.org>
 <awYJnFNt9kkBqj59@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awYJnFNt9kkBqj59@kernel.org>
X-Stat-Signature: bezfzxjfmh3fbdi5h8dhh9qq5kdf8jgt
X-Rspamd-Queue-Id: 3CC0640009
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795888510-254315
X-HE-Meta: U2FsdGVkX198ZmeXS5KnmeN3rYEYL6hp5zVaWyKoJLxhGad92v4TD9//c2Scmk9u4gKgZmGhP5KWQsuIeNJkN6heSt54nimGRSrQGCBz5AH6Qu67gpqPNrghWNrXKnO0ljF3RY94AAFYs60Jt1fAxgr2ynzBP3GwgPxk+2tUjcvw+xXwjSuN1tx3RMMLASBFY56Jw+2h3f3WdC5mnjTUcKuV+OrPUVOxkU5ll9+sjTQJP7fENbJ4TQ+5Yy6DZa768NFrHr/vdYOKlurZur7cAg7RvGMKcpQy3LcGjwG6Q6aB16xn/Jdm523ZZiU4v95Py1UmMXhMsYd9pGs+kAGFZ+emPNIQ4u09/Wray97ukl5emfKCHviLFJJBeM7I/jMX3/AQIy9eJ7OKXjofBNWMSODSwqHT6J16wIA3v35xf9NHRAA2Dt75qLAmQsG2f1TbxhrSo0rPPWK8wg22xWa+aXyxRO308nMnbuaKKPQRqMmuwm7BiHWtlJaJBDIYFnh6Dw/o9G/tmxg+aJIoGYcsCP0SP0jQEm9UPks7RdgY3IYM2U+uU+OuxjyS03y08LDXCD0ro49SvYeQxe6ihK95cGhvVf23FyBO/cN54OqqXXyIhY49Tn7loFIGB39QDMdeECEMr7mjiRyZE6zRuw7AoH2z5MUEWblVOSvyKpYbVRUCoewiOMT38zxIFGUVQIwPzEVGdGm8hSaI/oWkYFj6xiksSTxgaxDC8JlvYBx1xQBnt0McSf6V3hpJG2ZOJqzgMCCzNzuTPqfUDGl63BiIvJZDHhtqTLiIoyUNmI9sitwi4DJAZORt6Lzq6PcNaSKUZDovVkKMK097MOMOk67mcqRgUY1DFeBbOopD4fk9I2N9ejr/FEyUxE28SnKGUIi+r3EIcHDEl8H+g+dV0gzCPgKFwj6L5CjX28gKgwjRRNyp+4XGy4pQkaLQmLOkzJYH3049Nt/Nr/VoCOSsW7U
 l/lbFTJp
 tFTRxsJhfoXODga6S8YVE1G7ssPT7Aky7eCHjsjaMT8nJTY2RVT1dmExu96ahHvUg491vRhh1pYFrlXg57+A+WNqI7QzBWMdyghgJoJQu9xRJ/nkeof9BwLkm/6oLIBg4PGc9zflXNDDZYn4KuKtNoY8Y4pdfMkKab/JfQYjkrf4Dh2mZt0d3NIraGknWl19hWlkXF36O1iyPHIQwqqjHrx8wQ7FEZBY35MsAjX8Ro08qvhvgX7E1UMibGl8DOh2jxOOP3K5IxT1qOjQqREdQhqA82e7LhzFbWidP1YTgWnrdzt2egkCWDXbLcXyel6NXlmiMIDqGb1VWz8cRwPwQfX0eTc2VLQdLtO9W/Lw1vRRnaALfklWCwhhvQFoZlhB/IO/K0q0fi8oQ5+xMFKy88g5XT4xmhGjf2E5rCbM7v+2vomMYhyQUvmxkSW7J/vYFTu45EovSHgrqrtpJf6IMR2cKHe97PAnQn7MLBmm1NQVC9Zk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 12:03:08AM +0200, Jarkko Sakkinen wrote:
> 1. Rebased RFC v7 patches with refined LSM support and fixes to the
>    known issues as of today:
>    https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/log/?h=userland
> 2. SystemD patches:
>    https://github.com/jarkkojs/systemd/commits/userland/

Bubblewrap: https://github.com/jarkkojs/bubblewrap/commits/userland

README.md update explains all this:

	When supported by the running kernel, bubblewrap opportunistically uses
	userns_set_idmap() to configure user namespace ID mappings and
	userland_open() with CLONE_INTO_USERLAND to populate the sandbox mount
	namespace directly without pivot_root(), falling back to
	/proc/<pid>/{uid_map,setgroups,gid_map} and classic namespace cloning
	otherwise.

Podman ought to be similar wiring as SystemD so that does not have as
much demonstrative value (but would be equally trivial to accomplish).

Br, Jarkko

