Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2956E606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QksiQP/W
Received: by kanga.kvack.org (Postfix)
	id 477266B05B1; Sat,  5 Dec 2026 08:48:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 44E876B05B2; Sat,  5 Dec 2026 08:48:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 33D986B05B3; Sat,  5 Dec 2026 08:48:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9ED306B05B1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:48:01 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 19F2CC0500
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:48:01 +0000 (UTC)
X-FDA: 85510057962.20.CBC3615
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 830C3180009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:47:59 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="QksiQP/W";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796478479;
	b=aUdXg2uzZG+tSdTMFZAX/ERJv+JXNiFhtsX2fDPskPQFTnAeI/lSqOo2n8zY/kw2PS2/mH
	lvMx6TnAxTFy5d4dm1NqjqtHDEv4k2sDYlY+tOj3eaa8LthvW47jkydflifVhWzWBiGgkm
	lALSL6XAlt/kTaKUqn6cb2q5FVCDeac=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796478479;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M7j1Gm2rp4TdsoAnBwfInA3YviTUwETXiNAvmzXSwMU=;
	b=FO8HUMSheoFYxKvvD4i3l52f/KSaeiDoA/okFG4AW2YzoFRgmUczBepHRMnxeYJmdVIbf4
	BQNzmkeGHXhbEVTsoVtzzi1OXYAMPJXgUyylNPFYghXgwJGDbm7+aHOD6KgSlSRnpJBsTj
	CZbUxSxHzgN7A1I77rNMZBYMmYCcN28=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="QksiQP/W";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 9D28F443FD;
	Sat,  5 Dec 2026 13:47:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C27271F00A13;
	Sat,  5 Dec 2026 13:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478478;
	bh=M7j1Gm2rp4TdsoAnBwfInA3YviTUwETXiNAvmzXSwMU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QksiQP/Wr9Elwhdkk6IL5nrdGhCYlNilrkNQatw0G6L6o1SCnA2QW227v9C+lslnF
	 gvHaayGD3P+MzLpgimUiHeSz74W7HBTk4OEAFcQhDMT9QLpstFcnW5IZGvwRvjcmLj
	 +98SawQDMjkLhllSlRTeP1OwTojG2QnyIpt3CNg7tzHiGbdF4d96SO7rmjId8cY+Gr
	 0oJACNUBh0bzAVDSCX+GzTiut0SC8CbEBCsNFFzxriu9UJcSKlj3pnz279wphF9zaH
	 frFpZF1HY+rHdsLd5LGYRLYogpsox3x+24BYWz0pzJb0zTslE3LXByaykEUIawUEjD
	 imedTVa8d190w==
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
Subject: Re: [RFC PATCH v10 03/28] mount: Add mnt_ns_get_root()
Date: Sat,  5 Dec 2026 15:47:52 +0200
Message-ID: <20261205134752.1870035-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-4-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org> <20261205032633.1702772-4-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 830C3180009
X-Stat-Signature: b7awedt6xjpqhwg6idttj3fbfjz9mjwj
X-Rspam-User:
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796478479-188500
X-HE-Meta: U2FsdGVkX19j6V6iQUvc3WbGXqNlrhCPAZVhWot+4mOMPYTvxZ0RHANU6QT83AFeHUx2oV3wJ5lpl68MWhW2hDSIUEX5B4/hqmK6CToUKMwtayMs9L6tLddZ8Hy13724gMXT4cgV4oW7/pk8ew+pEngYBnVLUjpKOEOvt64zWOvx62haIh6bmd9N46IRaPkSfCUiBo9PPZOO+i0vchqE0GaQo8m24C83mr5ZrLcoGwkPhB5StTiKA5DWHMJuLguknCYsBFrv9KQ7Ypu9j0trvx4FpVgZzl2doJEoTBXQu6TEB8bnBcBIb3uifugCooQKInUqe0UlW6nlX2BL+dlv4lOiojwWuC2yqBgr3Bc2EZPbD9WA50Bb5r9bBvdGA/JZmNtT0efJekufnsjGxeBVcjgeoTpd1tvIva9ACcd6siP3t2oMad77JAjc34GKyCpkQ77BpcynfeMxmIhlwMY4AbOg0/EOyMTC5YUmjy1T2sVDKnQhlSRxlwURoS8uo3najUGNEoyn+cb362c+lZO/k7P4ZDYLCrgZ47yIQi4Zo37ZvFKiGESiiiqgApSgOIcqt0ZX4RBXiTcVjx8uadrV3lR9laEq7vApTcwBlQS2Wl68xEuHyNU3+vaDkd6noreOIeKckS7mbDdxxwh0t3r4ZdPR+LSiJXUJG850nNRkhw5zqDKvfy68O820Cj3RIbkNm7zBDyealW2NvegSynxKeJRQ15+GM8apJYOCF4gXh+rolANKnIMguN8NKH1xzG4BQjCZorMqXx57GqD5YFbOFBM+/KxZLPtMVIj0VsKg1DryJXZuHR/IPaM2oGo/eNyZibTi1UnK1ZagpBEr5PmqBN9ig1cwBoa1nLvRZlB1nVoRA0Rsj+E0V3mPIUl0wplrsWDNwsIdCWgXf9OCmgUR7PmGZ1IJLLgEEpkpvxjgdn1nk+UI1P8M0Ei7gVKHGGcLK7bY2zDSPm+IVXCfdur
 4UBror8h
 EOFJFtX+jqQE9xQDZrjXyDFzfvBMoCcByqXgZ0qNg8cZvRI0gZlv+QOSM9TCN3SDdbAbemVjrwu3c4ETdzX+AOfp+HVNMpmD8wBPjNWYRui9gjrhVHvHzCqFK9prbmDq3BHTaHB7ONvmj2A6Lk/oU5UH31Rjlz2nAWizWrv819jzFNIU+aq4VoW3rbjRuhgDFkoPRSXvFoOrVMMeh1/ge5Zl4vMoqcAx095oiTbx4FXaJ93h+3GfF+XPR8hP2Em8VKKxlPS0fdxB9ObHXn+ljOzTfstBAXqQWK0iShw/s41BI/Rptc3qd56VDKB1XKVj8m+v/pZbu+yC0sH3PvXf73bDRODfACkRJga3sgiMxbPQr09deNTjBbTlnHAXNQW8GjfFwOd07PK+bv3IhdyCQfjPhaAdhP3nxSsibaAiywddPcZBMF9hSivHlTbvCeTuX6q+TGdHhXf8E20ghEEFC3EfRXmfdVkJorQWyZhBEVf+2qbjOh32Lsw9Y5nJY16QOQQhEXW313xUDIDg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

diff --git a/fs/namespace.c b/fs/namespace.c
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -6949,6 +6949,18 @@ static void mntns_put(struct ns_common *ns)
 	put_mnt_ns(to_mnt_ns(ns));
 }
=20
+/**
+ * mnt_ns_get_root - Get the live root of a mount namespace
+ * @mnt_ns: Non-anonymous mount namespace with an active reference held
+ * @root: Storage for the referenced root path
+ *
+ * On success the caller must release @root with path_put(). If no filesys=
tem
+ * covers the initial root, clear @root and return -ENOENT. On lookup fail=
ure,
+ * leave @root unchanged.
+ *
+ * Context: Sleepable, without namespace_sem or mount_lock held.
+ * Return: 0 on success or a negative error code.
+ */
 int mnt_ns_get_root(struct mnt_namespace *mnt_ns, struct path *root)
 {
 	int err;

