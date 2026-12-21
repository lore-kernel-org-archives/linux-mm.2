Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 937A7606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 02:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NvpA2JL4
Received: by kanga.kvack.org (Postfix)
	id B12CD6B05B8; Sun, 20 Dec 2026 21:15:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEAA46B05B9; Sun, 20 Dec 2026 21:15:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A00DC6B05BA; Sun, 20 Dec 2026 21:15:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 225B56B05B8
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:15:54 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 94B1AC13A5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:15:53 +0000 (UTC)
X-FDA: 85566374586.20.CEC3973
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf26.hostedemail.com (Postfix) with ESMTP id 18AE114000F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:15:50 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=NvpA2JL4;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf26.hostedemail.com: domain of gshan@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=gshan@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797819351;
	b=I5ZLNnF+P10mblYyMgP9XhyTBNa3TSPsRoKyLNvrYlJ8d7/kIFPFXG4tO9Rs6njLb633wd
	YfYBeCsQWhSYdhWLcyYsG5KOEkRyGG6g3NNwTYX8AGkslGFLechc8hN4XNf2VY9Oo446KR
	kptFOJRl7DNLj8N2G1vx2/9R6Z+L3GE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797819351;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YTAzF+swqSiWFtOrkzBqZx9LbmeXhMxpLJ2CbQg43wc=;
	b=xAPI9k2Vgj4VB+kA2a8Y+XIbkqbjeTQzGv6DewJwcgDRMkKuOpbmEAV6S+De1EiWb8eAMn
	sVUxy+O8ti/MAdl+fEhx8IHwYAcEVq30mJWDlXwJnEha5+Uszo9LEVdBRsYQVWbkZa/+e4
	91ClHUaKmqa2x2P3n2z0Qa93Klr0sXo=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=NvpA2JL4;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf26.hostedemail.com: domain of gshan@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=gshan@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797819350;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YTAzF+swqSiWFtOrkzBqZx9LbmeXhMxpLJ2CbQg43wc=;
	b=NvpA2JL4+w+poFLAEGwGAAcOtOTomBk8myrBMfE2SIscSMntBl/F6LChCok/z0Zsm4kKtC
	dTFYdZk8xfgDEUSJzzd/ywWKX9f9ARGUokdXZBZx62RCQf0QDcxIyIVe6nUetafc/TbhQo
	gQhVHtOC2dXe9DbylI5I9rS0vVHEOE4=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-676-KQQdjM45PaegU6MXpw6ZsQ-1; Mon, 21 Dec 2026 02:15:49 +0000
X-MC-Unique: KQQdjM45PaegU6MXpw6ZsQ-1
X-Mimecast-MFC-AGG-ID: KQQdjM45PaegU6MXpw6ZsQ_1797819348
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38ab915dc72so889014eec.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 18:15:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797819348; x=1798424148;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YTAzF+swqSiWFtOrkzBqZx9LbmeXhMxpLJ2CbQg43wc=;
        b=RdzF+xR5D/H9/B0Va57ltAHm5egw+HD6emGamXKOMB+LJSrljpenyP9WjRF7jo76y/
         DS4QQIn7YmVHQ71WDSL7uTeHXqEg2JwLRYzDzst2fn8wMMKyIV3K9dFVN98q2gEhvGtV
         0WZlQHCc+FQrBsIFodBcu2NEPCX5RzPma31nqZv9iEwJ32GYaJkf5AtYY8csVzmRgnWX
         SLecIEYvD0MVVq0qQDF0F1D0lyvFMJJ56EW2v2bG0QeKhYvEQHcax4cKpCNLU2eXsNTL
         H+LJhVYvIELBdSfNiqliBuE1DLxoElXamHDEhmWW5nJ1Lb0qGwE4iVv1Zn/SDr2mRVno
         CD8g==
X-Forwarded-Encrypted: i=1; AL+hErE+Y/vkHUhjkgFxHcYcdlh1C0a/d/wZT3lnZbG3ezaFMtUWxwsXt8+P87LuHn6mTqk1AW/eHyHcyw==@kvack.org
X-Gm-Message-State: AB4q+uGFuBIQIT3PIRvDfycN+MZtE2xeHjzCzCWzQsOltLTbtz/OHmUV
	61im4QbVdQQePzN/jiPo9/xX2ZRAtCbU2DHOAEF/l2gr1q5IdfneSUQJTVzQFQwr7Ci0QpRQsLp
	4IupnMwPe8Y1GWzQFhyf3t5rEXnBEDlXIPS+6W/P0+OLir/vU3rUT
