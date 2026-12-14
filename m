Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E069F606A32F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 06:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4pZ32J/q
Received: by kanga.kvack.org (Postfix)
	id DE21F6B05B2; Mon, 14 Dec 2026 01:37:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DBB476B05B6; Mon, 14 Dec 2026 01:37:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFBE46B05B7; Mon, 14 Dec 2026 01:37:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9F9966B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:37:29 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 103A0160289
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:37:29 +0000 (UTC)
X-FDA: 85541632218.18.538E9F3
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	by imf05.hostedemail.com (Postfix) with ESMTP id AF254100004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:37:24 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b="4pZ32J/q";
	spf=pass (imf05.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.218 as permitted sender) smtp.mailfrom=longwei27@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797230247;
	b=NwP4vT0ZBGxpDdK/O4+SGG4nSEI3YhhuKnIOjC33guF/gIGFMI+LmYWoIi4c/aUGfemgtK
	CW7LUSbfztSesFy/qN0yOwMrQ1AXjelLPPWNGtVzFFAppXk8SFEU12S8v/onltnS+ii88O
	XkKny3SrrfSiMs8p1hwgmkbAaxJFcjQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797230247;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R6Xt1A4+J9udHwPTlvFGFAhshNi2a9jVm1ziZGDX/CU=;
	b=Qsgt2+Uzrl65zCwCZ91XS8Tw65U+ukgkkUCL25XlSGCWJI61NOL6LHT06PTGYm0N/HolDd
	p2Hn3JcslhBjtiKj4liKiXcmb2BlCQrhbRM5q7ByrFhFmq67u4tJ31+V8dOfUsxoUkRMtB
	c8Cl3M2+u0srGx4V4XT09OZs/tAdYu0=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b="4pZ32J/q";
	spf=pass (imf05.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.218 as permitted sender) smtp.mailfrom=longwei27@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=R6Xt1A4+J9udHwPTlvFGFAhshNi2a9jVm1ziZGDX/CU=;
	b=4pZ32J/qa34UHOn6Uos/ianjQhSn+SYd7wvnis35sm2/NgMYeOHkp7opqdCgRrvDyRgNqd3+i
	6urMLN0nHhULOs2sy/it+Rl3UpoPgWDMiOq17ar67R/spoLtI5JLqhSWxh4nvW9LpO+oU3Wti1K
	OpJR1gyGIojrVE+TefFU67Q=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jnr6441whzpTKJ;
	Mon, 14 Dec 2026 14:35:40 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 8A8974056E;
	Mon, 14 Dec 2026 14:37:16 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 14:37:15 +0800
Message-ID: <6e2e475d-6e95-4baf-a531-5b76d8e992b7@huawei.com>
Date: Mon, 14 Dec 2026 14:37:14 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] mm: memfd_luo: pick up seals added after preserve
 at freeze
To: Pasha Tatashin <tatashin@kernel.org>
CC: <rppt@kernel.org>, <pasha.tatashin@soleen.com>, <pratyush@kernel.org>,
	<shuah@kernel.org>, <akpm@linux-foundation.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <179721961025.2127881.7900370718141885444.b4-review@b4>
