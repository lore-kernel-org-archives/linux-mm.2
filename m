Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E03F606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 01:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=JCLgCJVt
Received: by kanga.kvack.org (Postfix)
	id 628ED6B05B0; Mon, 21 Dec 2026 20:06:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D97B6B05B1; Mon, 21 Dec 2026 20:06:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4EF3F6B05B2; Mon, 21 Dec 2026 20:06:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2FD716B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 20:06:28 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9EB831A0181
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:06:27 +0000 (UTC)
X-FDA: 85569828414.21.36BE342
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	by imf29.hostedemail.com (Postfix) with ESMTP id 354AE12000A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:06:24 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=JCLgCJVt;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf29.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.227 as permitted sender) smtp.mailfrom=longwei27@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797901586;
	b=oKU4+jPjVG1wcLxLFvppXVDz48qyv2Czwd4Ozu5tH1lRI9uCSoLuec4vNJijhI2Mi2+KCq
	SrgXdm0Zr8VG/Gw94/mf8aeGsHP11KVqhYbgEYxwVv4FRjucqUHaKh1dKlu7xRYDeuk85A
	p/tXZobqxnp1IZRulVyGbdksAYLwgXI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797901586;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e+CMt4oUGd+InbAKkHwkOdAtABSDxJCs6c9bgW4TMr8=;
	b=BUTgUjxZNRThXErT/5ddudeQq4I1PEMxmOvy8Vxe1DUDdr1UbAwllghV3iBahtF3/6hWJk
	Km9HtZnaH8smxSukm8iCTIaE7Trlg3im0se/lVHPTrj8bSFNuQgGarfIvo1RaWGom0AJh4
	WK5sDH0u8vPYzxpKOdSMSlQWl6q9j84=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=JCLgCJVt;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf29.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.227 as permitted sender) smtp.mailfrom=longwei27@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=e+CMt4oUGd+InbAKkHwkOdAtABSDxJCs6c9bgW4TMr8=;
	b=JCLgCJVtr1d6qrVqlQjSwoy+b+le7kwh4JRGWq1h5zNWt8254JtC37X+mi5GzMx58Hf0irJjm
	MZnT5nW03VqzRiJZDgx1nFgp2qzbPKHM+B8XpRt6rCqZ1kwPW5HnK1I5kl2HCcLgDf+9SVYivaQ
	pIhEGuDxpvrCPfhaAFld1FE=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jtcNT6nJ2znTY3;
	Tue, 22 Dec 2026 09:04:41 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 6AC9440590;
	Tue, 22 Dec 2026 09:06:18 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 09:06:17 +0800
Message-ID: <8d432e38-794f-41a9-92a1-b1342bab50fc@huawei.com>
Date: Tue, 22 Dec 2026 09:06:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] mm/memfd: reject seal additions while the mapping
 is frozen
To: Pasha Tatashin <tatashin@kernel.org>
CC: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>
References: <20261219104039.40070-1-longwei27@huawei.com>
 <20261219104039.40070-2-longwei27@huawei.com>
 <179788987842.2593083.361421434837052867.b4-review@b4>
