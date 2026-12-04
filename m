Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E76A9606A69E
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eMbzCKqf
Received: by kanga.kvack.org (Postfix)
	id 082746B05DA; Fri,  4 Dec 2026 01:53:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 033676B05DB; Fri,  4 Dec 2026 01:53:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB2F16B05DC; Fri,  4 Dec 2026 01:53:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D0C256B05DA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:53:32 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 08094A0290
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:53:32 +0000 (UTC)
X-FDA: 85505384664.25.56B37FB
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	by imf26.hostedemail.com (Postfix) with ESMTP id 0DA3014000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:53:24 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=eMbzCKqf;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf26.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.130 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796367210;
	b=WZK3qehPZiC1iXVi+Hdjp21ypGmtl0IQPBvUE7DJxyWb5YZkJ7AyyS1GCbsMyyLMmBfe9Z
	o+RLvFbicWSNuwwl6Zq2bIyuJTUl1ue+GUcST3o1o5ej2Yj/2+A75PZe1KMMH47qnTlsCT
	wEJGc+rGWiDBRhXaLLuZIUo3Y5hr9HQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796367210;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5TaI/en2e69H5YYrngzORIt9dERzMyE+s/WCG8QXRXg=;
	b=dkTNOWEGPX+7ExpKUJCOJGiHs3HRwlO2/dcAN9MEepk9tHmCLnrxNOFRIWrTSwfyyQ0xZs
	WnWplK/W16i02IR7XoFafA2b1LFgVzbPgbW2+bWilDGnMq5zrK7zf+pKnh10jtW3HI/ScL
	jOGH4+Y7tn+UJKpL5/oKxvxvuaXggcI=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=eMbzCKqf;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf26.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.130 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796367201; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=5TaI/en2e69H5YYrngzORIt9dERzMyE+s/WCG8QXRXg=;
	b=eMbzCKqf8Bl1jseEVSG2+/EagZlnEEaBHtXLHQew2jFjX4su0xnv4F/49SXqqBa2Sdz29i9gxZ+ttVCL5lp4God7XW2FXJ6OiJqgjZ2oUoFiWsNK/h5E+3JzKX6jbK6YJVNkwnf3eI3mTA6AGq3HGJrAG27rTeuGuT4K2EoAnZo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R771e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XGGJtTh_1796367199;
