Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74741606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 05:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BM7FKiOv
Received: by kanga.kvack.org (Postfix)
	id 2B7D86B05B2; Sun, 13 Dec 2026 00:43:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 268356B05B3; Sun, 13 Dec 2026 00:43:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 10A796B05B4; Sun, 13 Dec 2026 00:43:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C28656B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:43:19 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E1734160C45
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:43:18 +0000 (UTC)
X-FDA: 85537866876.24.1F8132C
Received: from mta1.migadu.com (out-26.mta1.migadu.com [95.215.58.26])
	by imf30.hostedemail.com (Postfix) with ESMTP id AE01D80002
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:43:16 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=BM7FKiOv;
	spf=pass (imf30.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.26 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797140597;
	b=7v5d4aFwGVr3sG0OGr2JwhMG3ad8+BKQosLJt5Ko17C/k6xt1gBLxmBpVAZn41Hc2OcoP4
	o847aSvhXzOfcr/4GioW26mMII6n9ieD4WYz8YMOYdd4hcjsyTfdKSGeJFPCVGaxCU/5zJ
	VYyyLEX+6rEGayjeQbmW2vnh2Pj1Mtw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797140597;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Thlqa1lUdLx5fr+70kLAGmcww4iQdWNMbpkjqTb8c0Y=;
	b=x6Vuw8k9bv88287uaPLCdxRmZ0vN10JmYlH0bi2X/5WdNsJWi6zXaivHOqnO0t1Y9XmiHi
	jD2/vQtBobOoOHWnQ6stMjBOKeVlUw1ljZy4iXqZvelNQbbFp/iKoAsTn/t/5W+V787c/z
	T38lwmgnUR+BXJHDnIkOs5RFrM7sh34=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=BM7FKiOv;
	spf=pass (imf30.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.26 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=QJhXBcRM9qvYz7yK293ukl7FDvvAIRq3pMg8a92Ngrc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797140595; v=1; x=1797745395;
 b=BM7FKiOvCPAqldEmdCGRGk1ld5N5jg2KD4Pv7fNv25PFKvtGg6AacRMmNx+TYKHPYndE/xWE
 imHSEU0D73fjBU02MdulCZbj2k85R/qVtTbmx8A7O+n9LNuOCOZXf6y9kkPgdGkqSao8q7Fd2x4
 ZwTXS6Xw6Bye8eW1AXz7X+0E=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f3a48334a52af11f;
	Sun, 13 Dec 2026 05:43:14 +0000
X-Mizu-Trace-ID: f3a48334a52af11f
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 3/3] Documentation/mm: generalize vmemmap optimization
 documentation
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-266282@kernel.org>
Date: Sun, 13 Dec 2026 13:42:56 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 linux-mm@kvack.org,
 Jonathan Corbet <corbet@lwn.net>,
 David Hildenbrand <david@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>
Content-Transfer-Encoding: quoted-printable
Message-Id: <47C0D991-E597-487D-B307-F06C22007403@linux.dev>
References: <20261213040601.93822-1-songmuchun@bytedance.com>
 <20261213040601.93822-4-songmuchun@bytedance.com>
 <sashiko-outbox-266282@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: AE01D80002
X-Rspam-User:
X-Stat-Signature: oumc4h1bffxpi7cwj37pzt1ddju64aos
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797140596-530388
X-HE-Meta: U2FsdGVkX182CmVZF2jTj5atcm+/AiY7EwgEJLNA5R3NHT0DLdu9FH3J/vsxR4T21ayvQrWFcChf4PYwFnXXoppRW3EvuVv2RwQBNHk6785+h/3P9BSpccRduPJsT8GyXhVhYg/PYeqYndZIOdl3jJVtS1GDshOnA08fn0a0j6HYRWx1G9zJj0/+rqhwzAdLnOOnRTVZlFylq7OPgbvN2e0Y/SuEu5H1+RBQ7syTzW7yrau7LROEV7jj3Q425/I0HEChvGtVgbSL2vy0WJoLWQ8SrsQ4Vdc9dS2sxCD9+uQVyuj7JXyBtHdAf0gCdXcJnwfSIXaGxaerHbBLYx7Z6rJfU1NWYM7cbZnIUkeHBDTnU9w9jtLztarbyYwSghTz69KbwGtEG+ZUFiEh6aNkDSv1tqj/1ubyYvW8jBA2IfOFQbUVWf7SMQd9uqE2k5Qc5ZxQcgwdnEAveqcwuiWmB/v632LC/I0o3MpT6qeHbGVYoaOnuaKbiZHUZBSDteR5IBFw6rOaoUTPLocBAiJ+0MIO+q4ajcA9AhXCr7DAc/ni3TnEexNT4cQvFIEMExHgvOpma0M4ty3y7uthDC+FACZlSvhunpegl56313BJJIcJzA8Qceft48kqF/kCz23aKL5vjMvHNYIQ8mAhiK0/Ho13np/t7k2zOWRv52IhyAFzwFp8Ru3r+iSSJDP1EceNgO7nXQplX0MiosbWgbqbfE4h5OSkbnzWEuKPmx8VDTDyZkB4RiDbvJ4s7vnWoMiOtAGJoqM+47SmeL+WRfBJ06MogBTjC2FNKTXD3RXeZPBZUyHRnLhFeVJHvkydlyei9Kusz4oYKIt+TSPoV6QcvTSI1qwIjbBON9z+0uNimQvamTdrLT+zdKl5dePvG4kuzEWllCS0E8qLFr1N7Z5LVm0iIQLrwHdc8zN6L/Q9uokx5BR38wgdoFj5DkNdC/9Ek7bi8p8002WgtOOaCID
 e55ss54S
 1v9Waocm1mRD8Ww3ZQAL+qUp4wXY5QvAe9PYjhpzHnzsBSpylKh8HNbSUHPGLTEAq9bmFBUDVca0xZbX5hLev01JUHa8cyjHITfgsm0GbqKpl2PxWgrS0hQscWqCmhJ7GIvBK4UF0Gk6Wm/1AcJCZ4+RtzwpjMIwFFvzxiBxOlc0W9Hb4Lgu7Lwe1wZKQ4m8SaBUktrsbBnfrXdqs1HckH/HFORFId03vNuAtMWXGGjcTL/Qv0EXw09uRWyvAWGmY2ysWxAVw/0DUqSuRrzduDAHatyUPv7C+HQKnBiREyvnzmCe7YYwY4ctpGIVcOyqE3/VvAUlpv1BAWoHUQMI6jmFB1GdGJTuOAoX5ISfDj5kbKUWmoxZmSe+cG87ZUwqar282T2+UGUIandwzcVbSKiI0kV4tO9fndnmopvGSGQv9Rj+id6WD0++H+q97tfiR/AS7seqipMSkBgSpmXEXMTgdJwLTjCoPdLpEC8Y5icp96X7/h1/o9ekhvPoDKmaRipbAQ9QA19ax8IlSwr3zRvoRNrX/NE+ihtd7yER5hYPUkI+CqRi6FnM3gMvEM3RRgqsNjD4F2WWltTo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 13, 2026, at 12:36, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: wrong vmemmap_remap_rwsem and deferred TLB flush rules in
>  docs
> --
>=20
> commit c3c4df5613b2a277a9aac991017c9b659a0aeeb8
> Author: Muchun Song <muchun.song@linux.dev>
>=20
> Documentation/mm: generalize vmemmap optimization documentation
>=20
> This commit replaces Documentation/mm/vmemmap_dedup.rst with a common
> vmemmap optimization document covering the HVO design, section-based =
and
> folio-based interfaces, and architecture requirements, and updates
> references in MAINTAINERS and the code.
>=20
>> diff --git a/Documentation/mm/vmemmap-optimization.rst =
b/Documentation/mm/vmemmap-optimization.rst
>> new file mode 100644
>> index 0000000000000..6b51a7b6f6b2e
>> --- /dev/null
>> +++ b/Documentation/mm/vmemmap-optimization.rst
>=20
> [ ... ]
>=20
>> +Remap operations are serialized with ``vmemmap_remap_rwsem``.
>> +``vmemmap_pteify_folio()`` requires the write lock,
>> +``vmemmap_optimize_folio()`` requires the lock to be held, and
>> +``vmemmap_restore_folio()`` takes the lock internally. TLB flushing =
can be
>> +deferred with ``VMEMMAP_DEFER_TLB_FLUSH``; in that case the caller =
must flush
>> +the TLB after all remap operations are complete and before releasing =
the lock.
>=20
> [Severity: Low]
> Does this deferred TLB flush rule match vmemmap_restore_folio() and
> vmemmap_pteify_folio()?
>=20

OK. I will rewrite the text here to make it more detailed and accurate.

> vmemmap_restore_folio() acquires and releases vmemmap_remap_rwsem
> internally, so callers like hugetlb_vmemmap_restore_folios() flush the =
TLB
> without holding the lock.  Holding vmemmap_remap_rwsem across it to =
flush
> before unlocking would deadlock on a write lock or a recursive =
down_read().
>=20
> For vmemmap_pteify_folio() with VMEMMAP_DEFER_TLB_FLUSH, the caller =
must
> flush the TLB after pteify and before remapping starts, while still =
holding
> the write lock.  Flushing only after remapping allows overlapping PMD =
and
> PTE TLB entries to map different physical addresses.
>=20
> Stating the locking and deferred TLB flush rules separately for =
pteify,
> optimize, and restore would match the code.
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261213040601.93822-1-songmuchun@bytedance=
.com?part=3D3


