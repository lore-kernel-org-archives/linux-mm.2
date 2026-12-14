Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BD43606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9WnvmCr
Received: by kanga.kvack.org (Postfix)
	id 613C16B05B8; Mon, 14 Dec 2026 03:03:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C4A66B05B9; Mon, 14 Dec 2026 03:03:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B3526B05BA; Mon, 14 Dec 2026 03:03:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2BFD86B05B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:03:17 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B254FA8BD4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:03:16 +0000 (UTC)
X-FDA: 85541848392.18.8E390E1
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf26.hostedemail.com (Postfix) with ESMTP id B5691140016
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:03:14 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=j9WnvmCr;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797235394;
	b=C9JHz4ZVqN6PvlTaOyEOZ5/q2f/D/5+PU3hPts4WfO4WA0VOnjaSEJVStKuXwHiPuvE1b/
	FAT71DdG3r8JdvlBh8lxnG8eRLOgTMEBBZ7+eoFkiRDxn8+3iUEJSzrqbMVpiw0RLaElTL
	ariMpXSaw2dBl43iDThMqbpeD7wu6VQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797235394;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W/7rmRyZYV57evKvpC5nxKT/1XQvt0JzeKwMBjN7+n0=;
	b=ObroQskOy+iHjt5wNV4SSXcQINBf4bxAUu+BHOHACD5INltX4godfOsFTUktrpXmOJkwNk
	w8qGn+ATJ1H0eg+McC38biqKEPHRhNizLpMplFhmowe6UazUChXcgl6XLNdZ6Kg064xrNV
	yh8cGMPLGnqDgnCvec/B/7luVlHSMGs=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=j9WnvmCr;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so3587945e9.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797235393; x=1797840193; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/7rmRyZYV57evKvpC5nxKT/1XQvt0JzeKwMBjN7+n0=;
        b=j9WnvmCrlm6MV2wg6VABWPHPXNMT8iXXcqMQz5dQMQSraSyhvfEkeC4Y5lRfsRYcYc
         92OXfVCsU9kFlK+RpLVRRoOYxhw7z37CXgNE+kOtpXYUbILuwAio5E2UAyqGLLz9fLZ/
         QXwAWDUk0Elr4UxfV0cEWoUUhjG+O+jM++rCHSxQJCDY/Y7KQtxvYGa4fymxrbUw86Xa
         7CiqCApJW3EjywlMU3076z3r9HipvDwpB/Js+mDrgGH9mKcCzalVhs+DIfKYjfoWIbZV
         BLQeaQrzuRrMv+K9u5fOEra1Nm4xbSVsr1j803cQn83ae0AbTC9jNYarsfCjuywEaSok
         ySjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235393; x=1797840193;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W/7rmRyZYV57evKvpC5nxKT/1XQvt0JzeKwMBjN7+n0=;
        b=MQXVIoWe54qb2MkfEbyxW8pSoXdyQOG/kGDxXlDR/41pDusvAT1RFvh5XXJqc+BdSc
         s9imDchY48qVBkuxupp+G2VgRJL+2Am/QQWMRfotrX5Q/hI8UVgZ058mRozbIcLQDwW3
         +Ihx7/su77AOixu6DzLZ43zoo9r1EEogsZsGYMZ6KUlfZCnl+a+TDv0jFJiqe2kBn474
         iiBkSb6YiZEHTBwRP84L6sBDcVTTZ6oXXw2HB5cBy6Z2YkIWqX0XnzLQG3/QgZBISDN2
         +YZwrpcWjx1CE+kPzTIzkCQ0HY8fiUH1+M+jc539lh8KJHYfdEMgrCY8YXV0EWbNazNW
         v80Q==
X-Forwarded-Encrypted: i=1; AL+hErGFhxh8H8qYrAV8lYYqJG6v/mVJR/n+eYt+clcd/zx8uAukshVVXTuTvN7SJ+FclDK8eq7lJJ31Hg==@kvack.org
X-Gm-Message-State: APuU4Z9xnvxraBHxxzR2b+ykas96M6OxZy76uAp4O6W7g2CGDNcFNPEl
	pgpbSCbIBCbfAReSJ+tAdt6AefGVT5MrpDSjJHFmjSFU6ZkpbBStiOFE
