Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02A56606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 12:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VS0txXep
Received: by kanga.kvack.org (Postfix)
	id C87C36B05B2; Sat, 19 Dec 2026 07:53:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C39AF6B05B3; Sat, 19 Dec 2026 07:53:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B28BF6B05B4; Sat, 19 Dec 2026 07:53:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 89A316B05B2
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 07:53:13 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BD108140D0E
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:53:12 +0000 (UTC)
X-FDA: 85560723024.24.B2405B4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 14A71A000B
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 12:53:10 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VS0txXep;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797684791;
	b=TCJK6rJLcf92SwSOz/U/y23niQlqiSmadz/b+AztuAHYx0ulgIDurQ2iviGvB7iD/t06Sq
	ed/6m9uQGUBWt3kaupNqdWzTAN8W2k2hUJPaMew7D4wE0s6tTN+GUOC2vWhX6UWc5hFGS9
	L+vcZ9/bRTuH3eLOga8t9Qjm9ubZpso=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797684791;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WYb9UrxaSeKuBkvj6LmKZnbflMdl1qMCZ2pfvSXvlSQ=;
	b=v552P36sDtve+JrOuBbucBS3UOQnVUmIwxfRMpVprmlQ1KDvVTRvxnFTYA8qPlxvKnB2JE
	yzIAcuEEk0S+lLoVKVM9MHCQKoJXJ/7LrxG2/tA2QdmbcKH3gIMFxDZuErxYRXTVkD4XGB
	IXRar3Qkc4ZR5qn56Jkv/JXcaVMl9uk=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VS0txXep;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6B40C41AE9;
	Sat, 19 Dec 2026 12:53:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B48F1F000D9;
	Sat, 19 Dec 2026 12:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684789;
	bh=WYb9UrxaSeKuBkvj6LmKZnbflMdl1qMCZ2pfvSXvlSQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VS0txXeprIRBQE8xexREjC/PiM0Z0NZSYFEaOOCJ1h5kV6mEyY0uvV00+STgiRNsf
	 2CfeAUH8nf39KzepmiU+vhdxOQ3gqSZJfzfYJI4MTSolB9bfDIkPbc4emjDluuuKgJ
	 S5tGcsOB19mNcwWgUjszb/HP24QC17arP5hslfkMyCbPxQSoqK6JAzKuUZnrcva2J1
	 JD+lKCnkP7QsdezswGzwqCakLUfiF5KPoJY84ip/65o/r6Mc7VX9Rlmp9Lyume6to3
	 2CUXioh/g8hDEBVwvsRgEmuW9vy5/Foo9VOcCuugqScEsn4/l/D3ley/End/zuVLYH
	 I1GI36J46KsNQ==
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>,
	"Linus Torvalds" <torvalds@linux-foundation.org>,
	"Jeff Layton" <jlayton@kernel.org>,
	"Chris Mason" <mason@kernel.org>,
	"Josef Bacik" <josef@toxicpanda.com>,
	"David Hildenbrand" <david@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	"Alexander Viro" <viro@zeniv.linux.org.uk>,
	"Jan Kara" <jack@suse.cz>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	"Jens Axboe" <axboe@kernel.dk>,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 01/83] net/smc: don't look at the buffers of a connection that was freed
Date: Sat, 19 Dec 2026 13:52:49 +0100
Message-ID: <20261219-bambus-skalpell-tauschen-e2b0bfb827f1@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278552@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-1-363587629cf2@kernel.org> <sashiko-outbox-278552@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=353; i=brauner@kernel.org; h=from:subject:message-id; bh=WYb9UrxaSeKuBkvj6LmKZnbflMdl1qMCZ2pfvSXvlSQ=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJn4rCrg7RnORpI3laAUHIFZeWZW/tT/H+D0bF zh5NTZuMGKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayZ+KwAKCRCOsFbVPuyx LcIUEAC7aRFnNwmvEatg2JafpLGLJMraGyGhAp2DtJI7MWF4RV09Ey5r8/biHDmp6IR4SHR6z9x PNeyJMav3U1cBclVwWXs9qpdIXe7GZGAXuGIS+zasbeI/1NX/nOmdftyYGlm60d4tBnsxVmS/Se Tj9lQk4PKzdvOVWGoBYPTQRypK0rspyd4djoCoU56rsiwkGP8llwmbnuQ/J+0k0pDjUbGxUPH8i m97xnuOppxi1o/7R+Gs0dtvidnJ0Gsy/EQAN9uaVanjzsUbhYpso92M5dHxUR/PmCCbLmajqcLR +CoRDrttQArX1n5GFm8SztMy3bcyqKZWkHlcYWH7HZ/aFo3P7nMHOB7l3LINnEWlnDFK9yGmHjB hqwmmT6MhMZE1VfDA2mqF4ct0sgXeN6zrybZQmJUqH937nfLFYjBxO+47y0nr2TehjgbWWwkqvo O8GFHSPdWJF2ME1SkfhBcWHWxvRsjsi2w+RMyT12LCClt1HcGknEseZnTZVA3OBX3yZybba+eZD Jp7b1pZsc3G7NyPnMDKpCfaC951+u6EYKX3pCSV861k/1cgkLRfagLCjvzeF4mCo2d/hX5qx1Uv APqkj5D0rsIZaP7j1I8mRP3Q6aMhhYVVTLCukbR5ROH9IlkO2/mwM/s3q3FdJFSFUF9neYGacZV NQr
 Rkc79ERI
 JarA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 14A71A000B
