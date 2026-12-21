Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFD94606A683
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 03:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f78KJAmr
Received: by kanga.kvack.org (Postfix)
	id E86C16B05B2; Sun, 20 Dec 2026 22:35:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E372C6B05B3; Sun, 20 Dec 2026 22:35:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFEEC6B05B4; Sun, 20 Dec 2026 22:35:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8D58D6B05B2
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:35:26 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D78091C4F0D
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:35:25 +0000 (UTC)
X-FDA: 85566575010.29.4B969A6
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf11.hostedemail.com (Postfix) with ESMTP id 5E0A340002
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:35:23 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=f78KJAmr;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf11.hostedemail.com: domain of gshan@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=gshan@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797824123;
	b=VSB1fJTQu87xvdItuDDbXx0KDdFg/LuRONuiEA44KR+/iDdtUcHJpFE7yT29//NHTJXwx4
	caeQb3on8XA2JlBGYh3zAmNibmMEkoGk+JJt+2iIxaZIqdsJw/cp/B1diua1WQEjq2AATa
	RD0bPIacsQBkFVYx8M9N7Ve0iDZNfqg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797824123;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/fQm4YlJV4aMjNpQFpoqzv6lfg263XmJe9iabWgnmF0=;
	b=iaz+IAfcugl3qQdELPRw6FK78C0MnlGMHgL76vn7whn8ORxXIFNN+bjMKCdWxNhV4i93KV
	Px97Q/tVE4ASWEBuQ6nKcwo9T+ncB53iiGA4Ipy4/kXwRD8hJEFZq/MpxhQECFsbnliESS
	bqbK+DDKsC7SK3WVGI7YKqodaTL6Viw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=f78KJAmr;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf11.hostedemail.com: domain of gshan@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=gshan@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797824122;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/fQm4YlJV4aMjNpQFpoqzv6lfg263XmJe9iabWgnmF0=;
	b=f78KJAmrugzLKzFBR/a7ARrMMdMAIXI/VxZ+4BY+t4HQ9lgoQgpY8WOhwIKc3ZOxydIhMz
	011tZMjvd3dl28/0sMBhiZq+4uITNjQFPt/Bu0ky8cKwhWiGzmbFP2sVVFolgTtuMQEfjx
	FX1jQRx3h7vODeTD1n63Snh5Zwsk0m8=
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-515-zNKdEdlxNRqWGUfaXt3vJg-1; Mon, 21 Dec 2026 03:35:20 +0000
X-MC-Unique: zNKdEdlxNRqWGUfaXt3vJg-1
X-Mimecast-MFC-AGG-ID: zNKdEdlxNRqWGUfaXt3vJg_1797824119
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so3864663a91.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:35:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797824119; x=1798428919;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fQm4YlJV4aMjNpQFpoqzv6lfg263XmJe9iabWgnmF0=;
        b=V1DZu8LsGfAtQ15r0MTPgl5zP6a166v4RukCSJWEFdPDafPdQeYTFXMXIV2eBgU9CA
         YL4Z/4o40SqNoWBnVq6sLZNcrKUTZmrvuJGepNJgWVD73HT7zJAhP2Zhon61Dlv18gMw
         nRMNMG5xUT+Rf5YCFhPHKCMCqqi2om2ezWXdiIeR9hlrAWIT/Lg+GAQU9OIhMwJLetRZ
         ur2yaJhcIv8Iav0bycPrjEoaHT9jFA8Kg1Bk5aiF7WGMGxnDHzSJwD9fWEAQLEIUWab9
         u2XQrtiIYAqQ1vTf1X49StV1mQ9ljxiscegZaXxNQMUf/X85+womH9eEFbBr4zNiS/+6
         ijzQ==
X-Forwarded-Encrypted: i=1; AL+hErGlll9C8+FlassV+n8NXD4hUvibN4RcRlq9hQNolQrXCUVhayVUQjqMbW+HlHMqg9V6YCUlgYiCbg==@kvack.org
X-Gm-Message-State: AB4q+uF5KFBKQU7fverrBqwjh2n2rmgTnChqFuoRtRaMcXgZZEhaF+yi
	7Sn/HKDybw0+LHnRdSYxbp93dBoEW226+TPwBARGClllTjeHtznyJVkrlVRuknsgtEAGGwAQ7GP
	0vQwxSgDENNYV7kLA/8+RLjxJQkxuFtuW+ow6pesD/FC5b0yrEP2N