Received: from 30.74.144.139(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGGJtTh_1796367199 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 14:53:19 +0800
Message-ID: <739c48b8-28c8-4182-a320-cfe971be2e92@linux.alibaba.com>
Date: Fri, 4 Dec 2026 14:53:18 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/shmem: don't allocate the replacement folio with
 the folio locked
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 "David Hildenbrand (Arm)" <david@kernel.org>, Hugh Dickins
 <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261202221938.32846-1-azpijr@gmail.com>
 <58f4b1fc-1a99-4a30-b9b7-347475a2cf4e@kernel.org>
 <b8314367-a53e-4d2e-ae1f-03fc70ecd063@gmail.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <b8314367-a53e-4d2e-ae1f-03fc70ecd063@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0DA3014000F
X-Stat-Signature: 4bpndi49ote91ymkih6sxzmec1ro7ikj
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796367204-233429
X-HE-Meta: U2FsdGVkX1+4j6hCML9cHYAISz+v0K/tdGQ5n4TiG3bgRNCBepu4c6VfVPAYRs8Di6iZ8cLhnaijqSo//ll7o2DWnjvaHn/Q0iDYNMMMQUaEU20xQxiICIfvBng2ZkcajIYKRsqOIcrRmBwrBPV8bf2tdn94vYhsy+PN3N4ZONEjFOmpC27thCcjF5Sv84S1Mh20WgidD6MB83kGYOhp7NqMIbgcevL94or29WnYvS/DisuQBcAHDTaJ7UVzV/ngXv8yvIU7QtzZGG/OW9AX288UHsQwFqHB+DYzGKTNX1/u/MfF6ANbKTWbyPmcuOHXSX8+yZY3ObCMl7wYLUxzoqkY7N0a174Vkl8NESfBtEYqd0XJfJZxT1I7joBsj546uvMaMUNTYWowjkOoPK687hrilotaTxrKTMqT2CmqNLI6dWG5rwicgxbUUmd3jcg3/bA+BoWGbVzMYLCqhed9St2/FyX7Yr2gJu269XsbYAEgBQBMX+pgKEF2go6y3bty9aOMUgONAUfQAkUOH/rBQY3TftmLecKtmhAMdaJLLA9kYMh4nZl8vTyVzCB5MxYGeMlYQtKdtlSUJ9fsCzRDxb2aYMsg7s93Qarwf4s/W0QP8tB4dNvrOyeQGFLlJdqRIZHWwU9eLdaWzJk4M1x94IYIThnVm6nYuzp2ckDR9ZCDYZ9kNXdlLWPAAzib09yDY2wBD46fA9YX36b+Q0h/VlHFqjsOW4Wn91P1EpBMlJi9LQ8O+D+LSXrnmKjJ6zFMQVaUph4R2sstV16FHohEVa7XjPOhcjCFNLmgMYlJ1XjoiqjVlr7aNGmMuv1xMDidWLVPMdZ3GjC7priaKxJv3aoe9UBvo+ump3pSxdmUfKcVrmtJTt9eODsADaMpLwWu0XpHJiqlPTBhEaBhKxN/f4ryqCfC1Pybaz+sEY0sDhQSbdVviIoc2fuLElWqYZX9Y/zkL3YJhXLeYz9aKBt
 7M2q1jRB
 iyw1u68aMk6igrtmimVJHxqdPrgAGUeKpGStDWPv32C/l7bg+mJHYh/cKTtYkqNXX+SI9PXfU0K4wcARNULy8R0QuP8QkMosng7G/A5zaos8+YExcyFSwwSn3/MNa7N+omo6K3ZF7s6l7ifVjB2v+FKabPXR8ZuQVubrqbDpTA1aHce6gZpu37mIz461vzlxwQmXV4qS7f8cQVOEpabEBhzHtKTuwwIJ18BC/w8vF80IAu4WXaW0cdIdepvvaCFSz2rQJIDpKowzShPvO/Y6Blo3CfJJyVuex8y5+njbd6aqatsmmSwcPexbD4zayhK2oiv1sj0nhI2jFx/RJlv83Ri5hy1uAWE8wNDbdzb45L8bJ1KSNi8f3ptWJFyyH4zmQaXNkIQurMkMKarGSZiVBeBM76IzpmX7LsNYrn4zAbMHG+k+BBkn489gBkbqYlvsIm90o7gsNJ7hy7TWHriW9gF04/No4WsJoBeHr+AgmFEP5ryCrQF0av8m4w6lJGaIXfRtrDhJuB8LbJEt23kx8bjxTdw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 6:46 PM, Jose A. Perez de Azpillaga wrote:
> On 12/3/26 9:39 AM, David Hildenbrand (Arm) wrote:
>>> @@ -2636,6 +2639,9 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>>>   		index = round_down(index, nr_pages);
>>>   	}
>>>   
>>> +	if (shmem_should_replace_folio(folio, gfp))
>>
>> Can we cache the result and reuse below?
>>
> 
> sure, will do in v3.
> 
>> Or even better, check for "new" below instead of shmem_should_replace_folio(). I
>> think that then nicely matches the "new = NULL;"
>>
>> That means we would move the
>>
>> 	if (!new)
>> 		return -ENOMEM;
>>
>> out of shmem_replace_folio() here.
>>
>> Is there something that would prevent that?
>>
>> Would look cleaner to me.
>>
>>
> 
> yes, that's the early -ENOMEM from v1, it skips the swap entry checks
> Baolin pointed out..

Maybe David wanted it this way? Then shmem_replace_folio() could be a 
void function.

@@ -2546,8 +2545,9 @@ static int shmem_swapin_folio(struct inode *inode, 
pgoff_t index,
         swp_entry_t swap;
         softleaf_t index_entry;
         struct swap_info_struct *si;
-       struct folio *folio = NULL;
+       struct folio *folio = NULL, *new = NULL;
         int error, nr_pages, order;
+       bool should_replace_folio;
         pgoff_t offset;

         VM_BUG_ON(!*foliop || !xa_is_value(*foliop));
@@ -2637,6 +2637,10 @@ static int shmem_swapin_folio(struct inode 
*inode, pgoff_t index,
                 index = round_down(index, nr_pages);
         }

+       should_replace_folio = shmem_should_replace_folio(folio, gfp);
+       if (should_replace_folio)
+               new = shmem_alloc_replacement(folio, gfp, info, index, vma);
+
         /*
          * We have to do this with the folio locked to prevent races.
          * The shmem_confirm_swap below only checks if the first swap
@@ -2665,10 +2669,13 @@ static int shmem_swapin_folio(struct inode 
*inode, pgoff_t index,
          */
         arch_swap_restore(folio_swap(swap, folio), folio);

-       if (shmem_should_replace_folio(folio, gfp)) {
-               error = shmem_replace_folio(&folio, gfp, info, index, vma);
-               if (error)
+       if (should_replace_folio) {
+               if (!new) {
+                       error = -ENOMEM;
                         goto failed;
+               }
+
+               shmem_replace_folio(&folio, new);
         }

         error = shmem_add_to_page_cache(folio, mapping, index,
@@ -2708,6 +2715,8 @@ static int shmem_swapin_folio(struct inode *inode, 
pgoff_t index,
         if (folio)
                 folio_unlock(folio);
  failed_nolock:
+       if (new)
+               folio_put(new);
         if (folio)
                 folio_put(folio);
         put_swap_device(si);


