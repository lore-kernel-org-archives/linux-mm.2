Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11716606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEdNMeIt
Received: by kanga.kvack.org (Postfix)
	id 2CC966B05B9; Sat,  5 Dec 2026 08:49:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 27D216B05BA; Sat,  5 Dec 2026 08:49:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1927E6B05BB; Sat,  5 Dec 2026 08:49:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 019626B05B9
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:49:04 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8D08CA0139
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:48:59 +0000 (UTC)
X-FDA: 85510060398.06.0E7B429
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id EE54914000B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:48:57 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hEdNMeIt;
	spf=pass (imf09.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796478538;
	b=tjRc+JMG6sbmzTW9sPQE5p1d2Hr7slUD1l9yOGlSntJ+volJImrCF7GPAYgyqUuTvA6Q0t
	bEBET+l73jC7CCEGH282N9/255p515NEqJtIaHyv139bqAKivWhgnHcApQbL6qHoN/uB3i
	+FKWdmwa8rIGd9bu/3s0nWQxfmVRUfs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796478538;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6NEuYGm+P8pjizTpWjhV6+f7Ba6n+VRdDu2jFPl87to=;
	b=JFY230jPzorjDNPodYbTrV92WzXVTKIvVXNcKRRV66D4cJL7GMyQxpP37SGww9HwxiVF/v
	fhPtH+JwegfI+z8hRyInm9KyYqTjw74FILLg6CU4TyqpHIgRPurB4WJ1Oya4H4Icd0bPPW
	Q0AJS2QzZ6+pfCMxmM174gD4/I03y7A=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hEdNMeIt;
	spf=pass (imf09.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 76F72614B4;
	Sat,  5 Dec 2026 13:48:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7CBCE1F00A07;
	Sat,  5 Dec 2026 13:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478537;
	bh=6NEuYGm+P8pjizTpWjhV6+f7Ba6n+VRdDu2jFPl87to=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hEdNMeItEsmmiB8f1hLTV/h1PYh+tBf8Kgjzt2NCqGomFyfytzOcze5qmlk/uynEs
	 7HKyUSEi+mJM+3AOEy1FIOSJAKG+Q20lM0Lp+B00ASgs5UwUMzIXWfRKe3y9Q7+Sqa
	 BfZoTwq9xEesqQclK29KfalxRqaEvlTtl+CCE/kja90fzL0o/JUDAUOgs9xZfOYeTA
	 /K9gZ0ccg84P6rP8l7zqZPAs1J9I8nIgaYvUS7fvyu4loHwEHmCazQ0U1aiHik/9Zh
	 ZIPKyQlDFp9YL7pBdtfDCRjk2QH6uNJatlInd0xs1DGgSgQkvn8SllN6gSAj5sjtxh
	 oWeef3HLwuH6A==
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
Subject: Re: [RFC PATCH v10 20/28] proc: Implement ->set_run() fs_context operation
Date: Sat,  5 Dec 2026 15:48:53 +0200
Message-ID: <20261205134853.1870162-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-21-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org> <20261205032633.1702772-21-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: rjrxtgdcmjheog6wdazidjo7ya146j9d
X-Rspam-User:
X-Rspamd-Queue-Id: EE54914000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796478537-401768
X-HE-Meta: U2FsdGVkX1+2xdgQkBfoPpv1qKAcAZM6q9E7wray5+hXFqNuolPyRXU8tp2HjxY2JIBWNAPl7qu3eanL1UtnCnPHLAp6TqILSWbw5V+FolQ+XDQWpe/R2w/gYWITr/EqDa4kH8o6B0CrNh8dv+kE0QPojdfQUU3L4vJfbGuKu6ky+fTyrHk0D7XZ6kXEHVB2m3aYv5hXnEuEszu4uBRVXXTFb7RiyIEtiAG5RjD8zp0LzbYSiOPAprnk26vRuUE6lL2kxO6ax5QsxG10J/YQsywQxr/g9lXSJU6vlqmgIkOfFYnIKOLAWVmQcp5NZFb2ldKLWV926z0EssF+sItTNc9VYtFJFbKYzCk4RshsYsVVo2rORTCU2AwbfGQOgeX8tt6WzvkSlaOlkmi7kFmKvj8n88Qsv37Gj4IQop/wm6D6u3s2CVDonvirFtbdkkslXAnYolmqZMEcHepLS3/A/ZQiBsIRf1akoX/Or5mn5NzicPOIryHWZ8hBdTirEWiw0B9f7JD2yCMSXthyKiX5x0ZK28peO9TzEoHjnjuCNRTUzjgmN1TyhRPhFHSiatmHqe44/uoe9utBxl0kthfs5vghHra9NNdWz+G8Ktvv9PZoBH+Ia+EqjxkFSVbb2qZjwLnvykylB36LGuDaF/KIqj2H8WxgKYqTPGw62P8ibFQi0xSxoLnp1NolMUuqRUPbqVCXB3sLfi0uXVwjfV0KwYhXwr7auWDjstxVLyyxBQIswBoqT5q9MgTRJROe6wkIfqFwbpLnsoX95FwFzqYRd7tET5FChjKzlgmSAnl/2DyZVHz3St1PyySL6MmWGlNCZUCBgj88AAk9Led+lQrO3E6ggf7CkyMqsFB+xVOiPnXDnrudaJbwev5CM0eWVpUkdTkn6iL6KwY3lKKJrd1ga6/IQMZ+WVgcA7xkANBHJUQU8piB+/0ul9uSa9HROIVl+6QX+SC17STdv+O++SB
 eXAY/MAy
 vq29+R1zhxD2aUYjaeCe2Ql1YiwivGAjtuLrLzgx/LQchK4iwgAeVEbnihbf5Nj5hgnS4+19LpXxwc9Yg0eANrKf207gByqrfLQNHYQxAsqh28RaB61rFbTgsj6nS9asFN5JSZrWywE0cIdh3/EbQgWybbftDu8JyPxrYAoGZAYNnVchapNUSJGXAP0MR0pQcXAz8Wnxk9xdbIikxAF1N+AzM2hLy0QKgv86wBRJwga/xnxcpQYmJYG0c5YpMrugPacIagIo88WE9JpohCVxlMEsO/qti1xBifKjqo9iIScGbuXYzC44uMQEhttEK4BEvCZ8TzmLf0hGW+7SCVpwskp+GzyFJq74XHAzl9OyHdQB/Pt2o9Iq+UY+lmhCBY4KMAp4Px4OGOrQqwqvJEoAnzAOPqfJKpBmKCpGFCsy5SiRnpxlvFqIsQMEl28FzDH00tcRFlDJD5dq4dIXL+YjCjZZHDoANUtnDQdBQN8ZJLjbb03/9Szqwet2gJXUww7gmjoYE0mWmQJsxRqE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

diff --git a/fs/proc/root.c b/fs/proc/root.c
index de14a7933ee5..8e64572937db 100644
--- a/fs/proc/root.c
+++ b/fs/proc/root.c
@@ -180,8 +180,6 @@ static int proc_parse_param(struct fs_context *fc, stru=
ct fs_parameter *param)
=20
 	switch (opt) {
 	case Opt_gid:
-		if (!kgid_has_mapping(fc->user_ns, result.gid))
-			return invalfc(fc, "Invalid gid");
 		ctx->gid =3D result.gid;
 		break;
=20
@@ -241,11 +239,8 @@ static int proc_apply_options(struct proc_fs_info *fs_=
info,
 	    ctx->pidonly !=3D fs_info->pidonly)
 		return invalf(fc, "proc: subset=3Dpid cannot be changed\n");
=20
-	if (ctx->mask & (1 << Opt_gid)) {
-		if (!kgid_has_mapping(fc->user_ns, ctx->gid))
-			return invalfc(fc, "Invalid gid");
+	if (ctx->mask & (1 << Opt_gid))
 		fs_info->pid_gid =3D ctx->gid;
-	}
 	if (ctx->mask & (1 << Opt_hidepid))
 		fs_info->hide_pid =3D ctx->hidepid;
 	if (ctx->mask & (1 << Opt_subset))

