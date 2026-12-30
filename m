Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4516B606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLQWoP1l
Received: by kanga.kvack.org (Postfix)
	id 5EF2B6B05BB; Wed, 30 Dec 2026 03:03:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 59EC36B05BC; Wed, 30 Dec 2026 03:03:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4DAE36B05BD; Wed, 30 Dec 2026 03:03:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3047B6B05BB
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:03:14 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A063280AED
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:03:13 +0000 (UTC)
X-FDA: 85599909066.21.A21ABE6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id D2EDE16000B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:03:11 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bLQWoP1l;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798617792;
	b=XP4891c58p86BgBjuQt9EQxZlROhxuAVkC4xGv5nUAxBaTP91hgcvLqXE2xPK+vmqmVbmX
	It5yYMpNTT9XFoWg6zCBtVCQWvSxo9QUGblrShUeSdSQ5yBEl1SKjyUg6RXrDIFVkSFkKC
	dGnXMtN0RIZfiVpRIbHZzr207ajoQCQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798617792;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3fCxZENAiO4nVcEi9Bc5w+FutDurtrMJW33DlXHPUVQ=;
	b=CI/oHm1Ydv2OWzAvO+oDmuHNl+rn5f3nfrnLWdY1C1DAXY4ARBWAMmmteTpzzPpMGJcwfY
	B1Fa0CQl1a57ZjiqiFKpzVt3WuR6eYge+LUVT4y3e6TKzZPjK0z8BbpY/1YVLxuYhqv3x9
	Iy22pU7tQiuhYTcsj2IwuAS6HcUkom4=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bLQWoP1l;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 623BB61849;
	Wed, 30 Dec 2026 08:03:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21FAC1F000DB;
	Wed, 30 Dec 2026 08:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617791;
	bh=3fCxZENAiO4nVcEi9Bc5w+FutDurtrMJW33DlXHPUVQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=bLQWoP1l6U634UXQ/OUxfRDb/Vq6pnO2IKIE4EyF6ByBiTxgQz6WUQBLnlxZIDvoj
	 GhHAWKjMkRURpEoDa3ROgGoVr5vExisaCxBfBoPEnCjdTr94XlwsLL9Wx4QEUo283l
	 hC7MlE/Xr2Jkzx4l56EGArcScBG9/F/yqCO4dtHK5AtweXnyK2Xfyy1pGOcNeoK2k1
	 oitxxgZhYaR2pfkqyWTTunV9bFtJcV2hn2WjZ59UMqaIQG4FGlEEnb+eUKiszFCfmc
	 8HvRbSAQ3hcZf+7m9TqiWJwvB0/ksCi9yEcJvq6X06qAdMRD0qCSdRv232dM1qauxo
	 Nnoh0rttKyyhQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 5/7] kho: validate the bootmem array address and
 length
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, arnd@arndb.de, bp@alien8.de, 
 dave.hansen@linux.intel.com, david@kernel.org, mingo@redhat.com, 
 pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org, x86@kernel.org, 
 baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, 
 hpa@zytor.com, liam@infradead.org, linux-arch@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, 
 nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <20261224202839.438231-6-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-6-tatashin@kernel.org>
Date: Wed, 30 Dec 2026 10:02:40 +0200
Message-Id: <179861776034.2345675.12384196765224233417.b4-review@b4>
X-Mailer: b4 0.16.1-dev
X-Rspamd-Queue-Id: D2EDE16000B
X-Stat-Signature: uscgdmtp6o7jg55b3cbrmqbt9ejwgqao
X-Rspam-User:
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798617791-871323
X-HE-Meta: U2FsdGVkX1/rtsAPazjulrtYPNINftdOsEObCFmbBzewcz2cl2yZNo18HPSJZMeqBguifUyLapCwXY/6oxj/n0hdVQIxkGqMHGfY0Pb1XrETWthd5fT+faDTiJJLcfw6I0uxuTAyHCiRh3aQJcCiT0ug+g0dJBlmYVnurdbVwQiacm1U8eomaWGLvV+QOQdTf3HVgwx2f89qiPLteKBvEhnxhixPLK/dNBbyytUdD2cN/vsF+BRiH2UzDCGcAtTW1gb6FYcQYhSVjyYKIn64XX40YKnyM1NzS/dtYfmDn/AUXryCh3ORp/2Yk4iPzzqKJ0ckKPoHncvSDYeradZewofRxP1zRa0z2oAqqpU3F2sW5tK6NI8A65e4suXKIuiuYZ7gc3/5Rdnb2xuBBk/NBLxoyo1hyGng/PlMxl8da72DUqjk9snM/iqZ3Djjt74HHTSjeEfDsbaZ6uV45EMDjazVsvIkGOexIcG2mPCCDWIbP0N/XBL2vNAlx87QH0kOpIWFZM7BzUAlA+Qhos5eDOcVN1khckPJY8y8T9Ihjr1RA1hZQqXAC7jjq7FPCV/OiagPGWc0GMtyaWZ5TV6FjXNgliBG60xu4h8tsopV1wJy16mOQ9Ez7ydHhjdDHw6xi4vDN7MIl/MFm16wkI8QznPB0hFJjm/NFhUuuE7bPh/8sJW+jxoIOtd8WESznliFS1oO3Dn0qGuS/Gz0/LSAc9apbO9BvhnDg646XyojBrtZZujZKGIqkJO7Qz/aXUhFVsi5cXgGVXwbtXnu73TQ6kr+Loi1yX7lpOzqd3tAZw7q0BASsfM8AkI5QsDO3Cy1gWK11gzUu3EohNndkaE2D5TWfvyw09JGDjIm33Hw6iyLtlGzLyHBIs7uMxjhw+xDTpBuyJ078ozvYsRUwau+qjHc7FJjO3B/qamMeXp7R9ACczuuRLbMC6CSnzwLg7NBRSS8m9LyQIk51FYVBnb
 DinRw1LJ
 edjoCluoKgEoTAt8WdCGl60/9hxOXzGRTEnFBdiBeoVbjDmfM6F3TVbB3bItKJHEFr4jqAax/vMSXAb1hxdWpUL95agA1tzN9M+A1Q8+sVLzo/5CGJLEPReW+ALcFt35WAwSeu/8cWJsvGLVKGDBqiVpcKqMnh7UUTt77NDXqnIFpRk0qQcJZ2CAQS9SC+1w53hePBFpsKxE2Id2jIL8c6EHbUzsKooEC3BlucTiaTZvhbGE4lI7ZuuT7KIFc5lZWFbEr6Jklx4+orO6M5I5Xcx2cgYvoRq2BExgZU5TETBVqjUfoPp4LZ/0mmqyArM+IGOGVcWoKTdDIVRRw8GOZOMJwuy52zAgSy5gtFSEC2tLbzJv+Y8en4ZRuRGbo5NcqHP8Jh69p/cgBWe78XGUxDESDabUk/qUqA4hA8GvJ4hhBO5LWDL9ifMdLrqpXedZugI8qX3M/u39t9jCNjc16NMzAaw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

> early_memremap() checks whether a range fits in a mapping slot, but it
> cannot tell whether the address is aligned for struct kho_bootmem or
> whether the length describes a whole number of entries. A partial last
> entry would be silently ignored when computing the entry count.

What is a real world scenario when this can happen?

> Reject a zero or misaligned address, an empty or partial array, and a
> range that wraps or exceeds one early mapping slot. Account for the
> offset into the first page when applying the 256 KiB limit. This lets
> kho report invalid handover data and skip revival without triggering a
> WARN_ON() in __early_ioremap().
> 
> Put the checks in a shared helper so the x86 decompressor can use them
> before choosing a physical KASLR slot. It reads the array directly,
> before the receiving kernel calls early_memremap().

Do we really need to touch the decompressor? Isn't rejecting handover in
kho_populate() enough?

-- 
Sincerely yours,
Mike.


