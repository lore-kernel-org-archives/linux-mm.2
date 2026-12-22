Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9989D606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 01:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wuxFkV97
Received: by kanga.kvack.org (Postfix)
	id A7CBF6B05B0; Mon, 21 Dec 2026 20:12:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2D5B6B05B1; Mon, 21 Dec 2026 20:12:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 942C26B05B2; Mon, 21 Dec 2026 20:12:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 73DC46B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 20:12:21 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id DE7E0161101
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:12:20 +0000 (UTC)
X-FDA: 85569843240.25.0EF7AC3
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	by imf15.hostedemail.com (Postfix) with ESMTP id B1E07A0012
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:12:17 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=wuxFkV97;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf15.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.218 as permitted sender) smtp.mailfrom=longwei27@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797901939;
	b=GILYugdU4b45X5u5rEEeUaWeBQTAnXNJqv6OUSnWIVYFEGKOKFn/sugc6lxG1TYa8pZCzp
	RdwbtiK6Ue3CvBA4OYkMIXPqjK+imsmVMpwC9nf6Plt9S3u4LROK7jjraCstCvBz9K2z/i
	2o91jxHOeHYDhhVXOEZgt9RNl4JJndM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797901939;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qm0YxZ4+QPNjqobOuIAOY9e3PKBSe3baRy/FKvD3sNo=;
	b=a3r3gaVTAjckzXCxs8zX3vIddjFIPhR9YiBMH0SbuPenVddvirYyx+jjUZZ7ja5EN0qSvD
	O+LVQCcsdIQlC7RWb0BcQeP5N/VapQvNzTv2zIOhGy2f1O5BBnXm81/na0/NVpGqmYRsEu
	N+224vq4YGfJl+4hUhsxEsRFx6Z/FRE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=wuxFkV97;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf15.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.218 as permitted sender) smtp.mailfrom=longwei27@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=qm0YxZ4+QPNjqobOuIAOY9e3PKBSe3baRy/FKvD3sNo=;
	b=wuxFkV97iYZ0rESaEcojUJSJSVLSRpEQ9N2SydZAau/A5MdTnGBC83ZMOgxwmdMuTcNqFeul9
	eXPqJTcTiW4msQNSCqn6sYtAQuEUwQIvZPkLQW9Hiz50GhQBCOrvQzOHpls0pJw4RLOhas17t1O
	jB4RZ71637lKqOiWzqZAFg8=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jtcW363p6zpStF;
	Tue, 22 Dec 2026 09:10:23 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id ADBAA4058C;
	Tue, 22 Dec 2026 09:12:13 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 09:12:12 +0800
Message-ID: <987600b2-e8c4-4a8f-b397-5659b04faa96@huawei.com>
Date: Tue, 22 Dec 2026 09:12:12 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] selftests/liveupdate: verify seals cannot be added
 while preserved
To: Pasha Tatashin <tatashin@kernel.org>
CC: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>
References: <20261219104039.40070-1-longwei27@huawei.com>
 <20261219104039.40070-3-longwei27@huawei.com>
 <179788987842.2593083.8933576121192547386.b4-review@b4>