X-Gm-Gg: AZFdTZeIAf9c4TjzGFrY1p9mCZ801ujX5aQdUsZ93Pw3U/h3T20nxBUlzoYEyea6PvE
	LGwXZz9HgL5Odp5YmFt2u9khuBwHFp0vVS21D0DEqIX790PezP37mhT214BoLcDKkFCHJXQS7ub
	EAHCl/xPY3fHhpNq+xwJ2f7Dqs5l6S8tA6LqSi3GUSWKJgB6bEqITFe2/Cw00ET8HWEsktA1j5Q
	aIg7f6Q70Yj9O1ypytTOcC12jIu9w4xErc6HV09zSvSaCBR5lL7xrFkzGdC7ZHnp2+lzD12YWFk
	fPbXQSEJUdavBvzJpEfDMhvQKVzBBL/U8pkRGpWPlD6xXTeCdGuFQ7+InpZ0Sd/B9DETzttG6Zd
	TNuVoPD7Ts0IoQJ6I8OxYztR8qevhLrY+XzzpS9V61oORDLa7+cbe0RcU+GfBOsdC/OKjXAfxOd
	KjWQa3jEBosjmRkCpg5JrotEs5D1lOebEvj9B6+J4AQfgZ+ZtlUYW6Uy5OchVC9qTnGD8HZ7ypU
	yd52ylmD5w01Ar+jgC6bpYi8JLpRQdK3X87jTiP+bi/+sTiRd/SLnuDYWo3VPfOuhYL7ctVQo0C
	aWNHdf0K8Ih8YtHNKRIPmgh3FBaomHPnAvRcfK+/yZAhB0zkacMoWfes
X-Received: by 2002:a05:600c:8b04:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bc31c2b332mr132219765e9.12.1797235392968;
        Mon, 14 Dec 2026 00:03:12 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd84d3c197sm29913595e9.9.2026.12.14.00.03.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 00:03:12 -0800 (PST)
Message-ID: <efeef8c6-e19e-4889-8904-ec86b1dd76c8@gmail.com>
Date: Mon, 14 Dec 2026 09:03:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] mm/hugetlb: fix subpool usage leak on
 alloc_hugetlb_folio() failure
To: Aveline Noir <jm5905938@gmail.com>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Usama Arif <usama.arif@linux.dev>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Ackerley Tng <ackerleytng@google.com>, Zhao Li <enderaoelyther@gmail.com>,
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, Wupeng Ma <mawupeng1@huawei.com>,
 Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 sashiko-reviews@lists.linux.dev
