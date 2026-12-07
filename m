Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0DDED606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 05:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmjZhRTl
Received: by kanga.kvack.org (Postfix)
	id 28C1E6B05B8; Mon,  7 Dec 2026 00:17:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 264556B05B9; Mon,  7 Dec 2026 00:17:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 153146B05BA; Mon,  7 Dec 2026 00:17:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 902206B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:17:57 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2599D1A0812
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:17:57 +0000 (UTC)
X-FDA: 85516030194.12.D571E72
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 9A6061C0007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:17:55 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=cmjZhRTl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796620675;
	b=RyrUAbFCgT+dQ2/GaQ6RUrP8R/bRvVU02pbpDNJi0L1loN4s3WsusxTJ98xXO5tDiG/lIo
	XF4bQt83AQ0USA4lVrajErYPkE0IoCglvvXn5Aoq1LHyqQsePg1NEwzpYn0GKRzUKjgyio
	xGRpZTQt9PHUORCwDTaqtFJYDyJ9nwo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796620675;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=prU4QalC8do4bY8RJm97ARMzRCb+M2fOYVywC7jnAx4=;
	b=mldNzDAiHFgS1AhoEFlwN7Y99HX1gTgtG3WYg6nA3YVpAcjtAZ6TMe2cARcU156eJ40luR
	aNZF8jw/DBdJN1jsWxNWbDTWJCiVGOKBvzCi/80rz62bHwAKLGbGL3tdjr9Dmq1VkE9oK0
	RxJpOniezAO1qwxLe9O/Ay7pPsAtlfI=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=cmjZhRTl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C9F4561C5C;
	Mon,  7 Dec 2026 05:17:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14F9B1F00A14;
	Mon,  7 Dec 2026 05:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620674;
	bh=prU4QalC8do4bY8RJm97ARMzRCb+M2fOYVywC7jnAx4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=cmjZhRTl8AwlY4z1kglWmn8AfvvwCiRewxocsPhoG/MmK/RoRxrCMos46Bbg2oR/D
	 paDrBuSN4Kna+IvGxWH/BiXOnskuz1U2cXAf8ywmlCU0/3gxYTTDpltio/TmM9UD38
	 OiwJGjv0luZxPkj1XoWPhPlWQLUhTpn99AZHwb7sEFdbsNkpWgi7HRYOa4BRNlaAc6
	 nkvt+WFc5XRKmxelXs6Dzt46HW6lzsjo0NYbFF6/oD1o7cmzuN1oBuAWDsE1g6Fxmk
	 tL47/dXpcU4imvCaQYCA4Yg28IIts8oPYLclEzZUFcl66ZupyWL5ZotaWgQ1CMkNAu
	 t7NWdMtEp5nnA==
Content-Type: multipart/mixed; boundary="===============3765839995230791532=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <3cf2886caf7fb3e956d6c4e1f9561de52a43279f386f61111e0c7c20df1037bb@mail.kernel.org>
In-Reply-To: <20261207044042.3902629-13-jarkko@kernel.org>
References: <20261207044042.3902629-13-jarkko@kernel.org>
Subject: Re: [RFC PATCH v11 12/29] landlock: Use the common namespace use hook
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org, bpf@vger.kernel.org,
	containers@lists.linux.dev, linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	aleksa@amutable.com, alex@amutable.com, viro@zeniv.linux.org.uk,
	ast@kernel.org, akpm@linux-foundation.org, andrii@kernel.org,
	luto@amacapital.net, arnd@arndb.de, baolin.wang@linux.alibaba.com,
	bsegall@google.com, brauner@kernel.org, daniel@iogearbox.net,
	david@kernel.org, dhowells@redhat.com, dwmw2@infradead.org,
	dave@stgolabs.net, dietmar.eggemann@arm.com, eddyz87@gmail.com,
	emil@etsalapatis.com, ebiggers@kernel.org,
	georgia.garcia@canonical.com, giuseppe@scrivano.org,
	gnoack@google.com, hughd@google.com, ihor.solodrai@linux.dev,
	mingo@redhat.com, jmorris@namei.org, jack@suse.cz, jgg@nvidia.com,
	jlayton@kernel.org, jolsa@kernel.org, john.johansen@canonical.com,
	corbet@lwn.net, josef@toxicpand.kvack.org, a.com@kvack.org,
	juri.lelli@redhat.com, kees@kernel.org, kprateek.nayak@amd.com,
	kpsingh@kernel.org, memxor@gmail.com, lennart@poettering.net,
	liam@infradead.org, manfred@colorfullife.com, martin.lau@linux.dev,
	matt@bobrowski.net, mgorman@suse.de, mhocko@suse.com,
	mic@digikod.net, rppt@kernel.org, neal@gompa.dev, oleg@redhat.com,
	paul@paul-moore.com, ptikhomirov@virtuozzo.com, peterz@infradead.org,
	rdunlap@infradead.org, serge@hallyn.com, sergeh@kernel.org,
	skhan@linuxfoundation.org, song@kernel.org,
	stephen.smalley.work@gmail.com, rostedt@goodmis.org,
	vschneid@redhat.com, vincent.guittot@linaro.org,
	yonghong.song@linux.dev, zygmunt.krynicki@canonical.com,
	ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
	martin.lau@kernel.org, eddyz87@gmail.com, yonghong.song@linux.dev,
	mason@kernel.org, ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 05:17:48 +0000 (UTC)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 4b7payxrbpbw1r5d6u7uxmyecpdti8ay
X-Rspamd-Queue-Id: 9A6061C0007
X-HE-Tag: 1796620675-446028
X-HE-Meta: U2FsdGVkX19vR9Pw81g2kWcaWcJaf1QQL6rE2ny8h64pilJIFlTP2x+o7mMaQP6eYZ4rbNsrQauFbvn0yYw1msdQyDKYWcE9OxhAzuOBnXwMjqToB6LeTfPJAp1X3JrFsSvJTPuBG+2IR/bRHYRUV3i+g/JO9Tbj+N3J7s5ruOVUYX1WpC7LH3mDYNewdcx9sMeNSl4MiWeHqgKSh0PS2h5lsGITKLTa9Tut+ITo7Yo8jUudxkewMLxGssRRH4EnmwIhNaTOhzkAs7+a7C6btlZsC1+nojKHqXYTvdNBaGlzdGVklfXX0XAglv3lvUIp3jP/3pq9vI5tSoGsA0KTdJ3SQmdt06HhzdCXlMFQSPUSGIURFZqLUlfIEQrpiQYHRCHsFBKXD1RXzHI1W1htROEEIS7p7Aeer7ESZ1Z6IXxvhkZKryMqXGgBkPNNJj04rXyL2RBN0WA18CNTP2H4+oKKEftDMSHNH92bP865xTIPQKe+5K5ok1WBVpj1ziFnucKrKmSJJHFU2Hcu3NSl19DGUSomtp052wTVIkVAUxyjXpIWqFecy/VwEk+PhiWLqWW/QbK5LqwdMVt332IAXZD6Q10bC+A9TlQIeqR4Q9SkJi0a3MC4/lfnzIIBQld3q9rCxWd7l/E6M2WUvwqhvCJ1+SgnkWVYrps8IGM50RP7YkvRul3KPXFyoltHVenY1w28+w+rQ2yR1NozBEflRcwH/FlLfV7FqM7HHBlksA/4o5vHVz2xL+TCvXOP0HHEWAu0UzEnelkEKXNeXuDjY6nDoxUVQHuc82Tr9qMjAk//SKqVn7mneOztFQLylbP3J5fokZx/vmyshnTABA1sY3dGq7xMjXPL+qX62jzcPAG4yw/0i5/kYJgIBEd1LPsK+WUnRsVZtGX83/BpRzKVxlxip0Ej3jpoOT6bwoInb+LBya6n0G190qhZdmaH1sHAeZ2NqxfK8kB60gzqPXU
 wtC2PVBB
 /7gHF3v24KmjVLpZSKGlYkPxa7TmgEHdEx5S0/sO2G9rggLPRz3VCYg/yh9rba0uPfgoI+BhixGxd33zJwyiq4YP12IRex3nWuvP/61ioERTYhGZ1+2lxsAZfDej8B9UsMX3nXdP2jhdULvA/eGapR7uHCdShLnypyNTO3D30mH5gRBnDCpmTJd169wl9AouDQ6t980Mwb5xKMzPvanzs54sxHVt+HnXZ+uUFUP6fSmUxDPUfwnAlVbWL3npCqOsnTgTLT0kiV7b7WQu2O/q/mX9X4WpdU0Fru+ou+alpGEYfHc+Ji5SIKU2aTBABoWqw4fd9nobJg89Fex4BykC7dYWlGbIuzgy8xJahfZfoDBuHqDzcnVN/9/dwfPd2CjJZUPqImdVg0w6U7/PBNP0DyMwbx2YAvBAjANr3KJcouNk6fw1wu2LD7DV8uIAes78/0NJ5yBfoG3hUmffweZiuuWARm4VpzdkSe1/uqSY9dbN1sYV02YvfpywEi8blkvhoTHnvzVdvFlDjpEM+jKMyDcNW2lmE9TgJqZrY3p9vC65Wc1St5QoTJEq2aRZirkqtky2dRAJh4bJ902mcKTcF42XxYp19RwyGP7f7F2i0S41egQRJTSsow/KMBo1QKbg6G9DeH9k8W16LRAcT1wZY80n309PPeM3H21ntBemYtvb3TsnKAFuSEIcDZQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3765839995230791532==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> landlock: Use the common namespace use hook

TL;DR: Nit only: a selftest comment in ns_test.c still refers to the removed
hook_namespace_install(); it may need updating to hook_namespace_use().

> diff --git a/tools/testing/selftests/landlock/ns_test.c b/tools/testing/selftests/landlock/ns_test.c
> --- a/tools/testing/selftests/landlock/ns_test.c
> +++ b/tools/testing/selftests/landlock/ns_test.c
> @@ -768,10 +768,9 @@ TEST_F(ns_create, clone3)
>  }
>  
>  /*
> - * setns exercises the namespace install path: validate_ns() ->
> - * security_namespace_install() -> hook_namespace_install().  This is a
> - * different LSM hook than creation, so it must be tested separately for each
> - * type.
> + * setns exercises the common namespace use hook via
> + * security_namespace_install().  This is a different LSM hook than creation,
> + * so it must be tested separately for each type.

[ ... ]

This isn't a bug, but the comment above TEST_F(setns_cross_process, setns)
in the same file still refers to the removed function:

 * hook_namespace_install() in security/landlock/ns.c), so per-type variants
 * would not exercise different code paths.

Should this now say hook_namespace_use() (or check_ns_type())?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47752458542
--===============3765839995230791532==--

