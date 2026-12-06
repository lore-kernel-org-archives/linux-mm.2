Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A937E606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 14:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E0wXgot+
Received: by kanga.kvack.org (Postfix)
	id A36D66B00EF; Sun,  6 Dec 2026 09:00:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E8186B05B1; Sun,  6 Dec 2026 09:00:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8FDED6B05B2; Sun,  6 Dec 2026 09:00:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6D1C16B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:00:54 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BE56DA845F
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:00:48 +0000 (UTC)
X-FDA: 85513718976.29.C430DAE
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	by imf04.hostedemail.com (Postfix) with ESMTP id DEE6640002
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:00:44 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=E0wXgot+;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf04.hostedemail.com: domain of wsw9603@163.com designates 117.135.210.5 as permitted sender) smtp.mailfrom=wsw9603@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796565647;
	b=mTCb2TtAHSHGYO2JUXvxGCRFdbFm4j7RzoZ9Jn8gMSde3gPB9s/O4JksYrXota0U1jG2wG
	dEQZuz3d2pP95dRrFxIITeB8Z7EinWuDd0n+4VUZg1Uc9MSwJcM36eu3vA5LnhAJURlYHr
	h1+erLFHO0RiR1NSRPEubRz2dC/9Vts=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796565647;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bSy6ShXmnMTs5D/jTkehUMfzx3DhpXhH9M8hucQApHk=;
	b=xJLP4qz9TX0qluntpC4310EDX7PN3zEXt4cc+gpvrxUkDvbJBe0yGBflrHveHXVkLEpe9o
	szXiE+W93J0BE1R4xYHgwl1MzamGW/cxbI4Vp0WHjOBfHlrgGt+01Zle90VKkRjNSSn+4l
	gRTmrWyeMHXtQOws0xUsg1U5FLgSRJU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=E0wXgot+;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf04.hostedemail.com: domain of wsw9603@163.com designates 117.135.210.5 as permitted sender) smtp.mailfrom=wsw9603@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=bSy6ShXmnMTs5D/jTkehUMfzx3DhpXhH9M8hucQApHk=;
	b=E0wXgot+9nwIyWKdGMxPNhe1W6HQy0+t8lrGsnpZBw9nT+ShM20ESmSBGJKSYL
	v4YbPD09TISXutPbjsfFH/y+l0kllFpZO/SoE8XpzTPvXYNsCLoXJgWK0VB89d7M
	cRfma2SiuNVCx2xMBI0os04DRx7rL8ILEJFZpu4ed1Mnc=
