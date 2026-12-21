Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B716606A333
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 21:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2X+I/s0
Received: by kanga.kvack.org (Postfix)
	id B078C6B05B2; Mon, 21 Dec 2026 16:35:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ADDFB6B05B3; Mon, 21 Dec 2026 16:35:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CD1B6B05B4; Mon, 21 Dec 2026 16:35:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DFC006B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:35:58 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 08F33141762
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:35:58 +0000 (UTC)
X-FDA: 85569297996.30.63C81D5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 4035714000B
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:35:56 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="f2X+I/s0";
	spf=pass (imf23.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797888956;
	b=wQTyY5i3WP0p5Oaf5HDUQKqqIWJfNoKW4XhHFuzEWmBgR0bhU7YiCTdVn4wKw6lE8EGjCv
	afdwcEjsALJjfjmzYmWLWwUcMY6fg9NJ42HWzCDQwUEWi0mFvCRD3cPsaURPwiQWHYNlXB
	q9mBXsUxWm6JIN4cEC3e3k0yVrUtLtc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797888956;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gFaaFb9dK/sfy0U6uMukfB2WLxJ2lr7zVG/YPCGIkAo=;
	b=r4tMaDloRnmxNUHfnLmGw7j/k+YeG9E/5RcFnioq9cVX7OXW3hHvoDFT+Bah0d6Mmy+sXn
	Niy5bzRxMzYZLb3INIcA1HkZPorkfKt4Bz+xh257FBaeQ1j0dqWF97YwP4WfiK6z/p4fej
	OozQCe9QkpdJV6IKWySATJwzqaGiN4Y=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="f2X+I/s0";
	spf=pass (imf23.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A872361946;
	Mon, 21 Dec 2026 21:35:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59E461F000D9;
	Mon, 21 Dec 2026 21:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888955;
	bh=gFaaFb9dK/sfy0U6uMukfB2WLxJ2lr7zVG/YPCGIkAo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=f2X+I/s0aDACd195foME66Rcjd4uYvAENbyJ124YAcS++fntLfpu3co1zCFe+AwYx
	 vBa9L4ZXJ8gtQQq1umpeJJVixBEI6sMFiHc+Xmn+hV7iSstix/EWBbby5zbwpGU0tB
	 tgb4Xq7adoS/qsA9BjaXT/39RevitV86cNNLFoudPiduTpZbcZP/pval+cvtlaXXA7
	 qYyRkn4NVF92MHBQc2qCcUz0w7PeQEZP/JHjXWZJSqIGlX5QrZ9X0LVMxYd5l2kIhC
	 kSS2y6zTGacBY3m3Rpx5eUtENxy/f5iNtXUVcdZ5JVwm8J0FUBpEWS1MEXzDvmmg4Y
	 LU73EraQoC5Rw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 4/8] selftests/liveupdate: catch incorrect file
 accounting across kexec
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, kernel-team@meta.com, 
 Breno Leitao <leitao@debian.org>, sashiko-bot@kernel.org
In-Reply-To: <2d32f03a657786e0bd80ac64b6723c9ec1b9a1f0.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <2d32f03a657786e0bd80ac64b6723c9ec1b9a1f0.1797802756.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 16:35:44 -0500
Message-Id: <179788894483.2551658.3863805247396681837.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=9201; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=bp8h1D9EbsR2vYOzXi/ucvPtRe4zaEQBnOJ55sS6cJk=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZuzmj9Wv8p9ShLqu5Ln6XF8BcwVBP/J40hj9
 bfb17Fbx+WJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymbswAKCRC7dyhM23N6
 3ilfD/9vtdyyjqkR3Yd9iR91b59AsjAe0738cw1d0if05tU7agIW/cxDh9pCDVQrZIpAO8Y/VQe
 nSejDeysgeK2RWCrjQembnznxjG+Gp0dveCr0YIM9hqAxtvxi2KnVSd+ngbCGkxeE/VKxVLKyjK
 TylBW4cYLCpmd7F5wja3KgdqNzZcfFSlP+wYDSdim9yC/UVS/18Fjz1vwk0MnaijbO5jR1bYK/w
 nkSEDm9NfYM0Jx6dHvXl/Qwm89WGhJYsoHrTknCTivKW1jMwiBtD9hKKaajd0ZJFD4/kxZjI+cG
 tSKC8mfy7z8sNCmGEOCvapKfRgO7/L7/TQh7aX5iCnHn9V1YSDEtzKcsgP+1YwYwHp3lUYBFXKx
 nbSJeL1SA7VWyAhbYVtaEADJD1b85qg8uI0rnY1cZP49Cfqx++ouXlimpiSwT/f7OWW/cwd8f9s
 +io5DfayZmVKTAztR+PKdY/MooHQ1Mn0ufeo8B0HpdcmaeCf/LQh+o8rAkvrHBNoa2etmBKI1oP
 Ro3IgyA7ZRJPvTw4dzAeMdY54nrBu2k4SJK9d22ql/RoKZsNYa7EpZkwwFVXVG2JjJZQ+rBCOQg
 4oQ7Lbc92lP0Qh1pH5gxa2cUMcxEgIdK5SBvLJ89XqAbF58i4APUYYkMZh5+mv37vSAP/u9smNv
 jdh7eB0VwCVh2Cg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4035714000B
X-Rspam-User:
X-Stat-Signature: ku7b3jbh54nk5ffpkdx849gp7ar3brxm
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797888956-241081
X-HE-Meta: U2FsdGVkX1+lDK4lblJPKkd2xvhIrv7eyS4VytHT+xkbg/S2CNcoQ/Ty2KAOtPgTRdyNYkHKqRAzq0vdeYHb7bSpGS9OyOJ7vz4X2uW/czv3dxsw57Rjdzhf4ux6byIoEbzsDa5CPzO8UVaJk2tEFHTDyXE3rSiHyCyW3t1z5GUQi43EBxbq9g8nTRzBx5AQ4o9Sn0a5GCiErlhpTQMSVCD+BozHHm2snSSO51B7SjTRAX2aYQUBqnm97/xyX9kgddlYq4Q3XkTNRu7fjfxL+8lMz/NYAwp6JrqNlOprNp0HM7IghJCTHKLHlcuOEGX7ITgj7unvFC6QbvydjaQ+zfgGIU5LnsgxsL2Id+V//9vTHw+KKxdKTs6/D47A2RLjHpt3Y1mtNLczT5sjcPvlRVaYsXCdMh0ucP1y1v8PLEyknhKMD2vNK5Y/iAvyvg7Bn9jkGvqZTKWH3gJKUlQautCiTQQBCTT0XWbMKGtM2mqv4aGLh+rXqfxGC3zVcoaFYmdRXqWsiZmCAB3la/hdRXBiRhHQ3wNy+MuVQ+hLdxPvN39dyt/UyhDSCyJ4gAGmFeQIUE0bipV1JlN4CmH8kp6XXWa+wd+uaKABZ26LzM/BguZIdJ1VcXpfyADtuUYr6tske5xym7D9YfJJbbQ51ROlRCOXHGHEtUVyYZURPPbXq+g3xhRDOunLSLLcmgAqm9ACEj4tF9AQL7TCXJ/ZkUrMLJuqrCzQb5YqxympugIQwxBOnyLwGaW8axpCVDpBN1xgx3rLCAAJ8YGQWzqpe7+H0P2Ls9p3u8/4sqiKMuBYjNNxL24LKcqil5CMP4awe2wfFjKrLYRnQfWX+dgfCSprP4HNJV0d8u28i2XmZsWIJyRQRDopO/uzVDsRglF/X5gn7maInv7N+l5ztQFGyhaVzjDeAAlWDqqON3FSTba/0mQ2vtAOKNZ/eU1nllQ4LyUuuufcrWKOR1a8FGZ
 9QN05u1z
 TcmAUEhL4VjVTQ7pGBEufH1jVDyGxwD81PqtCEGOUij8uwqpyQioR1RpZq05jiGzlOh0gc5qWzpQSXdXP3hxiCE7AwKnnN/v5G5g5y/q0jBFq7QMNForlM/HsVuiMHr5jKEyLykiO8ME023WD2ObiPPP5QW9GzFxvWVZFAhtWvUoHBOkyZa0ptWWLyUuavJwiriJ+wDUNuBy28l7lwMBu64Xdw8OONAFc4XfUb3yFZrnNVd9Q8gmDIfzlkioSBHyawaOnDVTArTX2xXkrIH2zwLcEsaA8W1i7HVvHZDdznxIkDzqmcBVbF85ZXfQr77BII0Um0vVN+bvd5G7+wIgG7rTAh3/VsxnihwZy8MCNdVzIY3HHHFQ8CSRUoP8PaUnk9BVd+Jl+Wdx2Dswnlr4gU1b5wv3ZiFuQ34FoBuXacm4ESwNRQzLmfDJQHqbnsIpP2eFl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Check that each retrieve is counted while the session is still open.
> Finishing the session should count its unretrieved file as dropped,
> while a file in an unclaimed session should still be held.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  tools/testing/selftests/liveupdate/Makefile   |   1 +
>  tools/testing/selftests/liveupdate/init.c     |   5 +
>  .../selftests/liveupdate/luo_handover_stats.c | 198 ++++++++++++++++++
>  .../selftests/liveupdate/run-vmtests.sh       |   1 +
>  tools/testing/selftests/liveupdate/vmtest.sh  |   2 +
>  5 files changed, 207 insertions(+)
>  create mode 100644 tools/testing/selftests/liveupdate/luo_handover_stats.c
>
> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
> index 634211c66652..78a4419ff610 100644
> --- a/tools/testing/selftests/liveupdate/Makefile
> +++ b/tools/testing/selftests/liveupdate/Makefile
> @@ -2,6 +2,7 @@
>  
>  TEST_GEN_PROGS += liveupdate
>  
> +TEST_GEN_PROGS_EXTENDED += luo_handover_stats
>  TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
>  TEST_GEN_PROGS_EXTENDED += luo_multi_session
>  TEST_GEN_PROGS_EXTENDED += luo_stress_sessions
> diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
> index fb08bd58b9b9..31bd8f0ec3a9 100644
> --- a/tools/testing/selftests/liveupdate/init.c
> +++ b/tools/testing/selftests/liveupdate/init.c
> @@ -37,6 +37,11 @@ static int mount_filesystems(void)
>  		return -1;
>  	}
>  
> +	if (mount("sysfs", "/sys", "sysfs", 0, NULL) < 0) {
> +		fprintf(stderr, "INIT: Failed to mount sysfs\n");
> +		return -1;
> +	}
> +
>  	return 0;
>  }
>  
> diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
> new file mode 100644
> index 000000000000..c465a938ec99
> --- /dev/null
> +++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
> @@ -0,0 +1,198 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
> +
> +#include <fcntl.h>
> +#include <limits.h>
> +#include <stdio.h>
> +#include <string.h>
> +#include <unistd.h>
> +#include <libliveupdate.h>
> +
> +#define LUO_DIR "/sys/kernel/liveupdate/"
> +
> +#define SESSION_CLAIMED "stats-claimed"
> +#define SESSION_UNCLAIMED "stats-unclaimed"
> +
> +#define MFD_RETRIEVED_TOKEN 0x51
> +#define MFD_DROPPED_TOKEN 0x52
> +#define MFD_UNCLAIMED_TOKEN 0x53
> +
> +#define MFD_RETRIEVED_DATA "retrieved before finish"
> +#define MFD_DROPPED_DATA "never retrieved"
> +#define MFD_UNCLAIMED_DATA "session never retrieved"
> +
> +#define STATE_SESSION_NAME "handover_stats_state"
> +#define STATE_MEMFD_TOKEN 997
> +
> +/* The first open starts deserialization. */
> +static char state_before_open[16];
> +
> +static void read_luo(const char *name, char *buf, size_t len)
> +{
> +	char path[128];
> +	ssize_t n;
> +	int fd;
> +
> +	snprintf(path, sizeof(path), LUO_DIR "%s", name);
> +	fd = open(path, O_RDONLY);
> +	if (fd < 0)
> +		fail_exit("open %s", path);
> +
> +	n = read(fd, buf, len - 1);
> +	if (n < 0)
> +		fail_exit("read %s", path);
> +	close(fd);
> +
> +	/* A full buffer could hide the rest of a malformed value */
> +	if ((size_t)n == len - 1)
> +		ksft_exit_fail_msg("%s is longer than %zu bytes\n", path,
> +				   len - 2);
> +
> +	buf[n] = '\0';
> +	if (n > 0 && buf[n - 1] == '\n')
> +		buf[n - 1] = '\0';
> +}
> +
> +static void expect_state(const char *state, const char *expected)
> +{
> +	if (strcmp(state, expected))
> +		ksft_exit_fail_msg("state is '%s', expected '%s'\n", state,
> +				   expected);
> +}
> +
> +static unsigned long long read_number(const char *name)
> +{
> +	unsigned long long val = 0;
> +	char buf[32];
> +	char *p;
> +
> +	read_luo(name, buf, sizeof(buf));
> +	for (p = buf; *p >= '0' && *p <= '9'; p++) {
> +		if (val > (ULLONG_MAX - (*p - '0')) / 10)
> +			break;
> +		val = val * 10 + (*p - '0');
> +	}
> +	if (p == buf || *p)
> +		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
> +				   LUO_DIR, name, buf);
> +	return val;
> +}
> +
> +static void expect_count(const char *name, unsigned long long expected)
> +{
> +	unsigned long long val = read_number(name);
> +
> +	if (val != expected)
> +		ksft_exit_fail_msg("%s is %llu, expected %llu\n", name, val,
> +				   expected);
> +}
> +
> +static void expect_counts(long retrieved, long dropped)

