Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF0E5606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 04:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bSBRp8ti
Received: by kanga.kvack.org (Postfix)
	id 69F666B00EF; Sun, 27 Dec 2026 23:21:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 64F496B05B0; Sun, 27 Dec 2026 23:21:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53E1A6B05B2; Sun, 27 Dec 2026 23:21:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 22E376B00EF
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 23:21:18 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 53E56C053E
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 04:21:17 +0000 (UTC)
X-FDA: 85592092194.17.ECD6877
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	by imf04.hostedemail.com (Postfix) with ESMTP id 7ADD34000D
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 04:21:15 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bSBRp8ti;
	spf=pass (imf04.hostedemail.com: domain of zirajs7@gmail.com designates 209.85.215.172 as permitted sender) smtp.mailfrom=zirajs7@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798431675;
	b=FwMN9eIzcf09P7qpvd9Kz+LrQzZgEE/ndvzE3pGocck8vVVhS6KYnmag3dQRDzjGR4HeYX
	gVJ70AD6LgkORYzuSVUMsmsT7oq1mcTTid3havRsQhBwOgmglngr4HxsPE3BzKrWxnFPeY
	puYla7WuYBdI87Enn0/WJ4oNYaqrMqo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798431675;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gX1qBnlPtd9KMhpM9zlJkgGGnKtvDYWFkJ6xcuMJ4DE=;
	b=OgirwlE5u5Ey3Yx5A+PpUkXE4HSKfPta9vvjc9hJIGdSDi0NfRQIr1byh9pcPR/GBvKct7
	tBgwwdyDbe4W/VTIwl6uPZefMb79zjyS+tENNMiiH5I/cqb2wqDE37bu+tgNslPMagLKR3
	hpofUr/9seWq8Yf1eV7ppFSpYpKW+Qs=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bSBRp8ti;
	spf=pass (imf04.hostedemail.com: domain of zirajs7@gmail.com designates 209.85.215.172 as permitted sender) smtp.mailfrom=zirajs7@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso3310558a12.2
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 20:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798431674; x=1799036474; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gX1qBnlPtd9KMhpM9zlJkgGGnKtvDYWFkJ6xcuMJ4DE=;
        b=bSBRp8tiAENzW9UohZqYeNk2MBxAP5XxEHX1gp5ct1pLLDru188kHBIt65qaszUexk
         gEnQYX/djSGhGs930eguVFSMMruXF2QuEGpdVEd/ttKAOHHGEA4b/pIfG3qUmsH6OTrq
         huF7XbbxJlmCtBIkm8fbMLEDejzlPrgrzZUny5nmNi6WxCLdzACGbIsSRvTQwWB44xyk
         jOUfgwF500Q7kaQRigqfSX/CDk+/3Rvz4M0TzqG3LowKCDTGyh3X4GxSRNpYcKYkHXMo
         Hrx46wxMWq0AkBcbNq1thfqlKdzJ4kxEISIdgwf/IN6oGVO2v/QqqGi/6zqvCPB3JCKH
         1AXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798431674; x=1799036474;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gX1qBnlPtd9KMhpM9zlJkgGGnKtvDYWFkJ6xcuMJ4DE=;
        b=LT2YsW0OdP5zv3+pEsdrcHdrI8ZGE485elQP5ZujumuzbrlxQQp34u4J1B5+wq+GK3
         Edpsy3kv+LxtfTO946jycOPoWbWw8E0Ns5P5uEQ6LlteldhKjMRvrmaMqQG3EHp0Fram
         c3flYEBtYKquy/a0mTvUM8H4nakznfOfgY69AxiyiAcyY2yXjMg3+DO+RJ+QcAXCN3A4
         rYSNhA8ygVd2xiTUoMAJ4gktSc0dmsMm8kjs7P3OavTg/q15/v/1d5J90K9wP+cFXTFI
         kVmh8NUcMi8bdG84hZE3PJAa6WSvvC3AW4bCjkqV0c0c7329hkJy5sEnygCwbNrNTgk5
         ItbQ==
X-Forwarded-Encrypted: i=1; AL+hErEetNybnY65qce8TO1PD3tUywqm18QM2USqfrOhvuRzV5vaIgLKq7Hhx7UQJHVi47vR/NzrAfDF6Q==@kvack.org
X-Gm-Message-State: AB4q+uHu0PlCMZ+8Smj0Ufb4NHgXL74uUQEV1XLX9QbsvRRzFoDGX1Ym
	jhO2TCBCteYSa70tSXp18Lbn8r1uXGUn2PJKbEKxPRprvWBtCn/qpFFT
