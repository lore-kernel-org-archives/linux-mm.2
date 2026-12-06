Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0DD27606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 14:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=jP5mkxV8
Received: by kanga.kvack.org (Postfix)
	id EF94C6B05B2; Sun,  6 Dec 2026 09:03:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E82A26B05B3; Sun,  6 Dec 2026 09:03:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D71EA6B05B4; Sun,  6 Dec 2026 09:03:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B228C6B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:03:51 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2AE1A1A073C
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:03:49 +0000 (UTC)
X-FDA: 85513726578.29.76ECAF3
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	by imf11.hostedemail.com (Postfix) with ESMTP id 667E040009
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:03:47 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=jP5mkxV8;
	spf=pass (imf11.hostedemail.com: domain of avi@scylladb.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=avi@scylladb.com;
	dmarc=pass (policy=none) header.from=lists.scylladb.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796565827;
	b=TdZ0sjmtY573r8vQrICBvKjkPYuwzd+oH0SwKHdlSFF+cGf59HkY3Nc8fiQtJOhBh88/Mv
	gaN4YoSbqsGa1Ya4jd1VVZrOe5zRBiLaEZkMM1aA2ql4UdOe8YvK5adK/segpZlOkJsZG0
	qY4cEb+FvJ7Vk1oyJc6gKm2OHBnTfmU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796565827;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=9KEokEE5Z642MCic05Fz/U4TWPcGZLEvR3IMTy6k0QU=;
	b=TVBWPIaOhm7Va/h6zADmgcM9PMv/BdzEwbenSKxgXghXrFNbvAxRqFK+u3jSdRjmrYQ4N5
	OFkOFgKrzdApKR4ZqT3+hHUg+Z/LKyHGn2HVGXAfCfD8/INcp9F3FvkLUcLTBYkNMGEIGi
	1lcDCocHhWUayUt7Q2UalA+8Iua+QRE=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=lists.scylladb.com header.s=google header.b=jP5mkxV8;
	spf=pass (imf11.hostedemail.com: domain of avi@scylladb.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=avi@scylladb.com;
	dmarc=pass (policy=none) header.from=lists.scylladb.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1393817f8f.3
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 06:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796565826; x=1797170626; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9KEokEE5Z642MCic05Fz/U4TWPcGZLEvR3IMTy6k0QU=;
        b=jP5mkxV81RN+qPEq1qUtn1u7ZJo4EZcWmfciO+cjKNLf6dhZdPsU1LhkvR6D0MI0g1
         yYa3x7skksScrXGLEkR5uf9UT7JlLi6CGZLog71UZF0VmqzWyKwpW0R1BYwwMY5vqFnw
         IbNclbcd3uMV8rRJ0CGFXW6Woimfnc7EeJyeXIi4x2QX8rqzaDpDCowKVq5ksH7506Uo
         Oham/DMYELuN4u0Wp8MLnCGpUHVwmMyNUSdctEazdeq1Ym1NE5FXQluEGy3k5RYO42v9
         cbnp17sl7NqQhefCZ5vcSgXInx+fOzBVgvNf1a1oZSTbNYsEZjPhl6K1u4ExqnRAoenk
         Uc7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565826; x=1797170626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9KEokEE5Z642MCic05Fz/U4TWPcGZLEvR3IMTy6k0QU=;
        b=YFuGsF4EPeqqeug3jXRMHsFdXrPCnOtUTgGCtGaJhd7ucPH5w9yw6scoW9wAx6WYAH
         ND2x6ZMkY/TIBjS2OC1dXn7r3APrgExF4sMXB0bxgGMxCWwhtuBTo9q2cZZxR/48h+3u
         LSL7YRdf4858Wb84aeaO6Eyqd1mT0U7/U/9H3h2wUB3dg0P62lUucKIsSx8vAk8y9Qmm
         Jp2laF55lqY4UtgJXKCpnX2+dR1ASLkHpXJj2lH/ApnsfiVlIDT9KaJJSBDjkA3/GC7s
         n8Xb4bHX604txkis8OqKurfg333rw7KEPKk2YuNlpSwhgZigpfbiBitKktltFJ7QJTxN
         f2Jg==
X-Gm-Message-State: APuU4Z8qbA2I0Jn9DX4pcMUYSE7J7kKtEwcqOLLDSdLkUTi7cF0V1D96
	BLMDLihzO3IVHUz2rs69QtYmjSFMGbUIjAu+sMeXbX8OwsHF/FdMpcVnbPq8RjGL/PShbM2jGY2
	PQBQ0
X-Gm-Gg: AZFdTZfPhCVQ2GEjuREia5sNXDS7W2eJYdu0DbUngcHUQO9XmpPQwP3xKdtE+ld1RyD
	EIyWmeIFW1GwKsQUn+gtnwW73wjGlxN9RYCIH0aLE2SH/hSySNRb+8H51fQ3SASgF75xcqu7w3l
	T6XmbpXTmWkDYQW4MUcaRHQkYJuSDWdQYknDo0ESJ4KaQE1jDcFy7CnX/YwqybDbexAMHprqRQE
	uHCzEDED+juq8Ot00xZBarr7y53j5KTu9WmYDix6qTIp3Xjxhsw7Ts0nMqLoVD82631Lij4S/sx
	3+J/c1Tno3xLjZN523Eu0dKdE+kiz7bGnwznFaYAkIsaaQpVufsjG9gQRiBExAfg20geBh1vrmw
	sFcbuVurfmJ14LlzPArWoxKvxG3S1QFxGnEC+pph5RTL2CWcES54xCcGplbiKq3I7OiqOhO7CpA
	7T2g8PYG+reA96YRJlp1jiBk6DNJ+7WB4MfjZIW8D/F/nUJ7tERUQFPLddjvgS7r0Fm0EqQ9Ghk
	VFfuStxgK5moCFrGxQ0/thncYfaTsAdYG5VsZZ0xnd0H2tXO27nOT1pQOedwkGlM3b6pBF2emiq
	rFES9D13fnsujEJLcVU7R1hLwwqbSNxBegX+2Z2bZW1gnTWL0FvyhUuTxzeRdTq4c6HZJeJ03oX
	LS54=
X-Received: by 2002:a05:600c:3556:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bbeb8cb001mr159647335e9.16.1796565825696;
        Sun, 06 Dec 2026 06:03:45 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3a92:194b::285:a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm319992815e9.5.2026.12.06.06.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:03:45 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-mm@kvack.org,
	kexec@lists.infradead.org,
	Alexander Graf <graf@amazon.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v1 0/2] kho: allow disabling at runtime
Date: Sun,  6 Dec 2026 16:00:39 +0200
Message-ID: <20261206140340.169986-1-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: o66frz6awnzbqf3ajtsdffdtxc3mfzte
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 667E040009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796565827-30529
X-HE-Meta: U2FsdGVkX1+qMdpvJr0l0jAHFxPxbmt3fUlfVEzrxnTt67Msn8oe7gGpP4FpvutnLZ7zg0FbqM6VvtC8L9ovbGH8vE2m0i+eB1HRryoZvfDql4Eg6T5dYRmwTKsIMXGmO+rvdKlq1S/T7tgWr9suJybZEJR8E9EeWYMk7mt5pk3aS2wDe/pCJkdH8M7deYtOzwk77jj0M4gxJA5OHnpE0qCxC0u3K9tIORpl5+A2mw0SErx1t75nkG+LyOpcY8Al0MGtZ4+h4/7rk0om02VP8A5SpPb4AHoRbB62f2XiFvfd07w+UCPj/FTblKgAYGus5MyvyJgl2GQI371W96TITBfSlHtVVAFCS9IVxxB6xnF7omjwdPcyQKZ7J3o5kbOJo8xhwB+/zul9lLOotpv4Yy2FNPkYpjnLk+xbyjCJV4LsHKLfRbCSXEk9C+OjX5gbRbAHnwyILc4tqMtBQwGsPfeqPJqEDFctMFvRNblZ8uBRgIXStlKsmVMSxYBIJP9Vu+LkR6tPlSzu0XM6oynI8r3/Hjzt0BPx8F1ncl8eZm0GDS/L4bW6QvG9i/pP4uVhO/46YiG0duqP0OBIm+/vv9D9AG+yctuk8kRF5OJZD27ND859i9jFCz0zwQlid7j2CvXDf/twhTAjq0MEIRGOmQB5a0uZXcjlLAMhHdWj675hE4oxauTJG2bBGvKH31fVDn1gHinTEahSA9473oo5op7Iiw18oFqc2P6pqB2FQaHvpfxcVFD4HFgm0+uMcmtDVRS+i1M/J+KqMIh9j29GBnbexxv5xYrC3fGzx73RPIWo2sIZwQKi2yrFaqMUqBct8zg8Ht0/vI9/RargD5G8If9n6kvIaUAKZks6JGZyosL1LyY1pD43uizMsPNsdYqY/ajmDbrTDN6VA94UFV7o1jd0jb080HVGYkvCPt0UQxQQ2KDSUUt1/Jf0PNsCmZ7uM8xUtZ10aVHR2Z6hyiP
 HoVKxtOH
 bsA6t8AUgBYB7Uw6DCWaf81V5TjTMhCb/9SVouCaQ0WordsCX2giHLXZpud+JQedcBqFVb3bHP/Ic6LsAzR1RAXub2nZl4XSHqPv4SfnRJklsAEO+ibWWmLXGnF4E9xso83AK6UJjj2vQX8wufsHppWLy8DSs41eLbMP83A4E3FA3FH7oEapC6YOyWWXMMJRP+JSI5mO9vh5QsShBXVIegMicgR+RNYVLXAsjshajhhH1s0ggmlUSvxaiZsy4MEteJ1j4N2PzQ3Y7c48jhvwoV97tn5dYnQFuX2MfEi0/dSXe/r5q3fq2LS1495uU0A0HwihohreQkAwKJVa3DEUyPsBW0VNWRkiT1MY8NxwZnnqhuDUwy0fpPRN6361v6HwyhJ7uZtn9y4IhMkj7WBV2wHi3oGNlOKNXja/sNXr6EF1XOtTGrfZdCGXqKBa6dBbRm5LVEHr0teSavyRn/D2gZ4873exEsFZA++SON4UNZ4i0vdUbCkQEqQ4CdPRcPTzILdcYzNrZaTkc+Z0R+iVGp/BuGDs/EH0kIfECE1QByMSMBvmDI01o4LnROb4/c0j51ktDseAnFbhq53pTcAr30pufg3wmGtWmVgBbne9n2XKfqY9sOwPRuwF/FVG+JwxDJyc/AY1sYDkdWMGcMjw/MP14C//S0dFZ1ssDETc7jzw1MaMJz9G806SWHxFSeHU1ExTpt7ENYdVn8D5cQV/SmmLAMO9kPBbdCozt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Avi Kivity <avi@scylladb.com>

KHO requires a bunch of memory to be migrateable. This conflicts with
applications that preallocate and mlock the majority of system memory;
they may start, but any reserve they leave for the kernel will be
shared with this reserved movable memory, and OOM will not be far away.

Since distributions are moving to default KHO to enabled, add a way
to back off without resorting to a lengthy system restart.

Avi Kivity (2):
  mm/page_alloc: add release_cma_pageblocks()
  kho: allow disabling KHO at runtime

 Documentation/ABI/testing/sysfs-kernel-kho    |  12 ++
 .../admin-guide/kernel-parameters.txt         |   2 +
 MAINTAINERS                                   |   1 +
 kernel/liveupdate/kexec_handover.c            | 125 +++++++++++++++++-
 mm/mm_init.h                                  |   1 +
 mm/page_alloc.c                               |  69 ++++++++++
 6 files changed, 206 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho

-- 
2.56.1


