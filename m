Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8DFA5606A695
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7xgrhsu
Received: by kanga.kvack.org (Postfix)
	id AC1F06B05D9; Fri, 18 Dec 2026 14:19:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A73EB6B05DC; Fri, 18 Dec 2026 14:19:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E2506B05D9; Fri, 18 Dec 2026 14:19:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EE1296B05D9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:19:44 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 66274408FC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:44 +0000 (UTC)
X-FDA: 85558068288.20.709AD4E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 3BAC6A0017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:42 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W7xgrhsu;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf25.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797621582;
	b=MVg+O76u6DQ0AX0ChSznKQngieH8Z3B5HR4/kiTF0HEqTxAm7o/qfsw0gnonqyKCsqUlGG
	j2HzotNLwdoVC859DeHA4bpddKsOZPme9Q6sn2zyDGql+eVn9w05y99Nw+zvIfxomjgQWM
	0264u0BMcR6TzO7odOp/h5HEf8bICMc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621582;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=JLpW5xZhzsSvBjhAAMyUYwxVaiK6T8MToejqMnANwJA=;
	b=a0h49ZKTnFGX5ceGQ8IC2QVVWnFBwkCcNss1ZeHSo6MO4nZVZHhuhEp9LzNk9bthfATBkM
	6y8Znj+JcBuQ2SBz4GaOoSJ+XLqQaEOZYiRpDqTkpI4LlrJSi+7LhRofM8/9ngphQM0JuF
	nRicLAldcutrz6ee2tQasQlWKjE+7lE=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W7xgrhsu;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf25.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 86A1841577;
	Fri, 18 Dec 2026 19:19:41 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797621581;
	b=2bUeZ9wA+rq811sMCehiMQoOVR6fPZ1Tha2v3e0+UkPyoLglgU/tCNeoDrEIuWzDFVjg
	 BZhjOuRUYN/h7PqAWFsVBnHgk9BSKBQyB0zYSAbpHBgPzNfRmnOUucGRZyvOcZLj6Bb2W
	 Fhn9I9nCo5yjTAwDscv6dxOPl5yWmlw2VaBhmptZaoQDWaaEb2LE7C+m8DRS164ZNuFgr
	 4ZI1U8U1IRYg5VcvJfu3RWd2n81Ons3qW3Buy5xYGTA1tGSNd65oWLGHP+CkAEN4wkepe
	 49JJuEUX9QWNdy4dTo0y8Mbl1S1JfSp6iKeGJ3cP0/ISZU9KdB7Id4eT50N5W4xKdCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797621581;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=JLpW5xZhzsSvBjhAAMyUYwxVaiK6T8MToejqMnANwJA=;
	b=PfdoD2gyUpL28UQgiL4QMBShD4+wDTXdV3+MZktWLiMoWqfCbCAmh9x+oRHk9o12W4ug
	 dTDH854fZb2P4LqlOsSWKxjnalPjVwjVQSZB7vHRqgF82PNV/vOT2y5wITMFYUtCDQvt/
	 WOneVY0YZMX0qzvaYIpuOn7x+EHxbirZUIUDnfy4sy6FkYxRiYLnX5UyIQGd7sJRrNCG5
	 WjCvocsaeSBXhR5KAcgGFBMm4QkOpBbC3VgSOF973eDfvb8HQZ7Pi/pV6+WllQuSc5+3X
	 6mhYR4ZiNe9jf/kR64+pMEKu5UecTpo65fLnG2HCj+YeHixPdEMxDE6VzhGLdqAGl6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D09301F000DA;
	Fri, 18 Dec 2026 19:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621581;
	bh=JLpW5xZhzsSvBjhAAMyUYwxVaiK6T8MToejqMnANwJA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=W7xgrhsuS4cYSN3kePxWLmPw6Oy8BCQcURtYgqed24v6+T4O2oulpv6xbb+od0kOJ
	 i3xqq6V4MmV4l8rcdsxOf5OEXLrUt2Z3c2qQlVNCWuN+6MwX3zrfD/88yDoz6EjVx6
	 RkgN8GBInljM24mK5AjrFx4yHsTRA8hYGRMozXGuH+gbo1Ikvzr01Uq0998WdKzT5S
	 inDNdZ4oSsRhs1axmaWjFinPrswCeKteIlLapdwNmkb1t3L9p4ksv6xl9xsjNA3Apt
	 B+OCdQK6RrfmJmTaFOjw3Gmz+hfAJULJ0hxEC/RXFO4eH6V4e5VUcW2r5kO88ceZEg
	 yBKSCVcYY0rWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 315155548B;
	Fri, 18 Dec 2026 19:19:40 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Subject: [PATCH 0/5] Add tools/include to CFLAGS for mm selftests