From: "longwei (I)" <longwei27@huawei.com>
In-Reply-To: <179721961025.2127881.7900370718141885444.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: AF254100004
X-Stat-Signature: 1dy8tnua9jam1qf9iw1u6yniup5a8mgj
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797230244-457345
X-HE-Meta: U2FsdGVkX18W95A2z5esjQUq0b1lrUArYr/PhDoXzZGYBsUITlC/EJm2y+lw9AP7TucDlPB3GjVtU7w90tyvmicuxK8sri5wit7Gw1oDmFHbeloxXGEomq34LcOG5eOP1NTuGmqLy4gHhQcUEOH8uLyZjQFUyDxLeCtTRO8zfYBCJ5Xpphp0miNilG4pD4CG+/G1UJ34bQUCYejQo+kzH6cKgUAeOGaIsRuvxGvV+6JKUrz+pf6VGlj71SMIkCqbhV+SOQpdfGKaOV+yro2nNzUQoS2ae4Vyl1BpEA9kckQSRKNzITexb7ibup8O1QkIKMupNdbptrkH/tvvM9/qtNiMKIwj6hC0YM3ftqFj9DTTKRJwFOZQMo5EHrHtSv2Sasv6iTJD5y3/bOf7zCyrJB/PddObP1mN5K0eFj8MokO6cla8yrx+Fe3k0xT9cfL4N4MsRtGw/rV+1bjc8WSB8gWnhWalSAkEzvI0TR7f14P5Tf6nSt6u5SjfaeO+QmSWuUcnTMIwYB3WOIruBPivDKfasc1jXamf52g5DpB3QruvEOE1F0Gp+85MIn7UokOc0I2poEUk1F42lJsQcCCDYt0Pq2daM2tIRN9v1LNb8UaLwUWQ++v/ZPWZAMQWgLriLmAdeFxGpNjowd3zd7lKM0+W9Wv6yfYPqbWXPTY+jdTa54uHsPL+MJkHeGLVO/nrPTd7jJ7wbOFUBOuTfdFUtlH14fNgHDybRJAqIZCMygpeItyc0vPJX2TMtILCWVhpBvzGtMtZzjuZQmEMnxBGrHJvPsbTDbMiayDEZLuFb81/17FwzlHRHahpTpXhPrkRFSHEApFi2xYQZz7PVhSJQfUSv0AREwpMHk3WRG2QivphtfAxaqcGVzpQJJy4C98fSOhraPWgeagj3K9vLggbMAf4JkWzjbRHCJ2nWaZUYIcnQPjajhJ0Ko5y96YkPhbKr8seE5FFJTpxW2yA2ES
 nRKTiuJE
 /O6dLdFS+FN3iE0ArXtuP3C265hG169Kpnr+xr+m6eF44k8+nur2mfy1IcC3OqYa/5zgQYvvnPcZUUns9POLKbz2qNgcn4IyXKb8nHa3MCgvMIbm3f9SILu0oAGUsxZuqC5rn0/xOP8JHNyhWdMWFI2aBB7gNlnvANGCBjAZnmP4KGbRg03ozquDNP/toosbqXWxsFZNkT/T1F9C3bGClieWqbQStzDLjeyjK42r7KSAjB03ul7NJPOGtudowd8ISIAatWlVCpOP7uAv2JkxN2V0Ir+r/u3M28QDr6wN6oeFbE8b6aO5BqCdHrej1blDbL6WCknXopePg81HNceF2l7pP0fgTs/A8YUNeQXjzmdO3CBwcuPgt43fJL5OOSVzGCn/qXXBnH9azC2TPsB04ydgHyiTD9V/Zm+I8cqxqt/ov7fq08+/X796FtQeB2CZxxNUhhd5dgOHED6LzdHjmjGX0tsDw7GIt/fz5PEIIJ5KAQ+7U6bzm2ERc2+UGljGLP9V4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Thanks for the suggestion. I agree with the general direction: consistent=
ly restricting what can be done to a preserved memfd would remove this cl=
ass of corner cases altogether, instead of chasing each of them individua=
lly.

Looking at the current tree, much of this is already in place: SHMEM_F_MA=
PPING_FROZEN (set at preserve, cleared at unpreserve or, across kexec, at=
 finish) already makes ftruncate, fallocate and writes past EOF fail with=
 -EPERM while a memfd is preserved. So the remaining gaps are seals added=
 after preserve, and in-range writes / writable mappings.

Before I start on an implementation, a few points to confirm:

Should in-range writes and writable mappings also be blocked while preser=
ved, or stay allowed? The folios are already captured at preserve, so lat=
er in-range writes would be carried over naturally; I want to know whethe=
r the intended invariant covers content as well, or only properties like =
size and seals.

Should F_ADD_SEALS on a preserved memfd return -EPERM for all seals? Note=
 that adding F_SEAL_WRITE already fails today with -EBUSY because preserv=
e holds references on the folios; if the frozen check comes first, that e=
rrno becomes -EPERM. I'd lean toward -EPERM for consistency with the othe=
r frozen-path failures, unless you prefer otherwise.

Since the restriction rides on the same frozen flag, it would also apply =
after retrieve() until finish(), like the existing restrictions. I assume=
 that interval is intended for seals too, and will make the selftest cove=
r it; please confirm.

For implementation I would put the check in memfd_add_seals() itself, key=
ed on the shmem frozen flag (generic shmem state, so no LUO internals lea=
k into mm/memfd.c). Any preference against that?

Once the scope is clear, I'll replace the freeze-time re-sampling patch w=
ith one that rejects these operations while preserved, and convert the se=
lftest to a non-kexec case in liveupdate.c as you suggested.

I've also replied to Mike's review of the current patches separately and =
mentioned this direction.

Thanks,
Long Wei

=E5=9C=A8 2026/12/14 11:40, Pasha Tatashin =E5=86=99=E9=81=93:
>> A seal added to a memfd after the memfd was preserved with a liveupdat=
e
>> session is accepted without any error, but the seal is silently gone o=
nce
>> the kexec handover is over: the retrieved memfd no longer has it.
>=20
> Thanks for catching this!
>=20
> I think the right approach is that once a memfd is preserved, we should=
=20
> not allow altering most of its properties or performing most file=20
> operations, such as resizing and punching holes; adding seals should be=
=20
> disallowed as well.
>=20
> There are many corner cases that become much easier if we consistently =

> limit what can be done while a file is preserved (from=20
> LIVEUPDATE_SESSION_PRESERVE_FD until FINISH after kexec or cancel on=20
> unpreserve).
>=20
> That also means the test doesn't need a new kexec selftest binary, we=20
> can add a non-kexec test case in liveupdate.c verifying that F_ADD_SEAL=
S=20
> returns -EPERM while preserved and succeeds again after unpreserve.
>=20