X-Gm-Gg: AZFdTZdTx2bjyv/YdEHlQftAjfzlL3bseDrTDsRJoy7UDF2YDL3xYdWnb7j5x6OYoHh
	7nF6GWwcGQ+IELa3T+1qujKHg1zfX/DX3EThogWR3+nToLgMHtNzNQs06T6Wc371t99gGdoEVvK
	jktZIZhVFED9FTMZ1Usm/LbnB4Tf1rP6wpkgGogCdUNgJSxMwf/jEZLuCCSOOta9apu4MXF1Bfa
	NL/dhnqjDwmoXv+jkUz9W2ygfK6gviqkqKxu5hQfUxaf0efyq8IZSS80ZnX/y5Uo4oBYVHBucUk
	+B1OdGJSVbMuB/oe5FE8QVqeAUUp2XbsD7WjdiZzZgAw4Lp10HpvrymfIOmYKNQx2Yb9rEFHGBK
	IBW3FfWhCJFKbmobOB1y47yGZ2GUabvDa9iLLCwODdeOBs1Ec+jld2QRuuES7fQ1X/tGtjwp/Nk
	Ya9knEd4ozU3ZJhuK00z6hjMriDw==
X-Received: by 2002:a17:90b:2804:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b9b6914279mr4257616a91.31.1797824119092;
        Sun, 20 Dec 2026 19:35:19 -0800 (PST)
X-Received: by 2002:a17:90b:2804:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b9b6914279mr4257596a91.31.1797824118542;
        Sun, 20 Dec 2026 19:35:18 -0800 (PST)
