Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2311A606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9Ge6DXh
Received: by kanga.kvack.org (Postfix)
	id 42EC96B067D; Fri, 11 Dec 2026 02:48:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 406926B067F; Fri, 11 Dec 2026 02:48:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 343586B0680; Fri, 11 Dec 2026 02:48:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 196636B067D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:48:39 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id AC4DD1C4383
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:48:38 +0000 (UTC)
X-FDA: 85530925116.21.DC020CC
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf20.hostedemail.com (Postfix) with ESMTP id CC48E1C0004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:48:36 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=f9Ge6DXh;
	spf=pass (imf20.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796975316;
	b=p391des5kjhH9P5rEyHB8RXahQQaB0lr2aHMaVqI92F4Coai1w+nVkqOmFplqxaNdKZ+4R
	GRCuN7jxVgru8XnMgdSAHyVQDhqF3ZZMYzvn7DZWunssb9TdtykKCJWke7LHUROzFIe0BT
	rUENT+1F9RIv3uETzeIKTAwX+cSem2o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796975316;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8GGy5SmN4wuFFeGKU7VzSNgflJJc8MM0qwy5Eaj0AWQ=;
	b=kfYltwdUItFHThjiNfsqWpGofEbAm/083U3QD0A94WfBBIuNCon7Xr4YHARl3mYOgQxok1
	ZnDFeG5HU+imyrI6I0YCg3xqq6GcNZnZAOKMpmmyhtQ1LUgb2j0UGA7DL+ZjHOcp3zX6Ma
	kWEv098CilbLv0acfW8R16bmKB24lsY=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=f9Ge6DXh;
	spf=pass (imf20.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a32576da88so292244f8f.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975315; x=1797580115; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GGy5SmN4wuFFeGKU7VzSNgflJJc8MM0qwy5Eaj0AWQ=;
        b=f9Ge6DXhmLAm+oYiS7F7voGZoZE3XRKoPxf2NG40FvKSdmzJRYjBnYKRomV8rrPVT/
         l757bzbu8supGz9k5bY+tAwNuHe8qj1zf828kLrT3PrmSHfwNgGoluy/vDwtuo7fBj6/
         PgKpraGaqQf0xFx4HyBBfrpTRfm0JJhgbfdjKsq2UQI0zGq7T1+EbhI5HjwP5QXAoskp
         ZHwUa0se4nVLQcNnQ6yXGbshf6iCXGsUKVD2b8nBj8yspslTBiewCeO69m7xxwnux+8U
         BVZ+XlFRMCVogxOLRJGLQE8NhqD4CtA4rn95Hiw9Uv4fzdvTgllkqifOsvvwkmT0UFxO
         FGuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975315; x=1797580115;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8GGy5SmN4wuFFeGKU7VzSNgflJJc8MM0qwy5Eaj0AWQ=;
        b=FYLzdprpfU610Fu0OVfiGi8DsTuuIKBCRtieNwYaZ/BNyKHxzGFIGtSPh17c6q/GMF
         JGxLIUGoA/FicPLzyYA2HdPt31KMBB5PejiuHIa6NhmqjCYAiMlkcbYhE+MQrMUg2Tb9
         6gGxQhoWS15ParbmyGaKqO4u7mbr+O8RPNhLpXCGp+x8+/T0nxdb3JkDB4i8nBznmwxz
         +G/XbcmqACiIa/6paw7J8E9TbAjIJN4kViytFiQP7W/oibtRTsbTTK+JoRFoF8CSYpAx
         spsnPDtwTpiFryEdxhJ+w3gJOnCFpBif6dy/ggFoKl0rkRAfw50gA7U+zVI9G2WfFHbc
         9wdQ==
X-Gm-Message-State: APuU4Z9pOq9zEHyVPvhBmTftu+iFBIw0vJZIn0rst7afBwdS1n1pV5Ji
	VwZ8j8dMqX1CC3l1EJhQllOdgh1pRW0e8gmg3DqfGONzuhv7inY2r1wM
X-Gm-Gg: AZFdTZemDNl5QatcTH0kxiMtO9dzVqNeWkF5ZPI0kzGjxyhwPwpvNAlhzQftTNwN+kP
	GNm+N3Zd9on6vtBd3oMvYG8OIU1EHU3gmw5fcJHVFgTsblwk9kzQImVTNWA64fMrhpOgM4h+olZ
	o0MeAPL8WgZKvAsGVpMHCJyifD3BSMWNgA8B8+JPvG1HCV9FY3gmWBsGqXT7VnbJrpxHGZus0e9
	eILZVS5Cv6IeT0ErUsaHv5aOR/ZmNxMkDpz85uchwxs07h+3zLE5udUdVG/5s9S3DWezDBSboQZ
	dAHrag7YxGze7AKgyBIms2dooPCM9NJPZrL5FVq1iBmxKsX9rlUhgViGejoTGmCyWNZfEv/hYCN
	vR75+BoDVpqWD8VT4AR39YXJ44YvpdVpVBCmUV4pwrhD1ZJqWGq8IaOhcDz5t8a3CdQzYOcEaKK
	Cj+o/Hc7QHdz+R8pAFOexRkGf6ghV5QONMHUfUPGMd4zKsEIpIcO7p7BjC+G/g1iP3ojGMRfgUG
	kSupVx6ZmJ4m2mVssXLEml26G0+4JsDXY/AC+jbTSDRyDzznbK0B8uWaDtuYItmEaztdOGIitoQ
	Uf+GVhV4vZG2bWQ+TQlhtKi48DXcPNXEqNRjNm57ZvcGbcaHQQ20cIkjkZUBk4aH7nyLSBpJEDE
	uqw==
X-Received: by 2002:a05:600c:3ba0:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc279f8cfdmr38071865e9.7.1796975315147;
        Thu, 10 Dec 2026 23:48:35 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7836f4sm29089795e9.8.2026.12.10.23.48.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:48:34 -0800 (PST)
Message-ID: <688ed3f1-f752-4f08-94cd-44d65927ef2d@gmail.com>
Date: Fri, 11 Dec 2026 08:48:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] memblock: keep KHO preserved memory out of free range
 walks
To: Chris Down <chris@chrisdown.name>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Suseendran Bhaskaran <suseendranb@google.com>,
 Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <tatashin@kernel.org>,
 Mukesh Pilaniya <mpilaniy@redhat.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
References: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: w6fsb9yhtn5kbtd8juz3zgrkm5tg96p5
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CC48E1C0004
X-Rspamd-Server: rspam01
X-HE-Tag: 1796975316-407634
X-HE-Meta: U2FsdGVkX18TW97C7/LOaBV9x7dfjuBK1wtit+5vjmmO7hMy30EXA3+uspZEBSBWJPJvUL2BTw8/1zhxauhki2BA9yVhV7KI5Hme1H4PrHlVli9ALnCGwV67a0/NmZ3mz488KtvrcTzEh//aU7QsUsXjwQBLAVNBs17uRWhuBZ/MQe4gW/MCYxZ8raxv8fM9OQ15tHzixzONtRiDT0UQRbSTQRbM4NUPV5X5GaB5HmwJbvtCbBX6n+w5Ryv/bQ1U65nqs4Qi+NCmE4x2t7FXGkS6UvxOJFYTt1DKbCuazXQN1AffhlJ5mezEW6NK/lKqVs4dV+bHiCbEWc6M+zF7K7dfqdUROiPlEfj9/7rcDq+STlT6C9V3iVkDtpwpgO7BpPhaEtN5gCj15/riiWkUzTdrqthx1hFWP93s+l/zj8VrM95yn3Yi8bBQO8qs+ZjJh+YGrKEi1UtBbwMIxRVRi1bo5K39gV3CnA1BCC38Xuz6gu4ytQuLx8r2xDTjWadRr9U8m2X63nZuNcTetVRBNBWx393iEruCrwO4Otoha1HPtITeqV50vhgL90+9DHUdgL5g1z4qVTSyaLufH2ZVYreDjLFLHMEnsiZ0YJVhaUrIPc1rQawQ7mu8wsRla8cYv5nzRSjQwjNVbpVQjptCYo6zKVS6GJI1Oe9qjy1eyTSHXwuBlDxW/0CJutY5VRrie0UiF+4ZXXPgjE2OkTiC7/kyEqL7I1Sxu1JpbP9kYgvfBpBU3eWzL6doXOCCAjXY7PRsNwszsUeum2l0Jjg1gzPnCqaNaS9LoMafL3dK30Xs5rAYuAEu+NPo4JBOd8glgzCkWBZLE0E3DWA+/yre6nFvIodUpiDyhf9SH8NggOPETTDEDDhGvbn2QQYVB/FGhUy/KlCakfHEdD+LS9hYWuouvbZUurJoMVOFHPZXkkH1naWvGzFL/M4oax1v23axpfyCMgTcq1zvip2mLiZ
 jjEf8Y1c
 HpDdWBOQhJnRNSAGzCqTXCZP3w/sn0pH1RniNRe/Uux5ZJ/oqZngraQjLZzarOtWY5+zOvf/W34n0+CbC/OPJMtE4uZkd+QoOYe4r0Q8wlNXu/CgwOkggx1wK5vuxexBifMXpVdMkI+hIRLrp74yRPtZ7KdohFJd5xhPNgenv1L86rC8O+60XuFAmZQ3wG0djRyIUH0x1MVvipTHMpmBaJsJg1AmOZ4dk+ohpQgnjNK2KlwLlJzepwYqN/QJc4vwqdyZ8Fs2vbepUmHm+NvEpgIUr/EHaZ12DgPKHb7s7kiAL2M2VHDOJb76ScMfOGcsVcQOusZvgdBkxPrSYGuv3lA1lE6hraSjCtlm2V62onylFnjxB8iJ/vkEt3JJmZl+CRkJs7YxmU4V7am5Al0VQXt1qqdXwxC/C4YC8KjVBafiIRoCqYUogg3cjn9vMl3DAtyA0S2YrO04tccbFmHnxXEihtGFideCXCLQtxFMgPcEj1NnzKLstbNhsGk0gGdmoalsJcIlHUl/POUkBZmysrfKz9RI02UvmrfQFxcHGvPlqch2UMrnJVcuNs9EpnK6NOACsl9Xct88XfqxjodJcCmk8slJ1FjgFBMxi0v9DNDNJH4UkeH4ssKIgu1xXzE+nZAg/ni7oQRmM7zp34G+MiE262xCBSISulTKo/I29hA9F4FUSQl6RZzsCMoW1rc0fwIZSFglntuD3ykQtcWzKgKg/Ae0LV8GQg6dl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 6:18 AM, Chris Down wrote:
> After a KHO kexec, the memory that the previous kernel preserved isn't
> reserved in memblock until kho_memory_init(). Until then memblock only
> allocates MEMBLOCK_KHO_NOPRSRV memory. for_each_free_mem_range() and co
> are not constrained to that however, so code walking free memory also
> gets this listed.
> 
> This happens for example in cma_declare_contiguous_multi(), which
> Suseendran found [0]. When the hugetlb_cma area doesn't fit in one
> range, the fallback can build it on top of preserved memory, and the
> pages are then handed out as HugeTLB or movable pages. For example with
> a 2G reservation and test_kho's test ranges:
> 
>     hugetlb_cma: reserve 2048 MiB, up to 2048 MiB per node
>     cma: Reserved 2048 MiB in 2 ranges
>     hugetlb_cma: reserved 2048 MiB on node 0
>     [...]
>     WARNING: kernel/liveupdate/kexec_handover.c:529 at kho_restore_page+0x137/0x150, CPU#0: swapper/0/1
>     test_kho: KHO restore failed
> 
> early_memtest() is another such case, and with memtest= it writes its
> patterns over the preserved memory before any of it has been restored.
> 
> Let's try to fix this more systemically than previous patches by having
> both iterators only walk what memblock considers allocatable.
> 
> Note that calc_nr_kernel_pages() is an exception since it needs the
> whole list of ranges, otherwise the hash tables will come out too small.
> 
> With this applied the reservation above correctly fails (because the
> fallback no longer finds 2G free), and test_kho restores its data.
> 
> Link: https://lore.kernel.org/r/20261202001946.1226273-2-suseendranb@google.com [0]
> Fixes: d59f43b57480 ("memblock: add support for scratch memory")
> Signed-off-by: Chris Down <chris@chrisdown.name>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

