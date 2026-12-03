Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54AFB606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byJ4uC1a
Received: by kanga.kvack.org (Postfix)
	id 4AC686B05D0; Thu,  3 Dec 2026 09:26:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4840B6B05D2; Thu,  3 Dec 2026 09:26:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 39FEF6B05D0; Thu,  3 Dec 2026 09:26:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 107D36B05D0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:26:16 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 34516C075A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:26:15 +0000 (UTC)
X-FDA: 85502896710.20.B4E2CBE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 87F48A0012
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:26:13 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=byJ4uC1a;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796307973;
	b=KanuebKJ2+fpe4n11w1u4igY9ieBXGT8FtHKCochdVmxL63Aw0ucPOhFsTzCL5ORV6oSzY
	o+PqvpI0oV3ILZ1uow1HAOdu0howm482bXCVFl/9uWgcha0s7s1lqJFhMrtoccGSfwbguq
	tR4vUwX6MlTX+nAwIWt0Dhfh7GbKZ+Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307973;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v3UxafYWgLdbjIpHhDuxeUn+AyrKbEMdPYZZ2hin4BM=;
	b=SAUTXWZm9hf4+m6IU7kseKJ4RdS843ngwXUiAjchY6FQzgvSaw4ZXIXChaB43wIyoO4jW3
	Vvx3y9r+70fDR0v8K9vtFKAm+G786E4HZuEXphW7bwhM1l85XEZEu24vegFzoSGgaD1EAi
	o+x3mwn3ZgbIAIBmEzGhRPz45E/xH44=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=byJ4uC1a;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B815641E77;
	Thu,  3 Dec 2026 14:26:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134B21F00893;
	Thu,  3 Dec 2026 14:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307972;
	bh=v3UxafYWgLdbjIpHhDuxeUn+AyrKbEMdPYZZ2hin4BM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=byJ4uC1a3lynQsD1QIx5RPTWfXUBfKM9s60fsaxp9jPh59q0sqhNS0lih/lHfogI8
	 zVoBk2FAtcUy/d3EYs91ocmJ01YDMO8vDBX9JDUHufVKGtB+Q35/7HHoNIDqrbfrIW
	 z2dtJ52PzKEaimVeACRiFOoUkUXTHc2OxZClAXrFEzjlxXgJI4JuU7wdS6ncXMkGCF
	 lnFk5SPohueNT4Ln0JuGkYdLPzAgQLgtQUbolOJWDgFc9T3a+aTMQLzPP/8qvPtAO5
	 G6b3sg9Of3kWMBW4UtmR48halcAX0iNFsgM3Tc3Gy+tkzEv6XBgp7G+PO1xUiAOOJj
	 2aFZaPVZdEEPA==