X-Gm-Gg: AZFdTZeIWL2hAKsz+Y0/p03BHKRyqczn5ceDKYko0mtEaQGvDetYfoLWX/lkC34aTZ3
	2pyRqTQF+tQexV6gmZ4fyhYWB6TzNrfJr7eTwzNgtye1FEYjtez1Umm8DuIaZB/YGS17l+Ehld5
	GetWsPCeC/Ct9ZOi8MKFQ+Oei93pVkeviTeldEM9E/qHKCw7sBGMohOVa9j23xr93tiKgKkBWt3
	nbbd3zmbaHBCPBrdhlKOzK9xytCw4HlNF1zC1TsPrWxOsBBSWGaMdHNzJjdXWLFIccfRjuyKige
	6cPBOdgYkhyLPxj+YN1SpOW1zuYLp/YDN/ZVVT2wsDchwFxNDtsXPa308HCw26bgm5VnK/ViA3j
	2CMh+BVcz13bEOI2X7enJyYcarppebe9GsV/tz4sWMvj2U7TrmYBJQMbA/FY6FCW5u6QiXQd3fL
	ZaXmB3rRg/Byioos+tka2IYJeB2Q==
X-Received: by 2002:a05:7301:418a:b0:38a:ba87:7158 with SMTP id 5a478bee46e88-38aba877227mr2400068eec.22.1797819347915;
        Sun, 20 Dec 2026 18:15:47 -0800 (PST)
X-Received: by 2002:a05:7301:418a:b0:38a:ba87:7158 with SMTP id 5a478bee46e88-38aba877227mr2400030eec.22.1797819347366;
        Sun, 20 Dec 2026 18:15:47 -0800 (PST)
Received: from [192.168.68.52] (n175-34-8-244.mrk21.qld.optusnet.com.au. [175.34.8.244])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99cd3e62sm19136449eec.0.2026.12.20.18.15.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 18:15:46 -0800 (PST)
Message-ID: <7870578f-dce5-4b9c-8716-a8c4f4fc5dd9@redhat.com>
Date: Mon, 21 Dec 2026 12:15:34 +1000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFCv1] mm/mglru: Remove protection on prefaulted folios
To: sashiko-reviews@lists.linux.dev, linux-mm@kvack.org
Cc: david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, akpm@linux-foundation.org, kasong@tencent.com,
 baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev,
 axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com,
 baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, peterx@redhat.com,
 fdeutsch@redhat.com, shan.gavin@gmail.com
References: <20261221010121.157247-1-gshan@redhat.com>
 <sashiko-outbox-280807@kernel.org>