X-Stat-Signature: hkbqehpqzsuc6936tm4x5893oadpqkpy
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797684790-14840
X-HE-Meta: U2FsdGVkX1/RwNKcVYOt1/dIYAPdW2muHS5228rpSVfkYwwts51RWsxaA/sT8ocOho1/XS/D21ZdGTnYeVGF2AKw2jZx8CIB+2ZZm9vmwMnYqLVPfzfPVrB8NPh3D8kY8WrHlAVb+cHGUgV5LJKY/p1KBDoB5yEVM0ZgOEXFsVXlgYpm7YpkW3yvt4Mc9fRS1BZV98TjPm4fFCpALeREt00zIDjQVgFVbxVUiPLJzHnnh8HlHcsZAxSsCY96xznttLSNQLVcsoH6YsLhh797IvHeJgdQobgEmtUtP1/jtoRmYJnRReWYkKUh7zu5/RyOUXNX8zanOF9by1tvqYDccuOAR+AbNSZgPJCVDy9/4RJvLQbJdBESrlOlJ0dJQSxkHaJtzyA3eJpm7SdH4wXojIvRTpfnhlB2u1Y8vIVEx252gRZW/Azgb15Yju20Cq/k9YbpC6ZZQIdBmPbYa3W+91qk8JhrNvoUl+yCfJRTiJYCpGwQm6L8PSPWwyvGxdfHFrWdw7TLbzaHnAXIZ8eFCCZNkjLT5fx+8eUPALh/YMs7i7abRGuTmlyXQ84293bR/tyPEYq7KFBcx93BOHBQq1J+CQwN84W6N9W36C3v7zzjbsFM828NUL2TcC3ArOFsoqV+n9cvE0bJxd1GgL7n0Wtyg4fBZMwSykaS2oy/vaB15hwHfnGG6MDxNz7dj0p2HHmn4YPgQT5pTMtcjWUrvOi11/XU7VQYbp8Frbclhjhid+D+n62LtpqS5dux4vLUv9yng8SbFHuxnBOP8yROPdIaegKvU+ymfvWgbqvVhM2Jg8LDwlxgcY/x7DghmZI3anVuxqoS6jyGdLyJlgV2Gi1H+Kx3DiQ7TFJ0ojXU+KtBht+KPLhW3IY6eBudMBo+4zNqBdl29yX36nfxaET9hCA6Ujj2Znjc3tuKGgVZ+/42CvS+7j2Qf/hnckeWlzdo8p/lXlpWLg5je4XrLDZ
 TgBrICtP
 3ID76horKSrNzq023+w47BY6VGuCJi7BQMTLfhLDsuUtC64lkFJjkxd5UKdgKeqKZ7wmq9iVm1wsFwNRALYI1IqkYs+4OS8fFIzurSsybgvGgz3RpWuLYRQR0V0wnpE0xuzo4oFvSn86rCaJ4M7XVrUCRRBAxrmD46gatHmidVae2QzxruZnxRyb6cZqCkga9uRW2RqCJ4BEcYnLu+ktC5UokY62RoxIb3rzVXaHy0enhzamjgj8XuUjNXw/XnI1Zvcv+tJtNDkPppv5Fc3+LMOr9BEVYhXJ5IsJ5zuVB0jCnOSQd9Os00JZQ6cN0UjY4bvkJKXgPLDMM45XOr67lBHWiu5lUx+lBK8n59EjZpvfJaNtBuGQLir61WmPSUOq9rcmqi7FePsrAyw0k0a1fDONmmVinzVUXepxMfginRU77D4hSDJSpzws2gRMolKO9+C2TYg+ojwQ4rKaZN+mMvB4uCmJLo1pCF4Q+P98/xhqeCjDroHhUHXXocIG9X3A43bvti0JVkUuL6IreVlncZdzc+qQcke4YONU1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:41:22PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can calling spin_lock_bh(&sk->sk_lock.slock) inside __smc_diag_dump()
> deadlock on CONFIG_PREEMPT_RT and run softirqs under the global hash read
> lock on non-RT kernels?

The __smc_diag_dump() part isn't needed.
d7900fa51642 already covers the dump.