Received: from [IPV6:2408:820c:8f88:f630:87a1:4dd4:8f00:1aed] (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAnFh1mahVrDwiWJg--.46611S2;
	Sun, 06 Dec 2026 22:00:07 +0800 (CST)
Message-ID: <39f03be2-5411-4d57-9dfc-0c83666bd6bc@163.com>
Date: Sun, 6 Dec 2026 22:00:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/swap: Don't warn if swap_cluster_alloc_table()
 failed
To: Dev Jain <dev.jain@arm.com>, vbabka@kernel.org, hannes@cmpxchg.org,
 surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev,
 ziy@nvidia.com, akpm@linux-foundation.org, chrisl@kernel.org,
 kasong@tencent.com, nphamcs@gmail.com, baoquan.he@linux.dev,
 baohua@kernel.org, youngjun.park@lge.com, david@kernel.org,
 linux-mm@kvack.org
References: <20261203142306.468748-1-wsw9603@163.com>
 <20261203142306.468748-2-wsw9603@163.com>
 <03a8646d-eaea-4569-b0ca-ac87d2ffc35a@arm.com>
Content-Language: en-US
From: wangwensheng <wsw9603@163.com>
In-Reply-To: <03a8646d-eaea-4569-b0ca-ac87d2ffc35a@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:PSgvCgAnFh1mahVrDwiWJg--.46611S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw1UtF15GrykCr4fCr4kWFg_yoW8Wr1rpF
	Z3K3ZrKa1vvr9rCr47ua1Igr1F9w4v9F1UWryxur98Z3sxXr17uF1qvF1YvF1Du34qqr10
	qF1DK34j9F1qvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRiiSJUUUUU=
X-CM-SenderInfo: pzvzmliqt6il2tof0z/xtbC+QfT22sVamfEbgAA3v
X-Stat-Signature: d71yjaikoj6mtiiscu5gaunefqjqbnsh
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DEE6640002
X-HE-Tag: 1796565644-38930
X-HE-Meta: U2FsdGVkX1/8hIZXLG7ai57ZbYiY80G47F8+C0axdJ8FP+Zb2+55TvvfD+4H4WxEWvPBfKtdarav0vbs+uKhEAMna+BAqeNjJ6eZNhUkB3ED+zIt9IqK3lQnsZjAg+8xL0thOb4yVqrfesyQKzRaeG+2COYRyHDy4Gs3vYE9DEwgCgqdb6iufDGJr5Qy7pGueqHlq4zGvbKj7P7M6Ad4s5Ah7QqmkiF0vuwvSNFrdvU8OF3bjfVmmdzgPdsSCM48+w3wI/uttQiBW7K1Q7HKreWvDaZeAEwGADmgeZEmQvGd7VCITJonBy9tYKGqV/CK3empRgE7vCvdEhp8LxHKEHsA33K1coCV9tOi4R0AmipDwOJhANpr1tlFS4dlR6Z6T24LSbWJWjb7qMgyMhEMBsQ3A2GKatinJUDWPcfNAc1HeqEJB3VtXVY4bwaaB6bZzItDkY880evz9oqWHz7zJDw3cyHeK/ny/S8ESKV4wFm4CxRAA0szWDBq/d11oXaGdZofgm6y36XU8NfQa4P1E4MwtaZFDthsWf8A62J1zUoGSVnj7lz4N/wzvL01TZJEwjdGop4Fb4XU+fm1TmD0bErKUeWcnkD01eoTTYql0Vjqll6d4YDKxQ1nyHUg4KJqeWfadrJgrT5FvHqwEdkaZhOPZoGW0UbKzl7shBIvo0DuK7MbAK5j7U5sRCnbuqkm6vbvqrRpVtq0Gh++kOFE3LAD642jitmiCpCtfjN8+V1SyXmZBFsMc8vuxgtsCPLYIKxRL/8QjPeQEqMK4kTpBbmN11Kf9bOItmXVoWxYTScNZfKXEgYQlqu9NnQgOMl59kYsCoTyes3KgLfuqG/IKeSi+9IBN7Yj63Y+2G3MYzaA6iaVCgnT66TOZ/mHt2lYUcVER15cOwlZaDarR3KYTZS+TAT+n3boNHNxOadpIoDVlcYkMoQyBHBuOrD5rNSBFbSx17vPdTrdLLIWpkx
 6bUmtjdr
 01RrSb2D/RN+ZRrHZ2B+EJR2n8dx4xr+WSzq53eBLznkU1iIinGQrxEB8JeyeEW16M+TNalZx3k6uclaP4XE8hurTBN7DVt9qqiwjOTyL51ufUg3QMY1+dakD78IIKivs3/eiSIbkHUkprw5IbJuuNmdt23Et2Mu7Nab3MKdcTo//5DaGNWXOa9BQbEyEqY4P8CpBJkl6scy5JzowojGgnnVGd9GtZaHxFaPLUd0FSIraeVlMZeSGcm0GpNXRyl9OsOZkyhxXzlBPnL5AtzCZj9nUtpEY2ABkCvB7VwaWr7g496hVNQWAWJzXlH0YL/1sO2vTecx0YuC7GR/0qhJQ4XoNFfDIi3eaJv9g+kp7ICcB7s9XCOpM4EZDFSEMgUUWu4NRcgJqs9UMhvsefxrrWhhXrWaEmh2iCCXOYzL5J1ebvjCTEjshu0JYSKVmtzSd1YAhSyWsSjXTgnTjviu3pzWwWlsFjQRMrV0PMqscLYNAH1kyJHSob3ucYHfVvTBfcbQfc45J4f15yfELR5FmeFpkaWw31DC3kEH0Ar9O4WxdwiZHbfHgORMrTwtq8idT+xtJGDARnwTqJD1kytX3AmiFpqPdNjUHuGNfCtQialLl9EjyTzxUjlVXzyST5517fXzDekGA7T2JzHnMm3CZPn1MbFfhnEwUhqGQAcatqWXqEl4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 16:21, Dev Jain wrote:
> 
> 
> On 03/12/26 7:53 pm, Wang Wensheng wrote:
>> swap_cluster_alloc_table() is mostly used in the memory reclaim path
>> and should not warn when memory allocation fails. The actual user may
>> reclaim pagecache or slab to free up memory. Even if the user ultimately
> 
> What if a process is doing madvise(MADV_PAGEOUT)? Then you may not be able
> to obtain memory by freeing pagecache/slab etc I think?
> 
So we should use warn_alloc to notice the user of madvise(MADV_PAGEOUT) 
that we may not swap out all the pages in the given range?

As I understand it, madvise(MADV_PAGEOUT) is merely a best-effort hint 
with no guarantee on the amount of memory reclaimed. It is just a 
suggestion from userspace to the memory subsystem. Therefore, triggering 
a kernel warning for this case does not seem reasonable to me.

> 
>> cannot obtain memory, it is more useful to issue the warning at the last
>> possible point.
>>
>> Signed-off-by: Wang Wensheng <wsw9603@163.com>
>> ---
>>   mm/swapfile.c | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/mm/swapfile.c b/mm/swapfile.c
>> index 226230dda0aa..b8fc4e25f1f3 100644
>> --- a/mm/swapfile.c
>> +++ b/mm/swapfile.c
>> @@ -602,7 +602,7 @@ swap_cluster_populate(struct swap_info_struct *si,
>>   	local_unlock(&percpu_swap_cluster.lock);
>>   
>>   	ret = swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
>> -					     GFP_KERNEL, false);
>> +					     __GFP_NOWARN | GFP_KERNEL, false);
>>   
>>   	/*
>>   	 * Back to atomic context. We might have migrated to a new CPU with a