From: Gavin Shan <gshan@redhat.com>
In-Reply-To: <sashiko-outbox-280807@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: pa8gVOcg4BdoDRktfte-fD2GDcsTxhwBM40IeYSFQGU_1797819348
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 18AE114000F
X-Stat-Signature: owoy5myugsor7w45tfyfktwwbn5bdj3j
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797819350-85426
X-HE-Meta: U2FsdGVkX1+ZHWYJCYSC9CLacWc1/2jAKmv+kaztB+8hyi8xRFDxW4UnTP1ouNviAHzDqUsiYVQk9LDvkxDYFk6/aDBowmdtRFaZRocHoypH9JlRh3lSxegGmb2mh6CUsiQDSAkftBR1QqBJeBoMRaUPVxQgjaPJOtLuXrm5nd963jAvuoyd3bVGTSivxX8w//lQRmkb94HAL3Vxz7Sx5/KMSQ2ZEHSmsV3YF+YN0qohpn5YfIn1fTrmz+90KzHYLzXBPGeqyTFASO+mglEQykMEUoIL1lnwhFczZvIrp84tJO2kpJGnNWG69Nym+r8jNmDnG/qD7madyqpOc2od/Qq4k3BHWFJ2pS8vfih7h1h15Qk1E6RIufekkTHA6YGUY43EwMB5AVfJqJO5kug6C9OcWlEHx3+oT5mIqI/qI7/+klteLF6+ebaoq810pp/OUnYNTNcAHBNlViTOCFFaYfzZSKPlVtrI8UpJuvzqMCcI1svJeoeowFXlQ63M28p2ApTcCI8MONjnLNfqteSOvXdjCSOPqtbIHi5zZIXN0WqvapevcbFMYZs15tzYTTarFLgA9XL/R/1aSUt9x8g79oSc0RrFQgWqA+mbLFbezt4P6h9eUM8CNvv2Cn/uX2oDMdaf9WqlxBt9LMB9pSurN0saVWnVcYX7IxhtXSsicIPxB6YBckwMRsEKnQczi+BBLLIEYel6leypNvmHlOnJQ6Av+yzN33YxtnWVtBFGrUN1khoK8FAwehCr3jO54LgeIkLAqtqC0vyK5AIgB4umO3tg0xpGlYRtmcdcdZbi7xacyDGrv8nHU1UA0QpUlBbgZTfJ9mm7SQSIt2q5Tet8PuLjkI6Sn4D8++pX6uJCxuFd0XV6/JgU+pdxNHawlrSRwYXw3r1PbhUpOI2ZWYS0IpZn/g6DT3v5atgzphP43qKrF1f6VzpeXBeC5yoyuJD20QakbR+NzV+qEkEV0yk
 jUjb0Wdh
 0ojE8wHRKaZfYKxFBwCvZoLD09HrRt682FzQyAhXBdtvZ3rrkiUpce+aNxCKcVsZc1N5waUJ1pGMAEFI1C6Jgv8+H5KpjXruB1YN1fpzMXVvv9dOlRUWu95YnQavwVKOokWbnO5IKVzoI3OGV9ZRuwQxOKgKB9PkWXqbQsODUw+kmdaLKhFm10gkWWrZ5u4tdMMz/GePSIX3wVLNAuoNdXNCaGtkq9DN5nvKEyumqIyXj6UXZbqWxvPE5TfbwAoF+qs5psoL1ITKfLb8sMlD48YunNE+PG8akSbIdHpfCIGoFzsOXetEG9KLs5PPOZEpY7KSPDc/r9LIBPpX+WohL3tM8+VVhEJzqaL+gyA20K2XADCZoKnMy03B9MVxphuTkh5XEVqRJAAUG75z1UTAXtjUuqC0CFm8HeNlGAf7Ep213Kp1a5cTRAHWs3BC9OAv4tvT1FIp6bE+LuC8Jp+N/8OGdXO+MiNFrwTgSbmsNV9OPNBZZ4+FocxHU4Mvr2y+4RIvQ8KLTIETnB/2IEmTqe8D/rFg5HbkWZWy5tr1+4a/QV/HjA1UrEnNKdCoIJSU2EOpsfDnJL6IT+jNy28vuFIe7ZpGtoVJ8AkaTmhW7n/F23uEKfGQcGK9kR28Ok9rWMUdev9nJs6EG7wiWWezuT/29/FkfpjeKH98nya+wiQC4a+d3FUV37LkH5w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 11:24 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm/mglru: incomplete revert leaves stale refs check in
>    lru_gen_set_refs()
> - [Low] mm/mglru: lru_gen_folio_seq() diagram contradicts active
>    generation logic
> --
> 
> commit 91d595c8548423171ded5e3601eb7332cf7216e3
> Author: Gavin Shan <gshan@redhat.com>
> 
> mm/mglru: Remove protection on prefaulted folios
> 
> This commit stops calling folio_mark_accessed() on newly faulted
> non-workingset folios in folio_add_lru() and stops treating PG_referenced
> like PG_workingset in lru_gen_folio_seq(), placing prefaulted folios into
> the oldest generation.
> 
>> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
>> index 71fa0596ff6f7..fd10b03a19e15 100644
>> --- a/include/linux/mm_inline.h
>> +++ b/include/linux/mm_inline.h
>> @@ -313,7 +313,7 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
>>   	 * +-----------------------------------+-----------------------------------+
>>   	 * | PG_active (set while isolated)    |                                   |
>>   	 * +-----------------+-----------------+-----------------+-----------------+
>> -	 * |  PG_workingset  |  PG_referenced  |  PG_workingset  |  LRU_REFS_FLAGS |
>> +	 * |  PG_workingset                    |  PG_workingset  |  LRU_REFS_FLAGS |
>>   	 * +-----------------------------------+-----------------------------------+
>>   	 * |<---------- MIN_NR_GENS ---------->|                                   |
>>   	 * |<---------------------------- MAX_NR_GENS ---------------------------->|
> 
> [Severity: Low]
> Does this diagram change contradict the active-generation logic right below
> it?
> 
> For PG_active folios, lru_gen_folio_seq() still computes
> gen = MIN_NR_GENS - folio_test_workingset(folio), so only workingset folios
> land in the youngest generation while non-workingset ones land in the
> second-youngest column.  Removing the divider and PG_referenced label merges
> both active generations under PG_workingset.
> 
> [ ... ]
> 