Date: Fri, 18 Dec 2026 11:19:27 -0800
Message-Id: <20261218-mm-selftest-cleanup-v1-0-cbd99a2afcaa@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAD+HJWsC/yXMQQrCMBBG4auUWTvQBKrFq4iLJP6xI20smbQUS
 u9u1OW3eG8nRRYoXZudMlZReacKc2ooDC49wfKoJtvas7Gm52lixRgLtHAY4dIys8Eleu+j7Vp
 HtZwzomy/6+3+ty7+hVC+KzqODyMfg7l3AAAA
X-Change-ID: 20261218-mm-selftest-cleanup-1e7fbbbf250a
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Lisa Wang <wyihan@google.com>, 
 Ackerley Tng <ackerleytng@google.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797621579; l=2647;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=3f7BSo1tOkGGXpCnfnUVAZwvx9cEF1+9ZVcIFRc1T5k=;
 b=YP1PD5ZwU4RZLSURi4v9lKbXd8mTt4XGcf/ZZy5ijiz5QDB0FsUC4ylyqJS32Ej86/wL1xnkz
 blEl3ZmGOXyBio30dAwmRLnh7g36B3J67WycMPv56sEQH+grjTpS4Hy
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
X-Rspam-User:
X-Rspamd-Queue-Id: 3BAC6A0017
X-Rspamd-Server: rspam03
X-Stat-Signature: mkmb3wq867nt98tx6fzcyy6d4r9uhiuj
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621582-734286
X-HE-Meta: U2FsdGVkX1/sGire+dcLwRqPQTZDY0YfA5B8RxO4C2O5+Z0VlLyG8wVhd4lnJeIiSuny9PB/udHxqbCF8WnVdeTVeTz+hXISH+TbNdV4MLzbKbd9jQUHNHmPH8FfnQRkcm/DlIf5kxMWEE5IuHNsnXd2+v8nyskq4wO4sAR+fq12hFVXAUGxUcpyYCrE3p1kZ2urmO87PBqFXS6ljP7PLITY2hj4vtjNKPXlpsHc08z4deLuMwe9WCxFzaK2lsOflyCCGuOnBHvFc4rrMhJ0si3uRAv3JdaokiLBgfeLIDYbLDXAKyYibmn0IlMihMLFslXRqeT4wzPat384w4LNfeEgQLXSvcIgEHMbDs0ceGzyjXajr3FIfNKM5+rGRyZTGPxYUkAZF6QzsgsE5fBRWE+MErPiqqrdMLPqtBDzun/Cw+EuPyY5fxcz+mU2FzREcWy4Ntc4QojqtPMMEUiqJpezLl8JNb5T9WREXeWmHVQB7JLA6slvxKgx+MerPFM5GwYWL9U7yfgtwModiPHL1QF3ehNkopNj45SHBXsKvBG7dW8ctbGFOMedcpBHAjo0Q4IoFAvTSw3Wo57bgjDdvt8Q89MCA5gwFkLC75+IPO/twzoHgZ59416nmyfk+UBcwp/3vVByMDs/XgclQLFA6xOdet5nJk19jy3gnFV7VUNmdCE/FKqsbxJb5bNEJGqFl4eyhvEWUeycooFwqiLIvpOxmBGtXJAZqo2ybEfhQBMAz44LDpE1iVSRJkF/NNQ/VVAXOKa3hSdd28stGodmo8CaBh3+g1wo4lzdZzMCScVjw1XEeO2ARkh3VMwvcPnup2U8RN540DGK011nTKJfSDZzDLl+0w7iSezfAqmPBw/2pi/ZZvu/zJDRoCzUW3yGFxH6LgnKlGiQ6QhOYVUhCylZDSzJ29rXZGSr7PYTk5geAYi2dmhjUBUTzDk4Vs5A5gwfOmpqlvGn+/ppgqK
 LOjFCOPv
 JH5Y3aI/7mgwrnBOr/n05gbpLbVpRP2WnF/rTnQm2X6YOgIpmd51MjLqzq+kP1fPSDmx6InJbQxvakxo9t/CKdgHclDwbUgeGYR4aIboVXUNj7EdRtunTX/jKLXgxkT9l+hG9T6qZs9wAbkLTyt63r0suwgX6mz+6yFZBSF0aKy9N2opjXoMaDrV3N7BxH2b84+SiCfXXbgIx/5YGPpqc1G8G1lfRkSYF3po/P1GzWpkLUyRAdbyEp4JQlv9iwlNaFu8JucEz9sUZkz7FBvFpN+vz8YdxnQ5QB9Av5bRBgX8QatHIqD7cXBeYlZK4Gpj/qS537uMVoV2LLAfqXxdkcGnyIW36GCuNh1eOvs3aQoLahBfJs898OtN8m73ByRuZYt9MS4Y20ZoxFiBBXpxNhIf8XSJUKSWGUThr9dclVp3IPJ6Sy1DC8JReVB6y/oNuxXZZG+dt9Xj3JWb/rSVngLaHF+ZokZ+0m7CL+euHVb2wzmAv0JcQc7Z2KStoKqxp9Irgin6nhC8nOaIV83gBkHVT2qAsaoCTCgMr0izXlMyjdv4+nToMkMJjvi/wG1a+Jlq7/IscgupNaRwT60a6hRy+ouhA3sJMbEr+7ufOkTMtesX9M8q3FTl/KEIfxsAnESY5I9B4ZFI/M0Juqql/oGTmM21pV6ANwJmiBoXAJUjwOzPF9kW+uHCtCHnel7t92kez7CkhZzXFrZAYn5y1sRNOrHjjxzk0a79tBnhAny/mqCUVrd9AS5oIXpen5snwysDwPIuzKxcmRBwsNK7QsgaNxwhbfIT7BrvHIQL2c2/zseY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds -I $(top_srcdir)/tools/include to the mm selftests Makefile so
