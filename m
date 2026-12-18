Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57F9C606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJBXfD75
Received: by kanga.kvack.org (Postfix)
	id 2CCBD6B05D4; Fri, 18 Dec 2026 15:08:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A4416B0643; Fri, 18 Dec 2026 15:08:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1935A6B063F; Fri, 18 Dec 2026 15:08:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EDAD76B06D9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:08:00 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8ABA3160926
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:08:00 +0000 (UTC)
X-FDA: 85558189920.03.774FB3A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id DCC1C40018
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:07:58 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EJBXfD75;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624479;
	b=UDY9r+eSR42LCnRC8p0qJKKAqiWB6AbLTBDWA9ELpRUUm9tsxYUqMTJ9kGPiShZVF4B7oi
	n/cpTn4UjdeUUegSlA0gspU7o98D/6Ls2LveCJIIARdAvsFSQXYcWILU38VtmvrCZSAFOv
	WsgQA+n7Y6Fg3V5wQmYGT67CZJxHdWI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624479;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=glkpRwCLSXMBPFj9qOcHjJz3WmNQHAlcpPuIf6iKFj4=;
	b=UkakKfUqQUzW9amRe0xz7BkyVTEFtDYmfOW3llccFS4dlAfz/8XsmImjDbpilqXc3yprh7
	q6AMI/IzcyqFAzKN2NP3L83n2OM7MoVRKUNRevQpZYC0j1Vzjg1mVQB8BrAYbiI7FKkBpT
	+YuZ+NU32aVwNf7xsm7PBrWJ7XCK0Nk=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EJBXfD75;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 73DD7612B7;
	Fri, 18 Dec 2026 20:07:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573F81F000D9;
	Fri, 18 Dec 2026 20:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624448;
	bh=glkpRwCLSXMBPFj9qOcHjJz3WmNQHAlcpPuIf6iKFj4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EJBXfD753xm05hPkahKDhj/OkOOpM5JSJFMqALbCNGgB5PFsKAdLIY11yfJNKadkx
	 H7vfIRX+holu41oZmrbbKlOy6Mmh4cwo7DppipJlnx2Mz4A0Z/W6BHkc2KPDjtozdg
	 oGhz/KuH0B8l4GMxL7ok0ZVkQ1wFB6opcvmoRKJ48Fxup0SRlAfhGaY7/irb6Ez2xy
	 XCGkRnLFwf+F8RKS2T3WdOMZkip9+ypJLJDpWQLxpBGxj/YJWADA3jO2x3A/hjuGd7
	 iHIpGo4wFYST+ORU4qvkHdHzsRiUQeeLttrjetB0JyFWu33eNQgdql0yn75Bxfh1ep
	 UBNDcrkMl5J5g==
Message-ID: <sashiko-outbox-278617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 73/83] selftests/splice: test splice() from a socket
 into a pipe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-73-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-73-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:07:26 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: DCC1C40018
