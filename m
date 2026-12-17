Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C81E606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 06:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oDBbHgHs
Received: by kanga.kvack.org (Postfix)
	id 3EB206B05B5; Thu, 17 Dec 2026 01:35:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 39B526B05B6; Thu, 17 Dec 2026 01:35:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B2596B05B7; Thu, 17 Dec 2026 01:35:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 103FA6B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:35:21 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9939680220
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:35:20 +0000 (UTC)
X-FDA: 85552513200.24.8A2C752
Received: from mta1.migadu.com (out-107.mta1.migadu.com [95.215.58.107])
	by imf31.hostedemail.com (Postfix) with ESMTP id 919732000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:35:18 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=oDBbHgHs;
	spf=pass (imf31.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.107 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797489318;
	b=AJhTzkgMN+CRHzEUdvk6XNw+y6+NRpjRaScJce/CiR1rfW20olkhN/9YQFJUYrdcOSm3ur
	TWQ+OibUx7U9rzARcSCxqxpmpe9A9XGhB2zHG9fPpQLYucC46IxkAI+/DukfxHlPoKnIIA
	WTirD4uzXghXk13tqvW70otK1NzsJgw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797489318;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u9nwdL4HxTo2QquakblGDJvqUCv5WPgnogdr6p9LAsM=;
	b=xqzQyXl1zPWcoXMRAtR11XFWMCq6TLlT7Af3tSXEE2sP8cyyp75B3eV3LWkhEV388mlJTI
	IkmWQNFKtczFtm+Waqv6WFrPaS45qBmAQXhN9KoBFeQrt9ebduo+RBP/O2ZqAvp3GEHMOn
	xcoSQEmMoDNJu6vgDUQl1Z4lR9pcmPY=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=oDBbHgHs;
	spf=pass (imf31.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.107 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=u9nwdL4HxTo2QquakblGDJvqUCv5WPgnogdr6p9LAsM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797489314; v=1; x=1798094114;
 b=oDBbHgHsJmNxY3oBup6PSeYQpF73hhL0hKpqBFbyzvD6kEiRRVbRWZStZFWOpHyi/dd7sBzd
 z29+pUF95hhaRUvBBXXetDt5Sy/uAN5Xt++8IIZ7inEdXWfAYamaGUiQ5CzaaL7xlrH1VLlgd9j
 QS2XkWdswTfe79ufQrAYqlEQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e951989d497cf85f;
	Thu, 17 Dec 2026 06:35:12 +0000
X-Mizu-Trace-ID: e951989d497cf85f
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 2/3] dax/bus: fix device name leak in
 __devm_create_dev_dax() error paths
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <e1980fb12d61ed42c35d427384240da068e20f7c.1797170921.git.ritesh.list@gmail.com>
Date: Thu, 17 Dec 2026 14:34:58 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 nvdimm@lists.linux.dev,
 linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 linuxppc-dev@lists.ozlabs.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <D3CEC3AF-C5D9-422A-9952-768D03817352@linux.dev>
References: <cover.1797170921.git.ritesh.list@gmail.com>
 <e1980fb12d61ed42c35d427384240da068e20f7c.1797170921.git.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 919732000A
X-Rspam-User:
X-Stat-Signature: gp3ef7tadgbbcoywgszzjhusts1c6h88
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797489318-921545
X-HE-Meta: U2FsdGVkX1+YI1McKMJxdCss6xdEXcw6y6Ya3SUAYnom0LGdLhdNSPziGgv9cXhMxeceeQc1Fv5Lixu7tDetwsRBkl3q4+osCGQCnTRnXBI0AsU8l4Ej37DCYwnijbAfAJsx2pgsMxGN+cOTXE8HstQ8c5F3+3+nfAODB2kqKqLQmXZARhNN7JiN1M7JZagegk1UHENk5A0rUz8UYqQRW0rJbyXERr6sT5/GutEiqJIcxS/fVvvZi8Dd3QfEYuqcoIYEeQRxMKZLcDajp0ZXE9pFBCYxmNvbNyMT1ziQqxF7OF69Du6ER22hzh/WC9B42rYdL/n6i726O7fZY4mK/zGrGq1+Q02KcFsWZHq8RxwYdxNITq/UAyOOM5tZcjfkjmstvd2Z0YQ41NfizLsq9Lum+3qQGEFa21NzplmHykKvMEfzwA+UVQLQTBNGAW5xZc7AlTS2bOmbWftIg1AIUWMZQa97tfwwVLAcAs2ZUkJCvTZ20c7qhAZMHh9qMfMo2coAm6NgeVbAVcY0/43h78jPGHYsgKh/GSDJX3Aeyiwz3lCBfve0MrjrYL7NFWSe08/jqaJ18XpMI3IR3dRfuX9hcxPy0Pxw1UZEP/OzHVqIsF2dSsJEPb9IDew1wzgnTffnBT0E0hY9kX+nsl8oPMZftCmxHY/4ZZ9tLsrI2p4jJWBvMUKXPnGckuA0Z+aeC5H8DiQtp3tjTocplc2mA4O/JGkKXirGF652C+3mPWmxx0rZV82H+k0SDig0E0vPs2aYc5xgrKtMrY6B3ArrLsgBgwULCcmV7+EvHWc8nxTDcNZzHn5SIX2aV6FMLFN/ne3K48aWIuapZc1CDOEbetS38V34QQ5C6ptc1UyDSFdxQoZhZ65NkTALze18Y+tOuGdbunb/lTa8RquxYWRrwfIugSuBpJ8zgO7QwOMfRbVbek+xdVRIj54GxLqUsKzwrwGAE/KsanhhPgbDKrl
 Qwp6UqRW
 f0ZHcjsR8+MVRY3aqZOrZlCfyL201TMqp2AzjKKzQs7WewsQmrUg630QiT8iqmfycgMLFisfeonKud7ipucB5iosj6eHTYup6+znLprsxBNfJ2c2GypGwfOobDyctltWEzWKTWbPfr4iqD96NXn2zqLNEvzHmVL7n04bc9O0bAqwLtAONNR2fTskw+Gqv8MFW5Y9SfUtd4J5qz3cqj+9snXTzH0dfadOXy5iw8JeCe5RfX4Gs0cSKmpOYqQyEeSysiOWIh84nhcExb3AxuWVRYv7PVsVSSEAOmrst470UwiBJUMzRHEdLRiLWEekLjHPWOV5V7QuzfPl5jEEXK8io+jiQMBcb4lf4jpdDEGINz7QjxTwRlRuKDlf7emBu7kQWiRCBPulTo/Sru1csH4pQcoW6jHlxZO1w5pmK1h86P/Mx7SRrWT401YvJDUmnleRHKSRgWujPG8KmCJkAGExpzp88GIr5GLS8AkEbc0y4GN5pZBbQ7VHMJZZ8IVCBLsJ+XD/mis7jFIy8AH3fb/mKbOfskgunEMRF0/KEuXs1VeIyaD4q82zvxcA9itxUCNqPJnvT+hNI4Czzwjo65wxa1z92n80vk2V+qKYNG+djoaV0qVqenh5U2Hi22Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 13, 2026, at 23:07, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> __devm_create_dev_dax() calls device_initialize() and dev_set_name()
> before it allocates the initial range, the pgmap copy and the =
dax_device.
> When one of those three steps fails, the err_range, err_pgmap and
> err_alloc_dax exits free the dev_dax with kfree(). The name that
> dev_set_name() allocated belongs to the embedded kobject and is only
> freed when the last reference is dropped with put_device(), so it is
> leaked.
>=20
> While at it, let's improve the error handling and route every failure =
to
> err_put, after the device_initialize() is called.
>=20
> Fixes: c2f3011ee697 ("device-dax: add an allocation interface for =
device-dax instances")
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