tests can reuse standard kernel-style helpers.

I also cleaned up existing local redefinitions I could find in
tools/testing/selftests/mm/, hope that helps :)

== Motivation

This was separated out from the HugeTLB accounting selftests RFC as suggested by
Joshua Hahn [1] so that adding tools/include to the mm selftests build can be
discussed and merged independently.

The same need also came up earlier during review of the shmem memory-failure
selftest, where David Hildenbrand noted [2] that fallthrough should come from
<linux/compiler.h> rather than being redefined locally.

Hence, copy the pattern from other selftest suites (such as kvm and rseq).

== Awkward pre-refactoring in patch 1

I would have liked patch 2 to be the first patch, but patch 1 is a necessary
pre-refactor because adding tools/include in patch 2 shadows UAPI
<linux/types.h> with tools/include/linux/types.h (which typedefs u64 as
uint64_t) and would cause typedef conflicts and -Wformat warnings in the
protection key tests. Patch 1 aligns the typedefs with those in the new header
before patch 2 swaps the local redefinition out.

[1] https://lore.kernel.org/all/20261214110452.500509-1-joshua.hahnjy@gmail.com/
[2] https://lore.kernel.org/all/8a99f753-0713-4194-8eb5-90da0724e647@kernel.org/

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
Ackerley Tng (2):
      selftests/mm: use barrier() and noinline from linux/compiler.h
      selftests/mm: use compiler attribute macros from linux/compiler.h

Lisa Wang (3):
      selftests/mm: use uint64_t and PRIx64 for protection key u64 types
      selftests/mm: add tools/include to CFLAGS
      selftests/mm: replace FALLTHROUGH comments with fallthrough pseudo-keyword

 tools/testing/selftests/mm/Makefile          |  2 +-
 tools/testing/selftests/mm/cow.c             |  3 +-
 tools/testing/selftests/mm/gup_longterm.c    |  3 +-
 tools/testing/selftests/mm/memory-failure.c  |  3 +-
 tools/testing/selftests/mm/pagemap_ioctl.c   |  3 +-
 tools/testing/selftests/mm/pkey-arm64.h      |  4 +-
 tools/testing/selftests/mm/pkey-helpers.h    | 21 +++------
 tools/testing/selftests/mm/pkey-powerpc.h    |  4 +-
 tools/testing/selftests/mm/pkey-x86.h        |  2 +-
 tools/testing/selftests/mm/protection_keys.c | 68 ++++++++++++++--------------
 10 files changed, 54 insertions(+), 59 deletions(-)
---
base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
change-id: 20261218-mm-selftest-cleanup-1e7fbbbf250a

Best regards,
--  
Ackerley Tng <ackerleytng@google.com>



