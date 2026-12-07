Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C39D606A338
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 23:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FN4gUNuj
Received: by kanga.kvack.org (Postfix)
	id E46166B00EF; Mon,  7 Dec 2026 18:15:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF6BC6B05B0; Mon,  7 Dec 2026 18:15:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D34096B05B3; Mon,  7 Dec 2026 18:15:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A95376B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:15:05 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 201EFC0B3B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:15:05 +0000 (UTC)
X-FDA: 85518744570.09.502954E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 581E2A000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:15:03 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FN4gUNuj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796685303;
	b=MYttBrJsBxPc6HLCc/C2Q7UFJ0mfilfo0oLE9g07kwFMuus9SnG03wDITUh8FPuuCfWlAS
	v3b3vGuBGSvGyh1tenFtdO2W5JnckAVkJLg0roQDh1/obL4v81IF+V6wAz+sOhRQjLmntL
	MbXf1UbDhizf2XgUqSBQJPZIjM6g6vA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796685303;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mqr8KYbXXi/m1tzZANFq4xuJxq3jkvPBeSnI83MbHrs=;
	b=ZrSxEoMGQZOwR1fZwG55dUSNEyL0gfBxyv57EHwGIqWPaxl8HWg8LrEPuAyOaEKADeCFUU
	NUOsNygmEmbfjLqcnM46b4eIMNBiUqd+Z7++p1FT046rxRA57UB8temmmqYPkQn3xGjSxt
	KqlXzmYqEdqZ3olc5D0aDqbmoP5giIo=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FN4gUNuj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CEF3A60E5E;
	Mon,  7 Dec 2026 23:15:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 058011F00936;
	Mon,  7 Dec 2026 23:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685302;
	bh=mqr8KYbXXi/m1tzZANFq4xuJxq3jkvPBeSnI83MbHrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FN4gUNuj9mZi3xNAc5UvtZSdUFPWPKC0gwjfe3KvqX1IRMm7duZ/VNfgBsGTWNrq1
	 IajIXunzC33nf1sIU0My9NLgW4cQ3fLTM8x+ufyOLGnUqkdv/G+jUv8Yzn616TSykK
	 3wnUYLqq0Zdp5VwmRoM+lK5u17FDibxh8Fm6D9ijZqef43VFwtMv5PJlguUigCkcOZ
	 gJJgBS/BS2yMO1yhE11X23rklhIQh/C8D5XdUVUpLQRHQJpsm5RSInWLv1w+dDaM++
	 i6OHNtakEkwPsiQRaZejdupjZ0BSXrNgaG7pf8sYPAoFRBlqKRSdDWobqcFaKoAs3i
	 7vWzHYTZjG0lA==
