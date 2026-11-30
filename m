Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FDD6606A32A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 01:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fW90xlaV
Received: by kanga.kvack.org (Postfix)
	id 0D1DB6B05B0; Sun, 29 Nov 2026 20:34:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0344D6B05B1; Sun, 29 Nov 2026 20:34:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E3D6A6B05B3; Sun, 29 Nov 2026 20:34:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B69D16B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:34:26 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 09D181A08A1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:34:26 +0000 (UTC)
X-FDA: 85490065332.08.2F3D121
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 5EB6C80007
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:34:24 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fW90xlaV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796002464;
	b=ENZ1ik2thUN5tFmcvMuSfcOl/eb+BIMsHqhGU03L54lVeMcHovwpz87n/BAuOWOqU32z4i
	LDGUvm/vdvSVNmZxIAFVGL9F7TiAwq0Si0jhq361DVUj/lMWbed1Pzrfen/cs4SAbn9IJz
	UVxvJFy5f+S9brOCl4IzVoWcFEb0J4M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796002464;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8XDQRKofvYnIuzDE9r6+QPnl1uR379mj6LaRdV3Et1s=;
	b=rSWtCm8GSUjVt+ylOrylXuQxuVEr2pvO+MbifGWL3W3m/PYvMuiQYBOhKPzDIolMxrx+LT
	uIzSG/RHbAk9YSDwVNCEf077Nw+sLe+AcVFnO8GKBcwOMtvVEa7HCq7cgkRhJBfRjSmaOh
	GzYcSDbIM6p53JT+RYmpB5qmxtlR8cQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fW90xlaV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 4668240345;
	Mon, 30 Nov 2026 01:34:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6A6641F000C1;
	Mon, 30 Nov 2026 01:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796002463;
	bh=8XDQRKofvYnIuzDE9r6+QPnl1uR379mj6LaRdV3Et1s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fW90xlaVyN+rXlamS4dWQmJb3odi0cL+rHTqlnEuVGfm8T5OSH31bbfAgRhU3Cf+t
	 MQQT0RV5Rk2DogNVLEnRcvLXU16s1JKVLC+DF1L1twvNhjnyYzzZDo1qcTxV4ROC/3
	 3VSuvDWo7FKWilqS00Ys2oE1i+gFpH3nk4c+oQ2qkWrph8S9LvZl8kDNLJXTAjjS/d
	 8XkB3kJOtHyhtvEep5t8rY55QcW1NEG7mOV4VTnIWik0v19XHvT7H6yDEXTpWwFjHI
	 lrtHFPCJH7Slz4bJML0uRMWUbTtlQbfw0niVWs1gNCk0pupZI0FnrM0/w6p+67ILbW
	 3wJlQQaw1etzA==
Date: Mon, 30 Nov 2026 03:34:19 +0200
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
Message-ID: <awzSm7-0rV-fR9bx@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
 <20261128235808.2369970-29-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128235808.2369970-29-jarkko@kernel.org>
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 5EB6C80007
X-Stat-Signature: rnig8i68tkdo7j7eg9ejorwxus1tucrj
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796002464-731335
X-HE-Meta: U2FsdGVkX19MJVwXfiftEhJW6UFw5Rr+8ZWM//OP1/2Mvn5Z4zxG+idrbG6RpBG3o8Of5VQDon30j4y8GqcfZ+aB7/joxemfMmufYWb9F9KJ4ulVYCBl0tElhutXi0Gw4adqoyxD5a/L6nkrlXqzKZ1vO8mm62Q/TAn9Cpf9p5krff+NE7lE+uMmZXcEPLdn445iO0JDBw5wtzI+QtMQjGzcRMiil8jM9+OYAr18P7r84dmlvhH6f8BUeuRWlG+zy7Qe9A0MXOmI8DAYmyVW0yvTKVq8NcwLErvvgOUK/gVxCbxhSJDioaYBTzuMwe7WKSK/vSsjrSaBTNBfQcKAStYaObkNV3q6mdIbe+M4u2TDgJSzIADTzuTc3nfVsg5EqJor95YmjRoGXogpIYMgJM9tAaID3QIun8xWa7ST0mSUpTJZf91cvYLgzsXJ4+y1KY17/5bpgHXW698lH2ypZcRXqmFBrpY40lx+iS4jgpenE5iyPI9n8BzHkJzNJE5GTj3qBQ9rKBWVIvNXSl8ShaVi0tOn3X9wQtFPO3Alf2fP0iT1XjZi/0ILh9Wvhx7+PMUigDiAFc50JGBaIHdSbr9BuCjkE/KCe5qjPktwmnmUzlDS5/gCjsnW8JRbJrGgINEXzxGRNdHoRE7mcbYIYvlmcIfaLT36B8E3IFhR1esktLJhJrWIfxctF+NfayeI0xA3+AeTMPRkhIRY1RBAfAacJpasJMujLqgf0xosPbCqEtpvmwg36wApBcFn0gQFA3Ax7KKkvFCrWck6HK5ID/9RGNVsH154XF+tfmDhLSMad2cc4drQGrOxw6vpked7Zwb9MjjMizMiwHjAn5brHB/mN3dYAnLmDP3cbMEt9euN/DQI7EoXR9FtS59Ub4sU240UKsa1/qc4av1K4FWm/lgp4E8oYHOibC0gXZm0/f9Oalaim+7wX0DFzLNn6BlQPmlgVjVrZRaDTIz9olP
 56IONbPx
 hEazC64P4FalNg2o0EIu3+VL1ODMtU1WZGVZrImGiDWkLozgS6UdZlFjXklxOpmNAEWR3p4RPYxzaG0+Qz/20I3YKvxBAcN4Ms2W/boExiWx3dqp1vVZLgS9ExlkrMqQKtmH3+9ssQWgeiRfDeFVYodMBhpYlatyjF6KnGdv2uFoBP0J9Z7q57z22JrB7tAzt3AEcM2Uoi3Vh6AHpWOzNy7d5RV3BM9NgeAlPnKbHsjWBmWudrdk/6xRygthOeD/a6fw1XJJBV+ARfgQgr/ucNh/2Fo05c6/1MimTzUl1jR4YLRRjQtDXIB+EFDVtaoz8hXEc9XPeX5XBrLdei/jrlvEZyPOuTBjDM765sG7R26xBT+tqgu2071RKlOg+uYKCGiowBpFfK+VxaZSkT6GQ9M1Apbwp/NO7dgPlQCalG+WhtYmm9sDyHMq70Bz3KTh4+h4ZszPSP7XN/fJMJcCl8rAGNEKTTye2sX72zAZU6Zgjj4AppYzmGJojkSf0kXKIIsKswOoeIt+lYb9fwc0/7jTwLP1wr4rF7WpUZFzgwBsMDJR3KxbPBlHIXw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 01:58:07AM +0200, Jarkko Sakkinen wrote:
> Verify the userland_open() control object, namespace sharing,
> mount-namespace configuration, waitid(P_USERLAND), pidfd_send_signal(),
> and userns_set_idmap() uAPI and security invariants across privileged,
> unprivileged, SCM_RIGHTS delegation, and edge-case scenarios.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>


At https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd-test.git/:

	$ make
	  make help                 Show this help
	  make list                 List available defconfigs
	  make download             Prime the download cache
	  make sdk                  Build and cache SDK toolchains
	  make configure            Force <BOARD> configuration
	  make savedefconfig        Save minimal <BOARD> defconfig
	  make linux-update-defconfig Save minimal <BOARD> kernel defconfig
	  make build                Incrementally build <BOARD> (FORCE=1 to run again)
	  make userland             Build <BOARD> with userland trees (FORCE=1 to run again)
	  make ssh                  Open an SSH session to <BOARD>
	  make burn                 Write existing image to DEVICE (does not build)
	  make clean                Remove build artifacts
	  make clean-sdk            Remove cached SDK toolchains
	  make lint                 Run linters

"userland" target builds a a hybrid ISO containing a bootc/composefs
based OS build, and having Userland-patched Linux, SystemD, Bubblewrap
and Podman. My kernel testing suite has developed into  a Silverblue'ish
environment because I needed something like that for testing lockdown
hibernate patches.

Here's virsh hosted "tpmdd_amd64.iso" built with "make userland
BOARD=tpmdd_amd64" running the kselftest:

	TAP version 13
	1..1
	kselftest: Running tests in userland
	# timeout set to 45
	# selftests: userland: test_smoke.sh
	# TAP version 13
	# 1..17
	# ok 1 UserlandUapiTest.test_cell_broadcast_kill
	# ok 2 UserlandUapiTest.test_cell_lifecycle_exec_and_hot_mount
	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
	# ok 4 UserlandUapiTest.test_concurrent_bootstrap
	# ok 5 UserlandUapiTest.test_create_flags
	# ok 6 UserlandUapiTest.test_get_nsfd
	# # UserlandUapiTest.test_landlock_namespace_use: Landlock not enabled
	# ok 7 UserlandUapiTest.test_landlock_namespace_use # SKIP
	# ok 8 UserlandUapiTest.test_mount_and_fsconfig_validation
	# ok 9 UserlandUapiTest.test_pivot_root_and_standalone_mntns_hot_mount
	# ok 10 UserlandUapiTest.test_proc_submount_and_nested_namespaces
	# ok 11 UserlandUapiTest.test_send_signal_and_kill_on_close
	# ok 12 UserlandUapiTest.test_setns_owner_vs_foreign
	# ok 13 UserlandUapiTest.test_share_nsfd
	# ok 14 UserlandUapiTest.test_unprivileged_without_entering_userns
	# ok 15 UserlandUapiTest.test_userns_set_idmap
	# ok 16 UserlandUapiTest.test_userns_set_idmap_delegation
	# ok 17 UserlandUapiTest.test_wait_poll_and_clone_dead
	# # 1 skipped test(s) detected. Consider enabling relevant config options to improve coverage.
	# # Totals: pass:16 fail:0 xfail:0 xpass:0 skip:1 error:0
	ok 1 selftests: userland: test_smoke.sh
	# Totals: pass:1 fail:0 xfail:0 xpass:0 skip:0 error:0

Yes, I should "CONFIG_LANDLOCK=y". It's the next thing on the list.

Generally I plan to make it model based stochastic test with seed
printed at start so that failures can be replayed.

I've used model based testing lately very successfully in my Landstrip
stateless parametric agent sandbox (compatible with Anthtropic's policy
format): https://github.com/landstrip/landstrip

It feels like right way to go so that the syscall interface can be
actually stressed.

Br, Jarkko