X-Gm-Gg: AZFdTZfMFBrQ1N98RT2uWXBdfX7Io/361WVQHwmc+bYmxEMsk7WMlPTJGrmtkIqxVxC
	/dMXHliYQ4VgthxFpPvaDozMIw4jUsH9Ji9IdBc6J0+QNzX6C8zO4FMFXodH9/Obi5Pz3eTP8v2
	cf/g4MYlGQmXBn60h2+lvZ/dMOsd6jxMtkCzLSRYPBeIeA17Ik1VJ5nIvDADtIEu3zbWF2b49OR
	/ZQsghcKd7cXXQ9Z0DxkyKKDRmzTf47Kcv9K4cGe6SRAUxx2l1nyaJ15tldCFJEaHWBAJ7nAQ0i
	dBIqiLj7ffQgsaegSgcWGhtLn6pfPuXRxiBcfYmpEvc8dD3myi9Rs4ggdTzEVQxjWLFJlfYXg4W
	pPCr0KGKgoVNAj34EkCUJTkye9ZIbicw/QS4+LC6LTHrGmHVxe+7oB8QqvZx3Fgob2BUthFpKsC
	o/cNTbJcndbdxMnIEq9a7Qh3ivs+uBu5e4QF8ZUF+bkRRh+QQ9ebYWd3luKIYkaTsXR9B6cqhkK
	NOQxXpoNDk9n96Q53RQ5v+43a7d/ugh0tiOhS8+9xT7hcVqqHvfxLa93gaoPQ7YrBEuvLx/uh4t
	xgcWYstMHsBcmrB5qJLMaitBXEVBpVltXrptog55LsJitIczY3qUmyQQRIcTfvFbUx6ZVSd4DPU
	YOpMIQtc=
X-Received: by 2002:a17:90b:2642:b0:3b9:b7d3:8d98 with SMTP id 98e67ed59e1d1-3bbbb44e53bmr15013110a91.21.1798431674107;
        Sun, 27 Dec 2026 20:21:14 -0800 (PST)
Received: from localhost.localdomain ([147.46.174.210])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm37657709a91.5.2026.12.27.20.21.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 20:21:13 -0800 (PST)
Date: Mon, 28 Dec 2026 13:21:09 +0900
From: Junseo Lim <zirajs7@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Subject: Re: [PATCH v2] mm/slub: cap the number of sheaves in each barn
Message-ID: <azHhU7Vt3s3GpJOc@gmail.com>
References: <20261221112846.17064-1-zirajs7@gmail.com>
 <sashiko-outbox-284196@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-284196@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7ADD34000D