Message-ID: <sashiko-outbox-255368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 10/21] lsm: add security_bprm_revalidate_files()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-10-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-10-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:15:01 +0000
X-Stat-Signature: 8q8k8b5bu3sgbeqrn97jk149455ac6i5
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 581E2A000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796685303-230486
X-HE-Meta: U2FsdGVkX1+KT9+BfPnsQjCPANRfxQVROZON0oJOSSga+CON1tCuPKO1mB2jCbm8hzdHCNs56YE+fDDKA+x8MTgU1Gz29jljz6cgsUnVnpEHLhYcPsiOI+qtyefEcx1KZu6F2eYZ8A52kOEjAyjlFZgUs+R7m+mRwDOolo5rIWSKUBgoIU00z30QDgx4QTdz5hVpG6gkEa52o34gTlR+TnnOWW4vG65ZR3zbhFfDGYbtKCn5ktAGnq3385kqyEMBXw49rR+eq4Ngg8w3sEV8n1vOrHp6JFuai+QJO8PvoyTQvdNRVYZfZu0BBfiJQvDP1NvLLbIXSrVzzKmF26KV7NBjQfaG8RbIo1EC/D/mIYJW9H/HekpaFgToloGXlPYkE6APZQq0ltIi8r1mGYiA3IXp0pemffoDGMgxn/7keEpIXD98R2DldwwpNpucMz0Z8a+3EuAlpcLw+5kycIR4LgzuCS2VTALE4SwPGiSGNChKJlXpekjgmsZR7GLGJag5AI1ixMe98CWdEE0xQQWTV0AxvPeZu0eezmcF23bascrIgkQjmguaMWJp69ZIUDTLc77WciJN5e5mI5J3iwsWGHb6jMxx09fgJLLFG17I/Vgvhs02huHCrPxv7AJ4JGfE9+xCeKfzZt0TIuRDYmJ3tHHKwVxogMfXkhyWIZn6y3yPni80BchwlkIdey7M0WXndEF/CN2PAmWkGZZqBnVvjkaWYw0h5wOr81/jzaNxZkhsLHWz1zcxTdmoTGjTnqIWXiHwEvkmQFQWI33QFX0/z0zI8EwFEfFiGosvItMclFZ7+bZ9FpUHtHK6sV63zsrWE88+Z18cwDHqx7POa1DzOLy3M20BXNC2r8yGdR4mch6hYd29NEsVlNhtinualvFgAjRCbo3PgkEyDAvoUpHkJVRBZnBwj0iSmrlM+GaXQewAG+qgJvcSj7xY3C6mmqoG9OK1ZwczpQPd99OByON
 emb6Yae4
 xwImXQY9ddNW63OWs5mzrdVWZfHGg7N8EFJItxJKC3+TVXGobJTd69xeOu8QCs+5xyoiDELkbLPbSYZFtfa6+0dIXwTrwwlgSnOaL55XDoPuz3OtQykt/Pj88dWbNhVzfyUgdIBc4b9U/r6tGdOnOtiZq4ANA7bft6GKyzlOPPeLqaewylow0XbEuwnksN0R+hRv2jweWOt0cHks4kz4PomFcY6c8WJRbON+TaKTjqGjiR1M3KAPxT1XxyQL6h9HMPLXSkRy0uDheSftLBhixLEkAGG7oXR2+M7HiL+nVESlGYBiV2Zl0tPr2INle5YeHwcIoTNJ49rMDpLxkmJeNv39bAoT6hrhqfQlg1FoIsn1PLm/i3pdJeRMPjEiXH7uj9Q/U7YzP4Lt06LDoVGnq+1hVBnJxNFxAxJZom+vghiktrv2JSJZMIkuxW6qjEW2qzIM+eXUHImbm3zaHzQUmf0pUJQYHUxXuspRQ7FM+6Hq6BA60XEz34URRVqS88nKSTJb3q4nmf9UVx3u1yb5I3ZfnEB35STtJ/SNeVCOsbYAenq/pvg0MMWjGGOYg2KmarXu8xcTp4/Ur59zdtVzFoSnwVqv5DKoB4Ol4EurT+6Hy4C+BKuoDGR/CkqkC0VCczG5p/sScQYFpuK23uROwFGn/jit1gvAcORA8afj9oWqdJLdHaayaWjZJfRA5LOSvWZE5ndRPyIg1k0z0fp9aq/8qpfK4dczLKYDe5jobkb9CvXtlZK82bEHNJM4iZAYV7B0ZkqH1e+jGEvVvgASnTTwysm7jThdmFcL++pBJNwJoS5xqNHHDvVPZnVRgeKUqWqHCu3553NMofxqKjZwo0F5QSEf2NiT3D3mIyO5EljKqTLl4ohd2AV0WVuiEHJIZn3B1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] exec: alloc_bprm() comment omits
  security_bprm_revalidate_files()
--

commit e64c2db5f500b39a4e537b88645c94886902c1f0
Author: Christian Brauner <brauner@kernel.org>

lsm: add security_bprm_revalidate_files()

This commit adds the security_bprm_revalidate_files() LSM hook and calls
it from begin_new_exec() after close_cloexec_files() and before
exec_mmap() takes exec_update_lock, moving the task rename ahead of the
new hook while keeping perf_event_comm() after perf_event_exec().

> diff --git a/fs/exec.c b/fs/exec.c
> index 87b78fce609de..29c81c39bc3eb 100644
> --- a/fs/exec.c
> +++ b/fs/exec.c

[ ... ]

> @@ -1217,11 +1219,52 @@ int begin_new_exec(struct linux_binprm * bprm)

[ ... ]

> +	/* Let LSMs revoke inherited files the new creds may not use. */
> +	security_bprm_revalidate_files(bprm);

[Severity: Low]
Should the AT_EXECVE_CHECK comment in alloc_bprm() also list
security_bprm_revalidate_files()?

That comment enumerates the security_bprm_*() hooks that are not called
under AT_EXECVE_CHECK, and security_bprm_revalidate_files() is skipped
along with them since bprm_execve() returns before exec_binprm().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D10