X-Stat-Signature: eqiy64ipf7ugwfjqt16jr3dswg1rqtzb
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797624478-10120
X-HE-Meta: U2FsdGVkX1+ga8+KUvnti2ElOJ0SX3bt4SOqtoehTmwYmb1WCkoXl9sgz9BRWkmLfIzqsUQIftlG1pIMDmeBV7bMU1K5cqQJDORpiVTCsKicvdqmTSNdw8SYbugpZDWdr1zc4xJ10SKSMh0+0GJ0WA1PMpXZsOFo7xfHue0eO6fO98WO8lspIeIufnkqYAzSiBnC212OizSxxITBVsSnevSZLcFVMFc2/oayezZulqfFENMno9AA6bRD6+LPHEbVSMYy+zUqmDi26eG2za9wsji0CqjFbJibPoA/ED9PC8poZXSHESgXWdh1kquAWVTuZpTy5qIRkWCatzq/P+qfuEt2RwYKIm8w0VLKodbtQ6cCBGxqLuj5trZx+tNraxyDwFBk6BbPw9B1TTZa/vNSEQfq2Dng/4Wusyn8yEhly2tuqnNl97QZz0WZtzc+gUqa5tJwASB0s/ZWaEu6STtaz/n7Vcsiy5L57+8RZN28HXzLEONlaexnxcBNssDT9O3xLNC1dkx/dNfR0g+UQlhKpfqvaLH7en7p1/2tiGxRNOwVm1XSRRt1mjgE0kXJ9lDDOEIGtdzjHPmhIgQA5ltGGVnAX/aFkvfwsQqQ4XivbHwLZOHRZtvZRhe9daF0MYy8z39yIBrM6zEeewgw29GdUBVKPA7vec7OWhvOQg+NnWqXmvnpSV/fH8nevczwkRfkDwJnbp/WjdQr3IQlJNyjUROalLrOPpC3kHRl3K5wfjb93TJ6C859e1jn2+hOFcX+SA6M+9YCSVk6yLCie5tanVi91wIIlCCp7Kq1s+K3ZB+Bi1IQQcjdtY+ttnXgmS0Q5iDS/Qx4d8/Pn0GnxNLe/yU6ut2PNSRtSycd7FGRpLx8towpIKcbhAZnNxYGX1nHAphQvP/PRJfJrlSU3LlykKVpOCI/IFJ5uDMQEzmDwN/KugPdmjF1Dib+Q1Z+1ERuqhvKUmDZkrrfIDG6Ap5
 3ZPzq8es
 64h05n/zlXRfdhfs6GnYAboArA4H159JsdrO1GlnEKDqpp885kqjiwtqgSxiddOQmNV/7u9TnyLasIywsT2L9Q47uIM4WzJFv1HlJilGV06Uw3p1A9p+k9RqEZ1Z4wCPZNT/+q9jAOmcOcczG+7X4nVK0/Vw1NWlYCmjiC0ud5eaaqQLK0Wc6CwCB/xZR4AKaDPKpmPueenkGAqIv0AJzn5waBanYxeMx/ujw4OatrkdOm/ilIKIF6Qja6kz4MZ2ftJk2RKgb35bMvm9PSZNSm8+9UkU8r5udd2dv/phSMJCozaR8fWR7AlsPnG0X8DOcsFj8PA1ZRsWDyz4jbW2sPP/p+xKqPWgxROnF80PFTf1tQlwzpn1dmquNscdgbcTZ6xvFfsSXghsI6LjF5OJaX6PdN6NgEow/iV/0dP7KY6lEpaOX5Tk9ZYVZemkp4B/KwH+yS++qClqUz6K/LfMMaK5JXS7Q4veU0iH7vImOjt3Mqlw4ULElV9qapxn9P1f3XmDF34ZwXxakbxh+ibHpmB0q2DUe9hU7h7JR5PvAIc2l+fqZyDVXcLKZ3el0HohNucskcy7VMd9AojH7L8lxCBEqiCu9pjw44YmPJX53coCJdjgE3/JU45rlkOoN78Ci/NO3mJXJXW+F5bm+lY/0IDAXNVTrwAcI0XomLopG/p0Lb7V483teRrT2fuNpTRC0S7pMVJhgy+E2lRTeEW+VzYUP1+l5wzDITLJ8selyI3Rw8qJccydmRehkn7IjCBxkoBRt9Ms7Wx2OG+c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] selftests/splice: SMC UEID leaked globally on setup skip,
  fail, or timeout
- [Low] selftests/splice: assert instead of SKIP on pipe size or socket
  family limits
- [Low] selftests/splice: KCM lower TCP fd self->aux left open in
  close_* tests
- [Low] selftests/splice: rcvtimeo_second_reader() accepts spurious 0
  return
- [Low] selftests/splice: leaked fds and mmap on error paths in test
  helpers
- [Low] selftests/splice: orphaned child blocked in splice() on
  reader_leaves() fail
