Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19C5B606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vl1rjxeI
Received: by kanga.kvack.org (Postfix)
	id 09DD46B00EF; Thu, 17 Dec 2026 05:06:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 076596B05B1; Thu, 17 Dec 2026 05:06:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ECEE46B05B2; Thu, 17 Dec 2026 05:06:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C57336B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:06:47 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 460FD40270
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:06:45 +0000 (UTC)
X-FDA: 85553045970.25.0861AB9
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	by imf19.hostedemail.com (Postfix) with ESMTP id 5496D1A0019
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:06:43 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vl1rjxeI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502003;
	b=6w3Soa31f73Qn/ifNrnHbro3QotJMaF1gXc+4StArnVTH10MpblP62ST1nhstsU1Rd+XBt
	GvtjXhPvUoeNWB93mHV5Zq3kTL3nKutIqpy7WXhpypwNWGKsC0xKFD4tnGAJL2ZHBCzZq8
	fHgB1+ss9Uvns9UeiZNv1ItqHxcZA1s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502003;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3PaRd11evWmk5Ak7Cieq+cY5MgvvjHbz3mNvtoQA3XI=;
	b=4IJUhbSxDj8dZr2/nHLpynsyzBgoOp1zySmvpz9KrJpQsrJGV3XbiW5M9N/7XgJXJDie4o
	oGSGzfA/i5RQxSrkYKaxEmry0Sp5xUKr6t7xP30xMYQ67qBTVbLAf75bkvXtdfHJVunr2R
	UJi8Rx/QqgdXcSwpYNoSOO+OWwu2HXQ=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vl1rjxeI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc28257948so4343855e9.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502002; x=1798106802; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3PaRd11evWmk5Ak7Cieq+cY5MgvvjHbz3mNvtoQA3XI=;
        b=vl1rjxeImNuccMCRDNJEqdkJAs8ItxHO10KWdGm0JAh/mc/vWQPTN42YJNI03icpOv
         hjMVpbwVtooyOsL5MVEGM5VIhiWQdfldo5XXCxSn0HJUHqD3fW10lKZWylZbHRPV8OdH
         ZKT8ogOvrMrY8hLh+54w8RTUVn85IcRy32GEVgg9J7LGDTzyvD8/41cOol+sCQL6p5dF
         WTIcgJS8rzwuspAJ/PQoepmc+eXDUPoPWO4R2M5YS1BCjs3AwG307YFHFMfxaP1RQ4+H
         s+nqefY3VyR+JfOrYXfotcv9g847JW3S6/KZbO6MegM03vUj74FZpheoLox+qMvYXgvS
         hd7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502002; x=1798106802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PaRd11evWmk5Ak7Cieq+cY5MgvvjHbz3mNvtoQA3XI=;
        b=MYauzs3pGRLSlmWUUU0K6IyARsopxuT4q9bVlA3ddeucs3/bGHpp4iGmEq4FGsXuax
         0R9PV7x/5NBSVfYgg4IggzariYYMf+9tFOUzVUEUp4MGGwhDhGWOzfynLEdoah0dfu8s
         rWi0sKLHYAINnKQRMFfF0r3ZL/i6cRm2APUnpFAKJ2hWHM3/1w7B+c1+Zq9168QeI9kT
         8+wassxB7QrtH2oLXet/8wv9fOWuKAyvAr55dK+XXP8KQZreNatAtj+tVsz1CI+YQzR6
         9CZBU8TYNWxflyMiYgqh2t2piMKWajUyA/J04ts3y62j+r8eG3s2l9nlM95VxaSBIO5i
         7ecQ==
X-Forwarded-Encrypted: i=1; AL+hErHyqitRkcAz8w2lGWsxYrgIXKcfpsCYFX0ZrtDYIux/6AW4SOpRT8+7wXXlxF4ZBnHzwY6/NDs4sQ==@kvack.org
X-Gm-Message-State: AB4q+uGBiRIOTpNXVuo0JoKr2zDmaW7rBeqP3/k/26EUX8WWD86MLtId
	oDhtBF70K7BkRph5iTog4sZNmPHw+XN2ODQLGrrI85bEbCWua96eLAPcGGd64D09
