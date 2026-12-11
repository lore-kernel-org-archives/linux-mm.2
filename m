Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5AC7D606A335
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mod9A3dC
Received: by kanga.kvack.org (Postfix)
	id 673636B05BC; Fri, 11 Dec 2026 12:23:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 64A6B6B05BD; Fri, 11 Dec 2026 12:23:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 560C16B05BE; Fri, 11 Dec 2026 12:23:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2F5B46B05BC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:23:26 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B58C2C0B01
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:23:25 +0000 (UTC)
X-FDA: 85532373570.04.813F886
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 9EC6C180010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:23:22 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mod9A3dC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797009803;
	b=x9vGS+8oDcXK4lO8PJ8GMISTgxH0Xjf6IY6yMyMp5VAOLAWudC+suhsJgXp5/qzIkKN7kC
	pqu4wb5mvXiJ3pGCQ6qVMuX9j6csH4HfNN62S2rdExYIj+W5q2q3UQ3IeUAfECexsgrtDL
	G9OpMJJ5UbKAR7L3iBYCm6sHf0Cm+ZA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797009803;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ScEU1zYR2oOLLNfKBcR48jPgFcMPdJRuOm3yEeKxmoc=;
	b=E5i2GAlOef4AlEtJE8oqeHg70MY7q5jfluChSnRUWpKRT9ijL+3RSzObekrQ9j/0sUQjSW
	DJ2RUKDKHiujFGohIS40LQGuHNH0jW5+igMn4qgufyv/ugX/VbyuAUcMFeEu14VeM/cUYG
	Yb044daRtHd6I6G5aHeqhu0lX67gvSE=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mod9A3dC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A1EF646790;
	Fri, 11 Dec 2026 17:23:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D7A51F01562;
	Fri, 11 Dec 2026 17:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009801;
	bh=ScEU1zYR2oOLLNfKBcR48jPgFcMPdJRuOm3yEeKxmoc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mod9A3dCThRFBcXRleEWVtJLGGqDBFr8ekZINCuW5RfKixmk5U1lTnoGi526AlNk7
	 VAkw4KXt50qj5agreQlsYdwIAwac0Rfrl+ZcBnpQYPy7neOYtih+rnbnDk3wssp6UQ
	 jAD7PkkgSKCnWFyih2k+Ekvj37D2Nfe0sooKjk7e0OUMAyBY7JIuEpDnsNuN/zCFHL
	 WMupl+YoHj54mIJIogkkq0W02VjnkXvqpBwz2JXKlya/NQd4vLVEEkWqJwAqgnANxr
	 pGIzGItQwet568ItleC6BEyG9GofSsjSCKbq4DcCAw/EgFeIXQyQLHvy4UJHbVMopR
	 kP+vmpiNIfrbQ==
Message-ID: <8868c88a-c326-44a9-a53c-193c0966a05d@kernel.org>
Date: Fri, 11 Dec 2026 18:22:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>, Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R . Howlett"
 <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Alexander Potapenko <glider@google.com>,
 Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>, Marco Elver
 <elver@google.com>, Boris Brezillon <boris.brezillon@collabora.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Chia-I Wu <olvaffe@gmail.com>,
 Dev Jain <dev.jain@arm.com>, Ian Rickards <ian.rickards@arm.com>,
 Jann Horn <jannh@google.com>, Jeff Vander Stoep <jeffv@google.com>,
 Jeff Xu <jeffxu@google.com>, Kees Cook <kees@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Peter Collingbourne <peter@pcc.me.uk>,
 =?UTF-8?Q?Pierre-Cl=C3=A9ment_Tosi?= <ptosi@google.com>,
 Ryan Roberts <ryan.roberts@arm.com>, Tomasz Figa <tfiga@chromium.org>,
 Will Deacon <will@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 Miklos Szeredi <miklos@szeredi.hu>, Baoquan He <baoquan.he@linux.dev>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Allison Henderson
 <achender@kernel.org>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 linux-mm@kvack.org, kasan-dev@googlegroups.com,
 linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org,
 fuse-devel@lists.linux.dev, kexec@lists.infradead.org,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 rds-devel@oss.oracle.com, linux-kernel@vger.kernel.org
