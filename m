Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 815F0606A33B
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRfoSHKS
Received: by kanga.kvack.org (Postfix)
	id 0E1AB6B05B3; Mon,  7 Dec 2026 04:57:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 06BC46B05B4; Mon,  7 Dec 2026 04:57:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E765F6B05B5; Mon,  7 Dec 2026 04:57:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AF6BA6B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:57:41 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2C9A81A07E9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:57:41 +0000 (UTC)
X-FDA: 85516735122.12.6EBF1CC
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	by imf13.hostedemail.com (Postfix) with ESMTP id 563892000A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:57:39 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MRfoSHKS;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796637459;
	b=AjmyLk5iY+KrhZC6GbBMrl86roniNZTI32QOPYR13V/W4tQlfZtkFwgVVBRfNZTXYB0JcK
	vMHR8nt1dIt1FYz40OhM5LX2XraZkjW2dMlUURqc0eXgjd61SfbLNc82kXYTBCeM0Vet0w
	8pp8l+MXEOWZuWsX3KldruODSn1PZvU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796637459;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xBoOfx3qBOs2D6XHGJe4F4r166A41Oe9+gEVCr3Ax8I=;
	b=G9jddG8UCUpalRaRbugNLmJFz2dwKkiRbo70b7yj4LdQ8vFHfAZOwDmSIiM5gtNyF08nis
	NPCEGdNQo7A76UwZo7Hm7rcNORciLNx6sGgBoOLKcmoAlnf03qEeRLBxrVJlCb2EVznvfU
	3R2axBdq26EMkVBcHTKZWwiHX4wZXR0=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MRfoSHKS;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491971ac844so2766263f8f.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 01:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796637458; x=1797242258; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xBoOfx3qBOs2D6XHGJe4F4r166A41Oe9+gEVCr3Ax8I=;
        b=MRfoSHKSAQXGgPlUacLpxmfzG2QD+9nfAbIxq7gqWUaQ8U8wFj6uHOaCkeHWPK7a23
         pR4KdipItJxoNAMGX05lwjodBvmzOtUlrH5QhO5LhwJ0d1WNgBjWy82FQyQsi7bcDgOW
         GdknBxnNEOvCU+3NFABWCMdt3Gts45/B/CfPgnEMZTnITnDqhImrd+Lm7GJW+toWTHnz
         g2FmJLYo7PpSJmyPrZpSgCGZH30NTZJfeIB5QVdkjyLyIR3IIN2CNWtXkh7C44b+VhUc
         pmGVTeIavvGZRkNDDFbTnCGjJu79ncvFbFvKnz2feZaEj6r5c4/MZI3bxjaCzICFASCF
         wXmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637458; x=1797242258;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xBoOfx3qBOs2D6XHGJe4F4r166A41Oe9+gEVCr3Ax8I=;
        b=M4awvVRShc+preHYFqbxyrPdfyoRXvnum256zKhJRLbb5imSRgnRRkTum0onXtAgQr
         2Gxi+nU51PJZATz3HqeJ0jZX8j4i66LsaC61mZ+8XDdC6RrJDflF0iy+zbvs+/38RzAM
         k0ez5LZKzVCl+md01/oqsS+b8mprJVwWzDlW/ZUQ6squDjUAa6nHgJiH4qi1MffrICWA
         +4bv9BG+gH6cSnbLBQmz6fMhgUSG15GT02sSaUxpmXZkSQHOuAeX6TGCke7pPjGlg/wV
         TifgD1ANmc47D36+Z4oD6KKJtvKneDEgZLSYSgzq/D7r5JJgDkvGQ339cLxYCe5oAQFo
         /jWA==
X-Gm-Message-State: AB4q+uHtrrbq4Du6z1U76CdCXe8tv3+kwH9zddc5vvUmK9zUGJxtnGG4
	m91blJPBtMfalZbsTdQFILOShkG7kVvZap+PRncrVzBpHaGxM84i6FVr