Message-ID: <sashiko-outbox-247962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] mm/filemap: don't drop dropbehind folios with
 interrupts disabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Usama Arif" <usama.arif@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, willy@infradead.org, jack@suse.cz, david@kernel.org, axboe@kernel.dk, "Christoph
 Hellwig" <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com, ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com, shakeel.butt@linux.dev, kernel-team@meta.com
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261202142513.2951661-4-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-4-usama.arif@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 14:26:10 +0000
X-Stat-Signature: umb6b49krniga4sswy586jdafrq5zzyd
X-Rspamd-Queue-Id: 87F48A0012
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796307973-850883
X-HE-Meta: U2FsdGVkX1/mw2NWHcuv5UlTfGe3WaSmh1wCQ9vA4MGeFRwMRDdsbOITXIHd0iPvBMXXkgnMBeHlVxXXNEC58lFBA/1hndcfssQ4AZGz5tywg4/LnYwDdjzHx1hD/fgoRD+rTcGuR5yhNNAUTjAmGN/9pMx/skaO2ceqTQwLfpJE0zwPxJDNr7wkZQonA3RRM2Qtmr9oXO9KdvFlDwaYSjy6BGDOgoILIl+xvldeIoir0ewY+WM/nlBLYGQnWSH9dJKG/FBT7hPyHtu355A9Gu8wUqCgHeleecb7ErqT7sgEJDMaadi8weYlCLJiSJZIM2JMTMuTdjcQwOhC3tDWOjl3ucgyPAFd8ZvvPfWiQFv8VZTXxx1QRSxCKF5cy601jVygDsVo2MTZXp+O95/m6whzPWsN6ApQdluOddwoGlc9vxLN9fcY5kKZ5JSY2SraM5bR8jR3A6SPo8uvh1cgQ4F8OVnJP2OwOiY3/Dt2+UTPMKff73ERkpt39k2cCC3ANVkb6411iJ1nOdOt2MGkXjG3V6OvcECMXIYYxgryB+SdEFr7+sq+QOfzVWxJCOg+OgaO7Wa9hqyYOgYmRCLbxnfmWimmaz0ifN4dhRiGXlXztmXa0o7w85LDMhNwc3bkmv0yLUozh0BLPAQzaysNbHWDtAICsm/+ZSel+5p97DAYS17enajMVCLHHe9TDAEOHLEBgJ+Fws+484j3MdMxcorG17zem4m3++5gFt2aXwbBWI+uLppO9dK5R7/+YBCTQXROxQ/0FukI6OODjAL3qx0BCPfriAU+vD7O+UqMmA3kGdwz1sZ8jku+N0evA1dyrLJCj5hn73t/seaw91/+mBIUjVViCi+bF0ppptbzFB9oiUj5XJTQtPC6tcby3os+QvkzvFg0/VHsa0sto5DykJIU9H2ZggGYFPQ/9ntCiRbdJESZ3veixqSor0E6fz+QMtuG4KNay+gngNdT4Iz
 T6xVk5aA
 uAK2wPESxX9r0PKaGoIMghjGsvpjoC8MAIeWF0EQXh0jOctpQx3X80ThE0FmqpSZz1U3HVHtA0WmodrpCbIbLm8q/UbQU96fwaz1/9HSTBXn/Nw2yMRpemns90y1nzOLfx9qohQjNWeBfyV+xM71a0gbFZQQmhARa84VH+SxJlhLey0PY4nqErVehppU1CxTk1QlSxMIIOas4G8djr4AmMQQZ1M5JNWyWqhbUSknNwjr5Mbl+todlftRBEo9LgUbZ0XdEJCSqXk1zDLLIdWRMWfdn7yaeGZ29W+wjunnv44fWSmdf6NCwV2aaQ6UZRutUTOohJjBzBKFrgLAWaLeFGVr0FZJqXPnyBaEXK6bmbAB5eHwJbqDgUusk3KSVr6ygZA/YA6AtxuyETYoncVi58T238+iKTni+Q9imqG1rgPqI3KJjM+OXIyCBfAwu3kVyib6F7R0ZktwqVJbvq+12Xld5ONto2HfCviGBKdFao/+UKXyVChzdu4ie7nCoByW2laIdHy/v9wr2FP680ASme4+1K5E85oswTzjN9PPEg9I2an/62uPHmEwGZ6rAHgkfwIEDefSKPD2m3EeAJEOpX0e2n+MQodnR1CZ5I7wVkbUqsTb3xLvmLwAG2OpPi0UBo4diU5qZQrBLaq6WTJDy9mBx962RyJlwHJtzJqJh3kNzatW9+o8o9s/32b7UiuvkJiEq/5pu+DiDZzthiwwOptNxfBvYs7lEs6Z+3DUYDF1wghGBwP7s8aqYA44HXzSONGq1+y76Sd4W5s3nCWyNARmmzM6D3S/+t0bVGWZybGKTMsagWWmeSQlMIRLYdwMmgbrknLHq+f+7dGYBAtpcOsq+uEwfaVk31yvthjWx9/QCZ/vrIOJlRgNhbUVerq6UWN2mabfGg3BSgZU=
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
- [Low] mm/filemap: inaccurate Fixes trailer in folio_end_dropbehind()
  fix
--

commit fa3358ee2feeec78d1d81bdc2f73fcecfd3a6f0b
Author: Usama Arif <usama.arif@linux.dev>

> mm/filemap: don't drop dropbehind folios with interrupts disabled
>
> Forced-threaded interrupt handlers pass the in_task() check in
> folio_end_dropbehind() but run with interrupts disabled on !PREEMPT_RT,
> and invalidating the folio turns them back on. ext4 RWF_DONTCACHE
> overwrites hit this with threadirqs until commit 7d7c9c83c822 ("ext4:
> complete dropbehind writeback in task context"), and folios marked
> dropbehind after their writeback was submitted still can.
>
> Skip the drop when interrupts are disabled. The folio stays cached, as
> it does when the completion runs in hardirq context.
>
> Fixes: ae21c0c0ac56 ("ext4: support uncached buffered I/O")
> Cc: stable@vger.kernel.org
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

[Severity: Low]
Should the Fixes tag reference fb7d3bc41493 ("mm/filemap: drop
streaming/uncached pages when writeback completes") instead?

ae21c0c0ac56 ("ext4: support uncached buffered I/O") only enabled
FOP_DONTCACHE in ext4, whereas the in_task() check guarding
folio_unmap_invalidate() in mm/filemap.c was introduced by fb7d3bc41493
("mm/filemap: drop streaming/uncached pages when writeback completes").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202142513.2951=
661-1-usama.arif@linux.dev?part=3D3

