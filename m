Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0096D606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 02:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyK73D5a
Received: by kanga.kvack.org (Postfix)
	id 0A7876B05B4; Sun, 29 Nov 2026 21:39:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 051946B05B5; Sun, 29 Nov 2026 21:39:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E82496B05B6; Sun, 29 Nov 2026 21:39:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BFE746B05B4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:39:45 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4F40A1A08B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:39:45 +0000 (UTC)
X-FDA: 85490229930.29.F1976E5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 6B467C000D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:39:43 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nyK73D5a;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796006383;
	b=JJCXLtiBOxBIvl8/iUmDiQloNCxL0BGrJOYVD5dDJPTyMUCyhk3iIj3A2RfrcON5Ks+lBJ
	aFx2M+FKoU3JLQiXG1b12XwOxNB+7n13sfZgA8iVSYPZKgG0/aZ1+ZNaVXmfngwniFSw2U
	2M7/YUZSrKmAqQ5l0TkgIgwNaDDLRGk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796006383;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=a2jXwPvAVe7G5CXqyEttRbqCkWd2EXIq/viWDKUB6Pc=;
	b=XCp9LK0s//ZL7hm/isNN9B8UaptDrz3fiQYuf9vv5lM1Ee1HW9bgZ8J/WAs/9FKeM/6Tha
	XRyDpHfxHBd3MZB+ga0eWU8tznDSnCKvys4aJFGlA8C9HJpPmaB/7jPhVDZooE2vQl+idU
	UQJvdiTGwBc0W4UYfieEMBYwkVt2q48=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nyK73D5a;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 3E76D416D9;
	Mon, 30 Nov 2026 02:39:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 07A861F0089C;
	Mon, 30 Nov 2026 02:39:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796006381;
	bh=a2jXwPvAVe7G5CXqyEttRbqCkWd2EXIq/viWDKUB6Pc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nyK73D5aNTpmrlynW9orxAOIlj9xXVYGy8XEKrp4KO3I0t4WTEYpI9xtIaZdzeSih
	 5ZxIgsxM/CwfwjYNMo0U+HOcPG4P0+PQuOeYqNED61XGCM2mXoKbcySFDB6gyd8SSA
	 vUM1R+DgJqkUBe0hgKkw2f/0az8NJSAiEo/5DCYxPY5/5Hd3mrx+Dj8lwC95O3PfFL
	 sF9HjgkzyMXOVMVmQ3NBaIcgSvwFG+aFqtzlpocY6DXuVUqKZ9X1C5ghnVgE7AUwtd
	 VRTM4ud8ZIZHy3Pv5vtgGwsAE/Aw1x0HLS5/ylgpgYqIbpredR7qD5V+JrDhuIy1Ur
	 DdHQWpjWMIsww==