X-Stat-Signature: ktn7gbtwx395yu83a3u1t7zqiaxhesg5
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798431675-915672
X-HE-Meta: U2FsdGVkX1+0u1szK+ibx9jc69oSfyM+XMHxxxEUtn2yPbXIGh56Au6CA6tHLR7E5V14TnuvPVfap6lRQzBi0/Z+DYaUa3c4AvkiIbH6M3S+yXwzQ1aZHORwMVO8zuUikmVGzE+8Bq2+vib1UtQ05+ygAnGvZ/5rKLomRoPi7h60XjEFKeXpIfP3nFZJQ7/Eq22As/bJiB/C9iq7y0JVd3GTaTu4nq+KEWlz8dylv+DS6L8aS3Y2tA6dQpi7/EEkrNwZ0O4fjRWfKy2jN5QhPxjNTnAKRlnE5VG0JtUEIUc/8CPNaqyLc3IWODZzk1xuGnr54c8QZb4igx1ad5/MZ/YjBiLuKxjbmlQ4a0ytLP+FDrDKh3PT2bkfqci523i/mn5PVgze38vs5Kliz/cyqRW5gnsydPthh4hl3wIoATkw+z/UTqtxGsnQjF0HN6rB2HLdKG9u+rI1boD6O5FLM7SMnP8BwAub2tkdB9GagmfI5hyxybhlN9gurPxbpPF23qzcAelvaLlKoQl/iHh9eFguttPmEl/Ww2xmuLHBUn9UoEbaembmT0wbuLcHVsixbrnR9qPsRdGrDtEZelZwzMSDIpGzQYs3RQJMrhDjQD7YM7Sau5P3TQlY6+1415VtdvouLUKA2udLUfmVqqkEQJoYmNDkGq6YF6qOdOVGWG+T9DwbHbSsQgJxyFSQIEDiHjBYtIXkaEgI9uaEb5aZlOdGtMzwH0LXscTfA5QpnnE2MAmgR8eHE2AjQJ+9MlOAS2Rz1LtC0sNYZhWY3otCB2XS5iCPy3+u3Q+hHJlIX2dNuiSmqW5/lIwd6gLdgLTj0ZrsTF1Q0eGsWpzLc4kay+Cphfqw1onuLdxC14Oetec4FKldeJIECkEPF2HOlw8Y9TORaA9NF/MDczRW2DevF9+WI2gjaiQV0OloGyQen+lVDEqGBdcu2IR3Gz0Zjx61W3S2rfWtd/ZuUHefi5i
 xyFrwIIV
 NY89nbmIlBanWUWUcBHayFUpkUNehsllyIdtz7ltpu+er5uJW+VcP0Al1hI3D7TXm4GhEUaOcUcrvlmJMXiXTnd37b+3bVfE27sn4MxuRpiLMCkqd314n3cChxKhTF2Ad0HTuUMlXVJHQ37EAhUQpFHTBJNuHYEuc3yiWyED4lzfKgUDFFnHeGNYmXtL862m2cKf/iov5I7L5iwFIrXunwIHO9IquYzvxSpPTOIkYOBWRvvVMKMgwZFQswpBf8X3+I5aexDSWUlybUUy6AJIV0i945ecuYxGT2kwuF2kASExtYSNNOVnEi1vs8squLIH5+jZBe4AViHHF2tw1iFxAxiFpsXKSWwlMubJwQYQYzd7SaximCoEH+4jC2H2VuzXaWf0U8NKE0o2wf2lSv6wnmwQoupZsG0Yl5/XyAY4KJcXj4VP34ojH6WlAlMreRs7X70dVVL5ilnHwgZL3X+YT3IFRj6E2WEvW8iKPCsPPtAONT9j2L4buk4/xbQou2nID4jY+T9aiMVCgWsyGG87iBZTUINXdkbkflGwL76csvklwKzMevba6YPCCr3EsrTK8+iIhnoSPxrdxmWMNnAQJiAUKQ8VjHI35jvIU6bSGAf2fXAR94Msr/kjNFAiNvRpz6sqJpYY+qSgfV/5DUBWUOOSGzuBd/aNgi7cTBWJgBfrFBNc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 11:29:08AM +0000, sashiko-bot@kernel.org wrote:
> [...]
> 
> [Severity: Medium]
> Can barn_put_empty_sheaf() now leave pcs->main or pcs->spare dangling in
> __pcs_replace_empty_main()?
> 
> Unlike __pcs_install_empty_sheaf(), which swaps pcs->main before calling
> barn_put_full_sheaf(), __pcs_replace_empty_main() passes pcs->main and
> pcs->spare to barn_put_empty_sheaf() before reassigning them:
> 
> mm/slub.c:__pcs_replace_empty_main() {
> 	...
> 	if (pcs->main->size == 0) {
> 		if (!pcs->spare)
> 			pcs->spare = pcs->main;
> 		else
> 			barn_put_empty_sheaf(barn, pcs->main);
> 		pcs->main = full;
> 		return pcs;
> 	}
> 	...
> 	if (pcs->spare->size == 0) {
> 		barn_put_empty_sheaf(barn, pcs->spare);
> 		pcs->spare = full;
> 		return pcs;
> 	}
> }
> 
> When the barn is at MAX_BARN_SHEAVES, barn_put_empty_sheaf() synchronously
> calls kfree() on the sheaf while pcs->main still points to it.  A remote
> CPU in has_pcs_used() can race and dereference the freed sheaf:
> 
> CPU0                              CPU1
>                                   has_pcs_used()
>                                     pcs->spare == NULL
>                                     pcs->rcu_free == NULL
> __pcs_replace_empty_main()
>   ...
>   barn_put_empty_sheaf(..., pcs->main)
>     kfree(pcs->main)
>                                     pcs->main->size  <-- use-after-free
>   pcs->main = full
> 
> Saving the old pointer locally and updating pcs->main and pcs->spare to
> full before calling barn_put_empty_sheaf() would close this window.
> 

This is a valid point, so I'll address this potential UAF in v3.
I'll wait for further feedback before sending the next revision.

Thanks,
Junseo Lim


