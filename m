Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 954B4606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c45ak6OK
Received: by kanga.kvack.org (Postfix)
	id 624BB6B05B3; Tue, 22 Dec 2026 22:21:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5FBD26B05B4; Tue, 22 Dec 2026 22:21:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 476696B05B5; Tue, 22 Dec 2026 22:21:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9A0DC6B05B3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:21:56 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EBAAD1A0586
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:55 +0000 (UTC)
X-FDA: 85573798590.26.FD397EA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 54802180004
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:54 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c45ak6OK;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996114;
	b=Cc+B+88aQbrcDv7ugYu7vyFaHF1oCgCUDYqQvxk5oZQszStB7IHK0MJHk8NSIqCwjTc9wf
	xwgEaKseAKRRiVsd6BU6oSwGX7S+Q2WzxLeyVtCGTAis8TAHNF+x+la89qFHlDGtF7PRVE
	CCNMkhNMvSoijlZap8vCf0DfmXifVng=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996114;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pHZirerln7VfK3cXNev33o4+5j/B9et9AQnSKz6tt20=;
	b=b+ZAhjBa8OWhcHEqbRAAx2FzoQO/GfqlezVuZaMmGXNFMcgCnhXOjZkYc0WIH6xsPRCnMm
	sgHdFZ6K+OlSvA1DxGREbLaFxb36em+dM2PlAOAuDxifvtkysQi+oHY+j0rtDlG6Uxki9O
	iIuK0y6uC4EEJKr30VdQN0e+DBBzPn4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c45ak6OK;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 598DF4030D;
	Wed, 23 Dec 2026 03:21:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 052311F000D9;
	Wed, 23 Dec 2026 03:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996113;
	bh=pHZirerln7VfK3cXNev33o4+5j/B9et9AQnSKz6tt20=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c45ak6OKZpo6+pVm9RBJ+9Ncc+xVQ584rUy4/BC2ALWvcCeJbqj3GfpUN5c/2+4Zt
	 GFy1efYIih+2/a8N8lfrhLbnJ4NGFDhGqj4bC6ssWGJaQRKsjn7soFGBN4ufVqssp3
	 Tfau7/6z5GxR5KRdcgSJZDECn2EGO0m54nhoBDIIAOzO9BuyQkjOC4Vj4AN2UqZuSJ
	 0rx0FV6c84WVmtvD0A1gUHM9e3v5OfV8u9kIGgWl723oVXWdQN6U7ICV4qnzbd8BWx
	 4DPB6TS9foBw6QNfFt9TeRQbUcsq71DLe6x/dJId0o8nRTZZO/7DYR7MylufZT+UmE
	 yPMSkdpnNoYQA==
