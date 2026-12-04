Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74F20606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 14:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=Jizszv2t
Received: by kanga.kvack.org (Postfix)
	id 2C0F56B05B6; Fri,  4 Dec 2026 09:02:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 272A06B05B7; Fri,  4 Dec 2026 09:02:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 139D26B05B8; Fri,  4 Dec 2026 09:02:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D5B396B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:02:12 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4576D1A0419
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:02:12 +0000 (UTC)
X-FDA: 85506464904.15.4F4CDE2
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	by imf30.hostedemail.com (Postfix) with ESMTP id 190B480019
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:02:09 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=Jizszv2t;
	dmarc=pass (policy=none) header.from=cmpxchg.org;
	spf=pass (imf30.hostedemail.com: domain of hannes@cmpxchg.org designates 209.85.128.174 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796392930;
	b=TxD9xtDUxo8WH+9fTtORYdFLVjya4ZcwgDy+wHwYtNv+Tb0uWv4sy47K2/Pzn+O0El1pXQ
	P+jhUyoVPVum9S7Yn2rtz0BoiLOYMb8KjXSOUbBA0JZr3n+C2VRAVWMuEkfVOvdcAbseGz
	rNhwGKlB8VRbt+K+5IoxC+mVwoPWeJU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796392930;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oV9sX9EAwCFTq7T1QkW7z3OiOvOnTVm1rzxJFWfdbQs=;
	b=7hVD4BeFN/Gbhl7vuestmoOfLTH/Kych3R7YTZRH7TGZcqAc8Fydaxn5ls9A3iSIg+QE4e
	QsG9BxA4SEsAqUyrrom9+Uye4W+6vxdfRSo9W2X218qBRdMgxlpKlC3PyoNq8w0K3HO0uv
	/Ug6uf2tUWl/qDFY30vIgSvk/ulI8v4=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=Jizszv2t;
	dmarc=pass (policy=none) header.from=cmpxchg.org;
	spf=pass (imf30.hostedemail.com: domain of hannes@cmpxchg.org designates 209.85.128.174 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4d543b6b6so5887157b3.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 06:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796392929; x=1796997729; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oV9sX9EAwCFTq7T1QkW7z3OiOvOnTVm1rzxJFWfdbQs=;
        b=Jizszv2t7FmMt5K60i3T1ZVpAvTwPabXSdg75If60X2jSdguRNK+y0jGM3OFePmSo2
         WfMwt5sSHScfs6j+5oSdecnZ/I5BoxOLIdmGwq/yeltYIEDJyihPLx6sI3bTyU9Eum2U
         KOeyPLhHAJWJMLup6SO4C4A9HZzy/dzipa51BSXSnn5EOupYRPxmbLrux9gyBFxmGjMM
         /uOAK4Y/7cZbQMqZxWhMNWzatqyUaGlUDbzfUdBAYf0TAve5dq40uydjIe5YQ9wxRa4h
         +oDzDPh/ge7BYEf3NHU9i30G0pMHmhXu8tCXtL4NhNv4NgmTBq7q6uETf6HLQ5dFQldd
         JCQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392929; x=1796997729;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oV9sX9EAwCFTq7T1QkW7z3OiOvOnTVm1rzxJFWfdbQs=;
        b=TviU1kO6GNodGPzkffihYZ8d2tzZFNgv20A0FwCgG70EzozeEOU9J6+RB8813TlYC7
         dnpxGTKeZBxxMrEGaOUPClxeC3C79ZHoK8Xwdlg7hryqocDQCs1n3FO9RpEVZuvMVvc3
         lth1Lt44xE5D0sSh8T5Ffc4ZFzACca8o29LxqUH2v1YMLmE/K2EBROTcIcjtE//qn8PM
         S9G4IRw/GR1owgkJQJBVTpfkIHuLo2lYJAvgcJkYsy18E3B3TbwxK/npIsfNDvO+x6w4
         DIuqhgKuh6tagBK1Ji8szNjW71Fs8yG6QAlKSqZTDl0fB554WIat5BG4eGf5H9190aLX
         IKuw==
X-Forwarded-Encrypted: i=1; AL+hErFYn78mvaZevXH/G5Ozn0QuIhztugjlZ2PaXSshTokpi3NtX+6Fptdpybv9IE5UN/66tWm9JrkbQg==@kvack.org
X-Gm-Message-State: AB4q+uHgZp+bterod1pn7Md13nFFTrLDG4yUhdhmL1deQiS7NrpLkXJZ
	HmgjPwMnpfWAVXq0aEpfRBIqSDlW3sYLyVXDccxAXyiv4kdUK3nMGkoVQjkqES/BiK8=
X-Gm-Gg: AZFdTZcz5BOzi3NnoevJ0iCoKBPWAfD+T1SlPTebU1OS6I9KSpowbsVqaSXNXBrqVe/
	Gni+qvPBury9ZY5f2Owt58e6CHN25GQMUl9YEqeiezk+IvCBS3TQsQKfbBMKUYPrVwIXI4976sn
	Qs9LpMTDt7m6TBvRknb4XWwXFJFfz4PPTDXaHEZUGD2mbV+EFgEDIFE8Eydoafe9aSkUoLzuHbE
	Qi3Qwd9NBLqAIvf8OwqQxpM7a5cZ+P5xbsuoS0qOfdyIXuiY+R0Ivheho/ahW138EicVbrNDtvi
	pRyEiAREbl8gDuRvf04CuIn4ksKLlIqEiRckCkKJKRycb2Slwr59nZFpo/YDBCCKYGz0VZtpWTs
	1C8kHB0C5nd633xM4H6T0H/UmC+aw57F6BKJVahOV9H8f8WcC8S8NOySE2qlBt0KyiYdRG8EfM/
	1aU1JAp65AqdVYr8D4Aw38MmLKgdLu5WQnF2vmoYeMJyo+YHFbOArqyd4sGo610yI8lFVFQRld5
	QC3EsynJp6OTy/Dn1O+AGBRb9c5WulhabexphD9WK4LzAkmSjDDuQOR+SW8bR1EXirQthl1XQsk
	8wyVsr3irU/l/KuG+0ZB8Iuygg==
X-Received: by 2002:a05:690c:4913:b0:8b4:deb1:4aee with SMTP id 00721157ae682-8b659da20a1mr8621907b3.14.1796392928878;
        Fri, 04 Dec 2026 06:02:08 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d8463fsm9970407b3.26.2026.12.04.06.02.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:02:08 -0800 (PST)
Date: Fri, 4 Dec 2026 09:02:07 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Down <chris@chrisdown.name>, zhangjiao2@cmss.chinamobile.com,
	Alireza Asgari <alireza@asgari.net>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Hui Zhu <zhuhui@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mm: memcg: fix zero throttle delay on 32-bit
 kernels
Message-ID: <axLH3-MXFm8MMFLC@cmpxchg.org>
References: <cover.1796367145.git.zhuhui@kylinos.cn>
 <1ef1fa130f9bd4a94bf92335486729f05034c30d.1796367145.git.zhuhui@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1ef1fa130f9bd4a94bf92335486729f05034c30d.1796367145.git.zhuhui@kylinos.cn>
X-Stat-Signature: yiwi7spdtdredr8fust38fbttobuc8w1
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 190B480019
X-HE-Tag: 1796392929-400323
X-HE-Meta: U2FsdGVkX19xpmktv8r9rRuOEOcIymXJ+bjv/+bcN024bSb8Df8pL+ptQA2KJ5SEHT3Z83072/2rTq0Ld78cctOYYWBI4jO9RgJdKLs8JwQ4sle3cg+AmM+/bd0IXJkjwAPgxH7DHnTCzwjiqpUHKB5PjR5zp+gYNDNx8AVW2TqGBZE663Dm4v7NSVs212iQWZYljR4lYnjNc5Hu/UoQmEFmSd6S9zA78rWg3pLVJeLwq68vyaTiAU+Yz1mQNDIBkiurDp6PMxsO4tumCZzRXkKfkXnnmHVXB0ebKZqsbv8x37NrUVCH8vW01Y1nXpYPJtgopm8ny3rV2chORJ0J7hSa12gszTMfWSVi4snTZ1IMt+ofWic+GY5BssBupCysXRV4lWfOk73RMcbZrTRS2aftiG7raL9Qb6ouSG+qtAKf7ZwFSoupJM+IRW0Jw3VmgqtKzICNwkP6EnUHS82Pgwxezt1qWVx36EnOpGx4+vLhkc0MuND07YeDq1OmFt1orUXtOQzb7G3NHQmM5CNrZFOw4dO8xYXFxf8TIOMG2kXZwox0nJgHNpuw+kS2J7AO4b6/n9VD1ygFoDMo/BNyxMCiS5B+NnSVKBq+KaJEtbW1bfoN82BLWueSPB/SrqX59oNpwIhDx3AdUOR4022XoCqRRamnmIU/wTuw7HqhKN3rxrD1Fzhvo306EtuvqZabQyJWBNFwh6PLthYrAYo7Juq+N2bMKpMz13FKp4QrswTisNokx+WARHTkpktvE2iR8LjNt9sMrlnT4w4iex8+hvW3NV15RNySwKnt4aXYStRZYv06F4J9bOrq1CIVGOae4kYTQNqzrgpV/3wvMQIuLyWJ4z3pJXvZ0TQnjzhpaqWdYUiAnFdr4CNIY3d2pknbtHGosRQHewpECEwZ514ta93/ZyZuknewAfuwEVyqatXJXUQYiizDCpgeBgOyA3EU/sMiue6ZBUep+V/XNpl
 o7/piFhy
 EqpNJt2U+WnHX989aE1zbSViLw2q+wCjvpYO3V82ypr10d8uc2w5Y5IL69LoHZJbHJWgOT4BaH0jbub3R2XFWdgFP+uOB628viTjjtltdOLZKj6lpogc1PdcdOHhU9QF8nnMAhCJEQ6nrK91JekeBqFDoJlLmEWgSGUjiUWZM9ObeOSPBYER8R3D405sLYCvwlaIhzp06hXihQgCXgswzrPzZzpsQwmFweAp2oBTYY4NF6DKwDYamcdjaAGXq84dOjDZSJxT/srSXwhq4r4RWZXWlOOeP8x0TlIMFU1++q+XfF7bF8Y2j5zSYDuiWZH0kD6LiGJDVt6sKr5zY4OcnsP5vxe+i4OsJ0xUOj+ds+sEanxoCg7QRtc6OQCRYzK2R1VRSstLtJ9RQfBHpabO6G7pbReZRTjcqAaIj5hNpgrjmp/f/gWMRZ5VUG3i5krPlXSZNaVMWcbxGFmmj13myEfUxXDbDqbcFmH6h42fXZo1RKjpmUHQSVRWyj+Th4Yo46hfYxtYx/b0oiRwu8ONe9NOHeqMvXHFHrfrBcgeQRbP+WkduEHrkbUQqbnTC2nYCaiZRclDuXWxRXQXgN7+QAEPhVYBpkeDWz6iEbCnwKQxtNpZVco3PYOTbbFsFD8qtxD6sFSPvATBVYC5uyXH8akjIUyCvWbtnS0tE0QPjeOgwQaE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 03:18:19PM +0800, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> calculate_high_delay() stores max_overage * max_overage * HZ, computed as
> u64, into an unsigned long before shifting it right by 34 bits in total.
> On 32-bit kernels the store truncates the value to its low 32 bits, so the
> shift always yields zero: memory.high and memory.swap.high throttling is
> completely inert there. And since the caller reads "penalty_jiffies <=
> HZ / 100" as "nothing to do", the MAX_RECLAIM_RETRIES reclaim loop is
> skipped as well.
> 
> Keep the intermediate in u64 so the shifts see the full width. Also make
> the function return u64, and the caller's penalty_jiffies u64, so the
> value is narrowed only after the caller has clamped it to
> MEMCG_MAX_HIGH_DELAY_JIFFIES. Nothing changes on 64-bit kernels, where
> unsigned long is already 64 bits wide.
> 
> Fixes: e26733e0d0ec ("mm, memcg: throttle allocators based on ancestral memory.high")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>

