Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4281C606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAB6NaN9
Received: by kanga.kvack.org (Postfix)
	id 479626B05B8; Sat,  5 Dec 2026 08:48:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 451AA6B05B9; Sat,  5 Dec 2026 08:48:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 33FA76B05BA; Sat,  5 Dec 2026 08:48:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 10FB86B05B8
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:48:56 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5F2EF8059A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:48:55 +0000 (UTC)
X-FDA: 85510060230.21.D48D785
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id AE88F40004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:48:53 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lAB6NaN9;
	spf=pass (imf01.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796478533;
	b=dMKQsaOoSgOTqMSwXuba9VrxR7krlMzlj1fKV0J3GGLgAJ46swUFAHbrxmL85PnK5ZsiUU
	lVxP2ViyUZhgcVSGMMGeHsdNX0Gl0458TjRLKxmyThK1dJw97dgdavTT+QQOFIrLIrY9BP
	yu1Kk3AiQDkVNID8jBsT9pKePnNfhk4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796478533;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZgNV0m7MdqX5sa5vhlgRbSgBLUOk7Noowp//Hh2f/EU=;
	b=LCs2Wy2SGyca7MqviOf7i4+V6z9bgmXsg8nMxaNm9p2uNAOv7fN+OHi9ors7Kxu25mDefD
	pHv+fob0uf8uQhwg3noz9G/JpLbrv6I1vFr5hPmT4o+zdjFNOawvShuVI8Ql30/kNOHL4O
	2aXLGpYI1/4vmUo4KW8RGAxpCCGyPyM=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lAB6NaN9;
	spf=pass (imf01.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id C25994424E;
	Sat,  5 Dec 2026 13:48:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F26011F00A10;
	Sat,  5 Dec 2026 13:48:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478532;
	bh=ZgNV0m7MdqX5sa5vhlgRbSgBLUOk7Noowp//Hh2f/EU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lAB6NaN9vxAXOQYk/xVrwoJG1ilYp9wCQLTDL8lV1zoGKZCOS/41TeO8moN/7PnYV
	 T1bhpQJEgFvX3JjsLZD41SGd6FfVrbXH+tSffEZ6tStD9mv1NUpy4f7nKumQsljsrN
	 NJmlFnfUKxIMn1RRfx71Q0ftOru+eLsGPV3QuJDH1rWXT8dnWfUJd7/3z06EOksObh
	 xUTtxaREOU0+mLpYue+T0Xg3nRIVhXjLhKqii52J3BhUGlZlTscFXimQ8IsRT++grx
	 e9hpz5fWQIwg+kCLDFLLtufKEaMX2Bf6zIvVnc8A4VUD4JUGsB6pfuOwPiLyX2Rl3Y
	 F/MmSyiqNsvRw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	aleksa@amutable.com,
	alex@amutable.com,
	viro@zeniv.linux.org.uk,
	ast@kernel.org,
	akpm@linux-foundation.org,
	andrii@kernel.org,
	luto@amacapital.net,
	arnd@arndb.de,
	baolin.wang@linux.alibaba.com,
	bsegall@google.com,
	brauner@kernel.org,
	daniel@iogearbox.net,
	david@kernel.org,
	dhowells@redhat.com,
	dwmw2@infradead.org,
	dave@stgolabs.net,
	dietmar.eggemann@arm.com,
	eddyz87@gmail.com,
	emil@etsalapatis.com,
	ebiggers@kernel.org,
	georgia.garcia@canonical.com,
	giuseppe@scrivano.org,
	gnoack@google.com,
	hughd@google.com,
	ihor.solodrai@linux.dev,
	mingo@redhat.com,
	jmorris@namei.org,
	jack@suse.cz,
	jgg@nvidia.com,
	jlayton@kernel.org,
	jolsa@kernel.org,
	john.johansen@canonical.com,
	corbet@lwn.net,
	josef@toxicpanda.com,
	juri.lelli@redhat.com,
	kees@kernel.org,
	kprateek.nayak@amd.com,
	kpsingh@kernel.org,
	memxor@gmail.com,
	lennart@poettering.net,
	liam@infradead.org,
	manfred@colorfullife.com,
	martin.lau@linux.dev,
	matt@bobrowski.net,
	mgorman@suse.de,
	mhocko@suse.com,
	mic@digikod.net,
	rppt@kernel.org,
	neal@gompa.dev,
	oleg@redhat.com,
	paul@paul-moore.com,
	ptikhomirov@virtuozzo.com,
	peterz@infradead.org,
	rdunlap@infradead.org,
	serge@hallyn.com,
	sergeh@kernel.org,
	skhan@linuxfoundation.org,
	song@kernel.org,
	stephen.smalley.work@gmail.com,
	rostedt@goodmis.org,
	vschneid@redhat.com,
	vincent.guittot@linaro.org,
	yonghong.song@linux.dev,
	zygmunt.krynicki@canonical.com
Subject: Re: [RFC PATCH v10 16/28] exit: Support P_RUNFD in waitid()
Date: Sat,  5 Dec 2026 15:48:48 +0200
Message-ID: <20261205134848.1870134-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-17-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org> <20261205032633.1702772-17-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AE88F40004
X-Rspam-User:
X-Stat-Signature: e8zftw8h1sphaegjcxkcxfu5z3we6uym
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796478533-136492
X-HE-Meta: U2FsdGVkX18M/WGg7J8CYmgghNb0//0fc7gltrGLRVsVr3O1CVrqGzL8xZRwC1P2JZejE6rVgAQJsZE54LG7aMvP2HcSo8JNbW4qtzgiLXnTrEjwq4NKeV2qhcWMOBlb9naz3m2VNurYPef0cmK/5m/rCvcI5/P5YiMFcLxLZa/PgbD0cpBoxPZImW6drLrKH94A1P3Z6oLEWYOsG6v01Y/cad6yS1zoHf2gB7maGGD21/M6X/qPfANQe5KxvYYPrP9q9I+01Y29tk3kqe9xEdvBNxYTyntuRIoM8YiL/Owd9/nikZKXx6TCUm+bbiuHaOZePMkhWkjT5YOH1ICxcVN+6/ftERO6JR+NZbO6LD1/qv5R3JaEPBaKQoGWovPkJodRPSaCyAC4zq7faq85k5YYVDG3FH0yGtIGTtdZHGl7jda9v9JChEh+fhOZYQDhdkrwfJ14kWDRITT6L5AkpwZ3IRuQs3wThyKIHD6G0Ad6gzf8BO6tL7X8+O994i6l4LBdB85iq0S7XdihHgkAc61usqx+6ibVUOFjWkrNp5BETQ4NoqwBjXxjOvctR0QTSwpmBsYo8WrYYM23joXfeRBX6uKD/FVo4QNubROss//iPOvu+SArD7g3RxvhbfuB+YJaQcDSQzH2NOscGxWLWOjcE3e34bg0unkvxPkkE+oGI3S1KxMZBLQtZPY0vCTPDYTaS9IISlgq/2QEhTO+Px5RcoXDjDaMYw1ndSCCfRgtjYMAY3BpXEhAqzh0yJiLi3vNdiT5Wo2gCuQhGz3SIqMQBwzIBETThLVatw2SQ8c1eUtoD8vtJzfBowQlZEWosF/W0IWcZs2c9IYLM6BII31JVYeYYAEz2X1e7mRzNtaIfFTdY46lAgNjVG2NaWCO+gW1rC5vrF8+2Orn4MmWaRr9HvkyDnSYStlsOR4OaQAMZNqmmz+4xQgxoeyVgWt7VOEaE+WQHOtxQrox5AC
 3c1hNY7y
 7zC8bezqdvxVrL9CMl2VB/lCDtjT2eKHmFuEb2CwkX35NXuLO9fIGR2yIcM1ykuqz3hcAibSFOav20m0/hTnzmxSfhRtUs5GNrMo8tWpACvf6vqs6/fjiu+DWGAO+4yhA9PtESOuC1hepqanyBFp0NNGXM1gGCSxBGAyFzVAJLFir35qqx8G/C2qD2efu54s7pEuanNRJ76XugV/MJ+Z/7QR8nm1+CekgTQZSw2OGLL8iuTePXBMeI+uc+w4bz9vDVQRzl0VYqVQYY7ORknzkAMFgRZRjDe8Qbfa5QnP/FfjKYT8N8VgLiW4s30UYVMTbHzjUwCG3oTYKyZc9FpVPM6iQw464sH18wak1urHkNkl7x6mBh6LbcMR9FwXU/3+Nyj3NO8hoaliBym3QW/30a9y1e0yb1Dc1MarBenx7vOllOuTyDnsEf9n9K+T7o3Tjwmc++VltyIK67WhbpL6jVMD1QkXJAfWG8T28ocTzDvAATvdvnrSytpJn7rGEWZAQY0zgg+G0ZW/PJtA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

diff --git a/kernel/runfd.c b/kernel/runfd.c
index 843f7f52fa95..56149dd3b4be 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -69,6 +69,8 @@ void runfd_put(struct run *c)
 	runfd_free(c);
 }
=20
+DEFINE_FREE(runfd_put, struct run *, runfd_put(_T))
+
 static __poll_t runfd_poll(struct file *file, poll_table *wait)
 {
 	struct run *run =3D file->private_data;
@@ -241,17 +243,21 @@ static long runfd_share_nsfd(struct run *c, unsigned =
long arg)
  *
  * ``waitid(P_RUNFD, run_fd, infop, options, NULL)`` waits freezably until
  * ``run_fd`` reaches ``RUNFD_DEAD`` (unless ``WNOHANG`` or ``O_NONBLOCK``=
 is
- * set) and writes init's exit information into ``infop`` without consumin=
g it.
+ * set) and writes init's exit information into ``infop``. The information
+ * remains available to other waiters. Init's parent reaps the process
+ * separately once it becomes waitable.
+ *
  * ``options`` must include ``WEXITED`` and may include ``WNOHANG`` and
- * ``WNOWAIT``; ``rusage`` must be ``NULL``, and the caller must run in an
- * ancestor active PID namespace.
+ * ``WNOWAIT``. ``WNOWAIT`` leaves the behavior unchanged. ``rusage`` must=
 be
+ * ``NULL``, and the caller must run in an ancestor active PID namespace.
+ * ``IORING_OP_WAITID`` does not support ``P_RUNFD``.
  */
 long runfd_waitid(int upid, struct waitid_info *infop, int options,
 		  struct rusage *ru)
 {
 	struct pid_namespace *pid_ns;
 	unsigned int f_flags;
-	struct run *run;
+	struct run *run __free(runfd_put) =3D NULL;
 	bool nonblock;
 	int status;
 	kuid_t uid;
@@ -264,13 +270,19 @@ long runfd_waitid(int upid, struct waitid_info *infop=
, int options,
 	if (!(options & WEXITED))
 		return -EINVAL;
=20
-	CLASS(fd, f)(upid);
-	if (fd_empty(f) || !runfd_is_file(fd_file(f)))
-		return -EBADF;
+	{
+		CLASS(fd, f)(upid);
+
+		if (fd_empty(f) || !runfd_is_file(fd_file(f)))
+			return -EBADF;
+
+		f_flags =3D READ_ONCE(fd_file(f)->f_flags);
+		run =3D fd_file(f)->private_data;
+		refcount_inc(&run->usage);
+		/* Don't pin the file across the wait: release may kill init. */
+	}
=20
-	f_flags =3D READ_ONCE(fd_file(f)->f_flags);
 	nonblock =3D (options & WNOHANG) || (f_flags & O_NONBLOCK);
-	run =3D fd_file(f)->private_data;
 	pid_ns =3D task_active_pid_ns(current);
=20
 	if (!pidns_is_ancestor(run->ns->pid_ns_for_children, pid_ns))

