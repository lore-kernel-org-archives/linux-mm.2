Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62B16606A329
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 07:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNhK8fkn
Received: by kanga.kvack.org (Postfix)
	id 311736B05B5; Mon, 30 Nov 2026 02:01:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C1DF6B05B6; Mon, 30 Nov 2026 02:01:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B0506B05B7; Mon, 30 Nov 2026 02:01:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C90FD6B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:01:37 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3308B401BD
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:01:37 +0000 (UTC)
X-FDA: 85490889834.09.A44FCB6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 700EF40013
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:01:35 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XNhK8fkn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796022095;
	b=pWqMpZ3d+ltWuz9z9KAZNhynLbaRKnew/oacXMKKI+lDICopW9p7dyBU62Nh4v8DbjuGBc
	ww2kGdVILVQvAv5Xwhgvnzcp9X4BDdjMdo+wnIRVz37bv12uR0alByZeK7/JEws6+PKiol
	hLbS9RIFnpvG6XJvyKkCYFCz/jvahcM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796022095;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ARUbyOW6oDdqHU2Am5c0RFGp7MqPYOgntEFcH1qv1Yw=;
	b=ofAJwQGl6grrq0BCC5rIwGFOW+L3XJAnTnpPAlS2wZ6E+72gcqkdcZiJePTVLP6bi3h7SP
	MPdbUjm+UNnxATTEz7znsVm4rZrI3Ov8hGnwODCpAxyH5wxN/T3jIWRtAQc1pbHWU7T54j
	eStlkUwWHFB6TYV96CJax/e+F5FUtMc=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XNhK8fkn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id E5320416C5;
	Mon, 30 Nov 2026 07:01:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 04F4D1F00897;
	Mon, 30 Nov 2026 07:01:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796022093;
	bh=ARUbyOW6oDdqHU2Am5c0RFGp7MqPYOgntEFcH1qv1Yw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XNhK8fknodkDoaWHtAWMGTItoqk+iQFMoqsmWDgo+W3ZvtiZRlxJOS7aSY/7qdynm
	 RsEkDvyrPkkni4CK0wNz6Auat3YDshdAMx3R43cJXuB/St02BDpqnqy9QQhoWpr0l4
	 XaLUwL5hhrJ6QaWObuQWTkbOHI9khxsqI/Q38nG67Atrfjbq63jENyaWWR0iv6D0X3
	 iAD9DYlFnmg4rWhKg0BKNYvJYJQ4cuWbzwt50oAYw2Vntka/bfwQWaZ1mFB2vdPy+F
	 qoslJXYaKj/1z7TGD0X8h3Y6iZAPmu8SXl7+1tpqpjEY5P3oEXmk9ATxJPDE24aEy4
	 dDuUckzaaZWHg==
Date: Mon, 30 Nov 2026 09:01:29 +0200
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
Message-ID: <aw0fSTHHo9vMYyEH@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
 <20261128235808.2369970-29-jarkko@kernel.org>
 <awzSm7-0rV-fR9bx@kernel.org>
 <awzh6QL5y30wmTHr@kernel.org>
 <aw0cgk4LT71qxZj1@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw0cgk4LT71qxZj1@kernel.org>