Nit: use unsigned long long here to match expect_count().

> +{
> +	char state[16];
> +
> +	read_luo("incoming/state", state, sizeof(state));
> +	expect_state(state, "deserialized");
> +
> +	/* Three sessions, including the one carrying the test stage. */
> +	expect_count("incoming/sessions/count", 3);
> +	expect_count("incoming/files/count", 4);
> +	expect_count("incoming/files/retrieved", retrieved);
> +	expect_count("incoming/files/failed", 0);
> +	expect_count("incoming/files/dropped", dropped);
> +}
> +
> +static void run_stage_1(int luo_fd)
> +{
> +	int claimed_fd, unclaimed_fd;
> +
> +	ksft_print_msg("[STAGE 1] Checking state on a cold boot...\n");
> +	expect_state(state_before_open, "none");
> +	expect_count("incoming/sessions/count", 0);
> +	expect_count("incoming/files/count", 0);
> +
> +	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
> +
> +	ksft_print_msg("[STAGE 1] Preserving two memfds in '%s'...\n",
> +		       SESSION_CLAIMED);
> +	claimed_fd = luo_create_session(luo_fd, SESSION_CLAIMED);
> +	if (claimed_fd < 0)
> +		fail_exit("luo_create_session for '%s'", SESSION_CLAIMED);
> +	if (create_and_preserve_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
> +				      MFD_RETRIEVED_DATA) < 0)
> +		fail_exit("create_and_preserve_memfd for token %#x",
> +			  MFD_RETRIEVED_TOKEN);
> +	if (create_and_preserve_memfd(claimed_fd, MFD_DROPPED_TOKEN,
> +				      MFD_DROPPED_DATA) < 0)
> +		fail_exit("create_and_preserve_memfd for token %#x",
> +			  MFD_DROPPED_TOKEN);
> +
> +	ksft_print_msg("[STAGE 1] Preserving one memfd in '%s'...\n",
> +		       SESSION_UNCLAIMED);
> +	unclaimed_fd = luo_create_session(luo_fd, SESSION_UNCLAIMED);
> +	if (unclaimed_fd < 0)
> +		fail_exit("luo_create_session for '%s'", SESSION_UNCLAIMED);
> +	if (create_and_preserve_memfd(unclaimed_fd, MFD_UNCLAIMED_TOKEN,
> +				      MFD_UNCLAIMED_DATA) < 0)
> +		fail_exit("create_and_preserve_memfd for token %#x",
> +			  MFD_UNCLAIMED_TOKEN);
> +
> +	close(luo_fd);
> +	daemonize_and_wait();
> +}
> +
> +static void run_stage_2(int luo_fd, int state_session_fd)
> +{
> +	int claimed_fd, mfd, stage;
> +
> +	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
> +	expect_state(state_before_open, "pending");
> +	expect_counts(0, 0);
> +
> +	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
> +	if (stage != 2)
> +		fail_exit("Expected stage 2, but state file contains %d", stage);
> +
> +	/* The retrieve must count before the session finishes. */
> +	expect_counts(1, 0);
> +
> +	ksft_print_msg("[STAGE 2] Retrieving one of the two memfds in '%s'...\n",
> +		       SESSION_CLAIMED);
> +	claimed_fd = luo_retrieve_session(luo_fd, SESSION_CLAIMED);
> +	if (claimed_fd < 0)
> +		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
> +
> +	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
> +				       MFD_RETRIEVED_DATA);
> +	if (mfd < 0)
> +		fail_exit("restore_and_verify_memfd for token %#x",
> +			  MFD_RETRIEVED_TOKEN);
> +	close(mfd);
> +	expect_counts(2, 0);