X-Gm-Gg: AZFdTZeVKyAqLF8ox20D4h3wB9DPfwFb9THfXNyYETGUxrKOvwFOyQPAPPFyFfPqgvP
	+Tef+7Azu5y9doyTaXo/SPI179Ju9AHLkoa3Nsh/07jvm/7QWOzHil/h66Rw/EbQwdrNkyIrwlW
	P1i0/fjPUmBpvVamXATMKMdfeoeGSy8Y7INUlzqktQ1X+a4sZrt/92II0cNIPp1nvNre7swLU2J
	rg3sGcYjsz5ctmnhSiSxId4pvHx4UMBbLocrfDa4/XlkN1ukRnxag0mBHnh9Ngll4v4YA3moiBR
	FZ5oJ3sx7gftN2ds/5q+ZmAVVnf+WCy7qIjP1fZu9k7a82bGrnPFrrCL8e7u6FKeOnPA50NLaxN
	RyB36fUlSFX5uHEzdJvaEAKJ/dmUTcfamUFrCM3DR6Eqp/kM6PWIK9hb43Su+r/v1YQ+E0g3f/Q
	iyPENf520D6KaulbMTMx1ASzpTaOaR0ZaiU2XwRFuC15FlSYiBcfC+OUIUSEZccQ6g5OMmxLMG2
	YT5d6aVR3Apf70Kqnhfb2GU1rQ4O4icXKUdL30llltgFEh9MTAeuJsI6+YAATpYtSfT3/1VRV/2
	zLPL2Hy8iS/4UjUu0TnmeGl/tBWzK8el5/yib23EV/NOj2AEeUFHs866MR/vxX0O6NqCDVbd4c/
	zLQ==
X-Received: by 2002:a05:600c:4f89:b0:4bc:21d1:6aed with SMTP id 5b1f17b1804b1-4bd9e0dc31bmr24484615e9.24.1797502001852;
        Thu, 17 Dec 2026 02:06:41 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebec508575sm3730646f8f.5.2026.12.17.02.06.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:06:41 -0800 (PST)
Message-ID: <c61769d9-72ff-4726-8b90-f25e0815328c@gmail.com>
Date: Thu, 17 Dec 2026 11:06:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/hugetlb: fix HPAGE_RESV_UNMAPPED race during fork
To: Jianyue Wu <wujianyue000@gmail.com>, linux-mm@kvack.org
Cc: akpm@linux-foundation.org, muchun.song@linux.dev, osalvador@suse.de,
 david@kernel.org, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261214124938.10926-1-wujianyue000@gmail.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261214124938.10926-1-wujianyue000@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 5496D1A0019