Message-ID: <sashiko-outbox-285342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/45] maple_tree: count slow reader test updates
 without a race
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>, "Matthew Wilcox" <willy@infradead.org>
In-Reply-To: <20261222031645.121343-5-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-5-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:21:52 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 54802180004
X-Rspam-User:
X-Stat-Signature: gyodpw48czahifaxc3om6pj4peu1oue4
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797996114-328973
X-HE-Meta: U2FsdGVkX19QvyumSRvUoOQjS8pjxr4ERVWM8dhi3zkGFg59mTAX8wzInBVO1/BaU7qvUO+hn5nX8/drfbo0DAEPmjCrYp55rERrByTUpAz1Zkb1RliOjPO80jUyhI4gERhpLECz6FI1YAJC4oC8/haDaVLLIJfM3fYgH0Azm4AWWDHSFC5aSnM30/MfmOcLFBUimxOdXrW2+cXmEnU/NEocL8Kj/iw3hWQzRzU9OkLU2t22pOeEpb4fSXTLLZi5v6aYfpRw+Igkpl62PWkbrvWlw64S6wGh6e3LCJFT+7jgkqQd3tlorx7vt06Eq93yfSMm1ULqmGjrIts/B/9rp3oYAi7XlFFjEzEJuyQl228TELdz1RhktNePd/bOZ0TBglE3cwBc0N9mWuI9AbCtW3athQqpjsi6Cz7B1ertcQOJIqre9cpuD9auHbJpt0sY+O6bHhwBu/ijJTSgXhz1QHAHqZgd6hwxmpc8oMfDuifG7qAZmXIVrPngyyczKo4HmC4yDUZ2qU/0ATJaNAX7kqFjYSeTF7VqlZtFqMx1jxPU2ameXoqAjiFUfBeIzU631PcAGrhPOf3O3laSs8t3rTMR/Chu2GqqYqQsbsoMWO3wi+dN/pfBV1PM2jwQvR242pKX4TqI6s+W5KY1amjl6bJGSo02o1kECYIKD2KhHVV8VbS4rUz6GKGOMH81L8MjRvcJn2mFZGWXKqsi/EVKOqerU2hFvA9TQVrtbIgAsYItvNtfPyWKtcTI/NOy3Xgf9+OgqiZff/nICFe+HsZrzGibM9kHyL3cZzp8jGS0QTOZ/RlKBQZUsEljPmLsJ8Vq3M2G2AkW6o2Bx3aaQxtDMGh8mY/OE166vXSk+tHpwJgsk/M6rDGROXdihp+t6KbqnuzAMSDl0ub9ml6sx1yK48Q5KmMM9/xjeQSCRvHlgGEXZ9SFsA6FbWdiLOvALBP5EduCdLRKY0ZjyOK2ssz
 fjNIi0R/
 UsvAirMTf69uJUUeJF8J99s3VlBAaANY+u5NoNo5hlrIqu5VsNprujuGJ5iW+3zgQ4gRmzs03PF4wIxlAFLaNClevYofVFOy/bxxUsQI+1iSXPVkAuhG5KXsHbvFUXUS6KgwOvOUIItDvyKeSBTNQF9QFPCN9sm+tE5FchqTPUOebuHAvLILrKvRi/KLgGyA5pGq3L2IPebDWz4UPBqN1D4iyMrlss5HEZ7btAjm2bCSXF9qwywUz6UNr1pW+S3JWEqSKqLV0wvQ/gTIrirsHiryCLzjrfdB16B/ScwDn+lgTgD66xXWdLRNYfvmIdGmFuEZ/rk1RsCiDnxzaRazYONNCcNZbF0htdtzxTuFAlTzemeaNdyUGdGN4oxUUSeFbL4mjzIXh24RCtojPd3GMfuS/H9m/BzrY97jRUNjQOMDnV3MQdmX+SN5Duf9A4rfPeXk/uENJCeGCNv2KQivjdPa7c3sEC4z87WpQil+x4kdko3AJAreR0P5JnuNUmhaaZOOWGN8fhqzt9+8dvlfXX+MaSDRzDTBW52vcayqtTaVBKIPsnMxSxmW3rQU/+o4KFkUjJFrOUU6i8oq01jjyKFDJ5czUpmosFJb7gWFbnQaS6oGc4Gmj073c9TEJ6Py30WozKZYoItwrErExazC38U0zMc6qjLGIGoyN/BP8gf/RaOd3nBl5MMdZ6BMlj0kAbQem/PS5D35gtJkN2QmhJXcRBcGUflQpFV9jO6166T8Dj7JOeZXnDP5A9pItSzi30FQBllKYKrbSnF2tR9HItUXPkJ25zuHOIp2xz5/6uxEj/bAt6G8Vvj7z2n4qYIKUgHVS0WpgZY/FRV5qt5jfUIA4iod/8QwfGUvs4q1pITx1GAHFzEQKIwGBkW1nUFsIL5a7gpBzPTyTKfM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] maple_tree: Fixes trailer cites file move instead of introducing
  commit
--

commit 124c67e3f8586c1218af5c365644f048698effbe
Author: Liam R. Howlett (Google) <liam@infradead.org>

> maple_tree: count slow reader test updates without a race
>
> run_check_rcu_slowread() verifies that readers observe each store.
> Previously entry2 used 439, which was already at index 4390, so range
> readers skipped it unless an isolated read of 4390 ran before the first
> store.  Those reader threads sleep 400us before their first read while the
> writer starts storing once threads are spawned, causing sporadic test
> failures.
>
> Leave entry1 at the pre-existing value and store 4391 and 438 so range
> readers count them from the final tree.  Also update eval_rcu_entry() to
> test the flags directly rather than the flag pointers.
>
> Fixes: 120b116208a0 ("maple_tree: reorganize testing to restore module te=
sting")
> Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>

[Severity: Low]
Should the Fixes tag point to e15e06a83923 ("lib/test_maple_tree: add
testing for maple tree") instead of the file move?

Commit 120b116208a0 ("maple_tree: reorganize testing to restore module
testing") only moved eval_rcu_entry() and check_rcu_threaded() unchanged
from lib/test_maple_tree.c, where both bugs were originally introduced.

  Fixes: e15e06a83923 ("lib/test_maple_tree: add testing for maple tree")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D4