The point is PG_referenced isn't used to sort out the generation for PG_active
folios. After PG_referenced is removed from the diagram (for PG_active case)
by this patch, the diagram is consistent to the existing code on how the
generation is calculated for PG_active folios.

>> diff --git a/mm/folio.c b/mm/folio.c
>> index 7a3394e7c5dca..7d37ddaa32c27 100644
>> --- a/mm/folio.c
>> +++ b/mm/folio.c
>> @@ -501,19 +501,15 @@ void folio_add_lru(struct folio *folio)
>>   	VM_BUG_ON_FOLIO(folio_test_lru(folio), folio);
>>   
>>   	/*
>> -	 * For refaulted workingset folios, set PG_active so they
>> -	 * can be added to active generations.
>> -	 * For prefaulted file folios, folio_mark_accessed() sets
>> -	 * PG_referenced so lru_gen_folio_seq() places them into
>> -	 * the second oldest generation.
>> +	 * For refaulted workingset folios, set PG_active so they will be
>> +	 * added to the most active generation. For prefaulted folios, they
>> +	 * will be added to the most inactive generation, waiting to be
>> +	 * promoted if they're really active enough.
>>   	 */
>>   	if (lru_gen_enabled() && !folio_test_unevictable(folio) &&
>> -	    lru_gen_in_fault() && !(current->flags & PF_MEMALLOC)) {
>> -		if (folio_test_workingset(folio))
>> -			folio_set_active(folio);
>> -		else if (!folio_test_referenced(folio))
>> -			folio_mark_accessed(folio);
>> -	}
>> +	    lru_gen_in_fault() && !(current->flags & PF_MEMALLOC) &&
>> +	    folio_test_workingset(folio))
>> +		folio_set_active(folio);
>>   
>>   	folio_batch_add_and_move(folio, lru_add);
>>   }
> 
> [Severity: Medium]
> Does removing folio_mark_accessed() here also require reverting the
> folio_lru_refs(folio) > 1 guard in lru_gen_set_refs()?
> 
> Commit 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace
> folio_set_active") added that check because folio_add_lru() pre-set
> PG_referenced:
> 
> mm/vmscan.c:lru_gen_set_refs() {
>      ...
> 	/* Promote on second access */
> 	if (folio_lru_refs(folio) > 1) {
> 		folio_set_workingset(folio);
> 		folio_set_lru_refs(folio, 0);
> 	} else {
> 		folio_mark_accessed(folio);
> 	}
>      ...
> }
> 
> With newly faulted folios starting at refs == 0 again, a second access
> reaching folio_check_references() -> lru_gen_set_refs() sees refs == 1 and
> calls folio_mark_accessed() instead of setting PG_workingset.  evict_folios()
> then resets lru_refs to 0 before move_folios_to_lru(), so these folios land
> in MIN_NR_GENS with PG_workingset and PG_referenced both clear and lose
> workingset protection under memory pressure.
> 
> In walk_update_folio() when walk is NULL, the same guard delays PG_workingset
> promotion until a third access and leaves stale refs == 2 on the activated
> folio.  Already-workingset folios with refs == 0 also take the else branch
> and spuriously call folio_mark_accessed().
> 
> Restoring lru_gen_set_refs() to unconditionally call folio_set_workingset()
> and folio_set_lru_refs(folio, 0) once the initial unreferenced check passes
> would match folio_update_gen() again.
> 

Well, I knew you're going to raise this question when I posted the patch. Here
is the answer I had in my mind: The logic of promoting the folio on the second
access in lru_gen_set_refs(), added by commit 6cbdd9726fb5, gives a bias to
accesses through page-table with more weight in the promotion path. This is
consistent to MGLRU design and this is intentionally kept.

Thanks,
Gavin



