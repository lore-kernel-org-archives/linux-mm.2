Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0EFE9606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 14:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X7IySPDL
Received: by kanga.kvack.org (Postfix)
	id 3069B6B05B1; Sun, 13 Dec 2026 09:57:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B68C6B05B3; Sun, 13 Dec 2026 09:57:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1A4C56B05B9; Sun, 13 Dec 2026 09:57:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EF0E56B05B1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:57:17 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 08980140DE7
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 14:57:17 +0000 (UTC)
X-FDA: 85539262914.15.101A9BD
Received: from mta1.migadu.com (out-131.mta1.migadu.com [95.215.58.131])
	by imf09.hostedemail.com (Postfix) with ESMTP id E734F140003
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 14:57:14 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=X7IySPDL;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.131 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797173835;
	b=2miBtq3f6efg/v/wETOKl/PR34U0e++o4uaxzyyBpgHqScQQNXO4DFDVuwNjNXqRSI7Koa
	24Zw+ptMvKKzgi4CqeJp2fhcA4BKb2b1gFTshDvB8zZ+h6Bd6ncSzF94wA6GGhYBY6tMyl
	go2pKahxwR+epXgoj5JyPCWrwKn5QBc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797173835;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pOBSjp9HoK1//JtwjOSGSHz4//v7oPnhuJlz/MmP3oo=;
	b=mgZXsK3mOMj0KwHo85NC6wBM/bDf8OfpXfQjmBcGBgzVoyC0NVD4Skw8CVf5lKZGSAQAj1
	JFtCVV+cJ51KP4AL+3Ju8h8RMhG5cqKSCFALAV3SRbKxlJiSliWrougtpi8xmobHXmxZVC
	MXH6AwdtQlYvn+S9r188Ka7tgmhxBrY=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=X7IySPDL;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.131 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Y9hryO2hyxwRRCA37N9Jccf+9biQb1G22QO13c3P4oo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797173832; v=1; x=1797778632;
 b=X7IySPDLGzpEfrla3jEac3R+TwCAFc0rVAXXNzHPTZ0TOvk0zeG6GlcvXnvchaTrWHA+ZYD7
 wmPHorHkINA4GzzYbXIHVthY0fjalELoOJoXYqsKA+rBro2osCcpB5Z3QJXhOBI6AL4mh+IVnbZ
 MvRQxrqFGHZazsH2j6KoNVj8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4fe1a3bbceba5a21;
	Sun, 13 Dec 2026 14:57:12 +0000
X-Mizu-Trace-ID: 4fe1a3bbceba5a21
X-Migadu-Flow: FLOW_OUT
Message-ID: <da140c4a-1071-4f5d-b7e4-b6cbbc08a30e@linux.dev>
Date: Sun, 13 Dec 2026 22:57:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] Documentation/arch/powerpc: drop the
 vmemmap_dedup.rst document
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, David Hildenbrand <david@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <20261213085404.18807-1-songmuchun@bytedance.com>
 <20261213085404.18807-3-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261213085404.18807-3-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: jodwcrsayaz8spq58o99wk1oezwewgt3
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E734F140003
X-Rspamd-Server: rspam07
X-HE-Tag: 1797173834-55925
X-HE-Meta: U2FsdGVkX1+BCK6FmnYHDzfVmE9VDdXJdBU7BtOyJkHH/xeE9NChkfUZfjdcVTXEUjESHX4/TRgchfci7AOC9O2vLJ5nHoKFxxmgrGtbTIHi7jhvXd2dmVpP4WsYFWPPUSMGWWyL9AkZuzACez7SEQKcIiyZOkextcvmwgPiuURfB/fBqlqjCnOegvEXlM0K5lHQvZV/sRwlSXCfZxuIMU2y0bSuFdMj9kwoUrKfJ2AhE7TUqOMaq2vuviSCz17UyGve3uz3YGFDE+nppwRg7ahIOm96V/BLBwIkmLR21aGPO4vd1iJUChrFTT6rKgNHCZf3Z2KxdZs9jXLyeh81IySxxvLXxU5XVQM+z3cK7rh8c+T3iK93u4tsSI8a1Aj911/0RtNT9amJ/Bl9l6flmX53UdDHEmNh2qUvR6vovznCh4nyaEAGrJGzbuJXz4/St7ju8R4RTQFTQuWIU0rzYJQ5u2w+9jwST+w9rcbOYgf4nKTyWxigiV5IqONe7tEFxHykvGF0qsbmWaMg3e/pV8oJQQqeRMqgGDzr3rjAElyx2PqhJHBRtpi0OJWej3hyVw1hRqNMRWOx3IVYtRgFCId1sjAMznOsp/Xd08Qf8TA3T0+DE+a38eBpuPr8wsfxw2gN/uOXEQAPcFhusqtvkRZ4NHD5D2Icd7z20VJK3Ev/VpTbDDxRr8/poANZDu6IktOEQn82g78rnma0c83BwA1GAwoNpTkx2dYzn/xCaY/Cg+sxc9UDNgDwYxq0pQarXlktEXAQS4OT2rWMJoSMczfeq6+1RwCBOooUPMwszeaBjvjX1B3/zXPkBY88ph39PJcVb6oDt0foFhkt7xaHZPje+ZYAdb/4tenMfkYj7Xi2PEDsUAqfUVWh/z2REsae1P4djE+A3g4ZX0100LR7xMnHmXgqInndZ34yiWSJtbXZyaiVKbhBwU0Pf/Wk10Ny8E6QfrY/n5+Bic0stKg
 mmqyQwl0
 SXB86tKRhASsQwfb2KHbHizGKItMjp2jc/JUZx9s9kogj0DzVyV15t2fcA0+PiiWCYHgUjnaEIJADV5AFn3PDbaQj8b54nF1ychVmWqItCivhTsmdci9arAOCb/Xoq5oHBCTmC7HZ5DQImniGX48otLLzgse5Ur3GVqpeahQJms2HyKIn5/2FVyUWufcGhnkO8fM6Suxxy0iCSievm9QgGWRa/kBA8gLDD4CjyqTwDIsSLhiY9VheoCFd5lYjiLENHVXVktzsnhqz0HUm96SCJ364vSGW1UALM2rVG/DU+ESvf0PHfIE6j2YTjCv6XXlPKX013xq2Ps6zGr8EPMQYcJshywZmRdh+IxpuL4+MjLgm5Uf44jR3yn5dYhgJsEyNXgzDOaJBqQdU0Bvn71VxsOhh19H42q68XW0GYG15pZQinyNwDzIgBB1Qc3drOGEOWRy2aMVpVWqA0PPkoRfspg1NsU3GnT1NRLIElGObZLyoSJiACIYc0Epxvj0Iu5I0AGR3unWyLLWDGNqtJ2d0ImI9K2K8plIsWaH/RQ9McwJEcDOKrKO31tre2w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/13/26 4:54 PM, Muchun Song wrote:
> PowerPC now uses the generic vmemmap optimization interface, so its
> architecture-specific document is redundant. Remove it.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
> v2:
> - Drop the stale powerpc/vmemmap_dedup entry from
>    Documentation/.renames.txt (suggested by Sashiko)
> ---
>   Documentation/.renames.txt                   |  1 -
>   Documentation/arch/powerpc/index.rst         |  1 -
>   Documentation/arch/powerpc/vmemmap_dedup.rst | 47 --------------------
>   Documentation/mm/vmemmap_dedup.rst           |  1 -
>   4 files changed, 50 deletions(-)
>   delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst
> 

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi



