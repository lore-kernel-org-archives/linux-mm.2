Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76DCA606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 08:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaIK7gZ/
Received: by kanga.kvack.org (Postfix)
	id 859536B00EF; Tue,  8 Dec 2026 03:46:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 80A476B05B0; Tue,  8 Dec 2026 03:46:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F8B86B05B1; Tue,  8 Dec 2026 03:46:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 472D86B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:46:45 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B7724A80D6
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:46:44 +0000 (UTC)
X-FDA: 85520185128.03.76C0FD7
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	by imf05.hostedemail.com (Postfix) with ESMTP id C80F2100008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:46:42 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="yaIK7gZ/";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796719602;
	b=GJFLGtuhTxjMAkYVPFu4hkPCWz5ASIaGTQ3FyyAPsRlK5oAot6dlno5Nkijjeslff5RV2D
	orjYR5V6WjbH5NbTwEL6Utb32tDlodd6nqXSuTpfCbj23p7xo3t83yn5r/8Y+FM4fWw4zH
	LWnzhjKZ1od04FSIJ1Eg1oPI3yvQUts=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796719602;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OJEt8Blw2f+OPVWoiCoucHTI/OANLNDSgqmnZjTI5AA=;
	b=K+8ebiTr4M1ttk5C1rmgGS5SDmC5XEKMbWCAbEHjiFo8gpt8YKo59vHhCpqMH1gNgnfpVo
	sDUtwCuX/wF0c1fvdy55sy4Vxyg01ydxAsLUtQfv0Je4pNjd0zvzUrA3hbvR5O1yMwpvOW
	Jd0GADH1C9SYI/av1CFPfoLhEnSVPkQ=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="yaIK7gZ/";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2970244f8f.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 00:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796719601; x=1797324401; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OJEt8Blw2f+OPVWoiCoucHTI/OANLNDSgqmnZjTI5AA=;
        b=yaIK7gZ/raLcLOm8A8Lae5U3JmzN2Ylw1Eq69xpdt38Q4vbbJDeDQc2sefZnDjnAA4
         hpBQpO356rRjS7y50AquxAjU/1pvM7VY9y6+lNNz1Xt+QLRJ35OL7bn8HomlUUrwUC9v
         BFa0/G3iqzZtvMTCdnwWFDlpBl0nyLQGGzh8o0Cc5zp4tayXRq5sPM9jenRyb8S1Mf/d
         GTEdHF4oou88IHTTtcpp+HJdS7bhmLk9D8bFG52CSWyedJ145rNnG2tDCAeKMDqQ6f2V
         tcQlECTWwizuPi/vY8s8+AgNmHWZ3l65eT+A2SxkFNd+lVkHq1tgcgjwN+I1vxLFqwnS
         Dl2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719601; x=1797324401;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJEt8Blw2f+OPVWoiCoucHTI/OANLNDSgqmnZjTI5AA=;
        b=yfbEjwEqUdAuzAxMvKE85RDCHSQOd42B9BIYbCzKCZykIGVlVfulup+1nZGRSto9bc
         ycqB7hRXnsVDH1Ut48YtPucF6RDV8wWhT+LPp7y+kPgsYX0FiIZbDX+Ki2mBJwPlt2kl
         K/whWUE2db0Tfacui4VONFRforNRt5snR0OY1EW3iM2+hVq8HQwEVuhRZMBgpDhgCJH7
         7///8ny/6NAYvDsybJz2sFuMVdGtiVdtsnCclknSfb97eVfreFblpwSAQ1Qcuj2ZFkzt
         XsUB2y8W3vJwRrZSRDb1QVqlTptEGj5PUpdTBByYeU8qgqOs3hadqlZWAXsu0Z8ww0a7
         iF5g==
X-Forwarded-Encrypted: i=1; AL+hErG3LT52fmummWqMuZulzQe2kwBsVlczC+pmS0QTbDBMsAQcTLzx76IRERtqIBG8rxIv9f8uW8eWWg==@kvack.org
X-Gm-Message-State: APuU4Z8k7URn9e4wbXduSgE6GveH2NRFTC3FFSl4AuF1x72YqI06pFfk
	r4wl3GvuxKsy5qrt5MBxQezPXLrdI35z9kT5tZbq9qz/U9eKRFDJQbat
X-Gm-Gg: AZFdTZdcvUF2yg/8tV15NWwoBLpOFCGtmOKFpXAZo0s4VJUWEptSF3FZyf6++7TxEda
	YOs0lBo1Tso8sTxYdbuY3/XaiAdaqHSvzo8AO/zo8pedYDpBNdiamOtNpKUi/gNgo7gBvEdNKbD
	7IqzdjihVzLHQKWAGtAn+ZQbPkwbuFOmaf3nrgMJhhmZ/jJloZ2J5ojeVG8sFyE2lv2U8YQIH/1
	FPhfSuXGhEGdp+JNeljFpPj9Au5olIqQNkfEVYfubpmqY9mcexv09LbzwcJvKeAoQGOWlovahja
	+QCN5Xi6ukvpTKz43uBILc3mJgS2Z48hsC0IB8XeeBbSVze3iECa+Ol94SqyXevetloAct3UTu+
	OU1Rs/p4V5MJJUc4lsbXpQKq/Hhj2Dha5RestFQ6WsE/Re44GR4EWDPKT7Mq3lIRo7b5gjp9P+6
	OGsQ8PGgIk611elNTqrvaLQwhj3QPtg38jAID+4vCeijb4ZfNoSmQGQ102yVEVm+nCztvqBwAOm
	+yoi0yiT7VoPfkGJCs1c5LmKOiV42QtlI5T+35ANV/fVtVezGvXSmEkni5lFi6TrOaDJMG/I2GV
	OL1lrGY8O7OwtlmVU1kLLxi9LBwkuaTSZORPgqkJWYF25KLpNKPzUyg=
X-Received: by 2002:a05:600c:8b10:b0:4a3:5a98:c279 with SMTP id 5b1f17b1804b1-4bbeb8bd9famr274148125e9.8.1796719601172;
        Tue, 08 Dec 2026 00:46:41 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc08e0c76esm34055845e9.2.2026.12.08.00.46.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:46:40 -0800 (PST)
Message-ID: <502a663b-8a25-406d-b643-a37cddefdf11@gmail.com>
Date: Tue, 8 Dec 2026 09:46:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/4] mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
To: Muchun Song <songmuchun@bytedance.com>, Oscar Salvador
 <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, "Liam R . Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org,
 Juergen Gross <jgross@suse.com>, Stefano Stabellini
 <sstabellini@kernel.org>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 xen-devel@lists.xenproject.org
References: <20261208034431.2106799-1-songmuchun@bytedance.com>
 <20261208034431.2106799-2-songmuchun@bytedance.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208034431.2106799-2-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: gydnie1s3jhjtgeij16yrcugrfgc4zc1
X-Rspamd-Queue-Id: C80F2100008
X-HE-Tag: 1796719602-279054
X-HE-Meta: U2FsdGVkX19T/nnjxPfhbgwUAjNbvuR8x/hTlLVGwDgVb0VBzZ2OS0FapWPI0S6QcYfBh4qq3tu2BPUq07PUTyxkFCo1h6ipgqiHA5hp7TzjKbW0jcFYVWdM2fVjWVw5hl0+V511793L0V2ad2KAbFYfMH8iygOEJaRzY62Jx5Q8egkc58Qv0PoJ+QDALuJ3C2WlCCJgWjUXoq2wNp06vxVI/xiIS2MqUvSCcmE7BLKKLsylokiwcHafguqRheY/lQsVaa7IHpKwUAdM/odc5RrHMtkvI6eVu0mR6UkfuHgIv9xjs7aXv5UZtz60orqsdUyGGjdO1s2dSaYoGbS70lFvHLy5CZZEtqkbqc+c4dfIbokmldFAak9EnUeT+cr1pJ9DQ4vvIyuvzrxs48bQnhhrt2ybUGSTZ2P2rtrCPY+XHPdqWB9KVMemBwq7WvGVHO33ewJF7wkhT531FR50dhEh/rTJ+rhc63klYQFzM8MLldisz+5b9Z8KrLnumOnThy2M2LPO6yKXGBuLPCwLEeA6orCf2RoHKcurk4qRe5jEUyIAqMI+84/gprvhMKxhcUurB07SkmoNPLqENCnwZieDxNVPXnoq9A4pt6Khd2cWE33oID5NQzqaiMdTTdnBI5YL8XlyrBV6Y61Guky+dFnmYBS93tPBL1GdrdhujL2OkazGVNkcf6C6BoBx8q7SCCwqF/4QMccBnUpQNmLg6+CbAqPyJcGLT5yz1OuxDCyWyGGq6XAAAG4MocwRDm+j0OUYiB19YziJSaDFGg/uDMSgh/NltFcSiBmqXm7nmQr4aSuqgJcQ8mdaIQbjP0i0x3whP7kfLGbk1ZBGruP+AecMLFR0mNs/5az8ZLrIqdo08jarrT0vqVf6tuutOApEA5T021znNgJOabanX+LKfShitP1BuSul2XLcgq55fZ6tDk7hu7aAouhvJR00j3U5sKKVP7NZosEFn35DgY8
 lj1mVIdC
 Bx+ZDbddjm68qsu9BZp6uvLvHIMl3o1Cv6oe3rg8PjuLcQ1zAP6lpiFlZoDP4vTmf9lmvosUqpNAMHDp3oNDeHuygLiXTx/9d+wEcGDeOFpC48ORLDAIt2uWCQThfll8hQvzlGUV2QS7kWVbfSahCcgGhNloGavvp5UrdPIHIg8wxOV2/iCJO3r8HqgMdQeI5Q+MrgTkUqBW4JV4fgKL/71GS8CgazQ7SdKlRNwVHFT2XrycFUhUsnpg7W+M4ajp65VW179WmTJvqU+5rcsL3pK1yE7yzBAddUZ/eEjnhHNSSlvEhoWqYgyBak1hINqgGrbPq8TO80yRwwfhrx9fml+QTZ5UVDvfbzoGnLY8pPfTt/G5D4HFrF8e+JydAHeepzIr/W0gdaYvnpjrIWA7sDtmRpqvdBTATTrh9Sp8cjQVFwzHowpsQ1+CKAjIkMTG4J+OthqJGDwX3OeLGN/c4AN8l2L1H5n8cmpsJlbWqOpk4nD3RmFmOl9frf14wAAEi6IYLuz0l235xkI3fz4GA2DB7jYQJo2Nn7YlFq9ngwE8u4m53vl0t3G4BKFLvQ3T0lHvmcaMWFMNIm/D+wq+kcP/kOEBrAPCzv4ukcNr16lJAXh+HG+G5nNX9+uoTa9n1Ld/QG6z9YVYRI4cUDidSoOQUEvlAY/kNWxzIEjdAlVbODt7qoDeBZSc0Ov8QAux5rvTN7Q0dA+2HP68VQckDlXRxSyiDOm6IWOsjTFaEqcfm7i3tJ6ZmxQZB7qpYECdMUQUHSswYpc1ado8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 4:44 AM, Muchun Song wrote:
> Mask-encoded compound_info requires every folio's struct page array to be
> naturally aligned to the folio size.  Move MAX_FOLIO_VMEMMAP_ALIGN next to
> MAX_FOLIO_NR_PAGES in mmzone.h and gate it on compound_info_has_mask() to
> express this requirement directly.
> 
> LoongArch and RISC-V include vmemmap-optimization.h only for this macro.
> Drop those now-unneeded includes.  This allows vmemmap-optimization.h to
> include linux/mm.h in the next patch without creating a circular include on
> LoongArch.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Acked-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