References: <20261214-mm-hugetlb-subpool-pending-v3-0-a44500af0852@gmail.com>
 <20261214-mm-hugetlb-subpool-pending-v3-2-a44500af0852@gmail.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261214-mm-hugetlb-subpool-pending-v3-2-a44500af0852@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: z8ypg4dnpu3n4zwk4k9hen9dgexsd4ra
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B5691140016
X-HE-Tag: 1797235394-38988
X-HE-Meta: U2FsdGVkX1/QMEY/BGNh+AW4UD14F6Q6gHhJNyze2SWkoF7pHLem/Ha9oo4LREZi6FOxrvp1/EZz6KhgWIzwSbzpijyQUPeN/HaHI195vTpXYQxgONJhavdGNnYtelLZtT8ksD8GPBBL1kt68HznEPlHkXauIQ2Bkpt/Jt27vq9E8jIY1dX4XtE9iefZLJbgFcWiAlZMvdo0/4KR7hbLFYKb/lnyc1GexZ5x9TjhT68Nhk3a5wr5vwoJJD9F2N0gbbukh0EO3AxjCH0AZAoNf9XshnLK2E9wXZzwSkiJys8o27ZIUDcR0Ss+1dVfjniaaOjwDYA8C9+YUikSgG373Hn0qQXBQxZlSwOThG5dIfU64cGPOFhodozetkfTBnuDIYYlS9a5mu6UbNgn7/W4fzkMoNSWCN60fhR5rH2plJBGIwLYTF4k+dRr7bkV7S8IObez+Mk/MyLJM+Ze1wCpASRkizMt3+QQg4EONQszlfZ27CSZ6Klo5/3qdvRHb/8+9rXV9+OGcB4F+xH7E2s6IO4gFemadZGq5iHIi18qWv5fNm105O+9vo+Hjn1pOyC7nyWDWiESRp8HLxP76oHbCv7rNf22HjjVYr9rHj4x4ZzagzoJNYh2Z/cBVP86oXa5101SuUB8Ut0zY1D8U7hnNnrjwrvtaTRYBsYicUCjfybVzFqlE/0BWykkGNYrvw6ZYGFNx3ZxumT/MmvAShrJw8Vilz+h2+qRMarH2qp7AV6avbCEVyHbT+bAre5PBSbb3TPc1ZrB8OhnWLIhHW945YOL6bff5dDxh2hGzzBY8DJcOUZJmgLp2Tq+nXIH1zeAQfPtL/79HsQhLyZH2m8Yj+TgKzmBwE1irFu1OQvuqtzbZrZOnqQcEyWF8nVKFF501Omk4bOYo+DsQAjevn4S7h8K9yjjgwDFYueyrshKD62k+Jt+DM/ZJKixG5566zmp2wcxIcNK6psag1oDqYN
 uqFsDgkP
 piyBpXNmrZZQirXGF7r4G43mycaDzN7w+lXZzcGH3KOencN1OFXs9/UzodTAPhiTRVft9XhMAuS1UxXFkSi+JQdI34bUaIimXTA1SZ5cFXFomjmLaqE7xbbMa1iKgKdN9G6rrlAsOpM42v6KnqnEXhsPrcfXyyYpX+O2EJuN/pEZCmVsSS/pHmi9YldomPP7FM/sUWkB7y7/Ga6QPnw8T+hfIIcciEnXvPVlr5fyuMMOYKcAiM0MTLlTYvCrRO9FhPHPmbSvdfJIjAYChfjvXt6lBMm8gBIViUh/25+LsENNU9Yl6tIAImtm1RrJ6agSDVhBJy79iLyQkEJqL1lO5oIU7gSOoy6TrW573OpiZI7YGXlvTFLPp6XvxIFZHDy3+gHGLUwW+THPrtwUrqTG7UPplBBDnYYULnJSCpR3WKTOrJeDnblI2/sGIQG0t1KcpnYJv16c+yt3GcTPw4yjPo78GRuZp3KXwkdfTwd8PxOL4D+acF3+m3oDIFAjuLd/uz+K87QJi7QYr929bLRwzI9J/KIChmF0FOi9gWVLitMkvtD9YY7q3suHDyoCWZrpqquTu1NlgoCxWd1G//saDBFUFwZGneOdJpoFtxjFZGWUKvGzQCREJTQRltUJTzt9FEKoyfzqEqYRt1+XmECm+UvXicMQ3073Am2cBvsC90TTZlmmmSuE04cdEHbYNFihLSJeBK/ho8Ry/cKW3mz6HkYbCEm6X5N4Thg96vXYMGJxZAPMy4yLaVSVDkk/+tZXCSkacnA1SYvouycZu0CITMZvVamcCovyVzsX2KQc2o6sfaumuUuNFwDQqLhJGOYrSGy4PdLpnYUWUMY4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 6:05 PM, Aveline Noir wrote:
> A failed hugetlb fault without a reservation permanently consumes part
> of the mount's size= limit. Repeated failures make the filesystem look
> full: statfs() reports fewer free blocks and later faults get SIGBUS
> even though no huge pages are in use. The subpool is never freed on
> unmount, so with min_size= its minimum reservations also stay in
> HugePages_Rsvd.
> 
> When the VMA has no reservation for the page, __alloc_hugetlb_folio()
> charges the subpool with hugepage_subpool_get_pages(spool, 1). If no
> subpool reservation was available (gbl_chg > 0) and the allocation
> fails, out_subpool_put leaves the charge in place, because it only
> handles gbl_chg == 0. The charge sits in pending_hpages on mounts with
> both size= and min_size=, and in used_hpages on size=-only mounts.
> 
> Move the rollback of failed global reservations in
> hugetlb_reserve_pages() into hugepage_subpool_unuse_pages() and use it
> for this case too. The charge did not consume rsv_hpages, so no global
> reservation has to be returned. Zhao Li posted a fix for size=-only
> mounts [1]. The min_size= case, which Karl reported [2], is fixed here
> as well.
> 
> Fixes: a833a693a490 ("mm: hugetlb: fix incorrect fallback for subpool")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/linux-mm/sashiko-outbox-266563@kernel.org/
> Link: https://lore.kernel.org/20260428113037.88766-2-enderaoelyther@gmail.com [1]
> Link: https://lore.kernel.org/20260923065714.20781-1-kmehltretter@gmail.com [2]
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>


-- 
cheers,
jose a. p-a