X-Rspamd-Queue-Id: 700EF40013
X-Stat-Signature: t6u16x9zp6jsk3tnh1cc49qffcse1icb
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796022095-289776
X-HE-Meta: U2FsdGVkX1/nmO/Vc3/yOuJR/QdUYTWWTUeC39sKEQRE6zdjzW1ZYe6BibhiMSAd6mvHDGc3YkdQiPasTV53RFxyptOkemrIDIBx3qSipda9DYufF0tWuXQiE9G39k0guX02GLk2lIA4MxdbQdP5rdFLPb+vvOCMMcv0TBQSNY/aCl+D/XKRd8Ex990/0KSL/r2kEPUgybpXBDBYVqnhXhSlxWRq31ak/sXKB/ror9iqGCShkFd5w3Xg7mimzJV0Gnwo3LDPbwrLZirk+1VW82k8ViVTDNNKEyIZDsGJ5aTFxKfhZco6+wpQphNc6C8pqpZfi4bOcHH3G8dzyPvT02dOCbnKB4PDYmYiyGCeAZh/fRyvIPzRkQX8zVrKxolVWxysb9xO8DaCVUAJPtL2xTt4XiUJ43oc8I/dei/gtuqGiuNWr0qqsCAyLCsyEzJEfFOlmRZMrEkJ7syBMa/cZFWfrnbZpaNTasPLQuFTDT4XlyL9FngRNBU53j8FJwBFbR02iZKj5N7JUpifWBtI4kM3yiGiCeVSDSJiTMf5uumM2pLRa4iUyScvVG/9ZK7aSc5ryLf17k+OJfkFQWkR7cXFxqLE3JBNJQz9hSEpBhG3DMIJCR6Rmnsm/kvOQwwKZ/3rXiz8WVEmKnI5GgO0qQhf19fNXJWzoFO4luMzto9QFvpTGUlyDM49X5MzYHeazjRbU/PFqoYpBAuveKg3R9WWT2EGdrTpMli2El/btG76SpFsT/TL5U2whFOkfcA4hSL8825pUZmXP5XcmtQ2ASPJzKQ7D4vN6v16j5qlDdKb9qAKYhaD2+x5+PpihAkLJMjU7UrSynFwUpXuD/53LDMnlqgDS7AwgpYSOYJ7S2HasWNHH6GlDrzuZqD2k0SSHK4QCkCd5Y1PSUBx4+aNNUbYDCOifxao2T9uvwJx81uiAqxtb1TMyHt5G6dwRUknpT8aJW7kwdhNSxy+S+t
 TIyZz/Bh
 Pd5LDUv7MMtK4rHhpN8EGcc01zAFR1CvBN0hJjiMz52pgf+tR7NYuGE7aDaNaMLrTP5KhAbf0UYuGzR2hHGlSQ1hLNH4msaqFr2YG6dU0vYKRpcIOexVNbjzCwN8i+UZqIIIxrLsEKYw/5btD4Mm5/sH8YQ6IJ6UGlpO+NkH+XO11VxvfC82DI6e+Wqe9USOxm2mNIBXv7jtlka3CUFwKFtP4/uZue4NZdRRrkw1/3vs9mNbeffWB7bUKTRgrLCxYc+e1Yi+U39zGmR+4RXCZs0X1P91/20Qqnu3vgDvo9xg1GOBdkJpzyyLohrlmldTD4K6ONV4ct93okCSt3kYzdypcLKTBIoTNJMWgqQkQU+7M6YyGWRa9GN7ScR0onyDO6CfZdscrCELUfjDAZNkjjyYLrPfVH9yG8nCJkcFaLwPrGATAkovs6uISYB3fe9xEC4GLfEXwmICIFSLQ0plElZPrJngz4ArTkkdAn0iz05ar/dvZ3frbqGk+SSC3UNg07tB1bkpZ99IIS+MUWCNowPsbJKJAVIMYxDeME13ggUudXSGUojPM+J8KTw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 08:49:42AM +0200, Jarkko Sakkinen wrote:
> On Mon, Nov 30, 2026 at 04:39:42AM +0200, Jarkko Sakkinen wrote:
> > On Mon, Nov 30, 2026 at 03:34:23AM +0200, Jarkko Sakkinen wrote:
> > > On Sun, Nov 29, 2026 at 01:58:07AM +0200, Jarkko Sakkinen wrote:
> > > > Verify the userland_open() control object, namespace sharing,
> > > > mount-namespace configuration, waitid(P_USERLAND), pidfd_send_signal(),
> > > > and userns_set_idmap() uAPI and security invariants across privileged,
> > > > unprivileged, SCM_RIGHTS delegation, and edge-case scenarios.
> > > > 
> > > > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> > > 
> > > 
> > > At https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd-test.git/:
> > > 
> > > 	$ make
> > > 	  make help                 Show this help
> > > 	  make list                 List available defconfigs
> > > 	  make download             Prime the download cache
> > > 	  make sdk                  Build and cache SDK toolchains
> > > 	  make configure            Force <BOARD> configuration
> > > 	  make savedefconfig        Save minimal <BOARD> defconfig
> > > 	  make linux-update-defconfig Save minimal <BOARD> kernel defconfig
> > > 	  make build                Incrementally build <BOARD> (FORCE=1 to run again)
> > > 	  make userland             Build <BOARD> with userland trees (FORCE=1 to run again)
> > > 	  make ssh                  Open an SSH session to <BOARD>
> > > 	  make burn                 Write existing image to DEVICE (does not build)
> > > 	  make clean                Remove build artifacts
> > > 	  make clean-sdk            Remove cached SDK toolchains
> > > 	  make lint                 Run linters
> > > 
> > > "userland" target builds a a hybrid ISO containing a bootc/composefs
> > > based OS build, and having Userland-patched Linux, SystemD, Bubblewrap
> > > and Podman. My kernel testing suite has developed into  a Silverblue'ish
> > > environment because I needed something like that for testing lockdown
> > > hibernate patches.
> > > 
> > > Here's virsh hosted "tpmdd_amd64.iso" built with "make userland
> > > BOARD=tpmdd_amd64" running the kselftest:
> > > 
> > > 	TAP version 13
> > > 	1..1
> > > 	kselftest: Running tests in userland
> > > 	# timeout set to 45
> > > 	# selftests: userland: test_smoke.sh
> > > 	# TAP version 13
> > > 	# 1..17
> > > 	# ok 1 UserlandUapiTest.test_cell_broadcast_kill
> > > 	# ok 2 UserlandUapiTest.test_cell_lifecycle_exec_and_hot_mount
> > > 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> > > 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> > > 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> > > 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> > > 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> > > 	# ok 4 UserlandUapiTest.test_concurrent_bootstrap
> > > 	# ok 5 UserlandUapiTest.test_create_flags
> > > 	# ok 6 UserlandUapiTest.test_get_nsfd
> > > 	# # UserlandUapiTest.test_landlock_namespace_use: Landlock not enabled
> > > 	# ok 7 UserlandUapiTest.test_landlock_namespace_use # SKIP
> > > 	# ok 8 UserlandUapiTest.test_mount_and_fsconfig_validation
> > > 	# ok 9 UserlandUapiTest.test_pivot_root_and_standalone_mntns_hot_mount
> > > 	# ok 10 UserlandUapiTest.test_proc_submount_and_nested_namespaces
> > > 	# ok 11 UserlandUapiTest.test_send_signal_and_kill_on_close
> > > 	# ok 12 UserlandUapiTest.test_setns_owner_vs_foreign
> > > 	# ok 13 UserlandUapiTest.test_share_nsfd
> > > 	# ok 14 UserlandUapiTest.test_unprivileged_without_entering_userns
> > > 	# ok 15 UserlandUapiTest.test_userns_set_idmap
> > > 	# ok 16 UserlandUapiTest.test_userns_set_idmap_delegation
> > > 	# ok 17 UserlandUapiTest.test_wait_poll_and_clone_dead
> > > 	# # 1 skipped test(s) detected. Consider enabling relevant config options to improve coverage.
> > > 	# # Totals: pass:16 fail:0 xfail:0 xpass:0 skip:1 error:0
> > > 	ok 1 selftests: userland: test_smoke.sh
> > > 	# Totals: pass:1 fail:0 xfail:0 xpass:0 skip:0 error:0
> > > 
> > > Yes, I should "CONFIG_LANDLOCK=y". It's the next thing on the list.
> > > 
> > > Generally I plan to make it model based stochastic test with seed
> > > printed at start so that failures can be replayed.
> > > 
> > > I've used model based testing lately very successfully in my Landstrip
> > > stateless parametric agent sandbox (compatible with Anthtropic's policy
> > > format): https://github.com/landstrip/landstrip
> > > 
> > > It feels like right way to go so that the syscall interface can be
> > > actually stressed.
> > 
> > It's also "crypto-ready" architecture. I.e. given that entities are
> > inspired by confidential computing workloads, there's a clean staging
> > phase, and that provides integration points for having cryptograhic
> > measurement, if that is ever wanted. Obviously, that would be still
> > non-trivial problem but architecture is doing best effort on helping
> > to resolve it.
> 
> This could be useful actually in lockdown-hibernate. It could have
> more zeroing host OS state mode as long as boostrap can decrypt
> the container after powering up back from S4.
> 
> Unconsidered idea, and partly off-topic but had to write this down
> as lockdown-hibernate is active review process.
> 
> I.e., possibly in addition to PCR 5 trampoline, it should have
> "container mode".

In container-S4-wakeup the same trampoline would be used but I'm
thinking could you only sign a critical portion of the RAM and
forget rest and wake up rest of the state from a container.

Might be a bad idea but highlights how important it would be for a
container abstraction to be relatively opaque object so that other
things like authentication and power management have also room for
consideration.

I think where the design is going wrong all the time is to consider this
as Linux namespaces feature while container is actually more like "soft
arch" and the feature that I've been doing can be imagined as "soft
kexec".

Br, Jarkko

