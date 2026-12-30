Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B310E606A335
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 13:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zaSKvSrI
Received: by kanga.kvack.org (Postfix)
	id 4E1EA6B05CC; Wed, 30 Dec 2026 08:18:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 493AA6B05CD; Wed, 30 Dec 2026 08:18:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A8E26B05CE; Wed, 30 Dec 2026 08:18:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CC1D36B05CC
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:18:37 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4B89A160B22
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:18:37 +0000 (UTC)
X-FDA: 85600703874.07.1E4A97C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 78006120018
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:18:35 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=zaSKvSrI;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org;
	spf=pass (imf29.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798636715;
	b=vCXyx5qWfoqXEVYXX6X996QmKD6Se54uATOag/YieJLkd81IAHhjrQmAzI6H1EuSsk/uIr
	HGAjRye2zD8vhcbuN9iUdEKViJRoXDH+K304wuLxMfeS3kENJqkH326AIekfqm6d803Kwa
	CzzwUapzXIxXP/VUc9jiC9p/R7XuLA8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798636715;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=24DBO14iJoM7/IrnNdPhuIccaOdQiuTM7xuGvSpPfY0=;
	b=aVJSjE4/6KJ5iBYjapV/EyfTEE91TzfS5K43eq8RIHSnN7crbpFquwbQHLnZEoCeAUF4Q6
	+wVx1yYkLbIEbZzOcbvm32oV2E9MqYDGswjCejN3RAxTUDSc3Fs0espPgVNXHdKPNyEKHw
	Oz6lN2pVjvg5fd4KNq2rJFOXzcjMghU=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=zaSKvSrI;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org;
	spf=pass (imf29.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A79F240631;
	Wed, 30 Dec 2026 13:18:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6D871F000DB;
	Wed, 30 Dec 2026 13:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798636714;
	bh=24DBO14iJoM7/IrnNdPhuIccaOdQiuTM7xuGvSpPfY0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=zaSKvSrIX9WfQ25uhCN0kiFrG4qUr+PA/xIqabMHsxlrpxk3BYkkd9FtlxSaKQJ3C
	 Y3CpbcX56y9H5Y1XP8ajOcEnjpY0BefHimfxHFt42Vq7lP8YJR/EL0ddep0eGMBJkl
	 cygKsloC/TS+8AVDwVV7BUN8X4z/jXexdEwsgvjQ=
Date: Wed, 30 Dec 2026 14:19:07 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Partha Satapathy <partha.satapathy@oracle.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Shuah Khan <shuah@kernel.org>, Len Brown <lenb@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@suse.cz>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [External] : Re: [PATCH 0/4] ACPI: prevent memory onlining
 during dock undock
Message-ID: <2026123053-research-refill-0939@gregkh>
References: <20261229063605.3697802-1-partha.satapathy@oracle.com>
 <8efaa3e2-e73a-44a9-a27f-d08128aba088@kernel.org>
 <DS7PR10MB49900CDE3540B09EF55FDE9BE020A@DS7PR10MB4990.namprd10.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DS7PR10MB49900CDE3540B09EF55FDE9BE020A@DS7PR10MB4990.namprd10.prod.outlook.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: eay5ij16xuyzftstrrez6zfsnowkm8xa
X-Rspamd-Queue-Id: 78006120018
X-HE-Tag: 1798636715-349268
X-HE-Meta: U2FsdGVkX1+y3FBTTyz5Iz8KzZMGed0786HQqRIzHTv+T877xuKkvxGAHp4r9BKiVjPbq3Wil4/9Di3UsDgUdqjv7ju8v1/RvBrqDkOPBnH3ciiGy3yN9CMcdWLh4Po5/YKBHfHX7s/n+m6JuISEmzVbA4h7yxzxbAXpdlndVJzCkh53MdZgjtVpP5wHEzgPQj+cLfttyXF/7bXSkLnN3BMMH8UN3uUB/cxJeJZ/J/VXcqu8ohqJNgaqzs6AxmkZhRmgoOZWguLKfNgN9Bmc5aBN14dGmGlpc06zkZtzwVQbKAgUvHnFvIdBhoUOeRK3FXn6qrfQiBNzuOAV7p3sV2iJIZdJHKQx7mT/wjiYIIer7xnC7OTlVJQ/QVniU7f3rzgdtOhi4bQTgDL5NF51Wu624Zv2ElxoDAnYNpKLMF54We82zoILAfMe1FuMhF5vwon4Sbyq3Up94ZyZlCBb9xr0u0wcLzJY8XmOdB8zcDPXHjP8nDeuvyCjYc2J0lBsOmNl+umr11pcjgsLDTKcE5dLSCZeWw1ubzuXYT1fMrJ5NkiMi/pcAEjNmpPyRD7pfU6nHCj1Jg1Kdncp7asJm2ON6M/EwUqyE1vLTnj00S3ZNLRIQU1U4gajvNkf4vqkmkADZjvfZlPMRBcc2GWlO2HnS9h0AlrzaP6C6m6i3gN/fyaUlqX5A3bNq61fUeo0/2MmqyeAN3dDRVRlur1b+5LyP6nSADB5hrUPWd7cTjR/7k3K7LX0EnxpaFlag8TmudN2ft0mwOJTBwgng4GluPdLxzqt9acsAiwnZBCcMZ13OVyIxN9UKvrmHcSqxsear0cAueyGTEQVFOckuNoNHvsvlcpk1c5EmlV3PfEeywdG3gdpjAXtRlGj0KcVO0Y4N9ta4LhlJKyTeNQF2WJfBwdeIL11xWS+Pc142SVo7BWVYKcAWVWiKpbFC2hrw71+9suY4FdcQg/Y4JER0LW
 lu5eoWCd
 OqfcYd4og5nFXzDYXv5AQkv7+0aJNA5EdhYM8lzvUsCLQhg4FTOt53o3O/etx7HoiYfI7BV87bibkad3R9r2qomGvxk0jwUudHoNkXJHsSuKweRV7eWFNWdRj8ptvE2EkiLMYvUoFI4pnuHj6OUqXc1eYbOzjd+VjmFZJPhb+0NOciLo7IvbG5VOGbuo2WlL+RS5QAfkgsT6qcK8rNguenRY9ZUzlp9skRsB4jNqFw+vvIo3Gsm/QrOx1Ha5nq4a/X7dWK3O9t+aC4fg415wEuamjCCoy6y697UY9cmiuN36Xy+NJ2K5R/PTR1amd632rHwftV2cwcub+foeSnG0kZen1D0s76eTaeiklkuSFoi0vCTQrO+eYpoZjDuRi65CNnI1QguOq3RZkgJOfOMph0/Cf5XyegecRo8pHUYPqZaLJosUZoAEFYdgG283lMByIj58hdeN3J3h3eZx2xTvk0ABix1k8EUzb3ceP1o0uWxAC6/8gD9uveNKyViAxAsh2JwhtFOPowBpPaHI0Ik/IktykoT0fVrWQXWzesaxi89XtCheV5b5sguR3BkJUi6rmEHJTn2Anh04StDJZgPWVtSwGP6tHtIFqWT3W
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 11:38:32AM +0000, Partha Satapathy wrote:
> Oracle Confidential

No it's not :)

Also, why top-post?

confused,

greg k-h