References: <20261211002027.1385448-1-jeffxu@chromium.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261211002027.1385448-1-jeffxu@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 6u16rwq9z4ywcbgrgqctxgwtya6wqwze
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9EC6C180010
X-HE-Tag: 1797009802-86943
X-HE-Meta: U2FsdGVkX19+OLb00a8ubUaZ1wrbsuGCqrJPvG8xAiXc8mrzgTeKO8TFauBKrOvlXcMinP4v4SDRcoddx+llGnA8Ak9NQvq5a+bVP+ktt1/ML3iNdcL/0jUAv7nu/w7GvG6/BesU/sWdraeIMrdZ2Y7K8qewM6urafM8VdPOk9ZNqlzYg8qN28PXocnmt1CLK5y68mJIhhLFnoBg3v4UdMtezz5u3VAEvyAONKOeIsdskLImPXfnfS+0KWob470MExb4aXP/rm3sIPpQa76ERJgbrABOF9i/jF+6+RYO5sVq9QXPphx7NFV2zZB/uXtDqDAJySNgUnUc/S+LB8kShMgq00oeb0Q3TNufTpnlFJSG5kHNJyp2q39n9VP0rtExj2ioUEtnu2NC9CWdFVkA2N1Vxvr/1tDoU8GVw6HFWx3P1bNwOogxgAahHpHwkCJ4BJbXTzccMMKM3BC7n2HxV5O3rSD3GzO4gOdjZClAbtjUfZUZJ19P92dKUkdeqBl7+Df7GYKdbdpvQcFfFVs198SfsxZ3yEhPTP3rlirm8m3kV0d9JmGKkHIYIdWTsnReC04A68ihViVsS+HuXWeDDR+86cKBYCryw6JCB+9rlczHdePtNhsmyao5E2mrvsYp8W9LazeBwsaJAPXGK63NczMaUQbzedhOJ0G0IBHmncMeGjXu0j5c0ZRobADA/AZEAK8VtEED2maTFQo+tXKnMGjlP/w7b9kiCLtxNFIBKfjLqzAzWJ9PPCiHM6SI1EWSgaKqpbvL4xri4P9b9pEiPPMosh81QR9M2Vct7ISWI8vdZ61B8nCpSGK3FlGEy4cWwfd4fjMF58XxNyVNsrIi/H/B6b0S8MRGokX7x7zklkwQVukkr+X+mevIYMjv42ZccLnh7cedhGiGD7BVMbU8eiHm/SBDQ6WfPE80xscwT6oYIy8sbN4mf2CwmPDdGnUuTDcTTWapbmcDrAxv8th
 eqa+JesL
 waTxD5psJNboUzOxXb/3D8tDFfe0Qlya/JfMgC9YabMdx/XcpJWvSRcmNya3B186ueCvNGScjiK70mcPd9GBoikgB859Aeyi+zxC8Yl/Va6GCdWN2pxrvrIyRHnJpQkXQwnNnqQXGx4Lsw6KFgTQIxRpKooK59wDwjNUjSNC1/VPMHcrsxFkVVJyjbxIFawGpk/eiD2a+M3I/wvR6fqX7nNp9GcQaDAyw5jTtkRFEtz00eR/oAaTY5WiTZ1tkpnf52SpP1pnBfQweh+mM/Si+vdOTngqaCl1ejb5tXpQW8SWcWnfyPFyHTSdm3cUjxgHbBJIF9W0OcTFjx4ZPHBMLL79789S+5Fs20PDoHsz4CMIJjNWbKgG+KzmRYxpVdP7yZBTzvYvC12e06rYzKOhgWiR78vxqKoPPkf4xwAt2t75Qc02+aJxxgxTOh0n5ZGMcFI/gtG7dScewnflvVFI4dbP8NIHSWIrhoXPghXvFTDdtfuNY9U7yi3APIhjCojXWRFIQm7MgXxpo0XRxLKSUE3dKHomOCnZBdJWuqTdCsbX8sKAOAWGY7k0ONRsXrfzWQOz/PSf2fbDQl84IPyTzZmwGzmHeth8bckGK1ADoxfz2ACE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 01:20, Jeff Xu wrote:
> Hi all,
> 

Just a note that this is something for after the upcoming merge windows.

-- 
Cheers,

David