X-Gm-Gg: AZFdTZdNClq+G/b4fMktzlJGA1F2jaskhwYMVW3qJ4H0Nn0EIbvW/5pHTSjtBt/+W3C
	ytM1YByujCzOB8hTe1LMv9zozCWup5w5AyMyEfCrxsaMru6YMvvWJkkFEXNYOTDjJ8krxyQ+Rgr
	A7aCHuDtbOym1e3aRLYXqaiL3yMMz+K3Faa8W3fuAA8NZDLrtI204V3QtwN+x34kDTchAxTDB7j
	5ezKaJxzfK9EiS3FtiW4m5Xetqe2O8M6FY2oDrNjQ+NobQ+6y0xy1lZ5xv3xDzgLO9bpiu+jT5U
	RLTDv6HA4z4Kl+Q6l9/lHX45WvGuZzpuzUMlhQcPRcUjy9wvyWmcKbF3G6pG9+aUpFaQYOyyfVD
	QDD4/lzVNED7N7kytUi0os4bp2Fn9OGfbQW6BborNQ1uG0BTHiE44Uwj8dklvUoqiJcC+U/tJXj
	Vt/2DMD9pgKThH5nfCmZpKazlTHmJzNYM7aY+GtcOjB1LBQ2FoVT90KaZ/RVsSyOfpUjEcn3JWJ
	eNsjRMbwHTge61IlRsfg8NBaPcO5Y0eJRWObY231vEyKHlhE1Rw2WgFI4/1cX3NIHuzSKvL/j0m
	bAxo13TJX6HgFTaNP/lxt7e2lXVVBJXSU6fWDkuHGnXulPnE9xHqkdE=
X-Received: by 2002:a05:6000:290c:b0:4ce:4963:cbdc with SMTP id ffacd0b85a97d-4d1e8db79f9mr21186242f8f.17.1796637457649;
        Mon, 07 Dec 2026 01:57:37 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b54sm21073125f8f.17.2026.12.07.01.57.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:57:37 -0800 (PST)
Message-ID: <ba1e2772-661c-474d-8db4-f7047b0316ae@gmail.com>
Date: Mon, 7 Dec 2026 10:57:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/shmem: don't allocate the replacement folio with
 the folio locked
To: Baolin Wang <baolin.wang@linux.alibaba.com>,
 "David Hildenbrand (Arm)" <david@kernel.org>, Hugh Dickins
 <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261205165318.114891-1-azpijr@gmail.com>
 <af628b36-422e-4c06-b5af-cc96fb827556@kernel.org>
 <f6ff9bfd-2653-424e-909a-183dc7fa1464@gmail.com>
 <6bfd39b1-83cb-4806-8933-59e619af4f35@linux.alibaba.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <6bfd39b1-83cb-4806-8933-59e619af4f35@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 563892000A
X-Stat-Signature: oozayuuefjgc9n8d1jdjtggfesx97x4g
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796637459-148857
X-HE-Meta: U2FsdGVkX1/poYMAoKgwdLZPurkSBFDYyR7uyV2zlh6HOFpnldhv/N8ylcrEul5u+3SfA4HsLFiwKu0jkoTp+sJkSLWxZgsXuj6hAqoLFH1Ph8IaEplFNtziWi8ID8uIHghCFZqw2OXtSOz+nW0WOb98Y7sydlIeKl9S4aUlWL0eOuhyCU212wjgx411O/lCeu7VhvxtNVitY6WoNSOFkvfmfSBVSsOhaSrGtSaEfPN3KqoGsrKhdxMoaISkx9qaSHtNg7YhFi+MYPZO7vBRhB0Akov9tabIK1syaAIfN4XoXMXwtp9qFSVI6n9NUwMKiEJXTfdYL/qBngiu0SMKpCaK58hm/b5pRypLw/wPbRiHLJOym9LcMoBobs1Lc2VHXAzLH08fTAy9QkYyVTD9O83qDpTpGb5VGFj03gBnciUTUWfASb15/KxtCfo+ehpv9n2T6KkeDX8WDsZ6LZxGPOjrk1aeb+ja6RN3E9K68JyzG6YB4G3QE24G8MhpGaM/oOZSP1KubWqgtLbp8V+v9os3VKlwwHS/9ojsxoCCuMDnClPfjgKrTcx4TKC4AAziYsON5HZ8n+Z1tCq7xNHudE3RbvY9dcj8wEb23llpu+rNsH5O2uuLF4G7ayHJo6lBan4AH4PhmwHpOu9J8w1gjEskZ64reM8Dwf5448tuQKNIGq5ThsJVIHv1z8+zChHwd3KI72GANwmHrteHxyHT5ZN/zgeTqGeb52xH7U1qOJKPx85iKR/dzPKDf5tEQV4Mm2rTDHsreaKcMZADVrICWpGFIzR+mw5ilPwLVIp4yfCTCI2wh2OHv36d3RIs7FxfO7wk/0PdJBmTqOty1tR+x09NKtmtZJj2K5FTWc9jj7ZT6lWHwQurozOuhE6J0bEtg4EzFcB9hn9rgVenM3lben/lGZVm3F9eni7W7eUBjECdUrSiCaSThy7Gz0UYqoKmtcaQPcqpDwEfbECa223
 FbQ5iXu3
 U/8WvPeBneBb2aSnLm898u/rTprFinfa+2C822t2s/ommRbxrWfjM8tmMG1zIVdRApsyBHqJ9FbgRsliEiu6Hv8+9dNv6X81x4Jkt4pwj+vGGpBCqAs2O1zqKLfwJkKHz03t+5ivAb8SjIjligN237VbzTGMrCB6y90z/zgtz7YdQBxH/1vjz8i2kj45nOqKADzojpL1ErTT7DRRPwv31we19FBxcxcWpqkVccWPNbTedFlYclj4EYNW2zmk0hpi+nN5fDZJFk82nOuJmdAHYa0I7p+TQHm8W3JulW9012z+K67/4NSACiCjSnlnspGE98OufRzeYuPDdMmumQukrLDZ9P2KXpP+2w0Hm0SD5MF56DSXyOfjLwVfwti03reRVzRtkNYqQ1BnRz36BN1NU/eFesFX/Xn0ICGBFkm/4uvbdTcwx85VKv5OyRSwNH0g0ZnMd72v+gEh4rNkcLnK+u58layczXU+IZgxgpZLeAtysE3SFLS4SJz2gjrLwkIwPZEsDyaBYAoKRq7qNP9RhYDyordI4GX7K20Xon0luxfEn9wJwCUNW5+UcMaDaqpEwekL6bEegvoPoI0ny1WwYNVlNPYy8i5YqI1FIw87hwgwGG0YeUelSrlaNbzPRnYBvGPIYKC4Ki6cBNC4+zF9SgRlU/dCWJHU79DOlteJ45Ziel7wK3WhvfrbFpA0S1KkOoDLB16Ge3YPtISMnOzFNTc3ltBxxvFqKCesTPmn3SH0+9qwAzBQk7WmnhQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 4:18 AM, Baolin Wang wrote:
