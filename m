Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 673CC606A339
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGVszPrQ
Received: by kanga.kvack.org (Postfix)
	id 9F7F36B05BA; Sat,  5 Dec 2026 08:49:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D0646B05BB; Sat,  5 Dec 2026 08:49:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E5C06B05BC; Sat,  5 Dec 2026 08:49:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 73A316B05BA
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:49:05 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CE1F11A05A9
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:49:04 +0000 (UTC)
X-FDA: 85510060608.10.4B3C5D4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 408F1A0007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:49:03 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QGVszPrQ;
	spf=pass (imf15.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796478543;
	b=3Ue0c/razSOuSXjvB1YkbyK/pgB7QH88VfvIZ+ww9CjKXIP9YOqWWHf+bRJQ9iGSeTgsuI
	SNfc45drjxOWjnrn4a+4V1TRf+u7yiZgjyhPSa+i13fBXlD5Re+fSMVC4ly57G5XVCm7cP
	GFJebHl/XboHoSjrq27VQ+PwTqt9QDY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796478543;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EGWmLTmKWThv+jVpRNCD3OhHjfPMKknafP4+N8zI6Nk=;
	b=nsClEPBVR9njOI5OfW8pMtSzrLhouvCRol//U48qWN7HAXl1AhgOREXSK/K4gyJS64zyue
	8HcOD4c2k3MF5/loBzHM7lyfCjJzbgBDWaDYJ424a8ly1QjTIMixpiQOvGB0AFdj/2bc/0
	gjHsnxHZnOSKWWpuhvAUZtTVM7OI3CU=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QGVszPrQ;
	spf=pass (imf15.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 0546461166;
	Sat,  5 Dec 2026 13:49:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 081F51F00A07;
	Sat,  5 Dec 2026 13:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478541;
	bh=EGWmLTmKWThv+jVpRNCD3OhHjfPMKknafP4+N8zI6Nk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QGVszPrQQ6ZVVhvYki6IUAt9PTUoPI+OH+SpHBaYxV7/wCF1oSogUPi59yXpTuQ8m
	 4++xkBTsApNBpsxym5bKDlMCbxz0GANAl6B732BEWgSWM6Php2wt+eL2PqwOxPUtKr
	 bnkxVPcPf2kEg9qyagMiOomP2G2FZLLzqtei659SXFcjNuVT5di9K3P4vXxD4tHW0z
	 nBQYQC+1t62tNUiUNQMmk9k8Qqr99qa1A/6lh9opE7KRVSgpY+57T5/iymRSaEepTg
	 6LI4R4sS3NKcgO8AHHoDqkrRf1E7wnJ05AAidILWvN5p7Ek1kzD/S7GzLAxTsK751i
	 X0moCecXAaNMA==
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
Subject: Re: [RFC PATCH v10 24/28] bpf: Register run LSM hooks
Date: Sat,  5 Dec 2026 15:48:57 +0200
Message-ID: <20261205134857.1870190-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-25-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org> <20261205032633.1702772-25-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 408F1A0007
X-Rspam-User:
X-Stat-Signature: zjtx9bgnih9yjeqnfc7u4ipj86n8ftrq
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796478543-163712
X-HE-Meta: U2FsdGVkX1+hr1/CLsGz2WkincnajnrK63KA6QgOh1WmazEbdSxKGJwMN1euxCKmeQ9pGnQ53AIuQyOZI8b6Z+xV0piqWHNDgNcZewrJ+ZFPgpIicHPQ8St1nNe5xC+EIJ987FfxE59I9RKGnv61FxqDDNnCDYWkjNrj3S0ZcYlNhQogD2Pqk/AyX9HhTsQ2n/4pdmK6J2wV0b+/QvT2AedfgADGsCaQP7erXD1O1O2SY55wVQUG+k8zRLuRfjV8hsSR94/aZnVCxVKo2TdrldUnu4EAusIW2J+tWH+0NrwA0BVuBPk4zDu6P02CBRJzZYHYbYSy6lt2Kp5jIGruXF+m6gCLR1SXmIE87FZMsuPE9IhAwZqzSzzewJ/nyaCOOiTCwsqkuXeViia3E70pT6RTEBBk1tU0r91VyElC5IfBUFqyXjtBWUsNKT9KdbtYCJL3IbSN414HFZRuasNQxqbrf6ZoupNRBUmZ4MfCh/T2aKDkkDryEBbgLXLbaQlIFmnOl9XeQARlr6dBAuiOHI6jlmBXFAvGxNU3XOhd4daJtYG0jlHLTR5lF0TuVq5mQbe2RVWyLRSTR/eb9IHEU5kr7FAFlOo0dKMg2LvVTZP2QPG4rMQZBDSxcxu1ZBlBDplR0EE9U4R9ySyMRb/G6DhHd99VIL33vBRwgnHK/ySe6EpLbMMWX9TJMnSJKth7SrpNwDPyRm3blpDLRpS5LjwBUWUxkZBAINSBelTGN7vQ1zKqGQE4RCiMObLnYLRwZhEwLqmfcr3FgxDYPGrTHQgDWBmL++Wr3oHZySAG5cG5CPgQjpXnaqAT+ufSYE2cCsGZZ0TNJoa4OFMMUqebWk/7oGDHFlcVPPXnYRL27ow1nXj2kfPKwkd039dfLDvXX1oNpT9DQCmkPrDmpBsJ1WRswc0Eje7oavTyOV03n38wFCiJF/6P+LeEIzcFQKrWZ1qZmz3VQIXMaQuPHZt
 zRV5h11W
 MQP3Ngyi99NoTDutQ3EYtMVop1xGuxqwhJzOdhE90zHdg34Z37vtofyUMVazXHCP/Y7e077kTrKXSv89GhvDE4mcbi55/quh12gRiE8NrucMwSM9cxRYBmih0dAOEERLNVDgmUuGso6wIeiJTOMBH8vbJ+5KCkEPEO6gPnDn30/QLEAmXAT1Ni6gOW+sj5CCi0U+dRztYmvagUizNLeog8lMXjSSlhQOunH6yOpjH9wPLjZJCAwy8AeNn5XEogmJLAVqlvEvhDamBRgLWuJWb6gTWEQVv5sm2G4WXNiNfZoSypGJtH7rAXblFVCJj5x88uv5MfwStOSt3h1vJjm6sCEe68iHXkwr6n2ABY4gkk7U9wi3h8ijjX2BLiF5vUIrmep300e0DYbGAzWQWe4j38GLixbjRGQoAgEU12DNl4VXX/dP5GmJgxYdFMkS/zoel/453DdK+aLnQ30QWeAie8EMp7w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index f41cebc1af4a..00358940e21f 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -16,7 +16,6 @@
 #include <linux/btf_ids.h>
 #include <linux/ima.h>
 #include <linux/bpf-cgroup.h>
-#include <linux/runfd.h>
=20
 /* For every LSM hook that allows attachment of BPF programs, declare a nop
  * function where a BPF program can be attached. Notably, we qualify each =
with