From: Long Wei <longwei27@huawei.com>
In-Reply-To: <179788987842.2593083.361421434837052867.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Stat-Signature: tx3aco8wzxxwa5ip493ih7qc85dx4o9w
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 354AE12000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797901584-604313
X-HE-Meta: U2FsdGVkX19qul7+D6HbuqpyAghM0vAlmpV5MOprg1wtqWyOBW/Obbdj48diRx6O1D+x6o9BfBtxux+bHLj7dFK8JN/hetv1E2x2ijO8A5Vn148fmSV2DzAX243NXdqvNvDF2LT7vCzPoza8+NqD1/xLVUy/DaFAykOi4Hccl+sRz4XjacbXrTp9M4TyyvLYIAfPjkiH7LgAlFRSx2EIvsHrZ6u5DwXokZGGH+u93uNo9X3Fqa68JMtuNa82OAIDB7um/7VSSZgnGlEqm0J4n6LHvQHOfTRX5rZN5FUhTH+KQDCZsheShp97lZX3lohdb2epkJ4hUa/XEcZn8/QC/oLtEnu+FS6ABCrGarINMF34P/uDZIWmLgqtHo+5DgunKY+uMU543ciqDaLq00N2GH3JzsOi8cQ8BQGOCEcDnW6p9BWcwdbzUc93AJI5KdUB95PnoxMVyvCDROHuPW+WiueTEvJsEBwyLVuBTKmSiDAS5h28I2h63pMArKAHmdCk6YRo9cAOp7SzRvxVh8eWWEiQAu2XznXVrRpCLP0ngolpL74eVZuNaJ7JFYhtxCVJMMxmdP2Paj2GOgcgKO2biFissMUUMm/qjT4HDVyLqUyDK9HNtK/HHLwKJlsJksQu/o50uMw0HM/1O6/Vcr9gfa4V59ZcDMFKrQuaxj0Mma4UF/ae5f78Wev/xoRG4muRVgbhC4rLNhUb5Xm+o1PL+qJcw750yd56L+67/D1mmPStO52yDKJE6dSAyo9brtAxXlfQAFjx69ps1z4jgM3wej8sCVYiyimtGx+V3KPWpGiaAnFO4mB85CWliMxim7BTtdoP4JkKOtWI94J9OwYHgh+nmbkikre3vslLrZpK3MkhtZDnfr1sGPL9qwTwcbO/k3j4KByve0lF1TscVW3bLuFxgYLU5B9kz4GnBiyU6RyzROpfpvVzj9GljfpjQMtnLxN9eLiEeqyjZaekxM8
 XtNrUsFp
 FaI/2v2cHzVb8Mfhgld2ptbJskNd3dfrnL7EiqaBRNQwkYIEgTFsLDMgpbOvGUp929kAWIErJ8N9NkTdQF9YH/JXWShF3jsMAH13+Vkic37zea4rbS6O1CT7ztgneyZzdO69M7bHBMXmg32fgFl6JE5bgSwSfwgIAbxcpGQrEgo8WxjVc3XIkLw1BJ4uwHpTo0n6U3KWkIqEqzI99C8vWz03G36ZlrhJUV2v+z9LShCl7aQNzzKjdyfpylW3hU9GKQvGp8N+JCYAlMvScsDFR71ZIexnAQKJekParDfmlFVmZZxBmGbo+xFlC83meYKaiR74eK2evYGRQjuOy1oNRDdIVxg5bpKPYTqfnSqLghhq6d+72zkcOWRyN5NT6YPYmmobZclC2tGlWeXoZ3fl9JE1H4zU0m/Y2S0xgxIf4fVsw/3Ykwz6RI+RJYBpQvehL1wa3CY41OUenHN9m+al5+AUfSMnDOjjE7aZ1j8/PrTZ2Y98=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review. I'll use the shortened commit message as suggested=

and add your Reviewed-by tag in v5.

Thanks,
Long Wei

=E5=9C=A8 2026/12/22 5:51, Pasha Tatashin =E5=86=99=E9=81=93:
>> A seal added to a memfd after the memfd was preserved with a
>> liveupdate session is accepted without any error, but the seal is
>> silently gone once the kexec handover is over: the retrieved memfd
>> no longer has it.
>>
>> memfd_luo_preserve() snapshots the file seals into the serialized
>> state, but userspace may keep operating on the memfd until the
>> handover, so the preserve-time snapshot can diverge from the file:
>> seals can be added at any point in the window between preserve()
>> and kexec.  Operations that SHMEM_F_MAPPING_FROZEN already rejects
>> (ftruncate, fallocate, writes past the end of the file) cannot
>> diverge from the snapshot in the first place; the seal set is the
>> one preserved property with a change path still open.
>>
>> Reject the change at the source instead of resampling the seals at
>> freeze time: memfd_add_seals() now fails with -EBUSY whenever the
>> shmem mapping is frozen, i.e. from preserve() until unpreserve(),
>> and after retrieve() until finish().  -EBUSY rather than -EPERM,
>> because the condition is temporary: it goes away once the live
>> update is cancelled or completes, or the session is finished.  The
>> permanent F_SEAL_SEAL rejection comes first, so adding seals to a
>> memfd that already has F_SEAL_SEAL keeps failing with -EPERM while
>> it is preserved.  Seals that are already present stay addable as a
>> no-op: the call only fails when it would add new seal bits,
>> consistent with memfd_add_seals()'s existing idempotency and with
>> shmem_setattr(), which also allows the same-size no-op truncate
>> while the mapping is frozen.
>>
>> In-range content writes are unaffected: the folios are preserved
>> in place, so writes to them still carry over naturally.
>=20
> The commit message is too verbose, I would reduce it down to:
>=20
> memfd_luo_preserve() snapshots file seals at preserve time, so a seal=20
> added afterward is silently lost across kexec. Unlike ftruncate(),=20
> fallocate(), and writes past EOF (already blocked by=20
> SHMEM_F_MAPPING_FROZEN), adding seals is not yet rejected.
>=20
> Add shmem_is_mapping_frozen() and return -EBUSY from memfd_add_seals() =

> when adding new seal bits to a frozen shmem mapping (between preserve=20
> and unpreserve, and between retrieve and finish).
>=20
> otherwise:
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
>=20