Worth also retrieving MFD_RETRIEVED_TOKEN a second time (checking 
files/retrieved stays 2) and calling luo_session_retrieve_fd() with an 
unknown token (expecting -ENOENT and files/failed staying 0), to cover 
both cases documented in patch 3.

> +
> +	ksft_print_msg("[STAGE 2] Finishing '%s'...\n", SESSION_CLAIMED);
> +	if (luo_session_finish(claimed_fd) < 0)
> +		fail_exit("luo_session_finish for '%s'", SESSION_CLAIMED);
> +	close(claimed_fd);
> +
> +	expect_counts(2, 1);
> +
> +	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
> +	if (luo_session_finish(state_session_fd) < 0)
> +		fail_exit("luo_session_finish for state session");
> +	close(state_session_fd);
> +
> +	/* Finishing the state session must not drop anything. */
> +	expect_counts(2, 1);
> +
> +	ksft_print_msg("\n--- HANDOVER STATS TEST PASSED ---\n");
> +}
> +
> +int main(int argc, char *argv[])
> +{
> +	read_luo("incoming/state", state_before_open, sizeof(state_before_open));
> +
> +	return luo_test(argc, argv, STATE_SESSION_NAME,
> +			run_stage_1, run_stage_2);
> +}

Calling read_luo() before luo_test() fails instead of skipping when LUO 
is disabled (or /sys is unavailable). Save any open error here and check 
it in stage 1/2 (skip if /sys/kernel is missing, fail otherwise).

With the patch 3 change, please also snapshot sessions/count and 
files/count here and check they are 0/0 in stage 1 and 3/4 before open 
in stage 2.

-- 
Pasha