- [Low] selftests/splice: send_often() stalls 16-18s in
  rcvtimeo_second_reader
- [Low] selftests/splice: unaligned netlink reply buffer in smc_ueid()
--

commit ae5d297e9d729783e7120f3c4ab2fcc4f691c2d8
Author: Christian Brauner <brauner@kernel.org>

selftests/splice: test splice() from a socket into a pipe

This commit adds a kselftest covering splice() and sendfile() from sockets
into pipes across Unix, TCP, UDP, MPTCP, SMC, TLS, and KCM sockets, along
with shared task-waiting helpers in pipe_util.h.

> diff --git a/tools/testing/selftests/splice/splice_socket.c b/tools/testi=
ng/selftests/splice/splice_socket.c
> new file mode 100644
> index 0000000000000..200f0d2a5fe23
> --- /dev/null
> +++ b/tools/testing/selftests/splice/splice_socket.c
> @@ -0,0 +1,1576 @@

[ ... ]

> +	sv[1] =3D socket(family, type, proto);
> +	if (sv[1] < 0 || connect(sv[1], (struct sockaddr *)&addr, sizeof(addr)))
> +		goto err;
> +	sv[0] =3D accept(ls, NULL, NULL);
> +	if (sv[0] < 0)
> +		goto err;
> +	close(ls);
> +	return 0;
> +err:
> +	len =3D errno;
> +	close(ls);
> +	return -len;
> +}

[Severity: Low]
Does inet_pair() leak sv[1] if connect() or accept() fails?  The err path
only closes ls.

The same pattern appears in tls_pair(), kcm_pair(), and stalled_page(),
which return early without closing already-opened socket, bpf, or
userfaultfd descriptors or unmapping the page.

[ ... ]

> +static int smc_ueid(bool add)
> +{
> +	char eid[SMC_MAX_EID_LEN + 1], reply[4096];

[Severity: Low]
Can reply be unaligned when genl_talk() and smc_ueid() cast it to
struct nlmsghdr, struct nlmsgerr, struct nlattr, and __u16 pointers?

reply is a 1-byte-aligned char array placed next to the 33-byte eid array.
FIXTURE_SETUP(sock) calls smc_ueid(true) for the smc_native variant on
every architecture, so strict-alignment targets can hit SIGBUS or UBSan
alignment errors.  Aligning reply with NLMSG_ALIGNTO or using a union with
struct nlmsghdr avoids this.

[ ... ]

> +	if (variant->smc_native)
> +		self->ueid_added =3D !smc_ueid(true);
> +
> +	ret =3D sock_pair(variant->kind, sv, &self->aux);
> +	if (ret =3D=3D -EAFNOSUPPORT || ret =3D=3D -EPROTONOSUPPORT || ret =3D=
=3D -ENOPROTOOPT ||
> +	    ret =3D=3D -ENOENT || ret =3D=3D -EPERM || ret =3D=3D -EINVAL || re=
t =3D=3D -ESOCKTNOSUPPORT)
> +		SKIP(return, "socket type not available: %s", strerror(-ret));
> +	ASSERT_EQ(ret, 0);
> +	self->rx =3D sv[0];
> +	self->tx =3D sv[1];
> +	ASSERT_EQ(pipe(self->pipe), 0);
> +	signal(SIGPIPE, SIG_IGN);
> +
> +	if (variant->kind =3D=3D SOCK_KIND_SMC) {
> +		bool fallback =3D smc_fell_back(self->rx, self->tx);
> +
> +		if (variant->smc_native && fallback)
> +			SKIP(return, "SMC falls back to TCP");

[Severity: Medium]
Does this leak the KSELFTEST user EID in the kernel-global
smc_clc_eid_table whenever FIXTURE_SETUP(sock) skips or fails?

kselftest_harness.h leaves no_teardown set until setup returns with a zero
exit_code, so SKIP() (for example when SMC falls back to TCP) or an ASSERT
failure bypasses FIXTURE_TEARDOWN(sock) and never calls smc_ueid(false).
A timeout SIGKILL also skips child-side teardown.

Once leaked, the UEID persists after the test exits, breaks later sock.smc
fallback expectations, and causes subsequent smc_native runs to get -EEXIST
so self->ueid_added stays false and it is never removed.

[ ... ]

> +	pid =3D fork();
> +	ASSERT_GE(pid, 0);
> +	if (!pid) {
> +		close(self->pipe[0]);
> +		_exit(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0) !=3D =
sizeof(out));
> +	}
> +	ASSERT_EQ(wait_asleep(pid), 0);
> +
> +	/* The close may have to wait for the splice(). The sender doesn't. */
> +	ASSERT_EQ(pthread_create(&thread, NULL, send_later, (void *)(long)self-=
>tx), 0);

[Severity: Low]
Will the forked child stay orphaned and blocked in splice() if
wait_asleep() or pthread_create() fails?

kselftest_harness.h only kills the test process group on timeout, not on
SIGABRT assertion failure.  Because the child keeps self->tx open, parent
exit does not wake its splice().

[ ... ]

> +static void *send_often(void *arg)
> +{
> +	long long end =3D now_ms() + 8 * RCVTIMEO_MS;
> +	int fd =3D (long)arg;
> +
> +	while (now_ms() < end) {
> +		send(fd, "s", 1, 0);
> +		usleep(10 * 1000);
> +	}
> +	return NULL;
> +}

[ ... ]

> +	n =3D splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0);
> +	/* The braces are needed as an ASSERT is more than one statement. */
> +	if (n < 0) {
> +		ASSERT_EQ(errno, EAGAIN);
> +	}
> +	ASSERT_LT(now_ms() - t0, 4 * RCVTIMEO_MS);