> 
> 
> On 12/6/26 5:07 PM, Jose A. Perez de Azpillaga wrote:
>> On 12/5/26 6:42 PM, David Hildenbrand (Arm) wrote:
>>> On 12/5/26 17:53, Jose A. Perez de Azpillaga wrote:
>>>> shmem_swapin_folio() allocates the replacement for a swapcache folio in
>>>> the wrong zone while holding the folio lock, usually with __GFP_FS.
>>>>
>>>> The zone check doesn't need the lock, so allocate the replacement
>>>> before
>>>> locking the folio. The folio can't be split in the meantime, since we
>>>> hold a reference to it.
>>>>
>>>> If the allocation fails, shmem_swapin_folio() still returns -ENOMEM
>>>> after the swap entry checks.
>>>>
>>>> Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
>>>> Link: https://lore.kernel.org/
>>>> c45c8b8c-0ccc-4e0e-898f-039f84fe1e56@kernel.org
>>>> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
>>>
>>> Thanks, this looks pretty good :)
>>>
>>
>> Thanks! :)
>>
>>>
>>>> +
>>>> +static void shmem_replace_folio(struct folio **foliop, struct folio
>>>> *new)
>>>> +{
>>>> +    struct swap_cluster_info *ci;
>>>> +    struct folio *old = *foliop;
>>>> +    swp_entry_t entry = old->swap;
>>>> +    int nr_pages = folio_nr_pages(old);
>>>
>>> I assume this could be const.
>>>
>>
>> sure, will do.
>>
>> [snip]
>>
>>>> +    replace = shmem_should_replace_folio(folio, gfp);
>>>
>>> Could we calculate this above and make it const?
>>>
>>
>> the folio is only known after the lookup, so maybe just declare it const
>> right there?
>>
>>> I'll wait for Baolin's review before applying :)
>>
>> okay, I'll send v4 after his review then.
> 
> As Sashiko suggested, we should add the Fixes tag:
> 
> Fixes: bde05d1ccd51 ("shmem: replace page if mapping excludes its zone")
> 

IMO, I would left it out since I couldn't find a deadlock chain.

if you know of a case I missed, I'll add it and describe in the
changelog. otherwise, maybe David can add it when applying, if you still
want it?

> Overall LGTM. With David's comments addressed,
> 
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

thanks! I'll send v4 with all addressed :)

-- 
cheers,
jose a. p-a