X-Stat-Signature: d84g5eb4xssus84j4tbh39zmoz1q7cu6
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797502003-950830
X-HE-Meta: U2FsdGVkX1/GHsa3ZJssQj2j0HNnWicYkDMAQzgkejIEV9pML88mc4RNSxZsrkCl6w1/IYDViAJ62vy1YiyothjeHAbXu1ogzuvRA6k+j69J09j6jIz53VU+pm9vxOBYsPgrP3J7FN1Y0gTycVc579GSpMsMFnQzKinsVKKiG8PaNNEYctCT3QMNBFmfmC/1aEwp4KkvlUzM8ZQR3Kq1UdZ+Fhk33isIVvxD6XXm1gPZ2rBjNaNGWHMnbwAdGPVNcTszqpvVc2J/jTW8jsVu3vFS4hxSPtei4nc4T+1etC7Y1x12YjqnG2xSMkyciivTJwi9IFEVXI+8NWfULazn1KyXU50T4WZ+tb3+ouPofHB63Dkc9h3UGKR4NvhL0TDPZw0V1tj8NB/BNgPnMCrF5A0D3aNfLfA4S8X+VBUZf2IqWa4KE2KzFBKONEcgN+OZ93CNvlM5FGS50Drmp3DW3NixdbNZvmUawzzYljULqkhVfGGhfMuy4I4t9zGmdZJWQBrbDDPJoa9TBDqBthLu/P6jR54VOKIWiu7jtdMTTfg/vPFuerWpjQNVMq18J5FNTKN30ulbSB77B8q1LN81xyR+eJ1whodD6bZ3MAtkItQNcAajkdjqgPpERQ0tBRzvoWecCo0qgx6k7qK1zt4OSbSE8FqeqyL2ysZ7PQeKIWyx9dXVsFIARpc23RK0+SjHlneR/1wFv7ONCin3xOviSfW6RAoVboaxjD+VGHve/N3CraJGzrOofH0qvfMoNLmNRb47RNI+Q5WZOnLx4TrLOqZ7utH0Qq5PZqYBJahMdBd93SruKi/qpm9uXvFgKjWC1qM++l8w9mKa4vycyluxcQuJ7jIK3AQdf9C/+DY83gpuqOAhPZLs71t4831HfTOFFkNTcNyVhreq81Xv9T0znRmDaXorSCHadkQIJz83JT4UtF294Rxg1ETIKM4NPfyO1WaZO7SoDIku5HzbFE5
 e9oLb5x9
 rFJM0bZzVDnZxeZl0g1qcaSFLl7lKBC2NvWb0D6fowFleYVFD9Z2jmPb4gIaJ1+Jc0yeUojJ7jj4HxDjh2ejMYxS+vipkaK/cDbyJ7N7Gmk5wmwZXit7KZS6n/AivrFBvee7XbbFUhyG9PhhDRL87V2O+fwy7XmEp4hEAy/I54Jpe9o8VD4TLPZELlOPNP04N0Qwf6foJm3ew8D+tXiTNtN9nLo8ZFiKYNlndzsYSz9/dgme/AnSpwLQx6sc9zafubk7f74pmGd4rOsXzB5ZAEFiL0cOnYSO6/Bi+rh34gPsvrKQVlFeeiEPZRjdjsg+WXFzNKRUgB7Sb+Snead4i/cv38tc1rfKhuNcajqYj6WhVjZ2aG2JA5rKKvwbfWPAhP9TuzAifhNn1NiZp+ev3JnecGlP/BVaCmjdtXXFAtElkr8+ZCKulW+QlLhohRwTCFgXyoLBWUmJedObwkUCQH6TaJyejRomVSYAHYBWwRXkHE9pRxUVOHPoTCcNdv4N9TiI7FOM6o0Sfq/seYx2bQb0KKrmkvxLJ2rs33T7Cin4yh6z+d0MoVFRGfahJwXOpP6Co0RnYIz6OFdvQkN/GFAD08MrlsBBHaNhQNKX2oqsbCoKlYgM4V9aXdY1obQA9DGEkU/1zgAtWbGty93Xb8wfkStn1r0woAbwDs1wkCpKRBWBIWwKEZa4srxsCb7dbxf23B3RUGTr/OoDO6/w0No3DPQ3JNqAqf1M+6jSH+6n/Ips/je8yb1pbcahCNb6+0zPNmd3MN37WlICqeVCLqs8KElecKQ/xbealuCcCwZICvmY/dcJMBH8+nw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 1:49 PM, Jianyue Wu wrote:
> When a reservation owner fails to allocate a HugeTLB CoW folio, it
> unmaps that folio from other private VMAs and sets HPAGE_RESV_UNMAPPED
> on them so later faults fail with SIGBUS.
> 
> A concurrent fork() in a non-owner process can cause silent data loss
> in userspace: the child VMA is left without HPAGE_RESV_UNMAPPED, so
> instead of receiving SIGBUS on a page unmapped after an earlier write,
> the child silently faults in a zeroed or page-cache folio and continues
> running with lost data.
> 
> Fork copies HPAGE_RESV_UNMAPPED when it duplicates the VMA, before it
> links the child VMA into the file rmap tree and copies the PTEs. If the
> owner unmaps the folio in that interval, it cannot mark the child VMA
> while it is absent from the rmap tree or its PTE is still empty. Fork
> then skips the cleared source PTE and leaves the child VMA without the
> flag.
> 
> Propagate HPAGE_RESV_UNMAPPED under the file rmap write lock after
> copying the page tables and releasing the PTE locks. Because
> unmap_ref_private() takes the same lock, an unmap either sets the
> source flag before the check or observes the child mapping afterward.
> 
> Tests with widened race windows reproduced the bug in both fork
> windows: without the patch the child read zeroed data instead of
> receiving SIGBUS, and with the patch the fault delivered SIGBUS.
> 
> Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-8d49b487-32a2-4224-a715-3a64aecb3fdb
> Cc: stable@vger.kernel.org
> Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>

makes sense to me. with sashiko's issue fixed:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