Date: Mon, 30 Nov 2026 04:39:37 +0200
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
Subject: Re: [RFC PATCH v8 28/29] selftests/userland: Add userland test suite
Message-ID: <awzh6QL5y30wmTHr@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
 <20261128235808.2369970-29-jarkko@kernel.org>
 <awzSm7-0rV-fR9bx@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awzSm7-0rV-fR9bx@kernel.org>
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 6B467C000D
X-Stat-Signature: fiyx63en7e11sj7ksoobowfm3peohy6r
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796006383-660202
X-HE-Meta: U2FsdGVkX1+tnUSWjeIC2W0YZisc9wUcQHr5w5P4Y/U19KhVzOGHh8CuUcJ+H0k4BzfRCkL/m821glTDc46TBpo0VDvJWLc9PoGW5NwcIHQKeQGEgFKuEVRylBYthwyvswzwicci5QMhSrfSqNYzHuwPIYQDy3/UmDqQMZ8RPBfHsSDcKGOELbHh0swb5gLZgmij9j4sWr86u18MgmPh93husuLuki/w98DWtSiwrtdr2ldYlZUvprVFzYt12saDSNKs6NZSQfnrGgs9z0sjuxejZQbhI44fD5zLPT7wNb808IHQjwc2Uc/QEh5dbMsjHDMGIGOEbZP31Kfr9fYMXUujHACyqlCQLOdYXp0Q80VkdmIvqM6KGFyvnZM+d4PIWZ71AOflGtqat8ijizDdThGLstvMYdgrf7cAapBJoyR7IFGwlJr1Xu9oKTnGFaKv+lxjgwlFMa5i/vI0VllAsJOl+HytxDkeOj1/VQcYpoPdjlbgFWno1ONdaTZKyUgMUQVfzfxxA8EoiW8+lEIsqpnyrzXK+LPwURW0pyp7NepvXwzGxfG6Eb+QZVKX9aF4pJ++B1DB3TGBu+H+OACSwTDS07d8zqjqT39DY82ee/jkAwhQvDB/XX83y1N4JwF1NAG8tv6JWx8XM8Jih7rAPCQyq348iturGbyaZnaKHSuzSRiqQPRP83h/Fe+H+KZsvvAg2/ShpDLC665Qx+1+wgDX95PAFCIoXFJfNdOL1WumL6FqhZkYEaPAtbadQBqUSUaj7Gkbc6HAJrQ9Q40qMkoXtZuUKzwWOPA+ADtiNCeOf2DWW3K1XuRqrUbAli6Ujp04lZiQwYciHaf1syMZWjlCDfoE0CpGqmbgGF/gDcnCEkWgSvqLyEu5quZNNP7d+9AFmSvbAvXAqapht5svk2Pv6RzKtXNtiVI8gxxXU2HSO4Er3q2A8BDTFXFxLjBEYDR35Ft904EJJK9x5fj
 rxxZokkS
 D1NZsm4smCURdWizGzTZesNbuHf5Gb3gWuro99wJ5UN7Kvg0ok2C629RMQRM+B59NhCGv5W9dP4yql09l/+tebO+6rdXWhzifItWO2oq+m5RFwcbowRtJP1xhXDpKc10E6mktQRHL+/9S14+ATheMSQBkULwM/AYcdO8UIMSO0NyjDxQJ+rdwdbIjr0YVpaAJfsbZvylYMGPPmH+4N/frr38gcOxsJ6aXMHXrxO+S0QsMJkKJa1HTkL5M9OgGg+VNUImwjQHTYCcNgiK4UlYRd9z5qYQ9rgHRXd5Mn4NASgXrosp2OKmnfqcstMHRFxdkXQs3g8qIDtMnD5r6cSF0AAg4PTMSjdySeCN4fxeFp4MEFu3UNK6A5F82iA+G8qlvIdNoaWaO40RkI9fykNpRGtiEWpBWoH9S7YsiJ6sOGqkyv+z29Vfj/qig6ZhQ774FlFvlSmTJz2mmEPKMb7DCBYMBP9YlriYC3+qey/QPI4tSvf/joXcyqIXUGb7hdtsD1HspCsNDmiDOBG/5ffVJW9wXqujLv9NhXUZFKaJsWwEONdsM0ACVTB2pjQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 03:34:23AM +0200, Jarkko Sakkinen wrote:
> On Sun, Nov 29, 2026 at 01:58:07AM +0200, Jarkko Sakkinen wrote:
> > Verify the userland_open() control object, namespace sharing,
> > mount-namespace configuration, waitid(P_USERLAND), pidfd_send_signal(),
> > and userns_set_idmap() uAPI and security invariants across privileged,
> > unprivileged, SCM_RIGHTS delegation, and edge-case scenarios.
> > 
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> 
> 
> At https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd-test.git/:
> 
> 	$ make
> 	  make help                 Show this help
> 	  make list                 List available defconfigs
> 	  make download             Prime the download cache
> 	  make sdk                  Build and cache SDK toolchains
> 	  make configure            Force <BOARD> configuration
> 	  make savedefconfig        Save minimal <BOARD> defconfig
> 	  make linux-update-defconfig Save minimal <BOARD> kernel defconfig
> 	  make build                Incrementally build <BOARD> (FORCE=1 to run again)
> 	  make userland             Build <BOARD> with userland trees (FORCE=1 to run again)
> 	  make ssh                  Open an SSH session to <BOARD>
> 	  make burn                 Write existing image to DEVICE (does not build)
> 	  make clean                Remove build artifacts
> 	  make clean-sdk            Remove cached SDK toolchains
> 	  make lint                 Run linters
> 
> "userland" target builds a a hybrid ISO containing a bootc/composefs
> based OS build, and having Userland-patched Linux, SystemD, Bubblewrap
> and Podman. My kernel testing suite has developed into  a Silverblue'ish
> environment because I needed something like that for testing lockdown
> hibernate patches.
> 
> Here's virsh hosted "tpmdd_amd64.iso" built with "make userland
> BOARD=tpmdd_amd64" running the kselftest:
> 
> 	TAP version 13
> 	1..1
> 	kselftest: Running tests in userland
> 	# timeout set to 45
> 	# selftests: userland: test_smoke.sh
> 	# TAP version 13
> 	# 1..17
> 	# ok 1 UserlandUapiTest.test_cell_broadcast_kill
> 	# ok 2 UserlandUapiTest.test_cell_lifecycle_exec_and_hot_mount
> 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> 	# ok 4 UserlandUapiTest.test_concurrent_bootstrap
> 	# ok 5 UserlandUapiTest.test_create_flags
> 	# ok 6 UserlandUapiTest.test_get_nsfd
> 	# # UserlandUapiTest.test_landlock_namespace_use: Landlock not enabled
> 	# ok 7 UserlandUapiTest.test_landlock_namespace_use # SKIP
> 	# ok 8 UserlandUapiTest.test_mount_and_fsconfig_validation
> 	# ok 9 UserlandUapiTest.test_pivot_root_and_standalone_mntns_hot_mount
> 	# ok 10 UserlandUapiTest.test_proc_submount_and_nested_namespaces
> 	# ok 11 UserlandUapiTest.test_send_signal_and_kill_on_close
> 	# ok 12 UserlandUapiTest.test_setns_owner_vs_foreign
> 	# ok 13 UserlandUapiTest.test_share_nsfd
> 	# ok 14 UserlandUapiTest.test_unprivileged_without_entering_userns
> 	# ok 15 UserlandUapiTest.test_userns_set_idmap
> 	# ok 16 UserlandUapiTest.test_userns_set_idmap_delegation
> 	# ok 17 UserlandUapiTest.test_wait_poll_and_clone_dead
> 	# # 1 skipped test(s) detected. Consider enabling relevant config options to improve coverage.
> 	# # Totals: pass:16 fail:0 xfail:0 xpass:0 skip:1 error:0
> 	ok 1 selftests: userland: test_smoke.sh
> 	# Totals: pass:1 fail:0 xfail:0 xpass:0 skip:0 error:0
> 
> Yes, I should "CONFIG_LANDLOCK=y". It's the next thing on the list.
> 
> Generally I plan to make it model based stochastic test with seed
> printed at start so that failures can be replayed.
> 
> I've used model based testing lately very successfully in my Landstrip
> stateless parametric agent sandbox (compatible with Anthtropic's policy
> format): https://github.com/landstrip/landstrip
> 
> It feels like right way to go so that the syscall interface can be
> actually stressed.

It's also "crypto-ready" architecture. I.e. given that entities are
inspired by confidential computing workloads, there's a clean staging
phase, and that provides integration points for having cryptograhic
measurement, if that is ever wanted. Obviously, that would be still
non-trivial problem but architecture is doing best effort on helping
to resolve it.

Br, Jarkko