[Severity: Low]
Should this also reject n =3D=3D 0?  send_often() never closes or shuts down
self->tx, so a buggy splice() that spuriously returns EOF under a racing
reader would pass both assertions.

> +	pthread_join(sender, NULL);
> +	__atomic_store_n(&sr.stop, true, __ATOMIC_RELAXED);
> +	pthread_join(reader, NULL);

[Severity: Low]
Does joining sender before stopping the threads stall every variant of
rcvtimeo_second_reader for the full 1600 ms send_often() loop?

Across all ten sock variants that wastes 16 to 18 seconds of the 60-second
runner timeout in settings, which risks spurious timeouts on debug kernels
or slower VMs.  Passing a stop flag to send_often() and setting it before
joining both threads avoids the idle wait.

[ ... ]

> +	close(self->rx);
> +	close(self->tx);
> +	self->rx =3D -1;
> +	self->tx =3D -1;
> +	/* A connection is torn down a moment after its last close. */
> +	usleep(QUICK_MS * 1000);

[Severity: Low]
Should close_before_read, close_out_of_order, and close_then_reuse also
close self->aux when it is >=3D 0?

For the KCM variant, kcm_pair() stores the attached lower TCP receive
socket in self->aux, so leaving it open until FIXTURE_TEARDOWN(sock) keeps
that socket alive during the teardown sleep and pipe read.

[ ... ]

> +	/* Neither pipe gets full as the socket holds less than this. */
> +	for (i =3D 0; i < 2; i++)
> +		ASSERT_EQ(fcntl(wr[i], F_SETPIPE_SZ, 1 << 20), 1 << 20);

[Severity: Low]
Should stream_two_pipes and stream_two_readers SKIP instead of asserting
when F_SETPIPE_SZ for 1 MiB fails, as unix_big_pipe does?

pipe_set_size() returns -EPERM for unprivileged callers when 1 MiB exceeds
pipe-max-size or user pipe page limits, causing false failures instead of
skips.

Similarly, the standalone tcp_urgent, unix_rcvlowat, and unix_big_pipe
tests assert on inet_pair() and socketpair() directly rather than skipping
on EAFNOSUPPORT when CONFIG_INET or CONFIG_UNIX is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D73

