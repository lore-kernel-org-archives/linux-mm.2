Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF2B1606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUUf7QFI
Received: by kanga.kvack.org (Postfix)
	id C78696B05B3; Fri,  4 Dec 2026 04:17:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C28FB6B05B4; Fri,  4 Dec 2026 04:17:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B18B06B05B5; Fri,  4 Dec 2026 04:17:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 873396B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:17:47 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 19531A7B4D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:17:47 +0000 (UTC)
X-FDA: 85505748174.23.F9A6071
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	by imf14.hostedemail.com (Postfix) with ESMTP id 33275100011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:17:45 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DUUf7QFI;
	spf=pass (imf14.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796375865;
	b=mRMplvJeToCPv0Mh07Akhn3OL9qHJ9huVFtROkBwwzgDzxenazXHHojiQbQ36U2vozDx1z
	WV5dR+jExeEl66vuBuzMecliAwnxstJl12qvj3FusHYEj1yGFZQh25OJ1HRgdYQngY8xkz
	O8D0qNrBQAqp/qlSfP82ZOfV2Ozjt6I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796375865;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sYm61tRAuyp9CRuD80n6lLciLbabU2W6iZBOodeFGW4=;
	b=nu50XQ+PfZszmRgAv3VAxQJnRJ6EpRBxO72B9s1HCXN8gwlmlBADcjwo1bMuCixqsdbIpa
	6I4qEr33NEY4W99l0J+WGx3W881eHFOkoNGLi3P5fclMs1DRhdqDrVbCZECDiRTwFJssCU
	NZuxhSejNRQcAGa/IIOnwSB+KFHt6FU=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DUUf7QFI;
	spf=pass (imf14.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so6576775e9.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375864; x=1796980664; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYm61tRAuyp9CRuD80n6lLciLbabU2W6iZBOodeFGW4=;
        b=DUUf7QFIrf9WcEK7v37MrDx+FTmXr4XNcZO2yLwnQUTBxT4ji2NiI4H8EnFwQ11dkR
         7JrtZzdMMnPtBURchJrcV6zlbVukR3eEOlWxMxwnKisjmWlqBz7qYcljpAyG6y080+Bk
         a9XVh6dMs5dqHNmAkae/6/1kqwyx7Hh5MQre3M6A10URzCWQpfncqODA5BQRfJusQ5Lm
         AmHyKgGTxjHIVkUMVBjeX9yDNQidyqyrMvlBqgWvhLPE84rTAU24bFwUQCfsxKOqNShF
         X05u5J9bBsySMFDf3kebuDg+o9sl8Arx05d6WCQTRfW6Qyse1U7XLyTabjU+HKxboW8D
         GbkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375864; x=1796980664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sYm61tRAuyp9CRuD80n6lLciLbabU2W6iZBOodeFGW4=;
        b=omsJsY2hxHKojMKW5+WX6YQDqeuQjqK0P72ZKZ2ckdautplWcvfo/ONCOW7lYZPyzR
         CtQF8A0TFWZd9k353mR2MJxE6MeqBn41+hoysH/01ONv+bUA7sNCKGUFIQG5mZM6YbLq
         W3x9VgpxQkWmoqUG5vMl26RjBq89TSyaoxmfD6po7CKlrrJDhkpo0nr/iQxqB6x1nRV0
         waZXsZnSluX2ntGZ6aGp+H4qcaHaL/WlEVUA2yZTT+T5m+FP2TRrZq8l1hFgN2t/OcU1
         7lZtjrixXISfeJNeJweOiCql9h3WOFf+0Wtot/fI4Jrq7trxP5ZfxQkFzQa/L5b2iYmz
         Z0WQ==
X-Gm-Message-State: APuU4Z/oJQJHjt1btOSk9DWPfBNfww/zJ0wmKtWK1zBoHC5s803399/3
	sqqtdYva/ezwxq76eTzr5cu5pdzpHVj5S3/fjrAMR4cY8boEe3eVGaGngv36an/U
X-Gm-Gg: AZFdTZefwrduIr5QnElu5QSUUPLQUjHTBVkaSOuAFByHpG/0YV02DrXUFxnEGYeGhLw
	LT1J4ROAuTe38txnPMv/lHqFMfsmmMcxwFYW9aNmUZUzCNZqSdF/cwyx7nvbhX/K9FT5E4Ya1Kk
	N454p7uAhIyRBJwQzSo5jaL6OXvHGnDmUN+CbvHTaJXTKw49zv193NclDGm5sCUGCFSlIyj3rSF
	X5bse3G6im5ahM86waARo3kDiVrII2zlQOBASTC9PHka/g+IhCoMqX06OGP0GXIf/Lvrtx2w0Gb
	Ga6piToq5Mz+vSHSGpP7Ki16MiMgRBF5+nsZGahsCC/lBjrTt/tE60g7ftqJlbtBDSEdHcFjcqE
	QLvW0okLGKIV/qkfWixJvm02NoLFbnyM3cZjOBAK/gHAiRROJ8KoZ/X+567RInWXmjMxy4LBSVm
	9mPHmtu5sUfqQOa180glKsxVwBnTsmI8Yqxx/Qy1+XIS5xdMwguxGduEseH0dEorqACVIJ20jBG
	exS2P4Q0ngysEFRY8kVQ9L8qHu0noY3sFu5MGrAx7UL2KNXNK/lGPeMltO5bWGIIAu5WDc+eTMG
	5oN9EyWDlI5EinhYGwm1+kwnIRINJ963dxvgUSs06TrSJOov5X+Lk8FIhgVX/8YjOd7lmBDa2/p
	R
X-Received: by 2002:a05:600c:1da2:b0:4bb:8701:a2df with SMTP id 5b1f17b1804b1-4bbeb895a79mr24572035e9.17.1796375863586;
        Fri, 04 Dec 2026 01:17:43 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac2afsm42519255e9.12.2026.12.04.01.17.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:17:43 -0800 (PST)
Message-ID: <9a0d0cfe-1498-45d4-b161-7a0d4aca8c46@gmail.com>
Date: Fri, 4 Dec 2026 10:17:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/shmem: don't allocate the replacement folio with
 the folio locked
To: Baolin Wang <baolin.wang@linux.alibaba.com>,
 "David Hildenbrand (Arm)" <david@kernel.org>, Hugh Dickins
 <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261202221938.32846-1-azpijr@gmail.com>
 <58f4b1fc-1a99-4a30-b9b7-347475a2cf4e@kernel.org>
 <b8314367-a53e-4d2e-ae1f-03fc70ecd063@gmail.com>
 <739c48b8-28c8-4182-a320-cfe971be2e92@linux.alibaba.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <739c48b8-28c8-4182-a320-cfe971be2e92@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 33275100011
X-Stat-Signature: ba5xo9w8woexmgs6et8hqpf9b9h9awpr
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796375865-482833
X-HE-Meta: U2FsdGVkX18IXe4kafDv8dmElUUqWivJ7gsNpS7MdiVhXUYGn5ZZTAnqCrQDI94OzCGV8zSev37fhpUxrzN/NGo+I5GvF0SKC99zgTUwwtRGXQQ3Ri7CuYdTVIxQGHU9vDHtDcgc2NQz2C9MyTEcXQW57FqwLSKKdc9TC6n4qczhtEurMm8wK1ZZsQM2Nah265o4HrDmDzxoWN3fUWU8CFCdDiBLcuqdxHJlh4nehpkXMaxL+fHOpxPvHl52g8gQui457O4XkTlz8Rjbl5FqWa69KeCtL6OQjgXO7Zr9WEP49iRtxgSjyViMUQTShO0ofTQdTDGkQbsnYshBnUOInS7paiJ3lAj43egZOBmkDqiuJ+P8SQWxVO1PRqEnm1RQzuUYjBZMA/pu+U7qQiIUVNnirnl0e8EKDIMeR38yg0GdpR8fvfJE+XIRSRJHoOhVJALYDhMoYcKwVVBrzcw5YHBbP9owybtCJEIIhqJDkptw4GLWwMKaAr30m9oxn0a/rbGtrt/jl3OUwE1g0+MUaG/sLShZdXzeU5ofA4UZsot05Hq3GKhDYLVSrEopNBNo7DNXPMgmiLg7IG6oK/eeBm5zCTaaULKwR3S1QBhCTUS55hMHfqwhfDUH/dgbxlhwHGzg3ari80mg1EfHSNH5SC5PzkAOGl2x+IMh7qz65IHo4qOE3d5AqbsAuxH9EvevfnAZomV4JhNyFOr864d6bI3TLFsEC3lekNo4g9k9Lf0h+Eh+ZLcSAcm1Y5YsQEPK5XgOZgMgJ/+LtASyupYogxWKSwUmEgONplgP5Fg5Tf9Fp/zwbpZM028Et2IdCo1WyEXWPZV6VrIkMMTgTUoxAsciJsb2oTmTQtEnObjtryrgrN/s852tCecWw9hjUxR/3YwQuhq+jSaPXTnArr/C1QjTujPRTeQzzImRaQ5sFjeRFcJx4afOu+vp71DxBcSzfx4rA2308O1O8oN58P3
 MwY0du/Y
 wV5EIOiMi5iX4g30dmtwjIcNXFNpoDWyjviei6p0JAi3Qcmtwiyt/m3Pb5hkWc2zcmQNVOvI1oZ5zWublkRkEE7PocS4YFkvtlWGQDRyWKD2i87GS/aT/inX41/bNEbN5y9J4gtz1FMtkMImA2D8mC0OjppI7mtRP7aMp67teS0OJ8iNUDEfJQRxxv833OFbudKSLgEQh0+7M3BgfgRipCY/ySvIDsIVv4sTMrbSaSSnQ9CK8AmSXERbffxmnknJ7gthJ7uZi3u+bYgBgGew6Jv6dXwHyhX1AJ841zVwWTzCeBPjH/LAioo2s96tcrRD83hsbn+ArrFMLuGu8/jE6QUp+DEITBS203cBtAal9ClgmS+xRYimhu8CyTAxNhufqX/LU/0e/d59e4ohxNeP1GOqC/D6RSwAGclMkqweyfOkskeKYeHTtwcr3FUiErpw70CCor2w6QOryN+6//1NePGqqxJiAzYtnCsIESupvOrtgV79h9Tme6AUqzIKHh7jfW+f5p68b+PLOJQW41HtMXIx2XB8fXwH3LUIBKa1HjUYlNDv+MrNOWqCxOwvo/zYcD1nkzitBC3S74q8znpaBTYS5NtoYJM8MR5aS3bZZpjOG7N4/c6Q/56SOTMy0NWJVUefGNDEmU/AAOWyrVYnXJELlxDbyHwZMJVSgTmfcMuB0CRbPip/p7Kcb0w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 7:53 AM, Baolin Wang wrote:
> 
> 
> On 12/3/26 6:46 PM, Jose A. Perez de Azpillaga wrote:
>> On 12/3/26 9:39 AM, David Hildenbrand (Arm) wrote:
>>>> @@ -2636,6 +2639,9 @@ static int shmem_swapin_folio(struct inode
>>>> *inode, pgoff_t index,
>>>>           index = round_down(index, nr_pages);
>>>>       }
>>>>   +    if (shmem_should_replace_folio(folio, gfp))
>>>
>>> Can we cache the result and reuse below?
>>>
>>
>> sure, will do in v3.
>>
>>> Or even better, check for "new" below instead of
>>> shmem_should_replace_folio(). I
>>> think that then nicely matches the "new = NULL;"
>>>
>>> That means we would move the
>>>
>>>     if (!new)
>>>         return -ENOMEM;
>>>
>>> out of shmem_replace_folio() here.
>>>
>>> Is there something that would prevent that?
>>>
>>> Would look cleaner to me.
>>>
>>>
>>
>> yes, that's the early -ENOMEM from v1, it skips the swap entry checks
>> Baolin pointed out..
> 
> Maybe David wanted it this way? Then shmem_replace_folio() could be a
> void function.
> 

yep, that reads better. will do it in v3 :)

-- 
cheers,
jose a. p-a