From: Long Wei <longwei27@huawei.com>
In-Reply-To: <179788987842.2593083.8933576121192547386.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Rspamd-Queue-Id: B1E07A0012
X-Stat-Signature: 5wi6idy6idsrdoc6ug1e1bjr5srsq6qc
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797901937-112167
X-HE-Meta: U2FsdGVkX18LpfV1+y2kXFRIZXIc6MJWD2yO+SFmwOWJ9zsty+42AHt9an98DTCa98+5XW4+BeEjasfmP67TpnGgdWM05GIWfPGxnheJNaNlyBTEV9qIp82mPCxmAYVt1lSIKfg2Vj3/PPBgzor3NKsQU4jgIznku2cVI1EdFa5Rr5/Wzhp1pSg5QtrISeN4iOMjtwBz0yaO9yFI7/SwV4bv2f9cPMSL/143OhWxslC4Fl6XcdWf0DT6EWO4Kmsg8B1dqOT9+uV4DKMQDDbQUGo7zGlq2nZaWbYCSjXChZOtR4c7JQ5UyQcd9yMh/fkavMRu7GbhKDTcXZ/tr/2571jAftpIwHWs6kw95puK/P7UoBgr34tPgXj7Gfy5w3YK8RYiV6iEKaaDUkE4MXdYNKSxTSmuJBmVrukS50SnhNfBRrlyYM/H8FNy1pIf4LpvQEtc1qswcJ3pn/F7zEIIgz0sX4pJvMRvwxw0jGkpXIHEDNbHrkD6YCUcM2+8Ow35HdvSG9yF5UXnexrGDy99bO3nhCK5YmEIFN9KA1WLHn1yAnXseLzft8kRb/bkK9CD/LsZNss8MKbNrDI+AR5eMfl5NSShgQrWVLdcN8HuOkpuWiUebVUXJq4d6u0bteWeUmx3gRX29vS6OIf3kW8bDL2KstYHhZjJdZ1BI8GruZkM+l3Eei17KkkQ8FLcxCt6S08wTnNckudsgmVrFu295diY10Ql7velSv4/JZM3ygbGN78JzL1+d6sNgBSnr10nF99ntCPg66WGlUP1Ys36xEbznw7jzX9XTu8JY+sifMHuOPsJmWjRrLE4dfnkbVSdwdcB30qDs6OSeq2LOJCZyf+m7M1Zh1sk14/Z3Zq2RacBOQRmOW+wVt7KAMwsqXWH0VkJ9laPXNWR34F9U65g8oVHwdsI2cOM+yaUfmFJG0jj1zlnrHLozxqGXnMZL5stXYpH/szMoxGjW3r10Yq
 c0hEo5gN
 jPCm9c0O7nAZaSaTp0wb7r3hAEWZLE1efp70vEI+lX0X3F5+lLeyl6Z0f6M7GosEZDhuy+AHz9xLk71NUsxtrU18OYpAuVhoI0uG2USXjomb+K4xsidO7HsZEy8Gw6o11bQMVqUpMKp5TFvoVMqtCxBJdGpWUW+GLdoTMruNYFu+y6QmP/fGtjHzNcQUMVqEPWMWqZGDaLN5b7Xgz4McOEwJRBf+Jle9AO1VROI4MCXr10TqoAH8CAi2zF3eBNEt6RSHtib0OdvZSA5Yo6lxfAuUopMsmOTF++2xcQZiCTEQHm5BfL95p33T3LYe/UTXP3bF+V9zECCzMdBAw+RUO35HWNrII2QAvhqyxJnJ23vjADL5LVaFasJwcAqxORHora5+S5fJfvx4McbcqaNZ7ORrrnKTIgdJOZLkZVJloihrzb3kfRg54Y+H4hl7TTDjuvQZnjpqXTu0ugag1b+tlnQZlR7LhxB0xJX16MPG2gjI7XpE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



=E5=9C=A8 2026/12/22 5:51, Pasha Tatashin =E5=86=99=E9=81=93:
>> Add a non-kexec case to liveupdate.c.  While a memfd is preserved,
>=20
> Drop the first sentence, it isn't needed in the commit message.
>=20
>> adding a new seal must fail with -EBUSY; re-adding a seal it
>> already has must succeed as a no-op; adding any seal to a memfd
>> that already has F_SEAL_SEAL must fail with -EPERM, which takes
>> precedence over the frozen state.  Sealing must work again after
>> the session is closed and the memfd unpreserved.
>>
>> The test creates its own memfd with MFD_ALLOW_SEALING instead of
>> using the create_and_preserve_memfd() helper, which creates the
>> memfd without it and thus unsealable.
>=20
> Otherwise:
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
>=20

Thanks for the review. I'll drop the first sentence as suggested and add
your Reviewed-by tag in v5.

Thanks,
Long Wei

