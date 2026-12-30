Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E641E606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 09:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fsbK5Loy
Received: by kanga.kvack.org (Postfix)
	id 0D3C46B05B8; Wed, 30 Dec 2026 04:19:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0AA696B05B9; Wed, 30 Dec 2026 04:19:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EDD106B05BA; Wed, 30 Dec 2026 04:19:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C2E906B05B8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:19:33 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0DB8840B55
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:19:33 +0000 (UTC)
X-FDA: 85600101426.29.05E34D7
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7BA97140005
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:19:30 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=fsbK5Loy;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf23.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798622370;
	b=LWaSPlTBw1ZQDS8ipOWR60MONwVfPcohqTlNKD4dlAA+QJ9B9M9CYQ7zxS2uVZh80caFCd
	sI9OtD3PoPNKAY/4WePKwpF6hUWC66DZlNR2Ti3q1mpyvY7iaaDJtOEsU1mvNpUsqzoJ7M
	7MXF+JhV+F0paypvxkorAG/vcCzpypE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798622370;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rx81/U1B5LOlpAUVGRT/Br6pL1nG10nh18RJm9VCBD8=;
	b=jkBeZEAqw0XsDgIBfb1Ne99OpXDQ/oH8YdbKFy5NqrNjxurGg5uvGMLlP/QelsjadWGnyI
	AJkNOzY4/eDyZrUGaDtNkGYYr01ZflyJGBUnqWdB4CyPSKK8AX28ABC8bpeTe0CPxGryoy
	WnDJNcnqqBHHe+xMFgGgmLBBXi7gC4M=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=fsbK5Loy;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf23.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622369;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rx81/U1B5LOlpAUVGRT/Br6pL1nG10nh18RJm9VCBD8=;
	b=fsbK5LoyA2W053KHL6ShyCvN3oSIwhVzjd8hJkiNGqY42ufGxFVBNb1aJPrTBYUaf2Ghvx
	hnwpBNdj50mfnoEspOUeqAeCnElINc3gEDCAd1nUCeaEC+X/rDikYUAa7IZFgMDltSopfa
	GbHMCj3XNLlrXDuW8RYIyEzDDhe78Wo=
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com
 [209.85.215.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-508-7kEES6cvNkSa6Nie-TgbfA-1; Wed, 30 Dec 2026 09:19:28 +0000
X-MC-Unique: 7kEES6cvNkSa6Nie-TgbfA-1
X-Mimecast-MFC-AGG-ID: 7kEES6cvNkSa6Nie-TgbfA_1798622367
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb86c39250so4335999a12.2
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:19:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622367; x=1799227167;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rx81/U1B5LOlpAUVGRT/Br6pL1nG10nh18RJm9VCBD8=;
        b=WWykD9aPRMTkMDvUNrZl1S/Ej7QgtloGbJQwa7jDYZW/tJzX/g5/Orz++w+3Dm8fC8
         x006ZWW7e0trxFGYvyI9XMkLIBmE6vjqkGd6BcZyeQExZm1YXt48cn8mUpnqaGc7EPSd
         1jFHPyQdkGnt6KJ1E3cHsUXTNlkJU33K9j8ENqk3mVp/J08JaEBUM7+QVrWiXA7COslg
         J36mTjOfZxQ4VDRiUC7Bp7yAhNqxQh30ts/fEhhz0jujPz1MI1tAvp7ba5f+4YU89FnO
         3aagUmy5BNlPdJSJUV2e4gsHG0tYWiUPVVp0F5fxXwKG3A9+80ptWXKQBsKt/Xt15oCy
         K/Cw==
X-Forwarded-Encrypted: i=1; AL+hErGsPLDzqHVF6fwHizNY9JTCEtouWoS4MSDHXQ+mMDGrrN2r8AHQPBmHQAlifURXmI2cFqvAwVMs8A==@kvack.org
X-Gm-Message-State: AB4q+uFpRyT4yaEt5fDecD/CBGXLGWLxp3kbaD3fEN9wWpq9j58MN8hF
	xjSEgCeU1AM1L3Jd6kA4zwDsQKyAIxqqy1+Pzp590ZNErua4mL6KcszPbQvZw5Xd/jHLrTjqpWK
	uKg8Z03pncMctxxGxUNoRKICfvwY2YhO+Pwr4RVwcbltCcEvC8oPQ
X-Gm-Gg: AZFdTZcnTANANLWpy1lz6VXWBGaRCt1lqwECzF6ZJybSMG0iGIOg7DsJ5JQwhAGbutr
	F7VC1pOrzVNHEI42PltLWLW15NHu3wGGIOK9EfXKSisn3pSALbDGimZVpCey37bLQ9x3ypTRb3O
	Urrfl9HkzAZ9pyjpecoSzV0giIeZJfuA6KBXYXT5dXwt0h3voT19JqMRaQuHgCAj0jyiZuuTUkQ
	qee2aYhwCGe5hkV9Cr4iSv5CpvN4IAlc1aSLOf+dr+sSOHkLATsLc+g6SifL/qZkYb2dg+orKYU
	uBT4a7+AssduXxHRfw2xAv1N/22iuwBo5eP0i78gVLzVBrIU8meCUKiV3o0NCCpdbLWLUyqsoem
	cNS0Fv8HU13EfhT6bscfdTGiR6iqN+fwqI2E1B50+84jycY7z2G8rp4/p6Qa7hjy3V/tg8L1lOt
	UKWvPT+G7qENa/WaTeWHSifuQReNmArWyTMNbDCKaPMj7gGwMUkoXo+8g=
X-Received: by 2002:a05:6a20:7f93:b0:42d:bae9:af with SMTP id adf61e73a8af0-430dd91b63cmr22607339637.60.1798622366768;
        Wed, 30 Dec 2026 01:19:26 -0800 (PST)
X-Received: by 2002:a05:6a20:7f93:b0:42d:bae9:af with SMTP id adf61e73a8af0-430dd91b63cmr22607296637.60.1798622366259;
        Wed, 30 Dec 2026 01:19:26 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a258sm23610470a12.8.2026.12.30.01.19.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:19:25 -0800 (PST)
Message-ID: <7ed410b2-0245-4206-98c8-30b2776bcd99@redhat.com>
Date: Wed, 30 Dec 2026 14:49:16 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/8] selftests/liveupdate: catch incorrect file
 accounting across kexec
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <b1db9f8c2ad58a54b0729b61b99fbb0e88e32c66.1798561164.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <b1db9f8c2ad58a54b0729b61b99fbb0e88e32c66.1798561164.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ylEiHJjp7VdM3T6S8G5E6yWIYUPvAlfT5Ph6FnyFzh8_1798622367
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 6kndqpaebrb3p19qzqreue9as8jagp4q
X-Rspamd-Queue-Id: 7BA97140005
X-HE-Tag: 1798622370-470784
X-HE-Meta: U2FsdGVkX18h/9rkM0npBwiF1Ll3lCYPtJpqdQCsnrPl8d9aULW4nxMl/AzksEveoMLQZ2ti0AvLsJ/DGUqJaaNHLatfoqh7sMH43yGhRczPG7WFTMz/22zWFI79q8jc/udmI0GmdVDVW1SsshfsLQu1dDOcGXbGUIYfOYkXVCHNOGiO5p8/3D3fxvzdvtOCIN9MLFc3jWRKvVQNnjtphfP2iel2iveHdhocHJqRSrHSdGbUcWIhK+40NucdbCstZB6iJ2djurzs4qmwMEzIDTO8+k/XUi0DAR80gP2wHBM5wvG5BenMrHUcqX54tYIqraoOyHyb77xaxW5VtrrWNV1tHcGKrTyoDjhDDtkq1x7nkDUSyHYXXeC4VdsS9Kp3HrxMnGBo2lz5//kADjKSTv5daqvLJE8KJVm45jtG+Oeuu55l0CdgsrXk9Qfdy+i/mK+FSjHMtItOrBR+2P1LosgxQQFdisRD1tIwKpcX31mAQH4hZqeKByyfK4sDz0gOrNNjM6yaXcVQfiIBfp0gsWJ7VXqJkUUjRssprAvJOI2Dzwh1fylw/B9CowNgUlcZZdWgk1Rs+yWnHV2dp9BFpYxGIarMST5jOR95xJOTqkr7Dvoed7YEdHuJ0xO+i1FEoLRIMYpSrifxbK5sz7tqo1cqT6/8NofI8rgBCYhVEcTlaYRL0nifVRySDw0stiztPYYCBIuDamITXJXeCsXirvmfuIgOpZAX75CUXiWifUn3atSjgdXxHiQGFNhlp6Qs2GjRWmZKXExWguyMJXeMRHFHhMBeRnXxsAzS6JNLJeMBk/f0WFnZkVsfd1Q+Z6W6ytpDh2fn1Fm0Jufg9Is3INCHmcvP8Cvr/8JnvsmLGMasq8bqthQXargnLegvAXgLSsHfOC8sWZyx0WV3iiTkPVZ6j5sUMGnWzyo/TYVkJu0eR49G+3MgH1KkTlAWRa5h4DzBCESKGH2FlmeBHsd
 LoNFFuY3
 q4emeQokxLEkkNMAc5bmgc8MCytj0erz6+MzD0VVyQ+6y+YGf2weG8z6VJm//CYp/s9zOgGD1ADHf9/lP+sezN65usHwbVniYFuev0l4cyHC19yhu5U4dI/upNXaE/2b7ZNR19cGLmzhdUzKxYVK3D5fIbR+uWm+vyX2+mINU6z9MJ0QsA5RbEGB5tPjGDV+TbbT6MJKbfcvoJCt0uJ0ly6vmYxnUi2OleCHZ8/AnJUqAEdE9szV+24bqDheEL45s4pZGi4XaJxEfX+ebfmS4mZWCiL0k/6U24GnF7bJBcArhuUq32xbPDu+LmnRf5v6u+oscFgUy5xGvBB+ym4KHMdIVnVndSm7lsWUkvb8w4biA3diT5+Tc2DH/gfGUIV2A6yDVxcldCsG0m1wvGzufLtN9tWc1R0H1UfUj0rbGrh6srsYJs2ZR8laLRDG4s/vOB+/HLxPa/JlzPn9eD0xOncKuBfU8DQmnafh8niNxdd7dR2Thcz9RBKSQ84rrJgE23gB4wTEJtCKXQaZjZLphNztB78v3Ed0EJ02R1cS11r5wqlNBmcKIgRL2wZZAks/kIX4JZeKcxnEYIh/+lm5ZxRRXAK61QMP1Ljhw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 29/12/26 9:50 pm, Chris Down wrote:
> Check that each retrieve is counted while the session is still open.
> Finishing the session should count its unretrieved file as dropped,
> while a file in an unclaimed session should still be held.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  tools/testing/selftests/liveupdate/Makefile   |   1 +
>  tools/testing/selftests/liveupdate/init.c     |   5 +
>  .../selftests/liveupdate/luo_handover_stats.c | 246 ++++++++++++++++++
>  .../selftests/liveupdate/run-vmtests.sh       |   1 +
>  tools/testing/selftests/liveupdate/vmtest.sh  |   2 +
>  5 files changed, 255 insertions(+)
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
> index 000000000000..4c23ad0c140d
> --- /dev/null
> +++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
> @@ -0,0 +1,246 @@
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
> +#define MFD_UNKNOWN_TOKEN 0x54
> +
> +#define MFD_RETRIEVED_DATA "retrieved before finish"
> +#define MFD_DROPPED_DATA "never retrieved"
> +#define MFD_UNCLAIMED_DATA "session never retrieved"
> +
> +#define STATE_SESSION_NAME "handover_stats_state"
> +#define STATE_MEMFD_TOKEN 997
> +
> +/* The first open starts deserialization, so read these before it. */
> +static struct {
> +	int err;
> +	char state[16];
> +	unsigned long long sessions;
> +	unsigned long long files;
> +} before_open;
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
> +static void expect_counts(unsigned long long retrieved,
> +			  unsigned long long dropped)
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
> +static void read_before_open(void)
> +{
> +	if (access(LUO_DIR "incoming/state", R_OK)) {
> +		before_open.err = errno;
> +		return;
> +	}
> +
> +	read_luo("incoming/state", before_open.state, sizeof(before_open.state));
> +	before_open.sessions = read_number("incoming/sessions/count");
> +	before_open.files = read_number("incoming/files/count");
> +}
> +
> +static void expect_before_open(const char *state, unsigned long long sessions,
> +			       unsigned long long files)
> +{
> +	if (before_open.err) {
> +		if (access("/sys/kernel", F_OK))
> +			ksft_exit_skip("/sys/kernel is not available\n");
> +		errno = before_open.err;
> +		fail_exit("access %s", LUO_DIR "incoming/state");
> +	}
> +
> +	expect_state(before_open.state, state);
> +	if (before_open.sessions != sessions || before_open.files != files)
> +		ksft_exit_fail_msg("%llu sessions, %llu files before open, expected %llu, %llu\n",
> +				   before_open.sessions, before_open.files,
> +				   sessions, files);
> +}
> +
> +static void run_stage_1(int luo_fd)
> +{
> +	int claimed_fd, unclaimed_fd;
> +
> +	ksft_print_msg("[STAGE 1] Checking state on a cold boot...\n");
> +	expect_before_open("none", 0, 0);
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
> +	int claimed_fd, err, mfd, stage;
> +
> +	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
> +	expect_before_open("pending", 3, 4);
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
> +
> +	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
> +				       MFD_RETRIEVED_DATA);
> +	if (mfd < 0)
> +		fail_exit("second restore_and_verify_memfd for token %#x",
> +			  MFD_RETRIEVED_TOKEN);
> +	close(mfd);
> +	expect_counts(2, 0);
> +
> +	err = luo_session_retrieve_fd(claimed_fd, MFD_UNKNOWN_TOKEN);
> +	if (err != -ENOENT)
> +		ksft_exit_fail_msg("retrieving unknown token %#x returned %d, expected %d\n",
> +				   MFD_UNKNOWN_TOKEN, err, -ENOENT);
> +	expect_counts(2, 0);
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
> +	read_before_open();
> +
> +	return luo_test(argc, argv, STATE_SESSION_NAME,
> +			run_stage_1, run_stage_2);
> +}
> diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
> index 834da0594fd7..4f99a8160c85 100755
> --- a/tools/testing/selftests/liveupdate/run-vmtests.sh
> +++ b/tools/testing/selftests/liveupdate/run-vmtests.sh
> @@ -16,6 +16,7 @@ failed=0
>  skipped=0
>  
>  TEST_NAMES=(
> +	"luo_handover_stats"
>  	"luo_kexec_simple"
>  	"luo_multi_session"
>  	"luo_stress_files"
> diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
> index 70a8d978077a..eaab277eb978 100755
> --- a/tools/testing/selftests/liveupdate/vmtest.sh
> +++ b/tools/testing/selftests/liveupdate/vmtest.sh
> @@ -150,6 +150,7 @@ function mkinitrd() {
>  	cat > "$workspace_dir/cpio_list_inner" <<EOF
>  dir /dev 0755 0 0
>  dir /proc 0755 0 0
> +dir /sys 0755 0 0
>  dir /debugfs 0755 0 0
>  nod /dev/console 0600 0 0 c 5 1
>  file /init $workspace_dir/init 0755 0 0
> @@ -162,6 +163,7 @@ EOF
>  	cat > "$workspace_dir/cpio_list" <<EOF
>  dir /dev 0755 0 0
>  dir /proc 0755 0 0
> +dir /sys 0755 0 0
>  dir /debugfs 0755 0 0
>  nod /dev/console 0600 0 0 c 5 1
>  file /init $workspace_dir/init 0755 0 0

-- 
Regards,
Mukesh Pilaniya