Received: from [192.168.68.52] (n175-34-8-244.mrk21.qld.optusnet.com.au. [175.34.8.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm6216773a91.10.2026.12.20.19.35.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:35:17 -0800 (PST)
Message-ID: <afaa042a-6319-421f-9f1d-d15bfa6b22dc@redhat.com>
Date: Mon, 21 Dec 2026 13:35:06 +1000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFCv1] mm/mglru: Remove protection on prefaulted folios
From: Gavin Shan <gshan@redhat.com>
To: sashiko-reviews@lists.linux.dev, linux-mm@kvack.org
Cc: david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, akpm@linux-foundation.org, kasong@tencent.com,
 baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev,
 axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com,
 baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, peterx@redhat.com,
 fdeutsch@redhat.com, shan.gavin@gmail.com
References: <20261221010121.157247-1-gshan@redhat.com>
 <sashiko-outbox-280807@kernel.org>
 <7870578f-dce5-4b9c-8716-a8c4f4fc5dd9@redhat.com>
In-Reply-To: <7870578f-dce5-4b9c-8716-a8c4f4fc5dd9@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: QrQOhaI6YYMZIKCCYXGoUEsysc5mIPh1Ml4vJom9i7o_1797824119
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 9kper55kfpit46iocwa3nr1jqtfbs8zr
X-Rspamd-Queue-Id: 5E0A340002
X-HE-Tag: 1797824123-805776
X-HE-Meta: U2FsdGVkX19aULayzpufx6bzQjFFwuglIe4EEILtxY0ooxhsW+La81jzSwdARHYVSVMkaG6c7njkzNmvh6pDfcgCI1LeQNqRYPOVdzkF6s8PL+raawx739RCQ7aZT3pSLuHyBFgUxhIQUqsGnAgvbsPpg+k1GslMNr9xOLvMSbEDSNADoSRASwiiUVxowkL1ayu8D6O+4MfjThgt7zl7WswhyAZe1RzGK6DkXymO+UghP1womrkekl5WyKA0VN5qerkaE0b/3HkiADEnh5OFfC212chiAlMDFhHTl3pVTQST89eZWf/AQi7KgGS6lkuawHQmFmugf4OMsyr5CtV9rZl1QlX3C5a/IHOObu1hi70mXav56uN+H7Zi9u7uXpqZTLHd3qqykPD3kPpJqWtGeidZ6uwisyRJFPIRdoIvlhetZHXESSSWuHb0C5mapCL4vhA+j+1EnEcIBUc3odJJJYjUNvGZvmQ2O5/I+nI2mQ7yjUqNT1qicEdjPA9u+T3UhYk1KuZDhwSGqdUPNW/wZ/pU6CuHZI9RKui/mPlqwEuDNnspRO5voWTLjc2kfIuXzGaV9mH4UCRyE6sZqYSpeNER7l1TVB45kMyFn04Ur4D7z8LWdWiacokUrlnX2065xqhqRsUypzc6UFqyTc3tQWhWuxs2RHfcpsKqB1L2d/TdKqpelG4USrUJl5ttx8akjLUAXGhRdUYLcfb3abimjVvJx60QhhSEWUivIRdW/z8AM6jR6iPgunpnqgF2hGqWF8LbhdTfZGKxincEDunYtj9EOkSb8ynAK18CFKk8YuB0y1GT9ia00D4+Vyatl/s3cSQfcObgeUnEGY8vp3CEpBkTMUBOdwrQiUEbJlm38paB5ll3ThRgzBQgC+FK7XbizwHJ+tiy9glfALcOL68CfdVvk5iOuxMNvpbd9ShhYLbZnLLypCB3IDzR/jyAQDBD0I/U7nKy0F+SiXPIIOW
 q1wkFjpL
 Hpc20wfYLGeQjgrzB6QTpHob8CvkJrWXFfLrFfsaLoU/pu7XTZ0T6PJw0uVjGFNd4ISmWfG3wJWpVEbJPIpkjf44k5n9JoUKIpWK8LRaDIVHCvF9iqu2Lwbj5ade0jujOjkx2K1pu8aJtRo8gnTC/4G6DU+hJ6zwIaD6mk7RZSsUI4YCqd3N9Wf69H+7l578PnhEmMU1jxzj8crLJTwsUkE0D1e5r66znfJ2h+PIA0SLPcrswfxely5M/dk0yWqioh8a4ptWfSZ0PbrhTE6+nrxWzni7HZiKNbcVd+x8VzUzEPZUEGq3r7A9tGOu19BaJD79yh9ELS0TdUNknNNNII4kP8DmRsFljIDvlKkJSwLN2X67ETwTxA1eUUQjAwHHA8HTJ53AzrMQxy4rhNwgejND8pDD5rSrdr2/ltC36t9QtolJ2P7gvQ5sbkMIDjgDmrvXnAXIb2n0UcmAV59MG4hTMhrbecLT47nh7s/TI4zh2wBdD97N9oS5CCgfDdxdov9KRQ5fqksr7ucVRjvs22K+hULOYNQsAiIcV37k9tkEVgugz1yAeboKAJKkWPY7w8/2MyBRPP83vR0XCm+6drkrmLx2QTachN99Ct+dIlXSxwhpUREGjBeXNWJBItKMad3pk7uYdHg0d7NuRXpM6A4vPL3ALckyrh6vcxBs50ATEenVo6f7gFZ0REP5qCTyj/z4RfxAb+HAvjA6X3Ef5XZ9AYg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/21/26 12:15 PM, Gavin Shan wrote:
> On 12/21/26 11:24 AM, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issues to consider:
>> - [Medium] mm/mglru: incomplete revert leaves stale refs check in
>>    lru_gen_set_refs()
>> - [Low] mm/mglru: lru_gen_folio_seq() diagram contradicts active
>>    generation logic
>> -- 
>>
>> commit 91d595c8548423171ded5e3601eb7332cf7216e3
>> Author: Gavin Shan <gshan@redhat.com>
>>
>> mm/mglru: Remove protection on prefaulted folios
>>
>> This commit stops calling folio_mark_accessed() on newly faulted
>> non-workingset folios in folio_add_lru() and stops treating PG_referenced
>> like PG_workingset in lru_gen_folio_seq(), placing prefaulted folios into
>> the oldest generation.
>>
>>> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
>>> index 71fa0596ff6f7..fd10b03a19e15 100644
>>> --- a/include/linux/mm_inline.h
>>> +++ b/include/linux/mm_inline.h
>>> @@ -313,7 +313,7 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
>>>        * +-----------------------------------+-----------------------------------+
>>>        * | PG_active (set while isolated)    |                                   |
>>>        * +-----------------+-----------------+-----------------+-----------------+
>>> -     * |  PG_workingset  |  PG_referenced  |  PG_workingset  |  LRU_REFS_FLAGS |
>>> +     * |  PG_workingset                    |  PG_workingset  |  LRU_REFS_FLAGS |
>>>        * +-----------------------------------+-----------------------------------+
>>>        * |<---------- MIN_NR_GENS ---------->|                                   |
>>>        * |<---------------------------- MAX_NR_GENS ---------------------------->|
>>
>> [Severity: Low]
>> Does this diagram change contradict the active-generation logic right below
>> it?
>>
>> For PG_active folios, lru_gen_folio_seq() still computes
>> gen = MIN_NR_GENS - folio_test_workingset(folio), so only workingset folios
>> land in the youngest generation while non-workingset ones land in the
>> second-youngest column.  Removing the divider and PG_referenced label merges
>> both active generations under PG_workingset.
>>
>> [ ... ]
>>
> 
> The point is PG_referenced isn't used to sort out the generation for PG_active
> folios. After PG_referenced is removed from the diagram (for PG_active case)
> by this patch, the diagram is consistent to the existing code on how the
> generation is calculated for PG_active folios.
> 
>>> diff --git a/mm/folio.c b/mm/folio.c
>>> index 7a3394e7c5dca..7d37ddaa32c27 100644
>>> --- a/mm/folio.c
>>> +++ b/mm/folio.c
>>> @@ -501,19 +501,15 @@ void folio_add_lru(struct folio *folio)
>>>       VM_BUG_ON_FOLIO(folio_test_lru(folio), folio);
>>>       /*
>>> -     * For refaulted workingset folios, set PG_active so they
>>> -     * can be added to active generations.
>>> -     * For prefaulted file folios, folio_mark_accessed() sets
>>> -     * PG_referenced so lru_gen_folio_seq() places them into
>>> -     * the second oldest generation.
>>> +     * For refaulted workingset folios, set PG_active so they will be
>>> +     * added to the most active generation. For prefaulted folios, they
>>> +     * will be added to the most inactive generation, waiting to be
>>> +     * promoted if they're really active enough.
>>>        */
>>>       if (lru_gen_enabled() && !folio_test_unevictable(folio) &&
>>> -        lru_gen_in_fault() && !(current->flags & PF_MEMALLOC)) {
>>> -        if (folio_test_workingset(folio))
>>> -            folio_set_active(folio);
>>> -        else if (!folio_test_referenced(folio))
>>> -            folio_mark_accessed(folio);
>>> -    }
>>> +        lru_gen_in_fault() && !(current->flags & PF_MEMALLOC) &&
>>> +        folio_test_workingset(folio))
>>> +        folio_set_active(folio);
>>>       folio_batch_add_and_move(folio, lru_add);
>>>   }
>>
>> [Severity: Medium]
>> Does removing folio_mark_accessed() here also require reverting the
>> folio_lru_refs(folio) > 1 guard in lru_gen_set_refs()?
>>
>> Commit 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace
>> folio_set_active") added that check because folio_add_lru() pre-set
>> PG_referenced:
>>
>> mm/vmscan.c:lru_gen_set_refs() {
>>      ...
>>     /* Promote on second access */
>>     if (folio_lru_refs(folio) > 1) {
>>         folio_set_workingset(folio);
>>         folio_set_lru_refs(folio, 0);
>>     } else {
>>         folio_mark_accessed(folio);
>>     }
>>      ...
>> }
>>
>> With newly faulted folios starting at refs == 0 again, a second access
>> reaching folio_check_references() -> lru_gen_set_refs() sees refs == 1 and
>> calls folio_mark_accessed() instead of setting PG_workingset.  evict_folios()
>> then resets lru_refs to 0 before move_folios_to_lru(), so these folios land
>> in MIN_NR_GENS with PG_workingset and PG_referenced both clear and lose
>> workingset protection under memory pressure.
>>
>> In walk_update_folio() when walk is NULL, the same guard delays PG_workingset
>> promotion until a third access and leaves stale refs == 2 on the activated
>> folio.  Already-workingset folios with refs == 0 also take the else branch
>> and spuriously call folio_mark_accessed().
>>
>> Restoring lru_gen_set_refs() to unconditionally call folio_set_workingset()
>> and folio_set_lru_refs(folio, 0) once the initial unreferenced check passes
>> would match folio_update_gen() again.
>>
> 
> Well, I knew you're going to raise this question when I posted the patch. Here
> is the answer I had in my mind: The logic of promoting the folio on the second
> access in lru_gen_set_refs(), added by commit 6cbdd9726fb5, gives a bias to
> accesses through page-table with more weight in the promotion path. This is
> consistent to MGLRU design and this is intentionally kept.
> 

Ok, I overlooked your comments. As Baoquan raised the same concern in another reply.
I think you're correct that we need revert this back to the original code prior to
commit 6cbdd9726fb5, as below.

--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -953,13 +953,8 @@ static bool lru_gen_set_refs(struct folio *folio, const vma_flags_t *vma_flags)
                 return false;
         }
  
-       /* Promote on second access */
-       if (folio_lru_refs(folio) > 1) {
-               folio_set_workingset(folio);
-               folio_set_lru_refs(folio, 0);
-       } else {
-               folio_mark_accessed(folio);
-       }
+       set_mask_bits(&folio->flags.f, LRU_REFS_FLAGS, BIT(PG_workingset));
+

Thanks,
Gavin

