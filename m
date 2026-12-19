Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8966606A333
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 10:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=exz+ra9F
Received: by kanga.kvack.org (Postfix)
	id B40D16B05B0; Sat, 19 Dec 2026 05:27:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF1016B05BC; Sat, 19 Dec 2026 05:27:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2E1E6B05BD; Sat, 19 Dec 2026 05:27:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 831216B05B0
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 05:27:12 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 07C5DA0C35
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:27:12 +0000 (UTC)
X-FDA: 85560355104.22.697234F
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	by imf18.hostedemail.com (Postfix) with ESMTP id 0FBC21C000E
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:27:07 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=exz+ra9F;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf18.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.218 as permitted sender) smtp.mailfrom=longwei27@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797676030;
	b=qNOY/m/MfRPUyDqPA5ZHjd5k1alvTdcW4DGVdbMfoBgYWt85T0UdUQBGFCIsd3QP7DBpoa
	wVRSFCEFxbNiOnPp04+Cp7AkU6SGl9hKspAnapJZlliUj+6rnmVCpHEpYqnfiD4dvujZfq
	HMKjBtqOPj9+t/dQnp96xerCoseeJqQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797676030;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m1F3wZr2pNq4AIcUBZkd1kXgTNu2Nuv1RKI7SEjGjmk=;
	b=NUBn9tdwYSs4yMDrRrfsHel3RSPP9trZAObAOWngDzluQ6DFLmJUBWZIrnK1UB6hbs5wMn
	oXajlVl47fXgv19vRMtAO/QjpRB2cEFDd6TQJA0temLLlFfASaWJZbtPONP/MboEGOsY3K
	2x/Gos6SIwi6oUO+gB7ltP0L3FVmCEc=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=exz+ra9F;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf18.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.218 as permitted sender) smtp.mailfrom=longwei27@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=m1F3wZr2pNq4AIcUBZkd1kXgTNu2Nuv1RKI7SEjGjmk=;
	b=exz+ra9FcfzacaA4ojGI1fwXfL0Pc4hl3OxIJ/KTqQ402cryvzgjVW+BEvMmNks9hx86foew6
	FLKFR6f+AwlBvODfzbeJLF9Mrfr93rQ5Aod0lago/MHTe7iZ+REUZBGp/CH7eiNunuj6/15Jx1b
	TDkj9kOfWMgZoMS1FxYEEzI=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4js0yj6zQQzpSwC;
	Sat, 19 Dec 2026 18:25:17 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 2AA6A40561;
	Sat, 19 Dec 2026 18:27:03 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 19 Dec
 2026 18:27:02 +0800
Message-ID: <8dce46b5-82a8-4d16-a75c-8be8452ecbac@huawei.com>
Date: Sat, 19 Dec 2026 18:27:01 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] mm/memfd: reject seal additions while the mapping
 is frozen
To: <sashiko-reviews@lists.linux.dev>, Hugh Dickins <hughd@google.com>, David
 Hildenbrand <david@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>, <hewenliang4@huawei.com>
References: <20261217113820.220143-1-longwei27@huawei.com>
 <20261217113820.220143-2-longwei27@huawei.com>
 <sashiko-outbox-277477@kernel.org>
From: Long Wei <longwei27@huawei.com>
In-Reply-To: <sashiko-outbox-277477@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: srug9rjo4a3hmijtdn5t1xw6hi6n8c4p
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0FBC21C000E
X-HE-Tag: 1797676027-410189
X-HE-Meta: U2FsdGVkX18fwvUwykeuNS1sj4fJTdIr6njPviKRJPB07rShZ6/QzUqtEYnMJ/QQf+uHFbFCgqboUdr4Pjn81iiw41MqypXEPmrw0aVcXUKgzdErd9QvWRW+sGdZCqbvz+i+LByFJqtVXj67+n0DBJ7h7bq8WKHmjMf0s5SkgnPqh4OIDZ6skC2BFEsLQeJYWNtPEp3Gmcw2b0QOUgOszEcwFMCHcfVDPpdz1plYo1Ljxwn+ExJ9M7S0ZtqYF1GelSblNTcvpWfnQ+8KEmZstXj6lAuXDgEyVWpY3uOPM8eVno4DHEYBGikepLhjR7JsDuksrh+7DyC/nPq1VZ77+F47bLvfojuVQiBXEgx52cRlTZlwk8J4K4Yz2RM7lLpe9SJ0Wbo+kke7TLBEqbjd7/xhjjyQAHOH4eWfzNsfrQQ0uijEFBnufc0N8NKGCF58ASbKnv+3bZYd4q6IyfksQb/A3Ojgo4yXjncVpye2j0UFwiG4DYH7IxHqtWH7PV13JwJ2zrM8q1kIPLsxF1Bxd9qtVyZiluw65/l+gFMvzWK2nXLjjjbmA+okGGE5PAmZ+agHSqlnYgOkRpouSMSH8mGR1Y98UmVK77yRkovzpeHtPQIC+8JMvnQKSr6lRVOtHeoZ7Zy8VCQ6ZenKATwjwPBDc6onbORjJSaWnnwAiA9mNJAdN+67gQ7ouuy5mJBXWpAcYLbB5hF8pcjwsoN7O8sL1heJfbE9AixFNuPT9BlCMVKuR9i7dRgGI1igRKAp+ldrL20nh+3yNGREExUTR1i93uLkU73cqohxhDEZWZSPAJhbfmoLDj9cQWoXHMkDKto2E1KG2bdRElzsC+EwW06Tl4CHj2IR2y1WK++bAHX/0Pyxb7rPh6EN3YFqDfbJedRbzw4VQ24PXQzQvzt46YWdNLZST8VuK8Zaoko1mWiQjCuwogNauTh0afv1Yc7R0uUVm02S0BjdUpLSxeF
 W/3VSE+G
 dMCMY9fZw0nb67GKbvRPVU8rwBBtjZPeqs5bPfOzTgvL9P82wJ01JC/UDvwf1juoG0Rui5lC/sZlDeFVja49GDswmsSNQYZfXZCIQT/qIKhajPa6KB3bh9v1CsVBieXNuoXQz56ALfBhwB41GJ3R7X36WCl8y3eQIRP6ZQjhzejtUNdWtNibKkvHx1bYFmF+ByEGlEIGwc9XMy4J4KjNQnmiFxVBhNCuVA5MTWMyHBYmVbefQ416XzaG4LMJJLoHvnfUUCPt59sdp8PZKTqHkzllE9evwpqOSb0Z7Z6rgaGl/5WPadgnw9ZsOFaHdvK/TdAqiRfaL8O1g3bA3ZOBurmhSEpjLxCHK86oyKeBt1Jsv6Zv1AagmKcJeNNHw2Uy0njEt4qynbErXWHyvyO5H5iStBdVjJi/5Sg+o0+kUNDq2sEVH8TIq1bIyNDaFq0+2domxqOYfzfsugPBygqeadrrxbpU/Xh35dfOQHHoMrWweXaORKtjiQRWS/EuouMgzvK5lWBdy+akj5zY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review. Agreed on both points:

- F_SEAL_SEAL is permanent, so its -EPERM must take precedence over the
  temporary -EBUSY from the frozen state.
- Re-adding an existing seal is a no-op and should not be rejected while
  frozen.

I'll send v4 shortly with:

- Frozen check moved below the F_SEAL_SEAL check.
- -EBUSY only when new seal bits are actually added:
  (seals & ~(*file_seals)) is non-zero.
- Selftest extended to cover the no-op and F_SEAL_SEAL precedence.

Updated check:

```c
if (*file_seals & F_SEAL_SEAL) {
	error =3D -EPERM;
	goto unlock;
}

if ((seals & ~(*file_seals)) && memfd_file_is_frozen(file)) {
	error =3D -EBUSY;
	goto unlock;
}

Thanks,
Long Wei

=E5=9C=A8 2026/12/18 19:41, sashiko-bot@kernel.org =E5=86=99=E9=81=93:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/memfd: frozen check in memfd_add_seals() overrides
>   F_SEAL_SEAL EPERM
> --
>=20
> commit 7e80d939233b6914985187b973f6373b90c78921
> Author: Long Wei <longwei27@huawei.com>
>=20
> mm/memfd: reject seal additions while the mapping is frozen
>=20
> This commit adds shmem_is_mapping_frozen() and makes memfd_add_seals()
> return -EBUSY when the shmem mapping is frozen, preventing seal additio=
ns
> between preserve() and unpreserve() or between retrieve() and finish().=

>=20
>> diff --git a/mm/memfd.c b/mm/memfd.c
>> index f9a01bacb2fd1..69e2cfd4ed697 100644
>> --- a/mm/memfd.c
>> +++ b/mm/memfd.c
>=20
> [ ... ]
>=20
>> @@ -292,6 +300,11 @@ int memfd_add_seals(struct file *file, unsigned i=
nt seals)
>> =20
>>  	inode_lock(inode);
>> =20
>> +	if (memfd_file_is_frozen(file)) {
>> +		error =3D -EBUSY;
>> +		goto unlock;
>> +	}
>> +
>>  	file_seals =3D memfd_file_seals_ptr(file);
>>  	if (!file_seals) {
>>  		error =3D -EINVAL;
>=20
> [Severity: Medium]
> Should memfd_file_is_frozen(file) be checked after (*file_seals &
> F_SEAL_SEAL) so permanent -EPERM errors are not overridden by -EBUSY?
>=20
> __shmem_get_inode() initializes info->seals to F_SEAL_SEAL, so a defaul=
t
> memfd created without MFD_ALLOW_SEALING permanently rejects new seals.
> Returning -EBUSY while it is frozen signals a temporary error even thou=
gh
> retrying after unfreeze will still fail with -EPERM.
>=20
> Checking before reading *file_seals also rejects idempotent calls that =
add
> no new seal bits, such as re-adding an already-present seal, with -EBUS=
Y
> instead of succeeding.
>=20
> Existing frozen checks such as shmem_setattr() evaluate permanent seal
> restrictions before SHMEM_F_MAPPING_FROZEN and skip the check on no-ops=
=2E
> Moving the frozen check after (*file_seals & F_SEAL_SEAL) and gating it=
 on
> new seal bits being added would preserve -EPERM precedence and no-op ca=
lls.
>=20


