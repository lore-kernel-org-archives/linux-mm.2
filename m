Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C627606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=R4lZiFis
Received: by kanga.kvack.org (Postfix)
	id 8AE356B083D; Thu, 10 Dec 2026 08:31:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 85ED96B083F; Thu, 10 Dec 2026 08:31:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 79B326B0840; Thu, 10 Dec 2026 08:31:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 58F536B083D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:31:04 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CFEFAC0745
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:31:03 +0000 (UTC)
X-FDA: 85528159206.18.1DBD3A2
Received: from mta0.migadu.com (out-208.mta0.migadu.com [91.218.175.208])
	by imf08.hostedemail.com (Postfix) with ESMTP id 3FECE160019
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:30:59 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=R4lZiFis;
	spf=pass (imf08.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.208 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796909462;
	b=eoxAuwnQk016FLsHLEc41DD/n7I0QnFtoEKl6Qkft29mjzVotVAVeoXOcogApiMQjxUMth
	FYgGiALo7MQlU6qW7tYaEO0oosWU1HyN4Pgp72Cizk/K+1WAMkysoc1o9YrtOsp3uuuVav
	yamB4pcfMaRYWrpeXbRkMiwf1PFvEBI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796909462;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M34N2awEKECSm3nKbbtvt9McOIAiA5JsfveCIsEk4jY=;
	b=mqjDiGTpvH67BOjMVytS/gCYvwPSfoWAdNdW7hBHH1nApi7mI3ZZPJSmLMvKKegXnG0hwe
	obprJ8WpvZr0G1Rh8l6RiSNJKGb9faz0nwp9sqzEsqTIHeyJ9RZJp2jNFRpHBHkeHxyjqn
	S7/5cTgOOWo+oCaFmj6s+zn6IxGsWFw=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=R4lZiFis;
	spf=pass (imf08.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.208 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=dG74H64ijLZkL88OQ/NYK/xiTzcci6PvKwm10y5CDbg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796909457; v=1; x=1797514257;
 b=R4lZiFisvpHiV9xzLdVxccNzsojwB4YC0QJmx1F55yDoLwhspBfHbiXupV5smHRNVZkLE+mb
 dzL75phGQxG4KSQ4O2NNW67QL7zbS9E6X6DQntUEJrXLvuFOEI+4cJs7UdR9ep1krXXT8huY2F9
 V1ncsdPsqNIewo1VMtwtfqME=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 641dd2eda9740c0e;
	Thu, 10 Dec 2026 13:30:56 +0000
X-Mizu-Trace-ID: 641dd2eda9740c0e
X-Migadu-Flow: FLOW_OUT
Message-ID: <01302ba6-0b6b-4686-a323-eaae44a74016@linux.dev>
Date: Thu, 10 Dec 2026 21:30:51 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/7] mm/vmemmap-optimization: move common helpers out of
 sparse-vmemmap
To: Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>, Lance Yang <lance.yang@linux.dev>,
 linux-mm@kvack.org
References: <20261209113010.86993-1-songmuchun@bytedance.com>
 <20261209113010.86993-6-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261209113010.86993-6-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3FECE160019
X-Rspam-User:
X-Stat-Signature: g5xs4bhb5shqz3nwjqgf9oo6htoq4ost
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796909459-976611
X-HE-Meta: U2FsdGVkX1+ZF5ujgNCyCJIMxPBUFgDXOI9+M2vrTsg7m6MWmCoSUu+zhTGTUixTyvSzbU8iTAzjyim3fbsm/hh6zRiKWXiiVJCYNCVdXyipfcKOYM9ZeciXasdanorQD4ezG1lnuIBncWi0UitHERA5x/JbZe7Io6ZYmFrMN53udpzjC7eyWJYA/J2JJ2OVOoyXLDKIW3p5ljHSWFDlXcDW3UZg8N6d4dURGKfd/EEpl2x+2gNpRnFO6OR5FlQRk5mz7TXsgD9aWzf/t8SjZF+aPIqd+YsYwVyErbmzhdgaO2M/42MJ9dNMCLJLNzI1AtgPczl4j3wzd+WfivgGEu2qgwSPxLNrDUZ2B0Owxs1HHvOfVxaQznU+oW1k/MjO5FeqGeTcO87Mv9D9Ra1vMk242OPYnpnwUiluCFvRNXzOXdOgFJ22ZEIrlGS0YttK8AOTNvouIYgvnq9lwRXrqDS3tnl8vTwPniCEDXaZajfpJsUCLbP213ef7WzJchpYRgnWt6MhLso/JtEF+qSLEaFsujCdSvVQzD2g/n+tCDadv3s1o/w1egP0WHzqZV1PaMOMczi6w5WR94u38uphfikbe0ENB98+gSiTOTbswYxzDWOfd8EPxTxF7+vGK+xtYkpMrALrDkm2O9msSO2sa2TImpKzrLltp+LMtHJ+GPWdjYtWVmfZIV7fa/RP8ljWE6mpQaQ+fcYGXpZMKeCl13gRnqkQJmf2kButJK7aQVtuBWbT92SMrngEhbMiAdtNRCH8YZSpbfD25DXbSdjq1+/z4PnLQi8tJ4/jemVTWck0jC5sTcmPtuPXPwug/L+isOI8S4ejIywMNBaxpKyY1nKpUppH+rKZXlXixTmTtEsWrE0DMMvXWBRWWUfMXLDCe+0pTkdhMFR6C6Ff//kvldOK92Km3Hn4xT6VZpF9fDbVy+p7fmeC38CrgtE3FCzQdVpoY1Fa6hsWHa9Zu58
 6rUuH/j9
 6CPcbV1l3c/UnjM3N8afPDIDXRaz1767CcyFYu/54PAms8J2e1NckeIYkoVpEdbiUvNj6NCEwNBSkJgSb7rH5GAk6eenJjjv5VFxT7YURAUXM081VRCTyWmisiuFOOOjnDnrTLDkY/RfOiORinimRtj5Msne8ES2rKdlA5En+V5skQAO/h62YiPHsLiHp6txMnIUNszbq7nVXkoduqyBEcOylN++yg23joE+gM2FdWMC55xGi29IhIYCpOGwukTWZ5fPCQ6xvgySuwVDOvmG/JNcu9ilrvlnndUQ4v7qBGIm7Nco3OwvOLvqlDcJVdZtpVLa24hrfiFhrSO/LHQ33qBUlynhNQpm16ve7fVsX/FNMEhIbsT7fkS2KJAFcDEnh/xj2PI06urAfCuMKfxMVMmfAJsIzV8HfTW/RQIEIQybJN5E/GsEG+EyFs0e41PLWBSBkKrCyBz5ctdst9C1NLJ49qmHMiZezJ6AEllk/S2eVxVLvRqxEVTlyqBJvx20+FB2Y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 7:30 PM, Muchun Song wrote:
> The shared tail page allocation, optimized PTE population and section
> state helpers are common vmemmap optimization mechanics rather than
> sparse vmemmap page-table construction.
> 
> Move them to vmemmap-optimization.c so the common implementation has a
> single home and sparse-vmemmap.c keeps only the integration points.
> 
> No functional change intended.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
>   include/linux/vmemmap-optimization.h |   7 ++
>   mm/sparse-vmemmap.c                  | 144 --------------------------
>   mm/vmemmap-optimization.c            | 149 +++++++++++++++++++++++++++
>   3 files changed, 156 insertions(+), 144 deletions(-)
> 

LGTM.

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi



